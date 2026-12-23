; ==========================================================================
; Family Stadium Pro Baseball - Homerun Contest - Namcot (1989) - MSX2 - disquete - 01: cargador
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c100


; ======================================================================
; CODIGO 0xc100..0xc13c  (60 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== ENTRADAS =====
; ----------------------------------------------------------------------
c_prepara:		; Todo listo; la usa el arranque
	jp prepara_disco		;c100   ; prepara_disco: Con acarreo, HL es una rutina propia para los errores
c_lee:		; Lee sectores; la usa el programa
	jp lee_sectores		;c103   ; lee_sectores: Lee B sectores desde el HL, a DE
c_escribe:		; Escribe sectores; nadie la usa
	jp escribe_sectores		;c106   ; escribe_sectores: Escribe B sectores desde el DE, con lo que haya en HL
c_lee_ranura:		; Lee sectores a otra ranura; la usa el arranque
	jp lee_ranura		;c109   ; lee_ranura: Lee B sectores desde el HL y los deja en DE de la ranura C, uno a uno
c_escribe_ranura:		; Escribe desde otra ranura; nadie la usa
	jp escribe_ranura		;c10c   ; escribe_ranura: Escribe B sectores desde la direccion HL de la ranura C, uno a uno por
c_elige:		; Elige unidad; nadie la usa
	jp elige_unidad		;c10f   ; elige_unidad: Funcion 0x0E
c_cual:		; Que unidad; nadie la usa
	jp que_unidad		;c112   ; que_unidad: Funcion 0x19
c_reinicia:		; Reinicia; nadie la usa
	jp reinicia_disco_g		;c115   ; reinicia_disco_g: Con los registros guardados
c_cuantas:		; Cuantas unidades; nadie la usa
	jp cuantas_unidades		;c118   ; cuantas_unidades: Funcion 0x18
c_espacio:		; Datos de la unidad; nadie la usa
	jp espacio_g		;c11b   ; espacio_g: Con los registros guardados
c_sin:		; Sin verificar; nadie la usa
	jp comprueba_no		;c11e   ; comprueba_no: Sin verificar
c_con:		; Verificando; nadie la usa
	jp comprueba_si		;c121   ; comprueba_si: Verificar al escribir
c_ranura:		; La ranura de verdad; nadie la usa
	jp ranura_real		;c124   ; ranura_real: La que hay puesta de verdad, con su subranura
c_ventana:		; La ranura apuntada; nadie la usa
	jp ranura_ventana		;c127   ; ranura_ventana: La ranura apuntada para la ventana de A
c_copia_a:		; Copia a una ranura; nadie la usa
	jp copia_a		;c12a   ; copia_a: Copia BC bytes a la ranura A
c_copia_de:		; Copia desde una ranura; nadie la usa
	jp copia_de		;c12d   ; copia_de: Copia BC bytes desde la ranura A
c_suelta:		; Espera a que no quede ninguna tecla; nadie la usa
	jp espera_suelta		;c130   ; espera_suelta: Espera a que no quede ninguna tecla
c_bdos:		; Una funcion del disco; nadie la usa
	jp bdos_guarda		;c133   ; bdos_guarda: Llama al disco guardando los registros
c_para:		; Para el motor; nadie la usa
	jp para_motor		;c136   ; para_motor: Un segundo con las interrupciones de la BIOS, para que el disco pare e
c_lee_vram:		; Lee sectores a la VRAM; nadie la usa
	jp lee_vram		;c139   ; lee_vram: Lee B sectores y los manda a la VRAM

; ----------------------------------------------------------------------
; DATOS firma: "88/09/29-pochi": la fecha y quien lo hizo
;   0xc13c..0xc14a  (14 bytes)
DATA_firma:
	defb 038h,038h,02fh,030h,039h,02fh,032h,039h,02dh,070h,06fh,063h,068h,069h	; c13c  88/09/29-pochi

; ======================================================================
; CODIGO 0xc14a..0xc190  (70 bytes)
; ======================================================================


bdos_guarda:		; Llama al disco guardando los registros; nadie la usa
	call guarda_registros		;c14a   ; guarda_registros: Los registros y la pila de quien llama, por si hay error

; ----------------------------------------------------------------------
; ===== LLAMAR AL DISCO =====
; ----------------------------------------------------------------------
bdos:		; Funcion C del disco, con los ganchos de antes y las interrupciones puestas
	push af			;c14d
	xor a			;c14e
	ld (0c813h),a		;c14f   ; aun sin errores
	call gancho_bios		;c152   ; el H.KEYI de la BIOS
	call int_disco		;c155   ; las interrupciones, como las espera el disco
	pop af			;c158
	call 0f37dh		;c159   ; BDOS
	push af			;c15c
	ld a,(0c813h)		;c15d   ; ¿ha habido error?
	or a			;c160
	jr nz,bdos_error		;c161   ; bdos_error: Error
	call gancho_juego		;c163   ; el del juego
	pop af			;c166
	and a			;c167
	ret			;c168
bdos_error:		; Error: recupera las ranuras y la pila de quien llamo, y vuelve con acarreo
	call ranuras		;c169   ; la BIOS y la RAM, otra vez en su sitio
	ld a,(0c81dh)		;c16c   ; cuantas llamadas habia una dentro de otra
	ld b,a			;c16f
	and 080h		;c170
	ld (0c81dh),a		;c172   ; 0xC81D llamadas al disco en marcha
	cp b			;c175
	call nz,para_motor		;c176   ; que pare el motor
	call gancho_juego		;c179   ; gancho_juego: H.KEYI del juego
	ld sp,(0c81bh)		;c17c   ; la pila y los registros de quien llamo
	ld a,(0c814h)		;c180   ; 0xC814 A de quien llamo
	ld bc,(0c815h)		;c183   ; 0xC815 BC
	ld de,(0c817h)		;c187   ; 0xC817 DE
	ld hl,(0c819h)		;c18b   ; 0xC819 HL
	scf			;c18e   ; no ha podido
	ret			;c18f

; ----------------------------------------------------------------------
; DATOS error_puntero: Donde esta la rutina de error: el cargador deja esta
;   direccion en el puntero del disco
;   0xc190..0xc192  (2 bytes)
DATA_error_puntero:
	defb 092h,0c1h	; c190

; ======================================================================
; CODIGO 0xc192..0xc662  (1232 bytes)
; ======================================================================


error_disco2:		; La llama el disco cuando falla
	push af			;c192
	ld a,(0c813h)		;c193   ; 0xC813 error del disco
	or a			;c196   ; el segundo error seguido: fuera
	jp nz,bdos_error		;c197   ; bdos_error: Error
	push bc			;c19a
	ld a,c			;c19b   ; 1 protegido, 2 sin disquete, 3 otro, 4 no es un disquete valido
	and 0feh		;c19c
	ld c,001h		;c19e
	jr z,error_disco3		;c1a0   ; error_disco3: A la rutina del juego, si la hay
	inc c			;c1a2
	cp 002h		;c1a3
	jr z,error_disco3		;c1a5   ; error_disco3: A la rutina del juego, si la hay
	inc c			;c1a7
	cp 080h		;c1a8
	jr c,error_disco3		;c1aa   ; error_disco3: A la rutina del juego, si la hay
	inc c			;c1ac
error_disco3:		; A la rutina del juego, si la hay
	ld a,c			;c1ad
	pop bc			;c1ae
	call 0c810h		;c1af
	ld (0c813h),a		;c1b2   ; 0xC813 error del disco
	ld c,004h		;c1b5   ; 4: que lo deje
	pop af			;c1b7
	ret			;c1b8
guarda_registros:		; Los registros y la pila de quien llama, por si hay error
	ld (0c814h),a		;c1b9   ; 0xC814 A de quien llamo
	ld (0c815h),bc		;c1bc   ; 0xC815 BC
	ld (0c817h),de		;c1c0   ; 0xC817 DE
	ld (0c819h),hl		;c1c4   ; 0xC819 HL
	pop hl			;c1c7   ; la pila, sin contar esta vuelta
	ld (0c81bh),sp		;c1c8   ; 0xC81B SP
	push hl			;c1cc
	ld hl,(0c819h)		;c1cd   ; 0xC819 HL
	ret			;c1d0
tras_error:		; Si la vez anterior hubo error, vuelve a empezar con el disco
	ex af,af'			;c1d1   ; guarda A
	ld a,(0c813h)		;c1d2   ; 0xC813 error del disco
	or a			;c1d5
	jr nz,tras_error1		;c1d6   ; tras_error1: Lo prepara de nuevo
	ex af,af'			;c1d8   ; guarda A
	ret			;c1d9
tras_error1:		; Lo prepara de nuevo
	ex af,af'			;c1da   ; guarda A
	push hl			;c1db
	push de			;c1dc
	push bc			;c1dd
	push af			;c1de
	call entra		;c1df   ; entra: Una llamada mas
	call reinicia_disco		;c1e2   ; reinicia
	pop af			;c1e5
	push af			;c1e6
	call espacio		;c1e7   ; y mira la unidad
	call entra_menos		;c1ea   ; entra_menos: Una menos
	pop af			;c1ed
	pop bc			;c1ee
	pop de			;c1ef
	pop hl			;c1f0
	ret			;c1f1

; ----------------------------------------------------------------------
; ===== SECTORES CON OTRA RANURA =====
; ----------------------------------------------------------------------
escribe_ranura:		; Escribe B sectores desde la direccion HL de la ranura C, uno a uno por C828; nadie la usa
	call guarda_registros		;c1f2   ; guarda_registros: Los registros y la pila de quien llama, por si hay error
	call tras_error		;c1f5   ; tras_error: Si la vez anterior hubo error, vuelve a empezar con el disco
	call entra		;c1f8   ; entra: Una llamada mas
	ld (0c806h),a		;c1fb   ; 0xC806 unidad
	ld a,b			;c1fe
	ld (0c808h),a		;c1ff   ; 0xC808 disco: sectores que quedan
	ld a,c			;c202
	ld (0c807h),a		;c203   ; 0xC807 disco: ranura, o pagina de la VRAM
	ld (0c80ch),hl		;c206   ; 0xC80C disco: a donde o de donde
	ld (0c80ah),de		;c209   ; 0xC80A disco: sector
escribe_ranura1:		; Un sector
	ld a,001h		;c20d   ; de uno en uno
	ld bc,(0c808h)		;c20f   ; 0xC808 disco: sectores que quedan
	cp c			;c213
	jr c,escribe_ranura2		;c214   ; escribe_ranura2: Lo que queda
	ld a,c			;c216
escribe_ranura2:		; Lo que queda
	ld (0c809h),a		;c217   ; 0xC809 disco: sectores de esta vez
	ld b,a			;c21a
	sla b		;c21b
	ld c,000h		;c21d
	ld de,0c828h		;c21f   ; 0xC828 almacen de un sector
	ld hl,(0c80ch)		;c222   ; 0xC80C disco: a donde o de donde
	ld a,(0c807h)		;c225   ; 0xC807 disco: ranura, o pagina de la VRAM
	call copia_de		;c228   ; copia_de: Copia BC bytes desde la ranura A
	ld (0c80ch),hl		;c22b   ; 0xC80C disco: a donde o de donde
	ld bc,(0c808h)		;c22e   ; 0xC808 disco: sectores que quedan
	ld de,(0c80ah)		;c232   ; 0xC80A disco: sector
	ld hl,0c828h		;c236   ; 0xC828 almacen de un sector
	ld a,(0c806h)		;c239   ; 0xC806 unidad
	call escribe_sectores_C368		;c23c   ; escribe_sectores_C368
	ld hl,(0c80ah)		;c23f   ; 0xC80A disco: sector
	ld bc,(0c809h)		;c242   ; 0xC809 disco: sectores de esta vez
	ld b,000h		;c246
	add hl,bc			;c248
	ld (0c80ah),hl		;c249   ; 0xC80A disco: sector
	ld a,(0c808h)		;c24c   ; 0xC808 disco: sectores que quedan
	sub c			;c24f
	ld (0c808h),a		;c250   ; 0xC808 disco: sectores que quedan
	jp nz,escribe_ranura1		;c253   ; escribe_ranura1: Un sector
	call sale		;c256   ; sale: Una llamada menos
	and a			;c259
	ret			;c25a
lee_ranura:		; Lee B sectores desde el HL y los deja en DE de la ranura C, uno a uno por C828
	call guarda_registros		;c25b   ; guarda_registros: Los registros y la pila de quien llama, por si hay error
	call tras_error		;c25e   ; tras_error: Si la vez anterior hubo error, vuelve a empezar con el disco
	call entra		;c261   ; entra: Una llamada mas
	ld (0c806h),a		;c264   ; 0xC806 unidad
	ld a,b			;c267
	ld (0c808h),a		;c268   ; 0xC808 disco: sectores que quedan
	ld a,c			;c26b
	ld (0c807h),a		;c26c   ; 0xC807 disco: ranura, o pagina de la VRAM
	ld (0c80ch),de		;c26f   ; 0xC80C disco: a donde o de donde
	ld (0c80ah),hl		;c273   ; 0xC80A disco: sector
lee_ranura1:		; Un sector
	call sector_a_c828		;c276   ; sector_a_c828: El sector, al almacen de C828
	ld bc,(0c808h)		;c279   ; 512 bytes
	sla b		;c27d
	ld c,000h		;c27f
	ld hl,0c828h		;c281   ; 0xC828 almacen de un sector
	ld de,(0c80ch)		;c284   ; 0xC80C disco: a donde o de donde
	ld a,(0c807h)		;c288   ; a su sitio
	call copia_a		;c28b   ; copia_a: Copia BC bytes a la ranura A
	ld (0c80ch),de		;c28e   ; y al siguiente
	call sector_siguiente		;c292   ; sector_siguiente: Suma los leidos y mira si quedan
	jp nz,lee_ranura1		;c295   ; lee_ranura1: Un sector
	call sale		;c298   ; sale: Una llamada menos
	and a			;c29b
	ret			;c29c
lee_vram:		; Lee B sectores y los manda a la VRAM; nadie la usa
	call guarda_registros		;c29d   ; guarda_registros: Los registros y la pila de quien llama, por si hay error
	call tras_error		;c2a0   ; tras_error: Si la vez anterior hubo error, vuelve a empezar con el disco
	call entra		;c2a3   ; entra: Una llamada mas
	ld (0c806h),a		;c2a6   ; 0xC806 unidad
	ld a,b			;c2a9
	ld (0c808h),a		;c2aa   ; 0xC808 disco: sectores que quedan
	ld (0c80ah),hl		;c2ad   ; 0xC80A disco: sector
	ld a,e			;c2b0
	ld (0c807h),a		;c2b1   ; 0xC807 disco: ranura, o pagina de la VRAM
	ld b,c			;c2b4
	ld c,d			;c2b5
	ld (0c80ch),bc		;c2b6   ; 0xC80C disco: a donde o de donde
lee_vram1:		; Un sector
	call sector_a_c828		;c2ba   ; sector_a_c828: El sector, al almacen de C828
	call vram_pon		;c2bd   ; vram_pon: Prepara la VRAM para escribir en C80C, con la pagina de C807
	ld de,(0c808h)		;c2c0   ; 0xC808 disco: sectores que quedan
	sla d		;c2c4
	ld e,000h		;c2c6
	ld hl,0c828h		;c2c8   ; 0xC828 almacen de un sector
	ld a,d			;c2cb
	ex af,af'			;c2cc   ; guarda A
lee_vram1_C2CD:
	ld a,(hl)			;c2cd   ; un byte a la VRAM; el puerto lo pone C31D
	out (c),a		;c2ce
	dec bc			;c2d0
	ld a,b			;c2d1
	or c			;c2d2
	jr nz,lee_vram1_C2CD		;c2d3   ; lee_vram1_C2CD
	ei			;c2d5
	ex af,af'			;c2d6   ; guarda A
	ld hl,(0c80ch)		;c2d7   ; 0xC80C disco: a donde o de donde
	add a,l			;c2da
	ld l,a			;c2db
	jr nc,lee_vram2		;c2dc   ; lee_vram2: Los 512 siguientes
	inc h			;c2de
lee_vram2:		; Los 512 siguientes
	ld (0c80ch),hl		;c2df   ; 0xC80C disco: a donde o de donde
	call sector_siguiente		;c2e2   ; sector_siguiente: Suma los leidos y mira si quedan
	jp nz,lee_vram1		;c2e5   ; lee_vram1: Un sector
	call sale		;c2e8   ; sale: Una llamada menos
	and a			;c2eb
	ret			;c2ec
sector_a_c828:		; El sector, al almacen de C828
	ld a,001h		;c2ed
	ld bc,(0c808h)		;c2ef   ; 0xC808 disco: sectores que quedan
	cp c			;c2f3
	jr c,sector_a_c8281		;c2f4   ; sector_a_c8281: Uno
	ld a,c			;c2f6
sector_a_c8281:		; Uno
	ld (0c809h),a		;c2f7   ; 0xC809 disco: sectores de esta vez
	ld b,a			;c2fa
	ld de,0c828h		;c2fb   ; 0xC828 almacen de un sector
	ld hl,(0c80ah)		;c2fe   ; 0xC80A disco: sector
	ld a,(0c806h)		;c301   ; 0xC806 unidad
	call lee_sectores_C342		;c304   ; lee_sectores_C342
	ret			;c307
sector_siguiente:		; Suma los leidos y mira si quedan
	ld hl,(0c80ah)		;c308   ; 0xC80A disco: sector
	ld bc,(0c809h)		;c30b   ; 0xC809 disco: sectores de esta vez
	ld b,000h		;c30f
	add hl,bc			;c311
	ld (0c80ah),hl		;c312   ; 0xC80A disco: sector
	ld a,(0c808h)		;c315   ; 0xC808 disco: sectores que quedan
	sub c			;c318
	ld (0c808h),a		;c319   ; 0xC808 disco: sectores que quedan
	ret			;c31c
vram_pon:		; Prepara la VRAM para escribir en C80C, con la pagina de C807
	ld hl,(0c80ch)		;c31d   ; 0xC80C disco: a donde o de donde
	ld e,l			;c320
	res 7,e		;c321
	set 6,e		;c323
	add hl,hl			;c325   ; x2
	add hl,hl			;c326   ; x2
	ld a,(0c807h)		;c327   ; 0xC807 disco: ranura, o pagina de la VRAM
	ld bc,(00007h)		;c32a   ; 0x0007 el puerto del VDP
	inc c			;c32e
	ld b,08eh		;c32f
	di			;c331
	out (c),h		;c332
	out (c),b		;c334
	out (c),a		;c336
	out (c),e		;c338
	dec c			;c33a
	ret			;c33b

; ----------------------------------------------------------------------
; ===== SECTORES =====
; ----------------------------------------------------------------------
lee_sectores:		; Lee B sectores desde el HL, a DE; A = unidad (0, la de siempre)
	call guarda_registros		;c33c   ; guarda_registros: Los registros y la pila de quien llama, por si hay error
	call tras_error		;c33f   ; tras_error: Si la vez anterior hubo error, vuelve a empezar con el disco
lee_sectores_C342:
	call entra		;c342   ; entra: Una llamada mas
	ld (0c806h),a		;c345   ; 0xC806 unidad
	push hl			;c348
	push bc			;c349
	ld c,01ah		;c34a   ; funcion 0x1A: a donde
	call bdos		;c34c   ; bdos: Funcion C del disco, con los ganchos de antes y las interrupciones pue
	pop hl			;c34f
	pop de			;c350
	ld a,(0c806h)		;c351   ; 0xC806 unidad
	call unidad		;c354   ; unidad: De 1, 2... a 0, 1...
	ld l,a			;c357
	ld c,02fh		;c358   ; 0x2F: leer sectores
	call bdos		;c35a   ; bdos: Funcion C del disco, con los ganchos de antes y las interrupciones pue
	call sale		;c35d   ; sale: Una llamada menos
	and a			;c360
	ret			;c361
escribe_sectores:		; Escribe B sectores desde el DE, con lo que haya en HL
	call guarda_registros		;c362   ; guarda_registros: Los registros y la pila de quien llama, por si hay error
	call tras_error		;c365   ; tras_error: Si la vez anterior hubo error, vuelve a empezar con el disco
escribe_sectores_C368:
	call entra		;c368   ; entra: Una llamada mas
	ld (0c806h),a		;c36b   ; 0xC806 unidad
	ex de,hl			;c36e
	push hl			;c36f
	push bc			;c370
	ld c,01ah		;c371   ; funcion 0x1A: de donde
	call bdos		;c373   ; bdos: Funcion C del disco, con los ganchos de antes y las interrupciones pue
	pop hl			;c376
	pop de			;c377
	ld a,(0c806h)		;c378   ; 0xC806 unidad
	call unidad		;c37b   ; unidad: De 1, 2... a 0, 1...
	ld l,a			;c37e
	ld c,030h		;c37f   ; 0x30: escribir sectores
	call bdos		;c381   ; bdos: Funcion C del disco, con los ganchos de antes y las interrupciones pue
	call sale		;c384   ; sale: Una llamada menos
	and a			;c387
	ret			;c388
reinicia_disco_g:		; Con los registros guardados; nadie la usa
	call guarda_registros		;c389   ; guarda_registros: Los registros y la pila de quien llama, por si hay error
reinicia_disco:		; Funciones 0x0D y 0x1A
	ld c,00dh		;c38c
	call bdos		;c38e   ; bdos: Funcion C del disco, con los ganchos de antes y las interrupciones pue
	ld de,0c828h		;c391   ; 0xC828 almacen de un sector
	ld c,01ah		;c394
	call bdos		;c396   ; bdos: Funcion C del disco, con los ganchos de antes y las interrupciones pue
	ret			;c399
cuantas_unidades:		; Funcion 0x18; nadie la usa
	call guarda_registros		;c39a   ; guarda_registros: Los registros y la pila de quien llama, por si hay error
	ld c,018h		;c39d
	call bdos		;c39f   ; bdos: Funcion C del disco, con los ganchos de antes y las interrupciones pue
	ld a,l			;c3a2   ; un bit por unidad
	ld c,000h		;c3a3
cuantas_unidades1:		; Busca el primer hueco
	inc c			;c3a5
	srl a		;c3a6
	jr c,cuantas_unidades2		;c3a8   ; el primero a cero...
	jr nz,cuantas_unidades1		;c3aa   ; cuantas_unidades1: Busca el primer hueco
	ld c,a			;c3ac
cuantas_unidades2:		; Esas
	ld a,c			;c3ad
	and a			;c3ae
	ret			;c3af
elige_unidad:		; Funcion 0x0E; nadie la usa
	call guarda_registros		;c3b0   ; guarda_registros: Los registros y la pila de quien llama, por si hay error
	ld (0c806h),a		;c3b3   ; 0xC806 unidad
	dec a			;c3b6   ; desde 0
	ld e,a			;c3b7
	ld c,00eh		;c3b8
	call bdos		;c3ba   ; bdos: Funcion C del disco, con los ganchos de antes y las interrupciones pue
	and a			;c3bd
	ret			;c3be
que_unidad:		; Funcion 0x19; nadie la usa
	call guarda_registros		;c3bf   ; guarda_registros: Los registros y la pila de quien llama, por si hay error
	ld c,019h		;c3c2
	call bdos		;c3c4   ; bdos: Funcion C del disco, con los ganchos de antes y las interrupciones pue
	inc a			;c3c7   ; desde 1
	ld (0c806h),a		;c3c8   ; 0xC806 unidad
	and a			;c3cb
	ret			;c3cc
comprueba_si:		; Verificar al escribir; nadie la usa
	call guarda_registros		;c3cd   ; guarda_registros: Los registros y la pila de quien llama, por si hay error
	ld e,0ffh		;c3d0   ; verificando
	jr comprueba_pon		;c3d2   ; comprueba_pon: Funcion 0x2E
comprueba_no:		; Sin verificar; nadie la usa
	call guarda_registros		;c3d4   ; guarda_registros: Los registros y la pila de quien llama, por si hay error
	ld e,000h		;c3d7   ; sin verificar
comprueba_pon:		; Funcion 0x2E
	ld c,02eh		;c3d9
	call bdos		;c3db   ; bdos: Funcion C del disco, con los ganchos de antes y las interrupciones pue
	ret			;c3de
espacio_g:		; Con los registros guardados; nadie la usa
	call guarda_registros		;c3df   ; guarda_registros: Los registros y la pila de quien llama, por si hay error
espacio:		; Funcion 0x1B: datos de la unidad; con acarreo, no hay
	call entra		;c3e2   ; entra: Una llamada mas
	ld (0c806h),a		;c3e5   ; 0xC806 unidad
	ld e,a			;c3e8
	ld c,01bh		;c3e9
	call bdos		;c3eb   ; bdos: Funcion C del disco, con los ganchos de antes y las interrupciones pue
	cp 0ffh		;c3ee   ; 0xFF: esa unidad no existe
	ccf			;c3f0   ; el acarreo, al reves
	call sale		;c3f1   ; sale: Una llamada menos
	ret			;c3f4
unidad:		; De 1, 2... a 0, 1...
	or a			;c3f5
	jr z,unidad_actual		;c3f6   ; unidad_actual: Con 0, la de siempre
	dec a			;c3f8   ; desde 0
	ret			;c3f9
unidad_actual:		; Con 0, la de siempre
	push bc			;c3fa
	push de			;c3fb
	push hl			;c3fc
	ld c,019h		;c3fd
	call bdos		;c3ff   ; bdos: Funcion C del disco, con los ganchos de antes y las interrupciones pue
	pop hl			;c402
	pop de			;c403
	pop bc			;c404
	ret			;c405

; ----------------------------------------------------------------------
; ===== PREPARAR =====
; ----------------------------------------------------------------------
prepara_disco:		; Con acarreo, HL es una rutina propia para los errores
	ld a,0c9h		;c406
	jr nc,prepara_disco1		;c408   ; prepara_disco1: `ret` o `jp` en C810
	ld a,0c3h		;c40a
prepara_disco1:		; `ret` o `jp` en C810
	ld (0c810h),a		;c40c   ; 0xC810 `ret` o `jp` a la rutina de errores
	ld (0c811h),hl		;c40f   ; 0xC811 la rutina de errores
	ld hl,(0c80eh)		;c412   ; 0xC80E puntero a la rutina de error del disco
	di			;c415
	ld (hl),090h		;c416
	inc hl			;c418
	ld (hl),0c1h		;c419
	ld hl,0fd9ah		;c41b   ; el H.KEYI del juego
	ld de,0c823h		;c41e   ; 0xC823 H.KEYI del juego
	ld bc,00005h		;c421
	ldir		;c424
	ld a,(0c800h)		;c426   ; 0xC800 ranura que se prueba
	or a			;c429
	call nz,busca_ram		;c42a   ; busca_ram: Que ranura tiene RAM en 0 y en 0x4000, y apunta las de 0x8000 y 0xC000
	xor a			;c42d
	ld (0c800h),a		;c42e   ; 0xC800 ranura que se prueba
	ld (0c81dh),a		;c431   ; 0xC81D llamadas al disco en marcha
	dec a			;c434   ; la primera vez, como si hubiera habido error
	ld (0c813h),a		;c435   ; 0xC813 error del disco
ranuras:		; La BIOS en 0 y la RAM en 0x4000
	ld a,(0fcc1h)		;c438   ; 0xFCC1 EXPTBL
	ld h,000h		;c43b   ; la BIOS, en 0
	call 00024h		;c43d   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT
	ld a,(0c803h)		;c440   ; 0xC803 de la 0x4000
	ld h,040h		;c443   ; la RAM, en 0x4000
	call 00024h		;c445   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT
	ret			;c448

; ----------------------------------------------------------------------
; ===== COPIAR ENTRE RANURAS (nadie lo usa) =====
; ----------------------------------------------------------------------
copia_de:		; Copia BC bytes desde la ranura A
	push hl			;c449
	pop iy		;c44a
	call ranura_de		;c44c   ; ranura_de: Con 0xFF, la que haya en esa ventana
	jr nz,copia_ranura		;c44f   ; copia_ranura: Poniendo la ranura en su ventana y copiando de una vez
	ld (0c801h),a		;c451   ; 0xC801 ranura
copia_de1:		; Uno, con RDSLT
	push bc			;c454   ; uno a uno
	push de			;c455
	push hl			;c456
	ld a,(0c801h)		;c457   ; 0xC801 ranura
	call 0000ch		;c45a   ; BIOS RDSLT - Reads the value of an address in another slot | RDSLT
	pop hl			;c45d
	pop de			;c45e
	pop bc			;c45f
	ld (de),a			;c460
	inc hl			;c461   ; el siguiente
	inc de			;c462
	dec bc			;c463
	ld a,b			;c464   ; ¿quedan?
	or c			;c465
	jr nz,copia_de1		;c466   ; copia_de1: Uno, con RDSLT
	ret			;c468
copia_a:		; Copia BC bytes a la ranura A
	push de			;c469
	pop iy		;c46a
	ex de,hl			;c46c
	call ranura_de		;c46d   ; ranura_de: Con 0xFF, la que haya en esa ventana
	ex de,hl			;c470
	jr nz,copia_ranura		;c471   ; copia_ranura: Poniendo la ranura en su ventana y copiando de una vez
	ld (0c801h),a		;c473   ; 0xC801 ranura
copia_a1:		; Uno, con WRSLT
	push bc			;c476
	push de			;c477
	push hl			;c478
	ld l,(hl)			;c479
	ex de,hl			;c47a
	ld a,(0c801h)		;c47b   ; 0xC801 ranura
	call 00014h		;c47e   ; BIOS WRSLT - Writes a value to an address in another slot | WRSLT
	pop hl			;c481
	pop de			;c482
	pop bc			;c483
	inc hl			;c484   ; el siguiente
	inc de			;c485
	dec bc			;c486
	ld a,b			;c487   ; ¿quedan?
	or c			;c488
	jr nz,copia_a1		;c489   ; copia_a1: Uno, con WRSLT
	ret			;c48b
copia_ranura:		; Poniendo la ranura en su ventana y copiando de una vez
	push hl			;c48c
	push de			;c48d
	push bc			;c48e
	push iy		;c48f
	pop hl			;c491
	push hl			;c492
	push af			;c493
	ld a,h			;c494
	call ranura_real		;c495   ; la que habia
	ld (0c801h),a		;c498   ; 0xC801 ranura
	pop af			;c49b
	pop hl			;c49c
	push hl			;c49d
	call 00024h		;c49e   ; BIOS ENASLT - Switches to specified slot and page definitively | pone la pedida
	pop hl			;c4a1
	exx			;c4a2   ; cambia de registros
	pop bc			;c4a3
	pop de			;c4a4
	pop hl			;c4a5
	ldir		;c4a6   ; de una vez
	push hl			;c4a8
	push de			;c4a9
	exx			;c4aa   ; cambia de registros
	ld a,(0c801h)		;c4ab   ; 0xC801 ranura
	ld iy,(0fcc0h)		;c4ae   ; 0xFCC0 EXPTBL, menos uno: la ranura de la BIOS
	ld ix,00024h		;c4b2
	call 0001ch		;c4b6   ; BIOS CALSLT - Executes inter-slot call | y la vuelve a poner
	pop de			;c4b9
	pop hl			;c4ba
	ret			;c4bb
ranura_de:		; Con 0xFF, la que haya en esa ventana
	push hl			;c4bc
	cp 0ffh		;c4bd
	jr nz,ranura_de1		;c4bf   ; ranura_de1: ¿Es la primera ventana?
	ld a,h			;c4c1
	call ranura_ventana		;c4c2   ; ranura_ventana: La ranura apuntada para la ventana de A
ranura_de1:		; ¿Es la primera ventana?
	ld l,a			;c4c5
	ld a,h			;c4c6
	and 0c0h		;c4c7   ; ¿la primera ventana?
	ld a,l			;c4c9   ; con el indicador de cero, se puede leer directamente
	pop hl			;c4ca
	ret			;c4cb

; ----------------------------------------------------------------------
; ===== INTERRUPCIONES =====
; ----------------------------------------------------------------------
para_motor:		; Un segundo con las interrupciones de la BIOS, para que el disco pare el motor
	call gancho_bios		;c4cc   ; gancho_bios: H.KEYI de la BIOS
	push af			;c4cf
	ld a,03ch		;c4d0
para_motor1:		; 60 cuadros
	call int_disco		;c4d2   ; int_disco: Interrupcion de cuadro si, de linea no
	halt			;c4d5   ; un cuadro
	dec a			;c4d6
	jr nz,para_motor1		;c4d7   ; para_motor1: 60 cuadros
	pop af			;c4d9
	call gancho_juego		;c4da   ; gancho_juego: H.KEYI del juego
	ret			;c4dd
int_disco:		; Interrupcion de cuadro si, de linea no
	push bc			;c4de
	push af			;c4df
	ld a,(00007h)		;c4e0   ; 0x0007 el puerto del VDP
	ld c,a			;c4e3
	inc c			;c4e4
	di			;c4e5
	ld a,(0f3dfh)		;c4e6   ; 0xF3DF copia de R#0
	and 0efh		;c4e9   ; sin la de linea
	ld (0f3dfh),a		;c4eb   ; 0xF3DF copia de R#0
	ld b,a			;c4ee
	ld a,(0f3e0h)		;c4ef   ; 0xF3E0 copia de R#1
	or 020h		;c4f2   ; y con la de cuadro
	ld (0f3e0h),a		;c4f4   ; 0xF3E0 copia de R#1
	out (c),a		;c4f7   ; R#1
	ld a,081h		;c4f9   ; R#1
	out (c),a		;c4fb
	out (c),b		;c4fd   ; R#0
	dec a			;c4ff
	out (c),a		;c500
	ei			;c502
	pop af			;c503
	pop bc			;c504
	ret			;c505
gancho_juego:		; H.KEYI del juego
	ex af,af'			;c506   ; guarda A
	exx			;c507   ; cambia de registros
	ld hl,0c823h		;c508   ; 0xC823 H.KEYI del juego
	jr gancho_pon		;c50b   ; gancho_pon: Lo copia
gancho_bios:		; H.KEYI de la BIOS
	ex af,af'			;c50d   ; guarda A
	exx			;c50e   ; cambia de registros
	ld hl,0c81eh		;c50f   ; 0xC81E H.KEYI de la BIOS
gancho_pon:		; Lo copia
	ld de,0fd9ah		;c512   ; 0xFD9A H.KEYI
	ld bc,00005h		;c515   ; cinco bytes
	di			;c518   ; nadie debe interrumpir a medias
	ldir		;c519
	exx			;c51b   ; cambia de registros
	ex af,af'			;c51c   ; guarda A
	ret			;c51d
sale:		; Una llamada menos; en la ultima, para el motor
	push af			;c51e
	ld a,(0c81dh)		;c51f   ; 0xC81D llamadas al disco en marcha
	dec a			;c522
	ld (0c81dh),a		;c523   ; 0xC81D llamadas al disco en marcha
	call z,para_motor		;c526   ; para_motor: Un segundo con las interrupciones de la BIOS, para que el disco pare e
	pop af			;c529
	ret			;c52a
entra:		; Una llamada mas
	ex af,af'			;c52b   ; guarda A
	ld a,(0c81dh)		;c52c   ; 0xC81D llamadas al disco en marcha
	inc a			;c52f
	jr entra_pon		;c530   ; entra_pon: La apunta
entra_menos:		; Una menos
	ex af,af'			;c532   ; guarda A
	ld a,(0c81dh)		;c533   ; 0xC81D llamadas al disco en marcha
	dec a			;c536
entra_pon:		; La apunta
	ld (0c81dh),a		;c537   ; 0xC81D llamadas al disco en marcha
	ex af,af'			;c53a   ; guarda A
	ret			;c53b
ranura_ventana:		; La ranura apuntada para la ventana de A; nadie la usa
	cp 040h		;c53c
	jr c,ranura_v0		;c53e   ; ranura_v0: 0
	cp 080h		;c540
	jr c,ranura_v1		;c542   ; ranura_v1: 0x4000
	cp 0c0h		;c544
	jr c,ranura_v2		;c546   ; ranura_v2: 0x8000
	ld a,(0c805h)		;c548   ; 0xC805 de la 0xC000
	ret			;c54b
ranura_v2:		; 0x8000
	ld a,(0c804h)		;c54c   ; 0xC804 de la 0x8000
	ret			;c54f
ranura_v1:		; 0x4000
	ld a,(0c803h)		;c550   ; 0xC803 de la 0x4000
	ret			;c553
ranura_v0:		; 0
	ld a,(0c802h)		;c554   ; 0xC802 ranura de la ventana 0
	ret			;c557
ranura_real:		; La que hay puesta de verdad, con su subranura
	rlca			;c558   ; los dos bits altos de la direccion: la ventana
	rlca			;c559
	and 003h		;c55a
	push af			;c55c
	ld iy,(0fcc0h)		;c55d   ; RSLREG, entre ranuras
	ld ix,00138h		;c561
	call 0001ch		;c565   ; BIOS CALSLT - Executes inter-slot call | CALSLT
	pop bc			;c568
	inc b			;c569
	ld c,b			;c56a
	jr ranura_real2		;c56b   ; ranura_real2: La primaria
ranura_real1:		; Dos bits mas alla
	rrca			;c56d
	rrca			;c56e
ranura_real2:		; La primaria
	djnz ranura_real1		;c56f   ; ranura_real1: Dos bits mas alla
	and 003h		;c571   ; la ranura primaria
	ld e,a			;c573
	ld d,000h		;c574
	ld hl,0fcc1h		;c576   ; 0xFCC1 EXPTBL
	add hl,de			;c579
	ld a,(hl)			;c57a   ; ¿ampliada?
	and 080h		;c57b
	ld a,e			;c57d
	jr z,ranura_real5		;c57e   ; ranura_real5: Ya
	inc hl			;c580   ; SLTTBL: la secundaria
	inc hl			;c581
	inc hl			;c582
	inc hl			;c583
	ld a,(hl)			;c584
	ld b,c			;c585
	inc b			;c586
	jr ranura_real4		;c587   ; ranura_real4: La secundaria
ranura_real3:		; Dos bits mas alla
	rrca			;c589
	rrca			;c58a
ranura_real4:		; La secundaria
	djnz ranura_real3		;c58b   ; ranura_real3: Dos bits mas alla
	and 003h		;c58d
	rlca			;c58f
	rlca			;c590
	or 080h		;c591   ; ampliada
	or e			;c593
ranura_real5:		; Ya
	ret			;c594

; ----------------------------------------------------------------------
; ===== UTILIDADES =====
; ----------------------------------------------------------------------
espera_suelta:		; Espera a que no quede ninguna tecla; nadie la usa
	call guarda_registros		;c595   ; guarda_registros: Los registros y la pila de quien llama, por si hay error
	ld bc,00306h		;c598
espera_suelta1:		; Con la funcion 6 del disco, tres veces
	ld e,0ffh		;c59b
	push bc			;c59d
	call 0f37dh		;c59e   ; BDOS
	pop bc			;c5a1
	or a			;c5a2
	jr nz,espera_suelta		;c5a3   ; espera_suelta: Espera a que no quede ninguna tecla
	djnz espera_suelta1		;c5a5   ; espera_suelta1: Con la funcion 6 del disco, tres veces
	ret			;c5a7
busca_ram:		; Que ranura tiene RAM en 0 y en 0x4000, y apunta las de 0x8000 y 0xC000
	ld a,000h		;c5a8   ; la ventana 0
	call busca_ram_en		;c5aa   ; busca_ram_en: Prueba todas las ranuras para la ventana de A
	ld (0c802h),a		;c5ad   ; 0xC802 ranura de la ventana 0
	ret c			;c5b0
	ld a,001h		;c5b1   ; la 0x4000
	call busca_ram_en		;c5b3   ; busca_ram_en: Prueba todas las ranuras para la ventana de A
	ld (0c803h),a		;c5b6   ; 0xC803 de la 0x4000
	ret c			;c5b9
	ld a,080h		;c5ba   ; la 0x8000 y la 0xC000 ya son RAM
	call ranura_real		;c5bc   ; ranura_real: La que hay puesta de verdad, con su subranura
	ld (0c804h),a		;c5bf   ; 0xC804 de la 0x8000
	ld a,0c0h		;c5c2
	call ranura_real		;c5c4   ; ranura_real: La que hay puesta de verdad, con su subranura
	ld (0c805h),a		;c5c7   ; 0xC805 de la 0xC000
	and a			;c5ca
	ret			;c5cb
busca_ram_en:		; Prueba todas las ranuras para la ventana de A
	ld (0c801h),a		;c5cc   ; 0xC801 ranura
	ld a,00fh		;c5cf
	ld (0c800h),a		;c5d1   ; 0xC800 ranura que se prueba
busca_ram1:		; Una
	call ranura_vale		;c5d4   ; ranura_vale: Si es una subranura, solo si la ranura esta ampliada
	jr c,busca_ram2		;c5d7   ; busca_ram2: La anterior
	call hay_ram		;c5d9   ; hay_ram: ¿Se puede escribir en ella?
	ld a,(0c800h)		;c5dc   ; 0xC800 ranura que se prueba
	ret nc			;c5df
busca_ram2:		; La anterior
	ld a,(0c800h)		;c5e0   ; 0xC800 ranura que se prueba
	and 00fh		;c5e3
	dec a			;c5e5
	ld (0c800h),a		;c5e6   ; 0xC800 ranura que se prueba
	jp p,busca_ram1		;c5e9   ; busca_ram1: Una
	scf			;c5ec
	ret			;c5ed
ranura_vale:		; Si es una subranura, solo si la ranura esta ampliada
	ld a,(0c800h)		;c5ee   ; 0xC800 ranura que se prueba
	ld c,a			;c5f1
	and 003h		;c5f2
	ld e,a			;c5f4
	ld d,000h		;c5f5
	ld hl,0fcc1h		;c5f7   ; 0xFCC1 EXPTBL
	add hl,de			;c5fa
	or (hl)			;c5fb
	jp p,ranura_vale2		;c5fc   ; ranura_vale2: Sin ampliar, solo la primera
	ld a,c			;c5ff
	or 080h		;c600
ranura_vale1:		; Si
	ld (0c800h),a		;c602   ; 0xC800 ranura que se prueba
	and a			;c605
	ret			;c606
ranura_vale2:		; Sin ampliar, solo la primera
	ld a,c			;c607
	cp 004h		;c608
	jr c,ranura_vale1		;c60a   ; ranura_vale1: Si
	scf			;c60c
	ret			;c60d
hay_ram:		; ¿Se puede escribir en ella?
	ld a,(0c801h)		;c60e   ; 0xC801 ranura
	rrca			;c611
	rrca			;c612
	and 0c0h		;c613
	ld h,a			;c615
	ld l,000h		;c616
	ld a,(0c800h)		;c618   ; 0xC800 ranura que se prueba
	call 0000ch		;c61b   ; BIOS RDSLT - Reads the value of an address in another slot | RDSLT
	cp 061h		;c61e   ; "ab": una ROM con esa marca no se toca
	jr nz,hay_ram1		;c620   ; hay_ram1: Cuatro trozos de 4 KB
	inc hl			;c622
	ld a,(0c800h)		;c623   ; 0xC800 ranura que se prueba
	call 0000ch		;c626   ; BIOS RDSLT - Reads the value of an address in another slot | RDSLT
	cp 062h		;c629
	jr z,hay_ram_no		;c62b   ; hay_ram_no: No
	dec hl			;c62d
hay_ram1:		; Cuatro trozos de 4 KB
	ld b,004h		;c62e
hay_ram2:		; Escribe lo contrario, mira y lo repone
	ld a,(0c800h)		;c630   ; 0xC800 ranura que se prueba
	push bc			;c633
	call 0000ch		;c634   ; BIOS RDSLT - Reads the value of an address in another slot | RDSLT
	pop bc			;c637
	ld c,a			;c638
	push bc			;c639
	cpl			;c63a
	ld e,a			;c63b
	ld a,(0c800h)		;c63c   ; 0xC800 ranura que se prueba
	call 00014h		;c63f   ; BIOS WRSLT - Writes a value to an address in another slot | WRSLT
	ld a,(0c800h)		;c642   ; 0xC800 ranura que se prueba
	call 0000ch		;c645   ; BIOS RDSLT - Reads the value of an address in another slot | RDSLT
	pop bc			;c648
	push bc			;c649
	push af			;c64a
	ld e,c			;c64b
	ld a,(0c800h)		;c64c   ; 0xC800 ranura que se prueba
	call 00014h		;c64f   ; BIOS WRSLT - Writes a value to an address in another slot | WRSLT
	pop af			;c652
	cpl			;c653
	pop bc			;c654
	cp c			;c655
	jr nz,hay_ram_no		;c656   ; hay_ram_no: No
	ld a,h			;c658
	add a,010h		;c659
	ld h,a			;c65b
	djnz hay_ram2		;c65c   ; hay_ram2: Escribe lo contrario, mira y lo repone
	and a			;c65e
	ret			;c65f
hay_ram_no:		; No
	scf			;c660
	ret			;c661

; ----------------------------------------------------------------------
; DATOS relleno_c: Ceros
;   0xc662..0xc700  (158 bytes)
DATA_relleno_c:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c662  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c672  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c682  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c692  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c6a2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c6b2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c6c2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c6d2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c6e2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c6f2  ..............
