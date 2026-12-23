"""Los datos de Homerun Contest leidos del disquete: textos, jugadores, pantallas de casillas, dibujos, campos y sprites.
Cada funcion cita la rutina del juego que hace lo mismo; tests/test_formatos.py las coteja con el juego en marcha."""
import os
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import cartucho as C  # noqa: E402

_R = []


def disco():
    if not _R:
        with open(os.path.join(RAIZ, C.DISCO), "rb") as f:
            _R.append(f.read())
    return _R[0]


def by(b, a, n):
    """n bytes de la direccion a del modulo b (tools/cartucho.py)."""
    o, _, org = C.MODULOS[C.nombre(b)]
    return disco()[o + a - org:o + a - org + n]


def w(b, a):
    x = by(b, a, 2)
    return x[0] | x[1] << 8


# ---------------------------------------------------------------- textos
# El juego escribe en kana de un byte (JIS X 0201) y su hoja de letras las dibuja en hiragana
_KATA = "。「」、・をぁぃぅぇぉゃゅょっーあいうえおかきくけこさしすせそたちつてとなにぬねのはひふへほまみむめもやゆよらりるれろわん゛゜"
_ROMA = ". ( ) , . wo a i u e o ya yu yo tsu - a i u e o ka ki ku ke ko sa shi su se so ta chi tsu te to na ni nu ne no ha hi fu he ho ma mi mu me mo ya yu yo ra ri ru re ro wa n".split()
_DAKU = dict(zip("かきくけこさしすせそたちつてとはひふへほ", "がぎぐげござじずぜぞだぢづでどばびぶべぼ"))
_HANDA = dict(zip("はひふへほ", "ぱぴぷぺぽ"))


def kana(bs):
    """El texto como se ve en la pantalla, con el dakuten junto a su letra."""
    o = ""
    for c in bs:
        if 0xA1 <= c <= 0xDF:
            k = _KATA[c - 0xA1]
            if k == "゛" and o and o[-1] in _DAKU:
                o = o[:-1] + _DAKU[o[-1]]
            elif k == "゜" and o and o[-1] in _HANDA:
                o = o[:-1] + _HANDA[o[-1]]
            else:
                o += k
        else:
            o += chr(c) if 32 <= c < 127 else "?"
    return o


_HEP = {}
for _f, _c in (("あいうえお", ""), ("かきくけこ", "k"), ("さしすせそ", "s"), ("たちつてと", "t"), ("なにぬねの", "n"), ("はひふへほ", "h"), ("まみむめも", "m"), ("らりるれろ", "r"), ("がぎぐげご", "g"),
               ("ざじずぜぞ", "z"), ("だぢづでど", "d"), ("ばびぶべぼ", "b"), ("ぱぴぷぺぽ", "p"), ("ぁぃぅぇぉ", "")):
    for _k, _v in zip(_f, "aiueo"):
        _HEP[_k] = _c + _v
_HEP.update({"し": "shi", "ち": "chi", "つ": "tsu", "ふ": "fu", "じ": "ji", "ぢ": "ji", "づ": "zu", "や": "ya", "ゆ": "yu", "よ": "yo", "わ": "wa", "を": "o", "ん": "n", "ゃ": "ya", "ゅ": "yu", "ょ": "yo"})


def romaji(t):
    """La lectura en letras latinas (Hepburn, sin alargar las vocales que no lleva escritas)."""
    o, i, doble = "", 0, False
    while i < len(t):
        k = t[i]
        if k == "っ":
            doble, i = True, i + 1
            continue
        if k == "ー":
            o += o[-1:] if o[-1:] in "aiueo" else "-"
            i += 1
            continue
        s = _HEP.get(k, k)
        if i + 1 < len(t) and t[i + 1] in "ゃゅょ" and s.endswith("i"):
            v = _HEP[t[i + 1]]
            s = s[:-1] + (v[1:] if s in ("shi", "chi", "ji") else v)
            i += 1
        o += (s[0] if doble and s else "") + s
        doble, i = False, i + 1
    return o.strip().capitalize()


# ---------------------------------------------------------------- jugadores
P = 0x11            # el modulo del programa


def equipo(n):
    """(b11:4BDE) Las dos letras del equipo n."""
    return by(P, 0x7671 + 2 * n, 2).decode("ascii").strip()


