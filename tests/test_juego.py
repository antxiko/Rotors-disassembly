"""El cartucho ejecutado. Hace falta la BIOS de un MSX1 japones (variable MSX_BIOS)."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import partida as J  # noqa: E402


class Juego(unittest.TestCase):
    def test_el_tabulador(self):
        m = J.Maquina()
        m.enciende()
        m.espera(10041)
        m.cuadros(60)
        for t, sitio, n in (("espacio", (11000,), 150), ("1", (11010, 11020), 60), ("tab", (10, 11500), 1)):
            m.pulsa(t)
            m.espera(*sitio)
            m.pulsa()
            m.cuadros(n)
        m.hasta(0x8E12, tope=9000)
        self.assertEqual(m.mem[0xE80A], 3)
        m.pulsa("2")
        m.cuadros(40)
        x = m.mem[0xE806]
        m.pulsa("e")
        m.cuadros(40)
        self.assertGreater(m.mem[0xE806], x)

    def test_los_empujones_hacen_lo_que_dice_la_tabla(self):
        p = J.Partida()
        for _ in range(2):
            f, h = p.campo()
            b = J.busca(f, h, p.b(0xE836), cabe=p.cabe)
            s, t = b[4][0]
            while p.yo() != p.delante(s, t):
                p.va(p.delante(s, t))
                self.assertIsNone(p.fin)
            espera = J.revisa(J.empuja(*p.campo(), s, t), p.campo()[1], p.b(0xE836))[:2]
            p.boton(t)
            self.assertEqual(p.campo(), espera)


if __name__ == "__main__":
    unittest.main()
