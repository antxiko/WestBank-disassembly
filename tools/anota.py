#!/usr/bin/env python3
"""Hace src/<modulo>.notes con lo escrito a mano (src/*.mano) y los nombres de las variables (src/variables.txt).

  - una linea "= direccion a|b||c" reparte comentarios entre las instrucciones que siguen a esa direccion.
  - una linea "0f1a texto" comenta la instruccion de esa direccion.
  - lo que queda sin comentar y llama a una rutina lleva lo que hace esa rutina; lo que lee o escribe una variable, su nombre; lo que va con
    IX, el campo de la ficha de la puerta o del pistolero del duelo.
  - los textos, las posiciones en la pantalla, los tamanos, las pausas y los accesos al VDP y al teclado se comentan solos.
  - las etiquetas de dentro de una rutina se llaman como ella, con un numero.

Deja tambien en work/ los nombres de cada listado para los demas (arranque.sym, msx_otros.sym y juego.sym).
Uso: anota.py [--repasa modulo]    con --repasa escribe cada comentario al lado de su instruccion
"""
import json
import os
import re
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
from z80trace import Tracer  # noqa: E402

S, W = os.path.join(RAIZ, "src"), os.path.join(RAIZ, "work")
ORG = {"cargador": 0xD73C, "portada": 0x88B8, "arranque": 0x0320, "msx": 0x2F00, "juego": 0x5B00}
CORREN = ("arranque", "msx", "juego")                            # los que estan a la vez en la memoria
SIMBOLOS = {"arranque": "arranque.sym", "msx": "msx_otros.sym", "juego": "juego.sym"}
PUERTA = {0: "su hueco en la lista de rutinas", 1: "y byte alto", 2: "su ficha de tiempos", 3: "y byte alto", 4: "que pasa si le disparan", 5: "y byte alto",
          6: "decenas de puntos por sumar", 7: "centenas de puntos por sumar", 8: "1: por esta puerta ha entrado dinero", 9: "pasos que faltan para que se abra",
          0x0A: "los tiempos del pistolero cuando le den", 0x0B: "y byte alto", 0x0C: "los tiempos del pistolero al salir", 0x0D: "y byte alto"}
DUELISTA = {0: "1: acaban de dispararle", 1: "pasos que tarda en sacar", 2: "pasos que tarda en disparar", 3: "que duelista es: 1, 2 o 3", 4: "donde se escriben sus puntos",
            5: "y byte alto", 6: "", 7: "centenas de puntos por sumar", 8: "1: en pie", 9: "en que esta", 0x0A: "su figura quieto", 0x0B: "su figura sacando",
            0x0C: "su figura al caer", 0x0D: "1: el disparo ya se ha contado", 0x0E: "pasos en el aire", 0x0F: "pasos en el suelo", 0x10: "pasos antes de poder darle",
            0x19: "en pie el segundo", 0x2A: "en pie el tercero"}
PUNTOS = {k: "la cifra %d de los puntos" % (k + 1) for k in range(6)}
IX = [(0xC422, 0xC6F0, DUELISTA), (0xCAF0, 0xCDF7, PUERTA), (0xCE21, 0xDAEF, PUERTA), (0xFC09, 0xFC67, PUNTOS)]
SONIDO = {0: "vueltas", 1: "pulsos por vuelta", 2: "largo del pulso", 3: "silencio"}
IX.append((0x654F, 0x6580, SONIDO))


class Modulo:
    def __init__(self, m):
        with open(os.path.join(W, m + ".raw"), "rb") as f:
            self.raw = f.read()
        self.org = ORG[m]
        with open(os.path.join(W, m + ".trace.json"), encoding="utf-8") as f:
            self.tr = json.load(f)
        self.t = Tracer(self.raw, self.org)
        self.ins, self.dentro = [], {}
        for k, a, b in self.tr["blocks"]:
            while k == "c" and a < b:
                n = self.t.ilen(a)
                if not n:
                    break
                self.ins.append(a)
                for i in range(n):
                    self.dentro[a + i] = a
                a += n
        self.k = {a: i for i, a in enumerate(self.ins)}

    def b(self, a, i=0):
        return self.raw[a - self.org + i]

    def oper(self, a):
        """La direccion de 16 bits que lleva la instruccion, si lleva."""
        n, op = self.t.ilen(a), self.b(a)
        if n == 3 and op not in (0xDD, 0xFD):
            return self.t.word(a + 1)
        if n == 4 and (op == 0xED or (op in (0xDD, 0xFD) and self.b(a, 1) in (0x21, 0x22, 0x2A))):
            return self.t.word(a + 2)
        return None


