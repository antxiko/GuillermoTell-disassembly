#!/usr/bin/env python3
"""Lo que hace falta para llevar la partida a una escena: variables, fichas, sitios y punteria (los nombres, en src/variables.txt)."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
from maquina import VUELTA, Maquina  # noqa: E402

HEROE, LARGO, CUANTAS = 0x8B6E, 0x12, 34
VENTANA, SE_JUEGA, PUNTOS, VIDAS, FLECHAS, SIGUE, MANZANAS, SIN_PAJARO, FLECHAS_INF, VIDAS_INF = 0x3F38, 0x9A8B, 0x9A81, 0x9A83, 0x9A87, 0x9A86, 0x9A89, 0x9A8E, 0x9A8F, 0x9A90
CARLES, ROMAN = ("C", "A", "R", "L", "E", "S"), ("R", "O", "M", "A", "N")
NO_TIRAR = {0, 2, 7, 8, 11, 15, 20, 22, 24, 25, 27, 30, 31, 32, 34, 35, 37, 38, 39, 40}      # ni se puede ni conviene darles
BASE = {}


def titulo():
    """El juego recien cargado, en el titulo."""
    if "titulo" not in BASE:
        BASE["g"] = BASE.get("g") or Maquina()
        g = BASE["g"].carga()
        g.hasta_pc(VUELTA)
        BASE["titulo"] = g.guarda()
    g = BASE["g"].vuelve(BASE["titulo"])
    g.pulsa()
    g.apunta(200, 20)
    return g


def dispara(g, x, y, vueltas=2):
    """Un disparo a ese punto de la pantalla: aprieta el gatillo una vuelta y lo suelta."""
    g.apunta(x, y, True)
    g.hasta_pc(VUELTA)
    g.apunta(x, y)
    for _ in range(vueltas - 1):
        g.hasta_pc(VUELTA)


def partida():
    """El principio de la partida: un disparo a la manzana del titulo."""
    if "partida" not in BASE:
        g = titulo()
        for _ in range(60):
            g.hasta_pc(VUELTA)
        dispara(g, 116, 124)
        for _ in range(4):
            g.hasta_pc(VUELTA)
        if not g.mem[SE_JUEGA]:
            raise RuntimeError("no empieza")
        BASE["partida"] = g.guarda()
    g = BASE["g"].vuelve(BASE["partida"])
    g.pulsa()
    g.apunta(200, 20)
    return g


def fichas(g, tipo=None):
    r = [HEROE + LARGO * k for k in range(CUANTAS) if g.mem[HEROE + LARGO * k] & 0x80 and g.mem[HEROE + LARGO * k] != 0xFF]
    return [f for f in r if tipo is None or g.mem[f + 0x0B] == tipo]


def pon2(g, a, v):
    g.mem[a], g.mem[a + 1] = v & 255, v >> 8


def sitio(g, f):
    """(Y, X) en el nivel."""
    x = g.w(f + 0x0E)
    return g.w(f + 0x0C), x - 65536 if x > 32767 else x


def centro(g, f):
    """El punto de la pantalla donde esta pintada una ficha, por el centro de su figura; None si no se ve."""
    d = F.figura(F.posturas(g.mem[f + 0x0B])[g.mem[f + 0x0A]])
    ys, xs = sorted(k[0] for k, v in d.items() if v), sorted(k[1] for k, v in d.items() if v)
    y, x = sitio(g, f)
    x += 8 + (xs[0] + xs[-1]) // 2 - 8 * g.w(VENTANA)
    y += (ys[0] + ys[-1]) // 2
    return (x, y) if 10 < x < 246 and 2 < y < 158 else None


def blancos(g):
    """[(tipo, ficha, x, y)] de los que conviene disparar y se ven."""
    r = []
    for f in fichas(g):
        t = g.mem[f + 0x0B]
        if t in NO_TIRAR or g.mem[f] & 0x20 or g.mem[f + 2] & 0x80:
            continue
        c = centro(g, f)
        if t == 26 and (g.mem[HEROE + 3] != 3 or c and c[1] > 146):         # las manzanas, solo cuando el ninio salta
            continue
        if c:
            r.append((t, f) + c)
    return r


def a_un_sitio(g, x):
    """Pone a Guillermo en esa X del nivel y monta la ventana alrededor, con la rutina del juego."""
    for f in fichas(g):
        if f != HEROE:
            a = g.w(f + 0x10)
            if a and g.mem[f] & 1:
                g.mem[a] = 0x40
            g.mem[f] = 0
    pon2(g, HEROE + 0x0E, x)
    g.mem[HEROE + 3] = 0
    pon2(g, VENTANA, max(0, min(8 * 512 // 8 - 30, x // 8 - 8)))
    g.z.iy = 0x3F33
    g.llama(0x40C4)
    for _ in range(2):
        g.hasta_pc(VUELTA)
