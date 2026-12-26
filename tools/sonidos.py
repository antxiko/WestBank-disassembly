#!/usr/bin/env python3
"""Los cinco sonidos del juego. Todos salen del altavoz de las teclas (bit 7 del puerto 0xAA): se llama a la rutina del juego, se apunta en que ciclo
cambia el altavoz y se hace la onda. No hay musica, y en el PSG solo se escribe para leer el mando.

Llevan silencio detras hasta durar un segundo. Uso: sonidos.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import partida as P  # noqa: E402
from maquina import HZ, Maquina  # noqa: E402

# fichero: (rutina, que es)
SONIDOS = {"disparo_izquierda": (0x6504, "el disparo a la puerta de la izquierda"), "disparo_centro": (0x6500, "el disparo a la del centro, y los del menu y el duelo"),
           "disparo_derecha": (0x6502, "el disparo a la de la derecha, y dos seguidos cuando le dan al jugador"),
           "dinero": (0xF960, "entra dinero: cuatro notas"), "tecla": (0xFB6C, "cada letra del nombre")}
MUESTREO = 44100


def graba(nombre, g=None):
    """[(ciclo, 0 o 1)] desde que empieza, y los ciclos que dura."""
    g = g or P.empieza(Maquina().menu())
    g.al_psg()
    t = g.ciclos
    if nombre == "tecla":                                          # la nota va en medio de 0xFB62: de 0xFB6C a su ret
        g.z.sp -= 2
        g.mem[g.z.sp], g.mem[g.z.sp + 1] = 0xF6, 0xFF
        g.z.pc = 0xFB6C
        g.hasta_pc(0xFFF6)
    else:
        g.llama(SONIDOS[nombre][0])
    ev = g.al_psg()
    assert all(r >= 14 for _t, r, _v in ev), "escribe en el PSG"
    return [(c - t, v) for c, r, v in ev if r == 16], g.ciclos - t


def onda(ev, dura):
    """La onda a 44.100 Hz, haciendo la media dentro de cada muestra."""
    import numpy as np
    fino = 8
    n = int(dura / HZ * MUESTREO * fino) + 1
    x, nivel, a = np.zeros(n), 0, 0
    for c, v in ev + [(dura, 0)]:
        b = min(n, int(c / HZ * MUESTREO * fino))
        x[a:b] = nivel
        nivel, a = v, b
    x = x[:len(x) // fino * fino].reshape(-1, fino).mean(axis=1)
    baja = np.exp(-1 / (0.02 * MUESTREO))                          # quita la continua, como el condensador de la salida
    y, m = np.empty_like(x), 0.0
    for i, k in enumerate(x):
        m = baja * m + (1 - baja) * k
        y[i] = k - m
    y = np.concatenate([y / (abs(y).max() or 1) * 0.8, np.zeros(max(int(0.15 * MUESTREO), MUESTREO - len(y)))])
    return (y * 32767).astype(np.int16)


def main(d):
    from psg_sintesis import a_mp3
    os.makedirs(d, exist_ok=True)
    for f, (r, que) in SONIDOS.items():
        ev, dura = graba(f)
        n = os.path.join(d, f + ".mp3")
        a_mp3(onda(ev, dura), n)
        print("%-18s %04X  %4d cambios  %.3f s  %d bytes  %s" % (f, r, len(ev), dura / HZ, os.path.getsize(n), que))


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web/audio")