def lee(n):
    p = os.path.join(S, n + ".mano")
    if not os.path.exists(p):
        return []
    with open(p, encoding="utf-8") as f:
        return [x.rstrip("\n") for x in f if x.strip() and not x.startswith("#")]


def reparte(lineas, mod, nombre):
    com, resto = {}, []
    for ln in lineas:
        if ln.startswith("= "):
            _i, a, t = ln.split(" ", 2)
            a = int(a, 16)
            if a not in mod.k:
                raise SystemExit("%s: %04X no es el principio de una instruccion: %s" % (nombre, a, ln))
            for i, c in enumerate(t.split("|")):
                if c.strip():
                    com[mod.ins[mod.k[a] + i]] = c.strip()
        elif re.match(r"[0-9a-f]{4} ", ln):
            a, c = int(ln[:4], 16), ln[5:].strip()
            if a not in mod.k:
                raise SystemExit("%s: no es el principio de una instruccion: %s" % (nombre, ln))
            com[a] = c
        else:
            resto.append(ln)
    return resto + ["C 0x%04x %s" % (a, t) for a, t in sorted(com.items())]


def variables():
    v = {}
    with open(os.path.join(S, "variables.txt"), encoding="utf-8") as f:
        for ln in f:
            if ln.strip() and not ln.startswith("#"):
                a, t = ln.rstrip("\n").split(" ", 1)
                v[int(a, 16)] = t
    return v


def corta(t):
    """La primera frase de lo que hace una rutina, para decirla donde se llama."""
    if t.startswith("Texto: "):
        return '"%s"' % t[7:].split(", con ")[0]
    t = re.split(r"[.:;(]", t)[0].strip()
    return (t[0].lower() + t[1:] if t[1:2].islower() else t) if t else ""


FIGURA = ["el bandolero", "el bandolero, cayendo", "caido, el sombrero encima", "el hombre", "el hombre, manos arriba", "el hombre, y el bandolero detras", "el hombre, cayendo",
          "caido", "el bandolero grande", "el bandolero grande, cayendo", "la mujer", "la mujer, manos arriba", "la mujer, y el bandolero detras", "la mujer, cayendo",
          "la mujer, caida", "el del bigote, sacando", "el del bigote", "el del bigote, cayendo", "el de negro", "el de negro, sacando", "el de negro, cayendo", "el flaco",
          "el flaco, sacando", "el flaco, cayendo", "el alto", "el alto, sacando", "el alto, cayendo", "siete sombreros", "seis sombreros", "cinco sombreros",
          "cuatro sombreros", "tres sombreros", "dos sombreros", "un sombrero", "la bomba en la cabeza", "la bolsa en la cabeza", "el del traje, con la bolsa",
          "el del traje, con la pistola", "el del traje, cayendo", "el del traje, caido"]
CON_FIGURA = (0x643A, 0x6427, 0xD6D1, 0xD6DF, 0xD6ED, 0xC661)


def zx(v):
    """Fila y columna de una direccion de la pantalla del Spectrum."""
    f = (v >> 8 & 0x18) | (v >> 5 & 7)
    return "fila %d, columna %d" % (f, v & 31) + (", linea %d" % (v >> 8 & 7) if v >> 8 & 7 else "")


