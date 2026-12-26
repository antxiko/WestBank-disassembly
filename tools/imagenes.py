#!/usr/bin/env python3
"""Las imagenes fijas, dibujadas desde la cinta con tools/pintor.py; el juego no se ejecuta.

Uso: imagenes.py carpeta    deja las pantallas y las laminas en ella, y los dibujos sueltos en dibujos/
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pantalla  # noqa: E402
import pintor as P  # noqa: E402
from formatos import FIGURAS, M  # noqa: E402
from PIL import Image, ImageDraw, ImageFont  # noqa: E402
from vdp import PALETA  # noqa: E402

FONDO, LETRA = (24, 24, 28), (225, 225, 230)


def rgb(c):
    return tuple(PALETA[c])[:3]


def lisa(a, h, w, color=0x17, datos=None):
    """Un dibujo de h lineas de w bytes con un color de la VRAM (tinta y papel)."""
    d, im = datos or M.b(a, h * w), Image.new("RGB", (8 * w, h))
    for y in range(h):
        for x in range(8 * w):
            im.putpixel((x, y), rgb(color >> 4 if d[y * w + x // 8] >> (7 - x % 8) & 1 else color & 15))
    return im


def franjas(d, h, w, cols):
    """Lo mismo, con un color del Spectrum por columna."""
    im = Image.new("RGB", (8 * w, h))
    for c in range(w):
        im.paste(lisa(0, h, 1, P.msx(cols[c]), bytes(d[c::w])), (8 * c, 0))
    return im


def tira(ims, z=3, hueco=6, fondo=(0, 0, 0)):
    alto = max(i.height for i in ims)
    im = Image.new("RGB", (sum(i.width for i in ims) + hueco * (len(ims) + 1), alto + 2 * hueco), fondo)
    x = hueco
    for i in ims:
        im.paste(i, (x, hueco + alto - i.height))
        x += i.width + hueco
    return im.resize((im.width * z, im.height * z), Image.NEAREST)


def figura(n):
    return lisa(0x6800 + 528 * n, 88, 6, P.msx(0x28))


def puerta(paso, n=0, juego=1):
    if paso == 0:
        return franjas(M.b(0xBA80, 616), 88, 7, M.b(0xD6B1, 8))
    if paso == 3:
        f, o = M.b(0x6800 + 528 * n, 528), bytearray()
        for y in range(88):
            o += f[6 * y:6 * y + 6] + M.b(0xBFA8 + y, 1)
    else:
        o = P.monta(n, paso)
    return franjas(bytes(o), 88, 7, M.b(P.COLORES_PUERTA[juego] + 8 * (paso - 1), 8))


def fuente(t):
    for f in ("C:/Windows/Fonts/segoeui.ttf", "DejaVuSans.ttf"):
        try:
            return ImageFont.truetype(f, t)
        except OSError:
            pass
    return ImageFont.load_default()


POSTURAS = {"bandolero": (0, 1, 2), "hombre": (3, 4, 5, 6, 7), "mujer": (0x0A, 0x0B, 0x0C, 0x0D, 0x0E), "sombreros": tuple(range(0x1B, 0x24)), "bigote": (0x10, 0x0F, 0x11, 2),
            "bandolero_grande": (8, 9, 7), "traje": (0x24, 0x25, 0x26, 0x27), "negro": (0x12, 0x13, 0x14, 2), "flaco": (0x15, 0x16, 0x17, 2), "alto": (0x18, 0x19, 0x1A, 2)}
ROTULOS = {
    "": {"bandolero": "El bandolero: dispárale. Fase 1", "hombre": "El hombre: trae dinero. No le dispares. Fase 1", "mujer": "La mujer: trae dinero. No le dispares. Fase 1",
         "sombreros": "El de los sombreros: quítaselos a tiros; debajo, bolsa o bomba. Fase 1", "bigote": "El pistolero del bigote: espera a que saque. Fase 2",
         "bandolero_grande": "El bandolero grande: dispárale enseguida. Fase 3", "traje": "El del traje: paga, o saca una pistola. Fase 4",
         "negro": "El pistolero de negro: espera a que saque. Fase 5", "flaco": "El pistolero flaco: espera a que saque. Fase 6", "alto": "El pistolero alto: espera a que saque. Fase 7"},
    "_en": {"bandolero": "The bandit: shoot him. Stage 1", "hombre": "The man: he brings money. Don't shoot. Stage 1", "mujer": "The woman: she brings money. Don't shoot. Stage 1",
            "sombreros": "The man with the hats: shoot them off for a bag or a bomb. Stage 1", "bigote": "The gunman with the moustache: wait until he draws. Stage 2",
            "bandolero_grande": "The big bandit: shoot him at once. Stage 3", "traje": "The man in the suit: he pays, or draws a gun. Stage 4",
            "negro": "The gunman in black: wait until he draws. Stage 5", "flaco": "The thin gunman: wait until he draws. Stage 6", "alto": "The tall gunman: wait until he draws. Stage 7"}}


def personajes(idioma):
    """Los diez, por orden de aparicion, en todas sus posturas."""
    z, f = 2, fuente(26)
    ancho = 9 * (48 * z + 12) + 12
    im = Image.new("RGB", (ancho, len(POSTURAS) * (88 * z + 52) + 12), FONDO)
    d, y = ImageDraw.Draw(im), 8
    for n, v in POSTURAS.items():
        d.text((12, y), ROTULOS[idioma][n], font=f, fill=LETRA)
        for k, q in enumerate(v):
            im.paste(figura(q).resize((48 * z, 88 * z), Image.NEAREST), (12 + k * (48 * z + 12), y + 38))
        y += 88 * z + 52
    return im


def guarda(im, ruta, peq=False):
    im.save(ruta)
    n = [ruta]
    if peq:
        r = ruta[:-4] + "_peq.png"
        im.resize((im.width // 2, im.height // 2), Image.BOX).save(r)
        n.append(r)
    for r in n:
        print("%-34s %s" % (os.path.basename(r), Image.open(r).size))


def main(c):
    d = os.path.join(c, "dibujos")
    os.makedirs(d, exist_ok=True)
    pag = lambda z, e=2: pantalla.pinta(z.v, z.regs, e)
    trio = {0: (3, 0x00), 1: (3, 0x0A), 2: (3, 0x1B)}
    for n, z in (("pantalla_de_carga", P.portada()), ("menu_principal", P.menu()), ("menu_con_joystick", P.menu(True)), ("elegir_la_fase", P.elegir()),
                 ("rotulo_dia", P.rotulo(" DIA  1")), ("rotulo_fase", P.rotulo("FASE  1")), ("banco", P.banco()),
                 ("banco_abierto", P.banco((1, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0), 5, 3, 4250, trio)),
                 ("banco_fase8", P.banco(abiertas=trio, juego=2)), ("banco_fase9", P.banco(abiertas=trio, juego=3)),
                 ("duelo_quietos", P.duelo()), ("duelo_sacando", P.duelo(figuras=(0x13, 0x16, 0x19))), ("estrella", P.estrella()),
                 ("tabla_de_marcas", P.tabla(1, True)), ("tabla_11_a_20", P.tabla(11)), ("tabla_21_a_30", P.tabla(21))):
        guarda(pag(z), os.path.join(c, n + ".png"))
    for i in ("", "_en"):
        im = personajes(i)
        guarda(im, os.path.join(c, "personajes%s.png" % i))
        im.resize((im.width // 2, im.height // 2), Image.BOX).save(os.path.join(c, "personajes%s_peq.png" % i))
    # dibujos
    for n, v in POSTURAS.items():
        guarda(tira([figura(q) for q in v]), os.path.join(d, n + ".png"))
    guarda(tira([puerta(0), puerta(1, 3), puerta(2, 3), puerta(3, 3)]), os.path.join(d, "puerta.png"))
    guarda(tira([lisa(0xF000 + 256 * k, 32, 8, P.msx(2)) for k in range(6)]), os.path.join(d, "bang.png"))
    v = P.banco().v
    dolares = []
    for a in (0xF940, 0xF900, 0xF920):
        z = P.banco()
        z.copia(0x402F, a, 16, 2)
        dolares.append(pantalla.pinta(z.v, z.regs).convert("RGB").crop((104, 0, 152, 24)))
    guarda(tira(dolares, 4), os.path.join(d, "dolar.png"))
    guarda(tira([lisa(a, 16, 2, v[0x2000 + 256 + 8]) for a in (0xFF78, 0xFF98)], 4), os.path.join(d, "casillas_del_dinero.png"))
    guarda(tira([lisa(a, 8, 2, 0xF1) for a in (0xFF58, 0xFF68)], 6), os.path.join(d, "fogonazo.png"))
    guarda(pantalla.pinta(v, P.REGS).convert("RGB").crop((176, 168, 192, 192)).resize((96, 144), Image.NEAREST), os.path.join(d, "vida.png"))
    guarda(tira([lisa(0xF600, 80, 8, P.msx(6))]), os.path.join(d, "estrella_de_cerca.png"))
    letras = [lisa(0xC0A0 + 16 * k, 16, 1, 0xF1) for k in range(36)]
    im = Image.new("RGB", (18 * 10 + 4, 2 * 20 + 4), (0, 0, 0))
    for k, x in enumerate(letras):
        im.paste(x, (4 + k % 18 * 10, 4 + k // 18 * 20))
    guarda(im.resize((im.width * 4, im.height * 4), Image.NEAREST), os.path.join(d, "letras.png"))
    z = P.Lienzo()
    z.borra()
    for k in range(8):
        z.escribe(0x4000 + 0x40 * (k % 4) + 0x800 * (k // 4), "WEST BANK %d" % k, k)
    guarda(pantalla.pinta(z.v, z.regs).crop((0, 0, 88, 128)).resize((352, 512), Image.NEAREST), os.path.join(d, "degradados.png"))
    b = P.menu()
    guarda(pantalla.pinta(b.v, b.regs).crop((8, 48, 56, 136)).resize((192, 352), Image.NEAREST), os.path.join(d, "bandolero_del_menu.png"))
    assert set(FIGURAS)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web/imagenes")
