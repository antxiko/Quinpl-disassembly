; ==========================================================================
; QUINPL - Bit2 (1988) - MSX2 - MegaROM de 256 KB (ASCII 8 KB) - banco 01
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x06000


; ----------------------------------------------------------------------
; Etiquetas que no caen en ninguna posicion emitida del listado
; (destinos fuera del binario o dentro de una instruccion).
; ----------------------------------------------------------------------
L_7113:	equ 0x07113
L_7203:	equ 0x07203
L_7233:	equ 0x07233

; ----------------------------------------------------------------------
; DATOS mapas_bonificacion (tramo): Los mapas de las fases de bonificacion
;   (1-10) y de la fase 0x32: punteros a los guiones de piezas (0x6000),
;   tramos de cada fase (0x6080) y los guiones (b02:93F8)
;   0x6000..0x710f  (4367 bytes)  de 0x6000..0x7600 (5632 bytes)
DATA_mapas_bonificacion:
	defb 04fh,065h,04fh,065h,034h,067h,093h,068h,02eh,06ah,003h,06ch,06ch,06dh,0b1h,06eh	; 6000  OeOe4g.h.j.llm.n
	defb 0dah,06fh,09fh,070h,00ah,072h,0e6h,073h,008h,074h,048h,061h,0ach,062h,0e6h,063h	; 6010  .o.p.r.s.tHa.b.c
	defb 059h,074h,05fh,074h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6020  Yt_t............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6030  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6040  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6050  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6060  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6070  ................
	defb 005h,000h,000h,000h,006h,000h,000h,000h,007h,000h,000h,000h,008h,000h,000h,000h	; 6080  ................
	defb 009h,000h,000h,000h,00ah,000h,000h,000h,00bh,010h,010h,00ch,00dh,000h,000h,000h	; 6090  ................
	defb 00eh,000h,000h,000h,00fh,000h,000h,000h,011h,000h,000h,000h,001h,002h,003h,004h	; 60a0  ................
	defb 080h,002h,001h,040h,044h,080h,002h,002h,041h,042h,045h,046h,080h,002h,001h,043h	; 60b0  ...@D...ABEF...C
	defb 047h,000h,000h,016h,020h,0cfh,060h,0ffh,040h,002h,002h,090h,091h,092h,093h,080h	; 60c0  G... .`.@.......
	defb 002h,002h,014h,015h,016h,014h,080h,001h,002h,018h,019h,080h,001h,001h,017h,080h	; 60d0  ................
	defb 001h,001h,01dh,080h,002h,002h,0ech,0edh,0eeh,0efh,080h,002h,002h,0c4h,0c5h,0c6h	; 60e0  ................
	defb 0c7h,080h,002h,002h,0cch,0cdh,0ceh,0cfh,080h,002h,002h,05ch,05dh,05eh,05fh,080h	; 60f0  ...........\]^_.
	defb 002h,002h,0bch,0bdh,0beh,0bfh,040h,002h,002h,001h,004h,005h,011h,080h,002h,001h	; 6100  ......@.........
	defb 01dh,019h,080h,001h,002h,017h,019h,080h,002h,002h,018h,019h,01ch,000h,040h,002h	; 6110  ..............@.
	defb 002h,0c8h,0c9h,0cah,0cbh,080h,001h,001h,01ch,080h,003h,003h,000h,000h,01dh,000h	; 6120  ................
	defb 000h,01ch,017h,019h,018h,000h,000h,016h,020h,0cfh,060h,000h,000h,002h,020h,0c8h	; 6130  ........ .`... .
	defb 060h,014h,000h,002h,020h,0c8h,060h,0ffh,0feh,035h,061h,082h,004h,0ffh,060h,002h	; 6140  `... .`..5a...`.
	defb 006h,006h,002h,0ffh,060h,082h,01ah,0f1h,060h,084h,002h,0ffh,060h,084h,014h,0ffh	; 6150  ....`...`...`...
	defb 060h,084h,016h,006h,061h,004h,018h,006h,002h,0ffh,060h,086h,00ch,0ffh,060h,088h	; 6160  `...a.....`...`.
	defb 000h,0ffh,060h,088h,004h,0ffh,060h,008h,00ah,006h,002h,006h,061h,088h,01eh,0ffh	; 6170  ..`...`.....a...
	defb 060h,00ah,000h,004h,002h,006h,061h,08ah,008h,0ffh,060h,08ah,00eh,0ffh,060h,08ah	; 6180  `.....a...`...`.
	defb 016h,006h,061h,08ah,01eh,0ffh,060h,08ch,01eh,0e3h,060h,08ch,012h,0ffh,060h,08eh	; 6190  ..a...`...`...`.
	defb 000h,0ffh,060h,00eh,00eh,002h,004h,0ffh,060h,00eh,016h,006h,002h,0ffh,060h,00eh	; 61a0  ..`.....`.....`.
	defb 01ah,004h,002h,006h,061h,08eh,01eh,0ffh,060h,012h,01ah,002h,004h,0ffh,060h,082h	; 61b0  ....a...`.....`.
	defb 000h,0d6h,060h,002h,008h,001h,012h,0d6h,060h,002h,01ch,001h,004h,0d6h,060h,002h	; 61c0  ..`.....`.....`.
	defb 008h,006h,001h,04eh,074h,082h,01ch,04eh,074h,084h,004h,017h,061h,004h,01ah,001h	; 61d0  ...Nt..Nt...a...
	defb 003h,0d6h,060h,004h,01ah,006h,001h,04eh,074h,086h,002h,012h,061h,086h,004h,025h	; 61e0  ..`....Nt...a..%
	defb 061h,086h,014h,012h,061h,086h,016h,0d6h,060h,086h,00ch,029h,061h,088h,002h,00dh	; 61f0  a...a...`..)a...
	defb 061h,088h,004h,029h,061h,008h,006h,001h,003h,0d6h,060h,008h,00ch,007h,001h,04eh	; 6200  a..)a.....`....N
	defb 074h,00ah,002h,007h,001h,04eh,074h,08ah,00eh,029h,061h,08ah,016h,029h,061h,00ah	; 6210  t....Nt..)a..)a.
	defb 018h,001h,003h,0d6h,060h,08ch,008h,012h,061h,08ch,012h,029h,061h,08eh,00ah,012h	; 6220  ....`...a..)a...
	defb 061h,08eh,012h,04eh,074h,08eh,018h,00dh,061h,08eh,01ch,00dh,061h,090h,000h,0d6h	; 6230  a..Nt...a...a...
	defb 060h,090h,00eh,012h,061h,010h,010h,001h,003h,0d6h,060h,010h,018h,004h,001h,04eh	; 6240  `...a.....`....N
	defb 074h,090h,01ch,04eh,074h,090h,01eh,012h,061h,092h,01eh,00dh,061h,0ffh,001h,000h	; 6250  t..Nt...a...a...
	defb 014h,002h,002h,001h,004h,010h,00dh,000h,010h,004h,00dh,000h,012h,00ch,00dh,000h	; 6260  ................
	defb 014h,014h,00dh,000h,014h,016h,00dh,000h,014h,018h,00dh,000h,00eh,008h,00dh,000h	; 6270  ................
	defb 00eh,00eh,00dh,000h,00ch,012h,00dh,000h,00ah,010h,00dh,000h,00ah,016h,00dh,000h	; 6280  ................
	defb 00ah,01ah,00dh,000h,004h,018h,00dh,000h,004h,01eh,0ffh,0ffh,080h,001h,001h,018h	; 6290  ................
	defb 080h,003h,003h,05ch,05dh,01dh,05eh,05fh,01ch,017h,019h,018h,0feh,035h,061h,084h	; 62a0  ...\].^_.....5a.
	defb 000h,0ffh,060h,004h,00ch,002h,006h,0ffh,060h,084h,01ch,0ffh,060h,084h,000h,029h	; 62b0  ..`.....`...`..)
	defb 061h,086h,002h,006h,061h,006h,004h,00ah,002h,0ffh,060h,086h,006h,0f8h,060h,006h	; 62c0  a...a.....`...`.
	defb 008h,00ah,002h,0ffh,060h,086h,00ah,006h,061h,086h,012h,006h,061h,006h,014h,00ah	; 62d0  ....`...a...a...
	defb 002h,0ffh,060h,086h,016h,0f8h,060h,006h,018h,00ah,002h,0ffh,060h,086h,01ah,006h	; 62e0  ..`...`.....`...
	defb 061h,088h,01eh,0c8h,060h,088h,00eh,0a0h,062h,08ah,006h,0f8h,060h,08ah,016h,0f8h	; 62f0  a...`...b...`...
	defb 060h,08ch,00eh,0a0h,062h,08ch,01eh,0c8h,060h,090h,002h,0a0h,062h,090h,006h,006h	; 6300  `...b...`...b...
	defb 061h,090h,00ah,0a0h,062h,090h,012h,0a0h,062h,090h,016h,006h,061h,090h,01ah,0a0h	; 6310  a...b...b...a...
	defb 062h,002h,000h,001h,020h,0d6h,060h,084h,012h,00dh,061h,084h,01ch,029h,061h,086h	; 6320  b... .`...a..)a.
	defb 00ah,029h,061h,006h,00ch,001h,006h,0d6h,060h,086h,01ch,04eh,074h,088h,002h,012h	; 6330  .)a.....`..Nt...
	defb 061h,088h,006h,017h,061h,088h,012h,012h,061h,088h,016h,017h,061h,00ch,006h,004h	; 6340  a...a...a...a...
	defb 001h,04eh,074h,00ch,016h,004h,001h,04eh,074h,08ah,000h,09ch,062h,008h,01ah,001h	; 6350  .Nt....Nt...b...
	defb 003h,0d6h,060h,088h,000h,00dh,061h,08ah,01eh,012h,061h,008h,01ah,008h,001h,04eh	; 6360  ..`...a...a....N
	defb 074h,008h,00ah,008h,001h,04eh,074h,08ch,006h,0d6h,060h,08ch,016h,0d6h,060h,08ch	; 6370  t....Nt...`...`.
	defb 000h,00dh,061h,08eh,01eh,012h,061h,08eh,000h,09ch,062h,090h,006h,029h,061h,090h	; 6380  ..a...a...b..)a.
	defb 016h,029h,061h,090h,004h,0d6h,060h,090h,008h,0d6h,060h,090h,014h,0d6h,060h,090h	; 6390  .)a...`...`...`.
	defb 018h,0d6h,060h,0ffh,001h,000h,010h,00eh,002h,00fh,004h,010h,00dh,000h,012h,002h	; 63a0  ..`.............
	defb 00dh,000h,012h,004h,00dh,000h,012h,008h,00dh,000h,012h,00ah,00dh,000h,012h,012h	; 63b0  ................
	defb 00dh,000h,012h,014h,00dh,000h,012h,018h,00dh,000h,012h,01ah,00dh,000h,00eh,006h	; 63c0  ................
	defb 00dh,000h,00eh,016h,00eh,001h,00ah,00eh,00dh,000h,00ah,006h,00dh,000h,00ah,016h	; 63d0  ................
	defb 010h,001h,00eh,00eh,0ffh,0ffh,000h,000h,016h,020h,0cfh,060h,014h,000h,002h,020h	; 63e0  ......... .`...
	defb 0c8h,060h,000h,000h,002h,020h,0c8h,060h,004h,000h,002h,00ch,0ffh,060h,088h,000h	; 63f0  .`... .`.....`..
	defb 006h,061h,088h,002h,0ffh,060h,088h,004h,006h,061h,088h,006h,0ffh,060h,088h,008h	; 6400  .a...`...a...`..
	defb 006h,061h,088h,00ah,0ffh,060h,00ah,00ah,002h,004h,0ffh,060h,08ah,00eh,006h,061h	; 6410  .a...`.....`...a
	defb 08ah,010h,0ffh,060h,08ah,012h,006h,061h,08ah,014h,0ffh,060h,08ah,016h,006h,061h	; 6420  ...`...a...`...a
	defb 08ah,018h,0ffh,060h,002h,00eh,004h,002h,0ffh,060h,00ch,004h,002h,004h,0ffh,060h	; 6430  ...`.....`.....`
	defb 010h,000h,002h,006h,0ffh,060h,00eh,006h,002h,006h,0ffh,060h,08eh,00ch,006h,061h	; 6440  .....`.....`...a
	defb 00eh,00eh,002h,004h,0ffh,060h,08eh,012h,006h,061h,08eh,014h,0ffh,060h,08eh,016h	; 6450  .....`...a...`..
	defb 006h,061h,00eh,018h,002h,004h,0ffh,060h,00ch,01ch,002h,004h,0ffh,060h,08ch,01eh	; 6460  .a.....`.....`..
	defb 0ffh,060h,090h,01eh,0ffh,060h,006h,00eh,002h,004h,0ffh,060h,086h,012h,006h,061h	; 6470  .`...`.....`...a
	defb 086h,014h,0ffh,060h,086h,016h,006h,061h,006h,018h,002h,004h,0ffh,060h,086h,01ch	; 6480  ...`...a.....`..
	defb 006h,061h,086h,01eh,0ffh,060h,002h,000h,001h,00eh,0d6h,060h,002h,010h,004h,001h	; 6490  .a...`.....`....
	defb 04eh,074h,002h,010h,001h,010h,0d6h,060h,006h,000h,002h,001h,04eh,074h,006h,000h	; 64a0  Nt.....`....Nt..
	defb 001h,00ah,0d6h,060h,086h,00ah,0f8h,060h,084h,00ch,00dh,061h,006h,00ch,004h,001h	; 64b0  ...`...`...a....
	defb 04eh,074h,00ah,000h,001h,00ah,0d6h,060h,08ch,002h,00dh,061h,00eh,000h,001h,003h	; 64c0  Nt.....`...a....
	defb 0d6h,060h,08eh,004h,012h,061h,08ch,008h,00dh,061h,012h,000h,001h,006h,0d6h,060h	; 64d0  .`...a...a.....`
	defb 010h,006h,003h,001h,04eh,074h,010h,006h,001h,016h,0d6h,060h,00eh,01ch,003h,001h	; 64e0  ....Nt.....`....
	defb 04eh,074h,00eh,01ch,001h,004h,0d6h,060h,092h,01eh,012h,061h,088h,00eh,012h,061h	; 64f0  Nt.....`...a...a
	defb 008h,010h,001h,010h,0d6h,060h,08ch,00ah,012h,061h,00ch,00ch,001h,00fh,0d6h,060h	; 6500  .....`...a.....`
	defb 08ah,01ah,00dh,061h,08ch,000h,0ffh,060h,0ffh,001h,000h,012h,012h,002h,00fh,008h	; 6510  ...a...`........
	defb 004h,00dh,000h,014h,016h,00dh,000h,012h,01ah,00dh,000h,012h,014h,00dh,000h,010h	; 6520  ................
	defb 004h,00dh,000h,010h,000h,00dh,000h,00ah,00ah,00dh,000h,00ah,014h,00dh,000h,006h	; 6530  ................
	defb 012h,00dh,000h,006h,01ah,010h,001h,010h,00ah,00dh,000h,004h,00ch,0ffh,0ffh,000h	; 6540  ................
	defb 000h,016h,020h,0cfh,060h,014h,000h,002h,020h,01eh,061h,000h,000h,004h,002h,0e3h	; 6550  .. .`... .a.....
	defb 060h,080h,002h,0f8h,060h,006h,000h,004h,002h,0e3h,060h,006h,002h,002h,004h,0e3h	; 6560  `...`.....`.....
	defb 060h,006h,006h,002h,00ah,0e3h,060h,008h,002h,00ch,002h,0f8h,060h,008h,006h,00ch	; 6570  `.....`.....`...
	defb 004h,0f8h,060h,08eh,004h,0e3h,060h,010h,004h,004h,002h,0f8h,060h,00ch,000h,006h	; 6580  ..`...`.....`...
	defb 002h,0e3h,060h,00ah,00ah,008h,002h,0f8h,060h,000h,006h,004h,002h,0e3h,060h,084h	; 6590  ..`.....`.....`.
	defb 004h,0e3h,060h,080h,008h,0f8h,060h,082h,008h,0ffh,060h,004h,008h,002h,006h,0f8h	; 65a0  ..`...`...`.....
	defb 060h,080h,00ch,0f8h,060h,080h,00eh,0f8h,060h,080h,012h,0e3h,060h,080h,018h,0e3h	; 65b0  `...`...`...`...
	defb 060h,000h,01ah,006h,002h,0f8h,060h,080h,01ch,0f8h,060h,000h,01eh,004h,002h,0e3h	; 65c0  `.....`...`.....
	defb 060h,006h,01ch,004h,002h,0f8h,060h,006h,01eh,004h,002h,0e3h,060h,088h,00eh,0f8h	; 65d0  `.....`.....`...
	defb 060h,00ah,00eh,00ah,002h,0e3h,060h,084h,00eh,0e3h,060h,084h,010h,0eah,060h,084h	; 65e0  `.....`...`...`.
	defb 012h,0f1h,060h,084h,014h,0eah,060h,084h,016h,0ffh,060h,086h,016h,0f8h,060h,088h	; 65f0  ..`...`...`...`.
	defb 012h,0ffh,060h,08ah,012h,0f1h,060h,00ch,012h,008h,002h,0f8h,060h,00ah,014h,006h	; 6600  ..`...`.....`...
	defb 002h,0f8h,060h,088h,016h,0ffh,060h,088h,018h,0ffh,060h,00ah,016h,006h,004h,0f8h	; 6610  ..`...`...`.....
	defb 060h,092h,014h,0f8h,060h,090h,018h,0f8h,060h,08eh,01ah,0f8h,060h,090h,01ah,0ffh	; 6620  `...`...`...`...
	defb 060h,092h,01ah,0f8h,060h,08ch,01ch,0e3h,060h,00ch,01eh,006h,002h,0e3h,060h,00ah	; 6630  `...`...`.....`.
	defb 000h,001h,002h,0d6h,060h,012h,000h,001h,002h,0d6h,060h,008h,004h,001h,002h,0d6h	; 6640  ....`.....`.....
	defb 060h,008h,004h,006h,001h,04eh,074h,000h,004h,003h,001h,04eh,074h,080h,004h,0dfh	; 6650  `....Nt....Nt...
	defb 060h,002h,002h,001h,002h,0d6h,060h,002h,002h,003h,001h,04eh,074h,004h,000h,001h	; 6660  `.....`....Nt...
	defb 002h,0d6h,060h,004h,006h,001h,002h,0d6h,060h,004h,006h,002h,001h,04eh,074h,000h	; 6670  ..`.....`....Nt.
	defb 00ah,004h,001h,04eh,074h,002h,00ch,001h,004h,0d6h,060h,082h,00ch,0dbh,060h,000h	; 6680  ...Nt.....`...`.
	defb 010h,003h,001h,04eh,074h,008h,00ah,001h,004h,0d6h,060h,008h,00ah,002h,001h,04eh	; 6690  ...Nt.....`....N
	defb 074h,00ah,00ch,008h,001h,04eh,074h,08ah,00ch,0dfh,060h,012h,00ah,001h,003h,0d6h	; 66a0  t....Nt...`.....
	defb 060h,012h,00ah,002h,001h,04eh,074h,002h,012h,001h,003h,0d6h,060h,082h,012h,0dbh	; 66b0  `....Nt.....`...
	defb 060h,000h,014h,003h,001h,04eh,074h,006h,010h,001h,006h,0d6h,060h,006h,010h,00eh	; 66c0  `....Nt.....`...
	defb 001h,04eh,074h,082h,018h,012h,061h,002h,01ch,001h,002h,0d6h,060h,002h,01ch,004h	; 66d0  .Nt...a.....`...
	defb 001h,04eh,074h,010h,014h,001h,004h,0d6h,060h,010h,014h,002h,001h,04eh,074h,00eh	; 66e0  .Nt.....`....Nt.
	defb 01ch,001h,002h,0d6h,060h,00eh,01ch,006h,001h,04eh,074h,092h,016h,00dh,061h,092h	; 66f0  ....`....Nt...a.
	defb 01eh,012h,061h,004h,018h,004h,001h,04eh,074h,084h,018h,0dfh,060h,008h,01ah,006h	; 6700  ..a....Nt...`...
	defb 001h,04eh,074h,088h,01ah,0dfh,060h,00ah,01ch,001h,004h,0d6h,060h,08ah,01ch,0dbh	; 6710  .Nt...`.....`...
	defb 060h,086h,01ah,012h,061h,084h,01eh,012h,061h,088h,014h,00dh,061h,092h,018h,012h	; 6720  `...a...a...a...
	defb 061h,0ffh,0ffh,0ffh,000h,000h,016h,020h,0cfh,060h,000h,000h,004h,002h,01eh,061h	; 6730  a...... .`.....a
	defb 004h,000h,004h,002h,0e3h,060h,088h,000h,0f8h,060h,00ah,000h,00ah,002h,0e3h,060h	; 6740  .....`...`.....`
	defb 000h,004h,004h,002h,0f8h,060h,084h,002h,0e3h,060h,084h,004h,0ffh,060h,086h,004h	; 6750  .....`...`...`..
	defb 0ffh,060h,000h,008h,004h,004h,0f8h,060h,000h,00ch,004h,002h,0e3h,060h,004h,008h	; 6760  .`.....`.....`..
	defb 002h,00eh,0e3h,060h,006h,014h,00ah,002h,0ffh,060h,000h,010h,002h,008h,0f8h,060h	; 6770  ...`.....`.....`
	defb 000h,018h,004h,002h,0f8h,060h,000h,01ah,004h,002h,0eah,060h,004h,018h,00ch,004h	; 6780  .....`.....`....
	defb 0f8h,060h,086h,01ch,0f8h,060h,000h,01eh,008h,002h,0e3h,060h,08ch,004h,0eah,060h	; 6790  .`...`.....`...`
	defb 00eh,004h,006h,002h,0f8h,060h,00ch,006h,006h,002h,0f8h,060h,00eh,008h,006h,002h	; 67a0  .....`.....`....
	defb 0f8h,060h,08ch,008h,0ffh,060h,092h,006h,0ffh,060h,094h,006h,0e3h,060h,094h,008h	; 67b0  .`...`...`...`..
	defb 0eah,060h,00ch,00ch,00ah,002h,0f8h,060h,00ch,00eh,002h,004h,0f8h,060h,010h,00eh	; 67c0  .`.....`.....`..
	defb 002h,010h,0e3h,060h,092h,00eh,0e3h,060h,094h,00eh,0ffh,060h,094h,012h,0ffh,060h	; 67d0  ...`...`...`...`
	defb 094h,018h,0ffh,060h,094h,01ah,0f8h,060h,00ah,01eh,00ah,002h,0e3h,060h,08eh,01ch	; 67e0  ...`...`.....`..
	defb 0f8h,060h,000h,002h,004h,001h,04eh,074h,000h,006h,001h,002h,0d6h,060h,000h,006h	; 67f0  .`....Nt.....`..
	defb 008h,001h,04eh,074h,000h,00eh,004h,001h,04eh,074h,002h,010h,001h,008h,0d6h,060h	; 6800  ..Nt....Nt.....`
	defb 082h,010h,0dbh,060h,000h,01ch,006h,001h,04eh,074h,006h,002h,001h,002h,0d6h,060h	; 6810  ...`....Nt.....`
	defb 006h,002h,00eh,001h,04eh,074h,014h,000h,001h,003h,0d6h,060h,094h,004h,012h,061h	; 6820  ....Nt.....`...a
	defb 00ch,00ah,001h,002h,0d6h,060h,00ch,00ah,00ah,001h,04eh,074h,006h,008h,001h,00ch	; 6830  .....`....Nt....
	defb 0d6h,060h,086h,008h,0dbh,060h,008h,012h,006h,001h,04eh,074h,088h,012h,0dfh,060h	; 6840  .`...`....Nt...`
	defb 00eh,00eh,001h,005h,0d6h,060h,00eh,00eh,002h,001h,04eh,074h,012h,010h,004h,001h	; 6850  .....`....Nt....
	defb 04eh,074h,012h,010h,001h,00eh,0d6h,060h,004h,016h,00ch,001h,04eh,074h,084h,016h	; 6860  Nt.....`....Nt..
	defb 0dfh,060h,008h,01ch,006h,001h,04eh,074h,008h,01ch,001h,004h,0d6h,060h,094h,014h	; 6870  .`....Nt.....`..
	defb 00dh,061h,094h,01ch,00dh,061h,094h,01eh,012h,061h,008h,004h,004h,00eh,0f8h,060h	; 6880  .a...a...a.....`
	defb 0ffh,0ffh,0ffh,000h,000h,016h,020h,0cfh,060h,000h,000h,008h,002h,01eh,061h,00ah	; 6890  ...... .`.....a.
	defb 000h,00ch,002h,01eh,061h,000h,00ch,00eh,002h,0e3h,060h,000h,010h,00ah,002h,0e3h	; 68a0  ....a.....`.....
	defb 060h,000h,014h,00ch,002h,0f8h,060h,000h,016h,006h,002h,0f8h,060h,002h,018h,004h	; 68b0  `.....`.....`...
	defb 002h,0f8h,060h,080h,01ah,0f8h,060h,082h,01ah,0ffh,060h,014h,004h,002h,008h,0ffh	; 68c0  ..`...`...`.....
	defb 060h,00eh,00ch,002h,00ah,0e3h,060h,00ah,010h,004h,002h,0f8h,060h,090h,00ch,0f8h	; 68d0  `.....`.....`...
	defb 060h,012h,00ch,004h,002h,0e3h,060h,012h,010h,004h,002h,0f8h,060h,08ch,014h,0ffh	; 68e0  `.....`.....`...
	defb 060h,090h,014h,0ffh,060h,006h,01ah,002h,004h,0f8h,060h,00ch,018h,002h,004h,0f8h	; 68f0  `...`.....`.....
	defb 060h,00eh,01ah,002h,004h,0e3h,060h,08ch,01ch,0f8h,060h,012h,018h,004h,002h,0f8h	; 6900  `.....`...`.....
	defb 060h,012h,01ah,004h,002h,0eah,060h,080h,004h,0eah,060h,002h,004h,004h,002h,0e3h	; 6910  `.....`...`.....
	defb 060h,086h,004h,0ffh,060h,088h,004h,0e3h,060h,08ah,004h,0ffh,060h,08ch,004h,0f8h	; 6920  `...`...`...`...
	defb 060h,08eh,004h,0eah,060h,090h,004h,0f8h,060h,092h,004h,0eah,060h,080h,008h,0ffh	; 6930  `...`...`...`...
	defb 060h,082h,008h,0ffh,060h,084h,008h,0f1h,060h,086h,008h,0f8h,060h,088h,008h,0ffh	; 6940  `...`...`...`...
	defb 060h,08ah,008h,0ffh,060h,08ch,008h,0eah,060h,08eh,008h,0ffh,060h,090h,008h,0f8h	; 6950  `...`...`...`...
	defb 060h,092h,008h,0ffh,060h,000h,002h,008h,001h,04eh,074h,008h,000h,001h,003h,0d6h	; 6960  `...`....Nt.....
	defb 060h,00ah,002h,00ch,001h,04eh,074h,08ah,002h,0dfh,060h,000h,006h,014h,001h,04eh	; 6970  `....Nt...`....N
	defb 074h,000h,00ah,014h,001h,04eh,074h,000h,00eh,00eh,001h,04eh,074h,000h,012h,00eh	; 6980  t....Nt....Nt...
	defb 001h,04eh,074h,000h,018h,002h,001h,04eh,074h,000h,018h,001h,002h,0d6h,060h,000h	; 6990  .Nt....Nt.....`.
	defb 01ch,005h,001h,04eh,074h,004h,01ah,002h,001h,04eh,074h,004h,01ah,001h,002h,0d6h	; 69a0  ...Nt....Nt.....
	defb 060h,006h,016h,001h,004h,0d6h,060h,006h,016h,00ch,001h,04eh,074h,010h,00eh,001h	; 69b0  `.....`....Nt...
	defb 006h,0d6h,060h,010h,00eh,006h,001h,04eh,074h,008h,01ah,001h,004h,0d6h,060h,088h	; 69c0  ..`....Nt.....`.
	defb 01ah,0dbh,060h,08eh,018h,012h,061h,092h,012h,00dh,061h,012h,014h,001h,003h,0d6h	; 69d0  ..`...a...a.....
	defb 060h,092h,014h,0dbh,060h,010h,01ah,001h,004h,0d6h,060h,090h,01ah,0dbh,060h,012h	; 69e0  `...`.....`...`.
	defb 01ch,004h,001h,04eh,074h,092h,01ch,0dfh,060h,000h,01eh,004h,002h,01eh,061h,004h	; 69f0  ...Nt...`.....a.
	defb 01eh,012h,002h,0e3h,060h,092h,006h,0b0h,060h,092h,007h,0bch,060h,092h,00ah,0b0h	; 6a00  ....`...`...`...
	defb 060h,092h,00bh,0bch,060h,094h,012h,0b0h,060h,014h,013h,002h,004h,0b5h,060h,094h	; 6a10  `...`...`.....`.
	defb 017h,0bch,060h,08ch,012h,0b0h,060h,08ch,013h,0bch,060h,0ffh,0ffh,0ffh,000h,000h	; 6a20  ..`...`...`.....
	defb 016h,020h,0cfh,060h,000h,000h,002h,020h,01eh,061h,004h,000h,00eh,002h,0e3h,060h	; 6a30  . .`... .a.....`
	defb 012h,000h,004h,002h,01eh,061h,004h,002h,002h,008h,0f8h,060h,006h,004h,002h,004h	; 6a40  .....a.....`....
	defb 0f8h,060h,088h,004h,0ffh,060h,088h,006h,0f8h,060h,086h,00ah,0f8h,060h,082h,010h	; 6a50  .`...`...`...`..
	defb 0e3h,060h,002h,012h,004h,002h,0f8h,060h,004h,00eh,004h,002h,0f8h,060h,012h,004h	; 6a60  .`.....`.....`..
	defb 004h,002h,0e3h,060h,00ch,004h,002h,00eh,0e3h,060h,004h,01eh,006h,002h,01eh,061h	; 6a70  ...`.....`.....a
	defb 00ah,01eh,00ah,002h,0e3h,060h,094h,01eh,01eh,061h,08eh,008h,0ffh,060h,090h,008h	; 6a80  .....`...a...`..
	defb 0eah,060h,092h,008h,0ffh,060h,094h,008h,0ffh,060h,00eh,00ch,006h,002h,0e3h,060h	; 6a90  .`...`...`.....`
	defb 094h,00ch,0f8h,060h,008h,00ch,004h,002h,0f8h,060h,088h,00eh,0ffh,060h,08ah,00eh	; 6aa0  ...`.....`...`..
	defb 0f8h,060h,008h,010h,004h,002h,0ffh,060h,00ah,014h,002h,004h,0f8h,060h,006h,016h	; 6ab0  .`.....`.....`..
	defb 004h,002h,0f8h,060h,004h,016h,002h,006h,0e3h,060h,006h,01ah,006h,002h,0e3h,060h	; 6ac0  ...`.....`.....`
	defb 00ch,01ah,006h,002h,0ffh,060h,012h,014h,004h,008h,0f8h,060h,012h,010h,004h,002h	; 6ad0  .....`.....`....
	defb 0ffh,060h,090h,010h,0eah,060h,090h,012h,0ffh,060h,090h,014h,0f1h,060h,090h,016h	; 6ae0  .`...`...`...`..
	defb 0ffh,060h,090h,018h,0eah,060h,002h,000h,001h,010h,0d6h,060h,006h,002h,001h,002h	; 6af0  .`...`.....`....
	defb 0d6h,060h,006h,002h,010h,001h,04eh,074h,084h,00ah,00dh,061h,086h,00ch,00dh,061h	; 6b00  .`....Nt...a...a
	defb 088h,00ah,012h,061h,006h,008h,001h,002h,0d6h,060h,006h,008h,005h,001h,04eh,074h	; 6b10  ...a.....`....Nt
	defb 00ah,004h,001h,004h,0d6h,060h,08ah,004h,0dbh,060h,004h,010h,001h,002h,0d6h,060h	; 6b20  .....`...`.....`
	defb 004h,010h,004h,001h,04eh,074h,00eh,004h,001h,004h,0d6h,060h,08eh,004h,0dbh,060h	; 6b30  ....Nt.....`...`
	defb 012h,006h,004h,001h,04eh,074h,092h,006h,0dfh,060h,00eh,00ah,001h,002h,0d6h,060h	; 6b40  ....Nt...`.....`
	defb 00eh,00ah,008h,001h,04eh,074h,00eh,00eh,008h,001h,04eh,074h,00eh,00eh,001h,005h	; 6b50  ....Nt....Nt....
	defb 0d6h,060h,00ah,012h,004h,001h,04eh,074h,00ah,012h,001h,002h,0d6h,060h,012h,012h	; 6b60  .`....Nt.....`..
	defb 001h,002h,0d6h,060h,012h,012h,004h,001h,04eh,074h,088h,014h,00dh,061h,002h,014h	; 6b70  ...`....Nt...a..
	defb 004h,001h,04eh,074h,002h,014h,001h,00ch,0d6h,060h,006h,012h,001h,003h,0d6h,060h	; 6b80  ..Nt.....`.....`
	defb 086h,012h,0dbh,060h,006h,018h,001h,002h,0d6h,060h,006h,018h,006h,001h,04eh,074h	; 6b90  ...`.....`....Nt
	defb 00ch,014h,001h,005h,0d6h,060h,08ch,014h,0dbh,060h,004h,01ch,012h,001h,04eh,074h	; 6ba0  .....`...`....Nt
	defb 084h,01ch,0dfh,060h,088h,012h,0e3h,060h,0ffh,001h,000h,04eh,004h,002h,050h,00eh	; 6bb0  ...`...`...N..P.
	defb 00ah,00ah,003h,02eh,012h,00ah,001h,030h,006h,00ah,001h,030h,00ah,00ah,001h,036h	; 6bc0  .......0...0...6
	defb 012h,00ch,001h,044h,00ch,00fh,000h,04eh,004h,0ffh,012h,000h,056h,020h,012h,000h	; 6bd0  ...D...N....V ..
	defb 052h,0a0h,012h,000h,050h,0a0h,007h,000h,04eh,030h,012h,000h,03eh,0d0h,007h,000h	; 6be0  R...P...N0..>...
	defb 01eh,080h,00bh,000h,016h,0b0h,012h,000h,012h,0e0h,012h,000h,00ch,0d0h,012h,000h	; 6bf0  ................
	defb 00ah,0d0h,0ffh,000h,000h,016h,020h,0cfh,060h,000h,000h,008h,002h,01eh,061h,000h	; 6c00  ...... .`.....a.
	defb 000h,002h,020h,01eh,061h,000h,01eh,008h,002h,01eh,061h,00ah,000h,008h,002h,01eh	; 6c10  .. .a.....a.....
	defb 061h,00ah,01eh,008h,002h,01eh,061h,082h,006h,0ffh,060h,004h,006h,008h,002h,0ffh	; 6c20  a.....a...`.....
	defb 060h,006h,008h,002h,004h,0e3h,060h,00ah,008h,002h,006h,0f8h,060h,088h,00ah,0f8h	; 6c30  `.....`.....`...
	defb 060h,008h,00eh,006h,002h,0ffh,060h,088h,012h,0f8h,060h,08ah,010h,0ffh,060h,08ah	; 6c40  `.....`...`...`.
	defb 014h,0ffh,060h,08ah,012h,0eah,060h,00ch,012h,006h,002h,0e3h,060h,092h,010h,0e3h	; 6c50  ..`...`.....`...
	defb 060h,084h,014h,0f1h,060h,084h,018h,0eah,060h,00ah,018h,004h,002h,0ffh,060h,08ah	; 6c60  `...`...`.....`.
	defb 01ah,0f8h,060h,00ah,01ch,008h,002h,0ffh,060h,08ah,01ah,0f1h,060h,002h,002h,001h	; 6c70  ..`.....`...`...
	defb 004h,0d6h,060h,002h,002h,007h,001h,04eh,074h,008h,000h,001h,002h,0d6h,060h,00ah	; 6c80  ..`....Nt.....`.
	defb 002h,009h,001h,04eh,074h,08ah,002h,00dh,061h,012h,000h,001h,002h,0d6h,060h,088h	; 6c90  ...Nt...a.....`.
	defb 008h,017h,061h,084h,014h,029h,061h,084h,018h,029h,061h,086h,00ch,00dh,061h,008h	; 6ca0  ..a..)a..)a...a.
	defb 00ch,002h,001h,04eh,074h,088h,010h,00dh,061h,088h,014h,00dh,061h,08ch,006h,012h	; 6cb0  ...Nt...a...a...
	defb 061h,00ch,008h,001h,006h,0d6h,060h,08eh,00eh,012h,061h,00ch,010h,003h,001h,04eh	; 6cc0  a.....`...a....N
	defb 074h,00ch,010h,001h,002h,0d6h,060h,08ah,016h,00dh,061h,00ch,014h,001h,003h,0d6h	; 6cd0  t.....`...a.....
	defb 060h,00ch,014h,007h,001h,04eh,074h,012h,012h,001h,002h,0d6h,060h,012h,012h,002h	; 6ce0  `....Nt.....`...
	defb 001h,04eh,074h,088h,01eh,012h,061h,08eh,018h,012h,061h,00ch,01ah,003h,001h,04eh	; 6cf0  .Nt...a...a....N
	defb 074h,00ch,01ah,001h,002h,0d6h,060h,012h,01ch,002h,001h,04eh,074h,012h,01ch,001h	; 6d00  t.....`....Nt...
	defb 004h,0d6h,060h,014h,000h,002h,020h,0c8h,060h,092h,01ah,0f8h,060h,002h,008h,004h	; 6d10  ..`... .`...`...
	defb 001h,04eh,074h,002h,008h,001h,016h,0d6h,060h,0ffh,001h,000h,010h,00eh,002h,001h	; 6d20  .Nt.....`.......
	defb 004h,006h,00dh,000h,004h,01ch,00dh,000h,006h,01ah,00dh,000h,008h,01ah,00dh,000h	; 6d30  ................
	defb 00ah,01ah,00dh,000h,00ah,006h,00dh,000h,00ah,008h,00dh,000h,00ah,00ah,00dh,000h	; 6d40  ................
	defb 00ah,00ch,00dh,000h,00ah,010h,00dh,000h,00eh,008h,00dh,000h,00eh,00ch,00dh,000h	; 6d50  ................
	defb 00eh,010h,00dh,000h,014h,014h,010h,000h,014h,018h,0ffh,0ffh,000h,000h,016h,020h	; 6d60  ...............
	defb 0cfh,060h,000h,000h,002h,020h,01eh,061h,000h,000h,00ah,002h,01eh,061h,000h,01eh	; 6d70  .`... .a.....a..
	defb 00ah,002h,01eh,061h,00ch,000h,00ah,002h,01eh,061h,00ch,01eh,00ah,002h,01eh,061h	; 6d80  ...a.....a.....a
	defb 014h,000h,002h,020h,0c8h,060h,002h,008h,004h,002h,0ffh,060h,006h,004h,002h,004h	; 6d90  ... .`.....`....
	defb 0e3h,060h,006h,008h,006h,002h,0f8h,060h,006h,00ah,002h,004h,0e3h,060h,00ah,004h	; 6da0  .`.....`.....`..
	defb 002h,004h,0f8h,060h,00ah,00ah,002h,004h,0e3h,060h,08ch,00ah,0f8h,060h,08eh,004h	; 6db0  ...`.....`...`..
	defb 0f8h,060h,090h,004h,0ffh,060h,012h,006h,002h,004h,0e3h,060h,002h,012h,010h,002h	; 6dc0  .`...`.....`....
	defb 0e3h,060h,012h,014h,002h,008h,0f8h,060h,00ah,018h,002h,006h,0f8h,060h,002h,002h	; 6dd0  .`.....`.....`..
	defb 009h,001h,04eh,074h,00ah,000h,001h,002h,0d6h,060h,002h,002h,001h,006h,0d6h,060h	; 6de0  ..Nt.....`.....`
	defb 002h,00ah,004h,001h,04eh,074h,002h,00ah,001h,008h,0d6h,060h,088h,004h,012h,061h	; 6df0  ....Nt.....`...a
	defb 008h,006h,001h,002h,0d6h,060h,08ch,004h,012h,061h,00ch,006h,001h,004h,0d6h,060h	; 6e00  .....`...a.....`
	defb 086h,00eh,00dh,061h,008h,00ah,001h,005h,0d6h,060h,008h,00ah,002h,001h,04eh,074h	; 6e10  ...a.....`....Nt
	defb 08ah,00eh,00dh,061h,00ch,00ch,001h,003h,0d6h,060h,00ch,00ch,003h,001h,04eh,074h	; 6e20  ...a.....`....Nt
	defb 08eh,00ah,012h,061h,08ch,002h,00dh,061h,00eh,002h,006h,001h,04eh,074h,092h,004h	; 6e30  ...a...a....Nt..
	defb 012h,061h,08eh,006h,00dh,061h,010h,006h,002h,001h,04eh,074h,092h,00ah,00dh,061h	; 6e40  .a...a....Nt...a
	defb 092h,012h,012h,061h,092h,01ch,00dh,061h,08ah,01eh,017h,061h,08ch,018h,012h,061h	; 6e50  ...a...a...a...a
	defb 00ch,01ah,001h,004h,0d6h,060h,002h,014h,010h,001h,04eh,074h,002h,014h,001h,00ah	; 6e60  .....`....Nt....
	defb 0d6h,060h,0ffh,001h,000h,006h,01ch,002h,001h,004h,00ch,00dh,000h,004h,002h,00dh	; 6e70  .`..............
	defb 000h,006h,002h,00dh,000h,006h,006h,00dh,000h,006h,008h,00dh,000h,004h,010h,00dh	; 6e80  ................
	defb 000h,004h,012h,00dh,000h,006h,010h,00dh,000h,00eh,006h,00dh,000h,00eh,00ah,00dh	; 6e90  ................
	defb 000h,00ah,01ch,00dh,000h,00eh,01ah,005h,001h,008h,004h,010h,001h,00ch,018h,0ffh	; 6ea0  ................
	defb 0ffh,000h,000h,016h,020h,0cfh,060h,000h,000h,002h,020h,01eh,061h,000h,000h,012h	; 6eb0  .... .`... .a...
	defb 002h,01eh,061h,000h,01eh,012h,002h,01eh,061h,014h,000h,002h,020h,0c8h,060h,086h	; 6ec0  ..a.....a... .`.
	defb 002h,0eah,060h,00eh,002h,002h,00ah,0e3h,060h,090h,00ah,0ffh,060h,086h,00ch,006h	; 6ed0  ..`.....`...`...
	defb 061h,006h,00eh,004h,002h,0e3h,060h,006h,010h,002h,006h,0f8h,060h,00ah,00eh,004h	; 6ee0  a.....`.....`...
	defb 002h,0e3h,060h,00eh,00eh,006h,002h,0ffh,060h,08ah,010h,006h,061h,00ah,012h,002h	; 6ef0  ..`.....`...a...
	defb 004h,0ffh,060h,00ah,016h,002h,004h,0e3h,060h,00eh,012h,004h,002h,0f8h,060h,00eh	; 6f00  ..`.....`.....`.
	defb 014h,002h,006h,0ffh,060h,00eh,01ah,002h,004h,0e3h,060h,086h,01ch,0f1h,060h,002h	; 6f10  ....`.....`...`.
	defb 002h,004h,001h,04eh,074h,002h,002h,001h,01ch,0d6h,060h,086h,004h,00dh,061h,008h	; 6f20  ...Nt.....`...a.
	defb 002h,001h,003h,0d6h,060h,008h,002h,006h,001h,04eh,074h,010h,002h,001h,008h,0d6h	; 6f30  ....`....Nt.....
	defb 060h,010h,002h,003h,001h,04eh,074h,012h,000h,001h,002h,0d6h,060h,08eh,00ch,00dh	; 6f40  `....Nt.....`...
	defb 061h,092h,00ah,012h,061h,010h,00ch,003h,001h,04eh,074h,088h,00ch,012h,061h,086h	; 6f50  a...a....Nt...a.
	defb 016h,00dh,061h,008h,010h,002h,001h,04eh,074h,008h,010h,001h,007h,0d6h,060h,088h	; 6f60  ..a....Nt.....`.
	defb 01ch,012h,061h,08ah,01ah,00dh,061h,00ch,010h,001h,00bh,0d6h,060h,00ch,010h,008h	; 6f70  ..a...a.....`...
	defb 001h,04eh,074h,010h,014h,001h,00ah,0d6h,060h,092h,012h,012h,061h,092h,01eh,012h	; 6f80  .Nt.....`...a...
	defb 061h,010h,014h,003h,001h,04eh,074h,0ffh,002h,008h,004h,006h,001h,000h,012h,01ch	; 6f90  a....Nt.........
	defb 00dh,000h,006h,002h,00dh,000h,006h,004h,00dh,000h,006h,006h,00dh,000h,006h,008h	; 6fa0  ................
	defb 00dh,000h,006h,00ch,00dh,000h,006h,014h,00dh,000h,006h,016h,00dh,000h,006h,018h	; 6fb0  ................
	defb 00dh,000h,006h,01ah,00dh,000h,008h,00ch,00dh,000h,00ah,010h,00dh,000h,00ah,012h	; 6fc0  ................
	defb 00dh,000h,012h,002h,010h,000h,012h,010h,0ffh,0ffh,000h,000h,016h,020h,0cfh,060h	; 6fd0  ............. .`
	defb 000h,000h,002h,020h,01eh,061h,000h,000h,016h,002h,01eh,061h,000h,01eh,016h,002h	; 6fe0  ... .a.....a....
	defb 01eh,061h,014h,000h,002h,020h,0c8h,060h,088h,004h,0f8h,060h,088h,01ah,0f8h,060h	; 6ff0  .a... .`...`...`
	defb 08eh,004h,0e3h,060h,08eh,01ah,0e3h,060h,08ch,00eh,006h,061h,08ch,010h,0f1h,060h	; 7000  ...`...`...a...`
	defb 084h,00eh,0eah,060h,084h,010h,006h,061h,002h,002h,001h,01ch,0d6h,060h,002h,002h	; 7010  ...`...a.....`..
	defb 012h,001h,04eh,074h,088h,004h,029h,061h,08eh,004h,029h,061h,088h,01ah,029h,061h	; 7020  ..Nt..)a..)a..)a
	defb 08eh,01ah,029h,061h,086h,00eh,012h,061h,08eh,00eh,012h,061h,084h,012h,00dh,061h	; 7030  ..)a...a...a...a
	defb 08ch,012h,00dh,061h,006h,010h,001h,003h,0d6h,060h,00eh,010h,001h,003h,0d6h,060h	; 7040  ...a.....`.....`
	defb 002h,000h,00eh,002h,0e3h,060h,002h,01eh,00eh,002h,0e3h,060h,0ffh,001h,000h,010h	; 7050  .....`.....`....
	defb 01ah,002h,00ah,004h,004h,010h,000h,00ah,004h,00dh,000h,00ch,004h,00dh,000h,00ah	; 7060  ................
	defb 01ah,00dh,000h,00ch,01ah,00dh,000h,00ah,00ch,00dh,000h,00ah,012h,00dh,000h,00ch	; 7070  ................
	defb 00ch,00dh,000h,00ch,00eh,00dh,000h,00ch,010h,00dh,000h,00ch,012h,00dh,000h,00eh	; 7080  ................
	defb 00ch,00dh,000h,00eh,012h,00dh,000h,010h,00ch,00dh,000h,010h,012h,0ffh,0ffh,000h	; 7090  ................
	defb 000h,016h,020h,0cfh,060h,000h,000h,002h,020h,01eh,061h,000h,000h,006h,002h,01eh	; 70a0  .. .`... .a.....
	defb 061h,000h,01eh,006h,002h,01eh,061h,008h,000h,00eh,002h,01eh,061h,008h,01eh,00eh	; 70b0  a.....a.....a...
	defb 002h,01eh,061h,014h,000h,002h,020h,0c8h,060h,004h,004h,002h,006h,0e3h,060h,088h	; 70c0  ..a... .`.....`.
	defb 002h,006h,061h,008h,004h,002h,006h,0ffh,060h,00ah,008h,004h,002h,0ffh,060h,00eh	; 70d0  ..a.....`.....`.
	defb 004h,002h,004h,0ffh,060h,086h,00ch,0eah,060h,00ah,00ah,002h,004h,0ffh,060h,00eh	; 70e0  ....`...`.....`.
	defb 004h,002h,004h,0ffh,060h,002h,010h,004h,002h,0e3h,060h,006h,010h,008h,002h,0ffh	; 70f0  ....`.....`.....
	defb 060h,00eh,00ch,002h,004h,0ffh,060h,08ah,012h,006h,061h,00ah,014h,002h,006h	; 7100  `.....`...a....