def automatico(m, mod, hechos, va, rutinas, datos, lineas):
    out = []
    n16 = lambda a: mod.b(a, 1) | mod.b(a, 2) << 8
    escribe = {}
    for a in mod.ins:                                             # las instrucciones que otra cambia
        v = mod.oper(a)
        if v in mod.dentro and v != mod.dentro[v] and (mod.b(a) in (0x32, 0x22) or (mod.b(a) == 0xED and mod.b(a, 1) in (0x43, 0x53))):
            escribe.setdefault(mod.dentro[v], []).append(a)

    def llama(i, tope=6):
        for j in range(i + 1, min(i + 1 + tope, len(mod.ins))):
            if mod.b(mod.ins[j]) in (0xCD, 0xC3):
                return n16(mod.ins[j])
            if mod.b(mod.ins[j]) in (0xC9, 0x18, 0x10):
                return None
        return None
    propias = {int(x.split()[1], 16) for x in lineas if x[0] == "L"}
    COPIA, TEXTO = (0x30A5, 0x5B92, 0xD5E6, 0xC3B7, 0xD5FA, 0x310F, 0xF9C3, 0xC071), (0x5B80, 0xCBD2, 0xFEE4, 0xC6A7)
    alto = False
    for i, a in enumerate(mod.ins):
        op, n, c = mod.b(a), mod.t.ilen(a), None
        op2 = mod.b(a, 1) if n > 1 else 0
        sig = mod.ins[i + 1] if i + 1 < len(mod.ins) else a
        v = mod.oper(a)
        salto = op in (0xC3, 0xCD) or (op & 0xC7) in (0xC2, 0xC4)
        relativo = sig + mod.t._s8(op2) if op in (0x18, 0x20, 0x28, 0x30, 0x38, 0x10) else None
        guarda = op in (0x32, 0x22) or (op == 0xED and op2 in (0x43, 0x53, 0x73)) or (op in (0xDD, 0xFD) and op2 == 0x22)
        if op == 0x06 and mod.b(sig) == 0x76:
            c = "%d cuadros" % (op2 or 256)
        elif op == 0x06 and mod.b(sig) == 0xCD and n16(sig) == 0xCD64:
            c = "%d cuadros" % (op2 or 256)
        elif op == 0x3E and op2 < 40 and m == "juego" and llama(i, 2) in CON_FIGURA:
            c = "figura 0x%02X: %s" % (op2, FIGURA[op2])
        elif op == 0x76:
            c = "espera al cuadro siguiente"
        elif op in (0x21, 0x11) and m == "juego" and 0x4000 <= n16(a) < 0x5800 and llama(i) in COPIA + TEXTO:
            c = zx(n16(a))
        elif op == 0x01 and m == "juego" and llama(i) in COPIA:
            c = "%d lineas y %d columnas" % (mod.b(a, 2), mod.b(a, 1))
        elif op == 0x01 and m == "juego" and llama(i) in TEXTO:
            c = "colores %d" % (mod.b(a, 1) & 7)
        elif salto and v in rutinas and not (op != 0xCD and v <= a and v in propias and a - v < 0x100):
            c = rutinas[v]
        elif relativo is not None and relativo > a and relativo in propias and op != 0x10:
            c = rutinas.get(relativo)
        elif 0xD49E <= a < 0xDAEF and op == 0xC0 and mod.b(mod.ins[i - 1]) == 0x32 and mod.b(mod.ins[i - 2]) == 0x3D:
            c = "aun faltan pasos"
        elif 0xD49E <= a < 0xDAEF and op == 0x34:
            c = "a lo siguiente"
        elif op in (0xC2, 0x20) and mod.b(mod.ins[i - 1]) == 0xB1 and mod.b(mod.ins[i - 3]) == 0x0B:
            c = "hasta que BC llegue a 0"
        elif op == 0xD3 and op2 == 0x98:
            c = "a la VRAM"
        elif op == 0xDB and op2 == 0x98:
            c = "lee de la VRAM"
        elif op == 0xD3 and op2 == 0x99:
            ant2 = mod.ins[i - 1] if i else a
            dos = [mod.ins[k] for k in range(i + 1, min(i + 4, len(mod.ins)))]
            r = next((mod.b(k, 1) for k in dos if mod.b(k) == 0x3E and mod.b(k, 1) >= 0x80), None)
            if mod.b(ant2) == 0x3E and mod.b(ant2, 1) >= 0x80:
                c, alto = "al registro %d del VDP" % (mod.b(ant2, 1) & 7), False
            elif not alto and r is not None:
                c = "para el registro %d del VDP" % (r & 7)
            else:
                alto = not alto
                c = "direccion de la VRAM, byte bajo" if alto else "y byte alto"
        elif op == 0xD3 and op2 == 0xAA:
            c = "la fila del teclado"
        elif op == 0xDB and op2 == 0xA9:
            c = "sus teclas: 0, pulsada"
        elif op == 0xDD and n >= 3 and op2 not in (0x21, 0x22, 0x2A) and m == "juego":
            t = next((t for x, y, t in IX if x <= a < y), None)
            c = t.get(mod.b(a, 2)) if t else None
        elif v is not None and not salto and v in va:
            c = ("guarda " if guarda else "") + va[v]
        elif v is not None and not salto and not guarda and v in datos:
            c = datos[v]
        elif v is not None and not salto and not guarda and op in (0x21, 0x11, 0x01) and v in rutinas and v >= 0x3000:
            c = "la rutina que " + rutinas[v]
        elif guarda and v in mod.dentro and v != mod.dentro[v]:
            c = "escribe dentro de la instruccion de 0x%04X" % mod.dentro[v]
        elif op == 0xED and op2 == 0xB0:
            ant = [mod.ins[k] for k in range(max(0, i - 4), i)]
            bc = next((n16(k) for k in reversed(ant) if mod.b(k) == 0x01), None)
            ll = next((k for k in reversed(ant) if mod.b(k) in (0x36, 0x77)), None)
            if bc:
                c = "llena %d bytes" % (bc + 1) if ll is not None else "copia %d bytes" % bc
        elif op == 0x10 and sig - 2 == a and mod.b(a, 1) in (0xFD, 0xFE):
            c = "la espera"
        if a in escribe and "lo escribe" not in (hechos.get(a) or ""):
            t = "el numero lo escribe " + " o ".join("0x%04X" % x for x in escribe[a][:2])
            if a in hechos:
                hechos[a] += "; " + t
            else:
                c = (c + "; " if c else "") + t
        if c and a not in hechos:
            out.append("C 0x%04x %s" % (a, c))
    return out


