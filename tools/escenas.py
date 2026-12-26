#!/usr/bin/env python3
"""Los GIF: el juego ejecutado (tools/maquina.py) y las imagenes que pinta el haz, a su ritmo (50 cuadros por segundo), con las teclas pulsadas por el
guion. Para llegar a cada escena se escribe en la memoria la situacion de partida; TOCADO dice que en cada una.

Uso: escenas.py carpeta [escena ...]
"""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pantalla  # noqa: E402
import partida as P  # noqa: E402
from maquina import VUELTA, Maquina  # noqa: E402

BASE = {}


def en_el_banco(fase=1):
    """El juego en el banco, con las puertas cerradas. Se guarda la foto para no repetir la carga."""
    g = BASE.get("g") or BASE.setdefault("g", Maquina().menu())
    BASE.setdefault("menu", g.guarda())
    if fase not in BASE:
        g.vuelve(BASE["menu"])
        P.empieza(g, fase)
        BASE[fase] = g.guarda()
    g.vuelve(BASE[fase])
    g.pulsa()
    return g


def en_el_menu():
    en_el_banco()
    g = BASE["g"].vuelve(BASE["menu"])
    g.pulsa()
    return g


class Camara:
    def __init__(self, g, borde=0):
        self.g, self.im, self.t, self.k, self.borde = g, [], [], 0, borde   # borde: puntos de borde que se ven alrededor

    def foto(self):
        i = np.frombuffer(bytes(self.g.cuadro), np.uint8).reshape(192, 256)
        if self.borde:
            i = np.pad(i, self.borde, constant_values=self.g.vr[7] & 15 or 1)
        if not self.im or (i != self.im[-1]).any():
            self.im.append(i.copy())
            self.t.append(self.k)
        self.k += 1

    def cuadros(self, n):
        for _ in range(n):
            self.g.un_cuadro()
            self.foto()

    def hasta(self, *pcs, tope=20000):
        """Hasta que el juego pase por una de esas direcciones."""
        for _ in range(tope):
            r = self.g.un_cuadro(*pcs)
            if r is not None and r in pcs:
                return r
            self.foto()
        raise RuntimeError("no llega a " + " ".join("%04X" % p for p in pcs))

    def vueltas(self, n=1):
        for _ in range(n):
            self.hasta(VUELTA)
            P.quietas(self.g)

    def guarda(self, ruta, escala=2, cola=1.0):
        """El GIF cuenta en centesimas y un cuadro son dos."""
        t = [2 * k for k in self.t] + [2 * self.k + int(100 * cola)]
        ims = [pantalla.a_imagen(i, escala) for i in self.im]
        ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=[10 * (b - a) for a, b in zip(t, t[1:])], loop=0, disposal=1, optimize=False)
        print("%-26s %5d imagenes %6.1f s %6d KB" % (os.path.basename(ruta), len(ims), t[-1] / 100, os.path.getsize(ruta) // 1024), flush=True)


# ------------------------------------------------------------------ el menu y los rotulos
def menu():
    g = en_el_menu()
    c = Camara(g)
    c.cuadros(60)
    for t in ("2", "1"):
        g.pulsa(t)
        c.cuadros(12)
        g.pulsa()
        c.cuadros(50)
    return c


def elegir(tecla):
    g = en_el_menu()
    c = Camara(g)
    g.pulsa("N")
    c.hasta(0x63E5)
    g.pulsa()
    c.cuadros(50)
    g.pulsa(tecla)
    c.hasta(0x6430)
    g.pulsa()
    c.hasta(VUELTA)
    P.quietas(g)
    c.cuadros(50)
    return c


def empezar():
    g = en_el_menu()
    c = Camara(g)
    c.cuadros(30)
    g.pulsa("0")
    c.hasta(0xC7F9)
    g.pulsa()
    c.hasta(VUELTA)
    P.quietas(g)
    c.cuadros(50)
    return c


def correr_puertas():
    """Tres puertas a la derecha con la P y cuatro a la izquierda con la O."""
    g = en_el_banco()
    c = Camara(g)
    c.vueltas(2)
    for t, n in (("P", 3), ("O", 4)):
        g.pulsa(t)
        for _ in range(n):
            c.hasta(0xD448, tope=300)
        g.pulsa()
        c.vueltas(3)
    return c


# ------------------------------------------------------------------ quien sale por la puerta
def alguien(quien, sorteo=None, tiros=(), puerta=1, fase=1, cola=3):
    """Sale quien se diga; tiros: en que vuelta, contando desde que sale, se le dispara."""
    g = en_el_banco(fase)
    c = Camara(g, 16 if (quien, sorteo) == ("sombreros", 1) else 0)   # la bomba hace parpadear el borde
    c.vueltas(2)
    P.saca(g, quien, puerta, sorteo)
    n = 0
    while g.w(P.HUECO[puerta]) or n < 2:
        n += 1
        g.pulsa(*(P.TIROS[puerta],) if n in tiros else ())
        r = c.hasta(0xCD47, 0xCD1B, VUELTA)
        P.quietas(g)
        if r != VUELTA:                                         # le han dado, o ha matado a un inocente
            g.pulsa()
            c.hasta(VUELTA)
            break
        assert n < 400
    g.pulsa()
    P.quietas(g)
    c.vueltas(cola)
    return c


SOMBREROS = range(40, 90, 6)
QUIENES = {  # nombre: (quien, lo que se sortea, vueltas en que se dispara)
    "bandolero_cae": ("bandolero", None, (60,)), "bandolero_dispara": ("bandolero", None, ()),
    "sombreros_bolsa": ("sombreros", 0, SOMBREROS), "sombreros_bomba": ("sombreros", 1, SOMBREROS), "sombreros_se_va": ("sombreros", 0, ()),
    "hombre_paga": ("hombre", 0, ()), "hombre_asaltado": ("hombre", 1, (140,)), "hombre_muere": ("hombre", 0, (50,)),
    "mujer_paga": ("mujer", 0, ()), "mujer_asaltada": ("mujer", 1, (160,)), "mujer_muere": ("mujer", 0, (50,)),
    "traje_paga": ("traje", 0, ()), "traje_cae": ("traje", 1, (125,)), "traje_dispara": ("traje", 1, ()), "traje_inocente": ("traje", 0, (60,)),
    "bigote_cae": ("bigote", None, (105,)), "bigote_dispara": ("bigote", None, ()), "bigote_antes": ("bigote", None, (60,)),
    "negro_cae": ("negro", None, (90,)), "negro_dispara": ("negro", None, ()), "negro_antes": ("negro", None, (50,)),
    "flaco_cae": ("flaco", None, (72,)), "flaco_dispara": ("flaco", None, ()), "flaco_antes": ("flaco", None, (45,)),
    "alto_cae": ("alto", None, (56,)), "alto_dispara": ("alto", None, ()), "alto_antes": ("alto", None, (34,)),
    "grande_cae": ("grande", None, (45,)), "grande_dispara": ("grande", None, ())}


def tres_a_la_vez():
    """Las tres puertas abiertas: se tira a los dos bandoleros y se deja pagar al cliente."""
    g = en_el_banco()
    c = Camara(g)
    c.vueltas(2)
    P.saca(g, "bandolero", 0)
    c.vueltas(12)
    P.saca(g, "mujer", 1, 0)
    c.vueltas(12)
    P.saca(g, "bandolero", 2)
    n = 0
    while any(g.w(h) for h in P.HUECO):
        n += 1
        g.pulsa(*("1",) if n == 20 else ("3",) if n == 40 else ())
        c.vueltas()
    return c


def ultima_puerta():
    """Con once puertas pagadas, el cliente de la doce acaba la fase."""
    g = en_el_banco()
    g.mem[P.DINERO:P.DINERO + 12] = bytes([1, 0] + [1] * 10)
    g.llama(0xCCFB)
    P.vuelta(g)
    c = Camara(g)
    P.saca(g, "hombre", 1, 0)
    c.hasta(P.DUELO)
    c.hasta(0xC4C7)
    return c


# ------------------------------------------------------------------ el duelo
def duelo(plan, hasta_banco=False):
    """plan: por duelista, pasos que se esperan desde que se le puede dar; "antes": se le tira mientras esta quieto; "sacando": mientras saca; None: no se le tira."""
    g = en_el_banco()
    g.mem[P.LISTO] = 1
    g.hasta_pc(0xC3C0)
    c = Camara(g)
    c.hasta(P.EN_DUELO)
    llevan, hecho, n = [0, 0, 0], [False] * 3, 0
    while True:
        tecla = None
        for k in range(3):
            e = g.mem[0x5BC0 + 17 * k + 9]
            if hecho[k] or plan[k] is None or tecla is not None:
                continue
            if plan[k] == "antes":
                if e == 1 and n > 20:
                    tecla, hecho[k] = k, True
            elif plan[k] == "sacando":
                if e == 2:
                    tecla, hecho[k] = k, True
            elif e == 3:
                llevan[k] += 1
                if llevan[k] > plan[k]:
                    tecla, hecho[k] = k, True
        g.pulsa(*(P.TIROS[tecla],) if tecla is not None else ())
        r = c.hasta(P.EN_DUELO, 0xC690)
        n += 1
        if r == 0xC690:
            break
    g.pulsa()
    c.hasta(0xCAE7, 0xFB62)
    P.quietas(g)
    c.cuadros(25)
    return c


# ------------------------------------------------------------------ los finales
def estrella():
    """La vuelta de la fase 1 se cambia por la de la 18 (la que hay detras de 0xC90F) y la fase se da por acabada."""
    g = en_el_banco()
    g.mem[0xCA4A:0xCA4E] = bytes([8, 1, 2, 0])                  # la fase 18 del dia 2
    g.mem[0xCA58:0xCA5C] = b" 218"
    sp = g.z.sp
    while g.w(sp) != 0xC881:
        sp += 2
    g.mem[sp], g.mem[sp + 1] = 0x12, 0xC9
    g.mem[P.LISTO] = 1
    g.hasta_pc(P.DUELO)
    g.mem[P.VIDAS] = 5
    g.hasta_pc(0xC4F9)
    for k in range(3):
        g.mem[0x5BC0 + 17 * k + 8] = 0                          # el duelo, acabado
    g.hasta_pc(0xC690)
    c = Camara(g)
    c.hasta(0xC936)
    c.cuadros(150)
    g.pulsa("0")
    c.hasta(0xCA44)
    g.pulsa()
    c.hasta(VUELTA)
    P.quietas(g)
    c.cuadros(40)
    return c


def escribe(g, c, nombre):
    for t in nombre:
        c.hasta(0xFB66)
        c.cuadros(6)
        g.pulsa({" ": "espacio"}.get(t, t))
        c.hasta(0xFB6C)
        c.cuadros(5)
        g.pulsa()
    c.hasta(0xFB66)
    c.cuadros(25)
    g.pulsa("RETURN")
    c.hasta(0xFB6C)
    g.pulsa()


def fin(puntos, nombre=None):
    """Con una vida y esos puntos, el bandolero dispara."""
    g = en_el_banco()
    g.mem[P.VIDAS] = 1
    g.mem[P.PUNTOS:P.PUNTOS + 6] = bytes(int(x) for x in reversed("%06d" % puntos))
    for f in (0xCC5A, 0xCD90):
        g.llama(f)
    P.saca(g, "bandolero", 1)
    for _ in range(100):
        P.vuelta(g)
        P.quietas(g)
    c = Camara(g)
    c.hasta(0xFA06)
    if nombre:
        c.hasta(0xFB26)
        escribe(g, c, nombre)
    c.hasta(0xFB62)
    c.cuadros(150)
    g.pulsa("espacio")
    c.hasta(0xFE58)
    g.pulsa()
    c.cuadros(40)
    return c


UNO = "quien sale por la puerta, y su suerte (0xD12F-0xD18E); las esperas de las demas puertas, al maximo"
ESCENAS = {"menu": (menu, ""), "empezar": (empezar, ""), "elegir_fase_1": (lambda: elegir("1"), ""), "elegir_fase_3": (lambda: elegir("2"), ""),
           "elegir_fase_6": (lambda: elegir("3"), ""), "correr_puertas": (correr_puertas, "las esperas de las puertas, al maximo")}
for _n, (_q, _s, _t) in QUIENES.items():
    ESCENAS[_n] = ((lambda q=_q, s=_s, t=_t: alguien(q, s, t)), UNO)
ESCENAS.update({
    "tres_a_la_vez": (tres_a_la_vez, UNO),
    "ultima_puerta": (ultima_puerta, "once puertas con dinero (0xCC8D) y quien sale por la que falta"),
    "duelo_puntos": (lambda: duelo((3, 7, 12)), "la fase, dada por acabada (0xCA80 = 1)"),
    "duelo_vida_extra": (lambda: duelo(("sacando", 4, 8)), "la fase, dada por acabada (0xCA80 = 1)"),
    "duelo_antes_de_tiempo": (lambda: duelo(("antes", 3, 3)), "la fase, dada por acabada (0xCA80 = 1)"),
    "duelo_perdido": (lambda: duelo((2, None, 2)), "la fase, dada por acabada (0xCA80 = 1)"),
    "estrella_de_sheriff": (estrella, "la fase 18 del dia 2, acabada, y su duelo tambien: 0xCA4A, 0xCA58, 0xCA80, las tres fichas de 0x5BC0 y la vuelta de la pila a 0xC912"),
    "final_con_marca": (lambda: fin(48000, "WEST BANK"), "una vida (0xCC59), 48.000 puntos (0xCD86) y el bandolero en la puerta"),
    "final_sin_marca": (lambda: fin(0), "una vida (0xCC59) y el bandolero en la puerta")})


def main(d, cuales):
    os.makedirs(d, exist_ok=True)
    for n in cuales or ESCENAS:
        ESCENAS[n][0]().guarda(os.path.join(d, n + ".gif"))


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web/gif", sys.argv[2:])
