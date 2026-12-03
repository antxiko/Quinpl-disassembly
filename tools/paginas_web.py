#!/usr/bin/env python3
"""Las paginas de la web (docs/*.md en ingles, docs/es/*.md en castellano) y sus imagenes, desde lo medido:
tools/fases.py (work/fases), gif_juego.py (work/gif), imagenes_disco.py (work/img/screen12), sprites.py
(work/sprites.json, work/img/sprites-*.png), musica.py y musica_disco.py (work/mp3), textos.py, tabla_rom_disco.py
(work/tabla_rom_disco.json) y gryzor.py (work/gryzor_tramos.json). Los textos fijos de las paginas, en
tools/paginas_fijas.py.

Uso:  paginas_web.py imagenes      copia y prepara las imagenes y los MP3 en docs/
      paginas_web.py paginas       escribe las paginas .md
"""
import json
import os
import shutil
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))

DOCS = os.path.join(RAIZ, "docs")
IMG = os.path.join(DOCS, "imagenes")
MUS = os.path.join(DOCS, "musica")
W = os.path.join(RAIZ, "work")


def h(s):
    return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")


# ------------------------------------------------------------------------------------------------ imagenes
def letras():
    """Las hojas de letras de la pagina 3 de la VRAM como las deja la fase 1 (con su paleta): Y 0x00-0xBF las letras
    de los tableros (b6:6380, b4, b5) y Y 0xC0-0xFF la fuente (b6:6000, b0:5121). Cuatro recortes de 256 x 64."""
    from PIL import Image
    from quinpl_run import en_fase
    g = en_fase(0)
    g.cuadros(120)
    rom = open(os.path.join(RAIZ, "quinpl.rom"), "rb").read()
    out = {}
    # las tres hojas, dibujadas desde los bytes de la ROM (SCREEN 5: dos puntos por byte, 128 bytes por linea) con
    # la paleta de la fase 1; b6:6380 son las 57 lineas de abajo de la hoja de Y 0x00 (b0:500D las copia alli)
    for banco, desde, nombre in ((6, 0x6380, "letras-00"), (4, 0x6000, "letras-40"), (5, 0x6000, "letras-80")):
        datos = rom[banco * 0x2000 + desde - 0x6000:(banco + 1) * 0x2000]
        im = Image.new("RGB", (256, len(datos) // 128))
        px = im.load()
        for k, b in enumerate(datos[:im.height * 128]):
            y, x = divmod(k, 128)
            px[2 * x, y] = g.vdp.rgb(b >> 4)
            px[2 * x + 1, y] = g.vdp.rgb(b & 15)
        out[nombre] = im
    # la fuente: en la fase la pagina 3 ya tiene otra cosa en Y 0xC0; la deja b0:5121 en los resultados
    g.mem[0xE61C] = 1
    for _ in range(2000):
        g.cuadros(1)
        if (0, 0x4A70) in g.ejecutado:
            break
    g.cuadros(30)
    out["fuente"] = g.vdp.pagina(3, 256).crop((0, 0xC0, 256, 0x100))
    return out


def imagenes():
    from PIL import Image
    os.makedirs(IMG, exist_ok=True)
    os.makedirs(MUS, exist_ok=True)
    tit = Image.open(os.path.join(W, "textos", "titulo.png"))
    tit.resize((512, 424), Image.NEAREST).save(os.path.join(IMG, "logotipo.png"))
    tit.save(os.path.join(IMG, "titulo.png"))
    for n in os.listdir(os.path.join(W, "gif")):
        if n.endswith(".gif"):
            shutil.copy(os.path.join(W, "gif", n), os.path.join(IMG, n))
    for n in os.listdir(os.path.join(W, "img", "screen12")):
        if n.endswith(".png") and n not in ("todas.png", "restos.png"):
            shutil.copy(os.path.join(W, "img", "screen12", n), os.path.join(IMG, n))
    os.makedirs(os.path.join(IMG, "fases"), exist_ok=True)
    for n in sorted(os.listdir(os.path.join(W, "fases"))):
        im = Image.open(os.path.join(W, "fases", n))
        im.save(os.path.join(IMG, "fases", n))
        im.resize((im.width // 2, im.height // 2), Image.BOX).save(os.path.join(IMG, "fases", n[:-4] + "_peq.png"))
    for n in os.listdir(os.path.join(W, "img")):
        if n.startswith("sprites-") and n.endswith(".png"):
            shutil.copy(os.path.join(W, "img", n), os.path.join(IMG, n))
    for nombre, im in letras().items():
        im.save(os.path.join(IMG, nombre + ".png"))
        im.resize((im.width * 2, im.height * 2), Image.NEAREST).save(os.path.join(IMG, nombre + "_x2.png"))
    for n in os.listdir(os.path.join(W, "mp3")):
        shutil.copy(os.path.join(W, "mp3", n), os.path.join(MUS, n))
    shutil.copy(os.path.join(W, "textos", "final_linea.png"), os.path.join(IMG, "errata.png"))
    print("imagenes en", IMG, "y MP3 en", MUS)


# ------------------------------------------------------------------------------------------------ paginas
def escribe(nombre_en, nombre_es, en, es):
    os.makedirs(os.path.join(DOCS, "es"), exist_ok=True)
    for ruta, txt in ((os.path.join(DOCS, nombre_en), en), (os.path.join(DOCS, "es", nombre_es), es)):
        with open(ruta, "w", encoding="utf-8", newline="\n") as f:
            f.write(txt.strip() + "\n")


def img(n, idioma, alt=""):
    return "![%s](%simagenes/%s)" % (alt, "../" if idioma == "es" else "", n)


def enlace_img(peq, grande, idioma, alt=""):
    pre = "../" if idioma == "es" else ""
    return "[![%s](%simagenes/%s)](%simagenes/%s)" % (alt, pre, peq, pre, grande)


def pagina_fases():
    import fases  # noqa: F401  (las imagenes las hace tools/fases.py)
    from PIL import Image
    tandas = {"es": ["Okashi (golosinas)", "Game (juegos)", "Ongaku (m&uacute;sica)", "Omocha (juguetes)",
                     "Yasai (verduras)"],
              "en": ["Okashi (sweets)", "Game (games)", "Ongaku (music)", "Omocha (toys)", "Yasai (vegetables)"]}
    out = {}
    for i in ("es", "en"):
        L = ["# Las fases" if i == "es" else "# The stages", ""]
        if i == "es":
            L += ["Las 52 fases enteras, montadas por la propia rutina del juego (b02:93F8) en nuestro emulador: el "
                  "mapa de casillas en 0xC000 (32 por fila) y las letras de su juego en la p&aacute;gina 3 de la "
                  "VRAM (<code>tools/fases.py</code>). Cada fase tiene de 1 a 4 tramos de 22 filas; la pantalla sube "
                  "con el jugador. Van en cinco tandas de diez, cada una con su mundo, su m&uacute;sica y su paleta, "
                  "y un jefe en la 10, 20, 30, 40 y 50; la 51 y la 52 cierran el juego (la 52, el jefe final). La "
                  "imagen peque&ntilde;a enlaza a la real, 1:1.", ""]
        else:
            L += ["The 52 stages, whole, built by the game's own routine (b02:93F8) in our emulator: the tile map at "
                  "0xC000 (32 per row) and the letters of its set in VRAM page 3 (<code>tools/fases.py</code>). Each "
                  "stage has 1 to 4 sections of 22 rows; the screen scrolls up with the player. They come in five "
                  "sets of ten, each with its world, music and palette, and a boss at 10, 20, 30, 40 and 50; 51 and "
                  "52 close the game (52, the final boss). The small picture links to the real one, 1:1.", ""]
        for t in range(6):
            if t < 5:
                L += ["## %s %d: %s" % ("Tanda" if i == "es" else "Set", t + 1, tandas[i][t]), ""]
                rango = range(10 * t + 1, 10 * t + 11)
            else:
                L += ["## %s" % ("Las dos &uacute;ltimas" if i == "es" else "The last two"), ""]
                rango = range(51, 53)
            fila = []
            for n in rango:
                fila.append("%s<br>%s %d" % (enlace_img("fases/fase%02d_peq.png" % n, "fases/fase%02d.png" % n, i,
                                                         "%d" % n), "Fase" if i == "es" else "Stage", n))
            L += ["| " + " | ".join(fila[:5]) + " |", "|" + "---|" * len(fila[:5])]
            if fila[5:]:
                L += ["| " + " | ".join(fila[5:]) + " |"]
            L += [""]
        out[i] = "\n".join(L)
    escribe("THE-STAGES.md", "LAS-FASES.md", out["en"], out["es"])


def pagina_musica():
    import musica
    import musica_disco
    fm = json.load(open(os.path.join(W, "musica", "canciones_fm.json")))
    ps = json.load(open(os.path.join(W, "musica", "canciones_psg.json")))
    out = {}
    for i in ("es", "en"):
        pre = "../" if i == "es" else ""
        if i == "es":
            L = ["# La m&uacute;sica", "",
                 "El motor de sonido est&aacute; en el banco 0x14 (b14:6000) y lo llama la interrupci&oacute;n cada "
                 "cuadro (b0:55C1, con los bancos 0x14 y 0x15 puestos). Tiene dos motores enteros: si al arrancar "
                 "encuentra MSX-MUSIC (b02:97CC busca la firma APRLOPLL o PAC2OPLL en los 16 slots) toca la versi&oacute;n "
                 "FM, seis canales del OPLL y la bater&iacute;a, con instrumentos propios; si no, la del PSG, tres "
                 "canales. Las 13 canciones existen en las dos versiones.", "",
                 "Estos MP3 son el propio motor: el del PSG, ejecutado en nuestro emulador y sintetizado "
                 "(<code>tools/musica.py</code>); el de MSX-MUSIC, grabado en openMSX (Panasonic FS-A1GT). "
                 "<b>Cotejo:</b> las 26 (13 PSG en un Sony HB-F900 y 13 FM en la FS-A1GT), grabadas en openMSX con "
                 "<code>tools/lanza_musica.ps1</code>, dan los mismos registros del PSG y del OPLL cuadro a cuadro "
                 "que nuestro motor: <b>0 cuadros distintos</b> en las 26 (<code>tools/coteja_musica.py</code>). Las "
                 "que se repiten van con una vuelta entera y 8 s de fundido.", "",
                 "| n | canci&oacute;n | la pide | PSG | MSX-MUSIC |", "|---|---|---|---|---|"]
        else:
            L = ["# The music", "",
                 "The sound engine lives in bank 0x14 (b14:6000) and the interrupt calls it every frame (b0:55C1, "
                 "with banks 0x14 and 0x15 in place). It has two whole engines: if at start-up it finds MSX-MUSIC "
                 "(b02:97CC looks for the APRLOPLL or PAC2OPLL signature in the 16 slots) it plays the FM version, six "
                 "OPLL channels plus drums, with its own instruments; otherwise the PSG one, three channels. The 13 "
                 "songs exist in both versions.", "",
                 "These MP3s are the engine itself: the PSG one run in our emulator and synthesized "
                 "(<code>tools/musica.py</code>); the MSX-MUSIC one recorded in openMSX (Panasonic FS-A1GT). "
                 "<b>Check:</b> all 26 (13 PSG on a Sony HB-F900 and 13 FM on the FS-A1GT), recorded in openMSX with "
                 "<code>tools/lanza_musica.ps1</code>, give the same PSG and OPLL registers frame by frame as our "
                 "engine: <b>0 different frames</b> in all 26 (<code>tools/coteja_musica.py</code>). The looping "
                 "ones come with one whole loop and an 8 s fade.", "",
                 "| n | song | asked by | PSG | MSX-MUSIC |", "|---|---|---|---|---|"]
        for n, f, es, en, donde in musica.CANCIONES:
            L.append("| 0x%02X | %s | %s | [MP3](%smusica/%s-psg.mp3) | [MP3](%smusica/%s-fm.mp3) |" % (
                n, es if i == "es" else en, donde, pre, f, pre, f))
        if i == "es":
            L += ["", "## Las del disquete", "",
                  "El disquete lleva el mismo motor, pero en 18 m&oacute;dulos de 12 sectores, uno por situaci&oacute;n "
                  "y por chip (sectores 0x130 + 12 k para el PSG y 0x19C + 12 k para MSX-MUSIC), que b:71E7 carga en "
                  "0xA400 antes de cada fase: el t&iacute;tulo, las cinco tandas, la contrarreloj y las dos fases "
                  "especiales. Cada m&oacute;dulo renumera sus canciones (la 1 es la principal). Casi todas son las "
                  "del cartucho, byte a byte en lo que escriben (<code>tools/musica_disco.py</code>); estas son las "
                  "que solo trae el disquete. <b>Cotejo:</b> las 32 piezas distintas de los 18 m&oacute;dulos, en "
                  "openMSX con el disquete (<code>tools/lanza_musica_disco.ps1</code>), <b>0 cuadros distintos</b>.",
                  "", "| pieza | PSG | MSX-MUSIC |", "|---|---|---|"]
        else:
            L += ["", "## The disk's", "",
                  "The disk carries the same engine, but in 18 modules of 12 sectors, one per situation and per chip "
                  "(sectors 0x130 + 12 k for the PSG and 0x19C + 12 k for MSX-MUSIC), which b:71E7 loads at 0xA400 "
                  "before each stage: the title, the five sets, the time trial and the two special stages. Each "
                  "module numbers its songs again (1 is the main one). Most are the cartridge's, the same in what "
                  "they write (<code>tools/musica_disco.py</code>); these are the ones only the disk has. "
                  "<b>Check:</b> the 32 different pieces of the 18 modules, in openMSX with the disk "
                  "(<code>tools/lanza_musica_disco.ps1</code>), <b>0 different frames</b>.", "",
                  "| piece | PSG | MSX-MUSIC |", "|---|---|---|"]
        vistos = {}
        for clase, k, n, f, es, en in musica_disco.NUEVAS:
            vistos.setdefault(f, [es if i == "es" else en, None, None])
            vistos[f][1 if clase == "psg" else 2] = "[MP3](%smusica/%s-%s.mp3)" % (pre, f, clase)
        for f, (t, a, b) in vistos.items():
            L.append("| %s | %s | %s |" % (t, a or ("la del cartucho" if i == "es" else "the cartridge's"),
                                            b or "&mdash;"))
        out[i] = "\n".join(L)
    escribe("THE-MUSIC.md", "LA-MUSICA.md", out["en"], out["es"])


def pagina_graficos():
    import sprites as S
    medida = json.load(open(os.path.join(W, "sprites.json")))
    vistos, pone = medida["vistos"], medida["pone"]
    r = S.rom()
    out = {}
    for i in ("es", "en"):
        if i == "es":
            L = ["# Los gr&aacute;ficos", "",
                 "Todos los dibujos de sprites de la ROM, con qui&eacute;n los usa. La tabla de patrones (VRAM "
                 "0xF000-0xF7FF, 64 dibujos de 16 x 16) la llena carga_sprites (b0:520F) en cada fase: los comunes, "
                 "el jugador seg&uacute;n su traje, las bolas, y las cuatro piezas de enemigos de la fase (b0:5406) "
                 "o el jefe (banco 0x16). <b>Medido</b> con el juego corriendo (<code>tools/sprites.py</code>: la "
                 "demo y las 52 fases un rato con el mando al azar): de d&oacute;nde sale cada patr&oacute;n (las "
                 "LDIRVM a esa tabla) y qu&eacute; dibujos se ven en la tabla de atributos. En las hojas, en blanco "
                 "los que se ven y en gris los que no salieron en esa cobertura (que no es lo mismo que &laquo;sin "
                 "uso&raquo;: pueden ser de la fase de bonificaci&oacute;n, de la especial o de un momento que la "
                 "cobertura no pis&oacute;). El color de cada sprite no est&aacute; en el dibujo: lo pone el c&oacute;digo "
                 "l&iacute;nea a l&iacute;nea; las hojas van en un solo color.", ""]
        else:
            L = ["# The graphics", "",
                 "Every sprite drawing in the ROM, with who uses it. The pattern table (VRAM 0xF000-0xF7FF, 64 "
                 "drawings of 16 x 16) is filled by carga_sprites (b0:520F) in each stage: the common ones, the "
                 "player according to his suit, the balls, and the stage's four pieces of enemies (b0:5406) or the "
                 "boss (bank 0x16). <b>Measured</b> with the game running (<code>tools/sprites.py</code>: the demo "
                 "and the 52 stages for a while with random input): where each pattern comes from (the LDIRVMs into "
                 "that table) and which drawings are seen in the attribute table. In the sheets, white for the ones "
                 "seen and grey for the ones that did not show up in that run (which is not the same as "
                 "&ldquo;unused&rdquo;: they may belong to the bonus stage, the special one or a moment the run did "
                 "not reach). A sprite's colour is not in the drawing: the code sets it line by line; the sheets are "
                 "in one colour.", ""]
        for nombre, banco, a, z in S.BLOQUES:
            n = (z - a) // 32
            v = sum(1 for k in range(n) if "%02X:%04X" % (banco, a + 32 * k) in vistos)
            L += ["## %s (b%02X:%04X-%04X)" % (nombre, banco, a, z - 1), "",
                  ("%d dibujos, %d vistos en la cobertura." if i == "es" else "%d drawings, %d seen in the run.") % (n, v),
                  "", enlace_img("sprites-%s.png" % nombre, "sprites-%s_x3.png" % nombre, i, nombre), ""]
        if i == "es":
            L += ["## Qu&eacute; fases cargan cada pieza de enemigos", "",
                  "Le&iacute;do de las tablas del cartucho (b0:53D2: el juego de cada fase; b0:5406: sus cuatro "
                  "piezas; b0:5442: d&oacute;nde est&aacute; cada pieza en el banco 7). Las piezas 2 y 10 no las "
                  "carga ninguna fase normal.", "", "| pieza | b7: | fases |", "|---|---|---|"]
        else:
            L += ["## Which stages load each enemy piece", "",
                  "Read from the cartridge's tables (b0:53D2: each stage's set; b0:5406: its four pieces; b0:5442: "
                  "where each piece is in bank 7). Pieces 2 and 10 are loaded by no normal stage.", "",
                  "| piece | b7: | stages |", "|---|---|---|"]
        for k, (a, fs) in S.piezas_por_fase().items():
            L.append("| %d | %04X | %s |" % (k, a, ", ".join(map(str, fs)) if fs else
                                              ("ninguna" if i == "es" else "none")))
        L.append("")
        if i == "es":
            L += ["## Qui&eacute;n pone cada dibujo", "",
                  "Cada sprite lleva su dibujo en el byte +2 de su ficha (0xE700 + 16 n); estas son las instrucciones "
                  "que lo escriben, medidas (el dibujo es el n&uacute;mero de la tabla de patrones, de 4 en 4):", "",
                  "| dibujo | lo escriben |", "|---|---|"]
        else:
            L += ["## Who sets each drawing", "",
                  "Each sprite keeps its drawing in byte +2 of its record (0xE700 + 16 n); these are the instructions "
                  "that write it, measured (the drawing is the pattern table number, in steps of 4):", "",
                  "| drawing | written by |", "|---|---|"]
        for d in sorted(pone, key=lambda x: int(x, 16)):
            L.append("| 0x%s | %s |" % (d, ", ".join(pone[d][:8]) + (" ..." if len(pone[d]) > 8 else "")))
        if i == "es":
            L += ["", "## Las letras de los tableros y la fuente", "",
                  "Las fases no son mapas de bits: son casillas de 8 x 8 que se copian con HMMM desde la p&aacute;gina "
                  "3 de la VRAM (b0:50D5). El t&iacute;tulo deja ah&iacute; tres hojas de 256 x 64 (b6:6380, b4:6000 "
                  "y b5:6000, copiadas con HMMC) y la fuente (b6:6000, dos bits por punto que b0:5EAF desempaqueta). "
                  "Aqu&iacute;, las tres hojas dibujadas desde los bytes de la ROM con la paleta de la fase 1; la fuente, de la VRAM de los resultados, ya desempaquetada por el juego:", ""]
        else:
            L += ["", "## The letters of the boards and the font", "",
                  "The stages are not bitmaps: they are 8 x 8 tiles copied with HMMM from VRAM page 3 (b0:50D5). The "
                  "title leaves three 256 x 64 sheets there (b6:6380, b4:6000 and b5:6000, sent with HMMC) and the "
                  "font (b6:6000, two bits per dot unpacked by b0:5EAF). Here, the three sheets drawn from the ROM's bytes with stage 1's palette; the font from the results' VRAM, already unpacked by the game:", ""]
        for nombre in ("letras-00", "letras-40", "letras-80", "fuente"):
            L += [enlace_img(nombre + ".png", nombre + "_x2.png", i, nombre), ""]
        L += ["## " + ("La presentaci&oacute;n" if i == "es" else "The presentation"), "",
              ("El logotipo de Bit&sup2; con los sprites siguiendo su camino (b01:7600), hasta el t&iacute;tulo:"
               if i == "es" else "The Bit&sup2; logo with the sprites following their path (b01:7600), up to the "
                                 "title:"), "", img("presentacion.gif", i, "presentacion"), "",
              img("titulo.png", i, "titulo"), ""]
        out[i] = "\n".join(L)
    escribe("THE-GRAPHICS.md", "LOS-GRAFICOS.md", out["en"], out["es"])


def paginas():
    import paginas_fijas as P
    pagina_fases()
    pagina_musica()
    pagina_graficos()
    P.escribe_todas(escribe, img, enlace_img)
    print("paginas en", DOCS)


if __name__ == "__main__":
    if sys.argv[1:] == ["imagenes"]:
        imagenes()
    elif sys.argv[1:] == ["paginas"]:
        paginas()
    else:
        sys.exit(__doc__)
