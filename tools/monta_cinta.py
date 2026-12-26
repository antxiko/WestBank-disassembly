#!/usr/bin/env python3
"""La cinta (un fichero .cas), en las dos direcciones.

  prepara   de la cinta a los binarios que se desensamblan, y sus bloques a work/cinta con su manifest.json:
              cargador.raw  el BIN "loader", 0xD73C-0xD9E7: pone RAM en las cuatro paginas, lee los cuatro bloques que siguen y arranca el juego
              portada.raw   el primer bloque sin cabecera, 0x88B8-0xB91B: la pantalla de carga
              arranque.raw  0x0320-0x1E07: lo primero que se ejecuta del juego, el zumbador y los colores
              msx.raw       0x2F00-0x3A53: el volcado a la pantalla, el teclado y el mando del MSX
              juego.raw     0x5B00-0xFFEF: el juego
  monta     de lo ensamblado (work/monta/*.bin) y src/cargador.bas a la cinta entera, y mira que su sha256 es el de la original

Los tres ultimos bloques se leen seguidos en 0x0320-0xCE4B. La rutina de 0x0320 sube 0x295C-0xCE4B a 0x5B00-0xFFEF y 0x1E08-0x295B a
0x2F00-0x3A53; los listados van donde quedan.
"""
import hashlib
import json
import os
import struct
import sys
from functools import reduce

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")
CAS = os.path.join(RAIZ, "westbank.cas")
SHA = "3176304f02c20184f6e3c4f77289a2cd6e4e3310c1bde8fcb41ecdda19dac392"
SINCRO = bytes.fromhex("1FA6DEBACC137D74")
CARGADOR = 0xD73C
# donde se lee cada bloque sin cabecera y cuantos bytes (los que pide el cargador en 0xD75A, 0xD781, 0xD78D y 0xD799)
BLOQUES = ((0x88B8, 0x3064), (0x0320, 0x3CE0), (0x4000, 0x4000), (0x8000, 0x4E4C))
# modulo: (donde se ejecuta, bytes); el orden es el de la cinta
JUEGO = (("arranque", 0x0320, 0x1AE8), ("msx", 0x2F00, 0x0B54), ("juego", 0x5B00, 0xA4F0))
NOMBRES = ("01_WESTB1_cabecera", "02_WESTB1", "03_loader_cabecera", "04_loader", "05_portada", "06_juego1", "07_juego2", "08_juego3")


def lee_todo(r):
    with open(r, "rb") as f:
        return f.read()


def escribe(r, d):
    with open(r, "wb") as f:
        f.write(d)


def paridad(d):
    return reduce(lambda x, y: x ^ y, d, 0)


def bloques(d):
    """Lo que hay detras de cada sincronia, con su relleno."""
    p, i = [], d.find(SINCRO)
    while i >= 0:
        p.append(i)
        i = d.find(SINCRO, i + 8)
    p.append(len(d))
    return [d[a + 8:b] for a, b in zip(p, p[1:])]


def trozos(d):
    """Los modulos, sacados de la cinta."""
    b = bloques(d)
    m = {"cargador": b[3][6:6 + 0x2AC], "portada": b[4][1:1 + BLOQUES[0][1]]}
    todo, k = b"".join(x[1:1 + n] for x, (_a, n) in zip(b[5:], BLOQUES[1:])), 0
    for nom, _org, n in JUEGO:
        m[nom] = todo[k:k + n]
        k += n
    return m


def prepara():
    d = lee_todo(CAS)
    c = os.path.join(W, "cinta")
    os.makedirs(c, exist_ok=True)
    man, pos = [], 0
    for n, b in zip(NOMBRES, bloques(d)):
        escribe(os.path.join(c, n + ".bin"), b)
        man.append({"fichero": n + ".bin", "posicion": pos, "bytes": len(b), "sha256": hashlib.sha256(b).hexdigest()})
        pos += 8 + len(b)
    with open(os.path.join(c, "manifest.json"), "w", encoding="utf-8", newline="\n") as f:
        json.dump({"cinta": "westbank.cas", "sha256": hashlib.sha256(d).hexdigest(), "bloques": man}, f, indent=1)
    for n, x in trozos(d).items():
        escribe(os.path.join(W, n + ".raw"), x)


def monta(c):
    """La cinta entera, con los binarios de la carpeta c. Cada bloque se rellena con ceros hasta un multiplo de 8, menos el ultimo."""
    lee = lambda f: lee_todo(os.path.join(c, f + ".bin"))
    bas, carga = lee_todo(os.path.join(RAIZ, "src", "cargador.bas")), lee("cargador")
    todo, k = b"".join(lee(n) for n, _o, _t in JUEGO), 0
    b = [b"\xEA" * 10 + b"WESTB1", bas + b"\x1a" * (256 - len(bas)), b"\xD0" * 10 + b"loader",
         struct.pack("<HHH", CARGADOR, CARGADOR + len(carga) - 1, CARGADOR) + carga]
    partes = [lee("portada")]
    for _a, n in BLOQUES[1:]:
        partes.append(todo[k:k + n])
        k += n
    b += [b"\0" + x + bytes([paridad(x)]) for x in partes]            # la marca 0, los datos y el XOR de todos, como en las cintas del Spectrum
    t = b"".join(SINCRO + x + bytes(-len(x) % 8) for x in b)
    return t[:len(t) - -len(b[-1]) % 8]                               # el ultimo va sin relleno


def main():
    if sys.argv[1] == "prepara":
        prepara()
        return 0
    t = monta(sys.argv[2])
    h = hashlib.sha256(t).hexdigest()
    print("  cinta: %d bytes  %s  %s" % (len(t), h, "IDENTICA a la original" if h == SHA else "DISTINTA"))
    return h != SHA


if __name__ == "__main__":
    sys.exit(main())
