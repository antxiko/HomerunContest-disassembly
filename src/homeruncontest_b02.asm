; ==========================================================================
; Family Stadium Pro Baseball - Homerun Contest - Namcot (1989) - MSX2 - disquete - 02: banco 02
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS mapa_dome: El campo de Dome: 96 por 72 casillas, en nueve pantallas de
;   32 por 24
;   0x8000..0x9b00  (6912 bytes)
DATA_mapa_dome:
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,002h,003h,004h	; 8000  ................
	defb 005h,001h,001h,001h,001h,001h,001h,001h,001h,001h,006h,007h,001h,001h,001h,001h	; 8010  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 8020  ................
	defb 001h,002h,003h,004h,005h,001h,001h,001h,001h,001h,001h,008h,006h,007h,001h,001h	; 8030  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 8040  ................
	defb 001h,001h,001h,001h,008h,002h,003h,004h,005h,001h,001h,001h,001h,008h,006h,007h	; 8050  ................
	defb 009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h	; 8060  ................
	defb 009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h	; 8070  ................
	defb 00ah,00bh,00ch,00ch,00ah,00bh,00ch,00ch,00ah,00bh,00ch,00ch,00ah,00bh,00ch,00ch	; 8080  ................
	defb 00ah,00bh,00ch,00ch,00ah,00bh,00ch,00ch,00ah,00bh,00ch,00ch,00ah,00bh,00ch,00ch	; 8090  ................
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh	; 80a0  ................
	defb 00dh,00dh,00dh,00dh,00dh,00eh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 80b0  ................
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh	; 80c0  ................
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00eh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 80d0  ................
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh	; 80e0  ................
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,00eh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 80f0  ................
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh	; 8100  ................
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,010h,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 8110  ................
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh	; 8120  ................
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00eh,00fh,00fh,00fh,00fh,00fh,00fh	; 8130  ................
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,011h,00dh,00dh,00dh	; 8140  ................
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,012h,013h,014h,00fh,00fh,00fh,00fh,00fh,00fh	; 8150  ................
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,011h,00dh,00dh,00dh	; 8160  ................
	defb 00dh,00dh,00dh,00dh,00dh,012h,013h,014h,015h,016h,00dh,00dh,00dh,00dh,00dh,00dh	; 8170  ................
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,011h,00dh,00dh,00dh	; 8180  ................
	defb 00dh,00dh,00dh,012h,013h,014h,015h,016h,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh	; 8190  ................
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,011h,00dh,00dh,00dh	; 81a0  ................
	defb 00dh,012h,013h,014h,015h,016h,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh	; 81b0  ................
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,011h,00dh,00dh,012h	; 81c0  ................
	defb 013h,014h,015h,016h,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh	; 81d0  ................
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,011h,012h,013h,014h	; 81e0  ................
	defb 015h,016h,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh	; 81f0  ................
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,012h,011h,014h,015h,016h	; 8200  ................
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,017h,018h,019h	; 8210  ................
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,012h,013h,014h,011h,016h,00dh,00dh	; 8220  ................
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,01ah,01bh,01ch,01dh,01eh	; 8230  ................
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,012h,013h,014h,015h,016h,011h,00dh,00dh,00dh	; 8240  ................
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,01fh,020h,021h,01eh,01eh,01eh	; 8250  ........... !...
	defb 00dh,00dh,00dh,00dh,00dh,012h,013h,014h,015h,016h,00dh,00dh,011h,00dh,00dh,00dh	; 8260  ................
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,01bh,022h,023h,01eh,01eh,01eh,01eh	; 8270  .........."#....
	defb 00dh,00dh,00dh,012h,013h,014h,015h,016h,00dh,00dh,00dh,00dh,011h,00dh,00dh,00dh	; 8280  ................
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,01fh,020h,021h,01eh,01eh,01eh,01eh,024h,025h	; 8290  ........ !....$%
	defb 00dh,012h,013h,014h,015h,016h,00dh,00dh,00dh,00dh,00dh,00dh,011h,00dh,00dh,00dh	; 82a0  ................
	defb 00dh,00dh,00dh,00dh,00dh,00dh,026h,022h,023h,01eh,01eh,01eh,027h,028h,029h,02ah	; 82b0  ......&"#...'()*
	defb 013h,014h,015h,016h,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,011h,00dh,00dh,00dh	; 82c0  ................
	defb 00dh,00dh,00dh,00dh,00dh,02bh,02ch,01eh,01eh,01eh,01eh,02dh,02eh,02fh,030h,030h	; 82d0  .....+,....-./00
	defb 015h,016h,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,011h,00dh,00dh,00dh	; 82e0  ................
	defb 00dh,00dh,00dh,031h,032h,033h,01eh,01eh,01eh,027h,034h,035h,036h,030h,030h,030h	; 82f0  ...123...'456000
	defb 001h,001h,001h,037h,038h,001h,001h,001h,039h,03ah,001h,001h,001h,03bh,001h,001h	; 8300  ...78...9:......
	defb 001h,001h,03ch,001h,001h,001h,03dh,03eh,001h,001h,001h,03fh,040h,001h,001h,001h	; 8310  ..<...=>...?@...
	defb 001h,001h,001h,001h,037h,038h,001h,001h,001h,041h,001h,001h,001h,042h,043h,001h	; 8320  ....78...A...BC.
	defb 001h,044h,045h,001h,001h,001h,046h,001h,001h,001h,03fh,040h,001h,001h,001h,001h	; 8330  .DE...F...?@....
	defb 001h,001h,001h,001h,001h,037h,047h,001h,001h,039h,03ah,001h,001h,048h,049h,001h	; 8340  .....7G..9:..HI.
	defb 001h,048h,049h,001h,001h,03dh,03eh,001h,001h,04ah,040h,001h,001h,001h,001h,001h	; 8350  .HI..=>..J@.....
	defb 009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h	; 8360  ................
	defb 009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h	; 8370  ................
	defb 00ah,00bh,00ch,00ch,04bh,04ch,04dh,04eh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh	; 8380  ....KLMNOOOOOOOO
	defb 04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,050h,051h,052h,00ch,053h,054h,00ch	; 8390  OOOOOOOOOPQR.ST.
	defb 00fh,00fh,00fh,00fh,055h,056h,057h,058h,01eh,01eh,059h,05ah,05bh,05ch,05dh,05eh	; 83a0  ....UVWX..YZ[\]^
	defb 05fh,060h,061h,062h,063h,064h,01eh,01eh,01eh,055h,065h,066h,00fh,00fh,00fh,00fh	; 83b0  _`abcd...Uef....
	defb 00fh,00fh,00fh,00fh,067h,068h,069h,058h,06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah	; 83c0  ....ghiXjjjjjjjj
	defb 06ah,06ah,06ah,06ah,06ah,06ah,01eh,01eh,01eh,067h,065h,066h,00fh,00fh,00fh,00fh	; 83d0  jjjjjj...gef....
	defb 00fh,00fh,00fh,00fh,06bh,065h,06ch,058h,06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah	; 83e0  ....kelXjjjjjjjj
	defb 06ah,06ah,06ah,06ah,06ah,06ah,01eh,01eh,01eh,06bh,06dh,06eh,00fh,00fh,00fh,00fh	; 83f0  jjjjjj...kmn....
	defb 00fh,00fh,00fh,00fh,06fh,06dh,070h,058h,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; 8400  ....ompX........
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,06fh,068h,071h,00fh,00fh,00fh,00fh	; 8410  .........ohq....
	defb 00fh,00fh,00fh,00fh,072h,073h,074h,058h,01eh,01eh,01eh,01eh,01eh,01eh,01eh,075h	; 8420  ....rstX.......u
	defb 076h,077h,078h,079h,01eh,07ah,06ah,06ah,01eh,072h,073h,07bh,00fh,00fh,00fh,00fh	; 8430  vwxy.zjj.rs{....
	defb 00fh,00fh,00fh,00fh,07ch,07dh,07dh,07ch,07dh,07dh,07dh,07dh,07dh,07dh,07dh,07dh	; 8440  ....|}}|}}}}}}}}
	defb 07dh,07dh,07dh,07dh,07dh,07dh,07dh,07dh,07dh,07ch,07dh,07eh,00fh,00fh,00fh,00fh	; 8450  }}}}}}}}}|}~....
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,07fh,080h,06ah,06ah,06ah,06ah	; 8460  ............jjjj
	defb 06ah,06ah,06ah,06ah,081h,082h,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,083h	; 8470  jjjj............
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,084h,085h,06ah,06ah,06ah,06ah	; 8480  ............jjjj
	defb 06ah,06ah,06ah,06ah,086h,087h,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,083h	; 8490  jjjj............
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,088h,089h,08ah,06ah,06ah,06ah,06ah,06ah	; 84a0  ...........jjjjj
	defb 06ah,06ah,06ah,06ah,06ah,08bh,089h,08ch,00dh,00dh,00dh,00dh,00dh,00dh,00dh,083h	; 84b0  jjjjj...........
	defb 00dh,00dh,00dh,00dh,08dh,08eh,08fh,090h,091h,092h,092h,092h,092h,092h,092h,092h	; 84c0  ................
	defb 092h,092h,092h,092h,092h,092h,092h,093h,094h,095h,096h,097h,00dh,00dh,00dh,00dh	; 84d0  ................
	defb 08dh,08eh,08fh,090h,091h,098h,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; 84e0  ................
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,099h,093h,094h,095h,096h,097h	; 84f0  ................
	defb 09ah,098h,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; 8500  ................
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,099h,09bh	; 8510  ................
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; 8520  ................
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; 8530  ................
	defb 01eh,01eh,01eh,01eh,01eh,09ch,09dh,09eh,09fh,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; 8540  ................
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a1h,0a2h,0a3h,0a4h,01eh,01eh,01eh,01eh,01eh	; 8550  ................
	defb 01eh,024h,0a5h,0a6h,0a7h,0a8h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h	; 8560  .$....6666666666
	defb 036h,036h,036h,036h,036h,036h,036h,036h,036h,030h,0a9h,0aah,0abh,0ach,0adh,01eh	; 8570  6666666660......
	defb 0aeh,0afh,0b0h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h	; 8580  ...6666666666666
	defb 036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,0b1h,0b2h,0b3h	; 8590  6666666666666...
	defb 036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h	; 85a0  6666666666666666
	defb 036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h	; 85b0  6666666666666666
	defb 036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h	; 85c0  6666666666666666
	defb 036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h	; 85d0  6666666666666666
	defb 036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h	; 85e0  6666666666666666
	defb 036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h,036h	; 85f0  6666666666666666
	defb 001h,001h,001h,001h,0b4h,0b5h,001h,001h,001h,001h,001h,001h,001h,001h,001h,0b6h	; 8600  ................
	defb 0b7h,0b8h,0b9h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 8610  ................
	defb 001h,001h,0b4h,0b5h,0bah,001h,001h,001h,001h,001h,001h,0b6h,0b7h,0b8h,0b9h,001h	; 8620  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 8630  ................
	defb 0b4h,0b5h,0bah,001h,001h,001h,001h,0b6h,0b7h,0b8h,0b9h,001h,001h,001h,001h,001h	; 8640  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 8650  ................
	defb 009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h	; 8660  ................
	defb 009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h	; 8670  ................
	defb 00ch,00ch,053h,054h,00ch,00ch,053h,054h,00ch,00ch,053h,054h,00ch,00ch,053h,054h	; 8680  ..ST..ST..ST..ST
	defb 00ch,00ch,053h,054h,00ch,00ch,053h,054h,00ch,00ch,053h,054h,00ch,00ch,053h,054h	; 8690  ..ST..ST..ST..ST
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,0bbh,0bch,0bch,0bch,0bch,0bch	; 86a0  ................
	defb 0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch	; 86b0  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,0bbh,0bch,0bch,0bch,0bch,0bch,0bch	; 86c0  ................
	defb 0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch	; 86d0  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,0bbh,0bch,0bch,0bch,0bch,0bch,0bch,0bch	; 86e0  ................
	defb 0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch	; 86f0  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,0bbh,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch	; 8700  ................
	defb 0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch	; 8710  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,0bbh,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch	; 8720  ................
	defb 0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch	; 8730  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,0bdh,0beh,00dh,0bch,0bch,0bch,0bch,0bch,0bch,0bch	; 8740  ................
	defb 0bch,0bch,0bch,011h,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch	; 8750  ................
	defb 0bch,0bch,0bch,0bch,0bch,0bch,0bfh,0c0h,0bdh,0beh,00dh,0bch,0bch,0bch,0bch,0bch	; 8760  ................
	defb 0bch,0bch,0bch,011h,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch	; 8770  ................
	defb 0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bfh,0c0h,0bdh,0beh,00dh,0bch,0bch,0bch	; 8780  ................
	defb 0bch,0bch,0bch,011h,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch	; 8790  ................
	defb 0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bfh,0c0h,0bdh,0beh,00dh,0bch	; 87a0  ................
	defb 0bch,0bch,0bch,011h,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch	; 87b0  ................
	defb 0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bfh,0c0h,0bdh,0beh	; 87c0  ................
	defb 00dh,0bch,0bch,011h,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch	; 87d0  ................
	defb 0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bfh,0c0h	; 87e0  ................
	defb 0bdh,0beh,00dh,011h,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch	; 87f0  ................
	defb 0c1h,0c2h,0c3h,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch	; 8800  ................
	defb 0bfh,0c0h,0bdh,011h,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch	; 8810  ................
	defb 01eh,0c4h,0c5h,0c6h,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch	; 8820  ................
	defb 0bch,0bch,0bfh,011h,0bdh,0beh,00dh,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch	; 8830  ................
	defb 01eh,01eh,01eh,0c7h,0c8h,0c9h,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch	; 8840  ................
	defb 0bch,0bch,0bch,011h,0bfh,0c0h,0bdh,0beh,00dh,0bch,0bch,0bch,0bch,0bch,0bch,0bch	; 8850  ................
	defb 01eh,01eh,01eh,01eh,0cah,0cbh,0c6h,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch	; 8860  ................
	defb 0bch,0bch,0bch,011h,0bch,0bch,0bfh,0c0h,0bdh,0beh,00dh,0bch,0bch,0bch,0bch,0bch	; 8870  ................
	defb 0cch,0adh,01eh,01eh,01eh,01eh,0c7h,0cdh,0c9h,0bch,0bch,0bch,0bch,0bch,0bch,0bch	; 8880  ................
	defb 0bch,0bch,0bch,011h,0bch,0bch,0bch,0bch,0bfh,0c0h,0bdh,0beh,00dh,0bch,0bch,0bch	; 8890  ................
	defb 0ceh,0cfh,0d0h,0d1h,01eh,01eh,01eh,0cah,0cbh,0d2h,0bch,0bch,0bch,0bch,0bch,0bch	; 88a0  ................
	defb 0bch,0bch,0bch,011h,0bch,0bch,0bch,0bch,0bch,0bch,0bfh,0c0h,0bdh,0beh,00dh,0bch	; 88b0  ................
	defb 036h,030h,0d3h,0d4h,0d5h,01eh,01eh,01eh,01eh,0d6h,0d7h,0d8h,0bch,0bch,0bch,0bch	; 88c0  60..............
	defb 0bch,0bch,0bch,011h,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bfh,0c0h,0bdh,0beh	; 88d0  ................
	defb 036h,030h,030h,036h,0d9h,0dah,0d1h,01eh,01eh,01eh,0dbh,0dch,0d8h,0bch,0bch,0bch	; 88e0  6006............
	defb 0bch,0bch,0bch,011h,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bfh,0c0h	; 88f0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,002h,001h,001h,001h	; 8900  ................
	defb 001h,001h,003h,004h,005h,006h,006h,006h,007h,008h,009h,00ah,00ah,00ah,00ah,00ah	; 8910  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,002h,001h,001h,001h	; 8920  ................
	defb 001h,003h,004h,005h,006h,006h,00bh,00ch,00dh,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8930  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,002h,001h,001h,001h	; 8940  ................
	defb 003h,004h,005h,006h,006h,00eh,00fh,009h,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8950  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,002h,001h,001h,003h	; 8960  ................
	defb 004h,005h,006h,006h,00eh,00fh,009h,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8970  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,002h,001h,003h,004h	; 8980  ................
	defb 005h,006h,006h,00eh,00fh,009h,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8990  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,002h,003h,004h,005h	; 89a0  ................
	defb 006h,006h,00eh,00fh,009h,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 89b0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,005h,006h	; 89c0  ................
	defb 006h,00eh,00fh,009h,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 89d0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,003h,002h,005h,006h,006h	; 89e0  ................
	defb 00eh,00fh,009h,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 89f0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,003h,004h,002h,006h,006h,00eh	; 8a00  ................
	defb 00fh,009h,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8a10  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,003h,004h,005h,010h,006h,006h,011h	; 8a20  ................
	defb 009h,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8a30  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,003h,004h,005h,006h,010h,006h,012h,013h	; 8a40  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8a50  ................
	defb 014h,014h,014h,014h,014h,014h,014h,014h,004h,005h,006h,006h,010h,015h,016h,00ah	; 8a60  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8a70  ................
	defb 017h,017h,017h,017h,017h,017h,017h,017h,018h,006h,006h,006h,010h,011h,009h,00ah	; 8a80  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8a90  ................
	defb 006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,019h,013h,00ah,00ah	; 8aa0  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8ab0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,01ah,00eh,01bh,00ah,00ah,00ah	; 8ac0  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8ad0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,01ch,01dh,01eh,01fh,00ah	; 8ae0  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8af0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,020h,021h,022h,01eh	; 8b00  ............ !".
	defb 01fh,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8b10  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,020h,021h,00ah	; 8b20  ............. !.
	defb 022h,01eh,01fh,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8b30  "...............
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,020h,021h	; 8b40  .............. !
	defb 00ah,00ah,022h,01eh,01fh,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8b50  ..".............
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,020h	; 8b60  ...............
	defb 021h,00ah,00ah,00ah,022h,01eh,01fh,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8b70  !..."...........
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 8b80  ................
	defb 020h,021h,00ah,00ah,00ah,00ah,022h,01eh,01fh,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8b90   !....".........
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 8ba0  ................
	defb 001h,020h,021h,00ah,00ah,00ah,00ah,00ah,022h,01eh,01fh,00ah,00ah,00ah,00ah,00ah	; 8bb0  . !.....".......
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 8bc0  ................
	defb 001h,001h,020h,021h,00ah,00ah,00ah,00ah,00ah,00ah,022h,01eh,01fh,00ah,00ah,00ah	; 8bd0  .. !......".....
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 8be0  ................
	defb 001h,001h,001h,020h,021h,00ah,00ah,00ah,00ah,00ah,00ah,00ah,022h,01eh,01fh,00ah	; 8bf0  ... !......."...
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8c00  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8c10  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8c20  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8c30  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8c40  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8c50  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8c60  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8c70  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8c80  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8c90  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8ca0  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8cb0  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8cc0  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8cd0  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8ce0  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8cf0  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8d00  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8d10  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8d20  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8d30  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8d40  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8d50  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8d60  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8d70  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8d80  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8d90  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8da0  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8db0  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8dc0  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8dd0  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8de0  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8df0  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8e00  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,023h,023h,023h,023h,023h,023h,023h,023h,023h,023h	; 8e10  ......##########
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 8e20  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,023h,023h,023h,023h,023h,023h,023h,023h,023h,023h	; 8e30  ......##########
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,024h,025h,026h,027h,028h,029h	; 8e40  ..........$%&'()
	defb 02ah,02bh,02ch,02dh,02eh,02fh,023h,023h,023h,023h,023h,023h,023h,023h,023h,023h	; 8e50  *+,-./##########
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,030h,025h,031h,032h,033h,033h,033h,034h,035h	; 8e60  .......0%1233345
	defb 036h,037h,033h,033h,033h,038h,039h,03ah,03bh,023h,023h,023h,023h,023h,023h,023h	; 8e70  6733389:.#######
	defb 00ah,00ah,00ah,00ah,00ah,030h,03ch,03dh,033h,033h,033h,033h,033h,033h,033h,033h	; 8e80  .....0<=33333333
	defb 033h,033h,033h,033h,033h,033h,033h,03eh,03fh,040h,03bh,023h,023h,023h,023h,023h	; 8e90  3333333>?@.#####
	defb 00ah,00ah,00ah,041h,03ch,042h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; 8ea0  ...A<B3333333333
	defb 043h,033h,033h,033h,033h,033h,033h,033h,033h,033h,044h,045h,046h,023h,023h,023h	; 8eb0  C333333333DEF###
	defb 00ah,00ah,047h,048h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; 8ec0  ..GH333333333333
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,049h,04ah,023h,023h	; 8ed0  333333333333IJ##
	defb 00ah,04bh,048h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; 8ee0  .KH3333333333333
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,049h,04ch,023h	; 8ef0  3333333333333IL#
	defb 00ah,00ah,00ah,00ah,00ah,04dh,04eh,04fh,006h,006h,006h,050h,051h,052h,001h,001h	; 8f00  .....MNO...PQR..
	defb 001h,001h,001h,002h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 8f10  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,053h,054h,055h,006h,006h,050h,051h,052h,001h	; 8f20  .......STU..PQR.
	defb 001h,001h,001h,002h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 8f30  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,04dh,056h,057h,006h,006h,050h,051h,052h	; 8f40  ........MVW..PQR
	defb 001h,001h,001h,002h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 8f50  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,04dh,056h,057h,006h,006h,050h,051h	; 8f60  .........MVW..PQ
	defb 052h,001h,001h,002h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 8f70  R...............
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,04dh,056h,057h,006h,006h,050h	; 8f80  ..........MVW..P
	defb 051h,052h,001h,002h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 8f90  QR..............
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,04dh,056h,057h,006h,006h	; 8fa0  ...........MVW..
	defb 050h,051h,052h,002h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 8fb0  PQR.............
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,04dh,056h,057h,006h	; 8fc0  ............MVW.
	defb 006h,050h,051h,002h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 8fd0  .PQ.............
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,04dh,056h,057h	; 8fe0  .............MVW
	defb 006h,006h,050h,002h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 8ff0  ..P.............
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,04dh,056h	; 9000  ..............MV
	defb 057h,006h,006h,002h,051h,052h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9010  W...QR..........
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,04dh	; 9020  ...............M
	defb 058h,006h,006h,059h,050h,051h,052h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9030  X..YPQR.........
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 9040  ................
	defb 05ah,05bh,006h,059h,006h,050h,051h,052h,001h,001h,001h,001h,001h,001h,001h,001h	; 9050  Z[.Y.PQR........
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 9060  ................
	defb 00ah,05ch,05dh,059h,006h,006h,050h,051h,014h,014h,014h,014h,014h,014h,014h,014h	; 9070  .\]Y..PQ........
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 9080  ................
	defb 00ah,04dh,058h,059h,006h,006h,006h,050h,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh	; 9090  .MXY...P^^^^^^^^
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 90a0  ................
	defb 00ah,00ah,05ah,05fh,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; 90b0  ..Z_............
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 90c0  ................
	defb 00ah,00ah,023h,060h,057h,061h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 90d0  ..#`Wa..........
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 90e0  ................
	defb 023h,062h,063h,064h,065h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 90f0  #bcde...........
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,023h,062h	; 9100  ..............#b
	defb 063h,066h,067h,068h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9110  cfgh............
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,023h,062h,063h,066h	; 9120  ............#bcf
	defb 00ah,067h,068h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9130  .gh.............
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,023h,062h,063h,066h,00ah,00ah	; 9140  ..........#bcf..
	defb 067h,068h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9150  gh..............
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,023h,062h,063h,066h,00ah,00ah,00ah,067h	; 9160  ........#bcf...g
	defb 068h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9170  h...............
	defb 00ah,00ah,00ah,00ah,00ah,00ah,023h,062h,063h,066h,00ah,00ah,00ah,00ah,067h,068h	; 9180  ......#bcf....gh
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9190  ................
	defb 00ah,00ah,00ah,00ah,023h,062h,063h,066h,00ah,00ah,00ah,00ah,00ah,067h,068h,001h	; 91a0  ....#bcf.....gh.
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 91b0  ................
	defb 00ah,00ah,023h,062h,063h,066h,00ah,00ah,00ah,00ah,00ah,00ah,067h,068h,001h,001h	; 91c0  ..#bcf......gh..
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 91d0  ................
	defb 023h,062h,063h,066h,00ah,00ah,00ah,00ah,00ah,00ah,00ah,067h,068h,001h,001h,001h	; 91e0  #bcf.......gh...
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 91f0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9200  ................
	defb 001h,001h,001h,001h,069h,06ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,06bh,06ch	; 9210  ....ij........kl
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9220  ................
	defb 001h,001h,001h,001h,001h,06dh,06ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,023h	; 9230  .....mj........#
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9240  ................
	defb 001h,001h,001h,001h,001h,001h,069h,06ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 9250  ......ij........
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9260  ................
	defb 001h,001h,001h,001h,001h,001h,001h,06dh,06ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 9270  .......mj.......
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9280  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,06dh,06ah,00ah,00ah,00ah,00ah,00ah,00ah	; 9290  ........mj......
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 92a0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,06eh,06fh,06ah,00ah,00ah,00ah,00ah,00ah	; 92b0  ........noj.....
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 92c0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,070h,071h,072h,06ah,00ah,00ah,00ah,00ah	; 92d0  ........pqrj....
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 92e0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,070h,071h,072h,06ah,00ah,00ah,00ah	; 92f0  .........pqrj...
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9300  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,070h,071h,073h,06ah,00ah,00ah	; 9310  ..........pqsj..
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9320  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,070h,074h,06dh,06ah,00ah	; 9330  ...........ptmj.
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9340  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,06dh,06ah	; 9350  ..............mj
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9360  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,06dh	; 9370  ...............m
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9380  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9390  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 93a0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 93b0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 93c0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 93d0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 93e0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 93f0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9400  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9410  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9420  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9430  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9440  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9450  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9460  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9470  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9480  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9490  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 94a0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 94b0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 94c0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 94d0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 94e0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 94f0  ................
	defb 075h,076h,077h,078h,079h,033h,033h,033h,033h,033h,033h,033h,033h,033h,07ah,07bh	; 9500  uvwxy333333333z{
	defb 07ch,07dh,033h,033h,033h,033h,033h,033h,033h,033h,033h,07eh,07fh,080h,081h,082h	; 9510  |}333333333~....
	defb 083h,084h,085h,086h,087h,033h,033h,033h,033h,033h,033h,033h,033h,033h,088h,089h	; 9520  .....333333333..
	defb 08ah,08bh,033h,033h,033h,033h,033h,033h,033h,033h,033h,08ch,08dh,08eh,08fh,090h	; 9530  ..333333333.....
	defb 091h,092h,093h,094h,095h,096h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; 9540  ......3333333333
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,097h,098h,099h,09ah,09bh,09ch	; 9550  3333333333......
	defb 00ah,00ah,09dh,00ah,022h,09eh,09fh,096h,033h,033h,033h,033h,033h,033h,033h,033h	; 9560  ...."...33333333
	defb 033h,033h,033h,033h,033h,033h,033h,033h,097h,0a0h,0a1h,0a2h,0a3h,0a4h,00ah,00ah	; 9570  33333333........
	defb 00ah,00ah,00ah,00ah,00ah,00ah,022h,09eh,09fh,0a5h,033h,033h,033h,033h,033h,033h	; 9580  ......"...333333
	defb 033h,033h,033h,033h,033h,033h,097h,0a0h,0a6h,0a2h,0a3h,00ah,00ah,00ah,00ah,00ah	; 9590  333333..........
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,022h,09eh,09fh,0a5h,033h,033h,0a7h,033h	; 95a0  ........"...33.3
	defb 033h,033h,033h,033h,097h,0a8h,0a9h,0aah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 95b0  3333............
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,022h,09eh,09fh,0a5h,033h,033h	; 95c0  .........."...33
	defb 033h,033h,097h,0a8h,0a9h,0aah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 95d0  33..............
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,022h,09eh,0abh,0ach	; 95e0  ............"...
	defb 0adh,0aeh,0afh,066h,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 95f0  ...f............
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,0b0h,0b1h,0b2h	; 9600  ................
	defb 0b3h,0b4h,0b5h,023h,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 9610  ...#............
	defb 0b6h,0b7h,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,0b8h,0b9h	; 9620  ................
	defb 0bah,0bbh,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,0b6h,0b7h	; 9630  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 9640  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 9650  ................
	defb 0bch,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 9660  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,0bdh	; 9670  ................
	defb 069h,0bch,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 9680  i...............
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,0bdh,0beh	; 9690  ................
	defb 001h,069h,0bch,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 96a0  .i..............
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,0bdh,0beh,001h	; 96b0  ................
	defb 001h,001h,069h,0bch,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 96c0  ..i.............
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,0bdh,0beh,001h,001h	; 96d0  ................
	defb 001h,001h,001h,069h,0bch,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 96e0  ...i............
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,0bdh,0beh,001h,001h,001h	; 96f0  ................
	defb 001h,001h,001h,001h,069h,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh	; 9700  ....i...........
	defb 0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0beh,001h,001h,001h,001h	; 9710  ................
	defb 001h,001h,001h,001h,001h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; 9720  ................
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,001h,001h,001h,001h,001h	; 9730  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9740  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9750  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9760  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9770  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9780  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9790  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 97a0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 97b0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 97c0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 97d0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 97e0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 97f0  ................
	defb 0c1h,0c2h,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,0c3h,0beh,001h,001h,001h,001h	; 9800  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9810  ................
	defb 023h,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,0c3h,0c4h,001h,001h,001h,001h,001h	; 9820  #...............
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9830  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,0c3h,0beh,001h,001h,001h,001h,001h,001h	; 9840  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9850  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,0c3h,0c4h,001h,001h,001h,001h,001h,001h,001h	; 9860  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9870  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,0c3h,0c4h,001h,001h,001h,001h,001h,001h,001h,001h	; 9880  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9890  ................
	defb 00ah,00ah,00ah,00ah,00ah,0c3h,0c5h,0c6h,001h,001h,001h,001h,001h,001h,001h,001h	; 98a0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 98b0  ................
	defb 00ah,00ah,00ah,00ah,0c3h,0c7h,0c8h,0c9h,001h,001h,001h,001h,001h,001h,001h,001h	; 98c0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 98d0  ................
	defb 00ah,00ah,00ah,0c3h,0c7h,0c8h,0c9h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 98e0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 98f0  ................
	defb 00ah,00ah,0c3h,0cah,0c8h,0c9h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9900  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9910  ................
	defb 00ah,0c3h,0c4h,0cbh,0c9h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9920  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9930  ................
	defb 0c3h,0c4h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9940  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9950  ................
	defb 0c4h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9960  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9970  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9980  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9990  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 99a0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 99b0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 99c0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 99d0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 99e0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 99f0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9a00  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9a10  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9a20  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9a30  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9a40  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9a50  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9a60  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9a70  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9a80  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9a90  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9aa0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9ab0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9ac0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9ad0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9ae0  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9af0  ................

