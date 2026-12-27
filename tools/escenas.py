#!/usr/bin/env python3
"""Los GIF: el juego ejecutado (tools/maquina.py) y las imagenes que pinta el haz, a su ritmo (50 cuadros por segundo).

Para llegar a cada escena se escribe en la memoria la situacion de partida; TOCADO dice que en cada una.
Uso: escenas.py carpeta [escena ...]
"""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pantalla  # noqa: E402
import partida as P  # noqa: E402
from maquina import VUELTA  # noqa: E402


class Camara:
    def __init__(self, g, borde=0):
        self.g, self.im, self.t, self.k, self.borde = g, [], [], 0, borde   # borde: puntos de borde que se ven alrededor

    def foto(self):
        i = np.frombuffer(bytes(self.g.cuadro), np.uint8).reshape(192, 256)
        if self.borde:
            i = np.pad(i, self.borde, constant_values=self.g.vr[7] & 15 or 1)
        if not self.im or (i != self.im[-1]).any():
            self.im.append(i.copy())
            self.t.append(self.k)
        self.k += 1

    def cuadros(self, n):
        for _ in range(n):
            self.g.un_cuadro()
            self.foto()

    def hasta(self, *pcs, tope=20000):
        """Hasta que el juego pase por una de esas direcciones."""
        for _ in range(tope):
            r = self.g.un_cuadro(*pcs)
            if r is not None and r in pcs:
                return r
            self.foto()
        raise RuntimeError("no llega a " + " ".join("%04X" % p for p in pcs))

    def vueltas(self, n=1):
        for _ in range(n):
            self.hasta(VUELTA)

    def guarda(self, ruta, escala=2, cola=1.0):
        """El GIF cuenta en centesimas y un cuadro son dos."""
        t = [2 * k for k in self.t] + [2 * self.k + int(100 * cola)]
        ims = [pantalla.a_imagen(i, escala) for i in self.im]
        ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=[10 * (b - a) for a, b in zip(t, t[1:])], loop=0, disposal=1, optimize=False)
        print("%-26s %5d imagenes %6.1f s %6d KB" % (os.path.basename(ruta), len(ims), t[-1] / 100, os.path.getsize(ruta) // 1024), flush=True)


H = P.HEROE


def _juega(c, cond, tope=900, tirar=True, foto=True):
    """Dispara al centro de cada enemigo que se ve, un cuadro si y otro no, hasta que se cumpla cond."""
    g = c.g
    for k in range(tope):
        if cond():
            return
        b = P.blancos(g) if tirar and not k & 1 else []
        if b:
            _t, _f, x, y = sorted(b)[0]
            g.apunta(x, y, True)
        if foto:
            c.vueltas()
        else:
            g.hasta_pc(VUELTA)
        if b:
            g.apunta(x, y)
    raise AssertionError("no pasa")


def _x(c):
    return P.sitio(c.g, H)[1]


def tramo(desde, hasta):
    """La partida entera, a disparos desde el titulo; se graba de una X a otra."""
    def f(c):
        _juega(c, lambda: _x(c) >= desde, foto=False)
        _juega(c, lambda: _x(c) >= hasta or not c.g.mem[P.SE_JUEGA])
    return f


def titulo(c):
    c.g.apunta()
    c.cuadros(50 * 14)


def empieza(c):
    c.g.apunta(200, 20)
    for _ in range(60):
        c.g.hasta_pc(VUELTA)
    c.im, c.t, c.k = [], [], 0
    c.vueltas(4)
    c.g.apunta(116, 124, True)
    c.vueltas()
    c.g.apunta(116, 124)
    c.vueltas(10)


def final(c):
    _juega(c, lambda: _x(c) >= 3960, foto=False)
    c.vueltas(4)
    for _ in range(40):
        c.cuadros(25)
        if not c.g.mem[P.SE_JUEGA]:
            break
    c.g.apunta()


def prohibido(c):
    """Un disparo a una paloma."""
    g = c.g
    _juega(c, lambda: any(P.centro(g, f) and g.mem[f + 0x0A] < 2 for t in (20, 24) for f in P.fichas(g, t)), foto=False)
    c.vueltas(4)
    for _ in range(20):
        v = [P.centro(g, f) for t in (20, 24) for f in P.fichas(g, t)]
        v = [x for x in v if x]
        if v:
            g.apunta(*v[0], True)
        c.vueltas()
        g.apunta(200, 20)
        if P.fichas(g, 22):
            break
    c.vueltas(6)


def mujer(c):
    g = c.g
    _juega(c, lambda: _x(c) >= 1780, foto=False)
    for _ in range(40):
        v = [P.centro(g, f) for f in P.fichas(g, 35)]
        if v and v[0]:
            c.vueltas(3)
            v = [P.centro(g, f) for f in P.fichas(g, 35)]
            g.apunta(*v[0], True)
            c.vueltas()
            g.apunta(200, 20)
            break
        g.hasta_pc(VUELTA)
    c.vueltas(8)


def sin_flechas(c):
    g = c.g
    g.mem[P.FLECHAS] = 2
    c.vueltas(4)
    for _ in range(2):
        g.apunta(20, 150, True)
        c.vueltas()
        g.apunta(20, 150)
        c.vueltas(3)
    c.cuadros(50 * 6)


def le_dan(c):
    c.g.apunta(200, 20)
    v = c.g.mem[P.VIDAS]
    _juega(c, lambda: c.g.mem[H + 3] == 4, tirar=False, foto=False, tope=400) if False else None
    for _ in range(400):
        c.vueltas()
        if c.g.mem[P.VIDAS] < v:
            break
    c.vueltas(12)


NADA = "nada"
ESCENAS = {"titulo": (P.titulo, titulo, NADA), "empieza": (P.titulo, empieza, NADA), "bosque": (P.partida, tramo(96, 740), NADA), "orilla": (P.partida, tramo(752, 800), NADA), "bosque_2": (P.partida, tramo(1100, 1440), NADA),
           "rio": (P.partida, tramo(1456, 1500), NADA), "puente": (P.partida, tramo(1750, 2300), NADA), "pueblo": (P.partida, tramo(2360, 2800), NADA), "jabali": (P.partida, tramo(2660, 2960), NADA),
           "secuestro": (P.partida, tramo(2800, 3040), NADA), "dragon": (P.partida, tramo(3570, 3700), NADA), "manzanas": (P.partida, tramo(3840, 3890), NADA), "final": (P.partida, final, NADA),
           "prohibido": (P.partida, prohibido, NADA), "mujer": (P.partida, mujer, NADA), "le_dan": (P.partida, le_dan, NADA), "sin_flechas": (P.partida, sin_flechas, "las flechas que quedan")}
TOCADO = {k: v[2] for k, v in ESCENAS.items()}


def main(d, cuales):
    os.makedirs(d, exist_ok=True)
    for n in cuales or ESCENAS:
        monta, juega, _t = ESCENAS[n]
        c = Camara(monta())
        try:
            juega(c)
        except (AssertionError, RuntimeError, StopIteration) as e:
            print("MAL", n, repr(e))
        if c.im:
            c.guarda(os.path.join(d, n + ".gif"))


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2:])
