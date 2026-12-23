; ==========================================================================
; Family Stadium Pro Baseball - Homerun Contest - Namcot (1989) - MSX2 - disquete - 11: programa
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ======================================================================
; CODIGO 0x4000..0x43da  (986 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== ARRANQUE =====
; ----------------------------------------------------------------------
inicio:		; Borra la RAM, prepara el disco, el VDP y el sonido, y sube los dibujos que siempre estan en la VRAM
	di			;4000
	ld sp,0d000h		;4001   ; la pila, debajo de la cola del VDP
	ld hl,0cc00h		;4004   ; de CC00 a CFFF a cero
	ld de,0cc01h		;4007   ; 0xCC01 modo: 0 batear, 1 lanzar, 2 dos jugadores, 3 demostracion
	ld bc,003ffh		;400a
	ld (hl),000h		;400d
	ldir		;400f
	ld hl,0d000h		;4011   ; y de D000 a D7FF, la cola
	ld de,0d001h		;4014
	ld bc,007ffh		;4017
	ld (hl),000h		;401a
	ldir		;401c
	ld hl,0c3f1h		;401e   ; `pop af` y `jp`: quien llamo a H.KEYI no sigue con la interrupcion de la BIOS
	ld (0fd9ah),hl		;4021   ; 0xFD9A H.KEYI
	ld hl,05167h		;4024   ; a 5167
	ld (0fd9ch),hl		;4027
	call 0c100h		;402a   ; b01 c_prepara: Todo listo
	call modo_pantalla		;402d   ; modo_pantalla: SCREEN 5 de 212 lineas
	call prepara_sonido		;4030   ; prepara_sonido: El motor busca los chips
	call sube_letras		;4033   ; sube_letras: Las letras y los rotulos, que se quedan
	call sube_rotulos		;4036   ; sube_rotulos: Los rotulos de la jugada
	call sube_cerca		;4039   ; sube_cerca: Receptor y bola, repetidos en los ocho juegos de patrones
	xor a			;403c
	ld (0cc02h),a		;403d   ; ultima partida: ganada
	ld (0cc0eh),a		;4040   ; sin partida que continuar: estadio 0,
	ld (0cc0fh),a		;4043   ; bateador 0
	ld (0cc10h),a		;4046   ; y lanzador 0
	cpl			;4049
	ld (0cc11h),a		;404a   ; 0xFF: aun no hay ningun campo en la VRAM
	ld (0cc12h),a		;404d   ; ni bateador
a_empezar:		; Vuelve al titulo
	xor a			;4050
	ld (0cc01h),a		;4051   ; 0xCC01 modo: 0 batear, 1 lanzar, 2 dos jugadores, 3 demostracion
	ld (0cc03h),a		;4054   ; 0xCC03 estadio: 0 Dome, 1 Aozora
	ld (0cc0ch),a		;4057   ; 0xCC0C bateador: cual (0 a 29)
	ld (0cc0dh),a		;405a   ; 0xCC0D lanzador: cual (0 a 29)
	cpl			;405d
	ld (0cc13h),a		;405e   ; ni lanzador
	call menus		;4061   ; titulo y menus
	ld a,(0cc01h)		;4064   ; 0xCC01 modo: 0 batear, 1 lanzar, 2 dos jugadores, 3 demostracion
	cp 080h		;4067   ; bit 7: se ha elegido con STOP pulsada
	jr nc,continua		;4069   ; continua: Con STOP
	cp 003h		;406b   ; 3: demostracion
	jr z,empieza_demo		;406d   ; empieza_demo: Bateador, lanzador y estadio al azar
	cp 001h		;406f   ; 1: se lanza, y el que batea es el primero de la lista
	jr z,empieza_lanzando		;4071   ; empieza_lanzando: Prepara al lanzador elegido
	push af			;4073
	call carga_bateador		;4074   ; carga_bateador: Los 16 bytes del bateador CC0C
	call sube_bateador		;4077   ; sube_bateador: Las siete posturas del bateador, por su uniforme y su lado
	pop af			;407a
	or a			;407b   ; modo 0: se batea, y lanza el primero
	jr z,empieza_campo		;407c   ; empieza_campo: Sube las casillas del estadio y los rotulos
empieza_lanzando:		; Prepara al lanzador elegido
	call carga_lanzador		;407e   ; carga_lanzador: Los del lanzador CC0D
	call sube_lanzador		;4081   ; sube_lanzador: Las posturas del lanzador, diestro o zurdo
	jr empieza_campo		;4084   ; empieza_campo: Sube las casillas del estadio y los rotulos
empieza_demo:		; Bateador, lanzador y estadio al azar
	call azar		;4086   ; azar: Numero al azar
	and 01fh		;4089
	cp 01eh		;408b   ; hasta que salga uno de los 30
	jr nc,empieza_demo		;408d   ; empieza_demo: Bateador, lanzador y estadio al azar
	ld (0cc0ch),a		;408f   ; 0xCC0C bateador: cual (0 a 29)
	call carga_bateador		;4092   ; carga_bateador: Los 16 bytes del bateador CC0C
	call sube_bateador		;4095   ; sube_bateador: Las siete posturas del bateador, por su uniforme y su lado
empieza_demo2:		; El lanzador, solo entre los 16 primeros
	call azar		;4098   ; azar: Numero al azar
	and 00fh		;409b
	cp 01eh		;409d   ; siempre vale: ya viene entre 0 y 15
	jr nc,empieza_demo2		;409f   ; empieza_demo2: El lanzador, solo entre los 16 primeros
	ld (0cc0dh),a		;40a1   ; 0xCC0D lanzador: cual (0 a 29)
	call carga_lanzador		;40a4   ; carga_lanzador: Los del lanzador CC0D
	call sube_lanzador		;40a7   ; sube_lanzador: Las posturas del lanzador, diestro o zurdo
	call azar		;40aa   ; azar: Numero al azar
	and 001h		;40ad
	ld (0cc03h),a		;40af   ; un estadio de los dos
empieza_campo:		; Sube las casillas del estadio y los rotulos
	call sube_campo		;40b2   ; sube_campo: Las casillas del estadio, si no son las que hay
	call sube_lejos		;40b5   ; sube_lejos: Figuras de la vista de lejos y, del banco 0x0F, el letrero del jonron
	jr duelo		;40b8   ; duelo: Sube a la VRAM a quien toque
continua:		; Con STOP: sigue donde se perdio, con el estadio, el bateador y el lanzador de entonces
	and 003h		;40ba   ; quita el bit 7
	ld (0cc01h),a		;40bc   ; 0xCC01 modo: 0 batear, 1 lanzar, 2 dos jugadores, 3 demostracion
	ld a,(0cc0eh)		;40bf   ; 0xCC0E para continuar: estadio
	ld (0cc03h),a		;40c2   ; 0xCC03 estadio: 0 Dome, 1 Aozora
	ld a,(0cc0fh)		;40c5   ; 0xCC0F para continuar: bateador
	ld (0cc0ch),a		;40c8   ; 0xCC0C bateador: cual (0 a 29)
	ld a,(0cc10h)		;40cb   ; 0xCC10 para continuar: lanzador
	ld (0cc0dh),a		;40ce   ; 0xCC0D lanzador: cual (0 a 29)
	call carga_bateador		;40d1   ; carga_bateador: Los 16 bytes del bateador CC0C
	call sube_bateador		;40d4   ; sube_bateador: Las siete posturas del bateador, por su uniforme y su lado
	call sube_lanzador		;40d7   ; sube_lanzador: Las posturas del lanzador, diestro o zurdo
	call sube_lejos		;40da   ; sube_lejos: Figuras de la vista de lejos y, del banco 0x0F, el letrero del jonron
	jr empieza_campo		;40dd   ; vuelve a subir campo y rotulos

; ----------------------------------------------------------------------
; ===== UN DUELO =====
; ----------------------------------------------------------------------
duelo:		; Sube a la VRAM a quien toque: en el modo 0 cambia el lanzador, en el 1 el bateador
	ld a,(0cc01h)		;40df   ; 0xCC01 modo: 0 batear, 1 lanzar, 2 dos jugadores, 3 demostracion
	cp 002h		;40e2
	jr nc,duelo_presenta		;40e4   ; duelo_presenta: El campo entero con su musica, y todas las cuentas a cero
	cp 001h		;40e6
	jr z,duelo_bateador		;40e8   ; duelo_bateador: Otro bateador
	call carga_lanzador		;40ea   ; carga_lanzador: Los del lanzador CC0D
	call sube_lanzador		;40ed   ; sube_lanzador: Las posturas del lanzador, diestro o zurdo
	jr duelo_presenta		;40f0   ; duelo_presenta: El campo entero con su musica, y todas las cuentas a cero
duelo_bateador:		; Otro bateador
	call carga_bateador		;40f2   ; carga_bateador: Los 16 bytes del bateador CC0C
	call sube_bateador		;40f5   ; sube_bateador: Las siete posturas del bateador, por su uniforme y su lado
duelo_presenta:		; El campo entero con su musica, y todas las cuentas a cero
	call presenta		;40f8   ; presenta: Ensena el campo entero con la musica 1 hasta que se pulse o pasen 640
	xor a			;40fb
	ld (0cc05h),a		;40fc   ; aun no suena la musica del duelo
	ld (0cc07h),a		;40ff   ; strikes
	ld (0cc08h),a		;4102   ; bolas
	ld (0cc09h),a		;4105   ; eliminados: nadie los suma, se cuentan en CC0B
	ld (0cc0ah),a		;4108   ; jonrones
	ld (0cc0bh),a		;410b   ; lo que se apunta el lanzador
bateo:		; Prepara la vista de cerca: rotulos, barrera y el fondo del estadio
	call espera_cuadro		;410e   ; espera_cuadro: Espera la interrupcion siguiente
	call apaga		;4111   ; apaga: Pantalla apagada y el color 7 en negro
	call lineas212		;4114   ; lineas212: R#9
	call borra_sprites		;4117   ; borra_sprites: Vacia las dos tablas de sprites
	call fondo_bateo		;411a   ; fondo_bateo: El fondo de la vista de cerca
	call campo_cerca		;411d   ; campo_cerca: La parte del campo desde la que empieza la vista de lejos
	ld hl,00400h		;4120   ; lo que se ve: Y = 4
	ld (0cd24h),hl		;4123   ; 0xCD24 lo que se ve: Y
	ld hl,00000h		;4126   ; X = 0
	ld (0cd26h),hl		;4129   ; 0xCD26 lo que se ve: X
	xor a			;412c
	ld (0cd19h),a		;412d   ; el bateador, sin mover
	ld a,(0cc05h)		;4130   ; ¿ya suena?
	or a			;4133
	jr nz,bateo_actores		;4134   ; bateo_actores: Borra las 24 fichas y la cola
	cpl			;4136
	ld (0cc05h),a		;4137   ; que no vuelva a empezar en cada lanzamiento
	call calla		;413a   ; calla: Para todo
	ld a,002h		;413d   ; musica 2: la del duelo
	call suena		;413f   ; suena: A = sonido
bateo_actores:		; Borra las 24 fichas y la cola
	call espera_cuadro		;4142   ; espera_cuadro: Espera la interrupcion siguiente
	call espera_cuadro		;4145   ; espera_cuadro: Espera la interrupcion siguiente
	call espera_cuadro		;4148   ; tres cuadros, para que el VDP acabe
	call colores_partido		;414b   ; colores_partido: La paleta del partido, con los colores de los dos equipos
	call enciende		;414e   ; enciende: Pantalla encendida
	ld hl,07d00h		;4151   ; 0x7D00 bateador o bola golpeada: marcas
	ld de,07d01h		;4154   ; 24 fichas de 32 bytes
	ld bc,002ffh		;4157
	ld (hl),000h		;415a
	ldir		;415c
	xor a			;415e
	ld (0cd1ch),a		;415f   ; 0xCD1C la primera orden de la cola
	ld (0cd1dh),a		;4162   ; 0xCD1D ordenes del VDP en cola
lanzamiento:		; Marcador, los dos nombres, y espera el lanzamiento
	call marcador		;4165   ; marcador: B, jonrones por dos
	call fichas		;4168   ; fichas: Los datos de los dos a cada lado
	xor a			;416b
	ld (0cc00h),a		;416c   ; ni golpe ni final
	ld (0cc04h),a		;416f   ; resultado: strike, mientras no se diga otra cosa
bateo_cuadro:		; Un cuadro: sprites y actores
	call espera_cuadro		;4172   ; espera_cuadro: Espera la interrupcion siguiente
	call sprites_cerca		;4175   ; sprites_cerca: Escribe la tabla de sprites de las ocho fichas
	call actores_cerca		;4178   ; actores_cerca: Llama a la rutina de cada una de las ocho fichas de 7D00
bateo_vacia:		; Vacia la cola del VDP
	call cola		;417b   ; cola: Si el VDP esta libre, manda la primera orden de la cola
	jr c,bateo_vacia		;417e   ; bateo_vacia: Vacia la cola del VDP
	call pausa		;4180   ; STOP, o el boton si es la demostracion
	ld a,(0cc00h)		;4183   ; 0xCC00 marcas: bit 7, ha dado a la bola; bit 6, se acabo la jugada
	and 0c0h		;4186   ; bit 7, ha dado a la bola; bit 6, se acabo la jugada
	jr z,bateo_cuadro		;4188   ; bateo_cuadro: Un cuadro
	jp m,vuelo		;418a   ; ha dado: a la vista de lejos
	call rotulo		;418d   ; el rotulo del resultado
	ld a,(0cc04h)		;4190   ; 0xCC04 como acaba el lanzamiento: 0 strike, 1 bola, 2 base por bolas, 3 pelotazo, 4 tres strikes, 5 pausa
	cp 003h		;4193   ; 3: le ha dado al bateador
	jr z,bateo_regala		;4195   ; bateo_regala: Base por bolas o pelotazo
	cp 001h		;4197   ; 1: bola
	jr z,bateo_bola		;4199   ; bateo_bola: Cuatro bolas valen lo que un jonron
	ld hl,0cc07h		;419b   ; strikes
	inc (hl)			;419e
	ld a,(hl)			;419f
	cp 003h		;41a0
	jp c,lanzamiento		;41a2   ; tres: eliminado
	ld a,004h		;41a5   ; el rotulo de los tres strikes
	ld (0cc04h),a		;41a7   ; 0xCC04 como acaba el lanzamiento: 0 strike, 1 bola, 2 base por bolas, 3 pelotazo, 4 tres strikes, 5 pausa
	call rotulo		;41aa   ; rotulo: Ensena el resultado 48 cuadros y lo borra
	ld hl,0cc0bh		;41ad   ; y uno mas para el lanzador
	inc (hl)			;41b0
	jr bateo_acaba		;41b1   ; bateo_acaba: ¿Se ha terminado el duelo? Si no, cuentas a cero y otra vez
bateo_bola:		; Cuatro bolas valen lo que un jonron
	ld hl,0cc08h		;41b3   ; 0xCC08 bolas
	inc (hl)			;41b6
	ld a,(hl)			;41b7
	cp 004h		;41b8
	jp c,lanzamiento		;41ba   ; lanzamiento: Marcador, los dos nombres, y espera el lanzamiento
	ld a,002h		;41bd   ; 2: base por bolas
	ld (0cc04h),a		;41bf   ; 0xCC04 como acaba el lanzamiento: 0 strike, 1 bola, 2 base por bolas, 3 pelotazo, 4 tres strikes, 5 pausa
	call rotulo		;41c2   ; rotulo: Ensena el resultado 48 cuadros y lo borra
bateo_regala:		; Base por bolas o pelotazo: cuenta como un jonron
	ld hl,0cc0ah		;41c5   ; 0xCC0A jonrones
	inc (hl)			;41c8
bateo_acaba:		; ¿Se ha terminado el duelo? Si no, cuentas a cero y otra vez
	call fin_duelo		;41c9   ; fin_duelo: Modo 0
	xor a			;41cc
	ld (0cc07h),a		;41cd   ; 0xCC07 strikes
	ld (0cc08h),a		;41d0   ; 0xCC08 bolas
	jp bateo		;41d3   ; bateo: Prepara la vista de cerca
rotulo:		; Ensena el resultado 48 cuadros y lo borra
	call pinta_rotulo		;41d6   ; pinta_rotulo: El de CC04
	ld a,(0cc04h)		;41d9   ; 0xCC04 como acaba el lanzamiento: 0 strike, 1 bola, 2 base por bolas, 3 pelotazo, 4 tres strikes, 5 pausa
	cp 002h		;41dc
	call c,pinta_kmh		;41de   ; strike o bola: tambien los km/h
	ld a,(0cc04h)		;41e1   ; 0xCC04 como acaba el lanzamiento: 0 strike, 1 bola, 2 base por bolas, 3 pelotazo, 4 tres strikes, 5 pausa
	cp 004h		;41e4   ; 4: tres strikes
	ld a,030h		;41e6   ; su sonido
	call z,suena		;41e8   ; suena: A = sonido
	ld b,030h		;41eb   ; 0x30 cuadros
rotulo_espera:		; Los 48 cuadros
	call espera_cuadro		;41ed   ; espera_cuadro: Espera la interrupcion siguiente
	djnz rotulo_espera		;41f0   ; rotulo_espera: Los 48 cuadros
	call borra_rotulo		;41f2   ; borra_rotulo: Repone el fondo que habia debajo
	jp borra_kmh		;41f5   ; borra los km/h

; ----------------------------------------------------------------------
; ===== PAUSA =====
; ----------------------------------------------------------------------
pausa:		; STOP para el juego hasta la siguiente vez que se pulse
	ld a,(0cc01h)		;41f8   ; 0xCC01 modo: 0 batear, 1 lanzar, 2 dos jugadores, 3 demostracion
	cp 003h		;41fb
	jr z,pausa_demo		;41fd   ; pausa_demo: En la demostracion, el boton 1 vuelve al titulo
	ld a,(07d81h)		;41ff   ; la postura del lanzador: si ya esta lanzando, no se puede
	or a			;4202
	ret nz			;4203
	ld hl,(0cd12h)		;4204   ; 0xCD12 fila 7 del teclado: ahora y antes
	ld a,l			;4207   ; ¿recien pulsada?
	cp h			;4208
	ret z			;4209
	and 010h		;420a
	ret z			;420c
	ld a,005h		;420d   ; el rotulo 5: pausa
	ld (0cc04h),a		;420f   ; 0xCC04 como acaba el lanzamiento: 0 strike, 1 bola, 2 base por bolas, 3 pelotazo, 4 tres strikes, 5 pausa
	call pinta_rotulo		;4212   ; pinta_rotulo: El de CC04
	call para_sonido		;4215   ; calla la musica
pausa_espera:		; Hasta que se vuelva a pulsar
	call espera_cuadro		;4218   ; espera_cuadro: Espera la interrupcion siguiente
	ld hl,(0cd12h)		;421b   ; 0xCD12 fila 7 del teclado: ahora y antes
	ld a,l			;421e
	cp h			;421f
	jr z,pausa_espera		;4220   ; pausa_espera: Hasta que se vuelva a pulsar
	and 010h		;4222
	jr z,pausa_espera		;4224   ; pausa_espera: Hasta que se vuelva a pulsar
	call borra_rotulo		;4226   ; borra el rotulo
	call sigue_sonido		;4229   ; y la musica sigue
	xor a			;422c
	ld (0cc04h),a		;422d   ; 0xCC04 como acaba el lanzamiento: 0 strike, 1 bola, 2 base por bolas, 3 pelotazo, 4 tres strikes, 5 pausa
	ret			;4230
pausa_demo:		; En la demostracion, el boton 1 vuelve al titulo
	call mandos		;4231   ; mandos: L = lo que pulsa cualquiera de los dos
	ld a,l			;4234
	cp h			;4235
	ret z			;4236
	and 010h		;4237
	ret z			;4239
	pop hl			;423a   ; tira la vuelta
	call calla		;423b   ; calla: Para todo
	jp a_empezar		;423e   ; a_empezar: Vuelve al titulo

; ----------------------------------------------------------------------
; ===== LA BOLA EN EL CAMPO =====
; ----------------------------------------------------------------------
vuelo:		; Cambia a la vista de lejos y sigue a la bola
	call espera_cuadro		;4241   ; espera_cuadro: Espera la interrupcion siguiente
	call apaga		;4244   ; apaga: Pantalla apagada y el color 7 en negro
	call borra_sprites		;4247   ; borra_sprites: Vacia las dos tablas de sprites
	ld a,007h		;424a   ; patrones de sprites de esta vista
	ld (0cd19h),a		;424c   ; 0xCD19 juego de patrones de sprites (R#6)
	call campo_lejos		;424f   ; campo_lejos: Tres columnas mas a cada lado
	ld hl,04800h		;4252   ; camara: Y = 0x48
	ld (0cd20h),hl		;4255   ; 0xCD20 camara: Y, fraccion
	ld (0cd24h),hl		;4258   ; 0xCD24 lo que se ve: Y
	ld hl,inicio		;425b   ; X = 0x40
	ld (0cd22h),hl		;425e   ; 0xCD22 camara: X, fraccion
	ld (0cd26h),hl		;4261   ; 0xCD26 lo que se ve: X
	ld hl,00000h		;4264   ; parada
	ld (0cd28h),hl		;4267   ; 0xCD28 camara: velocidad en Y
	ld (0cd2ah),hl		;426a   ; 0xCD2A camara: velocidad en X
	ld (0cd2ch),hl		;426d   ; 0xCD2C camara: ultimo sentido en Y
	ld a,025h		;4270   ; sonido 0x25: el golpe
	call suena		;4272   ; suena: A = sonido
	call espera_cuadro		;4275   ; espera_cuadro: Espera la interrupcion siguiente
	call espera_cuadro		;4278   ; espera_cuadro: Espera la interrupcion siguiente
	call enciende		;427b   ; enciende: Pantalla encendida
	ld hl,07d00h		;427e   ; 0x7D00 bateador o bola golpeada: marcas
	ld de,07d01h		;4281   ; 0x7D01 bateador o bola golpeada: postura o figura
	ld bc,002ffh		;4284
	ld (hl),000h		;4287
	ldir		;4289
	xor a			;428b
	ld (0cd1ch),a		;428c   ; 0xCD1C la primera orden de la cola
	ld (0cd1dh),a		;428f   ; 0xCD1D ordenes del VDP en cola
	ld a,080h		;4292   ; golpe dado, jugada en marcha
	ld (0cc00h),a		;4294   ; 0xCC00 marcas: bit 7, ha dado a la bola; bit 6, se acabo la jugada
	xor a			;4297   ; de momento, eliminado
	ld (0cc04h),a		;4298   ; 0xCC04 como acaba el golpe: 0 eliminado, 1 falta, 2 jonron
vuelo_cuadro:		; Cuadro, camara, sprites y actores hasta que la bola se pare
	call espera_vaciando		;429b   ; espera_vaciando: Lo mismo, y mientras vacia la cola del VDP
	call camara		;429e   ; camara: Mueve la camara y pinta la fila y la columna que asoman
	call sprites_lejos		;42a1   ; sprites_lejos: Las 21 fichas, a cuatro puntos por unidad y descontando la camara
	call actores_lejos		;42a4   ; actores_lejos: Lo mismo con las 21 de la vista de lejos
	ld a,(0cc00h)		;42a7   ; 0xCC00 marcas: bit 7, ha dado a la bola; bit 6, se acabo la jugada
	and 040h		;42aa
	jr z,vuelo_cuadro		;42ac   ; vuelo_cuadro: Cuadro, camara, sprites y actores hasta que la bola se pare
	ld a,(0cc04h)		;42ae   ; 0xCC04 como acaba el golpe: 0 eliminado, 1 falta, 2 jonron
	cp 002h		;42b1   ; 2: jonron
	jp z,jonron		;42b3   ; jonron: El letrero del jonron, hecho con sprites grandes
	cp 001h		;42b6   ; 1: falta
	jr z,vuelo_falta		;42b8   ; vuelo_falta: Una falta es un strike, pero no el tercero, salvo si era un toque
	ld hl,0cc0bh		;42ba   ; ni jonron ni falta: uno para el lanzador
	inc (hl)			;42bd
	jr vuelo_acaba		;42be   ; vuelo_acaba: ¿Se ha terminado el duelo?
vuelo_falta:		; Una falta es un strike, pero no el tercero, salvo si era un toque
	ld hl,0cc07h		;42c0   ; 0xCC07 strikes
	ld a,(0cc22h)		;42c3   ; en que postura solto el boton
	cp 002h		;42c6
	jr nc,vuelo_toque		;42c8   ; solo queria tocar la bola
	ld a,(hl)			;42ca
	cp 002h		;42cb   ; con dos strikes no pasa nada
	jp nc,bateo		;42cd   ; bateo: Prepara la vista de cerca
	inc (hl)			;42d0
	jp bateo		;42d1   ; bateo: Prepara la vista de cerca
vuelo_toque:		; Falta tocando: el tercer strike si elimina
	inc (hl)			;42d4
	ld a,(hl)			;42d5
	cp 003h		;42d6
	jp c,bateo		;42d8   ; bateo: Prepara la vista de cerca
	ld hl,0cc0bh		;42db   ; 0xCC0B eliminados
	inc (hl)			;42de
vuelo_acaba:		; ¿Se ha terminado el duelo?
	call fin_duelo		;42df   ; fin_duelo: Modo 0
	xor a			;42e2
	ld (0cc07h),a		;42e3   ; 0xCC07 strikes
	ld (0cc08h),a		;42e6   ; 0xCC08 bolas
	jp bateo		;42e9   ; bateo: Prepara la vista de cerca
jonron:		; El letrero del jonron, hecho con sprites grandes
	call calla		;42ec   ; calla: Para todo
	call borra_sprites		;42ef   ; borra_sprites: Vacia las dos tablas de sprites
	ld hl,07d00h		;42f2   ; 0x7D00 bateador o bola golpeada: marcas
	ld de,07d01h		;42f5   ; 0x7D01 bateador o bola golpeada: postura o figura
	ld bc,002ffh		;42f8
	ld (hl),000h		;42fb
	ldir		;42fd
	ld a,007h		;42ff
	ld (0cd19h),a		;4301   ; 0xCD19 juego de patrones de sprites (R#6)
	call letrero_jonron		;4304   ; letrero_jonron: Sprites al doble de tamano y el letrero en la ficha 0
	ld hl,0ffc0h		;4307   ; la camara sube hacia la grada
	ld (0cd28h),hl		;430a   ; 0xCD28 camara: velocidad en Y
	ld hl,00000h		;430d
	ld (0cd2ah),hl		;4310   ; 0xCD2A camara: velocidad en X
	ld a,004h		;4313   ; musica 4
	call suena		;4315   ; suena: A = sonido
	ld b,0c0h		;4318   ; 192 cuadros
jonron_sube:		; La camara sube, la grada cambia de color y el letrero la sigue
	push bc			;431a
	call espera_vaciando		;431b   ; espera_vaciando: Lo mismo, y mientras vacia la cola del VDP
	call camara		;431e   ; camara: Mueve la camara y pinta la fila y la columna que asoman
	call sprites_lejos		;4321   ; sprites_lejos: Las 21 fichas, a cuatro puntos por unidad y descontando la camara
	call colores_grada		;4324   ; colores_grada: El color 9, al azar
	ld hl,(0cd20h)		;4327   ; 0xCD20 camara: Y, fraccion
	ld bc,01200h		;432a   ; el letrero, 0x12 puntos por debajo de la camara
	add hl,bc			;432d
	ld (07d04h),hl		;432e   ; 0x7D04 bateador o bola golpeada: Y, fraccion
	pop bc			;4331
	djnz jonron_sube		;4332   ; jonron_sube: La camara sube, la grada cambia de color y el letrero la sigue
	ld hl,00000h		;4334
	ld (0cd28h),hl		;4337   ; 0xCD28 camara: velocidad en Y
	ld b,080h		;433a   ; 128 cuadros mas, quieta
jonron_quieto:		; Solo la grada
	push bc			;433c
	call espera_vaciando		;433d   ; espera_vaciando: Lo mismo, y mientras vacia la cola del VDP
	call camara		;4340   ; camara: Mueve la camara y pinta la fila y la columna que asoman
	call sprites_lejos		;4343   ; sprites_lejos: Las 21 fichas, a cuatro puntos por unidad y descontando la camara
	call colores_grada		;4346   ; colores_grada: El color 9, al azar
	pop bc			;4349
	djnz jonron_quieto		;434a   ; jonron_quieto: Solo la grada
	call borra_sprites		;434c   ; borra_sprites: Vacia las dos tablas de sprites
	call sprites_normales		;434f   ; sprites_normales: Quita la ampliacion
	ld hl,0cc0ah		;4352   ; 0xCC0A jonrones
	inc (hl)			;4355
	call fin_duelo		;4356   ; fin_duelo: Modo 0
	xor a			;4359
	ld (0cc05h),a		;435a   ; 0xCC05 la musica ya suena
	ld (0cc07h),a		;435d   ; 0xCC07 strikes
	ld (0cc08h),a		;4360   ; 0xCC08 bolas
	jp bateo		;4363   ; bateo: Prepara la vista de cerca

; ----------------------------------------------------------------------
; ===== ¿HA TERMINADO EL DUELO? =====
; ----------------------------------------------------------------------
fin_duelo:		; Modo 0: con un jonron se pasa al lanzador siguiente y con cinco eliminados se acaba
	ld a,(0cc01h)		;4366   ; 0xCC01 modo: 0 batear, 1 lanzar, 2 dos jugadores, 3 demostracion
	cp 003h		;4369
	jr z,$+126		;436b
	cp 002h		;436d
	jp z,fin_dos		;436f   ; fin_dos: Modo 2
	cp 001h		;4372
	jr z,fin_lanzando		;4374   ; fin_lanzando: Modo 1
	ld a,(0cc0ah)		;4376   ; modo 0: ¿algun jonron?
	or a			;4379
	jr z,fin_bateando		;437a   ; fin_bateando: Cinco eliminados y ni un jonron
	ld a,(0cc0dh)		;437c   ; el lanzador siguiente
	inc a			;437f
	cp 01eh		;4380   ; era el ultimo, el 29: gana del todo
	jp z,fin_ya		;4382   ; fin_ya: 0xFF, ha perdido
	ld (0cc0dh),a		;4385   ; 0xCC0D lanzador: cual (0 a 29)
	ld a,0ffh		;4388
	jp fin_sigue		;438a   ; fin_sigue: 0
fin_bateando:		; Cinco eliminados y ni un jonron
	ld a,(0cc0bh)		;438d   ; 0xCC0B eliminados
	cp 005h		;4390
	ret c			;4392
fin_guarda:		; Apunta estadio, bateador y lanzador para poder seguir con STOP
	ld a,(0cc03h)		;4393   ; 0xCC03 estadio: 0 Dome, 1 Aozora
	ld (0cc0eh),a		;4396   ; 0xCC0E para continuar: estadio
	ld a,(0cc0ch)		;4399   ; 0xCC0C bateador: cual (0 a 29)
	ld (0cc0fh),a		;439c   ; 0xCC0F para continuar: bateador
	ld a,(0cc0dh)		;439f   ; 0xCC0D lanzador: cual (0 a 29)
	ld (0cc10h),a		;43a2   ; 0xCC10 para continuar: lanzador
	ld a,0ffh		;43a5   ; perdido
	jr $+116		;43a7
fin_lanzando:		; Modo 1: con tres eliminados pasa al bateador siguiente; con un jonron se acaba
	ld a,(0cc0bh)		;43a9   ; 0xCC0B eliminados
	cp 003h		;43ac
	jr c,fin_lanzando2		;43ae   ; fin_lanzando2: ¿Algun jonron?
	ld a,(0cc0ch)		;43b0   ; 0xCC0C bateador: cual (0 a 29)
	inc a			;43b3
	cp 01eh		;43b4   ; era el ultimo: gana del todo
	jr z,$+101		;43b6
	ld (0cc0ch),a		;43b8   ; 0xCC0C bateador: cual (0 a 29)
	ld a,0ffh		;43bb
	jr $+91		;43bd
fin_lanzando2:		; ¿Algun jonron?
	ld a,(0cc0ah)		;43bf   ; 0xCC0A jonrones
	or a			;43c2
	ret z			;43c3
	ld a,(0cc03h)		;43c4   ; 0xCC03 estadio: 0 Dome, 1 Aozora
	ld (0cc0eh),a		;43c7   ; 0xCC0E para continuar: estadio
	ld a,(0cc0ch)		;43ca   ; 0xCC0C bateador: cual (0 a 29)
	ld (0cc0fh),a		;43cd   ; 0xCC0F para continuar: bateador
	ld a,(0cc0dh)		;43d0   ; 0xCC0D lanzador: cual (0 a 29)
	ld (0cc10h),a		;43d3   ; 0xCC10 para continuar: lanzador
	ld a,0ffh		;43d6
	jr $+67		;43d8

; ----------------------------------------------------------------------
; DATOS resto_fin: Codigo que nadie alcanza: otra version de lo de 43FD, con
;   las mismas cuentas y dos `jr` de vuelta
;   0x43da..0x43e9  (15 bytes)
DATA_resto_fin:
	defb 03ah,00ah,0cch,0feh,005h,030h,03ah,03ah,00bh,0cch,0feh,00ah,0d8h,018h,032h	; 43da  :....0::......2

; ======================================================================
; CODIGO 0x43e9..0x47b9  (976 bytes)
; ======================================================================


fin_demo:		; Modo 3: a los cinco jonrones o diez eliminados vuelve al titulo
	ld a,(0cc0ah)		;43e9   ; 0xCC0A jonrones
	cp 005h		;43ec   ; cinco jonrones
	jr nc,fin_demo2		;43ee   ; fin_demo2: Al titulo
	ld a,(0cc0bh)		;43f0   ; 0xCC0B eliminados
	cp 00ah		;43f3
	ret c			;43f5
fin_demo2:		; Al titulo
	pop hl			;43f6
	call calla		;43f7   ; calla: Para todo
	jp a_empezar		;43fa   ; a_empezar: Vuelve al titulo
fin_dos:		; Modo 2: gana quien batea con cinco jonrones, y quien lanza con diez eliminados
	ld a,(0cc0ah)		;43fd   ; 0xCC0A jonrones
	cp 005h		;4400
	ld a,000h		;4402
	jr nc,fin_dos3		;4404   ; fin_dos3: Al resultado
	ld a,(0cc0bh)		;4406   ; 0xCC0B eliminados
	cp 00ah		;4409   ; diez
	ret c			;440b
	ld a,0ffh		;440c   ; gana quien lanza
fin_dos3:		; Al resultado
	ld (0cc02h),a		;440e   ; 0xCC02 resultado: 0 ha ganado, 0xFF ha perdido, 0x1E ha ganado a los 30
	pop hl			;4411
	call calla		;4412   ; calla: Para todo
	jp resultado		;4415   ; resultado: Quien ha ganado, con la musica 5
fin_sigue:		; 0: ha ganado y viene otro
	xor a			;4418
	jr fin_ensena		;4419   ; fin_ensena: Tira la vuelta y ensena el resultado
fin_ya:		; 0xFF, ha perdido; 0x1E, ha ganado a los 30
	and 0ffh		;441b   ; no hace nada: pierde tiempo
fin_ensena:		; Tira la vuelta y ensena el resultado
	ld (0cc02h),a		;441d   ; 0xCC02 resultado: 0 ha ganado, 0xFF ha perdido, 0x1E ha ganado a los 30
	pop hl			;4420
	call calla		;4421   ; calla: Para todo
	jp resultado		;4424   ; resultado: Quien ha ganado, con la musica 5

; ----------------------------------------------------------------------
; ===== PRESENTACION DEL ESTADIO =====
; ----------------------------------------------------------------------
presenta:		; Ensena el campo entero con la musica 1 hasta que se pulse o pasen 640 cuadros
	call espera_cuadro		;4427   ; espera_cuadro: Espera la interrupcion siguiente
	call apaga		;442a   ; apaga: Pantalla apagada y el color 7 en negro
	call lineas212		;442d   ; lineas212: R#9
	call borra_sprites		;4430   ; borra_sprites: Vacia las dos tablas de sprites
	call calla		;4433   ; calla: Para todo
	call campo_entero		;4436   ; campo_entero: La primera pantalla de la columna del centro
	ld hl,00400h		;4439
	ld (0cd24h),hl		;443c   ; 0xCD24 lo que se ve: Y
	ld hl,04000h		;443f   ; X = 0x40
	ld (0cd26h),hl		;4442   ; 0xCD26 lo que se ve: X
	ld a,001h		;4445   ; sonido 0x01
	call suena		;4447   ; suena: A = sonido
	call espera_cuadro		;444a   ; espera_cuadro: Espera la interrupcion siguiente
	call espera_cuadro		;444d   ; espera_cuadro: Espera la interrupcion siguiente
	call colores_partido		;4450   ; colores_partido: La paleta del partido, con los colores de los dos equipos
	call enciende		;4453   ; enciende: Pantalla encendida
	ld bc,00280h		;4456   ; 640 cuadros
presenta_espera:		; Mira el boton
	call espera_cuadro		;4459   ; espera_cuadro: Espera la interrupcion siguiente
	dec bc			;445c
	ld a,c			;445d   ; ¿BC = 0?
	or b			;445e
	jr z,presenta_fin		;445f   ; presenta_fin: Calla
	call mandos		;4461   ; mandos: L = lo que pulsa cualquiera de los dos
	cp h			;4464
	jr z,presenta_espera		;4465   ; presenta_espera: Mira el boton
	and 010h		;4467
	jr z,presenta_espera		;4469   ; presenta_espera: Mira el boton
presenta_fin:		; Calla
	jp calla		;446b   ; calla: Para todo

; ----------------------------------------------------------------------
; ===== TITULO Y MENUS =====
; ----------------------------------------------------------------------
menus:		; Titulo, modo y a quien se lleva; deja el modo en CC01
	call sube_titulo2		;446e   ; sube_titulo2: Y otros 8 KB
	call sube_titulo1		;4471   ; los dibujos del titulo
	call titulo		;4474   ; titulo: Pinta el titulo en dos mitades y pone la musica 4
	call titulo_entra		;4477   ; el titulo entra de lado
	call modo		;447a   ; y el modo
	xor a			;447d
	ld (0cc05h),a		;447e   ; 0xCC05 la musica ya suena
	ld a,(0cc01h)		;4481   ; 0xCC01 modo: 0 batear, 1 lanzar, 2 dos jugadores, 3 demostracion
	cp 080h		;4484   ; con STOP no se elige nada mas
	ret nc			;4486
	cp 003h		;4487   ; ni en la demostracion
	ret z			;4489
	cp 001h		;448a   ; modo 1: solo el lanzador
	jr z,menus_lanzador		;448c   ; menus_lanzador: Elige lanzador
	push af			;448e
	call elige_bateador		;448f   ; elige_bateador: La lista de los 30 y el cursor
	pop af			;4492
	or a			;4493
	jr z,menus_estadio		;4494   ; modo 0: solo el bateador
menus_lanzador:		; Elige lanzador
	call elige_lanzador		;4496   ; elige_lanzador: Lo mismo con los 30 lanzadores
menus_estadio:		; Y estadio
	jp elige_estadio		;4499   ; elige_estadio: Dome o Aozora
titulo:		; Pinta el titulo en dos mitades y pone la musica 4
	call espera_cuadro		;449c   ; espera_cuadro: Espera la interrupcion siguiente
	call apaga		;449f   ; apaga: Pantalla apagada y el color 7 en negro
	call lineas192		;44a2   ; lineas192: R#9
	call borra_sprites		;44a5   ; borra_sprites: Vacia las dos tablas de sprites
	call calla		;44a8   ; calla: Para todo
	call fondo_titulo		;44ab   ; fondo_titulo: Las dos mitades del titulo, y guarda el fondo de las listas en 7D00
	call marca_modo		;44ae   ; marca_modo: Invierte los colores del modo elegido
	ld hl,00400h		;44b1
	ld (0cd24h),hl		;44b4   ; 0xCD24 lo que se ve: Y
	ld hl,00000h		;44b7
	ld (0cd26h),hl		;44ba   ; 0xCD26 lo que se ve: X
	ld a,004h		;44bd   ; musica 4
	call suena		;44bf   ; suena: A = sonido
	call espera_cuadro		;44c2   ; espera_cuadro: Espera la interrupcion siguiente
	call espera_cuadro		;44c5   ; espera_cuadro: Espera la interrupcion siguiente
	ld hl,076d1h		;44c8   ; la paleta
	call pon_paleta		;44cb   ; pon_paleta: Los 16 colores de HL
	jp enciende		;44ce   ; enciende: Pantalla encendida
titulo_entra:		; Lo desplaza de un lado al otro
	call espera_cuadro		;44d1   ; espera_cuadro: Espera la interrupcion siguiente
	ld hl,(0cd26h)		;44d4   ; 0xCD26 lo que se ve: X
	ld a,h			;44d7
	cp 040h		;44d8   ; ya ha llegado
	ret z			;44da
	ld bc,00040h		;44db   ; un cuarto de unidad por cuadro
	add hl,bc			;44de
	ld (0cd26h),hl		;44df   ; 0xCD26 lo que se ve: X
	call mandos		;44e2   ; mandos: L = lo que pulsa cualquiera de los dos
	cp h			;44e5
	jr z,titulo_entra		;44e6   ; titulo_entra: Lo desplaza de un lado al otro
	and 010h		;44e8
	jr z,titulo_entra		;44ea   ; el boton 1 lo salta
	ld hl,04000h		;44ec
	ld (0cd26h),hl		;44ef   ; 0xCD26 lo que se ve: X
	ret			;44f2
modo:		; Elige entre los tres modos; a los 768 cuadros sin tocar nada, la demostracion
	ld bc,00300h		;44f3
modo_espera:		; Cuatro direcciones y boton 1
	push bc			;44f6
	call espera_cuadro		;44f7   ; espera_cuadro: Espera la interrupcion siguiente
	pop bc			;44fa
	dec bc			;44fb
	ld a,c			;44fc   ; ¿BC = 0?
	or b			;44fd
	jr z,modo_demo		;44fe   ; modo_demo: Nadie ha tocado nada
	call mandos		;4500   ; mandos: L = lo que pulsa cualquiera de los dos
	cp h			;4503
	jr z,modo_espera		;4504   ; modo_espera: Cuatro direcciones y boton 1
	bit 4,a		;4506   ; el boton 1
	jr nz,modo_elegido		;4508   ; modo_elegido: Si STOP esta pulsada, el bit 7
	and 003h		;450a
	jr z,modo_espera		;450c   ; modo_espera: Cuatro direcciones y boton 1
	push af			;450e   ; borra la marca: se pinta en XOR
	call marca_modo		;450f   ; marca_modo: Invierte los colores del modo elegido
	pop af			;4512   ; ¿arriba?
	and 001h		;4513
	ld a,(0cc01h)		;4515   ; 0xCC01 modo: 0 batear, 1 lanzar, 2 dos jugadores, 3 demostracion
	jr z,modo_baja		;4518   ; modo_baja: Hacia abajo
	or a			;451a
	jr z,modo_ultimo		;451b   ; del primero al ultimo
	dec a			;451d
	jr modo_cambia		;451e   ; modo_cambia: Pinta la marca en su sitio y vuelve a contar
modo_ultimo:		; Al 2
	ld a,002h		;4520
	jr modo_cambia		;4522   ; modo_cambia: Pinta la marca en su sitio y vuelve a contar
modo_baja:		; Hacia abajo
	cp 002h		;4524
	jr z,modo_primero		;4526   ; modo_primero: Del ultimo al primero
	inc a			;4528
	jr modo_cambia		;4529   ; modo_cambia: Pinta la marca en su sitio y vuelve a contar
modo_primero:		; Del ultimo al primero
	xor a			;452b
modo_cambia:		; Pinta la marca en su sitio y vuelve a contar
	ld (0cc01h),a		;452c   ; 0xCC01 modo: 0 batear, 1 lanzar, 2 dos jugadores, 3 demostracion
	call marca_modo		;452f   ; marca_modo: Invierte los colores del modo elegido
	ld bc,00300h		;4532
	jr modo_espera		;4535   ; modo_espera: Cuatro direcciones y boton 1
modo_demo:		; Nadie ha tocado nada: demostracion
	ld a,003h		;4537
	ld (0cc01h),a		;4539   ; 0xCC01 modo: 0 batear, 1 lanzar, 2 dos jugadores, 3 demostracion
	jr modo_fin		;453c   ; modo_fin: Calla
modo_elegido:		; Si STOP esta pulsada, el bit 7: continuar
	ld a,(0cd12h)		;453e   ; 0xCD12 fila 7 del teclado: ahora y antes
	and 010h		;4541   ; fila 7 del teclado, bit 4: STOP
	jr z,modo_fin		;4543   ; modo_fin: Calla
	ld a,(0cc01h)		;4545   ; 0xCC01 modo: 0 batear, 1 lanzar, 2 dos jugadores, 3 demostracion
	or 080h		;4548
	ld (0cc01h),a		;454a   ; 0xCC01 modo: 0 batear, 1 lanzar, 2 dos jugadores, 3 demostracion
modo_fin:		; Calla
	jp calla		;454d   ; calla: Para todo

; ----------------------------------------------------------------------
; ===== ELEGIR BATEADOR =====
; ----------------------------------------------------------------------
elige_bateador:		; La lista de los 30 y el cursor
	call pinta_bateadores		;4550   ; pinta_bateadores: La lista, en las paginas 2 y 3
	jp bate_mando		;4553   ; bate_mando: Sube y baja
pinta_bateadores:		; La lista, en las paginas 2 y 3
	call espera_cuadro		;4556   ; espera_cuadro: Espera la interrupcion siguiente
	call apaga		;4559   ; apaga: Pantalla apagada y el color 7 en negro
	call lineas192		;455c   ; lineas192: R#9
	call borra_sprites		;455f   ; borra_sprites: Vacia las dos tablas de sprites
	call borra_pagina2		;4562   ; borra_pagina2: Borra las paginas 2 y 3
	call lista_bateadores		;4565   ; lista_bateadores: La cabecera y las 30 lineas
	call marca_bateador		;4568   ; marca_bateador: La linea del bateador elegido
	ld hl,00400h		;456b
	ld (0cd24h),hl		;456e   ; 0xCD24 lo que se ve: Y
	ld hl,00000h		;4571
	ld (0cd26h),hl		;4574   ; 0xCD26 lo que se ve: X
	ld a,(0cc05h)		;4577   ; 0xCC05 la musica ya suena
	or a			;457a
	jr nz,pinta_bateadores2		;457b   ; pinta_bateadores2: Su paleta y la repeticion del mando
	cpl			;457d
	ld (0cc05h),a		;457e   ; 0xCC05 la musica ya suena
	ld a,003h		;4581   ; musica 3: la de elegir
	call suena		;4583   ; suena: A = sonido
pinta_bateadores2:		; Su paleta y la repeticion del mando
	call espera_cuadro		;4586   ; espera_cuadro: Espera la interrupcion siguiente
	call espera_cuadro		;4589   ; espera_cuadro: Espera la interrupcion siguiente
	ld hl,076d1h		;458c   ; la paleta
	call pon_paleta		;458f   ; pon_paleta: Los 16 colores de HL
	call enciende		;4592   ; enciende: Pantalla encendida
	ld a,008h		;4595   ; ocho cuadros entre un paso y otro
	ld (0cd1ah),a		;4597   ; 0xCD1A repeticion del mando: cada cuantos cuadros
	ld (0cd1bh),a		;459a   ; 0xCD1B repeticion: cuenta
	ret			;459d
bate_mando:		; Sube y baja; cuanto mas se mantiene, mas rapido
	call espera_cuadro		;459e   ; espera_cuadro: Espera la interrupcion siguiente
	call mando1		;45a1   ; mando1: El del primero
	cp h			;45a4
	ld a,008h		;45a5   ; recien pulsado: a la velocidad del principio
	jr nz,bate_mueve		;45a7   ; bate_mueve: Boton 1, elegido
	ld a,l			;45a9
	and 003h		;45aa
	jr z,bate_mando		;45ac   ; bate_mando: Sube y baja
	ld a,(0cd1bh)		;45ae   ; 0xCD1B repeticion: cuenta
	dec a			;45b1
	ld (0cd1bh),a		;45b2   ; 0xCD1B repeticion: cuenta
	jr nz,bate_mando		;45b5   ; bate_mando: Sube y baja
	ld a,(0cd1ah)		;45b7   ; 0xCD1A repeticion del mando: cada cuantos cuadros
	cp 004h		;45ba   ; hasta tres
	jr c,bate_mueve		;45bc   ; bate_mueve: Boton 1, elegido
	dec a			;45be   ; cada vez un cuadro menos
bate_mueve:		; Boton 1, elegido
	ld (0cd1ah),a		;45bf   ; 0xCD1A repeticion del mando: cada cuantos cuadros
	ld (0cd1bh),a		;45c2   ; 0xCD1B repeticion: cuenta
	ld a,l			;45c5
	bit 4,a		;45c6   ; el boton 1
	jr nz,bate_fin		;45c8   ; bate_fin: Elegido
	and 003h		;45ca
	jr z,bate_mando		;45cc   ; bate_mando: Sube y baja
	and 001h		;45ce   ; ¿arriba?
	ld a,(0cc0ch)		;45d0   ; 0xCC0C bateador: cual (0 a 29)
	jr z,bate_baja		;45d3   ; bate_baja: Hacia abajo
	or a			;45d5   ; ya esta en el primero
	jr z,bate_mando		;45d6   ; bate_mando: Sube y baja
	dec a			;45d8
	ld b,a			;45d9
	add a,a			;45da   ; Y del nombre, a dos unidades por linea
	add a,004h		;45db
	ld c,a			;45dd
	ld a,(0cd25h)		;45de   ; 0xCD25 lo que se ve: Y, alto
	cp c			;45e1
	ld a,b			;45e2
	jr c,bate_pon		;45e3   ; bate_pon: Borra la marca, cambia y la vuelve a pintar
	ld a,c			;45e5   ; fuera de lo que se ve: mueve la pantalla
	ld (0cd25h),a		;45e6   ; 0xCD25 lo que se ve: Y, alto
	ld a,b			;45e9
	jr bate_pon		;45ea   ; bate_pon: Borra la marca, cambia y la vuelve a pintar
bate_baja:		; Hacia abajo
	cp 01dh		;45ec   ; el ultimo es el 29
	jr nc,bate_mando		;45ee   ; bate_mando: Sube y baja
	inc a			;45f0
	ld b,a			;45f1
	add a,a			;45f2   ; x2
	add a,004h		;45f3
	ld c,a			;45f5
	ld a,(0cd25h)		;45f6   ; 0xCD25 lo que se ve: Y, alto
	add a,02ch		;45f9   ; lo que cabe en la pantalla
	cp c			;45fb
	ld a,b			;45fc
	jr nc,bate_pon		;45fd   ; bate_pon: Borra la marca, cambia y la vuelve a pintar
	ld a,c			;45ff
	sub 02ch		;4600
	ld (0cd25h),a		;4602   ; 0xCD25 lo que se ve: Y, alto
	ld a,b			;4605
bate_pon:		; Borra la marca, cambia y la vuelve a pintar
	push af			;4606
	call marca_bateador		;4607   ; marca_bateador: La linea del bateador elegido
	pop af			;460a
	ld (0cc0ch),a		;460b   ; 0xCC0C bateador: cual (0 a 29)
	call marca_bateador		;460e   ; marca_bateador: La linea del bateador elegido
	jr bate_mando		;4611   ; bate_mando: Sube y baja
bate_fin:		; Elegido
	ret			;4613

; ----------------------------------------------------------------------
; ===== ELEGIR LANZADOR =====
; ----------------------------------------------------------------------
elige_lanzador:		; Lo mismo con los 30 lanzadores
	call pinta_lanzadores		;4614   ; pinta_lanzadores: La lista, en las paginas 2 y 3
	jp lanza_mando		;4617   ; lanza_mando: Con el mando de quien lanza
pinta_lanzadores:		; La lista, en las paginas 2 y 3
	call espera_cuadro		;461a   ; espera_cuadro: Espera la interrupcion siguiente
	call apaga		;461d   ; apaga: Pantalla apagada y el color 7 en negro
	call lineas192		;4620   ; lineas192: R#9
	call borra_sprites		;4623   ; borra_sprites: Vacia las dos tablas de sprites
	call borra_pagina2		;4626   ; borra_pagina2: Borra las paginas 2 y 3
	call lista_lanzadores		;4629   ; lista_lanzadores: Igual para los lanzadores
	call marca_lanzador		;462c   ; marca_lanzador: La del lanzador
	ld hl,00400h		;462f
	ld (0cd24h),hl		;4632   ; 0xCD24 lo que se ve: Y
	ld hl,00000h		;4635
	ld (0cd26h),hl		;4638   ; 0xCD26 lo que se ve: X
	ld a,(0cc05h)		;463b   ; 0xCC05 la musica ya suena
	or a			;463e
	jr nz,pinta_lanzadores2		;463f   ; pinta_lanzadores2: Su paleta y la repeticion del mando
	cpl			;4641
	ld (0cc05h),a		;4642   ; 0xCC05 la musica ya suena
	ld a,003h		;4645   ; musica 3
	call suena		;4647   ; suena: A = sonido
pinta_lanzadores2:		; Su paleta y la repeticion del mando
	call espera_cuadro		;464a   ; espera_cuadro: Espera la interrupcion siguiente
	call espera_cuadro		;464d   ; espera_cuadro: Espera la interrupcion siguiente
	ld hl,076d1h		;4650   ; la paleta
	call pon_paleta		;4653   ; pon_paleta: Los 16 colores de HL
	call enciende		;4656   ; enciende: Pantalla encendida
	ld a,008h		;4659
	ld (0cd1ah),a		;465b   ; 0xCD1A repeticion del mando: cada cuantos cuadros
	ld (0cd1bh),a		;465e   ; 0xCD1B repeticion: cuenta
	ret			;4661
lanza_mando:		; Con el mando de quien lanza
	call espera_cuadro		;4662   ; espera_cuadro: Espera la interrupcion siguiente
	call mando_lanza		;4665   ; mando_lanza: El de quien lanza
	cp h			;4668
	ld a,008h		;4669
	jr nz,lanza_mueve		;466b   ; lanza_mueve: Boton 1, elegido
	ld a,l			;466d
	and 003h		;466e
	jr z,lanza_mando		;4670   ; lanza_mando: Con el mando de quien lanza
	ld a,(0cd1bh)		;4672   ; 0xCD1B repeticion: cuenta
	dec a			;4675
	ld (0cd1bh),a		;4676   ; 0xCD1B repeticion: cuenta
	jr nz,lanza_mando		;4679   ; lanza_mando: Con el mando de quien lanza
	ld a,(0cd1ah)		;467b   ; 0xCD1A repeticion del mando: cada cuantos cuadros
	cp 004h		;467e
	jr c,lanza_mueve		;4680   ; lanza_mueve: Boton 1, elegido
	dec a			;4682
lanza_mueve:		; Boton 1, elegido
	ld (0cd1ah),a		;4683   ; 0xCD1A repeticion del mando: cada cuantos cuadros
	ld (0cd1bh),a		;4686   ; 0xCD1B repeticion: cuenta
	ld a,l			;4689
	bit 4,a		;468a
	jr nz,lanza_fin		;468c   ; lanza_fin: Elegido
	and 003h		;468e
	jr z,lanza_mando		;4690   ; lanza_mando: Con el mando de quien lanza
	and 001h		;4692
	ld a,(0cc0dh)		;4694   ; 0xCC0D lanzador: cual (0 a 29)
	jr z,lanza_baja		;4697   ; lanza_baja: Hacia abajo
	or a			;4699
	jr z,lanza_mando		;469a   ; lanza_mando: Con el mando de quien lanza
	dec a			;469c
	ld b,a			;469d
	add a,a			;469e   ; x2
	add a,004h		;469f
	ld c,a			;46a1
	ld a,(0cd25h)		;46a2   ; 0xCD25 lo que se ve: Y, alto
	cp c			;46a5
	ld a,b			;46a6
	jr c,lanza_pon		;46a7   ; lanza_pon: Borra la marca, cambia y la vuelve a pintar
	ld a,c			;46a9
	ld (0cd25h),a		;46aa   ; 0xCD25 lo que se ve: Y, alto
	ld a,b			;46ad
	jr lanza_pon		;46ae   ; lanza_pon: Borra la marca, cambia y la vuelve a pintar
lanza_baja:		; Hacia abajo
	cp 01dh		;46b0   ; el ultimo es el 29
	jr nc,lanza_mando		;46b2   ; lanza_mando: Con el mando de quien lanza
	inc a			;46b4
	ld b,a			;46b5
	add a,a			;46b6   ; x2
	add a,004h		;46b7
	ld c,a			;46b9
	ld a,(0cd25h)		;46ba   ; 0xCD25 lo que se ve: Y, alto
	add a,02ch		;46bd
	cp c			;46bf
	ld a,b			;46c0
	jr nc,lanza_pon		;46c1   ; lanza_pon: Borra la marca, cambia y la vuelve a pintar
	ld a,c			;46c3
	sub 02ch		;46c4
	ld (0cd25h),a		;46c6   ; 0xCD25 lo que se ve: Y, alto
	ld a,b			;46c9
lanza_pon:		; Borra la marca, cambia y la vuelve a pintar
	push af			;46ca
	call marca_lanzador		;46cb   ; marca_lanzador: La del lanzador
	pop af			;46ce
	ld (0cc0dh),a		;46cf   ; 0xCC0D lanzador: cual (0 a 29)
	call marca_lanzador		;46d2   ; marca_lanzador: La del lanzador
	jr lanza_mando		;46d5   ; lanza_mando: Con el mando de quien lanza
lanza_fin:		; Elegido
	ret			;46d7

; ----------------------------------------------------------------------
; ===== ELEGIR ESTADIO =====
; ----------------------------------------------------------------------
elige_estadio:		; Dome o Aozora
	call espera_cuadro		;46d8   ; espera_cuadro: Espera la interrupcion siguiente
	call apaga		;46db   ; apaga: Pantalla apagada y el color 7 en negro
	call lineas192		;46de   ; lineas192: R#9
	call borra_sprites		;46e1   ; borra_sprites: Vacia las dos tablas de sprites
	call fondo_elegir		;46e4   ; fondo_elegir: El de elegir, que se quedo en 7D00
	call marca_estadio		;46e7   ; marca_estadio: La del estadio
	ld hl,00400h		;46ea
	ld (0cd24h),hl		;46ed   ; 0xCD24 lo que se ve: Y
	ld hl,00000h		;46f0
	ld (0cd26h),hl		;46f3   ; 0xCD26 lo que se ve: X
	ld a,(0cc05h)		;46f6   ; 0xCC05 la musica ya suena
	or a			;46f9
	jr nz,estadio_paleta		;46fa   ; estadio_paleta: Su paleta
	cpl			;46fc
	ld (0cc05h),a		;46fd   ; 0xCC05 la musica ya suena
	ld a,003h		;4700   ; sonido 0x03
	call suena		;4702   ; suena: A = sonido
estadio_paleta:		; Su paleta
	call espera_cuadro		;4705   ; espera_cuadro: Espera la interrupcion siguiente
	call espera_cuadro		;4708   ; espera_cuadro: Espera la interrupcion siguiente
	ld hl,07711h		;470b   ; la paleta
	call pon_paleta		;470e   ; pon_paleta: Los 16 colores de HL
	call enciende		;4711   ; enciende: Pantalla encendida
estadio_mando:		; Izquierda o derecha cambian de uno a otro
	call espera_cuadro		;4714   ; espera_cuadro: Espera la interrupcion siguiente
	call mandos		;4717   ; mandos: L = lo que pulsa cualquiera de los dos
	cp h			;471a
	jr z,estadio_mando		;471b   ; estadio_mando: Izquierda o derecha cambian de uno a otro
	bit 4,a		;471d
	jr nz,estadio_fin		;471f   ; estadio_fin: Calla
	and 00ch		;4721   ; izquierda o derecha
	jr z,estadio_mando		;4723   ; estadio_mando: Izquierda o derecha cambian de uno a otro
	call marca_estadio		;4725   ; marca_estadio: La del estadio
	ld a,(0cc03h)		;4728   ; 0xCC03 estadio: 0 Dome, 1 Aozora
	xor 001h		;472b   ; el otro
	ld (0cc03h),a		;472d   ; 0xCC03 estadio: 0 Dome, 1 Aozora
	call marca_estadio		;4730   ; marca_estadio: La del estadio
	jr estadio_mando		;4733   ; estadio_mando: Izquierda o derecha cambian de uno a otro
estadio_fin:		; Calla
	jp calla		;4735   ; calla: Para todo

; ----------------------------------------------------------------------
; ===== RESULTADO =====
; ----------------------------------------------------------------------
resultado:		; Quien ha ganado, con la musica 5
	call apaga		;4738   ; apaga: Pantalla apagada y el color 7 en negro
	call guarda_fondo		;473b   ; guarda_fondo: Copia un trozo de la pantalla para el resultado
	call sube_resultado		;473e   ; sube_resultado: Los del resultado
	call espera_cuadro		;4741   ; espera_cuadro: Espera la interrupcion siguiente
	call lineas192		;4744   ; lineas192: R#9
	call borra_sprites		;4747   ; borra_sprites: Vacia las dos tablas de sprites
	call calla		;474a   ; calla: Para todo
	call fondo_resultado		;474d   ; fondo_resultado: El del resultado
	call textos_resultado		;4750   ; textos_resultado: El nombre de quien juega y si gana, y lo que viene
	call repone_fondo		;4753   ; repone_fondo: Y lo devuelve
	ld hl,00400h		;4756
	ld (0cd24h),hl		;4759   ; 0xCD24 lo que se ve: Y
	ld hl,00000h		;475c
	ld (0cd26h),hl		;475f   ; 0xCD26 lo que se ve: X
	ld a,005h		;4762   ; musica 5
	call suena		;4764   ; suena: A = sonido
	call espera_cuadro		;4767   ; espera_cuadro: Espera la interrupcion siguiente
	call espera_cuadro		;476a   ; espera_cuadro: Espera la interrupcion siguiente
	ld hl,076f1h		;476d   ; la paleta
	call pon_paleta		;4770   ; pon_paleta: Los 16 colores de HL
	call enciende		;4773   ; enciende: Pantalla encendida
	ld bc,00200h		;4776   ; 512 cuadros
resultado_espera:		; O hasta que se pulse
	call espera_cuadro		;4779   ; espera_cuadro: Espera la interrupcion siguiente
	dec bc			;477c
	ld a,c			;477d   ; ¿BC = 0?
	or b			;477e
	jr z,resultado_fin		;477f   ; resultado_fin: Con victoria, el duelo siguiente
	call mandos		;4781   ; mandos: L = lo que pulsa cualquiera de los dos
	cp h			;4784
	jr z,resultado_espera		;4785   ; resultado_espera: O hasta que se pulse
	and 010h		;4787
	jr z,resultado_espera		;4789   ; resultado_espera: O hasta que se pulse
resultado_fin:		; Con victoria, el duelo siguiente; si no, al titulo
	call calla		;478b   ; calla: Para todo
	ld a,(0cc02h)		;478e   ; 0xCC02 resultado: 0 ha ganado, 0xFF ha perdido, 0x1E ha ganado a los 30
	or a			;4791   ; 0: viene otro rival
	jp z,duelo		;4792   ; duelo: Sube a la VRAM a quien toque
	jp a_empezar		;4795   ; a_empezar: Vuelve al titulo

; ----------------------------------------------------------------------
; ===== PANTALLAS =====
; ----------------------------------------------------------------------
fondo_bateo:		; El fondo de la vista de cerca: 27 filas de casillas, los rotulos y el marcador
	ld a,(0cc03h)		;4798   ; 0xCC03 estadio: 0 Dome, 1 Aozora
	add a,002h		;479b   ; el mapa esta en el banco del estadio
	call lee_banco		;479d   ; lee_banco: Deja en 0x8000 los 32 sectores del banco A
	ld a,000h		;47a0
	ld (0cd1eh),a		;47a2   ; 0xCD1E hoja de letras (su Y), o columnas del mapa
	ld hl,09b00h		;47a5   ; 9B00: el mapa de esta vista
	ld c,01bh		;47a8   ; 27 filas
	call pinta_pagina2		;47aa   ; pinta_pagina2: C filas de 32 casillas desde HL, a la pagina 2
	ld hl,047b9h		;47ad   ; la orden, en 0x47B9
	call vdp_orden_hl		;47b0   ; vdp_orden_hl: La de HL
	ld hl,047c8h		;47b3
	jp vdp_orden_hl		;47b6   ; vdp_orden_hl: La de HL

; ----------------------------------------------------------------------
; DATOS vdp_rotulos: Orden del VDP: el hueco del marcador
;   0x47b9..0x47c8  (15 bytes)
DATA_vdp_rotulos:
	defb 058h,000h,00fh,002h,0b0h,000h,058h,001h,050h,000h,020h,000h,000h,000h,0d0h	; 47b9  X.....X.P. ....

; ----------------------------------------------------------------------
; DATOS vdp_rotulos2: Y el de los km/h
;   0x47c8..0x47d7  (15 bytes)
DATA_vdp_rotulos2:
	defb 050h,000h,050h,002h,0a0h,000h,0c0h,001h,060h,000h,010h,000h,000h,000h,0d0h	; 47c8  P.P.....`......

; ======================================================================
; CODIGO 0x47d7..0x4848  (113 bytes)
; ======================================================================


fondo_titulo:		; Las dos mitades del titulo, y guarda el fondo de las listas en 7D00
	ld a,004h		;47d7   ; banco 0x04
	call lee_banco		;47d9   ; lee_banco: Deja en 0x8000 los 32 sectores del banco A
	ld hl,08900h		;47dc   ; 8900: el fondo de elegir
	ld de,07d00h		;47df   ; 0x7D00 bateador o bola golpeada: marcas
	ld bc,00300h		;47e2
	ldir		;47e5
	ld a,060h		;47e7
	ld (0cd1eh),a		;47e9   ; 0xCD1E hoja de letras (su Y), o columnas del mapa
	ld hl,08000h		;47ec   ; las casillas
	ld c,018h		;47ef   ; 24 filas
	call pinta_pagina2		;47f1   ; pinta_pagina2: C filas de 32 casillas desde HL, a la pagina 2
	ld hl,08300h		;47f4   ; a la pagina 3
	ld c,018h		;47f7
	jp pinta_pagina3		;47f9   ; pinta_pagina3: Y a la 3
fondo_resultado:		; El del resultado
	ld a,004h		;47fc   ; banco 0x04
	call lee_banco		;47fe   ; lee_banco: Deja en 0x8000 los 32 sectores del banco A
	ld a,038h		;4801
	ld (0cd1eh),a		;4803   ; 0xCD1E hoja de letras (su Y), o columnas del mapa
	ld hl,08600h		;4806
	ld c,018h		;4809
	jp pinta_pagina2		;480b   ; pinta_pagina2: C filas de 32 casillas desde HL, a la pagina 2
fondo_elegir:		; El de elegir, que se quedo en 7D00
	ld a,038h		;480e
	ld (0cd1eh),a		;4810   ; 0xCD1E hoja de letras (su Y), o columnas del mapa
	ld hl,07d00h		;4813   ; 0x7D00 bateador o bola golpeada: marcas
	ld c,018h		;4816
	jp pinta_pagina2		;4818   ; pinta_pagina2: C filas de 32 casillas desde HL, a la pagina 2
pinta_pagina2:		; C filas de 32 casillas desde HL, a la pagina 2
	exx			;481b   ; cambia de registros
	ld hl,04848h		;481c
	jr pinta_filas		;481f   ; pinta_filas: Con la orden de HL'
pinta_pagina3:		; Y a la 3
	exx			;4821   ; cambia de registros
	ld hl,04857h		;4822
	jr pinta_filas		;4825   ; pinta_filas: Con la orden de HL'
pinta_filas:		; Con la orden de HL'
	ld de,0cd00h		;4827   ; 0xCD00 orden del VDP: X de origen
	ld bc,0000fh		;482a
	ldir		;482d
	exx			;482f   ; cambia de registros
	ex de,hl			;4830
pinta_fila:		; 32 casillas
	ld b,020h		;4831
pinta_fila1:		; Una
	push bc			;4833
	ld a,(de)			;4834
	call casilla		;4835   ; casilla: La casilla A de la hoja, y avanza 8 puntos
	pop bc			;4838
	inc de			;4839
	djnz pinta_fila1		;483a   ; pinta_fila1: Una
	ld a,(0cd06h)		;483c   ; 0xCD06 orden: Y de destino
	add a,008h		;483f
	ld (0cd06h),a		;4841   ; 0xCD06 orden: Y de destino
	dec c			;4844
	jr nz,pinta_fila		;4845   ; pinta_fila: 32 casillas
	ret			;4847

; ----------------------------------------------------------------------
; DATOS vdp_pagina2: Orden del VDP: 8x8 de la pagina 1 a la 2
;   0x4848..0x4857  (15 bytes)
DATA_vdp_pagina2:
	defb 000h,000h,000h,001h,000h,000h,000h,002h,008h,000h,008h,000h,000h,000h,0d0h	; 4848  ...............

; ----------------------------------------------------------------------
; DATOS vdp_pagina3: De la 1 a la 3
;   0x4857..0x4866  (15 bytes)
DATA_vdp_pagina3:
	defb 000h,000h,000h,001h,000h,000h,000h,003h,008h,000h,008h,000h,000h,000h,0d0h	; 4857  ...............

; ======================================================================
; CODIGO 0x4866..0x4995  (303 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== TEXTOS Y CIFRAS =====
; ----------------------------------------------------------------------
texto:		; DE = texto hasta un cero, H = X, L = Y
	call letras_menu		;4866   ; letras_menu: Letras copiadas tal cual
	call sitio		;4869   ; sitio: H = X, L = Y, siempre en la pagina 2
texto_letra:		; Una letra
	ld a,(de)			;486c
	inc de			;486d
	or a			;486e
	ret z			;486f
	call letra		;4870   ; letra: La letra A
	jr texto_letra		;4873   ; texto_letra: Una letra
texto_n:		; Igual, pero B letras
	call letras_menu		;4875   ; letras_menu: Letras copiadas tal cual
	call sitio		;4878   ; sitio: H = X, L = Y, siempre en la pagina 2
texto_letras:		; B letras seguidas
	push bc			;487b
	ld a,(de)			;487c
	call letra		;487d   ; letra: La letra A
	pop bc			;4880
	inc de			;4881
	djnz texto_letras		;4882   ; texto_letras: B letras seguidas
	ret			;4884
numero2:		; A en dos cifras; las decenas a cero no se pintan
	ld b,0ffh		;4885
numero2_dec:		; Cuantas decenas
	inc b			;4887
	sub 00ah		;4888
	jr nc,numero2_dec		;488a   ; numero2_dec: Cuantas decenas
	add a,00ah		;488c
	push af			;488e
	ld a,b			;488f
	or a			;4890
	jr z,numero2_hueco		;4891   ; numero2_hueco: Deja el hueco
	add a,030h		;4893
	call letra		;4895   ; letra: La letra A
	jr numero2_uni		;4898   ; numero2_uni: Las unidades
numero2_hueco:		; Deja el hueco
	ld a,(0cd04h)		;489a   ; 0xCD04 orden: X de destino
	add a,008h		;489d
	ld (0cd04h),a		;489f   ; 0xCD04 orden: X de destino
numero2_uni:		; Las unidades
	pop af			;48a2
	add a,030h		;48a3
	jp letra		;48a5   ; letra: La letra A
numero3:		; A en tres cifras, sin ceros delante
	ld d,000h		;48a8
	ld b,0ffh		;48aa
numero3_cen:		; Cuantas centenas
	inc b			;48ac
	sub 064h		;48ad
	jr nc,numero3_cen		;48af   ; numero3_cen: Cuantas centenas
	add a,064h		;48b1
	push af			;48b3
	ld a,b			;48b4
	or a			;48b5
	jr z,numero3_hueco		;48b6   ; numero3_hueco: Sin centenas
	ld d,0ffh		;48b8   ; ya ha salido una cifra
	add a,030h		;48ba
	call letra		;48bc   ; letra: La letra A
	jr numero3_dec		;48bf   ; numero3_dec: Las decenas
numero3_hueco:		; Sin centenas
	ld a,(0cd04h)		;48c1   ; 0xCD04 orden: X de destino
	add a,008h		;48c4
	ld (0cd04h),a		;48c6   ; 0xCD04 orden: X de destino
numero3_dec:		; Las decenas
	pop af			;48c9
	ld b,0ffh		;48ca
numero3_dec1:		; Cuantas
	inc b			;48cc
	sub 00ah		;48cd
	jr nc,numero3_dec1		;48cf   ; numero3_dec1: Cuantas
	add a,00ah		;48d1
	push af			;48d3
	ld a,b			;48d4
	or d			;48d5
	jr z,numero3_hueco2		;48d6   ; numero3_hueco2: Tampoco decenas
	ld a,b			;48d8
	add a,030h		;48d9
	call letra		;48db   ; letra: La letra A
	jr numero3_uni		;48de   ; numero3_uni: Las unidades
numero3_hueco2:		; Tampoco decenas
	ld a,(0cd04h)		;48e0   ; 0xCD04 orden: X de destino
	add a,008h		;48e3
	ld (0cd04h),a		;48e5   ; 0xCD04 orden: X de destino
numero3_uni:		; Las unidades
	pop af			;48e8
	add a,030h		;48e9
	jp letra		;48eb   ; letra: La letra A
media:		; HL como media de bateo: un punto y tres cifras
	ld a,02eh		;48ee   ; el punto
	ex de,hl			;48f0
	call letra		;48f1   ; letra: La letra A
	ex de,hl			;48f4
	ld b,0ffh		;48f5
	ld de,00064h		;48f7
	or a			;48fa
media_cen:		; Cuantas centenas
	inc b			;48fb
	sbc hl,de		;48fc
	jr nc,media_cen		;48fe   ; media_cen: Cuantas centenas
	add hl,de			;4900
	push hl			;4901
	ld a,b			;4902
	add a,030h		;4903
	call letra		;4905   ; letra: La letra A
	pop hl			;4908
	ld a,l			;4909
	ld b,0ffh		;490a
media_dec:		; Cuantas decenas
	inc b			;490c
	sub 00ah		;490d
	jr nc,media_dec		;490f   ; media_dec: Cuantas decenas
	add a,00ah		;4911
	push af			;4913
	ld a,b			;4914
	add a,030h		;4915
	call letra		;4917   ; letra: La letra A
	pop af			;491a
	add a,030h		;491b
	jp letra		;491d   ; letra: La letra A
efectividad:		; HL como carreras limpias: una cifra, punto y dos cifras
	ld b,0ffh		;4920
	ld de,00064h		;4922
	or a			;4925
efectividad_cen:		; Las unidades de verdad
	inc b			;4926
	sbc hl,de		;4927
	jr nc,efectividad_cen		;4929   ; efectividad_cen: Las unidades de verdad
	add hl,de			;492b
	push hl			;492c
	ld a,b			;492d
	add a,030h		;492e
	call letra		;4930   ; letra: La letra A
	ld a,02eh		;4933   ; el punto
	call letra		;4935   ; letra: La letra A
	pop hl			;4938
	ld a,l			;4939
	ld b,0ffh		;493a
efectividad_dec:		; La primera decimal
	inc b			;493c
	sub 00ah		;493d
	jr nc,efectividad_dec		;493f   ; efectividad_dec: La primera decimal
	add a,00ah		;4941
	push af			;4943
	ld a,b			;4944
	add a,030h		;4945
	call letra		;4947   ; letra: La letra A
	pop af			;494a
	add a,030h		;494b
	jp letra		;494d   ; letra: La letra A
letra:		; La letra A; de 0x20 a 0x5F y de 0xA0 en adelante, seguidas en la hoja
	cp 060h		;4950
	jr nc,letra_kana		;4952   ; letra_kana: Los katakana
	sub 020h		;4954
	jr casilla		;4956   ; casilla: La casilla A de la hoja, y avanza 8 puntos
letra_kana:		; Los katakana
	sub 060h		;4958
	jr casilla		;495a   ; casilla: La casilla A de la hoja, y avanza 8 puntos
casilla:		; La casilla A de la hoja, y avanza 8 puntos
	ld b,a			;495c
	and 0e0h		;495d   ; la fila, en ocho puntos
	rrca			;495f
	rrca			;4960
	ld c,a			;4961
	ld a,(0cd1eh)		;4962   ; 0xCD1E hoja de letras (su Y), o columnas del mapa
	add a,c			;4965
	ld (0cd02h),a		;4966   ; 0xCD02 orden: Y de origen
	ld a,b			;4969
	add a,a			;496a   ; su columna, por ocho
	add a,a			;496b   ; x4
	add a,a			;496c   ; x8
	ld (0cd00h),a		;496d   ; 0xCD00 orden del VDP: X de origen
	call vdp_orden		;4970   ; vdp_orden: La de CD00
	ld a,(0cd04h)		;4973   ; 0xCD04 orden: X de destino
	add a,008h		;4976
	ld (0cd04h),a		;4978   ; 0xCD04 orden: X de destino
	ret			;497b
letras_menu:		; Letras copiadas tal cual
	exx			;497c   ; cambia de registros
	ld hl,04995h		;497d
	jr letras_pon		;4980   ; letras_pon: La orden de HL' y la hoja 0xD0
letras_marcador:		; Letras sin su fondo
	exx			;4982   ; cambia de registros
	ld hl,049a4h		;4983
letras_pon:		; La orden de HL' y la hoja 0xD0
	ld de,0cd00h		;4986   ; 0xCD00 orden del VDP: X de origen
	ld bc,0000fh		;4989
	ldir		;498c
	ld a,0d0h		;498e
	ld (0cd1eh),a		;4990   ; 0xCD1E hoja de letras (su Y), o columnas del mapa
	exx			;4993   ; cambia de registros
	ret			;4994

; ----------------------------------------------------------------------
; DATOS vdp_letra: Orden del VDP: 8x8, copia rapida (HMMM)
;   0x4995..0x49a4  (15 bytes)
DATA_vdp_letra:
	defb 000h,000h,000h,001h,000h,000h,000h,002h,008h,000h,008h,000h,000h,000h,0d0h	; 4995  ...............

; ----------------------------------------------------------------------
; DATOS vdp_letra2: Igual, saltando el color 0 (LMMM con TIMP)
;   0x49a4..0x49b3  (15 bytes)
DATA_vdp_letra2:
	defb 000h,000h,000h,001h,000h,000h,000h,002h,008h,000h,008h,000h,000h,000h,098h	; 49a4  ...............

; ======================================================================
; CODIGO 0x49b3..0x49d3  (32 bytes)
; ======================================================================


sitio:		; H = X, L = Y, siempre en la pagina 2
	ld a,h			;49b3
	ld h,002h		;49b4
	ld (0cd06h),hl		;49b6   ; 0xCD06 orden: Y de destino
	ld l,a			;49b9
	ld h,000h		;49ba
	ld (0cd04h),hl		;49bc   ; 0xCD04 orden: X de destino
	ret			;49bf

; ----------------------------------------------------------------------
; ===== ROTULOS DE LA VISTA DE CERCA =====
; ----------------------------------------------------------------------
pinta_rotulo:		; El de CC04
	ld a,(0cc04h)		;49c0   ; 0xCC04 que ha pasado; en la vista de cerca, el rotulo
	ld b,a			;49c3
	add a,a			;49c4   ; x15: el tamano de una orden
	add a,a			;49c5   ; x4
	add a,a			;49c6   ; x8
	add a,a			;49c7   ; x16
	sub b			;49c8
	ld c,a			;49c9
	ld b,000h		;49ca
	ld hl,049d3h		;49cc
	add hl,bc			;49cf
	jp vdp_orden_hl		;49d0   ; vdp_orden_hl: La de HL

; ----------------------------------------------------------------------
; DATOS vdp_rotulo: Seis ordenes del VDP: strike, bola, base por bolas,
;   pelotazo, eliminado y pausa
;   0x49d3..0x4a2d  (90 bytes)
DATA_vdp_rotulo:
	defb 030h,000h,0b0h,001h,058h,000h,050h,002h,050h,000h,010h,000h,000h,000h,098h	; 49d3  0...X.P.P......
	defb 000h,000h,0b0h,001h,068h,000h,050h,002h,030h,000h,010h,000h,000h,000h,098h	; 49e2  ....h.P.0......
	defb 000h,000h,0c0h,001h,050h,000h,050h,002h,060h,000h,010h,000h,000h,000h,098h	; 49f1  ....P.P.`......
	defb 0a0h,000h,0a0h,001h,050h,000h,050h,002h,060h,000h,010h,000h,000h,000h,098h	; 4a00  ....P.P.`......
	defb 080h,000h,0b0h,001h,068h,000h,050h,002h,030h,000h,010h,000h,000h,000h,098h	; 4a0f  ....h.P.0......
	defb 000h,000h,0a0h,001h,060h,000h,050h,002h,040h,000h,010h,000h,000h,000h,098h	; 4a1e  ....`.P.@......

; ======================================================================
; CODIGO 0x4a2d..0x4a33  (6 bytes)
; ======================================================================


borra_rotulo:		; Repone el fondo que habia debajo
	ld hl,04a33h		;4a2d
	jp vdp_orden_hl		;4a30   ; vdp_orden_hl: La de HL

; ----------------------------------------------------------------------
; DATOS vdp_borra_rotulo: Orden del VDP
;   0x4a33..0x4a42  (15 bytes)
DATA_vdp_borra_rotulo:
	defb 0a0h,000h,0c0h,001h,050h,000h,050h,002h,060h,000h,010h,000h,000h,000h,0d0h	; 4a33  ....P.P.`......

; ======================================================================
; CODIGO 0x4a42..0x4a83  (65 bytes)
; ======================================================================


letrero_jonron:		; Sprites al doble de tamano y el letrero en la ficha 0
	di			;4a42
	ld bc,(00007h)		;4a43   ; 0x0007 el puerto del VDP
	inc c			;4a47
	ld a,(0f3e0h)		;4a48   ; 0xF3E0 copia de R#1
	or 001h		;4a4b   ; R#1, bit 0: sprites ampliados
	ld (0f3e0h),a		;4a4d   ; 0xF3E0 copia de R#1
	out (c),a		;4a50
	ld a,081h		;4a52   ; R#1
	out (c),a		;4a54
	ei			;4a56
	ld ix,07d00h		;4a57   ; 0x7D00 bateador o bola golpeada: marcas
	set 0,(ix+000h)		;4a5b   ; se ve
	ld hl,04a83h		;4a5f
	ld (ix+002h),l		;4a62   ; +0x02 lista de sprites (bajo)
	ld (ix+003h),h		;4a65   ; +0x03 lista de sprites (alto)
	ld hl,(0cd20h)		;4a68   ; 0xCD20 camara: Y, fraccion
	ld bc,01200h		;4a6b   ; Y: 0x12 por debajo de la camara
	add hl,bc			;4a6e
	ld (ix+004h),l		;4a6f   ; +0x04 Y, fraccion
	ld (ix+005h),h		;4a72   ; +0x05 Y
	ld hl,(0cd22h)		;4a75   ; 0xCD22 camara: X, fraccion
	ld bc,02000h		;4a78   ; X: 0x20 a la derecha
	add hl,bc			;4a7b
	ld (ix+006h),l		;4a7c   ; +0x06 X, fraccion
	ld (ix+007h),h		;4a7f   ; +0x07 X
	ret			;4a82

; ----------------------------------------------------------------------
; DATOS fig_jonron: Dieciseis sprites en dos filas: Y, X, patron y color
;   0x4a83..0x4ac4  (65 bytes)
DATA_fig_jonron:
	defb 010h,000h,088h,000h,00ah,000h,0a8h,004h,00ah,000h,0c8h,008h,00ah,000h,0e8h,00ch	; 4a83  ................
	defb 00ah,000h,008h,010h,00ah,000h,028h,014h,00ah,000h,048h,018h,00ah,000h,068h,01ch	; 4a93  ......(...H...h.
	defb 00ah,020h,088h,020h,00ah,020h,0a8h,024h,00ah,020h,0c8h,028h,00ah,020h,0e8h,02ch	; 4aa3  . . . .$. .(. .,
	defb 00ah,020h,008h,030h,00ah,020h,028h,034h,00ah,020h,048h,038h,00ah,020h,068h,03ch	; 4ab3  . .0. (4. H8. h<
	defb 00ah	; 4ac3

; ======================================================================
; CODIGO 0x4ac4..0x4aef  (43 bytes)
; ======================================================================


sprites_normales:		; Quita la ampliacion
	di			;4ac4
	ld bc,(00007h)		;4ac5   ; 0x0007 el puerto del VDP
	inc c			;4ac9
	ld a,(0f3e0h)		;4aca   ; 0xF3E0 copia de R#1
	and 0feh		;4acd
	ld (0f3e0h),a		;4acf   ; 0xF3E0 copia de R#1
	out (c),a		;4ad2
	ld a,081h		;4ad4   ; R#1
	out (c),a		;4ad6
	ei			;4ad8
	ret			;4ad9
pinta_kmh:		; Los km/h del lanzamiento
	call letras_marcador		;4ada   ; letras_marcador: Letras sin su fondo
	ld hl,06468h		;4add   ; X = 100, Y = 104
	call sitio		;4ae0   ; sitio: H = X, L = Y, siempre en la pagina 2
	ld a,(07dd1h)		;4ae3   ; la fuerza de la bola
	call numero3		;4ae6   ; numero3: A en tres cifras, sin ceros delante
	ld de,04aefh		;4ae9
	jp texto_letra		;4aec   ; texto_letra: Una letra

; ----------------------------------------------------------------------
; DATOS t_kmh: "KM/H"
;   0x4aef..0x4af4  (5 bytes)
DATA_t_kmh:
	defb 04bh,04dh,02fh,048h,000h	; 4aef

; ======================================================================
; CODIGO 0x4af4..0x4afa  (6 bytes)
; ======================================================================


borra_kmh:		; Repone el fondo
	ld hl,04afah		;4af4
	jp vdp_orden_hl		;4af7   ; vdp_orden_hl: La de HL

; ----------------------------------------------------------------------
; DATOS vdp_borra_kmh: Orden del VDP
;   0x4afa..0x4b09  (15 bytes)
DATA_vdp_borra_kmh:
	defb 0a0h,000h,0c0h,001h,050h,000h,060h,002h,060h,000h,010h,000h,000h,000h,0d0h	; 4afa  ....P.`.`......

; ======================================================================
; CODIGO 0x4b09..0x4c1a  (273 bytes)
; ======================================================================


marcador:		; B, jonrones por dos; P, eliminados; y los puntos de S, B y O
	call letras_marcador		;4b09   ; letras_marcador: Letras sin su fondo
	ld hl,00858h		;4b0c   ; X = 8, Y = 88
	call sitio		;4b0f   ; sitio: H = X, L = Y, siempre en la pagina 2
	ld a,042h		;4b12   ; B
	call letra		;4b14   ; letra: La letra A
	ld a,(0cc0ah)		;4b17   ; 0xCC0A jonrones
	add a,a			;4b1a   ; cada jonron vale dos
	call numero2		;4b1b   ; numero2: A en dos cifras
	ld hl,00860h		;4b1e   ; X = 8, Y = 96
	call sitio		;4b21   ; sitio: H = X, L = Y, siempre en la pagina 2
	ld a,050h		;4b24   ; P
	call letra		;4b26   ; letra: La letra A
	ld a,(0cc0bh)		;4b29   ; 0xCC0B eliminados
	call numero2		;4b2c   ; numero2: A en dos cifras
	ld hl,00870h		;4b2f   ; X = 8, Y = 112
	call sitio		;4b32   ; sitio: H = X, L = Y, siempre en la pagina 2
	ld a,053h		;4b35   ; S: strikes
	call letra		;4b37   ; letra: La letra A
	ld a,(0cc07h)		;4b3a   ; 0xCC07 strikes
	call marcador_puntos		;4b3d   ; marcador_puntos: A puntos seguidos
	ld hl,00878h		;4b40   ; X = 8, Y = 120
	call sitio		;4b43   ; sitio: H = X, L = Y, siempre en la pagina 2
	ld a,042h		;4b46   ; B: bolas
	call letra		;4b48   ; letra: La letra A
	ld a,(0cc08h)		;4b4b   ; 0xCC08 bolas
	call marcador_puntos		;4b4e   ; marcador_puntos: A puntos seguidos
	ld hl,00880h		;4b51   ; X = 8, Y = 128
	call sitio		;4b54   ; sitio: H = X, L = Y, siempre en la pagina 2
	ld a,04fh		;4b57   ; O: eliminados, siempre a cero
	call letra		;4b59   ; letra: La letra A
	ld a,(0cc09h)		;4b5c   ; 0xCC09 eliminados del marcador: siempre 0
	jr marcador_puntos		;4b5f   ; marcador_puntos: A puntos seguidos
marcador_puntos:		; A puntos seguidos
	or a			;4b61
	ret z			;4b62
	ld b,a			;4b63
marcador_punto:		; Uno
	push bc			;4b64
	ld a,0a0h		;4b65   ; el circulo
	call letra		;4b67   ; letra: La letra A
	pop bc			;4b6a
	djnz marcador_punto		;4b6b   ; marcador_punto: Uno
	ret			;4b6d
fichas:		; Los datos de los dos a cada lado
	call letras_marcador		;4b6e   ; letras_marcador: Letras sin su fondo
	call ficha_bateador		;4b71   ; ficha_bateador: Equipo, nombre, media y jonrones
	jp ficha_lanzador		;4b74   ; ficha_lanzador: Equipo, nombre y carreras limpias
ficha_bateador:		; Equipo, nombre, media y jonrones
	ld hl,01098h		;4b77   ; X = 16, Y = 152
	call sitio		;4b7a   ; sitio: H = X, L = Y, siempre en la pagina 2
	ld a,(0cc19h)		;4b7d   ; 0xCC19 bateador: equipo
	call equipo		;4b80   ; equipo: Las dos letras del equipo A, entre guiones
	ld hl,010a8h		;4b83   ; X = 16, Y = 168
	call sitio		;4b86   ; sitio: H = X, L = Y, siempre en la pagina 2
	ld de,0cc14h		;4b89   ; 0xCC14 bateador: nombre (5 letras)
	ld b,005h		;4b8c   ; 5 letras
	call texto_letras		;4b8e   ; texto_letras: B letras seguidas
	ld hl,010b8h		;4b91   ; X = 16, Y = 184
	call sitio		;4b94   ; sitio: H = X, L = Y, siempre en la pagina 2
	ld hl,(0cc1eh)		;4b97   ; 0xCC1E bateador: media
	call media		;4b9a   ; media: HL como media de bateo
	ld hl,010c8h		;4b9d   ; X = 16, Y = 200
	call sitio		;4ba0   ; sitio: H = X, L = Y, siempre en la pagina 2
	ld a,048h		;4ba3   ; H y R: jonrones
	call letra		;4ba5   ; letra: La letra A
	ld a,052h		;4ba8   ; letra 0x52
	call letra		;4baa   ; letra: La letra A
	ld a,(0cc1bh)		;4bad   ; 0xCC1B bateador: jonrones
	jp numero2		;4bb0   ; numero2: A en dos cifras
ficha_lanzador:		; Equipo, nombre y carreras limpias
	ld hl,0c898h		;4bb3   ; X = 200, Y = 152
	call sitio		;4bb6   ; sitio: H = X, L = Y, siempre en la pagina 2
	ld a,(0cc29h)		;4bb9   ; 0xCC29 lanzador: equipo
	call equipo		;4bbc   ; equipo: Las dos letras del equipo A, entre guiones
	ld hl,0c8a8h		;4bbf   ; X = 200, Y = 168
	call sitio		;4bc2   ; sitio: H = X, L = Y, siempre en la pagina 2
	ld de,0cc24h		;4bc5   ; 0xCC24 lanzador: nombre (5 letras)
	ld b,005h		;4bc8   ; 5 letras
	call texto_letras		;4bca   ; texto_letras: B letras seguidas
	ld hl,0c8b8h		;4bcd   ; X = 200, Y = 184
	call sitio		;4bd0   ; sitio: H = X, L = Y, siempre en la pagina 2
	ld a,045h		;4bd3   ; E
	call letra		;4bd5   ; letra: La letra A
	ld hl,(0cc30h)		;4bd8   ; 0xCC30 lanzador: carreras limpias
	jp efectividad		;4bdb   ; efectividad: HL como carreras limpias
equipo:		; Las dos letras del equipo A, entre guiones
	push af			;4bde
	ld a,02dh		;4bdf   ; letra 0x2D
	call letra		;4be1   ; letra: La letra A
	pop af			;4be4
	add a,a			;4be5   ; x2: dos letras por equipo
	ld c,a			;4be6
	ld b,000h		;4be7
	ld hl,07671h		;4be9
	add hl,bc			;4bec
	ld a,(hl)			;4bed
	push hl			;4bee
	call letra		;4bef   ; letra: La letra A
	pop hl			;4bf2
	inc hl			;4bf3
	ld a,(hl)			;4bf4   ; los de una sola letra no llevan segunda
	cp 020h		;4bf5
	call nz,letra		;4bf7   ; letra: La letra A
	ld a,02dh		;4bfa
	jp letra		;4bfc   ; letra: La letra A

; ----------------------------------------------------------------------
; ===== LAS LISTAS =====
; ----------------------------------------------------------------------
lista_bateadores:		; La cabecera y las 30 lineas
	ld hl,02000h		;4bff   ; X = 32, Y = 0
	ld de,04c1ah		;4c02
	call texto		;4c05   ; texto: DE = texto hasta un cero, H = X, L = Y
	ld a,008h		;4c08
	ld (0cd06h),a		;4c0a   ; 0xCD06 orden: Y de destino
	ld hl,071f1h		;4c0d
	ld b,01eh		;4c10
lista_bateador:		; Una linea
	push bc			;4c12
	call linea_bateador		;4c13   ; linea_bateador: Nombre, equipo, lado, jonrones y media
	pop bc			;4c16
	djnz lista_bateador		;4c17   ; lista_bateador: Una linea
	ret			;4c19

; ----------------------------------------------------------------------
; DATOS t_bateador: "BATTER ｦ ｴﾗﾝﾃﾞｸﾀﾞｻｲ｡": elige bateador
;   0x4c1a..0x4c2f  (21 bytes)
DATA_t_bateador:
	defb 042h,041h,054h,054h,045h,052h,020h,0a6h,020h,0b4h,0d7h,0ddh,0c3h,0deh,0b8h,0c0h	; 4c1a  BATTER . .......
	defb 0deh,0bbh,0b2h,0a1h,000h	; 4c2a

; ======================================================================
; CODIGO 0x4c2f..0x4cc8  (153 bytes)
; ======================================================================


linea_bateador:		; Nombre, equipo, lado, jonrones y media; y baja ocho puntos
	call lb_nombre		;4c2f   ; lb_nombre: Cinco letras
	call lb_equipo		;4c32   ; lb_equipo: Sus dos letras
	call lb_lado		;4c35   ; lb_lado: Derecho, zurdo o los dos
	call lb_jonrones		;4c38   ; lb_jonrones: Los jonrones
	call lb_salta		;4c3b   ; lb_salta: Dos bytes que no se ensenan
	call lb_media		;4c3e   ; lb_media: La media
	ld a,(0cd06h)		;4c41   ; 0xCD06 orden: Y de destino
	add a,008h		;4c44
	ld (0cd06h),a		;4c46   ; 0xCD06 orden: Y de destino
	ret			;4c49
lb_nombre:		; Cinco letras
	ld a,030h		;4c4a
	ld (0cd04h),a		;4c4c   ; 0xCD04 orden: X de destino
	ld b,005h		;4c4f   ; 5 letras
	ex de,hl			;4c51
	call texto_letras		;4c52   ; texto_letras: B letras seguidas
	ex de,hl			;4c55
	ret			;4c56
lb_equipo:		; Sus dos letras
	ld a,060h		;4c57
	ld (0cd04h),a		;4c59   ; 0xCD04 orden: X de destino
	push hl			;4c5c
	ld a,(hl)			;4c5d
	add a,a			;4c5e   ; x2
	ld c,a			;4c5f
	ld b,000h		;4c60
	ld hl,07671h		;4c62
	add hl,bc			;4c65
	ex de,hl			;4c66
	ld b,002h		;4c67   ; 2 letras
	call texto_letras		;4c69   ; texto_letras: B letras seguidas
	pop hl			;4c6c
	inc hl			;4c6d
	ret			;4c6e
lb_lado:		; Derecho, zurdo o los dos
	ld a,078h		;4c6f
	ld (0cd04h),a		;4c71   ; 0xCD04 orden: X de destino
	push hl			;4c74
	ld a,(hl)			;4c75
	and 003h		;4c76
	cp 002h		;4c78
	jr z,lb_ambos		;4c7a   ; lb_ambos: S
	add a,0a2h		;4c7c
	jr lb_pinta		;4c7e   ; lb_pinta: La letra
lb_ambos:		; S: batea por los dos lados
	ld a,053h		;4c80   ; letra 0x53
lb_pinta:		; La letra
	call letra		;4c82   ; letra: La letra A
	pop hl			;4c85
	inc hl			;4c86
	ret			;4c87
lb_jonrones:		; Los jonrones
	ld a,0b0h		;4c88
	ld (0cd04h),a		;4c8a   ; 0xCD04 orden: X de destino
	push hl			;4c8d
	ld a,(hl)			;4c8e
	call numero2		;4c8f   ; numero2: A en dos cifras
	pop hl			;4c92
	inc hl			;4c93
	ret			;4c94
lb_salta:		; Dos bytes que no se ensenan
	inc hl			;4c95
	inc hl			;4c96
	ret			;4c97
lb_media:		; La media
	ld a,088h		;4c98
	ld (0cd04h),a		;4c9a   ; 0xCD04 orden: X de destino
	push hl			;4c9d
	ld a,(hl)			;4c9e
	inc hl			;4c9f
	ld h,(hl)			;4ca0
	ld l,a			;4ca1
	call media		;4ca2   ; media: HL como media de bateo
	pop hl			;4ca5
	inc hl			;4ca6
	inc hl			;4ca7
	inc hl			;4ca8
	inc hl			;4ca9
	inc hl			;4caa
	inc hl			;4cab
	ret			;4cac
lista_lanzadores:		; Igual para los lanzadores
	ld hl,02000h		;4cad   ; X = 32, Y = 0
	ld de,04cc8h		;4cb0
	call texto		;4cb3   ; texto: DE = texto hasta un cero, H = X, L = Y
	ld a,008h		;4cb6
	ld (0cd06h),a		;4cb8   ; 0xCD06 orden: Y de destino
	ld hl,073f1h		;4cbb
	ld b,01eh		;4cbe
lista_lanzador:		; Una linea
	push bc			;4cc0
	call linea_lanzador		;4cc1   ; linea_lanzador: Nombre, equipo, brazo, km/h, sus curvas, la caida y la efectividad
	pop bc			;4cc4
	djnz lista_lanzador		;4cc5   ; lista_lanzador: Una linea
	ret			;4cc7

; ----------------------------------------------------------------------
; DATOS t_lanzador: "PITCHER ｦ ｴﾗﾝﾃﾞｸﾀﾞｻｲ｡": elige lanzador
;   0x4cc8..0x4cde  (22 bytes)
DATA_t_lanzador:
	defb 050h,049h,054h,043h,048h,045h,052h,020h,0a6h,020h,0b4h,0d7h,0ddh,0c3h,0deh,0b8h	; 4cc8  PITCHER . ......
	defb 0c0h,0deh,0bbh,0b2h,0a1h,000h	; 4cd8

; ======================================================================
; CODIGO 0x4cde..0x4da6  (200 bytes)
; ======================================================================


linea_lanzador:		; Nombre, equipo, brazo, km/h, sus curvas, la caida y la efectividad
	call ll_nombre		;4cde   ; ll_nombre: Cinco letras
	call ll_equipo		;4ce1   ; ll_equipo: Sus dos letras
	call ll_brazo		;4ce4   ; ll_brazo: Diestro o zurdo, y si lanza de lado
	call ll_kmh		;4ce7   ; ll_kmh: La velocidad
	call ll_salta		;4cea   ; ll_salta: Un byte que no se ensena
	call ll_curva1		;4ced   ; ll_curva1: La curva hacia la derecha
	call ll_curva2		;4cf0   ; ll_curva2: Y hacia la izquierda
	call ll_caida		;4cf3   ; ll_caida: La que cae
	call ll_efectividad		;4cf6   ; ll_efectividad: Las carreras limpias
	ld a,(0cd06h)		;4cf9   ; 0xCD06 orden: Y de destino
	add a,008h		;4cfc
	ld (0cd06h),a		;4cfe   ; 0xCD06 orden: Y de destino
	ret			;4d01
ll_nombre:		; Cinco letras
	ld a,010h		;4d02
	ld (0cd04h),a		;4d04   ; 0xCD04 orden: X de destino
	ld b,005h		;4d07   ; 5 letras
	ex de,hl			;4d09
	call texto_letras		;4d0a   ; texto_letras: B letras seguidas
	ex de,hl			;4d0d
	ret			;4d0e
ll_equipo:		; Sus dos letras
	ld a,040h		;4d0f
	ld (0cd04h),a		;4d11   ; 0xCD04 orden: X de destino
	push hl			;4d14
	ld a,(hl)			;4d15
	add a,a			;4d16   ; x2
	ld c,a			;4d17
	ld b,000h		;4d18
	ld hl,07671h		;4d1a
	add hl,bc			;4d1d
	ex de,hl			;4d1e
	ld b,002h		;4d1f   ; 2 letras
	call texto_letras		;4d21   ; texto_letras: B letras seguidas
	pop hl			;4d24
	inc hl			;4d25
	ret			;4d26
ll_brazo:		; Diestro o zurdo, y si lanza de lado
	ld a,058h		;4d27
	ld (0cd04h),a		;4d29   ; 0xCD04 orden: X de destino
	push hl			;4d2c
	ld a,(hl)			;4d2d
	push af			;4d2e
	and 001h		;4d2f
	add a,0a2h		;4d31
	call letra		;4d33   ; letra: La letra A
	pop af			;4d36
	and 002h		;4d37
	jr z,ll_brazo2		;4d39   ; ll_brazo2: Por arriba
	ld a,0a5h		;4d3b   ; de lado
	call letra		;4d3d   ; letra: La letra A
ll_brazo2:		; Por arriba
	pop hl			;4d40
	inc hl			;4d41
	ret			;4d42
ll_kmh:		; La velocidad
	ld a,098h		;4d43
	ld (0cd04h),a		;4d45   ; 0xCD04 orden: X de destino
	push hl			;4d48
	ld a,(hl)			;4d49
	call numero3		;4d4a   ; numero3: A en tres cifras, sin ceros delante
	pop hl			;4d4d
	inc hl			;4d4e
	ret			;4d4f
ll_salta:		; Un byte que no se ensena
	inc hl			;4d50
	ret			;4d51
ll_curva1:		; La curva hacia la derecha
	ld a,0b8h		;4d52
	ld (0cd04h),a		;4d54   ; 0xCD04 orden: X de destino
	push hl			;4d57
	ld a,(hl)			;4d58
	call numero2		;4d59   ; numero2: A en dos cifras
	pop hl			;4d5c
	inc hl			;4d5d
	ret			;4d5e
ll_curva2:		; Y hacia la izquierda
	ld a,0d0h		;4d5f
	ld (0cd04h),a		;4d61   ; 0xCD04 orden: X de destino
	push hl			;4d64
	ld a,(hl)			;4d65
	call numero2		;4d66   ; numero2: A en dos cifras
	pop hl			;4d69
	inc hl			;4d6a
	ret			;4d6b
ll_caida:		; La que cae
	ld a,0e8h		;4d6c
	ld (0cd04h),a		;4d6e   ; 0xCD04 orden: X de destino
	push hl			;4d71
	ld a,(hl)			;4d72
	call numero2		;4d73   ; numero2: A en dos cifras
	pop hl			;4d76
	inc hl			;4d77
	ret			;4d78
ll_efectividad:		; Las carreras limpias
	ld a,070h		;4d79
	ld (0cd04h),a		;4d7b   ; 0xCD04 orden: X de destino
	push hl			;4d7e
	ld a,(hl)			;4d7f
	inc hl			;4d80
	ld h,(hl)			;4d81
	ld l,a			;4d82
	call efectividad		;4d83   ; efectividad: HL como carreras limpias
	pop hl			;4d86
	inc hl			;4d87
	inc hl			;4d88
	inc hl			;4d89
	inc hl			;4d8a
	ret			;4d8b

; ----------------------------------------------------------------------
; ===== MARCAS =====
; ----------------------------------------------------------------------
marca_modo:		; Invierte los colores del modo elegido: otra vez y se quita
	ld hl,04da6h		;4d8c
	ld de,0cd00h		;4d8f   ; 0xCD00 orden del VDP: X de origen
	ld bc,0000fh		;4d92
	ldir		;4d95
	ld a,(0cc01h)		;4d97   ; 0xCC01 modo: 0 batear, 1 lanzar, 2 dos jugadores, 3 demostracion
	add a,a			;4d9a   ; 16 puntos por linea
	add a,a			;4d9b   ; x4
	add a,a			;4d9c   ; x8
	add a,a			;4d9d   ; x16
	add a,068h		;4d9e
	ld (0cd06h),a		;4da0   ; 0xCD06 orden: Y de destino
	jp vdp_orden		;4da3   ; vdp_orden: La de CD00

; ----------------------------------------------------------------------
; DATOS vdp_modo: Orden del VDP: un rectangulo en XOR (LMMV)
;   0x4da6..0x4db5  (15 bytes)
DATA_vdp_modo:
	defb 000h,000h,0e0h,001h,068h,000h,000h,003h,008h,000h,008h,000h,000h,000h,093h	; 4da6  ....h..........

; ======================================================================
; CODIGO 0x4db5..0x4dcf  (26 bytes)
; ======================================================================


marca_estadio:		; La del estadio
	ld hl,04dcfh		;4db5
	ld de,0cd00h		;4db8   ; 0xCD00 orden del VDP: X de origen
	ld bc,0000fh		;4dbb
	ldir		;4dbe
	ld a,(0cc03h)		;4dc0   ; 0xCC03 estadio: 0 Dome, 1 Aozora
	or a			;4dc3
	jp z,vdp_orden		;4dc4   ; vdp_orden: La de CD00
	add a,0a0h		;4dc7   ; el segundo, 0xA0 puntos a la derecha
	ld (0cd04h),a		;4dc9   ; 0xCD04 orden: X de destino
	jp vdp_orden		;4dcc   ; vdp_orden: La de CD00

; ----------------------------------------------------------------------
; DATOS vdp_estadio: Orden del VDP
;   0x4dcf..0x4dde  (15 bytes)
DATA_vdp_estadio:
	defb 000h,000h,0e0h,001h,030h,000h,088h,002h,008h,000h,008h,000h,000h,000h,093h	; 4dcf  ....0..........

; ======================================================================
; CODIGO 0x4dde..0x4df7  (25 bytes)
; ======================================================================


marca_bateador:		; La linea del bateador elegido
	ld hl,04df7h		;4dde
	ld de,0cd00h		;4de1   ; 0xCD00 orden del VDP: X de origen
	ld bc,0000fh		;4de4
	ldir		;4de7
	ld a,(0cc0ch)		;4de9   ; 0xCC0C bateador: cual (0 a 29)
	add a,a			;4dec   ; x2
	add a,a			;4ded   ; x4
	add a,a			;4dee   ; x8
	add a,007h		;4def
	ld (0cd06h),a		;4df1   ; 0xCD06 orden: Y de destino
	jp vdp_orden		;4df4   ; vdp_orden: La de CD00

; ----------------------------------------------------------------------
; DATOS vdp_marca1: Orden del VDP
;   0x4df7..0x4e06  (15 bytes)
DATA_vdp_marca1:
	defb 000h,000h,000h,000h,028h,000h,000h,002h,0a0h,000h,009h,000h,00dh,000h,083h	; 4df7  ....(..........

; ======================================================================
; CODIGO 0x4e06..0x4e1f  (25 bytes)
; ======================================================================


marca_lanzador:		; La del lanzador
	ld hl,04e1fh		;4e06
	ld de,0cd00h		;4e09   ; 0xCD00 orden del VDP: X de origen
	ld bc,0000fh		;4e0c
	ldir		;4e0f
	ld a,(0cc0dh)		;4e11   ; 0xCC0D lanzador: cual (0 a 29)
	add a,a			;4e14   ; x2
	add a,a			;4e15   ; x4
	add a,a			;4e16   ; x8
	add a,007h		;4e17
	ld (0cd06h),a		;4e19   ; 0xCD06 orden: Y de destino
	jp vdp_orden		;4e1c   ; vdp_orden: La de CD00

; ----------------------------------------------------------------------
; DATOS vdp_marca2: Orden del VDP
;   0x4e1f..0x4e2e  (15 bytes)
DATA_vdp_marca2:
	defb 000h,000h,000h,000h,008h,000h,000h,002h,0f8h,000h,009h,000h,00dh,000h,083h	; 4e1f  ...............

; ======================================================================
; CODIGO 0x4e2e..0x4ea2  (116 bytes)
; ======================================================================


textos_resultado:		; El nombre de quien juega y si gana, y lo que viene
	ld de,0cc14h		;4e2e   ; 0xCC14 bateador: nombre (5 letras)
	ld a,(0cc01h)		;4e31   ; 0xCC01 modo: 0 batear, 1 lanzar, 2 dos jugadores, 3 demostracion
	and 001h		;4e34   ; modos 0 y 2, quien batea; 1 y 3, quien lanza
	jr z,textos_nombre		;4e36   ; textos_nombre: Su nombre
	ld de,0cc24h		;4e38   ; 0xCC24 lanzador: nombre (5 letras)
textos_nombre:		; Su nombre
	ld hl,06028h		;4e3b   ; X = 96, Y = 40
	ld b,005h		;4e3e   ; 5 letras
	call texto_n		;4e40   ; texto_n: Igual, pero B letras
	ld hl,0a028h		;4e43   ; X = 160, Y = 40
	call sitio		;4e46   ; sitio: H = X, L = Y, siempre en la pagina 2
	ld de,04ea2h		;4e49
	ld a,(0cc02h)		;4e4c   ; 0: gana
	or a			;4e4f
	jr z,textos_gana		;4e50   ; textos_gana: Con dos jugadores no viene nadie mas
	ld de,04ea7h		;4e52
textos_gana:		; Con dos jugadores no viene nadie mas
	call texto_letra		;4e55   ; texto_letra: Una letra
	ld a,(0cc01h)		;4e58   ; 0xCC01 modo: 0 batear, 1 lanzar, 2 dos jugadores, 3 demostracion
	cp 002h		;4e5b
	jr nz,textos_sigue		;4e5d   ; textos_sigue: Continua o se acaba
	ld a,0ffh		;4e5f
	ld (0cc02h),a		;4e61   ; 0xCC02 resultado: 0 ha ganado, 0xFF ha perdido, 0x1E ha ganado a los 30
textos_sigue:		; Continua o se acaba; y si se ha ganado a los 30, un mensaje
	ld hl,04eceh		;4e64
	ld de,0cd00h		;4e67   ; 0xCD00 orden del VDP: X de origen
	ld bc,0000fh		;4e6a
	ldir		;4e6d
	ld a,0d0h		;4e6f
	ld (0cd1eh),a		;4e71   ; 0xCD1E hoja de letras (su Y), o columnas del mapa
	ld hl,06078h		;4e74   ; X = 96, Y = 120
	call sitio		;4e77   ; sitio: H = X, L = Y, siempre en la pagina 2
	ld de,04each		;4e7a
	ld a,(0cc02h)		;4e7d   ; 0xCC02 resultado: 0 ha ganado, 0xFF ha perdido, 0x1E ha ganado a los 30
	or a			;4e80
	jr z,textos_fin		;4e81   ; textos_fin: La ultima linea
	ld de,04eb4h		;4e83
	cp 01eh		;4e86   ; 0x1E: ha ganado a todos
	jr nz,textos_fin		;4e88   ; textos_fin: La ultima linea
	ld hl,05078h		;4e8a   ; X = 80, Y = 120
	call sitio		;4e8d   ; sitio: H = X, L = Y, siempre en la pagina 2
	ld de,04ebbh		;4e90
	call texto_letra		;4e93   ; texto_letra: Una letra
	ld hl,05084h		;4e96   ; X = 80, Y = 132
	call sitio		;4e99   ; sitio: H = X, L = Y, siempre en la pagina 2
	ld de,04ec6h		;4e9c
textos_fin:		; La ultima linea
	jp texto_letra		;4e9f   ; texto_letra: Una letra

; ----------------------------------------------------------------------
; DATOS t_gana: "ﾉ ｶﾁ": gana
;   0x4ea2..0x4ea7  (5 bytes)
DATA_t_gana:
	defb 0c9h,020h,0b6h,0c1h,000h	; 4ea2

; ----------------------------------------------------------------------
; DATOS t_pierde: "ﾉ ﾏｹ": pierde
;   0x4ea7..0x4eac  (5 bytes)
DATA_t_pierde:
	defb 0c9h,020h,0cfh,0b9h,000h	; 4ea7

; ----------------------------------------------------------------------
; DATOS t_sigue: "ﾂﾂﾞｷﾏｽ｡": continua
;   0x4eac..0x4eb4  (8 bytes)
DATA_t_sigue:
	defb 0c2h,0c2h,0deh,0b7h,0cfh,0bdh,0a1h,000h	; 4eac  ........

; ----------------------------------------------------------------------
; DATOS t_acaba: "ｵﾜﾘﾏｽ｡": se acabo
;   0x4eb4..0x4ebb  (7 bytes)
DATA_t_acaba:
	defb 0b5h,0dch,0d8h,0cfh,0bdh,0a1h,000h	; 4eb4

; ----------------------------------------------------------------------
; DATOS t_pennant: "'ﾍﾟﾅﾝﾄﾚ-ｽ'": el campeonato, en el cartucho Family Stadium
;   0x4ebb..0x4ec6  (11 bytes)
DATA_t_pennant:
	defb 027h,0cdh,0dfh,0c5h,0ddh,0c4h,0dah,02dh,0bdh,027h,000h	; 4ebb  '......-.'.

; ----------------------------------------------------------------------
; DATOS t_pennant2: "ﾓ ｶｯﾃﾈ｡": ganalo tambien
;   0x4ec6..0x4ece  (8 bytes)
DATA_t_pennant2:
	defb 0d3h,020h,0b6h,0afh,0c3h,0c8h,0a1h,000h	; 4ec6  . ......

; ----------------------------------------------------------------------
; DATOS vdp_texto: Orden del VDP: letras, saltando el color 0
;   0x4ece..0x4edd  (15 bytes)
DATA_vdp_texto:
	defb 000h,000h,000h,001h,000h,000h,000h,002h,008h,000h,008h,000h,000h,000h,093h	; 4ece  ...............

; ======================================================================
; CODIGO 0x4edd..0x4f73  (150 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL CAMPO =====
; ----------------------------------------------------------------------
campo_cerca:		; La parte del campo desde la que empieza la vista de lejos
	ld a,(0cc03h)		;4edd   ; 0xCC03 estadio: 0 Dome, 1 Aozora
	add a,002h		;4ee0
	call lee_banco		;4ee2   ; lee_banco: Deja en 0x8000 los 32 sectores del banco A
	ld hl,02022h		;4ee5   ; fila 0x22, columna 0x20
	ld (0cd30h),hl		;4ee8   ; 0xCD30 primera fila que se pinta
	ld a,020h		;4eeb
	ld (0cd1eh),a		;4eed   ; 0xCD1E hoja de letras (su Y), o columnas del mapa
	jp pinta_mapa		;4ef0   ; pinta_mapa: Casillas del campo desde la fila CD30 y la columna CD31, CD1E columnas
campo_lejos:		; Tres columnas mas a cada lado
	ld hl,01d22h		;4ef3
	ld (0cd30h),hl		;4ef6   ; 0xCD30 primera fila que se pinta
	ld a,003h		;4ef9
	ld (0cd1eh),a		;4efb   ; 0xCD1E hoja de letras (su Y), o columnas del mapa
	call pinta_mapa		;4efe   ; pinta_mapa: Casillas del campo desde la fila CD30 y la columna CD31, CD1E columnas
	ld hl,04022h		;4f01
	ld (0cd30h),hl		;4f04   ; 0xCD30 primera fila que se pinta
	ld a,003h		;4f07
	ld (0cd1eh),a		;4f09   ; 0xCD1E hoja de letras (su Y), o columnas del mapa
	jp pinta_mapa		;4f0c   ; pinta_mapa: Casillas del campo desde la fila CD30 y la columna CD31, CD1E columnas
campo_entero:		; La primera pantalla de la columna del centro
	ld hl,02000h		;4f0f
	ld (0cd30h),hl		;4f12   ; 0xCD30 primera fila que se pinta
	ld a,020h		;4f15
	ld (0cd1eh),a		;4f17   ; 0xCD1E hoja de letras (su Y), o columnas del mapa
	jp pinta_mapa		;4f1a   ; pinta_mapa: Casillas del campo desde la fila CD30 y la columna CD31, CD1E columnas
pinta_mapa:		; Casillas del campo desde la fila CD30 y la columna CD31, CD1E columnas
	ld a,(0cc03h)		;4f1d   ; 0xCC03 estadio: 0 Dome, 1 Aozora
	add a,002h		;4f20
	call lee_banco		;4f22   ; lee_banco: Deja en 0x8000 los 32 sectores del banco A
	ld hl,04f73h		;4f25
	ld de,0cd00h		;4f28   ; 0xCD00 orden del VDP: X de origen
	ld bc,0000fh		;4f2b
	ldir		;4f2e
	ld a,(0cd30h)		;4f30   ; 0xCD30 primera fila que se pinta
	ld (0cd2eh),a		;4f33   ; 0xCD2E fila del mapa
	add a,a			;4f36   ; x2
	add a,a			;4f37   ; x4
	add a,a			;4f38   ; x8
	sub 010h		;4f39
	ld (0cd06h),a		;4f3b   ; 0xCD06 orden: Y de destino
	ld c,020h		;4f3e   ; 32 filas
pinta_mapa_fila:		; Una fila
	ld a,(0cd31h)		;4f40   ; 0xCD31 primera columna que se pinta
	ld (0cd2fh),a		;4f43   ; 0xCD2F columna del mapa
	add a,a			;4f46   ; x2
	add a,a			;4f47   ; x4
	add a,a			;4f48   ; x8
	ld (0cd04h),a		;4f49   ; 0xCD04 orden: X de destino
	ld a,(0cd1eh)		;4f4c   ; 0xCD1E hoja de letras (su Y), o columnas del mapa
	ld b,a			;4f4f
pinta_mapa_casilla:		; Una casilla
	push bc			;4f50
	call pinta_casilla		;4f51   ; pinta_casilla: Copia la casilla que dice el mapa
	ld hl,0cd2fh		;4f54   ; 0xCD2F columna del mapa
	inc (hl)			;4f57
	ld a,(0cd04h)		;4f58   ; 0xCD04 orden: X de destino
	add a,008h		;4f5b
	ld (0cd04h),a		;4f5d   ; 0xCD04 orden: X de destino
	pop bc			;4f60
	djnz pinta_mapa_casilla		;4f61   ; pinta_mapa_casilla: Una casilla
	ld hl,0cd2eh		;4f63   ; 0xCD2E fila del mapa
	inc (hl)			;4f66
	ld a,(0cd06h)		;4f67   ; 0xCD06 orden: Y de destino
	add a,008h		;4f6a
	ld (0cd06h),a		;4f6c   ; 0xCD06 orden: Y de destino
	dec c			;4f6f
	jr nz,pinta_mapa_fila		;4f70   ; pinta_mapa_fila: Una fila
	ret			;4f72

; ----------------------------------------------------------------------
; DATOS vdp_casilla: Orden del VDP: 8x8
;   0x4f73..0x4f82  (15 bytes)
DATA_vdp_casilla:
	defb 000h,000h,000h,000h,000h,000h,000h,002h,008h,000h,008h,000h,000h,000h,0d0h	; 4f73  ...............

; ======================================================================
; CODIGO 0x4f82..0x54ac  (1322 bytes)
; ======================================================================


pinta_casilla:		; Copia la casilla que dice el mapa
	call casilla_mapa		;4f82   ; casilla_mapa: A = casilla del campo en la fila CD2E y la columna CD2F
	ld b,a			;4f85
	and 0e0h		;4f86
	rrca			;4f88
	rrca			;4f89
	add a,080h		;4f8a
	ld c,a			;4f8c
	ld a,(0cd2eh)		;4f8d   ; 0xCD2E fila del mapa
	cp 018h		;4f90
	ld a,c			;4f92
	jr c,pinta_casilla2		;4f93   ; pinta_casilla2: Su sitio en la hoja
	add a,040h		;4f95   ; en las 48 filas de abajo, la otra mitad de la hoja
pinta_casilla2:		; Su sitio en la hoja
	ld (0cd02h),a		;4f97   ; 0xCD02 orden: Y de origen
	ld a,b			;4f9a
	add a,a			;4f9b   ; x2
	add a,a			;4f9c   ; x4
	add a,a			;4f9d   ; x8
	ld (0cd00h),a		;4f9e   ; 0xCD00 orden del VDP: X de origen
	ld a,(0cd2fh)		;4fa1   ; 0xCD2F columna del mapa
	and 020h		;4fa4
	ld a,002h		;4fa6
	jr z,pinta_casilla3		;4fa8   ; pinta_casilla3: La pagina
	inc a			;4faa
pinta_casilla3:		; La pagina
	ld (0cd07h),a		;4fab   ; 0xCD07 orden: pagina de destino
	jp vdp_orden		;4fae   ; vdp_orden: La de CD00
casilla_mapa:		; A = casilla del campo en la fila CD2E y la columna CD2F
	ld a,(0cd2eh)		;4fb1   ; 0xCD2E fila del mapa
	and 07fh		;4fb4
	ld b,0ffh		;4fb6
casilla_mapa1:		; El campo son nueve pantallas de 32 por 24
	inc b			;4fb8
	sub 018h		;4fb9
	jr nc,casilla_mapa1		;4fbb   ; casilla_mapa1: El campo son nueve pantallas de 32 por 24
	add a,018h		;4fbd   ; la fila dentro de la pantalla, por 32
	add a,a			;4fbf   ; x2
	add a,a			;4fc0   ; x4
	add a,a			;4fc1   ; x8
	ld l,a			;4fc2
	ld h,000h		;4fc3
	add hl,hl			;4fc5   ; x2
	add hl,hl			;4fc6   ; nueve paginas de 256 bytes por cada tres pantallas
	ld a,b			;4fc7
	add a,a			;4fc8   ; x2
	add a,a			;4fc9   ; x4
	add a,a			;4fca   ; x8
	add a,b			;4fcb
	add a,h			;4fcc
	ld h,a			;4fcd
	ld a,(0cd2fh)		;4fce   ; 0xCD2F columna del mapa
	and 07fh		;4fd1
	ld b,a			;4fd3
	and 060h		;4fd4   ; la pantalla: tres paginas por columna
	rlca			;4fd6
	rlca			;4fd7
	rlca			;4fd8
	ld c,a			;4fd9
	add a,a			;4fda   ; x2
	add a,c			;4fdb
	add a,h			;4fdc
	ld h,a			;4fdd
	ld a,b			;4fde
	and 01fh		;4fdf   ; la columna dentro de ella
	add a,l			;4fe1
	ld l,a			;4fe2
	ld bc,08000h		;4fe3   ; el mapa, en el banco del estadio
	add hl,bc			;4fe6
	ld a,(hl)			;4fe7
	ret			;4fe8

; ----------------------------------------------------------------------
; ===== CAMARA =====
; ----------------------------------------------------------------------
camara:		; Mueve la camara y pinta la fila y la columna que asoman
	ld hl,(0cd20h)		;4fe9   ; 0xCD20 camara: Y, fraccion
	ld d,h			;4fec
	ld bc,(0cd28h)		;4fed   ; 0xCD28 camara: velocidad en Y
	add hl,bc			;4ff1
	ld a,h			;4ff2
	cp 05ah		;4ff3   ; tope de abajo
	jr nc,camara_x		;4ff5   ; camara_x: Con V9958, tambien de lado
	ld (0cd20h),hl		;4ff7   ; 0xCD20 camara: Y, fraccion
	ld a,d			;4ffa
	xor h			;4ffb   ; ¿ha pasado de casilla?
	and 002h		;4ffc
	jr z,camara_quieta		;4ffe   ; camara_quieta: Si cambia de sentido, tambien pinta
	call fila_nueva		;5000   ; fila_nueva: Pone en la cola las 38 casillas de la fila que asoma
	jr camara_x		;5003   ; camara_x: Con V9958, tambien de lado
camara_quieta:		; Si cambia de sentido, tambien pinta
	ld a,c			;5005   ; ¿BC = 0?
	or b			;5006
	jr z,camara_x		;5007   ; camara_x: Con V9958, tambien de lado
	ld a,(0cd2ch)		;5009   ; 0xCD2C camara: ultimo sentido en Y
	xor b			;500c
	add a,a			;500d   ; x2
	jr nc,camara_sentido		;500e   ; camara_sentido: El sentido de ahora
	call fila_nueva		;5010   ; fila_nueva: Pone en la cola las 38 casillas de la fila que asoma
camara_sentido:		; El sentido de ahora
	ld a,(0cd29h)		;5013   ; 0xCD29 camara: velocidad en Y, alto
	ld (0cd2ch),a		;5016   ; 0xCD2C camara: ultimo sentido en Y
camara_x:		; Con V9958, tambien de lado
	ld a,(0cc06h)		;5019   ; 0xCC06 0xFF: hay V9958
	or a			;501c
	jr z,camara_msx2		;501d   ; sin V9958 no hay desplazamiento horizontal
	ld hl,(0cd22h)		;501f   ; 0xCD22 camara: X, fraccion
	ld d,h			;5022
	ld bc,(0cd2ah)		;5023   ; 0xCD2A camara: velocidad en X
	add hl,bc			;5027
	ld a,h			;5028
	cp 080h		;5029   ; tope de la derecha
	ret nc			;502b
	ld (0cd22h),hl		;502c   ; 0xCD22 camara: X, fraccion
	ld a,d			;502f
	xor h			;5030
	and 002h		;5031
	jr z,camara_quieta_x		;5033   ; camara_quieta_x: Si cambia de sentido, tambien pinta
	jp columna_nueva		;5035   ; columna_nueva: Pone en la cola las 32 casillas de la columna que asoma
camara_quieta_x:		; Si cambia de sentido, tambien pinta
	ld a,c			;5038   ; ¿BC = 0?
	or b			;5039
	ret z			;503a
	ld a,(0cd2dh)		;503b   ; 0xCD2D camara: ultimo sentido en X
	xor b			;503e
	add a,a			;503f   ; x2
	jr nc,camara_sentido_x		;5040   ; camara_sentido_x: El sentido de ahora
	call columna_nueva		;5042   ; columna_nueva: Pone en la cola las 32 casillas de la columna que asoma
camara_sentido_x:		; El sentido de ahora
	ld a,(0cd2bh)		;5045   ; 0xCD2B camara: velocidad en X, alto
	ld (0cd2dh),a		;5048   ; 0xCD2D camara: ultimo sentido en X
	ret			;504b
camara_msx2:		; Sin V9958 cambia de pantalla de golpe, y la pinta entera
	ld a,(0cd27h)		;504c   ; 0xCD27 lo que se ve: X, alto
	ld b,a			;504f
	ld a,(0cd23h)		;5050   ; 0xCD23 camara: X
	cp b			;5053   ; la que se esta viendo
	ret z			;5054
	srl a		;5055
	ld (0cd31h),a		;5057   ; 0xCD31 primera columna que se pinta
	ld a,(0cd21h)		;505a   ; 0xCD21 camara: Y
	srl a		;505d
	sub 002h		;505f
	ld (0cd30h),a		;5061   ; 0xCD30 primera fila que se pinta
	ld a,020h		;5064
	ld (0cd1eh),a		;5066   ; 0xCD1E hoja de letras (su Y), o columnas del mapa
	jp pinta_mapa		;5069   ; pinta el campo desde ahi
fila_nueva:		; Pone en la cola las 38 casillas de la fila que asoma
	ld a,d			;506c
	add a,a			;506d   ; x2
	add a,a			;506e   ; x4
	and 0f8h		;506f
	sub 028h		;5071
	ld c,a			;5073
	ld a,d			;5074
	cp h			;5075
	jr nc,fila_nueva1		;5076   ; fila_nueva1: Por arriba o por abajo
	add a,040h		;5078
fila_nueva1:		; Por arriba o por abajo
	srl a		;507a
	sub 003h		;507c
	ld (0cd2eh),a		;507e   ; 0xCD2E fila del mapa
	ld a,(0cd23h)		;5081   ; 0xCD23 camara: X
	srl a		;5084
	sub 003h		;5086
	ld (0cd2fh),a		;5088   ; 0xCD2F columna del mapa
	ld b,026h		;508b   ; 38 casillas
fila_nueva2:		; Una orden de la cola
	push bc			;508d
	push bc			;508e
	call hueco_cola		;508f   ; hueco_cola: HL = hueco para una orden
	pop bc			;5092
	push hl			;5093
	pop iy		;5094
	ld (iy+004h),c		;5096   ; +0x04 Y de destino
	call casilla_mapa		;5099   ; casilla_mapa: A = casilla del campo en la fila CD2E y la columna CD2F
	ld b,a			;509c
	and 0e0h		;509d
	rrca			;509f
	rrca			;50a0
	add a,080h		;50a1
	ld d,a			;50a3
	ld a,(0cd2eh)		;50a4   ; 0xCD2E fila del mapa
	cp 018h		;50a7
	ld a,d			;50a9
	jr c,fila_nueva3		;50aa   ; fila_nueva3: Origen, destino y tamano
	add a,040h		;50ac
fila_nueva3:		; Origen, destino y tamano
	ld (iy+001h),a		;50ae   ; +0x01 Y de origen
	ld a,b			;50b1
	add a,a			;50b2   ; x2
	add a,a			;50b3   ; x4
	add a,a			;50b4   ; x8
	ld (iy+000h),a		;50b5   ; +0x00 X de origen
	ld a,(0cd2fh)		;50b8   ; 0xCD2F columna del mapa
	and 020h		;50bb
	rrca			;50bd
	rrca			;50be
	rrca			;50bf
	or 008h		;50c0
	ld (iy+002h),a		;50c2   ; +0x02 paginas de origen y destino
	ld a,(0cd2fh)		;50c5   ; 0xCD2F columna del mapa
	add a,a			;50c8   ; x2
	add a,a			;50c9   ; x4
	add a,a			;50ca   ; x8
	ld (iy+003h),a		;50cb   ; +0x03 X de destino
	ld (iy+005h),008h		;50ce   ; +0x05 ancho
	ld (iy+006h),008h		;50d2   ; +0x06 alto
	ld (iy+007h),0d0h		;50d6   ; +0x07 orden
	ld hl,0cd2fh		;50da   ; 0xCD2F columna del mapa
	inc (hl)			;50dd
	ld hl,0cd1dh		;50de   ; una orden mas
	inc (hl)			;50e1
	pop bc			;50e2
	djnz fila_nueva2		;50e3   ; fila_nueva2: Una orden de la cola
	ret			;50e5
columna_nueva:		; Pone en la cola las 32 casillas de la columna que asoma
	ld a,d			;50e6
	add a,a			;50e7   ; x2
	add a,a			;50e8   ; x4
	and 0f8h		;50e9
	sub 018h		;50eb
	ld c,a			;50ed
	ld a,d			;50ee
	cp h			;50ef
	jr nc,columna_nueva1		;50f0   ; columna_nueva1: Por la izquierda o por la derecha
	ld a,c			;50f2
	add a,030h		;50f3
	ld c,a			;50f5
	ld a,d			;50f6
	add a,04ch		;50f7
columna_nueva1:		; Por la izquierda o por la derecha
	srl a		;50f9
	sub 003h		;50fb
	ld (0cd2fh),a		;50fd   ; 0xCD2F columna del mapa
	ld a,(0cd21h)		;5100   ; 0xCD21 camara: Y
	srl a		;5103
	sub 003h		;5105
	ld (0cd2eh),a		;5107   ; 0xCD2E fila del mapa
	ld b,020h		;510a   ; 32 casillas
columna_nueva2:		; Una orden de la cola
	push bc			;510c
	push bc			;510d
	call hueco_cola		;510e   ; hueco_cola: HL = hueco para una orden
	pop bc			;5111
	push hl			;5112
	pop iy		;5113
	ld (iy+003h),c		;5115   ; +0x03 X de destino
	call casilla_mapa		;5118   ; casilla_mapa: A = casilla del campo en la fila CD2E y la columna CD2F
	ld b,a			;511b
	and 0e0h		;511c
	rrca			;511e
	rrca			;511f
	add a,080h		;5120
	ld d,a			;5122
	ld a,(0cd2eh)		;5123   ; 0xCD2E fila del mapa
	cp 018h		;5126
	ld a,d			;5128
	jr c,columna_nueva3		;5129   ; columna_nueva3: Origen, destino y tamano
	add a,040h		;512b
columna_nueva3:		; Origen, destino y tamano
	ld (iy+001h),a		;512d   ; +0x01 Y de origen
	ld a,b			;5130
	add a,a			;5131   ; x2
	add a,a			;5132   ; x4
	add a,a			;5133   ; x8
	ld (iy+000h),a		;5134   ; +0x00 X de origen
	ld a,(0cd2fh)		;5137   ; 0xCD2F columna del mapa
	and 020h		;513a
	rrca			;513c
	rrca			;513d
	rrca			;513e
	or 008h		;513f
	ld (iy+002h),a		;5141   ; +0x02 paginas de origen y destino
	ld a,(0cd2eh)		;5144   ; 0xCD2E fila del mapa
	add a,a			;5147   ; x2
	add a,a			;5148   ; x4
	add a,a			;5149   ; x8
	sub 010h		;514a
	ld (iy+004h),a		;514c   ; +0x04 Y de destino
	ld (iy+005h),008h		;514f   ; +0x05 ancho
	ld (iy+006h),008h		;5153   ; +0x06 alto
	ld (iy+007h),0d0h		;5157   ; +0x07 orden
	ld hl,0cd2eh		;515b   ; 0xCD2E fila del mapa
	inc (hl)			;515e
	ld hl,0cd1dh		;515f   ; una orden mas
	inc (hl)			;5162
	pop bc			;5163
	djnz columna_nueva2		;5164   ; columna_nueva2: Una orden de la cola
	ret			;5166

; ----------------------------------------------------------------------
; ===== INTERRUPCION =====
; ----------------------------------------------------------------------
interrupcion:		; H.KEYI: desplazamiento y tablas de sprites si hay cuadro nuevo; siempre, el sonido
	di			;5167
	ld bc,(00007h)		;5168   ; 0x0007 el puerto del VDP
	inc c			;516c
	in a,(c)		;516d   ; S#0: apaga la peticion
	ld hl,(0cd10h)		;516f   ; 0xCD10 cuadros
	ld a,l			;5172
	cp h			;5173
	jr nz,int_sonido		;5174   ; el programa aun no ha acabado con el cuadro anterior
	ld hl,(0cd24h)		;5176   ; 0xCD24 lo que se ve: Y
	add hl,hl			;5179   ; x2
	add hl,hl			;517a   ; la camara en Y, cuatro puntos por unidad
	ld a,h			;517b
	sub 010h		;517c   ; los 16 puntos que sobran arriba
	out (c),a		;517e
	ld a,097h		;5180   ; R#23: desplazamiento
	out (c),a		;5182
	ld a,(0cc06h)		;5184   ; 0xCC06 0xFF: hay V9958
	or a			;5187
	jr nz,int_v9958		;5188   ; int_v9958: R#26 y R#27
	ld a,(0cd27h)		;518a   ; sin V9958 solo se elige la pagina
	and 040h		;518d
	rrca			;518f
	or 05fh		;5190
	out (c),a		;5192
	ld a,082h		;5194   ; R#2: pagina
	out (c),a		;5196
	jr int_sprites		;5198   ; int_sprites: La tabla de sprites que no se esta escribiendo, y sus patrones
int_v9958:		; R#26 y R#27: desplazamiento horizontal
	ld hl,(0cd26h)		;519a   ; 0xCD26 lo que se ve: X
	ld a,l			;519d
	add a,0c0h		;519e   ; siete puntos y medio de mas
	ld l,a			;51a0
	jr nc,int_v9958_2		;51a1   ; int_v9958_2: Los puntos sueltos, al reves
	inc h			;51a3
int_v9958_2:		; Los puntos sueltos, al reves
	ld a,h			;51a4   ; las unidades de ocho puntos
	and 07fh		;51a5
	srl a		;51a7
	out (c),a		;51a9
	ld a,09ah		;51ab   ; R#26
	out (c),a		;51ad
	ld a,l			;51af
	rla			;51b0   ; los tres bits de debajo
	rla			;51b1
	rla			;51b2
	cpl			;51b3   ; R#27 cuenta al reves
	and 007h		;51b4
	out (c),a		;51b6
	ld a,09bh		;51b8   ; R#27
	out (c),a		;51ba
int_sprites:		; La tabla de sprites que no se esta escribiendo, y sus patrones
	ld a,(0cd18h)		;51bc   ; 0xCD18 que tabla de sprites se escribe
	xor 001h		;51bf
	add a,a			;51c1   ; x2
	add a,a			;51c2   ; x4
	add a,a			;51c3   ; x8
	or 0f7h		;51c4
	out (c),a		;51c6
	ld a,085h		;51c8   ; R#5: tabla de sprites
	out (c),a		;51ca
	ld a,(0cd19h)		;51cc   ; 0xCD19 juego de patrones de sprites (R#6)
	out (c),a		;51cf   ; R#6: los patrones de esta postura
	ld a,086h		;51d1
	out (c),a		;51d3
	ei			;51d5
	call lee_mandos		;51d6   ; y los mandos
int_sonido:		; Solo si esta puesto un banco con motor de sonido
	ld a,(0cd0fh)		;51d9   ; 0xCD0F banco leido en 0x8000
	and 0feh		;51dc
	cp 002h		;51de   ; bancos 2 y 3
	jr nz,int_vuelve		;51e0   ; int_vuelve: Un cuadro mas
	ld a,(09e63h)		;51e2
	cp 0c3h		;51e5   ; 0xC3: ahi hay un `jp`, el banco ya esta leido
	call z,09e63h		;51e7   ; b02 s_cuadro: Un cuadro de sonido
int_vuelve:		; Un cuadro mas; devuelve los registros que habia guardado la BIOS
	ld hl,0cd10h		;51ea   ; 0xCD10 cuadros
	inc (hl)			;51ed
	pop ix		;51ee
	pop iy		;51f0
	pop af			;51f2
	pop bc			;51f3
	pop de			;51f4
	pop hl			;51f5
	ex af,af'			;51f6   ; guarda A
	exx			;51f7   ; cambia de registros
	pop af			;51f8
	pop bc			;51f9
	pop de			;51fa
	pop hl			;51fb
	ret			;51fc

; ----------------------------------------------------------------------
; ===== CUADROS =====
; ----------------------------------------------------------------------
espera_cuadro:		; Espera la interrupcion siguiente
	ld hl,0cd11h		;51fd   ; 0xCD11 ultimo cuadro esperado
	ld a,(hl)			;5200
	dec hl			;5201
espera_cuadro1:		; Hasta que cambie
	cp (hl)			;5202
	jr z,espera_cuadro1		;5203   ; espera_cuadro1: Hasta que cambie
	ld a,(hl)			;5205
	inc hl			;5206
	ld (hl),a			;5207
	ret			;5208
espera_vaciando:		; Lo mismo, y mientras vacia la cola del VDP
	ld bc,(0cd10h)		;5209   ; 0xCD10 cuadros
espera_vaciando1:		; Una orden cada vez
	push bc			;520d
	call cola		;520e   ; cola: Si el VDP esta libre, manda la primera orden de la cola
	pop bc			;5211
	ld a,(0cd10h)		;5212   ; 0xCD10 cuadros
	cp b			;5215
	jr z,espera_vaciando1		;5216   ; espera_vaciando1: Una orden cada vez
	ld (0cd11h),a		;5218   ; 0xCD11 ultimo cuadro esperado
	ret			;521b

; ----------------------------------------------------------------------
; ===== SPRITES DE LA VISTA DE CERCA =====
; ----------------------------------------------------------------------
sprites_cerca:		; Escribe la tabla de sprites de las ocho fichas
	call quita_cuadro		;521c   ; sin interrupciones de cuadro
	ld hl,0fa00h		;521f   ; FA00: la primera tabla
	ld iy,0cd32h		;5222   ; 0xCD32 colores de los sprites, tabla 0
	ld a,(0cd18h)		;5226   ; 0xCD18 que tabla de sprites se escribe
	and 001h		;5229
	jr z,sprites_cerca1		;522b   ; sprites_cerca1: Prepara la VRAM
	ld hl,0fe00h		;522d   ; y FE00, la segunda
	ld iy,0cd52h		;5230   ; 0xCD52 colores de los sprites, tabla 1
sprites_cerca1:		; Prepara la VRAM
	call vram_escribe		;5234   ; vram_escribe: Prepara la VRAM para escribir en HL
	ld ix,07d00h		;5237   ; 0x7D00 bateador o bola golpeada: marcas
	ld b,008h		;523b   ; ocho fichas
	xor a			;523d
	ex af,af'			;523e   ; guarda A
sprites_cerca2:		; Una ficha; si no se ve, la siguiente
	push bc			;523f
	bit 0,(ix+000h)		;5240   ; +0x00 marcas
	jr z,sprites_cerca8		;5244   ; sprites_cerca8: La ficha siguiente
	ld l,(ix+002h)		;5246   ; +0x02 lista de sprites (bajo)
	ld h,(ix+003h)		;5249   ; +0x03 lista de sprites (alto)
	ld b,(hl)			;524c
	inc hl			;524d
sprites_cerca3:		; Un sprite: Y es la suya menos su altura, mas la del trozo
	ld a,(ix+005h)		;524e   ; +0x05 Y
	sub (ix+009h)		;5251   ; +0x09 altura
	add a,(hl)			;5254
	dec a			;5255
	inc hl			;5256
	cp 0d7h		;5257   ; 0xD8 cortaria la lista
	jr z,sprites_cerca4		;5259   ; sprites_cerca4: X
	inc a			;525b
sprites_cerca4:		; X; si se sale por un lado, no se pone
	push af			;525c
	ld a,(ix+007h)		;525d   ; +0x07 X
	add a,(hl)			;5260
	ld d,a			;5261
	rra			;5262
	xor (hl)			;5263
	inc hl			;5264
	jp p,sprites_cerca5		;5265   ; sprites_cerca5: Y al chip
	inc hl			;5268
	inc hl			;5269
	pop af			;526a
	djnz sprites_cerca3		;526b   ; sprites_cerca3: Un sprite
	jr sprites_cerca8		;526d   ; sprites_cerca8: La ficha siguiente
sprites_cerca5:		; Y al chip
	pop af			;526f
	out (c),a		;5270
	ld a,(0cc06h)		;5272   ; 0xCC06 0xFF: hay V9958
	or a			;5275
	ld a,d			;5276
	jr z,sprites_cerca6		;5277   ; sprites_cerca6: Patron y color
	add a,004h		;5279
sprites_cerca6:		; Patron y color; solo reescribe los colores que cambian
	out (c),a		;527b
	ld a,(hl)			;527d
	inc hl			;527e
	out (c),a		;527f
	ld a,(hl)			;5281
	inc hl			;5282
	res 7,(iy+000h)		;5283   ; +0x00 su color
	cp (iy+000h)		;5287   ; +0x00 su color
	jr nz,sprites_cerca7		;528a   ; sprites_cerca7: El siguiente
	or 080h		;528c   ; el mismo color de antes: se salta
sprites_cerca7:		; El siguiente
	ld (iy+000h),a		;528e   ; +0x00 su color
	out (c),a		;5291
	inc iy		;5293
	ex af,af'			;5295   ; guarda A
	inc a			;5296
	ex af,af'			;5297   ; guarda A
	djnz sprites_cerca3		;5298   ; sprites_cerca3: Un sprite
sprites_cerca8:		; La ficha siguiente
	ld bc,00020h		;529a
	add ix,bc		;529d
	pop bc			;529f
	djnz sprites_cerca2		;52a0   ; sprites_cerca2: Una ficha
	ld bc,(00007h)		;52a2   ; 0x0007 el puerto del VDP
	ld a,0d8h		;52a6   ; 0xD8: aqui se acaba la lista
	out (c),a		;52a8
	ex af,af'			;52aa   ; guarda A
	or a			;52ab
	jr z,colores_cerca6		;52ac   ; colores_cerca6: Cambia de tabla
	ld b,a			;52ae
	ld hl,0f800h		;52af   ; F800 y FC00: las tablas de colores
	ld iy,0cd32h		;52b2   ; 0xCD32 colores de los sprites, tabla 0
	ld a,(0cd18h)		;52b6   ; 0xCD18 que tabla de sprites se escribe
	and 001h		;52b9
	jr z,colores_cerca		;52bb   ; colores_cerca: 16 bytes de color por sprite
	ld hl,0fc00h		;52bd
	ld iy,0cd52h		;52c0   ; 0xCD52 colores de los sprites, tabla 1
colores_cerca:		; 16 bytes de color por sprite
	ld a,b			;52c4
	call vram_escribe		;52c5   ; vram_escribe: Prepara la VRAM para escribir en HL
	ld b,a			;52c8
colores_cerca1:		; El siguiente
	ld a,l			;52c9
	add a,010h		;52ca
	ld l,a			;52cc
	jr nc,colores_cerca2		;52cd   ; colores_cerca2: ¿Ha cambiado?
	inc h			;52cf
colores_cerca2:		; ¿Ha cambiado?
	ld a,(iy+000h)		;52d0   ; +0x00 su color
	bit 7,a		;52d3
	jr nz,colores_cerca4		;52d5   ; colores_cerca4: Salta a los siguientes 16
	ld d,010h		;52d7
colores_cerca3:		; Las 16 lineas, del mismo color
	out (c),a		;52d9
	dec d			;52db
	jr nz,colores_cerca3		;52dc   ; colores_cerca3: Las 16 lineas, del mismo color
	jr colores_cerca5		;52de   ; colores_cerca5: Otro sprite
colores_cerca4:		; Salta a los siguientes 16
	push bc			;52e0
	call vram_escribe		;52e1   ; vram_escribe: Prepara la VRAM para escribir en HL
	pop bc			;52e4
colores_cerca5:		; Otro sprite
	inc iy		;52e5
	djnz colores_cerca1		;52e7   ; colores_cerca1: El siguiente
colores_cerca6:		; Cambia de tabla
	ld a,(0cd18h)		;52e9   ; 0xCD18 que tabla de sprites se escribe
	xor 001h		;52ec
	ld (0cd18h),a		;52ee   ; 0xCD18 que tabla de sprites se escribe
	call pon_cuadro		;52f1   ; pon_cuadro: Y con ella
	ret			;52f4

; ----------------------------------------------------------------------
; ===== SPRITES DE LA VISTA DE LEJOS =====
; ----------------------------------------------------------------------
sprites_lejos:		; Las 21 fichas, a cuatro puntos por unidad y descontando la camara
	ld hl,0fa00h		;52f5
	ld iy,0cd32h		;52f8   ; 0xCD32 colores de los sprites, tabla 0
	ld a,(0cd18h)		;52fc   ; 0xCD18 que tabla de sprites se escribe
	and 001h		;52ff
	jr z,sprites_lejos1		;5301   ; sprites_lejos1: Prepara la VRAM
	ld hl,0fe00h		;5303
	ld iy,0cd52h		;5306   ; 0xCD52 colores de los sprites, tabla 1
sprites_lejos1:		; Prepara la VRAM
	call vram_escribe		;530a   ; vram_escribe: Prepara la VRAM para escribir en HL
	ld ix,07d00h		;530d   ; 0x7D00 bateador o bola golpeada: marcas
	ld b,015h		;5311   ; 21 fichas
	xor a			;5313
	ex af,af'			;5314   ; guarda A
sprites_lejos2:		; Una ficha
	push bc			;5315
	bit 0,(ix+000h)		;5316   ; +0x00 marcas
	jp z,sprites_lejos13		;531a   ; sprites_lejos13: La ficha siguiente
	ld l,(ix+002h)		;531d   ; +0x02 lista de sprites (bajo)
	ld h,(ix+003h)		;5320   ; +0x03 lista de sprites (alto)
	ld b,(hl)			;5323
	inc hl			;5324
sprites_lejos3:		; Un sprite: la altura lo sube
	push hl			;5325
	push bc			;5326
	ld l,(ix+004h)		;5327   ; +0x04 Y, fraccion
	ld h,(ix+005h)		;532a   ; +0x05 Y
	ld c,(ix+008h)		;532d   ; +0x08 altura, fraccion
	ld b,(ix+009h)		;5330   ; +0x09 altura
	srl b		;5333   ; la altura, entre cuatro
	rr c		;5335
	srl b		;5337
	rr c		;5339
	or a			;533b   ; sin acarreo
	sbc hl,bc		;533c
	jr z,sprites_lejos4		;533e   ; sprites_lejos4: Fuera de la pantalla
	jr c,sprites_lejos4		;5340   ; sprites_lejos4: Fuera de la pantalla
	ld bc,(0cd20h)		;5342   ; y lo que quede por debajo del borde de la camara
	or a			;5346   ; sin acarreo
	sbc hl,bc		;5347
	jr nc,sprites_lejos5		;5349   ; sprites_lejos5: ¿Y por el otro lado?
sprites_lejos4:		; Fuera de la pantalla
	pop bc			;534b
	pop hl			;534c
	inc hl			;534d
	inc hl			;534e
	inc hl			;534f
	inc hl			;5350
	djnz sprites_lejos3		;5351   ; sprites_lejos3: Un sprite
	jr sprites_lejos13		;5353   ; sprites_lejos13: La ficha siguiente
sprites_lejos5:		; ¿Y por el otro lado?
	add hl,hl			;5355   ; x2
	jr c,sprites_lejos4		;5356   ; sprites_lejos4: Fuera de la pantalla
	add hl,hl			;5358   ; x2
	jr c,sprites_lejos4		;5359   ; sprites_lejos4: Fuera de la pantalla
	ld l,(ix+004h)		;535b   ; +0x04 Y, fraccion
	ld h,(ix+005h)		;535e   ; +0x05 Y
	add hl,hl			;5361   ; x2
	add hl,hl			;5362   ; x2
	ld a,h			;5363
	pop bc			;5364
	pop hl			;5365
	sub (ix+009h)		;5366   ; +0x09 altura
	add a,(hl)			;5369
	add a,0efh		;536a
	inc hl			;536c
	cp 0d7h		;536d
	jr z,sprites_lejos6		;536f   ; sprites_lejos6: Ahora la X
	inc a			;5371
sprites_lejos6:		; Ahora la X
	push af			;5372
	push hl			;5373
	push bc			;5374
	ld l,(ix+006h)		;5375   ; +0x06 X, fraccion
	ld h,(ix+007h)		;5378   ; +0x07 X
	ld bc,(0cd22h)		;537b   ; 0xCD22 camara: X, fraccion
	or a			;537f   ; sin acarreo
	sbc hl,bc		;5380
	jr nc,sprites_lejos8		;5382   ; sprites_lejos8: Cuatro puntos por unidad
sprites_lejos7:		; Fuera por un lado
	pop bc			;5384
	pop hl			;5385
	jr sprites_lejos9		;5386   ; sprites_lejos9: Este no se pone
sprites_lejos8:		; Cuatro puntos por unidad
	add hl,hl			;5388   ; x2
	jr c,sprites_lejos7		;5389   ; sprites_lejos7: Fuera por un lado
	add hl,hl			;538b   ; x2
	jr c,sprites_lejos7		;538c   ; sprites_lejos7: Fuera por un lado
	ld a,h			;538e
	pop bc			;538f
	pop hl			;5390
	add a,(hl)			;5391
	ld d,a			;5392
	rra			;5393
	xor (hl)			;5394
	inc hl			;5395
	jp p,sprites_lejos10		;5396   ; sprites_lejos10: Y al chip
sprites_lejos9:		; Este no se pone
	inc hl			;5399
	inc hl			;539a
	pop af			;539b
	dec b			;539c
	jp nz,sprites_lejos3		;539d   ; sprites_lejos3: Un sprite
	jr sprites_lejos13		;53a0   ; sprites_lejos13: La ficha siguiente
sprites_lejos10:		; Y al chip
	pop af			;53a2
	out (c),a		;53a3
	ld a,(0cc06h)		;53a5   ; 0xCC06 0xFF: hay V9958
	or a			;53a8
	ld a,d			;53a9
	jr z,sprites_lejos11		;53aa   ; sprites_lejos11: Patron y color
	add a,004h		;53ac   ; con V9958, cuatro puntos mas a la derecha
sprites_lejos11:		; Patron y color
	out (c),a		;53ae
	ld a,(hl)			;53b0
	inc hl			;53b1
	out (c),a		;53b2
	ld a,(hl)			;53b4
	inc hl			;53b5
	res 7,(iy+000h)		;53b6   ; +0x00 su color
	cp (iy+000h)		;53ba   ; +0x00 su color
	jr nz,sprites_lejos12		;53bd   ; sprites_lejos12: El siguiente
	or 080h		;53bf
sprites_lejos12:		; El siguiente
	ld (iy+000h),a		;53c1   ; +0x00 su color
	out (c),a		;53c4
	inc iy		;53c6
	ex af,af'			;53c8   ; guarda A
	inc a			;53c9
	ex af,af'			;53ca   ; guarda A
	dec b			;53cb
	jp nz,sprites_lejos3		;53cc   ; sprites_lejos3: Un sprite
sprites_lejos13:		; La ficha siguiente
	ld bc,00020h		;53cf
	add ix,bc		;53d2
	pop bc			;53d4
	dec b			;53d5
	jp nz,sprites_lejos2		;53d6   ; sprites_lejos2: Una ficha
	ld bc,(00007h)		;53d9   ; 0x0007 el puerto del VDP
	ld a,0d8h		;53dd   ; 0xD8: aqui se acaba la lista
	out (c),a		;53df
	ex af,af'			;53e1   ; guarda A
	or a			;53e2
	jr z,colores_lejos6		;53e3   ; colores_lejos6: La camara de ahora es la que se ve, y cambia de tabla
	ld b,a			;53e5
	ld hl,0f800h		;53e6
	ld iy,0cd32h		;53e9   ; 0xCD32 colores de los sprites, tabla 0
	ld a,(0cd18h)		;53ed   ; 0xCD18 que tabla de sprites se escribe
	and 001h		;53f0
	jr z,colores_lejos		;53f2   ; colores_lejos: 16 bytes de color por sprite
	ld hl,0fc00h		;53f4
	ld iy,0cd52h		;53f7   ; 0xCD52 colores de los sprites, tabla 1
colores_lejos:		; 16 bytes de color por sprite
	ld a,b			;53fb
	call vram_escribe		;53fc   ; vram_escribe: Prepara la VRAM para escribir en HL
	ld b,a			;53ff
colores_lejos1:		; El siguiente
	ld a,l			;5400
	add a,010h		;5401
	ld l,a			;5403
	jr nc,colores_lejos2		;5404   ; colores_lejos2: ¿Ha cambiado?
	inc h			;5406
colores_lejos2:		; ¿Ha cambiado?
	ld a,(iy+000h)		;5407   ; +0x00 su color
	bit 7,a		;540a
	jr nz,colores_lejos4		;540c   ; colores_lejos4: Salta a los siguientes 16
	ld d,010h		;540e
colores_lejos3:		; Las 16 lineas
	out (c),a		;5410
	dec d			;5412
	jr nz,colores_lejos3		;5413   ; colores_lejos3: Las 16 lineas
	jr colores_lejos5		;5415   ; colores_lejos5: Otro sprite
colores_lejos4:		; Salta a los siguientes 16
	push bc			;5417
	call vram_escribe		;5418   ; vram_escribe: Prepara la VRAM para escribir en HL
	pop bc			;541b
colores_lejos5:		; Otro sprite
	inc iy		;541c
	djnz colores_lejos1		;541e   ; colores_lejos1: El siguiente
colores_lejos6:		; La camara de ahora es la que se ve, y cambia de tabla
	ld hl,(0cd20h)		;5420   ; 0xCD20 camara: Y, fraccion
	ld (0cd24h),hl		;5423   ; 0xCD24 lo que se ve: Y
	ld hl,(0cd22h)		;5426   ; 0xCD22 camara: X, fraccion
	ld (0cd26h),hl		;5429   ; 0xCD26 lo que se ve: X
	ld a,(0cd18h)		;542c   ; 0xCD18 que tabla de sprites se escribe
	xor 001h		;542f
	ld (0cd18h),a		;5431   ; 0xCD18 que tabla de sprites se escribe
	ret			;5434

; ----------------------------------------------------------------------
; ===== EL VDP =====
; ----------------------------------------------------------------------
modo_pantalla:		; SCREEN 5 de 212 lineas; mira si hay V9958
	di			;5435
	ld bc,(00007h)		;5436   ; 0x0007 el puerto del VDP
	inc c			;543a
	ld a,001h		;543b   ; S#1
	out (c),a		;543d
	ld a,08fh		;543f
	out (c),a		;5441
	in a,(c)		;5443
	ld b,000h		;5445   ; S#0
	out (c),b		;5447
	ld b,08fh		;5449   ; R#15
	out (c),b		;544b
	in b,(c)		;544d
	and 03eh		;544f   ; bits 1 a 5: que chip es
	cp 004h		;5451   ; 2: V9958
	ld a,000h		;5453
	jr nz,modo_pantalla1		;5455   ; modo_pantalla1: Con su lista de registros
	dec a			;5457
modo_pantalla1:		; Con su lista de registros
	ld (0cc06h),a		;5458   ; 0xCC06 0xFF: hay V9958
	ld hl,054ach		;545b
	or a			;545e
	jr z,modo_registros		;545f   ; modo_registros: Valor y registro, hasta 0xFF
	ld hl,054bfh		;5461
modo_registros:		; Valor y registro, hasta 0xFF
	ld a,(hl)			;5464
	inc a			;5465
	jr z,modo_pantalla2		;5466   ; modo_pantalla2: Las copias de la BIOS, los colores a cero y las tablas de sprites vaci
	outi		;5468
	outi		;546a
	jr modo_registros		;546c   ; modo_registros: Valor y registro, hasta 0xFF
modo_pantalla2:		; Las copias de la BIOS, los colores a cero y las tablas de sprites vacias
	ld a,006h		;546e
	ld (0f3dfh),a		;5470   ; 0xF3DF copia de R#0
	ld a,022h		;5473   ; pantalla apagada
	ld (0f3e0h),a		;5475   ; 0xF3E0 copia de R#1
	ld a,(0ffe7h)		;5478   ; 0xFFE7 copia de R#8
	and 018h		;547b
	or 020h		;547d
	ld (0ffe7h),a		;547f   ; 0xFFE7 copia de R#8
	out (c),a		;5482
	ld a,088h		;5484   ; R#8: sprites si o no
	out (c),a		;5486
	ld a,(0ffe8h)		;5488   ; sin entrelazado, 192 lineas y el refresco que tenga la maquina
	and 077h		;548b
	or 000h		;548d
	ld (0ffe8h),a		;548f   ; 0xFFE8 copia de R#9
	out (c),a		;5492
	ld a,089h		;5494
	out (c),a		;5496
	ld a,007h		;5498   ; la paleta desde el color 7
	out (c),a		;549a
	ld a,090h		;549c   ; R#16: color de la paleta
	out (c),a		;549e
	inc c			;54a0
	xor a			;54a1
	out (c),a		;54a2   ; negro
	out (c),a		;54a4
	call borra_todo		;54a6   ; borra_todo: Los 128 KB de la VRAM a cero
	jp borra_sprites		;54a9   ; borra_sprites: Vacia las dos tablas de sprites

; ----------------------------------------------------------------------
; DATOS registros_v9938: Registros para el MSX2: valor y 0x80 mas el numero
;   0x54ac..0x54bf  (19 bytes)
DATA_registros_v9938:
	defb 006h,080h,022h,081h,05fh,082h,0f7h,085h,000h,086h,007h,087h,001h,08bh,000h,097h	; 54ac  .."._...........
	defb 000h,0aeh,0ffh	; 54bc

; ----------------------------------------------------------------------
; DATOS registros_v9958: Los mismos y, ademas, R#25, R#26 y R#27
;   0x54bf..0x54d8  (25 bytes)
DATA_registros_v9958:
	defb 006h,080h,022h,081h,07fh,082h,0f7h,085h,000h,086h,007h,087h,001h,08bh,000h,097h	; 54bf  ..".............
	defb 003h,099h,000h,09ah,000h,09bh,000h,0aeh,0ffh	; 54cf  .........

; ======================================================================
; CODIGO 0x54d8..0x55fb  (291 bytes)
; ======================================================================


quita_cuadro:		; R#1: sin interrupcion de cuadro
	di			;54d8
	ld bc,(00007h)		;54d9   ; 0x0007 el puerto del VDP
	inc c			;54dd
	ld a,(0f3e0h)		;54de   ; 0xF3E0 copia de R#1
	and 0dfh		;54e1
	ld (0f3e0h),a		;54e3   ; 0xF3E0 copia de R#1
	out (c),a		;54e6
	ld a,081h		;54e8   ; R#1
	out (c),a		;54ea
	ei			;54ec
	ret			;54ed
pon_cuadro:		; Y con ella
	di			;54ee
	ld bc,(00007h)		;54ef   ; 0x0007 el puerto del VDP
	inc c			;54f3
	ld a,(0f3e0h)		;54f4   ; 0xF3E0 copia de R#1
	or 020h		;54f7
	ld (0f3e0h),a		;54f9   ; 0xF3E0 copia de R#1
	out (c),a		;54fc
	ld a,081h		;54fe   ; R#1
	out (c),a		;5500
	ei			;5502
	ret			;5503
apaga:		; Pantalla apagada y el color 7 en negro
	di			;5504
	ld bc,(00007h)		;5505   ; 0x0007 el puerto del VDP
	inc c			;5509
	ld a,(0f3e0h)		;550a   ; 0xF3E0 copia de R#1
	and 0bfh		;550d
	ld (0f3e0h),a		;550f   ; 0xF3E0 copia de R#1
	out (c),a		;5512
	ld a,081h		;5514   ; R#1
	out (c),a		;5516
	ld a,007h		;5518
	out (c),a		;551a
	ld a,090h		;551c   ; R#16: color de la paleta
	out (c),a		;551e
	inc c			;5520
	xor a			;5521
	out (c),a		;5522
	out (c),a		;5524
	ei			;5526
	ret			;5527
enciende:		; Pantalla encendida
	di			;5528
	ld bc,(00007h)		;5529   ; 0x0007 el puerto del VDP
	inc c			;552d
	ld a,(0f3e0h)		;552e   ; 0xF3E0 copia de R#1
	or 040h		;5531
	ld (0f3e0h),a		;5533   ; 0xF3E0 copia de R#1
	out (c),a		;5536
	ld a,081h		;5538   ; R#1
	out (c),a		;553a
	ei			;553c
	ret			;553d
lineas192:		; R#9: 192 lineas
	di			;553e
	ld bc,(00007h)		;553f   ; 0x0007 el puerto del VDP
	inc c			;5543
	ld a,(0ffe8h)		;5544   ; 0xFFE8 copia de R#9
	and 07fh		;5547
	ld (0ffe8h),a		;5549   ; 0xFFE8 copia de R#9
	out (c),a		;554c
	ld a,089h		;554e
	out (c),a		;5550
	ei			;5552
	ret			;5553
lineas212:		; R#9: 212 lineas
	di			;5554
	ld bc,(00007h)		;5555   ; 0x0007 el puerto del VDP
	inc c			;5559
	ld a,(0ffe8h)		;555a   ; 0xFFE8 copia de R#9
	or 080h		;555d
	ld (0ffe8h),a		;555f   ; 0xFFE8 copia de R#9
	out (c),a		;5562
	ld a,089h		;5564
	out (c),a		;5566
	ei			;5568
	ret			;5569
vram_escribe:		; Prepara la VRAM para escribir en HL
	di			;556a
	ld bc,(00007h)		;556b   ; 0x0007 el puerto del VDP
	inc c			;556f
	ld b,a			;5570
	ld a,h			;5571
	and 0c0h		;5572   ; R#14: los dos bits altos
	rlca			;5574
	rlca			;5575
	out (c),a		;5576
	ld a,08eh		;5578   ; R#14
	out (c),a		;557a
	out (c),l		;557c   ; los catorce bajos
	ld a,h			;557e
	and 03fh		;557f   ; bit 6: escribir
	or 040h		;5581
	out (c),a		;5583
	ld a,b			;5585
	dec c			;5586
	ei			;5587
	ret			;5588
colores_partido:		; La paleta del partido, con los colores de los dos equipos
	ld hl,076b1h		;5589   ; la paleta
	call pon_paleta		;558c   ; pon_paleta: Los 16 colores de HL
	di			;558f
	ld bc,(00007h)		;5590   ; 0x0007 el puerto del VDP
	inc c			;5594
	ld a,00bh		;5595   ; desde el color 11
	out (c),a		;5597
	ld a,090h		;5599   ; R#16: color de la paleta
	out (c),a		;559b
	inc c			;559d
	ld a,(0cc19h)		;559e   ; cuatro bytes por equipo: dos colores
	add a,a			;55a1   ; x2
	add a,a			;55a2   ; x4
	ld e,a			;55a3
	ld d,000h		;55a4
	ld hl,075f1h		;55a6   ; los del bateador, 11 y 12
	add hl,de			;55a9
	outi		;55aa
	outi		;55ac
	outi		;55ae
	outi		;55b0
	ld a,(0cc29h)		;55b2   ; 0xCC29 lanzador: equipo
	add a,a			;55b5   ; x2
	add a,a			;55b6   ; x4
	ld e,a			;55b7
	ld d,000h		;55b8
	ld hl,075f1h		;55ba
	add hl,de			;55bd   ; los del lanzador, 13 y 14
	outi		;55be
	outi		;55c0
	outi		;55c2
	outi		;55c4
	ei			;55c6
	ret			;55c7
colores_grada:		; El color 9, al azar: la grada que celebra
	di			;55c8
	ld bc,(00007h)		;55c9   ; 0x0007 el puerto del VDP
	inc c			;55cd
	ld a,009h		;55ce
	out (c),a		;55d0
	ld a,090h		;55d2   ; R#16: color de la paleta
	out (c),a		;55d4
	inc c			;55d6
	call azar		;55d7   ; azar: Numero al azar
	and 077h		;55da
	out (c),a		;55dc
	call azar		;55de   ; azar: Numero al azar
	and 007h		;55e1
	out (c),a		;55e3
	ei			;55e5
	ret			;55e6
pon_paleta:		; Los 16 colores de HL
	di			;55e7
	ld bc,(00007h)		;55e8   ; 0x0007 el puerto del VDP
	inc c			;55ec
	xor a			;55ed
	out (c),a		;55ee
	ld a,090h		;55f0   ; R#16: color de la paleta
	out (c),a		;55f2
	inc c			;55f4
	ld b,020h		;55f5
	otir		;55f7
	ei			;55f9
	ret			;55fa

; ----------------------------------------------------------------------
; DATOS resto_color: Codigo que nadie alcanza: pone el color E con HL
;   0x55fb..0x560e  (19 bytes)
DATA_resto_color:
	defb 0f3h,0edh,04bh,007h,000h,00ch,0edh,079h,03eh,090h,0edh,079h,00ch,0edh,069h,0edh	; 55fb  ..K....y>..y..i.
	defb 061h,0fbh,0c9h	; 560b

; ======================================================================
; CODIGO 0x560e..0x5614  (6 bytes)
; ======================================================================


borra_todo:		; Los 128 KB de la VRAM a cero
	ld hl,05614h		;560e
	jp vdp_orden_hl		;5611   ; vdp_orden_hl: La de HL

; ----------------------------------------------------------------------
; DATOS vdp_borra_todo: Orden del VDP: rellena 256 por 1024 puntos (HMMV)
;   0x5614..0x5623  (15 bytes)
DATA_vdp_borra_todo:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,004h,000h,000h,0c0h	; 5614  ...............

; ======================================================================
; CODIGO 0x5623..0x5629  (6 bytes)
; ======================================================================


borra_pagina2:		; Borra las paginas 2 y 3
	ld hl,05629h		;5623
	jp vdp_orden_hl		;5626   ; vdp_orden_hl: La de HL

; ----------------------------------------------------------------------
; DATOS vdp_borra_pagina2: Orden del VDP: 256 por 512
;   0x5629..0x5638  (15 bytes)
DATA_vdp_borra_pagina2:
	defb 000h,000h,000h,000h,000h,000h,000h,002h,000h,001h,000h,002h,000h,000h,0c0h	; 5629  ...............

; ======================================================================
; CODIGO 0x5638..0x5653  (27 bytes)
; ======================================================================


borra_sprites:		; Vacia las dos tablas de sprites
	ld hl,05653h		;5638   ; la orden, en 0x5653
	call vdp_orden_hl		;563b   ; vdp_orden_hl: La de HL
	ld hl,0cd32h		;563e   ; 0xCD32 colores de los sprites, tabla 0
	ld de,0cd33h		;5641   ; 0xCD33 colores, el segundo
	ld bc,0003fh		;5644
	ld (hl),0ffh		;5647   ; colores de sprites, por escribir
	ldir		;5649
	xor a			;564b
	ld (0cd18h),a		;564c   ; 0xCD18 que tabla de sprites se escribe
	ld (0cd19h),a		;564f   ; 0xCD19 juego de patrones de sprites (R#6)
	ret			;5652

; ----------------------------------------------------------------------
; DATOS vdp_borra_sprites: Orden del VDP: 16 lineas de la pagina 1 desde la
;   240, con 0xD8
;   0x5653..0x5662  (15 bytes)
DATA_vdp_borra_sprites:
	defb 000h,000h,000h,000h,000h,000h,0f0h,001h,000h,001h,010h,000h,0d8h,000h,0c0h	; 5653  ...............

; ======================================================================
; CODIGO 0x5662..0x5986  (804 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== ORDENES DEL VDP =====
; ----------------------------------------------------------------------
vdp_orden:		; La de CD00
	ld hl,0cd00h		;5662   ; 0xCD00 orden del VDP: X de origen
vdp_orden_hl:		; La de HL: 15 bytes, de R#32 a R#46
	call vdp_libre		;5665   ; vdp_libre: Espera a que acabe la anterior
	di			;5668
	ld a,020h		;5669   ; R#32: primer registro de la orden
	out (c),a		;566b
	ld a,091h		;566d   ; R#17: seguidos
	out (c),a		;566f
	ei			;5671
	inc c			;5672
	inc c			;5673
	ld b,00fh		;5674
	otir		;5676
	dec c			;5678
	dec c			;5679
	ret			;567a
vdp_libre:		; Espera a que acabe la anterior
	ld bc,(00007h)		;567b   ; 0x0007 el puerto del VDP
	inc c			;567f
vdp_libre1:		; S#2, bit 0
	di			;5680
	ld a,002h		;5681   ; S#2
	out (c),a		;5683
	ld a,08fh		;5685   ; R#15
	out (c),a		;5687
	in a,(c)		;5689   ; el estado
	ld b,000h		;568b   ; S#0
	out (c),b		;568d
	ld b,08fh		;568f   ; R#15
	out (c),b		;5691
	ei			;5693
	rrca			;5694
	jr c,vdp_libre1		;5695   ; vdp_libre1: S#2, bit 0
	ret			;5697
cola:		; Si el VDP esta libre, manda la primera orden de la cola; con acarreo, quedan mas
	ld a,(0cd1dh)		;5698   ; 0xCD1D ordenes del VDP en cola
	or a			;569b
	ret z			;569c
	ld hl,(0cd1ch)		;569d   ; 0xCD1C la primera orden de la cola
	ld h,000h		;56a0
	add hl,hl			;56a2   ; x2
	add hl,hl			;56a3   ; x4
	add hl,hl			;56a4   ; x8
	ld bc,0d000h		;56a5   ; la primera
	add hl,bc			;56a8
	ld bc,(00007h)		;56a9   ; 0x0007 el puerto del VDP
	inc c			;56ad
	di			;56ae
	ld a,002h		;56af   ; S#2
	out (c),a		;56b1
	ld a,08fh		;56b3   ; R#15
	out (c),a		;56b5
	in a,(c)		;56b7   ; el estado
	ld b,000h		;56b9   ; S#0
	out (c),b		;56bb
	ld b,08fh		;56bd   ; R#15
	out (c),b		;56bf
	ei			;56c1
	rrca			;56c2
	ret c			;56c3   ; aun esta ocupado
	di			;56c4
	ld a,020h		;56c5   ; R#32: primer registro de la orden
	out (c),a		;56c7
	ld a,091h		;56c9   ; R#17: seguidos
	out (c),a		;56cb
	ei			;56cd
	inc c			;56ce
	inc c			;56cf
	outi		;56d0   ; X de origen
	xor a			;56d2
	out (c),a		;56d3   ; R#32: X de origen
	outi		;56d5   ; Y de origen
	ld a,(hl)			;56d7   ; el byte 2: los bits 0 y 1, pagina de origen; los 2 y 3, la de destino
	inc hl			;56d8
	ld d,a			;56d9
	and 003h		;56da
	out (c),a		;56dc   ; R#33: su bit alto
	outi		;56de   ; X de destino
	xor a			;56e0
	out (c),a		;56e1   ; R#34: Y de origen
	outi		;56e3   ; Y de destino
	ld a,d			;56e5
	and 00ch		;56e6
	rrca			;56e8
	rrca			;56e9
	out (c),a		;56ea   ; R#35: la pagina de origen
	outi		;56ec   ; ancho
	xor a			;56ee
	out (c),a		;56ef   ; R#36: X de destino
	outi		;56f1   ; alto
	out (c),a		;56f3   ; R#37: su bit alto
	out (c),a		;56f5   ; R#38: Y de destino
	out (c),a		;56f7   ; R#39: la pagina de destino
	outi		;56f9   ; la orden
	ld hl,0cd1ch		;56fb   ; 0xCD1C la primera orden de la cola
	inc (hl)			;56fe
	ld hl,0cd1dh		;56ff   ; una menos
	dec (hl)			;5702
	scf			;5703
	ret nz			;5704
	or a			;5705
	ret			;5706
hueco_cola:		; HL = hueco para una orden; si esta llena, la vacia
	ld a,(0cd1dh)		;5707   ; 0xCD1D ordenes del VDP en cola
	cp 0ffh		;570a
	jr c,hueco_cola1		;570c   ; hueco_cola1: El siguiente al ultimo
	call cola		;570e   ; cola: Si el VDP esta libre, manda la primera orden de la cola
	jr hueco_cola		;5711   ; hueco_cola: HL = hueco para una orden
hueco_cola1:		; El siguiente al ultimo
	ld b,a			;5713
	ld a,(0cd1ch)		;5714   ; 0xCD1C la primera orden de la cola
	add a,b			;5717
	ld l,a			;5718
	ld h,000h		;5719
	add hl,hl			;571b   ; x2
	add hl,hl			;571c   ; x4
	add hl,hl			;571d   ; x8
	ld bc,0d000h		;571e   ; 0xD000 la cola del VDP (256 ordenes de 8 bytes)
	add hl,bc			;5721
	ret			;5722

; ----------------------------------------------------------------------
; ===== MANDOS =====
; ----------------------------------------------------------------------
mandos:		; L = lo que pulsa cualquiera de los dos; H = lo del cuadro anterior
	ld hl,(0cd14h)		;5723   ; 0xCD14 mando 1: ahora y antes
	ld a,(0cd17h)		;5726   ; 0xCD17 mando 2, antes
	or h			;5729
	ld h,a			;572a
	ld a,(0cd16h)		;572b   ; 0xCD16 mando 2: ahora y antes
	or l			;572e
	ld l,a			;572f
	ret			;5730
mando1:		; El del primero
	ld hl,(0cd14h)		;5731   ; 0xCD14 mando 1: ahora y antes
	ld a,l			;5734
	ret			;5735
mando_lanza:		; El de quien lanza: el 1 si solo se lanza, el 2 en lo demas
	ld a,(0cc01h)		;5736   ; 0xCC01 modo: 0 batear, 1 lanzar, 2 dos jugadores, 3 demostracion
	cp 001h		;5739
	jr nz,mando_lanza2		;573b   ; mando_lanza2: El 2
	ld hl,(0cd14h)		;573d   ; 0xCD14 mando 1: ahora y antes
	ld a,l			;5740
	ret			;5741
mando_lanza2:		; El 2
	ld hl,(0cd16h)		;5742   ; 0xCD16 mando 2: ahora y antes
	ld a,l			;5745
	ret			;5746
lee_mandos:		; Guarda lo de antes y vuelve a leer
	ld a,(0cd14h)		;5747   ; 0xCD14 mando 1: ahora y antes
	ld (0cd15h),a		;574a   ; 0xCD15 mando 1, antes
	ld a,(0cd16h)		;574d   ; 0xCD16 mando 2: ahora y antes
	ld (0cd17h),a		;5750   ; 0xCD17 mando 2, antes
	ld a,(0cd12h)		;5753   ; 0xCD12 fila 7 del teclado: ahora y antes
	ld (0cd13h),a		;5756   ; 0xCD13 fila 7, antes
	call lee_joysticks		;5759   ; lee_joysticks: Los dos puertos, con el PSG
	jp lee_teclas		;575c   ; lee_teclas: Suma el teclado
lee_joysticks:		; Los dos puertos, con el PSG
	ld a,007h		;575f
	call 00096h		;5761   ; BIOS RDPSG - Reads value from PSG-register | RDPSG
	and 03fh		;5764
	or 080h		;5766
	ld e,a			;5768
	ld a,007h		;5769
	call 00093h		;576b   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	ld a,00fh		;576e
	call 00096h		;5770   ; BIOS RDPSG - Reads value from PSG-register | RDPSG
	and 0bfh		;5773
	ld b,a			;5775
	ld e,a			;5776
	ld a,00fh		;5777   ; el puerto 1
	call 00093h		;5779   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	ld a,00eh		;577c
	call 00096h		;577e   ; BIOS RDPSG - Reads value from PSG-register | RDPSG
	cpl			;5781
	ld (0cd14h),a		;5782   ; 0xCD14 mando 1: ahora y antes
	ld a,b			;5785
	or 040h		;5786
	ld e,a			;5788
	ld a,00fh		;5789   ; el puerto 2
	call 00093h		;578b   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	ld a,00eh		;578e
	call 00096h		;5790   ; BIOS RDPSG - Reads value from PSG-register | RDPSG
	cpl			;5793
	ld (0cd16h),a		;5794   ; 0xCD16 mando 2: ahora y antes
	ret			;5797
lee_teclas:		; Suma el teclado: cursores y espacio al primero; A, S, W, Z, SHIFT y CTRL al segundo
	ld a,008h		;5798   ; fila 8: cursores y espacio
	call 00141h		;579a   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
	cpl			;579d
	ld b,000h		;579e
	add a,a			;57a0   ; x2
	rl b		;57a1
	sla b		;57a3
	add a,a			;57a5   ; x2
	rl b		;57a6
	add a,a			;57a8   ; x2
	rl b		;57a9
	add a,a			;57ab   ; x2
	jr nc,lee_teclas1		;57ac   ; lee_teclas1: El espacio, el boton 1
	set 2,b		;57ae
lee_teclas1:		; El espacio, el boton 1
	and 010h		;57b0
	or b			;57b2
	ld b,a			;57b3
	ld a,002h		;57b4   ; fila 2: la barra y el guion bajo, los dos botones
	call 00141h		;57b6   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
	cpl			;57b9
	and 030h		;57ba
	or b			;57bc
	ld b,a			;57bd
	ld a,(0cd14h)		;57be   ; 0xCD14 mando 1: ahora y antes
	or b			;57c1
	ld (0cd14h),a		;57c2   ; 0xCD14 mando 1: ahora y antes
	ld a,002h		;57c5   ; y la A, a la izquierda, al mando 2
	call 00141h		;57c7   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
	cpl			;57ca
	ld b,000h		;57cb
	and 040h		;57cd
	jr z,lee_teclas2		;57cf   ; lee_teclas2: Fila 5
	set 2,b		;57d1
lee_teclas2:		; Fila 5: S, a la derecha
	ld a,005h		;57d3
	call 00141h		;57d5   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
	cpl			;57d8
	bit 0,a		;57d9   ; tiempo
	jr z,lee_teclas3		;57db   ; lee_teclas3: W, arriba
	set 3,b		;57dd
lee_teclas3:		; W, arriba
	bit 4,a		;57df
	jr z,lee_teclas4		;57e1   ; lee_teclas4: Z, abajo
	set 0,b		;57e3
lee_teclas4:		; Z, abajo
	and 080h		;57e5
	rlca			;57e7
	rlca			;57e8
	or b			;57e9
	ld b,a			;57ea
	ld a,006h		;57eb   ; fila 6: SHIFT y CTRL, los botones
	call 00141h		;57ed   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
	cpl			;57f0
	and 003h		;57f1
	rlca			;57f3
	rlca			;57f4
	rlca			;57f5
	rlca			;57f6
	or b			;57f7
	ld b,a			;57f8
	ld a,(0cd16h)		;57f9   ; 0xCD16 mando 2: ahora y antes
	or b			;57fc
	ld (0cd16h),a		;57fd   ; 0xCD16 mando 2: ahora y antes
	ld a,007h		;5800
	call 00141h		;5802   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | fila 7: STOP
	cpl			;5805
	ld (0cd12h),a		;5806   ; 0xCD12 fila 7 del teclado: ahora y antes
	ret			;5809

; ----------------------------------------------------------------------
; ===== DEL DISCO A LA RAM =====
; ----------------------------------------------------------------------
lee_banco:		; Deja en 0x8000 los 32 sectores del banco A
	ld hl,0cd0fh		;580a   ; 0xCD0F banco leido en 0x8000
	cp (hl)			;580d   ; ya esta
	ret z			;580e
	push af			;580f
	sub 002h		;5810
	ld l,a			;5812
	ld h,000h		;5813
	add hl,hl			;5815   ; 32 sectores por banco
	add hl,hl			;5816   ; x4
	add hl,hl			;5817   ; x8
	add hl,hl			;5818   ; x16
	add hl,hl			;5819   ; x2
	inc h			;581a   ; desde el sector 256
	ld de,08000h		;581b   ; 0x8000 el banco leido del disco
	ld b,020h		;581e   ; 16 KB
	xor a			;5820
lee_banco1:		; Si falla, lo intenta otra vez, sin fin
	call 0c103h		;5821   ; b01 c_lee: Lee sectores
	jr c,lee_banco1		;5824   ; lee_banco1: Si falla, lo intenta otra vez, sin fin
	pop af			;5826
	ld (0cd0fh),a		;5827   ; 0xCD0F banco leido en 0x8000
	ret			;582a
azar:		; Numero al azar: x5 + 1
	ld a,(0cd1fh)		;582b   ; 0xCD1F semilla del azar
	ld b,a			;582e
	add a,a			;582f   ; x2
	add a,a			;5830   ; x4
	add a,b			;5831
	inc a			;5832
	ld (0cd1fh),a		;5833   ; 0xCD1F semilla del azar
	ret			;5836

; ----------------------------------------------------------------------
; ===== SONIDO =====
; ----------------------------------------------------------------------
prepara_sonido:		; El motor busca los chips
	ld a,002h		;5837   ; banco 0x02
	call lee_banco		;5839   ; lee_banco: Deja en 0x8000 los 32 sectores del banco A
	jp 09e60h		;583c   ; b02 s_empieza: Busca los chips y calla
suena:		; A = sonido
	push af			;583f
	call banco_sonido		;5840   ; banco_sonido: Los bancos 2 y 3 llevan el motor
	pop af			;5843
	jp 09e66h		;5844   ; b02 s_toca: A = sonido
calla:		; Para todo
	call banco_sonido		;5847   ; banco_sonido: Los bancos 2 y 3 llevan el motor
	jp 09e69h		;584a   ; b02 s_calla: Para todas las voces
para_sonido:		; Pausa
	call banco_sonido		;584d   ; banco_sonido: Los bancos 2 y 3 llevan el motor
	jp 09e6ch		;5850   ; b02 s_pausa: Pausa
sigue_sonido:		; Sigue
	call banco_sonido		;5853   ; banco_sonido: Los bancos 2 y 3 llevan el motor
	jp 09e6fh		;5856   ; b02 s_sigue: Sigue
banco_sonido:		; Los bancos 2 y 3 llevan el motor: si no esta ninguno, lee el del estadio
	ld a,(0cd0fh)		;5859   ; 0xCD0F banco leido en 0x8000
	and 0feh		;585c
	cp 002h		;585e
	ret z			;5860
	ld a,(0cc03h)		;5861   ; 0xCC03 estadio: 0 Dome, 1 Aozora
	add a,002h		;5864
	jp lee_banco		;5866   ; lee_banco: Deja en 0x8000 los 32 sectores del banco A

; ----------------------------------------------------------------------
; ===== SUBIR DIBUJOS A LA VRAM =====
; ----------------------------------------------------------------------
sube_letras:		; Las letras y los rotulos, que se quedan
	ld a,005h		;5869   ; banco 0x05
	call lee_banco		;586b   ; lee_banco: Deja en 0x8000 los 32 sectores del banco A
	ld hl,08000h		;586e   ; 0x8000 el banco leido del disco
	ld a,01ch		;5871
	jp sube_8000		;5873   ; sube_8000: A x 256 bytes desde 8000 a la VRAM HL
sube_campo:		; Las casillas del estadio, si no son las que hay
	ld a,(0cc11h)		;5876   ; 0xCC11 campo que hay en la VRAM
	ld b,a			;5879
	ld a,(0cc03h)		;587a   ; 0xCC03 estadio: 0 Dome, 1 Aozora
	cp b			;587d
	ret z			;587e
	ld (0cc11h),a		;587f   ; 0xCC11 campo que hay en la VRAM
	add a,006h		;5882   ; bancos 6 y 7
	call lee_banco		;5884   ; lee_banco: Deja en 0x8000 los 32 sectores del banco A
	ld hl,04000h		;5887
	ld a,040h		;588a   ; 16 KB
	jp sube_8000		;588c   ; sube_8000: A x 256 bytes desde 8000 a la VRAM HL
sube_titulo1:		; Los dibujos del titulo y los menus
	ld a,005h		;588f   ; banco 0x05
	call lee_banco		;5891   ; lee_banco: Deja en 0x8000 los 32 sectores del banco A
	ld hl,09c00h		;5894
	ld a,014h		;5897
	jp sube_a000		;5899   ; sube_a000: Y desde A000
sube_titulo2:		; Y otros 8 KB
	ld a,008h		;589c   ; banco 0x08
	call lee_banco		;589e   ; lee_banco: Deja en 0x8000 los 32 sectores del banco A
	ld hl,0b000h		;58a1
	ld a,020h		;58a4
	jp sube_8000		;58a6   ; sube_8000: A x 256 bytes desde 8000 a la VRAM HL
sube_resultado:		; Los del resultado
	ld a,008h		;58a9   ; banco 0x08
	call lee_banco		;58ab   ; lee_banco: Deja en 0x8000 los 32 sectores del banco A
	ld hl,09c00h		;58ae
	ld a,020h		;58b1
	jp sube_a000		;58b3   ; sube_a000: Y desde A000
sube_rotulos:		; Los rotulos de la jugada
	ld a,009h		;58b6   ; banco 0x09
	call lee_banco		;58b8   ; lee_banco: Deja en 0x8000 los 32 sectores del banco A
	ld hl,0d000h		;58bb   ; 0xD000 la cola del VDP (256 ordenes de 8 bytes)
	ld a,028h		;58be
	jp sube_8000		;58c0   ; sube_8000: A x 256 bytes desde 8000 a la VRAM HL
sube_bateador:		; Las siete posturas del bateador, por su uniforme y su lado
	ld a,(0cc12h)		;58c3   ; 0xCC12 bateador que hay en la VRAM
	ld b,a			;58c6
	ld a,(0cc1ah)		;58c7   ; 0xCC1A bateador: bit 0 zurdo, bit 1 los dos lados, bit 2 uniforme
	and 005h		;58ca   ; los bits que cambian el dibujo
	cp b			;58cc
	ret z			;58cd
	ld (0cc12h),a		;58ce   ; 0xCC12 bateador que hay en la VRAM
	and 004h		;58d1
	rrca			;58d3
	rrca			;58d4
	add a,00ch		;58d5   ; uniforme: banco 0x0C o 0x0D
	call lee_banco		;58d7   ; lee_banco: Deja en 0x8000 los 32 sectores del banco A
	ld a,(0cc1ah)		;58da   ; 0xCC1A bateador: bit 0 zurdo, bit 1 los dos lados, bit 2 uniforme
	and 001h		;58dd   ; lado: 8000 o A000
	ld hl,08000h		;58df   ; 0x8000 el banco leido del disco
	jr z,sube_bateador1		;58e2   ; sube_bateador1: Siete juegos de patrones, cada 0x800
	ld hl,0a000h		;58e4   ; 0xA000 el banco leido, segunda mitad
sube_bateador1:		; Siete juegos de patrones, cada 0x800
	exx			;58e7   ; cambia de registros
	ld hl,00400h		;58e8
	exx			;58eb   ; cambia de registros
	ld a,007h		;58ec
sube_bateador2:		; 1 KB cada uno
	exx			;58ee   ; cambia de registros
	call vram_escribe		;58ef   ; vram_escribe: Prepara la VRAM para escribir en HL
	ld bc,00800h		;58f2
	add hl,bc			;58f5
	exx			;58f6   ; cambia de registros
	ld bc,(00007h)		;58f7   ; 0x0007 el puerto del VDP
	ld b,000h		;58fb
	otir		;58fd
	otir		;58ff
	otir		;5901
	otir		;5903
	dec a			;5905
	jr nz,sube_bateador2		;5906   ; sube_bateador2: 1 KB cada uno
	ret			;5908
sube_lanzador:		; Las posturas del lanzador, diestro o zurdo
	ld a,(0cc13h)		;5909   ; 0xCC13 lanzador que hay en la VRAM
	ld b,a			;590c
	ld a,(0cc2ah)		;590d   ; 0xCC2A lanzador: bit 0 zurdo, bit 1 de lado
	cp b			;5910
	ret z			;5911
	ld (0cc13h),a		;5912   ; 0xCC13 lanzador que hay en la VRAM
	ld a,00ah		;5915   ; banco 0x0A
	call lee_banco		;5917   ; lee_banco: Deja en 0x8000 los 32 sectores del banco A
	ld hl,09c00h		;591a
	ld a,(0cc2ah)		;591d   ; 0xCC2A lanzador: bit 0 zurdo, bit 1 de lado
	and 001h		;5920
	ld a,020h		;5922
	jp z,sube_8000		;5924   ; sube_8000: A x 256 bytes desde 8000 a la VRAM HL
	jp sube_a000		;5927   ; sube_a000: Y desde A000
sube_cerca:		; Receptor y bola, repetidos en los ocho juegos de patrones
	ld a,00eh		;592a   ; banco 0x0E
	call lee_banco		;592c   ; lee_banco: Deja en 0x8000 los 32 sectores del banco A
	ld hl,00000h		;592f
	ld a,008h		;5932
sube_cerca1:		; Uno
	push hl			;5934
	call vram_escribe		;5935   ; vram_escribe: Prepara la VRAM para escribir en HL
	ld hl,0a000h		;5938   ; 0xA000 el banco leido, segunda mitad
	ld b,000h		;593b
	otir		;593d
	otir		;593f
	otir		;5941
	otir		;5943
	pop hl			;5945
	ld bc,00800h		;5946
	add hl,bc			;5949
	dec a			;594a
	jr nz,sube_cerca1		;594b   ; sube_cerca1: Uno
	ret			;594d
sube_lejos:		; Figuras de la vista de lejos y, del banco 0x0F, el letrero del jonron
	ld a,00eh		;594e   ; banco 0x0E
	call lee_banco		;5950   ; lee_banco: Deja en 0x8000 los 32 sectores del banco A
	ld hl,0bc00h		;5953   ; VRAM 0xBC00
	ld a,014h		;5956   ; 20 x 256 bytes
	call sube_8000		;5958   ; sube_8000: A x 256 bytes desde 8000 a la VRAM HL
	ld a,00fh		;595b   ; banco 0x0F
	call lee_banco		;595d   ; lee_banco: Deja en 0x8000 los 32 sectores del banco A
	ld hl,03800h		;5960
	ld a,002h		;5963
	jp sube_8000		;5965   ; sube_8000: A x 256 bytes desde 8000 a la VRAM HL
sube_8000:		; A x 256 bytes desde 8000 a la VRAM HL
	call vram_escribe		;5968   ; vram_escribe: Prepara la VRAM para escribir en HL
	ld hl,08000h		;596b   ; 0x8000 el banco leido del disco
	jr sube_paginas		;596e   ; sube_paginas: Paginas de 256
sube_a000:		; Y desde A000
	call vram_escribe		;5970   ; vram_escribe: Prepara la VRAM para escribir en HL
	ld hl,0a000h		;5973   ; 0xA000 el banco leido, segunda mitad
	jr sube_paginas		;5976   ; sube_paginas: Paginas de 256
sube_paginas:		; Paginas de 256
	ld b,000h		;5978
sube_pagina:		; Una
	otir		;597a
	dec a			;597c
	jr nz,sube_pagina		;597d   ; sube_pagina: Una
	ret			;597f
guarda_fondo:		; Copia un trozo de la pantalla para el resultado
	ld hl,05986h		;5980
	jp vdp_orden_hl		;5983   ; vdp_orden_hl: La de HL

; ----------------------------------------------------------------------
; DATOS vdp_guarda_fondo: Orden del VDP
;   0x5986..0x5995  (15 bytes)
DATA_vdp_guarda_fondo:
	defb 000h,000h,038h,001h,000h,000h,000h,003h,000h,001h,040h,000h,000h,000h,0d0h	; 5986  ..8.......@....

; ======================================================================
; CODIGO 0x5995..0x599b  (6 bytes)
; ======================================================================


repone_fondo:		; Y lo devuelve
	ld hl,0599bh		;5995
	jp vdp_orden_hl		;5998   ; vdp_orden_hl: La de HL

; ----------------------------------------------------------------------
; DATOS vdp_repone_fondo: Orden del VDP
;   0x599b..0x59aa  (15 bytes)
DATA_vdp_repone_fondo:
	defb 000h,000h,000h,003h,000h,000h,038h,001h,000h,001h,040h,000h,000h,000h,0d0h	; 599b  ......8...@....

; ======================================================================
; CODIGO 0x59aa..0x59ee  (68 bytes)
; ======================================================================


figura:		; Pide el dibujo de un defensor, si ha cambiado
	ld a,(ix+001h)		;59aa   ; +0x01 postura o figura
	cp (ix+01fh)		;59ad   ; el que tiene
	ret z			;59b0
	ld (ix+01fh),a		;59b1   ; +0x1F figura que tiene
	ld hl,059eeh		;59b4
	ld de,0cd00h		;59b7   ; 0xCD00 orden del VDP: X de origen
	ld bc,0000fh		;59ba
	ldir		;59bd
	ld a,(ix+01fh)		;59bf   ; +0x1F figura que tiene
	ld b,a			;59c2
	and 001h		;59c3   ; columna: par o impar
	rrca			;59c5
	ld (0cd00h),a		;59c6   ; 0xCD00 orden del VDP: X de origen
	ld a,b			;59c9
	and 0feh		;59ca
	rrca			;59cc   ; fila: dos por linea
	add a,078h		;59cd
	ld (0cd02h),a		;59cf   ; 0xCD02 orden: Y de origen
	ld a,(ix+01eh)		;59d2   ; +0x1E patron de sprite donde va
	ld b,a			;59d5   ; donde va
	and 0f8h		;59d6
	add a,a			;59d8   ; x2
	add a,a			;59d9   ; x4
	add a,a			;59da   ; x8
	add a,a			;59db   ; x16
	ld (0cd04h),a		;59dc   ; 0xCD04 orden: X de destino
	ld a,b			;59df
	and 0f0h		;59e0
	rrca			;59e2   ; la cifra alta
	rrca			;59e3
	rrca			;59e4
	rrca			;59e5
	add a,070h		;59e6
	ld (0cd06h),a		;59e8   ; 0xCD06 orden: Y de destino
	jp vdp_orden		;59eb   ; vdp_orden: La de CD00

; ----------------------------------------------------------------------
; DATOS vdp_figura: Orden del VDP: 128 por 1 puntos, 64 bytes de patrones de
;   sprite
;   0x59ee..0x59fd  (15 bytes)
DATA_vdp_figura:
	defb 000h,000h,078h,001h,000h,000h,070h,000h,080h,000h,001h,000h,000h,000h,0d0h	; 59ee  ..x...p........

; ======================================================================
; CODIGO 0x59fd..0x5a24  (39 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LOS ACTORES =====
; ----------------------------------------------------------------------
actores_cerca:		; Llama a la rutina de cada una de las ocho fichas de 7D00
	ld ix,07d00h		;59fd   ; 0x7D00 bateador o bola golpeada: marcas
	ld c,000h		;5a01
actor_cerca:		; Una
	push bc			;5a03
	ld b,000h		;5a04
	ld hl,05a24h		;5a06   ; su rutina
	add hl,bc			;5a09
	ld a,(hl)			;5a0a
	inc hl			;5a0b
	ld h,(hl)			;5a0c
	ld l,a			;5a0d
	ld bc,actor_cerca2		;5a0e   ; a donde vuelve
	push bc			;5a11   ; `jp` con la vuelta en la pila: una llamada
	jp (hl)			;5a12
actor_cerca2:		; La siguiente
	call cola		;5a13   ; cola: Si el VDP esta libre, manda la primera orden de la cola
	ld bc,00020h		;5a16
	add ix,bc		;5a19
	pop bc			;5a1b
	inc c			;5a1c
	inc c			;5a1d
	ld a,c			;5a1e
	cp 010h		;5a1f
	jr c,actor_cerca		;5a21   ; actor_cerca: Una
	ret			;5a23

; ----------------------------------------------------------------------
; DATOS t_actores_cerca: Bateador, tres huecos, lanzador, receptor, bola y
;   sombra
;   0x5a24..0x5a34  (16 bytes)
DATA_t_actores_cerca:
	defw 05dc9h	; 5a24  -> bateador
	defw 06536h	; 5a26  -> hueco1
	defw 06537h	; 5a28  -> hueco2
	defw 06538h	; 5a2a  -> hueco3
	defw 0653dh	; 5a2c  -> lanzador
	defw 0668eh	; 5a2e  -> receptor
	defw 06acfh	; 5a30  -> bola
	defw 06c5bh	; 5a32  -> sombra

; ======================================================================
; CODIGO 0x5a34..0x5a5b  (39 bytes)
; ======================================================================


actores_lejos:		; Lo mismo con las 21 de la vista de lejos
	ld ix,07d00h		;5a34   ; 0x7D00 bateador o bola golpeada: marcas
	ld c,000h		;5a38
actor_lejos:		; Una
	push bc			;5a3a
	ld b,000h		;5a3b
	ld hl,05a5bh		;5a3d   ; su rutina
	add hl,bc			;5a40
	ld a,(hl)			;5a41
	inc hl			;5a42
	ld h,(hl)			;5a43
	ld l,a			;5a44
	ld bc,actor_lejos2		;5a45   ; a donde vuelve
	push bc			;5a48   ; como en 5A11
	jp (hl)			;5a49
actor_lejos2:		; La siguiente
	call cola		;5a4a   ; cola: Si el VDP esta libre, manda la primera orden de la cola
	ld bc,00020h		;5a4d
	add ix,bc		;5a50
	pop bc			;5a52
	inc c			;5a53
	inc c			;5a54
	ld a,c			;5a55
	cp 02ah		;5a56
	jr c,actor_lejos		;5a58   ; actor_lejos: Una
	ret			;5a5a

; ----------------------------------------------------------------------
; DATOS t_actores_lejos: Bola, sombra, cuatro huecos, los nueve defensores y
;   seis huecos
;   0x5a5b..0x5a85  (42 bytes)
DATA_t_actores_lejos:
	defw 06cbfh	; 5a5b  -> pelota
	defw 0715ch	; 5a5d  -> pelota_sombra
	defw 06539h	; 5a5f  -> hueco4
	defw 0653ah	; 5a61  -> hueco5
	defw 0653bh	; 5a63  -> hueco6
	defw 0653ch	; 5a65  -> hueco7
	defw 066c8h	; 5a67  -> defensa_lanzador
	defw 067ech	; 5a69  -> defensa_receptor
	defw 068d0h	; 5a6b  -> defensa_primera
	defw 06919h	; 5a6d  -> defensa_segunda
	defw 06962h	; 5a6f  -> defensa_tercera
	defw 069abh	; 5a71  -> defensa_corto
	defw 069f4h	; 5a73  -> defensa_izquierdo
	defw 06a3dh	; 5a75  -> defensa_central
	defw 06a86h	; 5a77  -> defensa_derecho
	defw 071ebh	; 5a79  -> hueco8
	defw 071ech	; 5a7b  -> hueco9
	defw 071edh	; 5a7d  -> hueco10
	defw 071eeh	; 5a7f  -> hueco11
	defw 071efh	; 5a81  -> hueco12
	defw 071f0h	; 5a83  -> hueco13

; ======================================================================
; CODIGO 0x5a85..0x5b90  (267 bytes)
; ======================================================================


mueve:		; Suma a Y, X y altura sus velocidades
	ld a,(ix+004h)		;5a85   ; +0x04 Y, fraccion
	add a,(ix+00ah)		;5a88   ; +0x0A velocidad en Y, fraccion
	ld (ix+004h),a		;5a8b   ; +0x04 Y, fraccion
	ld a,(ix+005h)		;5a8e   ; +0x05 Y
	adc a,(ix+00bh)		;5a91   ; +0x0B velocidad en Y
	ld (ix+005h),a		;5a94   ; +0x05 Y
	ld a,(ix+006h)		;5a97   ; +0x06 X, fraccion
	add a,(ix+00ch)		;5a9a   ; +0x0C velocidad en X, fraccion
	ld (ix+006h),a		;5a9d   ; +0x06 X, fraccion
	ld a,(ix+007h)		;5aa0   ; +0x07 X
	adc a,(ix+00dh)		;5aa3   ; +0x0D velocidad en X
	ld (ix+007h),a		;5aa6   ; +0x07 X
	ld a,(ix+008h)		;5aa9   ; +0x08 altura, fraccion
	add a,(ix+00eh)		;5aac   ; +0x0E velocidad hacia arriba, fraccion
	ld (ix+008h),a		;5aaf   ; +0x08 altura, fraccion
	ld a,(ix+009h)		;5ab2   ; +0x09 altura
	adc a,(ix+00fh)		;5ab5   ; +0x0F velocidad hacia arriba
	ld (ix+009h),a		;5ab8   ; +0x09 altura
	ret			;5abb
carga_bateador:		; Los 16 bytes del bateador CC0C
	ld hl,(0cc0ch)		;5abc   ; 0xCC0C bateador: cual (0 a 29)
	ld h,000h		;5abf
	add hl,hl			;5ac1   ; x2
	add hl,hl			;5ac2   ; x4
	add hl,hl			;5ac3   ; x8
	add hl,hl			;5ac4   ; x16
	ld bc,071f1h		;5ac5
	add hl,bc			;5ac8
	ld de,0cc14h		;5ac9   ; 0xCC14 bateador: nombre (5 letras)
	ld bc,00010h		;5acc
	ldir		;5acf
	ret			;5ad1
carga_lanzador:		; Los del lanzador CC0D
	ld hl,(0cc0dh)		;5ad2   ; 0xCC0D lanzador: cual (0 a 29)
	ld h,000h		;5ad5
	add hl,hl			;5ad7   ; x2
	add hl,hl			;5ad8   ; x4
	add hl,hl			;5ad9   ; x8
	add hl,hl			;5ada   ; x16
	ld bc,073f1h		;5adb
	add hl,bc			;5ade
	ld de,0cc24h		;5adf   ; 0xCC24 lanzador: nombre (5 letras)
	ld bc,00010h		;5ae2
	ldir		;5ae5
	ret			;5ae7

; ----------------------------------------------------------------------
; ===== CHOQUES =====
; ----------------------------------------------------------------------
pelotazo:		; Con acarreo, la bola le ha dado al bateador
	ld a,(ix+001h)		;5ae8   ; +0x01 postura; bit 3, zurdo; bit 4, el otro dibujo
	and 007h		;5aeb
	cp 002h		;5aed   ; si ya mueve el bate, no
	ret nc			;5aef
	ld iy,07dc0h		;5af0   ; 0x7DC0 bola lanzada: marcas
	ld a,(iy+009h)		;5af4   ; +0x09 altura
	cp 010h		;5af7   ; por debajo de 0x10 de altura ya no
	ccf			;5af9
	ret nc			;5afa
	ld a,(ix+005h)		;5afb   ; +0x05 Y
	sub 020h		;5afe   ; 0x20 puntos por encima de los pies
	cp (iy+005h)		;5b00   ; +0x05 Y
	ret nc			;5b03
	add a,00ch		;5b04   ; 12 de alto
	cp (iy+005h)		;5b06   ; +0x05 Y
	ccf			;5b09
	ret nc			;5b0a
	ld a,(ix+007h)		;5b0b   ; +0x07 X
	sub 006h		;5b0e
	cp (iy+007h)		;5b10   ; +0x07 X
	ret nc			;5b13
	add a,00ch		;5b14   ; 12 de ancho
	cp (iy+007h)		;5b16   ; +0x07 X
	ccf			;5b19
	ret			;5b1a
da_a_la_bola:		; Con acarreo, el bate le ha dado: CC20 es lo pronto que ha sido y CC21 en que parte
	or a			;5b1b
	bit 6,(ix+000h)		;5b1c   ; solo una vez por golpe
	ret nz			;5b20
	bit 4,(ix+000h)		;5b21   ; ¿recoge el bate?
	ret nz			;5b25
	ld iy,07dc0h		;5b26   ; 0x7DC0 bola lanzada: marcas
	ld a,(iy+009h)		;5b2a   ; +0x09 altura
	cp 010h		;5b2d
	ccf			;5b2f
	ret nc			;5b30
	ld a,(ix+001h)		;5b31   ; +0x01 postura; bit 3, zurdo; bit 4, el otro dibujo
	and 007h		;5b34
	cp 002h		;5b36   ; posturas 2, 3 y 4
	ccf			;5b38
	ret nc			;5b39
	cp 005h		;5b3a
	ret nc			;5b3c
	sub 002h		;5b3d
	ld b,a			;5b3f   ; x3: tres momentos por postura
	add a,a			;5b40   ; x2
	add a,b			;5b41
	ld b,a			;5b42
	ld a,003h		;5b43
	sub (ix+011h)		;5b45   ; +0x11 cuenta
	add a,b			;5b48
	ld c,a			;5b49
	ld b,000h		;5b4a
	ld hl,05b90h		;5b4c
	add hl,bc			;5b4f
	ld a,(ix+005h)		;5b50   ; la altura del bate en cada momento
	add a,(hl)			;5b53
	cp (iy+005h)		;5b54   ; +0x05 Y
	ret nc			;5b57
	add a,010h		;5b58   ; 16 puntos de alto
	cp (iy+005h)		;5b5a   ; +0x05 Y
	ccf			;5b5d
	ret nc			;5b5e
	ld a,(ix+007h)		;5b5f   ; +0x07 X
	bit 3,(ix+001h)		;5b62   ; el lado del bate
	jr nz,da_a_la_bola2		;5b66   ; da_a_la_bola2: Zurdo
	add a,00bh		;5b68
	jr da_a_la_bola3		;5b6a   ; da_a_la_bola3: 31 puntos de largo
da_a_la_bola2:		; Zurdo
	sub 02bh		;5b6c
da_a_la_bola3:		; 31 puntos de largo
	cp (iy+007h)		;5b6e   ; +0x07 X
	ret nc			;5b71
	ld b,a			;5b72
	add a,01fh		;5b73
	cp (iy+007h)		;5b75   ; +0x07 X
	ccf			;5b78
	ret nc			;5b79
	ld a,(iy+007h)		;5b7a   ; +0x07 X
	sub b			;5b7d
	ld (0cc21h),a		;5b7e   ; 0xCC21 golpe: parte del bate
	ld a,c			;5b81
	bit 3,(ix+001h)		;5b82   ; +0x01 postura; bit 3, zurdo; bit 4, el otro dibujo
	jr z,da_a_la_bola4		;5b86   ; da_a_la_bola4: Le ha dado
	ld a,008h		;5b88   ; el zurdo, al reves
	sub c			;5b8a
da_a_la_bola4:		; Le ha dado
	ld (0cc20h),a		;5b8b   ; 0xCC20 golpe: lo pronto que ha sido
	scf			;5b8e
	ret			;5b8f

; ----------------------------------------------------------------------
; DATOS bate_y: Donde esta el bate en cada momento del golpe
;   0x5b90..0x5b99  (9 bytes)
DATA_bate_y:
	defb 0f0h,0ech,0e8h,0e4h,0e0h,0dch,0d8h,0d4h,0d0h	; 5b90  .........

; ======================================================================
; CODIGO 0x5b99..0x5c2c  (147 bytes)
; ======================================================================


buena_o_falta:		; Marca la bola de buena (bit 6) o de falta (bit 4)
	ld a,(ix+005h)		;5b99   ; +0x05 Y
	cp 062h		;5b9c   ; antes de las bases solo cuenta si ya ha botado
	jr c,buena_o_falta2		;5b9e   ; buena_o_falta2: Donde ha botado
	cp 072h		;5ba0
	jr c,buena_o_falta3		;5ba2   ; buena_o_falta3: Entre las dos lineas
	jr es_falta		;5ba4   ; es_falta: Falta
buena_o_falta2:		; Donde ha botado
	bit 6,(ix+000h)		;5ba6   ; ¿es buena?
	ret nz			;5baa
	bit 3,(ix+000h)		;5bab   ; ¿ha botado?
	ret z			;5baf
buena_o_falta3:		; Entre las dos lineas
	ld a,072h		;5bb0
	sub (ix+005h)		;5bb2   ; +0x05 Y
	add a,a			;5bb5   ; x2
	ld b,a			;5bb6
	ld a,(ix+007h)		;5bb7   ; +0x07 X
	cp 060h		;5bba
	jr nc,buena_o_falta4		;5bbc   ; buena_o_falta4: Lejos del centro
	ld a,0c0h		;5bbe
	sub (ix+007h)		;5bc0   ; +0x07 X
buena_o_falta4:		; Lejos del centro
	sub 060h		;5bc3
	cp b			;5bc5
	jr nc,es_falta		;5bc6   ; es_falta: Falta
	set 6,(ix+000h)		;5bc8   ; es buena
	ret			;5bcc
es_falta:		; Falta
	set 4,(ix+000h)		;5bcd   ; es falta
	bit 3,(ix+000h)		;5bd1   ; ¿ha botado?
	ret z			;5bd5
	ld a,031h		;5bd6   ; sonido 0x31, si ya habia botado
	jp suena		;5bd8   ; suena: A = sonido
valla:		; A = altura de lo que hay bajo el actor IX: 0 campo, 8 o 0x1C, valla o grada
	ld a,(ix+005h)		;5bdb   ; +0x05 Y
	srl a		;5bde
	ld (0cd2eh),a		;5be0   ; 0xCD2E fila del mapa
	ld a,(ix+007h)		;5be3   ; +0x07 X
	srl a		;5be6
	ld (0cd2fh),a		;5be8   ; 0xCD2F columna del mapa
	call casilla_mapa		;5beb   ; la casilla del campo
	ld d,a			;5bee
	and 0f8h		;5bef
	ld b,a			;5bf1
	ld a,(0cd2eh)		;5bf2   ; 0xCD2E fila del mapa
	cp 018h		;5bf5
	ccf			;5bf7
	rr b		;5bf8   ; un mapa de bits por estadio
	ld a,(0cc03h)		;5bfa   ; 0xCC03 estadio: 0 Dome, 1 Aozora
	or b			;5bfd
	rrca			;5bfe
	rrca			;5bff
	ld c,a			;5c00
	ld b,000h		;5c01
	ld hl,05c2ch		;5c03
	add hl,bc			;5c06
	ld a,d			;5c07
	and 007h		;5c08
	inc a			;5c0a
	ld b,a			;5c0b
	ld a,(hl)			;5c0c
valla_bit:		; El bit de esa casilla
	add a,a			;5c0d   ; x2
	dec b			;5c0e
	jr nz,valla_bit		;5c0f   ; valla_bit: El bit de esa casilla
	sbc a,a			;5c11   ; a cero, campo
	ret nc			;5c12
	ld a,(0cc03h)		;5c13   ; 0xCC03 estadio: 0 Dome, 1 Aozora
	or a			;5c16
	ld a,(0cd2eh)		;5c17   ; 0xCD2E fila del mapa
	jr nz,valla_otro		;5c1a   ; la valla del primero, mas alta por arriba
	cp 027h		;5c1c
	ld a,01ch		;5c1e
	ret c			;5c20
valla_baja:		; 8
	ld a,008h		;5c21
	ret			;5c23
valla_otro:		; La del segundo
	cp 02ah		;5c24
	ld a,01ch		;5c26
	ret c			;5c28
valla_baja2:		; 8
	ld a,008h		;5c29
	ret			;5c2b

; ----------------------------------------------------------------------
; DATOS vallas: Un bit por casilla: las que son valla o grada; 64 bytes por
;   estadio
;   0x5c2c..0x5cac  (128 bytes)
DATA_vallas:
	defb 07fh,0ffh,0ffh,0ffh,0ffh,09ch,071h,0ffh	; 5c2c  ......q.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5c34  ........
	defb 0ffh,0ffh,0ffh,0fch,01ch,00ch,00fh,0ffh	; 5c3c  ........
	defb 0ffh,0fch,0e7h,0b8h,000h,000h,000h,000h	; 5c44  ........
	defb 07fh,01ah,0edh,0e8h,000h,000h,000h,000h	; 5c4c  ........
	defb 000h,001h,0edh,0d7h,044h,002h,0c8h,000h	; 5c54  ....D...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 5c5c  ........
	defb 082h,0d0h,000h,000h,000h,000h,000h,000h	; 5c64  ........
	defb 000h,000h,000h,000h,004h,000h,07ch,0ffh	; 5c6c  ......|.
	defb 09fh,0ffh,0e0h,003h,0ffh,0ffh,0ffh,0ffh	; 5c74  ........
	defb 0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0f8h,038h	; 5c7c  .......8
	defb 006h,002h,0ffh,0ffh,080h,000h,000h,000h	; 5c84  ........
	defb 07fh,0fch,0f1h,0c9h,05dh,0b4h,000h,000h	; 5c8c  ....]...
	defb 000h,000h,000h,001h,0ffh,09eh,0e2h,0eah	; 5c94  ........
	defb 008h,001h,064h,000h,000h,000h,000h,000h	; 5c9c  ..d.....
	defb 000h,000h,000h,000h,0c2h,068h,000h,000h	; 5ca4  .....h..

; ======================================================================
; CODIGO 0x5cac..0x5fc0  (788 bytes)
; ======================================================================


zona_strike:		; Marca la bola (bit 5) si pasa por encima de la base
	bit 5,(ix+000h)		;5cac   ; ¿ha pasado por la zona?
	ret nz			;5cb0
	ld a,(ix+005h)		;5cb1   ; +0x05 Y
	cp 0a6h		;5cb4   ; de A6 a BB
	ret c			;5cb6
zona_strike2:		; Y con X de 74 a 8B
	cp 0bch		;5cb7
	ret nc			;5cb9
	ld a,(ix+007h)		;5cba   ; +0x07 X
	cp 074h		;5cbd
	ret c			;5cbf
zona_strike3:		; Es strike
	cp 08ch		;5cc0
	ret nc			;5cc2
	set 5,(ix+000h)		;5cc3   ; ha pasado por la zona
	ret			;5cc7

; ----------------------------------------------------------------------
; ===== CUANDO JUEGA EL ORDENADOR =====
; ----------------------------------------------------------------------
mando_batea:		; L = lo que hace quien batea: el mando, o el ordenador en los modos 1 y 3
	ld a,(0cc01h)		;5cc8   ; 0xCC01 modo: 0 batear, 1 lanzar, 2 dos jugadores, 3 demostracion
	cp 002h		;5ccb
	jp z,mando1		;5ccd   ; mando1: El del primero
	cp 000h		;5cd0
	jp z,mando1		;5cd2   ; mando1: El del primero
	ld iy,07dc0h		;5cd5   ; 0x7DC0 bola lanzada: marcas
	ld l,000h		;5cd9
	ld h,(ix+010h)		;5cdb   ; mantiene lo que hacia
	bit 1,(iy+000h)		;5cde   ; ¿ya vuela la bola?
	jr z,ordenador_suelta		;5ce2   ; ordenador_suelta: Fuera
	ld a,(iy+005h)		;5ce4   ; +0x05 Y
	cp 05ch		;5ce7   ; batea cuando la bola llega a 5C
	jr c,ordenador_suelta		;5ce9   ; ordenador_suelta: Fuera
	cp 07ch		;5ceb
	jr c,ordenador_batea		;5ced   ; ordenador_batea: Se coloca siguiendo la bola
	ld a,(iy+007h)		;5cef   ; +0x07 X
	cp 073h		;5cf2   ; y si va hacia la base
	jr c,ordenador_batea		;5cf4   ; ordenador_batea: Se coloca siguiendo la bola
	cp 08dh		;5cf6
	jr nc,ordenador_batea		;5cf8   ; ordenador_batea: Se coloca siguiendo la bola
	call azar		;5cfa   ; azar: Numero al azar
	and 0e0h		;5cfd   ; una de cada ocho veces, no
	jr z,ordenador_batea		;5cff   ; ordenador_batea: Se coloca siguiendo la bola
	set 4,(ix+010h)		;5d01   ; aprieta el boton
ordenador_batea:		; Se coloca siguiendo la bola
	ld a,(ix+007h)		;5d05   ; +0x07 X
	add a,018h		;5d08
	cp (iy+007h)		;5d0a   ; +0x07 X
	jr z,ordenador_batea2		;5d0d   ; ordenador_batea2: Con el boton
	ld l,004h		;5d0f
	jr nc,ordenador_batea2		;5d11   ; ordenador_batea2: Con el boton
	ld l,008h		;5d13
ordenador_batea2:		; Con el boton
	ld a,(ix+010h)		;5d15   ; +0x10 lo que se pulsa
	and 010h		;5d18
	or l			;5d1a
	ld l,a			;5d1b
	ret			;5d1c
ordenador_suelta:		; Fuera: termina el golpe si ya lo habia empezado
	ld a,(ix+001h)		;5d1d   ; +0x01 postura; bit 3, zurdo; bit 4, el otro dibujo
	and 007h		;5d20
	ret z			;5d22
	cp 005h		;5d23
	ret z			;5d25
	ld a,010h		;5d26
	ld l,a			;5d28
	ret			;5d29
mando_lanzador:		; L = lo que hace quien lanza: el mando, o el ordenador en los modos 0 y 3
	ld a,(0cc01h)		;5d2a   ; 0xCC01 modo: 0 batear, 1 lanzar, 2 dos jugadores, 3 demostracion
	cp 002h		;5d2d
	jp z,mando_lanza		;5d2f   ; mando_lanza: El de quien lanza
	cp 001h		;5d32
	jp z,mando_lanza		;5d34   ; mando_lanza: El de quien lanza
	bit 4,(ix+000h)		;5d37   ; ya ha lanzado
	jr nz,ordenador_hecho		;5d3b   ; ordenador_hecho: Repite lo que eligio
	bit 3,(ix+000h)		;5d3d   ; ¿ya se coloca?
	jr nz,ordenador_anda		;5d41   ; ordenador_anda: Cuando acaba, lanza
	dec (ix+01bh)		;5d43   ; aun espera
	jr z,ordenador_coloca		;5d46   ; ordenador_coloca: Se mueve a un lado un rato, al azar
	ld hl,00000h		;5d48
	ld a,l			;5d4b
	ret			;5d4c
ordenador_coloca:		; Se mueve a un lado un rato, al azar
	set 3,(ix+000h)		;5d4d   ; ya se coloca
	call azar		;5d51   ; azar: Numero al azar
	ld b,a			;5d54
	and 004h		;5d55
	jr nz,ordenador_coloca2		;5d57   ; ordenador_coloca2: El lado
	ld a,008h		;5d59
ordenador_coloca2:		; El lado
	ld (ix+01ah),a		;5d5b   ; +0x1A ordenador: hacia donde anda
	ld a,b			;5d5e
	and 083h		;5d5f   ; cuanto
	rlca			;5d61
	add a,008h		;5d62
	ld (ix+01bh),a		;5d64   ; +0x1B ordenador: cuadros
ordenador_anda:		; Cuando acaba, lanza
	dec (ix+01bh)		;5d67   ; +0x1B ordenador: cuadros
	jr z,ordenador_lanza		;5d6a   ; ordenador_lanza: Elige bola
	ld a,(ix+01ah)		;5d6c   ; +0x1A ordenador: hacia donde anda
	ld l,a			;5d6f
	ld h,000h		;5d70
	ret			;5d72
ordenador_lanza:		; Elige bola: arriba, abajo o nada
	set 4,(ix+000h)		;5d73   ; ya ha elegido
	call azar		;5d77   ; azar: Numero al azar
	rrca			;5d7a   ; la cifra alta
	rrca			;5d7b
	rrca			;5d7c
	rrca			;5d7d
	ld b,a			;5d7e
	and 003h		;5d7f
	cp 003h		;5d81   ; las dos a la vez, no
	jr nz,ordenador_lanza2		;5d83   ; ordenador_lanza2: Y hacia que lado
	xor a			;5d85
ordenador_lanza2:		; Y hacia que lado
	ld l,a			;5d86
	ld a,b			;5d87
	and 004h		;5d88
	jr z,ordenador_lanza3		;5d8a   ; ordenador_lanza3: Con el boton
	ld a,008h		;5d8c
ordenador_lanza3:		; Con el boton
	or l			;5d8e
	or 010h		;5d8f
	ld l,a			;5d91
	ld h,000h		;5d92
	ret			;5d94
ordenador_hecho:		; Repite lo que eligio
	ld hl,00000h		;5d95
	ld a,l			;5d98
	ld a,(ix+010h)		;5d99   ; +0x10 lo que se pulsa
	ld l,a			;5d9c
	ld h,a			;5d9d
	ret			;5d9e
mando_bola:		; Hacia donde tuerce la bola en el aire
	ld a,(0cc01h)		;5d9f   ; 0xCC01 modo: 0 batear, 1 lanzar, 2 dos jugadores, 3 demostracion
	cp 002h		;5da2
	jp z,mando_lanza		;5da4   ; mando_lanza: El de quien lanza
	cp 001h		;5da7
	jp z,mando_lanza		;5da9   ; mando_lanza: El de quien lanza
	ld a,(ix+005h)		;5dac   ; +0x05 Y
	cp 048h		;5daf
	jr nc,mando_bola2		;5db1   ; mando_bola2: Y luego hacia el otro
	ld a,(ix+010h)		;5db3   ; el ordenador tuerce hacia un lado hasta la mitad
	and 00ch		;5db6
	ld l,a			;5db8
	ld h,a			;5db9
	ret			;5dba
mando_bola2:		; Y luego hacia el otro
	ld a,(ix+010h)		;5dbb   ; +0x10 lo que se pulsa
	cpl			;5dbe
	and 00ch		;5dbf
	cp 00ch		;5dc1
	jr nz,mando_bola3		;5dc3   ; mando_bola3: O a ninguno
	xor a			;5dc5
mando_bola3:		; O a ninguno
	ld l,a			;5dc6
	ld h,a			;5dc7
	ret			;5dc8

; ----------------------------------------------------------------------
; ===== VISTA DE CERCA: EL BATEADOR =====
; ----------------------------------------------------------------------
bateador:		; Ficha 0
	call bateador_ini		;5dc9   ; bateador_ini: La primera vez
	jp bateador_mueve		;5dcc   ; bateador_mueve: Mueve el bate y mira si da
bateador_ini:		; La primera vez: de que lado batea
	bit 1,(ix+000h)		;5dcf   ; ¿preparado?
	ret nz			;5dd3
	set 1,(ix+000h)		;5dd4   ; preparado
	set 0,(ix+000h)		;5dd8   ; se ve
	ld a,(0cc1ah)		;5ddc   ; 0xCC1A bateador: bit 0 zurdo, bit 1 los dos lados, bit 2 uniforme
	bit 1,a		;5ddf   ; batea por los dos lados:
	jr z,bateador_ini1		;5de1   ; bateador_ini1: Derecho
	ld a,(0cc2ah)		;5de3   ; 0xCC2A lanzador: bit 0 zurdo, bit 1 de lado
	cpl			;5de6   ; el contrario al brazo del lanzador
bateador_ini1:		; Derecho
	and 001h		;5de7
	jr nz,bateador_ini2		;5de9   ; bateador_ini2: Zurdo
	ld (ix+007h),064h		;5deb   ; X, y entre que dos puede moverse
	ld (ix+014h),05dh		;5def   ; +0x14 tope izquierdo
	ld (ix+015h),06bh		;5df3   ; +0x15 tope derecho
	ld a,(0cc1ah)		;5df7   ; 0xCC1A bateador: bit 0 zurdo, bit 1 los dos lados, bit 2 uniforme
	and 004h		;5dfa
	add a,a			;5dfc   ; x2
	add a,a			;5dfd   ; x4
	jr bateador_ini3		;5dfe   ; bateador_ini3: La postura, y preparado
bateador_ini2:		; Zurdo
	ld (ix+007h),09ch		;5e00   ; +0x07 X
	ld (ix+014h),095h		;5e04   ; +0x14 tope izquierdo
	ld (ix+015h),0a3h		;5e08   ; +0x15 tope derecho
	ld a,(0cc1ah)		;5e0c   ; 0xCC1A bateador: bit 0 zurdo, bit 1 los dos lados, bit 2 uniforme
	and 004h		;5e0f
	add a,a			;5e11   ; x2
	add a,a			;5e12   ; x4
	or 008h		;5e13   ; las posturas del zurdo estan ocho mas alla
bateador_ini3:		; La postura, y preparado
	ld (ix+001h),a		;5e15   ; +0x01 postura; bit 3, zurdo; bit 4, el otro dibujo
	xor a			;5e18
	ld (0cd19h),a		;5e19   ; 0xCD19 juego de patrones de sprites (R#6)
	ld a,(ix+001h)		;5e1c   ; +0x01 postura; bit 3, zurdo; bit 4, el otro dibujo
	add a,a			;5e1f   ; x2
	ld c,a			;5e20
	ld b,000h		;5e21
	ld hl,05fc0h		;5e23
	add hl,bc			;5e26
	ld a,(hl)			;5e27
	ld (ix+002h),a		;5e28   ; +0x02 lista de sprites (bajo)
	inc hl			;5e2b
	ld a,(hl)			;5e2c
	ld (ix+003h),a		;5e2d   ; +0x03 lista de sprites (alto)
	ld (ix+005h),0c0h		;5e30   ; +0x05 Y
	ld (ix+011h),001h		;5e34   ; +0x11 cuenta
	ret			;5e38
bateador_mueve:		; Mueve el bate y mira si da
	bit 6,(ix+000h)		;5e39   ; ¿le ha dado la bola?
	jp nz,bateador_dolido		;5e3d   ; le ha dado la bola
	bit 4,(ix+000h)		;5e40   ; ¿recoge el bate?
	jr z,bateador_golpe		;5e44   ; ya ha soltado o acabado
	bit 3,(ix+000h)		;5e46   ; ¿cambia de dibujo?
	jr z,bateador_vuelve		;5e4a   ; bateador_vuelve: Recoge el bate, postura a postura
	res 3,(ix+000h)		;5e4c   ; ya no: cambia de dibujo
	ld a,(ix+001h)		;5e50   ; +0x01 postura; bit 3, zurdo; bit 4, el otro dibujo
	and 007h		;5e53
	ld (0cd19h),a		;5e55   ; 0xCD19 juego de patrones de sprites (R#6)
	jr nz,bateador_vuelve		;5e58   ; 0: ha vuelto a la primera postura
	res 4,(ix+000h)		;5e5a   ; ya no: recoge el bate
	ld iy,07dc0h		;5e5e   ; 0x7DC0 bola lanzada: marcas
	bit 2,(iy+000h)		;5e62   ; +0x00 marcas
	jr nz,bateador_espera		;5e66   ; bateador_espera: Listo para otra vez
	res 2,(ix+000h)		;5e68   ; ya no: ha movido el bate
bateador_espera:		; Listo para otra vez
	ld (ix+011h),001h		;5e6c   ; +0x11 cuenta
	jp bateador_anda		;5e70   ; bateador_anda: Arriba y abajo
bateador_vuelve:		; Recoge el bate, postura a postura
	dec (ix+011h)		;5e73   ; +0x11 cuenta
	jp nz,bateador_anda		;5e76   ; bateador_anda: Arriba y abajo
	set 3,(ix+000h)		;5e79   ; cambia de dibujo
	ld (ix+011h),002h		;5e7d   ; dos cuadros en cada una
	dec (ix+001h)		;5e81   ; +0x01 postura; bit 3, zurdo; bit 4, el otro dibujo
	ld a,(ix+001h)		;5e84   ; +0x01 postura; bit 3, zurdo; bit 4, el otro dibujo
	add a,a			;5e87   ; x2
	ld c,a			;5e88
	ld b,000h		;5e89
	ld hl,05fc0h		;5e8b
	add hl,bc			;5e8e
	ld a,(hl)			;5e8f
	ld (ix+002h),a		;5e90   ; +0x02 lista de sprites (bajo)
	inc hl			;5e93
	ld a,(hl)			;5e94
	ld (ix+003h),a		;5e95   ; +0x03 lista de sprites (alto)
	jr bateador_anda		;5e98   ; bateador_anda: Arriba y abajo
bateador_golpe:		; Mientras mantiene el boton, sigue el golpe
	call mando_batea		;5e9a   ; mando_batea: L = lo que hace quien batea
	ld (ix+010h),l		;5e9d   ; +0x10 lo que se pulsa
	bit 4,l		;5ea0   ; ¿boton 1?
	jr nz,bateador_patrones		;5ea2   ; bateador_patrones: Cambia de patrones
	ld a,(ix+001h)		;5ea4   ; +0x01 postura; bit 3, zurdo; bit 4, el otro dibujo
	and 007h		;5ea7
	ld (0cc22h),a		;5ea9   ; en que postura lo ha soltado: con 2 o mas es un toque
	cp 005h		;5eac   ; la ultima
	jr nz,bateador_patrones		;5eae   ; bateador_patrones: Cambia de patrones
	set 4,(ix+000h)		;5eb0   ; recoge el bate
	ld (ix+011h),001h		;5eb4   ; +0x11 cuenta
bateador_patrones:		; Cambia de patrones
	bit 3,(ix+000h)		;5eb8   ; ¿cambia de dibujo?
	jr z,bateador_avanza		;5ebc   ; bateador_avanza: Tres cuadros por postura
	res 3,(ix+000h)		;5ebe   ; ya no: cambia de dibujo
	ld a,(ix+001h)		;5ec2   ; +0x01 postura; bit 3, zurdo; bit 4, el otro dibujo
	and 007h		;5ec5
	ld (0cd19h),a		;5ec7   ; 0xCD19 juego de patrones de sprites (R#6)
	cp 002h		;5eca
	jr c,bateador_avanza		;5ecc   ; bateador_avanza: Tres cuadros por postura
	set 2,(ix+000h)		;5ece   ; ya ha movido el bate: si falla, es strike
bateador_avanza:		; Tres cuadros por postura
	bit 4,(ix+010h)		;5ed2   ; ¿boton 1?
	jr z,bateador_anda		;5ed6   ; bateador_anda: Arriba y abajo
	dec (ix+011h)		;5ed8   ; +0x11 cuenta
	jr nz,bateador_anda		;5edb   ; bateador_anda: Arriba y abajo
	set 3,(ix+000h)		;5edd   ; cambia de dibujo
	ld (ix+011h),003h		;5ee1   ; +0x11 cuenta
	ld a,(ix+001h)		;5ee5   ; +0x01 postura; bit 3, zurdo; bit 4, el otro dibujo
	and 007h		;5ee8
	cp 005h		;5eea
	jr z,bateador_anda		;5eec   ; bateador_anda: Arriba y abajo
	inc (ix+001h)		;5eee   ; +0x01 postura; bit 3, zurdo; bit 4, el otro dibujo
	ld a,(ix+001h)		;5ef1   ; +0x01 postura; bit 3, zurdo; bit 4, el otro dibujo
	add a,a			;5ef4   ; x2
	ld c,a			;5ef5
	ld b,000h		;5ef6
	ld hl,05fc0h		;5ef8
	add hl,bc			;5efb
	ld a,(hl)			;5efc
	ld (ix+002h),a		;5efd   ; +0x02 lista de sprites (bajo)
	inc hl			;5f00
	ld a,(hl)			;5f01
	ld (ix+003h),a		;5f02   ; +0x03 lista de sprites (alto)
bateador_anda:		; Arriba y abajo
	bit 0,(ix+010h)		;5f05   ; ¿arriba?
	jr z,bateador_anda2		;5f09   ; bateador_anda2: Abajo
	ld a,(ix+005h)		;5f0b   ; +0x05 Y
	cp 0b8h		;5f0e
	jr c,bateador_lado		;5f10   ; bateador_lado: A los lados, entre sus topes
	ld a,(ix+004h)		;5f12   ; +0x04 Y, fraccion
	sub 080h		;5f15
	ld (ix+004h),a		;5f17   ; +0x04 Y, fraccion
	jr nc,bateador_lado		;5f1a   ; bateador_lado: A los lados, entre sus topes
	dec (ix+005h)		;5f1c   ; +0x05 Y
	jr bateador_lado		;5f1f   ; bateador_lado: A los lados, entre sus topes
bateador_anda2:		; Abajo
	bit 1,(ix+010h)		;5f21   ; ¿abajo?
	jr z,bateador_lado		;5f25   ; bateador_lado: A los lados, entre sus topes
	ld a,(ix+005h)		;5f27   ; +0x05 Y
	cp 0d8h		;5f2a   ; ¿por debajo de la pantalla?
	jr nc,bateador_lado		;5f2c   ; bateador_lado: A los lados, entre sus topes
	ld a,(ix+004h)		;5f2e   ; +0x04 Y, fraccion
	add a,080h		;5f31
	ld (ix+004h),a		;5f33   ; +0x04 Y, fraccion
	jr nc,bateador_lado		;5f36   ; bateador_lado: A los lados, entre sus topes
	inc (ix+005h)		;5f38   ; +0x05 Y
bateador_lado:		; A los lados, entre sus topes
	bit 2,(ix+010h)		;5f3b   ; ¿izquierda?
	jr z,bateador_lado2		;5f3f   ; bateador_lado2: A la derecha
	ld a,(ix+007h)		;5f41   ; +0x07 X
	cp (ix+014h)		;5f44   ; +0x14 tope izquierdo
	jr c,bateador_choca		;5f47   ; bateador_choca: ¿Le da la bola?
	ld a,(ix+006h)		;5f49   ; +0x06 X, fraccion
	sub 080h		;5f4c
	ld (ix+006h),a		;5f4e   ; +0x06 X, fraccion
	jr nc,bateador_choca		;5f51   ; bateador_choca: ¿Le da la bola?
	dec (ix+007h)		;5f53   ; +0x07 X
	jr bateador_choca		;5f56   ; bateador_choca: ¿Le da la bola?
bateador_lado2:		; A la derecha
	bit 3,(ix+010h)		;5f58   ; ¿derecha?
	jr z,bateador_choca		;5f5c   ; bateador_choca: ¿Le da la bola?
	ld a,(ix+007h)		;5f5e   ; +0x07 X
	cp (ix+015h)		;5f61   ; +0x15 tope derecho
	jr nc,bateador_choca		;5f64   ; bateador_choca: ¿Le da la bola?
	ld a,(ix+006h)		;5f66   ; +0x06 X, fraccion
	add a,080h		;5f69
	ld (ix+006h),a		;5f6b   ; +0x06 X, fraccion
	jr nc,bateador_choca		;5f6e   ; bateador_choca: ¿Le da la bola?
	inc (ix+007h)		;5f70   ; +0x07 X
bateador_choca:		; ¿Le da la bola?
	call pelotazo		;5f73   ; pelotazo: Con acarreo, la bola le ha dado al bateador
	jr nc,bateador_da		;5f76   ; bateador_da: ¿Da a la bola?
	set 6,(ix+000h)		;5f78   ; le ha dado la bola
	ld a,(ix+001h)		;5f7c   ; +0x01 postura; bit 3, zurdo; bit 4, el otro dibujo
	and 018h		;5f7f   ; la postura del pelotazo
	or 006h		;5f81
	ld (ix+001h),a		;5f83   ; +0x01 postura; bit 3, zurdo; bit 4, el otro dibujo
	add a,a			;5f86   ; x2
	ld c,a			;5f87
	ld b,000h		;5f88
	ld hl,05fc0h		;5f8a
	add hl,bc			;5f8d
	ld a,(hl)			;5f8e
	ld (ix+002h),a		;5f8f   ; +0x02 lista de sprites (bajo)
	inc hl			;5f92
	ld a,(hl)			;5f93
	ld (ix+003h),a		;5f94   ; +0x03 lista de sprites (alto)
	ret			;5f97
bateador_da:		; ¿Da a la bola?
	call da_a_la_bola		;5f98   ; da_a_la_bola: Con acarreo, el bate le ha dado
	ret nc			;5f9b
	ld a,(0cc00h)		;5f9c   ; 0xCC00 marcas: bit 7, ha dado a la bola; bit 6, se acabo la jugada
	or 080h		;5f9f   ; bit 7: a la vista de lejos
	ld (0cc00h),a		;5fa1   ; 0xCC00 marcas: bit 7, ha dado a la bola; bit 6, se acabo la jugada
	ld a,02eh		;5fa4   ; sonido 0x2E
	jp suena		;5fa6   ; suena: A = sonido
bateador_dolido:		; Se acabo la jugada: pelotazo
	ld a,006h		;5fa9
	ld (0cd19h),a		;5fab   ; 0xCD19 juego de patrones de sprites (R#6)
	ld a,(0cc00h)		;5fae   ; 0xCC00 marcas: bit 7, ha dado a la bola; bit 6, se acabo la jugada
	or 040h		;5fb1
	ld (0cc00h),a		;5fb3   ; 0xCC00 marcas: bit 7, ha dado a la bola; bit 6, se acabo la jugada
	ld a,003h		;5fb6
	ld (0cc04h),a		;5fb8   ; 0xCC04 que ha pasado; en la vista de cerca, el rotulo
	ld a,027h		;5fbb   ; sonido 0x27
	jp suena		;5fbd   ; suena: A = sonido

; ----------------------------------------------------------------------
; DATOS posturas: Las 32 posturas del bateador: cuatro juegos de ocho
;   0x5fc0..0x6000  (64 bytes)
DATA_posturas:
	defw 06000h,06041h,0607ah,060bfh,06100h,06145h,0618ah,0618ah	; 5fc0
	defw 061c3h,06204h,0623dh,06282h,062c3h,06308h,0634dh,0634dh	; 5fd0
	defw 06386h,063c7h,063f8h,0643dh,06476h,064b7h,064f4h,064f4h	; 5fe0
	defw 06531h,06531h,06531h,06531h,06531h,06531h,06531h,06531h	; 5ff0

; ----------------------------------------------------------------------
; DATOS posturas_datos: De cada postura, cuantos sprites y Y, X, patron y
;   color de cada uno
;   0x6000..0x6536  (1334 bytes)
DATA_posturas_datos:
	defb 010h,0c0h,0f0h,080h,00bh,0c0h,0f0h,084h,04ch,0c0h,000h,088h,00bh,0c0h,000h,08ch	; 6000  ........L.......
	defb 04ch,0d0h,0f0h,090h,00bh,0d0h,0f0h,094h,04ch,0d0h,000h,098h,00bh,0d0h,000h,09ch	; 6010  L.......L.......
	defb 04ch,0e0h,0f0h,0a0h,00bh,0e0h,0f0h,0a4h,04ch,0e0h,000h,0a8h,00bh,0e0h,000h,0ach	; 6020  L.......L.......
	defb 04ch,0f0h,0f0h,0b0h,00bh,0f0h,0f0h,0b4h,04ch,0f0h,000h,0b8h,00bh,0f0h,000h,0bch	; 6030  L.......L.......
	defb 04ch,00eh,0c0h,0f8h,080h,00bh,0c0h,0f8h,084h,04ch,0d0h,0e9h,088h,00bh,0d0h,0e9h	; 6040  L........L......
	defb 08ch,04ch,0d0h,0f9h,090h,00bh,0d0h,0f9h,094h,04ch,0e0h,0e9h,098h,00bh,0e0h,0e9h	; 6050  .L.......L......
	defb 09ch,04ch,0e0h,0f9h,0a0h,00bh,0e0h,0f9h,0a4h,04ch,0f0h,0e9h,0a8h,00bh,0f0h,0e9h	; 6060  .L.......L......
	defb 0ach,04ch,0f0h,0f9h,0b0h,00bh,0f0h,0f9h,0b4h,04ch,011h,0c0h,0f8h,080h,00bh,0c0h	; 6070  .L.......L......
	defb 0f8h,084h,04ch,0d0h,0f3h,088h,00bh,0d0h,0f3h,08ch,04ch,0d0h,003h,090h,00bh,0d0h	; 6080  ..L.......L.....
	defb 003h,094h,04ch,0e0h,0f3h,098h,00bh,0e0h,0f3h,09ch,04ch,0e0h,003h,0a0h,00bh,0e0h	; 6090  ..L.......L.....
	defb 003h,0a4h,04ch,0e0h,013h,0a8h,00bh,0e0h,013h,0ach,04ch,0f0h,0f3h,0b0h,00bh,0f0h	; 60a0  ..L.......L.....
	defb 0f3h,0b4h,04ch,0f0h,003h,0b8h,00bh,0f0h,003h,0bch,04ch,0f0h,013h,0c4h,00ch,010h	; 60b0  ..L.......L.....
	defb 0c0h,0f8h,080h,00bh,0c0h,0f8h,084h,04ch,0d0h,0f3h,088h,00bh,0d0h,0f3h,08ch,04ch	; 60c0  .......L.......L
	defb 0d0h,003h,090h,00bh,0d0h,003h,094h,04ch,0d0h,013h,09ch,00ch,0d0h,023h,0a4h,00ch	; 60d0  .......L.....#..
	defb 0e0h,0f3h,0a8h,00bh,0e0h,0f3h,0ach,04ch,0e0h,003h,0b0h,00bh,0e0h,003h,0b4h,04ch	; 60e0  .......L.......L
	defb 0f0h,0f3h,0b8h,00bh,0f0h,0f3h,0bch,04ch,0f0h,003h,0c0h,00bh,0f0h,003h,0c4h,04ch	; 60f0  .......L.......L
	defb 011h,0c0h,0f8h,080h,00bh,0c0h,0f8h,084h,04ch,0c0h,010h,08ch,00ch,0d0h,0f4h,090h	; 6100  ........L.......
	defb 00bh,0d0h,0f4h,094h,04ch,0d0h,004h,098h,00bh,0d0h,004h,09ch,04ch,0d0h,014h,0a0h	; 6110  ....L.......L...
	defb 00bh,0d0h,014h,0a4h,04ch,0e0h,0f4h,0a8h,00bh,0e0h,0f4h,0ach,04ch,0e0h,004h,0b0h	; 6120  ....L.......L...
	defb 00bh,0e0h,004h,0b4h,04ch,0f0h,0f4h,0b8h,00bh,0f0h,0f4h,0bch,04ch,0f0h,004h,0c0h	; 6130  ....L.......L...
	defb 00bh,0f0h,004h,0c4h,04ch,011h,0c0h,0e0h,084h,00ch,0c0h,0f0h,088h,00bh,0c0h,0f0h	; 6140  ....L...........
	defb 08ch,04ch,0c0h,000h,090h,00bh,0c0h,000h,094h,04ch,0d0h,0e9h,098h,00bh,0d0h,0e9h	; 6150  .L.......L......
	defb 09ch,04ch,0d0h,0f9h,0a0h,00bh,0d0h,0f9h,0a4h,04ch,0e0h,0e9h,0a8h,00bh,0e0h,0e9h	; 6160  .L.......L......
	defb 0ach,04ch,0e0h,0f9h,0b0h,00bh,0e0h,0f9h,0b4h,04ch,0f0h,0e9h,0b8h,00bh,0f0h,0e9h	; 6170  .L.......L......
	defb 0bch,04ch,0f0h,0f9h,0c0h,00bh,0f0h,0f9h,0c4h,04ch,00eh,0c0h,0fdh,080h,00bh,0c0h	; 6180  .L.......L......
	defb 0fdh,084h,04ch,0d0h,0f0h,088h,00bh,0d0h,0f0h,08ch,04ch,0d0h,000h,090h,00bh,0d0h	; 6190  ..L.......L.....
	defb 000h,094h,04ch,0e0h,0f0h,098h,00bh,0e0h,0f0h,09ch,04ch,0e0h,000h,0a0h,00bh,0e0h	; 61a0  ..L.......L.....
	defb 000h,0a4h,04ch,0f0h,0f0h,0a8h,00bh,0f0h,0f0h,0ach,04ch,0f0h,000h,0b0h,00bh,0f0h	; 61b0  ..L.......L.....
	defb 000h,0b4h,04ch,010h,0c0h,0f0h,080h,00bh,0c0h,0f0h,084h,04ch,0c0h,000h,088h,00bh	; 61c0  ..L........L....
	defb 0c0h,000h,08ch,04ch,0d0h,0f0h,090h,00bh,0d0h,0f0h,094h,04ch,0d0h,000h,098h,00bh	; 61d0  ...L.......L....
	defb 0d0h,000h,09ch,04ch,0e0h,0f0h,0a0h,00bh,0e0h,0f0h,0a4h,04ch,0e0h,000h,0a8h,00bh	; 61e0  ...L.......L....
	defb 0e0h,000h,0ach,04ch,0f0h,0f0h,0b0h,00bh,0f0h,0f0h,0b4h,04ch,0f0h,000h,0b8h,00bh	; 61f0  ...L.......L....
	defb 0f0h,000h,0bch,04ch,00eh,0c0h,0f8h,080h,00bh,0c0h,0f8h,084h,04ch,0d0h,0f7h,088h	; 6200  ...L........L...
	defb 00bh,0d0h,0f7h,08ch,04ch,0d0h,007h,090h,00bh,0d0h,007h,094h,04ch,0e0h,0f7h,098h	; 6210  ....L.......L...
	defb 00bh,0e0h,0f7h,09ch,04ch,0e0h,007h,0a0h,00bh,0e0h,007h,0a4h,04ch,0f0h,0f7h,0a8h	; 6220  ....L.......L...
	defb 00bh,0f0h,0f7h,0ach,04ch,0f0h,007h,0b0h,00bh,0f0h,007h,0b4h,04ch,011h,0c0h,0f8h	; 6230  ....L.......L...
	defb 080h,00bh,0c0h,0f8h,084h,04ch,0d0h,0edh,088h,00bh,0d0h,0edh,08ch,04ch,0d0h,0fdh	; 6240  .....L.......L..
	defb 090h,00bh,0d0h,0fdh,094h,04ch,0e0h,0ddh,098h,00bh,0e0h,0ddh,09ch,04ch,0e0h,0edh	; 6250  .....L.......L..
	defb 0a0h,00bh,0e0h,0edh,0a4h,04ch,0e0h,0fdh,0a8h,00bh,0e0h,0fdh,0ach,04ch,0f0h,0ddh	; 6260  .....L.......L..
	defb 0b4h,00ch,0f0h,0edh,0b8h,00bh,0f0h,0edh,0bch,04ch,0f0h,0fdh,0c0h,00bh,0f0h,0fdh	; 6270  .........L......
	defb 0c4h,04ch,010h,0c0h,0f8h,080h,00bh,0c0h,0f8h,084h,04ch,0d0h,0cdh,08ch,00ch,0d0h	; 6280  .L........L.....
	defb 0ddh,094h,00ch,0d0h,0edh,098h,00bh,0d0h,0edh,09ch,04ch,0d0h,0fdh,0a0h,00bh,0d0h	; 6290  ..........L.....
	defb 0fdh,0a4h,04ch,0e0h,0edh,0a8h,00bh,0e0h,0edh,0ach,04ch,0e0h,0fdh,0b0h,00bh,0e0h	; 62a0  ..L.......L.....
	defb 0fdh,0b4h,04ch,0f0h,0edh,0b8h,00bh,0f0h,0edh,0bch,04ch,0f0h,0fdh,0c0h,00bh,0f0h	; 62b0  ..L.......L.....
	defb 0fdh,0c4h,04ch,011h,0c0h,0e0h,084h,00ch,0c0h,0f8h,088h,00bh,0c0h,0f8h,08ch,04ch	; 62c0  ..L............L
	defb 0d0h,0dch,090h,00bh,0d0h,0dch,094h,04ch,0d0h,0ech,098h,00bh,0d0h,0ech,09ch,04ch	; 62d0  .......L.......L
	defb 0d0h,0fch,0a0h,00bh,0d0h,0fch,0a4h,04ch,0e0h,0ech,0a8h,00bh,0e0h,0ech,0ach,04ch	; 62e0  .......L.......L
	defb 0e0h,0fch,0b0h,00bh,0e0h,0fch,0b4h,04ch,0f0h,0ech,0b8h,00bh,0f0h,0ech,0bch,04ch	; 62f0  .......L.......L
	defb 0f0h,0fch,0c0h,00bh,0f0h,0fch,0c4h,04ch,011h,0c0h,0f0h,080h,00bh,0c0h,0f0h,084h	; 6300  .......L........
	defb 04ch,0c0h,000h,088h,00bh,0c0h,000h,08ch,04ch,0c0h,010h,094h,00ch,0d0h,0f7h,098h	; 6310  L.......L.......
	defb 00bh,0d0h,0f7h,09ch,04ch,0d0h,007h,0a0h,00bh,0d0h,007h,0a4h,04ch,0e0h,0f7h,0a8h	; 6320  ....L.......L...
	defb 00bh,0e0h,0f7h,0ach,04ch,0e0h,007h,0b0h,00bh,0e0h,007h,0b4h,04ch,0f0h,0f7h,0b8h	; 6330  ....L.......L...
	defb 00bh,0f0h,0f7h,0bch,04ch,0f0h,007h,0c0h,00bh,0f0h,007h,0c4h,04ch,00eh,0c0h,0f3h	; 6340  ....L.......L...
	defb 080h,00bh,0c0h,0f3h,084h,04ch,0d0h,0f0h,088h,00bh,0d0h,0f0h,08ch,04ch,0d0h,000h	; 6350  .....L.......L..
	defb 090h,00bh,0d0h,000h,094h,04ch,0e0h,0f0h,098h,00bh,0e0h,0f0h,09ch,04ch,0e0h,000h	; 6360  .....L.......L..
	defb 0a0h,00bh,0e0h,000h,0a4h,04ch,0f0h,0f0h,0a8h,00bh,0f0h,0f0h,0ach,04ch,0f0h,000h	; 6370  .....L.......L..
	defb 0b0h,00bh,0f0h,000h,0b4h,04ch,010h,0c0h,0edh,080h,00bh,0c0h,0edh,084h,04ch,0c0h	; 6380  .....L........L.
	defb 0fdh,088h,00bh,0c0h,0fdh,08ch,04ch,0d0h,0edh,090h,00bh,0d0h,0edh,094h,04ch,0d0h	; 6390  ......L.......L.
	defb 0fdh,098h,00bh,0d0h,0fdh,09ch,04ch,0e0h,0edh,0a0h,00bh,0e0h,0edh,0a4h,04ch,0e0h	; 63a0  ......L.......L.
	defb 0fdh,0a8h,00bh,0e0h,0fdh,0ach,04ch,0f0h,0edh,0b0h,00bh,0f0h,0edh,0b4h,04ch,0f0h	; 63b0  ......L.......L.
	defb 0fdh,0b8h,00bh,0f0h,0fdh,0bch,04ch,00ch,0c0h,0f8h,080h,00bh,0c0h,0f8h,084h,04ch	; 63c0  ......L........L
	defb 0d0h,0f5h,088h,00bh,0d0h,0f5h,08ch,04ch,0e0h,0e5h,090h,00bh,0e0h,0e5h,094h,04ch	; 63d0  .......L.......L
	defb 0e0h,0f5h,098h,00bh,0e0h,0f5h,09ch,04ch,0f0h,0e5h,0a0h,00bh,0f0h,0e5h,0a4h,04ch	; 63e0  .......L.......L
	defb 0f0h,0f5h,0a8h,00bh,0f0h,0f5h,0ach,04ch,011h,0c0h,0f6h,080h,00bh,0c0h,0f6h,084h	; 63f0  .......L........
	defb 04ch,0d0h,0f8h,088h,00bh,0d0h,0f8h,08ch,04ch,0d0h,006h,090h,00bh,0d0h,006h,094h	; 6400  L.......L.......
	defb 04ch,0e0h,0f6h,098h,00bh,0e0h,0f6h,09ch,04ch,0e0h,006h,0a0h,00bh,0e0h,006h,0a4h	; 6410  L.......L.......
	defb 04ch,0e0h,016h,0a8h,00bh,0e0h,016h,0ach,04ch,0f0h,0f3h,0b0h,00bh,0f0h,0f3h,0b4h	; 6420  L.......L.......
	defb 04ch,0f0h,003h,0b8h,00bh,0f0h,003h,0bch,04ch,0f0h,01ah,0c4h,00ch,00eh,0c0h,0f8h	; 6430  L.......L.......
	defb 080h,00bh,0c0h,0f8h,084h,04ch,0d0h,0f6h,088h,00bh,0d0h,0f6h,08ch,04ch,0d0h,006h	; 6440  .....L.......L..
	defb 090h,00bh,0d0h,006h,094h,04ch,0d0h,016h,09ch,00ch,0d0h,026h,0a4h,00ch,0e0h,0f6h	; 6450  .....L.....&....
	defb 0a8h,00bh,0e0h,0f6h,0ach,04ch,0f0h,0f6h,0b0h,00bh,0f0h,0f6h,0b4h,04ch,0efh,006h	; 6460  .....L.......L..
	defb 0b8h,00bh,0efh,006h,0bch,04ch,00fh,0c0h,0f8h,080h,00bh,0c0h,0f8h,084h,04ch,0c0h	; 6470  .....L........L.
	defb 00fh,08ch,00ch,0c0h,01fh,094h,00ch,0d0h,0f6h,098h,00bh,0d0h,0f6h,09ch,04ch,0d0h	; 6480  ..............L.
	defb 006h,0a0h,00bh,0d0h,006h,0a4h,04ch,0e0h,0f6h,0a8h,00bh,0e0h,0f6h,0ach,04ch,0e0h	; 6490  ......L.......L.
	defb 006h,0b0h,00bh,0e0h,006h,0b4h,04ch,0f0h,0f6h,0b8h,00bh,0f0h,0f6h,0bch,04ch,0f0h	; 64a0  ......L.......L.
	defb 006h,0c0h,00bh,0f0h,006h,0c4h,04ch,00fh,0c0h,0e7h,084h,00ch,0c0h,0f7h,088h,00bh	; 64b0  ......L.........
	defb 0c0h,0f7h,08ch,04ch,0c0h,007h,090h,00bh,0c0h,007h,094h,04ch,0d0h,0f4h,098h,00bh	; 64c0  ...L.......L....
	defb 0d0h,0f4h,09ch,04ch,0d0h,004h,0a0h,00bh,0d0h,004h,0a4h,04ch,0e0h,0f5h,0a8h,00bh	; 64d0  ...L.......L....
	defb 0e0h,0f5h,0ach,04ch,0e0h,005h,0b0h,00bh,0e0h,005h,0b4h,04ch,0f0h,0f8h,0b8h,00bh	; 64e0  ...L.......L....
	defb 0f0h,0f8h,0bch,04ch,00fh,0c0h,0ffh,080h,00bh,0c0h,0ffh,084h,04ch,0c0h,00fh,088h	; 64f0  ...L........L...
	defb 00bh,0d0h,0f3h,090h,00bh,0d0h,0f3h,094h,04ch,0d0h,003h,098h,00bh,0d0h,003h,09ch	; 6500  ........L.......
	defb 04ch,0e0h,0f3h,0a0h,00bh,0e0h,0f3h,0a4h,04ch,0e0h,003h,0a8h,00bh,0e0h,003h,0ach	; 6510  L.......L.......
	defb 04ch,0f0h,0f3h,0b0h,00bh,0f0h,0f3h,0b4h,04ch,0f0h,003h,0b8h,00bh,0f0h,003h,0bch	; 6520  L.......L.......
	defb 04ch,001h,000h,000h,000h,000h	; 6530

; ======================================================================
; CODIGO 0x6536..0x667e  (328 bytes)
; ======================================================================


hueco1:		; Un puesto sin actor
	ret			;6536
hueco2:		; Otro
	ret			;6537
hueco3:		; Otro
	ret			;6538
hueco4:		; Otro
	ret			;6539
hueco5:		; Otro
	ret			;653a
hueco6:		; Otro
	ret			;653b
hueco7:		; Otro
	ret			;653c

; ----------------------------------------------------------------------
; ===== VISTA DE CERCA: EL LANZADOR =====
; ----------------------------------------------------------------------
lanzador:		; Ficha 4. No es un sprite: se copia de otra pagina
	call lanzador_ini		;653d   ; lanzador_ini: Preparado
	call lanzador_mueve		;6540   ; lanzador_mueve: Se coloca y lanza con el boton
	jp lanzador_pinta		;6543   ; lanzador_pinta: Si ha cambiado, tres ordenes para la cola
lanzador_ini:		; Preparado
	bit 1,(ix+000h)		;6546   ; ¿preparado?
	ret nz			;654a
	set 1,(ix+000h)		;654b   ; preparado
	res 3,(ix+000h)		;654f   ; ya no: ordenador: se coloca
	res 4,(ix+000h)		;6553   ; ya no: ordenador: ha elegido
	ld (ix+001h),000h		;6557   ; +0x01 postura o figura
	ld (ix+002h),000h		;655b   ; +0x02 postura que quiere
	ld (ix+003h),0ffh		;655f   ; +0x03 postura pintada
	ld (ix+01bh),020h		;6563   ; lo que espera el ordenador
	bit 2,(ix+000h)		;6567   ; ¿lanzando?
	res 2,(ix+000h)		;656b   ; ya no: lanzando
	ret nz			;656f
	ld (ix+007h),070h		;6570   ; en el centro
	ld (ix+00dh),000h		;6574   ; +0x0D X pintada
	ret			;6578
lanzador_mueve:		; Se coloca y lanza con el boton
	bit 2,(ix+000h)		;6579   ; ¿lanzando?
	jr nz,lanzador_lanza		;657d   ; lanzador_lanza: Las posturas, una tras otra
	call mando_lanzador		;657f   ; mando_lanzador: L = lo que hace quien lanza
	bit 4,l		;6582   ; ¿boton 1?
	jr z,lanzador_lado		;6584   ; lanzador_lado: A la izquierda
	bit 4,h		;6586
	jr nz,lanzador_lado		;6588   ; lanzador_lado: A la izquierda
	set 2,(ix+000h)		;658a   ; lanzando
	ld (ix+010h),l		;658e   ; apunta la bola que quiere
	ld (ix+011h),00ah		;6591   ; diez cuadros por postura
	jr lanzador_lanza		;6595   ; lanzador_lanza: Las posturas, una tras otra
lanzador_lado:		; A la izquierda
	ld a,(ix+007h)		;6597   ; +0x07 X
	bit 2,l		;659a   ; ¿izquierda?
	jr z,lanzador_lado2		;659c   ; lanzador_lado2: A la derecha
	cp 06ah		;659e
	ret c			;65a0
lanzador_lado1:		; Un punto
	dec (ix+007h)		;65a1   ; +0x07 X
	ret			;65a4
lanzador_lado2:		; A la derecha
	bit 3,l		;65a5   ; ¿derecha?
	ret z			;65a7
	cp 078h		;65a8
	ret nc			;65aa
	inc (ix+007h)		;65ab   ; +0x07 X
	ret			;65ae
lanzador_lanza:		; Las posturas, una tras otra
	dec (ix+011h)		;65af   ; +0x11 cuenta
	ret nz			;65b2
	ld (ix+011h),00ah		;65b3   ; +0x11 cuenta
	ld a,(ix+001h)		;65b7   ; +0x01 postura o figura
	cp 007h		;65ba
	jr z,lanzador_espera		;65bc   ; lanzador_espera: Hasta que la bola llega
	cp 005h		;65be   ; en la quinta sale la bola
	jr nz,lanzador_postura		;65c0   ; lanzador_postura: La postura siguiente
	ld iy,07dc0h		;65c2   ; 0x7DC0 bola lanzada: marcas
	set 2,(iy+000h)		;65c6   ; +0x00 marcas
lanzador_postura:		; La postura siguiente
	inc (ix+001h)		;65ca   ; +0x01 postura o figura
	ld a,(0cc2ah)		;65cd   ; de lado, las ocho segundas
	and 002h		;65d0
	add a,a			;65d2   ; x2
	add a,a			;65d3   ; x4
	or (ix+001h)		;65d4   ; +0x01 postura o figura
	ld c,a			;65d7
	ld b,000h		;65d8
	ld hl,0667eh		;65da
	add hl,bc			;65dd
	ld a,(hl)			;65de
	ld (ix+002h),a		;65df   ; +0x02 postura que quiere
	ret			;65e2
lanzador_espera:		; Hasta que la bola llega
	ld iy,07dc0h		;65e3   ; 0x7DC0 bola lanzada: marcas
	bit 2,(iy+000h)		;65e7   ; +0x00 marcas
	ret nz			;65eb
	res 1,(ix+000h)		;65ec   ; ya no: preparado
	ret			;65f0
lanzador_pinta:		; Si ha cambiado, tres ordenes para la cola: fondo, lanzador y a la pantalla
	ld b,001h		;65f1
	ld a,(ix+002h)		;65f3   ; +0x02 postura que quiere
	cp (ix+003h)		;65f6   ; +0x03 postura pintada
	jr z,lanzador_pinta1		;65f9   ; lanzador_pinta1: ¿Se ha movido?
	ld (ix+003h),a		;65fb   ; +0x03 postura pintada
	inc b			;65fe
lanzador_pinta1:		; ¿Se ha movido?
	ld a,(ix+007h)		;65ff   ; +0x07 X
	and 0feh		;6602
	cp (ix+00dh)		;6604   ; +0x0D X pintada
	jr z,lanzador_pinta2		;6607   ; lanzador_pinta2: Nada que pintar
	ld (ix+00dh),a		;6609   ; +0x0D X pintada
	inc b			;660c
lanzador_pinta2:		; Nada que pintar
	dec b			;660d
	ret z			;660e
	call hueco_cola		;660f   ; hueco_cola: HL = hueco para una orden
	ld a,(ix+00dh)		;6612   ; el fondo de donde esta
	add a,058h		;6615
	ld (hl),a			;6617
	inc hl			;6618
	ld (hl),058h		;6619
	inc hl			;661b
	ld (hl),005h		;661c
	inc hl			;661e
	ld (hl),090h		;661f
	inc hl			;6621
	ld (hl),058h		;6622
	inc hl			;6624
	ld (hl),020h		;6625
	inc hl			;6627
	ld (hl),020h		;6628
	inc hl			;662a
	ld (hl),0d0h		;662b
	ld hl,0cd1dh		;662d   ; 0xCD1D ordenes del VDP en cola
	inc (hl)			;6630
	call hueco_cola		;6631   ; hueco_cola: HL = hueco para una orden
	ld a,(ix+003h)		;6634   ; y encima, la postura
	ld b,a			;6637
	add a,a			;6638   ; x2
	add a,a			;6639   ; x4
	add a,a			;663a   ; x8
	add a,a			;663b   ; x16
	add a,a			;663c   ; x2
	ld (hl),a			;663d
	inc hl			;663e
	ld a,b			;663f
	and 018h		;6640
	add a,a			;6642   ; x2
	add a,a			;6643   ; x4
	add a,038h		;6644
	ld (hl),a			;6646
	inc hl			;6647
	ld (hl),005h		;6648
	inc hl			;664a
	ld (hl),090h		;664b
	inc hl			;664d
	ld (hl),058h		;664e
	inc hl			;6650
	ld (hl),020h		;6651
	inc hl			;6653
	ld (hl),020h		;6654
	inc hl			;6656
	ld (hl),098h		;6657
	ld hl,0cd1dh		;6659   ; 0xCD1D ordenes del VDP en cola
	inc (hl)			;665c
	call hueco_cola		;665d   ; hueco_cola: HL = hueco para una orden
	ld (hl),090h		;6660   ; y todo junto a la pantalla
	inc hl			;6662
	ld (hl),058h		;6663
	inc hl			;6665
	ld (hl),009h		;6666
	inc hl			;6668
	ld a,(ix+00dh)		;6669   ; +0x0D X pintada
	ld (hl),a			;666c
	inc hl			;666d
	ld (hl),00fh		;666e
	inc hl			;6670
	ld (hl),020h		;6671
	inc hl			;6673
	ld (hl),020h		;6674
	inc hl			;6676
	ld (hl),0d0h		;6677
	ld hl,0cd1dh		;6679   ; 0xCD1D ordenes del VDP en cola
	inc (hl)			;667c
	ret			;667d

; ----------------------------------------------------------------------
; DATOS lanzador_posturas: Por arriba y de lado
;   0x667e..0x668e  (16 bytes)
DATA_lanzador_posturas:
	defb 000h,001h,002h,008h,009h,00ah,006h,007h,000h,001h,002h,003h,004h,005h,006h,007h	; 667e  ................

; ======================================================================
; CODIGO 0x668e..0x66b7  (41 bytes)
; ======================================================================


receptor:		; Ficha 5, el receptor; de paso, gasta un numero al azar
	call receptor_ini		;668e   ; receptor_ini: Quieto detras de la base
	call receptor_nada		;6691   ; receptor_nada: No hace nada mas
	jp azar		;6694   ; azar: Numero al azar
receptor_ini:		; Quieto detras de la base
	bit 1,(ix+000h)		;6697   ; ¿preparado?
	ret nz			;669b
	set 1,(ix+000h)		;669c   ; preparado
	set 0,(ix+000h)		;66a0   ; se ve
	ld hl,066b7h		;66a4
	ld (ix+002h),l		;66a7   ; +0x02 lista de sprites (bajo)
	ld (ix+003h),h		;66aa   ; +0x03 lista de sprites (alto)
	ld (ix+005h),0d4h		;66ad   ; +0x05 Y
	ld (ix+007h),080h		;66b1   ; +0x07 X
	ret			;66b5
receptor_nada:		; No hace nada mas
	ret			;66b6

; ----------------------------------------------------------------------
; DATOS fig_receptor: Cuatro sprites
;   0x66b7..0x66c8  (17 bytes)
DATA_fig_receptor:
	defb 004h,0f0h,0f0h,050h,00dh,0f0h,0f0h,054h,04eh,0f0h,000h,058h,00dh,0f0h,000h,05ch	; 66b7  ...P...TN..X...\
	defb 04eh	; 66c7

; ======================================================================
; CODIGO 0x66c8..0x6783  (187 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== VISTA DE LEJOS: LOS DEFENSORES =====
; ----------------------------------------------------------------------
defensa_lanzador:		; El lanzador
	call defensa_lanzador_ini		;66c8   ; defensa_lanzador_ini: Su sitio
	call corre		;66cb   ; corre: Los defensores andan todos a la vez con el mando de quien lanza, y no
	jp figura		;66ce   ; figura: Pide el dibujo de un defensor, si ha cambiado
defensa_lanzador_ini:		; Su sitio
	bit 1,(ix+000h)		;66d1   ; ¿preparado?
	ret nz			;66d5
	set 1,(ix+000h)		;66d6   ; preparado
	set 0,(ix+000h)		;66da   ; se ve
	ld (ix+001h),00dh		;66de   ; +0x01 postura o figura
	ld (ix+01eh),080h		;66e2   ; +0x1E patron de sprite donde va
	ld (ix+01fh),000h		;66e6   ; +0x1F figura que tiene
	ld hl,067e3h		;66ea
	ld (ix+002h),l		;66ed   ; +0x02 lista de sprites (bajo)
	ld (ix+003h),h		;66f0   ; +0x03 lista de sprites (alto)
	ld (ix+004h),000h		;66f3   ; +0x04 Y, fraccion
	ld (ix+005h),062h		;66f7   ; +0x05 Y
	ld (ix+006h),000h		;66fb   ; +0x06 X, fraccion
	ld (ix+007h),060h		;66ff   ; +0x07 X
	ld (ix+011h),000h		;6703   ; +0x11 cuenta
	ret			;6707
corre:		; Los defensores andan todos a la vez con el mando de quien lanza, y no cogen la bola
	call mando_lanza		;6708   ; mando_lanza: El de quien lanza
	and 00fh		;670b
	ld (ix+010h),a		;670d   ; +0x10 lo que se pulsa
	ret z			;6710
	add a,a			;6711   ; x4: dos velocidades por direccion
	add a,a			;6712   ; x4
	ld c,a			;6713
	ld b,000h		;6714
	ld hl,06783h		;6716
	add hl,bc			;6719
	ld a,(hl)			;671a
	ld (ix+00ah),a		;671b   ; +0x0A velocidad en Y, fraccion
	inc hl			;671e
	ld a,(hl)			;671f
	ld (ix+00bh),a		;6720   ; +0x0B velocidad en Y
	inc hl			;6723
	ld a,(hl)			;6724
	ld (ix+00ch),a		;6725   ; +0x0C velocidad en X, fraccion
	inc hl			;6728
	ld a,(hl)			;6729
	ld (ix+00dh),a		;672a   ; +0x0D velocidad en X
	ld a,(ix+004h)		;672d   ; por si no puede pasar
	ld (ix+018h),a		;6730   ; +0x18 Y de antes, fraccion
	ld a,(ix+005h)		;6733   ; +0x05 Y
	ld (ix+019h),a		;6736   ; +0x19 Y de antes
	ld a,(ix+006h)		;6739   ; +0x06 X, fraccion
	ld (ix+01ah),a		;673c   ; +0x1A X de antes, fraccion
	ld a,(ix+007h)		;673f   ; +0x07 X
	ld (ix+01bh),a		;6742   ; +0x1B X de antes
	call mueve		;6745   ; mueve: Suma a Y, X y altura sus velocidades
	call valla		;6748   ; valla: A = altura de lo que hay bajo el actor IX
	or a			;674b   ; ¿hay valla?
	jr z,corre_paso		;674c   ; corre_paso: Dos figuras por direccion, y cambia cada ocho cuadros
	ld a,(ix+018h)		;674e   ; +0x18 Y de antes, fraccion
	ld (ix+004h),a		;6751   ; +0x04 Y, fraccion
	ld a,(ix+019h)		;6754   ; +0x19 Y de antes
	ld (ix+005h),a		;6757   ; +0x05 Y
	ld a,(ix+01ah)		;675a   ; +0x1A X de antes, fraccion
	ld (ix+006h),a		;675d   ; +0x06 X, fraccion
	ld a,(ix+01bh)		;6760   ; +0x1B X de antes
	ld (ix+007h),a		;6763   ; +0x07 X
corre_paso:		; Dos figuras por direccion, y cambia cada ocho cuadros
	ld a,(ix+010h)		;6766   ; +0x10 lo que se pulsa
	add a,a			;6769   ; x2
	ld b,a			;676a
	inc (ix+011h)		;676b   ; +0x11 cuenta
	ld a,(ix+011h)		;676e   ; +0x11 cuenta
	and 008h		;6771
	rrca			;6773
	rrca			;6774
	rrca			;6775
	add a,b			;6776
	ld c,a			;6777
	ld b,000h		;6778
	ld hl,067c3h		;677a
	add hl,bc			;677d
	ld a,(hl)			;677e
	ld (ix+001h),a		;677f   ; +0x01 postura o figura
	ret			;6782

; ----------------------------------------------------------------------
; DATOS rapidez: Lo que corre en Y y en X en cada una de las 16 direcciones
;   0x6783..0x67c3  (64 bytes)
DATA_rapidez:
	defb 000h,000h,000h,000h	; 6783
	defb 0f0h,0ffh,000h,000h	; 6787
	defb 010h,000h,000h,000h	; 678b
	defb 000h,000h,000h,000h	; 678f
	defb 000h,000h,0e0h,0ffh	; 6793
	defb 0f5h,0ffh,0eah,0ffh	; 6797
	defb 00bh,000h,0eah,0ffh	; 679b
	defb 000h,000h,0e0h,0ffh	; 679f
	defb 000h,000h,020h,000h	; 67a3
	defb 0f5h,0ffh,016h,000h	; 67a7
	defb 00bh,000h,016h,000h	; 67ab
	defb 000h,000h,020h,000h	; 67af
	defb 000h,000h,000h,000h	; 67b3
	defb 0f0h,0ffh,000h,000h	; 67b7
	defb 010h,000h,000h,000h	; 67bb
	defb 000h,000h,000h,000h	; 67bf

; ----------------------------------------------------------------------
; DATOS pasos: Las dos figuras de cada direccion
;   0x67c3..0x67e3  (32 bytes)
DATA_pasos:
	defb 00dh,00dh,00ah,00bh,001h,007h,00dh,00dh,008h,009h,008h,009h,001h,007h,008h,009h	; 67c3  ................
	defb 01eh,01fh,01eh,01fh,001h,007h,01eh,01fh,00dh,00dh,00ah,00bh,001h,007h,00dh,00dh	; 67d3  ................

; ----------------------------------------------------------------------
; DATOS fig_lanzador: Dos sprites
;   0x67e3..0x67ec  (9 bytes)
DATA_fig_lanzador:
	defb 002h,0f0h,0f8h,080h,00dh,0f0h,0f8h,084h,04eh	; 67e3  ........N

; ======================================================================
; CODIGO 0x67ec..0x68a7  (187 bytes)
; ======================================================================


defensa_receptor:		; El receptor
	call defensa_receptor_ini		;67ec   ; defensa_receptor_ini: Su sitio
	call corre2		;67ef   ; corre2: Igual que `corre`, con las figuras del receptor
	jp figura		;67f2   ; figura: Pide el dibujo de un defensor, si ha cambiado
defensa_receptor_ini:		; Su sitio
	bit 1,(ix+000h)		;67f5   ; ¿preparado?
	ret nz			;67f9
	set 1,(ix+000h)		;67fa   ; preparado
	set 0,(ix+000h)		;67fe   ; se ve
	ld (ix+001h),00ch		;6802   ; +0x01 postura o figura
	ld (ix+01eh),088h		;6806   ; +0x1E patron de sprite donde va
	ld (ix+01fh),000h		;680a   ; +0x1F figura que tiene
	ld hl,068c7h		;680e
	ld (ix+002h),l		;6811   ; +0x02 lista de sprites (bajo)
	ld (ix+003h),h		;6814   ; +0x03 lista de sprites (alto)
	ld (ix+004h),000h		;6817   ; +0x04 Y, fraccion
	ld (ix+005h),073h		;681b   ; +0x05 Y
	ld (ix+006h),000h		;681f   ; +0x06 X, fraccion
	ld (ix+007h),060h		;6823   ; +0x07 X
	ld (ix+011h),000h		;6827   ; +0x11 cuenta
	ret			;682b
corre2:		; Igual que `corre`, con las figuras del receptor
	call mando_lanza		;682c   ; mando_lanza: El de quien lanza
	and 00fh		;682f
	ld (ix+010h),a		;6831   ; +0x10 lo que se pulsa
	ret z			;6834
	add a,a			;6835   ; x2
	add a,a			;6836   ; x4
	ld c,a			;6837
	ld b,000h		;6838
	ld hl,06783h		;683a
	add hl,bc			;683d
	ld a,(hl)			;683e
	ld (ix+00ah),a		;683f   ; +0x0A velocidad en Y, fraccion
	inc hl			;6842
	ld a,(hl)			;6843
	ld (ix+00bh),a		;6844   ; +0x0B velocidad en Y
	inc hl			;6847
	ld a,(hl)			;6848
	ld (ix+00ch),a		;6849   ; +0x0C velocidad en X, fraccion
	inc hl			;684c
	ld a,(hl)			;684d
	ld (ix+00dh),a		;684e   ; +0x0D velocidad en X
	ld a,(ix+004h)		;6851   ; por si no puede pasar
	ld (ix+018h),a		;6854   ; +0x18 Y de antes, fraccion
	ld a,(ix+005h)		;6857   ; +0x05 Y
	ld (ix+019h),a		;685a   ; +0x19 Y de antes
	ld a,(ix+006h)		;685d   ; +0x06 X, fraccion
	ld (ix+01ah),a		;6860   ; +0x1A X de antes, fraccion
	ld a,(ix+007h)		;6863   ; +0x07 X
	ld (ix+01bh),a		;6866   ; +0x1B X de antes
	call mueve		;6869   ; mueve: Suma a Y, X y altura sus velocidades
	call valla		;686c   ; valla: A = altura de lo que hay bajo el actor IX
	or a			;686f   ; ¿hay valla?
	jr z,corre2_paso		;6870   ; corre2_paso: Sus dos figuras
	ld a,(ix+018h)		;6872   ; +0x18 Y de antes, fraccion
	ld (ix+004h),a		;6875   ; +0x04 Y, fraccion
	ld a,(ix+019h)		;6878   ; +0x19 Y de antes
	ld (ix+005h),a		;687b   ; +0x05 Y
	ld a,(ix+01ah)		;687e   ; +0x1A X de antes, fraccion
	ld (ix+006h),a		;6881   ; +0x06 X, fraccion
	ld a,(ix+01bh)		;6884   ; +0x1B X de antes
	ld (ix+007h),a		;6887   ; +0x07 X
corre2_paso:		; Sus dos figuras
	ld a,(ix+010h)		;688a   ; +0x10 lo que se pulsa
	add a,a			;688d   ; x2
	ld b,a			;688e
	inc (ix+011h)		;688f   ; +0x11 cuenta
	ld a,(ix+011h)		;6892   ; +0x11 cuenta
	and 008h		;6895
	rrca			;6897
	rrca			;6898
	rrca			;6899
	add a,b			;689a
	ld c,a			;689b
	ld b,000h		;689c
	ld hl,068a7h		;689e
	add hl,bc			;68a1
	ld a,(hl)			;68a2
	ld (ix+001h),a		;68a3   ; +0x01 postura o figura
	ret			;68a6

; ----------------------------------------------------------------------
; DATOS pasos2: Las dos figuras de cada direccion
;   0x68a7..0x68c7  (32 bytes)
DATA_pasos2:
	defb 00ch,00ch,00ah,00bh,001h,007h,00ch,00ch,008h,009h,008h,009h,001h,007h,008h,009h	; 68a7  ................
	defb 01eh,01fh,01eh,01fh,001h,007h,01eh,01fh,00ch,00ch,00ah,00bh,001h,007h,00ch,00ch	; 68b7  ................

; ----------------------------------------------------------------------
; DATOS fig_receptor2: Dos sprites
;   0x68c7..0x68d0  (9 bytes)
DATA_fig_receptor2:
	defb 002h,0f0h,0f8h,088h,00dh,0f0h,0f8h,08ch,04eh	; 68c7  ........N

; ======================================================================
; CODIGO 0x68d0..0x6910  (64 bytes)
; ======================================================================


defensa_primera:		; Primera base
	call defensa_primera_ini		;68d0   ; defensa_primera_ini: Su sitio
	call corre		;68d3   ; corre: Los defensores andan todos a la vez con el mando de quien lanza, y no
	jp figura		;68d6   ; figura: Pide el dibujo de un defensor, si ha cambiado
defensa_primera_ini:		; Su sitio
	bit 1,(ix+000h)		;68d9   ; ¿preparado?
	ret nz			;68dd
	set 1,(ix+000h)		;68de   ; preparado
	set 0,(ix+000h)		;68e2   ; se ve
	ld (ix+001h),00dh		;68e6   ; +0x01 postura o figura
	ld (ix+01eh),090h		;68ea   ; +0x1E patron de sprite donde va
	ld (ix+01fh),000h		;68ee   ; +0x1F figura que tiene
	ld hl,06910h		;68f2
	ld (ix+002h),l		;68f5   ; +0x02 lista de sprites (bajo)
	ld (ix+003h),h		;68f8   ; +0x03 lista de sprites (alto)
	ld (ix+004h),000h		;68fb   ; +0x04 Y, fraccion
	ld (ix+005h),062h		;68ff   ; +0x05 Y
	ld (ix+006h),000h		;6903   ; +0x06 X, fraccion
	ld (ix+007h),078h		;6907   ; +0x07 X
	ld (ix+011h),000h		;690b   ; +0x11 cuenta
	ret			;690f

; ----------------------------------------------------------------------
; DATOS fig_primera: Dos sprites
;   0x6910..0x6919  (9 bytes)
DATA_fig_primera:
	defb 002h,0f0h,0f8h,090h,00dh,0f0h,0f8h,094h,04eh	; 6910  ........N

; ======================================================================
; CODIGO 0x6919..0x6959  (64 bytes)
; ======================================================================


defensa_segunda:		; Segunda base
	call defensa_segunda_ini		;6919   ; defensa_segunda_ini: Su sitio
	call corre		;691c   ; corre: Los defensores andan todos a la vez con el mando de quien lanza, y no
	jp figura		;691f   ; figura: Pide el dibujo de un defensor, si ha cambiado
defensa_segunda_ini:		; Su sitio
	bit 1,(ix+000h)		;6922   ; ¿preparado?
	ret nz			;6926
	set 1,(ix+000h)		;6927   ; preparado
	set 0,(ix+000h)		;692b   ; se ve
	ld (ix+001h),00dh		;692f   ; +0x01 postura o figura
	ld (ix+01eh),098h		;6933   ; +0x1E patron de sprite donde va
	ld (ix+01fh),000h		;6937   ; +0x1F figura que tiene
	ld hl,06959h		;693b
	ld (ix+002h),l		;693e   ; +0x02 lista de sprites (bajo)
	ld (ix+003h),h		;6941   ; +0x03 lista de sprites (alto)
	ld (ix+004h),000h		;6944   ; +0x04 Y, fraccion
	ld (ix+005h),057h		;6948   ; +0x05 Y
	ld (ix+006h),000h		;694c   ; +0x06 X, fraccion
	ld (ix+007h),06fh		;6950   ; +0x07 X
	ld (ix+011h),000h		;6954   ; +0x11 cuenta
	ret			;6958

; ----------------------------------------------------------------------
; DATOS fig_segunda: Dos sprites
;   0x6959..0x6962  (9 bytes)
DATA_fig_segunda:
	defb 002h,0f0h,0f8h,098h,00dh,0f0h,0f8h,09ch,04eh	; 6959  ........N

; ======================================================================
; CODIGO 0x6962..0x69a2  (64 bytes)
; ======================================================================


defensa_tercera:		; Tercera base
	call defensa_tercera_ini		;6962   ; defensa_tercera_ini: Su sitio
	call corre		;6965   ; corre: Los defensores andan todos a la vez con el mando de quien lanza, y no
	jp figura		;6968   ; figura: Pide el dibujo de un defensor, si ha cambiado
defensa_tercera_ini:		; Su sitio
	bit 1,(ix+000h)		;696b   ; ¿preparado?
	ret nz			;696f
	set 1,(ix+000h)		;6970   ; preparado
	set 0,(ix+000h)		;6974   ; se ve
	ld (ix+001h),00dh		;6978   ; +0x01 postura o figura
	ld (ix+01eh),0a0h		;697c   ; +0x1E patron de sprite donde va
	ld (ix+01fh),000h		;6980   ; +0x1F figura que tiene
	ld hl,069a2h		;6984
	ld (ix+002h),l		;6987   ; +0x02 lista de sprites (bajo)
	ld (ix+003h),h		;698a   ; +0x03 lista de sprites (alto)
	ld (ix+004h),000h		;698d   ; +0x04 Y, fraccion
	ld (ix+005h),062h		;6991   ; +0x05 Y
	ld (ix+006h),000h		;6995   ; +0x06 X, fraccion
	ld (ix+007h),048h		;6999   ; +0x07 X
	ld (ix+011h),000h		;699d   ; +0x11 cuenta
	ret			;69a1

; ----------------------------------------------------------------------
; DATOS fig_tercera: Dos sprites
;   0x69a2..0x69ab  (9 bytes)
DATA_fig_tercera:
	defb 002h,0f0h,0f8h,0a0h,00dh,0f0h,0f8h,0a4h,04eh	; 69a2  ........N

; ======================================================================
; CODIGO 0x69ab..0x69eb  (64 bytes)
; ======================================================================


defensa_corto:		; Entre segunda y tercera
	call defensa_corto_ini		;69ab   ; defensa_corto_ini: Su sitio
	call corre		;69ae   ; corre: Los defensores andan todos a la vez con el mando de quien lanza, y no
	jp figura		;69b1   ; figura: Pide el dibujo de un defensor, si ha cambiado
defensa_corto_ini:		; Su sitio
	bit 1,(ix+000h)		;69b4   ; ¿preparado?
	ret nz			;69b8
	set 1,(ix+000h)		;69b9   ; preparado
	set 0,(ix+000h)		;69bd   ; se ve
	ld (ix+001h),00dh		;69c1   ; +0x01 postura o figura
	ld (ix+01eh),0a8h		;69c5   ; +0x1E patron de sprite donde va
	ld (ix+01fh),000h		;69c9   ; +0x1F figura que tiene
	ld hl,069ebh		;69cd
	ld (ix+002h),l		;69d0   ; +0x02 lista de sprites (bajo)
	ld (ix+003h),h		;69d3   ; +0x03 lista de sprites (alto)
	ld (ix+004h),000h		;69d6   ; +0x04 Y, fraccion
	ld (ix+005h),057h		;69da   ; +0x05 Y
	ld (ix+006h),000h		;69de   ; +0x06 X, fraccion
	ld (ix+007h),053h		;69e2   ; +0x07 X
	ld (ix+011h),000h		;69e6   ; +0x11 cuenta
	ret			;69ea

; ----------------------------------------------------------------------
; DATOS fig_corto: Dos sprites
;   0x69eb..0x69f4  (9 bytes)
DATA_fig_corto:
	defb 002h,0f0h,0f8h,0a8h,00dh,0f0h,0f8h,0ach,04eh	; 69eb  ........N

; ======================================================================
; CODIGO 0x69f4..0x6a34  (64 bytes)
; ======================================================================


defensa_izquierdo:		; Exterior izquierdo
	call defensa_izquierdo_ini		;69f4   ; defensa_izquierdo_ini: Su sitio
	call corre		;69f7   ; corre: Los defensores andan todos a la vez con el mando de quien lanza, y no
	jp figura		;69fa   ; figura: Pide el dibujo de un defensor, si ha cambiado
defensa_izquierdo_ini:		; Su sitio
	bit 1,(ix+000h)		;69fd   ; ¿preparado?
	ret nz			;6a01
	set 1,(ix+000h)		;6a02   ; preparado
	set 0,(ix+000h)		;6a06   ; se ve
	ld (ix+001h),00dh		;6a0a   ; +0x01 postura o figura
	ld (ix+01eh),0b0h		;6a0e   ; +0x1E patron de sprite donde va
	ld (ix+01fh),000h		;6a12   ; +0x1F figura que tiene
	ld hl,06a34h		;6a16
	ld (ix+002h),l		;6a19   ; +0x02 lista de sprites (bajo)
	ld (ix+003h),h		;6a1c   ; +0x03 lista de sprites (alto)
	ld (ix+004h),000h		;6a1f   ; +0x04 Y, fraccion
	ld (ix+005h),045h		;6a23   ; +0x05 Y
	ld (ix+006h),000h		;6a27   ; +0x06 X, fraccion
	ld (ix+007h),03dh		;6a2b   ; +0x07 X
	ld (ix+011h),000h		;6a2f   ; +0x11 cuenta
	ret			;6a33

; ----------------------------------------------------------------------
; DATOS fig_izquierdo: Dos sprites
;   0x6a34..0x6a3d  (9 bytes)
DATA_fig_izquierdo:
	defb 002h,0f0h,0f8h,0b0h,00dh,0f0h,0f8h,0b4h,04eh	; 6a34  ........N

; ======================================================================
; CODIGO 0x6a3d..0x6a7d  (64 bytes)
; ======================================================================


defensa_central:		; Exterior central
	call defensa_central_ini		;6a3d   ; defensa_central_ini: Su sitio
	call corre		;6a40   ; corre: Los defensores andan todos a la vez con el mando de quien lanza, y no
	jp figura		;6a43   ; figura: Pide el dibujo de un defensor, si ha cambiado
defensa_central_ini:		; Su sitio
	bit 1,(ix+000h)		;6a46   ; ¿preparado?
	ret nz			;6a4a
	set 1,(ix+000h)		;6a4b   ; preparado
	set 0,(ix+000h)		;6a4f   ; se ve
	ld (ix+001h),00dh		;6a53   ; +0x01 postura o figura
	ld (ix+01eh),0b8h		;6a57   ; +0x1E patron de sprite donde va
	ld (ix+01fh),000h		;6a5b   ; +0x1F figura que tiene
	ld hl,06a7dh		;6a5f
	ld (ix+002h),l		;6a62   ; +0x02 lista de sprites (bajo)
	ld (ix+003h),h		;6a65   ; +0x03 lista de sprites (alto)
	ld (ix+004h),000h		;6a68   ; +0x04 Y, fraccion
	ld (ix+005h),03ch		;6a6c   ; +0x05 Y
	ld (ix+006h),000h		;6a70   ; +0x06 X, fraccion
	ld (ix+007h),060h		;6a74   ; +0x07 X
	ld (ix+011h),000h		;6a78   ; +0x11 cuenta
	ret			;6a7c

; ----------------------------------------------------------------------
; DATOS fig_central: Dos sprites
;   0x6a7d..0x6a86  (9 bytes)
DATA_fig_central:
	defb 002h,0f0h,0f8h,0b8h,00dh,0f0h,0f8h,0bch,04eh	; 6a7d  ........N

; ======================================================================
; CODIGO 0x6a86..0x6ac6  (64 bytes)
; ======================================================================


defensa_derecho:		; Exterior derecho
	call defensa_derecho_ini		;6a86   ; defensa_derecho_ini: Su sitio
	call corre		;6a89   ; corre: Los defensores andan todos a la vez con el mando de quien lanza, y no
	jp figura		;6a8c   ; figura: Pide el dibujo de un defensor, si ha cambiado
defensa_derecho_ini:		; Su sitio
	bit 1,(ix+000h)		;6a8f   ; ¿preparado?
	ret nz			;6a93
	set 1,(ix+000h)		;6a94   ; preparado
	set 0,(ix+000h)		;6a98   ; se ve
	ld (ix+001h),00dh		;6a9c   ; +0x01 postura o figura
	ld (ix+01eh),0c0h		;6aa0   ; +0x1E patron de sprite donde va
	ld (ix+01fh),000h		;6aa4   ; +0x1F figura que tiene
	ld hl,06ac6h		;6aa8
	ld (ix+002h),l		;6aab   ; +0x02 lista de sprites (bajo)
	ld (ix+003h),h		;6aae   ; +0x03 lista de sprites (alto)
	ld (ix+004h),000h		;6ab1   ; +0x04 Y, fraccion
	ld (ix+005h),045h		;6ab5   ; +0x05 Y
	ld (ix+006h),000h		;6ab9   ; +0x06 X, fraccion
	ld (ix+007h),083h		;6abd   ; +0x07 X
	ld (ix+011h),000h		;6ac1   ; +0x11 cuenta
	ret			;6ac5

; ----------------------------------------------------------------------
; DATOS fig_derecho: Dos sprites
;   0x6ac6..0x6acf  (9 bytes)
DATA_fig_derecho:
	defb 002h,0f0h,0f8h,0c0h,00dh,0f0h,0f8h,0c4h,04eh	; 6ac6  ........N

; ======================================================================
; CODIGO 0x6acf..0x6b85  (182 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== VISTA DE CERCA: LA BOLA LANZADA =====
; ----------------------------------------------------------------------
bola:		; Ficha 6: sale cuando el lanzador la suelta
	bit 2,(ix+000h)		;6acf   ; ¿la ha soltado?
	ret z			;6ad3
	call bola_ini		;6ad4   ; bola_ini: Fuerza y direccion segun lo que se pulse y el lanzador
	jp bola_mueve		;6ad7   ; bola_mueve: Tuerce, cae y llega
bola_ini:		; Fuerza y direccion segun lo que se pulse y el lanzador
	bit 1,(ix+000h)		;6ada   ; ¿preparada?
	ret nz			;6ade
	set 1,(ix+000h)		;6adf   ; preparada
	set 0,(ix+000h)		;6ae3   ; se ve
	ld iy,07d80h		;6ae7   ; la ficha del lanzador
	ld a,(iy+010h)		;6aeb   ; +0x10 lo que se pulsa
	ld (ix+010h),a		;6aee   ; +0x10 lo que se pulsa
	and 003h		;6af1   ; arriba, abajo, los dos o nada
	ld c,a			;6af3
	ld b,000h		;6af4
	ld hl,06b85h		;6af6
	add hl,bc			;6af9   ; un sonido por bola
	ld a,(hl)			;6afa
	call suena		;6afb   ; suena: A = sonido
	ld hl,06c56h		;6afe
	ld (ix+002h),l		;6b01   ; +0x02 lista de sprites (bajo)
	ld (ix+003h),h		;6b04   ; +0x03 lista de sprites (alto)
	ld (ix+005h),030h		;6b07   ; +0x05 Y
	ld a,(0cc2ah)		;6b0b   ; por arriba o de lado, diestro o zurdo
	and 003h		;6b0e
	ld c,a			;6b10
	ld b,000h		;6b11
	ld hl,06b89h		;6b13
	add hl,bc			;6b16
	ld c,(hl)			;6b17
	push bc			;6b18   ; sale del brazo
	ld a,(iy+007h)		;6b19   ; +0x07 X
	add a,010h		;6b1c
	add a,c			;6b1e
	ld (ix+007h),a		;6b1f   ; +0x07 X
	ld (ix+009h),010h		;6b22   ; altura 0x10
	ld a,(0cc2bh)		;6b26   ; sus km/h
	sub 004h		;6b29
	bit 1,(ix+010h)		;6b2b   ; abajo: la rapida, 4 menos
	jr nz,bola_ini1		;6b2f   ; bola_ini1: Mas algo al azar
	sub 010h		;6b31
	bit 0,(ix+010h)		;6b33   ; sin nada, 0x14 menos
	jr z,bola_ini1		;6b37   ; bola_ini1: Mas algo al azar
	sub 020h		;6b39   ; arriba: la lenta, 0x34 menos
bola_ini1:		; Mas algo al azar
	ld l,a			;6b3b
	call azar		;6b3c   ; azar: Numero al azar
	and 007h		;6b3f
	add a,l			;6b41
	ld l,a			;6b42
	ld (ix+011h),a		;6b43   ; los km/h que se ensenan
	ld h,000h		;6b46
	add hl,hl			;6b48   ; x10: la velocidad en Y
	ld c,l			;6b49
	ld b,h			;6b4a
	add hl,hl			;6b4b   ; x2
	add hl,hl			;6b4c   ; x2
	add hl,bc			;6b4d
	ld (ix+00ah),l		;6b4e   ; +0x0A velocidad en Y, fraccion
	ld (ix+00bh),h		;6b51   ; +0x0B velocidad en Y
	pop bc			;6b54   ; y hacia el centro, lo que se haya apartado
	sla c		;6b55   ; x2
	sla c		;6b57   ; x2
	bit 7,c		;6b59
	jr z,bola_ini2		;6b5b   ; bola_ini2: Con la direccion que se pulsa
	dec b			;6b5d
bola_ini2:		; Con la direccion que se pulsa
	ld hl,00000h		;6b5e
	or a			;6b61   ; sin acarreo
	sbc hl,bc		;6b62
	ld a,(ix+010h)		;6b64   ; +0x10 lo que se pulsa
	and 00ch		;6b67
	jr z,bola_ini4		;6b69   ; bola_ini4: Y sale su sombra
	and 004h		;6b6b
	ld bc,0ffe0h		;6b6d   ; hacia la izquierda
	jr nz,bola_ini3		;6b70   ; bola_ini3: Suma el desvio
	ld bc,00020h		;6b72
bola_ini3:		; Suma el desvio
	add hl,bc			;6b75
bola_ini4:		; Y sale su sombra
	ld (ix+00ch),l		;6b76   ; +0x0C velocidad en X, fraccion
	ld (ix+00dh),h		;6b79   ; +0x0D velocidad en X
	ld iy,07de0h		;6b7c   ; 0x7DE0 sombra de la lanzada: marcas
	set 2,(iy+000h)		;6b80   ; +0x00 marcas
	ret			;6b84

; ----------------------------------------------------------------------
; DATOS bola_sonidos: El sonido de cada lanzamiento
;   0x6b85..0x6b89  (4 bytes)
DATA_bola_sonidos:
	defb 021h,020h,022h,021h	; 6b85

; ----------------------------------------------------------------------
; DATOS bola_sale_x: De donde sale: por arriba y de lado, diestro y zurdo
;   0x6b89..0x6b8d  (4 bytes)
DATA_bola_sale_x:
	defb 0f8h,008h,0f4h,00ch	; 6b89

; ======================================================================
; CODIGO 0x6b8d..0x6c56  (201 bytes)
; ======================================================================


bola_mueve:		; Tuerce, cae y llega
	call mando_bola		;6b8d   ; mando_bola: Hacia donde tuerce la bola en el aire
	and 00ch		;6b90
	jr z,bola_anda		;6b92   ; bola_anda: Avanza, y mira si pasa por la zona
	ld hl,(0cc2dh)		;6b94   ; lo que tuerce hacia cada lado
	bit 0,(ix+010h)		;6b97   ; ¿arriba?
	jr nz,bola_tuerce		;6b9b   ; bola_tuerce: Resta o suma
	add hl,hl			;6b9d   ; sin pulsar arriba al lanzar, el doble
bola_tuerce:		; Resta o suma
	and 004h		;6b9e
	ld a,(ix+00ch)		;6ba0   ; +0x0C velocidad en X, fraccion
	jr z,bola_tuerce2		;6ba3   ; bola_tuerce2: Hacia la derecha
	sub h			;6ba5
	ld (ix+00ch),a		;6ba6   ; +0x0C velocidad en X, fraccion
	jr nc,bola_anda		;6ba9   ; bola_anda: Avanza, y mira si pasa por la zona
	dec (ix+00dh)		;6bab   ; +0x0D velocidad en X
	jr bola_anda		;6bae   ; bola_anda: Avanza, y mira si pasa por la zona
bola_tuerce2:		; Hacia la derecha
	add a,l			;6bb0
	ld (ix+00ch),a		;6bb1   ; +0x0C velocidad en X, fraccion
	jr nc,bola_anda		;6bb4   ; bola_anda: Avanza, y mira si pasa por la zona
	inc (ix+00dh)		;6bb6   ; +0x0D velocidad en X
bola_anda:		; Avanza, y mira si pasa por la zona
	call mueve		;6bb9   ; mueve: Suma a Y, X y altura sus velocidades
	call zona_strike		;6bbc   ; zona_strike: Marca la bola
	ld a,(ix+005h)		;6bbf   ; +0x05 Y
	cp 088h		;6bc2
	ret c			;6bc4
bola_cae:		; La lenta puede caer antes de llegar
	bit 3,(ix+000h)		;6bc5   ; ¿ya se ha mirado si cae?
	jr nz,bola_cae2		;6bc9   ; bola_cae2: Baja hasta botar
	bit 0,(ix+010h)		;6bcb   ; ¿arriba?
	jr z,bola_llega		;6bcf   ; bola_llega: Ya la tiene el receptor
	bit 1,(ix+010h)		;6bd1   ; ¿abajo?
	jr nz,bola_llega		;6bd5   ; bola_llega: Ya la tiene el receptor
	set 3,(ix+000h)		;6bd7   ; una sola vez
	call azar		;6bdb   ; azar: Numero al azar
	and 03ch		;6bde
	rrca			;6be0
	rrca			;6be1
	inc a			;6be2   ; de 1 a 16
	ld b,a			;6be3
	ld a,(0cc2fh)		;6be4   ; cuanto sabe hacerla caer
	cp b			;6be7
	jr c,bola_llega		;6be8   ; bola_llega: Ya la tiene el receptor
	set 4,(ix+000h)		;6bea   ; va a caer
	sra (ix+00bh)		;6bee   ; a la mitad de velocidad
	rr (ix+00ah)		;6bf2   ; +0x0A velocidad en Y, fraccion
	sra (ix+00dh)		;6bf6   ; +0x0D velocidad en X
	rr (ix+00ch)		;6bfa   ; +0x0C velocidad en X, fraccion
bola_cae2:		; Baja hasta botar
	bit 4,(ix+000h)		;6bfe   ; ¿va a caer?
	jr z,bola_llega		;6c02   ; bola_llega: Ya la tiene el receptor
	ld a,(ix+009h)		;6c04   ; +0x09 altura
	or a			;6c07
	jr z,bola_llega		;6c08   ; bola_llega: Ya la tiene el receptor
	dec (ix+009h)		;6c0a   ; +0x09 altura
	jr nz,bola_llega		;6c0d   ; bola_llega: Ya la tiene el receptor
	ld iy,07de0h		;6c0f   ; 0x7DE0 sombra de la lanzada: marcas
	set 3,(iy+000h)		;6c13   ; +0x00 marcas
	ld a,026h		;6c17   ; sonido 0x26: el bote
	call suena		;6c19   ; suena: A = sonido
bola_llega:		; Ya la tiene el receptor
	ld a,(ix+005h)		;6c1c   ; +0x05 Y
	cp 0f0h		;6c1f
	ret c			;6c21
bola_cuenta:		; Strike o bola
	ld b,000h		;6c22
	ld a,(ix+009h)		;6c24   ; +0x09 altura
	cp 010h		;6c27
	jr z,bola_cuenta2		;6c29   ; bola_cuenta2: ¿Ha pasado por la zona?
	ld b,001h		;6c2b   ; ha botado: bola
bola_cuenta2:		; ¿Ha pasado por la zona?
	bit 5,(ix+000h)		;6c2d   ; ¿ha pasado por la zona?
	jr nz,bola_cuenta3		;6c31   ; bola_cuenta3: Si ha movido el bate, strike siempre
	ld b,001h		;6c33
bola_cuenta3:		; Si ha movido el bate, strike siempre
	ld iy,07d00h		;6c35   ; 0x7D00 bateador o bola golpeada: marcas
	bit 2,(iy+000h)		;6c39   ; +0x00 marcas
	jr z,bola_cuenta4		;6c3d   ; bola_cuenta4: El resultado, y se acabo la jugada
	ld b,000h		;6c3f
bola_cuenta4:		; El resultado, y se acabo la jugada
	ld a,b			;6c41
	ld (0cc04h),a		;6c42   ; 0xCC04 que ha pasado; en la vista de cerca, el rotulo
	ld a,(0cc00h)		;6c45   ; 0xCC00 marcas: bit 7, ha dado a la bola; bit 6, se acabo la jugada
	or 040h		;6c48
	ld (0cc00h),a		;6c4a   ; 0xCC00 marcas: bit 7, ha dado a la bola; bit 6, se acabo la jugada
	ld (ix+000h),000h		;6c4d   ; +0x00 marcas
	ld a,024h		;6c51   ; sonido 0x24
	jp suena		;6c53   ; suena: A = sonido

; ----------------------------------------------------------------------
; DATOS fig_bola: Un sprite
;   0x6c56..0x6c5b  (5 bytes)
DATA_fig_bola:
	defb 001h,0f8h,0f8h,064h,002h	; 6c56

; ======================================================================
; CODIGO 0x6c5b..0x6cb5  (90 bytes)
; ======================================================================


sombra:		; Ficha 7: la sombra de la bola
	bit 2,(ix+000h)		;6c5b   ; ¿hay bola?
	ret z			;6c5f
	call sombra_ini		;6c60   ; sombra_ini: Se ve
	jp sombra_mueve		;6c63   ; sombra_mueve: Debajo de la bola
sombra_ini:		; Se ve
	bit 1,(ix+000h)		;6c66   ; ¿preparada?
	ret nz			;6c6a
	set 1,(ix+000h)		;6c6b   ; preparada
	set 0,(ix+000h)		;6c6f   ; se ve
	ld hl,06cb5h		;6c73
	ld (ix+002h),l		;6c76   ; +0x02 lista de sprites (bajo)
	ld (ix+003h),h		;6c79   ; +0x03 lista de sprites (alto)
	ret			;6c7c
sombra_mueve:		; Debajo de la bola
	ld iy,07dc0h		;6c7d   ; 0x7DC0 bola lanzada: marcas
	bit 2,(iy+000h)		;6c81   ; +0x00 marcas
	jr nz,sombra_mueve2		;6c85   ; sombra_mueve2: Si ha botado, el polvo
	ld (ix+000h),000h		;6c87   ; +0x00 marcas
	ret			;6c8b
sombra_mueve2:		; Si ha botado, el polvo
	bit 3,(ix+000h)		;6c8c   ; ¿ha botado?
	jr z,sombra_mueve3		;6c90   ; sombra_mueve3: La sigue
	ld hl,06cbah		;6c92
	ld (ix+002h),l		;6c95   ; +0x02 lista de sprites (bajo)
	ld (ix+003h),h		;6c98   ; +0x03 lista de sprites (alto)
	ret			;6c9b
sombra_mueve3:		; La sigue
	ld l,(iy+004h)		;6c9c   ; +0x04 Y, fraccion
	ld h,(iy+005h)		;6c9f   ; +0x05 Y
	ld (ix+004h),l		;6ca2   ; +0x04 Y, fraccion
	ld (ix+005h),h		;6ca5   ; +0x05 Y
	ld l,(iy+006h)		;6ca8   ; +0x06 X, fraccion
	ld h,(iy+007h)		;6cab   ; +0x07 X
	ld (ix+006h),l		;6cae   ; +0x06 X, fraccion
	ld (ix+007h),h		;6cb1   ; +0x07 X
	ret			;6cb4

; ----------------------------------------------------------------------
; DATOS fig_sombra: Un sprite
;   0x6cb5..0x6cba  (5 bytes)
DATA_fig_sombra:
	defb 001h,0f8h,0f8h,064h,007h	; 6cb5

; ----------------------------------------------------------------------
; DATOS fig_bote: Un sprite
;   0x6cba..0x6cbf  (5 bytes)
DATA_fig_bote:
	defb 001h,0f8h,0f8h,078h,004h	; 6cba

; ======================================================================
; CODIGO 0x6cbf..0x7139  (1146 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== VISTA DE LEJOS: LA BOLA GOLPEADA =====
; ----------------------------------------------------------------------
pelota:		; Ficha 0: la bola en el campo; la camara la sigue
	call pelota_ini		;6cbf   ; pelota_ini: Calcula la fuerza, la altura y el rumbo del golpe
	call pelota_vuela		;6cc2   ; pelota_vuela: Tamano segun la altura, efecto, gravedad y choques
	jp sigue_bola		;6cc5   ; sigue_bola: Deja la bola entre las lineas 0x18 y 0x25 de la vista
pelota_ini:		; Calcula la fuerza, la altura y el rumbo del golpe
	bit 1,(ix+000h)		;6cc8   ; ¿preparada?
	ret nz			;6ccc
	set 1,(ix+000h)		;6ccd   ; preparada
	set 0,(ix+000h)		;6cd1   ; se ve
	ld (ix+004h),080h		;6cd5   ; +0x04 Y, fraccion
	ld (ix+005h),070h		;6cd9   ; sale de la base
	ld (ix+006h),000h		;6cdd   ; +0x06 X, fraccion
	ld (ix+007h),060h		;6ce1   ; +0x07 X
	ld a,(0cc22h)		;6ce5   ; 0xCC22 postura al soltar el boton
	cp 002h		;6ce8
	ld a,030h		;6cea   ; un toque: fuerza 0x30
	jr nc,pelota_altura		;6cec   ; pelota_altura: Cuanto sube, segun la parte del bate
	ld hl,(0cc21h)		;6cee   ; la parte del bate: en el centro, mas
	ld h,000h		;6cf1
	ld bc,07731h		;6cf3
	add hl,bc			;6cf6
	ld a,(hl)			;6cf7
	ld hl,(0cc1eh)		;6cf8   ; la media de bateo
	add hl,hl			;6cfb   ; x2
	add hl,hl			;6cfc   ; x4
	add hl,hl			;6cfd   ; x8
	add a,h			;6cfe
	cp 080h		;6cff
	jr c,pelota_fuerza		;6d01   ; pelota_fuerza: Por los jonrones que lleva
	ld a,07fh		;6d03
pelota_fuerza:		; Por los jonrones que lleva
	ld hl,00000h		;6d05
	ld de,(0cc1bh)		;6d08   ; 0xCC1B bateador: jonrones
	ld d,000h		;6d0c
	ld b,008h		;6d0e
pelota_mult:		; Multiplica
	add hl,hl			;6d10   ; x2
	add a,a			;6d11   ; x2
	jr nc,pelota_mult1		;6d12   ; pelota_mult1: El bit siguiente
	add hl,de			;6d14   ; a la ficha siguiente
pelota_mult1:		; El bit siguiente
	djnz pelota_mult		;6d15   ; pelota_mult: Multiplica
	add a,a			;6d17   ; x2
	ld a,h			;6d18
	add a,0c0h		;6d19   ; de 0xC0 a 0xFF
	jr nc,pelota_altura		;6d1b   ; pelota_altura: Cuanto sube, segun la parte del bate
	ld a,0ffh		;6d1d
pelota_altura:		; Cuanto sube, segun la parte del bate
	ld (ix+011h),a		;6d1f   ; +0x11 cuenta
	ld a,(0cc1ah)		;6d22   ; 0xCC1A bateador: bit 0 zurdo, bit 1 los dos lados, bit 2 uniforme
	and 001h		;6d25
	ld a,(0cc21h)		;6d27   ; 0xCC21 golpe: parte del bate
	jr nz,pelota_altura2		;6d2a   ; pelota_altura2: Seno y coseno de esa subida
	ld b,a			;6d2c
	ld a,020h		;6d2d
	sub b			;6d2f
pelota_altura2:		; Seno y coseno de esa subida
	add a,a			;6d30   ; x2
	add a,a			;6d31   ; x4
	ld c,a			;6d32
	ld b,000h		;6d33
	ld hl,079f1h		;6d35
	add hl,bc			;6d38
	ld e,(hl)			;6d39
	inc hl			;6d3a   ; el seno
	ld d,(hl)			;6d3b
	inc hl			;6d3c
	push hl			;6d3d
	ld h,d			;6d3e
	ld iy,00000h		;6d3f
	xor a			;6d43
	ld c,(ix+011h)		;6d44   ; +0x11 cuenta
	ld b,008h		;6d47
pelota_mult2:		; Por la fuerza
	add iy,iy		;6d49
	adc a,a			;6d4b
	sla c		;6d4c   ; x2
	jr nc,pelota_mult3		;6d4e   ; pelota_mult3: El bit siguiente
	add iy,de		;6d50
	adc a,h			;6d52
pelota_mult3:		; El bit siguiente
	djnz pelota_mult2		;6d53   ; pelota_mult2: Por la fuerza
	push iy		;6d55
	pop hl			;6d57
	ld (ix+016h),h		;6d58   ; la velocidad hacia arriba, y otra igual para los botes
	ld (ix+017h),a		;6d5b   ; +0x17 velocidad del bote
	add hl,hl			;6d5e   ; x2
	adc a,a			;6d5f
	ld (ix+00eh),h		;6d60   ; +0x0E velocidad hacia arriba, fraccion
	ld (ix+00fh),a		;6d63   ; +0x0F velocidad hacia arriba
	pop hl			;6d66
	ld e,(hl)			;6d67
	inc hl			;6d68
	ld d,(hl)			;6d69   ; el coseno: lo que va por el suelo
	ld hl,00000h		;6d6a
	ld a,(ix+011h)		;6d6d   ; +0x11 cuenta
	ld b,008h		;6d70
pelota_mult4:		; Por la fuerza
	add hl,hl			;6d72   ; x2
	add a,a			;6d73   ; x2
	jr nc,pelota_mult5		;6d74   ; pelota_mult5: El bit siguiente
	add hl,de			;6d76   ; a la ficha siguiente
pelota_mult5:		; El bit siguiente
	djnz pelota_mult4		;6d77   ; pelota_mult4: Por la fuerza
	ld (ix+011h),h		;6d79   ; +0x11 cuenta
	ld hl,(0cc20h)		;6d7c   ; lo pronto que ha dado: 32 rumbos por momento
	ld h,000h		;6d7f
	add hl,hl			;6d81   ; x2
	add hl,hl			;6d82   ; x4
	add hl,hl			;6d83   ; x8
	add hl,hl			;6d84   ; x16
	add hl,hl			;6d85   ; x2
	call azar		;6d86   ; y una pizca de azar
	and 00fh		;6d89
	ld b,a			;6d8b
	ld a,(0cc21h)		;6d8c   ; 0xCC21 golpe: parte del bate
	sub 008h		;6d8f
	add a,b			;6d91
	and 07fh		;6d92
	ld c,a			;6d94
	ld b,000h		;6d95
	add hl,bc			;6d97
	ld bc,07751h		;6d98
	add hl,bc			;6d9b
	ld l,(hl)			;6d9c
	ld h,000h		;6d9d
	add hl,hl			;6d9f   ; x2
	add hl,hl			;6da0   ; x2
	ld bc,07871h		;6da1   ; el angulo
	add hl,bc			;6da4
	ld e,(hl)			;6da5
	inc hl			;6da6
	ld d,(hl)			;6da7
	inc hl			;6da8
	push hl			;6da9
	ld h,d			;6daa
	ld iy,00000h		;6dab
	xor a			;6daf
	ld c,(ix+011h)		;6db0   ; +0x11 cuenta
	ld b,007h		;6db3
pelota_mult6:		; Por el coseno
	add iy,iy		;6db5
	adc a,a			;6db7
	sla c		;6db8   ; x2
	jr nc,pelota_mult7		;6dba   ; pelota_mult7: El bit siguiente
	add iy,de		;6dbc
	adc a,h			;6dbe
pelota_mult7:		; El bit siguiente
	djnz pelota_mult6		;6dbf   ; pelota_mult6: Por el coseno
	push iy		;6dc1
	pop hl			;6dc3
	ld (ix+00ah),h		;6dc4   ; la velocidad en Y
	ld (ix+00bh),a		;6dc7   ; +0x0B velocidad en Y
	pop hl			;6dca
	ld e,(hl)			;6dcb
	inc hl			;6dcc
	ld d,(hl)			;6dcd
	ld h,d			;6dce
	ld iy,00000h		;6dcf
	call azar		;6dd3   ; gasta un numero al azar
	xor a			;6dd6
	ld c,(ix+011h)		;6dd7   ; +0x11 cuenta
	ld b,008h		;6dda
pelota_mult8:		; Por el seno
	add iy,iy		;6ddc
	adc a,a			;6dde
	sla c		;6ddf   ; x2
	jr nc,pelota_mult9		;6de1   ; pelota_mult9: El bit siguiente
	add iy,de		;6de3
	adc a,h			;6de5
pelota_mult9:		; El bit siguiente
	djnz pelota_mult8		;6de6   ; pelota_mult8: Por el seno
	push iy		;6de8
	pop hl			;6dea
	ld (ix+00ch),h		;6deb   ; la velocidad en X
	ld (ix+00dh),a		;6dee   ; +0x0D velocidad en X
	ld a,d			;6df1
	sra d		;6df2   ; entre ocho: el efecto que la va torciendo
	rr e		;6df4
	sra d		;6df6
	rr e		;6df8
	sra d		;6dfa
	rr e		;6dfc
	ld (ix+014h),e		;6dfe   ; +0x14 efecto en X, fraccion
	ld (ix+015h),d		;6e01   ; +0x15 efecto en X
	or a			;6e04
	jp p,pelota_efecto		;6e05   ; pelota_efecto: Y en Y, siempre positivo
	xor a			;6e08
	sub e			;6e09
	ld e,a			;6e0a
	ld a,000h		;6e0b
	sbc a,d			;6e0d
	ld d,a			;6e0e
pelota_efecto:		; Y en Y, siempre positivo
	ld (ix+012h),e		;6e0f   ; +0x12 efecto en Y, fraccion
	ld (ix+013h),d		;6e12   ; +0x13 efecto en Y
	ld (ix+010h),004h		;6e15   ; +0x10 cuadros hasta frenar
	ld (ix+011h),000h		;6e19   ; +0x11 cuenta
	ret			;6e1d
pelota_vuela:		; Tamano segun la altura, efecto, gravedad y choques
	ld a,(ix+009h)		;6e1e   ; +0x09 altura
	sub 00ch		;6e21
	jr nc,pelota_tamano		;6e23   ; pelota_tamano: De 16 en 16
	xor a			;6e25
pelota_tamano:		; De 16 en 16
	cp 030h		;6e26
	jr nc,pelota_tamano2		;6e28   ; pelota_tamano2: Muy alta
	and 030h		;6e2a
	rrca			;6e2c
	rrca			;6e2d
	rrca			;6e2e
	jr pelota_tamano3		;6e2f   ; pelota_tamano3: Su sprite
pelota_tamano2:		; Muy alta: parpadea entre dos
	inc (ix+011h)		;6e31   ; +0x11 cuenta
	ld a,(ix+011h)		;6e34   ; +0x11 cuenta
	and 004h		;6e37
	rrca			;6e39
	add a,006h		;6e3a
pelota_tamano3:		; Su sprite
	ld c,a			;6e3c
	ld b,000h		;6e3d
	ld hl,07139h		;6e3f
	add hl,bc			;6e42
	ld a,(hl)			;6e43
	ld (ix+002h),a		;6e44   ; +0x02 lista de sprites (bajo)
	inc hl			;6e47
	ld a,(hl)			;6e48
	ld (ix+003h),a		;6e49   ; +0x03 lista de sprites (alto)
	ld a,(ix+01eh)		;6e4c   ; el efecto en Y
	add a,(ix+012h)		;6e4f   ; +0x12 efecto en Y, fraccion
	ld (ix+01eh),a		;6e52   ; +0x1E velocidad en Y, mas fraccion
	ld a,(ix+00ah)		;6e55   ; +0x0A velocidad en Y, fraccion
	adc a,(ix+013h)		;6e58   ; +0x13 efecto en Y
	ld (ix+00ah),a		;6e5b   ; +0x0A velocidad en Y, fraccion
	ld a,(ix+00bh)		;6e5e   ; +0x0B velocidad en Y
	adc a,(ix+013h)		;6e61   ; +0x13 efecto en Y
	ld (ix+00bh),a		;6e64   ; +0x0B velocidad en Y
	ld a,(ix+01fh)		;6e67   ; y en X
	add a,(ix+014h)		;6e6a   ; +0x14 efecto en X, fraccion
	ld (ix+01fh),a		;6e6d   ; +0x1F velocidad en X, mas fraccion
	ld a,(ix+00ch)		;6e70   ; +0x0C velocidad en X, fraccion
	adc a,(ix+015h)		;6e73   ; +0x15 efecto en X
	ld (ix+00ch),a		;6e76   ; +0x0C velocidad en X, fraccion
	ld a,(ix+00dh)		;6e79   ; +0x0D velocidad en X
	adc a,(ix+015h)		;6e7c   ; +0x15 efecto en X
	ld (ix+00dh),a		;6e7f   ; +0x0D velocidad en X
	ld a,(ix+011h)		;6e82   ; +0x11 cuenta
	ld a,(ix+00eh)		;6e85   ; +0x0E velocidad hacia arriba, fraccion
	sub 002h		;6e88   ; la gravedad
	ld (ix+00eh),a		;6e8a   ; +0x0E velocidad hacia arriba, fraccion
	jr nc,pelota_mueve		;6e8d   ; pelota_mueve: Avanza
	dec (ix+00fh)		;6e8f   ; +0x0F velocidad hacia arriba
pelota_mueve:		; Avanza
	ld a,(ix+004h)		;6e92   ; por si choca
	ld (ix+018h),a		;6e95   ; +0x18 Y de antes, fraccion
	ld a,(ix+005h)		;6e98   ; +0x05 Y
	ld (ix+019h),a		;6e9b   ; +0x19 Y de antes
	ld a,(ix+006h)		;6e9e   ; +0x06 X, fraccion
	ld (ix+01ah),a		;6ea1   ; +0x1A X de antes, fraccion
	ld a,(ix+007h)		;6ea4   ; +0x07 X
	ld (ix+01bh),a		;6ea7   ; +0x1B X de antes
	call mueve		;6eaa   ; mueve: Suma a Y, X y altura sus velocidades
	call buena_o_falta		;6ead   ; buena_o_falta: Marca la bola de buena
	ld a,(ix+005h)		;6eb0   ; +0x05 Y
	cp 0b0h		;6eb3   ; fuera por abajo
	jp nc,pelota_acaba		;6eb5   ; pelota_acaba: Se acabo
	ld a,(ix+007h)		;6eb8   ; +0x07 X
	cp 0c0h		;6ebb   ; o por la derecha
	jp nc,pelota_acaba		;6ebd   ; pelota_acaba: Se acabo
	ld a,(ix+009h)		;6ec0   ; +0x09 altura
	cp 0f8h		;6ec3   ; no baja de cero
	jr c,pelota_suelo		;6ec5   ; pelota_suelo: ¿Que hay debajo?
	ld (ix+008h),000h		;6ec7   ; +0x08 altura, fraccion
	ld (ix+009h),000h		;6ecb   ; +0x09 altura
pelota_suelo:		; ¿Que hay debajo?
	call valla		;6ecf   ; valla: A = altura de lo que hay bajo el actor IX
	ld b,a			;6ed2
	or a			;6ed3
	jp nz,pelota_valla		;6ed4   ; valla o grada
	ld a,(ix+008h)		;6ed7   ; +0x08 altura, fraccion
	or (ix+009h)		;6eda   ; +0x09 altura
	jp nz,pelota_silbido		;6edd   ; pelota_silbido: La altura, para el silbido de la bola
	set 3,(ix+000h)		;6ee0   ; ha tocado el suelo
	dec (ix+010h)		;6ee4   ; +0x10 cuadros hasta frenar
	jr nz,pelota_bota		;6ee7   ; pelota_bota: La mitad de alta que la vez anterior
	ld (ix+010h),002h		;6ee9   ; aun no toca frenar
pelota_bota:		; La mitad de alta que la vez anterior
	ld l,(ix+016h)		;6eed   ; +0x16 velocidad del bote, fraccion
	ld h,(ix+017h)		;6ef0   ; +0x17 velocidad del bote
	sra h		;6ef3
	rr l		;6ef5
	ld (ix+016h),l		;6ef7   ; +0x16 velocidad del bote, fraccion
	ld (ix+017h),h		;6efa   ; +0x17 velocidad del bote
	ld (ix+00eh),l		;6efd   ; +0x0E velocidad hacia arriba, fraccion
	ld (ix+00fh),h		;6f00   ; +0x0F velocidad hacia arriba
	ld a,l			;6f03   ; ¿HL = 0?
	or h			;6f04
	jr z,pelota_frena		;6f05   ; pelota_frena: Rueda y se frena en Y
	ld a,l			;6f07
	cp 010h		;6f08   ; ya casi no bota
	jr c,pelota_frena		;6f0a   ; pelota_frena: Rueda y se frena en Y
	ld iy,07d20h		;6f0c   ; 0x7D20 sombra de la golpeada: marcas
	set 2,(iy+000h)		;6f10   ; +0x00 marcas
	ld a,0ffh		;6f14
	ld (0d800h),a		;6f16   ; 0xD800 altura de la bola, para el sonido; 0xFF, sin bola
	ld a,026h		;6f19   ; sonido 0x26: el bote
	call suena		;6f1b   ; suena: A = sonido
pelota_frena:		; Rueda y se frena en Y
	xor a			;6f1e
	sub (ix+00ah)		;6f1f   ; +0x0A velocidad en Y, fraccion
	ld l,a			;6f22
	ld a,000h		;6f23
	sbc a,(ix+00bh)		;6f25   ; +0x0B velocidad en Y
	ld h,a			;6f28
	ld d,000h		;6f29
	jp p,pelota_frena1		;6f2b   ; pelota_frena1: Entre 64
	dec d			;6f2e
pelota_frena1:		; Entre 64
	ld a,(ix+01eh)		;6f2f   ; +0x1E velocidad en Y, mas fraccion
	add a,a			;6f32   ; x2
	adc hl,hl		;6f33
	rl d		;6f35
	add a,a			;6f37   ; x2
	adc hl,hl		;6f38
	rl d		;6f3a
	ld a,(ix+01eh)		;6f3c   ; +0x1E velocidad en Y, mas fraccion
	add a,l			;6f3f
	ld (ix+01eh),a		;6f40   ; +0x1E velocidad en Y, mas fraccion
	ld a,(ix+00ah)		;6f43   ; +0x0A velocidad en Y, fraccion
	adc a,h			;6f46
	ld (ix+00ah),a		;6f47   ; +0x0A velocidad en Y, fraccion
	ld a,(ix+00bh)		;6f4a   ; +0x0B velocidad en Y
	adc a,d			;6f4d
	ld (ix+00bh),a		;6f4e   ; +0x0B velocidad en Y
	bit 1,(ix+010h)		;6f51   ; +0x10 cuadros hasta frenar
	jr z,pelota_frena2		;6f55   ; pelota_frena2: Y en X
	sra (ix+013h)		;6f57   ; +0x13 efecto en Y
	rr (ix+012h)		;6f5b   ; +0x12 efecto en Y, fraccion
pelota_frena2:		; Y en X
	xor a			;6f5f
	sub (ix+00ch)		;6f60   ; +0x0C velocidad en X, fraccion
	ld l,a			;6f63
	ld a,000h		;6f64
	sbc a,(ix+00dh)		;6f66   ; +0x0D velocidad en X
	ld h,a			;6f69
	ld d,000h		;6f6a
	jp p,pelota_frena3		;6f6c   ; pelota_frena3: Entre 64
	dec d			;6f6f
pelota_frena3:		; Entre 64
	ld a,(ix+01eh)		;6f70   ; +0x1E velocidad en Y, mas fraccion
	add a,a			;6f73   ; x2
	adc hl,hl		;6f74
	rl d		;6f76
	add a,a			;6f78   ; x2
	adc hl,hl		;6f79
	rl d		;6f7b
	ld a,(ix+01fh)		;6f7d   ; +0x1F velocidad en X, mas fraccion
	add a,l			;6f80
	ld (ix+01fh),a		;6f81   ; +0x1F velocidad en X, mas fraccion
	ld a,(ix+00ch)		;6f84   ; +0x0C velocidad en X, fraccion
	adc a,h			;6f87
	ld (ix+00ch),a		;6f88   ; +0x0C velocidad en X, fraccion
	ld a,(ix+00dh)		;6f8b   ; +0x0D velocidad en X
	adc a,d			;6f8e
	ld (ix+00dh),a		;6f8f   ; +0x0D velocidad en X
	bit 1,(ix+010h)		;6f92   ; +0x10 cuadros hasta frenar
	jr z,pelota_parada		;6f96   ; pelota_parada: ¿Ya no se mueve?
	sra (ix+015h)		;6f98   ; +0x15 efecto en X
	rr (ix+014h)		;6f9c   ; +0x14 efecto en X, fraccion
pelota_parada:		; ¿Ya no se mueve?
	ld a,(ix+00ah)		;6fa0   ; +0x0A velocidad en Y, fraccion
	or (ix+00bh)		;6fa3   ; +0x0B velocidad en Y
	or (ix+00ch)		;6fa6   ; +0x0C velocidad en X, fraccion
	or (ix+00dh)		;6fa9   ; +0x0D velocidad en X
	or (ix+00eh)		;6fac   ; +0x0E velocidad hacia arriba, fraccion
	or (ix+00fh)		;6faf   ; +0x0F velocidad hacia arriba
	jp z,pelota_acaba		;6fb2   ; pelota_acaba: Se acabo
	jr pelota_silbido		;6fb5   ; pelota_silbido: La altura, para el silbido de la bola
pelota_valla:		; Ha llegado a la valla
	bit 5,(ix+000h)		;6fb7   ; ¿ha llegado a la valla?
	jr z,pelota_choca		;6fbb   ; pelota_choca: Por debajo del borde
	ld a,(ix+005h)		;6fbd   ; +0x05 Y
	cp 050h		;6fc0   ; mas cerca que esto es falta
	jr nc,pelota_grada		;6fc2   ; pelota_grada: A los lados
	ld a,(ix+007h)		;6fc4   ; +0x07 X
	cp 01ah		;6fc7
	jr c,pelota_grada		;6fc9   ; pelota_grada: A los lados
	cp 0a6h		;6fcb
	jr nc,pelota_grada		;6fcd   ; pelota_grada: A los lados
	set 2,(ix+000h)		;6fcf   ; jonron
	jr pelota_dentro		;6fd3   ; pelota_dentro: Ha caido en la grada
pelota_grada:		; A los lados: falta
	set 4,(ix+000h)		;6fd5   ; es falta
pelota_dentro:		; Ha caido en la grada
	ld a,(ix+009h)		;6fd9   ; +0x09 altura
	cp b			;6fdc
	jp c,pelota_acaba		;6fdd   ; pelota_acaba: Se acabo
pelota_silbido:		; La altura, para el silbido de la bola
	ld a,(ix+009h)		;6fe0   ; +0x09 altura
	srl a		;6fe3
	jr nz,pelota_silbido2		;6fe5   ; pelota_silbido2: Se la pasa al motor de sonido
	dec a			;6fe7
pelota_silbido2:		; Se la pasa al motor de sonido
	ld (0d800h),a		;6fe8   ; 0xD800 altura de la bola, para el sonido; 0xFF, sin bola
	ret			;6feb
pelota_choca:		; Por debajo del borde: rebota
	set 5,(ix+000h)		;6fec   ; ha llegado a la valla
	ld a,(ix+009h)		;6ff0   ; +0x09 altura
	cp b			;6ff3
	jr nc,pelota_silbido		;6ff4   ; pelota_silbido: La altura, para el silbido de la bola
	ld a,(ix+018h)		;6ff6   ; vuelve a donde estaba
	ld (ix+004h),a		;6ff9   ; +0x04 Y, fraccion
	ld a,(ix+019h)		;6ffc   ; +0x19 Y de antes
	ld (ix+005h),a		;6fff   ; +0x05 Y
	ld a,(ix+01ah)		;7002   ; +0x1A X de antes, fraccion
	ld (ix+006h),a		;7005   ; +0x06 X, fraccion
	ld a,(ix+01bh)		;7008   ; +0x1B X de antes
	ld (ix+007h),a		;700b   ; +0x07 X
	xor a			;700e   ; y la velocidad al reves, entre ocho o dieciseis
	sub (ix+01eh)		;700f   ; +0x1E velocidad en Y, mas fraccion
	ld l,a			;7012
	ld a,000h		;7013
	sbc a,(ix+00ah)		;7015   ; +0x0A velocidad en Y, fraccion
	ld h,a			;7018
	ld a,000h		;7019
	sbc a,(ix+00bh)		;701b   ; +0x0B velocidad en Y
	sra a		;701e
	rr h		;7020
	rr l		;7022
	sra a		;7024
	rr h		;7026
	rr l		;7028
	sra a		;702a
	rr h		;702c
	rr l		;702e
	sra a		;7030
	rr h		;7032
	rr l		;7034
	ld (ix+01eh),l		;7036   ; +0x1E velocidad en Y, mas fraccion
	ld (ix+00ah),h		;7039   ; +0x0A velocidad en Y, fraccion
	ld (ix+00bh),a		;703c   ; +0x0B velocidad en Y
	xor a			;703f
	sub (ix+01fh)		;7040   ; +0x1F velocidad en X, mas fraccion
	ld l,a			;7043
	ld a,000h		;7044
	sbc a,(ix+00ch)		;7046   ; +0x0C velocidad en X, fraccion
	ld h,a			;7049
	ld a,000h		;704a
	sbc a,(ix+00dh)		;704c   ; +0x0D velocidad en X
	sra a		;704f
	rr h		;7051
	rr l		;7053
	sra a		;7055
	rr h		;7057
	rr l		;7059
	sra a		;705b
	rr h		;705d
	rr l		;705f
	ld (ix+01fh),l		;7061   ; +0x1F velocidad en X, mas fraccion
	ld (ix+00ch),h		;7064   ; +0x0C velocidad en X, fraccion
	ld (ix+00dh),a		;7067   ; +0x0D velocidad en X
	sra (ix+00fh)		;706a   ; +0x0F velocidad hacia arriba
	rr (ix+00eh)		;706e   ; +0x0E velocidad hacia arriba, fraccion
	sra (ix+017h)		;7072   ; +0x17 velocidad del bote
	rr (ix+016h)		;7076   ; +0x16 velocidad del bote, fraccion
	ld (ix+012h),000h		;707a   ; +0x12 efecto en Y, fraccion
	ld (ix+013h),000h		;707e   ; +0x13 efecto en Y
	ld (ix+014h),000h		;7082   ; +0x14 efecto en X, fraccion
	ld (ix+015h),000h		;7086   ; +0x15 efecto en X
	ld iy,07d20h		;708a   ; 0x7D20 sombra de la golpeada: marcas
	set 2,(iy+000h)		;708e   ; +0x00 marcas
	ld a,0ffh		;7092
	ld (0d800h),a		;7094   ; 0xD800 altura de la bola, para el sonido; 0xFF, sin bola
	ld a,02ah		;7097   ; sonido 0x2A: contra la valla
	call suena		;7099   ; suena: A = sonido
	ret			;709c
pelota_acaba:		; Se acabo: eliminado, falta o jonron
	ld a,0ffh		;709d   ; sin silbido
	ld (0d800h),a		;709f   ; 0xD800 altura de la bola, para el sonido; 0xFF, sin bola
	ld a,(0cc00h)		;70a2   ; 0xCC00 marcas: bit 7, ha dado a la bola; bit 6, se acabo la jugada
	and 07fh		;70a5
	or 040h		;70a7
	ld (0cc00h),a		;70a9   ; 0xCC00 marcas: bit 7, ha dado a la bola; bit 6, se acabo la jugada
	bit 2,(ix+000h)		;70ac   ; ¿es jonron?
	jr nz,pelota_jonron		;70b0   ; pelota_jonron: Jonron
	bit 4,(ix+000h)		;70b2   ; ¿es falta?
	ret z			;70b6
	ld a,001h		;70b7   ; la falta
	ld (0cc04h),a		;70b9   ; 0xCC04 como acaba el golpe: 0 eliminado, 1 falta, 2 jonron
	ret			;70bc
pelota_jonron:		; Jonron
	ld a,002h		;70bd
	ld (0cc04h),a		;70bf   ; 0xCC04 como acaba el golpe: 0 eliminado, 1 falta, 2 jonron
	ld (ix+000h),000h		;70c2   ; +0x00 marcas
	ret			;70c6

; ----------------------------------------------------------------------
; ===== LA CAMARA SIGUE A LA BOLA =====
; ----------------------------------------------------------------------
sigue_bola:		; Deja la bola entre las lineas 0x18 y 0x25 de la vista
	ld l,(ix+004h)		;70c7   ; +0x04 Y, fraccion
	ld h,(ix+005h)		;70ca   ; +0x05 Y
	ld bc,(0cd20h)		;70cd   ; 0xCD20 camara: Y, fraccion
	or a			;70d1   ; sin acarreo
	sbc hl,bc		;70d2
	ld a,h			;70d4
	cp 018h		;70d5
	jr nc,sigue_bola2		;70d7   ; sigue_bola2: Por abajo
	ld bc,01800h		;70d9
	or a			;70dc   ; sin acarreo
	sbc hl,bc		;70dd
	jr sigue_bola4		;70df   ; sigue_bola4: Con V9958, tambien de lado
sigue_bola2:		; Por abajo
	cp 025h		;70e1
	jr c,sigue_bola3		;70e3   ; sigue_bola3: Dentro
	ld bc,02500h		;70e5
	or a			;70e8   ; sin acarreo
	sbc hl,bc		;70e9
	jr sigue_bola4		;70eb   ; sigue_bola4: Con V9958, tambien de lado
sigue_bola3:		; Dentro: quieta
	ld hl,00000h		;70ed
sigue_bola4:		; Con V9958, tambien de lado
	ld (0cd28h),hl		;70f0   ; 0xCD28 camara: velocidad en Y
	ld a,(0cc06h)		;70f3   ; 0xCC06 0xFF: hay V9958
	or a			;70f6
	jr z,sigue_msx2		;70f7   ; sigue_msx2: Sin V9958
	ld l,(ix+006h)		;70f9   ; +0x06 X, fraccion
	ld h,(ix+007h)		;70fc   ; +0x07 X
	ld bc,(0cd22h)		;70ff   ; 0xCD22 camara: X, fraccion
	or a			;7103   ; sin acarreo
	sbc hl,bc		;7104
	ld a,h			;7106
	cp 010h		;7107
	jr nc,sigue_bola5		;7109   ; sigue_bola5: Por la derecha
	ld bc,01000h		;710b
	or a			;710e   ; sin acarreo
	sbc hl,bc		;710f
	jr sigue_bola7		;7111   ; sigue_bola7: La velocidad de lado
sigue_bola5:		; Por la derecha
	cp 030h		;7113
	jr c,sigue_bola6		;7115   ; sigue_bola6: Dentro
	ld bc,03000h		;7117
	or a			;711a   ; sin acarreo
	sbc hl,bc		;711b
	jr sigue_bola7		;711d   ; sigue_bola7: La velocidad de lado
sigue_bola6:		; Dentro: quieta
	ld hl,00000h		;711f
sigue_bola7:		; La velocidad de lado
	ld (0cd2ah),hl		;7122   ; 0xCD2A camara: velocidad en X
	ret			;7125
sigue_msx2:		; Sin V9958: una de las tres pantallas
	xor a			;7126
	ld (0cd22h),a		;7127   ; 0xCD22 camara: X, fraccion
	ld a,(ix+007h)		;712a   ; +0x07 X
	and 0c0h		;712d
	cp 0c0h		;712f
	jr nz,sigue_msx22		;7131   ; sigue_msx22: La que toca
	ld a,080h		;7133
sigue_msx22:		; La que toca
	ld (0cd23h),a		;7135   ; 0xCD23 camara: X
	ret			;7138

; ----------------------------------------------------------------------
; DATOS fig_pelota_t: La figura de cada altura
;   0x7139..0x7143  (10 bytes)
DATA_fig_pelota_t:
	defw 07143h,07148h,0714dh,07152h,07157h	; 7139

; ----------------------------------------------------------------------
; DATOS fig_pelota: Cinco tamanos, un sprite cada uno
;   0x7143..0x715c  (25 bytes)
DATA_fig_pelota:
	defb 001h,0f8h,0f8h,060h,002h	; 7143
	defb 001h,0f8h,0f8h,064h,002h	; 7148
	defb 001h,0f8h,0f8h,068h,002h	; 714d
	defb 001h,0f8h,0f8h,06ch,002h	; 7152
	defb 001h,0f8h,0f8h,070h,002h	; 7157

; ======================================================================
; CODIGO 0x715c..0x71e1  (133 bytes)
; ======================================================================


pelota_sombra:		; Ficha 1: su sombra
	call pelota_sombra_ini		;715c   ; pelota_sombra_ini: Se ve
	jp pelota_sombra2		;715f   ; pelota_sombra2: Si se ve la bola
pelota_sombra_ini:		; Se ve
	bit 1,(ix+000h)		;7162   ; ¿preparada?
	ret nz			;7166
	set 1,(ix+000h)		;7167   ; preparada
	set 0,(ix+000h)		;716b   ; se ve
	ld hl,071e1h		;716f
	ld (ix+002h),l		;7172   ; +0x02 lista de sprites (bajo)
	ld (ix+003h),h		;7175   ; +0x03 lista de sprites (alto)
	ret			;7178
pelota_sombra2:		; Si se ve la bola
	ld iy,07d00h		;7179   ; 0x7D00 bateador o bola golpeada: marcas
	bit 0,(iy+000h)		;717d   ; +0x00 marcas
	jr nz,pelota_sombra3		;7181   ; pelota_sombra3: Acaba de botar o chocar
	ld (ix+000h),000h		;7183   ; +0x00 marcas
	ret			;7187
pelota_sombra3:		; Acaba de botar o chocar
	bit 2,(ix+000h)		;7188   ; ¿acaba de botar?
	jr z,pelota_sombra4		;718c   ; pelota_sombra4: El polvo se acaba
	res 2,(ix+000h)		;718e   ; ya no: acaba de botar
	set 3,(ix+000h)		;7192   ; polvo
	ld hl,071e6h		;7196
	ld (ix+002h),l		;7199   ; +0x02 lista de sprites (bajo)
	ld (ix+003h),h		;719c   ; +0x03 lista de sprites (alto)
	ld a,(iy+009h)		;719f   ; +0x09 altura
	ld (ix+009h),a		;71a2   ; +0x09 altura
	ld (ix+011h),018h		;71a5   ; 24 cuadros de polvo
	jr pelota_sombra6		;71a9   ; pelota_sombra6: Donde la bola
pelota_sombra4:		; El polvo se acaba
	bit 3,(ix+000h)		;71ab   ; ¿polvo?
	jr z,pelota_sombra5		;71af   ; pelota_sombra5: A la altura de lo que haya debajo
	dec (ix+011h)		;71b1   ; +0x11 cuenta
	ret nz			;71b4
	res 3,(ix+000h)		;71b5   ; ya no: polvo
	ld hl,071e1h		;71b9
	ld (ix+002h),l		;71bc   ; +0x02 lista de sprites (bajo)
	ld (ix+003h),h		;71bf   ; +0x03 lista de sprites (alto)
pelota_sombra5:		; A la altura de lo que haya debajo
	call valla		;71c2   ; valla: A = altura de lo que hay bajo el actor IX
	ld (ix+009h),a		;71c5   ; +0x09 altura
pelota_sombra6:		; Donde la bola
	ld l,(iy+004h)		;71c8   ; +0x04 Y, fraccion
	ld h,(iy+005h)		;71cb   ; +0x05 Y
	ld (ix+004h),l		;71ce   ; +0x04 Y, fraccion
	ld (ix+005h),h		;71d1   ; +0x05 Y
	ld l,(iy+006h)		;71d4   ; +0x06 X, fraccion
	ld h,(iy+007h)		;71d7   ; +0x07 X
	ld (ix+006h),l		;71da   ; +0x06 X, fraccion
	ld (ix+007h),h		;71dd   ; +0x07 X
	ret			;71e0

; ----------------------------------------------------------------------
; DATOS fig_sombra2: Un sprite
;   0x71e1..0x71e6  (5 bytes)
DATA_fig_sombra2:
	defb 001h,0f8h,0f8h,060h,007h	; 71e1

; ----------------------------------------------------------------------
; DATOS fig_bote2: Un sprite
;   0x71e6..0x71eb  (5 bytes)
DATA_fig_bote2:
	defb 001h,0f8h,0f8h,074h,005h	; 71e6

; ======================================================================
; CODIGO 0x71eb..0x71f1  (6 bytes)
; ======================================================================


hueco8:		; Un puesto sin actor
	ret			;71eb
hueco9:		; Otro
	ret			;71ec
hueco10:		; Otro
	ret			;71ed
hueco11:		; Otro
	ret			;71ee
hueco12:		; Otro
	ret			;71ef
hueco13:		; Otro
	ret			;71f0

; ----------------------------------------------------------------------
; DATOS bateadores: Los 30 bateadores y dos huecos: nombre (5), equipo, lado,
;   jonrones, 0, 0, media (2) y cuatro ceros
;   0x71f1..0x73f1  (512 bytes)
DATA_bateadores:
	defb 0d9h,020h,020h,020h,020h,000h,000h,010h,000h,000h,0ffh,000h,000h,000h,000h,000h	; 71f1  .    ...........
	defb 0b1h,0d5h,0d0h,020h,020h,005h,000h,022h,000h,000h,042h,001h,000h,000h,000h,000h	; 7201  ...  .."..B.....
	defb 0b3h,0b5h,020h,020h,020h,001h,000h,029h,000h,000h,012h,001h,000h,000h,000h,000h	; 7211  ..   ..)........
	defb 0bah,0cah,0deh,0d4h,020h,002h,001h,018h,000h,000h,01eh,001h,000h,000h,000h,000h	; 7221  .... ...........
	defb 0cah,0dfh,0c1h,0d6h,0dbh,003h,000h,011h,000h,000h,04ch,001h,000h,000h,000h,000h	; 7231  ..........L.....
	defb 0b2h,0b9h,0b2h,0b9h,020h,004h,000h,01fh,000h,000h,0feh,000h,000h,000h,000h,000h	; 7241  .... ...........
	defb 0ceh,0b5h,0dah,0b5h,020h,006h,001h,026h,000h,000h,00ch,001h,000h,000h,000h,000h	; 7251  .... ..&........
	defb 0b5h,0b8h,0d8h,0cbh,0deh,007h,001h,018h,000h,000h,02ch,001h,000h,000h,000h,000h	; 7261  ..........,.....
	defb 0b2h,0b2h,0bdh,0deh,0d7h,008h,001h,013h,000h,000h,030h,001h,000h,000h,000h,000h	; 7271  ..........0.....
	defb 0cfh,0c4h,0dbh,0c2h,0c3h,00bh,000h,013h,000h,000h,007h,001h,000h,000h,000h,000h	; 7281  ................
	defb 0b2h,0bch,0d0h,0b4h,020h,00ah,000h,022h,000h,000h,03dh,001h,000h,000h,000h,000h	; 7291  .... .."..=.....
	defb 0d0h,0bdh,0c0h,0b1h,020h,000h,000h,025h,000h,000h,039h,001h,000h,000h,000h,000h	; 72a1  .... ..%..9.....
	defb 0cch,0deh,0b3h,0cfh,0ddh,00ah,000h,02ah,000h,000h,05eh,001h,000h,000h,000h,000h	; 72b1  .......*..^.....
	defb 0b9h,0deh,0b2h,0cbh,0deh,001h,001h,01fh,000h,000h,0fbh,000h,000h,000h,000h,000h	; 72c1  ................
	defb 0cbh,0ceh,0dfh,0bbh,0dch,004h,000h,01eh,000h,000h,020h,001h,000h,000h,000h,000h	; 72d1  .......... .....
	defb 0b7h,0d6h,0bdh,0b8h,020h,006h,000h,01fh,000h,000h,030h,001h,000h,000h,000h,000h	; 72e1  .... .....0.....
	defb 0b6h,0c2h,0c1h,0d4h,0ddh,005h,001h,030h,000h,000h,047h,001h,000h,000h,000h,000h	; 72f1  .......0..G.....
	defb 0cah,0d8h,020h,020h,020h,000h,000h,022h,000h,000h,033h,001h,000h,000h,000h,000h	; 7301  ..   .."..3.....
	defb 0c0h,0ddh,0bdh,020h,020h,002h,001h,027h,000h,000h,0dah,000h,000h,000h,000h,000h	; 7311  ...  ..'........
	defb 0ceh,0dfh,0ddh,0c1h,020h,003h,000h,023h,000h,000h,043h,001h,000h,000h,000h,000h	; 7321  .... ..#..C.....
	defb 0b8h,0dbh,0cfh,0c3h,020h,000h,001h,025h,000h,000h,06bh,001h,000h,000h,000h,000h	; 7331  .... ..%..k.....
	defb 0b5h,0b6h,0d7h,020h,020h,005h,000h,023h,000h,000h,056h,001h,000h,000h,000h,000h	; 7341  ...  ..#..V.....
	defb 0b5h,0d0h,0b1h,0b2h,020h,001h,000h,034h,000h,000h,06fh,001h,000h,000h,000h,000h	; 7351  .... ..4..o.....
	defb 0bah,0b3h,0bch,0deh,020h,002h,000h,023h,000h,000h,01eh,001h,000h,000h,000h,000h	; 7361  .... ..#........
	defb 0b1h,0b7h,0b6h,0dch,020h,006h,000h,02bh,000h,000h,006h,001h,000h,000h,000h,000h	; 7371  .... ..+........
	defb 0b7h,0ddh,0b8h,0deh,020h,000h,001h,032h,000h,000h,061h,001h,000h,000h,000h,000h	; 7381  .... ..2..a.....
	defb 0cch,0deh,0d7h,0b2h,0b1h,007h,001h,022h,000h,000h,033h,001h,000h,000h,000h,000h	; 7391  ......."..3.....
	defb 0d3h,0ddh,0c0h,020h,020h,009h,001h,02ch,000h,000h,037h,001h,000h,000h,000h,000h	; 73a1  ...  ..,..7.....
	defb 0b1h,0b2h,0c4h,0deh,0d9h,010h,004h,028h,000h,000h,02ch,001h,000h,000h,000h,000h	; 73b1  .......(..,.....
	defb 0c0h,0b6h,0cbh,0dfh,0b2h,011h,000h,03ch,000h,000h,07eh,001h,000h,000h,000h,000h	; 73c1  .......<..~.....
	defb 020h,020h,020h,020h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 73d1       ...........
	defb 020h,020h,020h,020h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 73e1       ...........

; ----------------------------------------------------------------------
; DATOS lanzadores: Los 30 lanzadores y dos huecos: nombre (5), equipo, brazo,
;   km/h, 0, las dos curvas, la caida, efectividad (2) y dos ceros
;   0x73f1..0x75f1  (512 bytes)
DATA_lanzadores:
	defb 0c4h,0b3h,0b1h,0cfh,020h,005h,001h,08ch,000h,006h,00ch,003h,080h,001h,000h,000h	; 73f1  .... ...........
	defb 0d0h,0d4h,0d3h,0d3h,020h,004h,002h,08ch,000h,006h,003h,005h,0c4h,001h,000h,000h	; 7401  .... ...........
	defb 0c6h,0d7h,020h,020h,020h,003h,001h,087h,000h,00ch,007h,008h,0b0h,001h,000h,000h	; 7411  ..   ...........
	defb 0b7h,0c0h,0ceh,0dfh,0c2h,002h,000h,08ah,000h,00ch,00ah,006h,039h,001h,000h,000h	; 7421  ............9...
	defb 0b6h,0c3h,0d9h,020h,020h,000h,002h,08bh,000h,00ch,004h,006h,040h,001h,000h,000h	; 7431  ...  .......@...
	defb 0bah,0ddh,0bch,0deh,0d6h,001h,001h,094h,000h,00ah,002h,005h,058h,001h,000h,000h	; 7441  ............X...
	defb 0d1h,0d7h,0c1h,0d6h,0b3h,00bh,000h,091h,000h,009h,004h,00ch,085h,001h,000h,000h	; 7451  ................
	defb 0ceh,0cbh,0dfh,0c9h,020h,00ah,001h,08ch,000h,00eh,006h,006h,032h,001h,000h,000h	; 7461  .... .......2...
	defb 0d4h,0cfh,0c0h,0b6h,020h,009h,000h,08ch,000h,00ah,007h,007h,0a4h,001h,000h,000h	; 7471  .... ...........
	defb 0c6h,0c1h,0bbh,0deh,0b9h,008h,000h,094h,000h,00ah,002h,004h,0fah,000h,000h,000h	; 7481  ................
	defb 0bfh,0b3h,0bah,0ddh,020h,007h,001h,091h,000h,00ah,00ah,00ah,0c8h,000h,000h,000h	; 7491  .... ...........
	defb 0b6h,0b6h,020h,020h,020h,006h,000h,098h,000h,009h,007h,005h,0f1h,000h,000h,000h	; 74a1  ..   ...........
	defb 0d7h,0b2h,0b5h,0ddh,020h,00ch,000h,0a0h,000h,008h,006h,002h,06eh,000h,000h,000h	; 74b1  .... .......n...
	defb 0c6h,0c1h,0c5h,020h,020h,00bh,002h,08eh,000h,005h,008h,006h,096h,001h,000h,000h	; 74c1  ...  ...........
	defb 0b7h,0b2h,0d4h,0ddh,020h,005h,000h,090h,000h,00ah,006h,00ah,014h,001h,000h,000h	; 74d1  .... ...........
	defb 0bbh,0ddh,0c0h,020h,020h,00ah,002h,087h,000h,008h,00ah,00bh,0e8h,001h,000h,000h	; 74e1  ...  ...........
	defb 0b5h,0cah,0deh,0c6h,0d4h,004h,000h,08ah,000h,008h,004h,003h,01fh,001h,000h,000h	; 74f1  ................
	defb 0c6h,0bch,0b6h,0b6h,020h,009h,001h,087h,000h,00ah,004h,008h,0c4h,001h,000h,000h	; 7501  .... ...........
	defb 0b4h,0ddh,0ceh,0deh,0b3h,003h,000h,08fh,000h,00bh,003h,00eh,0dch,001h,000h,000h	; 7511  ................
	defb 0bdh,0b8h,0deh,0d9h,020h,000h,000h,091h,000h,010h,004h,008h,0e4h,000h,000h,000h	; 7521  .... ...........
	defb 0b5h,0b5h,0c6h,0d6h,020h,002h,001h,08ch,000h,00ah,004h,008h,0aah,000h,000h,000h	; 7531  .... ...........
	defb 0d1h,0b7h,0deh,0c9h,020h,007h,001h,093h,000h,00ah,004h,003h,005h,001h,000h,000h	; 7541  .... ...........
	defb 0b6h,0b8h,0b9h,0deh,0ddh,001h,000h,094h,000h,009h,005h,00ah,0c3h,000h,000h,000h	; 7551  ................
	defb 0b8h,0dbh,0b3h,020h,020h,006h,001h,091h,000h,00eh,004h,005h,07bh,001h,000h,000h	; 7561  ...  .......{...
	defb 0cfh,0b7h,0cah,0cah,020h,000h,000h,094h,000h,007h,002h,002h,0d8h,000h,000h,000h	; 7571  .... ...........
	defb 0bah,0c5h,0c2h,020h,020h,001h,000h,096h,000h,00bh,005h,008h,046h,001h,000h,000h	; 7581  ...  .......F...
	defb 0b8h,0dch,0dch,020h,020h,000h,000h,091h,000h,009h,006h,006h,054h,001h,000h,000h	; 7591  ...  .......T...
	defb 0dch,0c5h,0c5h,0cdh,0deh,006h,000h,094h,000h,009h,002h,00ah,068h,001h,000h,000h	; 75a1  ............h...
	defb 0cbh,0d2h,020h,020h,020h,010h,003h,096h,000h,002h,002h,002h,064h,000h,000h,000h	; 75b1  ..   .......d...
	defb 04bh,04fh,04eh,032h,020h,011h,000h,0beh,000h,000h,000h,000h,064h,000h,000h,000h	; 75c1  KON2 .......d...
	defb 020h,020h,020h,020h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 75d1       ...........
	defb 020h,020h,020h,020h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 75e1       ...........

; ----------------------------------------------------------------------
; DATOS colores_equipos: Dos colores por equipo, para 32
;   0x75f1..0x7671  (128 bytes)
DATA_colores_equipos:
	defb 077h,007h,000h,000h	; 75f1
	defb 007h,005h,007h,000h	; 75f5
	defb 077h,007h,070h,000h	; 75f9
	defb 077h,007h,004h,000h	; 75fd
	defb 046h,000h,007h,000h	; 7601
	defb 033h,003h,000h,000h	; 7605
	defb 077h,007h,007h,003h	; 7609
	defb 073h,004h,003h,000h	; 760d
	defb 064h,007h,070h,000h	; 7611
	defb 077h,007h,000h,003h	; 7615
	defb 063h,006h,040h,000h	; 7619
	defb 063h,006h,003h,000h	; 761d
	defb 041h,002h,000h,000h	; 7621
	defb 077h,007h,076h,000h	; 7625
	defb 000h,000h,000h,000h	; 7629
	defb 000h,000h,000h,000h	; 762d
	defb 077h,007h,030h,000h	; 7631
	defb 000h,000h,070h,000h	; 7635
	defb 045h,005h,070h,006h	; 7639
	defb 000h,006h,000h,000h	; 763d
	defb 000h,000h,000h,000h	; 7641
	defb 000h,000h,000h,000h	; 7645
	defb 000h,000h,000h,000h	; 7649
	defb 000h,000h,000h,000h	; 764d
	defb 000h,000h,000h,000h	; 7651
	defb 000h,000h,000h,000h	; 7655
	defb 000h,000h,000h,000h	; 7659
	defb 000h,000h,000h,000h	; 765d
	defb 000h,000h,000h,000h	; 7661
	defb 000h,000h,000h,000h	; 7665
	defb 000h,000h,000h,000h	; 7669
	defb 000h,000h,000h,000h	; 766d

; ----------------------------------------------------------------------
; DATOS letras_equipo: Las dos letras de cada equipo
;   0x7671..0x76b1  (64 bytes)
DATA_letras_equipo:
	defb 047h,020h	; 7671
	defb 044h,020h	; 7673
	defb 043h,020h	; 7675
	defb 057h,020h	; 7677
	defb 053h,020h	; 7679
	defb 054h,020h	; 767b
	defb 04ch,020h	; 767d
	defb 042h,055h	; 767f
	defb 046h,020h	; 7681
	defb 048h,020h	; 7683
	defb 042h,020h	; 7685
	defb 04fh,020h	; 7687
	defb 04dh,020h	; 7689
	defb 04eh,020h	; 768b
	defb 020h,020h	; 768d
	defb 020h,020h	; 768f
	defb 048h,05ah	; 7691
	defb 04eh,053h	; 7693
	defb 04fh,042h	; 7695
	defb 041h,020h	; 7697
	defb 020h,020h	; 7699
	defb 020h,020h	; 769b
	defb 020h,020h	; 769d
	defb 020h,020h	; 769f
	defb 020h,020h	; 76a1
	defb 020h,020h	; 76a3
	defb 020h,020h	; 76a5
	defb 020h,020h	; 76a7
	defb 020h,020h	; 76a9
	defb 020h,020h	; 76ab
	defb 020h,020h	; 76ad
	defb 020h,020h	; 76af

; ----------------------------------------------------------------------
; DATOS paleta_partido: Los 16 colores del partido
;   0x76b1..0x76d1  (32 bytes)
DATA_paleta_partido:
	defb 000h,004h	; 76b1
	defb 000h,003h	; 76b3
	defb 077h,007h	; 76b5
	defb 003h,000h	; 76b7
	defb 030h,000h	; 76b9
	defb 040h,003h	; 76bb
	defb 057h,007h	; 76bd
	defb 000h,000h	; 76bf
	defb 070h,007h	; 76c1
	defb 000h,007h	; 76c3
	defb 070h,000h	; 76c5
	defb 000h,000h	; 76c7
	defb 000h,000h	; 76c9
	defb 000h,000h	; 76cb
	defb 000h,000h	; 76cd
	defb 063h,005h	; 76cf

; ----------------------------------------------------------------------
; DATOS paleta_titulo: Los del titulo y las listas
;   0x76d1..0x76f1  (32 bytes)
DATA_paleta_titulo:
	defb 003h,000h	; 76d1
	defb 070h,000h	; 76d3
	defb 077h,007h	; 76d5
	defb 010h,004h	; 76d7
	defb 006h,001h	; 76d9
	defb 007h,003h	; 76db
	defb 020h,001h	; 76dd
	defb 000h,000h	; 76df
	defb 050h,000h	; 76e1
	defb 070h,003h	; 76e3
	defb 071h,007h	; 76e5
	defb 006h,004h	; 76e7
	defb 004h,000h	; 76e9
	defb 050h,000h	; 76eb
	defb 070h,000h	; 76ed
	defb 077h,007h	; 76ef

; ----------------------------------------------------------------------
; DATOS paleta_resultado: Los del resultado
;   0x76f1..0x7711  (32 bytes)
DATA_paleta_resultado:
	defb 016h,000h	; 76f1
	defb 037h,006h	; 76f3
	defb 077h,007h	; 76f5
	defb 074h,005h	; 76f7
	defb 062h,003h	; 76f9
	defb 003h,000h	; 76fb
	defb 073h,007h	; 76fd
	defb 000h,000h	; 76ff
	defb 073h,004h	; 7701
	defb 051h,001h	; 7703
	defb 017h,005h	; 7705
	defb 020h,001h	; 7707
	defb 070h,000h	; 7709
	defb 030h,001h	; 770b
	defb 055h,005h	; 770d
	defb 047h,007h	; 770f

; ----------------------------------------------------------------------
; DATOS paleta_estadio: Los de elegir estadio
;   0x7711..0x7731  (32 bytes)
DATA_paleta_estadio:
	defb 003h,000h	; 7711
	defb 070h,000h	; 7713
	defb 077h,007h	; 7715
	defb 010h,004h	; 7717
	defb 004h,000h	; 7719
	defb 007h,007h	; 771b
	defb 000h,000h	; 771d
	defb 000h,000h	; 771f
	defb 040h,001h	; 7721
	defb 070h,007h	; 7723
	defb 012h,001h	; 7725
	defb 016h,004h	; 7727
	defb 044h,004h	; 7729
	defb 055h,003h	; 772b
	defb 073h,005h	; 772d
	defb 044h,003h	; 772f

; ----------------------------------------------------------------------
; DATOS fuerza_bate: Lo que vale cada parte del bate: mas en el centro
;   0x7731..0x7751  (32 bytes)
DATA_fuerza_bate:
	defb 000h,008h,010h,018h,020h,028h,030h,038h,040h,048h,050h,058h,060h,068h,070h,078h	; 7731  .... (08@HPX`hpx
	defb 078h,070h,068h,060h,058h,050h,048h,040h,038h,030h,028h,020h,018h,010h,008h,000h	; 7741  xph`XPH@80( ....

; ----------------------------------------------------------------------
; DATOS rumbos: El angulo del golpe: 32 por cada uno de los nueve momentos
;   0x7751..0x7871  (288 bytes)
DATA_rumbos:
	defb 051h,052h,053h,054h,055h,056h,057h,058h,059h,05ah,05bh,05ch,05dh,05eh,05fh,060h	; 7751  QRSTUVWXYZ[\]^_`
	defb 060h,061h,062h,063h,064h,065h,066h,067h,068h,069h,06ah,06bh,06ch,06dh,06eh,06fh	; 7761  `abcdefghijklmno
	defb 041h,042h,043h,044h,045h,046h,047h,048h,049h,04ah,04bh,04ch,04dh,04eh,04fh,050h	; 7771  ABCDEFGHIJKLMNOP
	defb 050h,051h,052h,053h,054h,055h,056h,057h,058h,059h,05ah,05bh,05ch,05dh,05eh,05fh	; 7781  PQRSTUVWXYZ[\]^_
	defb 039h,03ah,03bh,03ch,03dh,03eh,03fh,040h,041h,042h,043h,044h,045h,046h,047h,048h	; 7791  9:.<=>?@ABCDEFGH
	defb 048h,049h,04ah,04bh,04ch,04dh,04eh,04fh,050h,051h,052h,053h,054h,055h,056h,057h	; 77a1  HIJKLMNOPQRSTUVW
	defb 03dh,03dh,03eh,03eh,03fh,03fh,040h,040h,041h,041h,042h,042h,043h,043h,044h,044h	; 77b1  ==>>??@@AABBCCDD
	defb 044h,044h,045h,045h,046h,046h,047h,047h,048h,048h,049h,049h,04ah,04ah,04bh,04bh	; 77c1  DDEEFFGGHHIIJJKK
	defb 039h,039h,03ah,03ah,03bh,03bh,03ch,03ch,03dh,03dh,03eh,03eh,03fh,03fh,040h,040h	; 77d1  99::..<<==>>??@@
	defb 040h,040h,041h,041h,042h,042h,043h,043h,044h,044h,045h,045h,046h,046h,047h,047h	; 77e1  @@AABBCCDDEEFFGG
	defb 035h,035h,036h,036h,037h,037h,038h,038h,039h,039h,03ah,03ah,03bh,03bh,03ch,03ch	; 77f1  5566778899::..<<
	defb 03ch,03ch,03dh,03dh,03eh,03eh,03fh,03fh,040h,040h,041h,041h,042h,042h,043h,043h	; 7801  <<==>>??@@AABBCC
	defb 029h,02ah,02bh,02ch,02dh,02eh,02fh,030h,031h,032h,033h,034h,035h,035h,036h,038h	; 7811  )*+,-./012345568
	defb 038h,039h,03ah,03bh,03ch,03dh,03eh,03fh,040h,041h,042h,043h,044h,045h,046h,047h	; 7821  89:.<=>?@ABCDEFG
	defb 021h,022h,023h,024h,025h,026h,027h,028h,029h,02ah,02bh,02ch,02dh,02eh,02fh,030h	; 7831  !"#$%&'()*+,-./0
	defb 030h,031h,032h,033h,034h,035h,036h,037h,038h,039h,03ah,03bh,03ch,03dh,03eh,03fh	; 7841  0123456789:.<=>?
	defb 011h,012h,013h,014h,015h,016h,017h,018h,019h,01ah,01bh,01ch,01dh,01eh,01fh,020h	; 7851  ...............
	defb 020h,021h,022h,023h,024h,025h,026h,027h,028h,029h,02ah,02bh,02ch,02dh,02eh,02fh	; 7861   !"#$%&'()*+,-./

; ----------------------------------------------------------------------
; DATOS rumbos_seno: Velocidad en Y y en X de cada angulo: 96 de ellos
;   0x7871..0x79f1  (384 bytes)
DATA_rumbos_seno:
	defb 0ffh,000h,000h,000h	; 7871
	defb 0feh,000h,0f4h,0ffh	; 7875
	defb 0fdh,000h,0e8h,0ffh	; 7879
	defb 0fch,000h,0dbh,0ffh	; 787d
	defb 0fah,000h,0cfh,0ffh	; 7881
	defb 0f7h,000h,0c3h,0ffh	; 7885
	defb 0f3h,000h,0b7h,0ffh	; 7889
	defb 0f0h,000h,0abh,0ffh	; 788d
	defb 0ebh,000h,09fh,0ffh	; 7891
	defb 0e6h,000h,094h,0ffh	; 7895
	defb 0e0h,000h,088h,0ffh	; 7899
	defb 0dah,000h,07dh,0ffh	; 789d
	defb 0d3h,000h,073h,0ffh	; 78a1
	defb 0cch,000h,069h,0ffh	; 78a5
	defb 0c5h,000h,05fh,0ffh	; 78a9
	defb 0bch,000h,055h,0ffh	; 78ad
	defb 0b4h,000h,04ch,0ffh	; 78b1
	defb 0abh,000h,044h,0ffh	; 78b5
	defb 0a1h,000h,03bh,0ffh	; 78b9
	defb 097h,000h,034h,0ffh	; 78bd
	defb 08dh,000h,02dh,0ffh	; 78c1
	defb 083h,000h,026h,0ffh	; 78c5
	defb 078h,000h,020h,0ffh	; 78c9
	defb 06ch,000h,01ah,0ffh	; 78cd
	defb 061h,000h,015h,0ffh	; 78d1
	defb 055h,000h,010h,0ffh	; 78d5
	defb 049h,000h,00dh,0ffh	; 78d9
	defb 03dh,000h,009h,0ffh	; 78dd
	defb 031h,000h,006h,0ffh	; 78e1
	defb 025h,000h,004h,0ffh	; 78e5
	defb 018h,000h,003h,0ffh	; 78e9
	defb 00ch,000h,002h,0ffh	; 78ed
	defb 000h,000h,001h,0ffh	; 78f1
	defb 0f4h,0ffh,002h,0ffh	; 78f5
	defb 0e8h,0ffh,003h,0ffh	; 78f9
	defb 0dbh,0ffh,004h,0ffh	; 78fd
	defb 0cfh,0ffh,006h,0ffh	; 7901
	defb 0c3h,0ffh,009h,0ffh	; 7905
	defb 0b7h,0ffh,00dh,0ffh	; 7909
	defb 0abh,0ffh,010h,0ffh	; 790d
	defb 09fh,0ffh,015h,0ffh	; 7911
	defb 094h,0ffh,01ah,0ffh	; 7915
	defb 088h,0ffh,020h,0ffh	; 7919
	defb 07dh,0ffh,026h,0ffh	; 791d
	defb 073h,0ffh,02dh,0ffh	; 7921
	defb 069h,0ffh,034h,0ffh	; 7925
	defb 05fh,0ffh,03bh,0ffh	; 7929
	defb 055h,0ffh,044h,0ffh	; 792d
	defb 04ch,0ffh,04ch,0ffh	; 7931
	defb 044h,0ffh,055h,0ffh	; 7935
	defb 03bh,0ffh,05fh,0ffh	; 7939
	defb 034h,0ffh,069h,0ffh	; 793d
	defb 02dh,0ffh,073h,0ffh	; 7941
	defb 026h,0ffh,07dh,0ffh	; 7945
	defb 020h,0ffh,088h,0ffh	; 7949
	defb 01ah,0ffh,094h,0ffh	; 794d
	defb 015h,0ffh,09fh,0ffh	; 7951
	defb 010h,0ffh,0abh,0ffh	; 7955
	defb 00dh,0ffh,0b7h,0ffh	; 7959
	defb 009h,0ffh,0c3h,0ffh	; 795d
	defb 006h,0ffh,0cfh,0ffh	; 7961
	defb 004h,0ffh,0dbh,0ffh	; 7965
	defb 003h,0ffh,0e8h,0ffh	; 7969
	defb 002h,0ffh,0f4h,0ffh	; 796d
	defb 001h,0ffh,000h,000h	; 7971
	defb 002h,0ffh,00ch,000h	; 7975
	defb 003h,0ffh,018h,000h	; 7979
	defb 004h,0ffh,025h,000h	; 797d
	defb 006h,0ffh,031h,000h	; 7981
	defb 009h,0ffh,03dh,000h	; 7985
	defb 00dh,0ffh,049h,000h	; 7989
	defb 010h,0ffh,055h,000h	; 798d
	defb 015h,0ffh,061h,000h	; 7991
	defb 01ah,0ffh,06ch,000h	; 7995
	defb 020h,0ffh,078h,000h	; 7999
	defb 026h,0ffh,083h,000h	; 799d
	defb 02dh,0ffh,08dh,000h	; 79a1
	defb 034h,0ffh,097h,000h	; 79a5
	defb 03bh,0ffh,0a1h,000h	; 79a9
	defb 044h,0ffh,0abh,000h	; 79ad
	defb 04ch,0ffh,0b4h,000h	; 79b1
	defb 055h,0ffh,0bch,000h	; 79b5
	defb 05fh,0ffh,0c5h,000h	; 79b9
	defb 069h,0ffh,0cch,000h	; 79bd
	defb 073h,0ffh,0d3h,000h	; 79c1
	defb 07dh,0ffh,0dah,000h	; 79c5
	defb 088h,0ffh,0e0h,000h	; 79c9
	defb 094h,0ffh,0e6h,000h	; 79cd
	defb 09fh,0ffh,0ebh,000h	; 79d1
	defb 0abh,0ffh,0f0h,000h	; 79d5
	defb 0b7h,0ffh,0f3h,000h	; 79d9
	defb 0c3h,0ffh,0f7h,000h	; 79dd
	defb 0cfh,0ffh,0fah,000h	; 79e1
	defb 0dbh,0ffh,0fch,000h	; 79e5
	defb 0e8h,0ffh,0fdh,000h	; 79e9
	defb 0f4h,0ffh,0feh,000h	; 79ed

; ----------------------------------------------------------------------
; DATOS subidas: Velocidad hacia arriba y por el suelo segun la parte del
;   bate: 32
;   0x79f1..0x7a71  (128 bytes)
DATA_subidas:
	defb 000h,000h,0ffh,000h	; 79f1
	defb 00ch,000h,0feh,000h	; 79f5
	defb 018h,000h,0fdh,000h	; 79f9
	defb 025h,000h,0fch,000h	; 79fd
	defb 031h,000h,0fah,000h	; 7a01
	defb 03dh,000h,0f7h,000h	; 7a05
	defb 049h,000h,0f3h,000h	; 7a09
	defb 055h,000h,0f0h,000h	; 7a0d
	defb 061h,000h,0ebh,000h	; 7a11
	defb 06ch,000h,0e6h,000h	; 7a15
	defb 078h,000h,0e0h,000h	; 7a19
	defb 083h,000h,0dah,000h	; 7a1d
	defb 08dh,000h,0d3h,000h	; 7a21
	defb 097h,000h,0cch,000h	; 7a25
	defb 0a1h,000h,0c5h,000h	; 7a29
	defb 0abh,000h,0bch,000h	; 7a2d
	defb 0b4h,000h,0b4h,000h	; 7a31
	defb 0bch,000h,0abh,000h	; 7a35
	defb 0c5h,000h,0a1h,000h	; 7a39
	defb 0cch,000h,097h,000h	; 7a3d
	defb 0d3h,000h,08dh,000h	; 7a41
	defb 0dah,000h,083h,000h	; 7a45
	defb 0e0h,000h,078h,000h	; 7a49
	defb 0e6h,000h,06ch,000h	; 7a4d
	defb 0ebh,000h,061h,000h	; 7a51
	defb 0f0h,000h,055h,000h	; 7a55
	defb 0f3h,000h,049h,000h	; 7a59
	defb 0f7h,000h,03dh,000h	; 7a5d
	defb 0fah,000h,031h,000h	; 7a61
	defb 0fch,000h,025h,000h	; 7a65
	defb 0fdh,000h,018h,000h	; 7a69
	defb 0feh,000h,00ch,000h	; 7a6d

; ----------------------------------------------------------------------
; DATOS relleno: Ceros, hasta el final del sector 45
;   0x7a71..0x7c00  (399 bytes)
DATA_relleno:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7a71  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7a81  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7a91  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7aa1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7ab1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7ac1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7ad1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7ae1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7af1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b01  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b11  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b21  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b31  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b41  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b51  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b61  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b71  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b81  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b91  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7ba1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7bb1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7bc1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7bd1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7be1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7bf1  ...............
