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
; DATOS relleno_806d: Un cero entre el `jp 0x4010` y busca_ram: sin lectores
;   0x806d..0x806e  (1 bytes)
DATA_relleno_806d:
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
; DATOS mensaje_sin_ram: El mensaje de sin_ram (0xC883), juego de letras del
;   MSX japones: "ﾒｲﾝﾗﾑ 64K ひつようです" (hace falta RAM de 64 KB); 0xFF al final
;   0x80a6..0x80b7  (17 bytes)
DATA_mensaje_sin_ram:
	defb 0d2h,0b2h,0ddh,0d7h,0d1h,020h,036h,034h,04bh,0ebh,0e2h,0f6h,093h,0e3h,0deh,09dh	; 80a6  ..... 64K.......
	defb 0ffh	; 80b6

; ======================================================================
; CODIGO 0x80b7..0x80cb  (20 bytes)
; ======================================================================


ram_hallada:		; (en 0xC894) Guarda el slot en 0xC84A
	pop af			;80b7
	ld (0c84ah),a		;80b8
	ret			;80bb
error_carga:		; (en 0xC899) Codigo sin llamar (nadie salta a 0xC899): el mensaje de 0xC8A8 y parado
	di			;80bc
	ld hl,00108h		;80bd
	call 000c6h		;80c0   ; BIOS POSIT - Moves cursor to the specified position
	ld hl,0c8a8h		;80c3
	call 0c8c5h		;80c6
L_80C9:
	jr L_80C9		;80c9

; ----------------------------------------------------------------------
; DATOS mensaje_error_carga: El mensaje de error_carga (0xC8A8):
;   "ﾌﾟﾛｸﾞﾗﾑﾃﾞｨｽｸをいれて ﾘｾｯﾄしてください" (mete el disco del programa y reinicia);
;   nunca sale
;   0x80cb..0x80e8  (29 bytes)
DATA_mensaje_error_carga:
	defb 0cch,0dfh,0dbh,0b8h,0deh,0d7h,0d1h,0c3h,0deh,0a8h,0bdh,0b8h,086h,092h,0fah,0e3h	; 80cb  ................
	defb 020h,0d8h,0beh,0afh,0c4h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0ffh	; 80db   ............

; ======================================================================
; CODIGO 0x80e8..0x819a  (178 bytes)
; ======================================================================


escribe_texto_c8:		; (en 0xC8C5) Escribe los bytes de HL con CHPUT hasta 0xFF
	ld a,(hl)			;80e8
	cp 0ffh		;80e9
	ret z			;80eb
	push hl			;80ec
	call 000a2h		;80ed   ; BIOS CHPUT - Displays one character
	pop hl			;80f0
	inc hl			;80f1
	jr escribe_texto_c8		;80f2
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
	ld hl,gestor_errores		;8113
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
gestor_errores:		; El gestor de errores de disco del BDOS para la proteccion: solo los errores 4 (datos) y 8 (sector no hallado) siguen; mira lo que llego al DTA (b:816C) y lo que haya en 0xD000-0xFFFF con 0xE5. Con este volcado el sector 0x0E se lee sin error y el gestor no corre (cobertura: no se ejecuta)
	ld a,c			;8131
	cp 004h		;8132   ; error 4 o 8: el de la proteccion
	jr z,L_813A		;8134
	cp 008h		;8136
	jr nz,L_8193		;8138
L_813A:
	ld hl,081a2h		;813a   ; el sector leido (0x81A2): si sus 512 bytes suman 0x0A, a mirar la firma (0x817A)
	push hl			;813d
	call proteccion_cuenta		;813e
	cp 00ah		;8141
	pop hl			;8143
	jr z,L_817A		;8144
	ld hl,0d000h		;8146   ; si no, cada 0xE5 de 0xD000-0xFFFF: lo que hay alli tambien (proteccion_busca)
	ld bc,03000h		;8149
L_814C:
	ld a,0e5h		;814c   ; un 0xE5?
	cp (hl)			;814e
	call z,proteccion_busca		;814f
	inc hl			;8152
	dec bc			;8153   ; los 0x3000 bytes
	ld a,b			;8154
	or c			;8155
	jr nz,L_814C		;8156
	jr L_8193		;8158   ; ninguno vale: error que no es el de la proteccion
