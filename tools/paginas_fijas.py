#!/usr/bin/env python3
"""Los textos de las paginas fijas de la web (El juego, Los textos, Cartucho y disquete, Secretos, Curiosidades, Por
dentro), en los dos idiomas. Cada afirmacion lleva su direccion o su medida; las medidas salen de las herramientas que
se citan en cada pagina."""
import json
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")


def escribe_todas(escribe, img, enlace_img):
    for nombre_en, nombre_es, f in (("THE-GAME.md", "EL-JUEGO.md", juego), ("THE-TEXTS.md", "LOS-TEXTOS.md", textos),
                                    ("CARTRIDGE-AND-DISK.md", "CARTUCHO-Y-DISCO.md", cartucho_y_disco),
                                    ("SECRETS.md", "SECRETOS.md", secretos),
                                    ("CURIOSITIES.md", "CURIOSIDADES.md", curiosidades),
                                    ("UNDER-THE-HOOD.md", "POR-DENTRO.md", por_dentro)):
        escribe(nombre_en, nombre_es, f("en", img, enlace_img), f("es", img, enlace_img))


def juego(i, img, enlace_img):
    if i == "es":
        return "\n".join([
            "# El juego", "",
            "Unos dioses aburridos se divierten a costa de un chaval, Quinpl, y amenazan con convertirlo en rana "
            "(los textos, en Los textos). Cada una de las 52 fases es una sala cerrada de paredes de bloques; hay "
            "que llegar a su puerta y pulsar arriba delante de ella.", "",
            "## Estacas y paredes", "",
            "La herramienta del juego es la estaca (クイ). Con el bot&oacute;n A (disparador 1 o ESPACIO) Quinpl lanza "
            "la que lleva en la mano en la direcci&oacute;n de la palanca (b02:8903); vuela 2 puntos por cuadro y, si "
            "da en una pared de las casillas 0x50-0x6F, se queda clavada (b02:8BBD) durante 60 cuadros. Clavada, se "
            "puede pisar: es un escal&oacute;n (b02:8CDB). Y si se pisa una estaca clavada, la pared se agrieta y, "
            "a la segunda, se rompe (b02:8EFD): as&iacute; se abren caminos. Con el bot&oacute;n B (disparador 2 o "
            "GRAPH) salta (b02:879A).", "",
            "Hay cinco estacas, cada una con sus usos al cogerla (b02:9FA8) y su color de tiro (b02:9FA3); la que se "
            "lleva en la mano se elige en la pausa. Frente a los enemigos, una estaca que les da por detr&aacute;s los "
            "aturde (50 puntos, b03:A3A6); de frente rebota.", "",
            "## Objetos y marcas", "",
            "Por las fases hay objetos que se cogen al pasar (b03:BCF5): m&aacute;s estacas de cada clase, tiempo, "
            "puntos, una vida y el traje, que cambia de 0 a 2 los dibujos del jugador (b03:BDAB); con el traje 2 una "
            "estaca puede clavarse encima de otra (b02:8C05). Algunos est&aacute;n enterrados en la pared y salen al "
            "romperla (b03:BC98). Los enemigos aturdidos sueltan a veces una de las cuatro marcas (b03:B377, 200 "
            "puntos); con las cuatro se va a la fase de bonificaci&oacute;n (b03:B3E0).", "",
            "## La pausa", "",
            "STOP abre una ventana con los objetos que se llevan (b02:99C0): con la palanca se elige y con A se coge "
            "(b02:9ED7). El cuarto es &laquo;salir de la fase&raquo;: la da por superada a medias (b02:9F98).", "",
            "## El reloj, las vidas y la segunda vuelta", "",
            "Cada fase tiene reloj (b0:5BA8, un segundo cada 0x60 cuadros); lo que sobra, por 30, es la "
            "bonificaci&oacute;n (el letrero BONUS &times;30). Se empieza con 2 vidas de reserva (4 en el disquete) y "
            "cada 10.000 puntos dan una (b0:5BDF). Pasada la fase 52 se empieza otra vez con la segunda vuelta "
            "(0xE013): sin reloj, y al final, otro texto.", "",
            "## Las demos", "",
            "El juego trae cuatro demos (b0:441B), en las fases 1, 15, 24 y 38. Estos GIF son el cartucho jugando "
            "solo en nuestro emulador; cotejados con openMSX en la posici&oacute;n del jugador a cada paso "
            "(<code>tools/omsx_demos.tcl</code>). Lo que leen como pulsaciones tiene su historia (Curiosidades).", "",
            "| | |", "|---|---|",
            "| %s | %s |" % (img("demo-0.gif", i, "demo 1"), img("demo-1.gif", i, "demo 2")),
            "| %s | %s |" % (img("demo-2.gif", i, "demo 3"), img("demo-3.gif", i, "demo 4")), "",
            "## Los jefes", "",
            "Las fases 10, 20, 30, 40 y 50 son de jefe, y la 52 la del jefe final (b0:529D carga su dibujo del banco "
            "0x16). Aqu&iacute; cada jefe hace lo suyo con su propio c&oacute;digo, 20 segundos con el jugador quieto "
            "(<code>tools/gif_juego.py jefes</code>; las salas, cotejadas con la VRAM de openMSX).", "",
            "| | | |", "|---|---|---|",
            "| %s | %s | %s |" % (img("jefe-10.gif", i, "10"), img("jefe-20.gif", i, "20"), img("jefe-30.gif", i, "30")),
            "| %s | %s | %s |" % (img("jefe-40.gif", i, "40"), img("jefe-50.gif", i, "50"),
                                  img("jefe-final.gif", i, "52")), ""])
    return "\n".join([
        "# The game", "",
        "Some bored gods are having fun at the expense of a kid, Quinpl, and threaten to turn him into a frog (the "
        "texts, in The texts). Each of the 52 stages is a closed room of block walls; you have to reach its door and "
        "press up in front of it.", "",
        "## Stakes and walls", "",
        "The game's tool is the stake (クイ). With button A (trigger 1 or SPACE) Quinpl throws the one in his hand in "
        "the direction of the stick (b02:8903); it flies 2 dots per frame and, if it hits a wall of tiles 0x50-0x6F, "
        "it sticks (b02:8BBD) for 60 frames. Stuck, it can be stood on: it is a step (b02:8CDB). And stepping on a "
        "stuck stake cracks the wall and, the second time, breaks it (b02:8EFD): that is how paths are opened. With "
        "button B (trigger 2 or GRAPH) he jumps (b02:879A).", "",
        "There are five stakes, each with its uses when picked up (b02:9FA8) and its throw colour (b02:9FA3); the one "
        "in hand is chosen in the pause. Against enemies, a stake hitting them from behind stuns them (50 points, "
        "b03:A3A6); head-on it bounces.", "",
        "## Items and marks", "",
        "The stages hold items picked up on the way (b03:BCF5): more stakes of each kind, time, points, a life and "
        "the suit, which changes the player's drawings from 0 to 2 (b03:BDAB); with suit 2 a stake can stick on top "
        "of another (b02:8C05). Some are buried in the wall and come out when it breaks (b03:BC98). Stunned enemies "
        "sometimes drop one of the four marks (b03:B377, 200 points); with all four you go to the bonus stage "
        "(b03:B3E0).", "",
        "## The pause", "",
        "STOP opens a window with the items you carry (b02:99C0): the stick chooses and A picks (b02:9ED7). The "
        "fourth is &ldquo;leave the stage&rdquo;: it counts it as half cleared (b02:9F98).", "",
        "## The clock, the lives and the second round", "",
        "Each stage has a clock (b0:5BA8, one second every 0x60 frames); what is left, times 30, is the bonus (the "
        "BONUS &times;30 sign). You start with 2 spare lives (4 on the disk) and every 10,000 points give one "
        "(b0:5BDF). After stage 52 it starts again with the second round (0xE013): no clock, and another text at the "
        "end.", "",
        "## The demos", "",
        "The game has four demos (b0:441B), on stages 1, 15, 24 and 38. These GIFs are the cartridge playing by "
        "itself in our emulator; checked against openMSX on the player's position at each step "
        "(<code>tools/omsx_demos.tcl</code>). What they read as input has a story of its own (Curiosities).", "",
        "| | |", "|---|---|",
        "| %s | %s |" % (img("demo-0.gif", i, "demo 1"), img("demo-1.gif", i, "demo 2")),
        "| %s | %s |" % (img("demo-2.gif", i, "demo 3"), img("demo-3.gif", i, "demo 4")), "",
        "## The bosses", "",
        "Stages 10, 20, 30, 40 and 50 are boss stages, and 52 the final boss's (b0:529D loads its drawing from bank "
        "0x16). Here each boss does its thing with its own code, 20 seconds with the player standing still "
        "(<code>tools/gif_juego.py jefes</code>; the rooms checked against openMSX's VRAM).", "",
        "| | | |", "|---|---|---|",
        "| %s | %s | %s |" % (img("jefe-10.gif", i, "10"), img("jefe-20.gif", i, "20"), img("jefe-30.gif", i, "30")),
        "| %s | %s | %s |" % (img("jefe-40.gif", i, "40"), img("jefe-50.gif", i, "50"), img("jefe-final.gif", i, "52")),
        ""])


