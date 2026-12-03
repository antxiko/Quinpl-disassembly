"""Lo que la maquinaria (tools/bancos.py) necesita saber de ESTE cartucho. Todo medido en los bytes de la ROM y
ejecutandolo (tools/quinpl_run.py, work/cob.json).

MegaROM ASCII de 8 KB (la base de juegos de openMSX lo da asi para este sha1). El fichero son 256 KB, pero solo 16
bancos distintos: el juego usa los 0-7 y los 0x10-0x17 y los 8-15 / 0x18-0x1F son espejos (bytes iguales).
  - 0x6000 -> ventana 0x4000: el banco 0, que pone el arranque (b0:4045) y no se cambia.
  - 0x6800 -> ventana 0x6000: la que se cambia; el banco puesto se guarda en 0xE01C. Arranque: el 1.
  - 0x7000 -> ventana 0x8000: el 2 (arranque); b0:55C8 pone el 0x15 un momento (datos del sonido de b14) y vuelve
    al 2. El 0x15 lleva ademas el codigo de la fase especial, que corre en 0x6000 (b03:A147): su org es 0x6000.
  - 0x7800 -> ventana 0xA000: el 3 (arranque), fijo.
Cada banco es un modulo con el org de la ventana donde se ejecuta o se lee.
"""
TAM = 0x2000
BANCOS = [0, 1, 2, 3, 4, 5, 6, 7, 0x10, 0x11, 0x12, 0x13, 0x14, 0x15, 0x16, 0x17]
ORG = {0: 0x4000, 2: 0x8000, 3: 0xA000}


def nombre(b):
    return "b%02X" % b


# Modulos: nombre -> (desplazamiento en la ROM, bytes, org)
MODULOS = {nombre(b): (b * TAM, TAM, ORG.get(b, 0x6000)) for b in BANCOS}
ORDEN = [nombre(b) for b in BANCOS]
FIJOS = {0x4000: "b00", 0x8000: "b02", 0xA000: "b03"}
CASA = 1                  # el banco de la ventana 0x6000 si no se sabe otro
COPIAS_RAM = {}

# Llamadas a la ventana de 0x6000 cuyo banco no sale de la busqueda hacia atras: (modulo, pc) -> banco.
BANCO_A_MANO = {
    ("b00", 0x406E): 1,     # el arranque: `xor a / ... / inc a` y ld (6800),a en b0:404C
    ("b02", 0x801B): 0x15,  # la explosion del jefe (b15:7F5A, banco 0x15 en 0x6000) acaba con `jp 710F`
}

# Despachadores con la tabla pegada detras del call: modulo -> {destino}.
DESPACHA = {}

# Tablas de saltos: (modulo, pc del salto, tabla, entradas, banco de la ventana 0x6000, bytes por entrada,
# desplazamiento de la palabra dentro de la entrada).
TABLAS = [
    # b03:A0AE: A*2 elige la rutina en A0BC (31 palabras, hasta A0FA) y `jp (hl)`. Las 24-28 y la 30 (7997 7997
    # 7965 78F9 7997 7F5A) son de la ventana de 0x6000: codigo del banco 0x15, el de la fase especial.
    ("b03", 0xA0BB, 0xA0BC, 31, 0x15, 2, 0),
    # b03:A16E: (iy+4)*2 en A17F (8 palabras, hasta A18F): la fase especial, con el banco 0x15 en 0x6000 (A147).
    ("b03", 0xA17E, 0xA17F, 8, 0x15, 2, 0),
    # b02:801E: (iy+7)*2 en 8036 (b02:9397) y `jp (hl)`; 32 palabras hasta 8076, la primera rutina. La llama el
    # codigo del banco 0x15.
    ("b02", 0x8028, 0x8036, 32, None, 2, 0),
    # b03:A117: igual con la tabla de A125 (17 palabras).
    ("b03", 0xA124, 0xA125, 17, None, 2, 0),
]

CIEGOS_SIN_DESTINO = {}


if __name__ == "__main__":
    import sys
    if len(sys.argv) == 3 and sys.argv[1] == "org":
        print("%#06x" % MODULOS["b" + sys.argv[2].upper()][2])
