#!/usr/bin/env python3
"""El disquete de Quinpl ejecutado: tools/ejecuta.py (Z80, interrupcion por cuadro, la BIOS en Python) sobre una
maquina de 64 KB de RAM con la disquetera atrapada. Sirve para medir que sectores se leen, donde y cuando.

La maquina:
- Las cuatro paginas son RAM (el juego del disco corre en RAM); la BIOS se atrapa por su direccion (pagina 0).
- La disquetera: llamar a 0x4010 con la pagina 1 puesta en el slot del disco (DRVINF 0xFB22, por ENASLT) es PHYDIO:
  A = unidad, B = sectores, C = medio, DE = primer sector, HL = destino, Cy = escribir. Se sirve del .dsk.
- El BDOS (0xF37D): 0x1A pone el DTA, 0x2F lee sectores (DE el primero, H cuantos) al DTA.
- LECTURAS: cada PHYDIO/BDOS se apunta (cuadro, sector, cuantos, destino, pc del que llama).

Uso: d = Disco(); d.arranca(); d.cuadros(600)
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
from ejecuta import Partida  # noqa: E402

SECTOR = 512
SLOT_DISCO = 0x02            # lo que se pone en DRVINF (0xFB22): un slot cualquiera que no sea el de la RAM
SLOT_RAM = 0x03


class Disco(Partida):
    def __init__(self, dsk=None, msx2mas=True):
        if dsk is None:
            dsk = open(os.path.join(RAIZ, "disk", "quinpl.dsk"), "rb").read()
        self.dsk = bytearray(dsk)
        super().__init__(bytes(0x2000 * 4), msx2=True)
        self.mem[0x4000:0xC000] = bytes(0x8000)
        self.bancos = {0x4000: None, 0x6000: None, 0x8000: None, 0xA000: None}
        if msx2mas:
            self.vdp.ident = 0x04                 # S#1 bits 1-5 = 2: V9958 (el disco lo mira en 0x8287)
        self.pag1_disco = False
        self.lecturas = []
        self.origen = [None] * 0x10000          # de que byte del disco viene cada byte de la RAM (sector * 512 + i)
        self.codigo_disco = set()                # bytes del disco ejecutados (como primer byte de instruccion)
        self._ult = None
        self.dta = 0x0080
        self.mem[0xFB22] = SLOT_DISCO
        self.mem[0xFCC1] = 0x00                   # EXPTBL: la BIOS en el slot 0, sin expandir
        self.mem[0xFC4A] = 0x00                   # HIMEM
        self.mem[0xFC4B] = 0xF3
        self.mem[0x002D] = 0x02 if msx2mas else 0x01
        self.mem[0xF37D] = 0xC9                   # el BDOS: se atrapa al llamarlo
        self.mem[0xFD9A] = self.mem[0xFD9F] = 0xC9

    # la memoria es RAM en las cuatro paginas: escribir siempre escribe (el mapper del cartucho no existe aqui).
    # Las copias de LDI/LDIR/LDD/LDDR llevan consigo el origen del byte copiado; lo demas lo borra.
    def _leer(self, d):
        self._ult = d & 0xFFFF
        return super()._leer(d)

    def _escribir(self, d, v):
        d &= 0xFFFF
        self.mem[d] = v & 0xFF
        op = getattr(self, "_op", None)
        if op is not None and op >= 0 and self.mem[op] == 0xED and self.mem[(op + 1) & 0xFFFF] in (0xA0, 0xB0, 0xA8, 0xB8):
            self.origen[d] = self.origen[self._ult] if self._ult is not None else None
        else:
            self.origen[d] = None

    def pon_banco(self, ventana, banco):
        pass

    def banco_de(self, a):
        return None

    def bios(self, pc):
        if pc == 0x0024:                          # ENASLT: A el slot, H la pagina
            if (self.h >> 6) & 3 == 1:
                self.pag1_disco = (self.a == self.mem[0xFB22])
            return
        if pc == 0x0138:                          # RSLREG
            self.a = 0xFF
            return
        super().bios(pc)
        if pc in (0x0041, 0x0044, 0x0047, 0x0093, 0x0141):
            self.iff = True                       # la BIOS de verdad acaba estas con `ei` (tools/quinpl_run.py)

    def phydio(self):
        sec = (self.d << 8) | self.e
        n, dest = self.b, (self.h << 8) | self.l
        escribe = self.f & 1
        self.lecturas.append(("escribe" if escribe else "phydio", self.cuadro, sec, n, dest, self._llamado_desde()))
        for k in range(n):
            o = (sec + k) * SECTOR
            if escribe:
                self.dsk[o:o + SECTOR] = self.mem[dest + k * SECTOR:dest + (k + 1) * SECTOR]
            else:
                for i in range(SECTOR):
                    self.mem[(dest + k * SECTOR + i) & 0xFFFF] = self.dsk[o + i]
                    self.origen[(dest + k * SECTOR + i) & 0xFFFF] = o + i
        self.f &= ~1                              # sin error
        self.b = 0

    def bdos(self):
        c = self.c
        if c == 0x1A:
            self.dta = (self.d << 8) | self.e
        elif c == 0x2F:
            sec = (self.d << 8) | self.e
            n = self.h
            self.lecturas.append(("bdos", self.cuadro, sec, n, self.dta, self._llamado_desde()))
            for k in range(n * SECTOR):
                self.mem[(self.dta + k) & 0xFFFF] = self.dsk[sec * SECTOR + k]
                self.origen[(self.dta + k) & 0xFFFF] = sec * SECTOR + k
            self.a = 0
        else:
            raise RuntimeError("BDOS 0x%02X sin hacer" % c)

    def _llamado_desde(self):
        sp = self.sp
        return self.mem[sp] | (self.mem[(sp + 1) & 0xFFFF] << 8)

    parada = None                                 # pc donde pararse (paso() no avanza; parado = True)
    parado = False

    def paso(self):
        if self.parada is not None and self.pc == self.parada:
            self.parado = True
            return
        if self.pc == 0x4010 and self.pag1_disco:
            self.phydio()
            self.pc = self._pop()
            return
        if self.pc == 0xF37D:
            self.bdos()
            self.pc = self._pop()
            return
        o = self.origen[self.pc]
        if o is not None:
            self.codigo_disco.add(o)
        super().paso()

    def foto_yjk(self, pagina=None):
        """La pantalla de SCREEN 12 (YJK): 256 bytes por linea desde la pagina de R#2 (64 KB)."""
        from yjk import yjk
        r = self.vdp.r
        pag = ((r[2] >> 5) & 1) if pagina is None else pagina
        base = pag * 0x10000
        return yjk(bytes(self.vdp.vram[base:base + 256 * 212]))

    def arranca(self):
        """Como el MSX con disco: el sector 0 en 0xC000 y `call 0xC01E` con Cy = 1."""
        self.mem[0xC000:0xC200] = self.dsk[:SECTOR]
        for i in range(SECTOR):
            self.origen[0xC000 + i] = i
        self.sp = 0xF000
        self._push(0x0000)
        self.f |= 1
        self.pc = 0xC01E


if __name__ == "__main__":
    d = Disco()
    d.arranca()
    for _ in range(10):
        d.cuadros(60)
        print(d.cuadro, hex(d.pc), d.lecturas[-3:])


def en_fase(fase, msx2mas=True):
    """Una partida del disco que empieza en la fase `fase`: salta la introduccion con ESPACIO (0x60C8 lo mira), espera
    al bucle del titulo (0x41B3), pulsa ESPACIO y al llegar a 0x4257 (la fase, con 0xBC10 ya borrada en 0x4227) pone
    la fase. Como quinpl_run.en_fase."""
    d = Disco(msx2mas=msx2mas)
    d.arranca()
    for k in range(400):
        d.teclas = {8: 0xFE} if k % 20 < 3 else {}
        d.cuadros(10)
        if (None, 0x41B3) in d.ejecutado:
            break
    d.teclas = {}
    d.cuadros(20)
    d.teclas = {8: 0xFE}
    d.parada = 0x4257
    for _ in range(200):
        d.cuadros(1)
        if d.parado:
            break
    else:
        raise RuntimeError("no llega a 0x4257")
    d.parada, d.parado = None, False
    d.teclas = {}
    d.mem[0xBC10] = fase
    return d