# (japones, castellano, ingles)
TEXTOS_JEFE = [
    ("ナカナカ ヤルナ / ズイブン カンタンダッタヨウジャナ / デハ ドアヲ カクシテシマッタラ ソウハイクマイ / "
     "ソノカワリ ジカンセイゲンヲ ナクシテヤル / モウ1ド ヤッテミルガ ヨイ",
     "No lo haces nada mal. Parece que te ha resultado bien f&aacute;cil. Pues si escondo la puerta, no ser&aacute; "
     "tan sencillo. A cambio, te quito el l&iacute;mite de tiempo. Prueba otra vez.",
     "Not bad at all. That seems to have been quite easy for you. Well, if I hide the door, it won't go so "
     "smoothly. In exchange, I'll take away the time limit. Try once more."),
    ("ウーム コニクラシイヤツジャ / モウガマンナラン / ゼッタイ カエルニ シテヤル!",
     "Hmm, qu&eacute; cr&iacute;o m&aacute;s insolente. Ya no lo aguanto. &iexcl;Te voy a convertir en rana, "
     "sea como sea!", "Hmm, what an insolent brat. I can't stand it any more. I'll turn you into a frog, no "
     "matter what!"),
    ("バカモン!", "&iexcl;Idiota!", "You fool!"),
    ("クインフ。ル ヒマツブシニ / オマエニ イタズラシタ / カミタチヲ ユルシテオクレ",
     "Quinpl, perdona a los dioses que, por matar el tiempo, te gastaron bromas.",
     "Quinpl, forgive the gods who played tricks on you to kill time."),
    ("ドレデモスキナ クイヲ / 1ツ エラビナサイ", "Elige la estaca que quieras, una.",
     "Choose any stake you like, just one."),
    ("オマエハ ホントウニ ヨイコニ ナッタネ / キンノ クイモ ギンノクイモ ミナオマエニヤロウ / "
     "モット モット ヨイコニ ナルンダヨ",
     "De verdad que te has vuelto un buen chico. La estaca de oro y la de plata, te las doy todas. Sigue "
     "port&aacute;ndote cada vez mejor.",
     "You really have become a good boy. The gold stake and the silver one, I'll give you them all. Keep being "
     "better and better."),
    ("アマリ ヨクガ フカイノハ ヨクナイヨ", "Ser demasiado codicioso no est&aacute; bien.",
     "Being too greedy is not good."),
]
TEXTOS_VIEJO = [
    ("フン! オマエミタイナ ヤツハ / ハヤク カエルニ シテシマイタイノニ / ニクラシイヤツメ!!",
     "&iexcl;Bah! A uno como t&uacute; ya lo tendr&iacute;a que haber convertido en rana. &iexcl;&iexcl;Qu&eacute; "
     "cr&iacute;o tan odioso!!", "Bah! Someone like you I should have turned into a frog by now. What a hateful "
     "brat!!"),
    ("ファファファ! ドウジャ? / ムズカシイダロウ ツヅケルカ / ヤメルカ カンガエヨ / 10カゾエルゾ",
     "&iexcl;Je, je, je! &iquest;Qu&eacute; tal? Dif&iacute;cil, &iquest;eh? &iquest;Sigues o lo dejas? "
     "Pi&eacute;nsalo. Cuento hasta 10.",
     "Heh heh heh! How's that? Hard, isn't it? Will you go on or give up? Think about it. I'll count to 10."),
]
TEXTOS_DISCO = [
    ("トウトウ ココマデ キタカ / シカタナイ ツギハ ボスダ! / ヤッツケルノハ ムズカシイゾ",
     "As&iacute; que al final has llegado hasta aqu&iacute;. Qu&eacute; remedio: &iexcl;ahora toca el jefe! "
     "Ganarle no va a ser f&aacute;cil.",
     "So you finally made it this far. Nothing for it: next comes the boss! Beating him won't be easy."),
    ("ユーザディスクヲ イレテ / Aボタンヲ オシテクダサイ", "Mete el disco de usuario y pulsa el bot&oacute;n A.",
     "Insert the user disk and press button A."),
    ("セーブ エラー / ロード エラー", "Error al guardar / Error al cargar", "Save error / Load error"),
    ("TRG-A モウイチド / TRG-B ヤメル", "TRG-A otra vez / TRG-B dejarlo", "TRG-A again / TRG-B give up"),
    ("プログラムディスクヲイレテ / Aボタンヲ オシテクダサイ", "Mete el disco del programa y pulsa el bot&oacute;n A.",
     "Insert the program disk and press button A."),
    ("DISKヘセーブハ Sキーヲ オシテクダサイ", "Para guardar en el disco, pulsa la tecla S.",
     "To save to disk, press the S key."),
]
NOMBRES_TANDA = [("オカシ ワールド", "Mundo de las golosinas", "Sweets world"),
                 ("ゲーム ワールド", "Mundo de los juegos", "Game world"),
                 ("オンガク ワールド", "Mundo de la m&uacute;sica", "Music world"),
                 ("オモチャ ワールド", "Mundo de los juguetes", "Toy world"),
                 ("ヤサイ ワールド", "Mundo de las verduras", "Vegetable world")]