; ----------------------------------------------------------------------
; DATOS mapa_cerca: El fondo de la vista del bateador: 27 filas de 32 casillas
;   0x9b00..0x9e60  (864 bytes)
DATA_mapa_cerca:
	defb 0aeh,0aeh,0afh,0b0h,0b1h,0b2h,0b3h,002h,001h,001h,001h,001h,001h,001h,001h,001h	; 9b00  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,004h,0b4h,0b5h,0b6h,0b7h,0b8h,0aeh,0aeh	; 9b10  ................
	defb 0b9h,0bah,0bbh,001h,001h,001h,001h,002h,001h,001h,001h,001h,001h,001h,0bch,0bdh	; 9b20  ................
	defb 0beh,0bfh,001h,001h,001h,001h,001h,001h,004h,001h,001h,001h,001h,0c0h,0c1h,0c2h	; 9b30  ................
	defb 0c3h,001h,001h,001h,001h,001h,001h,002h,001h,001h,001h,001h,001h,001h,001h,0c4h	; 9b40  ................
	defb 0c5h,003h,001h,003h,003h,003h,003h,003h,007h,003h,003h,003h,001h,001h,003h,0c6h	; 9b50  ................
	defb 001h,001h,001h,001h,001h,001h,001h,002h,001h,001h,001h,001h,001h,001h,001h,001h	; 9b60  ................
	defb 001h,003h,001h,001h,001h,001h,001h,001h,004h,001h,001h,001h,001h,001h,001h,001h	; 9b70  ................
	defb 001h,001h,005h,006h,001h,001h,001h,002h,001h,001h,001h,001h,001h,001h,001h,001h	; 9b80  ................
	defb 001h,003h,003h,003h,003h,003h,003h,003h,007h,003h,003h,003h,008h,009h,003h,001h	; 9b90  ................
	defb 00ah,00bh,00ch,00dh,00eh,00fh,001h,002h,001h,001h,001h,001h,010h,011h,012h,013h	; 9ba0  ................
	defb 014h,015h,016h,017h,003h,003h,003h,003h,007h,003h,018h,019h,01ah,01bh,01ch,01dh	; 9bb0  ................
	defb 01eh,01fh,020h,021h,022h,023h,001h,002h,001h,001h,001h,001h,024h,025h,026h,027h	; 9bc0  .. !"#......$%&'
	defb 028h,029h,02ah,02bh,003h,003h,003h,003h,007h,003h,02ch,022h,02dh,02eh,02fh,030h	; 9bd0  ()*+......,"-./0
	defb 031h,032h,01eh,033h,034h,035h,001h,002h,001h,001h,001h,001h,036h,037h,038h,039h	; 9be0  12.345......6789
	defb 03ah,03bh,03ch,001h,001h,003h,003h,003h,007h,003h,03dh,03eh,03fh,030h,040h,041h	; 9bf0  :.<.......=>?0@A
	defb 042h,043h,031h,044h,045h,046h,001h,002h,001h,001h,001h,001h,001h,001h,001h,001h	; 9c00  BC1DEF..........
	defb 001h,001h,001h,001h,001h,003h,003h,003h,007h,003h,047h,048h,049h,041h,04ah,04bh	; 9c10  ..........GHIAJK
	defb 04ch,04dh,04eh,04fh,050h,051h,052h,053h,001h,001h,001h,001h,001h,001h,001h,001h	; 9c20  LMNOPQRS........
	defb 001h,001h,001h,001h,001h,001h,001h,003h,054h,055h,04bh,056h,057h,04bh,058h,058h	; 9c30  ........TUKVWKXX
	defb 059h,05ah,05ah,05ah,05ah,05bh,001h,05ch,001h,001h,001h,001h,001h,001h,001h,001h	; 9c40  YZZZZ[.\........
	defb 001h,001h,001h,001h,001h,001h,001h,001h,004h,056h,05dh,04bh,001h,001h,05eh,05fh	; 9c50  .........V]K..^_
	defb 059h,05ah,05ah,05ah,05ah,05bh,001h,002h,001h,001h,001h,001h,001h,001h,001h,001h	; 9c60  YZZZZ[..........
	defb 001h,001h,001h,001h,001h,001h,001h,001h,060h,04bh,001h,001h,001h,001h,061h,062h	; 9c70  ........`K....ab
	defb 059h,05ah,05ah,05ah,05ah,05bh,001h,002h,001h,001h,001h,001h,001h,001h,001h,001h	; 9c80  YZZZZ[..........
	defb 001h,001h,001h,001h,001h,001h,001h,001h,004h,001h,001h,001h,001h,001h,001h,001h	; 9c90  ................
	defb 063h,064h,065h,065h,066h,067h,001h,002h,001h,001h,001h,001h,001h,001h,001h,001h	; 9ca0  cdeefg..........
	defb 001h,001h,001h,001h,001h,001h,001h,001h,004h,001h,001h,001h,001h,001h,001h,001h	; 9cb0  ................
	defb 059h,05ah,05ah,05ah,05ah,05bh,001h,002h,001h,001h,001h,001h,001h,001h,001h,001h	; 9cc0  YZZZZ[..........
	defb 001h,001h,001h,001h,001h,001h,001h,001h,004h,001h,001h,001h,001h,001h,001h,001h	; 9cd0  ................
	defb 059h,05ah,05ah,05ah,05ah,05bh,001h,002h,001h,001h,001h,001h,001h,001h,001h,001h	; 9ce0  YZZZZ[..........
	defb 001h,001h,001h,001h,001h,001h,001h,001h,004h,001h,001h,001h,001h,001h,001h,001h	; 9cf0  ................
	defb 059h,05ah,05ah,05ah,05ah,05bh,001h,002h,001h,001h,068h,069h,06ah,06bh,06ch,06ch	; 9d00  YZZZZ[....hijkll
	defb 06dh,06dh,06ch,06eh,06fh,070h,001h,001h,004h,001h,001h,001h,001h,001h,001h,001h	; 9d10  mmlnop..........
	defb 071h,072h,073h,073h,074h,075h,001h,076h,077h,078h,079h,022h,022h,022h,022h,022h	; 9d20  qrsstu.vwxy"""""
	defb 022h,022h,022h,022h,022h,07ah,07bh,07ch,004h,001h,001h,001h,001h,001h,001h,001h	; 9d30  """""z{|........
	defb 07dh,07dh,07dh,07dh,07dh,07dh,07dh,07eh,07fh,080h,081h,022h,022h,022h,022h,022h	; 9d40  }}}}}}}~..."""""
	defb 022h,022h,022h,022h,022h,082h,083h,084h,085h,07dh,07dh,07dh,07dh,07dh,07dh,07dh	; 9d50  """""....}}}}}}}
	defb 05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah,022h,032h,07fh,080h,081h,022h,022h,022h	; 9d60  ZZZZZZZZ"2..."""
	defb 022h,022h,022h,082h,083h,084h,040h,022h,05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah	; 9d70  """...@"ZZZZZZZZ
	defb 05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah,022h,022h,086h,087h,088h,089h,08ah,022h	; 9d80  ZZZZZZZZ""....."
	defb 022h,08bh,08ch,08dh,08eh,08fh,022h,022h,05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah	; 9d90  ".....""ZZZZZZZZ
	defb 05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah,022h,082h,090h,022h,022h,022h,091h,092h	; 9da0  ZZZZZZZZ".."""..
	defb 093h,094h,022h,022h,022h,095h,081h,022h,05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah	; 9db0  ..""".."ZZZZZZZZ
	defb 05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah,022h,096h,097h,098h,099h,022h,09ah,09bh	; 9dc0  ZZZZZZZZ"...."..
	defb 09ch,09ah,022h,09dh,09eh,09fh,0a0h,022h,05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah	; 9dd0  .."...."ZZZZZZZZ
	defb 05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah,082h,090h,022h,0a1h,0a2h,022h,09ah,022h	; 9de0  ZZZZZZZZ..".."."
	defb 022h,09ah,022h,0a3h,0a4h,022h,095h,081h,05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah	; 9df0  ".".."..ZZZZZZZZ
	defb 05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah,096h,097h,022h,0a5h,0a6h,022h,094h,022h	; 9e00  ZZZZZZZZ..".."."
	defb 022h,091h,022h,0a7h,0a8h,022h,09fh,0a0h,05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah	; 9e10  ".".."..ZZZZZZZZ
	defb 05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah,0a9h,022h,022h,022h,022h,022h,094h,022h	; 9e20  ZZZZZZZZ."""""."
	defb 022h,091h,022h,022h,022h,022h,022h,0aah,05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah	; 9e30  ".""""".ZZZZZZZZ
	defb 05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah,022h,022h,022h,022h,022h,022h,094h,022h	; 9e40  ZZZZZZZZ""""""."
	defb 022h,091h,022h,022h,022h,022h,022h,022h,05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah	; 9e50  ".""""""ZZZZZZZZ

; ======================================================================
; CODIGO 0x9e60..0xa34f  (1263 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== ENTRADAS DEL SONIDO =====
; ----------------------------------------------------------------------
s_empieza:		; Busca los chips y calla
	jp s_busca		;9e60   ; s_busca: Que chip hay, y a prepararlo
s_cuadro:		; Un cuadro de sonido
	jp cuadro		;9e63   ; cuadro: Las nueve voces y, al final, lo que haya cambiado a los chips
s_toca:		; A = sonido
	jp pide		;9e66   ; pide: Toca el sonido A sin tocar los registros de quien llama
s_calla:		; Para todas las voces
	jp calla_todo		;9e69   ; calla_todo: Las nueve voces paradas y los chips callados
s_pausa:		; Pausa
	jp pide_AC93		;9e6c   ; pide_AC93
s_sigue:		; Sigue
	jp pide_AC99		;9e6f   ; pide_AC99
s_busca:		; Que chip hay, y a prepararlo
	sub a			;9e72
	call busca_chips		;9e73   ; busca_chips: Primero MSX-AUDIO, luego MSX-MUSIC
	jp prepara		;9e76   ; prepara: Apunta que chip hay y lo deja en su sitio

; ----------------------------------------------------------------------
; ===== UN CUADRO =====
; ----------------------------------------------------------------------
cuadro:		; Las nueve voces y, al final, lo que haya cambiado a los chips
	call calla_chips		;9e79   ; calla_chips: Mezclador cerrado y volumenes a cero
	ld hl,0d803h		;9e7c   ; 0xD803 marcas del sonido: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	bit 2,(hl)		;9e7f   ; ya dentro
	ret nz			;9e81
	set 2,(hl)		;9e82   ; ya dentro
	bit 0,(hl)		;9e84   ; bit 0: todas las voces como repetidas, siguen por donde iban
	jp z,cuadro_voces		;9e86   ; cuadro_voces: En pausa, o si suena la voz 8, solo ella
	res 0,(hl)		;9e89   ; ya no: piden pausa
	push hl			;9e8b
	sub a			;9e8c
	di			;9e8d
	call pon_sonido		;9e8e   ; pon_sonido: Reparte las voces del sonido A
	ld hl,0d868h		;9e91   ; 0xD868 voz 0: marcas, 2
	ld de,00026h		;9e94   ; 0x26 bytes por ficha
	ld b,009h		;9e97
cuadro_9E99:
	set 1,(hl)		;9e99
	add hl,de			;9e9b   ; a la ficha siguiente
	djnz cuadro_9E99		;9e9c   ; cuadro_9E99
	ei			;9e9e
	pop hl			;9e9f
	jr cuadro_voces		;9ea0   ; cuadro_voces: En pausa, o si suena la voz 8, solo ella
cuadro_sola:		; Solo la voz 8
	ld b,001h		;9ea2
	ld ix,0d98ch		;9ea4   ; 0xD98C voz 8, la que calla a las demas
	jr voz		;9ea8   ; voz: Una voz, si esta en marcha
cuadro_voces:		; En pausa, o si suena la voz 8, solo ella
	bit 1,(hl)		;9eaa
	jr nz,cuadro_sola		;9eac   ; cuadro_sola: Solo la voz 8
	ld a,(0d98ch)		;9eae   ; 0xD98C voz 8, la que calla a las demas
	and a			;9eb1
	jr nz,cuadro_sola		;9eb2   ; cuadro_sola: Solo la voz 8
	ld b,008h		;9eb4
	ld ix,0d85ch		;9eb6   ; 0xD85C voz 0
voz:		; Una voz, si esta en marcha
	ld a,(ix+000h)		;9eba   ; +0x00 que suena: 0 tono, 1 ruido, 2 no toca el volumen, 3 la nota es el ruido, 4 ligada, 5 reinicia
	and a			;9ebd
	jp z,voz_siguiente		;9ebe   ; voz_siguiente: La ficha siguiente, 0x26 bytes mas alla
	ld d,a			;9ec1
	ld e,(ix+00bh)		;9ec2   ; +0x0B marcas
	ld c,(ix+00ch)		;9ec5   ; +0x0C marcas, 2
	exx			;9ec8   ; el otro juego de registros: D que suena, E y C marcas
	ld a,(ix+005h)		;9ec9   ; +0x05 velocidad: lo que se suma por cuadro
	and a			;9ecc   ; velocidad 0: una cuenta por cuadro
	jr z,voz_avanza		;9ecd   ; voz_avanza: Un tiempo mas de la nota
	add a,(ix+00fh)		;9ecf   ; +0x0F cuenta de la velocidad
	ld (ix+00fh),a		;9ed2   ; la cuenta se pasa de 255: avanza la nota
	jr nc,voz_volumen		;9ed5   ; voz_volumen: Con envolvente o el volumen tal cual
voz_avanza:		; Un tiempo mas de la nota
	ld b,(ix+00dh)		;9ed7   ; +0x0D cuadros de la nota
	exx			;9eda   ; a las marcas
	bit 2,e		;9edb   ; ya cortada
	exx			;9edd   ; y de vuelta
	jr z,voz_tiempo		;9ede   ; voz_tiempo: Al acabar la nota, la orden siguiente
	ld a,(ix+015h)		;9ee0   ; el corte: positivo, tiempos antes del final
	and a			;9ee3
	jr z,voz_tiempo		;9ee4   ; voz_tiempo: Al acabar la nota, la orden siguiente
	jp m,voz_corte		;9ee6   ; voz_corte: Negativo
	add a,b			;9ee9
	jr c,voz_suelta		;9eea   ; voz_suelta: Suelta la nota
	cp (ix+00eh)		;9eec   ; +0x0E lo que dura la nota
	jr c,voz_tiempo		;9eef   ; voz_tiempo: Al acabar la nota, la orden siguiente
	jp voz_suelta		;9ef1   ; voz_suelta: Suelta la nota
voz_corte:		; Negativo: tiempos desde el principio
	and 07fh		;9ef4
	cp b			;9ef6
	jr z,voz_suelta		;9ef7   ; voz_suelta: Suelta la nota
	jr nc,voz_tiempo		;9ef9   ; voz_tiempo: Al acabar la nota, la orden siguiente
voz_suelta:		; Suelta la nota
	exx			;9efb   ; cambia de registros
	res 2,e		;9efc   ; ya no: nota soltada
	ld (ix+00bh),e		;9efe   ; +0x0B marcas
	exx			;9f01   ; cambia de registros
voz_tiempo:		; Al acabar la nota, la orden siguiente
	inc b			;9f02
	ld (ix+00dh),b		;9f03   ; +0x0D cuadros de la nota
	ld a,b			;9f06
	cp (ix+00eh)		;9f07   ; +0x0E lo que dura la nota
	call z,lee		;9f0a   ; lee: La orden siguiente
voz_volumen:		; Con envolvente o el volumen tal cual
	ld a,(ix+002h)		;9f0d   ; +0x02 envolvente
	add a,a			;9f10   ; x2
	jp nz,voz_envolvente		;9f11   ; voz_envolvente: Con envolvente
	ld a,(ix+001h)		;9f14   ; +0x01 volumen
	ld (0d85bh),a		;9f17   ; 0xD85B volumen de esta voz
	jp voz_envolvente_9F20		;9f1a   ; voz_envolvente_9F20
voz_envolvente:		; Con envolvente
	call envolvente		;9f1d   ; envolvente: El volumen de este cuadro
voz_envolvente_9F20:
	exx			;9f20   ; a las marcas
	bit 0,c		;9f21
	exx			;9f23   ; y de vuelta
	call nz,portamento		;9f24   ; portamento: el periodo se acerca al de la nota
voz_vibrato:		; Vibrato, ruido y deslizado
	ld a,(ix+003h)		;9f27   ; +0x03 vibrato
	and 03fh		;9f2a
	add a,a			;9f2c   ; x2
	call nz,vibrato		;9f2d   ; vibrato: Lo que se suma al periodo este cuadro
	exx			;9f30   ; a las marcas
	bit 1,d		;9f31   ; ¿suena ruido?
	exx			;9f33   ; y de vuelta
	call nz,ruido_cambia		;9f34   ; ruido_cambia: El ruido cambia por cuadro
	exx			;9f37   ; a las marcas
	bit 7,e		;9f38   ; ¿desliza?
	exx			;9f3a   ; y de vuelta
	call nz,desliza		;9f3b   ; desliza: Pasa de una nota a otra
	call voz_chip		;9f3e   ; voz_chip: El tono y el volumen de la voz, al canal que le toca
	exx			;9f41   ; cambia de registros
	bit 5,e		;9f42   ; ¿va bajando el volumen?
	jp z,voz_guarda		;9f44   ; ¿va bajando el volumen?
	ld a,(ix+018h)		;9f47   ; +0x18 bajada de volumen: paso
	add a,(ix+019h)		;9f4a   ; +0x19 bajada de volumen: cuenta
	ld (ix+019h),a		;9f4d   ; cuando se pasa de 255, un punto menos
	jr nc,voz_guarda		;9f50   ; voz_guarda: Guarda sus marcas
	ld a,(ix+001h)		;9f52   ; +0x01 volumen
	cp (ix+01ah)		;9f55   ; +0x1A bajada de volumen: hasta
	jp nz,voz_baja		;9f58   ; voz_baja: Un punto menos
	set 1,e		;9f5b   ; ha llegado al volumen
	jp voz_guarda		;9f5d   ; voz_guarda: Guarda sus marcas
voz_baja:		; Un punto menos
	res 1,e		;9f60   ; ya no: ha llegado al volumen
	ld a,(ix+001h)		;9f62   ; +0x01 volumen
	dec a			;9f65
	bit 4,e		;9f66
	jr nz,voz_baja_9F6C		;9f68   ; voz_baja_9F6C
	add a,002h		;9f6a
voz_baja_9F6C:
	ld (ix+001h),a		;9f6c   ; +0x01 volumen
voz_guarda:		; Guarda sus marcas
	ld (ix+00bh),e		;9f6f   ; +0x0B marcas
voz_siguiente:		; La ficha siguiente, 0x26 bytes mas alla
	ld a,(0d803h)		;9f72   ; 0xD803 marcas del sonido: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	and 03fh		;9f75   ; ya no hay notas nuevas
	ld (0d803h),a		;9f77   ; 0xD803 marcas del sonido: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	ld de,00026h		;9f7a   ; 0x26 bytes por ficha
	add ix,de		;9f7d
	dec b			;9f7f
	jp nz,voz		;9f80   ; voz: Una voz, si esta en marcha
	ld hl,0d803h		;9f83   ; 0xD803 marcas del sonido: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	bit 5,a		;9f86   ; ¿hay un fundido de todas las voces?
	jr z,voz_siguiente_9FB1		;9f88   ; voz_siguiente_9FB1
	ld de,(0d810h)		;9f8a   ; D810 cuenta y D811 volumen al que va; D80F, la rapidez
	ld a,(0d80fh)		;9f8e   ; 0xD80F fundido: rapidez
	add a,e			;9f91
	ld (0d810h),a		;9f92   ; 0xD810 fundido: cuenta
	jr nc,voz_siguiente_9FB1		;9f95   ; voz_siguiente_9FB1
	ld a,(0d812h)		;9f97   ; 0xD812 fundido: volumen
	cp d			;9f9a
	jr z,voz_siguiente_9FB1		;9f9b   ; voz_siguiente_9FB1
	bit 4,(hl)		;9f9d   ; bit 4: hacia arriba
	jr nz,voz_siguiente_9FAD		;9f9f   ; voz_siguiente_9FAD
	inc a			;9fa1
	ld (0d812h),a		;9fa2   ; 0xD812 fundido: volumen
	cp d			;9fa5
	jr nz,voz_siguiente_9FB1		;9fa6   ; voz_siguiente_9FB1
	call funde_quita		;9fa8   ; ha llegado: deja de fundir
	jr voz_siguiente_9FB1		;9fab   ; voz_siguiente_9FB1
voz_siguiente_9FAD:
	dec a			;9fad   ; hacia abajo
	ld (0d812h),a		;9fae   ; 0xD812 fundido: volumen
voz_siguiente_9FB1:
	ld hl,0d803h		;9fb1   ; 0xD803 marcas del sonido: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	res 2,(hl)		;9fb4   ; ya se puede volver a entrar

; ----------------------------------------------------------------------
; ===== A LOS CHIPS =====
; ----------------------------------------------------------------------
a_los_chips:		; Manda solo lo que ha cambiado
	ld a,(0d859h)		;9fb6   ; 0xD859 que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;9fb9   ; sin FM, solo el PSG
	jp p,psg		;9fba   ; psg: Los once registros del PSG, siempre
	ld bc,0b075h		;9fbd
	bit 5,a		;9fc0   ; ¿MSX-AUDIO o MSX-MUSIC?
	jp z,music		;9fc2   ; music: El instrumento propio, si ha cambiado
	push bc			;9fc5   ; MSX-AUDIO, por los puertos 0xC0 y 0xC1
	ld d,000h		;9fc6
	ld e,000h		;9fc8
	ld ix,0d813h		;9fca   ; 0xD813 FM: tono, bajo (9 canales)
	exx			;9fce   ; cambia de registros
	ld de,0d842h		;9fcf   ; 0xD842 FM: lo ultimo mandado
	ld hl,0d84bh		;9fd2   ; 0xD84B FM: el volumen mandado
	ld b,006h		;9fd5   ; seis canales y tambores, o nueve
	bit 6,a		;9fd7   ; sin tambores
	jr z,a_los_chips_9FDD		;9fd9   ; a_los_chips_9FDD
	ld b,009h		;9fdb
a_los_chips_9FDD:
	exx			;9fdd   ; cambia de registros
audio_canal:		; Un canal del MSX-AUDIO
	ld a,(ix+01bh)		;9fde   ; +0x1B instrumento
	ld l,a			;9fe1
	ld h,000h		;9fe2
	add hl,hl			;9fe4   ; x2
	add hl,hl			;9fe5   ; x4
	add hl,hl			;9fe6   ; 8 bytes por instrumento
	pop bc			;9fe7
	push bc			;9fe8
	add hl,bc			;9fe9
	push hl			;9fea
	pop iy		;9feb
	cp (ix+024h)		;9fed   ; ¿es el que ya tiene?
	jp z,audio_volumen		;9ff0   ; audio_volumen: El volumen, en el nivel de la portadora
	ld (ix+024h),a		;9ff3   ; +0x24 instrumento mandado
	ld a,e			;9ff6
	or 020h		;9ff7   ; registros 0x20: multiplicador
	out (0c0h),a		;9ff9   ; registro del MSX-AUDIO
	ld a,(iy+000h)		;9ffb   ; +0x00 instrumento: byte 0
	out (0c1h),a		;9ffe   ; su valor
	call espera_chip		;a000   ; una espera
	ld a,e			;a003
	or 020h		;a004
	add a,003h		;a006
	out (0c0h),a		;a008   ; registro del MSX-AUDIO
	ld a,(iy+001h)		;a00a   ; +0x01 instrumento: byte 1
	out (0c1h),a		;a00d   ; su valor
	call espera_corta		;a00f   ; espera_corta: Solo la llamada y el `ret`
	bit 5,(iy+003h)		;a012   ; +0x03 instrumento: byte 3
	jp nz,audio_canal_A028		;a016   ; audio_canal_A028
	ld a,e			;a019   ; registros 0x40: nivel
	or 040h		;a01a
	out (0c0h),a		;a01c   ; registro del MSX-AUDIO
	ld a,(iy+002h)		;a01e   ; +0x02 instrumento: byte 2
	out (0c1h),a		;a021   ; su valor
	call espera_chip		;a023   ; espera_chip: Pierde tiempo entre escrituras
	add a,000h		;a026
audio_canal_A028:
	ld a,e			;a028
	or 060h		;a029   ; registros 0x60: ataque y caida
	out (0c0h),a		;a02b   ; registro del MSX-AUDIO
	ld a,(iy+004h)		;a02d   ; +0x04 instrumento: byte 4
	out (0c1h),a		;a030   ; su valor
	call espera_chip		;a032   ; espera_chip: Pierde tiempo entre escrituras
	ld a,e			;a035
	or 060h		;a036
	add a,003h		;a038
	out (0c0h),a		;a03a   ; registro del MSX-AUDIO
	ld a,(iy+005h)		;a03c   ; +0x05 instrumento: byte 5
	out (0c1h),a		;a03f   ; su valor
	call espera_chip		;a041   ; espera_chip: Pierde tiempo entre escrituras
	ld a,e			;a044
	or 080h		;a045   ; registros 0x80: sostenido
	add a,000h		;a047
	out (0c0h),a		;a049   ; registro del MSX-AUDIO
	ld a,(iy+006h)		;a04b   ; +0x06 instrumento: byte 6
	out (0c1h),a		;a04e   ; su valor
	bit 5,(ix+009h)		;a050   ; si la nota se sostiene, caida lenta
	ld a,(iy+007h)		;a054   ; +0x07 instrumento: byte 7
	jp z,audio_rel		;a057   ; audio_rel: La caida de la portadora
	and 0f0h		;a05a
	or 005h		;a05c
audio_rel:		; La caida de la portadora
	ld b,a			;a05e
	ld a,e			;a05f
	or 080h		;a060
	add a,003h		;a062
	out (0c0h),a		;a064   ; registro del MSX-AUDIO
	ld a,b			;a066
	out (0c1h),a		;a067   ; su valor
	ld a,(iy+003h)		;a069   ; +0x03 instrumento: byte 3
	add a,a			;a06c   ; x2
	bit 6,a		;a06d
	jr z,audio_rel_A073		;a06f   ; audio_rel_A073
	or 001h		;a071
audio_rel_A073:
	and 00fh		;a073
	ld b,a			;a075
	ld a,d			;a076
	or 0c0h		;a077   ; registro 0xC0: realimentacion
	out (0c0h),a		;a079   ; registro del MSX-AUDIO
	ld a,b			;a07b
	out (0c1h),a		;a07c   ; su valor
	nop			;a07e   ; tiempo
	and 000h		;a07f
audio_volumen:		; El volumen, en el nivel de la portadora
	ld a,(ix+009h)		;a081   ; +0x09 tono, alto, y tecla
	and a			;a084
	jr nz,audio_nivel		;a085   ; audio_nivel: De 4 bits a los 6 del chip
	exx			;a087   ; cambia de registros
	cp (hl)			;a088
	jp z,audio_otro		;a089   ; audio_otro: El canal siguiente
	exx			;a08c   ; cambia de registros
	ld (ix+012h),00fh		;a08d   ; +0x12 volumen
audio_nivel:		; De 4 bits a los 6 del chip
	ld a,e			;a091
	or 040h		;a092
	add a,003h		;a094
	out (0c0h),a		;a096   ; registro del MSX-AUDIO
	ld a,(ix+012h)		;a098   ; +0x12 volumen
	add a,a			;a09b   ; x2
	add a,a			;a09c   ; x4
	cp 03ch		;a09d
	jr nz,audio_suma		;a09f   ; audio_suma: Con la escala del instrumento
	add a,003h		;a0a1
audio_suma:		; Con la escala del instrumento
	ld c,a			;a0a3
	ld a,(iy+003h)		;a0a4   ; +0x03 instrumento: byte 3
	and 0c0h		;a0a7
	or c			;a0a9
	out (0c1h),a		;a0aa   ; su valor
	bit 5,(iy+003h)		;a0ac   ; en paralelo, tambien el otro operador
	jp z,audio_tono		;a0b0   ; audio_tono: El tono
	ld a,(iy+002h)		;a0b3   ; +0x02 instrumento: byte 2
	and 0c0h		;a0b6
	or c			;a0b8
	ld c,a			;a0b9
	ld a,e			;a0ba
	or 040h		;a0bb
	out (0c0h),a		;a0bd   ; registro del MSX-AUDIO
	ld a,c			;a0bf
	out (0c1h),a		;a0c0   ; su valor
	push hl			;a0c2
	pop hl			;a0c3
	bit 0,a		;a0c4   ; tiempo
audio_tono:		; El tono
	ld a,(ix+000h)		;a0c6   ; +0x00 tono, bajo
	ld b,(ix+009h)		;a0c9   ; +0x09 tono, alto, y tecla
	add a,a			;a0cc   ; x2
	rl b		;a0cd
	jp nc,audio_tecla		;a0cf   ; audio_tecla: Registros 0xB0
	ld c,a			;a0d2
	exx			;a0d3   ; cambia de registros
	ex de,hl			;a0d4
	cp (hl)			;a0d5
	ld (hl),a			;a0d6
	ex de,hl			;a0d7
	exx			;a0d8   ; cambia de registros
	jp z,audio_tecla		;a0d9   ; audio_tecla: Registros 0xB0
	ld a,d			;a0dc
	or 0a0h		;a0dd   ; registros 0xA0: tono, bajo
	out (0c0h),a		;a0df   ; registro del MSX-AUDIO
	ld a,c			;a0e1
	out (0c1h),a		;a0e2   ; su valor
	bit 0,a		;a0e4   ; tiempo
	bit 0,a		;a0e6   ; tiempo
	and 000h		;a0e8
audio_tecla:		; Registros 0xB0: tono alto y tecla
	ld a,b			;a0ea
	exx			;a0eb   ; cambia de registros
	cp (hl)			;a0ec
	jp z,audio_otro		;a0ed   ; audio_otro: El canal siguiente
	exx			;a0f0   ; cambia de registros
	ld a,d			;a0f1
	or 0b0h		;a0f2
	out (0c0h),a		;a0f4   ; registro del MSX-AUDIO
	ld a,b			;a0f6
	bit 7,a		;a0f7
	jp z,audio_sigue		;a0f9   ; audio_sigue: Sin volver a pulsar
	and 0dfh		;a0fc   ; primero suelta la tecla
	out (0c1h),a		;a0fe   ; su valor
	and 040h		;a100
	ld a,(iy+007h)		;a102   ; +0x07 instrumento: byte 7
	jr z,audio_pulsa		;a105   ; audio_pulsa: Y la vuelve a pulsar
	and 0f0h		;a107
	or 005h		;a109
audio_pulsa:		; Y la vuelve a pulsar
	ld c,a			;a10b
	ld a,b			;a10c
	and 03fh		;a10d
	exx			;a10f   ; cambia de registros
	ld (hl),a			;a110
	out (0c1h),a		;a111   ; su valor
	exx			;a113   ; cambia de registros
	ld a,e			;a114
	or 080h		;a115
	add a,003h		;a117
	call espera_corta		;a119   ; espera_corta: Solo la llamada y el `ret`
	bit 0,a		;a11c   ; tiempo
	and 0ffh		;a11e   ; no hace nada: pierde tiempo
	out (0c0h),a		;a120   ; registro del MSX-AUDIO
	ld a,c			;a122
	out (0c1h),a		;a123   ; su valor
	nop			;a125   ; tiempo
	exx			;a126   ; cambia de registros
	jp audio_otro		;a127   ; audio_otro: El canal siguiente
audio_sigue:		; Sin volver a pulsar
	out (0c1h),a		;a12a   ; su valor
	and 03fh		;a12c
	exx			;a12e   ; cambia de registros
	ld (hl),a			;a12f
audio_otro:		; El canal siguiente
	inc de			;a130
	inc hl			;a131
	inc ix		;a132
	dec b			;a134
	jp z,audio_tambores		;a135   ; audio_tambores: Suelta los tambores que vuelven a sonar y los pulsa
	exx			;a138   ; cambia de registros
	inc d			;a139
	inc e			;a13a
	ld a,e			;a13b
	cp 003h		;a13c   ; los operadores van de tres en tres, con huecos
	jp nz,audio_hueco		;a13e   ; audio_hueco: El hueco
	ld e,008h		;a141
	jp audio_canal		;a143   ; audio_canal: Un canal del MSX-AUDIO
audio_hueco:		; El hueco
	jp c,audio_canal		;a146   ; audio_canal: Un canal del MSX-AUDIO
	cp 00bh		;a149
	jp nz,audio_canal		;a14b   ; audio_canal: Un canal del MSX-AUDIO
	ld e,010h		;a14e
	jp audio_canal		;a150   ; audio_canal: Un canal del MSX-AUDIO
audio_tambores:		; Suelta los tambores que vuelven a sonar y los pulsa
	pop bc			;a153   ; registro 0xBD: los tambores
	ld a,0bdh		;a154
	out (0c0h),a		;a156   ; registro del MSX-AUDIO
	ld a,(0d841h)		;a158   ; 0xD841 FM: tambores que vuelven a sonar
	ld c,a			;a15b
	or 0c0h		;a15c
	out (0c1h),a		;a15e   ; su valor
	ld a,(0d840h)		;a160   ; 0xD840 FM: tambores que suenan
	cp c			;a163
	jp z,audio_vol_tambores		;a164   ; audio_vol_tambores: Sus volumenes
	or 0c0h		;a167
	call espera_corta		;a169   ; espera_corta: Solo la llamada y el `ret`
	nop			;a16c   ; tiempo
	out (0c1h),a		;a16d   ; su valor
	and 03fh		;a16f
audio_vol_tambores:		; Sus volumenes
	and a			;a171
	jp z,psg		;a172   ; psg: Los once registros del PSG, siempre
	ld bc,00350h		;a175
	ld de,0d82bh		;a178   ; 0xD82B FM: volumen de los tambores (3)
	ld hl,0d854h		;a17b   ; 0xD854 FM: tambores, lo mandado
audio_tambor:		; Un nivel
	ld a,(de)			;a17e
	cp (hl)			;a17f
	jr z,audio_tambor2		;a180   ; audio_tambor2: El siguiente
	ld a,c			;a182
	add a,003h		;a183
	out (0c0h),a		;a185   ; registro del MSX-AUDIO
	ld a,(de)			;a187
	add a,a			;a188   ; x2
	add a,a			;a189   ; x4
	and 03ch		;a18a
	cp 03ch		;a18c
	jr nz,audio_nivel1		;a18e   ; audio_nivel1: El del bajo
	add a,003h		;a190
audio_nivel1:		; El del bajo
	out (0c1h),a		;a192   ; su valor
	ld a,c			;a194
	cp 050h		;a195
	ld a,(de)			;a197
	jp nz,audio_nivel2		;a198   ; audio_nivel2: Los otros, en la mitad alta
	add a,a			;a19b   ; x2
	add a,a			;a19c   ; x4
	jp audio_nivel3		;a19d   ; audio_nivel3: A 6 bits
audio_nivel2:		; Los otros, en la mitad alta
	rrca			;a1a0
	rrca			;a1a1
audio_nivel3:		; A 6 bits
	and 03ch		;a1a2
	cp 03ch		;a1a4
	jr nz,audio_manda		;a1a6   ; audio_manda: Al chip
	add a,003h		;a1a8
audio_manda:		; Al chip
	ex af,af'			;a1aa   ; guarda A
	ld a,c			;a1ab
	out (0c0h),a		;a1ac   ; registro del MSX-AUDIO
	ex af,af'			;a1ae   ; su valor
	out (0c1h),a		;a1af   ; su valor
	ld a,(de)			;a1b1   ; se apunta
	ld (hl),a			;a1b2
audio_tambor2:		; El siguiente
	inc c			;a1b3
	inc de			;a1b4
	inc hl			;a1b5
	djnz audio_tambor		;a1b6   ; audio_tambor: Un nivel
	jp psg		;a1b8   ; psg: Los once registros del PSG, siempre

; ----------------------------------------------------------------------
; ===== MSX-MUSIC (puertos 0x7C y 0x7D) =====
; ----------------------------------------------------------------------
music:		; El instrumento propio, si ha cambiado
	ld hl,0d857h		;a1bb   ; 0xD857 FM: instrumento propio; bit 7, por mandar
	bit 7,(hl)		;a1be
	jr z,music_canales		;a1c0   ; music_canales: Seis canales o nueve
	res 7,(hl)		;a1c2
	ld a,(hl)			;a1c4
	ld l,a			;a1c5
	ld h,000h		;a1c6
	add hl,hl			;a1c8   ; x2
	add hl,hl			;a1c9   ; x4
	add hl,hl			;a1ca   ; x8
	add hl,bc			;a1cb
	ld bc,00800h		;a1cc   ; registros 0 a 7
music_byte:		; Un byte
	ld a,c			;a1cf
	out (07ch),a		;a1d0   ; registro del MSX-MUSIC
	ld a,(hl)			;a1d2   ; el valor
	out (07dh),a		;a1d3   ; su valor
	inc c			;a1d5
	inc hl			;a1d6   ; el siguiente
	push hl			;a1d7
	pop hl			;a1d8
	bit 0,a		;a1d9   ; tiempo
	bit 0,a		;a1db   ; tiempo
	djnz music_byte		;a1dd   ; music_byte: Un byte
music_canales:		; Seis canales o nueve
	ld hl,0d813h		;a1df   ; 0xD813 FM: tono, bajo (9 canales)
	ld de,0d81ch		;a1e2   ; 0xD81C FM: tono, alto (9)
	ld bc,0d825h		;a1e5   ; 0xD825 FM: instrumento y volumen (9)
	exx			;a1e8   ; cambia de registros
	ld de,0d842h		;a1e9   ; 0xD842 FM: lo ultimo mandado
	ld hl,0d84bh		;a1ec   ; 0xD84B FM: el volumen mandado
	ld c,000h		;a1ef
	ld b,006h		;a1f1
	bit 6,a		;a1f3
	jr z,music_canal		;a1f5   ; music_canal: Un canal
	ld b,009h		;a1f7
music_canal:		; Un canal: registro 0x30, instrumento y volumen
	ld a,c			;a1f9
	or 030h		;a1fa
	exx			;a1fc   ; cambia de registros
	out (07ch),a		;a1fd   ; registro del MSX-MUSIC
	ld a,(de)			;a1ff
	and a			;a200
	jr nz,music_nota		;a201   ; music_nota: Con nota
	ld a,01fh		;a203   ; sin nota: volumen a cero
	out (07dh),a		;a205   ; su valor
	ld a,(de)			;a207
	inc bc			;a208
	inc de			;a209
	inc hl			;a20a
	exx			;a20b   ; cambia de registros
	cp (hl)			;a20c
	jr z,music_otro		;a20d   ; music_otro: El canal siguiente
	ld (hl),a			;a20f
	ld a,c			;a210
	or 020h		;a211   ; registros 0x20: suelta la tecla
	out (07ch),a		;a213   ; registro del MSX-MUSIC
	ld a,(hl)			;a215
	out (07dh),a		;a216   ; su valor
	nop			;a218   ; tiempo
	nop			;a219   ; tiempo
	jp music_otro		;a21a   ; music_otro: El canal siguiente
music_salta:		; No ha cambiado el tono alto
	inc de			;a21d
	inc hl			;a21e
	exx			;a21f   ; cambia de registros
music_otro:		; El canal siguiente
	inc de			;a220
	inc hl			;a221
	inc c			;a222
	djnz music_canal		;a223   ; music_canal: Un canal
	jp music_tambores		;a225   ; music_tambores: Registro 0x0E
music_nota:		; Con nota: instrumento, volumen y tono
	ld a,(bc)			;a228
	out (07dh),a		;a229   ; su valor
	inc bc			;a22b
	ld a,(de)			;a22c
	exx			;a22d   ; cambia de registros
	cp (hl)			;a22e
	jp z,music_tono		;a22f   ; music_tono: Registro 0x10
	bit 6,a		;a232   ; bit 6: hay que volver a pulsar
	ex af,af'			;a234   ; guarda A
	ld a,c			;a235
	set 5,a		;a236
	exx			;a238   ; cambia de registros
	out (07ch),a		;a239   ; registro del MSX-MUSIC
	ex af,af'			;a23b   ; guarda A
	jr z,music_pulsa		;a23c   ; music_pulsa: Registro 0x20
	and 0efh		;a23e
	out (07dh),a		;a240   ; su valor
	or 010h		;a242
	call espera_chip		;a244   ; espera_chip: Pierde tiempo entre escrituras
	and 0ffh		;a247   ; no hace nada: pierde tiempo
	nop			;a249   ; tiempo
music_pulsa:		; Registro 0x20
	out (07dh),a		;a24a   ; su valor
	and 09fh		;a24c
	exx			;a24e   ; cambia de registros
	ld (hl),a			;a24f
music_tono:		; Registro 0x10: tono, bajo
	ld a,(de)			;a250
	exx			;a251   ; cambia de registros
	cp (hl)			;a252
	jp z,music_salta		;a253   ; music_salta: No ha cambiado el tono alto
	exx			;a256   ; cambia de registros
	ld a,c			;a257
	or 010h		;a258
	exx			;a25a   ; cambia de registros
	out (07ch),a		;a25b   ; registro del MSX-MUSIC
	ld a,(hl)			;a25d
	out (07dh),a		;a25e   ; su valor
	inc de			;a260
	inc hl			;a261
	exx			;a262   ; cambia de registros
	ld (de),a			;a263
	inc de			;a264
	inc hl			;a265
	inc c			;a266
	dec b			;a267
	jp nz,music_canal		;a268   ; music_canal: Un canal
music_tambores:		; Registro 0x0E: los tambores
	ld a,00eh		;a26b
	out (07ch),a		;a26d   ; registro del MSX-MUSIC
	ld a,(0d841h)		;a26f   ; 0xD841 FM: tambores que vuelven a sonar
	out (07dh),a		;a272   ; su valor
	ld c,a			;a274
	ld a,(0d840h)		;a275   ; 0xD840 FM: tambores que suenan
	cp c			;a278
	jp z,music_vol_tambores		;a279   ; music_vol_tambores: Sus volumenes
	push hl			;a27c
	pop hl			;a27d
	and 0ffh		;a27e   ; no hace nada: pierde tiempo
	and 0ffh		;a280   ; no hace nada: pierde tiempo
	out (07dh),a		;a282   ; su valor
music_vol_tambores:		; Sus volumenes
	and a			;a284
	jr z,psg		;a285   ; psg: Los once registros del PSG, siempre
	ld bc,00336h		;a287
	ld de,0d82bh		;a28a   ; 0xD82B FM: volumen de los tambores (3)
	ld hl,0d854h		;a28d   ; 0xD854 FM: tambores, lo mandado
music_tambor:		; Registros 0x36 a 0x38
	ld a,(de)			;a290
	cp (hl)			;a291
	jr z,music_tambor2		;a292   ; music_tambor2: El siguiente
	ex af,af'			;a294   ; guarda A
	ld a,c			;a295
	out (07ch),a		;a296   ; registro del MSX-MUSIC
	ex af,af'			;a298   ; guarda A
	out (07dh),a		;a299   ; su valor
	ld (hl),a			;a29b
music_tambor2:		; El siguiente
	inc c			;a29c
	inc de			;a29d
	inc hl			;a29e
	djnz music_tambor		;a29f   ; music_tambor: Registros 0x36 a 0x38
psg:		; Los once registros del PSG, siempre
	ld hl,0d804h		;a2a1   ; 0xD804 registros del PSG
	sub a			;a2a4
psg_registro:		; Uno, con la BIOS
	ld e,(hl)			;a2a5
	call 00093h		;a2a6   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	inc hl			;a2a9
	inc a			;a2aa
	cp 00bh		;a2ab
	jp nz,psg_registro		;a2ad   ; psg_registro: Uno, con la BIOS
	ret			;a2b0
psg_registro_A2B1:
	push hl			;a2b1
	pop hl			;a2b2
espera_chip:		; Pierde tiempo entre escrituras
	push hl			;a2b3
	pop hl			;a2b4
espera_corta:		; Solo la llamada y el `ret`
	ret			;a2b5

; ----------------------------------------------------------------------
; ===== DESLIZAR EL TONO =====
; ----------------------------------------------------------------------
desliza:		; Pasa de una nota a otra: de semitono en semitono, o por fracciones
	ld a,(ix+020h)		;a2b6   ; +0x20 cuanto se desliza
	cp 040h		;a2b9
	jp c,desliza_fraccion		;a2bb   ; desliza_fraccion: Suma o resta una parte del periodo
	and 03fh		;a2be   ; 0x40 en adelante: semitonos por cuadro
	ld c,a			;a2c0
	ld a,(0d803h)		;a2c1   ; 0xD803 marcas del sonido: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	bit 7,a		;a2c4   ; nota nueva: de ella parte
	jr z,desliza_semitonos		;a2c6   ; desliza_semitonos: La siguiente nota
	ld a,(ix+013h)		;a2c8   ; +0x13 nota
	and a			;a2cb
	jr z,desliza_parte		;a2cc   ; desliza_parte: La nota de partida
	add a,(ix+004h)		;a2ce   ; +0x04 transporte
desliza_parte:		; La nota de partida
	ld (ix+01bh),a		;a2d1   ; +0x1B nota que suena
	ret			;a2d4
desliza_semitonos:		; La siguiente nota
	ld a,(ix+01bh)		;a2d5   ; +0x1B nota que suena
	and a			;a2d8
	ret z			;a2d9
	exx			;a2da   ; a las marcas
	bit 6,e		;a2db   ; ¿desliza hacia arriba?
	exx			;a2dd   ; y de vuelta
	jr nz,desliza_arriba		;a2de   ; hacia arriba o hacia abajo
	sub c			;a2e0
	jr desliza_mira		;a2e1   ; desliza_mira: ¿Se sale de la tabla?
desliza_arriba:		; Hacia arriba
	add a,c			;a2e3
desliza_mira:		; ¿Se sale de la tabla?
	jr z,desliza_calla		;a2e4   ; desliza_calla: Callada
	ld b,(ix+009h)		;a2e6   ; +0x09 instrumento (0, PSG)
	rlc b		;a2e9
	jr z,desliza_psg		;a2eb   ; desliza_psg: PSG
	ld hl,0ad94h		;a2ed   ; FM: 96 notas
	cp 061h		;a2f0
	jr desliza_tono		;a2f2   ; desliza_tono: Su periodo
desliza_psg:		; PSG: 120
	ld hl,0ae54h		;a2f4
	cp 079h		;a2f7
desliza_tono:		; Su periodo
	jr nc,desliza_fin		;a2f9   ; desliza_fin: Fuera de la tabla
	ld (ix+01bh),a		;a2fb   ; +0x1B nota que suena
	add a,a			;a2fe   ; x2
	ld e,a			;a2ff
	ld d,000h		;a300
	add hl,de			;a302
	ld e,(hl)			;a303
	inc hl			;a304
	ld d,(hl)			;a305
	ld (ix+016h),e		;a306   ; +0x16 periodo (bajo)
	ld (ix+017h),d		;a309   ; +0x17 periodo (alto)
	ret			;a30c
desliza_fin:		; Fuera de la tabla
	sub a			;a30d
desliza_calla:		; Callada
	ld (ix+01bh),a		;a30e   ; +0x1B nota que suena
	ld (ix+016h),a		;a311   ; +0x16 periodo (bajo)
	ld (ix+017h),a		;a314   ; +0x17 periodo (alto)
	ret			;a317
desliza_fraccion:		; Suma o resta una parte del periodo
	ld l,(ix+016h)		;a318   ; +0x16 periodo (bajo)
	ld h,(ix+017h)		;a31b   ; +0x17 periodo (alto)
	ld b,h			;a31e
	ld c,l			;a31f
desliza_divide:		; Dividido por dos tantas veces
	srl b		;a320
	rr c		;a322
	dec a			;a324
	jp nz,desliza_divide		;a325   ; desliza_divide: Dividido por dos tantas veces
	exx			;a328   ; a las marcas
	bit 6,e		;a329   ; ¿desliza hacia arriba?
	exx			;a32b   ; y de vuelta
	jr nz,desliza_resta		;a32c   ; desliza_resta: Mas agudo en el PSG
	add hl,bc			;a32e
	ld a,h			;a32f
	cp 010h		;a330
	jr c,desliza_guarda		;a332   ; desliza_guarda: Lo apunta
	jp desliza_tope		;a334   ; desliza_tope: Sin pasar de cero
desliza_resta:		; Mas agudo en el PSG
	and a			;a337
	sbc hl,bc		;a338
	jr nc,desliza_guarda		;a33a   ; desliza_guarda: Lo apunta
desliza_tope:		; Sin pasar de cero
	ld hl,00000h		;a33c
desliza_guarda:		; Lo apunta
	ld (ix+016h),l		;a33f   ; +0x16 periodo (bajo)
	ld (ix+017h),h		;a342   ; +0x17 periodo (alto)
	ret			;a345

; ----------------------------------------------------------------------
; ===== LEER LA PARTITURA =====
; ----------------------------------------------------------------------
lee:		; La orden siguiente
	ld e,(ix+007h)		;a346   ; +0x07 por donde va (bajo)
	ld d,(ix+008h)		;a349   ; +0x08 por donde va (alto)
	jp lee_byte		;a34c   ; lee_byte: Menos de 0x80, nota

; ----------------------------------------------------------------------
; DATOS lee_vuelta: Un `inc de`: a el vuelven las ordenes, porque es la
;   direccion que se deja en la pila
;   0xa34f..0xa350  (1 bytes)
DATA_lee_vuelta:
	defb 013h	; a34f

; ======================================================================
; CODIGO 0xa350..0xa36d  (29 bytes)
; ======================================================================


lee_byte:		; Menos de 0x80, nota; de 0x80 a 0xBF, orden; de 0xC0 a 0xDF, tambor; de 0xE0 en adelante, sigue la misma nota
	ld a,(de)			;a350
	and a			;a351
	jp p,nota		;a352   ; nota: Una nota
	cp 0c0h		;a355
	jp nc,nota_tambor		;a357   ; nota_tambor: 0xC0 a 0xDF
	inc de			;a35a
	ld hl,0a34fh		;a35b   ; la orden vuelve a A34F
	push hl			;a35e
	ld hl,0a36dh		;a35f
	ld b,000h		;a362
	add a,a			;a364   ; x2
	ld c,a			;a365
	add hl,bc			;a366
	ld a,(hl)			;a367
	inc hl			;a368
	ld h,(hl)			;a369
	ld l,a			;a36a
	ld a,(de)			;a36b   ; el parametro
	jp (hl)			;a36c

; ----------------------------------------------------------------------
; DATOS ordenes: Las 42 ordenes, de la 0x80 a la 0xA9
;   0xa36d..0xa3c1  (84 bytes)
DATA_ordenes:
	defw 0a3c3h,0a3cah,0a3e7h,0a3f1h,0a3f9h,0a4e4h,0a3e1h,0a450h	; a36d
	defw 0a3f5h,0a40dh,0a43ah,0a454h,0a3c8h,0a41dh,0a426h,0a42ah	; a37d
	defw 0a436h,0a464h,0a588h,0a47dh,0a4a2h,0a4beh,0a4eeh,0a56bh	; a38d
	defw 0a4fch,0a4f2h,0a4fch,0a4fch,0a46ah,0a500h,0a4c7h,0a504h	; a39d
	defw 0a572h,0a4d0h,0a4dah,0a5cch,0a5d7h,0a5dbh,0a5e6h,0a5efh	; a3ad
	defw 0a5f7h,0b135h	; a3bd  -> o_si_canal_A5F7 audio_llama_B135

; ----------------------------------------------------------------------
; DATOS ordenes_resto: Una mas, la 0xAA, que apunta a la tabla de duraciones:
;   ninguna partitura la usa
;   0xa3c1..0xa3c3  (2 bytes)
DATA_ordenes_resto:
	defb 063h,0b1h	; a3c1

; ======================================================================
; CODIGO 0xa3c3..0xaab2  (1775 bytes)
; ======================================================================


o_salta:		; 0x80: sigue en otra direccion
	ld l,a			;a3c3
	inc de			;a3c4   ; al parametro
	ld a,(de)			;a3c5   ; lo lee
	ld h,a			;a3c6
	ex de,hl			;a3c7
o_nada:		; 0x8C: no hace nada mas que saltarse a si misma
	dec de			;a3c8
	ret			;a3c9
o_repite:		; 0x81: repite; 0x11, con la cuenta de fuera, y lo demas con la de dentro
	inc de			;a3ca
	cp 011h		;a3cb
	jr z,o_repite2		;a3cd   ; o_repite2: La cuenta de fuera
	dec (ix+010h)		;a3cf   ; +0x10 bucle de dentro
	ld a,(de)			;a3d2
	jp nz,o_salta		;a3d3   ; o_salta: 0x80
	inc de			;a3d6
	ret			;a3d7
o_repite2:		; La cuenta de fuera
	dec (ix+011h)		;a3d8   ; +0x11 bucle de fuera
	ld a,(de)			;a3db
	jp nz,o_salta		;a3dc   ; o_salta: 0x80
	inc de			;a3df
	ret			;a3e0
o_acaba_y:		; 0x86: acaba y deja su numero en D801
	ld a,(ix+014h)		;a3e1   ; +0x14 sonido al que pertenece
	ld (0d801h),a		;a3e4   ; 0xD801 aviso del sonido
o_acaba:		; 0x82: la voz se para
	ld (ix+000h),000h		;a3e7   ; +0x00 que suena: 0 tono, 1 ruido, 2 no toca el volumen, 3 la nota es el ruido, 4 ligada, 5 reinicia
o_deja:		; Sale sin tocar mas esta voz
	pop hl			;a3eb
	pop hl			;a3ec
	exx			;a3ed   ; cambia de registros
	jp voz_siguiente		;a3ee   ; voz_siguiente: La ficha siguiente, 0x26 bytes mas alla
o_vibrato:		; 0x83: vibrato
	ld (ix+003h),a		;a3f1   ; +0x03 vibrato
	ret			;a3f4
o_envolvente:		; 0x88: envolvente
	ld (ix+002h),a		;a3f5   ; +0x02 envolvente
	ret			;a3f8
o_portamento:		; 0x84: la nota no salta al tono, se acerca de A en A
	and a			;a3f9
	jr z,o_portamento_no		;a3fa   ; o_portamento_no: Con 0, ya no
	ld (ix+020h),a		;a3fc   ; el paso
	set 0,(ix+00ch)		;a3ff   ; +0x0C marcas, 2
	ld (ix+013h),000h		;a403   ; +0x13 nota
	ret			;a407
o_portamento_no:		; Con 0, ya no
	res 0,(ix+00ch)		;a408   ; +0x0C marcas, 2
	ret			;a40c
o_transporta:		; 0x89: sube o baja tantos semitonos
	cp 080h		;a40d
	jr z,o_sin_transporte		;a40f   ; o_sin_transporte: 0x80
	add a,(ix+004h)		;a411   ; +0x04 transporte
	ld (ix+004h),a		;a414   ; +0x04 transporte
	ret			;a417
o_sin_transporte:		; 0x80: ninguno
	ld (ix+004h),000h		;a418   ; +0x04 transporte
	ret			;a41c
o_escribe:		; 0x8D: un valor en cualquier byte de la ficha
	ld c,a			;a41d
	push ix		;a41e
	pop hl			;a420
	add hl,bc			;a421
	inc de			;a422   ; al parametro
	ld a,(de)			;a423   ; lo lee
	ld (hl),a			;a424
	ret			;a425
o_ruido_paso:		; 0x8E: cuanto cambia el ruido por cuadro
	ld (ix+01ch),a		;a426   ; +0x1C ruido: lo que cambia
	ret			;a429
o_ruido:		; 0x8F: suma al periodo del ruido; con 0, a cero
	and a			;a42a
	jr z,o_ruido_pon		;a42b   ; o_ruido_pon: De 0 a 31
	add a,(ix+01dh)		;a42d   ; +0x1D ruido: periodo
	and 01fh		;a430
o_ruido_pon:		; De 0 a 31
	ld (ix+01dh),a		;a432   ; +0x1D ruido: periodo
	ret			;a435
o_que_suena:		; 0x90: tono, ruido y como
	ld (ix+000h),a		;a436   ; +0x00 que suena: 0 tono, 1 ruido, 2 no toca el volumen, 3 la nota es el ruido, 4 ligada, 5 reinicia
	ret			;a439
o_volumen:		; 0x8A: sube o baja el volumen
	ld c,(ix+001h)		;a43a   ; +0x01 volumen
	and a			;a43d
	jp p,o_volumen_mas		;a43e   ; o_volumen_mas: Hasta 15
	add a,c			;a441
	jr c,o_volumen_pon		;a442   ; o_volumen_pon: 0x87
	ld (ix+001h),000h		;a444   ; +0x01 volumen
	ret			;a448
o_volumen_mas:		; Hasta 15
	add a,c			;a449
	cp 010h		;a44a
	jr c,o_volumen_pon		;a44c   ; o_volumen_pon: 0x87
	ld a,00fh		;a44e
o_volumen_pon:		; 0x87: el volumen tal cual
	ld (ix+001h),a		;a450   ; +0x01 volumen
	ret			;a453
o_toca:		; 0x8B: toca otro sonido; si le quita esta voz, lo deja
	ld b,(ix+014h)		;a454   ; +0x14 sonido al que pertenece
	push bc			;a457
	call pide		;a458   ; pide: Toca el sonido A sin tocar los registros de quien llama
	pop bc			;a45b
	ld a,b			;a45c
	cp (ix+014h)		;a45d   ; +0x14 sonido al que pertenece
	ret z			;a460
	jp o_deja		;a461   ; o_deja: Sale sin tocar mas esta voz
o_avisa:		; 0x91: pone bits en D801
	ld hl,0d801h		;a464   ; 0xD801 aviso del sonido
	or (hl)			;a467
	ld (hl),a			;a468
	ret			;a469
o_transporta_tabla:		; 0x9C: transporta segun las vueltas que queden
	sub (ix+010h)		;a46a   ; +0x10 bucle de dentro
	ld c,a			;a46d
	inc de			;a46e   ; al parametro
	ld a,(de)			;a46f   ; lo lee
	ld l,a			;a470
	inc de			;a471   ; al parametro
	ld a,(de)			;a472   ; lo lee
	ld h,a			;a473
	add hl,bc			;a474
	ld a,(hl)			;a475
	add a,(ix+004h)		;a476   ; +0x04 transporte
	ld (ix+004h),a		;a479   ; +0x04 transporte
	ret			;a47c
o_baja_volumen:		; 0x93: va bajando el volumen hasta un valor
	ld c,(ix+00bh)		;a47d   ; +0x0B marcas
	res 1,c		;a480   ; ya no: repetida, no suena
	res 4,c		;a482   ; bit 7 del dato: en vez de bajar, sube
	and a			;a484
	jp p,o_baja_volumen_A48A		;a485   ; o_baja_volumen_A48A
	set 4,c		;a488
o_baja_volumen_A48A:
	and 00fh		;a48a
	ld (ix+01ah),a		;a48c   ; +0x1A bajada de volumen: hasta
	inc de			;a48f   ; al parametro
	ld a,(de)			;a490   ; lo lee
	ld (ix+018h),a		;a491   ; +0x18 bajada de volumen: paso
	ld (ix+019h),b		;a494   ; +0x19 bajada de volumen: cuenta
	set 5,c		;a497
	and a			;a499
	jr nz,o_baja_marca		;a49a   ; o_baja_marca: Con paso 0, ya no
	res 5,c		;a49c
o_baja_marca:		; Con paso 0, ya no
	ld (ix+00bh),c		;a49e   ; +0x0B marcas
	ret			;a4a1
o_desliza:		; 0x94: desliza el tono
	ld b,(ix+00bh)		;a4a2   ; +0x0B marcas
	res 6,b		;a4a5
	and a			;a4a7
	jp p,o_desliza_paso		;a4a8   ; o_desliza_paso: El paso
	set 6,b		;a4ab
o_desliza_paso:		; El paso; con 0, no desliza
	set 7,b		;a4ad
	and 07fh		;a4af
	jr z,o_desliza_no		;a4b1   ; o_desliza_no: Ya no
	ld (ix+020h),a		;a4b3   ; +0x20 cuanto se desliza
o_desliza_guarda:		; Lo apunta
	ld (ix+00bh),b		;a4b6   ; +0x0B marcas
	ret			;a4b9
o_desliza_no:		; Ya no
	res 7,b		;a4ba
	jr o_desliza_guarda		;a4bc   ; o_desliza_guarda: Lo apunta
o_si_baja:		; 0x95: salta mientras el volumen no haya llegado
	bit 1,(ix+00bh)		;a4be   ; +0x0B marcas
	jp z,o_salta		;a4c2   ; o_salta: 0x80
	inc de			;a4c5
	ret			;a4c6
o_si_nuevo:		; 0x9E: salta si el sonido no se habia pedido ya
	bit 2,(ix+00ch)		;a4c7   ; +0x0C marcas, 2
	jp nz,o_salta		;a4cb   ; o_salta: 0x80
	inc de			;a4ce
	ret			;a4cf
o_si_fm:		; 0xA1: salta si hay FM
	ld a,(0d859h)		;a4d0   ; 0xD859 que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;a4d3
	ld a,(de)			;a4d4
	jp m,o_salta		;a4d5   ; o_salta: 0x80
	inc de			;a4d8
	ret			;a4d9
o_si_psg:		; 0xA2: salta si no hay FM
	ld a,(0d859h)		;a4da   ; 0xD859 que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;a4dd
	ld a,(de)			;a4de
	jp p,o_salta		;a4df   ; o_salta: 0x80
	inc de			;a4e2
	ret			;a4e3
o_si_audio:		; 0x85: salta si no es MSX-AUDIO
	ld a,(0d859h)		;a4e4   ; 0xD859 que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	bit 5,a		;a4e7   ; MSX-AUDIO
	jp nz,o_salta		;a4e9   ; o_salta: 0x80
	inc de			;a4ec
	ret			;a4ed
o_velocidad:		; 0x96: la velocidad
	ld (ix+005h),a		;a4ee   ; +0x05 velocidad: lo que se suma por cuadro
	ret			;a4f1
o_ligada:		; 0x99: liga o suelta las notas
	ld a,(ix+000h)		;a4f2   ; +0x00 que suena: 0 tono, 1 ruido, 2 no toca el volumen, 3 la nota es el ruido, 4 ligada, 5 reinicia
	xor 010h		;a4f5
	ld (ix+000h),a		;a4f7   ; +0x00 que suena: 0 tono, 1 ruido, 2 no toca el volumen, 3 la nota es el ruido, 4 ligada, 5 reinicia
	dec de			;a4fa
	ret			;a4fb
o_canal:		; 0x98, 0x9A y 0x9B: el canal del chip
	ld (ix+006h),a		;a4fc   ; +0x06 canal del chip
	ret			;a4ff
o_corte:		; 0x9D: cuando se corta la nota
	ld (ix+015h),a		;a500   ; +0x15 corte de la nota
	ret			;a503
o_funde:		; 0x9F: fundido de varias voces a la vez
	ld hl,0d803h		;a504   ; 0xD803 marcas del sonido: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	cp 0ffh		;a507   ; 0xFF lo quita
	jr nz,o_funde_pon		;a509   ; o_funde_pon: Volumen de llegada, sentido y rapidez
funde_quita:		; Todas las voces a su volumen, sin fundido
	res 5,(hl)		;a50b   ; ya no: hay fundido
	ld a,00fh		;a50d
	ld (0d812h),a		;a50f   ; 0xD812 fundido: volumen
	ld bc,00026h		;a512
	ld hl,0d867h		;a515
	ld a,008h		;a518
funde_quita_A51A:
	res 3,(hl)		;a51a
	add hl,bc			;a51c
	dec a			;a51d
	jr nz,funde_quita_A51A		;a51e   ; funde_quita_A51A
	ret			;a520
o_funde_pon:		; Volumen de llegada, sentido y rapidez
	ld c,a			;a521
	inc de			;a522   ; al parametro
	ld a,(de)			;a523   ; lo lee
	ld b,a			;a524
	and 00fh		;a525
	ld (0d811h),a		;a527   ; 0xD811 fundido: hasta
	res 4,(hl)		;a52a
	set 5,(hl)		;a52c
	bit 7,b		;a52e
	jr z,o_funde_pon_A534		;a530   ; o_funde_pon_A534
	set 4,(hl)		;a532
o_funde_pon_A534:
	sub a			;a534
	ld (0d810h),a		;a535   ; 0xD810 fundido: cuenta
	inc de			;a538   ; al parametro
	ld a,(de)			;a539   ; lo lee
	ld (0d80fh),a		;a53a   ; 0xD80F fundido: rapidez
	inc de			;a53d   ; al parametro
	ld a,(de)			;a53e   ; lo lee
	and a			;a53f
	jp m,o_funde_pon_A546		;a540   ; o_funde_pon_A546
	ld (0d812h),a		;a543   ; y desde que volumen, si no es negativo
o_funde_pon_A546:
	push de			;a546
	ld a,c			;a547
	and 00fh		;a548   ; cuantas voces (mitad baja) y desde cual (mitad alta)
	ld b,a			;a54a
	ld a,c			;a54b
	rrca			;a54c
	rrca			;a54d
	rrca			;a54e
	and 01eh		;a54f
	ld e,a			;a551
	ld d,000h		;a552
	ld hl,0ad7ah		;a554
	add hl,de			;a557
	ld e,(hl)			;a558
	inc hl			;a559
	ld d,(hl)			;a55a
	ld hl,0000bh		;a55b
	add hl,de			;a55e
	ld de,00026h		;a55f   ; 0x26 bytes por ficha
o_funde_pon_A562:
	set 3,(hl)		;a562   ; cada una, marcada
	add hl,de			;a564
	dec b			;a565
	jp p,o_funde_pon_A562		;a566   ; o_funde_pon_A562
	pop de			;a569
	ret			;a56a
o_desafina:		; 0x97: desafina
	add a,(ix+021h)		;a56b   ; +0x21 desafinado
	ld (ix+021h),a		;a56e   ; +0x21 desafinado
	ret			;a571
o_doble:		; 0xA0: la voz suena tambien en otro canal, con su volumen e instrumento
	and a			;a572
	jr nz,o_doble_pon		;a573   ; o_doble_pon: Donde estan sus cuatro bytes
	res 0,(ix+00bh)		;a575   ; +0x0B marcas
	ret			;a579
o_doble_pon:		; Donde estan sus cuatro bytes
	set 0,(ix+00bh)		;a57a   ; +0x0B marcas
	ld (ix+022h),e		;a57e   ; +0x22 segunda voz (bajo)
	ld (ix+023h),d		;a581   ; +0x23 segunda voz (alto)
	inc de			;a584
	inc de			;a585
	inc de			;a586
	ret			;a587
o_modo_tambores:		; 0x92: con MSX-MUSIC, pasa de tambores a nueve canales, o vuelve con 6
	ld hl,0d859h		;a588   ; 0xD859 que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	bit 7,(hl)		;a58b   ; hay FM
	ret p			;a58d   ; sin FM no hay nada que hacer
	cp 006h		;a58e
	jr z,o_modo_seis		;a590   ; o_modo_seis: De vuelta a seis canales y tambores
	bit 6,(hl)		;a592   ; sin tambores
	ret nz			;a594
	set 6,(hl)		;a595   ; sin tambores
	ld c,016h		;a597
	ld a,0ffh		;a599
	ld (0d834h),a		;a59b   ; los tres instrumentos de esos canales, por mandar
	ld (0d835h),a		;a59e
	ld (0d836h),a		;a5a1
	bit 5,(hl)		;a5a4   ; MSX-AUDIO
	jr z,o_modo_tambores_A5AA		;a5a6   ; o_modo_tambores_A5AA
	ld c,0a6h		;a5a8
o_modo_tambores_A5AA:
	push de			;a5aa
	ld de,0d848h		;a5ab   ; 0xD848 FM: lo mandado a los tres ultimos
	ld hl,0d851h		;a5ae   ; 0xD851 FM: el volumen de los tres ultimos
	ld b,003h		;a5b1
	call prepara_vol_ABB2		;a5b3   ; sus tres teclas sueltas
	pop de			;a5b6
	sub a			;a5b7
	ld (0d840h),a		;a5b8   ; 0xD840 FM: tambores que suenan
	ret			;a5bb
o_modo_seis:		; De vuelta a seis canales y tambores
	bit 6,(hl)		;a5bc
	ret z			;a5be
	res 6,(hl)		;a5bf
	push de			;a5c1
	call prepara_AB3A		;a5c2   ; otra vez los tonos de los tambores
	pop de			;a5c5
	ld a,020h		;a5c6
	ld (0d840h),a		;a5c8   ; 0xD840 FM: tambores que suenan
	ret			;a5cb
o_instrumento:		; 0xA3: el instrumento de FM
	ld hl,0d859h		;a5cc   ; 0xD859 que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	bit 7,(hl)		;a5cf   ; hay FM
	jr z,o_instrumento_fin		;a5d1   ; o_instrumento_fin: Sin FM no se toca
	ld (ix+009h),a		;a5d3   ; +0x09 instrumento (0, PSG)
o_instrumento_fin:		; Sin FM no se toca
	ret			;a5d6
o_tambor:		; 0xA4: el tambor
	ld (ix+00ah),a		;a5d7   ; +0x0A tambor
	ret			;a5da
o_solo_fm:		; 0xA5: con FM, se salta la orden siguiente
	ld a,(0d859h)		;a5db   ; 0xD859 que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;a5de
	jp p,o_no_salta		;a5df   ; o_no_salta: Ninguno
o_salta_una:		; Un byte mas
	inc de			;a5e2
	ret			;a5e3
o_no_salta:		; Ninguno
	dec de			;a5e4
	ret			;a5e5
o_solo_psg:		; 0xA6: sin FM, se salta la siguiente
	ld a,(0d859h)		;a5e6   ; 0xD859 que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;a5e9
	jp p,o_salta_una		;a5ea   ; o_salta_una: Un byte mas
	jr o_no_salta		;a5ed   ; o_no_salta: Ninguno
o_si_canal:		; 0xA7: salta si la voz esta en ese canal
	cp (ix+006h)		;a5ef   ; +0x06 canal del chip
	jr z,o_si_canal_A5F6		;a5f2   ; o_si_canal_A5F6
	inc de			;a5f4
	inc de			;a5f5
o_si_canal_A5F6:
	ret			;a5f6
o_si_canal_A5F7:
	inc de			;a5f7
	cp (ix+006h)		;a5f8   ; +0x06 canal del chip
	ld a,(de)			;a5fb
	jp z,o_salta		;a5fc   ; o_salta: 0x80
	inc de			;a5ff
	ret			;a600

; ----------------------------------------------------------------------
; ===== NOTAS =====
; ----------------------------------------------------------------------
nota_misma:		; 0xE0 en adelante: la misma nota, otra vez
	ld a,(ix+013h)		;a601   ; +0x13 nota
	jp nota_pon		;a604   ; nota_pon: La apunta
nota_tambor:		; 0xC0 a 0xDF: un tambor
	cp 0e0h		;a607
	jp nc,nota_misma		;a609   ; nota_misma: 0xE0 en adelante
	sub 0c0h		;a60c   ; cuatro bytes cada uno
	jr c,nota_misma		;a60e   ; nota_misma: 0xE0 en adelante
	add a,a			;a610   ; x2
	add a,a			;a611   ; x4
	ld c,a			;a612
	ld b,000h		;a613
	ld a,(ix+009h)		;a615   ; +0x09 instrumento (0, PSG)
	and a			;a618
	jr z,tambor_psg		;a619   ; tambor_psg: En el PSG
	ld hl,0b121h		;a61b   ; con FM
	jp tambor_psg_A624		;a61e   ; tambor_psg_A624
tambor_psg:		; En el PSG: envolvente, deslizado y ruido
	ld hl,0b10dh		;a621
tambor_psg_A624:
	add hl,bc			;a624
	ld a,(hl)			;a625
	ld (ix+002h),a		;a626   ; +0x02 envolvente
tambor_ruido:		; Su periodo de ruido y que suena
	inc hl			;a629
	ld a,(hl)			;a62a
	ld c,a			;a62b
	inc hl			;a62c
	ld a,(hl)			;a62d
	ld b,a			;a62e
	and 01fh		;a62f
	ld (ix+01dh),a		;a631   ; +0x1D ruido: periodo
	ld (ix+00ah),a		;a634   ; +0x0A tambor
	ld a,b			;a637
	and 060h		;a638
	rlca			;a63a
	rlca			;a63b
	rlca			;a63c
	ld b,a			;a63d
	ld a,(ix+000h)		;a63e   ; +0x00 que suena: 0 tono, 1 ruido, 2 no toca el volumen, 3 la nota es el ruido, 4 ligada, 5 reinicia
	and 0fch		;a641
	or b			;a643
	ld (ix+000h),a		;a644   ; +0x00 que suena: 0 tono, 1 ruido, 2 no toca el volumen, 3 la nota es el ruido, 4 ligada, 5 reinicia
	bit 7,(hl)		;a647   ; ¿desliza?
	jr nz,tambor_desliza		;a649   ; tambor_desliza: Con deslizado
	res 7,(ix+00bh)		;a64b   ; +0x0B marcas
	jp tambor_vibra		;a64f   ; tambor_vibra: Su vibrato
tambor_desliza:		; Con deslizado
	call o_desliza		;a652   ; o_desliza: 0x94
	ld c,000h		;a655
tambor_vibra:		; Su vibrato
	ld (ix+003h),c		;a657   ; +0x03 vibrato
	inc hl			;a65a
	ld a,(hl)			;a65b
nota:		; Una nota: su periodo y lo que dura
	inc de			;a65c
nota_pon:		; La apunta
	ex af,af'			;a65d   ; guarda A
	ld a,(ix+013h)		;a65e   ; +0x13 nota
	and a			;a661
	ex af,af'			;a662   ; guarda A
	ld (ix+013h),a		;a663   ; +0x13 nota
	call periodo		;a666   ; periodo: El periodo de la nota A, con su transporte y su desafinado
	ld a,(ix+013h)		;a669   ; +0x13 nota
	and a			;a66c
	jr z,nota_pon_A684		;a66d   ; nota_pon_A684
	bit 0,(ix+00ch)		;a66f   ; +0x0C marcas, 2
	jr z,nota_pon_A684		;a673   ; nota_pon_A684
	ld (ix+01dh),b		;a675   ; +0x1D ruido: periodo
	ld (ix+01ch),c		;a678   ; +0x1C ruido: lo que cambia
	ex af,af'			;a67b   ; guarda A
	jp z,nota_pon_A683		;a67c   ; nota_pon_A683
	ex af,af'			;a67f   ; guarda A
	jp nota_pon_A68A		;a680   ; nota_pon_A68A
nota_pon_A683:
	ex af,af'			;a683   ; guarda A
nota_pon_A684:
	ld (ix+017h),b		;a684   ; +0x17 periodo (alto)
	ld (ix+016h),c		;a687   ; +0x16 periodo (bajo)
nota_pon_A68A:
	ld a,(de)			;a68a
	cp 0e0h		;a68b   ; 0xE0: la duracion va en el byte siguiente
	jp nc,nota_larga		;a68d   ; nota_larga: Otra duracion
	ld a,(ix+012h)		;a690   ; si no la trae, la de costumbre
	jp nota_empieza		;a693   ; nota_empieza: La cuenta a cero, y la envolvente y el vibrato tambien si no esta liga
nota_larga:		; Otra duracion
	sub 0e0h		;a696
	jp nz,nota_tabla		;a698   ; nota_tabla: 0xE1 en adelante
	inc de			;a69b   ; al parametro
	ld a,(de)			;a69c   ; lo lee
	jp nota_dura		;a69d   ; nota_dura: La lee
nota_tabla:		; 0xE1 en adelante: una de las de la tabla
	ld hl,0b162h		;a6a0
	ld c,a			;a6a3
	ld b,000h		;a6a4
	add hl,bc			;a6a6
	ld a,(hl)			;a6a7
nota_dura:		; La lee
	inc de			;a6a8
nota_empieza:		; La cuenta a cero, y la envolvente y el vibrato tambien si no esta ligada
	ld (ix+00eh),a		;a6a9   ; +0x0E lo que dura la nota
	ld (ix+012h),a		;a6ac   ; +0x12 duracion de costumbre
	ld hl,0d803h		;a6af   ; 0xD803 marcas del sonido: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	sub a			;a6b2
	ld (ix+00dh),a		;a6b3   ; +0x0D cuadros de la nota
	ld (ix+01fh),a		;a6b6   ; +0x1F paso del vibrato
	ex af,af'			;a6b9   ; guarda A
	jr z,nota_nueva		;a6ba   ; nota_nueva: Desde el principio
	bit 4,(ix+000h)		;a6bc   ; +0x00 que suena: 0 tono, 1 ruido, 2 no toca el volumen, 3 la nota es el ruido, 4 ligada, 5 reinicia
	jr nz,nota_guarda		;a6c0   ; nota_guarda: Por donde sigue la partitura
nota_nueva:		; Desde el principio
	ld (ix+01eh),000h		;a6c2   ; +0x1E paso de la envolvente
	set 2,(ix+00bh)		;a6c6   ; +0x0B marcas
	set 6,(hl)		;a6ca
nota_guarda:		; Por donde sigue la partitura
	res 1,(ix+00ch)		;a6cc   ; +0x0C marcas, 2
	set 7,(hl)		;a6d0
	ld (ix+008h),d		;a6d2   ; +0x08 por donde va (alto)
	ld (ix+007h),e		;a6d5   ; +0x07 por donde va (bajo)
	exx			;a6d8   ; cambia de registros
	ld d,(ix+000h)		;a6d9   ; +0x00 que suena: 0 tono, 1 ruido, 2 no toca el volumen, 3 la nota es el ruido, 4 ligada, 5 reinicia
	ld e,(ix+00bh)		;a6dc   ; +0x0B marcas
	ld c,(ix+00ch)		;a6df   ; +0x0C marcas, 2
	exx			;a6e2   ; cambia de registros
	ret			;a6e3
periodo:		; El periodo de la nota A, con su transporte y su desafinado
	ld bc,00000h		;a6e4
	and a			;a6e7
	ret z			;a6e8
	bit 3,(ix+000h)		;a6e9   ; bit 3: la nota es el periodo del ruido
	jr nz,periodo_ruido		;a6ed   ; periodo_ruido: La nota, al ruido
	add a,(ix+004h)		;a6ef   ; +0x04 transporte
	add a,a			;a6f2   ; x2
	ld c,a			;a6f3
	ld a,(ix+009h)		;a6f4   ; +0x09 instrumento (0, PSG)
	and a			;a6f7
	jr z,periodo_psg		;a6f8   ; periodo_psg: PSG
	ld hl,0ad94h		;a6fa   ; FM: numero F y octava
	jp periodo_lee		;a6fd   ; periodo_lee: De la tabla
periodo_psg:		; PSG
	ld hl,0ae54h		;a700
periodo_lee:		; De la tabla
	add hl,bc			;a703
	ld c,(hl)			;a704
	inc hl			;a705
	ld b,(hl)			;a706
	ld a,(ix+021h)		;a707   ; +0x21 desafinado
	and a			;a70a
	ret z			;a70b
	ld h,000h		;a70c
	jp p,periodo_desafina		;a70e   ; periodo_desafina: El desafinado, con signo
	dec h			;a711
periodo_desafina:		; El desafinado, con signo
	ld l,a			;a712
	add hl,bc			;a713
	ld c,l			;a714
	ld b,h			;a715
	ret			;a716
periodo_ruido:		; La nota, al ruido
	ld c,a			;a717
	add a,(ix+004h)		;a718   ; +0x04 transporte
	dec a			;a71b
	ld (ix+01dh),a		;a71c   ; +0x1D ruido: periodo
	ret			;a71f

; ----------------------------------------------------------------------
; ===== ENVOLVENTE Y VIBRATO =====
; ----------------------------------------------------------------------
envolvente:		; El volumen de este cuadro
	ld hl,0b213h		;a720
	ld c,a			;a723
	ld b,000h		;a724
	add hl,bc			;a726
	ld e,(hl)			;a727
	inc hl			;a728
	ld d,(hl)			;a729
	ex de,hl			;a72a
	ld c,(ix+01eh)		;a72b   ; +0x1E paso de la envolvente
	add hl,bc			;a72e
	ld a,(hl)			;a72f
	and a			;a730
	jp p,env_paso		;a731   ; env_paso: Un paso mas
	cp 080h		;a734   ; 0x80: se queda en el ultimo
	jr nz,env_orden		;a736   ; env_orden: 0x81 a 0x84
	dec hl			;a738
	ld a,(hl)			;a739
	jp env_suma		;a73a   ; env_suma: Mas el volumen de la voz, sin pasar de cero
env_orden:		; 0x81 a 0x84: ordenes
	call orden_curva		;a73d   ; orden_curva: Ordenes de las envolventes y los vibratos
env_paso:		; Un paso mas
	inc c			;a740
	ld (ix+01eh),c		;a741   ; +0x1E paso de la envolvente
env_suma:		; Mas el volumen de la voz, sin pasar de cero
	add a,(ix+001h)		;a744   ; +0x01 volumen
	sub 00fh		;a747
	jp nc,env_guarda		;a749   ; env_guarda: El volumen de la voz
	sub a			;a74c
env_guarda:		; El volumen de la voz
	ld (0d85bh),a		;a74d   ; 0xD85B volumen de esta voz
	ret			;a750
orden_curva:		; Ordenes de las envolventes y los vibratos
	cp 081h		;a751
	jp nz,curva_vuelve		;a753   ; curva_vuelve: 0x82
curva_salta:		; 0x81: al punto que diga el byte siguiente
	inc hl			;a756   ; a donde
	ld a,c			;a757
	ld c,(hl)			;a758
	sbc hl,bc		;a759
	sub c			;a75b   ; el paso nuevo
	ld c,a			;a75c
	dec hl			;a75d
	ld a,(hl)			;a75e
	ret			;a75f
curva_vuelve:		; 0x82: al principio
	cp 082h		;a760
	jp nz,curva_espera		;a762   ; curva_espera: 0x83
	sbc hl,bc		;a765
	ld a,(hl)			;a767
	ld c,000h		;a768
	ret			;a76a
curva_espera:		; 0x83: se queda hasta que se suelte la nota
	cp 083h		;a76b
	jp nz,curva_repite		;a76d   ; curva_repite: 0x84
	exx			;a770   ; a las marcas
	bit 2,e		;a771   ; ¿nota soltada?
	exx			;a773   ; y de vuelta
	jr z,curva_suelta		;a774   ; curva_suelta: Ya soltada
	dec hl			;a776
	ld a,(hl)			;a777
	dec c			;a778
	ret			;a779
curva_suelta:		; Ya soltada: sigue
	inc c			;a77a
	inc hl			;a77b
	ld a,(hl)			;a77c
	ret			;a77d
curva_repite:		; 0x84: salta mientras no se suelte
	exx			;a77e   ; a las marcas
	bit 2,e		;a77f   ; ¿nota soltada?
	exx			;a781   ; y de vuelta
	jr nz,curva_salta		;a782   ; curva_salta: 0x81
	inc c			;a784
	inc c			;a785
	inc hl			;a786
	inc hl			;a787
	ld a,(hl)			;a788
	ret			;a789
vibrato:		; Lo que se suma al periodo este cuadro
	ld hl,0b1d5h		;a78a
	ld c,a			;a78d
	ld b,000h		;a78e
	add hl,bc			;a790
	ld e,(hl)			;a791
	inc hl			;a792
	ld d,(hl)			;a793
	ex de,hl			;a794
	ld c,(ix+01fh)		;a795   ; +0x1F paso del vibrato
	add hl,bc			;a798
	ld a,(hl)			;a799
	and a			;a79a
	jp p,vib_paso		;a79b   ; vib_paso: Un paso mas
	cp 085h		;a79e
	jp nc,vib_paso		;a7a0   ; vib_paso: Un paso mas
	call orden_curva		;a7a3   ; orden_curva: Ordenes de las envolventes y los vibratos
vib_paso:		; Un paso mas
	inc c			;a7a6
	ld (ix+01fh),c		;a7a7   ; +0x1F paso del vibrato
	ld e,(ix+003h)		;a7aa   ; +0x03 vibrato
	bit 7,e		;a7ad   ; ¿desliza?
	jp z,vib_suma		;a7af   ; bit 7: al reves
	cpl			;a7b2
	inc a			;a7b3
vib_suma:		; Se resta del periodo
	and a			;a7b4
	ret z			;a7b5
	ld b,000h		;a7b6
	ld c,a			;a7b8
	jp p,vib_pon		;a7b9   ; vib_pon: Lo apunta
	dec b			;a7bc
vib_pon:		; Lo apunta
	ld l,(ix+016h)		;a7bd   ; +0x16 periodo (bajo)
	ld h,(ix+017h)		;a7c0   ; +0x17 periodo (alto)
	ld a,h			;a7c3
	or l			;a7c4
	ret z			;a7c5
	ld a,h			;a7c6
	sbc hl,bc		;a7c7
	bit 6,e		;a7c9   ; ¿desliza hacia arriba?
	jp z,vib_pon_A7DF		;a7cb   ; vib_pon_A7DF
	cp h			;a7ce
	jr z,vib_pon_A7DF		;a7cf   ; vib_pon_A7DF
	bit 7,b		;a7d1
	jr z,vib_pon_A7DA		;a7d3   ; vib_pon_A7DA
	ld (ix+016h),0ffh		;a7d5   ; +0x16 periodo (bajo)
	ret			;a7d9
vib_pon_A7DA:
	ld (ix+016h),000h		;a7da   ; +0x16 periodo (bajo)
	ret			;a7de
vib_pon_A7DF:
	ld (ix+016h),l		;a7df   ; +0x16 periodo (bajo)
	ld (ix+017h),h		;a7e2   ; +0x17 periodo (alto)
	ret			;a7e5
portamento:		; Acerca el periodo que suena (+0x16) al de la nota (+0x1C)
	ld h,(ix+017h)		;a7e6   ; +0x17 periodo (alto)
	ld l,(ix+016h)		;a7e9   ; +0x16 periodo (bajo)
	ld a,l			;a7ec   ; ¿HL = 0?
	or h			;a7ed
	ret z			;a7ee   ; callada: no hay desde donde
	ld b,(ix+01dh)		;a7ef   ; +0x1D ruido: periodo
	ld c,(ix+01ch)		;a7f2   ; +0x1C ruido: lo que cambia
	ld a,(ix+009h)		;a7f5   ; +0x09 instrumento (0, PSG)
	and a			;a7f8
	jp nz,portamento_fm		;a7f9   ; en FM se compara la octava aparte
	push hl			;a7fc
	sbc hl,bc		;a7fd
	pop hl			;a7ff
	ret z			;a800   ; ya esta
	jr c,portamento_mas		;a801   ; portamento_mas: PSG, hacia arriba
	ld a,l			;a803
	sub (ix+020h)		;a804   ; +0x20 cuanto se desliza
	ld l,a			;a807
	jr nc,portamento_menos		;a808   ; portamento_menos: Sin pasarse
	dec h			;a80a
	jp portamento_menos		;a80b   ; portamento_menos: Sin pasarse
portamento_mas:		; PSG, hacia arriba
	ld a,l			;a80e
	add a,(ix+020h)		;a80f   ; +0x20 cuanto se desliza
	ld l,a			;a812
	jr nc,portamento_mas_A816		;a813   ; portamento_mas_A816
	inc h			;a815
portamento_mas_A816:
	push hl			;a816
	and a			;a817
	sbc hl,bc		;a818
	pop hl			;a81a
	jr z,portamento_guarda		;a81b   ; portamento_guarda: Lo apunta
	jr c,portamento_guarda		;a81d   ; portamento_guarda: Lo apunta
portamento_llega:		; Ya: justo en la nota
	ld (ix+017h),b		;a81f   ; +0x17 periodo (alto)
	ld (ix+016h),c		;a822   ; +0x16 periodo (bajo)
	ret			;a825
portamento_menos:		; Sin pasarse
	push hl			;a826
	and a			;a827
	sbc hl,bc		;a828
	pop hl			;a82a
	jr c,portamento_llega		;a82b   ; portamento_llega: Ya
portamento_guarda:		; Lo apunta
	ld (ix+017h),h		;a82d   ; +0x17 periodo (alto)
	ld (ix+016h),l		;a830   ; +0x16 periodo (bajo)
portamento_guarda_A833:
	ret			;a833
portamento_fm:		; FM: con la misma octava se compara el numero F
	ld a,h			;a834
	cp b			;a835
	jr nz,portamento_octava		;a836   ; portamento_octava: De otra octava
	ld a,l			;a838
	cp c			;a839
	jr z,portamento_guarda_A833		;a83a   ; portamento_guarda_A833
	jr c,portamento_fm_A84A		;a83c   ; portamento_fm_A84A
	sub (ix+020h)		;a83e   ; +0x20 cuanto se desliza
	jr c,portamento_fm_A846		;a841   ; portamento_fm_A846
portamento_fm_A843:
	cp c			;a843
	jr nc,portamento_fm_A852		;a844   ; portamento_fm_A852
portamento_fm_A846:
	ld (ix+016h),c		;a846   ; +0x16 periodo (bajo)
	ret			;a849
portamento_fm_A84A:
	add a,(ix+020h)		;a84a   ; +0x20 cuanto se desliza
	jr c,portamento_fm_A846		;a84d   ; portamento_fm_A846
portamento_fm_A84F:
	cp c			;a84f
	jr nc,portamento_fm_A846		;a850   ; portamento_fm_A846
portamento_fm_A852:
	ld (ix+016h),a		;a852   ; +0x16 periodo (bajo)
	ret			;a855
portamento_octava:		; De otra octava: suma o resta y, al pasar de 256, cambia de octava
	ld a,l			;a856
	jr c,portamento_octava_A870		;a857   ; portamento_octava_A870
	sub (ix+020h)		;a859   ; +0x20 cuanto se desliza
	jr z,portamento_octava_A860		;a85c   ; portamento_octava_A860
	jr nc,portamento_fm_A852		;a85e   ; portamento_fm_A852
portamento_octava_A860:
	sub 001h		;a860
	ld l,a			;a862
	dec h			;a863
	dec h			;a864
	ld (ix+017h),h		;a865   ; +0x17 periodo (alto)
	ld a,h			;a868
	cp b			;a869
	jr nz,portamento_octava_A881		;a86a   ; portamento_octava_A881
	ld a,l			;a86c
	jp portamento_fm_A843		;a86d   ; portamento_fm_A843
portamento_octava_A870:
	add a,(ix+020h)		;a870   ; +0x20 cuanto se desliza
	jr nc,portamento_fm_A852		;a873   ; portamento_fm_A852
	inc a			;a875
	ld l,a			;a876
	inc h			;a877
	inc h			;a878
	ld (ix+017h),h		;a879   ; +0x17 periodo (alto)
	ld a,h			;a87c
	cp b			;a87d
	ld a,l			;a87e
	jr z,portamento_fm_A84F		;a87f   ; portamento_fm_A84F
portamento_octava_A881:
	ld (ix+016h),l		;a881   ; +0x16 periodo (bajo)
	ret			;a884
ruido_cambia:		; El ruido cambia por cuadro
	ld a,(ix+01ch)		;a885   ; +0x1C ruido: lo que cambia
	and a			;a888
	ret z			;a889
	jp m,ruido_tono		;a88a   ; ruido_tono: Negativo
	add a,(ix+01dh)		;a88d   ; +0x1D ruido: periodo
	ld (ix+01dh),a		;a890   ; +0x1D ruido: periodo
	ret			;a893
ruido_tono:		; Negativo: sale del propio tono
	ld a,(ix+016h)		;a894   ; +0x16 periodo (bajo)
	rrca			;a897
	rrca			;a898
	and 01fh		;a899
	ld (ix+01dh),a		;a89b   ; +0x1D ruido: periodo
	ret			;a89e

; ----------------------------------------------------------------------
; ===== PREPARAR LO QUE VA A LOS CHIPS =====
; ----------------------------------------------------------------------
calla_chips:		; Mezclador cerrado y volumenes a cero
	ld a,0b8h		;a89f
	ld (0d80bh),a		;a8a1   ; 0xD80B PSG, R7: mezclador
	sub a			;a8a4
	ld (0d80ch),a		;a8a5   ; 0xD80C PSG, volumen A
	ld (0d80dh),a		;a8a8   ; 0xD80D PSG, volumen B
	ld (0d80eh),a		;a8ab   ; 0xD80E PSG, volumen C
	ld a,(0d859h)		;a8ae   ; 0xD859 que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;a8b1
	ret p			;a8b2   ; sin FM, ya esta
	and 040h		;a8b3
	xor 040h		;a8b5
	srl a		;a8b7
	ld (0d840h),a		;a8b9   ; 0xD840 FM: tambores que suenan
	ld (0d841h),a		;a8bc   ; 0xD841 FM: tambores que vuelven a sonar
	sub a			;a8bf   ; los nueve canales de FM
	ld (0d81ch),a		;a8c0   ; 0xD81C FM: tono, alto (9)
	ld (0d81dh),a		;a8c3
	ld (0d81eh),a		;a8c6
	ld (0d81fh),a		;a8c9
	ld (0d820h),a		;a8cc
	ld (0d821h),a		;a8cf
	ld (0d822h),a		;a8d2
	ld (0d823h),a		;a8d5
	ld (0d824h),a		;a8d8
	dec a			;a8db
	ld (0d82bh),a		;a8dc   ; 0xD82B FM: volumen de los tambores (3)
	ld (0d82ch),a		;a8df
	ld (0d82dh),a		;a8e2
	ret			;a8e5
voz_chip:		; El tono y el volumen de la voz, al canal que le toca
	exx			;a8e6   ; a las marcas
	ld a,d			;a8e7
	exx			;a8e8
	ld b,a			;a8e9
	bit 5,a		;a8ea   ; bit 5: calla los demas
	call nz,calla_chips		;a8ec   ; calla_chips: Mezclador cerrado y volumenes a cero
	exx			;a8ef   ; cambia de registros
	ld a,e			;a8f0
	bit 1,c		;a8f1   ; ¿repetida, no suena?
	exx			;a8f3   ; cambia de registros
	ret nz			;a8f4   ; repetida: no suena, pero sigue
	bit 3,a		;a8f5   ; ¿esta en el fundido?
	jr z,voz_chip_A909		;a8f7   ; voz_chip_A909
	ld de,(0d812h)		;a8f9   ; 0xD812 fundido: volumen
	ld a,(0d85bh)		;a8fd   ; 0xD85B volumen de esta voz
	add a,e			;a900   ; su volumen, menos lo que haya bajado el fundido
	sub 00fh		;a901
	jr nc,voz_chip_A906		;a903   ; voz_chip_A906
	sub a			;a905
voz_chip_A906:
	ld (0d85bh),a		;a906   ; 0xD85B volumen de esta voz
voz_chip_A909:
	ld e,(ix+016h)		;a909   ; +0x16 periodo (bajo)
	ld d,(ix+017h)		;a90c   ; +0x17 periodo (alto)
	ld c,(ix+006h)		;a90f   ; +0x06 canal del chip
	exx			;a912   ; a las marcas
	bit 0,e		;a913   ; ¿suena tambien en otro canal?
	exx			;a915   ; y de vuelta
	jp z,canal		;a916   ; canal: Un canal
	ld a,(ix+013h)		;a919   ; +0x13 nota
	and a			;a91c
	ret z			;a91d   ; callada
	push bc			;a91e
	ld h,(ix+009h)		;a91f   ; +0x09 instrumento (0, PSG)
	ld a,(0d85bh)		;a922   ; 0xD85B volumen de esta voz
	ld l,a			;a925
	push hl			;a926
	ld l,(ix+022h)		;a927   ; +0x22 segunda voz (bajo)
	ld h,(ix+023h)		;a92a   ; +0x23 segunda voz (alto)
	push hl			;a92d
	ld a,(hl)			;a92e
	and a			;a92f   ; volumen propio o el de la voz
	jp p,doble_primera		;a930   ; doble_primera: La primera
	exx			;a933   ; a las marcas
	bit 3,e		;a934   ; y la segunda voz, igual
	exx			;a936   ; y de vuelta
	ld a,(ix+001h)		;a937   ; +0x01 volumen
	jp z,voz_chip_A947		;a93a   ; voz_chip_A947
	ld hl,(0d812h)		;a93d   ; 0xD812 fundido: volumen
	add a,l			;a940
	sub 00fh		;a941
	jp nc,voz_chip_A947		;a943   ; voz_chip_A947
	sub a			;a946
voz_chip_A947:
	ld (0d85bh),a		;a947   ; 0xD85B volumen de esta voz
doble_primera:		; La primera
	push de			;a94a
	call canal		;a94b   ; canal: Un canal
	pop de			;a94e
	pop hl			;a94f
	pop bc			;a950
	ld a,(hl)			;a951
	add a,c			;a952
	and 07fh		;a953
	sub 00fh		;a955
	jr nc,doble_segunda		;a957   ; su volumen
	sub a			;a959
doble_segunda:		; El segundo canal, con su instrumento, octava y desafinado
	ld (0d85bh),a		;a95a   ; 0xD85B volumen de esta voz
	inc hl			;a95d
	ld a,(hl)			;a95e
	ld (ix+009h),a		;a95f   ; +0x09 instrumento (0, PSG)
	inc hl			;a962
	ld c,(hl)			;a963
	inc hl			;a964
	and a			;a965
	ld a,(hl)			;a966
	jp nz,doble_fm		;a967   ; en el PSG, la octava divide
	and 0f0h		;a96a
	jr z,doble_desafina		;a96c   ; doble_desafina: El desafinado, con signo
	jp m,doble_aguda		;a96e   ; doble_aguda: Una octava mas grave
doble_grave:		; Una octava mas aguda
	srl d		;a971
	rr e		;a973
	sub 010h		;a975
	jr nz,doble_grave		;a977   ; doble_grave: Una octava mas aguda
	jp doble_desafina		;a979   ; doble_desafina: El desafinado, con signo
doble_aguda:		; Una octava mas grave
	sla e		;a97c
	rl d		;a97e
	add a,010h		;a980
	jr nz,doble_aguda		;a982   ; doble_aguda: Una octava mas grave
	jp doble_desafina		;a984   ; doble_desafina: El desafinado, con signo
doble_fm:		; En FM se suma a la octava
	and 0f0h		;a987
	rrca			;a989   ; de 16 en 16
	rrca			;a98a
	rrca			;a98b
	add a,d			;a98c
	and 00fh		;a98d   ; la octava
	ld d,a			;a98f
doble_desafina:		; El desafinado, con signo
	ld a,b			;a990
	ld b,000h		;a991
	bit 7,c		;a993
	jr z,doble_toca		;a995   ; doble_toca: La segunda
	dec b			;a997
doble_toca:		; La segunda
	ex de,hl			;a998
	add hl,bc			;a999
	ex de,hl			;a99a
	pop bc			;a99b
	push af			;a99c
	ld a,(hl)			;a99d
	and 00fh		;a99e
	ld c,a			;a9a0
	call canal		;a9a1   ; canal: Un canal
	pop af			;a9a4
	ld (ix+009h),a		;a9a5   ; +0x09 instrumento (0, PSG)
	ret			;a9a8
canal:		; Un canal: FM si tiene instrumento, PSG si no
	ld a,(ix+009h)		;a9a9   ; +0x09 instrumento (0, PSG)
	and a			;a9ac
	jp z,canal_psg		;a9ad   ; canal_psg: Un canal del PSG
	bit 0,b		;a9b0
	jp z,tambores		;a9b2   ; tambores: El tambor de la voz, si suena ruido
	ld hl,0d813h		;a9b5   ; 0xD813 FM: tono, bajo (9 canales)
	ld b,000h		;a9b8
	add hl,bc			;a9ba
	ld c,009h		;a9bb
	ld a,d			;a9bd   ; sin periodo: apagado
	or e			;a9be
	jr nz,canal_fm		;a9bf   ; canal_fm: Tono, tecla, instrumento y volumen
	add hl,bc			;a9c1
	ld (hl),000h		;a9c2
	add hl,bc			;a9c4
	ld (hl),01fh		;a9c5
	jp tambores		;a9c7   ; tambores: El tambor de la voz, si suena ruido
canal_fm:		; Tono, tecla, instrumento y volumen
	ld (hl),e			;a9ca
	add hl,bc			;a9cb
	ld a,(ix+00ah)		;a9cc   ; +0x0A tambor
	and 020h		;a9cf   ; sostenida
	or d			;a9d1
	or 080h		;a9d2
	exx			;a9d4   ; a las marcas
	bit 2,e		;a9d5   ; ¿nota soltada?
	exx			;a9d7   ; y de vuelta
	jr z,canal_tecla		;a9d8   ; canal_tecla: La tecla
	set 4,a		;a9da
canal_tecla:		; La tecla
	ld (hl),a			;a9dc
	ld a,(0d803h)		;a9dd   ; 0xD803 marcas del sonido: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	bit 7,a		;a9e0   ; nota nueva
	jr z,canal_instrumento		;a9e2   ; canal_instrumento: El instrumento
	bit 6,a		;a9e4   ; nota nueva: hay que volver a pulsar
	jr z,canal_instrumento		;a9e6   ; canal_instrumento: El instrumento
	set 6,(hl)		;a9e8
canal_instrumento:		; El instrumento
	add hl,bc			;a9ea
	ld a,(0d859h)		;a9eb   ; 0xD859 que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	bit 5,a		;a9ee   ; MSX-AUDIO
	jp z,canal_music		;a9f0   ; en MSX-AUDIO, su numero
	push hl			;a9f3
	add hl,bc			;a9f4
	ld a,(ix+009h)		;a9f5   ; +0x09 instrumento (0, PSG)
	ld (hl),a			;a9f8
	pop hl			;a9f9
	ld c,b			;a9fa
	jp canal_volumen		;a9fb   ; canal_volumen: El volumen va al reves
canal_music:		; En MSX-MUSIC, los 15 de la ROM del chip o el propio
	ld a,(ix+009h)		;a9fe   ; +0x09 instrumento (0, PSG)
	ld b,a			;aa01
	cp 010h		;aa02
	jr c,canal_propio		;aa04   ; canal_propio: De 16 en adelante, el propio
	sub a			;aa06
canal_propio:		; De 16 en adelante, el propio
	rlca			;aa07
	rlca			;aa08
	rlca			;aa09
	rlca			;aa0a
	ld c,a			;aa0b
	jr nz,canal_volumen		;aa0c   ; canal_volumen: El volumen va al reves
	ld a,(0d857h)		;aa0e   ; 0xD857 FM: instrumento propio; bit 7, por mandar
	cp b			;aa11   ; ¿es otro?
	jr z,canal_volumen		;aa12   ; canal_volumen: El volumen va al reves
	ld a,b			;aa14
	set 7,a		;aa15
	ld (0d857h),a		;aa17   ; 0xD857 FM: instrumento propio; bit 7, por mandar
canal_volumen:		; El volumen va al reves
	ld a,(0d85bh)		;aa1a   ; 0xD85B volumen de esta voz
	xor 00fh		;aa1d
	or c			;aa1f
	ld (hl),a			;aa20

; ----------------------------------------------------------------------
; ===== TAMBORES DE FM =====
; ----------------------------------------------------------------------
tambores:		; El tambor de la voz, si suena ruido
	exx			;aa21   ; a las marcas
	bit 1,d		;aa22   ; ¿suena ruido?
	exx			;aa24   ; y de vuelta
	ret z			;aa25
	ld a,(ix+00ah)		;aa26   ; +0x0A tambor
	and 007h		;aa29
	cp 005h		;aa2b   ; cinco tambores; de 5 en adelante, el ruido del PSG
	ld b,000h		;aa2d
	jr c,tambor_fm		;aa2f   ; tambor_fm: Uno de los cinco
	sub 005h		;aa31
	ld c,a			;aa33
	ld a,e			;aa34   ; ¿DE = 0?
	or d			;aa35
	jr nz,tambor_ruido_psg		;aa36   ; tambor_ruido_psg: Al ruido del PSG
	ld (0d85bh),a		;aa38   ; 0xD85B volumen de esta voz
	jp psg_sin_ruido		;aa3b   ; psg_sin_ruido: Cierra el ruido de su canal
tambor_ruido_psg:		; Al ruido del PSG
	ld de,00000h		;aa3e
	jp psg_con_ruido		;aa41   ; psg_con_ruido: Abre el ruido
tambor_fm:		; Uno de los cinco
	ld c,a			;aa44
	ld hl,0aab2h		;aa45
	add hl,bc			;aa48
	ld a,e			;aa49   ; ¿DE = 0?
	or d			;aa4a
	jr nz,tambor_pulsa		;aa4b   ; tambor_pulsa: Suena
	call tambor_quita		;aa4d   ; tambor_quita: Lo suelta
	ld e,00fh		;aa50
	jp tambor_donde		;aa52   ; tambor_donde: El registro y la mitad que le toca
tambor_quita:		; Lo suelta
	ld a,(hl)			;aa55
	xor 0ffh		;aa56
	ld b,a			;aa58
	ld a,(0d840h)		;aa59   ; 0xD840 FM: tambores que suenan
	and b			;aa5c
	ld (0d840h),a		;aa5d   ; 0xD840 FM: tambores que suenan
	ld (0d841h),a		;aa60   ; 0xD841 FM: tambores que vuelven a sonar
	ret			;aa63
tambor_pulsa:		; Suena
	exx			;aa64   ; a las marcas
	bit 2,e		;aa65   ; ¿nota soltada?
	exx			;aa67   ; y de vuelta
	jr nz,tambor_nuevo		;aa68   ; tambor_nuevo: Y si es nota nueva, se vuelve a pulsar
	call tambor_quita		;aa6a   ; tambor_quita: Lo suelta
	jp tambor_volumen		;aa6d   ; tambor_volumen: Su volumen, al reves
tambor_nuevo:		; Y si es nota nueva, se vuelve a pulsar
	ld a,(0d840h)		;aa70   ; 0xD840 FM: tambores que suenan
	or (hl)			;aa73
	ld (0d840h),a		;aa74   ; 0xD840 FM: tambores que suenan
	ld a,(0d803h)		;aa77   ; 0xD803 marcas del sonido: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	bit 7,a		;aa7a   ; nota nueva
	jr nz,tambor_volumen		;aa7c   ; tambor_volumen: Su volumen, al reves
	ld a,(0d841h)		;aa7e   ; 0xD841 FM: tambores que vuelven a sonar
	or (hl)			;aa81
	ld (0d841h),a		;aa82   ; 0xD841 FM: tambores que vuelven a sonar
tambor_volumen:		; Su volumen, al reves
	ld a,(0d85bh)		;aa85   ; 0xD85B volumen de esta voz
	xor 00fh		;aa88
	ld e,a			;aa8a
tambor_donde:		; El registro y la mitad que le toca
	ld hl,0d82bh		;aa8b   ; 0xD82B FM: volumen de los tambores (3)
	ld a,c			;aa8e
	cp 003h		;aa8f
	jr c,tambor_donde2		;aa91   ; tambor_donde2: Los otros
	inc hl			;aa93
tambor_donde2:		; Los otros
	cp 001h		;aa94
	jr c,tambor_mitad		;aa96   ; tambor_mitad: Mitad alta o baja
	inc hl			;aa98
	inc a			;aa99
tambor_mitad:		; Mitad alta o baja
	and 001h		;aa9a
	jr nz,tambor_alta		;aa9c   ; tambor_alta: La mitad alta
	ld a,(hl)			;aa9e
	and 0f0h		;aa9f
	or e			;aaa1
	ld (hl),a			;aaa2
	ret			;aaa3
tambor_alta:		; La mitad alta
	ld a,(hl)			;aaa4
	and 00fh		;aaa5   ; la mitad baja se queda
	rlc e		;aaa7   ; a la mitad alta
	rlc e		;aaa9
	rlc e		;aaab
	rlc e		;aaad
	or e			;aaaf
	ld (hl),a			;aab0   ; las dos mitades
	ret			;aab1

; ----------------------------------------------------------------------
; DATOS tambores_bits: El bit de cada tambor en el registro 0x0E
;   0xaab2..0xaab7  (5 bytes)
DATA_tambores_bits:
	defb 010h,008h,001h,002h,004h	; aab2

; ======================================================================
; CODIGO 0xaab7..0xab24  (109 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== PSG =====
; ----------------------------------------------------------------------
canal_psg:		; Un canal del PSG
	ld a,e			;aab7   ; ¿DE = 0?
	or d			;aab8
	jr nz,canal_psg_AAC6		;aab9   ; canal_psg_AAC6
	exx			;aabb   ; a las marcas
	bit 2,d		;aabc   ; ¿sin tocar el volumen?
	exx			;aabe   ; y de vuelta
	ret nz			;aabf
	ld (0d85bh),a		;aac0   ; 0xD85B volumen de esta voz
	jp psg_tono		;aac3   ; psg_tono: Con tono
canal_psg_AAC6:
	ld a,(0d85bh)		;aac6   ; 0xD85B volumen de esta voz
	and a			;aac9
	jr nz,psg_tono		;aaca   ; psg_tono: Con tono
	exx			;aacc   ; a las marcas
	bit 2,d		;aacd   ; ¿sin tocar el volumen?
	exx			;aacf   ; y de vuelta
	ret nz			;aad0
psg_tono:		; Con tono
	bit 0,b		;aad1
	jr nz,psg_ruido		;aad3   ; psg_ruido: Con ruido
	ld de,00000h		;aad5
psg_ruido:		; Con ruido
	bit 1,b		;aad8
	ld b,000h		;aada
	jr nz,psg_con_ruido		;aadc   ; psg_con_ruido: Abre el ruido
psg_sin_ruido:		; Cierra el ruido de su canal
	ld hl,0ab27h		;aade
	add hl,bc			;aae1
	ld a,(0d80bh)		;aae2   ; 0xD80B PSG, R7: mezclador
	or (hl)			;aae5
	jp psg_pon		;aae6   ; psg_pon: Mezclador, volumen y periodo del canal
psg_con_ruido:		; Abre el ruido
	ld a,(ix+01dh)		;aae9   ; +0x1D ruido: periodo
	ld (0d80ah),a		;aaec   ; 0xD80A PSG, R6: ruido
	ld hl,0ab24h		;aaef
	add hl,bc			;aaf2
	ld a,(0d80bh)		;aaf3   ; 0xD80B PSG, R7: mezclador
	and (hl)			;aaf6
psg_pon:		; Mezclador, volumen y periodo del canal
	push af			;aaf7
	ld hl,0d80ch		;aaf8   ; 0xD80C PSG, volumen A
	add hl,bc			;aafb
	ld a,(hl)			;aafc
	and a			;aafd
	ld a,(0d85bh)		;aafe   ; 0xD85B volumen de esta voz
	jr z,psg_periodo		;ab01   ; psg_periodo: El periodo
	exx			;ab03   ; ¿se guarda el volumen que tuviera?
	bit 3,d		;ab04   ; ¿la nota es el ruido?
	exx			;ab06   ; y de vuelta
	jr z,psg_periodo		;ab07   ; psg_periodo: El periodo
	exx			;ab09   ; a las marcas
	bit 2,d		;ab0a   ; ¿sin tocar el volumen?
	exx			;ab0c   ; y de vuelta
	jr z,psg_periodo		;ab0d   ; psg_periodo: El periodo
	ld (hl),a			;ab0f
	pop af			;ab10
	ld (0d80bh),a		;ab11   ; 0xD80B PSG, R7: mezclador
	ret			;ab14
psg_periodo:		; El periodo
	ld (hl),a			;ab15
	ld hl,0d804h		;ab16   ; 0xD804 registros del PSG
	sla c		;ab19   ; x2
	add hl,bc			;ab1b
	ld (hl),e			;ab1c
	inc hl			;ab1d
	ld (hl),d			;ab1e
	pop af			;ab1f
	ld (0d80bh),a		;ab20   ; 0xD80B PSG, R7: mezclador
	ret			;ab23

; ----------------------------------------------------------------------
; DATOS psg_bits: Los bits del mezclador: tres para abrir y tres para cerrar
;   0xab24..0xab2a  (6 bytes)
DATA_psg_bits:
	defb 0f7h,0efh,0dfh,008h,010h,020h	; ab24

; ======================================================================
; CODIGO 0xab2a..0xad7a  (592 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== PREPARAR LOS CHIPS =====
; ----------------------------------------------------------------------
prepara:		; Apunta que chip hay y lo deja en su sitio
	ld (0d859h),a		;ab2a   ; 0xD859 que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;ab2d
	jp z,prepara_fin		;ab2e   ; prepara_fin: Sin instrumento propio ni nota nueva
	ld b,009h		;ab31
	bit 6,a		;ab33   ; sin tambores no hace falta su tono
	call z,prepara_AB3A		;ab35   ; prepara_AB3A
	jr prepara_vol_AB9C		;ab38   ; prepara_vol_AB9C
prepara_AB3A:
	ld hl,0b04dh		;ab3a   ; los tonos de los tambores
	ld bc,0067ch		;ab3d
	bit 5,a		;ab40
	jr z,prepara_tono		;ab42   ; prepara_tono: Registro y valor
	ld de,0000ch		;ab44   ; los del MSX-AUDIO, 12 bytes mas alla
	add hl,de			;ab47
	ld c,0c0h		;ab48
prepara_tono:		; Registro y valor
	ld a,(hl)			;ab4a
	inc hl			;ab4b
	out (c),a		;ab4c
	inc c			;ab4e
	ld a,(hl)			;ab4f
	out (c),a		;ab50
	inc hl			;ab52
	dec c			;ab53
	call espera_chip		;ab54   ; espera_chip: Pierde tiempo entre escrituras
	djnz prepara_tono		;ab57   ; prepara_tono: Registro y valor
	ld a,c			;ab59
	cp 07ch		;ab5a
	jr z,prepara_music		;ab5c   ; prepara_music: Los volumenes de los tambores del MSX-MUSIC, a cero
prepara_op:		; Los operadores de los tambores del MSX-AUDIO
	ld c,030h		;ab5e
prepara_reg:		; Un registro
	ld a,b			;ab60
	or c			;ab61
	out (0c0h),a		;ab62   ; registro del MSX-AUDIO
	ld a,(hl)			;ab64
	out (0c1h),a		;ab65   ; su valor
	inc hl			;ab67
	and 000h		;ab68
	and 000h		;ab6a
	ld a,c			;ab6c
	add a,020h		;ab6d
	ld c,a			;ab6f
	cp 0b0h		;ab70
	jr nz,prepara_reg		;ab72   ; prepara_reg: Un registro
	inc b			;ab74
	ld a,b			;ab75
	cp 006h		;ab76
	jr nz,prepara_op		;ab78   ; prepara_op: Los operadores de los tambores del MSX-AUDIO
	ld hl,0ffffh		;ab7a
	ld (0d854h),hl		;ab7d   ; 0xD854 FM: tambores, lo mandado
	ld (0d855h),hl		;ab80   ; 0xD855 FM: tambores, lo mandado
	ret			;ab83
prepara_music:		; Los volumenes de los tambores del MSX-MUSIC, a cero
	ld bc,00336h		;ab84
	ld hl,0d854h		;ab87   ; 0xD854 FM: tambores, lo mandado
prepara_vol:		; Uno
	ld a,c			;ab8a
	out (07ch),a		;ab8b   ; registro del MSX-MUSIC
	ld a,0ffh		;ab8d
	out (07dh),a		;ab8f   ; su valor
	ld (hl),a			;ab91
	inc c			;ab92
	inc hl			;ab93
	call espera_chip		;ab94   ; espera_chip: Pierde tiempo entre escrituras
	djnz prepara_vol		;ab97   ; prepara_vol: Uno
	ld b,006h		;ab99
	ret			;ab9b
prepara_vol_AB9C:
	call prepara_vol_ABA1		;ab9c   ; prepara_vol_ABA1
	jr prepara_copia_ABD0		;ab9f   ; prepara_copia_ABD0
prepara_vol_ABA1:
	ld a,(0d859h)		;aba1   ; 0xD859 que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	bit 5,a		;aba4   ; MSX-AUDIO
	ld c,0a0h		;aba6
	jr nz,prepara_vol_ABAC		;aba8   ; prepara_vol_ABAC
	ld c,010h		;abaa
prepara_vol_ABAC:
	ld de,0d842h		;abac   ; 0xD842 FM: lo ultimo mandado
	ld hl,0d84bh		;abaf   ; 0xD84B FM: el volumen mandado
prepara_vol_ABB2:
	ld a,c			;abb2
	cp 019h		;abb3
	jp c,prepara_vol_ABBF		;abb5   ; prepara_vol_ABBF
	out (0c0h),a		;abb8   ; registro del MSX-AUDIO
	sub a			;abba
	out (0c1h),a		;abbb   ; su valor
	jr prepara_copia		;abbd   ; prepara_copia: Y su copia
prepara_vol_ABBF:
	out (07ch),a		;abbf   ; registro del MSX-MUSIC
	sub a			;abc1
	out (07dh),a		;abc2   ; su valor
prepara_copia:		; Y su copia
	ld (de),a			;abc4
	ld (hl),0ffh		;abc5
	inc de			;abc7
	inc hl			;abc8
	inc c			;abc9
	call espera_corta		;abca   ; espera_corta: Solo la llamada y el `ret`
	djnz prepara_vol_ABB2		;abcd   ; prepara_vol_ABB2
	ret			;abcf
prepara_copia_ABD0:
	ld a,(0d859h)		;abd0   ; 0xD859 que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	bit 5,a		;abd3   ; MSX-AUDIO
	jr z,prepara_fin		;abd5   ; prepara_fin: Sin instrumento propio ni nota nueva
	ld hl,0d82eh		;abd7   ; 0xD82E FM: instrumento de cada canal
	ld de,0d82fh		;abda   ; 0xD82F FM: instrumento, siguiente
	ld bc,00011h		;abdd
	ld (hl),0ffh		;abe0
	ldir		;abe2
	ld a,001h		;abe4   ; registro 1 del MSX-AUDIO
	out (0c0h),a		;abe6   ; registro del MSX-AUDIO
	sub a			;abe8
	out (0c1h),a		;abe9   ; su valor
prepara_fin:		; Sin instrumento propio ni nota nueva
	sub a			;abeb
	ld (0d857h),a		;abec   ; 0xD857 FM: instrumento propio; bit 7, por mandar
	sub a			;abef
	ld (0d803h),a		;abf0   ; 0xD803 marcas del sonido: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	dec a			;abf3
	ld (0d80dh),a		;abf4   ; 0xD80D PSG, volumen B

; ----------------------------------------------------------------------
; ===== PARAR, PAUSAR Y TOCAR =====
; ----------------------------------------------------------------------
calla_todo:		; Las nueve voces paradas y los chips callados
	push ix		;abf7
	ld ix,0d85ch		;abf9   ; 0xD85C voz 0
	ld de,00026h		;abfd   ; 0x26 bytes por ficha
	ld b,009h		;ac00
	sub a			;ac02
calla_voz:		; Una voz
	ld (ix+000h),a		;ac03   ; +0x00 que suena: 0 tono, 1 ruido, 2 no toca el volumen, 3 la nota es el ruido, 4 ligada, 5 reinicia
	add ix,de		;ac06
	djnz calla_voz		;ac08   ; calla_voz: Una voz
	pop ix		;ac0a
	ld a,(0d803h)		;ac0c   ; 0xD803 marcas del sonido: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	res 5,a		;ac0f   ; ya no: hay fundido
	ld (0d803h),a		;ac11   ; 0xD803 marcas del sonido: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	ld a,00fh		;ac14
	ld (0d812h),a		;ac16   ; 0xD812 fundido: volumen
	di			;ac19
	call calla_chips		;ac1a   ; calla_chips: Mezclador cerrado y volumenes a cero
	push ix		;ac1d
	push iy		;ac1f
	call a_los_chips		;ac21   ; a_los_chips: Manda solo lo que ha cambiado
	pop iy		;ac24
	pop ix		;ac26
	ld a,(0d859h)		;ac28   ; 0xD859 que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	ret			;ac2b
pide:		; Toca el sonido A sin tocar los registros de quien llama
	push bc			;ac2c
	push de			;ac2d
	push hl			;ac2e   ; lo guarda todo
	push ix		;ac2f
	di			;ac31   ; sin interrupciones mientras reparte
	call pon_sonido		;ac32   ; pon_sonido: Reparte las voces del sonido A
	ei			;ac35
	pop ix		;ac36
	pop hl			;ac38
	pop de			;ac39
	pop bc			;ac3a
	ret			;ac3b
pide_AC3C:
	di			;ac3c
	push de			;ac3d
	push hl			;ac3e
	push ix		;ac3f
	ld (0d80fh),a		;ac41   ; 0xD80F fundido: rapidez
	sub a			;ac44
	ld (0d810h),a		;ac45   ; 0xD810 fundido: cuenta
	ld ix,0d85ch		;ac48   ; 0xD85C voz 0
pide_AC4C:
	ld e,a			;ac4c
	ld a,(ix+000h)		;ac4d   ; +0x00 que suena: 0 tono, 1 ruido, 2 no toca el volumen, 3 la nota es el ruido, 4 ligada, 5 reinicia
	and a			;ac50
	ld a,e			;ac51
	jr z,pide_AC5B		;ac52   ; pide_AC5B
	or (ix+00bh)		;ac54   ; +0x0B marcas
	set 3,(ix+00bh)		;ac57   ; +0x0B marcas
pide_AC5B:
	ld de,00026h		;ac5b   ; 0x26 bytes por ficha
	add ix,de		;ac5e
	djnz pide_AC4C		;ac60   ; pide_AC4C
	pop ix		;ac62
	push af			;ac64
	ld hl,0d803h		;ac65   ; 0xD803 marcas del sonido: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	bit 7,c		;ac68
	res 7,c		;ac6a
	jr nz,pide_AC78		;ac6c   ; pide_AC78
	res 4,(hl)		;ac6e   ; ya no: fundido hacia arriba
	ld a,c			;ac70
	ld (0d811h),a		;ac71   ; 0xD811 fundido: hasta
	ld c,000h		;ac74
	jr pide_AC80		;ac76   ; pide_AC80
pide_AC78:
	set 4,(hl)		;ac78   ; fundido hacia arriba
	ld a,c			;ac7a
	ld (0d811h),a		;ac7b   ; 0xD811 fundido: hasta
	ld c,00fh		;ac7e
pide_AC80:
	pop af			;ac80
	bit 5,(hl)		;ac81   ; hay fundido
	set 5,(hl)		;ac83   ; hay fundido
	jr z,pide_AC8B		;ac85   ; pide_AC8B
	bit 3,a		;ac87
	jr nz,pide_AC8F		;ac89   ; pide_AC8F
pide_AC8B:
	ld a,c			;ac8b
	ld (0d812h),a		;ac8c   ; 0xD812 fundido: volumen
pide_AC8F:
	pop hl			;ac8f
	pop de			;ac90
	ei			;ac91
	ret			;ac92
pide_AC93:
	ld a,003h		;ac93
pide_AC95:
	ld (0d803h),a		;ac95   ; 0xD803 marcas del sonido: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	ret			;ac98
pide_AC99:
	ld a,001h		;ac99
	jr pide_AC95		;ac9b   ; pide_AC95

; ----------------------------------------------------------------------
; ===== PONER EN MARCHA UN SONIDO =====
; ----------------------------------------------------------------------
pon_sonido:		; Reparte las voces del sonido A
	ld c,a			;ac9d
	add a,a			;ac9e   ; x2
	ld e,a			;ac9f
	ld d,000h		;aca0
	ld hl,0b173h		;aca2   ; la tabla de los sonidos
	add hl,de			;aca5
	ld e,(hl)			;aca6
	inc hl			;aca7
	ld d,(hl)			;aca8
	ex de,hl			;aca9
	ld a,(hl)			;acaa
	inc hl			;acab
	and a			;acac
	jr nz,pon_reparto		;acad   ; si empieza por 0, lo que sigue es codigo
	jp (hl)			;acaf
pon_sonido_ACB0:
	pop hl			;acb0
	ld a,(hl)			;acb1
	add a,a			;acb2   ; x2
	ld e,a			;acb3
	ld d,000h		;acb4
	inc hl			;acb6
	push hl			;acb7
	ld hl,0ad7ah		;acb8
	add hl,de			;acbb
	ld e,(hl)			;acbc
	inc hl			;acbd
	ld d,(hl)			;acbe
	push de			;acbf
	pop ix		;acc0
	ld a,(ix+011h)		;acc2   ; +0x11 bucle de fuera
	cp 0ffh		;acc5
	jr nz,pon_sonido_ACD9		;acc7   ; pon_sonido_ACD9
	ld a,(ix+014h)		;acc9   ; +0x14 sonido al que pertenece
	cp c			;accc
	jr nz,pon_sonido_ACD9		;accd   ; pon_sonido_ACD9
	ld a,(ix+000h)		;accf   ; +0x00 que suena: 0 tono, 1 ruido, 2 no toca el volumen, 3 la nota es el ruido, 4 ligada, 5 reinicia
	and a			;acd2
	jr z,pon_sonido_ACD9		;acd3   ; pon_sonido_ACD9
	ld (ix+000h),001h		;acd5   ; +0x00 que suena: 0 tono, 1 ruido, 2 no toca el volumen, 3 la nota es el ruido, 4 ligada, 5 reinicia
pon_sonido_ACD9:
	pop hl			;acd9
	ld a,(hl)			;acda
	and a			;acdb
pon_reparto:		; Cuantas voces; con el bit 7, hay dos versiones
	ld b,a			;acdc
	jp p,pon_voz		;acdd   ; pon_voz: En que ficha va
	ld a,(0d859h)		;ace0   ; sin FM...
	and a			;ace3
	jp p,pon_psg		;ace4   ; pon_psg: La direccion de la version del PSG
	inc hl			;ace7
	jp pon_cuantas		;ace8   ; pon_cuantas: Con el bit 7 sigue siendo FM
pon_psg:		; La direccion de la version del PSG
	ld a,(hl)			;aceb   ; ...se va a la del PSG
	inc hl			;acec
	ld h,(hl)			;aced
	ld l,a			;acee
	ld b,(hl)			;acef
pon_cuantas:		; Con el bit 7 sigue siendo FM: 11 bytes por voz
	inc hl			;acf0
	ld a,b			;acf1
	and 07fh		;acf2
	jp nz,pon_voz		;acf4   ; pon_voz: En que ficha va
	jp (hl)			;acf7   ; cero voces: codigo
pon_voz:		; En que ficha va
	ld a,(hl)			;acf8
	inc hl			;acf9
	push hl			;acfa
	add a,a			;acfb   ; x2
	ld e,a			;acfc
	ld d,000h		;acfd
	ld hl,0ad7ah		;acff
	add hl,de			;ad02
	ld e,(hl)			;ad03
	inc hl			;ad04
	ld d,(hl)			;ad05
	pop hl			;ad06
	ld a,(hl)			;ad07
	and a			;ad08
	jr z,pon_para		;ad09   ; un 0: esa voz se para
	ld a,(de)			;ad0b
	bit 6,a		;ad0c   ; bit 6: esta voz no se deja quitar
	ret nz			;ad0e
	push de			;ad0f
	pop ix		;ad10
	ld (ix+00ch),000h		;ad12   ; +0x0C marcas, 2
	and a			;ad16
	jr z,pon_nueva		;ad17   ; pon_nueva: De quien es
	ld a,c			;ad19   ; ¿ya era de este sonido?
	cp (ix+014h)		;ad1a   ; +0x14 sonido al que pertenece
	jr nz,pon_nueva		;ad1d   ; pon_nueva: De quien es
	set 2,(ix+00ch)		;ad1f   ; se apunta que se repite
	jp pon_formato		;ad23   ; pon_formato: 9 u 11 bytes
pon_nueva:		; De quien es
	ld (ix+014h),c		;ad26   ; +0x14 sonido al que pertenece
pon_formato:		; 9 u 11 bytes
	ld a,(0d859h)		;ad29   ; 0xD859 que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;ad2c
	jp m,pon_larga		;ad2d   ; pon_larga: Con instrumento y tambor
pon_corta:		; Sin instrumento: para el PSG
	ld (ix+009h),000h		;ad30   ; +0x09 instrumento (0, PSG)
	ld (ix+00ah),000h		;ad34   ; +0x0A tambor
	ld c,009h		;ad38
	jp pon_copia		;ad3a   ; pon_copia: Copia su cabecera
pon_larga:		; Con instrumento y tambor
	bit 7,b		;ad3d
	jr z,pon_corta		;ad3f   ; pon_corta: Sin instrumento
	ld c,00bh		;ad41
pon_copia:		; Copia su cabecera
	ld a,b			;ad43
	ld b,000h		;ad44
	ldir		;ad46
	ld b,a			;ad48
	ld c,(ix+014h)		;ad49   ; +0x14 sonido al que pertenece
	ld a,(ix+005h)		;ad4c   ; para que la primera nota salga en el primer cuadro
	cpl			;ad4f
	inc a			;ad50
	ld (ix+00fh),a		;ad51   ; +0x0F cuenta de la velocidad
	sub a			;ad54
	ld (ix+00bh),a		;ad55   ; +0x0B marcas
	ld (ix+00dh),a		;ad58   ; +0x0D cuadros de la nota
	ld (ix+015h),a		;ad5b   ; +0x15 corte de la nota
	ld (ix+021h),a		;ad5e   ; +0x21 desafinado
	ld (ix+013h),a		;ad61   ; +0x13 nota
	ld (ix+01ch),a		;ad64   ; +0x1C ruido: lo que cambia
	ld (ix+01dh),a		;ad67   ; +0x1D ruido: periodo
	inc a			;ad6a
	ld (ix+00eh),a		;ad6b   ; +0x0E lo que dura la nota
	jr pon_otra		;ad6e   ; pon_otra: La voz siguiente
pon_para:		; Parada
	ld (de),a			;ad70
	inc hl			;ad71
pon_otra:		; La voz siguiente
	dec b			;ad72
	ld a,b			;ad73
	and 07fh		;ad74
	jp nz,pon_voz		;ad76   ; pon_voz: En que ficha va
	ret			;ad79

; ----------------------------------------------------------------------
; DATOS fichas_voz: Donde esta la ficha de cada voz (14, pero solo se usan 9)
;   0xad7a..0xad96  (28 bytes)
DATA_fichas_voz:
	defw 0d85ch,0d882h,0d8a8h,0d8ceh,0d8f4h,0d91ah,0d940h	; ad7a
	defw 0d966h,0d98ch,0d9b2h,0d9d8h,0d9feh,0da24h,0da4ah	; ad88

; ----------------------------------------------------------------------
; DATOS notas_fm: Numero F y octava de las 96 notas del FM
;   0xad96..0xae56  (192 bytes)
DATA_notas_fm:
	defw 00101h,00110h,00120h,00131h,00143h,00157h,0016bh,00181h	; ad96
	defw 00198h,001b0h,001cah,001e5h,00301h,00310h,00320h,00331h	; ada6
	defw 00343h,00357h,0036bh,00381h,00398h,003b0h,003cah,003e5h	; adb6
	defw 00501h,00510h,00520h,00531h,00543h,00557h,0056bh,00581h	; adc6
	defw 00598h,005b0h,005cah,005e5h,00701h,00710h,00720h,00731h	; add6
	defw 00743h,00757h,0076bh,00781h,00798h,007b0h,007cah,007e5h	; ade6
	defw 00901h,00910h,00920h,00931h,00943h,00957h,0096bh,00981h	; adf6
	defw 00998h,009b0h,009cah,009e5h,00b01h,00b10h,00b20h,00b31h	; ae06
	defw 00b43h,00b57h,00b6bh,00b81h,00b98h,00bb0h,00bcah,00be5h	; ae16
	defw 00d01h,00d10h,00d20h,00d31h,00d43h,00d57h,00d6bh,00d81h	; ae26
	defw 00d98h,00db0h,00dcah,00de5h,00f01h,00f10h,00f20h,00f31h	; ae36
	defw 00f43h,00f57h,00f6bh,00f81h,00f98h,00fb0h,00fcah,00fe5h	; ae46

; ----------------------------------------------------------------------
; DATOS notas_psg: Periodo de las 120 notas del PSG
;   0xae56..0xaf46  (240 bytes)
DATA_notas_psg:
	defw 00ffch,00f1ch,00e40h,00d74h,00cb4h,00bfch,00b50h,00aach	; ae56
	defw 00a14h,00984h,008fch,00878h,007feh,0078eh,00720h,006bah	; ae66
	defw 0065ah,005feh,005a8h,00556h,0050ah,004c2h,0047eh,0043ch	; ae76
	defw 003ffh,003c7h,00390h,0035dh,0032dh,002ffh,002d4h,002abh	; ae86
	defw 00285h,00261h,0023fh,0021eh,001ffh,001e3h,001c8h,001aeh	; ae96
	defw 00196h,0017fh,0016ah,00155h,00142h,00130h,0011fh,0010fh	; aea6
	defw 000ffh,000f1h,000e4h,000d7h,000cbh,000bfh,000b5h,000aah	; aeb6
	defw 000a1h,00098h,0008fh,00087h,0007fh,00078h,00072h,0006bh	; aec6
	defw 00065h,0005fh,0005ah,00055h,00050h,0004ch,00047h,00043h	; aed6
	defw 0003fh,0003ch,00039h,00035h,00032h,0002fh,0002dh,0002ah	; aee6
	defw 00028h,00026h,00023h,00021h,0001fh,0001eh,0001ch,0001ah	; aef6
	defw 00019h,00017h,00016h,00015h,00014h,00013h,00011h,00010h	; af06
	defw 0000fh,0000fh,0000eh,0000dh,0000ch,0000bh,0000bh,0000ah	; af16
	defw 0000ah,00009h,00008h,00008h,00007h,00007h,00007h,00006h	; af26
	defw 00006h,00005h,00005h,00005h,00005h,00004h,00004h,00004h	; af36

; ======================================================================
; CODIGO 0xaf46..0xafd9  (147 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== QUE CHIP HAY =====
; ----------------------------------------------------------------------
busca_chips:		; Primero MSX-AUDIO, luego MSX-MUSIC; si no hay, PSG
	push af			;af46
	call mira_audio		;af47   ; mira_audio: ¿Hay BIOS ampliada con MSX-AUDIO?
	jr c,busca_music		;af4a   ; busca_music: Un MSX-MUSIC
	pop af			;af4c
	or 0a0h		;af4d   ; con MSX-AUDIO
	ret			;af4f
busca_music:		; Un MSX-MUSIC
	call mira_opll		;af50   ; mira_opll: Busca "OPLL" en 401C de cada ranura y luego "APRL" en 4018
	jr c,busca_psg		;af53   ; busca_psg: Solo el PSG
	pop af			;af55
	or 080h		;af56   ; con MSX-MUSIC
	ret			;af58
busca_psg:		; Solo el PSG
	pop af			;af59
	sub a			;af5a
	ret			;af5b
mira_opll:		; Busca "OPLL" en 401C de cada ranura y luego "APRL" en 4018
	ld ix,0afd9h		;af5c
	ld hl,04018h		;af60
	ld b,008h		;af63
	call mira_ranuras		;af65   ; mira_ranuras: Las cuatro ranuras y sus subranuras
	scf			;af68
	ccf			;af69
	ei			;af6a
	ret z			;af6b
	ld ix,0afddh		;af6c
	ld hl,0401ch		;af70
	ld b,004h		;af73
	call mira_ranuras		;af75   ; mira_ranuras: Las cuatro ranuras y sus subranuras
	scf			;af78
	ei			;af79
	ret nz			;af7a
	ld hl,07ff6h		;af7b   ; en un cartucho hay que abrirle los puertos
	ld e,001h		;af7e
	call 00014h		;af80   ; BIOS WRSLT - Writes a value to an address in another slot | WRSLT
	or 0ffh		;af83
mira_fin:		; Con acarreo si no esta
	ei			;af85
	ret			;af86
mira_ranuras:		; Las cuatro ranuras y sus subranuras
	ld de,0fcc1h		;af87   ; 0xFCC1 EXPTBL
	ld c,000h		;af8a
mira_ranura:		; Una
	ld a,(de)			;af8c
	and a			;af8d
	jp m,mira_subranuras		;af8e   ; esta ampliada
	ld a,c			;af91
	call mira_otra_AFBD		;af92   ; mira_otra_AFBD
	ret z			;af95
	jr mira_otra		;af96   ; mira_otra: La siguiente
mira_subranuras:		; Sus cuatro subranuras
	ld a,c			;af98
	or 080h		;af99
	call mira_otra_AFBD		;af9b   ; mira_otra_AFBD
	ret z			;af9e
	ld a,c			;af9f
	or 084h		;afa0
	call mira_otra_AFBD		;afa2   ; mira_otra_AFBD
	ret z			;afa5
	ld a,c			;afa6
	or 088h		;afa7
	call mira_otra_AFBD		;afa9   ; mira_otra_AFBD
	ret z			;afac
	ld a,c			;afad
	or 08ch		;afae
	call mira_otra_AFBD		;afb0   ; mira_otra_AFBD
	ret z			;afb3
mira_otra:		; La siguiente
	inc de			;afb4
	inc c			;afb5
	ld a,c			;afb6
	cp 004h		;afb7
	jr nz,mira_ranura		;afb9   ; mira_ranura: Una
	and a			;afbb
	ret			;afbc
mira_otra_AFBD:
	push bc			;afbd
	push de			;afbe
	push hl			;afbf
	push ix		;afc0
compara_letra:		; Una
	ld c,a			;afc2
	push bc			;afc3
	call 0000ch		;afc4   ; BIOS RDSLT - Reads the value of an address in another slot | RDSLT
	pop bc			;afc7
	cp (ix+000h)		;afc8   ; +0x00 que suena: 0 tono, 1 ruido, 2 no toca el volumen, 3 la nota es el ruido, 4 ligada, 5 reinicia
	jr nz,compara_fin		;afcb   ; compara_fin: Cero si son iguales
	inc hl			;afcd
	inc ix		;afce
	ld a,c			;afd0
	djnz compara_letra		;afd1   ; compara_letra: Una
compara_fin:		; Cero si son iguales
	pop ix		;afd3
	pop hl			;afd5
	pop de			;afd6
	pop bc			;afd7
	ret			;afd8

; ----------------------------------------------------------------------
; DATOS letras_opll: "APRLOPLL"
;   0xafd9..0xafe1  (8 bytes)
DATA_letras_opll:
	defb 041h,050h,052h,04ch,04fh,050h,04ch,04ch	; afd9  APRLOPLL

; ======================================================================
; CODIGO 0xafe1..0xb04d  (108 bytes)
; ======================================================================


mira_audio:		; ¿Hay BIOS ampliada con MSX-AUDIO?
	ld a,(0fb20h)		;afe1   ; 0xFB20 HOKVLD: BIOS ampliada
	and 001h		;afe4
	scf			;afe6
	ret z			;afe7   ; sin BIOS ampliada, no
	ld hl,(0fd9ah)		;afe8   ; 0xFD9A H.KEYI
	ld a,(0fd9fh)		;afeb   ; los ganchos, a `ret` mientras tanto
	ld h,a			;afee
	ld a,0c9h		;afef
	ld (0fd9ah),a		;aff1   ; 0xFD9A H.KEYI
	ld (0fd9fh),a		;aff4   ; 0xFD9F H.TIMI
	push hl			;aff7
	push hl			;aff8
	push hl			;aff9
	ld hl,00000h		;affa
	add hl,sp			;affd   ; la direccion de la pila
	push hl			;affe
	ld a,h			;afff   ; en que ventana cae
	rlca			;b000
	rlca			;b001
	and 003h		;b002
	ld d,a			;b004
	ld e,a			;b005
	call 00138h		;b006   ; BIOS RSLREG - Reads the primary slot register | RSLREG
audio_ranura:		; Que ranura hay en ella
	dec d			;b009
	jp m,audio_ranura2		;b00a   ; audio_ranura2: La primaria
	rrca			;b00d
	rrca			;b00e
	jr audio_ranura		;b00f   ; audio_ranura: Que ranura hay en ella
audio_ranura2:		; La primaria
	and 003h		;b011   ; la ranura de la ventana
	ld c,a			;b013
	ld b,000h		;b014
	ld hl,0fcc1h		;b016   ; 0xFCC1 EXPTBL
	add hl,bc			;b019
	ld a,(hl)			;b01a
	and 080h		;b01b
	or c			;b01d   ; bit 7: ampliada
	ld c,a			;b01e
	inc hl			;b01f
	inc hl			;b020
	inc hl			;b021
	inc hl			;b022
	ld a,(hl)			;b023   ; la copia del registro de subranuras
audio_sub:		; Y la secundaria
	dec e			;b024
	jp m,audio_llama		;b025   ; audio_llama: Aparato 0x0A, funcion 0
	rrca			;b028
	rrca			;b029
	jr audio_sub		;b02a   ; audio_sub: Y la secundaria
audio_llama:		; Aparato 0x0A, funcion 0: deja una lista en la pila
	rlca			;b02c
	rlca			;b02d
	and 00ch		;b02e
	or c			;b030
	ld b,a			;b031
	pop hl			;b032
	push hl			;b033
	ld d,00ah		;b034
	ld e,000h		;b036   ; dispositivo MSX-AUDIO
	call 0ffcah		;b038   ; EXTBIO
	pop de			;b03b
	ex de,hl			;b03c
	and a			;b03d
	sbc hl,de		;b03e   ; ¿ha escrito algo?
	pop hl			;b040
	pop hl			;b041
	pop hl			;b042
	ld a,l			;b043   ; los ganchos, como estaban
	ld (0fd9ah),a		;b044   ; 0xFD9A H.KEYI
	ld a,h			;b047
	ld (0fd9fh),a		;b048   ; 0xFD9F H.TIMI
	ccf			;b04b   ; con acarreo si no ha escrito nada
	ret			;b04c

; ----------------------------------------------------------------------
; DATOS prepara_music_datos: Tonos y volumenes de los tambores del MSX-MUSIC:
;   registro y valor
;   0xb04d..0xb059  (12 bytes)
DATA_prepara_music_datos:
	defb 016h,020h,017h,050h,018h,0c0h,026h,005h,027h,000h,028h,001h	; b04d  . .P..&.'.(.

; ----------------------------------------------------------------------
; DATOS prepara_audio_datos: Los del MSX-AUDIO
;   0xb059..0xb065  (12 bytes)
DATA_prepara_audio_datos:
	defb 0a6h,080h,0a7h,060h,0a8h,013h,0b6h,000h,0b7h,000h,0b8h,010h	; b059  ...`........

; ----------------------------------------------------------------------
; DATOS prepara_ops: Los seis operadores de los tambores del MSX-AUDIO:
;   registros 0x30, 0x50, 0x70 y 0x90
;   0xb065..0xb07d  (24 bytes)
DATA_prepara_ops:
	defb 002h,03fh,0f8h,046h,00eh,03fh,0f8h,046h,00fh,03fh,0f8h,047h,008h,03fh,0f8h,046h	; b065  .?.F.?.F.?.G.?.F
	defb 000h,03fh,0f8h,046h,000h,03fh,0f8h,045h	; b075  .?.F.?.E

; ----------------------------------------------------------------------
; DATOS instrumentos: 18 instrumentos de FM de 8 bytes, del 1 en adelante
;   0xb07d..0xb10d  (144 bytes)
DATA_instrumentos:
	defb 061h,021h,014h,047h,0ffh,051h,024h,016h	; b07d  a!.G.Q$.
	defb 003h,041h,05fh,047h,0f4h,0e4h,0d5h,032h	; b085  .A_G...2
	defb 003h,011h,064h,005h,0d3h,0b2h,0e1h,0f6h	; b08d  ..d.....
	defb 071h,071h,024h,005h,05ch,043h,018h,026h	; b095  qq$.\C.&
	defb 022h,021h,01dh,005h,099h,063h,004h,016h	; b09d  "!...c..
	defb 031h,033h,008h,002h,07ah,052h,03fh,01ah	; b0a5  13..zR?.
	defb 061h,021h,01ch,007h,073h,072h,016h,007h	; b0ad  a!..sr..
	defb 023h,021h,065h,047h,0fah,061h,008h,006h	; b0b5  #!eG.a..
	defb 061h,061h,01ah,046h,065h,072h,010h,009h	; b0bd  aa.Fer..
	defb 061h,061h,04ch,007h,0e5h,094h,030h,016h	; b0c5  aaL...0.
	defb 013h,002h,048h,041h,0f0h,0e4h,0f0h,0c4h	; b0cd  ..HA....
	defb 0b9h,0d1h,026h,002h,0ffh,0f1h,030h,0e1h	; b0d5  ..&...0.
	defb 051h,050h,04ah,005h,0f7h,0f5h,001h,033h	; b0dd  QPJ....3
	defb 011h,011h,017h,004h,0c2h,0c1h,0f0h,051h	; b0e5  .......Q
	defb 061h,045h,014h,002h,0e3h,0ddh,05ch,013h	; b0ed  aE....\.
	defb 030h,030h,00bh,017h,0f0h,0e0h,002h,0ffh	; b0f5  00......
	defb 000h,000h,005h,002h,0f0h,0e0h,002h,0ffh	; b0fd  ........
	defb 047h,0b2h,086h,002h,0f4h,0f3h,0c0h,0d4h	; b105  G.......

; ----------------------------------------------------------------------
; DATOS tambores_tabla: Los tambores: 5 del PSG y 5 del FM, 4 bytes cada uno
;   0xb10d..0xb135  (40 bytes)
DATA_tambores_tabla:
	defb 002h,000h,044h,019h	; b10d
	defb 00eh,000h,04fh,019h	; b111
	defb 00fh,000h,044h,000h	; b115
	defb 00eh,000h,04fh,019h	; b119
	defb 00eh,000h,044h,019h	; b11d
	defb 000h,000h,041h,019h	; b121
	defb 000h,000h,040h,019h	; b125
	defb 00fh,000h,041h,019h	; b129
	defb 000h,000h,043h,019h	; b12d
	defb 000h,000h,044h,019h	; b131

; ======================================================================
; CODIGO 0xb135..0xb163  (46 bytes)
; ======================================================================


audio_llama_B135:
	dec de			;b135
	ld a,(0d800h)		;b136   ; 0xD800 altura de la bola, para el sonido; 0xFF, sin bola
	and a			;b139
	jp p,audio_llama_B142		;b13a   ; audio_llama_B142
	ld (ix+001h),000h		;b13d   ; +0x01 volumen
	ret			;b141
audio_llama_B142:
	ld (ix+001h),00fh		;b142   ; +0x01 volumen
	ld (ix+004h),a		;b146   ; +0x04 transporte
	ld b,a			;b149
	ld a,(ix+006h)		;b14a   ; +0x06 canal del chip
	and a			;b14d
	ld b,a			;b14e
	jr nz,audio_llama_B15A		;b14f   ; audio_llama_B15A
	cp 060h		;b151
	ret c			;b153
	ld a,05fh		;b154
	ld (ix+004h),a		;b156   ; +0x04 transporte
	ret			;b159
audio_llama_B15A:
	cp 048h		;b15a
	ret c			;b15c
	ld a,047h		;b15d
	ld (ix+004h),a		;b15f   ; +0x04 transporte
	ret			;b162

; ----------------------------------------------------------------------
; DATOS duraciones: Las duraciones de 0xE1 a 0xF0
;   0xb163..0xb173  (16 bytes)
DATA_duraciones:
	defb 001h,002h,003h,004h,006h,008h,00ch,010h,018h,020h,030h,009h,012h,01eh,024h,02ah	; b163  ......... 0...$*

; ----------------------------------------------------------------------
; DATOS sonidos: Los 50 sonidos, del 0 al 0x31: 5 musicas, 26 huecos que
;   repiten lo mismo y 18 efectos
;   0xb173..0xb1d7  (100 bytes)
DATA_sonidos:
	defw 0b3c8h,0b3dfh,0b594h,0b69bh,0b746h,0b7ceh,0b879h,0b879h	; b173
	defw 0b879h,0b879h,0b879h,0b879h,0b879h,0b879h,0b879h,0b879h	; b183
	defw 0b879h,0b879h,0b879h,0b879h,0b879h,0b879h,0b879h,0b879h	; b193
	defw 0b879h,0b879h,0b879h,0b879h,0b879h,0b879h,0b879h,0b879h	; b1a3
	defw 0b87ch,0b89bh,0b8bah,0b8d9h,0b8f8h,0b919h,0b93bh,0b95eh	; b1b3
	defw 0b97dh,0b98fh,0b9a7h,0b9c8h,0ba04h,0ba27h,0ba52h,0ba76h	; b1c3
	defw 0ba9ah,0babeh	; b1d3

; ----------------------------------------------------------------------
; DATOS vibratos: Donde empiezan los tres vibratos, y sus pasos
;   0xb1d7..0xb215  (62 bytes)
DATA_vibratos:
	defb 0ddh,0b1h,0e6h,0b1h,008h,0b2h,002h,001h,000h,0ffh,0feh,0ffh,000h,001h,082h,000h	; b1d7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1e7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,0feh,000h,000h,001h,081h	; b1f7  ................
	defb 008h,000h,000h,000h,001h,000h,000h,000h,000h,000h,0ffh,000h,000h,082h	; b207  ..............

; ----------------------------------------------------------------------
; DATOS envolventes: Donde empieza cada una de las 16 envolventes
;   0xb215..0xb235  (32 bytes)
DATA_envolventes:
	defw 0b235h,0b252h,0b25dh,0b266h,0b28eh,0b29dh,0b2c1h,0b2ech	; b215
	defw 0b2f9h,0b334h,0b341h,0b344h,0b38fh,0b39ah,0b3b1h,0b3b8h	; b225

; ----------------------------------------------------------------------
; DATOS envolventes_datos: Sus volumenes, cuadro a cuadro
;   0xb235..0xb3c8  (403 bytes)
DATA_envolventes_datos:
	defb 000h,00fh,083h,00eh,00eh,00dh,00dh,00ch,00ch,00bh,00bh,00bh,00ah,00ah,00ah,00ah	; b235  ................
	defb 009h,009h,009h,009h,008h,008h,008h,007h,007h,005h,005h,000h,080h,00fh,00eh,00dh	; b245  ................
	defb 00ch,00bh,00ah,008h,006h,004h,000h,080h,00fh,00dh,00bh,00ah,00ah,00ah,008h,000h	; b255  ................
	defb 080h,00fh,00fh,00eh,00eh,00dh,00dh,00ch,00ch,00ch,00bh,00bh,00bh,00bh,00bh,00bh	; b265  ................
	defb 00bh,00bh,00ah,00ah,00ah,009h,009h,009h,008h,008h,008h,007h,007h,007h,006h,006h	; b275  ................
	defb 006h,005h,005h,004h,004h,003h,003h,000h,080h,00dh,00eh,00fh,00fh,00eh,00eh,00dh	; b285  ................
	defb 00dh,00ch,00ch,00bh,00ah,009h,008h,080h,000h,00fh,083h,00fh,00eh,00eh,00eh,00dh	; b295  ................
	defb 00dh,00dh,00ch,00ch,00bh,00bh,00ah,00ah,00ah,00ah,00ah,009h,009h,009h,009h,008h	; b2a5  ................
	defb 008h,008h,007h,007h,007h,005h,004h,003h,002h,001h,000h,080h,008h,00ch,00eh,00fh	; b2b5  ................
	defb 083h,00eh,00eh,00dh,00dh,00ch,00ch,00bh,00bh,00bh,00ah,00ah,00ah,00ah,00ah,009h	; b2c5  ................
	defb 009h,009h,009h,009h,008h,008h,008h,008h,008h,007h,007h,007h,006h,006h,005h,005h	; b2d5  ................
	defb 004h,004h,003h,002h,001h,000h,080h,008h,00bh,00dh,00eh,00fh,00fh,00fh,00eh,00dh	; b2e5  ................
	defb 00ch,00bh,00ah,080h,00fh,00fh,00fh,00fh,00eh,00eh,00eh,00eh,00dh,00dh,00dh,00dh	; b2f5  ................
	defb 00dh,00ch,00ch,00ch,00ch,00ch,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00ah,00ah	; b305  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,009h,009h,009h,009h,009h,007h,007h,007h,007h	; b315  ................
	defb 007h,005h,005h,005h,005h,005h,003h,003h,003h,002h,002h,002h,002h,000h,080h,00ah	; b325  ................
	defb 00ch,00eh,00fh,00fh,00fh,00eh,00eh,00eh,00dh,00dh,00ch,080h,00fh,000h,080h,000h	; b335  ................
	defb 00fh,00fh,00fh,00eh,00eh,00eh,00dh,00dh,00dh,00ch,00ch,00ch,00bh,00bh,00bh,00bh	; b345  ................
	defb 00bh,00bh,00ah,00ah,00ah,000h,00ch,00ch,00bh,00bh,00ah,00ah,009h,009h,009h,008h	; b355  ................
	defb 008h,008h,008h,008h,008h,008h,008h,007h,007h,007h,000h,009h,009h,009h,009h,009h	; b365  ................
	defb 009h,009h,009h,008h,008h,008h,007h,007h,007h,006h,006h,006h,005h,005h,005h,004h	; b375  ................
	defb 004h,004h,003h,003h,002h,002h,001h,001h,000h,080h,00fh,00fh,00fh,00eh,00eh,00dh	; b385  ................
	defb 00ch,00bh,00ah,000h,080h,00fh,00fh,00eh,00eh,00dh,00dh,00ch,00ch,00ch,00bh,00bh	; b395  ................
	defb 00bh,00ah,00ah,00ah,009h,008h,007h,006h,005h,004h,000h,080h,00ch,00bh,008h,006h	; b3a5  ................
	defb 004h,000h,080h,00ch,00dh,00eh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; b3b5  ................
	defb 00fh,00eh,080h	; b3c5

; ----------------------------------------------------------------------
; DATOS partituras: Los sonidos: cabeceras de las voces y partituras
;   0xb3c8..0xbae2  (1818 bytes)
DATA_partituras:
	defb 001h,008h,001h,00fh,000h,000h,000h,000h,000h,0d3h,0b3h,0a6h,0a3h,00ch,094h,0c3h	; b3c8  ................
	defb 038h,0e5h,030h,038h,030h,0e6h,082h,085h,01eh,0b4h,000h,001h,00eh,000h,001h,000h	; b3d8  8.080...........
	defb 077h,000h,047h,0b4h,007h,000h,001h,001h,00dh,007h,000h,00ch,077h,001h,047h,0b4h	; b3e8  w.G.........w.G.
	defb 00bh,000h,002h,001h,00fh,004h,000h,000h,077h,002h,091h,0b4h,007h,000h,003h,001h	; b3f8  ........w.......
	defb 00fh,000h,000h,000h,077h,003h,0d0h,0b4h,00eh,000h,004h,002h,00fh,000h,000h,000h	; b408  ....w...........
	defb 077h,004h,02ah,0b5h,001h,001h,004h,000h,001h,00fh,004h,000h,000h,077h,000h,047h	; b418  w.*..........w.G
	defb 0b4h,001h,001h,00eh,004h,000h,000h,077h,001h,091h,0b4h,002h,001h,00fh,002h,000h	; b428  .......w........
	defb 000h,077h,002h,0d0h,0b4h,003h,002h,00fh,004h,000h,000h,077h,001h,02ah,0b5h,02eh	; b438  .w.........w.*..
	defb 0e3h,02eh,02eh,02eh,000h,02ch,02eh,0e5h,000h,0e7h,02eh,0e3h,02eh,02eh,02eh,000h	; b448  .....,..........
	defb 02ch,02eh,0e5h,000h,0e7h,02eh,0e3h,02eh,02eh,02eh,000h,02ch,02bh,000h,02ch,02eh	; b458  ,..........,+.,.
	defb 000h,030h,02eh,0e5h,000h,0e3h,02eh,0e5h,000h,0e7h,02eh,0e3h,030h,032h,033h,0ech	; b468  .0..........023.
	defb 02eh,02bh,027h,030h,0e0h,00fh,000h,0e7h,030h,0e3h,032h,030h,02eh,02dh,02eh,030h	; b478  .+'0....0.20.-.0
	defb 02eh,030h,032h,0e0h,009h,035h,033h,0efh,082h,000h,0efh,03ah,0e3h,03ah,03ah,03ah	; b488  .02..53....:.:::
	defb 000h,038h,03ah,0e5h,000h,0e7h,029h,0e3h,029h,029h,029h,000h,027h,026h,000h,027h	; b498  .8:...).))).'&.'
	defb 029h,000h,02bh,029h,0e5h,000h,0e3h,029h,0e5h,000h,0e7h,02bh,0e3h,02ch,02eh,02eh	; b4a8  ).+)...)...+.,..
	defb 0ech,02bh,027h,024h,02ch,03ah,0e3h,03ch,03eh,03fh,000h,0e5h,02ch,0e3h,02eh,02ch	; b4b8  .+'$,:.<>?..,..,
	defb 02bh,0ech,027h,026h,029h,02bh,0e9h,082h,000h,0e9h,000h,0e3h,016h,0e5h,000h,0e7h	; b4c8  +.'&)+..........
	defb 000h,0e3h,000h,000h,0e5h,000h,016h,000h,0e3h,016h,016h,016h,016h,000h,0e5h,01fh	; b4d8  ................
	defb 0e3h,01fh,01fh,01fh,000h,0e5h,016h,000h,0e3h,016h,0e5h,000h,0e7h,016h,0e3h,018h	; b4e8  ................
	defb 01ah,01bh,0e5h,027h,0e3h,01bh,0e5h,027h,0e3h,01bh,0e5h,027h,0e3h,026h,024h,022h	; b4f8  ...'...'...'.&$"
	defb 018h,0e5h,024h,0e3h,018h,0e0h,006h,024h,0e3h,018h,0e5h,024h,0e3h,022h,020h,01fh	; b508  ..$....$...$." .
	defb 016h,0e5h,022h,0e3h,018h,0e5h,024h,0e3h,01ah,0e5h,026h,0e3h,029h,027h,026h,027h	; b518  .."...$...&.)'&'
	defb 0efh,082h,0c0h,0e3h,0c0h,0c0h,0c0h,000h,0c0h,0c0h,0e5h,000h,0e3h,0c0h,0c0h,0c0h	; b528  ................
	defb 0c0h,0c0h,0c0h,0c0h,000h,0c0h,0c0h,0e5h,000h,0e3h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; b538  ................
	defb 0c0h,000h,0e5h,0c0h,0e3h,0c0h,0c0h,0c0h,000h,0c0h,0c0h,0e5h,000h,0e3h,0c0h,0e5h	; b548  ................
	defb 000h,0e3h,000h,0e5h,000h,0e3h,0c0h,0c0h,0c0h,000h,0e5h,0c0h,0e3h,000h,0e5h,0c0h	; b558  ................
	defb 0e3h,000h,0e5h,0c0h,0e3h,0c0h,0c0h,0c0h,000h,0e5h,0c0h,0e3h,000h,000h,0c0h,000h	; b568  ................
	defb 0e5h,0c0h,0e3h,0c0h,0c0h,0c0h,000h,0e5h,0c0h,0e3h,000h,0e5h,0c0h,0e3h,000h,0e5h	; b578  ................
	defb 0c0h,0e3h,0c0h,0c0h,0c0h,0c0h,0e5h,000h,0e9h,000h,0e5h,082h,084h,0c7h,0b5h,000h	; b588  ................
	defb 001h,00fh,009h,000h,000h,080h,000h,0dch,0b5h,00ah,000h,001h,001h,00eh,009h,000h	; b598  ................
	defb 00ch,080h,001h,0dch,0b5h,00bh,000h,002h,001h,00fh,009h,000h,000h,080h,002h,032h	; b5a8  ...............2
	defb 0b6h,00fh,000h,003h,001h,00fh,009h,000h,00ch,080h,003h,032h,0b6h,00ch,000h,002h	; b5b8  ...........2....
	defb 000h,001h,00fh,009h,002h,000h,080h,000h,0dch,0b5h,001h,001h,00fh,004h,000h,000h	; b5c8  ................
	defb 080h,001h,032h,0b6h,02ch,0e5h,000h,02ch,0ech,02eh,0e3h,030h,0e5h,02ch,0e7h,027h	; b5d8  ..2.,..,...0.,.'
	defb 0e5h,02ch,000h,02ch,0ech,02eh,0e3h,030h,0e5h,02ch,0e7h,027h,0e5h,02ch,000h,02ch	; b5e8  .,.,...0.,.'.,.,
	defb 0ech,02eh,0e3h,030h,0e5h,02ch,0e7h,030h,0e5h,033h,0efh,034h,0e7h,035h,0e3h,000h	; b5f8  ...0.,.0.3.4.5..
	defb 0e5h,035h,0e3h,035h,0e5h,031h,035h,000h,0edh,033h,0e3h,000h,0e5h,033h,0e3h,033h	; b608  .5.5.15..3...3.3
	defb 0e5h,030h,033h,000h,0edh,031h,0e5h,031h,031h,000h,030h,030h,030h,000h,02eh,000h	; b618  .03..1.11.000...
	defb 02eh,0ech,02eh,0e3h,033h,0e7h,000h,080h,0dch,0b5h,020h,0e5h,000h,01bh,0ech,01bh	; b628  ....3..... .....
	defb 0e3h,020h,0e5h,01bh,01dh,01fh,020h,000h,01bh,0ech,01bh,0e3h,020h,0e5h,01bh,01dh	; b638  . .... ..... ...
	defb 01fh,020h,000h,01bh,0ech,01bh,0e3h,020h,0e5h,01bh,01dh,01fh,020h,000h,01bh,0ech	; b648  . ..... .... ...
	defb 01bh,0e3h,020h,0e5h,000h,028h,0e7h,029h,0e3h,000h,0e5h,029h,0e3h,029h,0e5h,025h	; b658  .. ..(.)...).).%
	defb 029h,025h,024h,025h,027h,0e3h,000h,0e5h,027h,0e3h,027h,0e5h,024h,027h,024h,022h	; b668  )%$%'...'.'.$'$"
	defb 024h,025h,025h,021h,0e2h,022h,021h,022h,0e5h,024h,024h,01fh,0e2h,020h,01fh,020h	; b678  $%%!."!".$$.. .
	defb 0e5h,022h,000h,022h,0ech,022h,0e3h,027h,0e5h,01bh,0e3h,01dh,01fh,020h,022h,024h	; b688  .".".".'..... "$
	defb 080h,032h,0b6h,085h,0dah,0b6h,000h,001h,00fh,009h,000h,000h,05dh,000h,0f1h,0b6h	; b698  .2..........]...
	defb 00ah,000h,001h,001h,00eh,004h,000h,00ch,05dh,001h,0f1h,0b6h,00bh,000h,002h,001h	; b6a8  ........].......
	defb 00fh,009h,000h,000h,05dh,002h,01ch,0b7h,00ah,000h,003h,001h,00ch,004h,000h,00ch	; b6b8  ....]...........
	defb 05dh,003h,01ch,0b7h,00bh,000h,004h,001h,00eh,009h,000h,000h,05dh,004h,0efh,0b6h	; b6c8  ]...........]...
	defb 00ah,000h,004h,000h,001h,00fh,004h,000h,000h,05dh,000h,0f1h,0b6h,001h,001h,00fh	; b6d8  .........]......
	defb 004h,000h,000h,05dh,001h,01ch,0b7h,097h,003h,02eh,0ech,02eh,0e3h,000h,02eh,02eh	; b6e8  ...]............
	defb 0e5h,000h,0e7h,032h,0ech,032h,0e3h,000h,032h,032h,0e5h,000h,0e7h,035h,0ech,035h	; b6f8  ...2.2..22...5.5
	defb 0e3h,000h,035h,035h,0e5h,000h,0e7h,03ah,0ech,03ah,0e3h,000h,03ah,03ah,0e5h,000h	; b708  ..55...:.:..::..
	defb 0e7h,080h,0f1h,0b6h,022h,0ech,022h,0e3h,000h,022h,022h,0e5h,000h,0e3h,01fh,021h	; b718  ...."."..""....!
	defb 022h,022h,0ech,022h,0e3h,000h,022h,022h,0e5h,000h,0e3h,01fh,021h,022h,022h,0ech	; b728  ""."..""....!"".
	defb 022h,0e3h,000h,022h,022h,0e5h,000h,0e3h,01fh,021h,022h,080h,01ch,0b7h,084h,079h	; b738  "..""....!"....y
	defb 0b7h,000h,001h,00fh,000h,000h,000h,099h,000h,08eh,0b7h,007h,000h,001h,001h,00fh	; b748  ................
	defb 004h,000h,00ch,099h,001h,08eh,0b7h,00bh,000h,002h,001h,00fh,000h,000h,000h,099h	; b758  ................
	defb 002h,0afh,0b7h,007h,000h,003h,001h,00bh,000h,000h,00ch,099h,003h,0afh,0b7h,00bh	; b768  ................
	defb 000h,004h,000h,001h,00fh,001h,002h,000h,099h,000h,08eh,0b7h,001h,001h,00dh,001h	; b778  ................
	defb 003h,000h,099h,001h,0afh,0b7h,03dh,0e3h,03ch,03bh,03ah,039h,038h,037h,036h,035h	; b788  ......=.<.:98765
	defb 034h,033h,032h,031h,030h,02fh,02eh,02dh,02ch,02bh,02ah,035h,0e7h,000h,0e3h,035h	; b798  43210/.-,+*5...5
	defb 0ech,036h,037h,038h,0e0h,02ah,082h,000h,0e7h,02dh,0e3h,02ch,02bh,02ah,029h,028h	; b7a8  .678.*...-.,+*)(
	defb 027h,026h,025h,024h,023h,022h,021h,020h,01fh,01eh,031h,0e7h,000h,0e3h,031h,0ech	; b7b8  '&%$#"! ..1...1.
	defb 031h,031h,035h,0e0h,02ah,082h,084h,00dh,0b8h,000h,001h,00fh,000h,003h,001h,066h	; b7c8  115.*..........f
	defb 000h,02ch,0b8h,00ah,000h,001h,001h,00fh,004h,003h,001h,066h,001h,047h,0b8h,007h	; b7d8  .,.........f.G..
	defb 000h,002h,001h,00dh,000h,000h,001h,066h,002h,062h,0b8h,003h,000h,003h,001h,00dh	; b7e8  .......f.b......
	defb 000h,000h,00dh,066h,003h,02ch,0b8h,00bh,000h,004h,001h,00fh,004h,000h,00dh,066h	; b7f8  ...f.,.........f
	defb 004h,047h,0b8h,00ch,000h,003h,000h,001h,00fh,001h,003h,000h,066h,000h,02ch,0b8h	; b808  .G..........f.,.
	defb 001h,001h,00eh,001h,003h,000h,066h,001h,047h,0b8h,002h,001h,00fh,004h,000h,000h	; b818  ......f.G.......
	defb 066h,002h,062h,0b8h,035h,0e3h,035h,035h,000h,0e5h,000h,0e3h,033h,033h,033h,000h	; b828  f.b.5.55....333.
	defb 0e5h,000h,0e3h,031h,0e5h,000h,0e3h,033h,0e0h,006h,000h,0e3h,035h,0e9h,082h,031h	; b838  ...1...3....5..1
	defb 0e3h,031h,031h,000h,0e5h,000h,0e3h,02fh,02fh,02fh,000h,0e5h,000h,0e3h,02eh,0e5h	; b848  .11....///......
	defb 000h,0e3h,02fh,0e0h,006h,000h,0e3h,031h,0e9h,082h,000h,0e5h,000h,0e3h,029h,029h	; b858  ../....1......))
	defb 029h,000h,000h,0e5h,027h,0e3h,027h,027h,000h,027h,025h,000h,027h,025h,029h,0e9h	; b868  )...'.''.'%.'%).
	defb 082h,001h,006h,000h,081h,08bh,0b8h,007h,001h,00fh,00ah,000h,000h,000h,005h,096h	; b878  ................
	defb 0b8h,008h,000h,001h,007h,001h,00fh,00ah,000h,000h,000h,001h,096h,0b8h,094h,041h	; b888  ...............A
	defb 030h,0e8h,082h,081h,0aah,0b8h,007h,001h,00fh,00ah,000h,000h,000h,005h,0b5h,0b8h	; b898  0...............
	defb 008h,000h,001h,007h,001h,00fh,00ah,000h,000h,000h,001h,0b5h,0b8h,094h,041h,042h	; b8a8  ..............AB
	defb 0e8h,082h,081h,0c9h,0b8h,007h,001h,00fh,00ah,000h,000h,000h,005h,0d4h,0b8h,008h	; b8b8  ................
	defb 000h,001h,007h,001h,00fh,00ah,000h,000h,000h,001h,0d4h,0b8h,094h,041h,050h,0e7h	; b8c8  .............AP.
	defb 082h,081h,0e8h,0b8h,007h,001h,00fh,00ah,000h,000h,000h,005h,0f3h,0b8h,003h,000h	; b8d8  ................
	defb 001h,007h,001h,00fh,00ah,000h,000h,000h,001h,0f3h,0b8h,094h,041h,057h,0e6h,082h	; b8e8  ............AW..
	defb 081h,007h,0b9h,006h,001h,00fh,002h,000h,000h,000h,005h,012h,0b9h,003h,000h,001h	; b8f8  ................
	defb 006h,001h,00fh,002h,000h,000h,000h,001h,013h,0b9h,099h,038h,0e1h,02ch,030h,0e7h	; b908  ...........8.,0.
	defb 082h,081h,028h,0b9h,006h,001h,00fh,000h,000h,000h,000h,005h,033h,0b9h,005h,000h	; b918  ..(.........3...
	defb 001h,006h,001h,00fh,000h,000h,000h,000h,001h,034h,0b9h,099h,0a9h,019h,0e2h,080h	; b928  .........4......
	defb 034h,0b9h,082h,081h,04ah,0b9h,006h,001h,00fh,000h,000h,004h,000h,004h,055h,0b9h	; b938  4...J.........U.
	defb 00dh,000h,001h,006h,001h,00fh,000h,000h,000h,000h,001h,055h,0b9h,094h,046h,027h	; b948  ...........U..F'
	defb 0e3h,094h,0c3h,016h,0e2h,082h,081h,06dh,0b9h,006h,001h,00fh,000h,000h,004h,000h	; b958  .......m........
	defb 005h,078h,0b9h,00dh,000h,001h,006h,001h,00fh,000h,000h,000h,000h,001h,078h,0b9h	; b968  .x............x.
	defb 094h,043h,02ch,0e5h,082h,001h,006h,002h,00fh,000h,000h,000h,000h,001h,088h,0b9h	; b978  .C,.............
	defb 08fh,010h,08eh,01ah,019h,0e6h,082h,001h,007h,002h,00fh,000h,000h,000h,000h,001h	; b988  ................
	defb 09ah,0b9h,08eh,004h,019h,0e6h,08fh,000h,0e6h,08fh,000h,08eh,001h,0eah,082h,081h	; b998  ................
	defb 0b6h,0b9h,006h,001h,00fh,002h,000h,000h,000h,004h,0c1h,0b9h,003h,000h,001h,006h	; b9a8  ................
	defb 001h,00fh,002h,000h,000h,000h,001h,0c2h,0b9h,099h,038h,0e1h,02ch,030h,0e7h,082h	; b9b8  ..........8.,0..
	defb 002h,000h,001h,000h,000h,000h,000h,000h,000h,0ddh,0b9h,001h,002h,006h,000h,000h	; b9c8  ................
	defb 000h,000h,000h,0eah,0b9h,000h,0e0h,060h,08bh,02ch,0ebh,08bh,02ch,0e0h,040h,08bh	; b9d8  .......`.,..,.@.
	defb 02ch,082h,093h,00fh,018h,08fh,01fh,012h,0e4h,095h,0efh,0b9h,08dh,010h,020h,0e4h	; b9e8  ,............. .
	defb 081h,010h,0f7h,0b9h,093h,086h,010h,0e4h,095h,0ffh,0b9h,082h,081h,013h,0bah,002h	; b9f8  ................
	defb 001h,00fh,000h,000h,000h,000h,000h,01eh,0bah,005h,000h,001h,002h,001h,00ch,007h	; ba08  ................
	defb 000h,0fch,000h,002h,01eh,0bah,094h,041h,059h,0e7h,093h,080h,040h,0e9h,082h,081h	; ba18  .......AY...@...
	defb 036h,0bah,007h,001h,00fh,000h,000h,000h,000h,005h,041h,0bah,003h,000h,001h,007h	; ba28  6.........A.....
	defb 001h,00fh,000h,000h,000h,000h,001h,042h,0bah,099h,094h,044h,020h,0e3h,094h,0c2h	; ba38  .......B...D ...
	defb 014h,0e5h,093h,080h,080h,094h,041h,025h,0e8h,082h,081h,061h,0bah,007h,001h,00fh	; ba48  ......A%...a....
	defb 000h,000h,000h,000h,005h,06ch,0bah,003h,000h,001h,007h,001h,00fh,000h,000h,000h	; ba58  .....l..........
	defb 000h,001h,06dh,0bah,099h,093h,080h,0c0h,044h,0e1h,057h,044h,0e7h,082h,081h,085h	; ba68  ..m.....D.WD....
	defb 0bah,007h,001h,00fh,000h,000h,000h,000h,008h,090h,0bah,00ch,000h,001h,008h,001h	; ba78  ................
	defb 00fh,000h,000h,000h,000h,001h,091h,0bah,099h,084h,010h,03fh,0e4h,027h,0e6h,05ch	; ba88  ...........?.'.\
	defb 0e7h,082h,081h,0a9h,0bah,007h,001h,00fh,000h,000h,000h,000h,008h,0b4h,0bah,00ch	; ba98  ................
	defb 000h,001h,008h,001h,00fh,000h,000h,000h,000h,001h,0b5h,0bah,099h,084h,010h,03fh	; baa8  ...............?
	defb 0e2h,063h,0e5h,01bh,0e7h,082h,081h,0cdh,0bah,007h,001h,00fh,000h,000h,000h,000h	; bab8  .c..............
	defb 008h,0d8h,0bah,00ch,000h,001h,008h,001h,00eh,000h,000h,000h,000h,001h,0d9h,0bah	; bac8  ................
	defb 099h,084h,014h,025h,0e2h,03dh,0e7h,01bh,0e9h,082h	; bad8  ...%.=....

; ----------------------------------------------------------------------
; DATOS relleno_s: Ceros
;   0xbae2..0xbc00  (286 bytes)
DATA_relleno_s:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bae2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; baf2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb02  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb12  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb22  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb32  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb42  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb52  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb62  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb72  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb82  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb92  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bba2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbb2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbc2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbd2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbe2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbf2  ..............

; ----------------------------------------------------------------------
; DATOS relleno_s2: 0xE5, como lo deja el formateo
;   0xbc00..0xc000  (1024 bytes)
DATA_relleno_s2:
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bc00  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bc10  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bc20  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bc30  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bc40  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bc50  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bc60  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bc70  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bc80  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bc90  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bca0  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bcb0  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bcc0  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bcd0  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bce0  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bcf0  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bd00  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bd10  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bd20  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bd30  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bd40  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bd50  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bd60  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bd70  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bd80  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bd90  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bda0  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bdb0  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bdc0  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bdd0  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bde0  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bdf0  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; be00  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; be10  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; be20  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; be30  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; be40  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; be50  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; be60  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; be70  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; be80  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; be90  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bea0  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; beb0  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bec0  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bed0  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bee0  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bef0  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bf00  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bf10  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bf20  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bf30  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bf40  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bf50  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bf60  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bf70  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bf80  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bf90  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bfa0  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bfb0  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bfc0  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bfd0  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bfe0  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; bff0  ................
