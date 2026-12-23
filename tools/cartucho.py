"""Lo que la maquinaria (tools/bancos.py) necesita saber de ESTE disquete, medido en sus bytes.

El disquete no lleva ficheros: el arranque lee sectores sueltos. Los modulos llevan un numero; del 0x02 al 0x10 es el numero de
banco que usa el propio juego (11:580A lee 32 sectores desde el 256 + (n - 2) * 32 y los deja en 0x8000).
"""
DISCO = "homeruncontest.dsk"
SECTOR = 512
# numero -> (primer sector, sectores, org, nombre)
TROZOS = {
    0x00: (0, 1, 0xC000, "sector de arranque"),
    0x01: (13, 3, 0xC100, "cargador"),
    0x11: (16, 30, 0x4000, "programa"),
    0x12: (1, 12, 0x0000, "sectores 1 a 12, restos del formateo"),
    0x13: (1376, 2, 0x0000, "sectores 1376 y 1377, datos de una liga"),
}
for _n in range(0x02, 0x11):
    TROZOS[_n] = (256 + (_n - 2) * 32, 32, 0x8000, "banco %02X" % _n)
BANCOS = sorted(TROZOS)
ORG = {b: TROZOS[b][2] for b in BANCOS}


def nombre(b):
    return "b%02X" % b


# Modulos: nombre -> (desplazamiento en el disquete, bytes, org)
MODULOS = {nombre(b): (TROZOS[b][0] * SECTOR, TROZOS[b][1] * SECTOR, ORG[b]) for b in BANCOS}
ORDEN = [nombre(b) for b in BANCOS]
PROGRAMA = 0x11
CARGADOR = 0x01
SONIDO = (0x02, 0x03)     # los dos bancos que llevan el motor de sonido, uno por estadio

# Tablas de saltos: (modulo, tabla, entradas)
TABLAS = [
    ("b11", 0x5A24, 8),    # b11:5A13, un actor por puesto, antes del golpe
    ("b11", 0x5A5B, 21),   # b11:5A4A, un actor por puesto, con la bola en juego
    ("b02", 0xA36D, 42),   # b02:A36C, las ordenes de las partituras
    ("b03", 0xA36D, 42),
]
DESPACHA = {}
CADENAS = {}


def relleno(d):
    """Los sectores que no estan en ningun trozo: [(sector, sectores, byte)]; falla si alguno no es de un solo byte."""
    dentro = set()
    for s, n, _, _ in TROZOS.values():
        dentro |= set(range(s, s + n))
    out = []
    for s in range(len(d) // SECTOR):
        if s in dentro:
            continue
        c = set(d[s * SECTOR:(s + 1) * SECTOR])
        assert len(c) == 1, "sector %d con datos y sin modulo" % s
        v = c.pop()
        if out and out[-1][0] + out[-1][1] == s and out[-1][2] == v:
            out[-1] = (out[-1][0], out[-1][1] + 1, v)
        else:
            out.append((s, 1, v))
    return out


if __name__ == "__main__":
    import os
    import sys
    if len(sys.argv) == 3 and sys.argv[1] == "org":
        print("%#06x" % ORG[int(sys.argv[2], 16)])
    elif len(sys.argv) == 3 and sys.argv[1] == "nombre":
        print(TROZOS[int(sys.argv[2], 16)][3])
    elif len(sys.argv) == 2 and sys.argv[1] == "parte":
        d = open(DISCO, "rb").read()
        os.makedirs("work", exist_ok=True)
        for b in BANCOS:
            a, n, _ = MODULOS[nombre(b)]
            open("work/%s.bin" % nombre(b), "wb").write(d[a:a + n])
    elif len(sys.argv) == 3 and sys.argv[1] == "junta":
        d = open(DISCO, "rb").read()
        s = bytearray(len(d))
        for a, n, v in relleno(d):
            s[a * SECTOR:(a + n) * SECTOR] = bytes([v]) * (n * SECTOR)
        for b in BANCOS:
            a, n, _ = MODULOS[nombre(b)]
            s[a:a + n] = open("work/%s.out.bin" % nombre(b), "rb").read()
        open(sys.argv[2], "wb").write(s)
