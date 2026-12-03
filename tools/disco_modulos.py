"""Los modulos de CODIGO del disquete: de que sectores salen, donde se ejecutan y quien los carga. Medido ejecutando el
disco (tools/disco_run.py, work/cob_disco.json: cada lectura con su destino y los bytes del disco que corren).

nombre: (primer sector, sectores, org, quien lo carga y que es)
"""
SECTOR = 512

MODULOS = {
    "arranque": (0x000, 1, 0xC000,
                 "el sector 0: el MSX lo lee en 0xC000 y llama a 0xC01E (MSX-DOS); lee el sector 1 en 0x8000"),
    "cargador": (0x001, 1, 0x8000,
                 "el sector 1 en 0x8000 (arranque 0xC05B): la proteccion (sector 0x0E por el BDOS) y la carga del juego;"
                 " su trozo 0x8023-0x8222 se copia a 0xC800 y corre alli"),
    "juego": (0x010, 32, 0x4000,
              "32 sectores leidos en 0x8000 (cargador 0xC819) y copiados a la RAM de la pagina 1 (0x4000-0x7FFF): el"
              " equivalente de los bancos 0 y 1 del cartucho"),
    "juego_8000": (0x030, 8, 0x8000,
                   "8 sectores en 0x8000 (cargador 0xC83F): la lectura de sectores, la deteccion de MSX2+ y de MSX-MUSIC"),
    "partida": (0x040, 16, 0x8500,
                "16 sectores en 0x8500 (0x813C) al empezar una fase normal: el codigo de la partida"),
    "jefes": (0x050, 16, 0x8500,
              "16 sectores en 0x8500 (0x813C) en las fases de jefe: el codigo de los jefes"),
}
# La musica: un modulo de 12 sectores en 0xA400 por tanda (el motor y las canciones de esa tanda); los del PSG desde
# 0x130 y los de MSX-MUSIC 0x6C sectores mas alla (0x19C), segun 0xBC0C.
for _k in range(9):
    MODULOS["musica_psg_%d" % _k] = (0x130 + 12 * _k, 12, 0xA400,
                                    "12 sectores en 0xA400 (0x813C): el motor del PSG y la tanda %d" % _k)
    MODULOS["musica_fm_%d" % _k] = (0x19C + 12 * _k, 12, 0xA400,
                                   "12 sectores en 0xA400 (0x813C), con MSX-MUSIC: el motor FM y la tanda %d" % _k)
