# The sound

It is the engine of the *Family Stadium* cartridge, moved to 0x9E60 and repeated in full in the banks of both ballparks. It plays on the MSX's PSG, on MSX-MUSIC or on MSX-AUDIO, and picks by itself.
The five tunes belong to this disk: none of them is in the cartridge.

The MP3 files come from running the engine and synthesising what it writes to each chip.

## The tunes

| No. | When it plays | PSG | MSX-MUSIC | MSX-AUDIO |
|---|---|---|---|---|
| 1 | Introducing the ballpark | <audio controls src="audio/sonido_01_psg.mp3"></audio> | <audio controls src="audio/sonido_01_music.mp3"></audio> | <audio controls src="audio/sonido_01_audio.mp3"></audio> |
| 2 | The duel | <audio controls src="audio/sonido_02_psg.mp3"></audio> | <audio controls src="audio/sonido_02_music.mp3"></audio> | <audio controls src="audio/sonido_02_audio.mp3"></audio> |
| 3 | The lists and choosing the ballpark | <audio controls src="audio/sonido_03_psg.mp3"></audio> | <audio controls src="audio/sonido_03_music.mp3"></audio> | <audio controls src="audio/sonido_03_audio.mp3"></audio> |
| 4 | The title and the home runs | <audio controls src="audio/sonido_04_psg.mp3"></audio> | <audio controls src="audio/sonido_04_music.mp3"></audio> | <audio controls src="audio/sonido_04_audio.mp3"></audio> |
| 5 | The result | <audio controls src="audio/sonido_05_psg.mp3"></audio> | <audio controls src="audio/sonido_05_music.mp3"></audio> | <audio controls src="audio/sonido_05_audio.mp3"></audio> |

## The effects

| No. | When it plays | PSG | MSX-MUSIC | MSX-AUDIO |
|---|---|---|---|---|
| 32 | A slow pitch | <audio controls src="audio/sonido_20_psg.mp3"></audio> | <audio controls src="audio/sonido_20_music.mp3"></audio> | <audio controls src="audio/sonido_20_audio.mp3"></audio> |
| 33 | A normal pitch | <audio controls src="audio/sonido_21_psg.mp3"></audio> | <audio controls src="audio/sonido_21_music.mp3"></audio> | <audio controls src="audio/sonido_21_audio.mp3"></audio> |
| 34 | A fast pitch | <audio controls src="audio/sonido_22_psg.mp3"></audio> | <audio controls src="audio/sonido_22_music.mp3"></audio> | <audio controls src="audio/sonido_22_audio.mp3"></audio> |
| 35 | **Nobody asks for it** | <audio controls src="audio/sonido_23_psg.mp3"></audio> | <audio controls src="audio/sonido_23_music.mp3"></audio> | <audio controls src="audio/sonido_23_audio.mp3"></audio> |
| 36 | The ball reaches the catcher | <audio controls src="audio/sonido_24_psg.mp3"></audio> | <audio controls src="audio/sonido_24_music.mp3"></audio> | <audio controls src="audio/sonido_24_audio.mp3"></audio> |
| 37 | The batted ball in flight: its height is the pitch | <audio controls src="audio/sonido_25_psg.mp3"></audio> | <audio controls src="audio/sonido_25_music.mp3"></audio> | <audio controls src="audio/sonido_25_audio.mp3"></audio> |
| 38 | The ball bounces | <audio controls src="audio/sonido_26_psg.mp3"></audio> | <audio controls src="audio/sonido_26_music.mp3"></audio> | <audio controls src="audio/sonido_26_audio.mp3"></audio> |
| 39 | The ball hits the batter | <audio controls src="audio/sonido_27_psg.mp3"></audio> | <audio controls src="audio/sonido_27_music.mp3"></audio> | <audio controls src="audio/sonido_27_audio.mp3"></audio> |
| 40 | **Nobody asks for it** | <audio controls src="audio/sonido_28_psg.mp3"></audio> | <audio controls src="audio/sonido_28_music.mp3"></audio> | <audio controls src="audio/sonido_28_audio.mp3"></audio> |
| 41 | **Nobody asks for it** | <audio controls src="audio/sonido_29_psg.mp3"></audio> | <audio controls src="audio/sonido_29_music.mp3"></audio> | <audio controls src="audio/sonido_29_audio.mp3"></audio> |
| 42 | The ball hits the wall | <audio controls src="audio/sonido_2A_psg.mp3"></audio> | <audio controls src="audio/sonido_2A_music.mp3"></audio> | <audio controls src="audio/sonido_2A_audio.mp3"></audio> |
| 43 | **Nobody asks for it** | <audio controls src="audio/sonido_2B_psg.mp3"></audio> | <audio controls src="audio/sonido_2B_music.mp3"></audio> | <audio controls src="audio/sonido_2B_audio.mp3"></audio> |
| 44 | **Nobody asks for it** | <audio controls src="audio/sonido_2C_psg.mp3"></audio> | <audio controls src="audio/sonido_2C_music.mp3"></audio> | <audio controls src="audio/sonido_2C_audio.mp3"></audio> |
| 45 | **Nobody asks for it** | <audio controls src="audio/sonido_2D_psg.mp3"></audio> | <audio controls src="audio/sonido_2D_music.mp3"></audio> | <audio controls src="audio/sonido_2D_audio.mp3"></audio> |
| 46 | The bat meets the ball | <audio controls src="audio/sonido_2E_psg.mp3"></audio> | <audio controls src="audio/sonido_2E_music.mp3"></audio> | <audio controls src="audio/sonido_2E_audio.mp3"></audio> |
| 47 | **Nobody asks for it** | <audio controls src="audio/sonido_2F_psg.mp3"></audio> | silent | silent |
| 48 | Struck out | <audio controls src="audio/sonido_30_psg.mp3"></audio> | silent | silent |
| 49 | Foul | <audio controls src="audio/sonido_31_psg.mp3"></audio> | silent | silent |

- Sounds 6 to 31 are the same empty slot repeated.
- 47 to 49 only play on the PSG: with an FM chip present they stay silent.
- The height of the batted ball is handed to the engine on every frame (`pelota_silbido2`, b11:6FE8), and that is the note.