def tabla(filas, i, cab):
    L = ["| %s | %s |" % cab, "|---|---|"]
    for jp, es, en in filas:
        L.append("| %s | %s |" % (jp, es if i == "es" else en))
    return L


def textos(i, img, enlace_img):
    es = i == "es"
    L = ["# Los textos" if es else "# The texts", "",
         ("Los textos est&aacute;n en las letras del propio juego: la fuente de la p&aacute;gina 3 de la VRAM, 32 por "
          "fila (b0:50D5): cifras, signos, A-Z y katakana en el orden de siempre, con los dos acentos (゛ ゜) en una "
          "casilla aparte detr&aacute;s de la letra; 0xFF salta de l&iacute;nea y 0xFF 0xFF acaba "
          "(<code>tools/textos.py</code> los decodifica todos). Los escribe letra a letra el viejo de la nube que "
          "sale en los resultados y en el final." if es else
          "The texts use the game's own letters: the font in VRAM page 3, 32 per row (b0:50D5): digits, signs, A-Z "
          "and katakana in the usual order, with the two accents (゛ ゜) in a separate cell after the letter; 0xFF is "
          "a new line and 0xFF 0xFF the end (<code>tools/textos.py</code> decodes them all). They are written letter "
          "by letter by the old man on the cloud who shows up in the results and in the ending."), ""]
    L += ["## " + ("El jefe final y el final (b02:827A)" if es else "The final boss and the ending (b02:827A)"), ""]
    L += tabla(TEXTOS_JEFE, i, ("japon&eacute;s" if es else "Japanese", "traducci&oacute;n" if es else "translation"))
    L += ["", ("El cuarto lleva una errata del cartucho: en pantalla sale クインフ。ル, no クインプル (Curiosidades)."
               if es else "The fourth carries a typo of the cartridge: on screen it reads クインフ。ル, not クインプル "
                          "(Curiosities)."), ""]
    L += ["## " + ("El viejo de los resultados (b0:5F94)" if es else "The old man of the results (b0:5F94)"), ""]
    L += tabla(TEXTOS_VIEJO, i, ("japon&eacute;s" if es else "Japanese", "traducci&oacute;n" if es else "translation"))
    L += ["", "## " + ("Los mundos (b02:9D00)" if es else "The worlds (b02:9D00)"), ""]
    L += tabla(NOMBRES_TANDA, i, ("japon&eacute;s" if es else "Japanese", "traducci&oacute;n" if es else "translation"))
    L += ["", ("Y en ingl&eacute;s: BONUS STAGE, STAGE, PLAYER, SCORE, MARK, BONUS &times;30, GAME OVER, CONTINUE, "
               "END, 1P MODE, 2P MODE; en la pausa, アイテム (objetos)." if es else
               "And in English: BONUS STAGE, STAGE, PLAYER, SCORE, MARK, BONUS &times;30, GAME OVER, CONTINUE, END, "
               "1P MODE, 2P MODE; in the pause, アイテム (items)."), ""]
    L += ["## " + ("Los que solo trae el disquete" if es else "The ones only the disk has"), ""]
    L += tabla(TEXTOS_DISCO, i, ("japon&eacute;s" if es else "Japanese", "traducci&oacute;n" if es else "translation"))
    L += ["", ("Y los dos del cargador, en el juego de letras del MSX japon&eacute;s: &laquo;ﾒｲﾝﾗﾑ 64K "
               "ひつようです&raquo; (hace falta RAM de 64 KB) y &laquo;ﾌﾟﾛｸﾞﾗﾑﾃﾞｨｽｸをいれて ﾘｾｯﾄしてください&raquo; "
               "(mete el disco del programa y reinicia), que nunca sale (Curiosidades)." if es else
               "And the loader's two, in the Japanese MSX character set: &ldquo;ﾒｲﾝﾗﾑ 64K ひつようです&rdquo; (64 KB "
               "of RAM needed) and &ldquo;ﾌﾟﾛｸﾞﾗﾑﾃﾞｨｽｸをいれて ﾘｾｯﾄしてください&rdquo; (insert the program disk and "
               "reset), which never shows up (Curiosities)."), ""]
    return "\n".join(L)


