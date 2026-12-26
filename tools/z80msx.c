/* Un MSX1 minimo para ejecutar West Bank: Z80 con los ciclos del MSX (una espera por cada M1), la BIOS en la ranura 0, 64 KB de RAM en
   la 3, el VDP pintado linea a linea a medida que pasa el haz (SCREEN 2 y sprites de 8 x 8), su interrupcion, el teclado, el PSG y un mando
   en cada puerto. Lo usa tools/maquina.py con ctypes; tests/test_juego.py compara el Z80 con el de Python (tools/z80run.py). */
#include <stdint.h>
#include <string.h>
typedef uint8_t u8; typedef uint16_t u16; typedef uint32_t u32; typedef int64_t i64;
#ifdef _WIN32
#define EXP __declspec(dllexport)
#else
#define EXP
#endif
EXP u8 ram[65536], rom[32768], vram[16384], vr[8], psg[16], teclas[16], a8 = 0xF0;
EXP i64 reloj;
EXP int parado, desconocida = -1;
EXP int n_psg; EXP i64 escrito[1 << 20];               /* ciclo << 16 | registro << 8 | valor */
EXP u8 fue[65536], leida[65536], escrita[65536];       /* RAM ejecutada, leida como dato y escrita */
EXP u8 para[65536];                                    /* donde hay que parar: 1, siempre; 2, solo si ahi esta la RAM */
EXP struct { u16 pc, sp, ix, iy; u8 a, f, b, c, d, e, h, l; u8 a2, f2, b2, c2, d2, e2, h2, l2; u8 iff, im, halt, r; } z;
EXP int refresco;
EXP u8 puerto_c = 0x50;                                /* bits 0-3, la fila del teclado; bit 7, el altavoz */
static u8 psgr, med, hay_med; static u16 vdir;

/* ---- el haz: LINEAS lineas de 228 ciclos; las 192 primeras llevan la imagen y al acabar la 191 llega la interrupcion */
#define POR_LINEA 228
EXP int lineas = 313;                                  /* 313 a 50 Hz, 262 a 60 */
EXP int linea; EXP i64 t_linea;                        /* la que se esta pintando y el ciclo en que empezo */
EXP u8 pintada[192][256], cuadro[192][256];            /* lo que pinta el haz y la ultima imagen entera, en colores del VDP */
static i64 t_pintada[192];
EXP int n_cuadros, para_en_cuadro; static u8 aviso;
EXP u8 palanca[2] = {0xFF, 0xFF};                      /* lo que da el registro 14 de cada puerto */

static void pinta_linea(int y) {
    u8 *o = pintada[y], fondo = vr[7] & 15; int x, k; t_pintada[y] = t_linea;
    if (!(vr[1] & 0x40)) { memset(o, fondo, 256); return; }
    for (x = 0; x < 32; x++) {
        int n = vram[((vr[2] & 15) << 10) + (y >> 3) * 32 + x] + (y >> 6) * 256;
        u8 p = vram[((vr[4] & 4) << 11) + (n & ((vr[4] & 3) << 8 | 255)) * 8 + (y & 7)];
        u8 c = vram[((vr[3] & 0x80) << 6) + (n & ((vr[3] & 0x7F) << 3 | 7)) * 8 + (y & 7)];
        for (k = 0; k < 8; k++) { u8 v = p & 0x80 >> k ? c >> 4 : c & 15; o[x * 8 + k] = v ? v : fondo; }
    }
    if (!(vr[1] & 3)) {                                /* sprites de 8 x 8 sin ampliar: cuatro por linea, delante el de menor numero */
        const u8 *at = vram + ((vr[5] & 0x7F) << 7), *d = vram + ((vr[6] & 7) << 11); int s, n = 0; u8 hay[256] = {0};
        for (s = 0; s < 32 && at[s * 4] != 208; s++) {
            int f = (y - at[s * 4] - 1) & 255, c = at[s * 4 + 3], px = at[s * 4 + 1] - (c & 0x80 ? 32 : 0);
            if (f > 7) continue;
            if (++n > 4) break;
            for (k = 0; k < 8; k++) if (d[at[s * 4 + 2] * 8 + f] & 0x80 >> k && px + k >= 0 && px + k < 256 && !hay[px + k]) { hay[px + k] = 1; if (c & 15) o[px + k] = c & 15; }
        }
    }
}
static void avanza_haz(void) {
    while (reloj >= t_linea + POR_LINEA) {
        if (linea < 192) pinta_linea(linea);
        t_linea += POR_LINEA;
        if (++linea == 192) { aviso = 1; memcpy(cuadro, pintada, sizeof cuadro); n_cuadros++; if (para_en_cuadro) parado = 2; }
        if (linea >= lineas) linea = 0;
    }
}
static int pag(u16 d) { return a8 >> (d >> 14) * 2 & 3; }
static u8 lee_crudo(u16 d) { int s = pag(d); return s == 3 ? ram[d] : s == 0 && d < 0x8000 ? rom[d] : 0xFF; }
static u8 rd(u16 d) { if (pag(d) == 3) leida[d] = 1; return lee_crudo(d); }
static u8 trae(u16 d) { if (pag(d) == 3) fue[d] = 1; return lee_crudo(d); }
static void wr(u16 d, u8 v) { if (pag(d) == 3) { ram[d] = v; escrita[d] = 1; } }
static u16 rd16(u16 d) { return rd(d) | rd(d + 1) << 8; }
static void wr16(u16 d, u16 v) { wr(d, v); wr(d + 1, v >> 8); }
static void m1(int n) { refresco = (refresco + n) & 127; }

