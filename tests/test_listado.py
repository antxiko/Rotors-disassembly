"""Lo que el reensamblado no puede cazar. Sin numpy ni PIL ni BIOS: solo la ROM y el listado."""
import collections
import hashlib
import json
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import basic as B  # noqa: E402
import listado as L  # noqa: E402


def lee(*r):
    with open(os.path.join(RAIZ, *r), encoding="utf-8") as f:
        return f.read()


with open(os.path.join(RAIZ, "rotors.rom"), "rb") as _f:
    ROM = _f.read()
ASM, NOTAS = lee("src", "rotors.asm"), lee("src", "rotors.notes")
INS = [(int(m.group(2), 16), ";" in m.group(3)) for m in re.finditer(r"^\t(?!def[bwms])([^;\n]+?)\s*;([0-9a-f]{4})(.*)$", ASM, re.M)]
DATOS = [(int(a, 16), int(b, 16)) for a, b in re.findall(r"^D 0x([0-9A-F]{4}) 0x([0-9A-F]{4})", NOTAS, re.M)]
LS = B.lineas(B.leido())[0]
TEXTO = {n: B.texto(b) for _, n, b in LS}


class Listado(unittest.TestCase):
    def test_la_rom(self):
        self.assertEqual(hashlib.sha1(ROM).hexdigest(), "34544106fbd29b2a72e1e8c2e0f260b79a0b0883")
        self.assertEqual((ROM[0x10] | ROM[0x11] << 8, ROM[0xDF0:0xDF9]), (0x8DF0, b"ASCII-MSX"))

    def test_cuarenta_por_ciento_comentado(self):
        self.assertGreaterEqual(100 * sum(c for _, c in INS), 40 * len(INS))

    def test_las_llamadas_tienen_nombre(self):
        self.assertEqual(re.findall(r"call (?:n?[zc],|p[oe]?,|m,)?L_[0-9A-F]{4}", ASM), [])

    def test_notas_en_su_sitio(self):
        donde, hay = [int(x, 16) for x in re.findall(r"^C 0x([0-9A-F]{4})", NOTAS, re.M)], {a for a, _ in INS}
        self.assertEqual([hex(d) for d in donde if d not in hay], [])
        self.assertEqual([hex(d) for d, n in collections.Counter(donde).items() if n > 1], [])

    def test_ni_un_byte_sin_explicar(self):
        dueno = bytearray(0x4000)
        for k, a, b in json.loads(lee("work", "rotors.trace.json"))["blocks"]:
            if k == "c":
                dueno[a - 0x8000:b - 0x8000] = b"\x01" * (b - a)
        for a, b in DATOS:
            self.assertFalse(any(dueno[a - 0x8000:b - 0x8000]), hex(a))
            dueno[a - 0x8000:b - 0x8000] = b"\x02" * (b - a)
        self.assertEqual(dueno.count(0), 0)

    def test_el_basic_da_los_mismos_bytes(self):
        t = B.programa(lee("src", "rotors.bas"))
        self.assertEqual((len(t), t), (3486, B.leido()[:len(t)]))
        self.assertEqual([n for n in TEXTO if n not in L.notas()[2]], [])

    def test_las_cinco_y_las_doce(self):
        """Cada empujon es una permutacion, y las doce lineas tienen cinco sitios distintos."""
        for a in (0x2243, 0x225C, 0x2275, 0x228E):
            llano = sorted(ROM[a:a + 5])
            for k in range(5):
                self.assertEqual(sorted(ROM[a + 5 * k:a + 5 * k + 5]), llano)
        self.assertEqual([len(set(ROM[0x22A7 + 5 * k:0x22AC + 5 * k])) for k in range(12)], [5] * 12)

    def test_hay_25_de_todo(self):
        self.assertEqual([sum(ROM[0x276D + 8 * k:0x2775 + 8 * k]) for k in range(4)], [25] * 4)

    def test_los_nombres(self):
        self.assertIn("UEMURA", TEXTO[51000])
        self.assertIn("=CHR$(9)THENS=3", TEXTO[990])


if __name__ == "__main__":
    unittest.main()
