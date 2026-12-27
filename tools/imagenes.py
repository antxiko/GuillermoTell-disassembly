#!/usr/bin/env python3
"""Las imagenes de la web, dibujadas desde los datos de la cinta (tools/formatos.py): el nivel, los personajes, la pantalla de carga, y los
cuadros de un disparo, que salen de ejecutar el juego.

Uso: imagenes.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
from vdp import PALETA  # noqa: E402
from PIL import Image, ImageDraw, ImageFont  # noqa: E402

P = [tuple(c) for c in PALETA]
FONDO = (70, 70, 110)
FIGURAS = {"guillermo": 0, "jabali": 1, "cuervo": 3, "arquero": 4, "flecha": 5, "porra": 6, "marca": 7, "explosion": 8, "asomado": 9, "piedra": 10, "pajaro": 12, "manojo": 13, "ballestero": 14, "dragon": 17,
           "cabeza": 18, "fuego": 19, "paloma": 20, "conejo": 21, "no": 22, "serpiente": 23, "ninio": 25, "manzana": 26, "hijo": 27, "mujer": 35, "raptor": 36, "corazon": 37, "the_end": 38, "game_over": 40}


def pinta(im, g, x, y, tinta, s=1):
    for (j, i), v in g.items():
        a, b = x + i * s, y + j * s
        if 0 <= a < im.width and 0 <= b < im.height:
            im.paste(P[tinta] if v else P[1], (a, b, a + s, b + s))


def fondo():
    im = Image.new("RGB", (F.COLUMNAS * 256, F.FILAS * 8))
    px = im.load()
    for y, fila in enumerate(F.mapa()):
        for x, n in enumerate(fila):
            pat, c = F.loseta(n)
            for j in range(8):
                for i in range(8):
                    px[x * 8 + i, y * 8 + j] = P[(c >> 4 if pat[j] & 0x80 >> i else c & 15) or 1]
    return im


def nivel(gente=True):
    im = fondo()
    for t, y, x in F.lista() if gente else ():
        if t in (2, 15):                                      # de donde salen oleadas: no se ven
            continue
        pinta(im, F.figura(F.posturas(t)[0]), x, y, F.color(t, x))
    return im


def en_filas(im, titulos):
    k = len(titulos)
    an, al = -(-im.width // k), im.height
    out = Image.new("RGB", (an, k * (al + 36)), (24, 24, 32))
    d, f = ImageDraw.Draw(out), ImageFont.load_default(size=22)
    for i in range(k):
        d.text((8, i * (al + 36) + 3), titulos[i], P[11], font=f)
        out.paste(im.crop((i * an, 0, min(im.width, i * an + an), al)), (0, i * (al + 36) + 32))
    return out


def tira(t, s=3):
    v = F.posturas(t)
    v = [z for i, z in enumerate(v) if z & 0x7FFF not in {y & 0x7FFF for y in v[:i]}]
    gs = [g for g in map(F.figura, v) if g]
    cajas = [(min(x for _y, x in g), min(y for y, _x in g), max(x for _y, x in g) + 1, max(y for y, _x in g) + 1) for g in gs]
    an, al = max(c[2] - c[0] for c in cajas) + 6, max(c[3] - c[1] for c in cajas) + 6
    por = max(1, min(len(gs), 960 // (an * s)))
    im = Image.new("RGB", (an * s * por, al * s * -(-len(gs) // por)), FONDO)
    c = F.M[F.COLOR_TIPO + t]
    for i, (g, k) in enumerate(zip(gs, cajas)):
        pinta(im, g, ((i % por) * an + 3 - k[0]) * s, ((i // por) * al + al - 3 - k[3]) * s, 15 if c & 2 else c >> 4 or 15, s)
    return im


def carga():
    with open(os.path.join(F.RAIZ, "work", "pantalla.raw"), "rb") as f:
        m = f.read()
    im = Image.new("RGB", (256, 192))
    px = im.load()
    for a in range(6144):
        x, y = a >> 3 & 31, (a >> 8) * 8 + (a & 7)
        for i in range(8):
            px[x * 8 + i, y] = P[(m[6144 + a] >> 4 if m[a] & 0x80 >> i else m[6144 + a] & 15) or 1]
    return im


def disparo(c):
    """Los cuadros de un disparo que falla: la pantalla normal, todos en negro y uno por uno en blanco."""
    import numpy as np
    import pantalla
    import partida
    g = partida.partida()
    for _ in range(700):
        g.hasta_pc(partida.VUELTA)
        if len([b for b in partida.blancos(g) if b[0] in (3, 6, 10, 14)]) >= 3:
            break
    g.apunta(250, 4, True)
    fotos = []
    for _ in range(34):
        i = bytes(g.cuadro)
        if not fotos or i != fotos[-1]:
            fotos.append(i)
        g.un_cuadro()
    for k, n in ((0, "normal"), (4, "negro"), (5, "blanco")):
        pantalla.a_imagen(np.frombuffer(fotos[k], np.uint8).reshape(192, 256), 1).save(os.path.join(c, "disparo_%s.png" % n), optimize=True)


def main(c):
    os.makedirs(c, exist_ok=True)

    def g(n, im):
        im.quantize(64, dither=Image.Dither.NONE).save(os.path.join(c, n + ".png"), optimize=True)
    a = nivel()
    g("nivel", a)
    for suf, t in (("", ["EL BOSQUE", "LA ORILLA Y EL PUENTE", "EL PUEBLO", "LA CASA"]), ("_en", ["THE FOREST", "THE RIVERSIDE AND THE BRIDGE", "THE VILLAGE", "HOME"])):
        x = en_filas(a, t)
        g("mapa" + suf, x)
        r = x.resize((x.width * 3 // 4, x.height * 3 // 4), Image.LANCZOS)
        r.quantize(256, method=Image.Quantize.MAXCOVERAGE, dither=Image.Dither.NONE).save(os.path.join(c, "mapa" + suf + "_peq.png"), optimize=True)
    for n, t in FIGURAS.items():
        g("fig_" + n, tira(t))
    carga().resize((512, 384), 0).save(os.path.join(c, "pantalla_carga.png"), optimize=True)
    disparo(c)


if __name__ == "__main__":
    main(sys.argv[1])