static u8 mando(void) { return palanca[psg[15] >> 6 & 1]; }
static void pone_c(u8 v) {                             /* los cambios del altavoz se apuntan como si fueran el registro 16 del PSG */
    if ((v ^ puerto_c) & 0x80 && n_psg < (1 << 20)) escrito[n_psg++] = reloj << 16 | 16 << 8 | v >> 7;
    puerto_c = v;
}
static void sale(u8 p, u8 v) {
    switch (p) {
    case 0x98: hay_med = 0; avanza_haz(); vram[vdir & 0x3FFF] = v; vdir++; break;
    case 0x99: if (!hay_med) { med = v; hay_med = 1; break; } hay_med = 0;
               if (v & 0x80) { avanza_haz(); vr[v & 7] = med; } else vdir = (v & 63) << 8 | med; break;
    case 0xA0: psgr = v & 15; break;
    case 0xA1: psg[psgr] = v; if (psgr < 14 && n_psg < (1 << 20)) escrito[n_psg++] = reloj << 16 | psgr << 8 | v; break;
    case 0xA8: a8 = v; break;
    case 0xAA: pone_c(v); break;
    case 0xAB: if (!(v & 0x80)) { u8 b = 1 << (v >> 1 & 7); pone_c(v & 1 ? puerto_c | b : puerto_c & ~b); } break;
    }
}
static u8 entra(u8 p) {
    switch (p) {
    case 0x98: { u8 v = vram[vdir & 0x3FFF]; hay_med = 0; vdir++; return v; }
    case 0x99: { u8 v = aviso ? 0x80 : 0; hay_med = 0; aviso = 0; return v; }
    case 0xA2: return psgr == 14 ? mando() : psg[psgr];
    case 0xA8: return a8;
    case 0xA9: return (puerto_c & 15) < 12 ? teclas[puerto_c & 15] : 0xFF;
    case 0xAA: return puerto_c;
    }
    return 0xFF;
}

