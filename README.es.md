# Family Stadium - Homerun Contest - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Family Stadium Pro Baseball - Homerun Contest** (Namcot, 1989) para MSX2: un disquete de 720 KB sin ficheros.

- **100 %** del disquete explicado: 19.900 bytes de código y 250.436 de datos con nombre; el resto son sectores vacíos.
- **53,0 %** de las instrucciones comentadas, 1.205 rutinas y etiquetas.
- Los 20 módulos vuelven a dar el volcado **byte a byte** (`make verify`).
- Los 60 jugadores, con sus nombres en japonés y su lectura: [LOS JUGADORES](docs/es/LOS-JUGADORES.md). Cómo se calcula un golpe: [LA PARTIDA](docs/es/LA-PARTIDA.md).
- Todas las imágenes y los sonidos salen de leer el disquete o de ejecutarlo en un emulador propio (`make imagenes`, `make gif`, `make musica`).
- Una lanzadora que el juego no enseña nunca, cómo continuar la partida y un fallo al ganar, en [SECRETOS](docs/es/SECRETOS.md).

La web: <https://antxiko.github.io/HomerunContest-disassembly/es/>
(en inglés: <https://antxiko.github.io/HomerunContest-disassembly/>).

## Rehacerlo

El disquete no se distribuye. Pon el tuyo en la raíz como `homeruncontest.dsk` (sha1 `ebcabafe...`) y ejecuta `make`. Los detalles, en [POR DENTRO](docs/es/POR-DENTRO.md).

## Aviso legal

El juego es de Namco (Bandai Namco) y de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación de aquí. Ver [AVISO-LEGAL.md](AVISO-LEGAL.md).
