; ==========================================================================
; QUINPL - Bit2 (1988) - MSX2 - MegaROM de 256 KB (ASCII 8 KB) - banco 03
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a000


; ----------------------------------------------------------------------
; DATOS instruccion_partida: El final de `ld a,(iy+3)` (FD 7E 03) que empieza
;   en b02:9FFF: la flecha de la pausa sigue aqui
;   0xa000..0xa002  (2 bytes)
DATA_instruccion_partida:
	defb 07eh,003h	; a000

; ======================================================================
; CODIGO 0xa002..0xa066  (100 bytes)
; ======================================================================


flecha_sigue:		; La flecha de la pausa (viene de b02:9FFE)
	and a			;a002   ; en la fila de abajo y moviendo a la izquierda desde la columna 1: sube (b02:9FD8) y va al final
	jr z,flecha_der_mas		;a003
	ld a,b			;a005
	cp 001h		;a006
	jr nz,flecha_der_mas		;a008
	call 09fd8h		;a00a   ; b02 flecha_arriba: Arriba
	call flecha_izquierda		;a00d   ; flecha_izquierda: Izquierda
	jr flecha_hecha		;a010
flecha_der_mas:		; Columna + 1: 40 puntos a la derecha
	inc (iy+007h)		;a012
	ld a,(iy+001h)		;a015
	add a,028h		;a018
	ld (iy+001h),a		;a01a
	jr flecha_hecha		;a01d
flecha_abajo:		; Abajo: de la fila 0 a la 1 (24 puntos mas abajo), salvo desde la columna 2
	ld a,(iy+003h)		;a01f   ; ya en la fila 1
	and a			;a022
	jr nz,$-78		;a023
	ld a,(iy+007h)		;a025   ; desde la columna 2 no se baja
	cp 002h		;a028
	jr z,$-85		;a02a
	ld (iy+003h),003h		;a02c   ; fila 1 (en +3 vale 3)
	ld a,(iy+000h)		;a030   ; 24 puntos mas abajo
	add a,018h		;a033
	ld (iy+000h),a		;a035
	jr flecha_hecha		;a038
flecha_izquierda:		; Izquierda: columna - 1; desde la 0 de la fila 1 pasa al final de la 0
	ld a,(iy+007h)		;a03a
	and a			;a03d
	jr nz,flecha_izq_menos		;a03e
	ld a,(iy+003h)		;a040
	and a			;a043
	jr nz,L_A04E		;a044
	call 09fech		;a046   ; b02 flecha_derecha: Derecha
	call flecha_abajo		;a049   ; flecha_abajo: Abajo
	jr flecha_hecha		;a04c
L_A04E:
	call 09fd8h		;a04e   ; b02 flecha_arriba: Arriba
	call 09fech		;a051   ; b02 flecha_derecha: Derecha
	call 09fech		;a054   ; b02 flecha_derecha: Derecha
	jr flecha_hecha		;a057
flecha_izq_menos:		; 40 puntos a la izquierda
	dec (iy+007h)		;a059
	ld a,(iy+001h)		;a05c
	sub 028h		;a05f
	ld (iy+001h),a		;a061
flecha_hecha:		; A = 0
	xor a			;a064
	ret			;a065