; ======================================================================
; CODIGO 0x710f..0x7277  (360 bytes)
; ======================================================================


L_710F:
	rst 38h			;710f
	ld h,b			;7110
	adc a,h			;7111
	jr $+1		;7112
	ld h,b			;7114
	ld c,014h		;7115
	ld (bc),a			;7117
	ex af,af'			;7118
	rst 38h			;7119
	ld h,b			;711a
	ex af,af'			;711b
	ld a,(de)			;711c
	ld (bc),a			;711d
	inc b			;711e
	rst 38h			;711f
	ld h,b			;7120
	ld (bc),a			;7121
	ld (bc),a			;7122
	ld bc,0d60eh		;7123
	ld h,b			;7126
	ld (bc),a			;7127
	ld (bc),a			;7128
	dec b			;7129
	ld bc,0744eh		;712a
	ld b,000h		;712d
	ld bc,0d602h		;712f
	ld h,b			;7132
	ld (bc),a			;7133
	ld (de),a			;7134
	ex af,af'			;7135
	ld bc,0744eh		;7136
	ld (bc),a			;7139
	ld (de),a			;713a
	ld bc,0d60ch		;713b
	ld h,b			;713e
	ld a,(bc)			;713f
	ld (bc),a			;7140
	ld bc,0d606h		;7141
	ld h,b			;7144
	ld a,(bc)			;7145
	ld (bc),a			;7146
	ld a,(bc)			;7147
	ld bc,0744eh		;7148
	add a,(hl)			;714b
	inc b			;714c
	ld (de),a			;714d
	ld h,c			;714e
	ld b,006h		;714f
	ld bc,0d605h		;7151
	ld h,b			;7154
	add a,h			;7155
	ld a,(bc)			;7156
	dec c			;7157
	ld h,c			;7158
	adc a,b			;7159
	ld a,(bc)			;715a
	dec c			;715b
	ld h,c			;715c
	add a,(hl)			;715d
	inc c			;715e
	add hl,hl			;715f
	ld h,c			;7160
	adc a,d			;7161
	ld c,00dh		;7162
	ld h,c			;7164
	inc c			;7165
	ld a,(bc)			;7166
	ld bc,0d605h		;7167
	ld h,b			;716a
	inc c			;716b
	ld a,(bc)			;716c
	inc bc			;716d
	ld bc,0744eh		;716e
	ld c,008h		;7171
	ld bc,0d602h		;7173
	ld h,b			;7176
	ld c,008h		;7177
	inc bc			;7179
	ld bc,0744eh		;717a
	sub b			;717d
	inc b			;717e
	ld (de),a			;717f
	ld h,c			;7180
	djnz L_7189		;7181
	ld bc,0d602h		;7183
	ld h,b			;7186
	sub b			;7187
	inc c			;7188
