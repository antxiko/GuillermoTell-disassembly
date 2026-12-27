#!/usr/bin/env python3
"""El nivel, las losetas y las figuras, leidos de los datos de la cinta (work/juego.raw) igual que los lee el codigo."""
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
with open(os.path.join(RAIZ, "work", "juego.raw"), "rb") as _f:
    M = bytes(0x100) + _f.read()
TIPOS, CUANTOS, COLOR_TIPO, ZONAS, PANTALLAS, LOSETAS, COLORES, NIVEL, TITULO, FIN = 0x59EF, 41, 0x5C95, 0x5C90, 0x6937, 0x5FE7, 0x67E7, 0x5D1F, 0x5E2E, 0x5C8F
COLUMNAS, FILAS = 17, 20


def w(a):
    return M[a] | M[a + 1] << 8


def _s(v):
    return v - 256 if v & 0x80 else v


def pantalla(k):
    """32 x 32 losetas de la pantalla k del nivel, como las pone 0x56A8."""
    p = w(PANTALLAS + 2 * k)
    g, a = [[0] * 32 for _ in range(32)], p + 1
    for _ in range(M[p]):
        x, y, z = _s(M[a]), _s(M[a + 1]), w(a + 2)
        a += 4
        for j in range(M[z + 1]):
            for i in range(M[z]):
                v = M[z + 2 + j * M[z] + i]
                if v and 0 <= x + i < 32 and 0 <= y + j < 32:
                    g[y + j][x + i] = v
    return g


def mapa():
    """El nivel entero, en losetas."""
    p = [pantalla(c) for c in range(COLUMNAS)]
    return [sum((q[y] for q in p), []) for y in range(FILAS)]


def loseta(n):
    return M[LOSETAS + 8 * n:LOSETAS + 8 * n + 8], M[COLORES + n]


def lista(a=NIVEL):
    """[(tipo, Y, X)]"""
    r = []
    while M[a] != 0xFF:
        x = w(a + 3)
        r.append((M[a], w(a + 1), x - 65536 if x > 32767 else x))
        a += 5
    return r


def posturas(tipo):
    """Las direcciones de los dibujos de ese tipo; la lista acaba donde empieza otra."""
    ini = {w(TIPOS + 8 * t + 6) for t in range(CUANTOS)} | {FIN}
    a = p = w(TIPOS + 8 * tipo + 6)
    r = []
    while a == p or a not in ini:
        r.append(w(a))
        a += 2
    return r


def _simple(d, reves, g, y0, x0):
    an, al = M[d], M[d + 1]
    if al & 0x80:                                             # ocho puntos por byte, y encima de lo que haya
        n = an // 2
        for y in range(al & 0x7F):
            for x in range(8 * n):
                if M[d + 2 + y * n + x // 8] & 0x80 >> (x & 7):
                    g[(y0 + y, 4 * x0 + (8 * n - 1 - x if reves else x))] = 1
        return
    for y in range(al):                                       # cuatro puntos por byte: tinta arriba y mascara abajo
        for x in range(an):
            v = M[d + 2 + y * an + x]
            for k in range(4):
                c = (y0 + y, 4 * x0 + (4 * an - 1 - 4 * x - k if reves else 4 * x + k))
                if v >> 7 - k & 1:
                    g[c] = 1
                elif v >> 3 - k & 1:
                    g[c] = 0


def figura(z):
    """{(y, x): 1 tinta, 0 fondo}. El bit 15 le da la vuelta; con el bit 7 del primer byte, son varias partes de cinco bytes."""
    g, rev, d = {}, z >> 15, z & 0x7FFF
    if not M[d] & 0x80:
        _simple(d, rev, g, 0, 0)
        return g
    n = M[d] & 0x7F
    q = w(d + 3) if n else w(d + 1)
    for _ in range(n or 1):
        p = w(q + 3)
        _simple(p & 0x7FFF, (p >> 15) ^ rev, g, _s(M[q]), _s(M[q + 2] if rev else M[q + 1]))
        q += 5
    return g


def zona(x):
    a = ZONAS
    while M[a + 1] and w(a) < x:
        a += 3
    return M[a + 2]


def color(tipo, x=0):
    c = M[COLOR_TIPO + tipo]
    return (zona(x) if c & 2 else c) >> 4 or 15
