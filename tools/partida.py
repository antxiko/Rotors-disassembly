#!/usr/bin/env python3
"""Un piloto. Las frutas se deslizan con las tablas de la ROM, asi que los empujones se buscan en una copia en Python de las reglas; el paseo de
una fruta a otra, esquivando a los bichos, se ensaya paso a paso en copias de la maquina. Todo lo que hace, con las teclas."""
import os
import random
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from maquina import ROM, Maquina  # noqa: E402

LADO = {"derecha": (1, 0), "izquierda": (-1, 0), "abajo": (0, 1), "arriba": (0, -1)}
LINEAS = [tuple(ROM[0x22A7 + 5 * k:0x22AC + 5 * k]) for k in range(12)]
TABLA = {"derecha": 0x2243, "izquierda": 0x225C, "abajo": 0x2275, "arriba": 0x228E}


def mueve(s, lado):
    """Los cinco (sitio de donde sale, sitio a donde va) al empujar la fruta del sitio S, como en 91F0 a 924B; o None."""
    c, f = s % 5, s // 5
    q = c if lado in ("derecha", "izquierda") else f
    if q == (4 if lado in ("derecha", "abajo") else 0):
        return None
    n = q + (1 if lado in ("derecha", "abajo") else 0)
    a = TABLA[lado]
    caso, llano = ROM[a + 5 * n:a + 5 * n + 5], ROM[a:a + 5]
    mas = 5 * f if lado in ("derecha", "izquierda") else c
    return [(x + mas, y + mas) for x, y in zip(caso, llano)]


MUEVE = {(s, t): mueve(s, t) for s in range(25) for t in LADO}


def revisa(f, h, nivel):
    """Las lineas que caen, como en 9268. F, las frutas; H, los sitios hechos. Devuelve (f, h, cuantas han caido, si hay tres calaveras)."""
    f, h, n = list(f), list(h), 0
    cal = ROM[0x22FB + 5 * (nivel & 15):0x2300 + 5 * (nivel & 15)]
    while True:
        cae = False
        for k in range(11, -1, -1):
            q = {f[s] for s in LINEAS[k] if not h[s]}
            if len(q) == 1 and 14 not in q:
                cae, n = True, n + 1
                for s, c in zip(LINEAS[k], cal):
                    h[s] = 1
                    if c:
                        f[s] = 14
        if not cae:
            break
    tres = False
    for li in LINEAS:
        seg = 0
        for s in li:
            seg = seg + 1 if not h[s] and f[s] == 14 else 0
            tres = tres or seg == 3
    return tuple(f), tuple(h), n, tres


def empuja(f, h, s, lado):
    m = MUEVE[s, lado]
    if not m:
        return None
    g = list(f)
    for a, b in m:
        g[b] = f[a]
    return tuple(g)


def valor(f, h):
    """Cuanto falta: los sitios sin hacer, y lo juntas que estan las frutas iguales."""
    v = 30 * (25 - sum(h))
    mejor = 9
    for li in LINEAS:
        q = [f[s] for s in li if not h[s]]
        if q:
            mejor = min(mejor, len(q) - max(q.count(x) for x in set(q)) + (5 if 14 in q else 0))
    return v + 6 * mejor


def busca(f, h, nivel, ancho=250, hondo=14, cabe=None):
    """Una tira de empujones que haga caer alguna linea. CABE dice a que sitios se puede llegar."""
    haz, vistos = [(valor(f, h), 0, f, h, ())], {(f, h)}
    mejor = None
    for n in range(hondo):
        nuevo = []
        for _, _, f0, h0, js in haz:
            for (s, t), m in MUEVE.items():
                if not m or (f0[s] == 14 and not h0[s]) or cabe and not cabe(s, t):
                    continue
                g = empuja(f0, h0, s, t)
                f1, h1, c, tres = revisa(g, h0, nivel)
                if tres or (f1, h1) in vistos:
                    continue
                vistos.add((f1, h1))
                x = valor(f1, h1), random.random(), f1, h1, js + ((s, t),)
                if sum(h1) > sum(h0) and sum(h1) > sum(h) and (mejor is None or x[0] + 8 * len(x[4]) < mejor[0]):
                    mejor = (x[0] + 8 * len(x[4]),) + x[1:]
                nuevo.append(x)
        if mejor and n >= 1:
            break
        nuevo.sort(key=lambda z: z[:2])
        haz = nuevo[:ancho]
    return mejor