L_7189:
	ld (de),a			;7189
	ld h,c			;718a
	inc c			;718b
	ld (de),a			;718c
	ld bc,0d606h		;718d
	ld h,b			;7190
	inc c			;7191
	ld (de),a			;7192
	inc bc			;7193
	ld bc,0744eh		;7194
	ld c,010h		;7197
	ld bc,0d602h		;7199
	ld h,b			;719c
	ld c,010h		;719d
	inc bc			;719f
	ld bc,0744eh		;71a0
	djnz L_71B3		;71a3
	ld bc,0d602h		;71a5
	ld h,b			;71a8
	add a,(hl)			;71a9
	ld e,012h		;71aa
	ld h,c			;71ac
	ld a,(bc)			;71ad
	ld a,(de)			;71ae
	ld bc,0d604h		;71af
	ld h,b			;71b2
L_71B3:
	ld a,(bc)			;71b3
	ld a,(de)			;71b4
	inc b			;71b5
	ld bc,0744eh		;71b6
	sub b			;71b9
	inc d			;71ba
	ld (de),a			;71bb
	ld h,c			;71bc
	adc a,(hl)			;71bd
	inc e			;71be
	dec c			;71bf
	ld h,c			;71c0
	djnz L_71D9		;71c1
	ld bc,0d607h		;71c3
	ld h,b			;71c6
	adc a,b			;71c7
	inc e			;71c8
	ld b,061h		;71c9
	rst 38h			;71cb
	ld bc,01000h		;71cc
	ld a,(de)			;71cf
	ld (bc),a			;71d0
	ex af,af'			;71d1
	inc b			;71d2
	ld b,00dh		;71d3
	nop			;71d5
	ld a,(bc)			;71d6
	inc b			;71d7
	dec c			;71d8