def cartucho_y_disco(i, img, enlace_img):
    es = i == "es"
    t = json.load(open(os.path.join(W, "tabla_rom_disco.json"), encoding="utf-8"))
    res = t["resumen"]
    L = ["# Cartucho y disquete" if es else "# Cartridge and disk", "",
         ("Quinpl sali&oacute; en cartucho (MegaROM de 256 KB con mapper ASCII de 8 KB, 128 KB distintos) y en "
          "disquete para MSX2+. El disquete no es una copia: es el mismo juego rehecho para cargar del disco, en 24 "
          "m&oacute;dulos que se leen sector a sector, con cosas que el cartucho no tiene. Los dos est&aacute;n "
          "desmontados aqu&iacute;, y el disquete se rehace byte a byte (Por dentro)." if es else
          "Quinpl came out on cartridge (a 256 KB MegaROM with an 8 KB ASCII mapper, 128 KB distinct) and on disk "
          "for the MSX2+. The disk is not a copy: it is the same game rebuilt to load from disk, in 24 modules read "
          "sector by sector, with things the cartridge does not have. Both are taken apart here, and the disk is "
          "rebuilt byte by byte (Under the hood)."), "",
         "## " + ("Las im&aacute;genes de SCREEN 12" if es else "The SCREEN 12 pictures"), "",
         ("Con un MSX2+ (0xBC0A), el disquete ense&ntilde;a cuatro im&aacute;genes de SCREEN 12 al arrancar "
          "(b:607B, cada una con su m&uacute;sica, dos veces) y otra al final (b:6048: la 0x3D0 en la primera "
          "vuelta y la 0x440 en la segunda). Son 112 sectores cada una, en YJK. Las cuatro de la introducci&oacute;n "
          "son, byte a byte, las de la VRAM de openMSX (Panasonic FS-A1GT; <code>tools/coteja_intro.py</code>); "
          "las del final las pinta el mismo camino del juego (<code>tools/imagenes_disco.py</code>). La "
          "peque&ntilde;a enlaza a la real, 256 x 212." if es else
          "With an MSX2+ (0xBC0A), the disk shows four SCREEN 12 pictures at start-up (b:607B, each with its music, "
          "twice) and another at the end (b:6048: 0x3D0 on the first round and 0x440 on the second). They are 112 "
          "sectors each, in YJK. The four of the intro are, byte by byte, those in openMSX's VRAM (Panasonic "
          "FS-A1GT; <code>tools/coteja_intro.py</code>); the ending ones are drawn by the same path of the game "
          "(<code>tools/imagenes_disco.py</code>). The small one links to the real one, 256 x 212."), "",
         "| | |", "|---|---|",
         "| %s | %s |" % (enlace_img("intro-1.png", "intro-1_x2.png", i, "1"), enlace_img("intro-2.png", "intro-2_x2.png", i, "2")),
         "| %s | %s |" % (enlace_img("intro-3.png", "intro-3_x2.png", i, "3"), enlace_img("intro-4.png", "intro-4_x2.png", i, "4")),
         "| %s | %s |" % (enlace_img("final-1.png", "final-1_x2.png", i, "final 1"),
                          enlace_img("final-2.png", "final-2_x2.png", i, "final 2")), "",
         ("Y en los sectores que sobran hay una s&eacute;ptima que nadie pide (Curiosidades)." if es else
          "And in the spare sectors there is a seventh nobody asks for (Curiosities)."), "",
         "## " + ("Lo que cambia" if es else "What changes"), ""]
    if es:
        L += ["- **Cuatro vidas** de reserva en vez de dos (b:4237).",
              "- **DISK LOAD**, tercera opci&oacute;n del t&iacute;tulo (b:4247), y **DISK SAVE**: manteniendo la tecla "
              "S mientras sale el texto de los resultados, al acabar la fase se guarda la partida (b:49BC, b:5F0A). "
              "Se guarda en el sector 0xF0 de un disco cuyo sector 0 lleve la firma &laquo;QUINPL  -BIT2-&raquo; "
              "(juego_8000:824B): el del juego o una copia. La partida del FM-PAC sigue como en el cartucho.",
              "- **M&uacute;sica**: un m&oacute;dulo por situaci&oacute;n, con piezas nuevas (La m&uacute;sica).",
              "- **Textos** nuevos: el aviso del jefe, los de guardar y cargar (Los textos).",
              "- Las **demos** leen sus pulsaciones del disco (sectores 0x3C-0x3F) en vez del cartucho, y son otras "
              "(Curiosidades).", "",
              "## Rutina a rutina", "",
              "Cada rutina con nombre del cartucho, buscada en el c&oacute;digo del disco "
              "(<code>tools/tabla_rom_disco.py</code>): IGUAL (los mismos bytes), MOVIDA (las mismas instrucciones "
              "con otras direcciones), CAMBIADA (empieza igual pero cambia) o NO EST&Aacute;. Para que una rutina "
              "corta no se empareje por casualidad, solo cuenta si es &uacute;nica y de 16 bytes o m&aacute;s, o si "
              "sus operandos casan con la traducci&oacute;n de direcciones medida, o si va pegada a otra ya emparejada.", "",
              "| banco | IGUAL | MOVIDA | CAMBIADA | NO EST&Aacute; |", "|---|---|---|---|---|"]
    else:
        L += ["- **Four spare lives** instead of two (b:4237).",
              "- **DISK LOAD**, third option of the title (b:4247), and **DISK SAVE**: holding the S key while the "
              "results text is written, the game is saved when the stage ends (b:49BC, b:5F0A). It goes to sector "
              "0xF0 of a disk whose sector 0 carries the &ldquo;QUINPL  -BIT2-&rdquo; signature (juego_8000:824B): "
              "the game's own or a copy. The FM-PAC save stays as on the cartridge.",
              "- **Music**: one module per situation, with new pieces (The music).",
              "- New **texts**: the boss warning, the save and load ones (The texts).",
              "- The **demos** read their input from the disk (sectors 0x3C-0x3F) instead of the cartridge, and it "
              "is different (Curiosities).", "",
              "## Routine by routine", "",
              "Each named routine of the cartridge, looked for in the disk's code (<code>tools/tabla_rom_disco.py"
              "</code>): SAME (the same bytes), MOVED (the same instructions with other addresses), CHANGED (starts "
              "the same but changes) or MISSING. So that a short routine is not paired by chance, it only counts if "
              "it is unique and 16 bytes or more, or its operands match the measured address translation, or it sits "
              "right next to one already paired.", "",
              "| bank | SAME | MOVED | CHANGED | MISSING |", "|---|---|---|---|---|"]
    for b, c in sorted(res.items()):
        L.append("| %s | %d | %d | %d | %d |" % (b, c.get("IGUAL", 0), c.get("MOVIDA", 0), c.get("CAMBIADA", 0),
                                                c.get("NO ESTA", 0)))
    L += ["", ("Las que el disco tiene y el cartucho no (%d con nombre): el cargador y su protecci&oacute;n, la "
               "lectura de sectores, DISK SAVE y LOAD, la introducci&oacute;n y el final con im&aacute;genes, la "
               "carga de cada m&oacute;dulo de m&uacute;sica. La lista entera, rutina a rutina, en "
               "<code>work/tabla_rom_disco.json</code> tras <code>tools/tabla_rom_disco.py</code>." if es else
               "The ones the disk has and the cartridge does not (%d named): the loader and its protection, reading "
               "sectors, DISK SAVE and LOAD, the intro and the ending with pictures, loading each music module. The "
               "whole list, routine by routine, in <code>work/tabla_rom_disco.json</code> after "
               "<code>tools/tabla_rom_disco.py</code>.") % len(t["nuevas"]), ""]
    return "\n".join(L)


