#!/usr/bin/env python3
"""Las animaciones, grabadas del juego en marcha (tools/homerun_run.py). Un cuadro de GIF por cada tres del MSX (50 ms).

El mando lo mueve el guion, con las reglas del listado: el bate llega a la bola segun el cuadro en que se aprieta el boton 1, y para cada
final se busca ese cuadro guardando la maquina en el momento en que sale la bola y volviendo a ella.

Uso: escenas.py <carpeta> [nombre ...]
"""
import collections
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import homerun_run as H  # noqa: E402

PASO = 3
SALE, VUELO, ROTULO, JONRON, FALTA, OTRO = 0x6ADA, 0x4241, 0x41D6, 0x42EC, 0x42C0, 0x42BA
SAL = [""]


class Graba:
    def __init__(self, g):
        self.g, self.f = g, []

    def corre(self, n):
        for _ in range(n // PASO):
            self.g.corre(PASO)
            self.f.append(self.g.foto())

    def hasta(self, d, tope=1500):
        """Graba hasta que el programa pase por d."""
        fin = self.g.cuadro + tope
        while self.g.cuadro < fin:
            b = self.g.guarda()
            try:
                self.g.hasta(d, tope=PASO)
                return
            except RuntimeError:
                self.g.repon(b)
                self.corre(PASO)
        raise RuntimeError("no llega a %04X" % d)

    def guarda(self, nombre):
        from PIL import Image
        cols = collections.OrderedDict()
        for x in self.f:
            for _, c in x.getcolors(256):
                cols[c] = 1
        cols = list(cols)[:256]
        pal = Image.new("P", (1, 1))
        pal.putpalette([v for c in cols for v in c] + [0] * (768 - 3 * len(cols)))
        ps, du = [], []
        for x in self.f:
            p = x.quantize(palette=pal, dither=0)
            if ps and p.tobytes() == ps[-1].tobytes():
                du[-1] += 50
            else:
                ps.append(p)
                du.append(50)
        ruta = os.path.join(SAL[0], nombre + ".gif")
        ps[0].save(ruta, save_all=True, append_images=ps[1:], duration=du, loop=0, optimize=False, disposal=1)
        print("%-20s %3d imagenes, %4.1f s, %4d KB" % (nombre, len(ps), len(self.f) * .05, os.path.getsize(ruta) // 1024), flush=True)


def lanza(g, *que, lado=0):
    """El jugador 2 lanza con esa direccion puesta; lado: puntos que se mueve antes. Parado cuando sale la bola."""
    if lado:
        g.tecla("2derecha" if lado > 0 else "2izquierda")
        g.corre(abs(lado))
        g.tecla()
    g.tecla("2boton1", *que)
    g.corre(3)
    g.tecla()


def lanzamiento(nombre, *que, sigue=(), lado=0, estadio=0, lanzador=12, rotulo=None):
    g = H.partida(2, 1, lanzador, estadio)
    g.corre(10)
    r = Graba(g)
    lanza(g, *que, lado=lado)
    r.f.append(g.foto())
    r.hasta(SALE)
    g.tecla(*sigue)
    r.hasta(ROTULO)
    g.tecla()
    if rotulo is not None and g.mem[0xCC04] != rotulo:
        raise RuntimeError("%s: sale %d" % (nombre, g.mem[0xCC04]))
    r.corre(60)
    r.guarda(nombre)
    return g.mem[0x7DD1]


def como(g, t, cuanto=None):
    """Aprieta en el cuadro t de vuelo; que pasa: ('nada', n), JONRON, FALTA u OTRO, y si ha dado en la valla."""
    g.corre(t)
    g.tecla("espacio")
    if cuanto:
        g.corre(cuanto)
        g.tecla()
    if g.hasta(VUELO, ROTULO, tope=400) == ROTULO:
        return "nada", 0
    g.tecla()
    valla, tope = 0, 0
    while True:
        p = g.hasta(JONRON, FALTA, OTRO, 0x7097, tope=3000)
        if p != 0x7097:
            return p, valla
        valla += 1


def golpe(nombre, quiere, estadio=0, bateador=29, lanzador=12, valla=None, v9958=False, cola=90, cuanto=None):
    """Busca un golpe que acabe asi y lo graba desde que se lanza."""
    g = H.partida(2, bateador, lanzador, estadio, v9958=v9958)
    g.corre(10)
    ini = g.guarda()
    for lado in (0, 3, -3):
        g.repon(ini)
        lanza(g, lado=lado)
        g.hasta(SALE, tope=200)
        b = g.guarda()
        for t in range(6, 24):
            g.repon(b)
            p, v = como(g, t, cuanto)
            if p == quiere and (valla is None or bool(v) == valla):
                g.repon(ini)
                r = Graba(g)
                lanza(g, lado=lado)
                r.hasta(SALE)
                g.corre(t)
                r.f.append(g.foto())
                g.tecla("espacio")
                if cuanto:
                    g.corre(cuanto)
                    g.tecla()
                r.hasta(VUELO)
                g.tecla()
                r.hasta(quiere)
                r.corre(cola)
                r.guarda(nombre)
                return lado, t
    raise RuntimeError("%s: no sale" % nombre)


def g_titulo():
    g = H.Homerun(v9958=True)
    g.hasta(0x44D1)
    r = Graba(g)
    r.hasta(0x44F3)
    r.corre(60)
    r.guarda("titulo")



def g_lanzar():
    for n, q in (("bola_normal", ()), ("bola_rapida", ("2abajo",)), ("bola_lenta", ("2arriba",))):
        print(n, lanzamiento(n, *q), "km/h")
    lanzamiento("curva_izquierda", sigue=("2izquierda",), lanzador=15)
    lanzamiento("curva_derecha", sigue=("2derecha",), lanzador=15)


def g_caida():
    """La lenta que cae: el lanzador 18 (la que cae, 14 de 16)."""
    lanzamiento("caida", "2arriba", lanzador=18)


def g_strike():
    lanzamiento("strike", rotulo=0)


def g_bola():
    for lado in range(-6, 9):
        try:
            lanzamiento("bola", sigue=("2derecha",), lado=lado, lanzador=15, rotulo=1)
            return
        except RuntimeError as e:
            print(e)


def cuenta(nombre, pon, *que, **k):
    """El ultimo lanzamiento de la cuenta: strikes o bolas puestos a mano."""
    g = H.partida(2, 1, k.pop("lanzador", 12))
    for a, x in pon.items():
        g.mem[a] = x
    g.hasta(0x4172)
    g.z.pc = 0x4165                             # que el marcador lo pinte
    g.corre(12)
    r = Graba(g)
    lanza(g, *que, lado=k.get("lado", 0))
    r.hasta(SALE)
    g.tecla(*k.get("sigue", ()))
    r.hasta(ROTULO)
    g.tecla()
    r.corre(45)
    r.hasta(ROTULO)                             # y el segundo rotulo
    r.corre(48)
    r.guarda(nombre)
    return g.mem[0xCC04]


def g_tres():
    print(cuenta("tres_strikes", {0xCC07: 2}))


def g_base():
    print(cuenta("base_por_bolas", {0xCC08: 3}, lado=8, sigue=("2derecha",), lanzador=15))


def g_pelotazo():
    """El bateador pegado a la base y la bola hacia el: se busca desde donde lanzar."""
    for lado in range(0, -8, -1):
        for bx in (0, 8, 16):
            g = H.partida(2, 1, 15)
            g.corre(5)
            if bx:
                g.tecla("derecha")
                g.corre(bx)
                g.tecla()
            ini = g.guarda()
            lanza(g, lado=lado)
            g.hasta(SALE, tope=200)
            g.tecla("2izquierda")
            g.hasta(ROTULO, tope=300)
            if g.mem[0xCC04] == 3:
                g.repon(ini)
                r = Graba(g)
                lanza(g, lado=lado)
                r.hasta(SALE)
                g.tecla("2izquierda")
                r.hasta(ROTULO)
                g.tecla()
                r.corre(48)
                r.guarda("pelotazo")
                return
    raise RuntimeError("pelotazo: no sale")


def g_jonron():
    print(golpe("jonron_dome", JONRON, 0, cola=400))
    print(golpe("jonron_aozora", JONRON, 1, cola=400))
    print(golpe("jonron_msx2mas", JONRON, 0, v9958=True, cola=400))


def g_golpes():
    print(golpe("falta", FALTA, cola=0))
    print(golpe("eliminado", OTRO, bateador=18, cola=0, valla=False))
    print(golpe("valla", OTRO, cola=0, valla=True))
    print(golpe("toque", OTRO, bateador=18, cola=0, cuanto=8))


def g_defensores():
    """Los nueve andan a la vez con el mando de quien lanza."""
    g = H.partida(2, 29, 12)
    g.corre(10)
    lanza(g)
    g.hasta(SALE, tope=200)
    g.corre(14)
    g.tecla("espacio")
    g.hasta(VUELO, tope=100)
    g.tecla()
    r = Graba(g)
    g.hasta(0x429B)
    g.tecla("2arriba", "2derecha")
    r.corre(60)
    g.tecla("2abajo", "2izquierda")
    r.corre(60)
    r.guarda("defensores")


def g_demo():
    """La demostracion: bateador, lanzador y estadio al azar, y los dos los lleva el ordenador."""
    g = H.hasta_el_titulo()
    g.hasta(0x4537, tope=1200)
    g.hasta(0x4172, tope=3000)
    g.corre(6)
    r = Graba(g)
    r.corre(900)
    r.guarda("demostracion")


def g_continuar():
    g = H.hasta_el_titulo()
    g.mem[0xCC0E], g.mem[0xCC0F], g.mem[0xCC10] = 1, 28, 7
    g.tecla("STOP")
    g.corre(3)
    g.tecla("STOP", "espacio")
    g.corre(4)
    g.tecla()
    g.hasta(0x4172, tope=4000)
    print("continuar", hex(g.mem[0xCC01]), g.mem[0xCC03], g.mem[0xCC0C], g.mem[0xCC0D])


def g_pausa():
    g = H.partida(2, 1, 12)
    g.corre(20)
    r = Graba(g)
    r.corre(20)
    g.tecla("STOP"), g.corre(4), g.tecla()
    r.corre(60)
    g.tecla("STOP"), g.corre(4), g.tecla()
    r.corre(30)
    r.guarda("pausa")


TODAS = "titulo lanzar caida strike bola tres base pelotazo jonron golpes defensores demo continuar pausa".split()
if __name__ == "__main__":
    SAL[0] = sys.argv[1]
    os.makedirs(SAL[0], exist_ok=True)
    for q in sys.argv[2:] or TODAS:
        try:
            globals()["g_" + q]()
        except RuntimeError as e:
            print("FALLO", q, e, flush=True)