L_71D9:
	nop			;71d9
	ld a,(bc)			;71da
	ld b,00dh		;71db
	nop			;71dd
	ld a,(bc)			;71de
	inc c			;71df
	dec c			;71e0
	nop			;71e1
	ld a,(bc)			;71e2
	ld c,00dh		;71e3
	nop			;71e5
	ld a,(bc)			;71e6
	inc d			;71e7
	dec c			;71e8
	nop			;71e9
	ld a,(bc)			;71ea
	ld d,00dh		;71eb
	nop			;71ed
	ld a,(bc)			;71ee
	ld a,(de)			;71ef
	dec c			;71f0
	nop			;71f1
	inc c			;71f2
	ld a,(de)			;71f3
	dec c			;71f4
	nop			;71f5
	djnz L_71FE		;71f6
	djnz L_71FA		;71f8
L_71FA:
	ld c,012h		;71fa
	dec c			;71fc
	nop			;71fd
L_71FE:
	ld c,014h		;71fe
	dec c			;7200
	nop			;7201
	ld c,016h		;7202
	dec c			;7204
	nop			;7205
	ld c,018h		;7206
	rst 38h			;7208
	rst 38h			;7209
	nop			;720a
	nop			;720b
	ld d,020h		;720c
	rst 8			;720e
	ld h,b			;720f
	nop			;7210
	nop			;7211
	ld (bc),a			;7212
	jr nz,$+32		;7213
	ld h,c			;7215
	add a,d			;7216
	nop			;7217
	ld e,061h		;7218
	add a,d			;721a
	ld e,01eh		;721b
	ld h,c			;721d
	ld b,000h		;721e
	ld b,002h		;7220
	ld e,061h		;7222
	ld b,01eh		;7224
	ld b,002h		;7226
	ld e,061h		;7228
	ld c,000h		;722a
	ld b,002h		;722c
	ld e,061h		;722e
	ld c,01eh		;7230
	ld b,002h		;7232
	ld e,061h		;7234
	inc d			;7236
	nop			;7237
	ld (bc),a			;7238
	jr nz,$-54		;7239
	ld h,b			;723b
	add a,(hl)			;723c
	ld (bc),a			;723d
	ex (sp),hl			;723e
	ld h,b			;723f
	ld b,004h		;7240
	inc c			;7242
	ld (bc),a			;7243
	rst 38h			;7244
	ld h,b			;7245
	sub b			;7246
	ld (bc),a			;7247
	rst 38h			;7248
	ld h,b			;7249
	adc a,d			;724a
	ld b,0ffh		;724b
	ld h,b			;724d
	adc a,h			;724e
	ex af,af'			;724f
	rst 38h			;7250
	ld h,b			;7251
	ld b,00ch		;7252
	ld (bc),a			;7254
	ld b,0ffh		;7255
	ld h,b			;7257
	inc c			;7258
	inc c			;7259
	ld (bc),a			;725a
	ld b,0ffh		;725b
	ld h,b			;725d
	djnz L_726E		;725e
	ld (bc),a			;7260
	inc b			;7261
	rst 38h			;7262
	ld h,b			;7263
	ex af,af'			;7264
	ld c,008h		;7265
	ld (bc),a			;7267
	rst 38h			;7268
	ld h,b			;7269
	adc a,h			;726a
	inc d			;726b
	rst 38h			;726c
	ld h,b			;726d
