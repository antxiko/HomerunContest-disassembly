# El sonido

Es el motor del cartucho *Family Stadium*, recolocado en 0x9E60 y repetido entero en los bancos de los dos estadios. Toca con el PSG del MSX, con MSX-MUSIC o con MSX-AUDIO, y elige solo.
Las cinco músicas son de este disquete: ninguna está en el cartucho.

Los MP3 salen de ejecutar el motor y sintetizar lo que escribe a cada chip.

## Las músicas

| N.º | Cuándo suena | PSG | MSX-MUSIC | MSX-AUDIO |
|---|---|---|---|---|
| 1 | La presentación del estadio | <audio controls src="../audio/sonido_01_psg.mp3"></audio> | <audio controls src="../audio/sonido_01_music.mp3"></audio> | <audio controls src="../audio/sonido_01_audio.mp3"></audio> |
| 2 | El duelo | <audio controls src="../audio/sonido_02_psg.mp3"></audio> | <audio controls src="../audio/sonido_02_music.mp3"></audio> | <audio controls src="../audio/sonido_02_audio.mp3"></audio> |
| 3 | Las listas y elegir estadio | <audio controls src="../audio/sonido_03_psg.mp3"></audio> | <audio controls src="../audio/sonido_03_music.mp3"></audio> | <audio controls src="../audio/sonido_03_audio.mp3"></audio> |
| 4 | El título y los jonrones | <audio controls src="../audio/sonido_04_psg.mp3"></audio> | <audio controls src="../audio/sonido_04_music.mp3"></audio> | <audio controls src="../audio/sonido_04_audio.mp3"></audio> |
| 5 | El resultado | <audio controls src="../audio/sonido_05_psg.mp3"></audio> | <audio controls src="../audio/sonido_05_music.mp3"></audio> | <audio controls src="../audio/sonido_05_audio.mp3"></audio> |

## Los efectos

| N.º | Cuándo suena | PSG | MSX-MUSIC | MSX-AUDIO |
|---|---|---|---|---|
| 32 | Un lanzamiento lento | <audio controls src="../audio/sonido_20_psg.mp3"></audio> | <audio controls src="../audio/sonido_20_music.mp3"></audio> | <audio controls src="../audio/sonido_20_audio.mp3"></audio> |
| 33 | Un lanzamiento normal | <audio controls src="../audio/sonido_21_psg.mp3"></audio> | <audio controls src="../audio/sonido_21_music.mp3"></audio> | <audio controls src="../audio/sonido_21_audio.mp3"></audio> |
| 34 | Un lanzamiento rápido | <audio controls src="../audio/sonido_22_psg.mp3"></audio> | <audio controls src="../audio/sonido_22_music.mp3"></audio> | <audio controls src="../audio/sonido_22_audio.mp3"></audio> |
| 35 | **No lo pide nadie** | <audio controls src="../audio/sonido_23_psg.mp3"></audio> | <audio controls src="../audio/sonido_23_music.mp3"></audio> | <audio controls src="../audio/sonido_23_audio.mp3"></audio> |
| 36 | La bola llega al receptor | <audio controls src="../audio/sonido_24_psg.mp3"></audio> | <audio controls src="../audio/sonido_24_music.mp3"></audio> | <audio controls src="../audio/sonido_24_audio.mp3"></audio> |
| 37 | La bola golpeada, mientras vuela: el tono es su altura | <audio controls src="../audio/sonido_25_psg.mp3"></audio> | <audio controls src="../audio/sonido_25_music.mp3"></audio> | <audio controls src="../audio/sonido_25_audio.mp3"></audio> |
| 38 | La bola bota | <audio controls src="../audio/sonido_26_psg.mp3"></audio> | <audio controls src="../audio/sonido_26_music.mp3"></audio> | <audio controls src="../audio/sonido_26_audio.mp3"></audio> |
| 39 | La bola le da al bateador | <audio controls src="../audio/sonido_27_psg.mp3"></audio> | <audio controls src="../audio/sonido_27_music.mp3"></audio> | <audio controls src="../audio/sonido_27_audio.mp3"></audio> |
| 40 | **No lo pide nadie** | <audio controls src="../audio/sonido_28_psg.mp3"></audio> | <audio controls src="../audio/sonido_28_music.mp3"></audio> | <audio controls src="../audio/sonido_28_audio.mp3"></audio> |
| 41 | **No lo pide nadie** | <audio controls src="../audio/sonido_29_psg.mp3"></audio> | <audio controls src="../audio/sonido_29_music.mp3"></audio> | <audio controls src="../audio/sonido_29_audio.mp3"></audio> |
| 42 | La bola da en la valla | <audio controls src="../audio/sonido_2A_psg.mp3"></audio> | <audio controls src="../audio/sonido_2A_music.mp3"></audio> | <audio controls src="../audio/sonido_2A_audio.mp3"></audio> |
| 43 | **No lo pide nadie** | <audio controls src="../audio/sonido_2B_psg.mp3"></audio> | <audio controls src="../audio/sonido_2B_music.mp3"></audio> | <audio controls src="../audio/sonido_2B_audio.mp3"></audio> |
| 44 | **No lo pide nadie** | <audio controls src="../audio/sonido_2C_psg.mp3"></audio> | <audio controls src="../audio/sonido_2C_music.mp3"></audio> | <audio controls src="../audio/sonido_2C_audio.mp3"></audio> |
| 45 | **No lo pide nadie** | <audio controls src="../audio/sonido_2D_psg.mp3"></audio> | <audio controls src="../audio/sonido_2D_music.mp3"></audio> | <audio controls src="../audio/sonido_2D_audio.mp3"></audio> |
| 46 | El bate da a la bola | <audio controls src="../audio/sonido_2E_psg.mp3"></audio> | <audio controls src="../audio/sonido_2E_music.mp3"></audio> | <audio controls src="../audio/sonido_2E_audio.mp3"></audio> |
| 47 | **No lo pide nadie** | <audio controls src="../audio/sonido_2F_psg.mp3"></audio> | callado | callado |
| 48 | Eliminado por strikes | <audio controls src="../audio/sonido_30_psg.mp3"></audio> | callado | callado |
| 49 | Falta | <audio controls src="../audio/sonido_31_psg.mp3"></audio> | callado | callado |

- Los sonidos 6 a 31 son el mismo hueco repetido.
- El 47 al 49 solo suenan con el PSG: con un chip de FM puesto se quedan callados.
- La altura de la bola golpeada se pasa al motor en cada cuadro (`pelota_silbido2`, b11:6FE8), y es la nota.