def bateadores():
    """(b11:4C2F) Los 30 de la lista."""
    o = []
    for i in range(30):
        r = by(P, 0x71F1 + 16 * i, 16)
        o.append(dict(n=i, nombre=kana(r[:5]).strip(), equipo=equipo(r[5]), color=r[5], lado="ambos" if r[6] & 2 else "zurdo" if r[6] & 1 else "derecho", uniforme=r[6] >> 2 & 1,
                      jonrones=r[7], media=r[10] | r[11] << 8, bytes=r))
    return o


def lanzadores():
    """(b11:4CDE) Los 30 de la lista."""
    o = []
    for i in range(30):
        r = by(P, 0x73F1 + 16 * i, 16)
        o.append(dict(n=i, nombre=kana(r[:5]).strip(), equipo=equipo(r[5]), color=r[5], zurdo=r[6] & 1, lado=r[6] >> 1 & 1, kmh=r[7], derecha=r[9], izquierda=r[10], caida=r[11],
                      efectividad=r[12] | r[13] << 8, bytes=r))
    return o


def plantilla_h():
    """Los 36 bateadores de los sectores 1376 y 1377, en el formato del cartucho Family Stadium: dos por equipo."""
    d = by(0x13, 0x10, 36 * 16)
    o = []
    for i in range(36):
        r = d[16 * i:16 * i + 16]
        o.append(dict(nombre=kana(r[:5]).strip(), color=r[5], media=r[7] | r[8] << 8, jonrones=r[9], velocidad=r[10], bytes=r))
    return o


def paleta(a, b=P):
    """32 bytes de paleta: [(r, g, b)] de 0 a 7."""
    d = by(b, a, 32)
    return [(d[2 * i] >> 4 & 7, d[2 * i + 1] & 7, d[2 * i] & 7) for i in range(16)]


def colores(e):
    """(b11:5589) Los dos colores del uniforme."""
    d = by(P, 0x75F1 + 4 * e, 4)
    return [(d[2 * i] >> 4 & 7, d[2 * i + 1] & 7, d[2 * i] & 7) for i in range(2)]


def paleta_partido(batea, lanza):
    """(b11:5589) La del partido, con los uniformes de los dos."""
    p = paleta(0x76B1)
    p[11:13] = colores(batea)
    p[13:15] = colores(lanza)
    return p


# ---------------------------------------------------------------- la VRAM, y las ordenes que la montan
class Lienzo:
    """La VRAM en SCREEN 5: 1024 lineas de 128 bytes."""

    def __init__(self):
        self.v = bytearray(131072)

    def sube(self, b, a, dst, pags):
        """(b11:5968 y b11:5970)"""
        self.v[dst:dst + 256 * pags] = by(b, a, 256 * pags)

    def punto(self, x, y):
        c = self.v[(y & 1023) * 128 + (x >> 1)]
        return c & 15 if x & 1 else c >> 4

    def pon(self, x, y, c):
        i = (y & 1023) * 128 + (x >> 1)
        self.v[i] = (self.v[i] & 0xF0 | c) if x & 1 else (self.v[i] & 15 | c << 4)

    def orden(self, d):
        """Una orden del VDP de 15 bytes (b11:5665): HMMV, HMMM, LMMM y LMMV."""
        sx, sy, dx, dy, nx, ny = (d[2 * i] | d[2 * i + 1] << 8 for i in range(6))
        clr, cmd = d[12], d[14]
        nx, k, op = nx or 256, cmd >> 4, cmd & 15
        for j in range(ny):
            for i in range(nx):
                if dx + i > 255:
                    break
                if k == 12:
                    c = clr & 15 if (dx + i) & 1 else clr >> 4
                elif k == 8:
                    c = clr & 15
                else:
                    c = self.punto(sx + i & 255, sy + j)
                if op & 8 and not c:
                    continue
                if op & 7 == 3:
                    c ^= self.punto(dx + i, dy + j)
                self.pon(dx + i, dy + j, c)

    def casilla(self, c, x, y, hoja=0xD0, pag_o=1, pag_d=2, op=0xD0):
        """(b11:495C) La casilla c, de 8x8, en (x, y)."""
        self.orden(bytes([(c & 31) * 8, 0, (c >> 5) * 8 + hoja, pag_o, x, 0, y, pag_d, 8, 0, 8, 0, 0, 0, op]))

    def letra(self, c, x, y, **k):
        """(b11:4950)"""
        self.casilla(c - 0x60 if c >= 0x60 else c - 0x20, x, y, **k)

    def indices(self, y0, alto, x0=0, ancho=256):
        o = bytearray()
        for y in range(y0, y0 + alto):
            f = self.v[(y & 1023) * 128:(y & 1023) * 128 + 128]
            li = bytearray()
            for c in f:
                li += bytes((c >> 4, c & 15))
            o += li[x0:x0 + ancho]
        return bytes(o)