L_726E:
	ld b,014h		;726e
	ld (bc),a			;7270
	ld b,0ffh		;7271
	ld h,b			;7273
	ex af,af'			;7274
	jr $+12		;7275

; ----------------------------------------------------------------------
; DATOS mapas_bonificacion (tramo): Los mapas de las fases de bonificacion
;   (1-10) y de la fase 0x32: punteros a los guiones de piezas (0x6000),
;   tramos de cada fase (0x6080) y los guiones (b02:93F8)
;   0x7277..0x7281  (10 bytes)  de 0x6000..0x7600 (5632 bytes)
DATA_mapas_bonificacion_7277:
	defb 002h,0ffh,060h,086h,01ah,0f8h,060h,086h,01ch,0ffh	; 7277  ..`...`...

; ======================================================================
; CODIGO 0x7281..0x7347  (198 bytes)
; ======================================================================


L_7281:
	ld h,b			;7281
	djnz L_729E		;7282
	ld (bc),a			;7284
	inc b			;7285
	ret m			;7286
	ld h,b			;7287
	adc a,h			;7288
	ld e,0f8h		;7289
	ld h,b			;728b
	ld (bc),a			;728c
	ld (bc),a			;728d
	ld bc,0d612h		;728e
	ld h,b			;7291
	ld (bc),a			;7292
	ld (bc),a			;7293
	inc bc			;7294
	ld bc,0744eh		;7295
	inc b			;7298
	nop			;7299
	ld bc,0d603h		;729a
	ld h,b			;729d
L_729E:
	ld (bc),a			;729e
	ld d,004h		;729f
	ld bc,0744eh		;72a1
	ld (bc),a			;72a4
	ld d,001h		;72a5
	ex af,af'			;72a7
	sub 060h		;72a8
	ld (bc),a			;72aa
	inc d			;72ab
	inc b			;72ac
	ld (bc),a			;72ad
	rst 38h			;72ae
	ld h,b			;72af
	ex af,af'			;72b0
	ld a,(de)			;72b1
	ex af,af'			;72b2
	ld bc,0744eh		;72b3
	ex af,af'			;72b6
	ld a,(de)			;72b7
	ld bc,0d604h		;72b8
	ld h,b			;72bb
	ex af,af'			;72bc
	ld (bc),a			;72bd
	ld bc,0d602h		;72be
	ld h,b			;72c1
	ex af,af'			;72c2
	ld (bc),a			;72c3
	dec b			;72c4
	ld bc,0744eh		;72c5
	inc c			;72c8
	nop			;72c9
	ld bc,0d602h		;72ca
	ld h,b			;72cd
	add a,(hl)			;72ce
	ld b,00dh		;72cf
	ld h,c			;72d1
	ex af,af'			;72d2
	ld b,002h		;72d3
	ld bc,0744eh		;72d5
	inc c			;72d8
	ld b,001h		;72d9
	ld (bc),a			;72db
	sub 060h		;72dc
	inc c			;72de
	ld b,007h		;72df
	ld bc,0744eh		;72e1
	ld (de),a			;72e4
	ld (bc),a			;72e5
	ld (bc),a			;72e6
	ld bc,0744eh		;72e7
	ld (de),a			;72ea
	ld (bc),a			;72eb
	ld bc,0d604h		;72ec
	ld h,b			;72ef
	adc a,(hl)			;72f0
	ld (bc),a			;72f1
	dec c			;72f2
	ld h,c			;72f3
	adc a,d			;72f4
	ex af,af'			;72f5
	dec c			;72f6
	ld h,c			;72f7
	adc a,h			;72f8
	ex af,af'			;72f9
	add hl,hl			;72fa
	ld h,c			;72fb
	adc a,b			;72fc
	inc c			;72fd
	ld (de),a			;72fe
	ld h,c			;72ff
	adc a,(hl)			;7300
	inc c			;7301
	ld (de),a			;7302
	ld h,c			;7303
	add a,(hl)			;7304
	ld (de),a			;7305
	dec c			;7306
	ld h,c			;7307
	ex af,af'			;7308
	djnz L_730C		;7309
	inc bc			;730b
L_730C:
	sub 060h		;730c
	ex af,af'			;730e
	djnz L_7315		;730f
	ld bc,0744eh		;7311
	adc a,h			;7314
L_7315:
	ld (de),a			;7315
	dec c			;7316
	ld h,c			;7317
	ld c,010h		;7318
	ld bc,0d603h		;731a
	ld h,b			;731d
	ld c,010h		;731e
	ld (bc),a			;7320
	ld bc,0744eh		;7321
	sub b			;7324
	ld (de),a			;7325
	dec c			;7326
	ld h,c			;7327
	sub d			;7328
	ld c,012h		;7329
	ld h,c			;732b
	ld (de),a			;732c
	djnz L_7330		;732d
	inc bc			;732f
L_7330:
	sub 060h		;7330
	adc a,b			;7332
	inc d			;7333
	ld (de),a			;7334
	ld h,c			;7335
	ex af,af'			;7336
	ld d,001h		;7337
	ld (bc),a			;7339
	sub 060h		;733a
	adc a,h			;733c
	inc d			;733d
	add hl,hl			;733e
	ld h,c			;733f
	add a,h			;7340
	ld e,012h		;7341
	ld h,c			;7343
	sub d			;7344
	jr $+20		;7345

; ----------------------------------------------------------------------
; DATOS mapas_bonificacion (tramo): Los mapas de las fases de bonificacion
;   (1-10) y de la fase 0x32: punteros a los guiones de piezas (0x6000),
;   tramos de cada fase (0x6080) y los guiones (b02:93F8)
;   0x7347..0x7359  (18 bytes)  de 0x6000..0x7600 (5632 bytes)
DATA_mapas_bonificacion_7347:
	defb 061h,012h,01ah,001h,004h,0d6h,060h,08ch,00ch,006h,061h,08ch,010h,006h,061h,086h	; 7347  a.....`...a...a.
	defb 010h,006h	; 7357

; ======================================================================
; CODIGO 0x7359..0x73c4  (107 bytes)
; ======================================================================


L_7359:
	ld h,c			;7359
	rst 38h			;735a
	ld bc,00800h		;735b
	ld (bc),a			;735e
	ld (bc),a			;735f
	ex af,af'			;7360
	inc b			;7361
	ld b,00dh		;7362
	nop			;7364
	ex af,af'			;7365
	djnz L_7375		;7366
	nop			;7368
	ex af,af'			;7369
	ld a,(de)			;736a
	dec c			;736b
	nop			;736c
	ex af,af'			;736d
	inc e			;736e
	dec c			;736f
	nop			;7370
	ld a,(bc)			;7371
	ld (bc),a			;7372
	dec c			;7373
	nop			;7374
L_7375:
	ld a,(bc)			;7375
	ld a,(de)			;7376
	dec c			;7377
	nop			;7378
	ld a,(bc)			;7379
	inc e			;737a
	dec c			;737b
	nop			;737c
	inc c			;737d
	ex af,af'			;737e
	dec c			;737f
	nop			;7380
	inc c			;7381
	djnz L_7391		;7382
	nop			;7384
	inc c			;7385
	inc d			;7386
	djnz L_7389		;7387
L_7389:
	inc c			;7389
	ld a,(de)			;738a
	dec c			;738b
	nop			;738c
	inc c			;738d
	inc e			;738e
	dec c			;738f
	nop			;7390
L_7391:
	ld (de),a			;7391
	inc b			;7392
	dec c			;7393
	nop			;7394
	ld (de),a			;7395
	djnz L_73A5		;7396
	nop			;7398
	ld (de),a			;7399
	ld a,(de)			;739a
	rst 38h			;739b
	rst 38h			;739c
	nop			;739d
	nop			;739e
	ld d,020h		;739f
	rst 8			;73a1
	ld h,b			;73a2
	nop			;73a3
	nop			;73a4
L_73A5:
	ld d,002h		;73a5
	ex (sp),hl			;73a7
	ld h,b			;73a8
	nop			;73a9
	ld e,016h		;73aa
	ld (bc),a			;73ac
	ex (sp),hl			;73ad
	ld h,b			;73ae
	nop			;73af
	ld b,016h		;73b0
	ld (bc),a			;73b2
	rst 38h			;73b3
	ld h,b			;73b4
	nop			;73b5
	inc c			;73b6
	ld d,002h		;73b7
	rst 38h			;73b9
	ld h,b			;73ba
	nop			;73bb
	ld (de),a			;73bc
	ld d,002h		;73bd
	rst 38h			;73bf
	ld h,b			;73c0
	nop			;73c1
	jr $+24		;73c2

; ----------------------------------------------------------------------
; DATOS mapas_bonificacion (tramo): Los mapas de las fases de bonificacion
;   (1-10) y de la fase 0x32: punteros a los guiones de piezas (0x6000),
;   tramos de cada fase (0x6080) y los guiones (b02:93F8)
;   0x73c4..0x73d1  (13 bytes)  de 0x6000..0x7600 (5632 bytes)
DATA_mapas_bonificacion_73C4:
	defb 002h,0ffh,060h,000h,002h,016h,001h,04eh,074h,000h,008h,016h,001h	; 73c4  ..`....Nt....

; ======================================================================
; CODIGO 0x73d1..0x7404  (51 bytes)
; ======================================================================


L_73D1:
	ld c,(hl)			;73d1
	ld (hl),h			;73d2
	nop			;73d3
	ld c,016h		;73d4
	ld bc,0744eh		;73d6
	nop			;73d9
