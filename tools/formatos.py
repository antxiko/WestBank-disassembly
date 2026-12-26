#!/usr/bin/env python3
"""Los datos de West Bank, sacados de la cinta y puestos en las direcciones donde los usa el juego. Sin numpy ni PIL."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import monta_cinta  # noqa: E402

ORG = {"cargador": 0xD73C, "portada": 0x88B8, "arranque": 0x0320, "msx": 0x2F00, "juego": 0x5B00}


class Memoria:
    """La memoria con el juego recien arrancado (arranque.asm, msx.asm y juego.asm); la pantalla de carga va aparte."""

    def __init__(self):
        t = monta_cinta.trozos(monta_cinta.lee_todo(monta_cinta.CAS))
        self.m = bytearray(65536)
        for n, org, _t in monta_cinta.JUEGO:
            self.m[org:org + len(t[n])] = t[n]
        self.portada = t["portada"]
        for k in range(30):                                      # 0x34AE: 200.000 puntos menos, o 000100
            a = 0x6200 + 6 * k
            if self.m[a] < 0x32:
                self.m[a:a + 6] = b"000100"
            else:
                self.m[a] -= 2

    def b(self, a, n=None):
        return self.m[a] if n is None else bytes(self.m[a:a + n])

    def w(self, a):
        return self.m[a] | self.m[a + 1] << 8


M = Memoria()
# nombre: (figura al salir, figura al sacar, cayendo, en el suelo)
FIGURAS = {"bandolero": (0x00, 0x00, 0x01, 0x02), "hombre": (0x03, 0x04, 0x06, 0x07), "mujer": (0x0A, 0x0B, 0x0D, 0x0E), "grande": (0x08, 0x08, 0x09, 0x07),
           "bigote": (0x10, 0x0F, 0x11, 0x02), "negro": (0x12, 0x13, 0x14, 0x02), "flaco": (0x15, 0x16, 0x17, 0x02), "alto": (0x18, 0x19, 0x1A, 0x02),
           "traje": (0x24, 0x25, 0x26, 0x27)}
PISTOLEROS = {"bigote": 0xD0C1, "negro": 0xD0D7, "flaco": 0xD0ED, "alto": 0xD103, "grande": 0xD119}


def texto(a):
    """Un texto acabado en 0xFF."""
    t = ""
    while M.b(a) != 0xFF:
        t += chr(M.b(a))
        a += 1
    return t


TEXTOS = (0xFEEA, 0xFEF4, 0xFEFC, 0xFF06, 0xFF11, 0xFF19, 0xFF34, 0x6492, 0x64AC, 0x64B3, 0x64BA, 0xC655, 0xC64D, 0xC622, 0xC765, 0xC784, 0xC7A3,
          0xFB78, 0xFBB5)


def records():
    """[(nombre, puntos)] como quedan al arrancar."""
    return [(M.b(0x6000 + 16 * k, 16).decode("ascii").rstrip(), int(M.b(0x6200 + 6 * k, 6))) for k in range(30)]


def disparo(a):
    """Las dos partes de un disparo: (vueltas, pulsos, largo, silencio)."""
    return [tuple(M.b(a + 4 * k, 4)) for k in range(2)]


def espera(fase, empieza=1):
    """La espera de la vuelta (0xCE1C) en esa fase, empezando por la 1, la 3 o la 6. Se le quitan 64 cada vez que se llama a 0xC941."""
    n = {1: 0, 3: 3, 6: 6}[empieza]                              # las veces, hasta jugar la primera
    n += min(fase, 9) - empieza
    for d in range(10, fase):                                    # desde la 10, detras de cada una de las siete primeras de cada dia
        n += (d - 10) % 9 < 7
    v = 0x500
    for _ in range(n):
        v = v - 0x40 or 0x40
    return v


if __name__ == "__main__":
    for a in TEXTOS:
        print("%04X %s" % (a, texto(a)))
    for k, (n, p) in enumerate(records()):
        print("%2d %-16s %6d" % (k + 1, n, p))
