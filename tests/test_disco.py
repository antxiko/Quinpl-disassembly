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

    def test_notas_del_cartucho_casan(self):
        # tools/notas_disco.py emparejaba por el esqueleto (sin operandos) y un `call / jp c / jr` cualquiera se
        # llevaba las notas de otra rutina: ahora cada nota pasa solo si sus operandos casan con la traduccion
        def linea(m, a):
            for ln in open(os.path.join(RAIZ, "src", "disco", "quinpl_%s.asm" % m), encoding="utf-8"):
                if ";%04x" % a in ln:
                    return ln
            return ""
        self.assertNotIn("sigue_en_vista", linea("juego", 0x4247))     # es call disk_load
        self.assertNotIn("contador", linea("juego", 0x497E))           # es ld (0xBC1D),a: la tecla S
        self.assertIn("call mandos", linea("juego", 0x5469))           # mandos en 0x5560, no en 0x4458
        self.assertIn("call despacha_objeto", linea("partida", 0x8581))
        self.assertIn("ld hl,08599h", linea("partida", 0x8594))       # despacha_objeto es el de la tabla 0x8599

    def test_sin_datos_sin_identificar(self):
        # cada bloque de datos de los modulos del disco tiene nombre: lo que lee, de donde viene o que es un resto
        import glob
        for f in glob.glob(os.path.join(RAIZ, "src", "disco", "quinpl_*.asm")):
            self.assertNotIn("DATOS sin identificar", open(f, encoding="utf-8").read(), f)


if __name__ == "__main__":
    unittest.main()
