#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego.

jekyll.py y make_web.py son la maquinaria y no llevan dentro el nombre de ningun juego: lo leen de aqui.

Las cifras estan medidas: CODIGO y DATOS son los bloques del trazado de los 16 bancos distintos del cartucho (make
sanity: suman 131.072 bytes, ni uno sin explicar), RUTINAS las etiquetas del listado del cartucho, INSTRUCCIONES y
COMENTARIOS los de sus 16 bancos (tools/densidad.py); DISCO_* lo mismo en los 24 modulos del disquete.
tests/test_web.py las vuelve a medir.
"""

NOMBRE = "Quinpl"
EMPRESA = "Bit2"
ANIO = 1988
REPOSITORIO = "https://github.com/antxiko/Quinpl-disassembly"

CODIGO = 29367
DATOS = 101705
RUTINAS = 1860
INSTRUCCIONES = 13569
COMENTARIOS = 5430
DISCO_INSTRUCCIONES = 29838
DISCO_COMENTARIOS = 12636
DISCO_RUTINAS = 4005


def densidad(idioma, disco=False):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    n, c = (DISCO_INSTRUCCIONES, DISCO_COMENTARIOS) if disco else (INSTRUCCIONES, COMENTARIOS)
    d = "%.1f" % (100.0 * c / n)
    return d.replace(".", ",") if idioma == "es" else d


CIFRAS_EXTRA = {
    "es": [("24", "m&oacute;dulos del disquete, rehecho byte a byte"),
           (densidad("es", True) + " %", "del listado del disquete comentado"),
           ("0", "sectores del disquete sin due&ntilde;o")],
    "en": [("24", "disk modules, rebuilt byte by byte"),
           (densidad("en", True) + "%", "of the disk listing commented"),
           ("0", "disk sectors without an owner")],
}

PIE_LEGAL = {
    "es": "<em>Quinpl</em> (クインプル) lo public&oacute; Bit&sup2; para MSX2 en 1988: un MegaROM de 256 KB y, "
          "aparte, un disquete para MSX2+ con im&aacute;genes de SCREEN 12. Todos los derechos sobre el juego "
          "siguen siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, "
          "y ni la imagen del cartucho ni la del disquete se distribuyen.",
    "en": "<em>Quinpl</em> (クインプル) was published by Bit&sup2; for the MSX2 in 1988: a 256 KB MegaROM and, "
          "separately, a disk for the MSX2+ with SCREEN 12 pictures. All rights in the game remain with their "
          "holders. This is preservation, study and documentation work, and neither the cartridge image nor the "
          "disk image is distributed.",
}

PORTADA = {
    "es": dict(
        titulo="Quinpl - desensamblado comentado (cartucho y disquete)",
        claim="Un chaval contra los dioses aburridos que lo quieren convertir en rana: 52 fases de lanzar estacas "
              "que se clavan en la pared, subirse encima y romperla. El cartucho y el disquete para MSX2+, "
              "desmontados los dos: las 52 fases dibujadas por las rutinas del juego, sus demos y jefes jugados en "
              "GIF, las 13 canciones en PSG y MSX-MUSIC id&eacute;nticas a openMSX, las im&aacute;genes de SCREEN "
              "12 del disquete, la tabla rutina a rutina entre las dos versiones, y lo que guardan dentro: los "
              "letreros y una imagen de <b>Nyancle</b>, el otro juego de Bit&sup2;, y el c&oacute;digo que comparte "
              "con el <b>Gryzor</b> de Konami.",
        ficha=["Bit&sup2; - <b>(c) 1988 BIT&sup2;</b>", "MegaROM de <b>256 KB</b> (mapper ASCII de 8 KB; 128 KB distintos)",
               "Disquete <b>MSX2+</b> de 720 KB (carga propia)", "<b>MSX2</b> / MSX2+ (con MSX-MUSIC y FM-PAC)",
               "Volcados <b>c82c6e05...</b> y <b>b96445ff...</b> [FERPECT]"],
        aviso="<b>Aqu&iacute; no hay capturas del juego.</b> Las im&aacute;genes y los GIF son el cartucho y el "
              "disquete <b>ejecutados por un emulador propio</b> (<code>tools/quinpl_run.py</code>, "
              "<code>tools/disco_run.py</code>) y fotografiados desde su VRAM; las fases las monta la propia "
              "rutina del juego y la m&uacute;sica es la de su motor, cotejada con openMSX (ver Por dentro).",
    ),
    "en": dict(
        titulo="Quinpl - commented disassembly (cartridge and disk)",
        claim="A kid against bored gods who want to turn him into a frog: 52 stages of throwing stakes that stick "
              "into the wall, climbing on them and breaking it. The cartridge and the MSX2+ disk, both taken "
              "apart: the 52 stages drawn by the game's own routines, its demos and bosses played in GIF, the 13 "
              "songs in PSG and MSX-MUSIC identical to openMSX, the disk's SCREEN 12 pictures, the routine by "
              "routine table between both versions, and what they keep inside: the titles and a picture of "
              "<b>Nyancle</b>, Bit&sup2;'s other game, and the code it shares with Konami's <b>Gryzor</b>.",
        ficha=["Bit&sup2; - <b>(c) 1988 BIT&sup2;</b>", "<b>256 KB</b> MegaROM (8 KB ASCII mapper; 128 KB distinct)",
               "<b>MSX2+</b> 720 KB disk (own loader)", "<b>MSX2</b> / MSX2+ (with MSX-MUSIC and FM-PAC)",
               "Dumps <b>c82c6e05...</b> and <b>b96445ff...</b> [FERPECT]"],
        aviso="<b>There are no screenshots of the game here.</b> The pictures and GIFs are the cartridge and the "
              "disk <b>run by our own emulator</b> (<code>tools/quinpl_run.py</code>, <code>tools/disco_run.py"
              "</code>) and photographed from its VRAM; the stages are built by the game's own routine and the "
              "music is its engine's, checked against openMSX (see Under the hood).",
    ),
}

# Los tres bloques: el juego | curiosidades | por dentro.
# (en, es, titulo en, titulo es, que hay en, que hay es)
PAGINAS = [
    [("THE-GAME.html", "EL-JUEGO.html", "The game", "El juego",
      "how it is played, the stakes and the walls, the items, the pause, the demos and the bosses in GIF",
      "c&oacute;mo se juega, las estacas y las paredes, los objetos, la pausa, las demos y los jefes en GIF"),
     ("THE-STAGES.html", "LAS-FASES.html", "The stages", "Las fases",
      "the 52 stages, whole, as the game builds them", "las 52 fases enteras, como las monta el juego"),
     ("THE-MUSIC.html", "LA-MUSICA.html", "The music", "La m&uacute;sica",
      "the 13 songs in PSG and MSX-MUSIC, and the ones only the disk has, identical to openMSX",
      "las 13 canciones en PSG y MSX-MUSIC, y las que solo trae el disquete, id&eacute;nticas a openMSX"),
     ("THE-TEXTS.html", "LOS-TEXTOS.html", "The texts", "Los textos",
      "every text in Japanese and translated: the gods, the ending, the menus",
      "todos los textos en japon&eacute;s y traducidos: los dioses, el final, los men&uacute;s"),
     ("THE-GRAPHICS.html", "LOS-GRAFICOS.html", "The graphics", "Los gr&aacute;ficos",
      "every sprite in the ROM with who uses it, the letters of the boards, the font",
      "todos los sprites de la ROM con qui&eacute;n los usa, las letras de los tableros, la fuente"),
     ("CARTRIDGE-AND-DISK.html", "CARTUCHO-Y-DISCO.html", "Cartridge and disk", "Cartucho y disquete",
      "what the MSX2+ disk adds: the SCREEN 12 pictures, DISK SAVE, new music, and the routine by routine table",
      "lo que a&ntilde;ade el disquete para MSX2+: las im&aacute;genes de SCREEN 12, DISK SAVE, m&uacute;sica "
      "nueva, y la tabla rutina a rutina")],
    [("SECRETS.html", "SECRETOS.html", "Secrets", "Secretos",
      "endless lives, the keys at start-up, the S key of the disk, the hidden bonus",
      "vidas sin fin, las teclas al arrancar, la tecla S del disquete, la bonificaci&oacute;n escondida"),
     ("CURIOSITIES.html", "CURIOSIDADES.html", "Curiosities", "Curiosidades",
      "Nyancle inside, Gryzor's code, demos that read code, a typo, a bug of the disk",
      "Nyancle dentro, el c&oacute;digo de Gryzor, demos que leen c&oacute;digo, una errata, un fallo del "
      "disquete")],
    [("UNDER-THE-HOOD.html", "POR-DENTRO.html", "Under the hood", "Por dentro",
      "rebuilding the ROM and the disk, the mapper, the disk loader and its protection, the checks, the tools",
      "rehacer la ROM y el disquete, el mapper, el cargador del disco y su protecci&oacute;n, los cotejos, las "
      "herramientas")],
]

VIEJAS = {}

LOGOTIPO = "logotipo.png"
