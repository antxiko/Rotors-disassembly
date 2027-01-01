#!/usr/bin/env python3
"""Todas las imagenes y los sonidos, de una pasada. Las partidas van con el teclado, con el piloto de partida.py; para
empezar en un nivel que no es el primero se escribe cual en la variable L del programa.
Uso: escenas.py <imagenes> <sonidos> [cuales]"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import numpy as np  # noqa: E402
import partida as J  # noqa: E402
import psg_sintesis as ps  # noqa: E402
import vdp  # noqa: E402
from maquina import ROM, Maquina, imagen  # noqa: E402
from PIL import Image, ImageDraw  # noqa: E402

CAR = sys.argv[1] if len(sys.argv) > 1 else "work/web/img"
SON = sys.argv[2] if len(sys.argv) > 2 else "work/web/audio"
CPU = 3579545.0


def gif(t, nombre, corte=None, escala=1, pausa=0):
    ims, cu = [], []
    for c, ix in t:
        im = imagen(ix)
        im = im.crop(corte) if corte else im
        im = im.resize((im.width * escala, im.height * escala), Image.NEAREST) if escala > 1 else im
        if ims and ims[-1].tobytes() == im.tobytes():
            continue
        ims.append(im)
        cu.append(c)
    cu.append(t[-1][0] + 2)
    ms = [10 * max(2, round(b * 100 / 60) - round(a * 100 / 60)) for a, b in zip(cu, cu[1:])]
    ms[-1] += pausa
    p = os.path.join(CAR, nombre + ".gif")
    ims[0].save(p, save_all=True, append_images=ims[1:], duration=ms, loop=0, optimize=False, disposal=1)
    print("%-16s %4d imagenes %5.1f s %5d KB" % (nombre, len(ims), sum(ms) / 1000, os.path.getsize(p) // 1024), flush=True)


def png(m, nombre, corte=None, escala=2):
    im = imagen(m.indices())
    im = im.crop(corte) if corte else im
    im.convert("RGB").resize((im.width * escala, im.height * escala), Image.NEAREST).save(os.path.join(CAR, nombre + ".png"))


def onda(ev, ini, fin):
    """Los registros del PSG, escritos cada uno en su momento, a sonido."""
    reg, cuadros, k = [0] * 16, [], 0
    reg[7] = 0xBF
    paso = CPU / 240
    for q in range(int((fin - ini) / paso) + 1):
        c = {}
        while k < len(ev) and ev[k][0] < ini + (q + 1) * paso:
            if ev[k][1] < 16:
                c[ev[k][1]] = ev[k][2]
            k += 1
        cuadros.append(sorted(c.items()))
    return ps.sintetiza(cuadros, 240, {7: 0xB8})


def graba(m, nombre, corre):
    m.sonidos()
    a, antes = m.reloj, [(m.reloj, r, m.psg[r]) for r in range(14) if r != 13]      # como estaban los registros
    corre()
    o = onda(antes + m.sonidos(), a, m.reloj)
    ps.a_mp3(o, os.path.join(SON, nombre + ".mp3"))
    print("%-16s %5.1f s  maximo %.2f" % (nombre, len(o) / ps.MUESTREO, float(np.abs(o).max())), flush=True)


class Cinta:
    """Lo que se va viendo, de dos en dos cuadros, para un GIF."""
    def __init__(self, m=None, cada=3):
        self.m, self.t, self.cada = m, [], cada

    def __call__(self):
        if self.m and (not self.t or self.m.cuadro - self.t[-1][0] >= self.cada):
            self.t.append((self.m.cuadro, self.m.indices()))




def portada():
    m = Maquina()
    m.hasta(0xA88B, tope=3000)                                              # la cortinilla
    c = Cinta(m, 2)
    for _ in range(330):
        m.cuadros(1)
        c()
    while not 10000 <= m.linea() <= 10100:
        m.cuadros(1)
    gif(c.t, "logotipo", pausa=500)
    while m.linea() != 10041:
        m.cuadros(1)
    c = Cinta(m, 5)
    for _ in range(60 * 30):
        m.cuadros(1)
        c()
    m.cuadros(5)
    gif(c.t, "portada")
    png(m, "portada")


def juega(p):
    """Un nivel. Devuelve cuantas veces ha caido y cuantos empujones."""
    cae = emp = 0
    while True:
        f, h = p.campo()
        if sum(h) == 25:                                                    # todo limpio: en cuanto lo revise, se acaba
            p.cuadros(600)
            return cae, emp, "hecho"
        b = J.busca(f, h, p.b(0xE836), cabe=p.cabe) or J.busca(f, h, p.b(0xE836), 600, 20, cabe=p.cabe)
        if not b:
            return cae, emp, "sin plan"
        for s, t in b[4]:
            meta, n = p.delante(s, t), 0
            while p.yo() != meta and not p.fin and n < 400:
                p.va(meta)
                n += 1
            if p.fin:
                break
            bien = J.revisa(J.empuja(*p.campo(), s, t), p.campo()[1], p.b(0xE836))[:2]
            p.boton(t)
            emp += 1
            if p.fin or p.campo() != bien:
                break
        if p.fin == "cae":
            cae += 1
            m = p.m
            while m.hasta(0x8E12, tope=1) is None:
                if p.ve:
                    p.ve()
                if m.linea() in (499, 500):
                    return cae, emp, "fin de la partida"
            p.fin = None
        elif p.fin == "hecho":
            return cae, emp, "hecho"


def nivel(n):
    p = J.Partida(n)
    m = p.m
    ini, c = m.cuadro, Cinta(m, 3)
    p.ve = c
    r = juega(p)
    fin = m.cuadro
    for _ in range(300):
        m.cuadros(1)
        c()
    print("nivel", n, r, "segundos %.0f" % ((fin - ini) / 60), flush=True)
    gif(c.t, "nivel_%d" % n)


def seguida():
    """Una partida seguida, hasta donde llegue."""
    p = J.Partida()
    m, ini = p.m, p.m.cuadro
    while True:
        n = p.b(0xE836)
        r = juega(p)
        print("nivel", n, r, "minuto %.1f" % ((m.cuadro - ini) / 3600), flush=True)
        if r[2] != "hecho":
            break
        m.espera(10)
        print("   puntos", 10 * m.valor("S1!"), "vidas", m.valor("A1"), flush=True)
        p.empieza()


def piedras():
    """Las 25 listas de piedras: por donde no se pasa en cada nivel."""
    e, w = 5, Image.new("RGB", (5 * 138 + 8, 5 * 146 + 8), (40, 40, 40))
    d = ImageDraw.Draw(w)
    for n in range(25):
        x0, y0 = 8 + 138 * (n % 5), 8 + 146 * (n // 5)
        d.rectangle((x0, y0, x0 + 129, y0 + 129), fill=rgb(2), outline=rgb(8))
        for s in range(25):
            a = ROM[0x2816 + 2 * s] | ROM[0x2817 + 2 * s] << 8
            x, y = a % 32, a // 32
            d.rectangle((x0 + e * x, y0 + e * y, x0 + e * (x + 2) - 1, y0 + e * (y + 2) - 1), fill=rgb(15), outline=rgb(4))
        a = (ROM[0x234B + 2 * n] | ROM[0x234C + 2 * n] << 8) - 0x8000
        while ROM[a] != 0xFF:
            x, y = 2 * ROM[a], 2 * ROM[a + 1] - 1
            d.rectangle((x0 + e * x, y0 + e * y, x0 + e * (x + 2) - 1, y0 + e * (y + 2) - 1), fill=rgb(8))
            a += 2
        d.text((x0 + 52, y0 + 130), str(n + 1), fill=(255, 255, 255))
    w.save(os.path.join(CAR, "piedras.png"), optimize=True)


def rgb(i):
    return tuple(vdp.PALETA[i])


def muere():
    """Quieto, hasta que llega un bicho."""
    p = J.Partida()
    m = p.m
    while p.yo() == (0, 0):
        m.pulsa("abajo")
        m.cuadros(1)
    m.pulsa()
    c = p.ve = Cinta(m, 3)
    while not p.fin:
        p.cuadros(1)
    f = m.cuadro
    for _ in range(220):
        m.cuadros(1)
        c()
    gif([z for z in c.t if z[0] > f - 240], "muere")


def figuras():
    w = Image.new("RGB", (12 * 40 + 8, 2 * 40 + 8), (70, 70, 70))
    px = w.load()
    for n in range(24):
        for y in range(32):
            for x in range(32):
                v = ROM[0x2900 + 32 * n + y // 2 + 16 * (x // 16)] >> (7 - x // 2 % 8) & 1
                px[8 + 40 * (n % 12) + x, 8 + 40 * (n // 12) + y] = (255, 255, 255) if v else (0, 0, 0)
    w.save(os.path.join(CAR, "figuras.png"))


def sonidos():
    """Las dos versiones de la musica y los dos ruidos, puestos por las rutinas del juego."""
    p = J.Partida()
    m = p.m
    e = m.guarda()
    m.mem[0xF2F0], m.mem[0xF2F1] = 0x18, 0xFE

    def llama(a):
        m.z.pc, m.z.sp = a, 0xF1F0
        m.mem[0xF1F0], m.mem[0xF1F1] = 0xF0, 0xF2
        m.cuadros(1)
    for n, t, v in (("musica", 1, 40), ("musica_2", 2, 40), ("deprisa", 2, 25)):
        m.recupera(e)
        m.mem[0xF2F0], m.mem[0xF2F1] = 0x18, 0xFE
        for r in (8, 9, 10):
            m.psg[r] = 0
        m.mem[0xE82C], m.mem[0xE82D], m.mem[0xE82E] = t, 3, 2 if n == "deprisa" else 3
        llama(0x998D)
        graba(m, n, lambda s=v: m.cuadros(60 * s))
    for n, a in (("empujon", 0x9B48), ("linea", 0x9B27)):
        m.recupera(e)
        m.mem[0xF2F0], m.mem[0xF2F1] = 0x18, 0xFE
        m.mem[0xFD9A] = 0xC9
        for r in (8, 9, 10):
            m.psg[r] = 0
        llama(a)

        def corre():
            """La espera del juego, que es quien hace avanzar el ruido."""
            for _ in range(400):
                m.z.pc, m.z.sp = 0x8ECC, 0xF1F0
                m.mem[0xF1F0], m.mem[0xF1F1] = 0xF0, 0xF2
                m.hasta(0xF2F0, tope=20)
                if not m.mem[0xE8FB]:
                    break
        graba(m, n, corre)


if __name__ == "__main__":
    for d in (CAR, SON):
        os.makedirs(d, exist_ok=True)
    for q in sys.argv[3:] or ["portada", "1", "9", "17", "25", "piedras", "muere", "figuras", "sonidos"]:
        nivel(int(q)) if q.isdigit() else globals()[q]()
