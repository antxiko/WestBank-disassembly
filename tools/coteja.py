#!/usr/bin/env python3
"""Compara lo dibujado desde la cinta (tools/pintor.py) con la VRAM del emulador en las mismas situaciones. Cuenta puntos distintos de 49.152."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np  # noqa: E402
import pantalla  # noqa: E402
import partida as P  # noqa: E402
import pintor  # noqa: E402
from formatos import FIGURAS, M, PISTOLEROS  # noqa: E402
from maquina import MENU, VUELTA, Maquina  # noqa: E402


def dif(g, z):
    return int((g.indices() != pantalla.indices(z.v, z.regs)).sum())


def coteja():
    """[(que, puntos distintos)]"""
    r = []
    g = Maquina()
    g.carga(hasta=0x0320)
    r.append(("la pantalla de carga", dif(g, pintor.portada())))
    g.hasta_pc(0x3479)
    g.hasta_menu()
    g.hasta_pc(0xFE6C)
    r.append(("el menu, teclado", dif(g, pintor.menu())))
    m = g.guarda()
    g.pulsa("2")
    g.hasta_pc(0xFE8B)
    g.pulsa()
    g.hasta_pc(0xFE6C)
    r.append(("el menu, mando", dif(g, pintor.menu(True))))
    g.vuelve(m)
    g.pulsa("N")
    g.hasta_pc(0x63E5)
    r.append(("elegir la fase", dif(g, pintor.elegir())))
    g.vuelve(m)
    g.pulsa("0")
    g.hasta_pc(0xCA44)
    r.append(("DIA 1", dif(g, pintor.rotulo(" DIA  1"))))
    g.hasta_pc(0xCA44)
    r.append(("FASE 1", dif(g, pintor.rotulo("FASE  1"))))
    g.pulsa()
    g.hasta_pc(VUELTA)
    P.quietas(g)
    r.append(("el banco", dif(g, pintor.banco())))
    b = g.guarda()
    # todas las figuras, en la puerta de en medio y en los tres pasos de la puerta
    for juego, rutina in ((1, 0xC959), (2, 0xC95E), (3, 0xC963)):
        peor = 0
        for n in range(40):
            for paso, f in ((1, 0xD6D1), (2, 0xD6DF), (3, 0xD6ED)):
                g.vuelve(b)
                g.llama(rutina)
                p = (n + paso) % 3
                g.mem[0xCE1A] = p + 1
                g.llama(f, a=n)
                peor = max(peor, dif(g, pintor.banco(abiertas={p: (paso, n)}, juego=juego)))
        r.append(("40 figuras x 3 pasos de la puerta, colores %d (lo peor)" % juego, peor))
    # el dinero, las vidas, los puntos y la puerta que se ve
    peor = 0
    for k in range(12):
        g.vuelve(b)
        g.mem[P.DINERO:P.DINERO + 14] = bytes([k % 2, 1, 0, 0, k == 3, 0, 1, 0, k > 6, 0, 0, 1, 0, 0])
        din = list(g.mem[P.DINERO:P.DINERO + 12])
        g.mem[0xD45C] = 1
        g.mem[0xD45D] = k + 1
        g.mem[P.VIDAS] = k % 6
        g.mem[P.PUNTOS:P.PUNTOS + 6] = bytes((k * 7 + j * 3) % 10 for j in range(6))
        v = sum(g.mem[P.PUNTOS + j] * 10 ** j for j in range(6))
        for f in (0xCCFB, 0xCC5A, 0xCD90, 0xD45E):
            g.llama(f)
        g.mem[0xD45C] = k + 1
        z = pintor.banco(din, 1, k % 6, v)
        z.marca(1)
        q = pintor.Lienzo()
        q.v = z.v
        apaga(q, 1)
        enciende(q, k + 1)
        peor = max(peor, dif(g, q))
    r.append(("dinero, vidas, puntos y puerta vista, 12 casos (lo peor)", peor))
    # el BANG
    g.vuelve(b)
    g.llama(0xC046)
    peor = 0
    for k in range(6):
        g.llama(0xC071, bc=0x2008, de=0xF000 + 256 * k, hl=0x480C)
        peor = max(peor, dif(g, pintor.bang(k)))
    r.append(("los seis BANG (lo peor)", peor))
    # el duelo
    g.vuelve(b)
    g.mem[P.LISTO] = 1
    g.hasta_pc(0xC4CE)
    r.append(("el duelo, en el 5", dif(g, pintor.duelo(cifra="5"))))
    g.hasta_pc(0xC4F9)
    r.append(("el duelo", dif(g, pintor.duelo())))
    # la estrella
    g.vuelve(b)
    g.mem[0x5B80:0x5BC0] = bytes(g.mem[0xCBB4:0xCBF4])
    g.llama(0xC720)
    r.append(("la estrella", dif(g, pintor.estrella())))
    # la tabla
    g.vuelve(b)
    g.z.pc, g.z.ix = 0xFA00, P.PUNTOS
    g.z.h, g.z.l = 0xCB, 0xB4
    g.hasta_pc(0xFB62)
    r.append(("la tabla cuando no se entra", dif(g, pintor.tabla(1, True))))
    return r


def apaga(z, p):
    color(z, p, 0x38)


def enciende(z, p):
    color(z, p, 0x3A)


def color(z, p, c):
    for k in range(3):
        n = (p - 1 + k) % 12 + 1
        z.color_numero(n, c)


def figuras_dichas():
    """Las figuras de FIGURAS salen de las tablas de tiempos."""
    return all(M.b(PISTOLEROS[n] + 1, 4) == bytes(FIGURAS[n]) for n in PISTOLEROS)


if __name__ == "__main__":
    mal = 0
    for q, n in coteja():
        print("%-62s %5d puntos distintos" % (q, n))
        mal += n
    print("figuras de las tablas:", figuras_dichas())
    sys.exit(1 if mal else 0)
