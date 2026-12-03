"""Lo que tiene que cumplir la web (docs/): las cifras de la portada son las del listado, las dos lenguas tienen las
mismas paginas, todo lo que enlazan existe, no se nombra otro juego de la serie (salvo donde la comparacion ES el
contenido) y estan todos los bloques de sprites de la ROM."""
import glob
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DOCS = os.path.join(RAIZ, "docs")
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import contenido_web as C  # noqa: E402

OTROS_JUEGOS = (
    "Tennis", "Pitfall", "Temptations", "Stardust", "Ale Hop", "Colt 36", "Antarctic", "Athletic Land",
    "Monkey Academy", "F-1 Spirit", "Pippols", "Time Pilot", "Frogger", "Super Cobra", "Billiards", "Mahjong",
    "Hyper Rally", "Nemesis", "Demonia", "Cabbage", "Hole in One", "Casio World Open", "3D Golf", "Konami's Baseball",
    "Yie Ar Kung-Fu", "King's Valley", "Sky Jaguar", "Mopi Ranger", "War in Middle Earth", "Ping Pong", "Road Fighter",
    "Hyper Sports", "Hyper Olympic", "Goonies", "Knightmare", "Twin Bee", "Circus Charlie", "Comic Bakery",
    "Magical Tree", "King Kong", "Vampire Killer", "Q*bert", "Quarth", "Metal Gear", "Space Manbow", "Salamander",
    "Parodius", "Usas", "Galious", "Goemon", "Hinotori", "Shalom", "Rastan", "Dunk Shot", "Pennant", "Game Master",
    "Synthesizer", "Majutsushi", "Pooyan", "Malaya", "Bosconian", "Alcazar", "Higemaru", "Golvellius", "Snatcher",
    "Lupin", "Elevator Action", "Pony Canyon",
)
# Contra / Gryzor solo donde la comparacion es el contenido
CONTRA_PERMITIDO = ("CURIOSITIES.md", "CURIOSIDADES.md")


def lee(ruta):
    return open(ruta, encoding="utf-8").read()


def paginas():
    return glob.glob(os.path.join(DOCS, "*.md")) + glob.glob(os.path.join(DOCS, "es", "*.md"))


class TestWeb(unittest.TestCase):
    def test_las_cifras_de_la_portada_son_las_del_listado(self):
        n = c = 0
        etiquetas = 0
        for f in glob.glob(os.path.join(RAIZ, "src", "quinpl_b*.asm")):
            for ln in open(f, encoding="utf-8"):
                if re.match(r"^[A-Za-z_][A-Za-z_0-9]*:", ln):
                    etiquetas += 1
                m = re.match(r"^\t.*;([0-9a-f]{4})(.*)$", ln)
                if m:
                    n += 1
                    c += ";" in m.group(2)
        self.assertEqual((n, c, etiquetas), (C.INSTRUCCIONES, C.COMENTARIOS, C.RUTINAS))
        self.assertEqual(C.CODIGO + C.DATOS, 16 * 8192)

    def test_las_dos_lenguas_tienen_las_mismas_paginas(self):
        en = sorted(os.path.basename(p) for p in glob.glob(os.path.join(DOCS, "*.md")))
        es = sorted(os.path.basename(p) for p in glob.glob(os.path.join(DOCS, "es", "*.md")))
        self.assertEqual(len(en), len(es))
        self.assertEqual(len(en), sum(len(b) for b in C.PAGINAS))

    def test_lo_enlazado_existe(self):
        for p in paginas():
            base = os.path.dirname(p)
            for m in re.finditer(r"\]\(([^)#]+)\)", lee(p)):
                u = m.group(1)
                if u.startswith("http") or u.endswith(".html"):
                    continue
                self.assertTrue(os.path.exists(os.path.normpath(os.path.join(base, u))), "%s -> %s" % (p, u))

    def test_no_se_nombra_otro_juego_de_la_serie(self):
        for p in paginas() + [os.path.join(RAIZ, f) for f in ("README.md", "README.es.md", "LICENSE",
                                                              "AVISO-LEGAL.md", "LEGAL-NOTICE.md")]:
            t = lee(p)
            for j in OTROS_JUEGOS:
                self.assertNotIn(j, t, "%s nombra a %s" % (p, j))
            if os.path.basename(p) not in CONTRA_PERMITIDO:
                self.assertIsNone(re.search(r"\bContra\b", t), p)

    def test_estan_todos_los_bloques_de_sprites(self):
        import sprites as S
        for p in (os.path.join(DOCS, "THE-GRAPHICS.md"), os.path.join(DOCS, "es", "LOS-GRAFICOS.md")):
            t = lee(p)
            for nombre, banco, a, z in S.BLOQUES:
                self.assertIn("sprites-%s.png" % nombre, t)
                self.assertIn("b%02X:%04X" % (banco, a), t)

    def test_las_musicas_estan(self):
        import musica
        for n, f, es, en, donde in musica.CANCIONES:
            for chip in ("psg", "fm"):
                self.assertTrue(os.path.exists(os.path.join(DOCS, "musica", "%s-%s.mp3" % (f, chip))), f)


if __name__ == "__main__":
    unittest.main()