/* ---------------------------------------------------------------- Z80 */
#define SF 128
#define ZF 64
#define YF 32
#define HF 16
#define XF 8
#define PF 4
#define NF 2
#define CF 1
static u8 szp[256], sz[256], ivec;
#define BC (z.b << 8 | z.c)
#define DE (z.d << 8 | z.e)
#define HL (z.h << 8 | z.l)
static void sBC(u16 v) { z.b = v >> 8; z.c = v; }
static void sDE(u16 v) { z.d = v >> 8; z.e = v; }
static void sHL(u16 v) { z.h = v >> 8; z.l = v; }
static u8 sig(void) { return trae(z.pc++); }
static u16 sig16(void) { u8 v = sig(); return v | sig() << 8; }
static void push(u16 v) { z.sp -= 2; wr16(z.sp, v); }
static u16 pop(void) { u16 v = rd16(z.sp); z.sp += 2; return v; }
static void add8(u8 v, int c) { int r = z.a + v + c; z.f = sz[r & 255] | (r >> 8 & 1) | ((z.a ^ v ^ r) & HF) | (((z.a ^ ~v) & (z.a ^ r) & 0x80) >> 5); z.a = r; }
static u8 sub8(u8 v, int c) { int r = z.a - v - c; z.f = sz[r & 255] | NF | (r >> 8 & 1) | ((z.a ^ v ^ r) & HF) | (((z.a ^ v) & (z.a ^ r) & 0x80) >> 5); return r; }
static u8 inc8(u8 v) { v++; z.f = (z.f & CF) | sz[v] | (v == 0x80 ? PF : 0) | ((v & 15) ? 0 : HF); return v; }
static u8 dec8(u8 v) { v--; z.f = (z.f & CF) | NF | sz[v] | (v == 0x7F ? PF : 0) | ((v & 15) == 15 ? HF : 0); return v; }
static u16 add16(u16 a, u16 b) { u32 r = a + b; z.f = (z.f & (SF | ZF | PF)) | (r >> 16 & 1) | ((a ^ b ^ r) >> 8 & HF) | (r >> 8 & (XF | YF)); return r; }
static void adc16(u16 b) { u32 a = HL, r = a + b + (z.f & 1); z.f = (r >> 16 & 1) | ((a ^ b ^ r) >> 8 & HF) | (r >> 8 & (SF | XF | YF)) | ((r & 0xFFFF) ? 0 : ZF) | (((a ^ ~b) & (a ^ r) & 0x8000) >> 13); sHL(r); }
static void sbc16(u16 b) { u32 a = HL, r = a - b - (z.f & 1); z.f = NF | (r >> 16 & 1) | ((a ^ b ^ r) >> 8 & HF) | (r >> 8 & (SF | XF | YF)) | ((r & 0xFFFF) ? 0 : ZF) | (((a ^ b) & (a ^ r) & 0x8000) >> 13); sHL(r); }
static void alu(int o, u8 v) {
    switch (o) {
    case 0: add8(v, 0); break; case 1: add8(v, z.f & 1); break; case 2: z.a = sub8(v, 0); break; case 3: z.a = sub8(v, z.f & 1); break;
    case 4: z.a &= v; z.f = szp[z.a] | HF; break; case 5: z.a ^= v; z.f = szp[z.a]; break; case 6: z.a |= v; z.f = szp[z.a]; break;
    case 7: sub8(v, 0); z.f = (z.f & ~(XF | YF)) | (v & (XF | YF)); }
}
static u8 rota(int o, u8 v) {
    u8 c, r;
    switch (o) {
    case 0: c = v >> 7; r = v << 1 | c; break; case 1: c = v & 1; r = v >> 1 | c << 7; break;
    case 2: c = v >> 7; r = v << 1 | (z.f & 1); break; case 3: c = v & 1; r = v >> 1 | (z.f & 1) << 7; break;
    case 4: c = v >> 7; r = v << 1; break; case 5: c = v & 1; r = v >> 1 | (v & 0x80); break;
    case 6: c = v >> 7; r = v << 1 | 1; break; default: c = v & 1; r = v >> 1; }
    z.f = szp[r] | c; return r;
}
static int cond(int n) { static const u8 m[4] = {ZF, CF, PF, SF}; int s = (z.f & m[n >> 1]) != 0; return n & 1 ? s : !s; }
static u8 *reg8(int n) { switch (n) { case 0: return &z.b; case 1: return &z.c; case 2: return &z.d; case 3: return &z.e; case 4: return &z.h; case 5: return &z.l; case 7: return &z.a; } return 0; }
static u16 rp(int n, u16 *ii) { return n == 0 ? BC : n == 1 ? DE : n == 2 ? (ii ? *ii : HL) : z.sp; }
static void srp(int n, u16 *ii, u16 v) { if (n == 0) sBC(v); else if (n == 1) sDE(v); else if (n == 2) { if (ii) *ii = v; else sHL(v); } else z.sp = v; }

