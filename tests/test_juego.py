"""El juego ejecutado (tools/maquina.py), con la pistola de luz simulada: lo que dice la web, comprobado. Necesita numpy, PIL y la BIOS de un MSX1."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import partida as P  # noqa: E402
from maquina import VUELTA  # noqa: E402

H = P.HEROE


def vueltas(g, n):
    for _ in range(n):
        g.hasta_pc(VUELTA)


def juega(g, cond, tope=900):
    for k in range(tope):
        if cond():
            return k
        b = [] if k & 1 else P.blancos(g)
        if b:
            _t, _f, x, y = sorted(b)[0]
            P.dispara(g, x, y, 1)
        else:
            g.hasta_pc(VUELTA)
    raise AssertionError("no pasa")


class Dibujos(unittest.TestCase):
    def test_el_nivel_es_el_del_juego(self):
        """El mapa de losetas que monta el juego, ventana a ventana, contra tools/formatos.py: 0 distintas."""
        g, m, mal = P.partida(), F.mapa(), 0
        for col in range(0, 32 * F.COLUMNAS - 32, 11):
            P.pon2(g, P.VENTANA, col)
            g.z.iy = 0x3F33
            g.llama(0x40C4)
            mal += sum(g.mem[0x8DD3 + 32 * f + c] != m[f][col + c] for f in range(20) for c in range(30))
        self.assertEqual(mal, 0)

    def test_los_dibujos_de_las_posturas(self):
        g = P.partida()
        for t in range(F.CUANTOS):
            for k, z in enumerate(F.posturas(t)):
                g.z.l, g.z.c = t, k
                g.llama(0x4487)
                self.assertEqual((g.z.h & 0x7F) << 8 | g.z.l, (z & 0x7FFF) + 2, (t, k))


class Pistola(unittest.TestCase):
    def test_las_dos_pistolas(self):
        """Vale en cualquiera de los dos puertos."""
        for p in (0, 1):
            g = P.titulo()
            g.apunta()
            vueltas(g, 60)
            g.apunta(116, 124, True, p)
            vueltas(g, 1)
            g.apunta(116, 124, False, p)
            vueltas(g, 3)
            self.assertTrue(g.mem[P.SE_JUEGA], p)
            g.apunta(puerto=p)

    def test_apuntar_a_una_luz_no_vale(self):
        """Si con todo apagado la pistola sigue viendo luz, el disparo no cuenta."""
        g = P.titulo()
        g.apunta()
        vueltas(g, 60)
        g.palanca[0] = 0xFF & ~2                              # siempre ve luz
        vueltas(g, 1)
        g.palanca[0] = 0xFF & ~2 & ~16
        vueltas(g, 2)
        g.palanca[0] = 0xFF
        vueltas(g, 3)
        self.assertFalse(g.mem[P.SE_JUEGA])


class Partida(unittest.TestCase):
    def test_de_principio_a_fin(self):
        """Solo a disparos, del titulo a THE END."""
        g = P.partida()
        c = g.cuadros
        juega(g, lambda: P.fichas(g, 38) or not g.mem[P.SE_JUEGA])
        self.assertTrue(P.fichas(g, 38))
        self.assertEqual(g.mem[P.MANZANAS], 5)
        self.assertLess((g.cuadros - c) / 50, 240)

    def quieto(self, g, n):
        """Sin disparar: en que vuelta sale GAME OVER (None si no sale en n)."""
        for k in range(n):
            g.hasta_pc(VUELTA)
            if P.fichas(g, 40):
                return k
        return None

    def test_sin_disparar_se_acaba(self):
        g = P.partida()
        c = g.cuadros
        self.assertIsNotNone(self.quieto(g, 150))
        self.assertLess((g.cuadros - c) / 50, 40)

    def test_las_flechas(self):
        g = P.partida()
        n = g.mem[P.FLECHAS]
        P.dispara(g, 20, 150)
        self.assertEqual((n, g.mem[P.FLECHAS]), (30, 29))

    def paloma(self, puntos):
        """(puntos, flechas) antes y despues de darle a una paloma, llevando esos puntos."""
        g = P.partida()

        def palomas():
            return [c for t in (20, 24) for f in P.fichas(g, t) for c in [P.centro(g, f)] if c]
        juega(g, lambda: palomas() and all(g.mem[f + 0x0A] < 2 for t in (20, 24) for f in P.fichas(g, t)))
        P.pon2(g, P.PUNTOS, puntos)
        for _ in range(30):
            v = palomas()
            if v:
                g.apunta(*v[0], True)
            g.hasta_pc(VUELTA)
            g.apunta(200, 20)
            if P.fichas(g, 22):
                break
        self.assertTrue(P.fichas(g, 22))
        n = g.mem[P.FLECHAS]
        vueltas(g, 5)
        return n - g.mem[P.FLECHAS]

    def test_la_paloma_gratis(self):
        """Con menos de 500 puntos (50 en la memoria) no quita flechas."""
        self.assertEqual((self.paloma(500), self.paloma(0)), (5, 0))

    def test_los_trucos(self):
        g = P.partida()
        g.pulsa(*P.CARLES)
        vueltas(g, 2)
        g.pulsa()
        P.dispara(g, 20, 150)
        self.assertEqual((g.mem[P.FLECHAS_INF], g.mem[P.FLECHAS]), (0xFF, 30))
        g = P.partida()
        g.pulsa(*P.ROMAN)
        vueltas(g, 2)
        g.pulsa()
        v = g.mem[P.VIDAS]
        self.assertIsNone(self.quieto(g, 300))
        self.assertEqual(g.mem[P.VIDAS_INF], 0xFF)
        print("con ROMAN, vidas de", v, "a", g.mem[P.VIDAS])


if __name__ == "__main__":
    unittest.main()