def secretos(i, img, enlace_img):
    if i == "es":
        return "\n".join([
            "# Secretos", "",
            "## Vidas sin fin: DEL y BS al arrancar", "",
            "Manteniendo **DEL** al encender, el juego borra la partida guardada en el FM-PAC (b0:4154); y si "
            "adem&aacute;s se mantiene **BS**, pone 0xE003 = 1 (b0:4160): al perder una vida, b0:4594 la perdona y "
            "se sigue jugando. BS sola no hace nada (el c&oacute;digo solo la mira con DEL pulsada). Medido: "
            "rendirse con F1 con DEL+BS no quita vida, y sin ellas s&iacute; (<code>work/prueba_teclas.py</code>). "
            "El disquete hace lo mismo (b:40F1).", "",
            "## Las otras teclas", "",
            "- **F** al arrancar: no se usa la SRAM del FM-PAC (b0:4147).",
            "- **F1**: rendirse (b0:5617).",
            "- **F2**: se lee cada cuadro y no hace nada (Curiosidades).",
            "- **S** en el disquete: guardar en el disco al acabar la fase (Cartucho y disquete).", "",
            "## La bonificaci&oacute;n escondida", "",
            "En algunas fases hay un objeto 0x0B tapado por una pared (b03:BF3E): al romperla y tocarlo se va a la "
            "fase de bonificaci&oacute;n cuyo n&uacute;mero es la &uacute;ltima cifra del reloj en ese momento (la "
            "10 si es 0; en la segunda vuelta, al azar). Se usa una sola vez (0xE23F).", ""])
    return "\n".join([
        "# Secrets", "",
        "## Endless lives: DEL and BS at start-up", "",
        "Holding **DEL** at power-on, the game erases the game saved in the FM-PAC (b0:4154); and if **BS** is held "
        "too, it sets 0xE003 = 1 (b0:4160): when a life is lost, b0:4594 forgives it and play goes on. BS alone does "
        "nothing (the code only looks at it with DEL held). Measured: giving up with F1 with DEL+BS does not take a "
        "life, and without them it does (<code>work/prueba_teclas.py</code>). The disk does the same (b:40F1).", "",
        "## The other keys", "",
        "- **F** at start-up: the FM-PAC SRAM is not used (b0:4147).",
        "- **F1**: give up (b0:5617).",
        "- **F2**: read every frame and does nothing (Curiosities).",
        "- **S** on the disk: save to disk when the stage ends (Cartridge and disk).", "",
        "## The hidden bonus", "",
        "Some stages have an item 0x0B covered by a wall (b03:BF3E): breaking it and touching it takes you to the "
        "bonus stage whose number is the last digit of the clock at that moment (10 if it is 0; on the second round, "
        "at random). It can be used once (0xE23F).", ""])


