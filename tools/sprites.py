#!/usr/bin/env python3
"""Todos los dibujos de sprites del cartucho y quien los usa, medido con el juego corriendo (tools/quinpl_run.py).

La tabla de patrones (VRAM 0xF000-0xF7FF: 64 dibujos de 16 x 16, el numero de dibujo es el primero de sus cuatro
de 8 x 8) la llena carga_sprites (b0:520F) en cada fase: 0x00-0x3C los comunes (b7:6000), 0x40-0x5C el jugador
segun el traje (b7:6200-64FF), 0x60-0x6C las bolas (b0:5DF4), 0x70 (b7:6640), 0x74-0x7C (b7:65C0) y 0x80-0xFC
las cuatro piezas de enemigos de la fase (b7:6680-7FFF, b0:5406) o el jefe (banco 0x16, b0:53A2).
Aqui se mide:
  - de donde sale cada patron: las LDIRVM (BIOS 0x005C) a 0xF000-0xF7FF, con su banco y direccion de origen;
  - que dibujos se ven: cada cuadro, la tabla de atributos de 0xE680 (32 sprites: Y, X, dibujo, color);
  - quien los pone: cada escritura al dibujo de una ficha (0xE702 + 16 n) con el pc que la hace.
La cobertura: el titulo, la demo y cada una de las 52 fases un rato con el mando al azar. Lo que no sale es "no
visto en la cobertura", no "sin uso" (eso pide una prueba aparte).

Uso:  sprites.py mide              -> work/sprites.json
      sprites.py hojas <carpeta>   las hojas de cada bloque (1:1 y x3), con el numero de dibujo encima
"""
import json
import os
import random
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)

# los bloques de dibujos de sprites de la ROM: (nombre, banco, desde, hasta)
BLOQUES = [
    ("comunes", 0x07, 0x6000, 0x6200),
    ("trajes", 0x07, 0x6200, 0x6500),
    ("otros", 0x07, 0x65C0, 0x6680),
    ("enemigos", 0x07, 0x6680, 0x8000),
    ("bolas", 0x00, 0x5DF4, 0x5E74),
    ("jefes", 0x16, 0x6000, 0x7800),
]


class Medida:
    def __init__(self):
        self.origen = {}            # direccion de VRAM (de 32 en 32) -> (banco, direccion de la ROM)
        self.vistos = {}            # (banco, dir) -> set(fases)
        self.pone = {}              # dibujo -> set(pc)
        self.contexto = "titulo"

    def engancha(self, g):
        m = self
        orig_bios = g.bios

        def bios(pc):
            if pc == 0x005C:
                hl, de, bc = (g.h << 8) | g.l, (g.d << 8) | g.e, (g.b << 8) | g.c
                if 0xF000 <= de < 0xF800 and hl >= 0x4000:
                    banco = g.banco_de(hl)
                    for k in range(0, bc, 32):
                        m.origen[(de + k) & 0xFFE0] = (banco, hl + k)
            orig_bios(pc)
        g.bios = bios
        orig_esc = g._escribir

        def escribir(d, v):
            d &= 0xFFFF
            if 0xE700 <= d < 0xE900 and (d - 0xE700) % 16 == 2:
                m.pone.setdefault(v & 0xFF, set()).add(g._op)
            orig_esc(d, v)
        g._escribir = escribir

    def mira(self, g):
        for s in range(32):
            y, x, dib = g.mem[0xE680 + 4 * s], g.mem[0xE681 + 4 * s], g.mem[0xE682 + 4 * s]
            if y in (0xD8, 0xD7, 0xEC) or y >= 0xD0:
                continue
            o = self.origen.get(0xF000 + (dib & 0xFC) * 8)
            if o:
                self.vistos.setdefault(o, set()).add(self.contexto)


def mide():
    from quinpl_run import Quinpl
    m = Medida()
    random.seed(5)
    g = Quinpl()
    m.engancha(g)
    g.arranca()
    for _ in range(1300):                       # el titulo y la primera demo
        g.cuadros(1)
        m.contexto = "demo" if g.mem[0xE005] else "titulo"
        m.mira(g)
    for f in range(0x34):
        m.contexto = "fase %d" % (f + 1)
        g = Quinpl()                            # como quinpl_run.en_fase, con los ganchos puestos desde el principio
        m.engancha(g)
        g.arranca()
        g.cuadros(700)
        g.mem[0xE600] = 0xFF
        while g.pc != 0x4282:
            g.paso()
        g.mem[0xE010] = f
        for k in range(60):
            g.palanca = {0: random.choice([0, 3, 7, 3, 7, 1, 5])}
            g.botones = random.choice([set(), {1}, set(), {3}])
            g.cuadros(6)
            m.mira(g)
        print(m.contexto, len(m.vistos), flush=True)
    out = {"vistos": {"%02X:%04X" % k: sorted(v) for k, v in m.vistos.items()},
           "pone": {"%02X" % k: sorted("%04X" % p for p in v if p is not None and p >= 0) for k, v in m.pone.items()}}
    json.dump(out, open(os.path.join(RAIZ, "work", "sprites.json"), "w"), indent=0)


def piezas_por_fase():
    """Que fases normales cargan cada pieza de enemigos, leido de las tablas del cartucho: b0:53D2 (el juego de cada
    fase), b0:5406 (cuatro piezas por juego) y b0:5442 (la direccion de cada pieza en el banco 7). Las de jefe
    (10, 20, 30, 40, 50 y 52) cargan el jefe en su lugar (b0:529D). -> {pieza: (direccion, [fases])}"""
    r = rom()
    b0 = r[0:0x2000]
    w = lambda a: b0[a - 0x4000] | b0[a - 0x3FFF] << 8  # noqa: E731
    jefes = {0x09, 0x13, 0x1D, 0x27, 0x31, 0x33}
    out = {k: (w(0x5442 + 2 * (k - 1)), []) for k in range(1, 25)}
    for f in range(0x34):
        if f in jefes:
            continue
        j = b0[0x53D2 - 0x4000 + f]
        for p in b0[0x5406 - 0x4000 + 4 * j:0x5406 - 0x4000 + 4 * j + 4]:
            if p:
                out[p][1].append(f + 1)
    return out


def rom():
    return open(os.path.join(RAIZ, "quinpl.rom"), "rb").read()


def bytes_bloque(r, banco, a, z):
    base = banco * 0x2000 if banco < 8 else 0x20000 + (banco - 0x10) * 0x2000
    org = 0x4000 if banco == 0 else 0x6000 if banco in (0x07, 0x16, 0x14, 0x15, 0x10, 0x11, 0x12, 0x13, 0x17) or banco in (4, 5, 6) else 0x8000
    return r[base + a - org:base + z - org]


def dibujo(datos):
    """Un sprite de 16 x 16 (cuatro de 8 x 8: arriba-izq, abajo-izq, arriba-der, abajo-der)."""
    from PIL import Image
    im = Image.new("1", (16, 16))
    px = im.load()
    for q, (ox, oy) in enumerate(((0, 0), (0, 8), (8, 0), (8, 8))):
        for y in range(8):
            b = datos[q * 8 + y]
            for x in range(8):
                px[ox + x, oy + y] = (b >> (7 - x)) & 1
    return im


def hojas(carpeta):
    from PIL import Image, ImageDraw
    os.makedirs(carpeta, exist_ok=True)
    r = rom()
    medida = json.load(open(os.path.join(RAIZ, "work", "sprites.json")))["vistos"]
    for nombre, banco, a, z in BLOQUES:
        datos = bytes_bloque(r, banco, a, z)
        n = len(datos) // 32
        col = 16
        fil = (n + col - 1) // col
        im = Image.new("RGB", (col * 20, fil * 30), (32, 32, 48))
        d = ImageDraw.Draw(im)
        for k in range(n):
            x, y = (k % col) * 20, (k // col) * 30
            visto = "%02X:%04X" % (banco, a + 32 * k) in medida
            color = (255, 255, 255) if visto else (150, 150, 150)
            sp = dibujo(datos[32 * k:32 * k + 32]).convert("RGB")
            px = sp.load()
            for yy in range(16):
                for xx in range(16):
                    if px[xx, yy] != (0, 0, 0):
                        px[xx, yy] = color
            im.paste(sp, (x + 2, y + 12))
            d.text((x + 2, y), "%X" % k, fill=(255, 220, 0) if visto else (120, 120, 120))
        im.save(os.path.join(carpeta, "sprites-%s.png" % nombre))
        im.resize((im.width * 3, im.height * 3), 0).save(os.path.join(carpeta, "sprites-%s_x3.png" % nombre))
        print(nombre, n, "dibujos,", sum(1 for k in range(n) if "%02X:%04X" % (banco, a + 32 * k) in medida), "vistos")


if __name__ == "__main__":
    a = sys.argv[1:]
    if a == ["mide"]:
        mide()
    elif len(a) == 2 and a[0] == "hojas":
        hojas(a[1])
    else:
        sys.exit(__doc__)
