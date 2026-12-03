#!/usr/bin/env python3
"""Los textos del juego con su tabla de letras (la fuente de la pagina 3 de la VRAM, b0:50D5: 32 letras por fila).

0x00-0x09 cifras, 0x0A-0x0F ! ? x - , corazon, 0x10 espacio, 0x11-0x2A A-Z, 0x40-0x7B katakana en el orden de
siempre (a i u e o ka ... wa wo n, las pequenas, los dos acentos, la raya larga, la coma y el punto). 0xFF salta
de linea; 0xFF 0xFF acaba.

Uso: textos.py [bloques]      todos los bloques de datos con texto del cartucho, decodificados
     textos.py <banco> <desde> <hasta>
"""
import os
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))

KANA = ("アイウエオカキクケコサシスセソタチツテトナニヌネノハヒフヘホマミムメモヤユヨラリルレロワヲン"
        "ァィゥェォャュョッ゜゛ー、。")
LETRA = {i: str(i) for i in range(10)}
LETRA.update({0x0A: "!", 0x0B: "?", 0x0C: "×", 0x0D: "-", 0x0E: ",", 0x0F: "♥", 0x10: " "})
LETRA.update({0x11 + i: chr(65 + i) for i in range(26)})
LETRA.update({0x40 + i: k for i, k in enumerate(KANA)})


def junta_acentos(s):
    """El acento va detras de la letra (una casilla mas): カ゛ -> ガ, ハ゜ -> パ."""
    import unicodedata
    out = ""
    for ch in s:
        if ch in "゛゜" and out:
            marca = "゙" if ch == "゛" else "゚"
            junta = unicodedata.normalize("NFC", out[-1] + marca)
            if len(junta) == 1:
                out = out[:-1] + junta
                continue
        out += ch
    return out


def decodifica(datos):
    lineas, ln = [], ""
    for b in datos:
        if b == 0xFF:
            lineas.append(ln)
            ln = ""
            continue
        ln += LETRA.get(b, "{%02X}" % b)
    if ln:
        lineas.append(ln)
    return [junta_acentos(x) for x in lineas]


def bloques():
    import cartucho as C
    import coteja_rom_disco as R
    rom = R.rom_trazada()
    for b in C.BANCOS:
        datos, org, _ = rom[b]
        for ln in open(os.path.join(RAIZ, "src", "b%02X.notes" % b), encoding="utf-8"):
            p = ln.rstrip("\n").split(None, 4)
            if len(p) < 4 or p[0] != "D":
                continue
            if not any(k in (p[3] + " " + (p[4] if len(p) > 4 else "")).lower() for k in ("text", "letrero")):
                continue
            a, f = int(p[1], 0), int(p[2], 0)
            yield b, a, f, p[3], datos[a - org:f - org]


if __name__ == "__main__":
    if len(sys.argv) == 4:
        import coteja_rom_disco as R
        b, a, f = int(sys.argv[1], 16), int(sys.argv[2], 16), int(sys.argv[3], 16)
        d, o, _ = R.rom_trazada()[b]
        print("\n".join(decodifica(d[a - o:f - o])))
    else:
        for b, a, f, nom, d in bloques():
            print("== b%02X:%04X-%04X %s" % (b, a, f, nom))
            for x in decodifica(d):
                print("   ", x)
