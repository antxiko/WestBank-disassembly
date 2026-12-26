"""Lo que dicen los listados, comprobado sin ejecutar el juego. Sin numpy ni PIL."""
import glob
import hashlib
import json
import os
import re
import shutil
import sys
import tempfile
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import monta_cinta  # noqa: E402
from formatos import M, ORG  # noqa: E402


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


def crudo(m):
    with open(os.path.join(RAIZ, "work", m + ".raw"), "rb") as f:
        return f.read()


class Cinta(unittest.TestCase):
    def test_la_cinta_se_monta(self):
        """Con los cinco trozos sale el sha256 de la original. make verify lo hace con lo reensamblado."""
        d = tempfile.mkdtemp(dir=os.path.join(RAIZ, "work"))
        try:
            for m in ORG:
                with open(os.path.join(d, m + ".bin"), "wb") as f:
                    f.write(crudo(m))
            self.assertEqual(hashlib.sha256(monta_cinta.monta(d)).hexdigest(), monta_cinta.SHA)
        finally:
            shutil.rmtree(d)

    def test_los_xor_de_la_cinta(self):
        """Los cuatro bloques sin cabecera: marca 0 y el XOR de todo da 0."""
        b = monta_cinta.bloques(monta_cinta.lee_todo(monta_cinta.CAS))[4:]
        for x, (_a, n) in zip(b, monta_cinta.BLOQUES):
            self.assertEqual((x[0], monta_cinta.paridad(x[:n + 2])), (0, 0))


class Listados(unittest.TestCase):
    def test_todo_explicado(self):
        for m, org in ORG.items():
            n = len(crudo(m))
            hecho = bytearray(n)
            for k, a, b in json.loads(lee("work", m + ".trace.json"))["blocks"]:
                if k == "c":
                    hecho[a - org:b - org] = b"\1" * (b - a)
            for ln in lee("src", m + ".notes").splitlines():
                if ln.startswith("D "):
                    a, b = (int(x, 0) for x in ln.split()[1:3])
                    hecho[max(0, a - org):b - org] = b"\1" * (min(b, org + n) - max(a, org))
            self.assertEqual(hecho.count(0), 0, m)

    def test_comentarios(self):
        ins = [x for x in lee("src", "juego.asm").splitlines() if re.match(r"^\t(?!defb|defw|org).*;[0-9a-f]{4}", x)]
        con = [x for x in ins if re.search(r";[0-9a-f]{4}\s+;", x)]
        self.assertGreaterEqual(100 * len(con) / len(ins), 50)

    def test_ninguna_rutina_llamada_sin_nombre(self):
        for m in ORG:
            self.assertEqual(re.findall(r"call L_[0-9A-F]{4}", lee("src", m + ".asm")), [], m)

    def test_segunda_linea(self):
        for m in ORG:
            self.assertRegex(lee("src", m + ".asm").splitlines()[1], r"^; WEST BANK - MSX \(Dinamic\) - ")

    def test_nada_de_mas(self):
        """En src no hay listados de otra division de la memoria."""
        self.assertEqual({os.path.basename(x)[:-4] for x in glob.glob(os.path.join(RAIZ, "src", "*.asm"))}, set(ORG))

    def test_nada_de_otros_juegos(self):
        malos = ["cosmic" + " sheriff", "turbo" + " girl", "turbo" + "girl", "target" + " plus", "mega" + "nova", "phan" + "tis", "hun" + "dra", "nona" + "med", "gamesoft",
                 "after " + "the war", "navy " + "moves", "mike " + "gunner", "con" + "sola"]
        for f in glob.glob(os.path.join(RAIZ, "src", "*")) + glob.glob(os.path.join(RAIZ, "tools", "*.*")) + [os.path.join(RAIZ, "Makefile")]:
            if os.path.isfile(f) and "contenido_web" not in f:
                with open(f, encoding="utf-8", errors="replace") as h:
                    t = h.read().lower()
                for x in malos:
                    self.assertNotRegex(t, r"\b%s\b" % re.escape(x), os.path.basename(f))