def etiquetas(mod, lineas):
    """Las etiquetas sin nombre: el de la rutina que las precede y un numero."""
    con = {int(x.split()[1], 16): x.split()[2] for x in lineas if x[0] == "L"}
    usados, out, base, n, ent = set(con.values()), [], None, 0, set(mod.tr["entries"])
    for a in mod.ins:
        if a in con:
            base, n = con[a], 0
        elif a in ent and base:
            n += 1
            while "%s_%d" % (base, n) in usados:
                n += 1
            out.append("L 0x%04x %s_%d" % (a, base, n))
            usados.add("%s_%d" % (base, n))
    return out


def main():
    rep = sys.argv[2] if "--repasa" in sys.argv else None
    va = variables()
    mods = {m: Modulo(m) for m in ORG}
    L = {m: reparte(lee(m), mods[m], m) for m in ORG}
    # la tabla de saltos de 0xCBB4 se copia a 0x5B80: sus entradas, con el nombre de aquello a lo que saltan
    TABLA = {0x5B80: 0xCBD2, 0x5B83: 0xCC5A, 0x5B8C: 0xCDDC, 0x5B8F: 0xD5B0, 0x5B92: 0xD5E6, 0x5B95: 0xD5FA, 0x5B98: 0xCD90}
    rut, dat, nom = {}, {}, {}
    for m in CORREN:
        for x in L[m]:
            p = x.split(" ", 3)
            if p[0] == "L":
                nom[int(p[1], 16)] = (p[2], m)
                if len(p) > 3:
                    rut[int(p[1], 16)] = corta(p[3])
            elif p[0] == "D":
                dat[int(p[1], 16)] = corta(p[3].split(" ", 1)[1])
    for a, b in TABLA.items():
        rut[a] = rut.get(b, "")
    rut[0x5B88] = "lee el teclado o el mando"
    for m in ORG:
        mod = mods[m]
        hechos = {int(x.split()[1], 16): x.split(" ", 2)[2] for x in L[m] if x[0] == "C"}
        juntos = m in CORREN
        extra = automatico(m, mod, hechos, va if juntos else {}, rut if juntos else {}, dat if juntos else {}, L[m])
        if not juntos:
            propias = {int(x.split()[1], 16): corta(x.split(" ", 3)[3]) for x in L[m] if x[0] == "L" and len(x.split(" ", 3)) > 3}
            extra = automatico(m, mod, hechos, {}, propias, {}, L[m])
        L[m] = [x for x in L[m] if x[0] != "C"] + ["C 0x%04x %s" % x for x in sorted(hechos.items())] + extra
        L[m] += etiquetas(mod, L[m])
        if rep == m:
            com = {int(x.split()[1], 16): x.split(" ", 2)[2] for x in L[m] if x[0] == "C"}
            no = {int(x.split()[1], 16): " ".join(x.split(" ", 3)[2:]) for x in L[m] if x[0] == "L"}
            with open(os.path.join(S, m + ".asm"), encoding="utf-8") as f:
                for ln in f:
                    k = re.match(r"^\t(.*?)\t+;([0-9a-f]{4})", ln)
                    if k:
                        a = int(k.group(2), 16)
                        if a in no:
                            print("--", no[a])
                        print("%s %-26s %s" % (k.group(2), k.group(1).replace("\t", " "), com.get(a, "")))
            return
        with open(os.path.join(S, m + ".notes"), "w", encoding="utf-8", newline="\n") as f:
            f.write("# Generado por tools/anota.py a partir de src/*.mano. No se edita.\n" + "\n".join(L[m]) + "\n")
    for m, n in SIMBOLOS.items():
        with open(os.path.join(W, n), "w", encoding="utf-8", newline="\n") as f:
            f.write("; hecho por tools/anota.py\n")
            for a, (x, d) in sorted(nom.items()):
                if d != m:
                    f.write("%s: equ 0x%04x ; en %s.asm\n" % (x, a, d))
            if m == "juego":
                for a, b in TABLA.items():
                    f.write("%s: equ 0x%04x ; por la tabla de saltos\n" % (nom[b][0] if b in nom else "tabla", a))
                f.write("lee_mando: equ 0x5b88 ; por la tabla de saltos\n")


if __name__ == "__main__":
    main()