def titulo(v=None):
    """(b11:5869, 588F, 589C y 58B6) Los dibujos del titulo y los menus."""
    v = v or Lienzo()
    v.sube(5, 0x8000, 0x8000, 0x1C)
    v.sube(5, 0xA000, 0x9C00, 0x14)
    v.sube(8, 0x8000, 0xB000, 0x20)
    v.sube(9, 0x8000, 0xD000, 0x28)
    return v


def partido(estadio=0, bateador=(0, 0), lanzador=0, v=None):
    """(b11:5876, 58C3, 5909, 592A y 594E) Los del partido. bateador: uniforme y si es zurdo."""
    v = v or titulo()
    v.sube(6 + estadio, 0x8000, 0x4000, 0x40)
    for k in range(8):
        v.sube(0x0E, 0xA000, 0x800 * k, 4)
    for k in range(7):
        v.sube(0x0C + bateador[0], (0xA000 if bateador[1] else 0x8000) + 0x400 * k, 0x400 + 0x800 * k, 4)
    v.sube(0x0A, 0xA000 if lanzador else 0x8000, 0x9C00, 0x20)
    v.sube(0x0E, 0x8000, 0xBC00, 0x14)
    v.sube(0x0F, 0x8000, 0x3800, 2)
    return v


def pantalla(a, filas=24, hoja=0x38, banco=4, v=None, pag=2):
    """(b11:4827) Una pantalla de casillas de 32 por fila."""
    v = v or titulo()
    for i, c in enumerate(by(banco, a, 32 * filas)):
        v.casilla(c, i % 32 * 8, i // 32 * 8, hoja=hoja, pag_d=pag)
    return v


# ---------------------------------------------------------------- el campo
def casilla_mapa(estadio, fila, col):
    """(b11:4FB1) La casilla de una fila (0 a 71) y columna (0 a 95) del campo."""
    return by(2 + estadio, 0x8000 + 0x900 * (fila // 24) + 0x300 * (col // 32) + 32 * (fila % 24) + col % 32, 1)[0]


def campo(estadio, filas=(0, 72), cols=(0, 96)):
    """(b11:4F82) (ancho, alto, indices) del campo: de la fila 24 en adelante, el segundo juego de casillas."""
    h = by(6 + estadio, 0x8000, 0x4000)
    an = (cols[1] - cols[0]) * 8
    al = (filas[1] - filas[0]) * 8
    o = bytearray(an * al)
    for f in range(*filas):
        for c in range(*cols):
            t = casilla_mapa(estadio, f, c)
            y0 = (t >> 5) * 8 + (0x40 if f >= 24 else 0)
            for j in range(8):
                p = h[(y0 + j) * 128 + (t & 31) * 4:][:4]
                i = ((f - filas[0]) * 8 + j) * an + (c - cols[0]) * 8
                for k, x in enumerate(p):
                    o[i + 2 * k], o[i + 2 * k + 1] = x >> 4, x & 15
    return an, al, bytes(o)


def valla(estadio, fila, col):
    """(b11:5BDB) La altura de esa casilla: 0 el campo, 8 o 0x1C la valla y la grada."""
    t = casilla_mapa(estadio, fila, col)
    b = by(P, 0x5C2C + 64 * estadio + (32 if fila >= 24 else 0) + (t >> 3), 1)[0]
    if not b >> (7 - (t & 7)) & 1:
        return 0
    return 0x1C if fila < (0x2A if estadio else 0x27) else 8


# ---------------------------------------------------------------- figuras y sprites
def trozo(b, a):
    """Un sprite de 16x16: 256 ceros y unos."""
    d = by(b, a, 32)
    return [d[(x >> 3) * 16 + y] >> (7 - (x & 7)) & 1 for y in range(16) for x in range(16)]


def monta(trozos, x0=-24, y0=-64, an=56, al=88):
    """[(y, x, 256 bits, color)] en su sitio, como los junta el VDP: un color con el bit 0x40 se suma al de delante."""
    o = [0] * (an * al)
    i = 0
    while i < len(trozos):
        g = [trozos[i]]
        while i + 1 < len(trozos) and trozos[i + 1][3] & 0x40:
            i += 1
            g.append(trozos[i])
        i += 1
        cap = {}
        for y, x, m, c in g:
            for k in range(256):
                if m[k]:
                    q = (y - y0 + k // 16, x - x0 + k % 16)
                    cap[q] = cap.get(q, 0) | c & 15
        for (y, x), c in cap.items():
            if 0 <= y < al and 0 <= x < an and not o[y * an + x]:
                o[y * an + x] = c
    return an, al, o


def _s(b):
    return b - 256 if b > 127 else b


def lista(a):
    """(b11:524E) Una lista de sprites del programa: [(y, x, patron, color)]."""
    n = by(P, a, 1)[0]
    d = by(P, a + 1, 4 * n)
    return [(_s(d[4 * i]), _s(d[4 * i + 1]), d[4 * i + 2], d[4 * i + 3]) for i in range(n)]


def bateador(postura, uniforme=0, banco=None):
    """(b11:5FC0) La postura 0 a 31 del bateador: 0 a 7 derecho, 8 a 15 zurdo, 16 a 31 con el otro uniforme."""
    base = (0xA000 if postura & 8 else 0x8000) + 0x400 * (postura & 7)
    b = banco or 0x0C + uniforme
    return monta([(y, x, trozo(b, base + (p - 0x80 & 0xFC) * 8), c) for y, x, p, c in lista(w(P, 0x5FC0 + 2 * postura))])


def parejas_zurda(k):
    """De la postura k de la bateadora: [(y, x, pieza de la diestra, su espejo entre las de la zurda, color)]; las vacias no cuentan."""
    zs = [trozo(0x0D, 0xA000 + 0x400 * k + 32 * s) for s in range(32)]
    o = []
    for y, x, p, c in lista(w(P, 0x5FC0 + 2 * (16 + k))):
        t = trozo(0x0D, 0x8000 + 0x400 * k + (p - 0x80 & 0xFC) * 8)
        m = [t[j * 16 + 15 - i] for j in range(16) for i in range(16)]
        if any(t):
            o.append((y, x, p - 0x80 >> 2, zs.index(m) if m in zs else None, c))
    return o


def bateadora_zurda(k):
    """La postura k de la zurda. El juego no la monta (su lista esta vacia): cada pieza es el espejo de una de la diestra, y va donde ella,
    tambien en espejo."""
    return monta([(y, -16 - x, trozo(0x0D, 0xA000 + 0x400 * k + 32 * z), c) for y, x, _, z, c in parejas_zurda(k)], x0=-32)


def figura(n):
    """(b11:59AA) Una de las 80 figuras de la vista de lejos: dos sprites que se suman."""
    a = 0x8000 + 64 * n
    return trozo(0x0E, a), trozo(0x0E, a + 32)


def cerca(patron):
    """Un sprite del receptor o de la bola."""
    return trozo(0x0E, 0xA000 + 8 * (patron & 0xFC))


def letrero():
    """(b11:4A83) El letrero del jonron: dieciseis sprites en dos filas de 128 puntos."""
    return monta([(y // 2, (x + 120) // 2, trozo(0x0F, 0x8000 + 8 * p), c) for y, x, p, c in lista(0x4A83)], 0, 0, 128, 32)


def lanzador(n, zurdo=0, banco=0x0A):
    """(b11:65F1) La postura n del lanzador: 32 por 32 puntos."""
    b = (0xA000 if zurdo else 0x8000) + (n >> 3) * 0x1000
    o = bytearray()
    for y in range(32):
        for c in by(banco, b + y * 128 + (n & 7) * 16, 16):
            o += bytes((c >> 4, c & 15))
    return 32, 32, bytes(o)