L_73DA:
	inc d			;73da
	ld d,001h		;73db
	ld c,(hl)			;73dd
	ld (hl),h			;73de
	nop			;73df
	ld a,(de)			;73e0
	ld d,001h		;73e1
	ld c,(hl)			;73e3
	ld (hl),h			;73e4
	rst 38h			;73e5
	cp 09dh		;73e6
	ld (hl),e			;73e8
	inc d			;73e9
	nop			;73ea
	ld (bc),a			;73eb
	jr nz,L_73D1		;73ec
	ld h,b			;73ee
	ld (de),a			;73ef
	ld b,002h		;73f0
	ld d,0cfh		;73f2
	ld h,b			;73f4
	sub d			;73f5
	ld b,053h		;73f6
	ld (hl),h			;73f8
	sub d			;73f9
	inc c			;73fa
	ld d,e			;73fb
	ld (hl),h			;73fc
	sub d			;73fd
	ld (de),a			;73fe
	ld d,e			;73ff
	ld (hl),h			;7400
	sub d			;7401
	jr $+85		;7402

; ----------------------------------------------------------------------
; DATOS mapas_bonificacion (tramo): Los mapas de las fases de bonificacion
;   (1-10) y de la fase 0x32: punteros a los guiones de piezas (0x6000),
;   tramos de cada fase (0x6080) y los guiones (b02:93F8)
;   0x7404..0x7457  (83 bytes)  de 0x6000..0x7600 (5632 bytes)
DATA_mapas_bonificacion_7404:
	defb 074h,0ffh,0ffh,0ffh,0feh,09dh,073h,000h,000h,002h,020h,01eh,061h,002h,002h,001h	; 7404  t.....s... .a...
	defb 004h,0d6h,060h,002h,008h,001h,004h,0d6h,060h,002h,00eh,001h,004h,0d6h,060h,002h	; 7414  ..`.....`.....`.
	defb 014h,001h,004h,0d6h,060h,002h,01ah,001h,004h,0d6h,060h,0ffh,001h,000h,052h,016h	; 7424  ....`.....`...R.
	defb 002h,008h,004h,006h,004h,000h,054h,002h,005h,000h,054h,00ah,00eh,000h,054h,00eh	; 7434  ......T...T...T.
	defb 00dh,000h,054h,014h,008h,000h,054h,01ch,0ffh,0ffh,080h,002h,001h,018h,01ch,080h	; 7444  ..T...T.........
	defb 001h,003h,017h	; 7454

; ======================================================================
; CODIGO 0x7457..0x745a  (3 bytes)
; ======================================================================


L_7457:
	add hl,de			;7457
L_7458:
	jr L_7458		;7458

; ----------------------------------------------------------------------
; DATOS mapas_bonificacion (tramo): Los mapas de las fases de bonificacion
;   (1-10) y de la fase 0x32: punteros a los guiones de piezas (0x6000),
;   tramos de cada fase (0x6080) y los guiones (b02:93F8)
;   0x745a..0x7600  (422 bytes)  de 0x6000..0x7600 (5632 bytes)
DATA_mapas_bonificacion_745A:
	defb 09dh,073h,0ffh,0ffh,0ffh,000h,000h,016h,020h,0cfh,060h,000h,000h,002h,020h,0e3h	; 745a  .s...... .`... .
	defb 060h,002h,000h,014h,002h,0e3h,060h,002h,01eh,014h,002h,0e3h,060h,014h,002h,002h	; 746a  `.....`.....`...
	defb 006h,0c8h,060h,014h,008h,002h,006h,0e3h,060h,014h,00eh,002h,004h,0c8h,060h,014h	; 747a  ..`.....`.....`.
	defb 012h,002h,006h,0e3h,060h,014h,018h,002h,006h,0c8h,060h,084h,002h,0ffh,060h,004h	; 748a  ....`.....`...`.
	defb 008h,002h,00ch,0ffh,060h,084h,014h,006h,061h,084h,016h,0ffh,060h,084h,01ch,0ffh	; 749a  ....`...a...`...
	defb 060h,088h,00ah,0ffh,060h,088h,00ch,006h,061h,008h,00eh,002h,008h,0ffh,060h,00ch	; 74aa  `...`...a.....`.
	defb 00ch,002h,004h,0ffh,060h,08ch,010h,006h,061h,08ch,012h,0ffh,060h,08eh,002h,0eah	; 74ba  ....`...a...`...
	defb 060h,08eh,01ch,0f1h,060h,010h,00eh,002h,004h,0e3h,060h,082h,002h,04eh,074h,002h	; 74ca  `...`.....`..Nt.
	defb 002h,001h,01ch,0d6h,060h,084h,002h,029h,061h,084h,018h,00dh,061h,086h,008h,012h	; 74da  ....`..)a...a...
	defb 061h,006h,002h,008h,001h,04eh,074h,006h,00ah,001h,00fh,0d6h,060h,086h,01ch,012h	; 74ea  a....Nt.....`...
	defb 061h,088h,016h,00dh,061h,08ah,00ah,012h,061h,00ah,00ch,001h,00bh,0d6h,060h,08ch	; 74fa  a...a...a.....`.
	defb 014h,00dh,061h,08eh,00ch,012h,061h,08eh,002h,029h,061h,00eh,00eh,001h,007h,0d6h	; 750a  ..a...a..)a.....
	defb 060h,010h,002h,004h,001h,04eh,074h,090h,012h,00dh,061h,090h,01ch,012h,061h,092h	; 751a  `....Nt...a...a.
	defb 00eh,012h,061h,012h,010h,001h,003h,0d6h,060h,0ffh,001h,000h,014h,01ch,002h,001h	; 752a  ..a.....`.......
	defb 004h,00eh,00dh,000h,014h,002h,00dh,000h,014h,00ah,00dh,000h,014h,00eh,00dh,000h	; 753a  ................
	defb 014h,010h,00dh,000h,014h,014h,00dh,000h,010h,00ch,00dh,000h,010h,00eh,00dh,000h	; 754a  ................
	defb 010h,010h,00dh,000h,010h,012h,00dh,000h,00ch,00eh,00dh,000h,00ch,010h,008h,000h	; 755a  ................
	defb 008h,00eh,003h,000h,008h,010h,00fh,0d6h,060h,086h,01ch,012h,061h,088h,016h,00dh	; 756a  ........`...a...
	defb 061h,08ah,00ah,012h,061h,00ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 757a  a...a...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 758a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 759a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 75aa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 75ba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 75ca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 75da  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 75ea  ................
	defb 000h,000h,000h,000h,000h,000h	; 75fa

; ======================================================================
; CODIGO 0x7600..0x77c5  (453 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== La presentacion de Bit2 =====
; ----------------------------------------------------------------------
presentacion:		; El logotipo de Bit2 en SCREEN 2 con cuatro sprites que vuelan 128 pasos; un boton (A del jugador 1) la salta
	call 05f8fh		;7600   ; boton_a: A = 0xE600
	jp nz,presentacion_fin		;7603   ; presentacion_fin: H.TIMI = `ret` otra vez
	xor a			;7606   ; fondo y borde 0, tinta 0xFF
	ld (0f3eah),a		;7607   ; 0xF3EA BAKCLR
	ld (0f3ebh),a		;760a   ; 0xF3EB BDRCLR
	ld (0f3dbh),a		;760d
	dec a			;7610
	ld (0f3e9h),a		;7611   ; 0xF3E9 FORCLR
	call 00062h		;7614   ; BIOS CHGCLR - Changes the screen colors
	ld a,002h		;7617   ; SCREEN 2 (CHGMOD con A = 2)
	ld (0fcafh),a		;7619
	call 0005fh		;761c   ; BIOS CHGMOD - Switches to given screen mode
	ld a,00fh		;761f   ; paleta 0x0F
	call 04de3h		;7621   ; pon_paleta: Paleta A de la tabla de b0
	ld hl,00000h		;7624   ; VRAM 0x0000-0x7FFF a 0
	ld bc,08000h		;7627
	xor a			;762a
	call 00056h		;762b   ; BIOS FILVRM - Fills VRAM with value
	ld a,(0f3e0h)		;762e   ; R#1 bit 1: sprites de 16 x 16
	or 002h		;7631
	ld (0f3e0h),a		;7633   ; 0xF3E0 RG1SAV
	ld b,a			;7636
	ld c,001h		;7637
	call 00047h		;7639   ; BIOS WRTVDP - Writes data in the VDP-register
	ld hl,07ce0h		;763c   ; los patrones del logotipo (b01:7CE0, 0x190 bytes) en los tres tercios
	ld de,00670h		;763f
	ld bc,00190h		;7642
	call 0005ch		;7645   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,07ce0h		;7648
	ld de,00e70h		;764b
	ld bc,00190h		;764e
	call 0005ch		;7651   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,07ce0h		;7654
	ld de,01670h		;7657
	ld bc,00190h		;765a
	call 0005ch		;765d   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,07e70h		;7660   ; y sus colores (b01:7E70) en los tres tercios
	ld de,02670h		;7663
	ld bc,00190h		;7666
	call 0005ch		;7669   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,07e70h		;766c
	ld de,02e70h		;766f
	ld bc,00190h		;7672
	call 0005ch		;7675   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,07e70h		;7678
	ld de,03670h		;767b
	ld bc,00190h		;767e
	call 0005ch		;7681   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,07849h		;7684   ; los patrones de los sprites (b01:7849, 128 bytes) a VRAM 0x3800
	ld de,03800h		;7687
	ld bc,00080h		;768a
	call 0005ch		;768d   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld ix,0e700h		;7690   ; los cuatro sprites de 0xE700: Y 0xE0, X 0, dibujos 0, 4, 8, 0x0C, colores 0x0A, 0x0B, 0x0F, 4
	ld a,0e0h		;7694
	ld (ix+000h),a		;7696
	ld (ix+010h),a		;7699
	ld (ix+020h),a		;769c
	ld (ix+030h),a		;769f
	ld a,000h		;76a2
	ld (ix+001h),a		;76a4
	ld (ix+011h),a		;76a7
	ld (ix+021h),a		;76aa
	ld (ix+031h),a		;76ad
	ld (ix+002h),000h		;76b0
	ld (ix+012h),004h		;76b4
	ld (ix+022h),008h		;76b8
	ld (ix+032h),00ch		;76bc
	ld (ix+003h),00ah		;76c0
	ld (ix+013h),00bh		;76c4
	ld (ix+023h),00fh		;76c8
	ld (ix+033h),004h		;76cc
	call sprites_presentacion		;76d0   ; sprites_presentacion: Los cuatro sprites de 0xE700 a la tabla de 0xE680
	ld hl,077c5h		;76d3   ; el logotipo en la tabla de nombres: 11 filas de 12 (b01:77C5) desde la casilla 0x18EA
	ld de,018eah		;76d6
	ld bc,0000ch		;76d9
	call 0005ch		;76dc   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld b,00ah		;76df
L_76E1:
	push bc			;76e1
	ld bc,00020h		;76e2
	add hl,bc			;76e5
	ex de,hl			;76e6
	ld bc,0000ch		;76e7
	call 0005ch		;76ea   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop bc			;76ed
	djnz L_76E1		;76ee
	di			;76f0   ; H.TIMI = jp 560A: los mandos en cada cuadro mientras dura
	xor a			;76f1
	ld (0e017h),a		;76f2   ; 0xE017 la interrupcion mueve la partida
	ld hl,0560ah		;76f5
	ld (0fda0h),hl		;76f8
	ld a,0c3h		;76fb
	ld (0fd9fh),a		;76fd   ; 0xFD9F H.TIMI
	ei			;7700
	call 00044h		;7701   ; BIOS ENASCR - Displays the screen
	call 05f8fh		;7704   ; boton_a: A = 0xE600
	jp nz,presentacion_fin		;7707   ; presentacion_fin: H.TIMI = `ret` otra vez
	call 05f8fh		;770a   ; boton_a: A = 0xE600
	jp nz,presentacion_fin		;770d   ; presentacion_fin: H.TIMI = `ret` otra vez
	ld a,(0002dh)		;7710   ; MSX2 (0x002D): R#8 sin el bit 1 (sprites encendidos)
	and a			;7713
	jr z,presentacion_vuela		;7714
	ld a,(0ffe7h)		;7716   ; 0xFFE7 RG8SAV
	and 0fdh		;7719
	ld (0ffe7h),a		;771b   ; 0xFFE7 RG8SAV
	ld b,a			;771e
	ld c,008h		;771f
	call 00047h		;7721   ; BIOS WRTVDP - Writes data in the VDP-register
presentacion_vuela:		; Cada 3 cuadros, los cuatro sprites se mueven lo que diga el camino (b01:78E9, 128 pasos de Y, X)
	call sprites_presentacion		;7724   ; sprites_presentacion: Los cuatro sprites de 0xE700 a la tabla de 0xE680
	call sprites_a_1b00		;7727   ; sprites_a_1b00: Los atributos a la VRAM 0x1B00
L_772A:
	call 05f8fh		;772a   ; boton_a: A = 0xE600
	jp nz,presentacion_fin		;772d   ; presentacion_fin: H.TIMI = `ret` otra vez
	ld a,(0e640h)		;7730   ; 0xE640 contador de cuadros 0
	cp 003h		;7733
	jr c,L_772A		;7735
	xor a			;7737
	ld (0e640h),a		;7738   ; 0xE640 contador de cuadros 0
	ld hl,078e9h		;773b
	ld a,(ix+006h)		;773e
	add a,a			;7741
	jr nc,L_7745		;7742
	inc h			;7744
L_7745:
	add a,l			;7745   ; HL + A
	jr nc,L_7749		;7746
	inc h			;7748   ; acarreo
L_7749:
	ld l,a			;7749
	ld a,(hl)			;774a
	add a,(ix+000h)		;774b
	ld (ix+000h),a		;774e
	ld (ix+010h),a		;7751
	ld (ix+020h),a		;7754
	ld (ix+030h),a		;7757
	inc hl			;775a
	ld a,(hl)			;775b
	add a,(ix+001h)		;775c
	ld (ix+001h),a		;775f
	ld (ix+011h),a		;7762
	ld (ix+021h),a		;7765
	ld (ix+031h),a		;7768
	call sprites_presentacion		;776b   ; sprites_presentacion: Los cuatro sprites de 0xE700 a la tabla de 0xE680
	call sprites_a_1b00		;776e   ; sprites_a_1b00: Los atributos a la VRAM 0x1B00
	inc (ix+006h)		;7771
	ld a,(ix+006h)		;7774
	cp 080h		;7777
	jr c,L_772A		;7779
	ld (ix+002h),000h		;777b   ; al acabar, los dibujos del final y 128 cuadros de espera
	ld (ix+012h),004h		;777f
	ld (ix+022h),008h		;7783
	xor a			;7787
	ld (0e640h),a		;7788   ; 0xE640 contador de cuadros 0
presentacion_espera:		; Espera 128 cuadros o el boton
	call 05f8fh		;778b   ; boton_a: A = 0xE600
	jp nz,presentacion_fin		;778e   ; presentacion_fin: H.TIMI = `ret` otra vez
	ld a,(0e640h)		;7791   ; 0xE640 contador de cuadros 0
	cp 080h		;7794
	jr c,presentacion_espera		;7796
	jp presentacion_fin		;7798   ; presentacion_fin: H.TIMI = `ret` otra vez
presentacion_fin:		; H.TIMI = `ret` otra vez
	di			;779b
	ld a,0c9h		;779c
	ld (0fd9fh),a		;779e   ; 0xFD9F H.TIMI
	ret			;77a1
sprites_presentacion:		; Los cuatro sprites de 0xE700 a la tabla de 0xE680 (4 bytes cada uno)
	ld hl,0e700h		;77a2   ; 0xE700 objetos-sprite (32 x 16 bytes)
	ld de,0e680h		;77a5   ; 0xE680 atributos de los sprites
	ld b,004h		;77a8
L_77AA:
	push bc			;77aa
	ld bc,00004h		;77ab
	ldir		;77ae
	ld bc,0000ch		;77b0
	add hl,bc			;77b3
	pop bc			;77b4
	djnz L_77AA		;77b5
	ret			;77b7
sprites_a_1b00:		; Los atributos a la VRAM 0x1B00 (la de SCREEN 2)
	ld hl,0e680h		;77b8   ; 0xE680 atributos de los sprites
	ld de,01b00h		;77bb
	ld bc,00010h		;77be
	call 0005ch		;77c1   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ret			;77c4

; ----------------------------------------------------------------------
; DATOS logotipo_nombres: El logotipo: 11 filas de 12 nombres de patron
;   0x77c5..0x7849  (132 bytes)
DATA_logotipo_nombres:
	defb 0deh,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0dfh	; 77c5  ............
	defb 0dbh,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d3h	; 77d1  ............
	defb 0dbh,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d3h	; 77dd  ............
	defb 0dbh,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d3h	; 77e9  ............
	defb 0ceh,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0cfh	; 77f5  ............
	defb 0ffh,0e0h,0e1h,0e2h,0e3h,0d2h,0d2h,0d2h,0d2h,0d2h,0d2h,0ddh	; 7801  ............
	defb 0ffh,0e4h,0e5h,0e6h,0e7h,0d2h,0d2h,0d2h,0d2h,0d2h,0d2h,0ddh	; 780d  ............
	defb 0ffh,0e4h,0e9h,0eah,0ebh,0f4h,0f5h,0f6h,0f7h,0d4h,0d5h,0d6h	; 7819  ............
	defb 0ffh,0e4h,0eeh,0eeh,0efh,0f8h,0f9h,0fah,0fbh,0d8h,0d9h,0dah	; 7825  ............
	defb 0ffh,0f0h,0f1h,0f2h,0f3h,0fch,0fdh,0feh,0fbh,0dch,0d2h,0ddh	; 7831  ............
	defb 0e8h,0edh,0edh,0edh,0edh,0edh,0edh,0edh,0edh,0edh,0edh,0ech	; 783d  ............

; ----------------------------------------------------------------------
; DATOS presentacion_sprites: Los dibujos de los sprites de la presentacion (4
;   x 32 bytes)
;   0x7849..0x78c9  (128 bytes)
DATA_presentacion_sprites:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,040h,040h,030h,03fh,01fh,007h,000h,000h	; 7849  ........@@0?....
	defb 000h,0c0h,030h,038h,018h,01ch,01ch,03ch,03ch,07ch,038h,0f8h,0f0h,0c0h,000h,000h	; 7859  ..08...<<|8.....
	defb 000h,007h,003h,001h,000h,041h,063h,07fh,03eh,03dh,008h,000h,000h,000h,000h,000h	; 7869  .....Ac.>=......
	defb 000h,000h,0c0h,0c0h,060h,0a0h,0a0h,040h,0c0h,080h,000h,000h,000h,000h,000h,000h	; 7879  ....`..@........
	defb 000h,000h,01ch,03eh,03ch,03ah,01ch,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7889  ...><:..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7899  ................
	defb 000h,000h,000h,000h,003h,004h,000h,000h,001h,002h,007h,000h,000h,000h,000h,000h	; 78a9  ................
	defb 000h,000h,000h,000h,080h,040h,040h,080h,000h,000h,0c0h,000h,000h,000h,000h,000h	; 78b9  .....@@.........

