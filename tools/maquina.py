#!/usr/bin/env python3
"""West Bank ejecutado entero en un MSX1 pequeno escrito en C (tools/z80msx.c), que se compila solo la primera vez con gcc.

carga() enciende el MSX, escribe RUN"CAS:" y deja que el BASIC cargue la cinta: solo se sustituyen las tres rutinas de la BIOS que leen el
casete (TAPION, TAPIN y TAPIOF). La BIOS es la ROM de un MSX1 europeo (variable MSX_BIOS).

El tiempo son ciclos, a 3.579.545 por segundo, y cuadros de 313 lineas (50 Hz) o de 262 (60 Hz).
"""
import ctypes
import os
import subprocess
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)

HZ = 3579545
INICIO, MENU, VUELTA = 0x3479, 0xFE58, 0xCAE7       # el arranque del juego, la espera del menu y la vuelta de la partida
# fila y bit de cada tecla
TECLA = {"0": (0, 0), "1": (0, 1), "2": (0, 2), "3": (0, 3), "N": (4, 3), "O": (4, 4), "P": (4, 5), "izquierda": (8, 4), "derecha": (8, 7), "espacio": (8, 0),
         "RETURN": (7, 7), "BS": (7, 5)}
TECLA.update({c: (2 + (k + 6) // 8, (k + 6) % 8) for k, c in enumerate("ABCDEFGHIJKLMNOPQRSTUVWXYZ")})


class _Z(ctypes.Structure):
    _fields_ = [(n, ctypes.c_uint16) for n in ("pc", "sp", "ix", "iy")] + \
               [(n, ctypes.c_uint8) for n in "a f b c d e h l a2 f2 b2 c2 d2 e2 h2 l2 iff im halt r".split()]


def bios():
    r = os.environ.get("MSX_BIOS") or "C:/Users/Antxiko/Documents/openMSX/share/systemroms/vg8020_basic-bios1.rom"
    if not os.path.exists(r):
        raise SystemExit("falta la BIOS de un MSX1: pon su ruta en MSX_BIOS")
    with open(r, "rb") as f:
        return f.read()[:0x8000]


def _dll():
    c, o = os.path.join(AQUI, "z80msx.c"), os.path.join(RAIZ, "work", "z80msx.dll" if os.name == "nt" else "z80msx.so")
    if not os.path.exists(o) or os.path.getmtime(o) < os.path.getmtime(c):
        gcc = next((g for g in ("C:/msys64/mingw64/bin/gcc.exe",) if os.path.exists(g)), "gcc")
        env = dict(os.environ, PATH=os.path.dirname(gcc) + os.pathsep + os.environ["PATH"], TMP=os.path.dirname(o), TEMP=os.path.dirname(o))
        subprocess.run([gcc, "-O2", "-shared", "-static-libgcc", "-o", o, c], check=True, env=env)
    return ctypes.CDLL(o)


L = _dll()
L.corre.argtypes, L.corre.restype = [ctypes.c_int64], ctypes.c_int64
ESTADO = 16 + 8 * 192


def _tira(n, tam, tipo=ctypes.c_uint8):
    return (tipo * tam).in_dll(L, n)


def _int(n, tipo=ctypes.c_int):
    return tipo.in_dll(L, n)


class Maquina:
    """Solo puede haber una a la vez: la memoria es la de la DLL."""

    def __init__(self, hz=50):
        L.prepara()
        self.hz = hz
        self.mem, self.rom, self.vram, self.vr = _tira("ram", 65536), _tira("rom", 32768), _tira("vram", 16384), _tira("vr", 8)
        self.psg, self.teclas, self.para = _tira("psg", 16), _tira("teclas", 16), _tira("para", 65536)
        self.fue, self.leida, self.escrita = _tira("fue", 65536), _tira("leida", 65536), _tira("escrita", 65536)
        self.cuadro, self.pintada = _tira("cuadro", 49152), _tira("pintada", 49152)
        self.palanca = _tira("palanca", 2)
        self._esc = _tira("escrito", 1 << 20, ctypes.c_int64)
        self._npsg, self._reloj, self._a8 = _int("n_psg"), _int("reloj", ctypes.c_int64), _int("a8", ctypes.c_uint8)
        self._ref, self._mal, self._parado = _int("refresco"), _int("desconocida"), _int("parado")
        self._lin, self._tlin, self._ncua, self._pcua = _int("linea"), _int("t_linea", ctypes.c_int64), _int("n_cuadros"), _int("para_en_cuadro")
        self.z = _Z.in_dll(L, "z")
        for t in (self.mem, self.vram, self.vr, self.psg, self.para, self.fue, self.leida, self.escrita, self.z, self.cuadro, self.pintada):
            ctypes.memset(ctypes.addressof(t), 0, ctypes.sizeof(t))
        self.rom[:] = bios()
        _int("lineas").value = 313 if hz == 50 else 262
        self._a8.value, self._npsg.value, self._reloj.value, self._ref.value, self._mal.value = 0xF0, 0, 0, 0, -1
        self._lin.value, self._tlin.value, self._ncua.value, self._pcua.value = 0, 0, 0, 0
        L.mete(bytes(ESTADO))
        self.palanca[:] = bytes([255, 255])
        self.pulsa()
    ciclos = property(lambda s: s._reloj.value)
    cuadros = property(lambda s: s._ncua.value)
    pc = property(lambda s: s.z.pc)

    def _corre(self, tope):
        L.corre(tope)
        if not self._parado.value:
            raise RuntimeError("no llega: pc=%04X, opcode sin hacer %X" % (self.z.pc, self._mal.value & 0xFFFFF))

    def hasta_pc(self, *pcs, tope=400_000_000):
        """Hasta que toque ejecutar una de esas direcciones; si ya esta en ella, hasta la proxima vez."""
        for p in pcs:
            self.para[p] = 1 if p in (0xE1, 0xE4, 0xE7) else 2  # las del casete son de la BIOS; las demas, del juego, en la RAM
        try:
            self._corre(tope)
        finally:
            for p in pcs:
                self.para[p] = 0
        return self.z.pc

    def un_cuadro(self, *pcs):
        """Hasta que el haz acabe la imagen siguiente. Con direcciones, tambien se para en ellas: devuelve la que sea, o None si es el cuadro."""
        for p in pcs:
            self.para[p] = 1
        self._pcua.value = 1
        try:
            self._corre(1_000_000)
        finally:
            self._pcua.value = 0
            for p in pcs:
                self.para[p] = 0
        return self.z.pc if self._parado.value == 1 else None

    def llama(self, d, a=None, bc=None, de=None, hl=None, ix=None):
        """call d con esos registros, hasta que vuelve."""
        z, pc = self.z, self.z.pc
        if a is not None:
            z.a = a
        for r, v in (("bc", bc), ("de", de), ("hl", hl)):
            if v is not None:
                setattr(z, r[0], v >> 8), setattr(z, r[1], v & 255)
        if ix is not None:
            z.ix = ix
        z.sp -= 2
        self.mem[z.sp], self.mem[z.sp + 1] = 0xF6, 0xFF
        z.pc = d
        self.hasta_pc(0xFFF6)
        z.pc = pc

    def pon(self, a, datos):
        self.mem[a:a + len(datos)] = bytes(datos)

    def _vuelve(self, a=None):
        """Un ret, con lo que devuelve la rutina de la BIOS y sin error."""
        if a is not None:
            self.z.a = a
        self.z.f &= 0xFE
        sp = self.z.sp
        self.z.pc = self.w(sp)
        self.z.sp = sp + 2

    def carga(self, hasta=INICIO):
        """RUN"CAS:" y la cinta entera, hasta que el cargador arranca el juego."""
        from monta_cinta import CAS, bloques, lee_todo
        self._a8.value, self.z.pc, self.z.sp = 0, 0, 0
        self.para[0xFDC2] = 1
        self._corre(400_000_000)                              # el BASIC espera una orden (el gancho H.CHGE)
        self.para[0xFDC2] = 0
        orden = b'RUN"CAS:"\r'
        self.mem[0xFBF0:0xFBF0 + len(orden)] = orden          # KEYBUF
        self.mem[0xF3FA], self.mem[0xF3FB] = 0xF0, 0xFB
        put = 0xFBF0 + len(orden)
        self.mem[0xF3F8], self.mem[0xF3F9] = put & 255, put >> 8
        self.cinta = bloques(lee_todo(CAS))
        self.leidos, self.bloque, self.pos = 0, -1, 0
        return self.lee_cinta(hasta)

    def lee_cinta(self, hasta=INICIO):
        """Sigue con la cinta por donde iba, hasta esa direccion."""
        while True:
            p = self.hasta_pc(0x00E1, 0x00E4, 0x00E7, hasta)
            if p == hasta:                                    # lo que ha hecho el cargador no cuenta
                for t in (self.fue, self.leida, self.escrita):
                    ctypes.memset(ctypes.addressof(t), 0, ctypes.sizeof(t))
                return self
            if p == 0x00E1:                                   # TAPION: el siguiente tono
                self.bloque, self.pos = self.bloque + 1, 0
                self._vuelve()
            elif p == 0x00E4:                                 # TAPIN
                self._vuelve(self.cinta[self.bloque][self.pos])
                self.pos += 1
                self.leidos += 1
            else:                                             # TAPIOF
                self._vuelve()

    def menu(self):
        return self.carga().hasta_menu()

    def hasta_menu(self):
        self.hasta_pc(MENU)
        return self

    def guarda(self):
        o = ctypes.create_string_buffer(ESTADO)
        L.saca(o)
        return (bytes(self.mem), bytes(self.vram), bytes(self.vr), bytes(self.psg), bytes(self.z), o.raw, self.ciclos, self._ref.value, self._a8.value,
                self._lin.value, self._tlin.value, self._ncua.value, bytes(self.pintada), bytes(self.cuadro), bytes(self.palanca), bytes(self.teclas))

    def vuelve(self, f):
        self.mem[:], self.vram[:], self.vr[:], self.psg[:] = f[:4]
        ctypes.memmove(ctypes.addressof(self.z), f[4], len(f[4]))
        L.mete(f[5])
        self._reloj.value, self._ref.value, self._a8.value, self._lin.value, self._tlin.value, self._ncua.value = f[6:12]
        self.pintada[:], self.cuadro[:], self.teclas[:] = f[12], f[13], f[15]
        self.palanca[:] = f[14]
        self._npsg.value, self._mal.value = 0, -1
        return self

    def pulsa(self, *teclas):
        self.teclas[:] = bytes([0xFF]) * 16
        for t in teclas:
            f, b = TECLA[t] if isinstance(t, str) else t
            self.teclas[f] &= ~(1 << b) & 0xFF

    def al_psg(self, vacia=True):
        """[(ciclo, registro, valor)] desde la ultima vez. El registro 16 es el altavoz de las teclas."""
        v = [(x >> 16, x >> 8 & 255, x & 255) for x in self._esc[:self._npsg.value]]
        if vacia:
            self._npsg.value = 0
        return v

    def w(self, a):
        return self.mem[a] | self.mem[a + 1] << 8

    def indices(self):
        import pantalla
        return pantalla.indices(self.vram, self.vr)

    def imagen(self, escala=1):
        import pantalla
        return pantalla.a_imagen(self.indices(), escala)


if __name__ == "__main__":
    import time
    t = time.time()
    g = Maquina().menu()
    print("cargados %d bytes de cinta; pc=%04X, a los %.1f s de maquina (sin contar la cinta); ha costado %.1f s" % (g.leidos, g.pc, g.ciclos / HZ, time.time() - t))
