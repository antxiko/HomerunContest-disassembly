# Por dentro

Un disquete de 720 KB sin ficheros: el directorio está vacío y todo se lee por número de sector.

- Código: 19.900 bytes. Datos: 250.436. Sin explicar: 0. El resto del disquete son sectores enteros de un solo byte.
- 9.817 instrucciones, 5.201 comentadas (53,0 %), 1.205 rutinas y etiquetas.
- Volcado: sha1 `ebcabafe5936317f19b7db957f448a4952a17011`.

## El disquete

| Sectores | Módulo | Lo que lleva |
|---|---|---|
| 0 | b00 | el arranque, en 0xC000 |
| 1 a 12 | b12 | restos del formateo |
| 13 a 15 | b01 | el cargador: la biblioteca de disco, en 0xC100 |
| 16 a 45 | b11 | el programa, en 0x4000 |
| 256 a 735 | b02 a b10 | quince bancos de 16 KB para 0x8000 |
| 1376 y 1377 | b13 | los 36 bateadores para el cartucho |

El arranque lee el cargador, y el cargador, el programa. Desde ahí `lee_banco` (b11:580A) hace de mapper: **el banco N está en el sector 256 + 32 × (N − 2)**, y se lee entero en 0x8000.

| Banco | Lo que lleva |
|---|---|
| 2 y 3 | el campo de Dome y el de Aozora, cada uno con el motor de sonido y las músicas |
| 4 | las pantallas de los menús |
| 5, 8 y 9 | letras, menús, título, resultado y rótulos |
| 6 y 7 | las casillas de los dos campos |
| 10 | el lanzador |
| 11 | la lanzadora, sin usar |
| 12 y 13 | el bateador y la bateadora |
| 14 y 15 | las figuras y el letrero del jonrón |
| 16 | una versión vieja del bateador, sin usar |

El motor de sonido va dos veces: así, con el campo de un estadio puesto, el sonido también lo está y no hay que leer el disco durante el duelo.

## Dos vistas

`bateo` (b11:410E) prepara la vista de cerca y `vuelo` (b11:4241), la de lejos. En la de cerca corren ocho actores (`actores_cerca`, b11:59FD) y en la de lejos, 21 (`actores_lejos`, b11:5A34).
Cada uno tiene una ficha de 32 bytes desde 0x7D00. En la de lejos sobran diez puestos: en el cartucho son los corredores y los jueces, y aquí llaman a un `ret`.

Tras cada actor se manda al VDP una orden de la cola, si está libre (`cola`, b11:5698).

## MSX2 y MSX2+

El juego mira qué VDP hay (`modo_pantalla`, b11:5435). El mismo golpe:

| MSX2 | MSX2+ |
|---|---|
| ![MSX2](../imagenes/jonron_dome.gif) | ![MSX2+](../imagenes/jonron_msx2mas.gif) |

Con un V9958 la cámara sigue a la bola también de lado y se pinta solo la columna que asoma. En un MSX2, cuando la bola cambia de zona se pinta de golpe otra pantalla (`camara_msx2`, b11:504C).

## Las vallas

`valla` (b11:5BDB) no mira el dibujo sino un bit por casilla: 64 bytes por estadio (b11:5C2C). Con eso sabe si lo que hay debajo es campo, y si no, cuánto mide: 8 o 28.

## El `ei` que pone la BIOS

`calla_todo` (b02:ABF7) quita las interrupciones y no las vuelve a poner. Funciona porque termina escribiendo en el PSG con la rutina de la BIOS, que sale con ellas puestas.

## Rehacer el disquete

El repositorio lleva los 20 listados en `src/`. Con el disquete en la raíz como `homeruncontest.dsk`:

```
make verify     # reensambla los 20 módulos y compara el disquete entero
make sanity     # ni un byte sin explicar
make test       # los tests, contra el juego en marcha
make imagenes gif musica web
```

El emulador es `tools/maquina.c`: Z80, V9938 o V9958, las funciones de disco y el registro de lo que va a los chips de sonido.
