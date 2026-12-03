"""SCREEN 12 (YJK del V9958): 4 bytes son 4 puntos; Y en los 5 bits altos de cada uno, K y J (6 bits con signo) en los 3
bajos de los bytes 0-1 y 2-3. R = Y + J, G = Y + K, B = (5Y - 2J - K) / 4, de 0 a 31."""
import sys
from PIL import Image
def yjk(datos, ancho=256, alto=212):
    im = Image.new('RGB', (ancho, alto))
    px = im.load()
    for y in range(alto):
        for x in range(0, ancho, 4):
            o = y * ancho + x
            b = datos[o:o + 4]
            if len(b) < 4: return im
            k = (b[0] & 7) | ((b[1] & 7) << 3)
            j = (b[2] & 7) | ((b[3] & 7) << 3)
            if k >= 32: k -= 64
            if j >= 32: j -= 64
            for i in range(4):
                Y = b[i] >> 3
                r = max(0, min(31, Y + j)); g = max(0, min(31, Y + k)); bl = max(0, min(31, (5 * Y - 2 * j - k) // 4))
                px[x + i, y] = (r * 255 // 31, g * 255 // 31, bl * 255 // 31)
    return im
if __name__ == '__main__':  # yjk.py <sector hex> <salida.png>: pinta el disco desde ese sector
    d = open('disk/quinpl.dsk', 'rb').read()
    s = int(sys.argv[1], 16)
    yjk(d[s * 512:s * 512 + 256 * 212]).save(sys.argv[2])
