"""Lo que tiene que cumplir el desensamblado del disquete: el .dsk bueno, todos sus sectores con dueno y los modulos
de codigo que, ensamblados, lo rehacen byte a byte (make disco-verify deja work/disco/rehecho.dsk)."""
import hashlib
import os
import subprocess
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DSK = os.path.join(RAIZ, "disk", "quinpl.dsk")
SHA = "b96445ff9ec43ffa74074257f6e0bf3f33cc219c"


class TestDisco(unittest.TestCase):
    def test_sha1(self):
        # el disquete no se distribuye: hay que ponerlo en disk/quinpl.dsk
        self.assertEqual(hashlib.sha1(open(DSK, "rb").read()).hexdigest(), SHA)

    def test_rehecho(self):
        ruta = os.path.join(RAIZ, "work", "disco", "rehecho.dsk")
        self.assertTrue(os.path.exists(ruta), "make disco-verify")
        self.assertEqual(open(ruta, "rb").read(), open(DSK, "rb").read())

    def test_mapa_sin_huecos(self):
        r = subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "disco_mapa.py"), "mapa"], capture_output=True,
                           text=True)
        self.assertIn("sectores sin dueno: 0", r.stdout)

    def test_imagenes_de_la_introduccion(self):
        # los cuatro sectores que pide la introduccion (b:607B) en el codigo del juego
        d = open(DSK, "rb").read()
        juego = d[0x10 * 512:0x30 * 512]
        for s in (0x210, 0x280, 0x2F0, 0x360):
            self.assertIn(bytes([0x11, s & 0xFF, s >> 8]), juego)


if __name__ == "__main__":
    unittest.main()