class Datos(unittest.TestCase):
    def test_figuras_seguidas(self):
        """40 figuras de 528 bytes, y detras las cuatro puertas, hasta 0xC000."""
        self.assertEqual(0x6800 + 40 * 528, 0xBA80)
        self.assertEqual(0xBA80 + 88 * (7 + 5 + 3 + 1), 0xC000)

    def test_tiempos(self):
        """Pasos que tarda en sacar y en disparar cada pistolero."""
        self.assertEqual({n: tuple(M.b(a + 9, 2)) for n, a in F.PISTOLEROS.items()},
                         {"bigote": (64, 64), "negro": (48, 64), "flaco": (32, 56), "alto": (16, 56), "grande": (1, 48)})
        self.assertEqual((M.b(0xD07A), M.b(0xD08A), M.b(0xD097), M.b(0xD0A6), M.b(0xD0B4), M.b(0xD0B7)), (96, 128, 64, 56, 80, 128))

    def test_figuras_de_los_pistoleros(self):
        for n, a in F.PISTOLEROS.items():
            self.assertEqual(tuple(M.b(a + 1, 4)), F.FIGURAS[n])

    def test_los_duelos_ganados_no_los_escribe_nadie(self):
        """0xC421 sale en dos ld a,(nn), y en ningun ld (nn),a ni ld hl,nn."""
        j = M.b(0x2F00, 0xD0F0)
        self.assertEqual([j[i - 1] for i in range(1, len(j)) if j[i:i + 2] == b"\x21\xC4"], [0x3A, 0x3A])

    def test_teclas_quitadas(self):
        """Las cinco lecturas del teclado del Spectrum (0xDB 0xFE) son ahora ld a,0xFF."""
        for a, fila in ((0xCAE7, 0x7F), (0xCAEE, 0xFE), (0xCAFB, 0xFE), (0xCB03, 0xFE), (0xFD80, 0xFD), (0xFD89, 0xBF)):
            self.assertEqual(M.b(a, 4), bytes([0x3E, fila, 0x3E, 0xFF]))
        self.assertNotIn(b"\xDB\xFE", M.b(0xC000, 0x100) + M.b(0xC300, 0x1800) + M.b(0xF880, 0x700))

    def test_entrada_de_cambios(self):
        self.assertEqual(M.b(0x033A, 6), bytes([0x21, 0xBC, 0x02, 0x06, 0x03, 0x7E]))

    def test_amor(self):
        self.assertEqual(M.b(0xCD8C, 4), b"AMOR")

    def test_ensamblador(self):
        """jp 0xEA90 sale trece veces."""
        self.assertEqual(M.b(0x5B00, 0xA4F0).count(b"\xC3\x90\xEA"), 13)

    def test_marcas(self):
        r = F.records()
        self.assertEqual((r[0], r[15], r[16], r[29]), (("LUCKY LUCKE", 75430), ("GRAL GRANT", 4510), ("JIMMY THE BLACK", 640), ("TOM SMITH", 100)))
        self.assertEqual(sum(p == 100 for _n, p in r), 13)

    def test_esperas(self):
        self.assertEqual([F.espera(n) for n in (1, 2, 3, 6, 9, 10, 17, 18, 19, 22, 23, 40)], [1280, 1216, 1152, 960, 768, 768, 320, 320, 320, 128, 64, 64])
        self.assertEqual((F.espera(3, 3), F.espera(6, 6)), (1088, 896))


class Web(unittest.TestCase):
    def test_nombres_sin_repetir(self):
        n = [os.path.splitext(f)[0] for _r, _d, fs in os.walk(os.path.join(RAIZ, "work", "web")) for f in fs]
        self.assertEqual(len(n), len(set(n)))

    def test_informe_sin_huecos(self):
        t = lee("work", "INFORME-WEB.md")
        for x in ("TO" + "DO", "XX" + "X", "PEND" + "IENTE", "???"):
            self.assertNotIn(x, t)
        for _r, _d, fs in os.walk(os.path.join(RAIZ, "work", "web")):
            for f in fs:
                self.assertIn(os.path.splitext(f)[0].replace("_peq", "").replace("_en", ""), t)


if __name__ == "__main__":
    unittest.main()