def curiosidades(i, img, enlace_img):
    es = i == "es"
    tr = json.load(open(os.path.join(W, "gryzor_tramos.json"), encoding="utf-8"))
    filas = ["| Quinpl | %s | Gryzor | %s |" % ("bytes", "rutina de Quinpl" if es else "Quinpl routine"),
             "|---|---|---|---|"]
    vistas = set()
    for x in tr:
        clave = (x["banco"], x["rutina"])
        if clave in vistas:
            continue
        vistas.add(clave)
        filas.append("| b%s:%s | %d | %s | %s |" % (x["banco"], x["dir"], x["largo"], x["contra"], x["rutina"]))
    if es:
        L = ["# Curiosidades", "",
             "## Nyancle dentro de Quinpl", "",
             "En 1988 Bit&sup2; hizo tambi&eacute;n <i>Gekis&ocirc; Nyancle</i> (激走ニャンクル, Nyancle Racing; seg&uacute;n "
             "[Generation MSX](https://generation-msx.nl/software/matsushita-electric-industrial-bit2/nyancle-racing/1105), "
             "publicado por Matsushita). Quinpl guarda restos de ese juego:", "",
             "- Los **letreros de su t&iacute;tulo**: &laquo;GEKISO NYANCLE&raquo;, &laquo;&copy;1988 BIT&sup2;&raquo; y "
             "&laquo;&copy;1988 MATSUSHITA&raquo; (b0:596A, y en el disquete en 0x58B6). Nadie los lee: ni hay punteros "
             "a ellos ni se leen en la cobertura.",
             "- Una **imagen de SCREEN 12 entera** en los sectores 0x500-0x56F del disquete: el gato de Nyancle, con su "
             "nombre en la camiseta. Ning&uacute;n c&oacute;digo pide esos sectores (<code>tools/disco_mapa.py</code>); "
             "pintada con la rutina del juego:", "",
             enlace_img("nyancle.png", "nyancle_x2.png", i, "Nyancle"), "",
             "## El c&oacute;digo que comparte con Gryzor", "",
             "Las coincidencias entre Quinpl y el <i>Gryzor</i> (Contra) de Konami para MSX2 (1989) las "
             "descubri&oacute; <b>Manuel Pazos</b>; gracias por compartirlo. Aqu&iacute; solo se miden, rutina a "
             "rutina, contra el desensamblado de Contra de esta serie "
             "(<code>tools/gryzor.py</code>): 27 tramos iguales byte a byte de 12 a 41 bytes, y 6 rutinas con las "
             "mismas instrucciones y otras direcciones. No son solo rutinas de uso general (mandar una orden al VDP, "
             "HMMC, el arranque, leer los botones, la interrupci&oacute;n): est&aacute;n el int&eacute;rprete de los "
             "guiones del mapa (tramo_guion, pieza, pieza_otra_vez: 82 bytes de esqueleto), la casilla en el mapa, las "
             "cifras de la puntuaci&oacute;n, trozos del salto y de la postura del jugador, y hasta <code>bc_3</code>, "
             "un trozo de c&oacute;digo que en Quinpl el <code>jr</code> de b0:54E4 se salta y en Contra est&aacute; en "
             "p00:4BC4. Que los dos juegos comparten esa base est&aacute; medido; qui&eacute;n la escribi&oacute; no lo "
             "dice el c&oacute;digo.", ""] + filas + ["",
             "## Las demos leen c&oacute;digo", "",
             "Las cuatro demos no son partidas grabadas. Lo que leen como pulsaciones (un byte cada 16 cuadros, desde "
             "b10:7800) son bytes de c&oacute;digo Z80: empieza <code>call 0x0024 / di / xor a / ld (0x5000),a</code>, "
             "escrituras al mapper, y hay trozos iguales a b00:40C0 y b00:45FA. La demo 0 lee b10:7800-7848 (medido). "
             "Con eso el chaval se mueve, lanza y salta como si alguien jugara. En el disquete las pulsaciones salen de "
             "los sectores 0x3C-0x3F, que son copia de los 0x132-0x135: el m&oacute;dulo de m&uacute;sica del PSG. Otras "
             "&laquo;pulsaciones&raquo;, otras demos.", "",
             "## Una errata en el final", "",
             "En el texto del final, el nombre del juego lleva el punto 。 (0x7B) donde va el acento ゜ (0x77): en pantalla "
             "sale クインフ。ル y no クインプル (b02:8316; escrito con b0:5121 y la fuente del juego). El disquete la "
             "conserva.", "", img("errata.png", i, "errata"), "",
             "## Un fallo del disquete: el final de la segunda vuelta sin m&uacute;sica", "",
             "En la fase 52 el disquete tiene cargado el m&oacute;dulo de m&uacute;sica 8, que solo trae las canciones "
             "1-5; pero el jefe final de la segunda vuelta (jefes:9353) sigue pidiendo la 0x0C del cartucho. El motor "
             "lee fuera de su tabla. Medido en openMSX: con PSG, silencio; con MSX-MUSIC, 9,5 s de algo que no es "
             "ninguna canci&oacute;n y despu&eacute;s silencio.", "",
             "## F2 no hace nada", "",
             "El juego lee F2 en cada cuadro (b0:562E) y lo apunta en 0xE610, pero la misma interrupci&oacute;n lo borra "
             "(b0:55FF) antes de que el bucle lo mire; y si llegara, b0:4541 vuelve al mismo sitio. Medido: con F2 "
             "pulsado solo corren esas instrucciones. Parece el resto de una tecla de pruebas.", "",
             "## Otros restos", "",
             "- El mensaje de error del cargador del disquete (&laquo;mete el disco del programa y reinicia&raquo;) "
             "est&aacute; con su rutina, pero nadie salta a ella.",
             "- La paleta 15, la de la presentaci&oacute;n, son los 32 primeros bytes de su camino de sprites: los "
             "mismos bytes valen de paleta y de pasos (b01:78C9, y en el disquete 0x87C9).",
             "- En las colas de los sectores del disquete hay copias de otros m&oacute;dulos (jefes lleva trozos de la "
             "partida y del juego; el sector 1, de juego_8000).",
             "- C&oacute;digo saltado y sin llamar del cartucho que el disquete arrastra igual: huerfano_borra_32, "
             "colores_viejo, depura_puntero (escrib&iacute;a en pantalla el puntero del mapa en hexadecimal).", ""]
    else:
        L = ["# Curiosities", "",
             "## Nyancle inside Quinpl", "",
             "In 1988 Bit&sup2; also made <i>Gekis&ocirc; Nyancle</i> (激走ニャンクル, Nyancle Racing; according to "
             "[Generation MSX](https://generation-msx.nl/software/matsushita-electric-industrial-bit2/nyancle-racing/1105), "
             "published by Matsushita). Quinpl keeps leftovers of that game:", "",
             "- The **titles of its title screen**: &ldquo;GEKISO NYANCLE&rdquo;, &ldquo;&copy;1988 BIT&sup2;&rdquo; and "
             "&ldquo;&copy;1988 MATSUSHITA&rdquo; (b0:596A, and on the disk at 0x58B6). Nobody reads them: there are no "
             "pointers to them and they are not read in the coverage run.",
             "- A **whole SCREEN 12 picture** in sectors 0x500-0x56F of the disk: Nyancle's cat, with its name on the "
             "shirt. No code asks for those sectors (<code>tools/disco_mapa.py</code>); drawn with the game's routine:",
             "", enlace_img("nyancle.png", "nyancle_x2.png", i, "Nyancle"), "",
             "## The code it shares with Gryzor", "",
             "The coincidences between Quinpl and Konami's <i>Gryzor</i> (Contra) for the MSX2 (1989) were discovered "
             "by <b>Manuel Pazos</b>; thanks for sharing it. Here they are only measured, routine by routine, against "
             "this series' Contra disassembly (<code>tools/gryzor.py"
             "</code>): 27 stretches identical byte by byte, 12 to 41 bytes long, and 6 routines with the same "
             "instructions and other addresses. They are not only general-purpose routines (sending a command to the "
             "VDP, HMMC, the start-up, reading the buttons, the interrupt): there are the interpreter of the map "
             "scripts (tramo_guion, pieza, pieza_otra_vez: 82 bytes of skeleton), the map cell, the score digits, "
             "pieces of the player's jump and pose, and even <code>bc_3</code>, a piece of code that in Quinpl the "
             "<code>jr</code> at b0:54E4 skips and in Contra sits at p00:4BC4. That both games share that base is "
             "measured; who wrote it, the code does not say.", ""] + filas + ["",
             "## The demos read code", "",
             "The four demos are not recorded games. What they read as input (one byte every 16 frames, from "
             "b10:7800) is Z80 code: it starts <code>call 0x0024 / di / xor a / ld (0x5000),a</code>, writes to the "
             "mapper, and there are pieces identical to b00:40C0 and b00:45FA. Demo 0 reads b10:7800-7848 (measured). "
             "With that the kid moves, throws and jumps as if someone were playing. On the disk the input comes from "
             "sectors 0x3C-0x3F, a copy of 0x132-0x135: the PSG music module. Other &ldquo;input&rdquo;, other demos.",
             "", "## A typo in the ending", "",
             "In the ending text, the game's name carries the full stop 。 (0x7B) where the accent ゜ (0x77) belongs: on "
             "screen it reads クインフ。ル and not クインプル (b02:8316; written with b0:5121 and the game's font). The "
             "disk keeps it.", "", img("errata.png", i, "typo"), "",
             "## A bug of the disk: the second round's ending without music", "",
             "On stage 52 the disk has music module 8 loaded, which only carries songs 1-5; but the final boss of the "
             "second round (jefes:9353) still asks for the cartridge's 0x0C. The engine reads past its table. "
             "Measured in openMSX: with the PSG, silence; with MSX-MUSIC, 9.5 s of something that is no song and then "
             "silence.", "",
             "## F2 does nothing", "",
             "The game reads F2 every frame (b0:562E) and notes it in 0xE610, but the same interrupt clears it "
             "(b0:55FF) before the loop looks at it; and if it got there, b0:4541 jumps back to the same place. "
             "Measured: with F2 held only those instructions run. It looks like what is left of a test key.", "",
             "## Other leftovers", "",
             "- The disk loader's error message (&ldquo;insert the program disk and reset&rdquo;) is there with its "
             "routine, but nothing jumps to it.",
             "- Palette 15, the presentation's, is the first 32 bytes of its sprite path: the same bytes serve as "
             "palette and as steps (b01:78C9, and on the disk 0x87C9).",
             "- The tails of the disk's sectors carry copies of other modules (jefes has pieces of partida and juego; "
             "sector 1, of juego_8000).",
             "- Skipped and uncalled code of the cartridge that the disk carries along: huerfano_borra_32, "
             "colores_viejo, depura_puntero (it wrote the map pointer on screen in hexadecimal).", ""]
    return "\n".join(L)


