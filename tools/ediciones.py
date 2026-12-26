#!/usr/bin/env python3
"""Compara esta cinta con las otras copias y ediciones del juego que haya en una carpeta (.cas, .tsx y .rom). Solo lee.

Uso: ediciones.py <carpeta>
"""
import os
import re
import subprocess
import sys
import tempfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import monta_cinta as C  # noqa: E402
from formatos import M, ORG  # noqa: E402

RAIZ = C.RAIZ
FILTRO = r"west ?bank"                                             # las de revista con otro nombre lo llevan entre corchetes


def bloques(ruta):
    d = C.lee_todo(ruta)
    if ruta.lower().endswith(".cas"):
        return C.bloques(d)
    with tempfile.TemporaryDirectory(dir=os.path.join(RAIZ, "work")) as t:
        subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "tsx_parse.py"), ruta, t], check=True, stdout=subprocess.DEVNULL)
        n = sorted((x for x in os.listdir(t) if x.startswith("block")), key=lambda x: int(re.sub(r"\D", "", x)))
        return [C.lee_todo(os.path.join(t, x)) for x in n]


def en_memoria(k):
    """Direccion donde se ejecuta el byte k de los tres bloques del juego."""
    for nom, _o, n in C.JUEGO:
        if k < n:
            return ORG[nom] + k
        k -= n


def tramos(v, junta=4):
    t = []
    for a in v:
        if t and 0 <= a - t[-1][1] <= junta:
            t[-1][1] = a
        else:
            t.append([a, a])
    return t


def cinta(ruta):
    b = bloques(ruta)
    for x in b:
        if b"LOAD" in x[:300].upper() and b"\r\n" in x[:300]:
            print("   BASIC: " + x[:250].replace(b"\x1a", b"").decode("latin-1").replace("\r\n", " / "))
    propios = C.bloques(C.lee_todo(C.CAS))
    juego = b"".join(x[1:1 + n] for x, (_a, n) in zip(propios[5:], C.BLOQUES[1:]))
    suyos = []
    for nom, ref, n in [("cargador", propios[3], 690)] + [("bloque %d" % (i + 1), propios[4 + i], m + 2) for i, (_a, m) in enumerate(C.BLOQUES)]:
        q = [x for x in b if n <= len(x) < n + 8]
        if not q:
            print("   %s: no esta" % nom)
            suyos.append(None)
            continue
        x = min(q, key=lambda y: sum(p != r for p, r in zip(y[:n], ref[:n])))
        d = sum(p != r for p, r in zip(x[:n], ref[:n]))
        print("   %s: %s" % (nom, "igual" if not d else "%d bytes distintos" % d))
        suyos.append(x)
        if nom == "cargador" and d:
            print("      " + " ".join("%04X:%s->%s" % (0xD736 + k, ref[k:k + 1].hex(), x[k:k + 1].hex()) for k in range(n) if ref[k] != x[k])[:600])
    if all(x is not None for x in suyos[2:]):
        otro = b"".join(x[1:1 + n] for x, (_a, n) in zip(suyos[2:], C.BLOQUES[1:]))
        dif = {en_memoria(k): k for k in range(len(juego)) if juego[k] != otro[k]}
        for a, z in tramos(sorted(dif)):
            k = dif[a]
            v, w = juego[k:k + z - a + 1], otro[k:k + z - a + 1]
            lee = lambda s: "".join(chr(c) if 32 <= c < 127 else "." for c in s)
            print("      %04X-%04X  %s -> %s   %s -> %s" % (a, z, v[:12].hex(" "), w[:12].hex(" "), lee(v), lee(w)))
    raros = [len(x) for x in b if not any(n <= len(x) < n + 8 for n in (16, 256, 690, 0x3066, 0x3CE2, 0x4002, 0x4E4E))]
    print("   otros bloques:", raros)


def rom(ruta):
    v = C.lee_todo(ruta)
    print("   %d bytes; empieza por %s" % (len(v), v[:16].hex(" ")))
    for nom in ("arranque", "msx", "juego"):
        x = C.trozos(C.lee_todo(C.CAS))[nom]
        t = [k for k in range(0, len(x) - 63, 64) if len(set(x[k:k + 64])) > 4]
        print("   %s: %d de %d trozos de 64 bytes estan dentro" % (nom, sum(x[k:k + 64] in v for k in t), len(t)))
    for m in re.finditer(rb"[A-Z][A-Z0-9 .,!'?]{9,}", v):
        if m.group() not in bytes(M.m) and re.search(rb"[AEIOU]", m.group()):
            print("      %05X  %s" % (m.start(), m.group().decode()))


def main():
    for r, _c, fs in os.walk(sys.argv[1]):
        for n in sorted(fs):
            if re.search(FILTRO, n.lower()) and n.lower().endswith((".cas", ".tsx", ".rom")):
                print("== " + n)
                (rom if n.lower().endswith(".rom") else cinta)(os.path.join(r, n))


if __name__ == "__main__":
    main()
