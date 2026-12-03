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
        self.dta = 0x0080
        self.mem[0xFB22] = SLOT_DISCO
        self.mem[0xFCC1] = 0x00                   # EXPTBL: la BIOS en el slot 0, sin expandir
        self.mem[0xFC4A] = 0x00                   # HIMEM
        self.mem[0xFC4B] = 0xF3
        self.mem[0x002D] = 0x02 if msx2mas else 0x01
        self.mem[0xF37D] = 0xC9                   # el BDOS: se atrapa al llamarlo
        self.mem[0xFD9A] = self.mem[0xFD9F] = 0xC9

    # la memoria es RAM en las cuatro paginas: escribir siempre escribe (el mapper del cartucho no existe aqui)
    def _escribir(self, d, v):
        self.mem[d & 0xFFFF] = v & 0xFF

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
        self.lecturas.append(("phydio", self.cuadro, sec, n, dest, self._llamado_desde()))
        for k in range(n):
            o = (sec + k) * SECTOR
            if escribe:
                self.dsk[o:o + SECTOR] = self.mem[dest + k * SECTOR:dest + (k + 1) * SECTOR]
            else:
                for i in range(SECTOR):
                    self.mem[(dest + k * SECTOR + i) & 0xFFFF] = self.dsk[o + i]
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
            self.a = 0
        else:
            raise RuntimeError("BDOS 0x%02X sin hacer" % c)

    def _llamado_desde(self):
        sp = self.sp
        return self.mem[sp] | (self.mem[(sp + 1) & 0xFFFF] << 8)

    def paso(self):
        if self.pc == 0x4010 and self.pag1_disco:
            self.phydio()
            self.pc = self._pop()
            return
        if self.pc == 0xF37D:
            self.bdos()
            self.pc = self._pop()
            return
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