def por_dentro(i, img, enlace_img):
    import contenido_web as C
    if i == "es":
        return "\n".join([
            "# Por dentro", "",
            "## Rehacerlo", "",
            "Ni la ROM ni el disquete se distribuyen. Pon el cartucho en <code>quinpl.rom</code> (262.144 bytes, sha1 "
            "c82c6e05...; Quinpl (1988)(Bit2)(JP)[!][GoodMSX]) y el disquete en <code>disk/quinpl.dsk</code> "
            "(737.280 bytes, sha1 b96445ff...; [MSX2+ Enhanced]). <code>make verify</code> reensambla los 16 bancos "
            "del cartucho y da la misma ROM byte a byte; <code>make disco-verify</code> reensambla los 24 "
            "m&oacute;dulos del disquete y rehace el .dsk byte a byte. Hacen falta pasmo, z80dasm, make y Python 3. "
            "<code>make test</code> lo comprueba todo.", "",
            "## El cartucho", "",
            "Un MegaROM de 256 KB con el mapper ASCII de 8 KB, pero solo 128 KB distintos: los bancos 8-15 repiten "
            "los 0-7 y los 24-31 los 16-23. El listado cubre los 16 distintos: %s bytes de c&oacute;digo y %s de datos "
            "con nombre, ni uno sin explicar; %s etiquetas y el %s %% de las instrucciones comentadas." % (
                "{:,}".format(C.CODIGO).replace(",", "."), "{:,}".format(C.DATOS).replace(",", "."),
                "{:,}".format(C.RUTINAS).replace(",", "."), C.densidad("es")),
            "", "## El disquete", "",
            "No tiene sistema de ficheros que valga (el directorio solo lleva entradas borradas): el sector 0 arranca "
            "y lee el 1, el cargador, que pasa la protecci&oacute;n, lee los 32 sectores del juego a la RAM de la "
            "p&aacute;gina 1 y los 8 de juego_8000, y salta a 0x4010. Desde ah&iacute;, cada cosa se lee cuando hace "
            "falta: la partida o los jefes (16 sectores a 0x8500), la m&uacute;sica (12 a 0xA400), las im&aacute;genes "
            "(112 cada una). <code>tools/disco_mapa.py</code> da due&ntilde;o a cada sector: 0 sin due&ntilde;o. Los "
            "24 m&oacute;dulos de c&oacute;digo, con el %s %% comentado y 0 bloques de datos sin nombre." % C.densidad("es", True),
            "", "## La protecci&oacute;n", "",
            "El cargador lee el sector 0x0E por el BDOS con su propio gestor de errores (DISKVE): el sector tiene que "
            "dar error de datos o de sector no hallado, y lo le&iacute;do tiene que sumar 0x0A o contener, a +0xF0, "
            "&laquo;HPR-0006&raquo; (cargador:8131, 0x817A). Con este volcado pasa.", "",
            "## Los cotejos", "",
            "Nada de lo que se ense&ntilde;a es una captura: el cartucho y el disquete corren en un emulador propio "
            "(<code>tools/quinpl_run.py</code>, <code>tools/disco_run.py</code>, sobre z80run y un V9938) y se "
            "fotograf&iacute;a la VRAM. Y se coteja con openMSX:", "",
            "- **M&uacute;sica**: 26 canciones del cartucho y 32 piezas del disquete, registros del PSG y del OPLL "
            "cuadro a cuadro, 0 distintos.",
            "- **Im&aacute;genes de SCREEN 12**: las cuatro de la introducci&oacute;n, 0 bytes distintos.",
            "- **Demos**: la posici&oacute;n del jugador en cada paso, igual en las cuatro (salvo un punto en el primer "
            "paso de dos). El fundido de salida dura en openMSX unos 33 cuadros m&aacute;s: nuestro emulador no "
            "espera al VDP. La VRAM de pantalla, igual.",
            "- **Salas de jefe**: la VRAM de la 10 y la 52, igual salvo las cifras del reloj (el instante del volcado).",
            "", "## Las herramientas", "",
            "- <code>tools/bancos.py</code>, <code>tools/disco.py</code>: el trazado; <code>tools/mkasm.py</code>: los "
            "listados; <code>tools/anota.py</code> y <code>tools/anota_disco.py</code>: las notas.",
            "- <code>tools/notas_disco.py</code>: pasa las notas del cartucho al disco donde el c&oacute;digo es el "
            "mismo, solo si los operandos casan.",
            "- <code>tools/fases.py</code>, <code>tools/gif_juego.py</code>, <code>tools/sprites.py</code>, "
            "<code>tools/imagenes_disco.py</code>: las im&aacute;genes.",
            "- <code>tools/musica.py</code>, <code>tools/musica_disco.py</code>, <code>tools/coteja_musica.py</code>: "
            "la m&uacute;sica.",
            "- <code>tools/textos.py</code>, <code>tools/tabla_rom_disco.py</code>, <code>tools/gryzor.py</code>.", ""])
    return "\n".join([
        "# Under the hood", "",
        "## Rebuilding it", "",
        "Neither the ROM nor the disk is distributed. Put the cartridge in <code>quinpl.rom</code> (262,144 bytes, sha1 "
        "c82c6e05...; Quinpl (1988)(Bit2)(JP)[!][GoodMSX]) and the disk in <code>disk/quinpl.dsk</code> (737,280 "
        "bytes, sha1 b96445ff...; [MSX2+ Enhanced]). <code>make verify</code> reassembles the cartridge's 16 banks and "
        "gives the same ROM byte by byte; <code>make disco-verify</code> reassembles the disk's 24 modules and "
        "rebuilds the .dsk byte by byte. You need pasmo, z80dasm, make and Python 3. <code>make test</code> checks "
        "it all.", "",
        "## The cartridge", "",
        "A 256 KB MegaROM with the 8 KB ASCII mapper, but only 128 KB distinct: banks 8-15 repeat 0-7 and 24-31 "
        "repeat 16-23. The listing covers the 16 distinct ones: %s bytes of code and %s of named data, not one "
        "unexplained; %s labels and %s%% of the instructions commented." % (
            "{:,}".format(C.CODIGO), "{:,}".format(C.DATOS), "{:,}".format(C.RUTINAS), C.densidad("en")),
        "", "## The disk", "",
        "It has no file system to speak of (the directory only has deleted entries): sector 0 boots and reads sector "
        "1, the loader, which passes the protection, reads the game's 32 sectors into page 1 RAM and juego_8000's "
        "8, and jumps to 0x4010. From there, everything is read when needed: the game or the bosses (16 sectors at "
        "0x8500), the music (12 at 0xA400), the pictures (112 each). <code>tools/disco_mapa.py</code> gives every "
        "sector an owner: 0 without one. The 24 code modules, %s%% commented and 0 unnamed data blocks." % C.densidad("en", True),
        "", "## The protection", "",
        "The loader reads sector 0x0E through the BDOS with its own error handler (DISKVE): the sector must give a "
        "data error or sector not found, and what was read must add up to 0x0A or contain &ldquo;HPR-0006&rdquo; at "
        "+0xF0 (cargador:8131, 0x817A). This dump passes.", "",
        "## The checks", "",
        "Nothing shown is a screenshot: the cartridge and the disk run in our own emulator (<code>tools/quinpl_run.py"
        "</code>, <code>tools/disco_run.py</code>, on z80run and a V9938) and the VRAM is photographed. And it is "
        "checked against openMSX:", "",
        "- **Music**: 26 songs of the cartridge and 32 pieces of the disk, PSG and OPLL registers frame by frame, 0 "
        "different.",
        "- **SCREEN 12 pictures**: the four of the intro, 0 different bytes.",
        "- **Demos**: the player's position at every step, the same in all four (but for one dot in the first step of "
        "two). The closing fade lasts about 33 frames longer in openMSX: our emulator does not wait for the VDP. The "
        "screen VRAM, the same.",
        "- **Boss rooms**: the VRAM of 10 and 52, the same but for the clock digits (the moment of the dump).",
        "", "## The tools", "",
        "- <code>tools/bancos.py</code>, <code>tools/disco.py</code>: tracing; <code>tools/mkasm.py</code>: the "
        "listings; <code>tools/anota.py</code> and <code>tools/anota_disco.py</code>: the notes.",
        "- <code>tools/notas_disco.py</code>: carries the cartridge's notes to the disk where the code is the same, only "
        "if the operands match.",
        "- <code>tools/fases.py</code>, <code>tools/gif_juego.py</code>, <code>tools/sprites.py</code>, "
        "<code>tools/imagenes_disco.py</code>: the pictures.",
        "- <code>tools/musica.py</code>, <code>tools/musica_disco.py</code>, <code>tools/coteja_musica.py</code>: the "
        "music.",
        "- <code>tools/textos.py</code>, <code>tools/tabla_rom_disco.py</code>, <code>tools/gryzor.py</code>.", ""])
