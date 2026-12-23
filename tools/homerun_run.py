#!/usr/bin/env python3
"""El disquete ejecutado: tools/maquina.c compilado y manejado con ctypes. Todo lo que se ve y se oye sale del disquete.

Uso (como modulo):  g = Homerun(); g.hasta(0x44F3); g.foto().save("x.png")
Una direccion de la ventana 0x8000 lleva delante el banco leido: 0x29E66 es b02:9E66.
"""
import ctypes as ct
import os
import subprocess
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402

FUENTE, DLL = os.path.join(AQUI, "maquina.c"), os.path.join(RAIZ, "work", "maquina.dll")
GCC = r"C:\msys64\mingw64\bin\gcc.exe"
# (fila, bit) de la matriz del teclado: el jugador 1 en los cursores, el 2 en las letras
TECLAS = {"espacio": (8, 0), "izquierda": (8, 4), "arriba": (8, 5), "abajo": (8, 6), "derecha": (8, 7), "boton2": (2, 5), "F4": (7, 0), "F5": (7, 1), "ESC": (7, 2), "STOP": (7, 4), "SELECT": (7, 6),
          "2arriba": (5, 4), "2abajo": (5, 7), "2izquierda": (2, 6), "2derecha": (5, 0), "2boton1": (6, 0), "2boton2": (6, 1), "menos": (1, 2)}


class Z(ct.Structure):
    _fields_ = [(n, ct.c_uint16) for n in ("pc", "sp", "ix", "iy")] + [(n, ct.c_uint8) for n in "a f b c d e h l a2 f2 b2 c2 d2 e2 h2 l2 iff im halt r".split()]


class Homerun:
    def __init__(self, fm=False, v9958=False, semilla=None):
        if not os.path.exists(DLL) or os.path.getmtime(DLL) < os.path.getmtime(FUENTE):
            subprocess.check_call([GCC, "-O2", "-shared", "-static", "-o", DLL, FUENTE], env=dict(os.environ, PATH=os.path.dirname(GCC) + os.pathsep + os.environ["PATH"]))
        d = self.d = ct.CDLL(DLL)              # una maquina por proceso
        v = lambda n, t: t.in_dll(d, n)        # noqa: E731
        self.mem = v("ram", ct.c_uint8 * 65536)
        self.vram = v("vram", ct.c_uint8 * 131072)
        self.vr = v("vr", ct.c_uint8 * 64)
        self.pal = v("pal", (ct.c_uint8 * 3) * 16)
        self.teclas = v("teclas", ct.c_uint8 * 16)
        self.z = v("z", Z)
        self._paradas, self._np = v("paradas", ct.c_int * 64), v("n_paradas", ct.c_int)
        self._parado, self._mal = v("parado", ct.c_int), v("desconocida", ct.c_int)
        self._son, self._sont, self._ns = v("sonido", ct.c_uint32 * (1 << 20)), v("sonido_t", ct.c_uint32 * (1 << 20)), v("n_sonido", ct.c_int)
        self._cuadro, self._reloj = v("cuadro", ct.c_int64), v("reloj", ct.c_int64)
        ct.memmove(v("disco", ct.c_uint8 * 737280), F.disco(), 737280)
        self._leidos, self._nl = v("leidos", ct.c_int * 1024), v("n_leidos", ct.c_int)
        d.prepara()
        v("con_fm", ct.c_int).value = int(fm)
        v("con_v9958", ct.c_int).value = int(v9958)
        if semilla is not None:
            self.hasta(0x4030)
            self.mem[0xCD1F] = semilla

    @property
    def cuadro(self):
        return self._cuadro.value

    def w(self, a):
        return self.mem[a] | self.mem[a + 1] << 8

    def corre(self, n=1):
        """n cuadros del MSX."""
        self._np.value = 0
        k = self.d.corre(n)
        self._mira()
        return k

    def _mira(self):
        if self._mal.value >= 0:
            raise RuntimeError("no se lo que es: %X (pc %04X, banco %X, cuadro %d)" % (self._mal.value, self.z.pc, self.mem[0xCD0F], self.cuadro))

    def hasta(self, *dirs, tope=6000):
        """Corre hasta que el programa pase por una de esas direcciones; devuelve cual."""
        for i, a in enumerate(dirs):
            self._paradas[i] = a
        self._np.value = len(dirs)
        self.d.corre(tope)
        self._np.value = 0
        self._mira()
        if self._parado.value <= 0:
            raise RuntimeError("no llega a %s en %d cuadros (pc %04X)" % ([hex(x) for x in dirs], tope, self.z.pc))
        return self._parado.value

    def tecla(self, *que):
        """Esas teclas apretadas, y ninguna mas."""
        for i in range(16):
            self.teclas[i] = 0xFF
        for q in que:
            f, b = TECLAS[q]
            self.teclas[f] &= ~(1 << b) & 0xFF

    def pulsa(self, *que, cuadros=4):
        """Aprieta y suelta."""
        self.tecla(*que)
        self.corre(cuadros)
        self.tecla()
        self.corre(cuadros)

    def colores(self):
        return [tuple(c * 255 // 7 for c in p) for p in self.pal]

    def indices(self, sprites=True):
        b = (ct.c_uint8 * (256 * 212))()
        self.d.pantalla(b, int(sprites))
        return bytes(b)

    def foto(self, sprites=True):
        from PIL import Image
        im = Image.frombytes("P", (256, 212), self.indices(sprites))
        im.putpalette([v for c in self.colores() for v in c])
        return im.convert("RGB")

    def sonidos(self):
        """[(ciclo, chip, registro, valor)] desde la ultima vez."""
        n = self._ns.value
        out = [(self._sont[i], self._son[i] >> 16, self._son[i] >> 8 & 255, self._son[i] & 255) for i in range(n)]
        self._ns.value = 0
        return out

    def guarda(self):
        """La maquina entera, para volver a ella con `repon`."""
        b = (ct.c_uint8 * self.d.estado(None, 0))()
        self.d.estado(b, 0)
        return b

    def repon(self, b):
        self.d.estado(b, 1)

    def leidos(self):
        """[(sector, cuantos)] de las lecturas del disquete, desde el arranque."""
        return [(self._leidos[i] >> 8, self._leidos[i] & 255) for i in range(self._nl.value)]


def hasta_el_titulo(**k):
    """El titulo, ya quieto y esperando el modo."""
    g = Homerun(**k)
    g.hasta(0x44F3)
    g.corre(2)
    return g


def partida(modo=0, bateador=0, lanzador=0, estadio=0, **k):
    """Un duelo desde el titulo, con las teclas de cada pantalla; parado en 0x410E, antes de la vista de cerca."""
    g = hasta_el_titulo(**k)
    for _ in range(modo):
        g.pulsa("abajo")
    g.pulsa("espacio", cuadros=2)
    if modo in (0, 2):
        g.hasta(0x459E)
        g.corre(2)
        g.mem[0xCC0C] = bateador                # el cursor, puesto en el suyo sin bajar uno a uno
        g.pulsa("espacio", cuadros=2)
    if modo in (1, 2):
        g.hasta(0x4662)
        g.corre(2)
        g.mem[0xCC0D] = lanzador
        g.pulsa("espacio" if modo == 1 else "2boton1", cuadros=2)
    g.hasta(0x4714)
    g.corre(2)
    if estadio:
        g.pulsa("derecha")
    g.pulsa("espacio", cuadros=2)
    g.hasta(0x4459, tope=3000)
    g.corre(6)
    g.pulsa("espacio", cuadros=2)
    g.hasta(0x4172, tope=3000)
    return g
