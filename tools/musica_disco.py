#!/usr/bin/env python3
"""Las canciones del disquete: nueve modulos de musica para el PSG (sectores 0x130 + 12 k) y nueve para MSX-MUSIC
(0x19C + 12 k), cada uno con su motor y sus canciones en 0xA400. b:71E7 carga el que toca antes de cada fase
(tablas b:723B sin MSX-MUSIC y b:724D con ella): 0 el titulo y la demo, 1-5 las tandas (0xBC12 + 1), 6 la
contrarreloj, 7 la fase especial, 8 la especial 6. La interrupcion (b:5452) llama a 0xA400 una vez por cuadro.

Cada modulo renumera sus canciones: la 1 es la principal (b:41AE el titulo, b:4480 la de la fase) y las demas las
pide el juego en b:44F1 (2), b:4748 (3), b:4659 (4), b:6065 (5) y b:448C/4497 (3 y 5 en las fases especiales).

Como tools/musica.py: arranca el disco hasta el bucle del titulo (b:41B3), pone el modulo en 0xA400, calla
(b:57F4), pide (b:57CB) y corre el motor; la vuelta, por el estado de 0xBE00-0xBFFF (del +0x11 de los canales del
PSG solo el bit 0, como en el cartucho).

Uso:  musica_disco.py mide            que canciones suenan en cada modulo, su duracion y su vuelta
      musica_disco.py mp3 <carpeta>   los MP3 de las que el cartucho no tiene (NUEVAS)
      musica_disco.py coteja <carpetas>  grabaciones de openMSX (tools/lanza_musica_disco.ps1) contra el motor
"""
import hashlib
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
sys.path.insert(0, os.path.join(RAIZ, "..", "..", "comun", "MUSICA_COMUN"))

MAXIMO = 60 * 300
MODULOS = ["titulo", "tanda-1", "tanda-2", "tanda-3", "tanda-4", "tanda-5", "contrarreloj", "especial",
           "especial-6"]


def rutina(d, pc, **regs):
    """Como Quinpl.rutina: llama a pc con las interrupciones cerradas y deja la maquina como estaba."""
    guarda = (d.pc, d.sp, d.iff)
    d.iff = False
    d.llama(pc, **regs)
    d.pc, d.sp, d.iff = guarda


def maquina():
    from disco_run import Disco
    import musica as MU
    d = Disco()
    d.arranca()
    for k in range(400):
        d.teclas = {8: 0xFE} if k % 20 < 3 else {}
        d.cuadros(10)
        if (None, 0x41B3) in d.ejecutado:
            break
    d.teclas = {}
    return d, MU.Grabadora(d)


def pon_modulo(d, clase, k):
    import disco as D
    import disco_modulos as DM
    s, n, o = DM.MODULOS["musica_%s_%d" % (clase, k)][:3]
    datos = D.dsk()[s * D.SECTOR:(s + n) * D.SECTOR]
    d.mem[o:o + len(datos)] = datos
    d.mem[0xBC0C] = 0x80 if clase == "fm" else 0


def toca(d, gr, n, maximo=MAXIMO):
    rutina(d, 0x57F4)                 # silencio
    d.mem[0xBDD2] = 0
    rutina(d, 0x57CB, a=n)            # pide_musica
    cuadros, vistos = [], {}
    for k in range(maximo):
        gr.cuadro = []
        d.psg_escrito = []
        rutina(d, 0xA400)
        cuadros.append([(r, v) for r, v in d.psg_escrito] + gr.cuadro)
        if k > 2 and d.mem[0xBDD3] == 0:
            return cuadros, None, True
        estado = bytearray(d.mem[0xBE00:0xC000])
        if not d.mem[0xBC0C]:
            for c in (0xBE31, 0xBE51, 0xBE71):
                estado[c - 0xBE00] &= 1
        h = hashlib.md5(bytes(estado)).digest()
        if h in vistos:
            return cuadros[:k + 1], vistos[h] + 1, False
        vistos[h] = k
    return cuadros, None, False


def mide():
    import motor_musica as M
    d, gr = maquina()
    out = {}
    for clase in ("psg", "fm"):
        for k, nom in enumerate(MODULOS):
            pon_modulo(d, clase, k)
            for n in range(1, 6):
                cuadros, vuelta, parado = toca(d, gr, n)
                mudo = not any(c for c in cuadros) or (clase == "psg" and M.sonido_mudo(cuadros))
                h = hashlib.md5(repr(cuadros).encode()).hexdigest()[:8]
                out["%s_%d_%d" % (clase, k, n)] = dict(cuadros=len(cuadros), vuelta=vuelta, parado=parado,
                                                      mudo=mudo, huella=h)
                print("%-3s %d %-12s %d %5d cuadros (%6.1f s) %-14s %s %s" % (
                    clase, k, nom, n, len(cuadros), len(cuadros) / 60.0,
                    ("vuelta en %d" % vuelta) if vuelta is not None else ("acaba" if parado else "SIN VUELTA"),
                    "MUDA" if mudo else "", h), flush=True)
    os.makedirs(os.path.join(RAIZ, "work", "musica"), exist_ok=True)
    json.dump(out, open(os.path.join(RAIZ, "work", "musica", "canciones_disco.json"), "w"), indent=1)