; ----------------------------------------------------------------------
; DATOS camino_presentacion: El camino de los sprites: pasos (Y, X con signo)
;   desde b01:78E9 + 2 * (+6); el +6 empieza en negativo, asi que se lee desde
;   0x78C9 (work/cob.json)
;   0x78c9..0x79e9  (288 bytes)
DATA_camino_presentacion:
	defb 000h,000h	; 78c9
	defb 000h,000h	; 78cb
	defb 013h,004h	; 78cd
	defb 024h,005h	; 78cf
	defb 014h,002h	; 78d1
	defb 025h,003h	; 78d3
	defb 000h,000h	; 78d5
	defb 037h,004h	; 78d7
	defb 000h,000h	; 78d9
	defb 000h,000h	; 78db
	defb 072h,004h	; 78dd
	defb 074h,005h	; 78df
	defb 000h,000h	; 78e1
	defb 000h,000h	; 78e3
	defb 000h,000h	; 78e5
	defb 077h,007h	; 78e7
	defb 0a0h,0ffh	; 78e9
	defb 000h,0fdh	; 78eb
	defb 000h,0fdh	; 78ed
	defb 000h,0fdh	; 78ef
	defb 000h,0fdh	; 78f1
	defb 000h,0fdh	; 78f3
	defb 000h,0fdh	; 78f5
	defb 000h,0fdh	; 78f7
	defb 000h,0fdh	; 78f9
	defb 000h,0fdh	; 78fb
	defb 000h,0fdh	; 78fd
	defb 000h,0fdh	; 78ff
	defb 000h,0fdh	; 7901
	defb 000h,0fdh	; 7903
	defb 000h,0fdh	; 7905
	defb 000h,0fdh	; 7907
	defb 000h,0fdh	; 7909
	defb 000h,0fdh	; 790b
	defb 000h,0fdh	; 790d
	defb 000h,0fdh	; 790f
	defb 000h,0fdh	; 7911
	defb 000h,0fdh	; 7913
	defb 000h,0fdh	; 7915
	defb 000h,0fdh	; 7917
	defb 000h,0fdh	; 7919
	defb 0fch,0feh	; 791b
	defb 0fch,0feh	; 791d
	defb 0fch,0feh	; 791f
	defb 0fch,0ffh	; 7921
	defb 0fdh,0ffh	; 7923
	defb 0fdh,0ffh	; 7925
	defb 0fdh,0ffh	; 7927
	defb 0feh,0ffh	; 7929
	defb 0feh,0ffh	; 792b
	defb 0ffh,0ffh	; 792d
	defb 0ffh,0ffh	; 792f
	defb 000h,0ffh	; 7931
	defb 000h,0ffh	; 7933
	defb 000h,0ffh	; 7935
	defb 001h,0ffh	; 7937
	defb 001h,0ffh	; 7939
	defb 001h,0ffh	; 793b
	defb 001h,0ffh	; 793d
	defb 002h,0ffh	; 793f
	defb 002h,0ffh	; 7941
	defb 000h,000h	; 7943
	defb 000h,000h	; 7945
	defb 000h,000h	; 7947
	defb 000h,000h	; 7949
	defb 000h,000h	; 794b
	defb 000h,000h	; 794d
	defb 000h,000h	; 794f
	defb 000h,000h	; 7951
	defb 000h,000h	; 7953
	defb 000h,000h	; 7955
	defb 000h,000h	; 7957
	defb 000h,000h	; 7959
	defb 000h,000h	; 795b
	defb 000h,000h	; 795d
	defb 000h,000h	; 795f
	defb 000h,000h	; 7961
	defb 000h,000h	; 7963
	defb 000h,000h	; 7965
	defb 000h,000h	; 7967
	defb 000h,000h	; 7969
	defb 000h,000h	; 796b
	defb 000h,000h	; 796d
	defb 000h,000h	; 796f
	defb 000h,000h	; 7971
	defb 000h,000h	; 7973
	defb 000h,000h	; 7975
	defb 000h,000h	; 7977
	defb 000h,000h	; 7979
	defb 000h,000h	; 797b
	defb 000h,000h	; 797d
	defb 000h,000h	; 797f
	defb 001h,000h	; 7981
	defb 0ffh,000h	; 7983
	defb 0ffh,001h	; 7985
	defb 001h,0ffh	; 7987
	defb 001h,001h	; 7989
	defb 0ffh,0ffh	; 798b
	defb 000h,0ffh	; 798d
	defb 000h,001h	; 798f
	defb 0ffh,0ffh	; 7991
	defb 001h,001h	; 7993
	defb 000h,001h	; 7995
	defb 000h,0ffh	; 7997
	defb 0ffh,000h	; 7999
	defb 001h,000h	; 799b
	defb 000h,000h	; 799d
	defb 000h,000h	; 799f
	defb 000h,000h	; 79a1
	defb 000h,000h	; 79a3
	defb 000h,000h	; 79a5
	defb 000h,000h	; 79a7
	defb 0fdh,0feh	; 79a9
	defb 0feh,0feh	; 79ab
	defb 0ffh,0feh	; 79ad
	defb 000h,0feh	; 79af
	defb 000h,0feh	; 79b1
	defb 000h,0feh	; 79b3
	defb 001h,0feh	; 79b5
	defb 002h,0feh	; 79b7
	defb 002h,0feh	; 79b9
	defb 003h,0feh	; 79bb
	defb 0fdh,0feh	; 79bd
	defb 0feh,0feh	; 79bf
	defb 0ffh,0feh	; 79c1
	defb 000h,0feh	; 79c3
	defb 000h,0feh	; 79c5
	defb 000h,0feh	; 79c7
	defb 001h,0feh	; 79c9
	defb 002h,0feh	; 79cb
	defb 002h,0feh	; 79cd
	defb 003h,0feh	; 79cf
	defb 0fah,0ffh	; 79d1
	defb 0fah,0ffh	; 79d3
	defb 0fch,0ffh	; 79d5
	defb 0fch,0ffh	; 79d7
	defb 0fch,0ffh	; 79d9
	defb 0fdh,0ffh	; 79db
	defb 0fdh,0ffh	; 79dd
	defb 000h,0ffh	; 79df
	defb 002h,0ffh	; 79e1
	defb 003h,0ffh	; 79e3
	defb 003h,0ffh	; 79e5
	defb 004h,0ffh	; 79e7