static int ed(void) {
    u8 op = sig(); int x = op >> 6, y = op >> 3 & 7, zz = op & 7, p = y >> 1, q = y & 1; u16 a; u8 v;
    if (x == 1) switch (zz) {
        case 0: v = entra(z.c); if (y != 6) *reg8(y) = v; z.f = (z.f & CF) | szp[v]; return 12;
        case 1: sale(z.c, y == 6 ? 0 : *reg8(y)); return 12;
        case 2: if (q) adc16(rp(p, 0)); else sbc16(rp(p, 0)); return 15;
        case 3: a = sig16(); if (q) srp(p, 0, rd16(a)); else wr16(a, rp(p, 0)); return 20;
        case 4: v = z.a; z.a = 0; z.a = sub8(v, 0); return 8;
        case 5: z.pc = pop(); return 14;
        case 6: z.im = y > 2 ? y - 1 : y > 1 ? 1 : 0; if (op == 0x5E) z.im = 2; if (op == 0x56) z.im = 1; return 8;
        case 7: switch (y) {
            case 0: ivec = z.a; return 9; case 1: return 9;
            case 2: z.a = 0; z.f = (z.f & CF) | sz[0]; return 9; case 3: z.a = refresco & 127; z.f = (z.f & CF) | sz[z.a] | (z.iff ? PF : 0); return 9;
            case 4: v = rd(HL); wr(HL, z.a << 4 | v >> 4); z.a = (z.a & 0xF0) | (v & 15); z.f = (z.f & CF) | szp[z.a]; return 18;
            case 5: v = rd(HL); wr(HL, v << 4 | (z.a & 15)); z.a = (z.a & 0xF0) | v >> 4; z.f = (z.f & CF) | szp[z.a]; return 18; } return 8; }
    if (x == 2 && y >= 4 && zz < 4) {
        int d = y & 1 ? -1 : 1, rep = y >= 6, r = 0;
        switch (zz) {
        case 0: v = rd(HL); wr(DE, v); sHL(HL + d); sDE(DE + d); sBC(BC - 1); z.f = (z.f & (SF | ZF | CF)) | (BC ? PF : 0); r = BC != 0; break;
        case 1: v = rd(HL); { u8 c = z.f & CF, k = z.a - v; sHL(HL + d); sBC(BC - 1); z.f = c | NF | (sz[k] & (SF | ZF)) | ((z.a ^ v ^ k) & HF) | (BC ? PF : 0); r = BC && k; } break;
        case 2: v = entra(z.c); wr(HL, v); sHL(HL + d); z.b--; z.f = sz[z.b] | NF; r = z.b != 0; break;
        case 3: v = rd(HL); z.b--; sale(z.c, v); sHL(HL + d); z.f = sz[z.b] | NF; r = z.b != 0; break; }
        if (rep && r) { z.pc -= 2; return 21; } return 16;
    }
    desconocida = 0xED00 | op; return 8;
}
static int cb(u16 *ii) {
    u16 a = HL; int t = 8; if (ii) { a = *ii + (int8_t)sig(); t = 19; }
    u8 op = sig(); int x = op >> 6, y = op >> 3 & 7, n = op & 7; int m = ii || n == 6; u8 v = m ? rd(a) : *reg8(n);
    if (m && !ii) t = 15;
    if (x == 1) { u8 k = v & 1 << y; z.f = (z.f & CF) | HF | (k ? k & SF : ZF | PF) | (v & (XF | YF)); return ii ? 16 : m ? 12 : 8; }
    v = x == 0 ? rota(y, v) : x == 2 ? v & ~(1 << y) : v | 1 << y;
    if (m) wr(a, v); if (!ii || n != 6) if (n != 6) *reg8(n) = v;
    return t;
}
static int una(u16 *ii) {
    u8 op = sig(); int x = op >> 6, y = op >> 3 & 7, n = op & 7, p = y >> 1, q = y & 1, t; u16 a, w; u8 v;
#define M() (ii ? (u16)(*ii + (int8_t)sig()) : (u16)HL)
#define TI (ii ? 12 : 0)
    if (op == 0xCB) { m1(!ii); return cb(ii) + !ii; } if (op == 0xED) { m1(1); return 1 + ed(); }
    if (op == 0xDD) { m1(1); return 5 + una(&z.ix); } if (op == 0xFD) { m1(1); return 5 + una(&z.iy); }
#define IH ((u8 *)ii + 1)
#define IL ((u8 *)ii)
#define RG(k) (ii && (k) == 4 ? IH : ii && (k) == 5 ? IL : reg8(k))
    if (x == 1) {
        if (op == 0x76) { z.halt = 1; z.pc--; return 4; }
        if (n == 6) { a = M(); *reg8(y) = rd(a); return 7 + (ii ? 8 : 0); }
        if (y == 6) { a = M(); wr(a, *reg8(n)); return 7 + (ii ? 8 : 0); }
        *RG(y) = *RG(n); return 4;
    }
    if (x == 2) { if (n == 6) { alu(y, rd(M())); return 7 + (ii ? 8 : 0); } alu(y, *RG(n)); return 4; }
    if (x == 0) switch (n) {
        case 0: if (y == 0) return 4;
                if (y == 1) { v = z.a; z.a = z.a2; z.a2 = v; v = z.f; z.f = z.f2; z.f2 = v; return 4; }
                v = sig(); if (y == 2) { if (--z.b) { z.pc += (int8_t)v; return 13; } return 8; }
                if (y == 3 || cond(y - 4)) { z.pc += (int8_t)v; return 12; } return 7;
        case 1: if (!q) { srp(p, ii, sig16()); return 10; } if (ii) *ii = add16(*ii, rp(p, ii)); else sHL(add16(HL, rp(p, 0))); return 11;
        case 2: switch (y) {
            case 0: wr(BC, z.a); return 7; case 1: z.a = rd(BC); return 7; case 2: wr(DE, z.a); return 7; case 3: z.a = rd(DE); return 7;
            case 4: a = sig16(); wr16(a, rp(2, ii)); return 16; case 5: a = sig16(); srp(2, ii, rd16(a)); return 16;
            case 6: a = sig16(); wr(a, z.a); return 13; default: a = sig16(); z.a = rd(a); return 13; }
        case 3: srp(p, ii, rp(p, ii) + (q ? -1 : 1)); return 6;
        case 4: if (y == 6) { a = M(); wr(a, inc8(rd(a))); return 11 + (ii ? 8 : 0); } *RG(y) = inc8(*RG(y)); return 4;
        case 5: if (y == 6) { a = M(); wr(a, dec8(rd(a))); return 11 + (ii ? 8 : 0); } *RG(y) = dec8(*RG(y)); return 4;
        case 6: if (y == 6) { a = M(); v = sig(); wr(a, v); return 10 + (ii ? 5 : 0); } *RG(y) = sig(); return 7;
        case 7: switch (y) {
            case 0: case 1: case 2: case 3: { u8 k = z.f & (SF | ZF | PF); z.a = rota(y, z.a); z.f = k | (z.f & CF) | (z.a & (XF | YF)); return 4; }
            case 4: { int c = z.f & CF, d = 0; if ((z.a & 15) > 9 || (z.f & HF)) d = 6; if (z.a > 0x99 || c) { d |= 0x60; c = 1; }
                      if (z.f & NF) z.a -= d; else z.a += d; z.f = (z.f & NF) | szp[z.a] | c; return 4; }
            case 5: z.a = ~z.a; z.f |= HF | NF; return 4;
            case 6: z.f = (z.f & (SF | ZF | PF)) | CF; return 4; default: z.f = (z.f & (SF | ZF | PF)) | (z.f & CF ? HF : CF); return 4; } }
    switch (n) {
    case 0: if (cond(y)) { z.pc = pop(); return 11; } return 5;
    case 1: if (!q) { w = pop(); if (p == 3) { z.a = w >> 8; z.f = w; } else srp(p, ii, w); return 10; }
            if (p == 0) { z.pc = pop(); return 10; }
            if (p == 1) { u8 k[6] = {z.b, z.c, z.d, z.e, z.h, z.l}; z.b = z.b2; z.c = z.c2; z.d = z.d2; z.e = z.e2; z.h = z.h2; z.l = z.l2;
                          z.b2 = k[0]; z.c2 = k[1]; z.d2 = k[2]; z.e2 = k[3]; z.h2 = k[4]; z.l2 = k[5]; return 4; }
            if (p == 2) { z.pc = rp(2, ii); return 4; } z.sp = rp(2, ii); return 6;
    case 2: a = sig16(); if (cond(y)) z.pc = a; return 10;
    case 3: switch (y) {
        case 0: z.pc = sig16(); return 10; case 2: sale(sig(), z.a); return 11; case 3: z.a = entra(sig()); return 11;
        case 4: w = rd16(z.sp); wr16(z.sp, rp(2, ii)); srp(2, ii, w); return 19;
        case 5: w = DE; sDE(HL); sHL(w); return 4; case 6: z.iff = 0; return 4; default: z.iff = 2; return 4; }
    case 4: a = sig16(); if (cond(y)) { push(z.pc); z.pc = a; return 17; } return 10;
    case 5: if (!q) { if (p == 3) push(z.a << 8 | z.f); else push(rp(p, ii)); return 11; } a = sig16(); push(z.pc); z.pc = a; return 17;
    case 6: alu(y, sig()); return 7;
    default: push(z.pc); z.pc = y * 8; return 11; }
}

