"""tools/formatos.py contra el juego en marcha: lo que se dibuja desde los datos es lo que el juego deja en la VRAM."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import homerun_run as H  # noqa: E402


class LosDibujos(unittest.TestCase):
    def test_el_arranque_lee_lo_que_dice_el_listado(self):
        g = H.hasta_el_titulo()
        self.assertEqual(g.leidos()[0], (13, 3))
        self.assertEqual([s for s, n in g.leidos()[1:31]], list(range(16, 46)))
        for s, n in g.leidos()[31:]:
            self.assertEqual((n, (s - 256) % 32), (32, 0))

    def test_el_titulo(self):
        g = H.hasta_el_titulo()
        v = F.titulo()
        self.assertEqual(bytes(g.vram[0x8000:0xF800]), bytes(v.v[0x8000:0xF800]))
        F.pantalla(0x8000, hoja=0x60, v=v, pag=2)
        F.pantalla(0x8300, hoja=0x60, v=v, pag=3)
        self.assertEqual(bytes(g.vram[0x10000:0x16000]), bytes(v.v[0x10000:0x16000]))
        d = [i for i in range(0x18000, 0x1E000) if g.vram[i] != v.v[i]]          # la marca del modo elegido
        self.assertTrue(all(0x68 <= (i - 0x18000) // 128 < 0x70 for i in d), len(d))
        self.assertEqual([tuple(x) for x in g.pal], F.paleta(0x76D1))

    def _duelo(self, bat, lan, est):
        g = H.partida(2, bat, lan, est)
        b, la = F.bateadores()[bat], F.lanzadores()[lan]
        self.assertEqual(bytes(g.mem[0xCC14:0xCC24]), b["bytes"])
        self.assertEqual(bytes(g.mem[0xCC24:0xCC34]), la["bytes"])
        p = F.partido(est, (b["uniforme"], b["lado"] == "zurdo"), la["zurdo"])
        # todo, menos los huecos donde el juego compone al lanzador (b11:65F1) y guarda el fondo de los rotulos (b11:47B9 y 47C8)
        d = [(i // 128, i % 128 * 2) for i in range(0xF800) if g.vram[i] != p.v[i]]
        self.assertEqual([q for q in d if not (344 <= q[0] < 376 and q[1] >= 0x90 or 448 <= q[0] < 464 and q[1] >= 0xA0)], [])
        self.assertEqual([tuple(x) for x in g.pal], F.paleta_partido(b["color"], la["color"]))

    def test_dome(self):
        self._duelo(1, 0, 0)

    def test_aozora_con_la_bateadora_y_una_zurda(self):
        self._duelo(28, 28, 1)

    def test_el_campo_entero(self):
        """La presentacion pinta la pantalla de arriba, en el centro: 32 por 32 casillas."""
        for est in (0, 1):
            g = H.hasta_el_titulo()
            g.pulsa("espacio", cuadros=2)
            g.hasta(0x459E), g.corre(2), g.pulsa("espacio", cuadros=2)
            g.hasta(0x4714), g.corre(2)
            if est:
                g.pulsa("derecha")
            g.pulsa("espacio", cuadros=2)
            g.hasta(0x4459, tope=3000)
            an, _al, c = F.campo(est)
            mal = 0
            for f in range(2, 26):
                for col in range(32, 64):
                    for j in range(8):
                        o = (3 * 256 + ((f * 8 - 16) & 255) + j) * 128 + (col & 31) * 4
                        q = [z for w in bytes(g.vram[o:o + 4]) for z in (w >> 4, w & 15)]
                        i = (f * 8 + j) * an + col * 8
                        mal += q != list(c[i:i + 8])
            self.assertEqual(mal, 0)


class LasReglas(unittest.TestCase):
    def _final(self, modo, pon):
        g = H.partida(modo)
        g.corre(5)
        for a, x in pon.items():
            g.mem[a] = x
        g.z.pc = 0x41C9
        g.hasta(0x410E, 0x4779, tope=3000)
        return g.mem[0xCC02] if g.z.pc == 0x4779 else None

    def test_cuando_acaba_un_duelo(self):
        self.assertIsNone(self._final(0, {0xCC0B: 4}))
        self.assertEqual(self._final(0, {0xCC0B: 5}), 0xFF)
        self.assertEqual(self._final(0, {0xCC0A: 1}), 0)
        self.assertEqual(self._final(0, {0xCC0A: 1, 0xCC0D: 29}), 0x1E)
        self.assertEqual(self._final(1, {0xCC0A: 1}), 0xFF)
        self.assertEqual(self._final(1, {0xCC0B: 3}), 0)
        self.assertIsNone(self._final(2, {0xCC0A: 4, 0xCC0B: 9}))

    def test_continuar_con_stop(self):
        g = H.hasta_el_titulo()
        g.mem[0xCC0E], g.mem[0xCC0F], g.mem[0xCC10] = 1, 28, 7
        g.tecla("STOP")
        g.corre(3)
        g.tecla("STOP", "espacio")
        g.corre(4)
        g.tecla()
        g.hasta(0x4172, tope=4000)
        self.assertEqual((g.mem[0xCC03], g.mem[0xCC0C], g.mem[0xCC0D]), (1, 28, 7))


if __name__ == "__main__":
    unittest.main()
