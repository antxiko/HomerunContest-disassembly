# The game

[![The title](imagenes/titulo.gif)](imagenes/titulo.gif)

One pitcher against one batter, and nothing else: no runners, no innings, no fielding. It is baseball cut down to one question: does it clear the wall or not?

| Mode | What it is | You win | You lose |
|---|---|---|---|
| **1P BATTER** | you bat against the 30 pitchers, one after another | one home run takes you to the next | five outs without a home run |
| **1P PITCHER** | you pitch to the 30 batters | three outs take you to the next | one home run |
| **VS PLAY** | two people; both players are picked | the batter wins with five home runs | the pitcher wins with ten outs |

Leave it alone for 768 frames (about 13 seconds) and a demonstration starts with random players.

![The demonstration](imagenes/demostracion.gif)

## How it counts

On the scoreboard, **B** is the batter's points and **P** the pitcher's. A home run is worth two and an out is worth one: in VS PLAY the first to ten wins.

- **Anything that is neither a home run nor a foul is an out**, even if the ball hits the wall.
- **Four balls are worth the same as a home run.** So is hitting the batter.
- A foul adds a strike, but never the third. **If it was a bunt, it does strike you out.**
- The O on the scoreboard, for outs, is always empty: the game draws it but never adds to it (`marcador`, b11:4B09).

|   |   |   |
|---|---|---|
| ![Three strikes](imagenes/tres_strikes.gif) | ![Base on balls](imagenes/base_por_bolas.gif) | ![Hit by pitch](imagenes/pelotazo.gif) |

## Controls

| | Joystick | Player 1, keyboard | Player 2, keyboard |
|---|---|---|---|
| directions | directions | cursor keys | W, Z, A and S |
| button 1 | A | space or / | SHIFT |

STOP pauses the game, except once the pitcher has started moving.

![Pause](imagenes/pausa.gif)

## Pitching

Left and right move the pitcher on the mound; button 1 pitches. What counts is the direction held **when the button is pressed**
(`bola_ini`, b11:6ADA):

| | | |
|---|---|---|
| ![Normal](imagenes/bola_normal.gif) | ![Fast](imagenes/bola_rapida.gif) | ![Slow](imagenes/bola_lenta.gif) |
| nothing: 20 km/h below the pitcher's figure | down: 4 below | up: 52 below |

A random 0 to 7 km/h is added. That is the figure shown on screen.

With the ball in the air, **left and right keep curving it**. Pitches that are not slow curve twice as much:

|   |   |
|---|---|
| ![Curve to the left](imagenes/curva_izquierda.gif) | ![Curve to the right](imagenes/curva_derecha.gif) |

Only the slow one can **drop** before it gets there: a draw from 1 to 16 against the pitcher's drop figure. If it bounces it is a ball... unless the batter has moved the bat.

![One that drops](imagenes/caida.gif)

|   |   |
|---|---|
| ![Strike](imagenes/strike.gif) | ![Ball](imagenes/bola.gif) |

## Batting

The directions move the batter in the box. The bat moves on while button 1 is held; if it is **released halfway**, it stays there and that is a bunt.

![A bunt](imagenes/toque.gif)

The hit is worked out in `pelota_ini` (b11:6CC8):

- **Strength**: take the part of the bat that connects (from 0 at the ends to 120 in the middle) and add the average divided by 32; multiply that by the batter's home runs, divide by 256 and add 192. A bunt always leaves with 48.
- **Height**: decided by the part of the bat. Near the hands the ball goes up; at the tip it stays low.
- **Direction**: how early or late the swing is. There are nine moments, with a little chance inside each.

The player's home runs weigh far more than the average.

| Dome | Aozora |
|---|---|
| ![Home run at Dome](imagenes/jonron_dome.gif) | ![Home run at Aozora](imagenes/jonron_aozora.gif) |

|   |   |   |
|---|---|---|
| ![Out](imagenes/eliminado.gif) | ![Off the wall](imagenes/valla.gif) | ![Foul](imagenes/falta.gif) |

The ball loses half its height on each bounce and rolls until it stops. If it reaches the wall below the top, it comes back off it.

## The fielders are decoration

Whoever is pitching can move the nine of them, all at once. But **there is no code for them to catch the ball** (`corre`, b11:6708): it goes straight through them.

![The fielders](imagenes/defensores.gif)

## The computer

- It bats (`mando_batea`, b11:5CC8) by lining up with the ball, and presses the button as it crosses the zone. On each frame there is one chance in eight that it does not.
- It pitches (`mando_lanzador`, b11:5D2A) after moving about at random for a while, and the ball bends one way for half the trip and then the other.

## The result

|   |   |
|---|---|
| ![You win](imagenes/pantallas/resultado_gana.png) | ![You lose](imagenes/pantallas/resultado_pierde.png) |

It is read out by the presenter of **Namcot News**. What she says is in [The texts](THE-TEXTS.html).