/* ---------------------------------------------------------------- */
EXP void olvida(void);
EXP void prepara(void) {
    int i, j; olvida(); for (i = 0; i < 256; i++) { int p = 0; for (j = 0; j < 8; j++) p ^= i >> j & 1; sz[i] = (i & (SF | XF | YF)) | (i ? 0 : ZF); szp[i] = sz[i] | (p ? 0 : PF); }
}
/* ejecuta hasta tener delante una direccion marcada en para[] (parado = 1), acabar un cuadro si se pide (parado = 2) o `tope` instrucciones */
static u8 acaba_de_ei;
static int ya = -1; static u16 ya_sp;                  /* donde se paro la vez anterior, si justo entonces entra la interrupcion: al volver no cuenta otra vez */
EXP void olvida(void) { ya = -1; }
EXP i64 corre(i64 tope) {
    i64 n = 0; parado = 0;
    while (n < tope && desconocida < 0) {
        int t;
        if (aviso && z.iff && (vr[1] & 0x20) && !acaba_de_ei) {
            if (z.halt) { z.halt = 0; z.pc++; }
            else if (n == 0 && para[z.pc]) { ya = z.pc; ya_sp = z.sp; }
            z.iff = 0; m1(1); push(z.pc);
            if (z.im == 2) { z.pc = rd16(ivec << 8 | 0xFF); t = 20; } else { z.pc = 0x38; t = 14; }
        } else {
            u8 antes = z.iff; m1(1); t = una(0) + 1; acaba_de_ei = !antes && z.iff;
        }
        reloj += t; n++;
        avanza_haz();
        if (z.pc == ya && z.sp == ya_sp) ya = -1;
        else if (para[z.pc] == 1 || (para[z.pc] == 2 && pag(z.pc) == 3)) { parado = 1; break; }
        if (parado) break;
    }
    return n;
}
/* el estado del VDP y de los puertos que no esta a la vista, para guardarlo y volver a el */
EXP void saca(u8 *o) { o[0] = psgr; o[1] = puerto_c; o[2] = med; o[3] = hay_med; o[4] = vdir; o[5] = vdir >> 8; o[6] = aviso; o[7] = acaba_de_ei; o[8] = ivec; memcpy(o + 16, t_pintada, sizeof t_pintada); }
EXP void mete(const u8 *o) { psgr = o[0]; puerto_c = o[1]; med = o[2]; hay_med = o[3]; vdir = o[4] | o[5] << 8; aviso = o[6]; acaba_de_ei = o[7]; ivec = o[8]; memcpy(t_pintada, o + 16, sizeof t_pintada); }
