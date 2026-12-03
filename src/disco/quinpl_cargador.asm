; ==========================================================================
; QUINPL - disquete MSX2+ - cargador
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ======================================================================
; CODIGO 0x8000..0x806d  (109 bytes)
; ======================================================================


cargador:		; La proteccion (b:80F4), la pagina 0 a la BIOS, la pila en HIMEM, y copia 0x8023-0x8222 a 0xC800 y salta
	call proteccion		;8000
	ld a,(0fcc1h)		;8003   ; la pagina 0 a la BIOS (EXPTBL)
	ld h,000h		;8006
	call 00024h		;8008   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld sp,(0fc4ah)		;800b   ; la pila en HIMEM
	ld hl,0c200h		;800f   ; 0xF6C6 = 0xC200
	ld (0f6c6h),hl		;8012
	ld hl,carga_juego		;8015   ; el trozo de 0x8023 a 0xC800 (512 bytes) y alli
	ld de,0c800h		;8018
	ld bc,00200h		;801b
	ldir		;801e
	jp 0c800h		;8020
carga_juego:		; (en 0xC800) Lee 32 sectores desde el 0x10 a 0x8000, busca la RAM de la pagina 1 y los copia alli; lee 8 desde el 0x30 a 0x8000, pone la RAM en la pagina 1 y salta al INIT del juego (0x4010)
	di			;8023
	ld a,0c9h		;8024
	ld (0fd9fh),a		;8026   ; 0xFD9F H.TIMI
	ld (0fd9ah),a		;8029
	and a			;802c
	ld a,000h		;802d   ; PHYDIO: 32 sectores desde el 0x10 (las cuatro paginas de juego) a 0x8000
	ld b,020h		;802f
	ld c,0f9h		;8031
	ld de,00010h		;8033
	ld hl,cargador		;8036
	call 04010h		;8039
	call 0c84bh		;803c   ; la RAM de la pagina 1 (b:806E, en 0xC84B)
	ld hl,cargador		;803f   ; 16 KB a 0x4000
	ld de,04000h		;8042
	ld bc,04000h		;8045
	ldir		;8048
	ld a,(0fb22h)		;804a   ; la pagina 1 al disco otra vez
	ld h,040h		;804d
	call 00024h		;804f   ; BIOS ENASLT - Switches to specified slot and page definitively
	and a			;8052
	ld a,000h		;8053   ; PHYDIO: 8 sectores desde el 0x30 a 0x8000 (juego_8000)
	ld b,008h		;8055
	ld c,0f9h		;8057
	ld de,00030h		;8059
	ld hl,cargador		;805c
	call 04010h		;805f
	ld a,(0c84ah)		;8062   ; la pagina 1 a la RAM (el slot de 0xC84A)
	ld h,040h		;8065
	call 00024h		;8067   ; BIOS ENASLT - Switches to specified slot and page definitively
	jp 04010h		;806a   ; el INIT del juego, ya en RAM

; ----------------------------------------------------------------------
; DATOS sin identificar  0x806d..0x806e  (1 bytes)
DATA_806D:
	defb 000h	; 806d

; ======================================================================
; CODIGO 0x806e..0x80a6  (56 bytes)
; ======================================================================


busca_ram:		; (en 0xC84B) El slot de la pagina 1 donde 0x5400 guarda lo que se escribe (0x54 y 0x4F): 0xC84A; si no lo hay, mensaje
	di			;806e
	xor a			;806f
L_8070:
	push af			;8070   ; guarda el slot
	ld h,040h		;8071   ; el slot A en la pagina 1
	call 00024h		;8073   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld hl,05400h		;8076   ; 0x5400: escribe 0x54 y mira si se queda
	ld a,054h		;8079
	ld (hl),a			;807b
	cp (hl)			;807c
	jr nz,L_8085		;807d
	ld a,04fh		;807f
	ld (hl),a			;8081
	cp (hl)			;8082
	jr z,$+52		;8083
L_8085:
	pop af			;8085   ; slot siguiente: 0x00-0x03 y los expandidos 0x80-0x8F
	inc a			;8086   ; slot siguiente
	cp 090h		;8087   ; pasado el 0x8F, no hay
	jr nc,sin_ram		;8089
	ld b,a			;808b
	and 01fh		;808c   ; secundario de 0 a 3
	cp 010h		;808e
	ld a,b			;8090
	jr c,L_8070		;8091
	ld a,080h		;8093
	jr L_8070		;8095
sin_ram:		; (en 0xC874) El mensaje de b:C883 y parado
	ld hl,00108h		;8097
	call 000c6h		;809a   ; BIOS POSIT - Moves cursor to the specified position
	ld hl,0c883h		;809d
	call 0c8c5h		;80a0
	jp 0c8a6h		;80a3

; ----------------------------------------------------------------------
; DATOS sin identificar  0x80a6..0x80b7  (17 bytes)
DATA_80A6:
	defb 0d2h,0b2h,0ddh,0d7h,0d1h,020h,036h,034h,04bh,0ebh,0e2h,0f6h,093h,0e3h,0deh,09dh	; 80a6  ..... 64K.......
	defb 0ffh	; 80b6

; ======================================================================
; CODIGO 0x80b7..0x80bc  (5 bytes)
; ======================================================================


ram_hallada:		; (en 0xC894) Guarda el slot en 0xC84A
	pop af			;80b7
	ld (0c84ah),a		;80b8
	ret			;80bb

