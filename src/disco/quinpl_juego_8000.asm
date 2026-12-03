; ==========================================================================
; QUINPL - disquete MSX2+ - juego_8000
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ======================================================================
; CODIGO 0x8000..0x8034  (52 bytes)
; ======================================================================


L_8000:
	ld hl,00300h		;8000
	jr L_8012		;8003
L_8005:
	ld hl,00340h		;8005
	jr L_8012		;8008
L_800A:
	ld hl,00380h		;800a
	jr L_8012		;800d
L_800F:
	ld hl,003c0h		;800f
L_8012:
	push hl			;8012
	call por_16		;8013
	ld b,010h		;8016
	ld hl,09c00h		;8018
	call lee_sectores		;801b
	ld hl,08034h		;801e
	ld de,0bda0h		;8021   ; 0xBDA0 orden del VDP (R#32-R#46)
	ld bc,0000fh		;8024
	ldir		;8027
	pop hl			;8029
	ld (0bda2h),hl		;802a   ; 0xBDA2 orden: Y de origen
	ld hl,09c00h		;802d
	call hmmc_empieza		;8030
	ret			;8033

; ----------------------------------------------------------------------
; DATOS orden_hmmc_letras: La orden HMMC (R#36-R#46: a (0, 0x340), 256 x 64,
;   0xF0) que L_8012 copia en 0xBDA0; copia 15 bytes y los 4 ultimos ya son el
;   codigo de detras
;   0x8034..0x803f  (11 bytes)
DATA_orden_hmmc_letras:
	defb 000h,000h,040h,003h,000h,001h,040h,000h,000h,000h,0f0h	; 8034  ..@...@....

; ======================================================================
; CODIGO 0x803f..0x8153  (276 bytes)
; ======================================================================


por_16:		; DE = A * 16 (A en los bits altos de D y E)
	ld d,000h		;803f   ; D = 0
	rlca			;8041   ; x 16 con el acarreo en D
	rl d		;8042
	rlca			;8044
	rl d		;8045
	rlca			;8047
	rl d		;8048
	rlca			;804a
	rl d		;804b
	and 0f0h		;804d   ; los 4 bits bajos fuera
	ld e,a			;804f
	ret			;8050
L_8051:
	call por_16		;8051
	ld b,010h		;8054
	ld hl,09c00h		;8056
	jp lee_sectores		;8059
hmmc_empieza:		; La orden HMMC de 0xBDA0 (R#36-R#46) con el primer byte de HL en R#44 (0xBDA8)
	di			;805c
	ld a,(hl)			;805d
	ld (0bda8h),a		;805e   ; 0xBDA8 orden: color / primer byte
	inc hl			;8061
	push hl			;8062
	ld a,(00007h)		;8063   ; 0x0007 puerto del VDP de la BIOS
	inc a			;8066   ; +1: el de control
	ld c,a			;8067   ; en C
	ld a,024h		;8068   ; R#17 = 0x24 con auto-incremento: de R#36 en adelante
	out (c),a		;806a
	ld a,091h		;806c
	out (c),a		;806e
	ld b,00bh		;8070   ; los 11 registros
	ld hl,0bda0h		;8072   ; 0xBDA0 orden del VDP (R#32-R#46)
	inc c			;8075
	inc c			;8076
	otir		;8077
	dec c			;8079
	dec c			;807a
	pop hl			;807b
hmmc_bytes:		; Manda bytes por R#44 mientras el VDP los pida (S#2: TR, bit 7); acaba con CE (bit 0) a 0
	ld a,002h		;807c   ; R#15 = 2
	out (c),a		;807e   ; dato
	ld a,08fh		;8080   ; R#15
	out (c),a		;8082
	in a,(c)		;8084
	bit 0,a		;8086   ; CE a 0: acabada
	jr z,hmmc_fin		;8088
	bit 7,a		;808a   ; TR: el VDP quiere otro
	jr z,hmmc_bytes		;808c
	outi		;808e   ; el byte
	ld a,0ach		;8090
	out (c),a		;8092
	jr hmmc_bytes		;8094
hmmc_fin:		; R#15 = 0 y `ei`
	xor a			;8096
	out (c),a		;8097   ; dato
	ld a,08fh		;8099   ; R#15
	out (c),a		;809b
	ei			;809d
	ret			;809e
imagen:		; Una imagen de SCREEN 12 desde el sector DE: pantalla apagada, SCREEN 8 + YJK (R#25 = 8), 8 sectores a 0x9C00, la orden HMMC de 256 x 212 (b:81A7) y luego de 8 en 8 sectores hasta que el VDP acaba
	push de			;809f
	call 00041h		;80a0   ; BIOS DISSCR - Inhibits the screen display
	xor a			;80a3
	ld (0f3eah),a		;80a4   ; 0xF3EA BAKCLR
	ld (0f3e9h),a		;80a7   ; 0xF3E9 FORCLR
	ld (0f3ebh),a		;80aa   ; 0xF3EB BDRCLR
	call 00062h		;80ad   ; BIOS CHGCLR - Changes the screen colors
	push ix		;80b0
	ld a,008h		;80b2   ; SCREEN 8 por la SUB-ROM (CHGMDP con A = 8)
	ld ix,001b5h		;80b4
	call 0015fh		;80b8   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way
	pop ix		;80bb
	ld a,(00007h)		;80bd   ; el puerto de datos del VDP (BIOS)
	inc a			;80c0   ; +1: el de control
	ld c,a			;80c1   ; en C
	ld a,008h		;80c2   ; R#25 = 8: YJK
	out (c),a		;80c4
	ld a,099h		;80c6
	out (c),a		;80c8
	call 00041h		;80ca   ; BIOS DISSCR - Inhibits the screen display
	xor a			;80cd
	ld (0bda0h),a		;80ce   ; 0xBDA0 orden del VDP (R#32-R#46)
	pop de			;80d1
	push de			;80d2
	pop de			;80d3
	ld b,008h		;80d4
	ld hl,09c00h		;80d6
	push de			;80d9
	call lee_sectores		;80da
	ld a,(0bda0h)		;80dd   ; 0xBDA0 orden del VDP (R#32-R#46)
	ld hl,081a7h		;80e0
	ld de,0bda0h		;80e3   ; 0xBDA0 orden del VDP (R#32-R#46)
	ld bc,0000fh		;80e6
	ldir		;80e9
	ld (0bda3h),a		;80eb
	ld hl,09c00h		;80ee
	call hmmc_empieza_2		;80f1
imagen_sigue:		; 8 sectores mas
	ld b,008h		;80f4   ; 8 sectores
	pop de			;80f6
	ld a,008h		;80f7   ; sector + 8
	add a,e			;80f9
	jr nc,imagen_lee		;80fa
	inc d			;80fc
imagen_lee:		; Lee y manda 4 KB (b:8179); con Cy (el VDP aun quiere mas) otra vez
	ld e,a			;80fd
	ld hl,09c00h		;80fe   ; a 0x9C00
	push de			;8101
	call lee_sectores		;8102   ; lee
	ld de,01000h		;8105   ; 4 KB al VDP
	ld hl,09c00h		;8108
	call hmmc_4k		;810b
	jr c,imagen_sigue		;810e   ; el VDP quiere mas: otra lectura
	pop de			;8110
	ei			;8111
	ret			;8112
L_8113:
	ld hl,09c00h		;8113
lee_sectores:		; Lee B sectores desde DE a HL con PHYDIO: interrupciones fuera, H.KEYI con `ret`, silencio, la pagina 1 al disco (DRVINF) y despues otra vez a la RAM (0xBC0B)
	di			;8116
	exx			;8117
	ld a,001h		;8118   ; 0xBC02 = 1 mientras se lee
	ld (0bc02h),a		;811a
	ld a,(0fd9ah)		;811d
	push af			;8120
	ld a,0c9h		;8121
	ld (0fd9ah),a		;8123
	call 057f4h		;8126   ; silencio: Calla todo (juego)
	ld a,(0fb22h)		;8129
	ld h,040h		;812c
	call 00024h		;812e   ; BIOS ENASLT - Switches to specified slot and page definitively
	exx			;8131
	push ix		;8132
	push iy		;8134
	ld c,0f9h		;8136   ; medio 0xF9, unidad 0
	xor a			;8138
	call 04010h		;8139
	pop iy		;813c
	pop ix		;813e
	push af			;8140
	ld a,(0bc0bh)		;8141   ; la pagina 1 a la RAM del juego (su slot en 0xBC0B)
	ld h,040h		;8144
	call 00024h		;8146   ; BIOS ENASLT - Switches to specified slot and page definitively
	pop af			;8149
	di			;814a
	ex af,af'			;814b
	pop af			;814c
	ld (0fd9ah),a		;814d
	ex af,af'			;8150
	ei			;8151
	ret			;8152

; ----------------------------------------------------------------------
; DATOS relleno_8153: Cinco `ret` sin llamar
;   0x8153..0x8158  (5 bytes)
DATA_relleno_8153:
	defb 0c9h,0c9h,0c9h,0c9h,0c9h	; 8153

; ======================================================================
; CODIGO 0x8158..0x81a7  (79 bytes)
; ======================================================================


hmmc_empieza_2:		; Como b:805C: la orden de 0xBDA0 y su primer byte
	di			;8158
	ld a,(hl)			;8159   ; el primer byte de la imagen a R#44 (0xBDA8)
	ld (0bda8h),a		;815a
	inc hl			;815d
	push hl			;815e
	ld a,(00007h)		;815f   ; el puerto de datos del VDP (BIOS)
	inc a			;8162   ; +1: el de control
	ld c,a			;8163   ; en C
	ld a,024h		;8164   ; R#17 = 0x24: desde R#36
	out (c),a		;8166
	ld a,091h		;8168
	out (c),a		;816a
	ld b,00bh		;816c   ; los 11 registros de la orden
	ld hl,0bda0h		;816e   ; 0xBDA0 orden del VDP (R#32-R#46)
	inc c			;8171
	inc c			;8172
	otir		;8173
	pop hl			;8175
	ld de,00fffh		;8176
hmmc_4k:		; Manda DE bytes de HL; Cy = 1 si el VDP aun quiere mas al acabarlos
	ld a,(00007h)		;8179   ; el puerto de datos del VDP (BIOS)
	inc a			;817c   ; +1: el de control
	ld c,a			;817d   ; en C
hmmc_4k_bucle:		; Espera a que el VDP pida (TR) o acabe (CE)
	di			;817e
	ld a,002h		;817f   ; R#15 = 2
	out (c),a		;8181   ; dato
	ld a,08fh		;8183   ; R#15
	out (c),a		;8185
	in b,(c)		;8187   ; S#2
	xor a			;8189   ; R#15 = 0
	out (c),a		;818a   ; dato
	ld a,08fh		;818c   ; R#15
	out (c),a		;818e
	bit 0,b		;8190   ; CE a 0: acabo (Cy = 0)
	jr z,L_81A5		;8192
	bit 7,b		;8194   ; TR: quiere otro byte
	jr z,hmmc_4k_bucle		;8196
	outi		;8198
	ld a,0ach		;819a
	out (c),a		;819c
	dec de			;819e
	ld a,d			;819f
	or e			;81a0
	jr nz,hmmc_4k_bucle		;81a1
	scf			;81a3   ; Cy = 1
	ret			;81a4
L_81A5:
	and a			;81a5   ; Cy = 0
	ret			;81a6

; ----------------------------------------------------------------------
; DATOS orden_hmmc_imagen: La orden HMMC de una imagen entera (R#36-R#46: a
;   (0, 0), 256 x 212, 0xF0) que imagen (0x80E0) copia en 0xBDA0 (15 bytes:
;   los 4 ultimos son el codigo de detras)
;   0x81a7..0x81b2  (11 bytes)
DATA_orden_hmmc_imagen:
	defb 000h,000h,000h,000h,000h,001h,0d4h,000h,000h,000h,0f0h	; 81a7  ...........

; ======================================================================
; CODIGO 0x81b2..0x826c  (186 bytes)
; ======================================================================


disk_save_escribe:		; DISK SAVE (b:5EC6): si el disco metido es de Quinpl (0x824B), la firma de 0x8441 y la partida (0xBD70, 26 bytes, y el modo) en 0xAC00 y al sector 0xF0 (PHYDIO con Cy); Cy = 1 si no se pudo
	call disco_es_quinpl		;81b2
	jr nc,L_8211		;81b5
	ld de,0ac00h		;81b7
	ld hl,08441h		;81ba
	ld bc,00010h		;81bd
	ldir		;81c0
	call junta_partida		;81c2
	ld hl,0bd70h		;81c5   ; 0xBD70 casilla del reloj
	ld de,0ac10h		;81c8
	ld bc,0001ah		;81cb
	ldir		;81ce
	ld a,(0bc09h)		;81d0   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	ld (de),a			;81d3
	di			;81d4
	ld a,(0fd9ah)		;81d5
	push af			;81d8
	ld a,0c9h		;81d9
	ld (0fd9ah),a		;81db
	ld a,(0fb22h)		;81de
	ld h,040h		;81e1
	call 00024h		;81e3   ; BIOS ENASLT - Switches to specified slot and page definitively
	push ix		;81e6
	push iy		;81e8
	ld b,001h		;81ea
	ld de,000f0h		;81ec
	ld hl,0ac00h		;81ef
	ld c,0f9h		;81f2
	ld a,000h		;81f4
	scf			;81f6
	call 04010h		;81f7
	pop iy		;81fa
	pop ix		;81fc
	ex af,af'			;81fe
	ld a,(0bc0bh)		;81ff   ; 0xBC0B slot del cartucho (formato ENASLT)
	ld h,040h		;8202
	call 00024h		;8204   ; BIOS ENASLT - Switches to specified slot and page definitively
	di			;8207
	pop af			;8208
	ld (0fd9ah),a		;8209
	ex af,af'			;820c
	jr c,L_8211		;820d
	and a			;820f   ; Cy = 0
	ret			;8210
L_8211:
	scf			;8211   ; Cy = 1
	ret			;8212
disk_load_lee:		; DISK LOAD (b:5E42): si el disco es de Quinpl, el sector 0xF0 a 0xAC00; con la firma de 0x8441, la partida a 0xBD70 y el modo, y reparte_partida; Cy = 1 si no
	call disco_es_quinpl		;8213   ; el disco metido es de Quinpl?
	jr nc,L_8211		;8216
	ld b,001h		;8218   ; el sector 0xF0 a 0xAC00
	ld de,000f0h		;821a
	ld hl,0ac00h		;821d
	call lee_sectores		;8220
	jr c,L_8249		;8223
	ld hl,08441h		;8225   ; su firma (16 bytes) contra la de 0x8441
	ld de,0ac00h		;8228
	ld b,010h		;822b
L_822D:
	ld a,(de)			;822d
	cp (hl)			;822e
	jr nz,L_8249		;822f
	inc hl			;8231
	inc de			;8232
	djnz L_822D		;8233
	ld hl,0ac10h		;8235   ; la partida (26 bytes) a 0xBD70
	ld de,0bd70h		;8238   ; 0xBD70 casilla del reloj
	ld bc,0001ah		;823b
	ldir		;823e
	ld a,(hl)			;8240   ; y el modo (0xBC09)
	ld (0bc09h),a		;8241   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	call reparte_partida		;8244   ; y a sus sitios (fase, vidas, objetos, puntuacion)
	and a			;8247   ; Cy = 0
	ret			;8248
L_8249:
	scf			;8249   ; Cy = 1
	ret			;824a
disco_es_quinpl:		; El disco metido es de Quinpl? Lee su sector 0 en 0x9C00 y compara los bytes 0x20-0x2D con "QUINPL  -BIT2-" (0x826C, la firma del sector de arranque); Cy = 1 si no
	ld hl,09c00h		;824b   ; el sector 0 del disco metido a 0x9C00
	ld de,00000h		;824e
	ld b,001h		;8251
	call lee_sectores		;8253
	jr c,L_826A		;8256
	ld hl,09c20h		;8258   ; sus bytes 0x20-0x2D contra "QUINPL  -BIT2-" (0x826C)
	ld de,0826ch		;825b
	ld b,00eh		;825e
L_8260:
	ld a,(de)			;8260
	cp (hl)			;8261
	jr nz,L_826A		;8262
	inc hl			;8264
	inc de			;8265
	djnz L_8260		;8266
	and a			;8268   ; Cy = 0: es de Quinpl
	ret			;8269
L_826A:
	scf			;826a   ; Cy = 1: no lo es (o no se pudo leer)
	ret			;826b

; ----------------------------------------------------------------------
; DATOS firma_disco: "QUINPL  -BIT2-" en ASCII: lo que disco_es_quinpl busca
;   en el sector 0 (como el de arranque, 0xC020)
;   0x826c..0x827a  (14 bytes)
DATA_firma_disco:
	defb 051h,055h,049h,04eh,050h,04ch,020h,020h,02dh,042h,049h,054h,032h,02dh	; 826c  QUINPL  -BIT2-

; ======================================================================
; CODIGO 0x827a..0x8348  (206 bytes)
; ======================================================================


es_msx2_mas:		; El numero del VDP en S#1 (bits 1-5): 2 es el V9958 de los MSX2+ -> 0xBC0A = 1 (si no, 0)
	ld a,(00007h)		;827a   ; el puerto de datos del VDP (BIOS)
	inc a			;827d   ; +1: el de control
	ld c,a			;827e   ; en C
	ld a,001h		;827f   ; R#15 = 1
	out (c),a		;8281   ; dato
	ld a,08fh		;8283   ; R#15
	out (c),a		;8285
	in b,(c)		;8287   ; S#1
	xor a			;8289
	out (c),a		;828a   ; dato
	ld a,08fh		;828c   ; R#15
	out (c),a		;828e
	ld a,b			;8290
	and 03eh		;8291   ; bits 1-5: 0 V9938, 2 V9958
	cp 004h		;8293
	jr nz,L_829D		;8295
	ld a,001h		;8297
	ld (0bc0ah),a		;8299
	ret			;829c
L_829D:
	xor a			;829d
	ld (0bc0ah),a		;829e
	ret			;82a1
vuelve_a_screen5:		; Despues de una imagen: SCREEN 5 (CHGMDP con A = 5), R#25 = 0 (sin YJK) y sigue en b:60F4
	push ix		;82a2
	ld a,005h		;82a4   ; SCREEN 5 por la SUB-ROM
	ld ix,001b5h		;82a6
	call 0015fh		;82aa   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way
	pop ix		;82ad
	ld a,(00007h)		;82af   ; R#25 = 0: sin YJK
	inc a			;82b2   ; +1: el de control
	ld c,a			;82b3   ; en C
	xor a			;82b4
	out (c),a		;82b5
	ld a,099h		;82b7
	out (c),a		;82b9
	jp 060f4h		;82bb

; ----------------------------------------------------------------------
; ===== MSX-MUSIC y la SRAM del FM-PAC =====
; ----------------------------------------------------------------------
busca_msx_music:		; Busca en los 16 slots la ROM de MSX-MUSIC: "APRLOPLL" en 0x4018 (0xBC0D = 1) [b02:97CC]
	di			;82be
	xor a			;82bf
L_82C0:
	push af			;82c0
	ld b,a			;82c1
	ld a,(0bc0bh)		;82c2   ; 0xBC0B slot del cartucho (formato ENASLT)
	cp b			;82c5
	jr z,siguiente_slot		;82c6
	ld a,b			;82c8
	ld h,040h		;82c9
	call 00024h		;82cb   ; BIOS ENASLT - Switches to specified slot and page definitively | cada slot en la pagina 1 (ENASLT con H = 0x40)
	ld hl,04018h		;82ce
	ld de,08348h		;82d1
	ld b,008h		;82d4
L_82D6:
	ld a,(de)			;82d6
	cp (hl)			;82d7
	jr nz,siguiente_slot		;82d8
	inc hl			;82da
	inc de			;82db
	djnz L_82D6		;82dc
	pop af			;82de
	ld (0bc0ch),a		;82df   ; 0xBC0C slot de MSX-MUSIC (0: no hay)
	ld a,001h		;82e2
	ld (0bc0dh),a		;82e4   ; 0xBC0D MSX-MUSIC: 1 APRLOPLL, 2 PAC2OPLL
	jp cierra_sram		;82e7   ; cierra_sram: La cierra y vuelve a poner el cartucho en la pagina 1
siguiente_slot:		; Slot siguiente: 0x00-0x03, luego los expandidos 0x80-0x8F [b02:97F8]
	pop af			;82ea   ; el slot siguiente
	inc a			;82eb
	cp 090h		;82ec   ; pasado el 0x8F, ninguno
	jr nc,busca_pac2		;82ee
	ld b,a			;82f0
	and 01fh		;82f1   ; el secundario: de 0 a 3, luego el primario siguiente
	cp 010h		;82f3
	ld a,b			;82f5
	jr c,L_82C0		;82f6
	ld a,080h		;82f8   ; del 0x0F... al 0x80 (expandido)
	jr L_82C0		;82fa
busca_pac2:		; Si no: "PAC2OPLL" (el FM-PAC); se enciende su OPLL con 0x7FF6 = 1 (0xBC0D = 2) [b02:980A]
	xor a			;82fc
L_82FD:
	push af			;82fd
	ld b,a			;82fe
	ld a,(0bc0bh)		;82ff   ; 0xBC0B slot del cartucho (formato ENASLT)
	cp b			;8302
	jr z,L_832C		;8303
	ld a,b			;8305
	ld h,040h		;8306
	call 00024h		;8308   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld hl,04018h		;830b
	ld de,08350h		;830e
	ld b,008h		;8311
L_8313:
	ld a,(de)			;8313
	cp (hl)			;8314
	jr nz,L_832C		;8315
	inc hl			;8317
	inc de			;8318
	djnz L_8313		;8319
	pop af			;831b
	ld (0bc0ch),a		;831c   ; 0xBC0C slot de MSX-MUSIC (0: no hay)
	ld a,002h		;831f
	ld (0bc0dh),a		;8321   ; 0xBC0D MSX-MUSIC: 1 APRLOPLL, 2 PAC2OPLL
	ld a,001h		;8324
	ld (07ff6h),a		;8326
	jp cierra_sram		;8329   ; cierra_sram: La cierra y vuelve a poner el cartucho en la pagina 1
L_832C:
	pop af			;832c   ; el slot siguiente
	inc a			;832d
	cp 090h		;832e   ; pasado el 0x8F, ninguno
	jr nc,sin_fm		;8330
	ld b,a			;8332
	and 01fh		;8333   ; secundario de 0 a 3
	cp 010h		;8335
	ld a,b			;8337
	jr c,L_82FD		;8338
	ld a,080h		;833a   ; expandido
	jr L_82FD		;833c
sin_fm:		; Ninguno: 0xBC0C = 0xBC0D = 0 [b02:984C]
	xor a			;833e
	ld (0bc0ch),a		;833f   ; 0xBC0C slot de MSX-MUSIC (0: no hay)
	ld (0bc0dh),a		;8342   ; 0xBC0D MSX-MUSIC: 1 APRLOPLL, 2 PAC2OPLL
	jp cierra_sram		;8345   ; cierra_sram: La cierra y vuelve a poner el cartucho en la pagina 1

; ----------------------------------------------------------------------
; DATOS firmas_opll: Las dos firmas de 0x4018: "APRLOPLL" y "PAC2OPLL"
;   [b02:9856]
;   0x8348..0x8358  (16 bytes)
DATA_firmas_opll:
	defb 041h,050h,052h,04ch,04fh,050h,04ch,04ch,050h,041h,043h,032h,04fh,050h,04ch,04ch	; 8348  APRLOPLLPAC2OPLL

; ======================================================================
; CODIGO 0x8358..0x8441  (233 bytes)
; ======================================================================


busca_sram:		; Busca la SRAM del FM-PAC: en cada slot abre la SRAM (0x5FFE = 0x4D, 0x5FFF = 0x69) y prueba a escribir en 0x5400 [b02:9866, la rutina cambia en el disco]
	di			;8358
	xor a			;8359
busca_sram_slot:		; Prueba la SRAM del FM-PAC en el slot A (como b02:9866 del cartucho): la abre con 0x5FFE/0x5FFF y escribe en 0x5400
	push af			;835a
	ld b,a			;835b
	ld a,(0bc0bh)		;835c   ; 0xBC0B slot del cartucho (formato ENASLT)
	cp b			;835f
	jr z,L_8384		;8360
	ld a,b			;8362
	ld h,040h		;8363
	call 00024h		;8365   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld de,(05ffeh)		;8368   ; guarda lo que habia en 0x5FFE y lo cierra para mirar si 0x5400 es RAM sin abrir (entonces no es)
	xor a			;836c
	ld (05ffeh),a		;836d
	ld (05fffh),a		;8370
	ld hl,05400h		;8373
	ld b,(hl)			;8376
	ld a,054h		;8377
	ld (hl),a			;8379
	cp (hl)			;837a
	jr nz,prueba_sram		;837b
	ld a,04fh		;837d
	ld (hl),a			;837f
	cp (hl)			;8380
	jr nz,prueba_sram		;8381
	ld (hl),b			;8383
L_8384:
	ld (05ffeh),de		;8384   ; deja 0x5FFE, 0x5FFF como estaban
	pop af			;8388
	inc a			;8389   ; el slot siguiente
	cp 090h		;838a   ; pasado el 0x8F, no hay SRAM
	jr nc,sin_sram		;838c
	ld b,a			;838e
	and 01fh		;838f   ; secundario de 0 a 3
	cp 010h		;8391
	ld a,b			;8393
	jr c,busca_sram_slot		;8394
	ld a,080h		;8396
	jr busca_sram_slot		;8398
sin_sram:		; Ninguna: 0xBC0E = 0xBC0F = 0 [b02:98A6]
	xor a			;839a
	ld (0bc0eh),a		;839b   ; 0xBC0E SRAM del FM-PAC (0x54 si la hay)
	ld (0bc0fh),a		;839e   ; 0xBC0F slot de la SRAM del FM-PAC
	jp cierra_sram		;83a1   ; cierra_sram: La cierra y vuelve a poner el cartucho en la pagina 1
prueba_sram:		; Abierta: si 0x5400 guarda 0x4D y 0x4F, es la SRAM (0xBC0E = 0x54, 0xBC0F = el slot) [b02:98B0]
	ld a,069h		;83a4
	ld (05fffh),a		;83a6
	ld a,04dh		;83a9
	ld (05ffeh),a		;83ab
	ld a,04dh		;83ae
	ld (hl),a			;83b0
	cp (hl)			;83b1
	jr nz,L_8384		;83b2
	ld a,04fh		;83b4
	ld (hl),a			;83b6
	cp (hl)			;83b7
	jr nz,L_8384		;83b8
	pop af			;83ba
	ld (0bc0fh),a		;83bb   ; 0xBC0F slot de la SRAM del FM-PAC
	ld a,054h		;83be
	ld (0bc0eh),a		;83c0   ; 0xBC0E SRAM del FM-PAC (0x54 si la hay)
	jr cierra_sram		;83c3
borra_partida:		; Borra la partida guardada en el FM-PAC (DEL al arrancar, b:40FA): firma de 0x8441 en 0x5600, fase 0 y 2 vidas, lo demas a 0 [b02:98D1]
	ld a,(0bc0eh)		;83c5   ; 0xBC0E SRAM del FM-PAC (0x54 si la hay)
	and a			;83c8
	ret z			;83c9
	call abre_sram		;83ca   ; abre_sram: Pone la SRAM del FM-PAC en la pagina 1 y la abre
	ld de,05600h		;83cd
	ld bc,00010h		;83d0
	ld hl,08441h		;83d3
	ldir		;83d6
	ex de,hl			;83d8
	ld (hl),000h		;83d9
	inc hl			;83db
	ld (hl),002h		;83dc
	inc hl			;83de
	ld b,018h		;83df
L_83E1:
	ld (hl),000h		;83e1
	inc hl			;83e3
	djnz L_83E1		;83e4
	jr cierra_sram		;83e6
abre_sram:		; Pone la SRAM del FM-PAC en la pagina 1 y la abre (0x4D, 0x69) [b02:98F4]
	di			;83e8
	ld a,(0bc0eh)		;83e9   ; 0xBC0E SRAM del FM-PAC (0x54 si la hay)
	and a			;83ec
	ret z			;83ed
	ld a,(0bc0fh)		;83ee   ; 0xBC0F slot de la SRAM del FM-PAC
	ld h,040h		;83f1
	call 00024h		;83f3   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld a,069h		;83f6
	ld (05fffh),a		;83f8
	ld a,04dh		;83fb
	ld (05ffeh),a		;83fd
	ret			;8400
cierra_sram:		; La cierra y vuelve a poner el cartucho en la pagina 1 (y el banco 0, y el de 0xE01C) [b02:990D, la rutina cambia en el disco]
	xor a			;8401
	ld (05ffeh),a		;8402
	ld (05fffh),a		;8405
	ld a,(0bc0bh)		;8408   ; 0xBC0B slot del cartucho (formato ENASLT)
	ld h,040h		;840b
	call 00024h		;840d   ; BIOS ENASLT - Switches to specified slot and page definitively
	ei			;8410
	ret			;8411
carga_partida:		; Si la SRAM tiene la firma, copia 26 bytes de 0x5610 y los reparte (0x8451); A = 0; si no, A = 0xFF [b02:9928]
	ld a,(0bc0eh)		;8412   ; 0xBC0E SRAM del FM-PAC (0x54 si la hay)
	and a			;8415
	jr z,L_843E		;8416
	call abre_sram		;8418   ; abre_sram: Pone la SRAM del FM-PAC en la pagina 1 y la abre
	ld hl,05600h		;841b
	ld de,08441h		;841e
	ld b,010h		;8421
L_8423:
	ld a,(de)			;8423
	cp (hl)			;8424
	jr nz,L_843B		;8425
	inc hl			;8427
	inc de			;8428
	djnz L_8423		;8429
	ld de,0bd70h		;842b   ; 0xBD70 casilla del reloj
	ld bc,0001ah		;842e
	ldir		;8431
	call cierra_sram		;8433   ; cierra_sram: La cierra y vuelve a poner el cartucho en la pagina 1
	call reparte_partida		;8436   ; reparte_partida: Fase, vidas, tanda y vuelta
	xor a			;8439
	ret			;843a
L_843B:
	call cierra_sram		;843b   ; cierra_sram: La cierra y vuelve a poner el cartucho en la pagina 1
L_843E:
	ld a,0ffh		;843e
	ret			;8440

; ----------------------------------------------------------------------
; DATOS firma_sram: La firma de la partida guardada en la SRAM (16 bytes)
;   [b02:9957]
;   0x8441..0x8451  (16 bytes)
DATA_firma_sram:
	defb 020h,051h,055h,049h,04eh,050h,04ch,020h,020h,062h,079h,020h,042h,049h,054h,032h	; 8441   QUINPL  by BIT2

; ======================================================================
; CODIGO 0x8451..0x84aa  (89 bytes)
; ======================================================================


reparte_partida:		; Fase, vidas, tanda y vuelta (4), objetos (10) y puntuacion (12) desde 0xBD70 [b02:9967]
	ld hl,0bd70h		;8451   ; 0xBD70 casilla del reloj
	ld de,0bc10h		;8454   ; 0xBC10 fase (0-0x33)
	ld bc,00004h		;8457
	ldir		;845a
	ld de,0bc20h		;845c   ; 0xBC20 objetos que lleva el jugador (5)
	ld bc,0000ah		;845f
	ldir		;8462
	ld de,0bd00h		;8464   ; 0xBD00 puntuacion en cifras (8)
	ld bc,0000ch		;8467
	ldir		;846a
	ret			;846c
junta_partida:		; La partida en 0xBD70: fase, vidas, tanda y vuelta (0xBC10, 4), objetos (0xBC20, 10) y puntuacion (0xBD00, 12); lo contrario de reparte_partida
	ld de,0bd70h		;846d   ; 0xBD70 casilla del reloj
	ld hl,0bc10h		;8470   ; 0xBC10 fase (0-0x33)
	ld bc,00004h		;8473
	ldir		;8476
	ld hl,0bc20h		;8478   ; 0xBC20 objetos que lleva el jugador (5)
	ld bc,0000ah		;847b
	ldir		;847e
	ld hl,0bd00h		;8480   ; 0xBD00 puntuacion en cifras (8)
	ld bc,0000ch		;8483
	ldir		;8486
	ret			;8488
guarda_partida:		; Guarda la partida en el FM-PAC (b:4B92, al acabar cada fase): junta_partida y, con la SRAM, la firma y los 26 bytes a 0x5600 [b02:999F]
	call junta_partida		;8489   ; junta_partida: Lo contrario
	ld a,(0bc0eh)		;848c   ; 0xBC0E SRAM del FM-PAC (0x54 si la hay)
	and a			;848f
	ret z			;8490
	call abre_sram		;8491   ; abre_sram: Pone la SRAM del FM-PAC en la pagina 1 y la abre
	ld de,05600h		;8494
	ld hl,08441h		;8497
	ld bc,00010h		;849a
	ldir		;849d
	ld hl,0bd70h		;849f   ; 0xBD70 casilla del reloj
	ld bc,0001ah		;84a2
	ldir		;84a5
	jp cierra_sram		;84a7   ; cierra_sram: La cierra y vuelve a poner el cartucho en la pagina 1

; ----------------------------------------------------------------------
; DATOS sin_lectores_84aa: Sin lectores (ni puntero ni lectura medida) detras
;   de guarda_partida
;   0x84aa..0x8500  (86 bytes)
DATA_sin_lectores_84aa:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,000h,020h,0c0h,00ch,00ch	; 84aa  ............ ...
	defb 00ch,008h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,080h,000h,00ch,001h	; 84ba  ................
	defb 005h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,048h,000h,000h,000h,000h	; 84ca  ...........H....
	defb 000h,004h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,010h,000h,001h	; 84da  ................
	defb 004h,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,044h,008h	; 84ea  ..............D.
	defb 004h,001h,000h,000h,000h,000h	; 84fa

; ======================================================================
; CODIGO 0x8500..0x86c5  (453 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== La presentacion de Bit2 =====
; ----------------------------------------------------------------------
presentacion:		; El logotipo de Bit2 en SCREEN 2 con cuatro sprites que vuelan 128 pasos; un boton (A del jugador 1) la salta [b01:7600]
	call 05e1dh		;8500   ; boton_a: A = 0xE600
	jp nz,presentacion_fin		;8503   ; presentacion_fin: H.TIMI = `ret` otra vez
	xor a			;8506   ; fondo y borde 0, tinta 0xFF
	ld (0f3eah),a		;8507   ; 0xF3EA BAKCLR
	ld (0f3ebh),a		;850a   ; 0xF3EB BDRCLR
	ld (0f3dbh),a		;850d
	dec a			;8510
	ld (0f3e9h),a		;8511   ; 0xF3E9 FORCLR
	call 00062h		;8514   ; BIOS CHGCLR - Changes the screen colors
	ld a,002h		;8517   ; SCREEN 2 (CHGMOD con A = 2)
	ld (0fcafh),a		;8519
	call 0005fh		;851c   ; BIOS CHGMOD - Switches to given screen mode
	ld a,00fh		;851f   ; paleta 0x0F
	call 04d23h		;8521   ; pon_paleta: Paleta A de la tabla de b0
	ld hl,00000h		;8524   ; VRAM 0x0000-0x7FFF a 0
	ld bc,08000h		;8527
	xor a			;852a
	call 00056h		;852b   ; BIOS FILVRM - Fills VRAM with value
	ld a,(0f3e0h)		;852e   ; R#1 bit 1: sprites de 16 x 16
	or 002h		;8531
	ld (0f3e0h),a		;8533   ; 0xF3E0 RG1SAV
	ld b,a			;8536
	ld c,001h		;8537
	call 00047h		;8539   ; BIOS WRTVDP - Writes data in the VDP-register
	ld hl,08be0h		;853c   ; los patrones del logotipo (0x8BE0, 0x190 bytes) en los tres tercios
	ld de,00670h		;853f
	ld bc,00190h		;8542
	call 0005ch		;8545   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,08be0h		;8548
	ld de,00e70h		;854b
	ld bc,00190h		;854e
	call 0005ch		;8551   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,08be0h		;8554
	ld de,01670h		;8557
	ld bc,00190h		;855a
	call 0005ch		;855d   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,08d70h		;8560   ; y sus colores (0x8D70) en los tres tercios
	ld de,02670h		;8563
	ld bc,00190h		;8566
	call 0005ch		;8569   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,08d70h		;856c
	ld de,02e70h		;856f
	ld bc,00190h		;8572
	call 0005ch		;8575   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,08d70h		;8578
	ld de,03670h		;857b
	ld bc,00190h		;857e
	call 0005ch		;8581   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,08749h		;8584   ; los patrones de los sprites (0x8749, 128 bytes) a VRAM 0x3800
	ld de,03800h		;8587
	ld bc,00080h		;858a
	call 0005ch		;858d   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld ix,0dc00h		;8590   ; los cuatro sprites de 0xDC00: Y 0xE0, X 0, dibujos 0, 4, 8, 0x0C, colores 0x0A, 0x0B, 0x0F, 4
	ld a,0e0h		;8594
	ld (ix+000h),a		;8596
	ld (ix+010h),a		;8599
	ld (ix+020h),a		;859c
	ld (ix+030h),a		;859f
	ld a,000h		;85a2
	ld (ix+001h),a		;85a4
	ld (ix+011h),a		;85a7
	ld (ix+021h),a		;85aa
	ld (ix+031h),a		;85ad
	ld (ix+002h),000h		;85b0
	ld (ix+012h),004h		;85b4
	ld (ix+022h),008h		;85b8
	ld (ix+032h),00ch		;85bc
	ld (ix+003h),00ah		;85c0
	ld (ix+013h),00bh		;85c4
	ld (ix+023h),00fh		;85c8
	ld (ix+033h),004h		;85cc
	call sprites_presentacion		;85d0   ; sprites_presentacion: Los cuatro sprites de 0xDC00 a la tabla de 0xBC80
	ld hl,086c5h		;85d3   ; el logotipo en la tabla de nombres: 11 filas de 12 (0x86C5) desde la casilla 0x18EA
	ld de,018eah		;85d6
	ld bc,0000ch		;85d9
	call 0005ch		;85dc   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld b,00ah		;85df
L_85E1:
	push bc			;85e1
	ld bc,00020h		;85e2
	add hl,bc			;85e5
	ex de,hl			;85e6
	ld bc,0000ch		;85e7
	call 0005ch		;85ea   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop bc			;85ed
	djnz L_85E1		;85ee
	di			;85f0   ; H.TIMI = jp 0x5560: los mandos en cada cuadro mientras dura
	xor a			;85f1
	ld (0bc17h),a		;85f2   ; 0xBC17 la interrupcion mueve la partida
	ld hl,05560h		;85f5
	ld (0fda0h),hl		;85f8
	ld a,0c3h		;85fb
	ld (0fd9fh),a		;85fd   ; 0xFD9F H.TIMI
	ei			;8600
	call 00044h		;8601   ; BIOS ENASCR - Displays the screen
	call 05e1dh		;8604   ; boton_a: A = 0xE600
	jp nz,presentacion_fin		;8607   ; presentacion_fin: H.TIMI = `ret` otra vez
	call 05e1dh		;860a   ; boton_a: A = 0xE600
	jp nz,presentacion_fin		;860d   ; presentacion_fin: H.TIMI = `ret` otra vez
	ld a,(0002dh)		;8610   ; MSX2 (0x002D): R#8 sin el bit 1 (sprites encendidos)
	and a			;8613
	jr z,presentacion_vuela		;8614
	ld a,(0ffe7h)		;8616   ; 0xFFE7 RG8SAV
	and 0fdh		;8619
	ld (0ffe7h),a		;861b   ; 0xFFE7 RG8SAV
	ld b,a			;861e
	ld c,008h		;861f
	call 00047h		;8621   ; BIOS WRTVDP - Writes data in the VDP-register
presentacion_vuela:		; Cada 3 cuadros, los cuatro sprites se mueven lo que diga el camino (0x87E9, 128 pasos de Y, X) [b01:7724]
	call sprites_presentacion		;8624   ; sprites_presentacion: Los cuatro sprites de 0xDC00 a la tabla de 0xBC80
	call sprites_a_1b00		;8627   ; sprites_a_1b00: Los atributos a la VRAM 0x1B00
L_862A:
	call 05e1dh		;862a   ; boton_a: A = 0xE600
	jp nz,presentacion_fin		;862d   ; presentacion_fin: H.TIMI = `ret` otra vez
	ld a,(0bd90h)		;8630   ; 0xBD90 contador de cuadros 0
	cp 003h		;8633
	jr c,L_862A		;8635
	xor a			;8637
	ld (0bd90h),a		;8638   ; 0xBD90 contador de cuadros 0
	ld hl,087e9h		;863b
	ld a,(ix+006h)		;863e
	add a,a			;8641
	jr nc,L_8645		;8642
	inc h			;8644
L_8645:
	add a,l			;8645   ; HL + A
	jr nc,L_8649		;8646
	inc h			;8648   ; acarreo
L_8649:
	ld l,a			;8649
	ld a,(hl)			;864a
	add a,(ix+000h)		;864b
	ld (ix+000h),a		;864e
	ld (ix+010h),a		;8651
	ld (ix+020h),a		;8654
	ld (ix+030h),a		;8657
	inc hl			;865a
	ld a,(hl)			;865b
	add a,(ix+001h)		;865c
	ld (ix+001h),a		;865f
	ld (ix+011h),a		;8662
	ld (ix+021h),a		;8665
	ld (ix+031h),a		;8668
	call sprites_presentacion		;866b   ; sprites_presentacion: Los cuatro sprites de 0xDC00 a la tabla de 0xBC80
	call sprites_a_1b00		;866e   ; sprites_a_1b00: Los atributos a la VRAM 0x1B00
	inc (ix+006h)		;8671
	ld a,(ix+006h)		;8674
	cp 080h		;8677
	jr c,L_862A		;8679
	ld (ix+002h),000h		;867b   ; al acabar, los dibujos del final y 128 cuadros de espera
	ld (ix+012h),004h		;867f
	ld (ix+022h),008h		;8683
	xor a			;8687
	ld (0bd90h),a		;8688   ; 0xBD90 contador de cuadros 0
presentacion_espera:		; Espera 128 cuadros o el boton [b01:778B]
	call 05e1dh		;868b   ; boton_a: A = 0xE600
	jp nz,presentacion_fin		;868e   ; presentacion_fin: H.TIMI = `ret` otra vez
	ld a,(0bd90h)		;8691   ; 0xBD90 contador de cuadros 0
	cp 080h		;8694
	jr c,presentacion_espera		;8696
	jp presentacion_fin		;8698   ; presentacion_fin: H.TIMI = `ret` otra vez
presentacion_fin:		; H.TIMI = `ret` otra vez [b01:779B]
	di			;869b
	ld a,0c9h		;869c
	ld (0fd9fh),a		;869e   ; 0xFD9F H.TIMI
	ret			;86a1
sprites_presentacion:		; Los cuatro sprites de 0xDC00 a la tabla de 0xBC80 (4 bytes cada uno) [b01:77A2]
	ld hl,0dc00h		;86a2   ; 0xDC00 objetos-sprite (32 x 16 bytes)
	ld de,0bc80h		;86a5   ; 0xBC80 atributos de los sprites
	ld b,004h		;86a8
L_86AA:
	push bc			;86aa
	ld bc,00004h		;86ab   ; Y, X, dibujo y color
	ldir		;86ae
	ld bc,0000ch		;86b0   ; el resto de la ficha (12 bytes)
	add hl,bc			;86b3
	pop bc			;86b4
	djnz L_86AA		;86b5   ; los cuatro
	ret			;86b7
sprites_a_1b00:		; Los atributos a la VRAM 0x1B00 (la de SCREEN 2) [b01:77B8, la rutina cambia en el disco]
	ld hl,0bc80h		;86b8   ; 0xBC80 atributos de los sprites
	ld de,01b00h		;86bb
	ld bc,00010h		;86be
	call 0005ch		;86c1   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ret			;86c4

; ----------------------------------------------------------------------
; DATOS logotipo_nombres: El logotipo: 11 filas de 12 nombres de patron
;   [b01:77C5]
;   0x86c5..0x8749  (132 bytes)
DATA_logotipo_nombres:
	defb 0deh,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0dfh,0dbh,0d1h,0d1h,0d1h	; 86c5  ................
	defb 0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d3h,0dbh,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h	; 86d5  ................
	defb 0d1h,0d1h,0d1h,0d3h,0dbh,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d3h	; 86e5  ................
	defb 0ceh,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0cfh,0ffh,0e0h,0e1h,0e2h	; 86f5  ................
	defb 0e3h,0d2h,0d2h,0d2h,0d2h,0d2h,0d2h,0ddh,0ffh,0e4h,0e5h,0e6h,0e7h,0d2h,0d2h,0d2h	; 8705  ................
	defb 0d2h,0d2h,0d2h,0ddh,0ffh,0e4h,0e9h,0eah,0ebh,0f4h,0f5h,0f6h,0f7h,0d4h,0d5h,0d6h	; 8715  ................
	defb 0ffh,0e4h,0eeh,0eeh,0efh,0f8h,0f9h,0fah,0fbh,0d8h,0d9h,0dah,0ffh,0f0h,0f1h,0f2h	; 8725  ................
	defb 0f3h,0fch,0fdh,0feh,0fbh,0dch,0d2h,0ddh,0e8h,0edh,0edh,0edh,0edh,0edh,0edh,0edh	; 8735  ................
	defb 0edh,0edh,0edh,0ech	; 8745

; ----------------------------------------------------------------------
; DATOS presentacion_sprites: Los dibujos de los sprites de la presentacion (4
;   x 32 bytes) [b01:7849]
;   0x8749..0x87c9  (128 bytes)
DATA_presentacion_sprites:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,040h,040h,030h,03fh,01fh,007h,000h,000h	; 8749  ........@@0?....
	defb 000h,0c0h,030h,038h,018h,01ch,01ch,03ch,03ch,07ch,038h,0f8h,0f0h,0c0h,000h,000h	; 8759  ..08...<<|8.....
	defb 000h,007h,003h,001h,000h,041h,063h,07fh,03eh,03dh,008h,000h,000h,000h,000h,000h	; 8769  .....Ac.>=......
	defb 000h,000h,0c0h,0c0h,060h,0a0h,0a0h,040h,0c0h,080h,000h,000h,000h,000h,000h,000h	; 8779  ....`..@........
	defb 000h,000h,01ch,03eh,03ch,03ah,01ch,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8789  ...><:..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8799  ................
	defb 000h,000h,000h,000h,003h,004h,000h,000h,001h,002h,007h,000h,000h,000h,000h,000h	; 87a9  ................
	defb 000h,000h,000h,000h,080h,040h,040h,080h,000h,000h,0c0h,000h,000h,000h,000h,000h	; 87b9  .....@@.........

; ----------------------------------------------------------------------
; DATOS camino_presentacion: El camino de los sprites: pasos (Y, X con signo)
;   desde 0x87E9 + 2 * (+6); el +6 empieza en negativo, asi que se lee desde
;   0x78C9 (work/cob.json) [b01:78C9]
;   0x87c9..0x88e9  (288 bytes)
DATA_camino_presentacion:
	defb 000h,000h,000h,000h,013h,004h,024h,005h,014h,002h,025h,003h,000h,000h,037h,004h	; 87c9  ......$...%...7.
	defb 000h,000h,000h,000h,072h,004h,074h,005h,000h,000h,000h,000h,000h,000h,077h,007h	; 87d9  ....r.t.......w.
	defb 0a0h,0ffh,000h,0fdh,000h,0fdh,000h,0fdh,000h,0fdh,000h,0fdh,000h,0fdh,000h,0fdh	; 87e9  ................
	defb 000h,0fdh,000h,0fdh,000h,0fdh,000h,0fdh,000h,0fdh,000h,0fdh,000h,0fdh,000h,0fdh	; 87f9  ................
	defb 000h,0fdh,000h,0fdh,000h,0fdh,000h,0fdh,000h,0fdh,000h,0fdh,000h,0fdh,000h,0fdh	; 8809  ................
	defb 000h,0fdh,0fch,0feh,0fch,0feh,0fch,0feh,0fch,0ffh,0fdh,0ffh,0fdh,0ffh,0fdh,0ffh	; 8819  ................
	defb 0feh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,001h,0ffh	; 8829  ................
	defb 001h,0ffh,001h,0ffh,001h,0ffh,002h,0ffh,002h,0ffh,000h,000h,000h,000h,000h,000h	; 8839  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8849  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8859  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8869  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,0ffh,000h,0ffh,001h,001h,0ffh	; 8879  ................
	defb 001h,001h,0ffh,0ffh,000h,0ffh,000h,001h,0ffh,0ffh,001h,001h,000h,001h,000h,0ffh	; 8889  ................
	defb 0ffh,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8899  ................
	defb 0fdh,0feh,0feh,0feh,0ffh,0feh,000h,0feh,000h,0feh,000h,0feh,001h,0feh,002h,0feh	; 88a9  ................
	defb 002h,0feh,003h,0feh,0fdh,0feh,0feh,0feh,0ffh,0feh,000h,0feh,000h,0feh,000h,0feh	; 88b9  ................
	defb 001h,0feh,002h,0feh,002h,0feh,003h,0feh,0fah,0ffh,0fah,0ffh,0fch,0ffh,0fch,0ffh	; 88c9  ................
	defb 0fch,0ffh,0fdh,0ffh,0fdh,0ffh,000h,0ffh,002h,0ffh,003h,0ffh,003h,0ffh,004h,0ffh	; 88d9  ................

; ----------------------------------------------------------------------
; DATOS resto_jefes: Byte a byte (99 %) lo mismo que el modulo jefes en estas
;   direcciones: restos en los sectores 0x34-0x37; y desde 0x8500 lo pisan
;   partida o jefes al empezar la primera fase
;   0x88e9..0x8a7c  (403 bytes)
DATA_resto_jefes:
	defb 061h,08bh,0c3h,044h,08ah,0ddh,0e5h,0ddh,021h,040h,0dch,006h,006h,0c5h,0cdh,00ah	; 88e9  a..D....!@......
	defb 089h,0dah,0b4h,089h,011h,010h,000h,0ddh,019h,0c1h,010h,0f1h,0ddh,0e1h,0c3h,044h	; 88f9  ...............D
	defb 08ah,0fdh,07eh,004h,0feh,001h,028h,04ch,0feh,003h,028h,02fh,0fdh,07eh,00ah,0ddh	; 8909  ..~...(L..(/.~..
	defb 046h,000h,090h,0feh,002h,0dah,0a1h,089h,0feh,00ch,030h,07ch,0fdh,07eh,00bh,0ddh	; 8919  F.........0|.~..
	defb 046h,001h,090h,0feh,008h,038h,004h,0feh,0f8h,038h,06dh,0ddh,07eh,005h,0feh,001h	; 8929  F....8...8m.~...
	defb 020h,05eh,0ddh,07eh,007h,0feh,003h,020h,057h,018h,04bh,0fdh,046h,00ah,0ddh,07eh	; 8939   ^.~... W.K.F..~
	defb 000h,090h,0feh,001h,038h,052h,0feh,002h,038h,050h,0feh,008h,038h,019h,0feh,01ch	; 8949  ....8R..8P..8...
	defb 038h,048h,018h,044h,0fdh,046h,00ah,0ddh,07eh,000h,090h,0feh,001h,038h,039h,0feh	; 8959  8H.D.F..~....89.
	defb 00ch,038h,037h,0feh,018h,030h,031h,0fdh,07eh,00bh,0ddh,046h,001h,090h,0feh,00ch	; 8969  .87..01.~..F....
	defb 038h,004h,0feh,0f4h,038h,022h,0fdh,07eh,007h,0ddh,046h,007h,0b8h,028h,011h,0ddh	; 8979  8...8".~..F..(..
	defb 07eh,005h,0feh,001h,020h,00ah,0ddh,036h,004h,016h,0ddh,036h,006h,000h,037h,0c9h	; 8989  ~... ..6...6..7.
	defb 0ddh,036h,004h,000h,0ddh,036h,000h,0ech,0afh,0c9h,0fdh,07eh,00bh,0ddh,046h,001h	; 8999  .6...6.....~..F.
	defb 090h,0feh,00ch,038h,004h,0feh,0f4h,038h,0efh,018h,0e5h,0c1h,0ddh,0e1h,0fdh,034h	; 89a9  ...8...8.......4
	defb 00fh,03eh,009h,0cdh,0abh,057h,0fdh,036h,005h,004h,0fdh,036h,006h,010h,0fdh,036h	; 89b9  .>...W.6...6...6
	defb 00ch,003h,018h,077h,0feh,003h,020h,031h,0fdh,036h,00ch,000h,0fdh,07eh,004h,0feh	; 89c9  ...w.. 1.6...~..
	defb 001h,028h,004h,0fdh,036h,00ch,001h,0fdh,035h,006h,020h,05fh,0fdh,036h,006h,003h	; 89d9  .(..6...5. _.6..
	defb 0fdh,036h,005h,001h,0fdh,07eh,004h,0feh,002h,020h,050h,0edh,05fh,0e6h,003h,0a7h	; 89e9  .6...~... P._...
	defb 020h,002h,03eh,002h,0fdh,077h,009h,018h,042h,0fdh,035h,006h,020h,03dh,0fdh,036h	; 89f9   .>..w..B.5. =.6
	defb 006h,008h,0fdh,034h,00dh,0fdh,07eh,00dh,0feh,007h,020h,012h,0fdh,036h,005h,001h	; 8a09  ...4..~... ..6..
	defb 0fdh,036h,00dh,000h,0fdh,07eh,00fh,0feh,004h,0cah,06ah,087h,018h,01dh,021h,07ch	; 8a19  .6...~....j...!|
	defb 08ah,0fdh,07eh,004h,0feh,001h,028h,00ah,021h,084h,08ah,0feh,003h,028h,003h,021h	; 8a29  ..~...(.!....(.!
	defb 08ch,08ah,0fdh,07eh,00dh,0cdh,054h,087h,0fdh,077h,00ch,0fdh,07eh,004h,0feh,004h	; 8a39  ...~..T..w..~...
	defb 020h,00eh,021h,0cah,08ah,0fdh,07eh,007h,0a7h,028h,003h,021h,0dah,08ah,018h,013h	; 8a49   .!...~..(.!....
	defb 0fdh,07eh,004h,0feh,001h,020h,00eh,021h,094h,08ah,0fdh,07eh,007h,0a7h,028h,003h	; 8a59  .~... .!...~..(.
	defb 021h,0a0h,08ah,018h,07ch,021h,0ach,08ah,0fdh,07eh,007h,0a7h,028h,0f5h,021h,0b6h	; 8a69  !...|!...~..(.!.
	defb 08ah,018h,0f0h	; 8a79

; ----------------------------------------------------------------------
; DATOS jefe_a_dibujos: Las tablas de dibujos del jefe: parpadeo (0x8A7C,
;   0x8A84, 0x8A8C) y por tipo y direccion (0x8A94-0x8ADA) [b15:7401]
;   0x8a7c..0x8aea  (110 bytes)
DATA_jefe_a_dibujos:
	defb 003h,004h,005h,004h,005h,004h,005h,004h,003h,004h,003h,004h,003h,004h,003h,004h	; 8a7c  ................
	defb 004h,005h,006h,007h,004h,005h,006h,007h,080h,098h,080h,0a0h,088h,0a8h,090h,0b0h	; 8a8c  ................
	defb 088h,098h,090h,0b8h,0c0h,0d8h,0c0h,0e0h,0c8h,0e8h,0d0h,0f0h,0c8h,0d8h,0d0h,0f8h	; 8a9c  ................
	defb 080h,0a0h,080h,0a8h,088h,0a0h,090h,0a0h,098h,0a0h,0c0h,0e0h,0c0h,0e8h,0c8h,0e0h	; 8aac  ................
	defb 0d0h,0e0h,0d8h,0e0h,0b0h,0b8h,0b0h,0b0h,0b8h,0f0h,0f8h,0f0h,0f0h,0f8h,080h,0b8h	; 8abc  ................
	defb 080h,0c0h,088h,0c8h,090h,0b8h,098h,0b8h,0a0h,0b8h,0a8h,0b8h,0b0h,0b8h,0d0h,0e8h	; 8acc  ................
	defb 0d0h,0f0h,0d8h,0f8h,0e0h,0e8h,0a8h,0e8h,0a0h,0e8h,098h,0e8h,0b0h,0e8h	; 8adc  ..............

; ----------------------------------------------------------------------
; DATOS resto_jefes_2: Sigue la copia de jefes: sin lectores
;   0x8aea..0x8be0  (246 bytes)
DATA_resto_jefes_2:
	defb 0fdh,07eh,00ch,087h,0cdh,054h,087h,0fdh,077h,002h,0c6h,004h,0fdh,077h,012h,023h	; 8aea  .~...T..w....w.#
	defb 07eh,0fdh,077h,022h,0c6h,004h,0fdh,077h,032h,0fdh,07eh,00ah,0fdh,077h,000h,0fdh	; 8afa  ~.w"...w2.~..w..
	defb 077h,010h,0c6h,010h,0fdh,077h,020h,0fdh,077h,030h,0fdh,07eh,00bh,0fdh,077h,001h	; 8b0a  w....w .w0.~..w.
	defb 0fdh,077h,011h,0fdh,077h,021h,0fdh,077h,031h,0fdh,07eh,004h,0feh,003h,0c0h,0fdh	; 8b1a  .w..w!.w1.~.....
	defb 07eh,020h,0fdh,077h,040h,0fdh,077h,050h,006h,0f0h,0fdh,07eh,007h,0a7h,020h,002h	; 8b2a  ~ .w@.wP...~.. .
	defb 006h,010h,0fdh,07eh,021h,080h,0fdh,077h,041h,0fdh,077h,051h,021h,0c0h,08ah,0fdh	; 8b3a  ...~!..wA.wQ!...
	defb 07eh,007h,0a7h,028h,003h,021h,0c5h,08ah,0fdh,07eh,00ch,0cdh,054h,087h,0fdh,077h	; 8b4a  ~..(.!...~..T..w
	defb 042h,0c6h,004h,0fdh,077h,052h,0c9h,0fdh,0e5h,0fdh,046h,00ah,0fdh,04eh,00bh,0fdh	; 8b5a  B...wR....F..N..
	defb 066h,007h,0c5h,0fdh,021h,0a0h,0dch,006h,004h,0fdh,07eh,004h,0a7h,028h,00ch,011h	; 8b6a  f...!.....~..(..
	defb 010h,000h,0fdh,019h,010h,0f3h,0c1h,0fdh,0e1h,0afh,0c9h,0fdh,075h,004h,0c1h,0fdh	; 8b7a  ............u...
	defb 070h,000h,0fdh,071h,001h,0fdh,074h,007h,0fdh,0e1h,03eh,00ah,0cdh,0abh,057h,037h	; 8b8a  p..q..t...>...W7
	defb 0c9h,0fdh,07eh,005h,0a7h,020h,026h,0fdh,034h,005h,0fdh,036h,00ah,0afh,0fdh,036h	; 8b9a  ..~.. &.4..6...6
	defb 00bh,0c0h,03eh,005h,0fdh,077h,006h,0fdh,077h,009h,0fdh,036h,008h,003h,03eh,0ech	; 8baa  ..>..w..w..6..>.
	defb 0fdh,077h,040h,0fdh,077h,050h,0fdh,036h,00dh,00ah,0c3h,019h,08dh,0feh,001h,020h	; 8bba  .w@.wP.6.......
	defb 04eh,0cdh,045h,08fh,0fdh,035h,006h,0c2h,07bh,08ch,0fdh,07eh,009h,0fdh,077h,006h	; 8bca  N.E..5..{..~..w.
	defb 0cdh,00eh,08fh,038h,030h,0ddh	; 8bda

; ----------------------------------------------------------------------
; DATOS logotipo_patrones: Los patrones del logotipo (50 de 8 bytes)
;   [b01:7CE0]
;   0x8be0..0x8d70  (400 bytes)
DATA_logotipo_patrones:
	defb 080h,080h,080h,080h,080h,080h,080h,080h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8be0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8bf0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,0f0h,0e0h,0c0h,0c6h,0c6h,0fch,0f8h,0f0h	; 8c10  ................
	defb 0ffh,080h,0c0h,0c0h,0c0h,0c0h,080h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c20  ................
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0e1h,0c3h,0c0h,0c0h,0c0h,0ffh,0ffh,0ffh	; 8c30  ................
	defb 0ffh,0ffh,0c0h,0c0h,0c0h,0ffh,0ffh,0ffh,080h,080h,080h,080h,080h,080h,080h,080h	; 8c40  ................
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c50  ................
	defb 080h,080h,080h,080h,080h,080h,080h,080h,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c60  ................
	defb 080h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0f0h	; 8c70  ................
	defb 0f8h,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,0f8h,0ffh,0ffh,0c0h,0e0h,0f0h,0f8h,0f8h,0fch	; 8c80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,0e0h,0c0h,0c0h,0c0h,0c0h,0c0h,0e0h	; 8c90  ................
	defb 0fch,0fch,0feh,0feh,0feh,0feh,0feh,0fch,0fch,0fch,0feh,0feh,0feh,0feh,0fch,0fch	; 8ca0  ................
	defb 080h,080h,080h,080h,080h,080h,080h,080h,0e0h,0f0h,0fch,0ffh,0ffh,0ffh,0ffh,0ffh	; 8cb0  ................
	defb 0fch,0f8h,0e0h,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0f8h,0f8h,0f0h,0f8h,0fch,0fch,0feh	; 8cc0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8cd0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0feh,0ffh,0ffh,0ffh,0ffh,0feh,0feh	; 8ce0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8cf0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0feh,0fch,0fch,0f8h,0f0h,0e0h,080h,0ffh	; 8d00  ................
	defb 0ffh,0ffh,0c0h,0c0h,0c0h,0c0h,0c1h,0c1h,0ffh,0ffh,0f0h,0fch,0feh,0feh,0e0h,0f0h	; 8d10  ................
	defb 0ffh,0ffh,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0ffh,0ffh,0e0h,0e0h,0e0h,0e0h,0e0h,0feh	; 8d20  ................
	defb 0c1h,0c1h,0c1h,0c0h,0c0h,0c0h,0c0h,0c1h,0f0h,0f0h,0e1h,0feh,0fch,0fch,0feh,0e1h	; 8d30  ................
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh	; 8d40  ................
	defb 0c1h,0c1h,0c1h,0c1h,0c0h,0c0h,0c0h,0c0h,0f0h,0f0h,0f0h,0e0h,0feh,0feh,0fch,0f0h	; 8d50  ................
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,080h,080h,080h,080h,080h,080h,080h,080h	; 8d60  ................

; ----------------------------------------------------------------------
; DATOS logotipo_colores: Sus colores (50 de 8 bytes) y lo que sobra hasta el
;   final del banco [b01:7E70]
;   0x8d70..0x8f00  (400 bytes)
DATA_logotipo_colores:
	defb 032h,032h,032h,032h,054h,054h,054h,054h,020h,020h,020h,020h,040h,040h,040h,040h	; 8d70  2222TTTT    @@@@
	defb 020h,020h,020h,020h,040h,040h,040h,040h,020h,020h,020h,020h,020h,020h,020h,020h	; 8d80      @@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h,020h,020h,020h,020h,020h,020h,020h,020h	; 8d90  @@@@@@@@
	defb 040h,040h,0f0h,0f0h,0f0h,0f0h,0f0h,0f4h,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh	; 8da0  @@......OOOOOOOO
	defb 040h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,040h,030h,020h,020h,020h,020h,020h,020h,020h	; 8db0  @......@0
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,04fh,04fh,04fh,04fh,04fh,040h,040h,040h	; 8dc0  ........OOOOO@@@
	defb 040h,040h,0f4h,0f4h,0f4h,040h,040h,040h,032h,032h,032h,032h,032h,032h,032h,032h	; 8dd0  @@...@@@22222222
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,040h,040h,040h,040h,040h,040h,040h,040h	; 8de0  ........@@@@@@@@
	defb 003h,032h,032h,032h,032h,032h,032h,032h,030h,020h,020h,020h,020h,020h,020h,020h	; 8df0  .22222220
	defb 047h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,074h,074h	; 8e00  Gppppppppppppptt
	defb 074h,070h,070h,070h,070h,070h,047h,047h,040h,040h,074h,074h,074h,074h,074h,074h	; 8e10  tpppppGG@@tttttt
	defb 070h,070h,070h,070h,070h,070h,070h,070h,074h,074h,074h,074h,074h,074h,074h,074h	; 8e20  pppppppptttttttt
	defb 047h,047h,047h,047h,047h,047h,047h,047h,074h,074h,074h,074h,074h,074h,074h,074h	; 8e30  GGGGGGGGtttttttt
	defb 054h,054h,054h,054h,054h,054h,054h,004h,074h,074h,074h,070h,070h,070h,070h,070h	; 8e40  TTTTTTT.tttppppp
	defb 047h,047h,047h,070h,070h,070h,070h,070h,074h,074h,074h,074h,074h,074h,074h,074h	; 8e50  GGGppppptttttttt
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; 8e60  @@@@@@@@@@@@@@@@
	defb 070h,070h,070h,070h,070h,070h,070h,070h,074h,074h,070h,070h,070h,070h,074h,074h	; 8e70  ppppppppttpppptt
	defb 070h,070h,070h,070h,070h,070h,070h,047h,070h,070h,070h,070h,070h,070h,070h,070h	; 8e80  pppppppGpppppppp
	defb 070h,070h,070h,070h,070h,070h,070h,074h,074h,074h,074h,074h,074h,074h,074h,040h	; 8e90  ppppppptttttttt@
	defb 040h,040h,04fh,04fh,04fh,04fh,04fh,04fh,040h,040h,0f4h,0f4h,0f4h,0f4h,04fh,04fh	; 8ea0  @@OOOOOO@@....OO
	defb 040h,040h,04fh,04fh,04fh,04fh,04fh,04fh,040h,040h,04fh,04fh,04fh,04fh,04fh,04fh	; 8eb0  @@OOOOOO@@OOOOOO
	defb 04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,0f4h,0f4h,0f4h,0f4h,04fh	; 8ec0  OOOOOOOOOOO....O
	defb 04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh	; 8ed0  OOOOOOOOOOOOOOOO
	defb 04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,0f4h,0f4h,0f4h,0f4h	; 8ee0  OOOOOOOOOOOO....
	defb 04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,054h,054h,054h,054h,054h,054h,054h,054h	; 8ef0  OOOOOOOOTTTTTTTT

; ----------------------------------------------------------------------
; DATOS resto_jefes_3: Sigue la copia de jefes (100 %): sin lectores
;   0x8f00..0x9000  (256 bytes)
DATA_resto_jefes_3:
	defb 002h,002h,002h,002h,003h,003h,003h,003h,003h,003h,004h,004h,004h,004h,006h,001h	; 8f00  ................
	defb 0fdh,07eh,007h,0a7h,020h,002h,006h,0ffh,0fdh,07eh,00bh,0feh,010h,038h,00ah,0feh	; 8f10  .~.. ....~...8..
	defb 0e0h,030h,010h,080h,0fdh,077h,00bh,0afh,0c9h,0fdh,036h,00bh,010h,0fdh,036h,007h	; 8f20  .0...w....6...6.
	defb 0ffh,037h,0c9h,0fdh,036h,00bh,0dfh,0fdh,036h,007h,000h,037h,0c9h,011h,0d8h,0f8h	; 8f30  .7..6...6..7....
	defb 021h,0f8h,008h,018h,006h,011h,0e8h,0f8h,021h,0e8h,008h,0ddh,046h,00ah,0ddh,04eh	; 8f40  !.......!...F..N
	defb 00bh,03ah,035h,0bdh,0a7h,028h,006h,0ddh,046h,02ah,0ddh,04eh,02bh,0fdh,07eh,00ah	; 8f50  .:5..(..F*.N+.~.
	defb 090h,0bbh,0d8h,0bah,0d0h,0fdh,07eh,00bh,091h,0bch,038h,002h,0bdh,0d8h,03eh,001h	; 8f60  ......~...8...>.
	defb 032h,06bh,0bdh,0c9h,03ah,040h,0bdh,0feh,008h,0d2h,05bh,087h,0fdh,07eh,005h,0a7h	; 8f70  2k..:@....[..~..
	defb 020h,010h,0fdh,034h,005h,0edh,05fh,0e6h,003h,0feh,003h,020h,002h,03eh,002h,0fdh	; 8f80   ..4.._.... .>..
	defb 077h,00eh,0feh,001h,0c2h,0ceh,08fh,021h,0c1h,091h,0fdh,07eh,006h,0feh,020h,038h	; 8f90  w......!...~.. 8
	defb 01eh,0fdh,07eh,000h,0feh,0b2h,038h,00dh,0fdh,036h,000h,0b2h,0fdh,034h,005h,0fdh	; 8fa0  ..~...8..6...4..
	defb 036h,006h,000h,018h,019h,0fdh,07eh,000h,0c6h,004h,0fdh,077h,000h,018h,00fh,0cdh	; 8fb0  6.....~....w....
	defb 054h,087h,0fdh,046h,000h,080h,0fdh,077h,000h,0fdh,034h,006h,018h,000h,03ah,092h	; 8fc0  T..F...w..4...:.
	defb 0bdh,0e6h,010h,0cbh,03fh,0c6h,0e0h,0fdh,077h,002h,0fdh,07eh,005h,0c3h,030h,090h	; 8fd0  ....?...w..~..0.
	defb 0fdh,07eh,005h,0a7h,020h,00eh,0fdh,07eh,000h,0d6h,008h,0fdh,077h,000h,0fdh,036h	; 8fe0  .~.. ..~....w..6
	defb 00eh,001h,018h,024h,0fdh,034h,006h,0fdh,07eh,006h,0feh,030h,038h,004h,0afh,0fdh	; 8ff0  ...$.4..~..08...
