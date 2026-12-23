# The graphics

Everything comes from reading the disk. The pictures put together from the data are compared with the video memory of the running game.

## The two ballparks

Click to see them at full size: 768 by 576 pixels.

| Dome | Aozora |
|---|---|
| [![Dome](imagenes/campo_dome_mini.png)](imagenes/campo_dome.png) | [![Aozora](imagenes/campo_aozora_mini.png)](imagenes/campo_aozora.png) |

Each park is 96 by 72 tiles of 8 by 8, in nine screens. The top 24 rows use one half of the tile sheet and the other 48 use the other half:

|   |   |
|---|---|
| ![Dome tiles](imagenes/casillas_dome.png) | ![Aozora tiles](imagenes/casillas_aozora.png) |

![Choosing the ballpark](imagenes/pantallas/estadio.png)

|   |   |
|---|---|
| ![Introducing Dome](imagenes/pantallas/presenta_dome.png) | ![Introducing Aozora](imagenes/pantallas/presenta_aozora.png) |

## The batter

Seven poses per side: stance, five of the swing and the hit by pitch. Up to 17 sprites each.

![Right-handed batter](imagenes/bateador_derecho.png)

![Left-handed batter](imagenes/bateador_zurdo.png)

あいどる (Idol) has her own drawing:

![Woman batter](imagenes/bateadora_derecha.png)

## The pitcher

Not a sprite: it is copied from a sheet with 32 by 32 pixels per pose. Sidearm uses the first eight, in order; overarm uses the first three, then 9, 10, 11, 7 and 8 (b11:667E). The last five are not used.

![Right-handed pitcher](imagenes/lanzador_diestro.png)

![Left-handed pitcher](imagenes/lanzador_zurdo.png)

There is one more sheet, which the game does not use: see [Secrets](SECRETS.html).

## The far view

80 slots of 16 by 16. They are the figures of the *Family Stadium* cartridge, with runners and umpires who never appear here:

![Figures](imagenes/figuras.png)

The catcher, the pitched ball, its shadow, the bounce, the five sizes of the batted ball, its shadow and the dust:

![The ball](imagenes/bolas.png)

## The home run sign

"ホームラン", *home run*. Sixteen sprites, shown on screen at double size (`letrero_jonron`, b11:4A42):

![The sign](imagenes/letrero.png)

## Calls and screens

![Calls and letters](imagenes/rotulos.png)

|   |   |
|---|---|
| ![Title tiles](imagenes/casillas_titulo.png) | ![Result tiles](imagenes/casillas_resultado.png) |

|   |   |
|---|---|
| ![Menu tiles](imagenes/casillas_menus.png) | ![Close view tiles](imagenes/casillas_cerca.png) |

![The close view](imagenes/pantallas/cerca_dome.png)