# Las que el cartucho no tiene (huellas distintas de todas las suyas, work/huellas_rom.py): (clase, modulo, numero,
# fichero, es, en)
NUEVAS = [
    ("psg", 0, 2, "disco-intro-2", "Introducción, imagen 2", "Intro, picture 2"),
    ("psg", 0, 3, "disco-intro-3", "Introducción, imagen 3", "Intro, picture 3"),
    ("psg", 0, 4, "disco-intro-4", "Introducción, imagen 4", "Intro, picture 4"),
    ("psg", 5, 1, "disco-tanda-5", "Fases de la tanda 5", "Stages, set 5"),
    ("fm", 0, 2, "disco-intro-2", "Introducción, imagen 2", "Intro, picture 2"),
    ("fm", 0, 3, "disco-intro-3", "Introducción, imagen 3", "Intro, picture 3"),
    ("fm", 0, 4, "disco-intro-4", "Introducción, imagen 4", "Intro, picture 4"),
    ("fm", 5, 1, "disco-tanda-5", "Fases de la tanda 5", "Stages, set 5"),
    ("fm", 1, 2, "disco-vida-perdida", "Vida perdida", "Life lost"),
    ("fm", 1, 3, "disco-fase-superada", "Fase superada", "Stage clear"),
    ("fm", 8, 5, "disco-final", "El final (con la imagen de SCREEN 12)", "The ending (with the SCREEN 12 picture)"),
]


def mp3(carpeta):
    """PSG: sintetizado de nuestro motor; FM: el sonido de openMSX (work/musica/disco_fm_<k>_<n>/sonido.wav)."""
    import wave
    import numpy as np
    import lameenc
    import motor_musica as M
    os.makedirs(carpeta, exist_ok=True)
    d, gr = maquina()
    for clase, k, n, f, es, en in NUEVAS:
        pon_modulo(d, clase, k)
        cuadros, vuelta, parado = toca(d, gr, n)
        ruta = os.path.join(carpeta, "%s-%s.mp3" % (f, clase))
        if clase == "psg":
            total, fundido = M.desarrolla(cuadros, vuelta)
            M.a_mp3(M.sintetiza(total), ruta, fundido)
        else:
            w = wave.open(os.path.join(RAIZ, "work", "musica", "disco_fm_%d_%d" % (k, n), "sonido.wav"))
            hz, ca = w.getframerate(), w.getnchannels()
            x = np.frombuffer(w.readframes(w.getnframes()), dtype=np.int16).reshape(-1, ca).mean(axis=1)
            x = x[:int((len(cuadros) / 60.0 + (8.0 if vuelta is not None else 0.5)) * hz)].astype(float)
            if vuelta is not None:
                kk = min(int(8.0 * hz), len(x))
                x[-kk:] *= np.linspace(1.0, 0.0, kk)
            enc = lameenc.Encoder()
            enc.set_bit_rate(64)
            enc.set_in_sample_rate(hz)
            enc.set_channels(1)
            enc.set_quality(2)
            open(ruta, "wb").write(enc.encode(np.clip(x, -32768, 32767).astype(np.int16).tobytes()) + enc.flush())
        print(ruta, len(cuadros), "cuadros", flush=True)


def coteja(carpeta):
    """Una grabacion de tools/lanza_musica_disco.ps1 (work/musica/disco_<clase>_<k>_<n>) contra nuestro motor."""
    import coteja_musica as CM
    clase, k, n = os.path.basename(carpeta.rstrip("/")).split("_")[1:]
    om = CM.lee_omsx(os.path.join(carpeta, "escrituras.txt"))
    d, gr = maquina()
    pon_modulo(d, clase, int(k))
    nuestros, vuelta, parado = toca(d, gr, int(n), maximo=len(om))
    nuestros = [[(r, v) for r, v in c if r < 14 or r >= 0x100] for c in nuestros]
    a, b = CM.estados(om), CM.estados(nuestros)
    m = min(len(a), len(b))
    dist = [i for i in range(m) if a[i] != b[i]]
    print("%s: %d cuadros de openMSX, %d nuestros, %d comparados, %d distintos%s" % (
        os.path.basename(carpeta), len(a), len(b), m, len(dist),
        (" (el primero, %d)" % dist[0]) if dist else ""), flush=True)
    return len(dist)


if __name__ == "__main__":
    a = sys.argv[1:]
    if a and a[0] == "mide":
        mide()
    elif len(a) > 1 and a[0] == "mp3":
        mp3(a[1])
    elif len(a) > 1 and a[0] == "coteja":
        for c in a[1:]:
            coteja(c)
    else:
        sys.exit(__doc__)
