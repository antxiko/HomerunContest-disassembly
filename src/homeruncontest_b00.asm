; ==========================================================================
; Family Stadium Pro Baseball - Homerun Contest - Namcot (1989) - MSX2 - disquete - 00: sector de arranque
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c000


; ----------------------------------------------------------------------
; DATOS cabecera_disco: Salto y nombre ("compile2"), y los datos del formato:
;   512 bytes por sector, 2 por bloque, 112 entradas, 1440 sectores, 0xF9
;   0xc000..0xc01e  (30 bytes)
DATA_cabecera_disco:
	defb 0ebh,0feh,090h,063h,06fh,06dh,070h,069h,06ch,065h,032h,000h,002h,002h,001h,000h	; c000  ...compile2.....
	defb 002h,070h,000h,0a0h,005h,0f9h,003h,000h,009h,000h,002h,000h,000h,000h	; c010  .p............

; ======================================================================
; CODIGO 0xc01e..0xc07e  (96 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== ARRANQUE DEL DISQUETE =====
; ----------------------------------------------------------------------
arranque:		; La BIOS lo llama dos veces: la primera, sin acarreo, vuelve
	ret nc			;c01e
	ld (0c80eh),hl		;c01f   ; HL = el puntero a la rutina de error del disco: se guarda para el cargador
	ld (0c081h),de		;c022   ; y DE, la rutina que para el motor, dentro del `call` de C080
	ld (hl),07eh		;c026   ; los errores, a C080
	inc hl			;c028
	ld (hl),0c0h		;c029
	ld hl,0fd9ah		;c02b   ; los cinco bytes de H.KEYI de la BIOS
	ld de,0c81eh		;c02e   ; 0xC81E H.KEYI de la BIOS
	ld bc,00005h		;c031
	ldir		;c034
arranque_C036:
	ld sp,(0f674h)		;c036   ; toda la RAM que deje el disco
	ld c,00dh		;c03a   ; reinicia el disco
	call 0f37dh		;c03c   ; BDOS
	ld e,000h		;c03f   ; funcion 0x1B: datos de la unidad
	ld c,01bh		;c041
	call 0f37dh		;c043   ; BDOS
	ld de,0c100h		;c046   ; a C100
	ld c,01ah		;c049
	call 0f37dh		;c04b   ; BDOS
	ld c,019h		;c04e   ; la unidad actual
	call 0f37dh		;c050   ; BDOS
	ld l,a			;c053
	ld h,003h		;c054   ; tres sectores
	ld de,0000dh		;c056   ; desde el 13: el cargador
	ld c,02fh		;c059   ; funcion 0x2F: leer sectores
	call 0f37dh		;c05b   ; BDOS
	ld a,0ffh		;c05e
	ld (0c800h),a		;c060   ; la ranura de la RAM, sin buscar
	scf			;c063   ; con una rutina propia para los errores
	ld hl,0c080h		;c064
	call 0c100h		;c067   ; entrada 0 del cargador: se prepara y pone RAM en 0x4000
	ld hl,00010h		;c06a   ; desde el sector 16
	ld de,04000h		;c06d   ; a 0x4000
	ld bc,01effh		;c070   ; 30 sectores: el programa
	xor a			;c073
	call 0c109h		;c074   ; entrada 3 del cargador: del disco a la RAM
	xor a			;c077   ; ya sin rutina propia
	call 0c100h		;c078   ; b01 c_prepara
	jp 04000h		;c07b   ; al programa

; ----------------------------------------------------------------------
; DATOS error_puntero0: Donde esta la rutina de error de aqui abajo
;   0xc07e..0xc080  (2 bytes)
DATA_error_puntero0:
	defb 080h,0c0h	; c07e

; ======================================================================
; CODIGO 0xc080..0xc0af  (47 bytes)
; ======================================================================


error_arranque:		; Para el motor, ensena "boot error" y el numero, y espera una tecla
	call 00000h		;c080   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT] | el destino lo escribe C022
	ld a,c			;c083   ; el numero del error
	ld hl,0c0bah		;c084
	call hexa		;c087   ; hexa: A en dos cifras hexadecimales
	ld de,0c0afh		;c08a
	ld c,009h		;c08d   ; funcion 9: ensena un texto
	call 0f37dh		;c08f   ; BDOS
	ld c,007h		;c092   ; funcion 7: espera una tecla
	call 0f37dh		;c094   ; BDOS
	jr $-97		;c097   ; y vuelve a leer desde C036
hexa:		; A en dos cifras hexadecimales
	push af			;c099
	rrca			;c09a   ; la cifra alta
	rrca			;c09b
	rrca			;c09c
	rrca			;c09d
	call hexa_cifra		;c09e   ; hexa_cifra: Una
	pop af			;c0a1
hexa_cifra:		; Una
	and 00fh		;c0a2
	cp 00ah		;c0a4
	jr c,hexa_pon		;c0a6   ; hexa_pon: Al texto
	add a,007h		;c0a8
hexa_pon:		; Al texto
	add a,030h		;c0aa
	ld (hl),a			;c0ac
	inc hl			;c0ad
	ret			;c0ae

; ----------------------------------------------------------------------
; DATOS t_error: "boot error", el numero, y "set disk & hit any key"
;   0xc0af..0xc0d2  (35 bytes)
DATA_t_error:
	defb 062h,06fh,06fh,074h,020h,065h,072h,072h,06fh,072h,020h,020h,020h,00dh,00ah,073h	; c0af  boot error   ..s
	defb 065h,074h,020h,064h,069h,073h,06bh,020h,026h,020h,068h,069h,074h,020h,061h,06eh	; c0bf  et disk & hit an
	defb 079h,020h,06bh	; c0cf

; ----------------------------------------------------------------------
; DATOS relleno0: Ceros
;   0xc0d2..0xc200  (302 bytes)
DATA_relleno0:
	defb 065h,079h,00dh,00ah,024h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0d2  ey..$...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0e2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0f2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c102  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c112  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c122  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c132  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c142  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c152  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c162  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c172  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c182  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c192  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1a2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1b2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1c2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1d2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1e2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1f2  ..............
