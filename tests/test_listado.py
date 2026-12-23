"""Lo que se afirma del disquete, comprobado contra sus bytes y su listado."""
import hashlib
import os
import re
import subprocess
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import cartucho as C  # noqa: E402
import formatos as F  # noqa: E402

SHA = "60a21626181fc6e68fcf5000110566e968bb2948537b9b2e8cd39b4291ef4f61"
P = 0x11
_D = {}


def ins(b):
    """{direccion: instruccion} del listado del modulo b."""
    if b not in _D:
        out = {}
        with open(os.path.join(RAIZ, "src", "homeruncontest_b%02X.asm" % b), encoding="utf-8") as f:
            for ln in f:
                g = re.match(r"^\t(\S.*?)\s*;([0-9a-f]{4})", ln)
                if g and not g.group(1).startswith("def"):
                    out[int(g.group(2), 16)] = re.sub(r"\s+", " ", g.group(1)).strip()
        _D[b] = out
    return _D[b]


def antes(rutina, patron):
    """Los valores que se ponen con `patron` justo antes de cada llamada a la rutina."""
    out, v = [], None
    for _a, t in sorted(ins(P).items()):
        g = re.match(patron, t)
        if g:
            v = int(g[1], 16)
        elif re.match(r"(call|jp) (\w+,)?%s$" % rutina, t):
            out.append(v)
            v = None
        elif t.startswith("add a,"):
            v = None if v is None else -1
    return out


class Disquete(unittest.TestCase):
    def test_el_disquete_y_el_reensamblado(self):
        self.assertEqual(hashlib.sha256(F.disco()).hexdigest(), SHA)
        with open(os.path.join(RAIZ, "work", "reensamblado.dsk"), "rb") as f:
            self.assertEqual(hashlib.sha256(f.read()).hexdigest(), SHA)

    def test_lo_demas_son_sectores_de_un_solo_byte(self):
        self.assertEqual(sum(n for _, n, _ in C.relleno(F.disco())) + sum(x[1] for x in C.TROZOS.values()), 1440)

    def test_ni_un_byte_sin_explicar(self):
        r = subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "presupuesto.py")], capture_output=True, text=True)
        self.assertIn("TOTAL sin explicar: 0 bytes", r.stdout)

    def test_ninguna_rutina_floja_y_cada_modulo_al_45(self):
        for b in (0, 1, 2, 3, P):
            r = subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "densidad.py"),
                                os.path.join(RAIZ, "src", "homeruncontest_b%02X.asm" % b)], capture_output=True, text=True)
            self.assertIn("---- 0 rutinas por debajo del 10 %", r.stdout, b)
            self.assertGreaterEqual(float(re.search(r"([\d.]+) %\s*$", r.stdout.strip()).group(1)), 45.0, b)


class LoQueDiceLaWeb(unittest.TestCase):
    def test_los_sonidos_que_nadie_pide(self):
        from paginas_web import EFECTOS, MUSICAS
        piden = {x for x in antes("suena", r"ld a,0?([0-9a-f]+)h$") if x is not None} | set(F.by(P, 0x6B85, 4))
        self.assertEqual(sorted(set(MUSICAS) | {k for k, v in EFECTOS.items() if v}), sorted(piden))

    def test_los_bancos_que_nadie_lee(self):
        """Los numeros de banco que se cargan en A, con lo que se les suma: estadio (2 y 6), uniforme (0x0C) y los fijos."""
        fijos = {x for x in antes("lee_banco", r"ld a,0?([0-9a-f]+)h$") if x is not None and x >= 0}
        i = ins(P)
        self.assertEqual([i[a] for a in (0x5882, 0x479B, 0x58D5)], ["add a,006h", "add a,002h", "add a,00ch"])
        leidos = fijos | {2, 3, 6, 7, 0x0C, 0x0D}
        self.assertEqual(set(range(2, 0x11)) - leidos, {0x0B, 0x10})

    def test_ganar_a_los_30_dice_derrota(self):
        i = ins(P)
        self.assertEqual([i[a] for a in (0x4380, 0x4E4C, 0x4E4F, 0x4E50, 0x4E52, 0x4E86)], ["cp 01eh", "ld a,(0cc02h)", "or a", "jr z,textos_gana", "ld de,04ea7h", "cp 01eh"])
        self.assertEqual((F.kana(F.by(P, 0x4EA2, 4)), F.kana(F.by(P, 0x4EA7, 4))), ("の かち", "の まけ"))

    def test_el_uniforme_del_lanzador_no_cuenta(self):
        self.assertEqual([ins(P)[a] for a in (0x5915, 0x591D, 0x5920)], ["ld a,00ah", "ld a,(0cc2ah)", "and 001h"])

    def test_los_jugadores(self):
        b, la = F.bateadores(), F.lanzadores()
        self.assertEqual([F.romaji(x["nombre"]) for x in (b[0], b[28], b[29])], ["Ru", "Aidoru", "Takapii"])
        self.assertEqual((b[29]["media"], b[29]["jonrones"], la[29]["nombre"], la[29]["kmh"]), (382, 60, "KON2", 190))
        self.assertEqual((la[28]["nombre"], la[28]["equipo"], b[28]["equipo"], b[28]["uniforme"]), ("ひめ", "HZ", "HZ", 1))
        self.assertFalse([x for x in b if x["lado"] == "ambos"])
        self.assertEqual([sum(x["uniforme"] for x in b)], [1])

    def test_el_regalo_son_dos_por_equipo(self):
        self.assertEqual(F.by(0x13, 0, 16), b"FSDATA-H" + b"\xc9" * 8)
        self.assertEqual([x["color"] for x in F.plantilla_h()], [n for n in range(18) for _ in (0, 1)])

    def test_las_posturas_vacias_de_la_zurda(self):
        self.assertEqual({F.w(P, 0x5FC0 + 2 * k) for k in range(24, 32)}, {0x6531})
        for k in range(7):                      # y cada pieza suya es una de la diestra en espejo
            self.assertNotIn(None, [z for _, _, _, z, _ in F.parejas_zurda(k)], k)

    def test_los_eliminados_del_marcador_nadie_los_suma(self):
        usan = [a for a, t in ins(P).items() if "0cc09h" in t]
        self.assertEqual([ins(P)[a] for a in sorted(usan)], ["ld (0cc09h),a", "ld a,(0cc09h)"])

    def test_codigo_que_nadie_llama(self):
        t = "\n".join(x for b in (1, P) for x in ins(b).values())
        for n in ("c_lee_vram", "c_suelta", "c_para"):
            self.assertNotRegex(t, r"(call|jp|jr|djnz) (\w+,)?%s$" % n)


if __name__ == "__main__":
    unittest.main()
