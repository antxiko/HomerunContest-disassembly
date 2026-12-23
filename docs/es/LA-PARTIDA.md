# La partida

[![El título](../imagenes/titulo.gif)](../imagenes/titulo.gif)

Un lanzador contra un bateador, y nada más: no hay corredores, ni entradas, ni defensa. Es béisbol reducido a una pregunta: ¿sale de la valla o no?

| Modo | Qué es | Se gana | Se pierde |
|---|---|---|---|
| **1P BATTER** | bateas contra los 30 lanzadores, uno tras otro | un jonrón y pasas al siguiente | cinco eliminados sin jonrón |
| **1P PITCHER** | lanzas contra los 30 bateadores | tres eliminados y pasas al siguiente | un jonrón |
| **VS PLAY** | dos personas; se eligen los dos jugadores | quien batea, con cinco jonrones | quien lanza gana con diez eliminados |

Si no se toca nada en 768 cuadros (unos 13 segundos) empieza una demostración con jugadores al azar.

![La demostración](../imagenes/demostracion.gif)

## Cómo se cuenta

En el marcador, **B** son los puntos del que batea y **P** los del que lanza. Cada jonrón vale dos y cada eliminado uno: en VS PLAY gana el primero que llega a diez.

- **Todo lo que no es jonrón ni falta es un eliminado**, aunque la bola pegue en la valla.
- **Cuatro bolas valen lo mismo que un jonrón.** Darle al bateador, también.
- Una falta suma un strike, pero no el tercero. **Si era un toque, sí elimina.**
- La O del marcador, la de los eliminados, está siempre vacía: el juego la pinta, pero nunca la suma (`marcador`, b11:4B09).

|   |   |   |
|---|---|---|
| ![Tres strikes](../imagenes/tres_strikes.gif) | ![Base por bolas](../imagenes/base_por_bolas.gif) | ![Golpe al bateador](../imagenes/pelotazo.gif) |

## Los mandos

| | Mando | Jugador 1, teclado | Jugador 2, teclado |
|---|---|---|---|
| direcciones | direcciones | cursores | W, Z, A y S |
| botón 1 | A | la barra o / | SHIFT |

STOP para el juego, menos cuando el lanzador ya ha empezado a moverse.

![Pausa](../imagenes/pausa.gif)

## Lanzar

Con izquierda y derecha el lanzador se mueve por el montículo; el botón 1 lanza. Lo que cuenta es la dirección apretada **en el momento de pulsar el botón**
(`bola_ini`, b11:6ADA):

| | | |
|---|---|---|
| ![Normal](../imagenes/bola_normal.gif) | ![Rápida](../imagenes/bola_rapida.gif) | ![Lenta](../imagenes/bola_lenta.gif) |
| nada: 20 km/h menos que la cifra del lanzador | abajo: 4 menos | arriba: 52 menos |

A eso se le suman de 0 a 7 km/h al azar. Es la cifra que sale en la pantalla.

Con la bola en el aire, **izquierda y derecha la siguen curvando**. Las que no son lentas curvan el doble:

|   |   |
|---|---|
| ![Curva a la izquierda](../imagenes/curva_izquierda.gif) | ![Curva a la derecha](../imagenes/curva_derecha.gif) |

Solo la lenta puede **caer** antes de llegar: es un sorteo de 1 a 16 contra la cifra de caída del lanzador. Si bota, es bola... salvo que el bateador haya movido el bate.

![Una que cae](../imagenes/caida.gif)

|   |   |
|---|---|
| ![Strike](../imagenes/strike.gif) | ![Bola](../imagenes/bola.gif) |

## Batear

Las direcciones mueven al bateador en su cajón. El bate avanza mientras se mantiene el botón 1; si se **suelta a medias**, se queda ahí y es un toque.

![Un toque](../imagenes/toque.gif)

La cuenta del golpe está en `pelota_ini` (b11:6CC8):

- **Fuerza**: a la parte del bate que da (de 0 en los extremos a 120 en el centro) se le suma la media entre 32; eso, por los jonrones del bateador y entre 256, más 192. Un toque sale siempre con 48.
- **Altura**: la decide la parte del bate. Cerca de las manos, la bola sube; en la punta, va rasa.
- **Rumbo**: lo pronto o tarde que se gire. Hay nueve momentos, con un poco de azar dentro de cada uno.

Los jonrones del jugador pesan mucho más que su media.

| Dome | Aozora |
|---|---|
| ![Jonrón en Dome](../imagenes/jonron_dome.gif) | ![Jonrón en Aozora](../imagenes/jonron_aozora.gif) |

|   |   |   |
|---|---|---|
| ![Eliminado](../imagenes/eliminado.gif) | ![Contra la valla](../imagenes/valla.gif) | ![Falta](../imagenes/falta.gif) |

La bola pierde la mitad de la altura en cada bote y rueda hasta pararse. Si llega a la valla por debajo del borde, rebota.

## Los defensores están de adorno

El que lanza puede mover a los nueve, todos a la vez. Pero **no hay código para que cojan la bola** (`corre`, b11:6708): la atraviesan.

![Los defensores](../imagenes/defensores.gif)

## El ordenador

- Batea (`mando_batea`, b11:5CC8) colocándose a la altura de la bola, y aprieta el botón cuando pasa por la zona. Cada cuadro hay una posibilidad entre ocho de que no lo haga.
- Lanza (`mando_lanzador`, b11:5D2A) tras moverse un rato al azar, y la bola tuerce hacia un lado hasta la mitad del camino y luego hacia el otro.

## El resultado

|   |   |
|---|---|
| ![Ganas](../imagenes/pantallas/resultado_gana.png) | ![Pierdes](../imagenes/pantallas/resultado_pierde.png) |

Lo cuenta la presentadora de **Namcot News**. Lo que dice, en [Los textos](LOS-TEXTOS.html).
