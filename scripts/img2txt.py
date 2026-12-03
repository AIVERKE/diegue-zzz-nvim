"""Convierte una imagen en un dibujo de texto para la cabecera de nvdash.

Uso:
  python img2txt.py IMAGEN ANCHO ALTO MODO [x0 y0 x1 y1]

  ANCHO, ALTO  tamaño en caracteres (líneas) del resultado
  MODO         bloques: medio bloque ▀▄█ para zonas de color y ░ para sombras
                        (pensado para "fondo_nvim.jpg": pelo amarillo, sombra negra, fondo azul)
               braille: puntos ⣿ para dibujos de líneas sobre fondo claro
                        (líneas oscuras = puntos, rosa = puntos sueltos)
  x0 y0 x1 y1  recorte opcional de la imagen, en píxeles

Imprime el resultado como líneas Lua listas para pegar en `header = { ... }`
de lua/chadrc.lua o lua/custom/headers.lua.
"""

import sys

from PIL import Image

sys.stdout.reconfigure(encoding="utf-8")

path, W, H, mode = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), sys.argv[4]
img = Image.open(path).convert("RGB")
if len(sys.argv) > 5:
    img = img.crop(tuple(int(v) for v in sys.argv[5:9]))


def bloques():
    im = img.resize((W, H * 2), Image.LANCZOS)
    px = im.load()

    def cls(x, y):
        r, g, b = px[x, y]
        if r > 170 and g > 110 and b < 140:
            return "Y"  # color principal
        if b > r + 35 and b > 60:
            return "B"  # fondo
        return "K"  # sombra

    out = []
    for row in range(H):
        s = ""
        for x in range(W):
            t, bt = cls(x, row * 2), cls(x, row * 2 + 1)
            if t == "Y" and bt == "Y":
                s += "█"
            elif t == "Y":
                s += "▀"
            elif bt == "Y":
                s += "▄"
            elif "K" in (t, bt):
                s += "░"
            else:
                s += " "
        out.append(s)
    return out


# bit de cada punto braille según su posición (columna, fila) dentro de la celda 2x4
BRAILLE_BITS = {(0, 0): 0x01, (0, 1): 0x02, (0, 2): 0x04, (1, 0): 0x08,
                (1, 1): 0x10, (1, 2): 0x20, (0, 3): 0x40, (1, 3): 0x80}


def braille():
    im = img.resize((W * 2, H * 4), Image.BOX)
    px = im.load()
    out = []
    for row in range(H):
        s = ""
        for col in range(W):
            code = 0
            for (dx, dy), bit in BRAILLE_BITS.items():
                x, y = col * 2 + dx, row * 4 + dy
                r, g, b = px[x, y]
                luma = 0.299 * r + 0.587 * g + 0.114 * b
                dark = luma < 150
                pink = r - g > 35 and r > 180
                if dark or (pink and (x + y) % 2 == 0):
                    code |= bit
            s += chr(0x2800 + code) if code else " "
        out.append(s)
    return out


lines = bloques() if mode == "bloques" else braille()
lines = [l.rstrip() for l in lines]
w = max(len(l) for l in lines)
for l in [""] + lines + [""]:
    print(f'\t\t"{l.ljust(w)}",')
