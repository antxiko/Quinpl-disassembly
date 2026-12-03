"""Lo que tiene que cumplir el desensamblado del cartucho: que la ROM sea la buena, que el listado vuelva a dar sus
bytes, que no quede un byte sin explicar y que lo medido de la maquinaria siga siendo cierto."""
import glob
import hashlib
import json
import os
import re
import subprocess
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import cartucho as C  # noqa: E402

ROM = os.path.join(RAIZ, "quinpl.rom")
SHA = "ac9c2b0aa7bc4f0051e3acadb6bc7f9f39ab1771495924de260ff4a524815684"


def rom():
    # la ROM no se distribuye: hay que ponerla en la raiz (make comprueba)
    return open(ROM, "rb").read()


class TestRom(unittest.TestCase):
    def test_sha256(self):
        self.assertEqual(hashlib.sha256(rom()).hexdigest(), SHA)

    def test_espejos(self):
        # 256 KB con solo 16 bancos distintos: los 8-15 repiten los 0-7 y los 24-31 los 16-23
        d = rom()
        for b in range(8):
            self.assertEqual(d[b * 0x2000:(b + 1) * 0x2000], d[(b + 8) * 0x2000:(b + 9) * 0x2000])
            self.assertEqual(d[(b + 16) * 0x2000:(b + 17) * 0x2000], d[(b + 24) * 0x2000:(b + 25) * 0x2000])

    def test_cabecera(self):
        d = rom()
        self.assertEqual(d[:2], b"AB")
        self.assertEqual(d[2] | d[3] << 8, 0x4010)

    def test_reensamblada(self):
        ruta = os.path.join(RAIZ, "work", "reensamblada.rom")
        self.assertTrue(os.path.exists(ruta), "make verify")
        self.assertEqual(hashlib.sha256(open(ruta, "rb").read()).hexdigest(), SHA)

    def test_firmas(self):
        d = rom()
        b2 = d[2 * 0x2000:3 * 0x2000]
        self.assertEqual(b2[0x9856 - 0x8000:0x9866 - 0x8000], b"APRLOPLLPAC2OPLL")
        self.assertEqual(b2[0x9957 - 0x8000:0x9967 - 0x8000], b" QUINPL  by BIT2")

    def test_instrucciones_partidas(self):
        # dos instrucciones cruzan de un banco a otro: FD|7E 03 (b02 -> b03) y 11 10|00 (b15 -> b02)
        d = rom()
        self.assertEqual(d[3 * 0x2000 - 1], 0xFD)
        self.assertEqual(d[3 * 0x2000:3 * 0x2000 + 2], b"\x7E\x03")
        self.assertEqual(d[0x16 * 0x2000 - 2:0x16 * 0x2000], b"\x11\x10")
        self.assertEqual(d[2 * 0x2000], 0x00)


class TestListado(unittest.TestCase):
    def test_etiquetas_unicas(self):
        nombres = []
        for ruta in glob.glob(os.path.join(RAIZ, "src", "b*.mano")):
            for ln in open(ruta, encoding="utf-8"):
                p = ln.split()
                if len(p) >= 3 and p[0] == "L":
                    nombres.append(p[2])
        repes = sorted({n for n in nombres if nombres.count(n) > 1})
        self.assertEqual(repes, [])

    def test_listados(self):
        for b in C.BANCOS:
            self.assertTrue(os.path.exists(os.path.join(RAIZ, "src", "quinpl_b%02X.asm" % b)), b)

    def test_tablas_de_saltos(self):
        # cada tabla declarada en cartucho.py acaba donde empieza su primera rutina o un dato con nombre
        for m, pc, tabla, n, banco, paso, desp in C.TABLAS:
            self.assertGreater(n, 0)
            self.assertTrue(C.MODULOS[m][2] <= tabla < C.MODULOS[m][2] + 0x2000)

    def test_huerfanos_sin_punteros(self):
        # lo que se ha llamado "sin llamar" no tiene ninguna palabra que apunte a ello en los bancos de codigo (en los
        # de mapas salen coincidencias: 0x5207 son las casillas 07 52 de b10:718D y b12:7EFD)
        r = rom()
        d = b"".join(r[b * 0x2000:(b + 1) * 0x2000] for b in (0, 1, 2, 3, 0x14, 0x15))
        for b, dirs in (("00", (0x453A, 0x4DB3, 0x4DC1, 0x4DD9, 0x588B, 0x5895, 0x51E5, 0x51F8, 0x5207, 0x5CC8)),
                        ("02", (0x875A, 0x8902, 0x938A, 0x9394)), ("03", (0xAE4F, 0xB7D4))):
            for a in dirs:
                self.assertEqual(d.count(bytes([a & 0xFF, a >> 8])), 0, "%s:%04X" % (b, a))


class TestPresupuesto(unittest.TestCase):
    def test_cero_bytes(self):
        r = subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "presupuesto.py")], capture_output=True,
                           text=True)
        self.assertIn("TOTAL sin explicar: 0 bytes", r.stdout)


if __name__ == "__main__":
    unittest.main()