class Partida:
    def __init__(self, nivel=1, m=None):
        m = self.m = m or Maquina()
        self.ve, self.fin = None, None
        m.enciende()
        m.espera(10041)
        m.cuadros(60)
        for t, l, l2 in (("espacio", (11000,), 150), ("1", (11010, 11020), 60), ("espacio", (10, 11500), 1)):
            m.pulsa(t)
            m.espera(*l)
            m.pulsa()
            m.cuadros(l2)
        if nivel > 1:
            m.espera(10)
            a = m.donde("L")[1]
            m.pw(a, nivel)
        self.empieza()

    def b(self, a):
        return self.m.mem[a]

    def empieza(self):
        """Hasta que entra a jugar la rutina en codigo maquina."""
        while self.m.hasta(0x8E12, tope=1) is None:
            if self.ve:
                self.ve()
        self.fin = None
        self.mapa = bytes(self.m.mem[0xE300:0xE600])

    def campo(self):
        return tuple(self.m.mem[0xE839:0xE852]), tuple(int(x == 255) for x in self.m.mem[0xE861:0xE87A])

    def yo(self):
        return self.b(0xE806), self.b(0xE807)

    def libre(self, x, y):
        """Cabe ahi, en puntos multiplos de ocho."""
        a = 32 * (y // 8) + x // 8
        return 0 < y < 184 and all(self.mapa[a + k] < 0x40 for k in (0, 1, 32, 33))

    def delante(self, s, lado):
        """Donde hay que ponerse para empujar la fruta S hacia LADO."""
        a = ROM[0x2816 + 2 * s] | ROM[0x2817 + 2 * s] << 8
        x, y = 8 * (a % 32), 8 * (a // 32)
        dx, dy = LADO[lado]
        return x - 16 * dx, y - 16 * dy

    def cabe(self, s, lado):
        """Que haya sitio y que se llegue andando: hay niveles con rincones cerrados."""
        if (self.yo()[0] or 32, self.yo()[1] or 40) not in getattr(self, "_zona", {}) or self._de is not self.mapa:
            x, y = self.yo()
            self._zona, self._de = self.lejos((8 * round((x or 32) / 8), 8 * round((y or 40) / 8))), self.mapa
        return self.delante(s, lado) in self._zona

    def lejos(self, meta):
        d, cola = {meta: 0}, [meta]
        for x, y in cola:
            for dx, dy in LADO.values():
                w = x + 8 * dx, y + 8 * dy
                if w not in d and self.libre(*w):
                    d[w] = d[x, y] + 1
                    cola.append(w)
        return d

    def cuadros(self, n):
        """Devuelve si sigue dentro de la rutina."""
        m = self.m
        for _ in range(n):
            m.cuadros(1)
            if self.ve:
                self.ve()
            if self.b(0xE802):
                self.fin = "cae"
            elif self.b(0xE837):
                self.fin = "hecho"
            if self.fin:
                return

    def paso(self, t):
        """Ocho puntos hacia un lado, o un rato quieto."""
        self.m.pulsa(*((t,) if t else ()))
        a = self.yo()
        for _ in range(24 if t else 12):
            self.cuadros(1)
            if self.fin:
                return
            x, y = self.yo()
            if t and (x, y) != a and x % 8 == 0 and y % 8 == 0:
                return

    def va(self, meta, hondo=6, ancho=10):
        """Un tramo hacia META: el mejor primer paso, ensayado en copias."""
        m, ve = self.m, self.ve
        d = self.lejos(meta)
        self.ve, e0 = None, m.guarda()
        haz = [(0, (), e0, None)]
        for _ in range(hondo):
            nuevo, vistos = [], set()
            for v, js, e, fin in haz:
                if fin:
                    nuevo.append((v, js, e, fin))
                    continue
                for t in list(LADO) + [None]:
                    m.recupera(e)
                    self.fin = None
                    self.paso(t)
                    c = self.yo(), bytes(m.mem[0xE81C:0xE82C]), self.fin
                    if c in vistos:
                        continue
                    vistos.add(c)
                    x, y = self.yo()
                    q = d.get((8 * round(x / 8), 8 * round(y / 8)), 99)
                    v = -9999 if self.fin == "cae" else -q
                    for a in (0xE81C, 0xE824) if self.b(0xE834) else (0xE81C,):
                        z = abs(self.b(a) - x) + abs(self.b(a + 1) - y)
                        v -= max(0, 40 - z) / 6
                    nuevo.append((v - len(js) / 20, js + (t,), m.guarda(), self.fin))
            nuevo.sort(key=lambda z: -z[0])
            haz = nuevo[:ancho]
            if haz[0][0] > -0.5:
                break
        m.recupera(e0)
        self.ve, self.fin = ve, None
        self.paso(haz[0][1][0])
        m.pulsa()

    def boton(self, lado):
        """Mira a la fruta y aprieta."""
        m = self.m
        f0 = self.campo()
        for _ in range(3):
            m.pulsa(lado)
            self.cuadros(14)
            if self.fin:
                break
            m.pulsa(lado, "espacio")
            for _ in range(200):
                self.cuadros(1)
                if self.campo() != f0 or self.fin:
                    break
            m.pulsa()
            if self.campo() != f0 or self.fin:
                break
        for _ in range(900):                                                # mientras se deslizan y caen, el BASIC o la rutina no siguen
            r = m.hasta(0x8E12, 0x8ECC, tope=1)
            if self.ve:
                self.ve()
            if self.b(0xE837):
                self.fin = "hecho"
            if r == 0x8E12 or self.fin:
                break