; ----------------------------------------------------------------------
; DATOS relleno_a066: Diez bytes sin lectores entre la flecha y el tablero
;   0xa066..0xa070  (10 bytes)
DATA_relleno_a066:
	defb 028h,0fdh,077h,001h,0afh,0c9h,036h,003h,003h,0fdh	; a066  (.w...6...

; ======================================================================
; CODIGO 0xa070..0xa0bc  (76 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== El tablero: enemigos, objetos y cosas =====
; ----------------------------------------------------------------------
tablero:		; Un cuadro del tablero: los 16 enemigos de 0xCC00, las 4 cosas de 0xE7A0 y los 16 objetos de 0xE900 (en fase de jefe, el jefe)
	ld a,(0e234h)		;a070   ; 0xE234 fase especial
	and a			;a073
	jp nz,jefe		;a074   ; jefe: Fase de jefe
	ld iy,0cc00h		;a077   ; cada enemigo con tipo (+4): su rutina de b03:A0BC
	ld b,010h		;a07b
L_A07D:
	push bc			;a07d
	ld a,(iy+004h)		;a07e
	and a			;a081
	jr nz,enemigo_uno		;a082
L_A084:
	ld de,00020h		;a084   ; fichas de 32 bytes
	add iy,de		;a087   ; la siguiente
	pop bc			;a089
	djnz L_A07D		;a08a
cosas:		; Las cuatro cosas de 0xE7A0 (16 bytes), con la misma tabla
	ld iy,0e7a0h		;a08c
	ld b,004h		;a090
L_A092:
	push bc			;a092
	ld a,(iy+004h)		;a093
	and a			;a096
	jr nz,cosa_una		;a097
L_A099:
	ld de,00010h		;a099   ; fichas de 16 bytes
	add iy,de		;a09c   ; la siguiente
	pop bc			;a09e
	djnz L_A092		;a09f
	jp objetos		;a0a1   ; objetos: Los 16 objetos de 0xE900
enemigo_uno:		; Un enemigo
	call despacha_enemigo		;a0a4   ; despacha_enemigo: Salta a la rutina del tipo A
	jr L_A084		;a0a7
cosa_una:		; Una cosa
	call despacha_enemigo		;a0a9   ; despacha_enemigo: Salta a la rutina del tipo A
	jr L_A099		;a0ac
despacha_enemigo:		; Salta a la rutina del tipo A (b03:A0BC); los tipos 0x18-0x1E del jefe estan en el banco 0x15
	ld hl,0a0bch		;a0ae
	add a,a			;a0b1   ; x2: palabras
	add a,l			;a0b2   ; HL + A
	jr nc,L_A0B6		;a0b3
	inc h			;a0b5
L_A0B6:
	ld l,a			;a0b6   ; la palabra de la tabla
	ld e,(hl)			;a0b7
	inc hl			;a0b8
	ld d,(hl)			;a0b9
	ex de,hl			;a0ba   ; y alli
	jp (hl)			;a0bb

; ----------------------------------------------------------------------
; DATOS rutinas_enemigos: Las 31 rutinas de los tipos de enemigo y cosa
;   (0x18-0x1C y 0x1E: banco 0x15 en 0x6000)
;   0xa0bc..0xa0fa  (62 bytes)
DATA_rutinas_enemigos:
	defw 0a77ch	; a0bc  -> rodador
	defw 0a77ch	; a0be  -> rodador
	defw 0a77ch	; a0c0  -> rodador
	defw 0a77ch	; a0c2  -> rodador
	defw 0aca8h	; a0c4  -> rebotador
	defw 0ae04h	; a0c6  -> trepador
	defw 0a77ch	; a0c8  -> rodador
	defw 0a77ch	; a0ca  -> rodador
	defw 0a77ch	; a0cc  -> rodador
	defw 0a77ch	; a0ce  -> rodador
	defw 0a77ch	; a0d0  -> rodador
	defw 0a77ch	; a0d2  -> rodador
	defw 0a77ch	; a0d4  -> rodador
	defw 0a77ch	; a0d6  -> rodador
	defw 0a4efh	; a0d8  -> volador_arriba
	defw 0a4efh	; a0da  -> volador_arriba
	defw 0a258h	; a0dc  -> andador
	defw 0b2ech	; a0de  -> aturdido
	defw 0a258h	; a0e0  -> andador
	defw 0a258h	; a0e2  -> andador
	defw 0a5aah	; a0e4  -> volador_lado
	defw 0ae04h	; a0e6  -> trepador
	defw 0b578h	; a0e8  -> revive
	defw 0b6ffh	; a0ea  -> bala_vuela
	defw 07997h	; a0ec
	defw 07997h	; a0ee
	defw 07965h	; a0f0
	defw 078f9h	; a0f2
	defw 07997h	; a0f4
	defw 0b43bh	; a0f6  -> cosa_1d
	defw 07f5ah	; a0f8

; ======================================================================
; CODIGO 0xa0fa..0xa125  (43 bytes)
; ======================================================================


objetos:		; Los 16 objetos de 0xE900: su rutina de b03:A125 segun el tipo; luego la cosa que aparece al azar
	ld iy,0e900h		;a0fa   ; 0xE900 objetos (16 x 16 bytes)
	ld b,010h		;a0fe
L_A100:
	push bc			;a100
	ld a,(iy+004h)		;a101
	and a			;a104
	jr nz,L_A112		;a105
L_A107:
	ld de,00010h		;a107   ; fichas de 16 bytes
	add iy,de		;a10a   ; la siguiente
	pop bc			;a10c
	djnz L_A100		;a10d
	jp aparece_cosa		;a10f   ; aparece_cosa: Fuera de jefe, contrarreloj, traje 2 y segunda vuelta
L_A112:
	call despacha_objeto		;a112   ; despacha_objeto: Salta a la rutina del objeto de tipo A
	jr L_A107		;a115
despacha_objeto:		; Salta a la rutina del objeto de tipo A (b03:A125)
	ld hl,0a125h		;a117
	add a,a			;a11a   ; x2: palabras
	add a,l			;a11b   ; HL + A
	jr nc,L_A11F		;a11c
	inc h			;a11e
L_A11F:
	ld l,a			;a11f   ; la palabra de la tabla
	ld e,(hl)			;a120
	inc hl			;a121
	ld d,(hl)			;a122
	ex de,hl			;a123   ; y alli
	jp (hl)			;a124

; ----------------------------------------------------------------------
; DATOS rutinas_objetos: Las 17 rutinas de los tipos de objeto
;   0xa125..0xa147  (34 bytes)
DATA_rutinas_objetos:
	defw 0b8a9h	; a125  -> puerta
	defw 0b8a9h	; a127  -> puerta
	defw 0bb81h	; a129  -> salida
	defw 0bc26h	; a12b  -> objeto_cogible
	defw 0bc26h	; a12d  -> objeto_cogible
	defw 0bc26h	; a12f  -> objeto_cogible
	defw 0bc26h	; a131  -> objeto_cogible
	defw 0bc26h	; a133  -> objeto_cogible
	defw 0bc26h	; a135  -> objeto_cogible
	defw 0be3eh	; a137  -> nido
	defw 0bed1h	; a139  -> pinchos
	defw 0bf3eh	; a13b  -> entrada_bonus
	defw 0bc26h	; a13d  -> objeto_cogible
	defw 0bc26h	; a13f  -> objeto_cogible
	defw 0bc26h	; a141  -> objeto_cogible
	defw 0b8a9h	; a143  -> puerta
	defw 0bfd6h	; a145  -> objeto_nada

; ======================================================================
; CODIGO 0xa147..0xa17f  (56 bytes)
; ======================================================================


jefe:		; Fase de jefe: banco 0x15 en 0x6000 y las piezas del jefe de 0xE7E0 y 0xE840 (b03:A17F); luego las cosas
	ld a,015h		;a147
	ld (0e01ch),a		;a149   ; 0xE01C banco puesto en 0x6000
	ld (06800h),a		;a14c   ; mapper: ventana 0x6000
	ld iy,0e7e0h		;a14f
	ld a,(iy+004h)		;a153
	and a			;a156
	jr z,L_A15C		;a157
	call despacha_jefe		;a159   ; despacha_jefe: Salta a la rutina de la pieza de jefe de tipo
L_A15C:
	ld de,00060h		;a15c
	add iy,de		;a15f
	ld a,(iy+004h)		;a161
	and a			;a164
	jp z,cosas		;a165   ; cosas: Las cuatro cosas de 0xE7A0
	call despacha_jefe		;a168   ; despacha_jefe: Salta a la rutina de la pieza de jefe de tipo
	jp cosas		;a16b   ; cosas: Las cuatro cosas de 0xE7A0
despacha_jefe:		; Salta a la rutina de la pieza de jefe de tipo (+4) (b03:A17F, banco 0x15)
	ld hl,0a17fh		;a16e
	ld a,(iy+004h)		;a171
	add a,a			;a174   ; x2: palabras
	add a,l			;a175   ; HL + A
	jr nc,L_A179		;a176
	inc h			;a178
L_A179:
	ld l,a			;a179   ; la palabra de la tabla
	ld e,(hl)			;a17a
	inc hl			;a17b
	ld d,(hl)			;a17c
	ex de,hl			;a17d   ; y alli (banco 0x15)
	jp (hl)			;a17e

; ----------------------------------------------------------------------
; DATOS rutinas_jefe: Las 8 rutinas de las piezas de los jefes, en el banco
;   0x15
;   0xa17f..0xa18f  (16 bytes)
DATA_rutinas_jefe:
	defw 07127h	; a17f
	defw 07127h	; a181
	defw 07520h	; a183
	defw 07127h	; a185
	defw 07127h	; a187
	defw 076f4h	; a189
	defw 07b96h	; a18b
	defw 07b96h	; a18d

; ======================================================================
; CODIGO 0xa18f..0xa717  (1416 bytes)
; ======================================================================


aparece_cosa:		; Fuera de jefe, contrarreloj, traje 2 y segunda vuelta: cada 0x32-0x51 segundos (0xE243, al azar) sale una cosa 0x1D en 0xE7A0
	ld a,(0e234h)		;a18f   ; 0xE234 fase especial
	and a			;a192
	ret nz			;a193
	ld a,(0e019h)		;a194   ; 0xE019 fase de bonificacion (contrarreloj)
	and a			;a197
	ret nz			;a198
	ld a,(0e025h)		;a199   ; 0xE025 traje de los jugadores (0-2)
	cp 002h		;a19c
	ret z			;a19e
	ld a,(0e013h)		;a19f   ; 0xE013 segunda vuelta
	and a			;a1a2
	ret nz			;a1a3
	ld a,(0e242h)		;a1a4   ; 0xE242 cuenta los cuadros del segundo (60)
	inc a			;a1a7
	ld (0e242h),a		;a1a8   ; 0xE242 cuadros del segundo (cosas)
	cp 03ch		;a1ab
	ret c			;a1ad
	xor a			;a1ae
	ld (0e242h),a		;a1af   ; 0xE242 cuadros del segundo (cosas)
	ld a,(0e244h)		;a1b2   ; 0xE244 segundos desde la ultima cosa o marca
	inc a			;a1b5
	ld (0e244h),a		;a1b6   ; 0xE244 segundos desde la ultima cosa o marca
	ld a,(0e243h)		;a1b9   ; 0xE243 segundos para la cosa siguiente (al azar)
	dec a			;a1bc
	ld (0e243h),a		;a1bd   ; 0xE243 segundos para la cosa siguiente (al azar)
	ret nz			;a1c0
	ld a,r		;a1c1   ; al azar (el registro R)
	and 01fh		;a1c3
	add a,032h		;a1c5
	ld (0e243h),a		;a1c7   ; 0xE243 segundos para la cosa siguiente (al azar)
	ld iy,0e7a0h		;a1ca
	ld b,004h		;a1ce
L_A1D0:
	ld a,(iy+004h)		;a1d0
	and a			;a1d3
	jr z,cosa_nueva		;a1d4
	ld de,00010h		;a1d6   ; fichas de 16 bytes
	add iy,de		;a1d9   ; la siguiente
	djnz L_A1D0		;a1db
	ret			;a1dd
cosa_nueva:		; Hueco libre: tipo 0x1D
	ld (iy+004h),01dh		;a1de
	xor a			;a1e2
	ld (0e244h),a		;a1e3   ; 0xE244 segundos desde la ultima cosa o marca
	ret			;a1e6
borra_cosa:		; Borra la ficha de 16 bytes IY y quita su sprite
	push iy		;a1e7
	pop hl			;a1e9   ; HL = la ficha
	ld b,010h		;a1ea
L_A1EC:
	ld (hl),000h		;a1ec
	inc hl			;a1ee
	djnz L_A1EC		;a1ef
	ld (iy+000h),0ech		;a1f1   ; +0x00 Y del sprite
	ret			;a1f5
enemigo_a_jefe:		; Borra la ficha IY (32 bytes, sus dos sprites fuera) y copia esa ficha ya borrada al hueco de su numero (+0x0F) en 0xE7E0: quedan vacias las dos (el nombre viene de donde lo llaman: sale_de_pantalla y aturdido_fin)
	ld a,(iy+00fh)		;a1f6   ; +0x0F numero
	rrca			;a1f9
	rrca			;a1fa
	rrca			;a1fb
	ld b,a			;a1fc
	and 0e0h		;a1fd
	ld e,a			;a1ff
	ld a,b			;a200
	and 003h		;a201
	ld d,a			;a203
	ld hl,0e7e0h		;a204
	add hl,de			;a207
	push hl			;a208
	push iy		;a209
	pop hl			;a20b   ; HL = la ficha
	push hl			;a20c
	ld b,020h		;a20d
L_A20F:
	ld (hl),000h		;a20f
	inc hl			;a211
	djnz L_A20F		;a212
	ld (iy+000h),0ech		;a214   ; +0x00 Y del sprite
	ld (iy+010h),0ech		;a218   ; +0x10 Y del segundo sprite
	pop hl			;a21c
	pop de			;a21d
	ld bc,00020h		;a21e
	ldir		;a221
	ret			;a223
borra_hueco_jefe:		; Borra el hueco del jefe del numero de IY
	push iy		;a224   ; el hueco: numero (+0x0F) * 32 desde 0xE7E0
	ld a,(iy+00fh)		;a226   ; +0x0F numero
	rrca			;a229
	rrca			;a22a
	rrca			;a22b
	ld b,a			;a22c
	and 0e0h		;a22d   ; bits 0-2 x 32 en E
	ld e,a			;a22f
	ld a,b			;a230
	and 003h		;a231   ; bit 3 en D (256 mas)
	ld d,a			;a233
	ld hl,0e7e0h		;a234
	add hl,de			;a237
	push hl			;a238
	pop iy		;a239
	ld b,020h		;a23b
L_A23D:
	ld (hl),000h		;a23d
	inc hl			;a23f
	djnz L_A23D		;a240
	ld (iy+000h),0ech		;a242   ; +0x00 Y del sprite
	ld (iy+010h),0ech		;a246   ; +0x10 Y del segundo sprite
	pop iy		;a24a
	ret			;a24c
borra_ficha:		; Borra los 16 bytes de IY
	push iy		;a24d
	pop hl			;a24f   ; HL = la ficha
	ld b,010h		;a250
L_A252:
	ld (hl),000h		;a252
	inc hl			;a254
	djnz L_A252		;a255
	ret			;a257

; ----------------------------------------------------------------------
; ===== Los enemigos que andan =====
; ----------------------------------------------------------------------
andador:		; Enemigo que anda por el suelo y cae (tipos 0x10, 0x12, 0x13): estado 0 nace, 1 espera, 2 anda, 3 cae
	ld a,(iy+005h)		;a258   ; +0x05 estado
	and a			;a25b
	jr nz,andador_espera		;a25c
	call entra_en_vista		;a25e   ; b03:AAA2 lo pone en su sitio; espera 3 cuadros y otros 0x10-0x2F al azar (+0x1D)
	ret c			;a261
	ld a,003h		;a262
	ld (iy+006h),a		;a264   ; +0x06 cuadros
	ld (iy+009h),a		;a267   ; +0x09 cuadros (recarga)
	ld a,r		;a26a   ; al azar (el registro R)
	and 01fh		;a26c
	add a,010h		;a26e
	ld (iy+01dh),a		;a270   ; +0x1D espera al azar
	call dibujo_de_tipo		;a273   ; dibujo_de_tipo: El dibujo base del tipo
	jp sprite_en_sitio		;a276   ; sprite_en_sitio: El sprite
andador_espera:		; Estado 1: espera (b03:AAEA) y vuelve a nacer
	cp 001h		;a279
	jr nz,andador_anda		;a27b
	call sigue_en_vista		;a27d   ; sigue_en_vista: Sigue en la vista
	ret nc			;a280
	ld (iy+005h),000h		;a281   ; +0x05 estado
	ret			;a285
andador_anda:		; Estado 2: si debajo no hay pared (casilla 0x10 mas abajo < 0x50) ni tiro que pisar, a caer
	cp 002h		;a286
	jp nz,andador_cae		;a288   ; andador_cae: Estado 3
	ld bc,01008h		;a28b
	call casilla_enemigo		;a28e   ; casilla_enemigo: La casilla del mapa en
	cp 050h		;a291   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_A2A5		;a293
	call hay_andador_debajo		;a295   ; hay_andador_debajo: Hay un andador
	jr nc,L_A2A5		;a298
	ld a,(iy+00ah)		;a29a   ; +0x0A Y
	cp 0c8h		;a29d
	jr nc,L_A2A5		;a29f
	ld (iy+005h),003h		;a2a1   ; +0x05 estado
L_A2A5:
	call sigue_en_vista		;a2a5   ; b03:AAEA lo mueve; si choca con el jugador, b03:AA2F
	jp c,sale_de_pantalla		;a2a8   ; sale_de_pantalla: Fuera de la vista
	ld a,(iy+004h)		;a2ab   ; el 0x10 mira al jugador; los demas solo andan
	cp 010h		;a2ae
	jr z,mira_jugador		;a2b0
andador_dibujo:		; Dibujo base + paso (0xE643) y el de abajo + 4
	ld b,(iy+00eh)		;a2b2   ; +0x0E dibujo base
	ld a,(0e643h)		;a2b5
	and 030h		;a2b8
	rrca			;a2ba
	add a,b			;a2bb
	ld (iy+002h),a		;a2bc   ; +0x02 dibujo
	add a,004h		;a2bf
	ld (iy+012h),a		;a2c1   ; +0x12 dibujo del segundo
L_A2C4:
	jp sprite_en_sitio		;a2c4   ; sprite_en_sitio: El sprite
mira_jugador:		; El tipo 0x10: cada pocos cuadros mira si el jugador esta a su altura (12 puntos) y se vuelve hacia el
	ld a,(iy+005h)		;a2c7   ; +0x05 estado
	cp 003h		;a2ca
	jr z,andador_dibujo		;a2cc
	dec (iy+006h)		;a2ce   ; +0x06 cuadros
	jr z,L_A2DB		;a2d1
	ld a,(iy+008h)		;a2d3   ; +0x08 persigue
	and a			;a2d6
	jr z,no_persigue		;a2d7
	jr persigue		;a2d9
L_A2DB:
	ld a,(iy+009h)		;a2db   ; +0x09 cuadros (recarga)
	ld (iy+006h),a		;a2de   ; +0x06 cuadros
	ld a,(iy+002h)		;a2e1   ; +0x02 dibujo
	cp 0c0h		;a2e4
	jr z,no_persigue		;a2e6
	ld a,(ix+000h)		;a2e8   ; +0x00 Y del sprite de arriba
	ld b,(iy+00ah)		;a2eb   ; +0x0A Y
	sub b			;a2ee
	cp 00ch		;a2ef
	jr c,persigue		;a2f1
	cp 0f4h		;a2f3
	jr c,no_persigue		;a2f5
persigue:		; Se vuelve hacia el jugador: dibujo 0xD0 a la derecha, 0xD8 a la izquierda
	ld (iy+008h),001h		;a2f7   ; +0x08 persigue
	ld a,(ix+001h)		;a2fb   ; +0x01 X
	ld b,(iy+00bh)		;a2fe   ; +0x0B X
	sub b			;a301
	jr nc,L_A30C		;a302
	ld (iy+007h),000h		;a304   ; +0x07 direccion (0 der, 0xFF izq)
	ld a,0d0h		;a308
	jr L_A32F		;a30a
L_A30C:
	ld (iy+007h),0ffh		;a30c   ; +0x07 direccion (0 der, 0xFF izq)
	ld a,0d8h		;a310
	jr L_A32F		;a312
no_persigue:		; Anda normal; dibujos 0xC8-0xCF
	ld (iy+008h),000h		;a314   ; +0x08 persigue
	ld a,(0e643h)		;a318
	and 020h		;a31b
	rrca			;a31d
	rrca			;a31e
	add a,(iy+00eh)		;a31f   ; +0x0E dibujo base
	ld b,a			;a322
	ld a,(iy+002h)		;a323   ; +0x02 dibujo
	cp 0d0h		;a326
	ld a,b			;a328
	jr c,L_A32F		;a329
	cp 0c8h		;a32b
	jr nz,L_A2C4		;a32d
L_A32F:
	ld (iy+002h),a		;a32f   ; +0x02 dibujo
	add a,004h		;a332
	ld (iy+012h),a		;a334   ; +0x12 dibujo del segundo
	jr L_A2C4		;a337
andador_cae:		; Estado 3: cae un punto cada +9 cuadros (cada 8 puntos una fila menos) hasta tocar suelo
	dec (iy+006h)		;a339   ; +0x06 cuadros
	jp nz,L_A2A5		;a33c
	ld a,(iy+009h)		;a33f   ; +0x09 cuadros (recarga)
	ld (iy+006h),a		;a342   ; +0x06 cuadros
	inc (iy+00ah)		;a345   ; +0x0A Y
	inc (iy+00dh)		;a348   ; +0x0D lineas en la fila
	ld a,(iy+00dh)		;a34b   ; +0x0D lineas en la fila
	cp 008h		;a34e
	jr c,L_A359		;a350
	ld (iy+00dh),000h		;a352   ; +0x0D lineas en la fila
	dec (iy+00ch)		;a356   ; +0x0C fila en el mapa
L_A359:
	ld bc,01008h		;a359
	call casilla_enemigo		;a35c   ; casilla_enemigo: La casilla del mapa en
	cp 050h		;a35f   ; pared? (las casillas de 0x50 en adelante)
	jr nc,andador_suelo		;a361
	call hay_andador_debajo		;a363   ; hay_andador_debajo: Hay un andador
	jp nc,andador_suelo		;a366   ; andador_suelo: Al suelo
	ld a,(iy+00ah)		;a369   ; +0x0A Y
	cp 0d4h		;a36c
	jp nc,andador_suelo		;a36e   ; andador_suelo: Al suelo
	jp L_A2A5		;a371
andador_suelo:		; Al suelo: a andar
	ld (iy+005h),002h		;a374   ; +0x05 estado
	jp L_A2A5		;a378
tiros_contra_enemigo:		; Algun tiro de 0xE740 toca al enemigo (b03:B875)? se vuelve tipo 0x17 (rebota) y sonido 6
	push ix		;a37b
	ld de,00010h		;a37d
	ld b,006h		;a380
	ld ix,0e740h		;a382   ; 0xE740 objetos del tablero
L_A386:
	push de			;a386
	push bc			;a387
	call tiro_toca		;a388   ; tiro_toca: El tiro IX
	pop bc			;a38b
	pop de			;a38c
	jr c,L_A396		;a38d
	add ix,de		;a38f
	djnz L_A386		;a391
	pop ix		;a393
	ret			;a395
L_A396:
	ld (ix+006h),000h		;a396   ; +0x06 salto (0 no, 1 sube, 2 baja)
	ld (ix+004h),017h		;a39a
	ld a,006h		;a39e
	call 05868h		;a3a0   ; pide_sonido: Efecto A
	pop ix		;a3a3
	ret			;a3a5
golpe_al_enemigo:		; Algun tiro le da (b03:A3FA)? Cy: el enemigo queda tipo 0x11 (aturdido; el tipo de antes en +0x1E), 50 puntos; Z: el tiro se pierde
	push ix		;a3a6
	ld de,00010h		;a3a8
	ld b,006h		;a3ab
	ld ix,0e740h		;a3ad   ; 0xE740 objetos del tablero
L_A3B1:
	push de			;a3b1   ; cada tiro
	push bc			;a3b2
	call tiro_da		;a3b3   ; tiro_da: Le da el tiro IX
	pop bc			;a3b6
	pop de			;a3b7
	jr c,pasa_a_aturdido		;a3b8   ; Cy: le da (aturde)
	jr z,tiro_perdido		;a3ba   ; Z: rebota y se pierde
	add ix,de		;a3bc   ; el siguiente
	djnz L_A3B1		;a3be
	pop ix		;a3c0
	ret			;a3c2
pasa_a_aturdido:		; El enemigo pasa a 0x11 y el tiro desaparece
	ld a,(iy+004h)		;a3c3   ; +0x04 tipo
	cp 016h		;a3c6
	jr z,L_A3CD		;a3c8
	ld (iy+01eh),a		;a3ca   ; +0x1E tipo de antes
L_A3CD:
	ld (iy+004h),011h		;a3cd   ; +0x04 tipo
	ld (iy+005h),000h		;a3d1   ; +0x05 estado
	ld (ix+004h),000h		;a3d5
	ld (ix+000h),0ech		;a3d9   ; +0x00 Y del sprite de arriba
	ld a,006h		;a3dd
	call 05868h		;a3df   ; pide_sonido: Efecto A
	ld a,050h		;a3e2
	call 05bcbh		;a3e4   ; suma_unidades: Suma A
	pop ix		;a3e7
	ret			;a3e9
tiro_perdido:		; El tiro desaparece sin mas
	ld (ix+004h),000h		;a3ea
	ld (ix+000h),0ech		;a3ee   ; +0x00 Y del sprite de arriba
	ld a,006h		;a3f2
	call 05868h		;a3f4   ; pide_sonido: Efecto A
	pop ix		;a3f7
	ret			;a3f9
tiro_da:		; Le da el tiro IX (clavado no: volando, paso 1) al enemigo IY? Cy = le da por delante (aturde); Z = le da de frente y rebota; NZ = no
	ld a,(ix+004h)		;a3fa   ; +0x04 tipo (0x10 + objeto)
	and a			;a3fd
	jr z,no_le_da		;a3fe
	ld a,(ix+005h)		;a400   ; +0x05 paso (0 nuevo, 1 vuela, 2-3 clavado, 4 sobre otro)
	cp 001h		;a403
	jr nz,no_le_da		;a405
	ld a,(iy+007h)		;a407   ; el enemigo va a la izquierda (0xFF) o a la derecha (0, 1): el golpe en X
	cp 0ffh		;a40a
	jr z,L_A412		;a40c
	cp 002h		;a40e
	jr nc,enemigo_vertical		;a410
L_A412:
	ld a,(ix+00ah)		;a412   ; a menos de 8 puntos en Y
	ld b,(iy+00ah)		;a415   ; +0x0A Y
	sub b			;a418
	cp 0f8h		;a419   ; a menos de 8 puntos por un lado...
	jr nc,L_A421		;a41b
	cp 008h		;a41d   ; ...o por el otro
	jr nc,no_le_da		;a41f
L_A421:
	ld a,(iy+007h)		;a421   ; enemigo a la derecha: el tiro tiene que venir de la izquierda (+7 = 0)
	and a			;a424
	jr nz,enemigo_izq		;a425
	ld a,(ix+00bh)		;a427   ; +0x0B X
	ld b,(iy+00bh)		;a42a   ; +0x0B X
	sub b			;a42d
	cp 0f8h		;a42e   ; a menos de 8 puntos por un lado...
	jr nc,rebota		;a430
	cp 008h		;a432   ; ...o por el otro
	jr nc,no_le_da		;a434
	ld a,(ix+007h)		;a436   ; +0x07 direccion (0 izq, 1 der, 2 arriba, 3 abajo)
	and a			;a439
	jr nz,rebota		;a43a
	jr le_da		;a43c
le_da:		; Cy = 1
	scf			;a43e   ; Cy = 1
	ret			;a43f
enemigo_izq:		; Yendo a la izquierda: el tiro tiene que ir a la derecha (+7 = 1)
	ld a,(ix+00bh)		;a440   ; +0x0B X
	ld b,(iy+00bh)		;a443   ; +0x0B X
	sub b			;a446
	cp 008h		;a447
	jr c,rebota		;a449
	cp 0f8h		;a44b
	jr c,no_le_da		;a44d
	ld a,(ix+007h)		;a44f   ; +0x07 direccion (0 izq, 1 der, 2 arriba, 3 abajo)
	cp 001h		;a452
	jr nz,rebota		;a454
	jr le_da		;a456
no_le_da:		; A = 0xFF, NZ
	ld a,0ffh		;a458
	and a			;a45a   ; Cy = 0
	ret			;a45b
rebota:		; A = 0, Z
	xor a			;a45c
	ret			;a45d
enemigo_vertical:		; Los que van arriba o abajo: el tiro tiene que ir hacia ellos (2 arriba, 3 abajo)
	ld a,(ix+00bh)		;a45e   ; +0x0B X
	ld b,(iy+00bh)		;a461   ; +0x0B X
	sub b			;a464
	cp 0f8h		;a465   ; a menos de 8 puntos por un lado...
	jr nc,L_A46D		;a467
	cp 008h		;a469   ; ...o por el otro
	jr nc,no_le_da		;a46b
L_A46D:
	ld a,(iy+007h)		;a46d   ; +0x07 direccion (0 der, 0xFF izq)
	cp 002h		;a470
	jr nz,enemigo_abajo		;a472
	ld a,(ix+00ah)		;a474   ; +0x0A Y
	ld b,(iy+00ah)		;a477   ; +0x0A Y
	sub b			;a47a
	cp 0f8h		;a47b   ; a menos de 8 puntos por un lado...
	jr nc,rebota		;a47d
	cp 008h		;a47f   ; ...o por el otro
	jr nc,no_le_da		;a481
	ld a,(ix+007h)		;a483   ; +0x07 direccion (0 izq, 1 der, 2 arriba, 3 abajo)
	cp 002h		;a486
	jr nz,rebota		;a488
	jr le_da		;a48a
enemigo_abajo:		; Yendo abajo
	ld a,(ix+00ah)		;a48c   ; +0x0A Y
	ld b,(iy+00ah)		;a48f   ; +0x0A Y
	sub b			;a492
	cp 008h		;a493
	jr c,rebota		;a495
	cp 0f8h		;a497
	jr c,no_le_da		;a499
	ld a,(ix+007h)		;a49b   ; +0x07 direccion (0 izq, 1 der, 2 arriba, 3 abajo)
	cp 003h		;a49e
	jr nz,rebota		;a4a0
	jr le_da		;a4a2
hay_andador_debajo:		; Hay un andador (0x10, 0x12, 0x13) andando justo debajo (8-15 puntos) de IY? Cy = 0 si lo hay (se puede pisar)
	push ix		;a4a4
	ld ix,0cc00h		;a4a6   ; 0xCC00 objetos (16 x 32 bytes)
	ld b,010h		;a4aa
L_A4AC:
	ld a,(ix+004h)		;a4ac   ; +0x04 tipo
	cp 010h		;a4af
	jr z,L_A4BB		;a4b1
	cp 012h		;a4b3
	jr z,L_A4BB		;a4b5
	cp 013h		;a4b7
	jr nz,siguiente_andador		;a4b9
L_A4BB:
	ld a,(ix+005h)		;a4bb   ; +0x05 estado
	cp 002h		;a4be
	jr nz,siguiente_andador		;a4c0
	ld c,(iy+00ah)		;a4c2   ; +0x0A Y
	ld a,(ix+00ah)		;a4c5   ; +0x0A Y
	sub c			;a4c8
	cp 008h		;a4c9
	jr c,siguiente_andador		;a4cb
	cp 010h		;a4cd
	jr nc,siguiente_andador		;a4cf
	ld a,(iy+00bh)		;a4d1   ; +0x0B X
	ld c,(ix+00bh)		;a4d4   ; +0x0B X
	sub c			;a4d7
	cp 008h		;a4d8
	jr c,L_A4E0		;a4da
	cp 0f8h		;a4dc
	jr c,siguiente_andador		;a4de
L_A4E0:
	pop ix		;a4e0
	and a			;a4e2   ; Cy = 0
	ret			;a4e3
siguiente_andador:		; El siguiente de los 16
	ld de,00020h		;a4e4   ; fichas de 32 bytes
	add ix,de		;a4e7   ; la siguiente
	djnz L_A4AC		;a4e9
	pop ix		;a4eb
	scf			;a4ed   ; Cy = 1
	ret			;a4ee

; ----------------------------------------------------------------------
; ===== Los que vuelan =====
; ----------------------------------------------------------------------
volador_arriba:		; Enemigo que sube y baja en vertical (tipos 0x0E, 0x0F): estado 0 nace (espera al azar 0x30-0x4F), 1 espera, 2 vuela
	ld a,(iy+005h)		;a4ef   ; +0x05 estado
	and a			;a4f2
	jr nz,volador_espera		;a4f3
	call entra_en_vista		;a4f5   ; entra_en_vista: El enemigo esta en las 25 filas que se ven
	ret c			;a4f8
	ld a,r		;a4f9   ; al azar (el registro R)
	and 01fh		;a4fb
	add a,030h		;a4fd
	ld (iy+008h),a		;a4ff   ; +0x08 persigue
	ld (iy+007h),000h		;a502   ; +0x07 direccion (0 der, 0xFF izq)
	ld (iy+006h),000h		;a506   ; +0x06 cuadros
	ld (iy+009h),0fbh		;a50a   ; +0x09 cuadros (recarga)
	call dibujo_de_tipo		;a50e   ; dibujo_de_tipo: El dibujo base del tipo
	jp sprite_en_sitio		;a511   ; sprite_en_sitio: El sprite
volador_espera:		; Espera y vuelve a nacer
	cp 001h		;a514
	jr nz,volador_vuela		;a516
	call sigue_en_vista		;a518   ; sigue_en_vista: Sigue en la vista
	ret nc			;a51b
	ld (iy+005h),000h		;a51c   ; +0x05 estado
	ret			;a520
volador_vuela:		; Sube (+7 = 0) con la curva de b03:AA4A hasta la Y 0x18 o una pared; luego baja
	inc (iy+006h)		;a521   ; +0x06 cuadros
	ld a,(iy+007h)		;a524   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;a527
	jr nz,volador_baja		;a528
	ld a,(iy+00ah)		;a52a   ; +0x0A Y
	cp 018h		;a52d
	jp c,volador_vuelve		;a52f   ; volador_vuelve: Da la vuelta
	call curva_paso		;a532   ; curva_paso: HL = el punto de la curva +9
	ld b,(hl)			;a535
	ld a,(iy+00ah)		;a536   ; +0x0A Y
	sub b			;a539
	ld (iy+00ah),a		;a53a   ; +0x0A Y
	ld a,(iy+00dh)		;a53d   ; +0x0D lineas en la fila
	sub b			;a540
	jr c,volador_fila		;a541
	ld (iy+00dh),a		;a543   ; +0x0D lineas en la fila
	jr volador_choca		;a546
volador_fila:		; Cambio de fila en el mapa
	and 007h		;a548
	ld (iy+00dh),a		;a54a   ; +0x0D lineas en la fila
	inc (iy+00ch)		;a54d   ; +0x0C fila en el mapa
volador_choca:		; Choca arriba (casilla 1, 8)?
	ld bc,00108h		;a550
	call casilla_enemigo		;a553   ; casilla_enemigo: La casilla del mapa en
	jr nc,volador_vuelve		;a556
	jr volador_mueve		;a558
volador_baja:		; Baja con la misma curva hasta la Y 0xD8 o una pared
	ld a,(iy+00ah)		;a55a   ; +0x0A Y
	cp 0d8h		;a55d
	jp nc,volador_vuelve		;a55f   ; volador_vuelve: Da la vuelta
	call curva_paso		;a562   ; curva_paso: HL = el punto de la curva +9
	ld a,(hl)			;a565
	add a,(iy+00ah)		;a566   ; +0x0A Y
	ld (iy+00ah),a		;a569   ; +0x0A Y
	ld a,(hl)			;a56c
	add a,(iy+00dh)		;a56d   ; +0x0D lineas en la fila
	ld (iy+00dh),a		;a570   ; +0x0D lineas en la fila
	sub 008h		;a573
	jr c,L_A57D		;a575
	ld (iy+00dh),a		;a577   ; +0x0D lineas en la fila
	dec (iy+00ch)		;a57a   ; +0x0C fila en el mapa
L_A57D:
	ld bc,00f08h		;a57d
	call casilla_enemigo		;a580   ; casilla_enemigo: La casilla del mapa en
	jr nc,volador_vuelve		;a583
volador_mueve:		; Lo mueve y mira si toca al jugador (b03:AAEA); si no, sigue (b03:A97E)
	call sigue_en_vista		;a585   ; sigue_en_vista: Sigue en la vista
	jp nc,rodador_dibujo		;a588   ; rodador_dibujo: Dibujo
	ld (iy+005h),000h		;a58b   ; +0x05 estado
	ret			;a58f
volador_vuelve:		; Da la vuelta (arriba <-> abajo; +9 = la curva de cada sentido)
	ld a,(iy+007h)		;a590   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;a593
	jr nz,volador_sube_otra		;a594
	ld (iy+007h),0ffh		;a596   ; +0x07 direccion (0 der, 0xFF izq)
	ld (iy+009h),0ffh		;a59a   ; +0x09 cuadros (recarga)
	jr volador_mueve		;a59e
volador_sube_otra:		; A subir otra vez
	ld (iy+007h),000h		;a5a0   ; +0x07 direccion (0 der, 0xFF izq)
	ld (iy+009h),0fbh		;a5a4   ; +0x09 cuadros (recarga)
	jr volador_mueve		;a5a8
volador_lado:		; Enemigo que vuela de lado (tipo 0x14): nace con espera al azar, +9 = 0xFA
	ld a,(iy+005h)		;a5aa   ; +0x05 estado
	and a			;a5ad
	jr nz,volador_lado_espera		;a5ae
	call entra_en_vista		;a5b0   ; entra_en_vista: El enemigo esta en las 25 filas que se ven
	ret c			;a5b3
	ld a,r		;a5b4   ; al azar (el registro R)
	and 01fh		;a5b6
	ld (iy+008h),a		;a5b8   ; +0x08 persigue
	ld (iy+007h),000h		;a5bb   ; +0x07 direccion (0 der, 0xFF izq)
	ld (iy+006h),000h		;a5bf   ; +0x06 cuadros
	ld (iy+009h),0fah		;a5c3   ; +0x09 cuadros (recarga)
	call dibujo_de_tipo		;a5c7   ; dibujo_de_tipo: El dibujo base del tipo
	jp sprite_en_sitio		;a5ca   ; sprite_en_sitio: El sprite
volador_lado_espera:		; Espera y vuelve a nacer
	cp 001h		;a5cd
	jr nz,volador_lado_vuela		;a5cf
	call sigue_en_vista		;a5d1   ; sigue_en_vista: Sigue en la vista
	ret nc			;a5d4
	ld (iy+005h),000h		;a5d5   ; +0x05 estado
	ret			;a5d9
volador_lado_vuela:		; Vuela en ocho direcciones (+7 = 0-7) con la curva de b03:AA4A; contra una pared cambia
	inc (iy+006h)		;a5da   ; +0x06 cuadros
	call curva_paso		;a5dd   ; curva_paso: HL = el punto de la curva +9
	ld a,(iy+007h)		;a5e0   ; 0 arriba; 1-3 hacia la derecha; 4 abajo; 5-7 hacia la izquierda
	and a			;a5e3
	jr z,vuela_arriba		;a5e4
	cp 004h		;a5e6
	jr c,vuela_derecha		;a5e8
	jp z,vuela_abajo		;a5ea   ; vuela_abajo: Abajo
	jr vuela_izquierda		;a5ed
vuela_derecha:		; A la derecha si la casilla de delante (y la de debajo, a media casilla) no es pared
	push hl			;a5ef
	ld bc,0020fh		;a5f0
	call casilla_enemigo		;a5f3   ; casilla_enemigo: La casilla del mapa en
	jr nc,L_A60B		;a5f6
	ld de,00020h		;a5f8
	ld a,(iy+00dh)		;a5fb   ; +0x0D lineas en la fila
	add a,002h		;a5fe
	and 007h		;a600
	cp 004h		;a602
	jr c,L_A607		;a604
	add hl,de			;a606
L_A607:
	add hl,de			;a607
	ld a,(hl)			;a608
	cp 050h		;a609   ; pared? (las casillas de 0x50 en adelante)
L_A60B:
	pop hl			;a60b
	jp nc,vuela_gira		;a60c   ; vuela_gira: ...o al chocar
	ld b,(hl)			;a60f
	ld a,(iy+00bh)		;a610   ; +0x0B X
	add a,b			;a613
	ld (iy+00bh),a		;a614   ; +0x0B X
	ld a,(iy+007h)		;a617   ; +0x07 direccion (0 der, 0xFF izq)
	cp 001h		;a61a
	jr z,vuela_arriba		;a61c
	cp 003h		;a61e
	jr z,vuela_abajo		;a620
	jp vuela_cuenta		;a622   ; vuela_cuenta: Al acabarse los cuadros de esta direccion
vuela_izquierda:		; A la izquierda
	push hl			;a625
	ld bc,00201h		;a626
	call casilla_enemigo		;a629   ; casilla_enemigo: La casilla del mapa en
	jr nc,L_A641		;a62c
	ld de,00020h		;a62e
	ld a,(iy+00dh)		;a631   ; +0x0D lineas en la fila
	add a,002h		;a634
	and 007h		;a636
	cp 004h		;a638
	jr c,L_A63D		;a63a
	add hl,de			;a63c
L_A63D:
	add hl,de			;a63d
	ld a,(hl)			;a63e
	cp 050h		;a63f   ; pared? (las casillas de 0x50 en adelante)
L_A641:
	pop hl			;a641
	jp nc,vuela_gira		;a642   ; vuela_gira: ...o al chocar
	ld b,(hl)			;a645
	ld a,(iy+00bh)		;a646   ; +0x0B X
	sub b			;a649
	ld (iy+00bh),a		;a64a   ; +0x0B X
	ld a,(iy+007h)		;a64d   ; +0x07 direccion (0 der, 0xFF izq)
	cp 005h		;a650
	jr z,vuela_abajo		;a652
	cp 007h		;a654
	jr z,vuela_arriba		;a656
	jr vuela_cuenta		;a658
vuela_arriba:		; Arriba
	push hl			;a65a
	ld bc,00102h		;a65b
	call casilla_enemigo		;a65e   ; casilla_enemigo: La casilla del mapa en
	jr nc,L_A673		;a661
	ld a,(iy+00bh)		;a663   ; +0x0B X
	add a,002h		;a666
	and 007h		;a668
	cp 004h		;a66a
	jr c,L_A66F		;a66c
	inc hl			;a66e
L_A66F:
	inc hl			;a66f
	ld a,(hl)			;a670
	cp 050h		;a671   ; pared? (las casillas de 0x50 en adelante)
L_A673:
	pop hl			;a673
	jr nc,vuela_gira		;a674
	ld b,(hl)			;a676
	ld a,(iy+00ah)		;a677   ; +0x0A Y
	sub b			;a67a
	ld (iy+00ah),a		;a67b   ; +0x0A Y
	ld a,(iy+00dh)		;a67e   ; +0x0D lineas en la fila
	sub b			;a681
	ld (iy+00dh),a		;a682   ; +0x0D lineas en la fila
	jr nc,L_A68F		;a685
	and 007h		;a687
	ld (iy+00dh),a		;a689   ; +0x0D lineas en la fila
	inc (iy+00ch)		;a68c   ; +0x0C fila en el mapa
L_A68F:
	jr vuela_cuenta		;a68f
vuela_abajo:		; Abajo
	push hl			;a691
	ld bc,00f02h		;a692
	call casilla_enemigo		;a695   ; casilla_enemigo: La casilla del mapa en
	jr nc,L_A6AA		;a698
	ld a,(iy+00bh)		;a69a   ; +0x0B X
	add a,002h		;a69d
	and 007h		;a69f
	cp 004h		;a6a1
	jr c,L_A6A6		;a6a3
	inc hl			;a6a5
L_A6A6:
	inc hl			;a6a6
	ld a,(hl)			;a6a7
	cp 050h		;a6a8   ; pared? (las casillas de 0x50 en adelante)
L_A6AA:
	pop hl			;a6aa
	jr nc,vuela_gira		;a6ab
	ld b,(hl)			;a6ad
	ld a,(iy+00ah)		;a6ae   ; +0x0A Y
	add a,b			;a6b1
	ld (iy+00ah),a		;a6b2   ; +0x0A Y
	ld a,(iy+00dh)		;a6b5   ; +0x0D lineas en la fila
	add a,b			;a6b8
	ld (iy+00dh),a		;a6b9   ; +0x0D lineas en la fila
	cp 008h		;a6bc
	jr c,vuela_cuenta		;a6be
	and 007h		;a6c0
	ld (iy+00dh),a		;a6c2   ; +0x0D lineas en la fila
	dec (iy+00ch)		;a6c5   ; +0x0C fila en el mapa
vuela_cuenta:		; Al acabarse los cuadros de esta direccion (+8)...
	dec (iy+008h)		;a6c8   ; +0x08 persigue
	jr nz,vuela_toca		;a6cb
vuela_gira:		; ...o al chocar: nuevos cuadros al azar y gira un octavo a un lado u otro
	ld a,r		;a6cd   ; al azar (el registro R)
	and 01fh		;a6cf
	ld (iy+008h),a		;a6d1   ; +0x08 persigue
	and 004h		;a6d4
	jr nz,gira_al_reves		;a6d6
	ld a,(iy+007h)		;a6d8   ; +0x07 direccion (0 der, 0xFF izq)
	inc a			;a6db
	and 007h		;a6dc
	ld (iy+007h),a		;a6de   ; +0x07 direccion (0 der, 0xFF izq)
	jr vuela_toca		;a6e1
gira_al_reves:		; Un octavo al otro lado
	ld a,(iy+007h)		;a6e3   ; +0x07 direccion (0 der, 0xFF izq)
	dec a			;a6e6
	and 007h		;a6e7
	ld (iy+007h),a		;a6e9   ; +0x07 direccion (0 der, 0xFF izq)
vuela_toca:		; Mueve y mira si toca al jugador
	call sigue_en_vista		;a6ec   ; sigue_en_vista: Sigue en la vista
	jp nc,vuela_dibujo		;a6ef   ; vuela_dibujo: Dibujo base + el paso de b03
	ld (iy+005h),000h		;a6f2   ; +0x05 estado
	ret			;a6f6
vuela_dibujo:		; Dibujo base + el paso de b03:A717 (0xE643)
	ld a,(0e643h)		;a6f7
	and 070h		;a6fa
	rrca			;a6fc   ; nibble alto
	rrca			;a6fd
	rrca			;a6fe
	rrca			;a6ff   ; abajo
	ld hl,0a717h		;a700
	add a,l			;a703   ; HL + A
	jr nc,L_A707		;a704
	inc h			;a706   ; acarreo
L_A707:
	ld l,a			;a707
	ld a,(hl)			;a708
	add a,(iy+00eh)		;a709   ; +0x0E dibujo base
	ld (iy+002h),a		;a70c   ; +0x02 dibujo
	add a,004h		;a70f
	ld (iy+012h),a		;a711   ; +0x12 dibujo del segundo
	jp sprite_en_sitio		;a714   ; sprite_en_sitio: El sprite

; ----------------------------------------------------------------------
; DATOS aleteo: Los 8 pasos del aleteo: lo que se suma al dibujo base
;   0xa717..0xa71f  (8 bytes)
DATA_aleteo:
	defb 000h,008h,010h,018h,018h,010h,008h,000h	; a717  ........

; ======================================================================
; CODIGO 0xa71f..0xa765  (70 bytes)
; ======================================================================


dibujo_de_tipo:		; El dibujo base del tipo (b03:A765); los tipos 0x12, 0x0B y 0x09 con color (+3) tienen otro (0xC0, 0xE0, 0x80)
	ld a,(iy+004h)		;a71f   ; +0x04 tipo
	ld b,a			;a722
	ld hl,0a765h		;a723
	add a,l			;a726   ; HL + A
	jr nc,L_A72A		;a727
	inc h			;a729   ; acarreo
L_A72A:
	ld l,a			;a72a
	ld a,(hl)			;a72b
	ld (iy+00eh),a		;a72c   ; +0x0E dibujo base
	ld a,b			;a72f
	cp 012h		;a730
	jr z,dibujo_12		;a732
	cp 00bh		;a734
	jr z,dibujo_0b		;a736
	cp 009h		;a738
	jr z,dibujo_09		;a73a
dibujo_hecho:		; Listo
	ret			;a73c
dibujo_12:		; Tipo 0x12 de color: 0xC0
	ld a,(iy+003h)		;a73d   ; +0x03 color
	and a			;a740
	jr z,dibujo_hecho		;a741
	ld (iy+00eh),0c0h		;a743   ; +0x0E dibujo base
	jr dibujo_hecho		;a747
dibujo_0b:		; Tipo 0x0B de color distinto de 1: 0xE0
	ld a,(iy+003h)		;a749   ; +0x03 color
	and a			;a74c
	jr z,dibujo_hecho		;a74d
	cp 001h		;a74f
	jr z,dibujo_hecho		;a751
	ld (iy+00eh),0e0h		;a753   ; +0x0E dibujo base
	jr dibujo_hecho		;a757
dibujo_09:		; Tipo 0x09 de color: 0x80
	ld a,(iy+003h)		;a759   ; +0x03 color
	and a			;a75c
	jr z,dibujo_hecho		;a75d
	ld (iy+00eh),080h		;a75f   ; +0x0E dibujo base
	jr dibujo_hecho		;a763

; ----------------------------------------------------------------------
; DATOS dibujos_tipo: El dibujo base de cada tipo de enemigo (23)
;   0xa765..0xa77c  (23 bytes)
DATA_dibujos_tipo:
	defb 000h,080h,080h,0a0h,0c0h,080h,0e0h,0c0h,080h,0e0h,0a0h,0a0h,080h,0e0h,0e0h,0e0h	; a765  ................
	defb 0c0h,080h,0e0h,0a0h,080h,080h,078h	; a775

; ======================================================================
; CODIGO 0xa77c..0xaa6a  (750 bytes)
; ======================================================================


rodador:		; Enemigos que van y vienen por un tramo (tipos 0x00-0x0D salvo los voladores): nacen con direccion y esperas al azar
	ld a,(iy+005h)		;a77c   ; +0x05 estado
	and a			;a77f
	jp nz,rodador_espera		;a780   ; rodador_espera: Estado 1
	call entra_en_vista		;a783   ; entra_en_vista: El enemigo esta en las 25 filas que se ven
	ret c			;a786
	ld a,(iy+004h)		;a787   ; +0x04 tipo
	cp 006h		;a78a
	jr z,L_A7A7		;a78c
	ld a,r		;a78e   ; al azar (el registro R)
	and 01fh		;a790
	add a,030h		;a792
	ld (iy+008h),a		;a794   ; +0x08 persigue
	and 001h		;a797
	neg		;a799
	ld (iy+007h),a		;a79b   ; +0x07 direccion (0 der, 0xFF izq)
	ld a,r		;a79e   ; al azar (el registro R)
	and 01fh		;a7a0
	add a,010h		;a7a2
	ld (iy+01dh),a		;a7a4   ; +0x1D espera al azar
L_A7A7:
	ld (iy+006h),000h		;a7a7   ; la curva: +9 = 0xFB (0xFD los tipos 3 y 0x0B, 0 el 6)
	ld a,(iy+004h)		;a7ab   ; +0x04 tipo
	cp 006h		;a7ae
	jr z,rodador_6		;a7b0
	cp 003h		;a7b2
	jr z,rodador_lento		;a7b4
	cp 00bh		;a7b6
	jr z,rodador_lento		;a7b8
	ld a,0fbh		;a7ba
	jr rodador_nace		;a7bc
rodador_lento:		; Curva 0xFD
	ld a,0fdh		;a7be
	jr rodador_nace		;a7c0
rodador_6:		; El 6: sin curva
	ld a,000h		;a7c2
rodador_nace:		; Curva, dibujo y sprite
	ld (iy+009h),a		;a7c4   ; +0x09 cuadros (recarga)
	call dibujo_de_tipo		;a7c7   ; dibujo_de_tipo: El dibujo base del tipo
	jp sprite_en_sitio		;a7ca   ; sprite_en_sitio: El sprite
rodador_espera:		; Estado 1: espera y vuelve a nacer
	cp 001h		;a7cd
	jr nz,rodador_anda		;a7cf
	call sigue_en_vista		;a7d1   ; sigue_en_vista: Sigue en la vista
	ret nc			;a7d4
	ld (iy+005h),000h		;a7d5   ; +0x05 estado
	ret			;a7d9
rodador_anda:		; Estado 2: a la izquierda (+7 = 0) o a la derecha (0xFF); estado 3: cae (b03:A91D)
	cp 002h		;a7da
	jp nz,rodador_cae		;a7dc   ; rodador_cae: Estado 3
	inc (iy+006h)		;a7df   ; +0x06 cuadros
	ld a,(iy+007h)		;a7e2   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;a7e5
	jp nz,rodador_der		;a7e6   ; rodador_der: A la derecha, igual
	ld a,(iy+00bh)		;a7e9   ; al borde de la pantalla o contra una pared, da la vuelta
	cp 010h		;a7ec
	jp c,rodador_vuelta		;a7ee   ; rodador_vuelta: Da la vuelta
	ld bc,00201h		;a7f1
	call casilla_enemigo		;a7f4   ; casilla_enemigo: La casilla del mapa en
	cp 050h		;a7f7   ; pared? (las casillas de 0x50 en adelante)
	jp nc,rodador_vuelta		;a7f9   ; rodador_vuelta: Da la vuelta
	ld a,(iy+004h)		;a7fc   ; los 3 y 0x0B no miran el suelo; los demas, si no hay suelo debajo, caen (estado 3)
	cp 003h		;a7ff
	jr z,rodador_izq		;a801
	cp 00bh		;a803
	jr z,rodador_izq		;a805
	ld de,00040h		;a807
	add hl,de			;a80a
	push hl			;a80b
	ld a,(iy+004h)		;a80c   ; +0x04 tipo
	cp 006h		;a80f
	jr nz,L_A818		;a811
	ld bc,0100eh		;a813
	jr L_A81B		;a816
L_A818:
	ld bc,01007h		;a818
L_A81B:
	call casilla_enemigo		;a81b   ; casilla_enemigo: La casilla del mapa en
	pop de			;a81e
	cp 050h		;a81f   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_A82F		;a821
	ld a,(de)			;a823
	cp 050h		;a824   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_A82F		;a826
	ld (iy+005h),003h		;a828   ; +0x05 estado
	jp rodador_toca		;a82c   ; rodador_toca: Mueve y mira si toca al jugador
L_A82F:
	ld a,(iy+004h)		;a82f   ; los 1, 7, 9, 0x0A, 0x0C y 0x0D no se tiran: al borde del suelo dan la vuelta
	cp 001h		;a832   ; estos no se tiran por el borde
	jr z,L_A84C		;a834
	cp 00dh		;a836
	jr z,L_A84C		;a838
	cp 00ch		;a83a
	jr z,L_A84C		;a83c
	cp 00ah		;a83e
	jr z,L_A84C		;a840
	cp 009h		;a842
	jr z,L_A84C		;a844
	cp 007h		;a846
	jr z,L_A84C		;a848
	jr rodador_izq		;a84a
L_A84C:
	ld a,(de)			;a84c
	cp 050h		;a84d   ; pared? (las casillas de 0x50 en adelante)
	jp c,rodador_vuelta		;a84f   ; rodador_vuelta: Da la vuelta
rodador_izq:		; X - la curva (b03:AA4A)
	call curva_paso		;a852   ; curva_paso: HL = el punto de la curva +9
	ld b,(hl)			;a855
	ld a,(iy+00bh)		;a856   ; +0x0B X
	sub b			;a859
	ld (iy+00bh),a		;a85a   ; +0x0B X
	jp rodador_cuenta		;a85d   ; rodador_cuenta: Salvo el 6, al acabarse los cuadros
rodador_der:		; A la derecha, igual
	ld a,(iy+00bh)		;a860   ; +0x0B X
	cp 0e0h		;a863
	jp nc,rodador_vuelta		;a865   ; rodador_vuelta: Da la vuelta
	ld bc,0020eh		;a868
	call casilla_enemigo		;a86b   ; casilla_enemigo: La casilla del mapa en
	cp 050h		;a86e   ; pared? (las casillas de 0x50 en adelante)
	jp nc,rodador_vuelta		;a870   ; rodador_vuelta: Da la vuelta
	ld a,(iy+004h)		;a873   ; +0x04 tipo
	cp 003h		;a876
	jr z,rodador_der_mueve		;a878
	cp 00bh		;a87a
	jr z,rodador_der_mueve		;a87c
	ld de,00040h		;a87e
	add hl,de			;a881
	push hl			;a882
	ld a,(iy+004h)		;a883   ; +0x04 tipo
	cp 006h		;a886
	jr nz,L_A88F		;a888
	ld bc,01002h		;a88a
	jr L_A892		;a88d
L_A88F:
	ld bc,01009h		;a88f
L_A892:
	call casilla_enemigo		;a892   ; casilla_enemigo: La casilla del mapa en
	pop de			;a895
	cp 050h		;a896   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_A8A6		;a898
	ld a,(de)			;a89a
	cp 050h		;a89b   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_A8A6		;a89d
	ld (iy+005h),003h		;a89f   ; +0x05 estado
	jp rodador_toca		;a8a3   ; rodador_toca: Mueve y mira si toca al jugador
L_A8A6:
	ld a,(iy+004h)		;a8a6   ; +0x04 tipo
	cp 001h		;a8a9   ; estos no se tiran por el borde
	jr z,L_A8C3		;a8ab
	cp 00dh		;a8ad
	jr z,L_A8C3		;a8af
	cp 00ch		;a8b1
	jr z,L_A8C3		;a8b3
	cp 00ah		;a8b5
	jr z,L_A8C3		;a8b7
	cp 009h		;a8b9
	jr z,L_A8C3		;a8bb
	cp 007h		;a8bd
	jr z,L_A8C3		;a8bf
	jr rodador_der_mueve		;a8c1
L_A8C3:
	ld a,(de)			;a8c3
	cp 050h		;a8c4   ; pared? (las casillas de 0x50 en adelante)
	jr c,rodador_vuelta		;a8c6
rodador_der_mueve:		; X + la curva
	call curva_paso		;a8c8   ; curva_paso: HL = el punto de la curva +9
	ld a,(hl)			;a8cb
	add a,(iy+00bh)		;a8cc   ; +0x0B X
	ld (iy+00bh),a		;a8cf   ; +0x0B X
rodador_cuenta:		; Salvo el 6, al acabarse los cuadros (+8) elige direccion al azar otra vez
	ld a,(iy+004h)		;a8d2   ; +0x04 tipo
	cp 006h		;a8d5
	jp z,rodador_toca		;a8d7   ; rodador_toca: Mueve y mira si toca al jugador
	dec (iy+008h)		;a8da   ; +0x08 persigue
	jp nz,rodador_toca		;a8dd   ; rodador_toca: Mueve y mira si toca al jugador
	ld a,r		;a8e0   ; al azar (el registro R)
	and 01fh		;a8e2
	add a,030h		;a8e4
	ld (iy+008h),a		;a8e6   ; +0x08 persigue
	and 001h		;a8e9
	neg		;a8eb
	ld (iy+007h),a		;a8ed   ; +0x07 direccion (0 der, 0xFF izq)
	jp rodador_toca		;a8f0   ; rodador_toca: Mueve y mira si toca al jugador
rodador_vuelta:		; Da la vuelta; el 6, a la tercera (+0x17), queda aturdido (0x11)
	ld a,(iy+007h)		;a8f3   ; +0x07 direccion (0 der, 0xFF izq)
	cpl			;a8f6
	ld (iy+007h),a		;a8f7   ; +0x07 direccion (0 der, 0xFF izq)
	ld a,(iy+004h)		;a8fa   ; +0x04 tipo
	cp 006h		;a8fd
	jp nz,rodador_toca		;a8ff   ; rodador_toca: Mueve y mira si toca al jugador
	ld a,(iy+017h)		;a902
	inc a			;a905
	ld (iy+017h),a		;a906
	cp 003h		;a909
	jp c,rodador_toca		;a90b   ; rodador_toca: Mueve y mira si toca al jugador
	ld a,(iy+004h)		;a90e   ; +0x04 tipo
	ld (iy+01eh),a		;a911   ; +0x1E tipo de antes
	ld (iy+004h),011h		;a914   ; +0x04 tipo
	ld (iy+005h),000h		;a918   ; +0x05 estado
	ret			;a91c
rodador_cae:		; Estado 3: cae; al tocar suelo con la casilla entera, el 6 y los 0x0A y 0x0C siguen andando, los demas se quedan aturdidos (0x11) y el tiro que los tiro se va
	inc (iy+00ah)		;a91d   ; +0x0A Y
	inc (iy+00dh)		;a920   ; +0x0D lineas en la fila
	ld a,(iy+00dh)		;a923   ; +0x0D lineas en la fila
	cp 008h		;a926
	jr c,L_A931		;a928
	ld (iy+00dh),000h		;a92a   ; +0x0D lineas en la fila
	dec (iy+00ch)		;a92e   ; +0x0C fila en el mapa
L_A931:
	ld a,(0e043h)		;a931   ; 0xE043 lineas de scroll dentro de la casilla
	ld b,a			;a934
	ld a,(iy+00ah)		;a935   ; +0x0A Y
	sub b			;a938
	and 007h		;a939
	jr nz,rodador_toca		;a93b
	ld bc,01008h		;a93d
	call casilla_enemigo		;a940   ; casilla_enemigo: La casilla del mapa en
	cp 050h		;a943   ; pared? (las casillas de 0x50 en adelante)
	jr c,rodador_toca		;a945
	ld a,(iy+004h)		;a947   ; +0x04 tipo
	cp 006h		;a94a
	jr z,rodador_6_suelo		;a94c
	cp 00ah		;a94e
	jr z,rodador_suelo		;a950
	cp 00ch		;a952
	jr z,rodador_suelo		;a954
	ld (iy+004h),011h		;a956   ; +0x04 tipo
	ld (iy+005h),000h		;a95a   ; +0x05 estado
	ld (iy+01eh),000h		;a95e   ; +0x1E tipo de antes
	ld (ix+004h),000h		;a962
	ld (ix+000h),0ech		;a966   ; +0x00 Y del sprite de arriba
	ld a,006h		;a96a
	call 05868h		;a96c   ; pide_sonido: Efecto A
	ret			;a96f
rodador_6_suelo:		; El 6 al suelo: cuenta de vueltas a 0
	ld (iy+017h),000h		;a970
rodador_suelo:		; A andar
	ld (iy+005h),002h		;a974   ; +0x05 estado
rodador_toca:		; Mueve y mira si toca al jugador (b03:AAEA): b03:AA2F
	call sigue_en_vista		;a978   ; sigue_en_vista: Sigue en la vista
	jp c,sale_de_pantalla		;a97b   ; sale_de_pantalla: Fuera de la vista
rodador_dibujo:		; Dibujo: base + direccion * 16 + el paso (0xE643); el 6 aparte (b03:ADEF)
	ld a,(iy+004h)		;a97e   ; +0x04 tipo
	cp 006h		;a981
	jp z,dibujo_paso		;a983   ; dibujo_paso: Dibujo base + el paso
	ld a,(iy+007h)		;a986   ; +0x07 direccion (0 der, 0xFF izq)
	neg		;a989
	rlca			;a98b   ; x2
	rlca			;a98c   ; x4
	rlca			;a98d   ; x8
	rlca			;a98e
	ld b,(iy+00eh)		;a98f   ; +0x0E dibujo base
	add a,b			;a992
	ld b,a			;a993
	ld a,(0e643h)		;a994
	and 010h		;a997
	rrca			;a999
	add a,b			;a99a
	ld (iy+002h),a		;a99b   ; +0x02 dibujo
	add a,004h		;a99e
	ld (iy+012h),a		;a9a0   ; +0x12 dibujo del segundo
sprite_en_sitio:		; El sprite (y el de abajo) en la Y, X del enemigo
	ld a,(iy+00ah)		;a9a3   ; +0x0A Y
	ld (iy+000h),a		;a9a6   ; +0x00 Y del sprite
	ld (iy+010h),a		;a9a9   ; +0x10 Y del segundo sprite
	ld a,(iy+00bh)		;a9ac   ; +0x0B X
	ld (iy+001h),a		;a9af   ; +0x01 X del sprite
	ld (iy+011h),a		;a9b2
a_su_hueco:		; Copia Y, X, dibujo, color y tipo (los dos sprites) al hueco de sprites de 0xE7E0 de su numero (+0x0F)
	ld a,(iy+00fh)		;a9b5   ; +0x0F numero
	ld d,a			;a9b8   ; el numero del hueco
	and 007h		;a9b9   ; bits 0-2 x 32
	rrca			;a9bb
	rrca			;a9bc
	rrca			;a9bd
	ld e,a			;a9be
	ld a,d			;a9bf
	ld d,000h		;a9c0
	and 008h		;a9c2   ; bit 3: 256 mas
	jr z,L_A9C7		;a9c4
	inc d			;a9c6
L_A9C7:
	ld hl,0e7e0h		;a9c7   ; su sitio en 0xE7E0
	add hl,de			;a9ca
	ex de,hl			;a9cb
	push iy		;a9cc
	pop hl			;a9ce   ; HL = la ficha
	ld bc,00005h		;a9cf   ; los 5 primeros bytes del sprite de arriba
	ldir		;a9d2
	ld bc,0000bh		;a9d4   ; y los 5 del de abajo, 16 mas alla
	add hl,bc			;a9d7
	ex de,hl			;a9d8
	add hl,bc			;a9d9
	ex de,hl			;a9da
	ld bc,00005h		;a9db
	ldir		;a9de
	ld a,(iy+004h)		;a9e0   ; y segun el tipo, los golpes: 0x0F, 0x0B, 0x0A, 0x0C, 0x12, 0x13 y 0x15 rebotan los tiros (b03:A37B); 9, 0x0D y 5 se aturden (b03:A3A6); 0x16 y 0x11 nada
	cp 00fh		;a9e3
	jr z,golpe_rebota		;a9e5
	cp 00bh		;a9e7
	jr z,golpe_rebota		;a9e9
	cp 00ah		;a9eb
	jr z,golpe_rebota		;a9ed
	cp 00ch		;a9ef
	jr z,golpe_rebota		;a9f1
	cp 015h		;a9f3
	jr z,golpe_rebota		;a9f5
	cp 016h		;a9f7
	ret z			;a9f9
	cp 011h		;a9fa
	ret z			;a9fc
	cp 009h		;a9fd
	jr z,golpe_aturde		;a9ff
	cp 00dh		;aa01
	jr z,golpe_aturde		;aa03
	cp 005h		;aa05
	jr z,golpe_aturde		;aa07
	cp 010h		;aa09
	jr z,golpe_10		;aa0b
	cp 012h		;aa0d
	jr z,golpe_rebota		;aa0f
	cp 013h		;aa11
	jr z,golpe_rebota		;aa13
golpe_comun:		; Los demas: b03:B833 y el choque con el jugador (b03:B7D5)
	call tiros_aturden		;aa15   ; tiros_aturden: Algun tiro
choque_jugador:		; El choque con el jugador
	jp enemigo_toca		;aa18   ; enemigo_toca: El enemigo toca a algun jugador
golpe_10:		; El 0x10 de frente (dibujo 0xD0-0xDF) se aturde; de espaldas rebota
	ld a,(iy+002h)		;aa1b   ; +0x02 dibujo
	cp 0c0h		;aa1e
	ret z			;aa20
	cp 0d0h		;aa21
	jr nc,golpe_comun		;aa23
golpe_rebota:		; Rebota los tiros
	call tiros_contra_enemigo		;aa25   ; tiros_contra_enemigo: Algun tiro de 0xE740 toca al enemigo
	jr choque_jugador		;aa28
golpe_aturde:		; Se aturde con los tiros
	call golpe_al_enemigo		;aa2a   ; golpe_al_enemigo: Algun tiro le da
	jr choque_jugador		;aa2d
sale_de_pantalla:		; Fuera de la vista: el 6 se guarda entero en su hueco (b03:A1F6); los demas sueltan el hueco y vuelven a esperar (estado 0)
	ld a,(iy+004h)		;aa2f   ; +0x04 tipo
	cp 006h		;aa32
	jp z,enemigo_a_jefe		;aa34   ; enemigo_a_jefe: Borra la ficha IY
	call borra_hueco_jefe		;aa37   ; borra_hueco_jefe: Borra el hueco del jefe del numero de IY
	ld a,0ech		;aa3a
	ld (iy+000h),a		;aa3c   ; +0x00 Y del sprite
	ld (iy+010h),a		;aa3f   ; +0x10 Y del segundo sprite
	xor a			;aa42
	ld (iy+005h),a		;aa43   ; +0x05 estado
	ld (iy+00fh),a		;aa46   ; +0x0F numero
	ret			;aa49
curva_paso:		; HL = el punto de la curva +9 (b03:AA9A, 8 pasos por curva) en el paso +6
	ld d,000h		;aa4a
	ld a,(iy+009h)		;aa4c   ; +0x09 cuadros (recarga)
	and 01fh		;aa4f
	rlca			;aa51   ; x2
	rlca			;aa52   ; x4
	rlca			;aa53   ; x8
	ld e,a			;aa54
	bit 7,a		;aa55
	jr z,L_AA5B		;aa57
	ld d,0ffh		;aa59
L_AA5B:
	ld hl,0aa9ah		;aa5b
	add hl,de			;aa5e
	ld a,(iy+006h)		;aa5f   ; +0x06 cuadros
	and 007h		;aa62
	add a,l			;aa64   ; HL + A
	jr nc,L_AA68		;aa65
	inc h			;aa67   ; acarreo
L_AA68:
	ld l,a			;aa68
	ret			;aa69

; ----------------------------------------------------------------------
; DATOS curvas: Las curvas de velocidad: 8 pasos de puntos por cuadro, una
;   fila por curva (+9, con signo)
;   0xaa6a..0xaaa2  (56 bytes)
DATA_curvas:
	defb 000h,000h,001h,000h,000h,000h,001h,000h	; aa6a  ........
	defb 000h,001h,000h,000h,001h,000h,000h,001h	; aa72  ........
	defb 000h,001h,000h,001h,000h,001h,000h,001h	; aa7a  ........
	defb 001h,000h,001h,000h,001h,001h,000h,001h	; aa82  ........
	defb 001h,000h,001h,001h,001h,000h,001h,001h	; aa8a  ........
	defb 001h,001h,000h,001h,001h,001h,001h,001h	; aa92  ........
	defb 001h,001h,001h,001h,001h,001h,001h,001h	; aa9a  ........

; ======================================================================
; CODIGO 0xaaa2..0xac4c  (426 bytes)
; ======================================================================


entra_en_vista:		; El enemigo esta en las 25 filas que se ven (0xE07B)? Si hay hueco de sprite (b03:AB01), se pone en su sitio (estado 2); si no, espera (estado 1); Cy = 1 fuera de la vista
	ld a,(iy+00ch)		;aaa2   ; +0x0C fila en el mapa
	add a,000h		;aaa5
	ld b,a			;aaa7
	ld a,(0e07bh)		;aaa8   ; 0xE07B scroll: fila de casillas de arriba
	cp b			;aaab
	jr z,L_AAB0		;aaac
	jr nc,fuera_de_vista		;aaae
L_AAB0:
	add a,019h		;aab0
	cp b			;aab2
	jr c,fuera_de_vista		;aab3
	call hueco_sprite		;aab5   ; hueco_sprite: Busca hueco entre los 9 de 0xE7E0
	jr nc,L_AAC0		;aab8
	ld (iy+005h),001h		;aaba   ; +0x05 estado
	jr fuera_de_vista		;aabe
L_AAC0:
	call colores_enemigo		;aac0   ; colores_enemigo: Los colores de los dos sprites del enemigo
	ld (iy+005h),002h		;aac3   ; +0x05 estado
	ld a,(0e07bh)		;aac7   ; 0xE07B scroll: fila de casillas de arriba
	ld b,a			;aaca
	ld a,(iy+00ch)		;aacb   ; +0x0C fila en el mapa
	sub b			;aace
	and 01fh		;aacf
	rlca			;aad1   ; x2
	rlca			;aad2   ; x4
	rlca			;aad3   ; x8
	ld b,a			;aad4
	ld a,0d0h		;aad5
	sub b			;aad7
	ld b,a			;aad8
	ld a,(0e043h)		;aad9   ; 0xE043 lineas de scroll dentro de la casilla
	add a,b			;aadc
	ld b,a			;aadd
	ld a,(iy+00dh)		;aade   ; +0x0D lineas en la fila
	add a,b			;aae1
	dec a			;aae2
	ld (iy+00ah),a		;aae3   ; +0x0A Y
	and a			;aae6   ; Cy = 0
	ret			;aae7
fuera_de_vista:		; Cy = 1
	scf			;aae8   ; Cy = 1
	ret			;aae9
sigue_en_vista:		; Sigue en la vista (las filas 0xE07B a +0x1B, con 2 de margen)? Cy = 1 si no
	ld a,(iy+00ch)		;aaea   ; +0x0C fila en el mapa
	add a,002h		;aaed
	ld b,a			;aaef
	ld a,(0e07bh)		;aaf0   ; 0xE07B scroll: fila de casillas de arriba
	cp b			;aaf3
	jr z,L_AAF8		;aaf4
	jr nc,no_en_vista		;aaf6
L_AAF8:
	add a,01bh		;aaf8
	cp b			;aafa
	jr c,no_en_vista		;aafb
	and a			;aafd   ; Cy = 0
	ret			;aafe
no_en_vista:		; Cy = 1
	scf			;aaff   ; Cy = 1
	ret			;ab00
hueco_sprite:		; Busca hueco entre los 9 de 0xE7E0 (32 bytes): numero en +0x0F; Cy = 1 si no hay
	push iy		;ab01
	ld iy,0e7e0h		;ab03
	ld b,009h		;ab07
	ld c,000h		;ab09
	ld de,00020h		;ab0b
L_AB0E:
	ld a,(iy+004h)		;ab0e   ; +0x04 tipo
	and a			;ab11
	jr z,hueco_libre		;ab12
	add iy,de		;ab14
	inc c			;ab16
	djnz L_AB0E		;ab17
	pop iy		;ab19
	ld (iy+00fh),000h		;ab1b   ; +0x0F numero
	scf			;ab1f   ; Cy = 1
	ret			;ab20
hueco_libre:		; Este
	pop iy		;ab21
	ld (iy+00fh),c		;ab23   ; +0x0F numero
	and a			;ab26   ; Cy = 0
	ret			;ab27
casilla_enemigo:		; La casilla del mapa en (Y + B, X + C) del enemigo IY (por su fila +0x0C y lineas +0x0D); Cy si no es pared; los tipos 5 y 0x15 miran ademas los objetos (b03:AB77)
	ld a,(iy+004h)		;ab28   ; +0x04 tipo
	cp 005h		;ab2b
	jr z,casilla_con_tiros		;ab2d
	cp 015h		;ab2f
	jr z,casilla_con_tiros		;ab31
casilla_mapa:		; 0xCB00 - fila * 32 + X / 8
	ld a,(iy+00dh)		;ab33   ; +0x0D lineas en la fila
	add a,b			;ab36
	ld d,000h		;ab37
L_AB39:
	sub 008h		;ab39
	jr c,L_AB40		;ab3b
	inc d			;ab3d
	jr L_AB39		;ab3e
L_AB40:
	ld a,(iy+00ch)		;ab40   ; +0x0C fila en el mapa
	sub d			;ab43
	ld b,a			;ab44
	ld a,(iy+00bh)		;ab45   ; +0x0B X
	add a,c			;ab48
	ld c,a			;ab49
	ld d,000h		;ab4a
	ld a,b			;ab4c
	rlca			;ab4d
	rl d		;ab4e
	rlca			;ab50
	rl d		;ab51
	rlca			;ab53
	rl d		;ab54
	rlca			;ab56
	rl d		;ab57
	rlca			;ab59
	rl d		;ab5a
	and 0e0h		;ab5c
	ld e,a			;ab5e
	ld hl,0cb00h		;ab5f   ; el mapa: la fila de abajo del todo
	and a			;ab62
	sbc hl,de		;ab63
	ld a,c			;ab65
	and 0f8h		;ab66
	rrca			;ab68
	rrca			;ab69
	rrca			;ab6a
	add a,l			;ab6b
	ld l,a			;ab6c
	ld a,(hl)			;ab6d
	cp 050h		;ab6e   ; pared? (las casillas de 0x50 en adelante)
	ret			;ab70
casilla_con_tiros:		; Tipos 5 y 0x15: un tiro clavado en (Y + B, X + C) hace de pared (A = 0xFF); si no, la casilla
	call tiro_en		;ab71   ; tiro_en: Algun tiro de 0xE740
	jr c,casilla_mapa		;ab74
	ret			;ab76
tiro_en:		; Algun tiro de 0xE740 (clavado: paso >= 2, salvo el tipo 0x0F) ocupa ese punto? A = 0xFF y NC; Cy si no
	push ix		;ab77
	push de			;ab79
	push bc			;ab7a
	ld ix,0e740h		;ab7b   ; 0xE740 objetos del tablero
	ld b,006h		;ab7f
L_AB81:
	ld a,(ix+004h)		;ab81
	and a			;ab84
	jr z,tiro_siguiente		;ab85
	cp 00fh		;ab87
	jr z,tiro_siguiente		;ab89
	ld a,(ix+005h)		;ab8b   ; +0x05 paso de la animacion
	cp 002h		;ab8e
	jr nc,tiro_horizontal		;ab90
tiro_siguiente:		; El siguiente
	ld de,00010h		;ab92   ; fichas de 16 bytes
	add ix,de		;ab95   ; la siguiente
	djnz L_AB81		;ab97
	pop bc			;ab99
	pop de			;ab9a
	pop ix		;ab9b
	scf			;ab9d   ; Cy = 1
	ret			;ab9e
tiro_horizontal:		; Clavado de lado: 3 puntos en Y y 8 en X
	ld d,b			;ab9f
	pop bc			;aba0
	push bc			;aba1
	ld a,(ix+007h)		;aba2   ; +0x07 paso del salto
	cp 002h		;aba5
	jr nc,tiro_vertical		;aba7
	ld a,(iy+00ah)		;aba9   ; +0x0A Y
	add a,b			;abac
	ld b,a			;abad
	ld a,(ix+00ah)		;abae   ; +0x0A Y de los pies
	add a,008h		;abb1
	sub b			;abb3
	cp 0fdh		;abb4
	jr nc,L_ABBC		;abb6
	cp 003h		;abb8
	jr nc,tiro_no_ocupa		;abba
L_ABBC:
	ld a,(iy+00bh)		;abbc   ; +0x0B X
	add a,c			;abbf
	ld b,a			;abc0
	ld a,(ix+00bh)		;abc1   ; +0x0B X
	add a,008h		;abc4
	sub b			;abc6
	cp 0f8h		;abc7   ; a menos de 8 puntos por un lado...
	jr nc,tiro_ocupa		;abc9
	cp 008h		;abcb   ; ...o por el otro
	jr nc,tiro_no_ocupa		;abcd
tiro_ocupa:		; Si: A = 0xFF, Cy = 0
	pop bc			;abcf
	pop de			;abd0
	pop ix		;abd1
	ld a,0ffh		;abd3
	and a			;abd5   ; Cy = 0
	ret			;abd6
tiro_no_ocupa:		; No
	ld b,d			;abd7
	jr tiro_siguiente		;abd8
tiro_vertical:		; Clavado arriba o abajo: 3 puntos en X y 8 en Y
	ld a,(iy+00bh)		;abda   ; +0x0B X
	add a,c			;abdd
	ld c,a			;abde
	ld a,(ix+00bh)		;abdf   ; +0x0B X
	add a,008h		;abe2
	sub c			;abe4
	cp 0fdh		;abe5
	jr nc,L_ABED		;abe7
	cp 003h		;abe9
	jr nc,tiro_no_ocupa		;abeb
L_ABED:
	ld a,(iy+00ah)		;abed   ; +0x0A Y
	add a,b			;abf0
	ld b,a			;abf1
	ld a,(ix+00ah)		;abf2   ; +0x0A Y de los pies
	add a,008h		;abf5
	sub b			;abf7
	cp 0f8h		;abf8   ; a menos de 8 puntos por un lado...
	jr nc,tiro_ocupa		;abfa
	cp 008h		;abfc   ; ...o por el otro
	jr nc,tiro_no_ocupa		;abfe
	jr tiro_ocupa		;ac00
colores_enemigo:		; Los colores de los dos sprites del enemigo (b03:AC4C, por tipo y +3) en su hueco de la tabla de colores (0xF8E0 + 32 * hueco)
	ld a,(iy+004h)		;ac02   ; +0x04 tipo
colores_tipo:		; Con el tipo en A
	ld hl,0ac4ch		;ac05
	dec a			;ac08
	add a,a			;ac09
	add a,a			;ac0a   ; x2: palabras
	add a,l			;ac0b   ; HL + A
	jr nc,L_AC0F		;ac0c
	inc h			;ac0e
L_AC0F:
	ld l,a			;ac0f
	ld a,(iy+003h)		;ac10   ; +0x03 color
	and a			;ac13
	jr z,L_AC1D		;ac14
	ld a,002h		;ac16
	add a,l			;ac18   ; HL + A
	jr nc,L_AC1C		;ac19
	inc h			;ac1b   ; acarreo
L_AC1C:
	ld l,a			;ac1c
L_AC1D:
	ld a,(hl)			;ac1d   ; color del sprite de arriba
	ld (iy+015h),a		;ac1e
	inc hl			;ac21
	ld a,(hl)			;ac22   ; y del de abajo
	ld (iy+016h),a		;ac23
	ld a,(iy+00fh)		;ac26   ; +0x0F numero
	ld hl,0f8e0h		;ac29   ; la tabla de colores del primer hueco (0xF8E0), 32 bytes por hueco
	ld de,00020h		;ac2c
	and a			;ac2f
	jr z,L_AC36		;ac30
	ld b,a			;ac32
L_AC33:
	add hl,de			;ac33
	djnz L_AC33		;ac34
L_AC36:
	ld a,(iy+015h)		;ac36
	push hl			;ac39
	ld bc,00010h		;ac3a
	call 05d90h		;ac3d   ; rellena_vram: DE bytes de la VRAM HL con A
	pop hl			;ac40
	ld bc,00010h		;ac41
	add hl,bc			;ac44
	ld a,(iy+016h)		;ac45
	call 05d90h		;ac48   ; rellena_vram: DE bytes de la VRAM HL con A
	ret			;ac4b

; ----------------------------------------------------------------------
; DATOS colores_enemigos: Por tipo: dos parejas de colores (normal y con +3)
;   0xac4c..0xaca8  (92 bytes)
DATA_colores_enemigos:
	defb 007h,06eh,00ch,06bh	; ac4c
	defb 007h,06eh,007h,06eh	; ac50
	defb 007h,06eh,007h,06eh	; ac54
	defb 007h,06eh,007h,06eh	; ac58
	defb 007h,06bh,007h,06bh	; ac5c
	defb 00dh,06eh,007h,06eh	; ac60
	defb 004h,06bh,007h,06eh	; ac64
	defb 007h,06eh,007h,06eh	; ac68
	defb 007h,06eh,007h,06eh	; ac6c
	defb 00ch,06bh,007h,06eh	; ac70
	defb 007h,06eh,007h,06eh	; ac74
	defb 00dh,06eh,00dh,06eh	; ac78
	defb 007h,06eh,007h,06eh	; ac7c
	defb 007h,06eh,007h,06eh	; ac80
	defb 00dh,06eh,00dh,06eh	; ac84
	defb 007h,06eh,007h,06eh	; ac88
	defb 00eh,00eh,00eh,00eh	; ac8c
	defb 00dh,06eh,00dh,06eh	; ac90
	defb 007h,06eh,007h,06eh	; ac94
	defb 007h,06eh,007h,06eh	; ac98
	defb 00bh,06ch,00bh,06ch	; ac9c
	defb 00eh,00eh,00eh,00eh	; aca0
	defb 00ch,00ch,00ch,00ch	; aca4

; ======================================================================
; CODIGO 0xaca8..0xb2e4  (1596 bytes)
; ======================================================================


rebotador:		; Enemigo que rebota en diagonal por las paredes (tipo 4): nace con una de las cuatro diagonales al azar
	ld a,(iy+005h)		;aca8   ; +0x05 estado
	and a			;acab
	jp nz,rebotador_espera		;acac   ; rebotador_espera: Espera y vuelve a nacer
	call entra_en_vista		;acaf   ; entra_en_vista: El enemigo esta en las 25 filas que se ven
	ret c			;acb2
	ld a,r		;acb3   ; al azar (el registro R)
	and 003h		;acb5
	inc a			;acb7
	ld (iy+007h),a		;acb8   ; +0x07 direccion (0 der, 0xFF izq)
	ld (iy+006h),000h		;acbb   ; +0x06 cuadros
	ld (iy+009h),000h		;acbf   ; +0x09 cuadros (recarga)
	ld (iy+00eh),0c0h		;acc3   ; +0x0E dibujo base
	jp sprite_en_sitio		;acc7   ; sprite_en_sitio: El sprite
rebotador_espera:		; Espera y vuelve a nacer
	cp 001h		;acca
	jr nz,rebotador_x		;accc
	call sigue_en_vista		;acce   ; sigue_en_vista: Sigue en la vista
	ret nc			;acd1
	ld (iy+005h),000h		;acd2   ; +0x05 estado
	ret			;acd6
rebotador_x:		; Direccion 2-3: a la derecha; 0-1: a la izquierda; contra pared cambia de lado
	inc (iy+006h)		;acd7   ; +0x06 cuadros
	ld a,(iy+007h)		;acda   ; +0x07 direccion (0 der, 0xFF izq)
	cp 002h		;acdd
	jr c,rebotador_izq		;acdf
	ld a,(iy+00bh)		;ace1   ; +0x0B X
	cp 0e0h		;ace4
	jr nc,rebota_der		;ace6
	call curva_paso		;ace8   ; curva_paso: HL = el punto de la curva +9
	ld a,(hl)			;aceb
	add a,(iy+00bh)		;acec   ; +0x0B X
	ld (iy+00bh),a		;acef   ; +0x0B X
	ld bc,0080eh		;acf2
	call casilla_enemigo		;acf5   ; casilla_enemigo: La casilla del mapa en
	cp 050h		;acf8   ; pared? (las casillas de 0x50 en adelante)
	jr c,rebotador_y		;acfa
rebota_der:		; Rebota contra la pared de la derecha
	ld a,(iy+007h)		;acfc   ; +0x07 direccion (0 der, 0xFF izq)
	cp 002h		;acff
	jr nz,rebota_der_2		;ad01
	dec a			;ad03
	ld (iy+007h),a		;ad04   ; +0x07 direccion (0 der, 0xFF izq)
	jr rebote_pared		;ad07
rebota_der_2:		; Direccion 0
	ld (iy+007h),000h		;ad09   ; +0x07 direccion (0 der, 0xFF izq)
rebote_pared:		; Las paredes 0x50 y 0x60 (las que se rompen) dan igual
	ld a,(hl)			;ad0d
	and 0f0h		;ad0e
	cp 050h		;ad10   ; pared? (las casillas de 0x50 en adelante)
	jr z,L_AD1A		;ad12
	cp 060h		;ad14
	jr z,L_AD1C		;ad16
	jr rebotador_y		;ad18
L_AD1A:
	jr rebotador_y		;ad1a
L_AD1C:
	jr rebotador_y		;ad1c
rebotador_izq:		; A la izquierda
	ld a,(iy+00bh)		;ad1e   ; +0x0B X
	cp 010h		;ad21
	jr c,rebota_izq		;ad23
	call curva_paso		;ad25   ; curva_paso: HL = el punto de la curva +9
	ld b,(hl)			;ad28
	ld a,(iy+00bh)		;ad29   ; +0x0B X
	sub b			;ad2c
	ld (iy+00bh),a		;ad2d   ; +0x0B X
	ld bc,00801h		;ad30
	call casilla_enemigo		;ad33   ; casilla_enemigo: La casilla del mapa en
	cp 050h		;ad36   ; pared? (las casillas de 0x50 en adelante)
	jr c,rebotador_y		;ad38
rebota_izq:		; Rebota contra la de la izquierda
	ld a,(iy+007h)		;ad3a   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;ad3d
	jr nz,L_AD46		;ad3e
	ld (iy+007h),003h		;ad40   ; +0x07 direccion (0 der, 0xFF izq)
	jr rebote_pared		;ad44
L_AD46:
	ld (iy+007h),002h		;ad46   ; +0x07 direccion (0 der, 0xFF izq)
	jr rebote_pared		;ad4a
rebotador_y:		; Direcciones 0 y 3: arriba; 1 y 2: abajo
	ld a,(iy+007h)		;ad4c   ; +0x07 direccion (0 der, 0xFF izq)
	cp 001h		;ad4f
	jr z,rebotador_baja		;ad51
	cp 002h		;ad53
	jr z,rebotador_baja		;ad55
	ld a,(iy+00ah)		;ad57   ; +0x0A Y
	cp 018h		;ad5a
	jr c,rebota_techo		;ad5c
	call curva_paso		;ad5e   ; curva_paso: HL = el punto de la curva +9
	ld b,(hl)			;ad61
	ld a,(iy+00ah)		;ad62   ; +0x0A Y
	sub b			;ad65
	ld (iy+00ah),a		;ad66   ; +0x0A Y
	ld a,(iy+00dh)		;ad69   ; +0x0D lineas en la fila
	sub b			;ad6c
	jr c,rebotador_fila		;ad6d
	ld (iy+00dh),a		;ad6f   ; +0x0D lineas en la fila
	jr rebotador_techo		;ad72
rebotador_fila:		; Cambio de fila
	and 007h		;ad74
	ld (iy+00dh),a		;ad76   ; +0x0D lineas en la fila
	inc (iy+00ch)		;ad79   ; +0x0C fila en el mapa
rebotador_techo:		; Choca arriba?
	ld bc,00108h		;ad7c
	call casilla_enemigo		;ad7f   ; casilla_enemigo: La casilla del mapa en
	cp 050h		;ad82   ; pared? (las casillas de 0x50 en adelante)
	jp c,rebotador_toca		;ad84   ; rebotador_toca: Mueve y mira si toca al jugador
rebota_techo:		; Rebota contra el techo
	ld a,(iy+007h)		;ad87   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;ad8a
	jr nz,rebota_techo_2		;ad8b
	ld (iy+007h),001h		;ad8d   ; +0x07 direccion (0 der, 0xFF izq)
	jr rebote_suelo_pared		;ad91
rebota_techo_2:		; Direccion 2
	ld (iy+007h),002h		;ad93   ; +0x07 direccion (0 der, 0xFF izq)
rebote_suelo_pared:		; Las paredes que se rompen dan igual
	ld a,(hl)			;ad97
	and 0f0h		;ad98
	cp 050h		;ad9a   ; pared? (las casillas de 0x50 en adelante)
	jr z,L_ADA4		;ad9c
	cp 060h		;ad9e
	jr z,L_ADA6		;ada0
	jr rebotador_toca		;ada2
L_ADA4:
	jr rebotador_toca		;ada4
L_ADA6:
	jr rebotador_toca		;ada6
rebotador_baja:		; Abajo
	ld a,(iy+00ah)		;ada8   ; +0x0A Y
	cp 0d8h		;adab
	jr nc,rebota_suelo		;adad
	call curva_paso		;adaf   ; curva_paso: HL = el punto de la curva +9
	ld a,(hl)			;adb2
	add a,(iy+00ah)		;adb3   ; +0x0A Y
	ld (iy+00ah),a		;adb6   ; +0x0A Y
	ld a,(hl)			;adb9
	add a,(iy+00dh)		;adba   ; +0x0D lineas en la fila
	ld (iy+00dh),a		;adbd   ; +0x0D lineas en la fila
	cp 008h		;adc0
	jr c,L_ADCC		;adc2
	and 007h		;adc4
	ld (iy+00dh),a		;adc6   ; +0x0D lineas en la fila
	dec (iy+00ch)		;adc9   ; +0x0C fila en el mapa
L_ADCC:
	ld bc,00e08h		;adcc
	call casilla_enemigo		;adcf   ; casilla_enemigo: La casilla del mapa en
	cp 050h		;add2   ; pared? (las casillas de 0x50 en adelante)
	jr c,rebotador_toca		;add4
rebota_suelo:		; Rebota contra el suelo
	ld a,(iy+007h)		;add6   ; +0x07 direccion (0 der, 0xFF izq)
	cp 001h		;add9
	jr nz,rebota_suelo_2		;addb
	ld (iy+007h),000h		;addd   ; +0x07 direccion (0 der, 0xFF izq)
	jr rebote_suelo_pared		;ade1
rebota_suelo_2:		; Direccion 3
	ld (iy+007h),003h		;ade3   ; +0x07 direccion (0 der, 0xFF izq)
	jr rebote_suelo_pared		;ade7
rebotador_toca:		; Mueve y mira si toca al jugador
	call sigue_en_vista		;ade9   ; sigue_en_vista: Sigue en la vista
	jp c,sale_de_pantalla		;adec   ; sale_de_pantalla: Fuera de la vista
dibujo_paso:		; Dibujo base + el paso (0xE643) y el sprite
	ld b,(iy+00eh)		;adef   ; +0x0E dibujo base
	ld a,(0e643h)		;adf2
	and 030h		;adf5
	rrca			;adf7
	add a,b			;adf8
	ld (iy+002h),a		;adf9   ; +0x02 dibujo
	add a,004h		;adfc
	ld (iy+012h),a		;adfe   ; +0x12 dibujo del segundo
	jp sprite_en_sitio		;ae01   ; sprite_en_sitio: El sprite

; ----------------------------------------------------------------------
; ===== Los que van pegados a las paredes =====
; ----------------------------------------------------------------------
trepador:		; Enemigo que va pegado a las paredes dandoles la vuelta (tipos 5 y 0x15): el 5 por fuera (+3 = 0), el 0x15 por dentro (+3 = 1)
	ld a,(iy+005h)		;ae04   ; +0x05 estado
	and a			;ae07
	jp nz,trepador_espera		;ae08   ; trepador_espera: Estado 1
	call entra_en_vista		;ae0b   ; entra_en_vista: El enemigo esta en las 25 filas que se ven
	jr nc,trepador_en_vista		;ae0e
	ld (iy+005h),003h		;ae10   ; +0x05 estado
	jr L_AE1A		;ae14
trepador_en_vista:		; En la vista: estado 2 (si no, 3)
	ld (iy+005h),002h		;ae16   ; +0x05 estado
L_AE1A:
	ld a,(iy+004h)		;ae1a   ; +0x04 tipo
	ld (iy+01eh),a		;ae1d   ; +0x1E tipo de antes
	ld a,(iy+004h)		;ae20   ; +0x04 tipo
	cp 005h		;ae23
	jr nz,trepador_dentro		;ae25
	ld (iy+003h),000h		;ae27   ; +0x03 color
	jr trepador_nace		;ae2b
trepador_dentro:		; El 0x15: +3 = 1
	ld (iy+003h),001h		;ae2d   ; +0x03 color
trepador_nace:		; Esperas al azar, curva 0xFC, dibujo 0x80
	ld a,r		;ae31   ; al azar (el registro R)
	and 01fh		;ae33
	add a,010h		;ae35
	ld (iy+01dh),a		;ae37   ; +0x1D espera al azar
	ld (iy+006h),000h		;ae3a   ; +0x06 cuadros
	ld (iy+009h),0fch		;ae3e   ; +0x09 cuadros (recarga)
	ld (iy+00eh),080h		;ae42   ; +0x0E dibujo base
	ld a,(iy+005h)		;ae46   ; +0x05 estado
	cp 003h		;ae49
	ret z			;ae4b
	jp sprite_en_sitio		;ae4c   ; sprite_en_sitio: El sprite
ret_suelto_ae4f:		; `ret` sin llamar (ni puntero en la ROM)
	ret			;ae4f
trepador_espera:		; Estado 1: espera
	cp 001h		;ae50
	jp nz,trepador_mueve		;ae52   ; trepador_mueve: Direccion 1
	call sigue_en_vista		;ae55   ; sigue_en_vista: Sigue en la vista
	ret nc			;ae58
	ld (iy+005h),003h		;ae59   ; +0x05 estado
	ret			;ae5d
trepador_mueve:		; Direccion 1: a la derecha por encima de la pared; si se le acaba, gira hacia abajo (3) o hacia arriba (2)
	inc (iy+006h)		;ae5e   ; +0x06 cuadros
	ld a,(iy+007h)		;ae61   ; +0x07 direccion (0 der, 0xFF izq)
	cp 001h		;ae64
	jp nz,trepador_izq		;ae66   ; trepador_izq: Direccion 0
	call curva_paso		;ae69   ; curva_paso: HL = el punto de la curva +9
	ld a,(hl)			;ae6c
	add a,(iy+00bh)		;ae6d   ; +0x0B X
	ld (iy+00bh),a		;ae70   ; +0x0B X
	ld a,(iy+003h)		;ae73   ; +0x03 color
	and a			;ae76
	jr nz,trepador_dentro_der		;ae77
	ld bc,00110h		;ae79
	call casilla_enemigo		;ae7c   ; casilla_enemigo: La casilla del mapa en
	jr nc,trepador_gira_abajo		;ae7f
	ld de,00020h		;ae81
	ld a,(iy+00dh)		;ae84   ; +0x0D lineas en la fila
	add a,001h		;ae87
	and 007h		;ae89
	cp 005h		;ae8b
	jr c,L_AE90		;ae8d
	add hl,de			;ae8f
L_AE90:
	add hl,de			;ae90
	ld a,(hl)			;ae91
	cp 050h		;ae92   ; pared? (las casillas de 0x50 en adelante)
	jr nc,trepador_gira_abajo		;ae94
	ld bc,00c10h		;ae96
	call tiro_en		;ae99   ; tiro_en: Algun tiro de 0xE740
	jr c,trepador_esquina		;ae9c
trepador_gira_abajo:		; Gira: direccion 3
	ld (iy+017h),000h		;ae9e
	ld (iy+007h),003h		;aea2   ; +0x07 direccion (0 der, 0xFF izq)
	jp trepador_sigue		;aea6   ; trepador_sigue: Despues de moverse
trepador_dentro_der:		; El 0x15 a la derecha, por debajo
	ld bc,00f10h		;aea9
	call casilla_enemigo		;aeac   ; casilla_enemigo: La casilla del mapa en
	jr nc,trepador_gira_arriba		;aeaf
	ld de,0ffe0h		;aeb1
	ld a,(iy+00dh)		;aeb4   ; +0x0D lineas en la fila
	add a,00fh		;aeb7
	and 007h		;aeb9
	cp 003h		;aebb
	jr nc,L_AEC0		;aebd
	add hl,de			;aebf
L_AEC0:
	add hl,de			;aec0
	ld a,(hl)			;aec1
	cp 050h		;aec2   ; pared? (las casillas de 0x50 en adelante)
	jr nc,trepador_gira_arriba		;aec4
	ld bc,00410h		;aec6
	call tiro_en		;aec9   ; tiro_en: Algun tiro de 0xE740
	jr c,trepador_esquina		;aecc
trepador_gira_arriba:		; Gira: direccion 2
	ld (iy+017h),000h		;aece
	ld (iy+007h),002h		;aed2   ; +0x07 direccion (0 der, 0xFF izq)
	jp trepador_sigue		;aed6   ; trepador_sigue: Despues de moverse
trepador_esquina:		; En una esquina (+0x17 = 2): mira la casilla de al lado y los tiros clavados para seguir la pared
	ld a,(iy+017h)		;aed9
	cp 002h		;aedc
	jr nz,trepador_esquina_2		;aede
	ld bc,00010h		;aee0
	call casilla_enemigo		;aee3   ; casilla_enemigo: La casilla del mapa en
	jp nc,trepador_sigue		;aee6   ; trepador_sigue: Despues de moverse
	ld a,(iy+00bh)		;aee9   ; +0x0B X
	and 007h		;aeec
	ld d,a			;aeee
	cp 007h		;aeef
	jr nc,L_AEF4		;aef1
	dec hl			;aef3
L_AEF4:
	dec hl			;aef4
	ld a,(hl)			;aef5
	cp 050h		;aef6   ; pared? (las casillas de 0x50 en adelante)
	jp nc,trepador_sigue		;aef8   ; trepador_sigue: Despues de moverse
	ld bc,00001h		;aefb
	call tiro_en		;aefe   ; tiro_en: Algun tiro de 0xE740
	jp nc,trepador_sigue		;af01   ; trepador_sigue: Despues de moverse
	ld a,d			;af04
	cp 007h		;af05
	jr nz,L_AF0A		;af07
	dec hl			;af09
L_AF0A:
	ld a,(hl)			;af0a
	cp 050h		;af0b   ; pared? (las casillas de 0x50 en adelante)
	jr nc,trepador_esquina_gira		;af0d
	ld bc,00000h		;af0f
	call tiro_en		;af12   ; tiro_en: Algun tiro de 0xE740
	jp c,trepador_sigue		;af15   ; trepador_sigue: Despues de moverse
trepador_esquina_gira:		; Gira hacia arriba
	ld (iy+007h),002h		;af18   ; +0x07 direccion (0 der, 0xFF izq)
	ld (iy+017h),001h		;af1c
	jp trepador_sigue		;af20   ; trepador_sigue: Despues de moverse
trepador_esquina_2:		; La otra esquina
	ld bc,01010h		;af23
	call casilla_enemigo		;af26   ; casilla_enemigo: La casilla del mapa en
	jp nc,trepador_sigue		;af29   ; trepador_sigue: Despues de moverse
	ld a,(iy+00bh)		;af2c   ; +0x0B X
	and 007h		;af2f
	ld d,a			;af31
	cp 007h		;af32
	jr nc,L_AF37		;af34
	dec hl			;af36
L_AF37:
	dec hl			;af37
	ld a,(hl)			;af38
	cp 050h		;af39   ; pared? (las casillas de 0x50 en adelante)
	jp nc,trepador_sigue		;af3b   ; trepador_sigue: Despues de moverse
	ld bc,01001h		;af3e
	call tiro_en		;af41   ; tiro_en: Algun tiro de 0xE740
	jp nc,trepador_sigue		;af44   ; trepador_sigue: Despues de moverse
	ld a,d			;af47
	cp 007h		;af48
	jr nz,trepador_esquina_3		;af4a
	dec hl			;af4c
trepador_esquina_3:		; Sigue mirando la esquina
	ld a,(hl)			;af4d
	cp 050h		;af4e   ; pared? (las casillas de 0x50 en adelante)
	jr nc,trepador_esquina_hecha		;af50
	ld bc,01000h		;af52
	call tiro_en		;af55   ; tiro_en: Algun tiro de 0xE740
	jp c,trepador_sigue		;af58   ; trepador_sigue: Despues de moverse
trepador_esquina_hecha:		; Gira
	ld (iy+007h),003h		;af5b   ; +0x07 direccion (0 der, 0xFF izq)
	ld (iy+017h),001h		;af5f
	jp trepador_sigue		;af63   ; trepador_sigue: Despues de moverse
trepador_izq:		; Direccion 0: a la izquierda (el 5 por debajo de la pared, el 0x15 por encima); al acabarse la pared gira arriba o abajo
	and a			;af66
	jp nz,trepador_arriba		;af67   ; trepador_arriba: Direccion 2
	call curva_paso		;af6a   ; curva_paso: HL = el punto de la curva +9
	ld b,(hl)			;af6d
	ld a,(iy+00bh)		;af6e   ; +0x0B X
	sub b			;af71
	ld (iy+00bh),a		;af72   ; +0x0B X
	ld a,(iy+003h)		;af75   ; +0x03 color
	and a			;af78
	jr nz,trepador_izq_dentro		;af79
	ld bc,00f00h		;af7b
	call casilla_enemigo		;af7e   ; casilla_enemigo: La casilla del mapa en
	jr nc,trepador_izq_gira		;af81
	ld de,0ffe0h		;af83
	ld a,(iy+00dh)		;af86   ; +0x0D lineas en la fila
	add a,00fh		;af89
	and 007h		;af8b
	cp 003h		;af8d
	jr nc,trepador_izq_mira		;af8f
	add hl,de			;af91
trepador_izq_mira:		; Mira la casilla y los tiros del borde
	add hl,de			;af92
	ld a,(hl)			;af93
	cp 050h		;af94   ; pared? (las casillas de 0x50 en adelante)
	jr nc,trepador_izq_gira		;af96
	ld bc,00400h		;af98
	call tiro_en		;af9b   ; tiro_en: Algun tiro de 0xE740
	jr c,trepador_izq_esquina		;af9e
trepador_izq_gira:		; Gira hacia arriba (2)
	ld (iy+017h),001h		;afa0
	ld (iy+007h),002h		;afa4   ; +0x07 direccion (0 der, 0xFF izq)
	jp trepador_sigue		;afa8   ; trepador_sigue: Despues de moverse
trepador_izq_dentro:		; El 0x15
	ld bc,00100h		;afab
	call casilla_enemigo		;afae   ; casilla_enemigo: La casilla del mapa en
	jr nc,trepador_izq_dentro_gira		;afb1
	ld de,00020h		;afb3
	ld a,(iy+00dh)		;afb6   ; +0x0D lineas en la fila
	add a,001h		;afb9
	and 007h		;afbb
	cp 005h		;afbd
	jr c,trepador_izq_dentro_mira		;afbf
	add hl,de			;afc1
trepador_izq_dentro_mira:		; Mira el borde
	add hl,de			;afc2
	ld a,(hl)			;afc3
	cp 050h		;afc4   ; pared? (las casillas de 0x50 en adelante)
	jr nc,trepador_izq_dentro_gira		;afc6
	ld bc,00c00h		;afc8
	call tiro_en		;afcb   ; tiro_en: Algun tiro de 0xE740
	jr c,trepador_izq_esquina		;afce
trepador_izq_dentro_gira:		; Gira hacia abajo (3)
	ld (iy+017h),001h		;afd0
	ld (iy+007h),003h		;afd4   ; +0x07 direccion (0 der, 0xFF izq)
	jp trepador_sigue		;afd8   ; trepador_sigue: Despues de moverse
trepador_izq_esquina:		; En la esquina (+0x17): sigue la pared al otro lado
	ld a,(iy+017h)		;afdb
	cp 002h		;afde
	jr nz,trepador_izq_esq_3		;afe0
	ld bc,00001h		;afe2
	call casilla_enemigo		;afe5   ; casilla_enemigo: La casilla del mapa en
	jp nc,trepador_sigue		;afe8   ; trepador_sigue: Despues de moverse
	ld a,(iy+00bh)		;afeb   ; +0x0B X
	add a,001h		;afee
	and 007h		;aff0
	ld d,a			;aff2
	cp 002h		;aff3
	jr c,trepador_izq_esq_mira		;aff5
	inc hl			;aff7
trepador_izq_esq_mira:		; Casilla y tiros
	inc hl			;aff8
	ld a,(hl)			;aff9
	cp 050h		;affa   ; pared? (las casillas de 0x50 en adelante)
	jp nc,trepador_sigue		;affc   ; trepador_sigue: Despues de moverse
	ld bc,0000fh		;afff
	call tiro_en		;b002   ; tiro_en: Algun tiro de 0xE740
	jp nc,trepador_sigue		;b005   ; trepador_sigue: Despues de moverse
	ld a,d			;b008
	cp 001h		;b009
	jr nz,trepador_izq_esq_2		;b00b
	inc hl			;b00d
trepador_izq_esq_2:		; El otro lado de la esquina
	ld a,(hl)			;b00e
	cp 050h		;b00f   ; pared? (las casillas de 0x50 en adelante)
	jr nc,trepador_izq_esq_gira		;b011
	ld bc,00010h		;b013
	call tiro_en		;b016   ; tiro_en: Algun tiro de 0xE740
	jp c,trepador_sigue		;b019   ; trepador_sigue: Despues de moverse
trepador_izq_esq_gira:		; Gira hacia arriba
	ld (iy+007h),002h		;b01c   ; +0x07 direccion (0 der, 0xFF izq)
	ld (iy+017h),000h		;b020
	jp trepador_sigue		;b024   ; trepador_sigue: Despues de moverse
trepador_izq_esq_3:		; La esquina del 0x15
	ld bc,01001h		;b027
	call casilla_enemigo		;b02a   ; casilla_enemigo: La casilla del mapa en
	jp nc,trepador_sigue		;b02d   ; trepador_sigue: Despues de moverse
	ld a,(iy+00bh)		;b030   ; +0x0B X
	add a,001h		;b033
	and 007h		;b035
	ld d,a			;b037
	cp 002h		;b038
	jr c,trepador_izq_esq_3_mira		;b03a
	inc hl			;b03c
trepador_izq_esq_3_mira:		; Casilla y tiros
	inc hl			;b03d
	ld a,(hl)			;b03e
	cp 050h		;b03f   ; pared? (las casillas de 0x50 en adelante)
	jp nc,trepador_sigue		;b041   ; trepador_sigue: Despues de moverse
	ld bc,0100fh		;b044
	call tiro_en		;b047   ; tiro_en: Algun tiro de 0xE740
	jp nc,trepador_sigue		;b04a   ; trepador_sigue: Despues de moverse
	ld a,d			;b04d
	cp 001h		;b04e
	jr nz,trepador_izq_esq_4		;b050
	inc hl			;b052
trepador_izq_esq_4:		; El otro lado
	ld a,(hl)			;b053
	cp 050h		;b054   ; pared? (las casillas de 0x50 en adelante)
	jr nc,trepador_izq_esq_gira_2		;b056
	ld bc,01010h		;b058
	call tiro_en		;b05b   ; tiro_en: Algun tiro de 0xE740
	jp c,trepador_sigue		;b05e   ; trepador_sigue: Despues de moverse
trepador_izq_esq_gira_2:		; Gira hacia abajo
	ld (iy+007h),003h		;b061   ; +0x07 direccion (0 der, 0xFF izq)
	ld (iy+017h),000h		;b065
	jp trepador_sigue		;b069   ; trepador_sigue: Despues de moverse
trepador_arriba:		; Direccion 2: sube por la pared; al acabarse gira a un lado
	cp 002h		;b06c
	jp nz,trepador_abajo		;b06e   ; trepador_abajo: Direccion 3
	call curva_paso		;b071   ; curva_paso: HL = el punto de la curva +9
	ld b,(hl)			;b074
	ld a,(iy+00ah)		;b075   ; +0x0A Y
	sub b			;b078
	ld (iy+00ah),a		;b079   ; +0x0A Y
	ld a,(iy+00dh)		;b07c   ; +0x0D lineas en la fila
	sub b			;b07f
	jr c,trepador_arriba_fila		;b080
	ld (iy+00dh),a		;b082   ; +0x0D lineas en la fila
	jr trepador_arriba_mira		;b085
trepador_arriba_fila:		; Cambio de fila
	and 007h		;b087
	ld (iy+00dh),a		;b089   ; +0x0D lineas en la fila
	inc (iy+00ch)		;b08c   ; +0x0C fila en el mapa
trepador_arriba_mira:		; El 5 o el 0x15
	ld a,(iy+003h)		;b08f   ; +0x03 color
	and a			;b092
	jr nz,trepador_arriba_dentro		;b093
	ld bc,00001h		;b095
	call casilla_enemigo		;b098   ; casilla_enemigo: La casilla del mapa en
	jr nc,trepador_arriba_gira		;b09b
	ld a,(iy+00bh)		;b09d   ; +0x0B X
	add a,001h		;b0a0
	and 007h		;b0a2
	cp 005h		;b0a4
	jr c,trepador_arriba_borde		;b0a6
	inc hl			;b0a8
trepador_arriba_borde:		; Casilla y tiros del borde
	inc hl			;b0a9
	ld a,(hl)			;b0aa
	cp 050h		;b0ab   ; pared? (las casillas de 0x50 en adelante)
	jr nc,trepador_arriba_gira		;b0ad
	ld bc,0000ch		;b0af
	call tiro_en		;b0b2   ; tiro_en: Algun tiro de 0xE740
	jr c,trepador_arriba_esquina		;b0b5
trepador_arriba_gira:		; Gira a la derecha (1)
	ld (iy+017h),002h		;b0b7
	ld (iy+007h),001h		;b0bb   ; +0x07 direccion (0 der, 0xFF izq)
	jp trepador_sigue		;b0bf   ; trepador_sigue: Despues de moverse
trepador_arriba_dentro:		; El 0x15
	ld bc,0000fh		;b0c2
	call casilla_enemigo		;b0c5   ; casilla_enemigo: La casilla del mapa en
	jr nc,trepador_arriba_dentro_gira		;b0c8
	ld a,(iy+00bh)		;b0ca   ; +0x0B X
	add a,00fh		;b0cd
	and 007h		;b0cf
	cp 003h		;b0d1
	jr nc,trepador_arriba_dentro_borde		;b0d3
	dec hl			;b0d5
trepador_arriba_dentro_borde:		; Casilla y tiros
	dec hl			;b0d6
	ld a,(hl)			;b0d7
	cp 050h		;b0d8   ; pared? (las casillas de 0x50 en adelante)
	jr nc,trepador_arriba_dentro_gira		;b0da
	ld bc,00001h		;b0dc
	call tiro_en		;b0df   ; tiro_en: Algun tiro de 0xE740
	jr c,trepador_arriba_esquina		;b0e2
trepador_arriba_dentro_gira:		; Gira a la izquierda (0)
	ld (iy+017h),002h		;b0e4
	ld (iy+007h),000h		;b0e8   ; +0x07 direccion (0 der, 0xFF izq)
	jp trepador_sigue		;b0ec   ; trepador_sigue: Despues de moverse
trepador_arriba_esquina:		; En la esquina
	ld a,(iy+017h)		;b0ef
	and a			;b0f2
	jr nz,trepador_arriba_esq_3		;b0f3
	ld bc,00110h		;b0f5
	call casilla_enemigo		;b0f8   ; casilla_enemigo: La casilla del mapa en
	jp nc,trepador_sigue		;b0fb   ; trepador_sigue: Despues de moverse
	ld de,00020h		;b0fe
	ld a,(iy+00dh)		;b101   ; +0x0D lineas en la fila
	add a,001h		;b104
	and 007h		;b106
	cp 001h		;b108
	jr nc,trepador_arriba_esq_mira		;b10a
	add hl,de			;b10c
trepador_arriba_esq_mira:		; Casilla y tiros
	add hl,de			;b10d
	ld a,(hl)			;b10e
	cp 050h		;b10f   ; pared? (las casillas de 0x50 en adelante)
	jp nc,trepador_sigue		;b111   ; trepador_sigue: Despues de moverse
	ld bc,00f10h		;b114
	call tiro_en		;b117   ; tiro_en: Algun tiro de 0xE740
	jp nc,trepador_sigue		;b11a   ; trepador_sigue: Despues de moverse
	ld a,(iy+00dh)		;b11d   ; +0x0D lineas en la fila
	and a			;b120
	jr nz,trepador_arriba_esq_2		;b121
	add hl,de			;b123
trepador_arriba_esq_2:		; El otro lado
	ld a,(hl)			;b124
	cp 050h		;b125   ; pared? (las casillas de 0x50 en adelante)
	jr nc,trepador_arriba_esq_gira		;b127
	ld bc,01010h		;b129
	call tiro_en		;b12c   ; tiro_en: Algun tiro de 0xE740
	jp c,trepador_sigue		;b12f   ; trepador_sigue: Despues de moverse
trepador_arriba_esq_gira:		; Gira a la derecha
	ld (iy+007h),001h		;b132   ; +0x07 direccion (0 der, 0xFF izq)
	ld (iy+017h),003h		;b136
	jp trepador_sigue		;b13a   ; trepador_sigue: Despues de moverse
trepador_arriba_esq_3:		; La esquina del 0x15
	ld bc,00100h		;b13d
	call casilla_enemigo		;b140   ; casilla_enemigo: La casilla del mapa en
	jp nc,trepador_sigue		;b143   ; trepador_sigue: Despues de moverse
	ld de,00020h		;b146
	ld a,(iy+00dh)		;b149   ; +0x0D lineas en la fila
	add a,001h		;b14c
	and 007h		;b14e
	cp 002h		;b150
	jr c,trepador_arriba_esq_3_mira		;b152
	add hl,de			;b154
trepador_arriba_esq_3_mira:		; Casilla y tiros
	add hl,de			;b155
	ld a,(hl)			;b156
	cp 050h		;b157   ; pared? (las casillas de 0x50 en adelante)
	jp nc,trepador_sigue		;b159   ; trepador_sigue: Despues de moverse
	ld bc,00f00h		;b15c
	call tiro_en		;b15f   ; tiro_en: Algun tiro de 0xE740
	jp nc,trepador_sigue		;b162   ; trepador_sigue: Despues de moverse
	ld a,(iy+00dh)		;b165   ; +0x0D lineas en la fila
	cp 002h		;b168
	jr nc,trepador_arriba_esq_4		;b16a
	add hl,de			;b16c
trepador_arriba_esq_4:		; El otro lado
	ld a,(hl)			;b16d
	cp 050h		;b16e   ; pared? (las casillas de 0x50 en adelante)
	jr nc,trepador_arriba_esq_gira_2		;b170
	ld bc,01000h		;b172
	call tiro_en		;b175   ; tiro_en: Algun tiro de 0xE740
	jp c,trepador_sigue		;b178   ; trepador_sigue: Despues de moverse
trepador_arriba_esq_gira_2:		; Gira a la izquierda
	ld (iy+007h),000h		;b17b   ; +0x07 direccion (0 der, 0xFF izq)
	ld (iy+017h),003h		;b17f
	jp trepador_sigue		;b183   ; trepador_sigue: Despues de moverse
trepador_abajo:		; Direccion 3: baja por la pared; al acabarse gira a un lado
	call curva_paso		;b186   ; curva_paso: HL = el punto de la curva +9
	ld a,(hl)			;b189
	add a,(iy+00ah)		;b18a   ; +0x0A Y
	ld (iy+00ah),a		;b18d   ; +0x0A Y
	ld a,(hl)			;b190
	add a,(iy+00dh)		;b191   ; +0x0D lineas en la fila
	ld (iy+00dh),a		;b194   ; +0x0D lineas en la fila
	cp 008h		;b197
	jr c,L_B1A3		;b199
	and 007h		;b19b
	ld (iy+00dh),a		;b19d   ; +0x0D lineas en la fila
	dec (iy+00ch)		;b1a0   ; +0x0C fila en el mapa
L_B1A3:
	ld a,(iy+003h)		;b1a3   ; +0x03 color
	and a			;b1a6
	jr nz,trepador_abajo_dentro		;b1a7
	ld bc,0100fh		;b1a9
	call casilla_enemigo		;b1ac   ; casilla_enemigo: La casilla del mapa en
	jr nc,L_B1CB		;b1af
	ld a,(iy+00bh)		;b1b1   ; +0x0B X
	add a,00fh		;b1b4
	and 007h		;b1b6
	cp 003h		;b1b8
	jr nc,L_B1BD		;b1ba
	dec hl			;b1bc
L_B1BD:
	dec hl			;b1bd
	ld a,(hl)			;b1be
	cp 050h		;b1bf   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_B1CB		;b1c1
	ld bc,01004h		;b1c3
	call tiro_en		;b1c6   ; tiro_en: Algun tiro de 0xE740
	jr c,trepador_abajo_esquina		;b1c9
L_B1CB:
	ld (iy+017h),003h		;b1cb
	ld (iy+007h),000h		;b1cf   ; +0x07 direccion (0 der, 0xFF izq)
	jp trepador_sigue		;b1d3   ; trepador_sigue: Despues de moverse
trepador_abajo_dentro:		; El 0x15: gira a la derecha
	ld bc,01001h		;b1d6
	call casilla_enemigo		;b1d9   ; casilla_enemigo: La casilla del mapa en
	jr nc,L_B1F8		;b1dc
	ld a,(iy+00bh)		;b1de   ; +0x0B X
	add a,001h		;b1e1
	and 007h		;b1e3
	cp 005h		;b1e5
	jr c,L_B1EA		;b1e7
	inc hl			;b1e9
L_B1EA:
	inc hl			;b1ea
	ld a,(hl)			;b1eb
	cp 050h		;b1ec   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_B1F8		;b1ee
	ld bc,0100ch		;b1f0
	call tiro_en		;b1f3   ; tiro_en: Algun tiro de 0xE740
	jr c,trepador_abajo_esquina		;b1f6
L_B1F8:
	ld (iy+017h),003h		;b1f8
	ld (iy+007h),001h		;b1fc   ; +0x07 direccion (0 der, 0xFF izq)
	jp trepador_sigue		;b200   ; trepador_sigue: Despues de moverse
trepador_abajo_esquina:		; En la esquina
	ld a,(iy+017h)		;b203
	and a			;b206
	jr nz,L_B24D		;b207
	ld bc,01010h		;b209
	call casilla_enemigo		;b20c   ; casilla_enemigo: La casilla del mapa en
	jp nc,trepador_sigue		;b20f   ; trepador_sigue: Despues de moverse
	ld bc,0ffe0h		;b212
	ld a,(iy+00dh)		;b215   ; +0x0D lineas en la fila
	ld d,a			;b218
	cp 007h		;b219
	jr nc,L_B21E		;b21b
	add hl,bc			;b21d
L_B21E:
	add hl,bc			;b21e
	ld a,(hl)			;b21f
	cp 050h		;b220   ; pared? (las casillas de 0x50 en adelante)
	jr nc,trepador_sigue		;b222
	ld bc,00110h		;b224
	call tiro_en		;b227   ; tiro_en: Algun tiro de 0xE740
	jr nc,trepador_sigue		;b22a
	ld a,d			;b22c
	cp 007h		;b22d
	jr nz,L_B235		;b22f
	ld bc,0ffe0h		;b231
	add hl,bc			;b234
L_B235:
	ld a,(hl)			;b235
	cp 050h		;b236   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_B243		;b238
	ld bc,00010h		;b23a
	call tiro_en		;b23d   ; tiro_en: Algun tiro de 0xE740
	jp c,trepador_sigue		;b240   ; trepador_sigue: Despues de moverse
L_B243:
	ld (iy+007h),001h		;b243   ; +0x07 direccion (0 der, 0xFF izq)
	ld (iy+017h),002h		;b247
	jr trepador_sigue		;b24b
L_B24D:
	ld bc,01000h		;b24d
	call casilla_enemigo		;b250   ; casilla_enemigo: La casilla del mapa en
	jp nc,trepador_sigue		;b253   ; trepador_sigue: Despues de moverse
	ld bc,0ffe0h		;b256
	ld a,(iy+00dh)		;b259   ; +0x0D lineas en la fila
	ld d,a			;b25c
	cp 007h		;b25d
	jr nc,L_B262		;b25f
	add hl,bc			;b261
L_B262:
	add hl,bc			;b262
	ld a,(hl)			;b263
	cp 050h		;b264   ; pared? (las casillas de 0x50 en adelante)
	jr nc,trepador_sigue		;b266
	ld bc,00100h		;b268
	call tiro_en		;b26b   ; tiro_en: Algun tiro de 0xE740
	jr nc,trepador_sigue		;b26e
	ld a,d			;b270
	cp 007h		;b271
	jr nz,L_B279		;b273
	ld bc,0ffe0h		;b275
	add hl,bc			;b278
L_B279:
	ld a,(hl)			;b279
	cp 050h		;b27a   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_B286		;b27c
	ld bc,00000h		;b27e
	call tiro_en		;b281   ; tiro_en: Algun tiro de 0xE740
	jr c,trepador_sigue		;b284
L_B286:
	ld (iy+007h),000h		;b286   ; +0x07 direccion (0 der, 0xFF izq)
	ld (iy+017h),002h		;b28a
trepador_sigue:		; Despues de moverse: si sale de la vista, deja el hueco y espera (estado 3); si no, su dibujo
	ld a,(iy+005h)		;b28e   ; +0x05 estado
	cp 003h		;b291
	jr z,trepador_vuelve		;b293
	ld (iy+005h),002h		;b295   ; +0x05 estado
	call sigue_en_vista		;b299   ; sigue_en_vista: Sigue en la vista
	jr nc,trepador_dibujo		;b29c
	ld a,(iy+004h)		;b29e   ; +0x04 tipo
	ld (iy+01eh),a		;b2a1   ; +0x1E tipo de antes
	ld (iy+005h),003h		;b2a4   ; +0x05 estado
	call borra_hueco_jefe		;b2a8   ; borra_hueco_jefe: Borra el hueco del jefe del numero de IY
	ret			;b2ab
trepador_vuelve:		; Estado 3: al volver a la vista, a nacer
	call entra_en_vista		;b2ac   ; entra_en_vista: El enemigo esta en las 25 filas que se ven
	ret c			;b2af
	ld (iy+005h),000h		;b2b0   ; +0x05 estado
	ret			;b2b4
trepador_dibujo:		; Dibujo: base + el de su direccion (b03:B2E4 el 5, b03:B2E8 el 0x15) + el paso
	ld a,(iy+004h)		;b2b5   ; +0x04 tipo
	cp 005h		;b2b8
	jr nz,L_B2C1		;b2ba
	ld hl,0b2e4h		;b2bc
	jr L_B2C4		;b2bf
L_B2C1:
	ld hl,0b2e8h		;b2c1
L_B2C4:
	ld a,(iy+007h)		;b2c4   ; +0x07 direccion (0 der, 0xFF izq)
	add a,l			;b2c7   ; HL + A
	jr nc,L_B2CB		;b2c8
	inc h			;b2ca   ; acarreo
L_B2CB:
	ld l,a			;b2cb
	ld a,(hl)			;b2cc
	ld b,(iy+00eh)		;b2cd   ; +0x0E dibujo base
	add a,b			;b2d0
	ld b,a			;b2d1
	ld a,(0e643h)		;b2d2
	and 010h		;b2d5
	rrca			;b2d7
	add a,b			;b2d8
	ld (iy+002h),a		;b2d9   ; +0x02 dibujo
	add a,004h		;b2dc
	ld (iy+012h),a		;b2de   ; +0x12 dibujo del segundo
	jp sprite_en_sitio		;b2e1   ; sprite_en_sitio: El sprite

; ----------------------------------------------------------------------
; DATOS trepador_dibujos: Lo que se suma al dibujo por direccion: el 5 y el
;   0x15 (4 + 4)
;   0xb2e4..0xb2ec  (8 bytes)
DATA_trepador_dibujos:
	defb 000h,020h,030h,010h,020h,000h,030h,010h	; b2e4  . 0. .0.

; ======================================================================
; CODIGO 0xb2ec..0xb553  (615 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== Aturdidos y marcas =====
; ----------------------------------------------------------------------
aturdido:		; Tipo 0x11, el enemigo aturdido: cuatro pasos de 12 cuadros (dibujos 0x74-0x80) y luego decide que sale
	ld a,(iy+005h)		;b2ec   ; +0x05 estado
	and a			;b2ef
	jr nz,aturdido_paso		;b2f0
	inc (iy+005h)		;b2f2   ; +0x05 estado
	ld (iy+006h),00ch		;b2f5   ; +0x06 cuadros
	ld (iy+009h),00ch		;b2f9   ; +0x09 cuadros (recarga)
	ld (iy+002h),074h		;b2fd   ; +0x02 dibujo
	ld (iy+012h),078h		;b301   ; +0x12 dibujo del segundo
	call colores_enemigo		;b305   ; colores_enemigo: Los colores de los dos sprites del enemigo
aturdido_paso:		; Cada 12 cuadros, el dibujo siguiente
	cp 004h		;b308
	jr nc,aturdido_fin		;b30a
	dec (iy+006h)		;b30c   ; +0x06 cuadros
	jr nz,L_B325		;b30f
	ld a,(iy+009h)		;b311   ; +0x09 cuadros (recarga)
	ld (iy+006h),a		;b314   ; +0x06 cuadros
	ld a,(iy+002h)		;b317   ; +0x02 dibujo
	add a,004h		;b31a
	ld (iy+002h),a		;b31c   ; +0x02 dibujo
	ld (iy+012h),a		;b31f   ; +0x12 dibujo del segundo
	inc (iy+005h)		;b322   ; +0x05 estado
L_B325:
	ld a,(iy+005h)		;b325   ; +0x05 estado
	cp 004h		;b328
	jr nc,aturdido_fin		;b32a
aturdido_sprite:		; Un sprite solo, en su sitio
	ld a,(iy+00ah)		;b32c   ; +0x0A Y
	ld (iy+000h),a		;b32f   ; +0x00 Y del sprite
	ld a,(iy+00bh)		;b332   ; +0x0B X
	ld (iy+001h),a		;b335   ; +0x01 X del sprite
	ld (iy+010h),0ech		;b338   ; +0x10 Y del segundo sprite
	jp a_su_hueco		;b33c   ; a_su_hueco: Copia Y, X, dibujo, color y tipo
aturdido_fin:		; Al cuarto paso: el 0 y el 6 vuelven a su hueco (b03:A1F6); los demas, a veces, sueltan una marca
	cp 004h		;b33f
	jr nz,marca_vida		;b341
	ld a,(iy+01eh)		;b343   ; +0x1E tipo de antes
	and a			;b346
	jp z,enemigo_a_jefe		;b347   ; enemigo_a_jefe: Borra la ficha IY
	cp 006h		;b34a
	jp z,enemigo_a_jefe		;b34c   ; enemigo_a_jefe: Borra la ficha IY
	ld a,(0e013h)		;b34f   ; una marca (1 de 8) si es la primera vuelta, no es la fase 0x32 y hace mas de 10 segundos de la ultima (0xE244)
	and a			;b352
	jr nz,se_deshace		;b353
	ld a,(0e010h)		;b355   ; 0xE010 fase (0-0x33)
	cp 032h		;b358
	jr z,se_deshace		;b35a
	ld a,(0e244h)		;b35c   ; 0xE244 segundos desde la ultima cosa o marca
	cp 00bh		;b35f
	jr c,se_deshace		;b361
	ld a,r		;b363   ; al azar (el registro R)
	and 007h		;b365
	cp 007h		;b367
	jr z,marca		;b369
se_deshace:		; Si no: tipo 0x16 (desaparece y revive mas tarde, b03:B578) y suelta el hueco
	ld (iy+004h),016h		;b36b   ; +0x04 tipo
	ld (iy+005h),000h		;b36f   ; +0x05 estado
	call borra_hueco_jefe		;b373   ; borra_hueco_jefe: Borra el hueco del jefe del numero de IY
	ret			;b376
marca:		; La marca: una de las cuatro (0xE643 & 3), dibujo 0x60 + 4n, 2 x 60 cuadros de vida; la proxima cosa 10 segundos mas tarde
	xor a			;b377
	ld (0e244h),a		;b378   ; 0xE244 segundos desde la ultima cosa o marca
	ld a,(0e243h)		;b37b   ; 0xE243 segundos para la cosa siguiente (al azar)
	add a,00ah		;b37e
	ld (0e243h),a		;b380   ; 0xE243 segundos para la cosa siguiente (al azar)
	ld (iy+005h),005h		;b383   ; +0x05 estado
	ld a,(0e643h)		;b387
	and 003h		;b38a
	ld (iy+00eh),a		;b38c   ; +0x0E dibujo base
	rlca			;b38f
	rlca			;b390
	add a,060h		;b391
	ld (iy+002h),a		;b393   ; +0x02 dibujo
	ld (iy+006h),03ch		;b396   ; +0x06 cuadros
	ld (iy+009h),002h		;b39a   ; +0x09 cuadros (recarga)
	ld (iy+010h),0ech		;b39e   ; +0x10 Y del segundo sprite
	ld a,(iy+00eh)		;b3a2   ; colores: los del tipo 3 o los del 0x17
	and 001h		;b3a5
	jr z,L_B3AD		;b3a7
	ld a,003h		;b3a9
	jr L_B3AF		;b3ab
L_B3AD:
	ld a,017h		;b3ad
L_B3AF:
	call colores_tipo		;b3af   ; colores_tipo: Con el tipo en A
marca_vida:		; Cada 60 cuadros, uno menos de vida; al acabarse, humo
	dec (iy+006h)		;b3b2   ; +0x06 cuadros
	jr nz,marca_coger		;b3b5
	ld (iy+006h),03ch		;b3b7   ; +0x06 cuadros
	dec (iy+009h)		;b3bb   ; +0x09 cuadros (recarga)
	jr z,se_deshace		;b3be
marca_coger:		; La coge el jugador (o el 2)? b03:B3E0
	call coge_marca		;b3c0   ; coge_marca: El jugador IX a menos de 8 puntos
	jr c,se_deshace		;b3c3
	ld a,(0e009h)		;b3c5   ; 0xE009 modo: 0 = 1P, 1 = 2P
	and a			;b3c8
	jr z,marca_vista		;b3c9
	push ix		;b3cb   ; guarda IX
	ld ix,0e720h		;b3cd   ; 0xE720 jugador 2
	call coge_marca		;b3d1   ; coge_marca: El jugador IX a menos de 8 puntos
	pop ix		;b3d4
	jr c,se_deshace		;b3d6
marca_vista:		; Si sale de la vista, se pierde
	call sigue_en_vista		;b3d8   ; sigue_en_vista: Sigue en la vista
	jr c,se_deshace		;b3db
	jp aturdido_sprite		;b3dd   ; aturdido_sprite: Un sprite solo, en su sitio
coge_marca:		; El jugador IX a menos de 8 puntos: 200 puntos y la marca a 1 (0xE026 + n); con las cuatro, a la fase de bonificacion
	ld a,(ix+000h)		;b3e0   ; +0x00 Y del sprite de arriba
	ld b,(iy+00ah)		;b3e3   ; +0x0A Y
	sub b			;b3e6
	cp 0f8h		;b3e7   ; a menos de 8 puntos por un lado...
	jr nc,L_B3EF		;b3e9
	cp 008h		;b3eb   ; ...o por el otro
	jr nc,no_cogida		;b3ed
L_B3EF:
	ld a,(ix+001h)		;b3ef   ; +0x01 X
	ld b,(iy+00bh)		;b3f2   ; +0x0B X
	sub b			;b3f5
	cp 0f8h		;b3f6   ; a menos de 8 puntos por un lado...
	jr nc,L_B3FE		;b3f8
	cp 008h		;b3fa   ; ...o por el otro
	jr nc,no_cogida		;b3fc
L_B3FE:
	ld a,002h		;b3fe
	call 05bdfh		;b400   ; suma_centenas: Suma A
	ld a,(iy+00eh)		;b403   ; +0x0E dibujo base
	ld hl,0e026h		;b406   ; 0xE026 marca 0 cogida
	add a,l			;b409
	ld l,a			;b40a
	ld (hl),001h		;b40b
	ld hl,0e026h		;b40d   ; 0xE026 marca 0 cogida
	ld b,004h		;b410
	xor a			;b412
L_B413:
	add a,(hl)			;b413
	inc hl			;b414
	djnz L_B413		;b415
	cp 004h		;b417
	jr nz,cogida		;b419
	ld a,00bh		;b41b   ; las cuatro: 0xE019 = 0x0B, fase superada (0xE61C = 2), la paleta se apaga, y las marcas a 0
	ld (0e019h),a		;b41d   ; 0xE019 fase de bonificacion (contrarreloj)
	ld a,002h		;b420
	ld (0e61ch),a		;b422   ; 0xE61C fase superada
	ld a,001h		;b425
	ld (0e239h),a		;b427   ; 0xE239 fundido de la paleta (1 apaga, 2/3 enciende)
	xor a			;b42a
	ld (0e026h),a		;b42b   ; 0xE026 marca 0 cogida
	ld (0e027h),a		;b42e   ; 0xE027 marca 1 cogida
	ld (0e028h),a		;b431   ; 0xE028 marca 2 cogida
	ld (0e029h),a		;b434   ; 0xE029 marca 3 cogida
cogida:		; Cy = 1
	scf			;b437   ; Cy = 1
	ret			;b438
no_cogida:		; Cy = 0
	and a			;b439   ; Cy = 0
	ret			;b43a

; ----------------------------------------------------------------------
; ===== La cosa que aparece al azar =====
; ----------------------------------------------------------------------
cosa_1d:		; Tipo 0x1D, la marca voladora: aparece por un lado a la altura de un jugador (30 puntos por encima o 51 por debajo) y cruza la pantalla haciendo olas
	ld a,(iy+005h)		;b43b   ; +0x05 estado
	and a			;b43e
	jr nz,marca_vuela		;b43f
	ld (iy+00bh),0ffh		;b441   ; +0x0B X
	ld (iy+001h),0ffh		;b445   ; +0x01 X del sprite
	ld a,(0e009h)		;b449   ; 0xE009 modo: 0 = 1P, 1 = 2P
	and a			;b44c
	jr nz,cosa_j2		;b44d
cosa_altura:		; A la altura del jugador 1
	ld a,(ix+000h)		;b44f   ; +0x00 Y del sprite de arriba
	cp 070h		;b452
	jr c,L_B45A		;b454
	sub 033h		;b456
	jr L_B45C		;b458
L_B45A:
	add a,030h		;b45a
L_B45C:
	ld (iy+00ah),a		;b45c   ; +0x0A Y
	ld a,(ix+001h)		;b45f   ; +0x01 X
	jr cosa_lado		;b462
cosa_j2:		; En 2P, a veces la del jugador 2
	ld a,r		;b464   ; al azar (el registro R)
	and 004h		;b466
	jr nz,cosa_altura		;b468
	ld a,(ix+020h)		;b46a   ; +0x20 jugador 2: Y
	cp 070h		;b46d
	jr c,L_B475		;b46f
	sub 020h		;b471
	jr L_B477		;b473
L_B475:
	add a,020h		;b475
L_B477:
	ld (iy+00ah),a		;b477   ; +0x0A Y
	ld a,(ix+021h)		;b47a
cosa_lado:		; Si el jugador esta a la izquierda, sale por la derecha (+7 = 0) y al reves
	cp 080h		;b47d
	jr nc,L_B487		;b47f
	ld (iy+007h),000h		;b481   ; +0x07 direccion (0 der, 0xFF izq)
	jr marca_voladora		;b485
L_B487:
	ld (iy+007h),0ffh		;b487   ; +0x07 direccion (0 der, 0xFF izq)
marca_voladora:		; Una de las cuatro marcas por turno (0xE241), colores 7 o 0x0C, 2 cuadros por paso
	inc (iy+005h)		;b48b   ; +0x05 estado
	ld (iy+006h),002h		;b48e   ; +0x06 cuadros
	ld (iy+009h),002h		;b492   ; +0x09 cuadros (recarga)
	ld a,(0e241h)		;b496
	inc a			;b499
	and 003h		;b49a
	ld (0e241h),a		;b49c
	ld (iy+00eh),a		;b49f   ; +0x0E dibujo base
	ld b,a			;b4a2
	rlca			;b4a3
	rlca			;b4a4
	add a,060h		;b4a5
	ld (iy+002h),a		;b4a7   ; +0x02 dibujo
	ld a,b			;b4aa
	and 001h		;b4ab
	jr z,L_B4B3		;b4ad
	ld a,007h		;b4af
	jr L_B4B5		;b4b1
L_B4B3:
	ld a,00ch		;b4b3
L_B4B5:
	call color_hueco		;b4b5   ; color_hueco: El color A en las 16 lineas del sprite del hueco IY
	ld a,(iy+005h)		;b4b8   ; +0x05 estado
marca_vuela:		; Cada paso: la ola (b03:B553, 24 pasos arriba y 24 abajo) y un punto de lado; al salir por el otro lado se va
	cp 001h		;b4bb
	jp nz,marca_hecha		;b4bd   ; marca_hecha: Listo
	dec (iy+006h)		;b4c0   ; +0x06 cuadros
	jr nz,marca_voladora_coger		;b4c3
	ld a,(iy+009h)		;b4c5   ; +0x09 cuadros (recarga)
	ld (iy+006h),a		;b4c8   ; +0x06 cuadros
	ld a,(iy+008h)		;b4cb   ; +0x08 persigue
	ld hl,0b553h		;b4ce
	add a,l			;b4d1   ; HL + A
	jr nc,L_B4D5		;b4d2
	inc h			;b4d4   ; acarreo
L_B4D5:
	ld l,a			;b4d5
	ld a,(iy+00ch)		;b4d6   ; +0x0C fila en el mapa
	and a			;b4d9
	ld a,(hl)			;b4da
	jr nz,ola_arriba		;b4db
	add a,(iy+00ah)		;b4dd   ; +0x0A Y
	jr L_B4E7		;b4e0
ola_arriba:		; La otra mitad de la ola
	ld b,a			;b4e2
	ld a,(iy+00ah)		;b4e3   ; +0x0A Y
	sub b			;b4e6
L_B4E7:
	ld (iy+00ah),a		;b4e7   ; +0x0A Y
	ld a,(iy+007h)		;b4ea   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;b4ed
	jr nz,marca_derecha		;b4ee
	dec (iy+00bh)		;b4f0   ; +0x0B X
	ld a,(iy+00bh)		;b4f3   ; +0x0B X
	ld (iy+001h),a		;b4f6   ; +0x01 X del sprite
	cp 004h		;b4f9
	jp c,borra_cosa		;b4fb   ; borra_cosa: Borra la ficha de 16 bytes IY y quita su sprite
	jr ola_paso		;b4fe
marca_derecha:		; Hacia la derecha
	inc (iy+00bh)		;b500   ; +0x0B X
	ld a,(iy+00bh)		;b503   ; +0x0B X
	ld (iy+001h),a		;b506   ; +0x01 X del sprite
	cp 0ffh		;b509
	jr z,ola_paso		;b50b
	cp 0f8h		;b50d
	jp nc,borra_cosa		;b50f   ; borra_cosa: Borra la ficha de 16 bytes IY y quita su sprite
ola_paso:		; Paso de la ola; a los 24, cambia de sentido (+0x0C)
	ld a,(iy+008h)		;b512   ; +0x08 persigue
	inc a			;b515
	ld (iy+008h),a		;b516   ; +0x08 persigue
	cp 018h		;b519
	jr c,marca_voladora_coger		;b51b
	ld a,(iy+00ch)		;b51d   ; +0x0C fila en el mapa
	cpl			;b520
	ld (iy+00ch),a		;b521   ; +0x0C fila en el mapa
	ld (iy+008h),000h		;b524   ; +0x08 persigue
marca_voladora_coger:		; Si sale por arriba o por abajo se va; si la toca un jugador, la coge (b03:B3E0)
	ld a,(iy+00ah)		;b528   ; +0x0A Y
	ld (iy+000h),a		;b52b   ; +0x00 Y del sprite
	cp 0d8h		;b52e
	jp nc,borra_cosa		;b530   ; borra_cosa: Borra la ficha de 16 bytes IY y quita su sprite
	cp 010h		;b533
	jp c,borra_cosa		;b535   ; borra_cosa: Borra la ficha de 16 bytes IY y quita su sprite
	call coge_marca		;b538   ; coge_marca: El jugador IX a menos de 8 puntos
	jp c,borra_cosa		;b53b   ; borra_cosa: Borra la ficha de 16 bytes IY y quita su sprite
	ld a,(0e009h)		;b53e   ; 0xE009 modo: 0 = 1P, 1 = 2P
	and a			;b541
	jr z,marca_hecha		;b542
	push ix		;b544   ; guarda IX
	ld ix,0e720h		;b546   ; 0xE720 jugador 2
	call coge_marca		;b54a   ; coge_marca: El jugador IX a menos de 8 puntos
	pop ix		;b54d
	jp c,borra_cosa		;b54f   ; borra_cosa: Borra la ficha de 16 bytes IY y quita su sprite
marca_hecha:		; Listo
	ret			;b552

; ----------------------------------------------------------------------
; DATOS ola: Los 24 pasos de la ola: puntos arriba o abajo
;   0xb553..0xb56b  (24 bytes)
DATA_ola:
	defb 002h,001h,001h,001h,001h,001h,000h,001h,000h,001h,000h,000h,000h,000h,0ffh,000h	; b553  ................
	defb 0ffh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0feh	; b563  ........

; ======================================================================
; CODIGO 0xb56b..0xb9fe  (1171 bytes)
; ======================================================================


color_hueco:		; El color A en las 16 lineas del sprite del hueco IY (tabla 0xF8xx)
	push af			;b56b
	push iy		;b56c
	pop hl			;b56e   ; HL = la ficha
	ld h,0f8h		;b56f
	ld bc,00010h		;b571
	pop af			;b574
	jp 05d90h		;b575   ; rellena_vram: DE bytes de la VRAM HL con A

; ----------------------------------------------------------------------
; ===== Los que reviven =====
; ----------------------------------------------------------------------
revive:		; Tipo 0x16: el enemigo deshecho. Espera 7 x 60 cuadros (el 6 no), vuelve a salir parpadeando 64 cuadros (sonido 8) y es otra vez su tipo (+0x1E)
	ld a,(iy+005h)		;b578   ; +0x05 estado
	and a			;b57b
	jr nz,revive_espera		;b57c
	ld (iy+006h),03ch		;b57e   ; +0x06 cuadros
	ld (iy+009h),000h		;b582   ; +0x09 cuadros (recarga)
	ld (iy+008h),03ch		;b586   ; +0x08 persigue
	inc (iy+005h)		;b58a   ; +0x05 estado
	ld a,(iy+01eh)		;b58d   ; +0x1E tipo de antes
	cp 006h		;b590
	ret nz			;b592
	inc (iy+005h)		;b593   ; +0x05 estado
	ret			;b596
revive_espera:		; Estado 1: la espera
	cp 001h		;b597
	jr nz,revive_sale		;b599
	dec (iy+006h)		;b59b   ; +0x06 cuadros
	ret nz			;b59e
	ld a,(iy+008h)		;b59f   ; +0x08 persigue
	ld (iy+006h),a		;b5a2   ; +0x06 cuadros
	inc (iy+009h)		;b5a5   ; +0x09 cuadros (recarga)
	ld a,(iy+009h)		;b5a8   ; +0x09 cuadros (recarga)
	cp 007h		;b5ab
	ret c			;b5ad
	inc (iy+005h)		;b5ae   ; +0x05 estado
	ld a,(iy+005h)		;b5b1   ; +0x05 estado
revive_sale:		; Estado 2: al entrar en la vista sale (estado 3)
	cp 002h		;b5b4
	jr nz,revive_parpadea		;b5b6
	call entra_en_vista		;b5b8   ; entra_en_vista: El enemigo esta en las 25 filas que se ven
	jr nc,revive_aparece		;b5bb
	ld (iy+005h),002h		;b5bd   ; +0x05 estado
	ret			;b5c1
revive_aparece:		; Dibujo de su tipo, 64 cuadros, sonido 8
	ld (iy+005h),003h		;b5c2   ; +0x05 estado
	ld (iy+006h),040h		;b5c6   ; +0x06 cuadros
	call dibujo_de_tipo		;b5ca   ; dibujo_de_tipo: El dibujo base del tipo
	ld a,008h		;b5cd
	call 05868h		;b5cf   ; pide_sonido: Efecto A
	jp sprite_en_sitio		;b5d2   ; sprite_en_sitio: El sprite
revive_parpadea:		; Estado 3: parpadea (0xE640); si sale de la vista, espera otra vez
	cp 003h		;b5d5
	jr nz,revive_tipo		;b5d7
	call sigue_en_vista		;b5d9   ; sigue_en_vista: Sigue en la vista
	jr nc,L_B5E5		;b5dc
	ld (iy+005h),002h		;b5de   ; +0x05 estado
	jp borra_hueco_jefe		;b5e2   ; borra_hueco_jefe: Borra el hueco del jefe del numero de IY
L_B5E5:
	dec (iy+006h)		;b5e5   ; +0x06 cuadros
	jr z,revive_hecho		;b5e8
	ld a,(0e640h)		;b5ea   ; 0xE640 contador de cuadros 0
	and 008h		;b5ed
	rrca			;b5ef
	add a,(iy+00eh)		;b5f0   ; +0x0E dibujo base
	ld (iy+002h),a		;b5f3   ; +0x02 dibujo
	ld (iy+012h),a		;b5f6   ; +0x12 dibujo del segundo
	jp sprite_en_sitio		;b5f9   ; sprite_en_sitio: El sprite
revive_hecho:		; Se acabo el parpadeo
	inc (iy+005h)		;b5fc   ; +0x05 estado
	call borra_hueco_jefe		;b5ff   ; borra_hueco_jefe: Borra el hueco del jefe del numero de IY
	ld a,(iy+005h)		;b602   ; +0x05 estado
revive_tipo:		; Vuelve a ser el de antes (+0x1E), a nacer
	ld a,(iy+01eh)		;b605   ; +0x1E tipo de antes
	ld (iy+004h),a		;b608   ; +0x04 tipo
	ld (iy+005h),000h		;b60b   ; +0x05 estado
	call borra_hueco_jefe		;b60f   ; borra_hueco_jefe: Borra el hueco del jefe del numero de IY
	ret			;b612

; ----------------------------------------------------------------------
; ===== Choques con los jugadores =====
; ===== Los que disparan =====
; ----------------------------------------------------------------------
dispara:		; Los tipos 7, 0x0C, 0x0D, 0x13, 5 (y el 0x10 cuando persigue) disparan si tienen delante a un jugador (b03:B648)
	ld a,(iy+004h)		;b613   ; +0x04 tipo
	cp 007h		;b616   ; los que disparan: 7, 0x0C, 0x0D, 0x10 (si persigue), 0x13 y 5
	jr z,dispara_jugadores		;b618
	cp 00ch		;b61a
	jr z,dispara_jugadores		;b61c
	cp 00dh		;b61e
	jr z,dispara_jugadores		;b620
	cp 010h		;b622
	jr z,dispara_10		;b624
	cp 013h		;b626
	jr z,dispara_jugadores		;b628
	cp 005h		;b62a
	jr z,dispara_jugadores		;b62c
	ret			;b62e
dispara_10:		; El 0x10 solo cuando persigue
	ld a,(iy+008h)		;b62f   ; +0x08 persigue
	and a			;b632
	ret z			;b633
dispara_jugadores:		; Al jugador 1 y, en 2P, al 2
	call tiene_delante		;b634   ; tiene_delante: El jugador IX a menos de 24 puntos en Y y por delante en X
	ld a,(0e009h)		;b637   ; 0xE009 modo: 0 = 1P, 1 = 2P
	and a			;b63a
	ret z			;b63b
	push ix		;b63c   ; guarda IX
	ld ix,0e720h		;b63e   ; 0xE720 jugador 2
	call tiene_delante		;b642   ; tiene_delante: El jugador IX a menos de 24 puntos en Y y por delante en X
	pop ix		;b645
	ret			;b647
tiene_delante:		; El jugador IX a menos de 24 puntos en Y y por delante en X: cada 0x60-0x9F cuadros al azar (+0x1D), una bala (b03:B6B2)
	ld a,(iy+004h)		;b648   ; +0x04 tipo
	cp 005h		;b64b
	jr z,dispara_5		;b64d
delante_x:		; De lado: por delante segun su direccion
	ld a,(iy+00ah)		;b64f   ; +0x0A Y
	ld b,(ix+00ah)		;b652   ; +0x0A Y de los pies
	sub b			;b655
	cp 018h		;b656
	jr c,a_disparar		;b658
	cp 0e8h		;b65a
	jr c,no_dispara		;b65c
	ld a,(iy+007h)		;b65e   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;b661
	ld a,(iy+00bh)		;b662   ; +0x0B X
	ld b,(ix+00bh)		;b665   ; +0x0B X
	jr nz,L_B66F		;b668
	sub b			;b66a
	jr c,no_dispara		;b66b
	jr a_disparar		;b66d
L_B66F:
	sub b			;b66f
	jr nc,no_dispara		;b670
a_disparar:		; Cuenta atras y dispara
	dec (iy+01dh)		;b672   ; +0x1D espera al azar
	ret nz			;b675
	ld a,r		;b676   ; al azar (el registro R)
	and 03fh		;b678
	add a,060h		;b67a
	ld (iy+01dh),a		;b67c   ; +0x1D espera al azar
	call bala		;b67f   ; bala: Una bala
no_dispara:		; Nada
	ret			;b682
dispara_5:		; El 5 subiendo o bajando por la pared: mira en vertical
	ld a,(iy+007h)		;b683   ; +0x07 direccion (0 der, 0xFF izq)
	cp 002h		;b686
	jr c,delante_x		;b688
	ld a,(iy+00bh)		;b68a   ; +0x0B X
	ld b,(ix+00bh)		;b68d   ; +0x0B X
	sub b			;b690
	cp 018h		;b691
	jr c,delante_y		;b693
	cp 0e8h		;b695
	jr c,no_dispara		;b697
	jr delante_y		;b699
delante_y:		; Por delante en Y
	ld a,(iy+007h)		;b69b   ; +0x07 direccion (0 der, 0xFF izq)
	cp 002h		;b69e
	ld a,(iy+00ah)		;b6a0   ; +0x0A Y
	ld b,(ix+00ah)		;b6a3   ; +0x0A Y de los pies
	jr nz,L_B6AD		;b6a6
	sub b			;b6a8
	jr c,no_dispara		;b6a9
	jr a_disparar		;b6ab
L_B6AD:
	sub b			;b6ad
	jr nc,no_dispara		;b6ae
	jr a_disparar		;b6b0
bala:		; Una bala (tipo 0x17) en un hueco libre de 0xE7A0, desde el enemigo y en su direccion (la izquierda 0xFF pasa a 1)
	push ix		;b6b2
	ld ix,0e7a0h		;b6b4
	ld b,004h		;b6b8
	ld de,00010h		;b6ba
L_B6BD:
	ld a,(ix+004h)		;b6bd
	and a			;b6c0
	jr z,bala_nueva		;b6c1
	add ix,de		;b6c3
	djnz L_B6BD		;b6c5
	pop ix		;b6c7
	scf			;b6c9   ; Cy = 1
	ret			;b6ca
bala_nueva:		; Hueco libre: dibujo 0x70
	ld (ix+004h),017h		;b6cb
	ld a,(iy+00ah)		;b6cf   ; +0x0A Y
	ld (ix+00ah),a		;b6d2   ; +0x0A Y de los pies
	ld a,(iy+00bh)		;b6d5   ; +0x0B X
	ld (ix+00bh),a		;b6d8   ; +0x0B X
	ld a,(iy+00ch)		;b6db   ; +0x0C fila en el mapa
	ld (ix+00ch),a		;b6de   ; +0x0C postura base
	ld a,(iy+00dh)		;b6e1   ; +0x0D lineas en la fila
	ld (ix+00dh),a		;b6e4   ; +0x0D mira a la izquierda
	ld (ix+002h),070h		;b6e7   ; +0x02 dibujo
	ld a,(iy+007h)		;b6eb   ; +0x07 direccion (0 der, 0xFF izq)
	cp 0ffh		;b6ee
	jr z,bala_derecha		;b6f0
	ld (ix+007h),a		;b6f2   ; +0x07 paso del salto
	jr bala_hecha		;b6f5
bala_derecha:		; Direccion 1
	ld (ix+007h),001h		;b6f7   ; +0x07 paso del salto
bala_hecha:		; Cy = 0
	pop ix		;b6fb
	and a			;b6fd   ; Cy = 0
	ret			;b6fe

; ----------------------------------------------------------------------
; ===== Las balas =====
; ----------------------------------------------------------------------
bala_vuela:		; Tipo 0x17: color 7; avanza un punto por cuadro de lado, o con la curva arriba y abajo; contra una pared o fuera de la vista se acaba
	ld a,(iy+005h)		;b6ff   ; +0x05 estado
	and a			;b702
	jr nz,L_B715		;b703
	inc (iy+005h)		;b705   ; +0x05 estado
	ld (iy+006h),000h		;b708   ; +0x06 cuadros
	ld (iy+009h),000h		;b70c   ; +0x09 cuadros (recarga)
	ld a,007h		;b710
	call color_hueco		;b712   ; color_hueco: El color A en las 16 lineas del sprite del hueco IY
L_B715:
	ld a,(iy+007h)		;b715   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;b718
	jr nz,bala_derecha_mueve		;b719
	dec (iy+00bh)		;b71b   ; +0x0B X
	jr bala_choca		;b71e
bala_derecha_mueve:		; A la derecha
	cp 001h		;b720
	jr nz,bala_arriba		;b722
	inc (iy+00bh)		;b724   ; +0x0B X
	jr bala_choca		;b727
bala_arriba:		; Arriba
	cp 002h		;b729
	jr nz,bala_abajo		;b72b
	call curva_paso		;b72d   ; curva_paso: HL = el punto de la curva +9
	ld b,(hl)			;b730
	ld a,(iy+00ah)		;b731   ; +0x0A Y
	sub b			;b734
	ld (iy+00ah),a		;b735   ; +0x0A Y
	ld a,(iy+00dh)		;b738   ; +0x0D lineas en la fila
	sub b			;b73b
	jr c,L_B743		;b73c
	ld (iy+00dh),a		;b73e   ; +0x0D lineas en la fila
	jr L_B74B		;b741
L_B743:
	and 007h		;b743
	ld (iy+00dh),a		;b745   ; +0x0D lineas en la fila
	inc (iy+00ch)		;b748   ; +0x0C fila en el mapa
L_B74B:
	jr bala_choca		;b74b
bala_abajo:		; Abajo
	call curva_paso		;b74d   ; curva_paso: HL = el punto de la curva +9
	ld a,(hl)			;b750
	add a,(iy+00ah)		;b751   ; +0x0A Y
	ld (iy+00ah),a		;b754   ; +0x0A Y
	ld a,(hl)			;b757
	add a,(iy+00dh)		;b758   ; +0x0D lineas en la fila
	ld (iy+00dh),a		;b75b   ; +0x0D lineas en la fila
	cp 008h		;b75e
	jr c,bala_choca		;b760
	and 007h		;b762
	ld (iy+00dh),a		;b764   ; +0x0D lineas en la fila
	dec (iy+00ch)		;b767   ; +0x0C fila en el mapa
bala_choca:		; Pared o fuera: se va; si no, sprite y mira a los jugadores
	ld a,(iy+00bh)		;b76a   ; +0x0B X
	cp 0f8h		;b76d
	jp nc,borra_cosa		;b76f   ; borra_cosa: Borra la ficha de 16 bytes IY y quita su sprite
	ld bc,00808h		;b772
	call casilla_enemigo		;b775   ; casilla_enemigo: La casilla del mapa en
	jp nc,borra_cosa		;b778   ; borra_cosa: Borra la ficha de 16 bytes IY y quita su sprite
	call sigue_en_vista		;b77b   ; sigue_en_vista: Sigue en la vista
	jp c,borra_cosa		;b77e   ; borra_cosa: Borra la ficha de 16 bytes IY y quita su sprite
	ld a,(iy+00ah)		;b781   ; +0x0A Y
	ld (iy+000h),a		;b784   ; +0x00 Y del sprite
	ld a,(iy+00bh)		;b787   ; +0x0B X
	ld (iy+001h),a		;b78a   ; +0x01 X del sprite
	call bala_contra_jugadores		;b78d   ; bala_contra_jugadores: Le da a algun jugador?
	ret			;b790
bala_contra_jugadores:		; Le da a algun jugador? (b03:B7AA)
	push ix		;b791
	ld ix,0e700h		;b793   ; 0xE700 objetos-sprite (32 x 16 bytes)
	call bala_da		;b797   ; bala_da: A menos de 8 puntos del jugador IX
	ld a,(0e009h)		;b79a   ; 0xE009 modo: 0 = 1P, 1 = 2P
	and a			;b79d
	jr z,L_B7A7		;b79e
	ld ix,0e720h		;b7a0   ; 0xE720 jugador 2
	call bala_da		;b7a4   ; bala_da: A menos de 8 puntos del jugador IX
L_B7A7:
	pop ix		;b7a7
	ret			;b7a9
bala_da:		; A menos de 8 puntos del jugador IX: muere
	ld a,(ix+000h)		;b7aa   ; +0x00 Y del sprite de arriba
	ld b,(iy+00ah)		;b7ad   ; +0x0A Y
	sub b			;b7b0
	cp 0f8h		;b7b1   ; a menos de 8 puntos por un lado...
	jr nc,L_B7B9		;b7b3
	cp 008h		;b7b5   ; ...o por el otro
	jr nc,bala_no		;b7b7
L_B7B9:
	ld a,(ix+001h)		;b7b9   ; +0x01 X
	ld b,(iy+00bh)		;b7bc   ; +0x0B X
	sub b			;b7bf
	cp 0f8h		;b7c0   ; a menos de 8 puntos por un lado...
	jr nc,bala_mata		;b7c2
	cp 008h		;b7c4   ; ...o por el otro
	jr nc,bala_no		;b7c6
bala_mata:		; El jugador muere (0xE61B = 1), sonido 1
	ld a,001h		;b7c8
	ld (0e61bh),a		;b7ca   ; 0xE61B vida perdida o tiempo acabado
	ld a,001h		;b7cd
	call 05868h		;b7cf   ; pide_sonido: Efecto A
	ret			;b7d2
bala_no:		; Nada
	ret			;b7d3
ret_suelto_b7d4:		; `ret` sin llamar
	ret			;b7d4
enemigo_toca:		; El enemigo toca a algun jugador (b03:B7F4) y dispara (b03:B613)
	push ix		;b7d5
	ld ix,0e700h		;b7d7   ; 0xE700 objetos-sprite (32 x 16 bytes)
	call toca_jugador		;b7db   ; toca_jugador: A menos de 8 puntos
	call dispara		;b7de   ; dispara: Los tipos 7, 0x0C, 0x0D, 0x13, 5
	ld a,(0e009h)		;b7e1   ; 0xE009 modo: 0 = 1P, 1 = 2P
	and a			;b7e4
	jr z,L_B7F1		;b7e5
	ld ix,0e720h		;b7e7   ; 0xE720 jugador 2
	call toca_jugador		;b7eb   ; toca_jugador: A menos de 8 puntos
	call dispara		;b7ee   ; dispara: Los tipos 7, 0x0C, 0x0D, 0x13, 5
L_B7F1:
	pop ix		;b7f1
	ret			;b7f3
toca_jugador:		; A menos de 8 puntos (12 los andadores 0x10, 0x12, 0x13) del jugador IX: muere, sonido 1
	ld a,(iy+004h)		;b7f4   ; +0x04 tipo
	cp 010h		;b7f7
	jr z,caja_andador		;b7f9
	cp 012h		;b7fb
	jr z,caja_andador		;b7fd
	cp 013h		;b7ff
	jr z,caja_andador		;b801
	jr caja_normal		;b803
caja_andador:		; Caja de 12 puntos
	ld de,0f40ch		;b805
	jr caja_mira		;b808
caja_normal:		; Caja de 8 puntos
	ld de,0f808h		;b80a
caja_mira:		; Mira Y y X
	ld a,(ix+000h)		;b80d   ; +0x00 Y del sprite de arriba
	ld b,(iy+00ah)		;b810   ; +0x0A Y
	sub b			;b813
	cp d			;b814
	jr nc,L_B81A		;b815
	cp e			;b817
	jr nc,no_toca		;b818
L_B81A:
	ld a,(ix+001h)		;b81a   ; +0x01 X
	ld b,(iy+00bh)		;b81d   ; +0x0B X
	sub b			;b820
	cp d			;b821
	jr nc,jugador_muere		;b822
	cp e			;b824
	jr nc,no_toca		;b825
jugador_muere:		; Muere
	ld a,001h		;b827
	ld (0e61bh),a		;b829   ; 0xE61B vida perdida o tiempo acabado
	ld a,001h		;b82c
	call 05868h		;b82e   ; pide_sonido: Efecto A
	ret			;b831
no_toca:		; Nada
	ret			;b832
tiros_aturden:		; Algun tiro (b03:B875) le da: aturdido (0x11), sonido 5, 50 puntos y el tiro se va
	push ix		;b833
	ld de,00010h		;b835
	ld b,006h		;b838
	ld ix,0e740h		;b83a   ; 0xE740 objetos del tablero
L_B83E:
	push de			;b83e
	push bc			;b83f
	call tiro_toca		;b840   ; tiro_toca: El tiro IX
	pop bc			;b843
	pop de			;b844
	jr c,aturde		;b845
	add ix,de		;b847
	djnz L_B83E		;b849
	pop ix		;b84b
	ret			;b84d
aturde:		; Pasa a 0x11 guardando el tipo (salvo si ya era 0x16)
	ld a,(iy+004h)		;b84e   ; +0x04 tipo
	cp 016h		;b851
	jr z,L_B858		;b853
	ld (iy+01eh),a		;b855   ; +0x1E tipo de antes
L_B858:
	ld (iy+004h),011h		;b858   ; +0x04 tipo
	ld (iy+005h),000h		;b85c   ; +0x05 estado
	ld (ix+004h),000h		;b860
	ld (ix+000h),0ech		;b864   ; +0x00 Y del sprite de arriba
	ld a,005h		;b868
	call 05868h		;b86a   ; pide_sonido: Efecto A
	ld a,050h		;b86d
	call 05bcbh		;b86f   ; suma_unidades: Suma A
	pop ix		;b872
	ret			;b874
tiro_toca:		; El tiro IX (volando) a menos de 8 puntos del enemigo IY? Cy
	ld a,(ix+004h)		;b875
	and a			;b878
	jr z,tiro_no		;b879
	ld a,(ix+005h)		;b87b   ; +0x05 paso de la animacion
	cp 001h		;b87e
	jr nz,tiro_no		;b880
	ld a,(ix+007h)		;b882   ; +0x07 paso del salto
	cp 002h		;b885
	ld a,(ix+00ah)		;b887   ; +0x0A Y de los pies
	ld b,(iy+00ah)		;b88a   ; +0x0A Y
	sub b			;b88d
	cp 0f8h		;b88e   ; a menos de 8 puntos por un lado...
	jr nc,L_B896		;b890
	cp 008h		;b892   ; ...o por el otro
	jr nc,tiro_no		;b894
L_B896:
	ld a,(ix+00bh)		;b896   ; +0x0B X
	ld b,(iy+00bh)		;b899   ; +0x0B X
	sub b			;b89c
	cp 0f8h		;b89d   ; a menos de 8 puntos por un lado...
	jr nc,tiro_si		;b89f
	cp 008h		;b8a1   ; ...o por el otro
	jr nc,tiro_no		;b8a3
tiro_si:		; Cy = 1
	scf			;b8a5   ; Cy = 1
	ret			;b8a6
tiro_no:		; Cy = 0
	and a			;b8a7   ; Cy = 0
	ret			;b8a8

; ----------------------------------------------------------------------
; ===== Puertas =====
; ----------------------------------------------------------------------
puerta:		; Objetos 0, 1 y 0x0F: la puerta. Al nacer se dibuja en el mapa (b03:B9FE pequena, b03:BA13 grande en las fases de antes del jefe: (fase + 2) mod 10 = 0)
	ld a,(iy+005h)		;b8a9   ; +0x05 estado
	and a			;b8ac
	jp nz,L_B930		;b8ad
	inc (iy+005h)		;b8b0   ; +0x05 estado
	ld (iy+00fh),000h		;b8b3   ; +0x0F grande
	ld a,(0e019h)		;b8b7   ; en la segunda vuelta el 1 no sale; en la primera el 0x0F tampoco
	and a			;b8ba
	jr nz,puerta_dibuja		;b8bb
	ld a,(0e013h)		;b8bd   ; 0xE013 segunda vuelta
	and a			;b8c0
	ld a,(iy+004h)		;b8c1   ; +0x04 tipo
	jr z,puerta_vuelta_1		;b8c4
	cp 001h		;b8c6
	jp z,borra_ficha		;b8c8   ; borra_ficha: Borra los 16 bytes de IY
	jr puerta_grande		;b8cb
puerta_vuelta_1:		; Primera vuelta: el 0x0F no
	cp 00fh		;b8cd
	jp z,borra_ficha		;b8cf   ; borra_ficha: Borra los 16 bytes de IY
puerta_grande:		; Fases 8, 18, 28...: grande (+0x0F = 0xFF)
	ld a,(0e010h)		;b8d2   ; 0xE010 fase (0-0x33)
	inc a			;b8d5
	inc a			;b8d6
L_B8D7:
	sub 00ah		;b8d7
	jr c,puerta_dibuja		;b8d9
	jr nz,L_B8D7		;b8db
	ld (iy+00fh),0ffh		;b8dd   ; +0x0F grande
puerta_dibuja:		; En el mapa (b03:B9D7) y, si se ve, en la pantalla (b02:9338)
	call casilla_de_objeto		;b8e1   ; casilla_de_objeto: La casilla de pantalla del objeto
	ld a,(iy+004h)		;b8e4   ; +0x04 tipo
	cp 00fh		;b8e7
	jr z,puerta_estado		;b8e9
	ld l,(iy+006h)		;b8eb   ; +0x06 sitio en el mapa (bajo)
	ld h,(iy+007h)		;b8ee   ; +0x07 sitio en el mapa (alto)
	ld a,(iy+00fh)		;b8f1   ; +0x0F grande
	and a			;b8f4
	jr nz,puerta_grande_dibujo		;b8f5
	ld de,0b9feh		;b8f7
	jr L_B903		;b8fa
puerta_grande_dibujo:		; La grande, dos filas mas arriba
	ld de,0ffc0h		;b8fc
	add hl,de			;b8ff
	ld de,0ba13h		;b900
L_B903:
	call dibujo_en_mapa		;b903   ; dibujo_en_mapa: Pone el dibujo DE
	call objeto_cerca		;b906   ; objeto_cerca: Esta cerca de la vista
	ret c			;b909
	ld l,(iy+00ah)		;b90a   ; +0x0A casilla de pantalla (baja)
	ld h,(iy+00bh)		;b90d   ; +0x0B casilla de pantalla (alta)
	ld a,(iy+00fh)		;b910   ; +0x0F grande
	and a			;b913
	jr nz,puerta_grande_pantalla		;b914
	ld de,0b9feh		;b916
	jr L_B926		;b919
puerta_grande_pantalla:		; En pantalla, igual
	ld de,0ffc0h		;b91b   ; dos filas mas arriba en la pantalla
	add hl,de			;b91e
	ld a,h			;b91f   ; sin salirse de los 0x400
	and 003h		;b920
	ld h,a			;b922
	ld de,0ba13h		;b923   ; la grande
L_B926:
	xor a			;b926
	ld (0e62ch),a		;b927
	call 09338h		;b92a   ; b02 dibujo_letras: Un dibujo de letras en la casilla HL
puerta_estado:		; Estado 1: espera a que la abran (b03:BB4E)
	ld a,(iy+005h)		;b92d   ; +0x05 estado
L_B930:
	cp 001h		;b930
	jr nz,puerta_abierta		;b932
	call objeto_entra		;b934   ; objeto_entra: El objeto entra en la vista
	ret c			;b937
	ld a,(iy+004h)		;b938   ; +0x04 tipo
	cp 001h		;b93b
	jr z,puerta_abierta		;b93d
	cp 00fh		;b93f
	jr z,puerta_abierta		;b941
	jp objeto_visible		;b943   ; los demas tipos: b03:BC65
puerta_abierta:		; La puerta (1 o 0x0F): si alguien rompio sus casillas, se vuelven a dibujar enteras (b03:BA08 / BA05 la grande, BA0F / BA0C la pequena)
	ld a,(iy+004h)		;b946   ; +0x04 tipo
	cp 001h		;b949
	jr z,L_B952		;b94b
	cp 00fh		;b94d
	jp nz,objeto_enterrado		;b94f   ; objeto_enterrado: Enterrado
L_B952:
	ld l,(iy+006h)		;b952   ; +0x06 sitio en el mapa (bajo)
	ld h,(iy+007h)		;b955   ; +0x07 sitio en el mapa (alto)
	ld a,(iy+00fh)		;b958   ; +0x0F grande
	and a			;b95b
	jp z,puerta_pequena		;b95c   ; puerta_pequena: La pequena
	ld de,0ffc0h		;b95f
	add hl,de			;b962
	ld de,0ba08h		;b963
	ld a,(hl)			;b966
	cp 050h		;b967   ; pared? (las casillas de 0x50 en adelante)
	jr nc,puerta_mira_abajo		;b969
	ld a,(de)			;b96b
	cp (hl)			;b96c
	jr nz,puerta_rehace_arriba		;b96d
	inc de			;b96f
	inc hl			;b970
	ld a,(de)			;b971
	cp (hl)			;b972
	jr nz,puerta_rehace_arriba		;b973
	inc de			;b975
	ld bc,0001fh		;b976
	add hl,bc			;b979
	ld a,(de)			;b97a
	cp (hl)			;b97b
	jr z,puerta_mira_abajo		;b97c
puerta_rehace_arriba:		; Rehace la mitad de arriba de la grande, en el mapa y en la pantalla
	ld de,0ba05h		;b97e
	call dibujo_en_mapa		;b981   ; dibujo_en_mapa: Pone el dibujo DE
	ld l,(iy+00ah)		;b984   ; +0x0A casilla de pantalla (baja)
	ld h,(iy+00bh)		;b987   ; +0x0B casilla de pantalla (alta)
	ld de,0ffc0h		;b98a
	add hl,de			;b98d
	ld a,h			;b98e
	and 003h		;b98f
	ld h,a			;b991
	ld de,0ba05h		;b992
	xor a			;b995
	ld (0e62ch),a		;b996
	call 09338h		;b999   ; b02 dibujo_letras: Un dibujo de letras en la casilla HL
puerta_mira_abajo:		; La mitad de abajo
	ld l,(iy+006h)		;b99c   ; +0x06 sitio en el mapa (bajo)
	ld h,(iy+007h)		;b99f   ; +0x07 sitio en el mapa (alto)
	ld de,0ba0fh		;b9a2
	ld a,(hl)			;b9a5
	cp 050h		;b9a6   ; pared? (las casillas de 0x50 en adelante)
	jp nc,puerta_entrar		;b9a8   ; puerta_entrar: La 0x0F siempre
	ld a,(de)			;b9ab
	cp (hl)			;b9ac
	jr nz,puerta_rehace_abajo		;b9ad
	inc de			;b9af
	inc hl			;b9b0
	ld a,(de)			;b9b1
	cp (hl)			;b9b2
	jr nz,puerta_rehace_abajo		;b9b3
	inc de			;b9b5
	ld bc,0001fh		;b9b6
	add hl,bc			;b9b9
	ld a,(de)			;b9ba
	cp (hl)			;b9bb
	jp z,puerta_entrar		;b9bc   ; puerta_entrar: La 0x0F siempre
puerta_rehace_abajo:		; Rehace la mitad de abajo
	ld de,0ba0ch		;b9bf
	call dibujo_en_mapa		;b9c2   ; dibujo_en_mapa: Pone el dibujo DE
	ld de,0ba0ch		;b9c5
	ld l,(iy+00ah)		;b9c8   ; +0x0A casilla de pantalla (baja)
	ld h,(iy+00bh)		;b9cb   ; +0x0B casilla de pantalla (alta)
	xor a			;b9ce
	ld (0e62ch),a		;b9cf
	call 09338h		;b9d2   ; b02 dibujo_letras: Un dibujo de letras en la casilla HL
	jr $+122		;b9d5
dibujo_en_mapa:		; Pone el dibujo DE (2 de ancho; alto y Y de letras en la cabecera) en el mapa HL, con su Y de letras 0x1000 mas alla
	ld a,(de)			;b9d7   ; cabecera: la Y de las letras
	ld c,a			;b9d8
	inc de			;b9d9
	ld a,(de)			;b9da   ; el alto
	ld b,a			;b9db
	inc de			;b9dc
	ld a,c			;b9dd
	ld c,002h		;b9de   ; dos de ancho
	inc de			;b9e0
L_B9E1:
	push bc			;b9e1   ; la letra al mapa
	push af			;b9e2
	ld a,(de)			;b9e3
	ld (hl),a			;b9e4
	pop af			;b9e5
	push hl			;b9e6
	ld bc,01000h		;b9e7   ; y su Y de letras 0x1000 mas alla
	add hl,bc			;b9ea
	ld (hl),a			;b9eb
	pop hl			;b9ec
	inc hl			;b9ed   ; siguiente columna
	inc de			;b9ee
	pop bc			;b9ef
	dec c			;b9f0
	jr nz,L_B9E1		;b9f1
	ld c,002h		;b9f3
	push bc			;b9f5
	ld bc,0001eh		;b9f6
	add hl,bc			;b9f9
	pop bc			;b9fa
	djnz L_B9E1		;b9fb
	ret			;b9fd

; ----------------------------------------------------------------------
; DATOS dibujos_puerta: Los dibujos de las puertas: pequena (B9FE), mitades de
;   la grande (BA05/BA08/BA0C/BA0F) y la grande entera (BA13)
;   0xb9fe..0xba1e  (32 bytes)
DATA_dibujos_puerta:
	defb 040h,002h,002h,018h,019h,01ch,01dh,040h,002h,002h,01ah,01bh,01eh,01fh,040h,002h	; b9fe  @......@......@.
	defb 002h,008h,009h,00ch,00dh,040h,004h,002h,01ah,01bh,01eh,01fh,008h,009h,00ch,00dh	; ba0e  .....@..........

; ======================================================================
; CODIGO 0xba1e..0xbfd7  (1465 bytes)
; ======================================================================


puerta_pequena:		; La pequena: si la rompieron, se rehace (b03:B9FE)
	ld a,(hl)			;ba1e   ; su casilla: si es pared, alguien la tapo
	cp 050h		;ba1f   ; pared? (las casillas de 0x50 en adelante)
	jr nc,puerta_entrar		;ba21
	ld de,0ba01h		;ba23   ; la pequena entera (b03:BA01)?
	ld a,(de)			;ba26
	cp (hl)			;ba27   ; compara las tres casillas
	jr nz,L_BA39		;ba28
	inc de			;ba2a
	inc hl			;ba2b
	ld a,(de)			;ba2c
	cp (hl)			;ba2d
	jr nz,L_BA39		;ba2e
	inc de			;ba30
	ld bc,0001fh		;ba31
	add hl,bc			;ba34
	ld a,(de)			;ba35
	cp (hl)			;ba36
	jr z,puerta_entrar		;ba37
L_BA39:
	ld de,0b9feh		;ba39
	call dibujo_en_mapa		;ba3c   ; dibujo_en_mapa: Pone el dibujo DE
	ld l,(iy+00ah)		;ba3f   ; +0x0A casilla de pantalla (baja)
	ld h,(iy+00bh)		;ba42   ; +0x0B casilla de pantalla (alta)
	ld de,0b9feh		;ba45
	xor a			;ba48
	ld (0e62ch),a		;ba49
	call 09338h		;ba4c   ; b02 dibujo_letras: Un dibujo de letras en la casilla HL
puerta_entrar:		; La 0x0F siempre; la 1 solo con +3 = 0: si sus casillas estan libres, los jugadores pueden entrar
	ld a,(iy+004h)		;ba4f   ; +0x04 tipo
	cp 00fh		;ba52
	jr z,L_BA5B		;ba54
	ld a,(iy+003h)		;ba56   ; +0x03 color
	and a			;ba59
	ret nz			;ba5a
L_BA5B:
	ld l,(iy+006h)		;ba5b   ; +0x06 sitio en el mapa (bajo)
	ld h,(iy+007h)		;ba5e   ; +0x07 sitio en el mapa (alto)
	ld a,(hl)			;ba61
	cp 050h		;ba62   ; pared? (las casillas de 0x50 en adelante)
	ret nc			;ba64
	ld a,(iy+00fh)		;ba65   ; +0x0F grande
	and a			;ba68
	jr z,puerta_jugadores		;ba69
	ld de,0ffc0h		;ba6b
	add hl,de			;ba6e
	ld a,(hl)			;ba6f
	cp 050h		;ba70   ; pared? (las casillas de 0x50 en adelante)
	ret nc			;ba72
puerta_jugadores:		; El jugador 1 (con su palanca) y, en 2P, el 2 (b03:BAB6)
	push ix		;ba73
	ld ix,0e700h		;ba75   ; 0xE700 objetos-sprite (32 x 16 bytes)
	ld a,(0e619h)		;ba79   ; 0xE619 palanca del jugador 1
	ld (0e618h),a		;ba7c   ; 0xE618 palanca del jugador que se mueve
	call entra_puerta		;ba7f   ; entra_puerta: En el suelo, a menos de 8 puntos de la puerta y con la palanca arriba
	ld a,(0e61ch)		;ba82   ; si entra, el turno de la fase de jefe a 0 (o a 1 si entro el 2 por la grande)
	and a			;ba85
	jr z,puerta_j2		;ba86
	xor a			;ba88
	ld (0e235h),a		;ba89   ; 0xE235 turno en la fase especial
	jr puerta_hecha		;ba8c
puerta_j2:		; El jugador 2
	ld a,(0e009h)		;ba8e   ; 0xE009 modo: 0 = 1P, 1 = 2P
	and a			;ba91
	jr z,puerta_hecha		;ba92
	ld a,(0e61dh)		;ba94   ; 0xE61D palanca del jugador 2
	ld (0e618h),a		;ba97   ; 0xE618 palanca del jugador que se mueve
	ld ix,0e720h		;ba9a   ; 0xE720 jugador 2
	call entra_puerta		;ba9e   ; entra_puerta: En el suelo, a menos de 8 puntos de la puerta y con la palanca arriba
	ld a,(0e61ch)		;baa1   ; 0xE61C fase superada
	and a			;baa4
	jr z,puerta_hecha		;baa5
	ld a,(iy+00fh)		;baa7   ; +0x0F grande
	and a			;baaa
	jr z,puerta_hecha		;baab
	ld a,001h		;baad
	ld (0e235h),a		;baaf   ; 0xE235 turno en la fase especial
puerta_hecha:		; Sigue (b03:BB18)
	pop ix		;bab2
	jr puerta_sale_vista		;bab4
entra_puerta:		; En el suelo, a menos de 8 puntos de la puerta y con la palanca arriba: fase superada (0xE61C = 1)
	ld a,(ix+006h)		;bab6   ; +0x06 salto (0 no, 1 sube, 2 baja)
	and a			;bab9
	ret nz			;baba
	ld a,(ix+009h)		;babb   ; +0x09 en el aire
	and a			;babe
	ret nz			;babf
	ld a,(ix+000h)		;bac0   ; +0x00 Y del sprite de arriba
	ld b,(iy+000h)		;bac3   ; +0x00 Y del sprite
	sub b			;bac6
	cp 0f8h		;bac7   ; a menos de 8 puntos por un lado...
	jr nc,L_BACF		;bac9
	cp 008h		;bacb   ; ...o por el otro
	jr nc,no_entra		;bacd
L_BACF:
	ld a,(ix+001h)		;bacf   ; +0x01 X
	ld b,(iy+001h)		;bad2   ; +0x01 X del sprite
	sub b			;bad5
	cp 0f8h		;bad6   ; a menos de 8 puntos por un lado...
	jr nc,L_BADE		;bad8
	cp 008h		;bada   ; ...o por el otro
	jr nc,no_entra		;badc
L_BADE:
	ld a,(0e618h)		;bade   ; 0xE618 palanca del jugador que se mueve
	cp 001h		;bae1
	jr nz,no_entra		;bae3
	ld a,(0e019h)		;bae5   ; en la fase de bonificacion o por la grande: se acaba la bonificacion y la paleta se apaga
	and a			;bae8
	jr nz,sale_de_bonificacion		;bae9
	ld a,(iy+00fh)		;baeb   ; +0x0F grande
	and a			;baee
	jr z,puerta_grande_marca		;baef
sale_de_bonificacion:		; 0xE019 = 0, fundido
	xor a			;baf1
	ld (0e019h),a		;baf2   ; 0xE019 fase de bonificacion (contrarreloj)
	ld a,001h		;baf5
	ld (0e239h),a		;baf7   ; 0xE239 fundido de la paleta (1 apaga, 2/3 enciende)
puerta_grande_marca:		; 0xE238 = 1 si es la grande (sin animacion de fase superada)
	xor a			;bafa
	ld (0e238h),a		;bafb
	ld a,(iy+00fh)		;bafe   ; +0x0F grande
	and a			;bb01
	jr z,fase_hecha		;bb02
	ld a,001h		;bb04
	ld (0e238h),a		;bb06
fase_hecha:		; La casilla de la puerta en 0xE236 (para la animacion) y 0xE61C = 1
	ld l,(iy+00ah)		;bb09   ; +0x0A casilla de pantalla (baja)
	ld h,(iy+00bh)		;bb0c   ; +0x0B casilla de pantalla (alta)
	ld (0e236h),hl		;bb0f   ; 0xE236 casilla de la animacion de fase superada
	ld a,001h		;bb12
	ld (0e61ch),a		;bb14   ; 0xE61C fase superada
no_entra:		; Nada
	ret			;bb17
puerta_sale_vista:		; Si sale de la vista: estado 1 (espera)
	call objeto_en_vista		;bb18   ; objeto_en_vista: El objeto esta en las 24 filas que se ven? Cy = 1 si no
	ret nc			;bb1b
	ld (iy+005h),001h		;bb1c   ; +0x05 estado
	ret			;bb20
objeto_en_vista:		; El objeto esta en las 24 filas que se ven? Cy = 1 si no
	ld a,(iy+008h)		;bb21   ; +0x08 fila
	ld b,a			;bb24
	ld a,(0e07bh)		;bb25   ; 0xE07B scroll: fila de casillas de arriba
	cp b			;bb28
	jr z,L_BB2D		;bb29
	jr nc,objeto_fuera		;bb2b
L_BB2D:
	add a,018h		;bb2d
	cp b			;bb2f
	jr c,objeto_fuera		;bb30
	and a			;bb32   ; Cy = 0
	ret			;bb33
objeto_fuera:		; Cy = 1
	scf			;bb34   ; Cy = 1
	ret			;bb35
objeto_cerca:		; Esta cerca de la vista (2 filas de margen arriba, 0x1F abajo)? Cy = 1 si no
	ld a,(iy+008h)		;bb36   ; +0x08 fila
	ld b,a			;bb39
	ld a,(0e07bh)		;bb3a   ; 0xE07B scroll: fila de casillas de arriba
	ld c,a			;bb3d
	sub 002h		;bb3e
	jr nc,L_BB44		;bb40
	ld a,000h		;bb42
L_BB44:
	cp b			;bb44
	jr z,cerca_abajo		;bb45
	jr nc,objeto_no_entra		;bb47
cerca_abajo:		; Hasta 0x1F filas por debajo
	ld a,c			;bb49
	add a,01fh		;bb4a
	jr entra_mira		;bb4c
objeto_entra:		; El objeto entra en la vista (fila 0xE07B + 2 a + 0x17)? estado + 1 y su Y en pantalla; Cy = 1 si no
	ld a,(iy+008h)		;bb4e   ; +0x08 fila
	ld b,a			;bb51
	ld a,(0e07bh)		;bb52   ; 0xE07B scroll: fila de casillas de arriba
	add a,002h		;bb55
	cp b			;bb57
	jr z,entra_abajo		;bb58
	jr nc,objeto_no_entra		;bb5a
entra_abajo:		; Hasta 0x15 filas mas abajo
	add a,015h		;bb5c
entra_mira:		; Dentro?
	cp b			;bb5e
	jr c,objeto_no_entra		;bb5f
	inc (iy+005h)		;bb61   ; +0x05 estado
	ld a,(0e07bh)		;bb64   ; 0xE07B scroll: fila de casillas de arriba
	ld b,a			;bb67
	ld a,(iy+008h)		;bb68   ; +0x08 fila
	sub b			;bb6b
	and 01fh		;bb6c
	rlca			;bb6e   ; x2
	rlca			;bb6f   ; x4
	rlca			;bb70   ; x8
	ld b,a			;bb71
	ld a,0d0h		;bb72
	sub b			;bb74
	ld b,a			;bb75
	ld a,(0e043h)		;bb76   ; 0xE043 lineas de scroll dentro de la casilla
	add a,b			;bb79
	ld (iy+000h),a		;bb7a   ; +0x00 Y del sprite
	and a			;bb7d   ; Cy = 0
	ret			;bb7e
objeto_no_entra:		; Cy = 1
	scf			;bb7f   ; Cy = 1
	ret			;bb80

; ----------------------------------------------------------------------
; ===== La salida del jugador =====
; ----------------------------------------------------------------------
salida:		; Objeto 2: donde sale el jugador. Sube la pantalla hasta que se vea su fila y pone alli al jugador (y al 2 al lado, segun +3); luego se borra
	ld a,(iy+005h)		;bb81   ; +0x05 estado
	and a			;bb84
	jp nz,salida_borra		;bb85   ; salida_borra: La salida se borra
	ld a,(iy+008h)		;bb88   ; +0x08 fila
	cp 017h		;bb8b
	jr c,salida_pon		;bb8d
salida_sube:		; Sube la pantalla fila a fila (b0:4CB8, b02:95EB) mientras quede tablero por arriba
	ld a,(0e07bh)		;bb8f   ; 0xE07B scroll: fila de casillas de arriba
	ld b,a			;bb92
	ld a,(0e04fh)		;bb93   ; 0xE04F fila de arriba del todo del tablero
	cp b			;bb96
	jr c,salida_pon		;bb97
	jr z,salida_pon		;bb99
	push iy		;bb9b
	call 04cb8h		;bb9d   ; sube_pantalla: Sube todo una linea
	call 095ebh		;bba0   ; b02 pinta_fila: Cada cuadro de scroll pinta una de las 8 tiras de la fila de casillas
	pop iy		;bba3
	ld b,(iy+008h)		;bba5   ; +0x08 fila
	ld a,(0e07bh)		;bba8   ; 0xE07B scroll: fila de casillas de arriba
	cp b			;bbab
	jr nc,salida_pon		;bbac
	jr salida_sube		;bbae
salida_pon:		; El jugador: Y de su fila en pantalla y su X
	ld a,(0e07bh)		;bbb0   ; 0xE07B scroll: fila de casillas de arriba
	ld b,a			;bbb3
	ld a,(iy+008h)		;bbb4   ; +0x08 fila
	sub b			;bbb7
	and 01fh		;bbb8
	rlca			;bbba   ; x2
	rlca			;bbbb   ; x4
	rlca			;bbbc   ; x8
	ld b,a			;bbbd
	ld a,0d0h		;bbbe
	sub b			;bbc0
	ld b,a			;bbc1
	ld a,(0e043h)		;bbc2   ; 0xE043 lineas de scroll dentro de la casilla
	add a,b			;bbc5
	ld (ix+00ah),a		;bbc6   ; +0x0A Y de los pies
	ld a,(iy+001h)		;bbc9   ; +0x01 X del sprite
	ld (ix+00bh),a		;bbcc   ; +0x0B X
	ld a,(0e009h)		;bbcf   ; en 2P el jugador 2 a la distancia de +3 (nibble alto en Y, bajo en X); en la fase de jefe 6, la 0x0F
	and a			;bbd2
	jr z,salida_borra		;bbd3
	ld a,(0e234h)		;bbd5   ; 0xE234 fase especial
	cp 006h		;bbd8
	jr nz,salida_j2		;bbda
	ld a,00fh		;bbdc
	jr salida_pon_j2		;bbde
salida_j2:		; Distancia del +3
	ld a,(iy+003h)		;bbe0   ; +0x03 color
salida_pon_j2:		; El jugador 2
	ld b,a			;bbe3
	and 0f0h		;bbe4
	add a,(ix+00ah)		;bbe6   ; +0x0A Y de los pies
	ld (ix+02ah),a		;bbe9
	ld a,b			;bbec
	and 00fh		;bbed
	rrca			;bbef   ; nibble alto
	rrca			;bbf0
	rrca			;bbf1
	rrca			;bbf2   ; abajo
	add a,(ix+00bh)		;bbf3   ; +0x0B X
	ld (ix+02bh),a		;bbf6
	ld a,(0e234h)		;bbf9   ; en las fases de jefe (salvo la 6) solo juega uno: el otro fuera (Y 0xDC)
	and a			;bbfc
	jr z,salida_borra		;bbfd
	cp 006h		;bbff
	jr z,salida_borra		;bc01
	ld a,(0e235h)		;bc03   ; 0xE235 turno en la fase especial
	and a			;bc06
	jr z,salida_fuera_j2		;bc07
	ld (ix+00ah),0dch		;bc09   ; +0x0A Y de los pies
	ld (ix+000h),0ech		;bc0d   ; +0x00 Y del sprite de arriba
	ld (ix+010h),0ech		;bc11   ; +0x10 Y del segundo sprite
	jr salida_borra		;bc15
salida_fuera_j2:		; El 2 fuera
	ld (ix+02ah),0dch		;bc17
	ld (ix+020h),0ech		;bc1b   ; +0x20 jugador 2: Y
	ld (ix+030h),0ech		;bc1f   ; +0x30 jugador 2: Y del segundo
salida_borra:		; La salida se borra
	jp borra_ficha		;bc23   ; borra_ficha: Borra los 16 bytes de IY

; ----------------------------------------------------------------------
; ===== Los objetos que se cogen =====
; ----------------------------------------------------------------------
objeto_cogible:		; Objetos 3-8 y 0x0C-0x0E: los que se cogen (iconos). Al nacer, su casilla de pantalla (b03:BC39)
	ld a,(iy+005h)		;bc26   ; +0x05 estado
	and a			;bc29
	jp nz,L_B930		;bc2a
	inc (iy+005h)		;bc2d   ; +0x05 estado
	call casilla_de_objeto		;bc30   ; casilla_de_objeto: La casilla de pantalla del objeto
	ld a,(iy+005h)		;bc33   ; +0x05 estado
	jp L_B930		;bc36
casilla_de_objeto:		; La casilla de pantalla del objeto: 0x340 - 32 * (fila mod 32) + columna
	ld a,(iy+008h)		;bc39   ; +0x08 fila
fila_mod_32:		; Fila mod 32
	cp 020h		;bc3c
	jr c,casilla_fila		;bc3e
	sub 020h		;bc40
	jr fila_mod_32		;bc42
casilla_fila:		; La casilla
	ld b,a			;bc44
	ld hl,00340h		;bc45
	ld de,00020h		;bc48
	and a			;bc4b
	jr z,L_BC53		;bc4c
L_BC4E:
	and a			;bc4e
	sbc hl,de		;bc4f
	djnz L_BC4E		;bc51
L_BC53:
	ld a,h			;bc53
	and 003h		;bc54
	ld h,a			;bc56
	ld a,(iy+006h)		;bc57   ; +0x06 sitio en el mapa (bajo)
	and 01fh		;bc5a
	add a,l			;bc5c
	ld l,a			;bc5d
	ld (iy+00ah),l		;bc5e   ; +0x0A casilla de pantalla (baja)
	ld (iy+00bh),h		;bc61   ; +0x0B casilla de pantalla (alta)
	ret			;bc64
objeto_visible:		; Si no esta enterrado (+3 = 0), su icono (tipo - 3, b02:9BF7) en la pantalla; guarda las casillas que tapa
	ld a,(iy+003h)		;bc65   ; +0x03 color
	and a			;bc68
	jr nz,guarda_casillas		;bc69
	ld l,(iy+00ah)		;bc6b   ; +0x0A casilla de pantalla (baja)
	ld h,(iy+00bh)		;bc6e   ; +0x0B casilla de pantalla (alta)
	ld a,(iy+004h)		;bc71   ; +0x04 tipo
	sub 003h		;bc74
	push iy		;bc76
	push hl			;bc78
	pop iy		;bc79
	call 09bf7h		;bc7b   ; b02 icono_sin_cuenta: El icono A
	pop iy		;bc7e
guarda_casillas:		; Las tres casillas que tapa (+0x0C, +0x0D, +0x0E)
	ld l,(iy+006h)		;bc80   ; +0x06 sitio en el mapa (bajo)
	ld h,(iy+007h)		;bc83   ; +0x07 sitio en el mapa (alto)
	ld a,(hl)			;bc86
	ld (iy+00ch),a		;bc87
	inc hl			;bc8a
	ld a,(hl)			;bc8b
	ld (iy+00dh),a		;bc8c
	ld de,0001fh		;bc8f
	add hl,de			;bc92
	ld a,(hl)			;bc93
	ld (iy+00eh),a		;bc94
	ret			;bc97
objeto_enterrado:		; Enterrado (+3 = 1): sale cuando se rompe la pared que lo tapa
	ld l,(iy+006h)		;bc98   ; +0x06 sitio en el mapa (bajo)
	ld h,(iy+007h)		;bc9b   ; +0x07 sitio en el mapa (alto)
	ld a,(iy+003h)		;bc9e   ; +0x03 color
	and a			;bca1
	jr z,objeto_listo		;bca2
	ld a,(hl)			;bca4
	cp 050h		;bca5   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_BCAF		;bca7
	ld (iy+003h),000h		;bca9   ; +0x03 color
	jr objeto_listo		;bcad
L_BCAF:
	ld a,(hl)			;bcaf
	ld (iy+00ch),a		;bcb0
	inc hl			;bcb3
	ld a,(hl)			;bcb4
	ld (iy+00dh),a		;bcb5
	ld de,0001fh		;bcb8
	add hl,de			;bcbb
	ld a,(hl)			;bcbc
	ld (iy+00eh),a		;bcbd
	jp puerta_sale_vista		;bcc0   ; puerta_sale_vista: Si sale de la vista
objeto_listo:		; Desenterrado: si alguien pisa sus casillas, se redibuja; los jugadores lo cogen (b03:BCF5)
	ld a,(iy+00ch)		;bcc3
	cp (hl)			;bcc6
	jr nz,objeto_visible		;bcc7
	inc hl			;bcc9
	ld a,(iy+00dh)		;bcca
	cp (hl)			;bccd
	jr nz,objeto_visible		;bcce
	ld de,0001fh		;bcd0
	add hl,de			;bcd3
	ld a,(iy+00eh)		;bcd4
	cp (hl)			;bcd7
	jr nz,objeto_visible		;bcd8
	push ix		;bcda
	ld ix,0e700h		;bcdc   ; 0xE700 objetos-sprite (32 x 16 bytes)
	call coge_icono		;bce0   ; coge_icono: El jugador IX a menos de 8 puntos lo coge
	ld a,(0e009h)		;bce3   ; 0xE009 modo: 0 = 1P, 1 = 2P
	and a			;bce6
	jr z,objeto_vista		;bce7
	ld ix,0e720h		;bce9   ; 0xE720 jugador 2
	call coge_icono		;bced   ; coge_icono: El jugador IX a menos de 8 puntos lo coge
objeto_vista:		; Si sale de la vista, espera
	pop ix		;bcf0
	jp puerta_sale_vista		;bcf2   ; puerta_sale_vista: Si sale de la vista
coge_icono:		; El jugador IX a menos de 8 puntos lo coge: sonido 3 y segun el tipo
	ld a,(ix+000h)		;bcf5   ; +0x00 Y del sprite de arriba
	ld b,(iy+000h)		;bcf8   ; +0x00 Y del sprite
	sub b			;bcfb
	cp 0f8h		;bcfc   ; a menos de 8 puntos por un lado...
	jr nc,L_BD05		;bcfe
	cp 008h		;bd00   ; ...o por el otro
	jp nc,no_coge		;bd02   ; no_coge: Nada
L_BD05:
	ld a,(ix+001h)		;bd05   ; +0x01 X
	ld b,(iy+001h)		;bd08   ; +0x01 X del sprite
	sub b			;bd0b
	cp 0f8h		;bd0c   ; a menos de 8 puntos por un lado...
	jr nc,L_BD15		;bd0e
	cp 008h		;bd10   ; ...o por el otro
	jp nc,no_coge		;bd12   ; no_coge: Nada
L_BD15:
	ld a,003h		;bd15
	call 05868h		;bd17   ; pide_sonido: Efecto A
	ld a,(iy+004h)		;bd1a   ; 0x0C reloj, 0x0D puntos, 0x0E vida; 3-7 los cinco que se lanzan, 8 el traje
	cp 00ch		;bd1d
	jp z,objeto_reloj		;bd1f   ; objeto_reloj: Reloj
	cp 00dh		;bd22
	jp z,objeto_puntos		;bd24   ; objeto_puntos: 1.000 puntos
	cp 00eh		;bd27
	jp z,objeto_vida		;bd29   ; objeto_vida: Una vida mas
	sub 003h		;bd2c   ; uno mas (hasta 9) en 0xE020 + tipo - 3, su cifra en el marcador y 100 puntos
	ld b,a			;bd2e
	ld hl,0e020h		;bd2f   ; 0xE020 objetos que lleva el jugador (5)
	add a,l			;bd32
	ld l,a			;bd33
	ld a,(hl)			;bd34
	inc a			;bd35
	cp 009h		;bd36
	jr c,cuenta_objeto		;bd38
	ld a,009h		;bd3a
cuenta_objeto:		; Cuantos lleva (C)
	ld (hl),a			;bd3c
	ld c,a			;bd3d
	inc b			;bd3e
	xor a			;bd3f
casilla_cifra:		; La cifra en el marcador: casilla 0x0420 + 4 * (tipo - 2)
	add a,004h		;bd40
	djnz casilla_cifra		;bd42
	ld hl,00420h		;bd44
	add a,l			;bd47
	ld l,a			;bd48
	ld a,(iy+004h)		;bd49   ; +0x04 tipo
	cp 008h		;bd4c
	jr z,borra_icono		;bd4e
	push bc			;bd50
	push hl			;bd51
	call 050cch		;bd52   ; orden_letras_98: La misma con la Y de origen 0x98
	ld a,0c0h		;bd55
	ld (0e032h),a		;bd57   ; 0xE032 Y de las letras en la pagina 3
	pop hl			;bd5a
	pop bc			;bd5b
	ld a,032h		;bd5c
	call 050d5h		;bd5e   ; letra: La letra A en la casilla HL
	ld a,c			;bd61
	call 050d5h		;bd62   ; letra: La letra A en la casilla HL
	ld a,001h		;bd65
	call 05bdfh		;bd67   ; suma_centenas: Suma A
borra_icono:		; Quita el icono: vuelve a pintar las cuatro casillas del mapa que tapaba
	call 050bah		;bd6a   ; orden_letras: Copia en 0xE650 la orden de b0
	ld e,(iy+006h)		;bd6d   ; +0x06 sitio en el mapa (bajo)
	ld d,(iy+007h)		;bd70   ; +0x07 sitio en el mapa (alto)
	ld hl,01000h		;bd73
	add hl,de			;bd76
	ld a,(hl)			;bd77
	ld (0e032h),a		;bd78   ; 0xE032 Y de las letras en la pagina 3
	ld l,(iy+00ah)		;bd7b   ; +0x0A casilla de pantalla (baja)
	ld h,(iy+00bh)		;bd7e   ; +0x0B casilla de pantalla (alta)
	ld a,(de)			;bd81
	call 050d5h		;bd82   ; letra: La letra A en la casilla HL
	inc hl			;bd85
	inc de			;bd86
	ld a,(de)			;bd87
	call 050d5h		;bd88   ; letra: La letra A en la casilla HL
	ex de,hl			;bd8b
	ld bc,0001fh		;bd8c
	add hl,bc			;bd8f
	ex de,hl			;bd90
	add hl,bc			;bd91
	ld a,h			;bd92
	and 003h		;bd93
	ld h,a			;bd95
	ld a,(de)			;bd96
	call 050d5h		;bd97   ; letra: La letra A en la casilla HL
	inc hl			;bd9a
	inc de			;bd9b
	ld a,(de)			;bd9c
	call 050d5h		;bd9d   ; letra: La letra A en la casilla HL
	ld a,(iy+004h)		;bda0   ; el traje (8) sigue en b03:BDAB
	cp 008h		;bda3
	jr z,traje		;bda5
	call borra_ficha		;bda7   ; borra_ficha: Borra los 16 bytes de IY
no_coge:		; Nada
	ret			;bdaa
traje:		; El traje: del 0 al 2 (con el 1 se cargan sus dibujos de b7:6280/6400; con el 2, los de b7:6300/6480)
	ld a,(0e025h)		;bdab   ; 0xE025 traje de los jugadores (0-2)
	cp 001h		;bdae
	jr nz,traje_2		;bdb0
	ld a,007h		;bdb2
	ld (0e01ch),a		;bdb4   ; 0xE01C banco puesto en 0x6000
	ld (06800h),a		;bdb7   ; mapper: ventana 0x6000
	ld hl,06280h		;bdba
	ld de,0f200h		;bdbd
	ld bc,00080h		;bdc0
	call 05da3h		;bdc3   ; copia_a_vram: BC bytes de HL a la VRAM DE
	ld hl,06400h		;bdc6
	ld de,0f280h		;bdc9
	ld bc,00080h		;bdcc
	call 05da3h		;bdcf   ; copia_a_vram: BC bytes de HL a la VRAM DE
	jp borra_ficha		;bdd2   ; borra_ficha: Borra los 16 bytes de IY
traje_2:		; Del 1 al 2
	cp 002h		;bdd5
	jr z,traje_2_dibujos		;bdd7
	ld a,002h		;bdd9
	ld (0e025h),a		;bddb   ; 0xE025 traje de los jugadores (0-2)
	jp borra_ficha		;bdde   ; borra_ficha: Borra los 16 bytes de IY
traje_2_dibujos:		; Los dibujos del traje 2
	ld a,007h		;bde1
	ld (0e01ch),a		;bde3   ; 0xE01C banco puesto en 0x6000
	ld (06800h),a		;bde6   ; mapper: ventana 0x6000
	ld hl,06300h		;bde9
	ld de,0f200h		;bdec
	ld bc,00080h		;bdef
	call 05da3h		;bdf2   ; copia_a_vram: BC bytes de HL a la VRAM DE
	ld hl,06480h		;bdf5
	ld de,0f280h		;bdf8
	ld bc,00080h		;bdfb
	call 05da3h		;bdfe   ; copia_a_vram: BC bytes de HL a la VRAM DE
	jp borra_ficha		;be01   ; borra_ficha: Borra los 16 bytes de IY
objeto_reloj:		; Reloj: 50 segundos mas (BCD, hasta 99)
	ld a,(0e231h)		;be04   ; 0xE231 reloj (BCD)
	add a,050h		;be07
	jr c,reloj_99		;be09
	daa			;be0b
	jr nc,reloj_pon		;be0c
reloj_99:		; Tope 99
	ld a,099h		;be0e
reloj_pon:		; Al reloj y a lo dibujado
	ld (0e231h),a		;be10   ; 0xE231 reloj (BCD)
	ld (0e233h),a		;be13   ; 0xE233 reloj dibujado (BCD)
	jp borra_icono		;be16   ; borra_icono: Quita el icono
objeto_vida:		; Una vida mas (hasta 99) y su cara en el marcador
	ld a,(0e011h)		;be19   ; 0xE011 vidas de reserva (BCD)
	add a,001h		;be1c   ; + 1
	daa			;be1e   ; en BCD
	jr nc,vida_pon		;be1f
	ld a,099h		;be21
vida_pon:		; En 0xE011 y la cara en la casilla 0x0472 + vidas
	ld (0e011h),a		;be23   ; 0xE011 vidas de reserva (BCD)
	ld hl,00472h		;be26
	add a,l			;be29   ; HL + A
	jr nc,L_BE2D		;be2a
	inc h			;be2c   ; acarreo
L_BE2D:
	ld l,a			;be2d
	ld a,07bh		;be2e
	call 050d5h		;be30   ; letra: La letra A en la casilla HL
	jp borra_icono		;be33   ; borra_icono: Quita el icono
objeto_puntos:		; 1.000 puntos
	ld a,010h		;be36
	call 05bdfh		;be38   ; suma_centenas: Suma A
	jp borra_icono		;be3b   ; borra_icono: Quita el icono

; ----------------------------------------------------------------------
; ===== Los que sueltan enemigos =====
; ----------------------------------------------------------------------
nido:		; Objeto 9: suelta enemigos. Al entrar en la vista, cada 8 cuadros (+0x0A la recarga) intenta sacar uno (b03:BE7C)
	ld a,(iy+005h)		;be3e   ; +0x05 estado
	and a			;be41
	jr nz,nido_espera		;be42
	inc (iy+005h)		;be44   ; +0x05 estado
	ld (iy+009h),008h		;be47
	ld (iy+00ah),000h		;be4b   ; +0x0A casilla de pantalla (baja)
	ret			;be4f
nido_espera:		; Estado 1: espera a entrar en la vista
	cp 001h		;be50
	jr nz,nido_suelta		;be52
	call objeto_entra		;be54   ; objeto_entra: El objeto entra en la vista
	ret c			;be57
	ld a,(iy+005h)		;be58   ; +0x05 estado
nido_suelta:		; Estado 2: cuenta y suelta
	cp 002h		;be5b
	jr nz,nido_hecho		;be5d
	dec (iy+009h)		;be5f
	jr nz,nido_vista		;be62
	ld a,(iy+00ah)		;be64   ; +0x0A casilla de pantalla (baja)
	ld (iy+009h),a		;be67
	call nido_saca		;be6a   ; nido_saca: Si hay hueco de sprite y de enemigo
	jr nc,nido_vista		;be6d
	ld (iy+009h),001h		;be6f
nido_vista:		; Si sale de la vista, espera
	call objeto_en_vista		;be73   ; objeto_en_vista: El objeto esta en las 24 filas que se ven? Cy = 1 si no
	ret nc			;be76
	ld (iy+005h),001h		;be77   ; +0x05 estado
nido_hecho:		; Nada
	ret			;be7b
nido_saca:		; Si hay hueco de sprite y de enemigo (0xCC00), uno nuevo: tipo 0x16 que revive como 6, en la columna y fila del nido, hacia la izquierda si +3
	push ix		;be7c
	ld de,00020h		;be7e
	ld ix,0e7e0h		;be81
	ld b,009h		;be85
L_BE87:
	ld a,(ix+004h)		;be87   ; un hueco de sprite libre entre los 9?
	and a			;be8a
	jr z,nido_busca		;be8b
	add ix,de		;be8d   ; el siguiente
	djnz L_BE87		;be8f
	jr nido_lleno		;be91   ; no hay
nido_busca:		; Busca enemigo libre
	ld ix,0cc00h		;be93   ; 0xCC00 objetos (16 x 32 bytes)
	ld b,010h		;be97
L_BE99:
	ld a,(ix+004h)		;be99
	and a			;be9c
	jr z,nido_nuevo		;be9d
	add ix,de		;be9f
	djnz L_BE99		;bea1
nido_lleno:		; Cy = 1: no cabe
	pop ix		;bea3
	scf			;bea5   ; Cy = 1
	ret			;bea6
nido_nuevo:		; El nuevo
	ld a,(iy+003h)		;bea7   ; +0x03 color
	and a			;beaa
	jr z,L_BEAF		;beab
	ld a,0ffh		;bead
L_BEAF:
	ld (ix+007h),a		;beaf   ; +0x07 paso del salto
	ld (ix+01eh),006h		;beb2   ; +0x1E cuadros quieto
	ld a,(iy+001h)		;beb6   ; +0x01 X del sprite
	ld (ix+00bh),a		;beb9   ; +0x0B X
	ld a,(iy+008h)		;bebc   ; +0x08 fila
	ld (ix+00ch),a		;bebf   ; +0x0C postura base
	xor a			;bec2
	ld (ix+00dh),a		;bec3   ; +0x0D mira a la izquierda
	ld (ix+005h),a		;bec6   ; +0x05 paso de la animacion
	ld (ix+004h),016h		;bec9
	pop ix		;becd
	and a			;becf   ; Cy = 0
	ret			;bed0

; ----------------------------------------------------------------------
; ===== Los pinchos =====
; ----------------------------------------------------------------------
pinchos:		; Objeto 0x0A: una franja que mata al jugador que se pone encima (de 8 a 24 puntos por debajo y tan ancha como el nibble alto de +3 x 16)
	ld a,(iy+005h)		;bed1   ; +0x05 estado
	and a			;bed4
	jr nz,pinchos_espera		;bed5
	inc (iy+005h)		;bed7   ; +0x05 estado
pinchos_espera:		; Espera a entrar en la vista
	cp 001h		;beda
	jr nz,pinchos_mira		;bedc
	call objeto_entra		;bede   ; objeto_entra: El objeto entra en la vista
	ret c			;bee1
	ld a,(iy+005h)		;bee2   ; +0x05 estado
pinchos_mira:		; Mira a los dos jugadores
	cp 002h		;bee5
	jr nz,pinchos_nada		;bee7
	call pinchos_toca		;bee9   ; pinchos_toca: El jugador IX dentro
	ld a,(0e009h)		;beec   ; 0xE009 modo: 0 = 1P, 1 = 2P
	and a			;beef
	jr z,pinchos_vista		;bef0
	push ix		;bef2   ; guarda IX
	ld ix,0e720h		;bef4   ; 0xE720 jugador 2
	call pinchos_toca		;bef8   ; pinchos_toca: El jugador IX dentro
	pop ix		;befb
pinchos_vista:		; Si sale de la vista, espera
	call objeto_en_vista		;befd   ; objeto_en_vista: El objeto esta en las 24 filas que se ven? Cy = 1 si no
	ret nc			;bf00
	ld (iy+005h),001h		;bf01   ; +0x05 estado
	ret			;bf05
pinchos_toca:		; El jugador IX dentro: muere, sonido 1
	ld a,(iy+000h)		;bf06   ; +0x00 Y del sprite
	ld b,(ix+00ah)		;bf09   ; +0x0A Y de los pies
	sub b			;bf0c
	cp 0f8h		;bf0d
	jr nc,pinchos_no		;bf0f
	cp 0e8h		;bf11
	jr c,pinchos_no		;bf13
	ld a,(iy+001h)		;bf15   ; +0x01 X del sprite
	sub 008h		;bf18
	ld b,(ix+00bh)		;bf1a   ; +0x0B X
	cp b			;bf1d
	jr nc,pinchos_no		;bf1e
	ld a,(iy+003h)		;bf20   ; +0x03 color
	and 00fh		;bf23
	rrca			;bf25   ; nibble alto
	rrca			;bf26
	rrca			;bf27
	rrca			;bf28   ; abajo
	add a,(iy+001h)		;bf29   ; +0x01 X del sprite
	sub 008h		;bf2c
	cp b			;bf2e
	jr c,pinchos_no		;bf2f
	ld a,001h		;bf31
	ld (0e61bh),a		;bf33   ; 0xE61B vida perdida o tiempo acabado
	ld a,001h		;bf36
	call 05868h		;bf38   ; pide_sonido: Efecto A
	ret			;bf3b
pinchos_no:		; Nada
	ret			;bf3c
pinchos_nada:		; Nada
	ret			;bf3d

; ----------------------------------------------------------------------
; ===== La entrada escondida a la fase de bonificacion =====
; ----------------------------------------------------------------------
entrada_bonus:		; Objeto 0x0B: tapado por una pared; al romperla, el que lo toca va a la fase de bonificacion numero (ultima cifra del reloj, 10 si es 0; en la segunda vuelta al azar). Despues de usarla una vez (0xE23F), desaparece
	ld a,(iy+005h)		;bf3e   ; +0x05 estado
	and a			;bf41
	jr nz,entrada_espera		;bf42
	ld a,(0e23fh)		;bf44
	and a			;bf47
	jr z,entrada_nace		;bf48
	xor a			;bf4a
	ld (0e23fh),a		;bf4b
	jp borra_ficha		;bf4e   ; borra_ficha: Borra los 16 bytes de IY
entrada_nace:		; Estado 1
	inc (iy+005h)		;bf51   ; +0x05 estado
	ld a,(iy+005h)		;bf54   ; +0x05 estado
entrada_espera:		; Espera a entrar en la vista
	cp 001h		;bf57
	jr nz,entrada_mira		;bf59
	call objeto_entra		;bf5b   ; objeto_entra: El objeto entra en la vista
	ret c			;bf5e
entrada_mira:		; Si la pared ya no esta y la toca un jugador...
	ld l,(iy+006h)		;bf5f   ; +0x06 sitio en el mapa (bajo)
	ld h,(iy+007h)		;bf62   ; +0x07 sitio en el mapa (alto)
	ld a,(hl)			;bf65
	cp 050h		;bf66   ; pared? (las casillas de 0x50 en adelante)
	jr nc,entrada_vista		;bf68
	call toca_entrada		;bf6a   ; toca_entrada: El jugador IX a menos de 8 puntos? Cy = 0
	jr nc,entrada_numero		;bf6d
	ld a,(0e009h)		;bf6f   ; 0xE009 modo: 0 = 1P, 1 = 2P
	and a			;bf72
	jr z,entrada_vista		;bf73
	push ix		;bf75   ; guarda IX
	ld ix,0e720h		;bf77   ; 0xE720 jugador 2
	call toca_entrada		;bf7b   ; toca_entrada: El jugador IX a menos de 8 puntos? Cy = 0
	pop ix		;bf7e
	jr c,entrada_vista		;bf80
entrada_numero:		; El numero de la fase de bonificacion
	ld a,(0e013h)		;bf82   ; 0xE013 segunda vuelta
	and a			;bf85
	jr z,entrada_reloj		;bf86
	ld a,r		;bf88   ; al azar (el registro R)
	and 00fh		;bf8a
	jr z,entrada_10		;bf8c
	cp 00ah		;bf8e
	jr c,a_bonus		;bf90
	jr entrada_10		;bf92
entrada_reloj:		; Primera vuelta: la ultima cifra del reloj
	ld a,(0e231h)		;bf94   ; 0xE231 reloj (BCD)
	and 00fh		;bf97
	jr nz,a_bonus		;bf99
entrada_10:		; Un 0 (o en la segunda vuelta, de 10 a 15): la 10
	ld a,00ah		;bf9b
a_bonus:		; 0xE019 = numero, fundido y fase superada
	ld (0e019h),a		;bf9d   ; 0xE019 fase de bonificacion (contrarreloj)
	ld a,001h		;bfa0
	ld (0e239h),a		;bfa2   ; 0xE239 fundido de la paleta (1 apaga, 2/3 enciende)
	ld (0e61ch),a		;bfa5   ; 0xE61C fase superada
	jp borra_ficha		;bfa8   ; borra_ficha: Borra los 16 bytes de IY
entrada_vista:		; Si sale de la vista, espera
	call objeto_en_vista		;bfab   ; objeto_en_vista: El objeto esta en las 24 filas que se ven? Cy = 1 si no
	ret nc			;bfae
	ld (iy+005h),001h		;bfaf   ; +0x05 estado
	ret			;bfb3
toca_entrada:		; El jugador IX a menos de 8 puntos? Cy = 0
	ld a,(ix+000h)		;bfb4   ; +0x00 Y del sprite de arriba
	ld b,(iy+000h)		;bfb7   ; +0x00 Y del sprite
	sub b			;bfba
	cp 0f8h		;bfbb   ; a menos de 8 puntos por un lado...
	jr nc,L_BFC3		;bfbd
	cp 008h		;bfbf   ; ...o por el otro
	jr nc,toca_no		;bfc1
L_BFC3:
	ld a,(ix+001h)		;bfc3   ; +0x01 X
	ld b,(iy+001h)		;bfc6   ; +0x01 X del sprite
	sub b			;bfc9
	cp 0f8h		;bfca   ; a menos de 8 puntos por un lado...
	jr nc,toca_si		;bfcc
	cp 008h		;bfce   ; ...o por el otro
	jr nc,toca_no		;bfd0
toca_si:		; Cy = 0
	and a			;bfd2   ; Cy = 0
	ret			;bfd3
toca_no:		; Cy = 1
	scf			;bfd4   ; Cy = 1
	ret			;bfd5
objeto_nada:		; Objeto 0x10: nada
	ret			;bfd6

; ----------------------------------------------------------------------
; DATOS restos_bfd7: Bytes sin lectores al final del banco: parecen codigo de
;   otra version (`ld (E61C),a / jp A286`, `call BB54 / ret nc`...); nadie
;   salta aqui (ni puntero en la ROM)
;   0xbfd7..0xc000  (41 bytes)
DATA_restos_bfd7:
	defb 0c9h,032h,01ch,0e6h,0c3h,086h,0a2h,0cdh,054h,0bbh,0d0h,0fdh,036h,005h,001h,0c9h	; bfd7  .2......T...6...
	defb 0ddh,07eh,000h,0fdh,046h,000h,090h,0feh,0f8h,030h,004h,0feh,008h,030h,011h,0ddh	; bfe7  .~..F....0...0..
	defb 07eh,001h,0fdh,046h,001h,090h,0feh,0f8h,030h	; bff7  ~..F....0
