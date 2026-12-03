#!/usr/bin/env python3
"""Las canciones del cartucho tocadas por su propio motor (b14:6000), ejecutado en tools/quinpl_run.py.

Como la interrupcion (b0:55C1): banco 0x14 en 0x6000, 0x15 en 0x8000 y `call 0x6000` una vez por cuadro. b14:6000
mira 0xE00C (el slot de MSX-MUSIC, b02:97CC): con 0 toca el motor del PSG (b14:664E), si no el FM (b14:60B5).
Aqui se apuntan las escrituras de cada cuadro: el PSG por la BIOS (WRTPSG, b14:7001) y el OPLL por los puertos
0x7C/0x7D (b14:604C) con el registro 0x100 + n.

La cancion: el juego arranca hasta el titulo, se calla todo (b0:58A8), se pide (b0:587F con A) y corre el motor.
DONDE SE REPITE: el estado ENTERO de los canales (0xEE00-0xEFFF: fichas, tempo, bateria) se resume cada cuadro; el
primero que vuelve a salir marca la vuelta (del
+0x11 de los canales del PSG, que cuenta sin parar, solo el bit 0: es lo unico que usa b14:6E67). Acaba si ya no queda musica sonando (0xEC03 = 0).

Uso:  musica.py mide [fm]              duracion y vuelta de cada cancion
      musica.py psg <carpeta>           los MP3 del PSG (una vuelta y 8 s de fundido si se repite)
      musica.py escrituras <n> [fm]     las escrituras de la cancion n por cuadro (work/musica/<n>_<chip>.json)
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
# (numero, fichero, es, en, donde la pide el juego)
CANCIONES = [
    (0x01, "01-titulo", "El título", "The title", "b0:4206"),
    (0x02, "02-tanda-1", "Fases de la tanda 1", "Stages, set 1", "b0:455A (0xE012 + 2)"),
    (0x03, "03-tanda-2", "Fases de la tanda 2", "Stages, set 2", "b0:455A"),
    (0x04, "04-tanda-3", "Fases de la tanda 3", "Stages, set 3", "b0:455A"),
    (0x05, "05-tanda-4", "Fases de la tanda 4", "Stages, set 4", "b0:455A"),
    (0x06, "06-tanda-5", "Fases de la tanda 5", "Stages, set 5", "b0:455A"),
    (0x07, "07-contrarreloj", "Contrarreloj", "Against the clock", "b0:4580"),
    (0x08, "08-especial", "Fase especial", "Special stage", "b0:4569"),
    (0x09, "09-especial-2", "Fase especial (6)", "Special stage (6)", "b0:4578"),
    (0x0A, "0A-vida-perdida", "Vida perdida", "Life lost", "b0:45D7 (fin_de_vida)"),
    (0x0B, "0B-fase-superada", "Fase superada", "Stage clear", "b0:482C (fase_superada); b0:456D"),
    (0x0C, "0C-final", "El final (segunda vuelta)", "The ending (second round)", "b15:7CD8 (jefe final en la 2a vuelta); b0:457C"),
    (0x0D, "0D-game-over", "Game over", "Game over", "b0:4745 (game_over)"),
]


class Grabadora:
    def __init__(self, g):
        self.cuadro = []
        self.g = g
        orig = g.maq.escribe
        self.reg = 0

        def escribe(p, v):
            p &= 0xFF
            if p == 0x7C:
                self.reg = v & 0xFF
            elif p == 0x7D:
                self.cuadro.append((0x100 + self.reg, v & 0xFF))
            orig(p, v)
        g.maq.escribe = escribe


def maquina(fm=False):
    from quinpl_run import Quinpl
    g = Quinpl()
    g.arranca()
    g.cuadros(800)                  # el titulo
    if fm:
        g.mem[0xE00C] = 0x80        # como si b02:97CC hubiera encontrado MSX-MUSIC
    return g, Grabadora(g)


def cuadro(g, gr):
    gr.cuadro = []
    g.psg_escrito = []
    g.pon_banco(0x6000, 0x14)
    g.pon_banco(0x8000, 0x15)
    g.rutina(0x6000)
    return [(r, v) for r, v in g.psg_escrito] + gr.cuadro


def toca(g, gr, n, maximo=MAXIMO):
    g.rutina(0x58A8)                # silencio
    g.mem[0xEC02] = 0
    g.rutina(0x587F, a=n)           # pide_musica
    cuadros, vistos = [], {}
    for k in range(maximo):
        cuadros.append(cuadro(g, gr))
        if k > 2 and g.mem[0xEC03] == 0:
            return cuadros, None, True
        estado = bytearray(g.mem[0xEE00:0xF000])
        if not g.mem[0xE00C]:
            for c in (0xEE31, 0xEE51, 0xEE71):      # +0x11: del paso de la envolvente solo cuenta el bit 0 (b14:6E67)
                estado[c - 0xEE00] &= 1
        h = hashlib.md5(bytes(estado)).digest()
        if h in vistos:
            return cuadros[:k + 1], vistos[h] + 1, False
        vistos[h] = k
    return cuadros, None, False


def mide(fm=False):
    g, gr = maquina(fm)
    out = {}
    for n, f, es, en, donde in CANCIONES:
        cuadros, vuelta, parado = toca(g, gr, n)
        out["%02X" % n] = dict(cuadros=len(cuadros), vuelta=vuelta, parado=parado)
        print("%02X %-24s %5d cuadros (%6.1f s)  %s" % (n, es, len(cuadros), len(cuadros) / 60.0,
              ("vuelta en %d" % vuelta) if vuelta is not None else ("acaba" if parado else "SIN VUELTA")))
    os.makedirs(os.path.join(RAIZ, "work", "musica"), exist_ok=True)
    json.dump(out, open(os.path.join(RAIZ, "work", "musica", "canciones_%s.json" % ("fm" if fm else "psg")), "w"),
              indent=1)


def psg_mp3(carpeta):
    import motor_musica as M
    os.makedirs(carpeta, exist_ok=True)
    g, gr = maquina(False)
    for n, f, es, en, donde in CANCIONES:
        cuadros, vuelta, parado = toca(g, gr, n)
        total, fundido = M.desarrolla(cuadros, vuelta)
        M.a_mp3(M.sintetiza(total), os.path.join(carpeta, f + "-psg.mp3"), fundido)
        print(f, len(total), "cuadros")


def fm_mp3(carpeta):
    """El sonido de MSX-MUSIC grabado en openMSX (work/musica/fm_NN/sonido.wav, desde la peticion): la entrada y una
    vuelta medidas aqui (work/musica/canciones_fm.json) y 8 s mas con fundido; las que acaban, medio segundo mas."""
    import wave
    import numpy as np
    import lameenc
    os.makedirs(carpeta, exist_ok=True)
    medidas = json.load(open(os.path.join(RAIZ, "work", "musica", "canciones_fm.json")))
    for n, f, es, en, donde in CANCIONES:
        m = medidas["%02X" % n]
        w = wave.open(os.path.join(RAIZ, "work", "musica", "fm_%02X" % n, "sonido.wav"))
        hz, canales = w.getframerate(), w.getnchannels()
        x = np.frombuffer(w.readframes(w.getnframes()), dtype=np.int16).reshape(-1, canales).mean(axis=1)
        largo = m["cuadros"] / 60.0 + (8.0 if m["vuelta"] is not None else 0.5)
        x = x[:int(largo * hz)].astype(float)
        if m["vuelta"] is not None:
            k = min(int(8.0 * hz), len(x))
            x[-k:] *= np.linspace(1.0, 0.0, k)
        enc = lameenc.Encoder()
        enc.set_bit_rate(64)
        enc.set_in_sample_rate(hz)
        enc.set_channels(1)
        enc.set_quality(2)
        datos = enc.encode(np.clip(x, -32768, 32767).astype(np.int16).tobytes()) + enc.flush()
        open(os.path.join(carpeta, f + "-fm.mp3"), "wb").write(datos)
        print(f, "%.1f s" % (len(x) / hz))


if __name__ == "__main__":
    if sys.argv[1:2] == ["fm_mp3"]:
        fm_mp3(sys.argv[2])
        sys.exit()
    a = sys.argv[1:]
    if a and a[0] == "mide":
        mide(len(a) > 1 and a[1] == "fm")
    elif len(a) > 1 and a[0] == "psg":
        psg_mp3(a[1])
    elif len(a) > 1 and a[0] == "escrituras":
        fm = len(a) > 2 and a[2] == "fm"
        g, gr = maquina(fm)
        cuadros, vuelta, parado = toca(g, gr, int(a[1], 16))
        os.makedirs(os.path.join(RAIZ, "work", "musica"), exist_ok=True)
        json.dump(dict(cuadros=cuadros, vuelta=vuelta),
                  open(os.path.join(RAIZ, "work", "musica", "%s_%s.json" % (a[1], "fm" if fm else "psg")), "w"))
    else:
        sys.exit(__doc__)