; ----------------------------------------------------------------------
; DATOS sin identificar  0x80bc..0x80f4  (56 bytes)
error_carga:		; (en 0xC899) El mensaje de error de b:C8A8 y parado
	defb 0f3h,021h,008h,001h,0cdh,0c6h,000h,021h,0a8h,0c8h,0cdh,0c5h,0c8h,018h,0feh,0cch	; 80bc  .!.....!........
	defb 0dfh,0dbh,0b8h,0deh,0d7h,0d1h,0c3h,0deh,0a8h,0bdh,0b8h,086h,092h,0fah,0e3h,020h	; 80cc  ...............
	defb 0d8h,0beh,0afh,0c4h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0ffh	; 80dc  ............
escribe_texto_c8:		; (en 0xC8C5) Escribe los bytes de HL con CHPUT hasta 0xFF
	defb 07eh,0feh,0ffh,0c8h,0e5h,0cdh,0a2h,000h,0e1h,023h,018h,0f4h	; 80e8  ~........#..

; ======================================================================
; CODIGO 0x80f4..0x8131  (61 bytes)
; ======================================================================


proteccion:		; Lee el sector 0x0E por el BDOS con su propio gestor de errores; si el gestor marca un error que no es el esperado, otra vez
	call lee_0e		;80f4
	ld a,(083a2h)		;80f7   ; 0x83A2 = 0: un error que no vale, repetir
	or a			;80fa
	jp z,L_812E		;80fb
	jp L_812D		;80fe
lee_0e:		; DTA en 0x81A2, el gestor de errores de disco (DISKVE 0xF323) a 0x83A3 (que salta a b:8131) y BDOS 0x2F: un sector, el 0x0E
	ld de,081a2h		;8101   ; DTA = 0x81A2
	ld c,01ah		;8104
	call 0f37dh		;8106
	ld hl,(0f323h)		;8109   ; guarda el DISKVE de antes
	push hl			;810c
	ld hl,083a3h		;810d   ; el suyo: 0x83A3 (que salta a b:8131)
	ld (0f323h),hl		;8110
	ld hl,08131h		;8113
	ld (083a3h),hl		;8116
	ld a,l			;8119
	ld (083a2h),a		;811a
	ld de,0000eh		;811d
	ld hl,00100h		;8120
	ld c,02fh		;8123
	call 0f37dh		;8125
	pop hl			;8128   ; el gestor de antes
	ld (0f323h),hl		;8129
	ret			;812c
L_812D:
	ret			;812d
L_812E:
	jp proteccion		;812e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8131..0x8200  (207 bytes)
gestor_errores:		; El gestor de errores de disco del BDOS para la proteccion: solo los errores 4 (datos) y 8 (sector no hallado) siguen; mira lo que llego al DTA (b:816C) y lo que haya en 0xD000-0xFFFF con 0xE5. Con este volcado el sector 0x0E se lee sin error y el gestor no corre (cobertura: no se ejecuta)
	defb 079h,0feh,004h,028h,004h,0feh,008h,020h,059h,021h,0a2h,081h,0e5h,0cdh,06ch,081h	; 8131  y..(... Y!....l.
	defb 0feh,00ah,0e1h,028h,034h,021h,000h,0d0h,001h,000h,030h,03eh,0e5h,0beh,0cch,05ah	; 8141  ...(4!....0>...Z
	defb 081h,023h,00bh,078h,0b1h,020h,0f4h,018h,039h	; 8151  .#.x. ..9
proteccion_busca:		; Uno de los 0xE5: lo que hay alli tambien
	defb 0c5h,0e5h,0cdh,06ch,081h,0feh,00ah,020h,006h,0e1h,0c1h,033h,033h,018h,011h,0e1h	; 815a  ...l... ...33...
	defb 0c1h,0c9h	; 816a
proteccion_cuenta:		; Cuenta los bytes del sector (512) hasta un 10
	defb 001h,000h,002h,097h,086h,023h,00bh,05fh,078h,0b1h,07bh,020h,0f7h,0c9h,001h,0f0h	; 816c  .....#._x.{ ....
	defb 000h,009h,011h,09ah,081h,006h,008h,01ah,0beh,020h,00ch,023h,013h,010h,0f8h,03eh	; 817c  ......... .#...>
	defb 0ffh,032h,0a2h,083h,00eh,000h,0c9h,097h,032h,0a2h,083h,00eh,000h,0c9h,048h,050h	; 818c  .2......2.....HP
	defb 052h,02dh,030h,030h,030h,036h,097h,032h,0b1h,083h,00eh,000h,0c9h,048h,050h,052h	; 819c  R-0006.2.....HPR
	defb 02dh,030h,030h,030h,036h,0f0h,0cdh,04bh,082h,030h,05ah,011h,000h,0ach,021h,041h	; 81ac  -0006..K.0Z...!A
	defb 084h,001h,010h,000h,0edh,0b0h,0cdh,06dh,084h,021h,070h,0bdh,011h,010h,0ach,001h	; 81bc  .......m.!p.....
	defb 01ah,000h,0edh,0b0h,03ah,009h,0bch,012h,0f3h,03ah,09ah,0fdh,0f5h,03eh,0c9h,032h	; 81cc  ....:....:...>.2
	defb 09ah,0fdh,03ah,022h,0fbh,026h,040h,0cdh,024h,000h,0ddh,0e5h,0fdh,0e5h,006h,001h	; 81dc  ..:".&@.$.......
	defb 011h,0f0h,000h,021h,000h,0ach,00eh,0f9h,03eh,000h,037h,0cdh,010h,040h,0fdh,0e1h	; 81ec  ...!....>.7..@..
	defb 0ddh,0e1h,008h,03ah	; 81fc
