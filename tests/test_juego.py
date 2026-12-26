"""El juego, ejecutado en nuestro emulador (tools/maquina.py). Hace falta la BIOS de un MSX1 (MSX_BIOS), numpy y PIL."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import coteja  # noqa: E402
import escenas as E  # noqa: E402
import formatos as F  # noqa: E402
import partida as P  # noqa: E402
import sonidos  # noqa: E402
from maquina import HZ, INICIO, VUELTA  # noqa: E402

FIN_VUELTA = 0xCB83


def puntos(g):
    return sum(g.mem[P.PUNTOS + k] * 10 ** k for k in range(6))


def prueba(quien, sorteo=None, tiros=(), puerta=1):
    """(paso en que acaba, como, puntos, dinero). como: 0, se cierra; si no, lo que queda en 0xD2FE."""
    g = E.en_el_banco()
    P.saca(g, quien, puerta, sorteo)
    dinero = False
    for n in range(1, 600):
        g.pulsa(*(P.TIROS[puerta],) if n in tiros else ())
        g.hasta_pc(FIN_VUELTA)
        dinero |= bool(g.mem[P.FICHA[puerta] + 8])
        if g.mem[0xD2FE]:
            return n, g.mem[0xD2FE], puntos(g), dinero
        g.hasta_pc(VUELTA)
        P.quietas(g)
        if not g.w(P.HUECO[puerta]):
            return n, 0, puntos(g), dinero
    raise AssertionError("no acaba")


class Dibujos(unittest.TestCase):
    def test_todo_dibujado_desde_la_cinta(self):
        """Portada, menus, rotulos, banco, 360 puertas abiertas, BANG, duelo, estrella y tabla: 0 puntos distintos."""
        for que, n in coteja.coteja():
            self.assertEqual(n, 0, que)


class Personajes(unittest.TestCase):
    def test_si_no_se_dispara(self):
        """24 pasos de abrirse y los de la tabla."""
        for q, s, r in (("bandolero", None, (121, 1, 0, False)), ("sombreros", 0, (168, 0, 0, False)), ("hombre", 0, (96, 0, 50, True)), ("mujer", 0, (104, 0, 50, True)),
                        ("hombre", 1, (198, 1, 0, False)), ("mujer", 1, (212, 1, 0, False)), ("traje", 0, (120, 0, 50, True)), ("traje", 1, (232, 1, 0, False)),
                        ("grande", None, (73, 1, 0, False)), ("bigote", None, (152, 1, 0, False)), ("negro", None, (136, 1, 0, False)),
                        ("flaco", None, (112, 1, 0, False)), ("alto", None, (96, 1, 0, False))):
            with self.subTest(q=q, s=s):
                self.assertEqual(prueba(q, s), r)

    def test_a_tiempo(self):
        for q, s, t, p, d in (("bandolero", None, 30, 100, False), ("grande", None, 30, 200, False), ("bigote", None, 95, 200, False), ("negro", None, 80, 200, False),
                              ("flaco", None, 62, 200, False), ("alto", None, 45, 200, False), ("traje", 1, 110, 300, True), ("hombre", 1, 120, 100, False)):
            with self.subTest(q=q):
                r = prueba(q, s, (t,))
                self.assertEqual((r[1], r[2], r[3]), (0, p, d))

    def test_antes_de_tiempo_cuesta_una_vida(self):
        for q, s, t in (("bigote", None, 30), ("negro", None, 30), ("flaco", None, 30), ("alto", None, 30), ("traje", 0, 30), ("traje", 1, 30), ("hombre", 0, 30), ("mujer", 0, 30)):
            with self.subTest(q=q, s=s):
                self.assertEqual(prueba(q, s, (t,))[1:3], (2, 0))

    def test_sombreros(self):
        """Siete tiros a los sombreros (10 cada uno) y el octavo a la bolsa (150) o a la bomba."""
        self.assertEqual(prueba("sombreros", 0, range(30, 60, 2))[1:], (0, 220, True))
        self.assertEqual(prueba("sombreros", 1, range(30, 60, 2)), (44, 5, 70, False))

    def test_perder_una_vida_no_pierde_el_dinero(self):
        g = E.en_el_banco()
        g.mem[P.DINERO] = 1
        P.saca(g, "bandolero", 1)
        g.hasta_pc(0xCD47)
        g.hasta_pc(VUELTA)
        self.assertEqual((g.mem[P.VIDAS], g.mem[P.DINERO]), (2, 1))

    def test_la_bomba_y_el_borde(self):
        c = E.alguien("sombreros", 1, E.SOMBREROS)
        self.assertGreaterEqual(len({int(i[0, 0]) for i in c.im}), 2)


class Puertas(unittest.TestCase):
    def test_solo_cerradas(self):
        """Con una puerta abierta no se corre; con las tres cerradas, si."""
        g = E.en_el_banco()
        P.saca(g, "sombreros", 0, 0)
        g.pulsa("P")
        P.vuelta(g, 30)
        self.assertEqual(g.mem[P.PUERTA], 1)
        g = E.en_el_banco()
        g.pulsa("P")
        P.vuelta(g)
        self.assertGreater(g.mem[P.PUERTA], 1)

    def test_da_la_vuelta(self):
        g = E.en_el_banco()
        g.pulsa("O")
        g.hasta_pc(0xD448)
        self.assertEqual(g.mem[P.PUERTA], 12)

    def test_con_las_tres_cerradas_cuenta_siempre_la_misma(self):
        """La espera baja una vez de cada tres puertas cerradas que se miran: con tres por vuelta, siempre le toca a la misma."""
        g = E.en_el_banco()
        P.vuelta(g, 6)
        v = [255 - g.mem[f + 9] for f in P.FICHA]
        self.assertEqual(sorted(v), [0, 0, 6])

    def test_lo_que_tarda_una_vuelta(self):
        g = E.en_el_banco()
        P.vuelta(g)
        t = g.ciclos
        P.vuelta(g, 10)
        self.assertAlmostEqual((g.ciclos - t) / 10 / HZ, 0.271, delta=0.002)
        P.saca(g, "sombreros", 1, 0)
        P.vuelta(g, 30)
        t = g.ciclos
        P.vuelta(g, 50)
        self.assertAlmostEqual((g.ciclos - t) / 50 / HZ, 0.0170, delta=0.0003)

    def sortea(self, rutina, veces):
        """Quien sale con semillas al azar y sin interrupciones por medio: {quien: [veces, veces con el segundo sorteo a 1]}."""
        import random
        azar, quien = random.Random(1), {0xD192: "bandolero", 0xD1DC: "sombreros", 0xD241: "traje"}
        cara = {0x03: "hombre", 0x0A: "mujer", 0x10: "bigote", 0x12: "negro", 0x15: "flaco", 0x18: "alto", 0x08: "grande"}
        g, c = E.en_el_banco(), {}
        for _ in range(veces):
            g.pon(0xD8AC, bytes(azar.randrange(256) for _ in range(4)))
            g.mem[0xD18F], g.z.iff = 0, 0
            g.llama(rutina, ix=P.FICHA[1])
            h, f = g.w(P.HUECO[1]), g.w(P.FICHA[1] + 2)
            k = quien.get(h) or cara[g.mem[f + (h == 0xD289)]]
            c.setdefault(k, [0, 0])[0] += 1
            c[k][1] += g.mem[f + 5] if h == 0xD201 else g.mem[f] if h in (0xD1DC, 0xD241) else 0
        return c

    def test_quien_sale(self):
        """El nuevo de cada fase sale con la frecuencia de su mascara; en la fase 1, los cuatro por igual."""
        c = self.sortea(0xCE42, 4000)
        for k in ("bandolero", "sombreros", "hombre", "mujer"):
            self.assertAlmostEqual(c[k][0] / 4000, 1 / 4, delta=0.03)
        for r, k, p in ((0xCE6F, "bigote", 1 / 8), (0xCE5F, "grande", 1 / 8), (0xCE55, "traje", 1 / 4), (0xCE7E, "negro", 1 / 8), (0xCE8D, "flaco", 1 / 8), (0xCE9C, "alto", 1 / 16)):
            self.assertAlmostEqual(self.sortea(r, 4000)[k][0] / 4000, p, delta=0.025, msg=k)

    def test_a_la_mujer_no_la_asaltan(self):
        """El numero siguiente vale siempre uno mas en sus dos bits bajos: tras un 2 viene un 3, y la mascara 0x41 de 0xCF6D nunca da 0. Al hombre, la mitad."""
        c = self.sortea(0xCE42, 6000)
        self.assertEqual(c["mujer"][1], 0)
        self.assertAlmostEqual(c["hombre"][1] / c["hombre"][0], 1 / 2, delta=0.05)
        self.assertAlmostEqual(c["sombreros"][1] / c["sombreros"][0], 1 / 2, delta=0.05)


class Fases(unittest.TestCase):
    def test_treinta_fases(self):
        """Se da cada fase por acabada y se salta su duelo: la espera, el numero, los colores y la estrella, tras la 18."""
        for empieza in (1, 3, 6):
            g, n, estrellas = E.en_el_banco(empieza), empieza, []
            while n <= 30:
                self.assertEqual(g.mem[0xCA4A] + 10 * g.mem[0xCA4B], n)
                self.assertEqual(g.w(P.ESPERA), F.espera(n, empieza))
                dia = (n - 1) // 9 + 1
                self.assertEqual(g.mem[0xCA4C], dia)
                juego = {8: 0xC987, 0: 0xC99F}.get(n % 9, 0xC96F)
                self.assertEqual(bytes(g.mem[0xD6B9:0xD6D1]), F.M.b(juego, 24))
                g.mem[P.LISTO] = 1
                g.hasta_pc(P.DUELO)
                g.z.pc, g.z.f = g.w(g.z.sp), 0                       # vuelve del duelo sin acarreo
                g.z.sp += 2
                if g.hasta_pc(0xC936, VUELTA) == 0xC936:
                    estrellas.append(n)
                    g.pulsa("0")
                    g.hasta_pc(0xC939)
                    g.pulsa()
                    g.hasta_pc(VUELTA)
                n += 1
            self.assertEqual(estrellas, [18])


class Duelos(unittest.TestCase):
    def test_puntos(self):
        g = E.duelo((3, 7, 12)).g
        self.assertEqual((puntos(g), g.mem[P.VIDAS]), (1500, 3))

    def test_vida_extra(self):
        """Al primero, en el primer paso: vida extra. La segunda vez en el mismo duelo son 900 puntos."""
        g = E.duelo((0, None, None)).g
        self.assertEqual(puntos(g), 0)
        g = E.duelo((0, 4, 8)).g
        self.assertEqual((puntos(g), g.mem[P.VIDAS]), (1200, 4))

    def test_mientras_saca(self):
        """El tiro que se le hace mientras saca se guarda y cuenta en el primer paso: vida extra al primero y 900 puntos a los otros dos."""
        g = E.duelo(("sacando", "sacando", "sacando")).g
        self.assertEqual((puntos(g), g.mem[P.VIDAS]), (1800, 4))

    def test_antes_de_tiempo(self):
        g = E.duelo(("antes", 3, 3)).g
        self.assertEqual((puntos(g), g.mem[P.VIDAS]), (1400, 2))

    def test_sin_disparar(self):
        """Aunque disparen los tres, se pierde una vida."""
        g = E.duelo((None, None, None)).g
        self.assertEqual((puntos(g), g.mem[P.VIDAS]), (0, 2))

    def test_no_se_aceleran(self):
        """0xC421 no cambia tras cinco duelos ganados: siempre 31 lecturas por paso."""
        g = E.en_el_banco()
        for _ in range(5):
            g.mem[P.LISTO] = 1
            g.hasta_pc(P.EN_DUELO)
            self.assertEqual((g.mem[0xC421], g.w(0xC52E)), (0, 31))
            for k in range(3):
                g.mem[0x5BC0 + 17 * k + 8] = 0
            g.hasta_pc(VUELTA)
        self.assertEqual(g.mem[0xCBCF], 1)

    def test_con_el_numero_escrito_si_se_aceleran(self):
        """Si 0xC421 valiera 20, cada paso del duelo serian 11 lecturas."""
        g = E.en_el_banco()
        g.mem[P.LISTO], g.mem[0xC421] = 1, 20
        g.hasta_pc(P.EN_DUELO)
        self.assertEqual(g.w(0xC52E), 32 - 21)

    def test_lo_que_duran_los_pasos(self):
        g = E.en_el_banco()
        g.mem[P.LISTO] = 1
        g.hasta_pc(P.EN_DUELO)
        t = g.ciclos
        for _ in range(20):
            g.hasta_pc(P.EN_DUELO)
        self.assertAlmostEqual((g.ciclos - t) / 20 / HZ, PASO_DUELO, delta=0.0005)


PASO_DUELO = 0.0532                                               # 53 milisegundos: 31 lecturas del teclado y mover a los tres


class Secretos(unittest.TestCase):
    def test_lista_de_cambios(self):
        """Tres 0xC9 en 0xDAC0 antes de que el cargador pase por ahi, y detras un cambio: 0xC80A = 5, las vidas del principio."""
        g = E.Maquina()
        g.carga(hasta=0xD73C)
        g.pon(0xDAC0, bytes([0xC9, 0xC9, 0xC9, 1, 0x0A, 0xC8, 5]))
        g.lee_cinta(INICIO)
        g.hasta_menu()
        P.empieza(g)
        self.assertEqual(g.mem[P.VIDAS], 5)
        E.BASE.clear()

    def test_sin_lista(self):
        g = E.en_el_banco()
        self.assertEqual(g.mem[P.VIDAS], 3)

    def test_el_truco_no_se_alcanza(self):
        """Con todas las teclas a la vez, en la partida no se llega ni al truco (0xCAF8) ni a la espera de la pausa (0xCB03)."""
        g = E.en_el_banco()
        g.fue[0xCAF8] = g.fue[0xCB03] = 0
        g.teclas[:] = bytes(16)
        P.vuelta(g, 3)
        self.assertEqual((g.fue[0xCAF8], g.fue[0xCB03]), (0, 0))

    def test_el_truco_por_dentro(self):
        """Poniendo a 0xFE lo que leeria con cada tecla pulsada, da 255 vidas, y con esas no se pinta ninguna."""
        g = E.en_el_banco()
        for a in (0xCAEA, 0xCAF1, 0xFD83, 0xFD8C):
            g.mem[a] = 0xFE
        P.vuelta(g)
        self.assertEqual(g.mem[P.VIDAS], 255)

    def test_amor(self):
        """La A se borra al empezar, y a la M el marcador le va quitando diez hasta dejarla en 7."""
        g = E.en_el_menu()
        self.assertEqual(bytes(g.mem[0xCD8C:0xCD90]), b"AMOR")
        g = E.en_el_banco()
        P.vuelta(g, 5)
        self.assertEqual(bytes(g.mem[0xCD8C:0xCD90]), b"\0\7OR")

    def test_marcas(self):
        """0 puntos no entran; 100 entran en el puesto 18, delante de los que tienen 100."""
        for p, puesto in ((0, 31), (90, 31), (100, 18), (48000, 8), (999990, 1)):
            g = E.en_el_banco()
            g.mem[P.PUNTOS:P.PUNTOS + 6] = bytes(int(x) for x in reversed("%06d" % p))
            g.llama(0xFC09, ix=P.PUNTOS)
            self.assertEqual(g.z.a, puesto)

    def test_mando(self):
        """Puerto 1: el boton solo, al centro; con izquierda o derecha, a los lados; sin boton, corre las puertas."""
        g = E.en_el_banco()
        for bits, r in ((0xEF, 0x10), (0xEB, 0x12), (0xE7, 0x11), (0xDF, 0x10), (0xFB, 0x02), (0xF7, 0x01)):
            g.palanca[0] = bits
            g.llama(0x35E1)
            self.assertEqual(g.z.a, r)
        g.palanca[0] = 0xFF


class Sonidos(unittest.TestCase):
    def test_solo_el_altavoz(self):
        """Los cinco sonidos cambian el altavoz y no tocan el PSG (lo comprueba graba)."""
        n = [len(sonidos.graba(f, E.en_el_banco())[0]) for f in sonidos.SONIDOS]
        self.assertTrue(all(n))

    def test_zumbador(self):
        """17 vueltas de onda en cada tecla: 34 medios periodos, y el altavoz acaba como estaba."""
        ev = sonidos.graba("tecla", E.en_el_banco())[0]
        self.assertIn(len(ev), (33, 34))

    def test_en_el_psg_solo_el_mando(self):
        g = E.en_el_banco()
        g.al_psg()
        P.saca(g, "bandolero")
        g.hasta_pc(0xCD47)
        g.hasta_pc(VUELTA)
        self.assertEqual({r for _t, r, _v in g.al_psg()}, {16})


if __name__ == "__main__":
    unittest.main()
