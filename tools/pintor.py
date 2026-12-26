#!/usr/bin/env python3
"""Las pantallas del juego, dibujadas desde la cinta: lo mismo que hacen las rutinas del listado, sobre una VRAM de mentira.

Cada funcion lleva la direccion de la rutina que copia. tools/coteja.py compara lo que sale con la VRAM del emulador.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from formatos import M  # noqa: E402

REGS = bytes([0x02, 0xE0, 0x06, 0xFF, 0x03, 0x36, 0x07, 0x01])   # SCREEN 2, con el borde negro
PUERTA = (0x4082, 0x408D, 0x4098)
PIEZAS = ((0x4001, 0xDFA0, 8, 12), (0x4013, 0xE000, 8, 12), (0x400E, 0xE060, 24, 4), (0x4060, 0xE0C0, 8, 32), (0x4080, 0xE1C0, 88, 2), (0x4089, 0xE270, 88, 4),
          (0x4094, 0xE270, 88, 4), (0x409F, 0xE3D0, 88, 1), (0x48E0, 0xE428, 8, 32), (0x5020, 0xE528, 32, 32), (0x50C1, 0xE928, 16, 6), (0x50D0, 0xE9B2, 22, 6))
COLORES_PUERTA = {1: 0xC96F, 2: 0xC987, 3: 0xC99F}               # los tres juegos: fases normales, fase 8 y fase 9


def vram_de(hl):
    """0x3613: direccion de la pantalla del Spectrum -> direccion en los patrones."""
    fila = (hl >> 8 & 0x18) | (hl >> 5 & 7)
    return fila * 256 + (hl & 31) * 8 + (hl >> 8 & 7)


def color_de(hl):
    """0x3629 y 0x3613: direccion de un color del Spectrum -> direccion en la tabla de colores."""
    n = hl - 0x5800
    return 0x2000 + n * 8


def msx(c):
    """0x3636: un color del Spectrum, en el del MSX."""
    return M.b(0x2F00 + (c & 0x7F))


class Lienzo:
    def __init__(self):
        self.v = bytearray(16384)
        self.v[0x1800:0x1B00] = bytes(range(256)) * 3
        self.regs = bytearray(REGS)

    # ---- msx.asm
    def borra(self, c=7):
        """0x3000 y 0x3002."""
        self.v[0:0x1800] = bytes(0x1800)
        self.v[0x2000:0x3800] = bytes([msx(c)]) * 0x1800

    def copia(self, hl, de, h, w, datos=None):
        """0x30A5: h lineas de w bytes, por filas de casillas enteras."""
        d = datos if datos is not None else M.b(de, h * w)
        a = vram_de(hl)
        for f in range(h // 8):
            for c in range(w):
                for y in range(8):
                    self.v[a + f * 256 + c * 8 + y] = d[(f * 8 + y) * w + c]

    def xor(self, hl, de, h, w):
        """0x310F."""
        d, a = M.b(de, h * w), vram_de(hl)
        for f in range(h // 8):
            for c in range(w):
                for y in range(8):
                    self.v[a + f * 256 + c * 8 + y] ^= d[(f * 8 + y) * w + c]

    def degradado(self, hl, n):
        """0x3272: los colores de una letra."""
        a = color_de(hl)
        for f in range(2):
            self.v[a + 256 * f:a + 256 * f + 8] = M.b(0x32DB + 16 * (n & 7) + 8 * f, 8)

    def por_lineas(self, a, dest, filas, cols):
        """0x3669: colores que van por filas de pixeles."""
        for f in range(filas):
            for y in range(8):
                for c in range(cols):
                    self.v[dest + 256 * f + y + 8 * c] = M.b(a)
                    a += 1

    def horizonte(self, dest):
        """0x33FB."""
        for c in range(32):
            self.por_lineas(0x3419, dest + 8 * c, 3, 1)

    def cielo(self, n):
        """0x33B1."""
        self.v[0x2500:0x2500 + 8 * n] = bytes([msx(0x28)]) * (8 * n)

    # ---- juego.asm
    def letra(self, hl, n):
        """0xCDAE."""
        self.copia(hl, 0xC000 + 16 * n, 16, 1)

    def escribe(self, hl, t, color):
        """0xCBD2."""
        for ch in t:
            if ch == " ":
                self.copia(hl, 0, 16, 1, bytes(16))
            else:
                c = 0x3A if ch == "0" else ord(ch)
                self.letra(hl, (c + 0x2A if c < 0x41 else c) - 0x41 + 0x0A)
            self.degradado(0x5800 + (hl >> 8 & 0x18) * 32 + (hl & 0xFF), color)
            e = (hl + 1) & 0xFF
            hl = (hl & 0xFF00) | e
            if not e & 31:
                hl = (hl & 0xFF00) | (e + 0x20) & 0xFF
                if not (e + 0x20) & 0xE0:
                    hl += 0x800

    def figura(self, hl, n):
        self.copia(hl, 0x6800 + 528 * n, 88, 6)

    def color_puerta(self, p, cols):
        """0xD684 y 0x3218: siete columnas de colores, iguales en las once filas."""
        for f in range(11):
            for c in range(7):
                a = 0x2410 + p * 0x58 + f * 256 + c * 8
                self.v[a:a + 8] = bytes([msx(cols[c])]) * 8

    def puerta(self, p, paso=0, n=0, juego=1):
        """paso: 0 cerrada, 1 poco abierta (0xD6D1), 2 medio (0xD6DF), 3 abierta (0xD6ED)."""
        hl = PUERTA[p]
        if paso == 0:
            self.color_puerta(p, M.b(0xD6B1, 8))
            return self.copia(hl, 0xBA80, 88, 7)
        self.color_puerta(p, M.b(COLORES_PUERTA[juego] + 8 * (paso - 1), 8))
        if paso == 3:
            self.figura(hl, n)
            return self.copia(hl + 6, 0xBFA8, 88, 1)
        self.copia(hl, 0, 88, 7, monta(n, paso))

    def puntos(self, hl, v):
        """0xCD90."""
        for k, ch in enumerate("%06d" % v):
            self.letra(hl + k, 0x23 + (int(ch) or 10))

    def vidas(self, n):
        """0xCC5A."""
        for k in range(5):
            self.copia(0x50B6 + 2 * k, 0, 24, 2, M.b(0xFFB8, 48) if k < n <= 5 else bytes(48))

    def casillas(self, dinero):
        """0xCCFB: seis a cada lado."""
        for k in range(12):
            self.copia((0x401F if k < 6 else 0x4025) + 2 * (k + 1), 0xFF98 if dinero[k] else 0xFF78, 16, 2)

    def color_numero(self, n, c):
        """0xD47E: el color de la casilla n (de 1 a 12), de dos columnas."""
        a = 0x2000 + 8 * ((5 + 2 * n) if n >= 7 else (2 * n - 1))
        self.v[a:a + 16] = bytes([msx(c)]) * 16

    def marca(self, puerta):
        """0xD45E: enciende las tres que se ven."""
        for k in range(3):
            self.color_numero((puerta - 1 + k) % 12 + 1, 0x3A)


def monta(n, paso):
    """0xD61E y 0xD638: la figura con la puerta poco abierta (cinco columnas) o medio (tres) encima."""
    f, o = M.b(0x6800 + 528 * n, 528), bytearray(616)
    ancho, a = (5, 0xBCE8) if paso == 1 else (3, 0xBEA0)
    for y in range(88):
        o[7 * y:7 * y + 6] = f[6 * y:6 * y + 6]
        o[7 * y + 7 - ancho:7 * y + 7] = M.b(a + ancho * y, ancho)
    return bytes(o)


# ------------------------------------------------------------------ las pantallas
def portada():
    z = Lienzo()
    z.v[0:0x1800], z.v[0x2000:0x3800] = M.portada[0x64:0x1864], M.portada[0x1864:0x3064]
    return z


def menu(mando=False):
    """0xFE00."""
    z = Lienzo()
    z.borra()
    for hl, dest in ((0x40C1, 0x2608), (0x40D9, 0x26C8)):
        z.por_lineas(0x1BF8, dest, 11, 6)
        z.figura(hl, 0)
    for hl, a, c in ((0x402B, 0xFEEA, 3), (0x40CB, 0xFEF4, 2), (0x482B, 0xFEFC, 2), (0x488B, 0xFF06, 2), (0x48EB, 0xFF11, 2), (0x5083, 0xFF19, 5), (0x50C0, 0xFF34, 4)):
        from formatos import texto
        z.escribe(hl, texto(a), c)
    for hl, c in ((0x5800 + 9 * 32 + 11, 2 if mando else 1), (0x5800 + 12 * 32 + 11, 1 if mando else 2)):   # 0x335B
        for k in range(10):
            z.degradado(hl + k, c)
    return z


def elegir(figuras=(0x25, 0x08, 0x19)):
    """0x6380."""
    from formatos import texto
    z = Lienzo()
    z.borra()
    z.cielo(0x100)
    z.horizonte(0x2D00)
    for hl, a in ((0x5022, 0x64AC), (0x502D, 0x64B3), (0x5038, 0x64BA)):
        z.escribe(hl, texto(a), 2)
    z.escribe(0x4023, texto(0x6492), 6)
    for hl, n in zip((0x40A2, 0x40AD, 0x40B8), figuras):
        z.figura(hl, n)
    return z


def banco(dinero=(0,) * 12, puerta=1, vidas=3, puntos=0, abiertas=(), juego=1):
    """0xCAD4 y, encima, las puertas abiertas: {puerta: (paso, figura)}."""
    z = Lienzo()
    z.v[0x2000:0x3800] = M.b(0x03F8, 0x1800)                     # 0x365D
    for hl, de, h, w in PIEZAS:
        z.copia(hl, de, h, w)
    for p in range(3):
        z.puerta(p)
    z.vidas(vidas)
    z.casillas(dinero)
    z.puntos(0x50C8, puntos)
    z.marca(puerta)
    for p, (paso, n) in dict(abiertas).items():
        z.puerta(p, paso, n, juego)
    return z


def duelo(vidas=3, puntos=0, figuras=(0x12, 0x15, 0x18), cifra=" "):
    """0xC463."""
    z = Lienzo()
    z.borra()
    z.cielo(0x180)
    z.horizonte(0x3000)
    z.v[0x3600:0x3800] = M.b(0x19F8, 0x200)
    z.escribe(0x50D0, "VIDAS", 2)
    z.vidas(vidas)
    z.escribe(0x50C0, " PUNTOS", 3)
    z.puntos(0x50C8, puntos)
    for hl, n in zip((0x4804, 0x480C, 0x4814), figuras):
        z.figura(hl, n)
    z.escribe(0x404F, cifra, 3)
    return z


def estrella():
    """0xC720."""
    from formatos import texto
    z = Lienzo()
    z.borra(6)
    z.copia(0x408B, 0xF600, 80, 8)
    for hl, a in ((0x5001, 0xC765), (0x5041, 0xC784), (0x5083, 0xC7A3)):
        z.escribe(hl, texto(a), 2)
    return z


def rotulo(*lineas):
    """0xCA19: FASE o DIA y su numero, en la fila 11; el segundo va encima del primero, tras borrar."""
    z = Lienzo()
    z.borra()
    z.escribe(0x486C, lineas[-1], 3)
    return z


def tabla(desde=1, no_entra=False, nombres=None):
    """0xFABD."""
    from formatos import records, texto
    r = nombres or records()
    z = Lienzo()
    z.borra()
    hl = 0x4000
    if no_entra:
        z.escribe(0x4000, texto(0xFBB5), 6)
        hl = 0x4040
    for k in range(desde, min(desde + 10, 31)):
        lo = (hl & 0xFF) + 0x40
        hl = (hl & 0xFF00) + (0x800 if lo > 0xFF else 0) + (lo & 0xFF if lo <= 0xFF else 0)
        z.escribe(hl, "%02d    %-16s    %06d" % (k, r[k - 1][0], r[k - 1][1]), 5)
    return z


def bang(n):
    """0xC000: n de 0 a 5."""
    z = Lienzo()
    z.borra(2)
    z.copia(0x480C, 0xF000 + 256 * n, 32, 8)
    return z