proteccion_busca:		; Uno de los 0xE5: lo que hay alli tambien
	push bc			;815a
	push hl			;815b
	call proteccion_cuenta		;815c   ; suman 0x0A los 512 bytes de alli?
	cp 00ah		;815f
	jr nz,L_8169		;8161
	pop hl			;8163   ; si: fuera la vuelta de la busqueda y a mirar la firma
	pop bc			;8164
	inc sp			;8165
	inc sp			;8166
	jr L_817A		;8167
L_8169:
	pop hl			;8169   ; no: sigue buscando
	pop bc			;816a
	ret			;816b
proteccion_cuenta:		; Cuenta los bytes del sector (512) hasta un 10
	ld bc,00200h		;816c   ; 512 bytes
	sub a			;816f
L_8170:
	add a,(hl)			;8170   ; suma
	inc hl			;8171
	dec bc			;8172
	ld e,a			;8173
	ld a,b			;8174
	or c			;8175
	ld a,e			;8176
	jr nz,L_8170		;8177
	ret			;8179
L_817A:
	ld bc,000f0h		;817a   ; la firma esta en +0xF0
	add hl,bc			;817d
	ld de,0819ah		;817e   ; "HPR-0006" (0x819A), 8 bytes
	ld b,008h		;8181
L_8183:
	ld a,(de)			;8183
	cp (hl)			;8184
	jr nz,L_8193		;8185
	inc hl			;8187
	inc de			;8188
	djnz L_8183		;8189
	ld a,0ffh		;818b   ; igual: 0x83A2 = 0xFF (la proteccion vale) y C = 0 (el BDOS sigue sin error)
	ld (083a2h),a		;818d
	ld c,000h		;8190
	ret			;8192
L_8193:
	sub a			;8193   ; no: 0x83A2 = 0 (a repetir) y C = 0
	ld (083a2h),a		;8194
	ld c,000h		;8197
	ret			;8199

; ----------------------------------------------------------------------
; DATOS firma_proteccion: "HPR-0006": lo que la proteccion busca en el sector
;   0x0E (+0xF0) leido con error (0x817A)
;   0x819a..0x81a2  (8 bytes)
DATA_firma_proteccion:
	defb 048h,050h,052h,02dh,030h,030h,030h,036h	; 819a  HPR-0006

; ----------------------------------------------------------------------
; DATOS resto_81a2: `sub a / ld (0x83B1),a / ld c,0 / ret`: otra version del
;   final de 0x8193, sin llamadas; y es el DTA (0x8101): al correr lo pisa el
;   sector 0x0E
;   0x81a2..0x81a9  (7 bytes)
DATA_resto_81a2:
	defb 097h,032h,0b1h,083h,00eh,000h,0c9h	; 81a2

; ----------------------------------------------------------------------
; DATOS resto_hpr: Otro "HPR-000" cortado: sin lectores (tambien dentro del
;   DTA)
;   0x81a9..0x81b1  (8 bytes)
DATA_resto_hpr:
	defb 048h,050h,052h,02dh,030h,030h,030h,036h	; 81a9  HPR-0006

; ----------------------------------------------------------------------
; DATOS resto_juego_8000: Lo que sigue es una copia de juego_8000
;   (0x81B1-0x81FF, byte a byte): restos en la cola del sector 1, sin lectores
;   0x81b1..0x8200  (79 bytes)
DATA_resto_juego_8000:
	defb 0f0h,0cdh,04bh,082h,030h,05ah,011h,000h,0ach,021h,041h,084h,001h,010h,000h,0edh	; 81b1  ..K.0Z...!A.....
	defb 0b0h,0cdh,06dh,084h,021h,070h,0bdh,011h,010h,0ach,001h,01ah,000h,0edh,0b0h,03ah	; 81c1  ..m.!p.........:
	defb 009h,0bch,012h,0f3h,03ah,09ah,0fdh,0f5h,03eh,0c9h,032h,09ah,0fdh,03ah,022h,0fbh	; 81d1  ....:...>.2..:".
	defb 026h,040h,0cdh,024h,000h,0ddh,0e5h,0fdh,0e5h,006h,001h,011h,0f0h,000h,021h,000h	; 81e1  &@.$..........!.
	defb 0ach,00eh,0f9h,03eh,000h,037h,0cdh,010h,040h,0fdh,0e1h,0ddh,0e1h,008h,03ah	; 81f1  ...>.7..@.....:
