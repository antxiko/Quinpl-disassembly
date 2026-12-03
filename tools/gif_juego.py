#!/usr/bin/env python3
"""GIF jugados del cartucho: el juego corriendo en tools/quinpl_run.py con su propio codigo, una imagen cada 3
cuadros (20 por segundo; el MSX japones va a 60 Hz).

Las partidas son las CUATRO DEMOS del propio juego (b0:441B): fases 0, 14, 23 y 37. Lo que leen como pulsaciones
(banco 0x10 desde 0x7800, un byte cada 16 cuadros, b0:5781) no son partidas grabadas sino bytes de codigo Z80: el
juego se mueve con eso, sin que nadie le meta pulsaciones a ciegas. Cotejado con
openMSX (tools/omsx_demos.tcl): la posicion del jugador en cada byte de pulsaciones es la misma en las cuatro demos
(salvo la primera muestra de la 1 y la 2, un punto en Y), y el byte llega cada 16 cuadros en los dos. El fundido
del final dura en openMSX unos 33 cuadros mas (nuestro emulador no espera al VDP): el GIF acaba en el ultimo byte
de pulsaciones + 16 cuadros, antes del fundido.

Escenas:
  demos <carpeta>          las cuatro demos (demo-0.gif ... demo-3.gif)
  jefes <carpeta>          las seis fases de jefe, 20 s con el jugador quieto (jefe-10.gif ... jefe-final.gif)
  presentacion <fichero>   el logotipo de Bit2 con los sprites por su camino (b01:7600), hasta el titulo

Uso:  gif_juego.py demos work/gif
      gif_juego.py presentacion work/gif/presentacion.gif
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from quinpl_run import Quinpl  # noqa: E402

CADA = 3


def cuadro(g):
    """Un cuadro y su foto: la pantalla va partida por la interrupcion de linea (arriba el marcador, abajo la fase),
    pero Quinpl activa la interrupcion de linea (R0 bit 4) despues del VBLANK, asi que en los registros del VBLANK
    no esta: si en ESTE cuadro hubo interrupcion de linea, se monta la foto partida con sus registros."""
    g.regs_linea = None
    g.cuadros(1)
    if g.regs_linea is not None:
        r = bytearray(g.regs_cuadro)
        r[0] |= 0x10
        g.regs_cuadro = bytes(r)
        return g.foto_partida()
    return g.foto()


def guarda(fotos, ruta):
    out, dur = [], []
    for im in fotos:
        if out and im.tobytes() == out[-1].tobytes():
            dur[-1] += 1000 * CADA // 60
        else:
            out.append(im)
            dur.append(1000 * CADA // 60)
    out[0].save(ruta, save_all=True, append_images=out[1:], duration=dur, loop=0, optimize=True)
    print(ruta, len(out), "imagenes", sum(dur) // 1000, "s", os.path.getsize(ruta) // 1024, "KB", flush=True)


def demos(carpeta):
    os.makedirs(carpeta, exist_ok=True)
    g = Quinpl()
    g.arranca()
    lecturas = []
    orig = g.paso

    def paso():
        if g.pc == 0x5781 and g.banco_de(0x5781) == 0:
            lecturas.append(g.cuadro)
        orig()
    g.paso = paso
    hechas = 0
    while hechas < 4:
        while not g.mem[0xE005]:
            g.cuadros(1)
        fotos, cuadros = [], []
        del lecturas[:]
        while g.mem[0xE005]:
            im = cuadro(g)
            if g.cuadro % CADA == 0:
                fotos.append(im)
                cuadros.append(g.cuadro)
        fin = lecturas[-1] + 16
        guarda([f for f, c in zip(fotos, cuadros) if c <= fin], os.path.join(carpeta, "demo-%d.gif" % hechas))
        hechas += 1


JEFES = [(0x09, "jefe-10"), (0x13, "jefe-20"), (0x1D, "jefe-30"), (0x27, "jefe-40"), (0x31, "jefe-50"),
         (0x33, "jefe-final")]


def jefes(carpeta):
    """Las fases de jefe (b0:529D) con el jugador quieto: el jefe hace lo suyo con su propio codigo, 20 s."""
    from quinpl_run import en_fase
    os.makedirs(carpeta, exist_ok=True)
    for fase, nombre in JEFES:
        g = en_fase(fase)
        fotos = []
        for _ in range(60 * 20):
            im = cuadro(g)
            if g.cuadro % CADA == 0:
                fotos.append(im)
        guarda(fotos, os.path.join(carpeta, nombre + ".gif"))


def presentacion(ruta):
    g = Quinpl()
    g.arranca()
    fotos = []
    for _ in range(800):
        g.cuadros(1)
        if g.cuadro % CADA == 0:
            fotos.append(g.foto())
        if g.mem[0xEC03] == 1:              # el titulo ya pidio su musica
            break
    guarda(fotos, ruta)


if __name__ == "__main__":
    a = sys.argv[1:]
    if len(a) == 2 and a[0] == "demos":
        demos(a[1])
    elif len(a) == 2 and a[0] == "jefes":
        jefes(a[1])
    elif len(a) == 2 and a[0] == "presentacion":
        presentacion(a[1])
    else:
        sys.exit(__doc__)