; ----------------------------------------------------------------------
; DATOS sin_lectores_b01: Bytes que no lee la presentacion (carga desde
;   0x7CE0) ni se leen en la cobertura de work/cob.json
;   0x79e9..0x7ce0  (759 bytes)
DATA_sin_lectores_b01:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 79e9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,080h,080h,080h,080h,080h,080h,080h,080h,0ffh	; 79f9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a09  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a19  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,0f0h	; 7a29  ................
	defb 0e0h,0c0h,0c6h,0c6h,0fch,0f8h,0f0h,0ffh,080h,0c0h,0c0h,0c0h,0c0h,080h,0ffh,0ffh	; 7a39  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0e1h	; 7a49  ................
	defb 0c3h,0c0h,0c0h,0c0h,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,0c0h,0c0h,0ffh,0ffh,0ffh,080h	; 7a59  ................
	defb 080h,080h,080h,080h,080h,080h,080h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0ffh	; 7a69  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,080h,080h,080h,080h,080h,080h,080h,0feh	; 7a79  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a89  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0f0h,0f8h,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,0f8h,0ffh	; 7a99  ................
	defb 0ffh,0c0h,0e0h,0f0h,0f8h,0f8h,0fch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h	; 7aa9  ................
	defb 0e0h,0c0h,0c0h,0c0h,0c0h,0c0h,0e0h,0fch,0fch,0feh,0feh,0feh,0feh,0feh,0fch,0fch	; 7ab9  ................
	defb 0fch,0feh,0feh,0feh,0feh,0fch,0fch,080h,080h,080h,080h,080h,080h,080h,080h,0e0h	; 7ac9  ................
	defb 0f0h,0fch,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0f8h,0e0h,0ffh,0ffh,0ffh,0ffh,0ffh,0fch	; 7ad9  ................
	defb 0f8h,0f8h,0f0h,0f8h,0fch,0fch,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh	; 7ae9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh	; 7af9  ................
	defb 0feh,0ffh,0ffh,0ffh,0ffh,0feh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,0ffh	; 7b09  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0feh	; 7b19  ................
	defb 0fch,0fch,0f8h,0f0h,0e0h,080h,0ffh,0ffh,0ffh,0c0h,0c0h,0c0h,0c0h,0c1h,0c1h,0ffh	; 7b29  ................
	defb 0ffh,0f0h,0fch,0feh,0feh,0e0h,0f0h,0ffh,0ffh,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0ffh	; 7b39  ................
	defb 0ffh,0e0h,0e0h,0e0h,0e0h,0e0h,0feh,0c1h,0c1h,0c1h,0c0h,0c0h,0c0h,0c0h,0c1h,0f0h	; 7b49  ................
	defb 0f0h,0e1h,0feh,0fch,0fch,0feh,0e1h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0feh	; 7b59  ................
	defb 0feh,0feh,0feh,0feh,0feh,0feh,0feh,0c1h,0c1h,0c1h,0c1h,0c0h,0c0h,0c0h,0c0h,0f0h	; 7b69  ................
	defb 0f0h,0f0h,0e0h,0feh,0feh,0fch,0f0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,080h	; 7b79  ................
	defb 080h,080h,080h,080h,080h,080h,080h,032h,032h,032h,032h,054h,054h,054h,054h,020h	; 7b89  .......2222TTTT
	defb 020h,020h,020h,040h,040h,040h,040h,020h,020h,020h,020h,040h,040h,040h,040h,020h	; 7b99     @@@@    @@@@
	defb 020h,020h,020h,020h,020h,020h,020h,040h,040h,040h,040h,040h,040h,040h,040h,020h	; 7ba9         @@@@@@@@
	defb 020h,020h,020h,020h,020h,020h,020h,040h,040h,0f0h,0f0h,0f0h,0f0h,0f0h,0f4h,04fh	; 7bb9         @@......O
	defb 04fh,04fh,04fh,04fh,04fh,04fh,04fh,040h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,040h,030h	; 7bc9  OOOOOOO@......@0
	defb 020h,020h,020h,020h,020h,020h,020h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,04fh	; 7bd9         ........O
	defb 04fh,04fh,04fh,04fh,040h,040h,040h,040h,040h,0f4h,0f4h,0f4h,040h,040h,040h,032h	; 7be9  OOOO@@@@@...@@@2
	defb 032h,032h,032h,032h,032h,032h,032h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,040h	; 7bf9  2222222........@
	defb 040h,040h,040h,040h,040h,040h,040h,003h,032h,032h,032h,032h,032h,032h,032h,030h	; 7c09  @@@@@@@.22222220
	defb 020h,020h,020h,020h,020h,020h,020h,047h,070h,070h,070h,070h,070h,070h,070h,070h	; 7c19         Gpppppppp
	defb 070h,070h,070h,070h,070h,074h,074h,074h,070h,070h,070h,070h,070h,047h,047h,040h	; 7c29  ppppptttpppppGG@
	defb 040h,074h,074h,074h,074h,074h,074h,070h,070h,070h,070h,070h,070h,070h,070h,074h	; 7c39  @ttttttppppppppt
	defb 074h,074h,074h,074h,074h,074h,074h,047h,047h,047h,047h,047h,047h,047h,047h,074h	; 7c49  tttttttGGGGGGGGt
	defb 074h,074h,074h,074h,074h,074h,074h,054h,054h,054h,054h,054h,054h,054h,004h,074h	; 7c59  tttttttTTTTTTT.t
	defb 074h,074h,070h,070h,070h,070h,070h,047h,047h,047h,070h,070h,070h,070h,070h,074h	; 7c69  ttpppppGGGpppppt
	defb 074h,074h,074h,074h,074h,074h,074h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; 7c79  ttttttt@@@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,070h,070h,070h,070h,070h,070h,070h,070h,074h	; 7c89  @@@@@@@ppppppppt
	defb 074h,070h,070h,070h,070h,074h,074h,070h,070h,070h,070h,070h,070h,070h,047h,070h	; 7c99  tppppttpppppppGp
	defb 070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,074h,074h	; 7ca9  pppppppppppppptt
	defb 074h,074h,074h,074h,074h,074h,040h,040h,040h,04fh,04fh,04fh,04fh,04fh,04fh,040h	; 7cb9  tttttt@@@OOOOOO@
	defb 040h,0f4h,0f4h,0f4h,0f4h,04fh,04fh,040h,040h,04fh,04fh,04fh,04fh,04fh,04fh,040h	; 7cc9  @....OO@@OOOOOO@
	defb 040h,04fh,04fh,04fh,04fh,04fh,04fh	; 7cd9

; ----------------------------------------------------------------------
; DATOS logotipo_patrones: Los patrones del logotipo (50 de 8 bytes)
;   0x7ce0..0x7e70  (400 bytes)
DATA_logotipo_patrones:
	defb 080h,080h,080h,080h,080h,080h,080h,080h	; 7ce0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ce8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7cf0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7cf8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d00  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d08  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h	; 7d10  ........
	defb 0f0h,0e0h,0c0h,0c6h,0c6h,0fch,0f8h,0f0h	; 7d18  ........
	defb 0ffh,080h,0c0h,0c0h,0c0h,0c0h,080h,0ffh	; 7d20  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d28  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 7d30  ........
	defb 0e1h,0c3h,0c0h,0c0h,0c0h,0ffh,0ffh,0ffh	; 7d38  ........
	defb 0ffh,0ffh,0c0h,0c0h,0c0h,0ffh,0ffh,0ffh	; 7d40  ........
	defb 080h,080h,080h,080h,080h,080h,080h,080h	; 7d48  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 7d50  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d58  ........
	defb 080h,080h,080h,080h,080h,080h,080h,080h	; 7d60  ........
	defb 0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d68  ........
	defb 080h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d70  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0f0h	; 7d78  ........
	defb 0f8h,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,0f8h	; 7d80  ........
	defb 0ffh,0ffh,0c0h,0e0h,0f0h,0f8h,0f8h,0fch	; 7d88  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d90  ........
	defb 0e0h,0e0h,0c0h,0c0h,0c0h,0c0h,0c0h,0e0h	; 7d98  ........
	defb 0fch,0fch,0feh,0feh,0feh,0feh,0feh,0fch	; 7da0  ........
	defb 0fch,0fch,0feh,0feh,0feh,0feh,0fch,0fch	; 7da8  ........
	defb 080h,080h,080h,080h,080h,080h,080h,080h	; 7db0  ........
	defb 0e0h,0f0h,0fch,0ffh,0ffh,0ffh,0ffh,0ffh	; 7db8  ........
	defb 0fch,0f8h,0e0h,0ffh,0ffh,0ffh,0ffh,0ffh	; 7dc0  ........
	defb 0fch,0f8h,0f8h,0f0h,0f8h,0fch,0fch,0feh	; 7dc8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh	; 7dd0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7dd8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7de0  ........
	defb 0feh,0feh,0ffh,0ffh,0ffh,0ffh,0feh,0feh	; 7de8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h	; 7df0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7df8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch	; 7e00  ........
	defb 0feh,0fch,0fch,0f8h,0f0h,0e0h,080h,0ffh	; 7e08  ........
	defb 0ffh,0ffh,0c0h,0c0h,0c0h,0c0h,0c1h,0c1h	; 7e10  ........
	defb 0ffh,0ffh,0f0h,0fch,0feh,0feh,0e0h,0f0h	; 7e18  ........
	defb 0ffh,0ffh,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h	; 7e20  ........
	defb 0ffh,0ffh,0e0h,0e0h,0e0h,0e0h,0e0h,0feh	; 7e28  ........
	defb 0c1h,0c1h,0c1h,0c0h,0c0h,0c0h,0c0h,0c1h	; 7e30  ........
	defb 0f0h,0f0h,0e1h,0feh,0fch,0fch,0feh,0e1h	; 7e38  ........
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h	; 7e40  ........
	defb 0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh	; 7e48  ........
	defb 0c1h,0c1h,0c1h,0c1h,0c0h,0c0h,0c0h,0c0h	; 7e50  ........
	defb 0f0h,0f0h,0f0h,0e0h,0feh,0feh,0fch,0f0h	; 7e58  ........
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h	; 7e60  ........
	defb 080h,080h,080h,080h,080h,080h,080h,080h	; 7e68  ........

; ----------------------------------------------------------------------
; DATOS logotipo_colores: Sus colores (50 de 8 bytes) y lo que sobra hasta el
;   final del banco
;   0x7e70..0x8000  (400 bytes)
DATA_logotipo_colores:
	defb 032h,032h,032h,032h,054h,054h,054h,054h	; 7e70  2222TTTT
	defb 020h,020h,020h,020h,040h,040h,040h,040h	; 7e78      @@@@
	defb 020h,020h,020h,020h,040h,040h,040h,040h	; 7e80      @@@@
	defb 020h,020h,020h,020h,020h,020h,020h,020h	; 7e88
	defb 040h,040h,040h,040h,040h,040h,040h,040h	; 7e90  @@@@@@@@
	defb 020h,020h,020h,020h,020h,020h,020h,020h	; 7e98
	defb 040h,040h,0f0h,0f0h,0f0h,0f0h,0f0h,0f4h	; 7ea0  @@......
	defb 04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh	; 7ea8  OOOOOOOO
	defb 040h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,040h	; 7eb0  @......@
	defb 030h,020h,020h,020h,020h,020h,020h,020h	; 7eb8  0
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; 7ec0  ........
	defb 04fh,04fh,04fh,04fh,04fh,040h,040h,040h	; 7ec8  OOOOO@@@
	defb 040h,040h,0f4h,0f4h,0f4h,040h,040h,040h	; 7ed0  @@...@@@
	defb 032h,032h,032h,032h,032h,032h,032h,032h	; 7ed8  22222222
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; 7ee0  ........
	defb 040h,040h,040h,040h,040h,040h,040h,040h	; 7ee8  @@@@@@@@
	defb 003h,032h,032h,032h,032h,032h,032h,032h	; 7ef0  .2222222
	defb 030h,020h,020h,020h,020h,020h,020h,020h	; 7ef8  0
	defb 047h,070h,070h,070h,070h,070h,070h,070h	; 7f00  Gppppppp
	defb 070h,070h,070h,070h,070h,070h,074h,074h	; 7f08  pppppptt
	defb 074h,070h,070h,070h,070h,070h,047h,047h	; 7f10  tpppppGG
	defb 040h,040h,074h,074h,074h,074h,074h,074h	; 7f18  @@tttttt
	defb 070h,070h,070h,070h,070h,070h,070h,070h	; 7f20  pppppppp
	defb 074h,074h,074h,074h,074h,074h,074h,074h	; 7f28  tttttttt
	defb 047h,047h,047h,047h,047h,047h,047h,047h	; 7f30  GGGGGGGG
	defb 074h,074h,074h,074h,074h,074h,074h,074h	; 7f38  tttttttt
	defb 054h,054h,054h,054h,054h,054h,054h,004h	; 7f40  TTTTTTT.
	defb 074h,074h,074h,070h,070h,070h,070h,070h	; 7f48  tttppppp
	defb 047h,047h,047h,070h,070h,070h,070h,070h	; 7f50  GGGppppp
	defb 074h,074h,074h,074h,074h,074h,074h,074h	; 7f58  tttttttt
	defb 040h,040h,040h,040h,040h,040h,040h,040h	; 7f60  @@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h	; 7f68  @@@@@@@@
	defb 070h,070h,070h,070h,070h,070h,070h,070h	; 7f70  pppppppp
	defb 074h,074h,070h,070h,070h,070h,074h,074h	; 7f78  ttpppptt
	defb 070h,070h,070h,070h,070h,070h,070h,047h	; 7f80  pppppppG
	defb 070h,070h,070h,070h,070h,070h,070h,070h	; 7f88  pppppppp
	defb 070h,070h,070h,070h,070h,070h,070h,074h	; 7f90  pppppppt
	defb 074h,074h,074h,074h,074h,074h,074h,040h	; 7f98  ttttttt@
	defb 040h,040h,04fh,04fh,04fh,04fh,04fh,04fh	; 7fa0  @@OOOOOO
	defb 040h,040h,0f4h,0f4h,0f4h,0f4h,04fh,04fh	; 7fa8  @@....OO
	defb 040h,040h,04fh,04fh,04fh,04fh,04fh,04fh	; 7fb0  @@OOOOOO
	defb 040h,040h,04fh,04fh,04fh,04fh,04fh,04fh	; 7fb8  @@OOOOOO
	defb 04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh	; 7fc0  OOOOOOOO
	defb 04fh,04fh,04fh,0f4h,0f4h,0f4h,0f4h,04fh	; 7fc8  OOO....O
	defb 04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh	; 7fd0  OOOOOOOO
	defb 04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh	; 7fd8  OOOOOOOO
	defb 04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh	; 7fe0  OOOOOOOO
	defb 04fh,04fh,04fh,04fh,0f4h,0f4h,0f4h,0f4h	; 7fe8  OOOO....
	defb 04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh	; 7ff0  OOOOOOOO
	defb 054h,054h,054h,054h,054h,054h,054h,054h	; 7ff8  TTTTTTTT
