#!/usr/bin/env python3
"""El juego puesto en la situacion que se quiera, con las direcciones del listado.

Una puerta es 0 (izquierda), 1 (centro) o 2 (derecha). Para sacar a alguien se llama a la rutina con que lo saca el juego y, si tiene dos caminos al azar, se
escribe el que se quiere en su ficha de tiempos.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from maquina import HZ, MENU, VUELTA, Maquina  # noqa: E402

FICHA = (0xD165, 0xD173, 0xD181)                 # las fichas de las tres puertas
HUECO = (0xCE14, 0xCE16, 0xCE18)                 # su rutina: 0, cerrada
VIDAS, DINERO, PUERTA, PUNTOS, ESPERA, LISTO = 0xCC59, 0xCC8D, 0xD45C, 0xCD86, 0xCE1C, 0xCA80
UNA_FASE, FIN_FASE, DUELO, EN_DUELO, NOMBRE = 0xCA81, 0xCA85, 0xC3C0, 0xC4F9, 0xFB62
TIROS = ("1", "2", "3")
# quien: (rutina que lo saca, o los tiempos del pistolero; en que byte de su ficha va lo que se sortea)
QUIEN = {"bandolero": (0xCEB8, None), "sombreros": (0xCEFC, 0), "hombre": (0xCF2B, 5), "mujer": (0xCF5E, 5), "traje": (0xCFB7, 0),
         "grande": (0xCE66, None), "bigote": (0xCE76, None), "negro": (0xCE85, None), "flaco": (0xCE94, None), "alto": (0xCEA3, None)}


def vuelta(g, n=1):
    for _ in range(n):
        g.hasta_pc(VUELTA)


def quietas(g):
    """Que las puertas cerradas no se abran solas: la espera de cada una, al maximo."""
    for f in FICHA:
        g.mem[f + 9] = 255


def empieza(g, fase=1):
    """Del menu al banco abierto, con el teclado. fase: 1, 3 o 6, las que deja elegir el menu."""
    if fase == 1:
        g.pulsa("0")
    else:
        g.pulsa("N")
        g.hasta_pc(0x63E5)
        g.pulsa({3: "2", 6: "3"}[fase])
    g.hasta_pc(0xC7F9)
    g.pulsa()
    g.hasta_pc(VUELTA)
    quietas(g)
    return g


def saca(g, quien, puerta=1, sorteo=None):
    """Con el juego en la vuelta (0xCAE7): sale quien se diga por esa puerta."""
    r, d = QUIEN[quien]
    g.llama(r, ix=FICHA[puerta])
    if sorteo is not None and d is not None:
        f = g.w(FICHA[puerta] + 2)
        g.mem[f + d] = sorteo


def figura_a_la_vista(g, puerta):
    """El estado (cada figura guarda el suyo en un sitio) de quien esta en esa puerta."""
    return g.w(HUECO[puerta])


if __name__ == "__main__":
    g = empieza(Maquina().menu())
    for d in (1280, 1216, 1152, 960, 832, 64):
        g.mem[ESPERA], g.mem[ESPERA + 1] = d & 255, d >> 8
        vuelta(g)
        t = g.ciclos
        vuelta(g, 10)
        c = (g.ciclos - t) / 10
        saca(g, "sombreros", 1, 0)
        vuelta(g, 30)
        t = g.ciclos
        vuelta(g, 50)
        a = (g.ciclos - t) / 50
        while g.w(HUECO[1]):
            vuelta(g)
            quietas(g)
        print("espera %4d: vuelta con las tres cerradas %.1f ms; con una abierta %.1f ms (%d y %d ciclos)" % (d, 1000 * c / HZ, 1000 * a / HZ, c, a))
