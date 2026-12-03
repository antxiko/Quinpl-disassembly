; ==========================================================================
; QUINPL - disquete MSX2+ - partida
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08500


; ======================================================================
; CODIGO 0x8500..0x8537  (55 bytes)
; ======================================================================


L_8500:
	ld iy,0cc00h		;8500   ; cada enemigo con tipo (+4): su rutina de b03:A0BC
	ld b,010h		;8504
L_8506:
	push bc			;8506
	ld a,(iy+004h)		;8507
	and a			;850a
	jr nz,enemigo_uno		;850b
L_850D:
	ld de,00020h		;850d   ; fichas de 32 bytes
	add iy,de		;8510   ; la siguiente
	pop bc			;8512
	djnz L_8506		;8513
cosas:		; Las cuatro cosas de 0xDCA0 (16 bytes), con la misma tabla [b03:A08C]
	ld iy,0dca0h		;8515
	ld b,004h		;8519
L_851B:
	push bc			;851b
	ld a,(iy+004h)		;851c
	and a			;851f
	jr nz,cosa_una		;8520
L_8522:
	ld de,00010h		;8522   ; fichas de 16 bytes
	add iy,de		;8525   ; la siguiente
	pop bc			;8527
	djnz L_851B		;8528
	jp objetos		;852a   ; objetos: Los 16 objetos de 0xCF00
enemigo_uno:		; Un enemigo [b03:A0A4]
	call despacha_enemigo		;852d   ; despacha_enemigo: Salta a la rutina del tipo A
	jr L_850D		;8530
cosa_una:		; Una cosa [b03:A0A9]
	call despacha_enemigo		;8532   ; despacha_enemigo: Salta a la rutina del tipo A
	jr L_8522		;8535

; ----------------------------------------------------------------------
; DATOS tabla_enemigos: La rutina de cada tipo de enemigo y cosa
;   (despacha_enemigo, 25 punteros); la ultima, cosa_1d (0x9867) [b03:A0BC]
;   0x8537..0x8569  (50 bytes)
DATA_tabla_enemigos:
	defb 0a8h,08bh,0a8h,08bh,0a8h,08bh,0a8h,08bh,0d4h,090h,030h,092h,0a8h,08bh,0a8h,08bh	; 8537  ..........0.....
	defb 0a8h,08bh,0a8h,08bh,0a8h,08bh,0a8h,08bh,0a8h,08bh,0a8h,08bh,01bh,089h,01bh,089h	; 8547  ................
	defb 084h,086h,018h,097h,084h,086h,084h,086h,0d6h,089h,030h,092h,0a4h,099h,02fh,09bh	; 8557  ..........0.../.
	defb 067h,098h	; 8567

; ======================================================================
; CODIGO 0x8569..0x8599  (48 bytes)
; ======================================================================


objetos:		; Los 16 objetos de 0xCF00: su rutina de b03:A125 segun el tipo; luego la cosa que aparece al azar [b03:A0FA]
	ld iy,0cf00h		;8569   ; 0xCF00 objetos (16 x 16 bytes)
	ld b,010h		;856d
L_856F:
	push bc			;856f
	ld a,(iy+004h)		;8570
	and a			;8573
	jr nz,L_8581		;8574
L_8576:
	ld de,00010h		;8576   ; fichas de 16 bytes
	add iy,de		;8579   ; la siguiente
	pop bc			;857b
	djnz L_856F		;857c
	jp aparece_cosa		;857e   ; aparece_cosa: Fuera de jefe, contrarreloj, traje 2 y segunda vuelta
L_8581:
	call despacha_objeto		;8581   ; despacha_objeto: Salta a la rutina del objeto de tipo A
	jr L_8576		;8584
despacha_enemigo:		; Salta a la rutina del enemigo de tipo A (tabla 0x8537); despacha_objeto (0x8594) entra por 0x8589 con la suya
	ld hl,08537h		;8586   ; la tabla de los enemigos
despacha_tabla:		; La palabra A de la tabla HL y alli (lo comparten los dos despachadores; en el cartucho cada uno lleva la suya)
	add a,a			;8589   ; x2: palabras
	add a,l			;858a   ; HL + A
	jr nc,L_858E		;858b
	inc h			;858d
L_858E:
	ld l,a			;858e   ; la palabra de la tabla
	ld e,(hl)			;858f
	inc hl			;8590
	ld d,(hl)			;8591
	ex de,hl			;8592   ; y alli
	jp (hl)			;8593
despacha_objeto:		; Salta a la rutina del objeto de tipo A (tabla 0x8599) [b03:A117, la rutina cambia en el disco: comparte la cola con despacha_enemigo]
	ld hl,08599h		;8594   ; la tabla de los objetos (17 palabras)
	jr despacha_tabla		;8597

; ----------------------------------------------------------------------
; DATOS tabla_objetos: La rutina de cada objeto (despacha_objeto, 17 punteros)
;   0x8599..0x85bb  (34 bytes)
DATA_tabla_objetos:
	defb 0d9h,09ch,0d9h,09ch,0b2h,09fh,057h,0a0h,057h,0a0h,057h,0a0h,057h,0a0h,057h,0a0h	; 8599  ......W.W.W.W.W.
	defb 057h,0a0h,039h,0a2h,0cch,0a2h,039h,0a3h,057h,0a0h,057h,0a0h,057h,0a0h,0d9h,09ch	; 85a9  W.9...9.W.W.W...
	defb 0cfh,0a3h	; 85b9

; ======================================================================
; CODIGO 0x85bb..0x8b43  (1416 bytes)
; ======================================================================


aparece_cosa:		; Fuera de jefe, contrarreloj, traje 2 y segunda vuelta: cada 0x32-0x51 segundos (0xBD43, al azar) sale una cosa 0x1D en 0xDCA0 [b03:A18F]
	ld a,(0bd34h)		;85bb   ; 0xBD34 fase especial
	and a			;85be
	ret nz			;85bf
	ld a,(0bc19h)		;85c0   ; 0xBC19 fase de bonificacion (contrarreloj)
	and a			;85c3
	ret nz			;85c4
	ld a,(0bc25h)		;85c5   ; 0xBC25 traje de los jugadores (0-2)
	cp 002h		;85c8
	ret z			;85ca
	ld a,(0bc13h)		;85cb   ; 0xBC13 segunda vuelta
	and a			;85ce
	ret nz			;85cf
	ld a,(0bd42h)		;85d0   ; 0xBD42 cuenta los cuadros del segundo (60)
	inc a			;85d3
	ld (0bd42h),a		;85d4   ; 0xBD42 cuadros del segundo (cosas)
	cp 03ch		;85d7
	ret c			;85d9
	xor a			;85da
	ld (0bd42h),a		;85db   ; 0xBD42 cuadros del segundo (cosas)
	ld a,(0bd44h)		;85de   ; 0xBD44 segundos desde la ultima cosa o marca
	inc a			;85e1
	ld (0bd44h),a		;85e2   ; 0xBD44 segundos desde la ultima cosa o marca
	ld a,(0bd43h)		;85e5   ; 0xBD43 segundos para la cosa siguiente (al azar)
	dec a			;85e8
	ld (0bd43h),a		;85e9   ; 0xBD43 segundos para la cosa siguiente (al azar)
	ret nz			;85ec
	ld a,r		;85ed   ; al azar (el registro R)
	and 01fh		;85ef
	add a,032h		;85f1
	ld (0bd43h),a		;85f3   ; 0xBD43 segundos para la cosa siguiente (al azar)
	ld iy,0dca0h		;85f6
	ld b,004h		;85fa
L_85FC:
	ld a,(iy+004h)		;85fc
	and a			;85ff
	jr z,L_860A		;8600
	ld de,00010h		;8602   ; fichas de 16 bytes
	add iy,de		;8605   ; la siguiente
	djnz L_85FC		;8607
	ret			;8609
L_860A:
	ld (iy+004h),018h		;860a
	xor a			;860e
	ld (0bd44h),a		;860f   ; 0xBD44 segundos desde la ultima cosa o marca
	ret			;8612
L_8613:
	push iy		;8613
	pop hl			;8615   ; HL = la ficha
	ld b,010h		;8616
L_8618:
	ld (hl),000h		;8618
	inc hl			;861a
	djnz L_8618		;861b
	ld (iy+000h),0ech		;861d   ; sprite fuera (Y 0xEC)
	ret			;8621
borra_ficha_y_hueco:		; Borra la ficha IY (32 bytes, sus dos sprites fuera) y copia esa ficha ya borrada al hueco de su numero (+0x0F) en 0xDCE0: quedan vacias las dos [b03:A1F6]
	ld a,(iy+00fh)		;8622   ; +0x0F numero: el hueco es 0xDCE0 + numero * 32
	rrca			;8625
	rrca			;8626
	rrca			;8627
	ld b,a			;8628
	and 0e0h		;8629
	ld e,a			;862b
	ld a,b			;862c
	and 003h		;862d
	ld d,a			;862f
	ld hl,0dce0h		;8630   ; los huecos de 0xDCE0
	add hl,de			;8633
	push hl			;8634
	push iy		;8635   ; la ficha (y en 0x8637, HL = ella)
	pop hl			;8637   ; HL = la ficha
	push hl			;8638
	ld b,020h		;8639
L_863B:
	ld (hl),000h		;863b   ; la ficha a cero (32 bytes)
	inc hl			;863d
	djnz L_863B		;863e
	ld (iy+000h),0ech		;8640   ; sus dos sprites fuera (Y 0xEC)
	ld (iy+010h),0ech		;8644
	pop hl			;8648   ; HL = la ficha (ya borrada), DE = el hueco
	pop de			;8649
	ld bc,00020h		;864a   ; y al hueco: 32 bytes
	ldir		;864d
	ret			;864f
borra_hueco_jefe:		; Borra el hueco del numero de IY (0xDCE0 + numero * 32) y saca sus dos sprites [b03:A224]
	push iy		;8650
	ld a,(iy+00fh)		;8652   ; +0x0F numero
	rrca			;8655
	rrca			;8656
	rrca			;8657
	ld b,a			;8658
	and 0e0h		;8659
	ld e,a			;865b
	ld a,b			;865c
	and 003h		;865d
	ld d,a			;865f
	ld hl,0dce0h		;8660   ; los huecos de 0xDCE0
	add hl,de			;8663
	push hl			;8664   ; IY = el hueco
	pop iy		;8665
	ld b,020h		;8667
L_8669:
	ld (hl),000h		;8669   ; a cero (32 bytes)
	inc hl			;866b
	djnz L_8669		;866c
	ld (iy+000h),0ech		;866e   ; sus dos sprites fuera (Y 0xEC)
	ld (iy+010h),0ech		;8672
	pop iy		;8676
	ret			;8678
borra_ficha:		; Borra los 16 bytes de IY [b03:A24D]
	push iy		;8679
	pop hl			;867b   ; HL = la ficha
	ld b,010h		;867c
L_867E:
	ld (hl),000h		;867e
	inc hl			;8680
	djnz L_867E		;8681
	ret			;8683

; ----------------------------------------------------------------------
; ===== Los enemigos que andan =====
; ----------------------------------------------------------------------
andador:		; Enemigo que anda por el suelo y cae (tipos 0x10, 0x12, 0x13): estado 0 nace, 1 espera, 2 anda, 3 cae [b03:A258]
	ld a,(iy+005h)		;8684   ; +0x05 estado
	and a			;8687
	jr nz,andador_espera		;8688
	call entra_en_vista		;868a   ; 0x8ECE lo pone en su sitio; espera 3 cuadros y otros 0x10-0x2F al azar (+0x1D)
	ret c			;868d
	ld a,003h		;868e
	ld (iy+006h),a		;8690   ; +0x06 cuadros
	ld (iy+009h),a		;8693   ; +0x09 cuadros (recarga)
	ld a,r		;8696   ; al azar (el registro R)
	and 01fh		;8698
	add a,010h		;869a
	ld (iy+01dh),a		;869c   ; +0x1D espera al azar
	call dibujo_de_tipo		;869f   ; dibujo_de_tipo: El dibujo base del tipo
	jp sprite_en_sitio		;86a2   ; sprite_en_sitio: El sprite
andador_espera:		; Estado 1: espera (0x8F16) y vuelve a nacer [b03:A279]
	cp 001h		;86a5
	jr nz,andador_anda		;86a7
	call sigue_en_vista		;86a9   ; sigue_en_vista: Sigue en la vista
	ret nc			;86ac
	ld (iy+005h),000h		;86ad   ; +0x05 estado
	ret			;86b1
andador_anda:		; Estado 2: si debajo no hay pared (casilla 0x10 mas abajo < 0x50) ni tiro que pisar, a caer [b03:A286]
	cp 002h		;86b2
	jp nz,andador_cae		;86b4   ; andador_cae: Estado 3
	ld bc,01008h		;86b7
	call casilla_enemigo		;86ba   ; casilla_enemigo: La casilla del mapa en
	cp 050h		;86bd   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_86D1		;86bf
	call hay_andador_debajo		;86c1   ; hay_andador_debajo: Hay un andador
	jr nc,L_86D1		;86c4
	ld a,(iy+00ah)		;86c6   ; +0x0A Y
	cp 0c8h		;86c9
	jr nc,L_86D1		;86cb
	ld (iy+005h),003h		;86cd   ; +0x05 estado
L_86D1:
	call sigue_en_vista		;86d1   ; 0x8F16 lo mueve; si choca con el jugador, 0x8E5B
	jp c,sale_de_pantalla		;86d4   ; sale_de_pantalla: Fuera de la vista
	ld a,(iy+004h)		;86d7   ; el 0x10 mira al jugador; los demas solo andan
	cp 010h		;86da
	jr z,mira_jugador		;86dc
andador_dibujo:		; Dibujo base + paso (0xBD93) y el de abajo + 4 [b03:A2B2]
	ld b,(iy+00eh)		;86de   ; +0x0E dibujo base
	ld a,(0bd93h)		;86e1
	and 030h		;86e4
	rrca			;86e6
	add a,b			;86e7
	ld (iy+002h),a		;86e8   ; +0x02 dibujo
	add a,004h		;86eb
	ld (iy+012h),a		;86ed   ; +0x12 dibujo del segundo
L_86F0:
	jp sprite_en_sitio		;86f0   ; sprite_en_sitio: El sprite
mira_jugador:		; El tipo 0x10: cada pocos cuadros mira si el jugador esta a su altura (12 puntos) y se vuelve hacia el [b03:A2C7]
	ld a,(iy+005h)		;86f3   ; +0x05 estado
	cp 003h		;86f6
	jr z,andador_dibujo		;86f8
	dec (iy+006h)		;86fa   ; +0x06 cuadros
	jr z,L_8707		;86fd
	ld a,(iy+008h)		;86ff   ; +0x08 persigue
	and a			;8702
	jr z,no_persigue		;8703
	jr persigue		;8705
L_8707:
	ld a,(iy+009h)		;8707   ; +0x09 cuadros (recarga)
	ld (iy+006h),a		;870a   ; +0x06 cuadros
	ld a,(iy+002h)		;870d   ; +0x02 dibujo
	cp 0c0h		;8710
	jr z,no_persigue		;8712
	ld a,(ix+000h)		;8714   ; +0x00 Y del sprite de arriba
	ld b,(iy+00ah)		;8717   ; +0x0A Y
	sub b			;871a
	cp 00ch		;871b
	jr c,persigue		;871d
	cp 0f4h		;871f
	jr c,no_persigue		;8721
persigue:		; Se vuelve hacia el jugador: dibujo 0xD0 a la derecha, 0xD8 a la izquierda [b03:A2F7]
	ld (iy+008h),001h		;8723   ; +0x08 persigue
	ld a,(ix+001h)		;8727   ; +0x01 X
	ld b,(iy+00bh)		;872a   ; +0x0B X
	sub b			;872d
	jr nc,L_8738		;872e
	ld (iy+007h),000h		;8730   ; +0x07 direccion (0 der, 0xFF izq)
	ld a,0d0h		;8734
	jr L_875B		;8736
L_8738:
	ld (iy+007h),0ffh		;8738   ; +0x07 direccion (0 der, 0xFF izq)
	ld a,0d8h		;873c
	jr L_875B		;873e
no_persigue:		; Anda normal; dibujos 0xC8-0xCF [b03:A314]
	ld (iy+008h),000h		;8740   ; +0x08 persigue
	ld a,(0bd93h)		;8744
	and 020h		;8747
	rrca			;8749
	rrca			;874a
	add a,(iy+00eh)		;874b   ; +0x0E dibujo base
	ld b,a			;874e
	ld a,(iy+002h)		;874f   ; +0x02 dibujo
	cp 0d0h		;8752
	ld a,b			;8754
	jr c,L_875B		;8755
	cp 0c8h		;8757
	jr nz,L_86F0		;8759
L_875B:
	ld (iy+002h),a		;875b   ; +0x02 dibujo
	add a,004h		;875e
	ld (iy+012h),a		;8760   ; +0x12 dibujo del segundo
	jr L_86F0		;8763
andador_cae:		; Estado 3: cae un punto cada +9 cuadros (cada 8 puntos una fila menos) hasta tocar suelo [b03:A339]
	dec (iy+006h)		;8765   ; +0x06 cuadros
	jp nz,L_86D1		;8768
	ld a,(iy+009h)		;876b   ; +0x09 cuadros (recarga)
	ld (iy+006h),a		;876e   ; +0x06 cuadros
	inc (iy+00ah)		;8771   ; +0x0A Y
	inc (iy+00dh)		;8774   ; +0x0D lineas en la fila
	ld a,(iy+00dh)		;8777   ; +0x0D lineas en la fila
	cp 008h		;877a
	jr c,L_8785		;877c
	ld (iy+00dh),000h		;877e   ; +0x0D lineas en la fila
	dec (iy+00ch)		;8782   ; +0x0C fila en el mapa
L_8785:
	ld bc,01008h		;8785
	call casilla_enemigo		;8788   ; casilla_enemigo: La casilla del mapa en
	cp 050h		;878b   ; pared? (las casillas de 0x50 en adelante)
	jr nc,andador_suelo		;878d
	call hay_andador_debajo		;878f   ; hay_andador_debajo: Hay un andador
	jp nc,andador_suelo		;8792   ; andador_suelo: Al suelo
	ld a,(iy+00ah)		;8795   ; +0x0A Y
	cp 0d4h		;8798
	jp nc,andador_suelo		;879a   ; andador_suelo: Al suelo
	jp L_86D1		;879d
andador_suelo:		; Al suelo: a andar [b03:A374]
	ld (iy+005h),002h		;87a0   ; +0x05 estado
	jp L_86D1		;87a4
tiros_contra_enemigo:		; Algun tiro de 0xDC40 toca al enemigo (0x9CA5)? se vuelve tipo 0x17 (rebota) y sonido 6 [b03:A37B]
	push ix		;87a7
	ld de,00010h		;87a9
	ld b,006h		;87ac
	ld ix,0dc40h		;87ae   ; 0xDC40 objetos del tablero
L_87B2:
	push de			;87b2
	push bc			;87b3
	call tiro_toca		;87b4   ; tiro_toca: El tiro IX
	pop bc			;87b7
	pop de			;87b8
	jr c,L_87C2		;87b9
	add ix,de		;87bb
	djnz L_87B2		;87bd
	pop ix		;87bf
	ret			;87c1
L_87C2:
	ld (ix+006h),000h		;87c2   ; +0x06 salto (0 no, 1 sube, 2 baja)
	ld (ix+004h),017h		;87c6
	ld a,006h		;87ca
	call 057b4h		;87cc   ; pide_sonido: Efecto A
	pop ix		;87cf
	ret			;87d1
golpe_al_enemigo:		; Algun tiro le da (0x8826)? Cy: el enemigo queda tipo 0x11 (aturdido; el tipo de antes en +0x1E), 50 puntos; Z: el tiro se pierde [b03:A3A6]
	push ix		;87d2
	ld de,00010h		;87d4
	ld b,006h		;87d7
	ld ix,0dc40h		;87d9   ; 0xDC40 objetos del tablero
L_87DD:
	push de			;87dd   ; cada tiro
	push bc			;87de
	call tiro_da		;87df   ; tiro_da: Le da el tiro IX
	pop bc			;87e2
	pop de			;87e3
	jr c,pasa_a_aturdido		;87e4   ; Cy: le da (aturde)
	jr z,tiro_perdido		;87e6   ; Z: rebota y se pierde
	add ix,de		;87e8   ; el siguiente
	djnz L_87DD		;87ea
	pop ix		;87ec
	ret			;87ee
pasa_a_aturdido:		; El enemigo pasa a 0x11 y el tiro desaparece [b03:A3C3]
	ld a,(iy+004h)		;87ef   ; +0x04 tipo
	cp 016h		;87f2
	jr z,L_87F9		;87f4
	ld (iy+01eh),a		;87f6   ; +0x1E tipo de antes
L_87F9:
	ld (iy+004h),011h		;87f9   ; +0x04 tipo
	ld (iy+005h),000h		;87fd   ; +0x05 estado
	ld (ix+004h),000h		;8801
	ld (ix+000h),0ech		;8805   ; +0x00 Y del sprite de arriba
	ld a,006h		;8809
	call 057b4h		;880b   ; pide_sonido: Efecto A
	ld a,050h		;880e
	call 05b18h		;8810   ; suma_unidades: Suma A
	pop ix		;8813
	ret			;8815
tiro_perdido:		; El tiro desaparece sin mas [b03:A3EA]
	ld (ix+004h),000h		;8816
	ld (ix+000h),0ech		;881a   ; +0x00 Y del sprite de arriba
	ld a,006h		;881e
	call 057b4h		;8820   ; pide_sonido: Efecto A
	pop ix		;8823
	ret			;8825
tiro_da:		; Le da el tiro IX (clavado no: volando, paso 1) al enemigo IY? Cy = le da por delante (aturde); Z = le da de frente y rebota; NZ = no [b03:A3FA]
	ld a,(ix+004h)		;8826   ; +0x04 tipo (0x10 + objeto)
	and a			;8829
	jr z,no_le_da		;882a
	ld a,(ix+005h)		;882c   ; +0x05 paso (0 nuevo, 1 vuela, 2-3 clavado, 4 sobre otro)
	cp 001h		;882f
	jr nz,no_le_da		;8831
	ld a,(iy+007h)		;8833   ; el enemigo va a la izquierda (0xFF) o a la derecha (0, 1): el golpe en X
	cp 0ffh		;8836
	jr z,L_883E		;8838
	cp 002h		;883a
	jr nc,enemigo_vertical		;883c
L_883E:
	ld a,(ix+00ah)		;883e   ; a menos de 8 puntos en Y
	ld b,(iy+00ah)		;8841   ; +0x0A Y
	sub b			;8844
	cp 0f8h		;8845   ; a menos de 8 puntos por un lado...
	jr nc,L_884D		;8847
	cp 008h		;8849   ; ...o por el otro
	jr nc,no_le_da		;884b
L_884D:
	ld a,(iy+007h)		;884d   ; enemigo a la derecha: el tiro tiene que venir de la izquierda (+7 = 0)
	and a			;8850
	jr nz,enemigo_izq		;8851
	ld a,(ix+00bh)		;8853   ; +0x0B X
	ld b,(iy+00bh)		;8856   ; +0x0B X
	sub b			;8859
	cp 0f8h		;885a   ; a menos de 8 puntos por un lado...
	jr nc,rebota		;885c
	cp 008h		;885e   ; ...o por el otro
	jr nc,no_le_da		;8860
	ld a,(ix+007h)		;8862   ; +0x07 direccion (0 izq, 1 der, 2 arriba, 3 abajo)
	and a			;8865
	jr nz,rebota		;8866
	jr le_da		;8868
le_da:		; Cy = 1 [b03:A43E]
	scf			;886a   ; Cy = 1
	ret			;886b
enemigo_izq:		; Yendo a la izquierda: el tiro tiene que ir a la derecha (+7 = 1) [b03:A440]
	ld a,(ix+00bh)		;886c   ; +0x0B X
	ld b,(iy+00bh)		;886f   ; +0x0B X
	sub b			;8872
	cp 008h		;8873
	jr c,rebota		;8875
	cp 0f8h		;8877
	jr c,no_le_da		;8879
	ld a,(ix+007h)		;887b   ; +0x07 direccion (0 izq, 1 der, 2 arriba, 3 abajo)
	cp 001h		;887e
	jr nz,rebota		;8880
	jr le_da		;8882
no_le_da:		; A = 0xFF, NZ [b03:A458]
	ld a,0ffh		;8884
	and a			;8886   ; Cy = 0
	ret			;8887
rebota:		; A = 0, Z [b03:A45C]
	xor a			;8888
	ret			;8889
enemigo_vertical:		; Los que van arriba o abajo: el tiro tiene que ir hacia ellos (2 arriba, 3 abajo) [b03:A45E]
	ld a,(ix+00bh)		;888a   ; +0x0B X
	ld b,(iy+00bh)		;888d   ; +0x0B X
	sub b			;8890
	cp 0f8h		;8891   ; a menos de 8 puntos por un lado...
	jr nc,L_8899		;8893
	cp 008h		;8895   ; ...o por el otro
	jr nc,no_le_da		;8897
L_8899:
	ld a,(iy+007h)		;8899   ; +0x07 direccion (0 der, 0xFF izq)
	cp 002h		;889c
	jr nz,enemigo_abajo		;889e
	ld a,(ix+00ah)		;88a0   ; +0x0A Y
	ld b,(iy+00ah)		;88a3   ; +0x0A Y
	sub b			;88a6
	cp 0f8h		;88a7   ; a menos de 8 puntos por un lado...
	jr nc,rebota		;88a9
	cp 008h		;88ab   ; ...o por el otro
	jr nc,no_le_da		;88ad
	ld a,(ix+007h)		;88af   ; +0x07 direccion (0 izq, 1 der, 2 arriba, 3 abajo)
	cp 002h		;88b2
	jr nz,rebota		;88b4
	jr le_da		;88b6
enemigo_abajo:		; Yendo abajo [b03:A48C]
	ld a,(ix+00ah)		;88b8   ; +0x0A Y
	ld b,(iy+00ah)		;88bb   ; +0x0A Y
	sub b			;88be
	cp 008h		;88bf
	jr c,rebota		;88c1
	cp 0f8h		;88c3
	jr c,no_le_da		;88c5
	ld a,(ix+007h)		;88c7   ; +0x07 direccion (0 izq, 1 der, 2 arriba, 3 abajo)
	cp 003h		;88ca
	jr nz,rebota		;88cc
	jr le_da		;88ce
hay_andador_debajo:		; Hay un andador (0x10, 0x12, 0x13) andando justo debajo (8-15 puntos) de IY? Cy = 0 si lo hay (se puede pisar) [b03:A4A4]
	push ix		;88d0
	ld ix,0cc00h		;88d2   ; 0xCC00 objetos (16 x 32 bytes)
	ld b,010h		;88d6
L_88D8:
	ld a,(ix+004h)		;88d8   ; +0x04 tipo
	cp 010h		;88db
	jr z,L_88E7		;88dd
	cp 012h		;88df
	jr z,L_88E7		;88e1
	cp 013h		;88e3
	jr nz,siguiente_andador		;88e5
L_88E7:
	ld a,(ix+005h)		;88e7   ; +0x05 estado
	cp 002h		;88ea
	jr nz,siguiente_andador		;88ec
	ld c,(iy+00ah)		;88ee   ; +0x0A Y
	ld a,(ix+00ah)		;88f1   ; +0x0A Y
	sub c			;88f4
	cp 008h		;88f5
	jr c,siguiente_andador		;88f7
	cp 010h		;88f9
	jr nc,siguiente_andador		;88fb
	ld a,(iy+00bh)		;88fd   ; +0x0B X
	ld c,(ix+00bh)		;8900   ; +0x0B X
	sub c			;8903
	cp 008h		;8904
	jr c,L_890C		;8906
	cp 0f8h		;8908
	jr c,siguiente_andador		;890a
L_890C:
	pop ix		;890c
	and a			;890e   ; Cy = 0
	ret			;890f
siguiente_andador:		; El siguiente de los 16 [b03:A4E4]
	ld de,00020h		;8910   ; fichas de 32 bytes
	add ix,de		;8913   ; la siguiente
	djnz L_88D8		;8915
	pop ix		;8917
	scf			;8919   ; Cy = 1
	ret			;891a

; ----------------------------------------------------------------------
; ===== Los que vuelan =====
; ----------------------------------------------------------------------
volador_arriba:		; Enemigo que sube y baja en vertical (tipos 0x0E, 0x0F): estado 0 nace (espera al azar 0x30-0x4F), 1 espera, 2 vuela [b03:A4EF]
	ld a,(iy+005h)		;891b   ; +0x05 estado
	and a			;891e
	jr nz,volador_espera		;891f
	call entra_en_vista		;8921   ; entra_en_vista: El enemigo esta en las 25 filas que se ven
	ret c			;8924
	ld a,r		;8925   ; al azar (el registro R)
	and 01fh		;8927
	add a,030h		;8929
	ld (iy+008h),a		;892b   ; +0x08 persigue
	ld (iy+007h),000h		;892e   ; +0x07 direccion (0 der, 0xFF izq)
	ld (iy+006h),000h		;8932   ; +0x06 cuadros
	ld (iy+009h),0fbh		;8936   ; +0x09 cuadros (recarga)
	call dibujo_de_tipo		;893a   ; dibujo_de_tipo: El dibujo base del tipo
	jp sprite_en_sitio		;893d   ; sprite_en_sitio: El sprite
volador_espera:		; Espera y vuelve a nacer [b03:A514]
	cp 001h		;8940   ; estado 1: espera a que vuelva a la vista (como b03:A514)
	jr nz,volador_vuela		;8942
	call sigue_en_vista		;8944   ; sigue fuera
	ret nc			;8947
	ld (iy+005h),000h		;8948   ; a nacer
	ret			;894c
volador_vuela:		; Sube (+7 = 0) con la curva de 0x8E76 hasta la Y 0x18 o una pared; luego baja [b03:A521]
	inc (iy+006h)		;894d   ; +0x06 cuadros
	ld a,(iy+007h)		;8950   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;8953
	jr nz,volador_baja		;8954
	ld a,(iy+00ah)		;8956   ; +0x0A Y
	cp 018h		;8959
	jp c,volador_vuelve		;895b   ; volador_vuelve: Da la vuelta
	call curva_paso		;895e   ; curva_paso: HL = el punto de la curva +9
	ld b,(hl)			;8961
	ld a,(iy+00ah)		;8962   ; +0x0A Y
	sub b			;8965
	ld (iy+00ah),a		;8966   ; +0x0A Y
	ld a,(iy+00dh)		;8969   ; +0x0D lineas en la fila
	sub b			;896c
	jr c,volador_fila		;896d
	ld (iy+00dh),a		;896f   ; +0x0D lineas en la fila
	jr volador_choca		;8972
volador_fila:		; Cambio de fila en el mapa [b03:A548]
	and 007h		;8974
	ld (iy+00dh),a		;8976   ; +0x0D lineas en la fila
	inc (iy+00ch)		;8979   ; +0x0C fila en el mapa
volador_choca:		; Choca arriba (casilla 1, 8)? [b03:A550]
	ld bc,00108h		;897c
	call casilla_enemigo		;897f   ; casilla_enemigo: La casilla del mapa en
	jr nc,volador_vuelve		;8982
	jr volador_mueve		;8984
volador_baja:		; Baja con la misma curva hasta la Y 0xD8 o una pared [b03:A55A]
	ld a,(iy+00ah)		;8986   ; +0x0A Y
	cp 0d8h		;8989
	jp nc,volador_vuelve		;898b   ; volador_vuelve: Da la vuelta
	call curva_paso		;898e   ; curva_paso: HL = el punto de la curva +9
	ld a,(hl)			;8991
	add a,(iy+00ah)		;8992   ; +0x0A Y
	ld (iy+00ah),a		;8995   ; +0x0A Y
	ld a,(hl)			;8998
	add a,(iy+00dh)		;8999   ; +0x0D lineas en la fila
	ld (iy+00dh),a		;899c   ; +0x0D lineas en la fila
	sub 008h		;899f
	jr c,L_89A9		;89a1
	ld (iy+00dh),a		;89a3   ; +0x0D lineas en la fila
	dec (iy+00ch)		;89a6   ; +0x0C fila en el mapa
L_89A9:
	ld bc,00f08h		;89a9
	call casilla_enemigo		;89ac   ; casilla_enemigo: La casilla del mapa en
	jr nc,volador_vuelve		;89af
volador_mueve:		; Lo mueve y mira si toca al jugador (0x8F16); si no, sigue (0x8DAA) [b03:A585]
	call sigue_en_vista		;89b1   ; sigue_en_vista: Sigue en la vista
	jp nc,rodador_dibujo		;89b4   ; rodador_dibujo: Dibujo
	ld (iy+005h),000h		;89b7   ; +0x05 estado
	ret			;89bb
volador_vuelve:		; Da la vuelta (arriba <-> abajo; +9 = la curva de cada sentido) [b03:A590]
	ld a,(iy+007h)		;89bc   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;89bf
	jr nz,volador_sube_otra		;89c0
	ld (iy+007h),0ffh		;89c2   ; +0x07 direccion (0 der, 0xFF izq)
	ld (iy+009h),0ffh		;89c6   ; +0x09 cuadros (recarga)
	jr volador_mueve		;89ca
volador_sube_otra:		; A subir otra vez [b03:A5A0]
	ld (iy+007h),000h		;89cc   ; +0x07 direccion (0 der, 0xFF izq)
	ld (iy+009h),0fbh		;89d0   ; +0x09 cuadros (recarga)
	jr volador_mueve		;89d4
volador_lado:		; Enemigo que vuela de lado (tipo 0x14): nace con espera al azar, +9 = 0xFA [b03:A5AA]
	ld a,(iy+005h)		;89d6   ; +0x05 estado
	and a			;89d9
	jr nz,volador_lado_espera		;89da
	call entra_en_vista		;89dc   ; entra_en_vista: El enemigo esta en las 25 filas que se ven
	ret c			;89df
	ld a,r		;89e0   ; al azar (el registro R)
	and 01fh		;89e2
	ld (iy+008h),a		;89e4   ; +0x08 persigue
	ld (iy+007h),000h		;89e7   ; +0x07 direccion (0 der, 0xFF izq)
	ld (iy+006h),000h		;89eb   ; +0x06 cuadros
	ld (iy+009h),0fah		;89ef   ; +0x09 cuadros (recarga)
	call dibujo_de_tipo		;89f3   ; dibujo_de_tipo: El dibujo base del tipo
	jp sprite_en_sitio		;89f6   ; sprite_en_sitio: El sprite
volador_lado_espera:		; Espera y vuelve a nacer [b03:A5CD]
	cp 001h		;89f9   ; estado 1: espera (como b03:A5CD)
	jr nz,volador_lado_vuela		;89fb
	call sigue_en_vista		;89fd   ; sigue fuera
	ret nc			;8a00
	ld (iy+005h),000h		;8a01   ; a nacer
	ret			;8a05
volador_lado_vuela:		; Vuela en ocho direcciones (+7 = 0-7) con la curva de 0x8E76; contra una pared cambia [b03:A5DA]
	inc (iy+006h)		;8a06   ; +0x06 cuadros
	call curva_paso		;8a09   ; curva_paso: HL = el punto de la curva +9
	ld a,(iy+007h)		;8a0c   ; 0 arriba; 1-3 hacia la derecha; 4 abajo; 5-7 hacia la izquierda
	and a			;8a0f
	jr z,vuela_arriba		;8a10
	cp 004h		;8a12
	jr c,vuela_derecha		;8a14
	jp z,vuela_abajo		;8a16   ; vuela_abajo: Abajo
	jr vuela_izquierda		;8a19
vuela_derecha:		; A la derecha si la casilla de delante (y la de debajo, a media casilla) no es pared [b03:A5EF]
	push hl			;8a1b
	ld bc,0020fh		;8a1c
	call casilla_enemigo		;8a1f   ; casilla_enemigo: La casilla del mapa en
	jr nc,L_8A37		;8a22
	ld de,00020h		;8a24
	ld a,(iy+00dh)		;8a27   ; +0x0D lineas en la fila
	add a,002h		;8a2a
	and 007h		;8a2c
	cp 004h		;8a2e
	jr c,L_8A33		;8a30
	add hl,de			;8a32
L_8A33:
	add hl,de			;8a33
	ld a,(hl)			;8a34
	cp 050h		;8a35   ; pared? (las casillas de 0x50 en adelante)
L_8A37:
	pop hl			;8a37
	jp nc,vuela_gira		;8a38   ; vuela_gira: ...o al chocar
	ld b,(hl)			;8a3b
	ld a,(iy+00bh)		;8a3c   ; +0x0B X
	add a,b			;8a3f
	ld (iy+00bh),a		;8a40   ; +0x0B X
	ld a,(iy+007h)		;8a43   ; +0x07 direccion (0 der, 0xFF izq)
	cp 001h		;8a46
	jr z,vuela_arriba		;8a48
	cp 003h		;8a4a
	jr z,vuela_abajo		;8a4c
	jp vuela_cuenta		;8a4e   ; vuela_cuenta: Al acabarse los cuadros de esta direccion
vuela_izquierda:		; A la izquierda [b03:A625]
	push hl			;8a51
	ld bc,00201h		;8a52
	call casilla_enemigo		;8a55   ; casilla_enemigo: La casilla del mapa en
	jr nc,L_8A6D		;8a58
	ld de,00020h		;8a5a
	ld a,(iy+00dh)		;8a5d   ; +0x0D lineas en la fila
	add a,002h		;8a60
	and 007h		;8a62
	cp 004h		;8a64
	jr c,L_8A69		;8a66
	add hl,de			;8a68
L_8A69:
	add hl,de			;8a69
	ld a,(hl)			;8a6a
	cp 050h		;8a6b   ; pared? (las casillas de 0x50 en adelante)
L_8A6D:
	pop hl			;8a6d
	jp nc,vuela_gira		;8a6e   ; vuela_gira: ...o al chocar
	ld b,(hl)			;8a71
	ld a,(iy+00bh)		;8a72   ; +0x0B X
	sub b			;8a75
	ld (iy+00bh),a		;8a76   ; +0x0B X
	ld a,(iy+007h)		;8a79   ; +0x07 direccion (0 der, 0xFF izq)
	cp 005h		;8a7c
	jr z,vuela_abajo		;8a7e
	cp 007h		;8a80
	jr z,vuela_arriba		;8a82
	jr vuela_cuenta		;8a84
vuela_arriba:		; Arriba [b03:A65A]
	push hl			;8a86
	ld bc,00102h		;8a87
	call casilla_enemigo		;8a8a   ; casilla_enemigo: La casilla del mapa en
	jr nc,L_8A9F		;8a8d
	ld a,(iy+00bh)		;8a8f   ; +0x0B X
	add a,002h		;8a92
	and 007h		;8a94
	cp 004h		;8a96
	jr c,L_8A9B		;8a98
	inc hl			;8a9a
L_8A9B:
	inc hl			;8a9b
	ld a,(hl)			;8a9c
	cp 050h		;8a9d   ; pared? (las casillas de 0x50 en adelante)
L_8A9F:
	pop hl			;8a9f
	jr nc,vuela_gira		;8aa0
	ld b,(hl)			;8aa2
	ld a,(iy+00ah)		;8aa3   ; +0x0A Y
	sub b			;8aa6
	ld (iy+00ah),a		;8aa7   ; +0x0A Y
	ld a,(iy+00dh)		;8aaa   ; +0x0D lineas en la fila
	sub b			;8aad
	ld (iy+00dh),a		;8aae   ; +0x0D lineas en la fila
	jr nc,L_8ABB		;8ab1
	and 007h		;8ab3
	ld (iy+00dh),a		;8ab5   ; +0x0D lineas en la fila
	inc (iy+00ch)		;8ab8   ; +0x0C fila en el mapa
L_8ABB:
	jr vuela_cuenta		;8abb
vuela_abajo:		; Abajo [b03:A691]
	push hl			;8abd
	ld bc,00f02h		;8abe
	call casilla_enemigo		;8ac1   ; casilla_enemigo: La casilla del mapa en
	jr nc,L_8AD6		;8ac4
	ld a,(iy+00bh)		;8ac6   ; +0x0B X
	add a,002h		;8ac9
	and 007h		;8acb
	cp 004h		;8acd
	jr c,L_8AD2		;8acf
	inc hl			;8ad1
L_8AD2:
	inc hl			;8ad2
	ld a,(hl)			;8ad3
	cp 050h		;8ad4   ; pared? (las casillas de 0x50 en adelante)
L_8AD6:
	pop hl			;8ad6
	jr nc,vuela_gira		;8ad7
	ld b,(hl)			;8ad9
	ld a,(iy+00ah)		;8ada   ; +0x0A Y
	add a,b			;8add
	ld (iy+00ah),a		;8ade   ; +0x0A Y
	ld a,(iy+00dh)		;8ae1   ; +0x0D lineas en la fila
	add a,b			;8ae4
	ld (iy+00dh),a		;8ae5   ; +0x0D lineas en la fila
	cp 008h		;8ae8
	jr c,vuela_cuenta		;8aea
	and 007h		;8aec
	ld (iy+00dh),a		;8aee   ; +0x0D lineas en la fila
	dec (iy+00ch)		;8af1   ; +0x0C fila en el mapa
vuela_cuenta:		; Al acabarse los cuadros de esta direccion (+8)... [b03:A6C8]
	dec (iy+008h)		;8af4   ; +0x08 persigue
	jr nz,vuela_toca		;8af7
vuela_gira:		; ...o al chocar: nuevos cuadros al azar y gira un octavo a un lado u otro [b03:A6CD]
	ld a,r		;8af9   ; al azar (el registro R)
	and 01fh		;8afb
	ld (iy+008h),a		;8afd   ; +0x08 persigue
	and 004h		;8b00
	jr nz,gira_al_reves		;8b02
	ld a,(iy+007h)		;8b04   ; +0x07 direccion (0 der, 0xFF izq)
	inc a			;8b07
	and 007h		;8b08
	ld (iy+007h),a		;8b0a   ; +0x07 direccion (0 der, 0xFF izq)
	jr vuela_toca		;8b0d
gira_al_reves:		; Un octavo al otro lado [b03:A6E3]
	ld a,(iy+007h)		;8b0f   ; +0x07 direccion (0 der, 0xFF izq)
	dec a			;8b12
	and 007h		;8b13
	ld (iy+007h),a		;8b15   ; +0x07 direccion (0 der, 0xFF izq)
vuela_toca:		; Mueve y mira si toca al jugador [b03:A6EC]
	call sigue_en_vista		;8b18   ; sigue_en_vista: Sigue en la vista
	jp nc,vuela_dibujo		;8b1b   ; vuela_dibujo: Dibujo base + el paso de b03
	ld (iy+005h),000h		;8b1e   ; +0x05 estado
	ret			;8b22
vuela_dibujo:		; Dibujo base + el paso de 0x8B43 (0xBD93) [b03:A6F7]
	ld a,(0bd93h)		;8b23
	and 070h		;8b26
	rrca			;8b28   ; nibble alto
	rrca			;8b29
	rrca			;8b2a
	rrca			;8b2b   ; abajo
	ld hl,08b43h		;8b2c
	add a,l			;8b2f   ; HL + A
	jr nc,L_8B33		;8b30
	inc h			;8b32   ; acarreo
L_8B33:
	ld l,a			;8b33
	ld a,(hl)			;8b34
	add a,(iy+00eh)		;8b35   ; +0x0E dibujo base
	ld (iy+002h),a		;8b38   ; +0x02 dibujo
	add a,004h		;8b3b
	ld (iy+012h),a		;8b3d   ; +0x12 dibujo del segundo
	jp sprite_en_sitio		;8b40   ; sprite_en_sitio: El sprite

; ----------------------------------------------------------------------
; DATOS aleteo: Los 8 pasos del aleteo: lo que se suma al dibujo base
;   [b03:A717]
;   0x8b43..0x8b4b  (8 bytes)
DATA_aleteo:
	defb 000h,008h,010h,018h,018h,010h,008h,000h	; 8b43  ........

; ======================================================================
; CODIGO 0x8b4b..0x8b91  (70 bytes)
; ======================================================================


dibujo_de_tipo:		; El dibujo base del tipo (0x8B91); los tipos 0x12, 0x0B y 0x09 con color (+3) tienen otro (0xC0, 0xE0, 0x80) [b03:A71F]
	ld a,(iy+004h)		;8b4b   ; +0x04 tipo
	ld b,a			;8b4e
	ld hl,08b91h		;8b4f
	add a,l			;8b52   ; HL + A
	jr nc,L_8B56		;8b53
	inc h			;8b55   ; acarreo
L_8B56:
	ld l,a			;8b56
	ld a,(hl)			;8b57
	ld (iy+00eh),a		;8b58   ; +0x0E dibujo base
	ld a,b			;8b5b
	cp 012h		;8b5c
	jr z,dibujo_12		;8b5e
	cp 00bh		;8b60
	jr z,dibujo_0b		;8b62
	cp 009h		;8b64
	jr z,dibujo_09		;8b66
dibujo_hecho:		; Listo [b03:A73C]
	ret			;8b68
dibujo_12:		; Tipo 0x12 de color: 0xC0 [b03:A73D]
	ld a,(iy+003h)		;8b69   ; +0x03 color
	and a			;8b6c
	jr z,dibujo_hecho		;8b6d
	ld (iy+00eh),0c0h		;8b6f   ; +0x0E dibujo base
	jr dibujo_hecho		;8b73
dibujo_0b:		; Tipo 0x0B de color distinto de 1: 0xE0 [b03:A749]
	ld a,(iy+003h)		;8b75   ; +0x03 color
	and a			;8b78
	jr z,dibujo_hecho		;8b79
	cp 001h		;8b7b
	jr z,dibujo_hecho		;8b7d
	ld (iy+00eh),0e0h		;8b7f   ; +0x0E dibujo base
	jr dibujo_hecho		;8b83
dibujo_09:		; Tipo 0x09 de color: 0x80 [b03:A759]
	ld a,(iy+003h)		;8b85   ; +0x03 color
	and a			;8b88
	jr z,dibujo_hecho		;8b89
	ld (iy+00eh),080h		;8b8b   ; +0x0E dibujo base
	jr dibujo_hecho		;8b8f

; ----------------------------------------------------------------------
; DATOS dibujos_tipo: El dibujo base de cada tipo de enemigo (23) [b03:A765]
;   0x8b91..0x8ba8  (23 bytes)
DATA_dibujos_tipo:
	defb 000h,080h,080h,0a0h,0c0h,080h,0e0h,0c0h,080h,0e0h,0a0h,0a0h,080h,0e0h,0e0h,0e0h	; 8b91  ................
	defb 0c0h,080h,0e0h,0a0h,080h,080h,078h	; 8ba1

; ======================================================================
; CODIGO 0x8ba8..0x8e96  (750 bytes)
; ======================================================================


rodador:		; Enemigos que van y vienen por un tramo (tipos 0x00-0x0D salvo los voladores): nacen con direccion y esperas al azar [b03:A77C]
	ld a,(iy+005h)		;8ba8   ; +0x05 estado
	and a			;8bab
	jp nz,rodador_espera		;8bac   ; rodador_espera: Estado 1
	call entra_en_vista		;8baf   ; entra_en_vista: El enemigo esta en las 25 filas que se ven
	ret c			;8bb2
	ld a,(iy+004h)		;8bb3   ; +0x04 tipo
	cp 006h		;8bb6
	jr z,L_8BD3		;8bb8
	ld a,r		;8bba   ; al azar (el registro R)
	and 01fh		;8bbc
	add a,030h		;8bbe
	ld (iy+008h),a		;8bc0   ; +0x08 persigue
	and 001h		;8bc3
	neg		;8bc5
	ld (iy+007h),a		;8bc7   ; +0x07 direccion (0 der, 0xFF izq)
	ld a,r		;8bca   ; al azar (el registro R)
	and 01fh		;8bcc
	add a,010h		;8bce
	ld (iy+01dh),a		;8bd0   ; +0x1D espera al azar
L_8BD3:
	ld (iy+006h),000h		;8bd3   ; la curva: +9 = 0xFB (0xFD los tipos 3 y 0x0B, 0 el 6)
	ld a,(iy+004h)		;8bd7   ; +0x04 tipo
	cp 006h		;8bda
	jr z,rodador_6		;8bdc
	cp 003h		;8bde
	jr z,rodador_lento		;8be0
	cp 00bh		;8be2
	jr z,rodador_lento		;8be4
	ld a,0fbh		;8be6
	jr rodador_nace		;8be8
rodador_lento:		; Curva 0xFD [b03:A7BE]
	ld a,0fdh		;8bea
	jr rodador_nace		;8bec
rodador_6:		; El 6: sin curva [b03:A7C2]
	ld a,000h		;8bee
rodador_nace:		; Curva, dibujo y sprite [b03:A7C4]
	ld (iy+009h),a		;8bf0   ; +0x09 cuadros (recarga)
	call dibujo_de_tipo		;8bf3   ; dibujo_de_tipo: El dibujo base del tipo
	jp sprite_en_sitio		;8bf6   ; sprite_en_sitio: El sprite
rodador_espera:		; Estado 1: espera y vuelve a nacer [b03:A7CD]
	cp 001h		;8bf9   ; estado 1: espera (como b03:A7CD)
	jr nz,rodador_anda		;8bfb
	call sigue_en_vista		;8bfd   ; sigue fuera
	ret nc			;8c00
	ld (iy+005h),000h		;8c01   ; a nacer
	ret			;8c05
rodador_anda:		; Estado 2: a la izquierda (+7 = 0) o a la derecha (0xFF); estado 3: cae (0x8D49) [b03:A7DA]
	cp 002h		;8c06
	jp nz,rodador_cae		;8c08   ; rodador_cae: Estado 3
	inc (iy+006h)		;8c0b   ; +0x06 cuadros
	ld a,(iy+007h)		;8c0e   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;8c11
	jp nz,rodador_der		;8c12   ; rodador_der: A la derecha, igual
	ld a,(iy+00bh)		;8c15   ; al borde de la pantalla o contra una pared, da la vuelta
	cp 010h		;8c18
	jp c,rodador_vuelta		;8c1a   ; rodador_vuelta: Da la vuelta
	ld bc,00201h		;8c1d
	call casilla_enemigo		;8c20   ; casilla_enemigo: La casilla del mapa en
	cp 050h		;8c23   ; pared? (las casillas de 0x50 en adelante)
	jp nc,rodador_vuelta		;8c25   ; rodador_vuelta: Da la vuelta
	ld a,(iy+004h)		;8c28   ; los 3 y 0x0B no miran el suelo; los demas, si no hay suelo debajo, caen (estado 3)
	cp 003h		;8c2b
	jr z,rodador_izq		;8c2d
	cp 00bh		;8c2f
	jr z,rodador_izq		;8c31
	ld de,00040h		;8c33
	add hl,de			;8c36
	push hl			;8c37
	ld a,(iy+004h)		;8c38   ; +0x04 tipo
	cp 006h		;8c3b
	jr nz,L_8C44		;8c3d
	ld bc,0100eh		;8c3f
	jr L_8C47		;8c42
L_8C44:
	ld bc,01007h		;8c44
L_8C47:
	call casilla_enemigo		;8c47   ; casilla_enemigo: La casilla del mapa en
	pop de			;8c4a
	cp 050h		;8c4b   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_8C5B		;8c4d
	ld a,(de)			;8c4f
	cp 050h		;8c50   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_8C5B		;8c52
	ld (iy+005h),003h		;8c54   ; +0x05 estado
	jp rodador_toca		;8c58   ; rodador_toca: Mueve y mira si toca al jugador
L_8C5B:
	ld a,(iy+004h)		;8c5b   ; los 1, 7, 9, 0x0A, 0x0C y 0x0D no se tiran: al borde del suelo dan la vuelta
	cp 001h		;8c5e   ; estos no se tiran por el borde
	jr z,L_8C78		;8c60
	cp 00dh		;8c62
	jr z,L_8C78		;8c64
	cp 00ch		;8c66
	jr z,L_8C78		;8c68
	cp 00ah		;8c6a
	jr z,L_8C78		;8c6c
	cp 009h		;8c6e
	jr z,L_8C78		;8c70
	cp 007h		;8c72
	jr z,L_8C78		;8c74
	jr rodador_izq		;8c76
L_8C78:
	ld a,(de)			;8c78
	cp 050h		;8c79   ; pared? (las casillas de 0x50 en adelante)
	jp c,rodador_vuelta		;8c7b   ; rodador_vuelta: Da la vuelta
rodador_izq:		; X - la curva (0x8E76) [b03:A852]
	call curva_paso		;8c7e   ; curva_paso: HL = el punto de la curva +9
	ld b,(hl)			;8c81
	ld a,(iy+00bh)		;8c82   ; +0x0B X
	sub b			;8c85
	ld (iy+00bh),a		;8c86   ; +0x0B X
	jp rodador_cuenta		;8c89   ; rodador_cuenta: Salvo el 6, al acabarse los cuadros
rodador_der:		; A la derecha, igual [b03:A860]
	ld a,(iy+00bh)		;8c8c   ; +0x0B X
	cp 0e0h		;8c8f
	jp nc,rodador_vuelta		;8c91   ; rodador_vuelta: Da la vuelta
	ld bc,0020eh		;8c94
	call casilla_enemigo		;8c97   ; casilla_enemigo: La casilla del mapa en
	cp 050h		;8c9a   ; pared? (las casillas de 0x50 en adelante)
	jp nc,rodador_vuelta		;8c9c   ; rodador_vuelta: Da la vuelta
	ld a,(iy+004h)		;8c9f   ; +0x04 tipo
	cp 003h		;8ca2
	jr z,rodador_der_mueve		;8ca4
	cp 00bh		;8ca6
	jr z,rodador_der_mueve		;8ca8
	ld de,00040h		;8caa
	add hl,de			;8cad
	push hl			;8cae
	ld a,(iy+004h)		;8caf   ; +0x04 tipo
	cp 006h		;8cb2
	jr nz,L_8CBB		;8cb4
	ld bc,01002h		;8cb6
	jr L_8CBE		;8cb9
L_8CBB:
	ld bc,01009h		;8cbb
L_8CBE:
	call casilla_enemigo		;8cbe   ; casilla_enemigo: La casilla del mapa en
	pop de			;8cc1
	cp 050h		;8cc2   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_8CD2		;8cc4
	ld a,(de)			;8cc6
	cp 050h		;8cc7   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_8CD2		;8cc9
	ld (iy+005h),003h		;8ccb   ; +0x05 estado
	jp rodador_toca		;8ccf   ; rodador_toca: Mueve y mira si toca al jugador
L_8CD2:
	ld a,(iy+004h)		;8cd2   ; +0x04 tipo
	cp 001h		;8cd5   ; estos no se tiran por el borde
	jr z,L_8CEF		;8cd7
	cp 00dh		;8cd9
	jr z,L_8CEF		;8cdb
	cp 00ch		;8cdd
	jr z,L_8CEF		;8cdf
	cp 00ah		;8ce1
	jr z,L_8CEF		;8ce3
	cp 009h		;8ce5
	jr z,L_8CEF		;8ce7
	cp 007h		;8ce9
	jr z,L_8CEF		;8ceb
	jr rodador_der_mueve		;8ced
L_8CEF:
	ld a,(de)			;8cef
	cp 050h		;8cf0   ; pared? (las casillas de 0x50 en adelante)
	jr c,rodador_vuelta		;8cf2
rodador_der_mueve:		; X + la curva [b03:A8C8]
	call curva_paso		;8cf4   ; curva_paso: HL = el punto de la curva +9
	ld a,(hl)			;8cf7
	add a,(iy+00bh)		;8cf8   ; +0x0B X
	ld (iy+00bh),a		;8cfb   ; +0x0B X
rodador_cuenta:		; Salvo el 6, al acabarse los cuadros (+8) elige direccion al azar otra vez [b03:A8D2]
	ld a,(iy+004h)		;8cfe   ; +0x04 tipo
	cp 006h		;8d01
	jp z,rodador_toca		;8d03   ; rodador_toca: Mueve y mira si toca al jugador
	dec (iy+008h)		;8d06   ; +0x08 persigue
	jp nz,rodador_toca		;8d09   ; rodador_toca: Mueve y mira si toca al jugador
	ld a,r		;8d0c   ; al azar (el registro R)
	and 01fh		;8d0e
	add a,030h		;8d10
	ld (iy+008h),a		;8d12   ; +0x08 persigue
	and 001h		;8d15
	neg		;8d17
	ld (iy+007h),a		;8d19   ; +0x07 direccion (0 der, 0xFF izq)
	jp rodador_toca		;8d1c   ; rodador_toca: Mueve y mira si toca al jugador
rodador_vuelta:		; Da la vuelta; el 6, a la tercera (+0x17), queda aturdido (0x11) [b03:A8F3]
	ld a,(iy+007h)		;8d1f   ; +0x07 direccion (0 der, 0xFF izq)
	cpl			;8d22
	ld (iy+007h),a		;8d23   ; +0x07 direccion (0 der, 0xFF izq)
	ld a,(iy+004h)		;8d26   ; +0x04 tipo
	cp 006h		;8d29
	jp nz,rodador_toca		;8d2b   ; rodador_toca: Mueve y mira si toca al jugador
	ld a,(iy+017h)		;8d2e
	inc a			;8d31
	ld (iy+017h),a		;8d32
	cp 003h		;8d35
	jp c,rodador_toca		;8d37   ; rodador_toca: Mueve y mira si toca al jugador
	ld a,(iy+004h)		;8d3a   ; +0x04 tipo
	ld (iy+01eh),a		;8d3d   ; +0x1E tipo de antes
	ld (iy+004h),011h		;8d40   ; +0x04 tipo
	ld (iy+005h),000h		;8d44   ; +0x05 estado
	ret			;8d48
rodador_cae:		; Estado 3: cae; al tocar suelo con la casilla entera, el 6 y los 0x0A y 0x0C siguen andando, los demas se quedan aturdidos (0x11) y el tiro que los tiro se va [b03:A91D]
	inc (iy+00ah)		;8d49   ; +0x0A Y
	inc (iy+00dh)		;8d4c   ; +0x0D lineas en la fila
	ld a,(iy+00dh)		;8d4f   ; +0x0D lineas en la fila
	cp 008h		;8d52
	jr c,L_8D5D		;8d54
	ld (iy+00dh),000h		;8d56   ; +0x0D lineas en la fila
	dec (iy+00ch)		;8d5a   ; +0x0C fila en el mapa
L_8D5D:
	ld a,(0bc43h)		;8d5d   ; 0xBC43 lineas de scroll dentro de la casilla
	ld b,a			;8d60
	ld a,(iy+00ah)		;8d61   ; +0x0A Y
	sub b			;8d64
	and 007h		;8d65
	jr nz,rodador_toca		;8d67
	ld bc,01008h		;8d69
	call casilla_enemigo		;8d6c   ; casilla_enemigo: La casilla del mapa en
	cp 050h		;8d6f   ; pared? (las casillas de 0x50 en adelante)
	jr c,rodador_toca		;8d71
	ld a,(iy+004h)		;8d73   ; +0x04 tipo
	cp 006h		;8d76
	jr z,rodador_6_suelo		;8d78
	cp 00ah		;8d7a
	jr z,rodador_suelo		;8d7c
	cp 00ch		;8d7e
	jr z,rodador_suelo		;8d80
	ld (iy+004h),011h		;8d82   ; +0x04 tipo
	ld (iy+005h),000h		;8d86   ; +0x05 estado
	ld (iy+01eh),000h		;8d8a   ; +0x1E tipo de antes
	ld (ix+004h),000h		;8d8e
	ld (ix+000h),0ech		;8d92   ; +0x00 Y del sprite de arriba
	ld a,006h		;8d96
	call 057b4h		;8d98   ; pide_sonido: Efecto A
	ret			;8d9b
rodador_6_suelo:		; El 6 al suelo: cuenta de vueltas a 0 [b03:A970]
	ld (iy+017h),000h		;8d9c
rodador_suelo:		; A andar [b03:A974]
	ld (iy+005h),002h		;8da0   ; +0x05 estado
rodador_toca:		; Mueve y mira si toca al jugador (0x8F16): 0x8E5B [b03:A978]
	call sigue_en_vista		;8da4   ; sigue_en_vista: Sigue en la vista
	jp c,sale_de_pantalla		;8da7   ; sale_de_pantalla: Fuera de la vista
rodador_dibujo:		; Dibujo: base + direccion * 16 + el paso (0xBD93); el 6 aparte (0x921B) [b03:A97E]
	ld a,(iy+004h)		;8daa   ; +0x04 tipo
	cp 006h		;8dad
	jp z,dibujo_paso		;8daf   ; dibujo_paso: Dibujo base + el paso
	ld a,(iy+007h)		;8db2   ; +0x07 direccion (0 der, 0xFF izq)
	neg		;8db5
	rlca			;8db7   ; x2
	rlca			;8db8   ; x4
	rlca			;8db9   ; x8
	rlca			;8dba
	ld b,(iy+00eh)		;8dbb   ; +0x0E dibujo base
	add a,b			;8dbe
	ld b,a			;8dbf
	ld a,(0bd93h)		;8dc0
	and 010h		;8dc3
	rrca			;8dc5
	add a,b			;8dc6
	ld (iy+002h),a		;8dc7   ; +0x02 dibujo
	add a,004h		;8dca
	ld (iy+012h),a		;8dcc   ; +0x12 dibujo del segundo
sprite_en_sitio:		; El sprite (y el de abajo) en la Y, X del enemigo [b03:A9A3]
	ld a,(iy+00ah)		;8dcf   ; +0x0A Y
	ld (iy+000h),a		;8dd2   ; +0x00 Y del sprite
	ld (iy+010h),a		;8dd5   ; +0x10 Y del segundo sprite
	ld a,(iy+00bh)		;8dd8   ; +0x0B X
	ld (iy+001h),a		;8ddb   ; +0x01 X del sprite
	ld (iy+011h),a		;8dde
a_su_hueco:		; Copia Y, X, dibujo, color y tipo (los dos sprites) al hueco de sprites de 0xDCE0 de su numero (+0x0F) [b03:A9B5]
	ld a,(iy+00fh)		;8de1   ; +0x0F numero
	ld d,a			;8de4   ; el numero del hueco
	and 007h		;8de5   ; bits 0-2 x 32
	rrca			;8de7
	rrca			;8de8
	rrca			;8de9
	ld e,a			;8dea
	ld a,d			;8deb
	ld d,000h		;8dec
	and 008h		;8dee   ; bit 3: 256 mas
	jr z,L_8DF3		;8df0
	inc d			;8df2
L_8DF3:
	ld hl,0dce0h		;8df3   ; su sitio en 0xDCE0
	add hl,de			;8df6
	ex de,hl			;8df7
	push iy		;8df8
	pop hl			;8dfa   ; HL = la ficha
	ld bc,00005h		;8dfb   ; los 5 primeros bytes del sprite de arriba
	ldir		;8dfe
	ld bc,0000bh		;8e00   ; y los 5 del de abajo, 16 mas alla
	add hl,bc			;8e03
	ex de,hl			;8e04
	add hl,bc			;8e05
	ex de,hl			;8e06
	ld bc,00005h		;8e07
	ldir		;8e0a
	ld a,(iy+004h)		;8e0c   ; y segun el tipo, los golpes: 0x0F, 0x0B, 0x0A, 0x0C, 0x12, 0x13 y 0x15 rebotan los tiros (0x87A7); 9, 0x0D y 5 se aturden (0x87D2); 0x16 y 0x11 nada
	cp 00fh		;8e0f
	jr z,golpe_rebota		;8e11
	cp 00bh		;8e13
	jr z,golpe_rebota		;8e15
	cp 00ah		;8e17
	jr z,golpe_rebota		;8e19
	cp 00ch		;8e1b
	jr z,golpe_rebota		;8e1d
	cp 015h		;8e1f
	jr z,golpe_rebota		;8e21
	cp 016h		;8e23
	ret z			;8e25
	cp 011h		;8e26
	ret z			;8e28
	cp 009h		;8e29
	jr z,golpe_aturde		;8e2b
	cp 00dh		;8e2d
	jr z,golpe_aturde		;8e2f
	cp 005h		;8e31
	jr z,golpe_aturde		;8e33
	cp 010h		;8e35
	jr z,golpe_10		;8e37
	cp 012h		;8e39
	jr z,golpe_rebota		;8e3b
	cp 013h		;8e3d
	jr z,golpe_rebota		;8e3f
golpe_comun:		; Los demas: 0x9C63 y el choque con el jugador (0x9C05) [b03:AA15]
	call tiros_aturden		;8e41   ; tiros_aturden: Algun tiro
choque_jugador:		; El choque con el jugador [b03:AA18]
	jp enemigo_toca		;8e44   ; enemigo_toca: El enemigo toca a algun jugador
golpe_10:		; El 0x10 de frente (dibujo 0xD0-0xDF) se aturde; de espaldas rebota [b03:AA1B]
	ld a,(iy+002h)		;8e47   ; +0x02 dibujo
	cp 0c0h		;8e4a
	ret z			;8e4c
	cp 0d0h		;8e4d
	jr nc,golpe_comun		;8e4f
golpe_rebota:		; Rebota los tiros [b03:AA25]
	call tiros_contra_enemigo		;8e51   ; tiros_contra_enemigo: Algun tiro de 0xDC40 toca al enemigo
	jr choque_jugador		;8e54
golpe_aturde:		; Se aturde con los tiros [b03:AA2A]
	call golpe_al_enemigo		;8e56   ; golpe_al_enemigo: Algun tiro le da
	jr choque_jugador		;8e59
sale_de_pantalla:		; Fuera de la vista: el 6 se guarda entero en su hueco (0x8622); los demas sueltan el hueco y vuelven a esperar (estado 0) [b03:AA2F]
	ld a,(iy+004h)		;8e5b   ; +0x04 tipo
	cp 006h		;8e5e
	jp z,borra_ficha_y_hueco		;8e60   ; enemigo_a_jefe: Borra la ficha IY
	call borra_hueco_jefe		;8e63   ; borra_hueco_jefe: Borra el hueco del jefe del numero de IY
	ld a,0ech		;8e66
	ld (iy+000h),a		;8e68   ; +0x00 Y del sprite
	ld (iy+010h),a		;8e6b   ; +0x10 Y del segundo sprite
	xor a			;8e6e
	ld (iy+005h),a		;8e6f   ; +0x05 estado
	ld (iy+00fh),a		;8e72   ; +0x0F numero
	ret			;8e75
curva_paso:		; HL = el punto de la curva +9 (0x8EC6, 8 pasos por curva) en el paso +6 [b03:AA4A]
	ld d,000h		;8e76
	ld a,(iy+009h)		;8e78   ; +0x09 cuadros (recarga)
	and 01fh		;8e7b
	rlca			;8e7d   ; x2
	rlca			;8e7e   ; x4
	rlca			;8e7f   ; x8
	ld e,a			;8e80
	bit 7,a		;8e81
	jr z,L_8E87		;8e83
	ld d,0ffh		;8e85
L_8E87:
	ld hl,08ec6h		;8e87
	add hl,de			;8e8a
	ld a,(iy+006h)		;8e8b   ; +0x06 cuadros
	and 007h		;8e8e
	add a,l			;8e90   ; HL + A
	jr nc,L_8E94		;8e91
	inc h			;8e93   ; acarreo
L_8E94:
	ld l,a			;8e94
	ret			;8e95

; ----------------------------------------------------------------------
; DATOS curvas: Las curvas de velocidad: 8 pasos de puntos por cuadro, una
;   fila por curva (+9, con signo) [b03:AA6A]
;   0x8e96..0x8ece  (56 bytes)
DATA_curvas:
	defb 000h,000h,001h,000h,000h,000h,001h,000h,000h,001h,000h,000h,001h,000h,000h,001h	; 8e96  ................
	defb 000h,001h,000h,001h,000h,001h,000h,001h,001h,000h,001h,000h,001h,001h,000h,001h	; 8ea6  ................
	defb 001h,000h,001h,001h,001h,000h,001h,001h,001h,001h,000h,001h,001h,001h,001h,001h	; 8eb6  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h	; 8ec6  ........

; ======================================================================
; CODIGO 0x8ece..0x9078  (426 bytes)
; ======================================================================


entra_en_vista:		; El enemigo esta en las 25 filas que se ven (0xBC7B)? Si hay hueco de sprite (0x8F2D), se pone en su sitio (estado 2); si no, espera (estado 1); Cy = 1 fuera de la vista [b03:AAA2]
	ld a,(iy+00ch)		;8ece   ; +0x0C fila en el mapa
	add a,000h		;8ed1
	ld b,a			;8ed3
	ld a,(0bc7bh)		;8ed4   ; 0xBC7B scroll: fila de casillas de arriba
	cp b			;8ed7
	jr z,L_8EDC		;8ed8
	jr nc,fuera_de_vista		;8eda
L_8EDC:
	add a,019h		;8edc
	cp b			;8ede
	jr c,fuera_de_vista		;8edf
	call hueco_sprite		;8ee1   ; hueco_sprite: Busca hueco entre los 9 de 0xDCE0
	jr nc,L_8EEC		;8ee4
	ld (iy+005h),001h		;8ee6   ; +0x05 estado
	jr fuera_de_vista		;8eea
L_8EEC:
	call colores_enemigo		;8eec   ; colores_enemigo: Los colores de los dos sprites del enemigo
	ld (iy+005h),002h		;8eef   ; +0x05 estado
	ld a,(0bc7bh)		;8ef3   ; 0xBC7B scroll: fila de casillas de arriba
	ld b,a			;8ef6
	ld a,(iy+00ch)		;8ef7   ; +0x0C fila en el mapa
	sub b			;8efa
	and 01fh		;8efb
	rlca			;8efd   ; x2
	rlca			;8efe   ; x4
	rlca			;8eff   ; x8
	ld b,a			;8f00
	ld a,0d0h		;8f01
	sub b			;8f03
	ld b,a			;8f04
	ld a,(0bc43h)		;8f05   ; 0xBC43 lineas de scroll dentro de la casilla
	add a,b			;8f08
	ld b,a			;8f09
	ld a,(iy+00dh)		;8f0a   ; +0x0D lineas en la fila
	add a,b			;8f0d
	dec a			;8f0e
	ld (iy+00ah),a		;8f0f   ; +0x0A Y
	and a			;8f12   ; Cy = 0
	ret			;8f13
fuera_de_vista:		; Cy = 1 [b03:AAE8]
	scf			;8f14   ; Cy = 1
	ret			;8f15
sigue_en_vista:		; Sigue en la vista (las filas 0xBC7B a +0x1B, con 2 de margen)? Cy = 1 si no [b03:AAEA]
	ld a,(iy+00ch)		;8f16   ; +0x0C fila en el mapa
	add a,002h		;8f19
	ld b,a			;8f1b
	ld a,(0bc7bh)		;8f1c   ; 0xBC7B scroll: fila de casillas de arriba
	cp b			;8f1f
	jr z,L_8F24		;8f20
	jr nc,no_en_vista		;8f22
L_8F24:
	add a,01bh		;8f24
	cp b			;8f26
	jr c,no_en_vista		;8f27
	and a			;8f29   ; Cy = 0
	ret			;8f2a
no_en_vista:		; Cy = 1 [b03:AAFF]
	scf			;8f2b   ; Cy = 1
	ret			;8f2c
hueco_sprite:		; Busca hueco entre los 9 de 0xDCE0 (32 bytes): numero en +0x0F; Cy = 1 si no hay [b03:AB01]
	push iy		;8f2d
	ld iy,0dce0h		;8f2f
	ld b,009h		;8f33
	ld c,000h		;8f35
	ld de,00020h		;8f37
L_8F3A:
	ld a,(iy+004h)		;8f3a   ; +0x04 tipo
	and a			;8f3d
	jr z,hueco_libre		;8f3e
	add iy,de		;8f40
	inc c			;8f42
	djnz L_8F3A		;8f43
	pop iy		;8f45
	ld (iy+00fh),000h		;8f47   ; +0x0F numero
	scf			;8f4b   ; Cy = 1
	ret			;8f4c
hueco_libre:		; Este [b03:AB21]
	pop iy		;8f4d
	ld (iy+00fh),c		;8f4f   ; +0x0F numero
	and a			;8f52   ; Cy = 0
	ret			;8f53
casilla_enemigo:		; La casilla del mapa en (Y + B, X + C) del enemigo IY (por su fila +0x0C y lineas +0x0D); Cy si no es pared; los tipos 5 y 0x15 miran ademas los objetos (0x8FA3) [b03:AB28]
	ld a,(iy+004h)		;8f54   ; +0x04 tipo
	cp 005h		;8f57
	jr z,casilla_con_tiros		;8f59
	cp 015h		;8f5b
	jr z,casilla_con_tiros		;8f5d
casilla_mapa:		; 0xCB00 - fila * 32 + X / 8 [b03:AB33]
	ld a,(iy+00dh)		;8f5f   ; +0x0D lineas en la fila
	add a,b			;8f62
	ld d,000h		;8f63
L_8F65:
	sub 008h		;8f65
	jr c,L_8F6C		;8f67
	inc d			;8f69
	jr L_8F65		;8f6a
L_8F6C:
	ld a,(iy+00ch)		;8f6c   ; +0x0C fila en el mapa
	sub d			;8f6f
	ld b,a			;8f70
	ld a,(iy+00bh)		;8f71   ; +0x0B X
	add a,c			;8f74
	ld c,a			;8f75
	ld d,000h		;8f76
	ld a,b			;8f78
	rlca			;8f79
	rl d		;8f7a
	rlca			;8f7c
	rl d		;8f7d
	rlca			;8f7f
	rl d		;8f80
	rlca			;8f82
	rl d		;8f83
	rlca			;8f85
	rl d		;8f86
	and 0e0h		;8f88
	ld e,a			;8f8a
	ld hl,0cb00h		;8f8b   ; el mapa: la fila de abajo del todo
	and a			;8f8e
	sbc hl,de		;8f8f
	ld a,c			;8f91
	and 0f8h		;8f92
	rrca			;8f94
	rrca			;8f95
	rrca			;8f96
	add a,l			;8f97
	ld l,a			;8f98
	ld a,(hl)			;8f99
	cp 050h		;8f9a   ; pared? (las casillas de 0x50 en adelante)
	ret			;8f9c
casilla_con_tiros:		; Tipos 5 y 0x15: un tiro clavado en (Y + B, X + C) hace de pared (A = 0xFF); si no, la casilla [b03:AB71]
	call tiro_en		;8f9d   ; tiro_en: Algun tiro de 0xDC40
	jr c,casilla_mapa		;8fa0
	ret			;8fa2
tiro_en:		; Algun tiro de 0xDC40 (clavado: paso >= 2, salvo el tipo 0x0F) ocupa ese punto? A = 0xFF y NC; Cy si no [b03:AB77]
	push ix		;8fa3
	push de			;8fa5
	push bc			;8fa6
	ld ix,0dc40h		;8fa7   ; 0xDC40 objetos del tablero
	ld b,006h		;8fab
L_8FAD:
	ld a,(ix+004h)		;8fad
	and a			;8fb0
	jr z,tiro_siguiente		;8fb1
	cp 00fh		;8fb3
	jr z,tiro_siguiente		;8fb5
	ld a,(ix+005h)		;8fb7   ; +0x05 paso de la animacion
	cp 002h		;8fba
	jr nc,tiro_horizontal		;8fbc
tiro_siguiente:		; El siguiente [b03:AB92]
	ld de,00010h		;8fbe   ; fichas de 16 bytes
	add ix,de		;8fc1   ; la siguiente
	djnz L_8FAD		;8fc3
	pop bc			;8fc5
	pop de			;8fc6
	pop ix		;8fc7
	scf			;8fc9   ; Cy = 1
	ret			;8fca
tiro_horizontal:		; Clavado de lado: 3 puntos en Y y 8 en X [b03:AB9F]
	ld d,b			;8fcb
	pop bc			;8fcc
	push bc			;8fcd
	ld a,(ix+007h)		;8fce   ; +0x07 paso del salto
	cp 002h		;8fd1
	jr nc,tiro_vertical		;8fd3
	ld a,(iy+00ah)		;8fd5   ; +0x0A Y
	add a,b			;8fd8
	ld b,a			;8fd9
	ld a,(ix+00ah)		;8fda   ; +0x0A Y de los pies
	add a,008h		;8fdd
	sub b			;8fdf
	cp 0fdh		;8fe0
	jr nc,L_8FE8		;8fe2
	cp 003h		;8fe4
	jr nc,tiro_no_ocupa		;8fe6
L_8FE8:
	ld a,(iy+00bh)		;8fe8   ; +0x0B X
	add a,c			;8feb
	ld b,a			;8fec
	ld a,(ix+00bh)		;8fed   ; +0x0B X
	add a,008h		;8ff0
	sub b			;8ff2
	cp 0f8h		;8ff3   ; a menos de 8 puntos por un lado...
	jr nc,tiro_ocupa		;8ff5
	cp 008h		;8ff7   ; ...o por el otro
	jr nc,tiro_no_ocupa		;8ff9
tiro_ocupa:		; Si: A = 0xFF, Cy = 0 [b03:ABCF]
	pop bc			;8ffb
	pop de			;8ffc
	pop ix		;8ffd
	ld a,0ffh		;8fff
	and a			;9001   ; Cy = 0
	ret			;9002
tiro_no_ocupa:		; No [b03:ABD7]
	ld b,d			;9003
	jr tiro_siguiente		;9004
tiro_vertical:		; Clavado arriba o abajo: 3 puntos en X y 8 en Y [b03:ABDA]
	ld a,(iy+00bh)		;9006   ; +0x0B X
	add a,c			;9009
	ld c,a			;900a
	ld a,(ix+00bh)		;900b   ; +0x0B X
	add a,008h		;900e
	sub c			;9010
	cp 0fdh		;9011
	jr nc,L_9019		;9013
	cp 003h		;9015
	jr nc,tiro_no_ocupa		;9017
L_9019:
	ld a,(iy+00ah)		;9019   ; +0x0A Y
	add a,b			;901c
	ld b,a			;901d
	ld a,(ix+00ah)		;901e   ; +0x0A Y de los pies
	add a,008h		;9021
	sub b			;9023
	cp 0f8h		;9024   ; a menos de 8 puntos por un lado...
	jr nc,tiro_ocupa		;9026
	cp 008h		;9028   ; ...o por el otro
	jr nc,tiro_no_ocupa		;902a
	jr tiro_ocupa		;902c
colores_enemigo:		; Los colores de los dos sprites del enemigo (0x9078, por tipo y +3) en su hueco de la tabla de colores (0xF8E0 + 32 * hueco) [b03:AC02]
	ld a,(iy+004h)		;902e   ; +0x04 tipo
colores_tipo:		; Con el tipo en A [b03:AC05]
	ld hl,09078h		;9031
	dec a			;9034
	add a,a			;9035
	add a,a			;9036   ; x2: palabras
	add a,l			;9037   ; HL + A
	jr nc,L_903B		;9038
	inc h			;903a
L_903B:
	ld l,a			;903b
	ld a,(iy+003h)		;903c   ; +0x03 color
	and a			;903f
	jr z,L_9049		;9040
	ld a,002h		;9042
	add a,l			;9044   ; HL + A
	jr nc,L_9048		;9045
	inc h			;9047   ; acarreo
L_9048:
	ld l,a			;9048
L_9049:
	ld a,(hl)			;9049   ; color del sprite de arriba
	ld (iy+015h),a		;904a
	inc hl			;904d
	ld a,(hl)			;904e   ; y del de abajo
	ld (iy+016h),a		;904f
	ld a,(iy+00fh)		;9052   ; +0x0F numero
	ld hl,0f8e0h		;9055   ; la tabla de colores del primer hueco (0xF8E0), 32 bytes por hueco
	ld de,00020h		;9058
	and a			;905b
	jr z,L_9062		;905c
	ld b,a			;905e
L_905F:
	add hl,de			;905f
	djnz L_905F		;9060
L_9062:
	ld a,(iy+015h)		;9062
	push hl			;9065
	ld bc,00010h		;9066
	call 05cddh		;9069   ; rellena_vram: DE bytes de la VRAM HL con A
	pop hl			;906c
	ld bc,00010h		;906d
	add hl,bc			;9070
	ld a,(iy+016h)		;9071
	call 05cddh		;9074   ; rellena_vram: DE bytes de la VRAM HL con A
	ret			;9077

; ----------------------------------------------------------------------
; DATOS colores_enemigos: Por tipo: dos parejas de colores (normal y con +3)
;   [b03:AC4C]
;   0x9078..0x90d4  (92 bytes)
DATA_colores_enemigos:
	defb 007h,06eh,00ch,06bh,007h,06eh,007h,06eh,007h,06eh,007h,06eh,007h,06eh,007h,06eh	; 9078  .n.k.n.n.n.n.n.n
	defb 007h,06bh,007h,06bh,00dh,06eh,007h,06eh,004h,06bh,007h,06eh,007h,06eh,007h,06eh	; 9088  .k.k.n.n.k.n.n.n
	defb 007h,06eh,007h,06eh,00ch,06bh,007h,06eh,007h,06eh,007h,06eh,00dh,06eh,00dh,06eh	; 9098  .n.n.k.n.n.n.n.n
	defb 007h,06eh,007h,06eh,007h,06eh,007h,06eh,00dh,06eh,00dh,06eh,007h,06eh,007h,06eh	; 90a8  .n.n.n.n.n.n.n.n
	defb 00eh,00eh,00eh,00eh,00dh,06eh,00dh,06eh,007h,06eh,007h,06eh,007h,06eh,007h,06eh	; 90b8  .....n.n.n.n.n.n
	defb 00bh,06ch,00bh,06ch,00eh,00eh,00eh,00eh,00ch,00ch,00ch,00ch	; 90c8  .l.l........

; ======================================================================
; CODIGO 0x90d4..0x927b  (423 bytes)
; ======================================================================


rebotador:		; Enemigo que rebota en diagonal por las paredes (tipo 4): nace con una de las cuatro diagonales al azar [b03:ACA8]
	ld a,(iy+005h)		;90d4   ; +0x05 estado
	and a			;90d7
	jp nz,rebotador_espera		;90d8   ; rebotador_espera: Espera y vuelve a nacer
	call entra_en_vista		;90db   ; entra_en_vista: El enemigo esta en las 25 filas que se ven
	ret c			;90de
	ld a,r		;90df   ; al azar (el registro R)
	and 003h		;90e1
	inc a			;90e3
	ld (iy+007h),a		;90e4   ; +0x07 direccion (0 der, 0xFF izq)
	ld (iy+006h),000h		;90e7   ; +0x06 cuadros
	ld (iy+009h),000h		;90eb   ; +0x09 cuadros (recarga)
	ld (iy+00eh),0c0h		;90ef   ; +0x0E dibujo base
	jp sprite_en_sitio		;90f3   ; sprite_en_sitio: El sprite
rebotador_espera:		; Espera y vuelve a nacer [b03:ACCA]
	cp 001h		;90f6   ; estado 1: espera (como b03:ACCA)
	jr nz,rebotador_x		;90f8
	call sigue_en_vista		;90fa   ; sigue fuera
	ret nc			;90fd
	ld (iy+005h),000h		;90fe   ; a nacer
	ret			;9102
rebotador_x:		; Direccion 2-3: a la derecha; 0-1: a la izquierda; contra pared cambia de lado [b03:ACD7]
	inc (iy+006h)		;9103   ; +0x06 cuadros
	ld a,(iy+007h)		;9106   ; +0x07 direccion (0 der, 0xFF izq)
	cp 002h		;9109
	jr c,rebotador_izq		;910b
	ld a,(iy+00bh)		;910d   ; +0x0B X
	cp 0e0h		;9110
	jr nc,rebota_der		;9112
	call curva_paso		;9114   ; curva_paso: HL = el punto de la curva +9
	ld a,(hl)			;9117
	add a,(iy+00bh)		;9118   ; +0x0B X
	ld (iy+00bh),a		;911b   ; +0x0B X
	ld bc,0080eh		;911e
	call casilla_enemigo		;9121   ; casilla_enemigo: La casilla del mapa en
	cp 050h		;9124   ; pared? (las casillas de 0x50 en adelante)
	jr c,rebotador_y		;9126
rebota_der:		; Rebota contra la pared de la derecha [b03:ACFC]
	ld a,(iy+007h)		;9128   ; +0x07 direccion (0 der, 0xFF izq)
	cp 002h		;912b
	jr nz,rebota_der_2		;912d
	dec a			;912f
	ld (iy+007h),a		;9130   ; +0x07 direccion (0 der, 0xFF izq)
	jr rebote_pared		;9133
rebota_der_2:		; Direccion 0 [b03:AD09]
	ld (iy+007h),000h		;9135   ; +0x07 direccion (0 der, 0xFF izq)
rebote_pared:		; Las paredes 0x50 y 0x60 (las que se rompen) dan igual [b03:AD0D]
	ld a,(hl)			;9139
	and 0f0h		;913a
	cp 050h		;913c   ; pared? (las casillas de 0x50 en adelante)
	jr z,L_9146		;913e
	cp 060h		;9140
	jr z,L_9148		;9142
	jr rebotador_y		;9144
L_9146:
	jr rebotador_y		;9146
L_9148:
	jr rebotador_y		;9148
rebotador_izq:		; A la izquierda [b03:AD1E]
	ld a,(iy+00bh)		;914a   ; +0x0B X
	cp 010h		;914d
	jr c,rebota_izq		;914f
	call curva_paso		;9151   ; curva_paso: HL = el punto de la curva +9
	ld b,(hl)			;9154
	ld a,(iy+00bh)		;9155   ; +0x0B X
	sub b			;9158
	ld (iy+00bh),a		;9159   ; +0x0B X
	ld bc,00801h		;915c
	call casilla_enemigo		;915f   ; casilla_enemigo: La casilla del mapa en
	cp 050h		;9162   ; pared? (las casillas de 0x50 en adelante)
	jr c,rebotador_y		;9164
rebota_izq:		; Rebota contra la de la izquierda [b03:AD3A]
	ld a,(iy+007h)		;9166   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;9169
	jr nz,L_9172		;916a
	ld (iy+007h),003h		;916c   ; +0x07 direccion (0 der, 0xFF izq)
	jr rebote_pared		;9170
L_9172:
	ld (iy+007h),002h		;9172   ; +0x07 direccion (0 der, 0xFF izq)
	jr rebote_pared		;9176
rebotador_y:		; Direcciones 0 y 3: arriba; 1 y 2: abajo [b03:AD4C]
	ld a,(iy+007h)		;9178   ; +0x07 direccion (0 der, 0xFF izq)
	cp 001h		;917b
	jr z,rebotador_baja		;917d
	cp 002h		;917f
	jr z,rebotador_baja		;9181
	ld a,(iy+00ah)		;9183   ; +0x0A Y
	cp 018h		;9186
	jr c,rebota_techo		;9188
	call curva_paso		;918a   ; curva_paso: HL = el punto de la curva +9
	ld b,(hl)			;918d
	ld a,(iy+00ah)		;918e   ; +0x0A Y
	sub b			;9191
	ld (iy+00ah),a		;9192   ; +0x0A Y
	ld a,(iy+00dh)		;9195   ; +0x0D lineas en la fila
	sub b			;9198
	jr c,rebotador_fila		;9199
	ld (iy+00dh),a		;919b   ; +0x0D lineas en la fila
	jr rebotador_techo		;919e
rebotador_fila:		; Cambio de fila [b03:AD74]
	and 007h		;91a0
	ld (iy+00dh),a		;91a2   ; +0x0D lineas en la fila
	inc (iy+00ch)		;91a5   ; +0x0C fila en el mapa
rebotador_techo:		; Choca arriba? [b03:AD7C]
	ld bc,00108h		;91a8
	call casilla_enemigo		;91ab   ; casilla_enemigo: La casilla del mapa en
	cp 050h		;91ae   ; pared? (las casillas de 0x50 en adelante)
	jp c,rebotador_toca		;91b0   ; rebotador_toca: Mueve y mira si toca al jugador
rebota_techo:		; Rebota contra el techo [b03:AD87]
	ld a,(iy+007h)		;91b3   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;91b6
	jr nz,rebota_techo_2		;91b7
	ld (iy+007h),001h		;91b9   ; +0x07 direccion (0 der, 0xFF izq)
	jr rebote_suelo_pared		;91bd
rebota_techo_2:		; Direccion 2 [b03:AD93]
	ld (iy+007h),002h		;91bf   ; +0x07 direccion (0 der, 0xFF izq)
rebote_suelo_pared:		; Las paredes que se rompen dan igual [b03:AD97]
	ld a,(hl)			;91c3
	and 0f0h		;91c4
	cp 050h		;91c6   ; pared? (las casillas de 0x50 en adelante)
	jr z,L_91D0		;91c8
	cp 060h		;91ca
	jr z,L_91D2		;91cc
	jr rebotador_toca		;91ce
L_91D0:
	jr rebotador_toca		;91d0
L_91D2:
	jr rebotador_toca		;91d2
rebotador_baja:		; Abajo [b03:ADA8]
	ld a,(iy+00ah)		;91d4   ; +0x0A Y
	cp 0d8h		;91d7
	jr nc,rebota_suelo		;91d9
	call curva_paso		;91db   ; curva_paso: HL = el punto de la curva +9
	ld a,(hl)			;91de
	add a,(iy+00ah)		;91df   ; +0x0A Y
	ld (iy+00ah),a		;91e2   ; +0x0A Y
	ld a,(hl)			;91e5
	add a,(iy+00dh)		;91e6   ; +0x0D lineas en la fila
	ld (iy+00dh),a		;91e9   ; +0x0D lineas en la fila
	cp 008h		;91ec
	jr c,L_91F8		;91ee
	and 007h		;91f0
	ld (iy+00dh),a		;91f2   ; +0x0D lineas en la fila
	dec (iy+00ch)		;91f5   ; +0x0C fila en el mapa
L_91F8:
	ld bc,00e08h		;91f8
	call casilla_enemigo		;91fb   ; casilla_enemigo: La casilla del mapa en
	cp 050h		;91fe   ; pared? (las casillas de 0x50 en adelante)
	jr c,rebotador_toca		;9200
rebota_suelo:		; Rebota contra el suelo [b03:ADD6]
	ld a,(iy+007h)		;9202   ; +0x07 direccion (0 der, 0xFF izq)
	cp 001h		;9205
	jr nz,rebota_suelo_2		;9207
	ld (iy+007h),000h		;9209   ; +0x07 direccion (0 der, 0xFF izq)
	jr rebote_suelo_pared		;920d
rebota_suelo_2:		; Direccion 3 [b03:ADE3]
	ld (iy+007h),003h		;920f   ; +0x07 direccion (0 der, 0xFF izq)
	jr rebote_suelo_pared		;9213
rebotador_toca:		; Mueve y mira si toca al jugador [b03:ADE9]
	call sigue_en_vista		;9215   ; sigue_en_vista: Sigue en la vista
	jp c,sale_de_pantalla		;9218   ; sale_de_pantalla: Fuera de la vista
dibujo_paso:		; Dibujo base + el paso (0xBD93) y el sprite [b03:ADEF]
	ld b,(iy+00eh)		;921b   ; dibujo base + el paso (como b03:A2B2)
	ld a,(0bd93h)		;921e   ; el contador de cuadros
	and 030h		;9221
	rrca			;9223
	add a,b			;9224
	ld (iy+002h),a		;9225   ; dibujo de arriba
	add a,004h		;9228
	ld (iy+012h),a		;922a   ; +0x12 dibujo del segundo
	jp sprite_en_sitio		;922d   ; sprite_en_sitio: El sprite

; ----------------------------------------------------------------------
; ===== Los que van pegados a las paredes =====
; ----------------------------------------------------------------------
trepador:		; Enemigo que va pegado a las paredes dandoles la vuelta (tipos 5 y 0x15): el 5 por fuera (+3 = 0), el 0x15 por dentro (+3 = 1) [b03:AE04]
	ld a,(iy+005h)		;9230   ; +0x05 estado
	and a			;9233
	jp nz,trepador_espera		;9234   ; trepador_espera: Estado 1
	call entra_en_vista		;9237   ; entra_en_vista: El enemigo esta en las 25 filas que se ven
	jr nc,trepador_en_vista		;923a
	ld (iy+005h),003h		;923c   ; +0x05 estado
	jr L_9246		;9240
trepador_en_vista:		; En la vista: estado 2 (si no, 3) [b03:AE16]
	ld (iy+005h),002h		;9242   ; +0x05 estado
L_9246:
	ld a,(iy+004h)		;9246   ; +0x04 tipo
	ld (iy+01eh),a		;9249   ; +0x1E tipo de antes
	ld a,(iy+004h)		;924c   ; +0x04 tipo
	cp 005h		;924f
	jr nz,trepador_dentro		;9251
	ld (iy+003h),000h		;9253   ; +0x03 color
	jr trepador_nace		;9257
trepador_dentro:		; El 0x15: +3 = 1 [b03:AE2D]
	ld (iy+003h),001h		;9259   ; +0x03 color
trepador_nace:		; Esperas al azar, curva 0xFC, dibujo 0x80 [b03:AE31]
	ld a,r		;925d   ; al azar (el registro R)
	and 01fh		;925f
	add a,010h		;9261
	ld (iy+01dh),a		;9263   ; +0x1D espera al azar
	ld (iy+006h),000h		;9266   ; +0x06 cuadros
	ld (iy+009h),0fch		;926a   ; +0x09 cuadros (recarga)
	ld (iy+00eh),080h		;926e   ; +0x0E dibujo base
	ld a,(iy+005h)		;9272   ; +0x05 estado
	cp 003h		;9275
	ret z			;9277
	jp sprite_en_sitio		;9278   ; sprite_en_sitio: El sprite

; ----------------------------------------------------------------------
; DATOS ret_suelto_927b: Un `ret` suelto al que no llega nadie
;   0x927b..0x927c  (1 bytes)
DATA_ret_suelto_927b:
	defb 0c9h	; 927b

; ======================================================================
; CODIGO 0x927c..0x9710  (1172 bytes)
; ======================================================================


trepador_espera:		; Estado 1: espera [b03:AE50]
	cp 001h		;927c
	jp nz,trepador_mueve		;927e   ; trepador_mueve: Direccion 1
	call sigue_en_vista		;9281   ; sigue_en_vista: Sigue en la vista
	ret nc			;9284
	ld (iy+005h),003h		;9285   ; +0x05 estado
	ret			;9289
trepador_mueve:		; Direccion 1: a la derecha por encima de la pared; si se le acaba, gira hacia abajo (3) o hacia arriba (2) [b03:AE5E]
	inc (iy+006h)		;928a   ; +0x06 cuadros
	ld a,(iy+007h)		;928d   ; +0x07 direccion (0 der, 0xFF izq)
	cp 001h		;9290
	jp nz,trepador_izq		;9292   ; trepador_izq: Direccion 0
	call curva_paso		;9295   ; curva_paso: HL = el punto de la curva +9
	ld a,(hl)			;9298
	add a,(iy+00bh)		;9299   ; +0x0B X
	ld (iy+00bh),a		;929c   ; +0x0B X
	ld a,(iy+003h)		;929f   ; +0x03 color
	and a			;92a2
	jr nz,trepador_dentro_der		;92a3
	ld bc,00110h		;92a5
	call casilla_enemigo		;92a8   ; casilla_enemigo: La casilla del mapa en
	jr nc,trepador_gira_abajo		;92ab
	ld de,00020h		;92ad
	ld a,(iy+00dh)		;92b0   ; +0x0D lineas en la fila
	add a,001h		;92b3
	and 007h		;92b5
	cp 005h		;92b7
	jr c,L_92BC		;92b9
	add hl,de			;92bb
L_92BC:
	add hl,de			;92bc
	ld a,(hl)			;92bd
	cp 050h		;92be   ; pared? (las casillas de 0x50 en adelante)
	jr nc,trepador_gira_abajo		;92c0
	ld bc,00c10h		;92c2
	call tiro_en		;92c5   ; tiro_en: Algun tiro de 0xDC40
	jr c,trepador_esquina		;92c8
trepador_gira_abajo:		; Gira: direccion 3 [b03:AE9E]
	ld (iy+017h),000h		;92ca
	ld (iy+007h),003h		;92ce   ; +0x07 direccion (0 der, 0xFF izq)
	jp trepador_sigue		;92d2   ; trepador_sigue: Despues de moverse
trepador_dentro_der:		; El 0x15 a la derecha, por debajo [b03:AEA9]
	ld bc,00f10h		;92d5
	call casilla_enemigo		;92d8   ; casilla_enemigo: La casilla del mapa en
	jr nc,trepador_gira_arriba		;92db
	ld de,0ffe0h		;92dd
	ld a,(iy+00dh)		;92e0   ; +0x0D lineas en la fila
	add a,00fh		;92e3
	and 007h		;92e5
	cp 003h		;92e7
	jr nc,L_92EC		;92e9
	add hl,de			;92eb
L_92EC:
	add hl,de			;92ec
	ld a,(hl)			;92ed
	cp 050h		;92ee   ; pared? (las casillas de 0x50 en adelante)
	jr nc,trepador_gira_arriba		;92f0
	ld bc,00410h		;92f2
	call tiro_en		;92f5   ; tiro_en: Algun tiro de 0xDC40
	jr c,trepador_esquina		;92f8
trepador_gira_arriba:		; Gira: direccion 2 [b03:AECE]
	ld (iy+017h),000h		;92fa
	ld (iy+007h),002h		;92fe   ; +0x07 direccion (0 der, 0xFF izq)
	jp trepador_sigue		;9302   ; trepador_sigue: Despues de moverse
trepador_esquina:		; En una esquina (+0x17 = 2): mira la casilla de al lado y los tiros clavados para seguir la pared [b03:AED9]
	ld a,(iy+017h)		;9305
	cp 002h		;9308
	jr nz,trepador_esquina_2		;930a
	ld bc,00010h		;930c
	call casilla_enemigo		;930f   ; casilla_enemigo: La casilla del mapa en
	jp nc,trepador_sigue		;9312   ; trepador_sigue: Despues de moverse
	ld a,(iy+00bh)		;9315   ; +0x0B X
	and 007h		;9318
	ld d,a			;931a
	cp 007h		;931b
	jr nc,L_9320		;931d
	dec hl			;931f
L_9320:
	dec hl			;9320
	ld a,(hl)			;9321
	cp 050h		;9322   ; pared? (las casillas de 0x50 en adelante)
	jp nc,trepador_sigue		;9324   ; trepador_sigue: Despues de moverse
	ld bc,00001h		;9327
	call tiro_en		;932a   ; tiro_en: Algun tiro de 0xDC40
	jp nc,trepador_sigue		;932d   ; trepador_sigue: Despues de moverse
	ld a,d			;9330
	cp 007h		;9331
	jr nz,L_9336		;9333
	dec hl			;9335
L_9336:
	ld a,(hl)			;9336
	cp 050h		;9337   ; pared? (las casillas de 0x50 en adelante)
	jr nc,trepador_esquina_gira		;9339
	ld bc,00000h		;933b
	call tiro_en		;933e   ; tiro_en: Algun tiro de 0xDC40
	jp c,trepador_sigue		;9341   ; trepador_sigue: Despues de moverse
trepador_esquina_gira:		; Gira hacia arriba [b03:AF18]
	ld (iy+007h),002h		;9344   ; +0x07 direccion (0 der, 0xFF izq)
	ld (iy+017h),001h		;9348
	jp trepador_sigue		;934c   ; trepador_sigue: Despues de moverse
trepador_esquina_2:		; La otra esquina [b03:AF23]
	ld bc,01010h		;934f
	call casilla_enemigo		;9352   ; casilla_enemigo: La casilla del mapa en
	jp nc,trepador_sigue		;9355   ; trepador_sigue: Despues de moverse
	ld a,(iy+00bh)		;9358   ; +0x0B X
	and 007h		;935b
	ld d,a			;935d
	cp 007h		;935e
	jr nc,L_9363		;9360
	dec hl			;9362
L_9363:
	dec hl			;9363
	ld a,(hl)			;9364
	cp 050h		;9365   ; pared? (las casillas de 0x50 en adelante)
	jp nc,trepador_sigue		;9367   ; trepador_sigue: Despues de moverse
	ld bc,01001h		;936a
	call tiro_en		;936d   ; tiro_en: Algun tiro de 0xDC40
	jp nc,trepador_sigue		;9370   ; trepador_sigue: Despues de moverse
	ld a,d			;9373
	cp 007h		;9374
	jr nz,trepador_esquina_3		;9376
	dec hl			;9378
trepador_esquina_3:		; Sigue mirando la esquina [b03:AF4D]
	ld a,(hl)			;9379
	cp 050h		;937a   ; pared? (las casillas de 0x50 en adelante)
	jr nc,trepador_esquina_hecha		;937c
	ld bc,01000h		;937e
	call tiro_en		;9381   ; tiro_en: Algun tiro de 0xDC40
	jp c,trepador_sigue		;9384   ; trepador_sigue: Despues de moverse
trepador_esquina_hecha:		; Gira [b03:AF5B]
	ld (iy+007h),003h		;9387   ; +0x07 direccion (0 der, 0xFF izq)
	ld (iy+017h),001h		;938b
	jp trepador_sigue		;938f   ; trepador_sigue: Despues de moverse
trepador_izq:		; Direccion 0: a la izquierda (el 5 por debajo de la pared, el 0x15 por encima); al acabarse la pared gira arriba o abajo [b03:AF66]
	and a			;9392
	jp nz,trepador_arriba		;9393   ; trepador_arriba: Direccion 2
	call curva_paso		;9396   ; curva_paso: HL = el punto de la curva +9
	ld b,(hl)			;9399
	ld a,(iy+00bh)		;939a   ; +0x0B X
	sub b			;939d
	ld (iy+00bh),a		;939e   ; +0x0B X
	ld a,(iy+003h)		;93a1   ; +0x03 color
	and a			;93a4
	jr nz,trepador_izq_dentro		;93a5
	ld bc,00f00h		;93a7
	call casilla_enemigo		;93aa   ; casilla_enemigo: La casilla del mapa en
	jr nc,trepador_izq_gira		;93ad
	ld de,0ffe0h		;93af
	ld a,(iy+00dh)		;93b2   ; +0x0D lineas en la fila
	add a,00fh		;93b5
	and 007h		;93b7
	cp 003h		;93b9
	jr nc,trepador_izq_mira		;93bb
	add hl,de			;93bd
trepador_izq_mira:		; Mira la casilla y los tiros del borde [b03:AF92]
	add hl,de			;93be
	ld a,(hl)			;93bf
	cp 050h		;93c0   ; pared? (las casillas de 0x50 en adelante)
	jr nc,trepador_izq_gira		;93c2
	ld bc,00400h		;93c4
	call tiro_en		;93c7   ; tiro_en: Algun tiro de 0xDC40
	jr c,trepador_izq_esquina		;93ca
trepador_izq_gira:		; Gira hacia arriba (2) [b03:AFA0]
	ld (iy+017h),001h		;93cc
	ld (iy+007h),002h		;93d0   ; +0x07 direccion (0 der, 0xFF izq)
	jp trepador_sigue		;93d4   ; trepador_sigue: Despues de moverse
trepador_izq_dentro:		; El 0x15 [b03:AFAB]
	ld bc,00100h		;93d7
	call casilla_enemigo		;93da   ; casilla_enemigo: La casilla del mapa en
	jr nc,trepador_izq_dentro_gira		;93dd
	ld de,00020h		;93df
	ld a,(iy+00dh)		;93e2   ; +0x0D lineas en la fila
	add a,001h		;93e5
	and 007h		;93e7
	cp 005h		;93e9
	jr c,trepador_izq_dentro_mira		;93eb
	add hl,de			;93ed
trepador_izq_dentro_mira:		; Mira el borde [b03:AFC2]
	add hl,de			;93ee
	ld a,(hl)			;93ef
	cp 050h		;93f0   ; pared? (las casillas de 0x50 en adelante)
	jr nc,trepador_izq_dentro_gira		;93f2
	ld bc,00c00h		;93f4
	call tiro_en		;93f7   ; tiro_en: Algun tiro de 0xDC40
	jr c,trepador_izq_esquina		;93fa
trepador_izq_dentro_gira:		; Gira hacia abajo (3) [b03:AFD0]
	ld (iy+017h),001h		;93fc
	ld (iy+007h),003h		;9400   ; +0x07 direccion (0 der, 0xFF izq)
	jp trepador_sigue		;9404   ; trepador_sigue: Despues de moverse
trepador_izq_esquina:		; En la esquina (+0x17): sigue la pared al otro lado [b03:AFDB]
	ld a,(iy+017h)		;9407
	cp 002h		;940a
	jr nz,trepador_izq_esq_3		;940c
	ld bc,00001h		;940e
	call casilla_enemigo		;9411   ; casilla_enemigo: La casilla del mapa en
	jp nc,trepador_sigue		;9414   ; trepador_sigue: Despues de moverse
	ld a,(iy+00bh)		;9417   ; +0x0B X
	add a,001h		;941a
	and 007h		;941c
	ld d,a			;941e
	cp 002h		;941f
	jr c,trepador_izq_esq_mira		;9421
	inc hl			;9423
trepador_izq_esq_mira:		; Casilla y tiros [b03:AFF8]
	inc hl			;9424
	ld a,(hl)			;9425
	cp 050h		;9426   ; pared? (las casillas de 0x50 en adelante)
	jp nc,trepador_sigue		;9428   ; trepador_sigue: Despues de moverse
	ld bc,0000fh		;942b
	call tiro_en		;942e   ; tiro_en: Algun tiro de 0xDC40
	jp nc,trepador_sigue		;9431   ; trepador_sigue: Despues de moverse
	ld a,d			;9434
	cp 001h		;9435
	jr nz,trepador_izq_esq_2		;9437
	inc hl			;9439
trepador_izq_esq_2:		; El otro lado de la esquina [b03:B00E]
	ld a,(hl)			;943a
	cp 050h		;943b   ; pared? (las casillas de 0x50 en adelante)
	jr nc,trepador_izq_esq_gira		;943d
	ld bc,00010h		;943f
	call tiro_en		;9442   ; tiro_en: Algun tiro de 0xDC40
	jp c,trepador_sigue		;9445   ; trepador_sigue: Despues de moverse
trepador_izq_esq_gira:		; Gira hacia arriba [b03:B01C]
	ld (iy+007h),002h		;9448   ; +0x07 direccion (0 der, 0xFF izq)
	ld (iy+017h),000h		;944c
	jp trepador_sigue		;9450   ; trepador_sigue: Despues de moverse
trepador_izq_esq_3:		; La esquina del 0x15 [b03:B027]
	ld bc,01001h		;9453
	call casilla_enemigo		;9456   ; casilla_enemigo: La casilla del mapa en
	jp nc,trepador_sigue		;9459   ; trepador_sigue: Despues de moverse
	ld a,(iy+00bh)		;945c   ; +0x0B X
	add a,001h		;945f
	and 007h		;9461
	ld d,a			;9463
	cp 002h		;9464
	jr c,trepador_izq_esq_3_mira		;9466
	inc hl			;9468
trepador_izq_esq_3_mira:		; Casilla y tiros [b03:B03D]
	inc hl			;9469
	ld a,(hl)			;946a
	cp 050h		;946b   ; pared? (las casillas de 0x50 en adelante)
	jp nc,trepador_sigue		;946d   ; trepador_sigue: Despues de moverse
	ld bc,0100fh		;9470
	call tiro_en		;9473   ; tiro_en: Algun tiro de 0xDC40
	jp nc,trepador_sigue		;9476   ; trepador_sigue: Despues de moverse
	ld a,d			;9479
	cp 001h		;947a
	jr nz,trepador_izq_esq_4		;947c
	inc hl			;947e
trepador_izq_esq_4:		; El otro lado [b03:B053]
	ld a,(hl)			;947f
	cp 050h		;9480   ; pared? (las casillas de 0x50 en adelante)
	jr nc,trepador_izq_esq_gira_2		;9482
	ld bc,01010h		;9484
	call tiro_en		;9487   ; tiro_en: Algun tiro de 0xDC40
	jp c,trepador_sigue		;948a   ; trepador_sigue: Despues de moverse
trepador_izq_esq_gira_2:		; Gira hacia abajo [b03:B061]
	ld (iy+007h),003h		;948d   ; +0x07 direccion (0 der, 0xFF izq)
	ld (iy+017h),000h		;9491
	jp trepador_sigue		;9495   ; trepador_sigue: Despues de moverse
trepador_arriba:		; Direccion 2: sube por la pared; al acabarse gira a un lado [b03:B06C]
	cp 002h		;9498
	jp nz,trepador_abajo		;949a   ; trepador_abajo: Direccion 3
	call curva_paso		;949d   ; curva_paso: HL = el punto de la curva +9
	ld b,(hl)			;94a0
	ld a,(iy+00ah)		;94a1   ; +0x0A Y
	sub b			;94a4
	ld (iy+00ah),a		;94a5   ; +0x0A Y
	ld a,(iy+00dh)		;94a8   ; +0x0D lineas en la fila
	sub b			;94ab
	jr c,trepador_arriba_fila		;94ac
	ld (iy+00dh),a		;94ae   ; +0x0D lineas en la fila
	jr trepador_arriba_mira		;94b1
trepador_arriba_fila:		; Cambio de fila [b03:B087]
	and 007h		;94b3
	ld (iy+00dh),a		;94b5   ; +0x0D lineas en la fila
	inc (iy+00ch)		;94b8   ; +0x0C fila en el mapa
trepador_arriba_mira:		; El 5 o el 0x15 [b03:B08F]
	ld a,(iy+003h)		;94bb   ; +0x03 color
	and a			;94be
	jr nz,trepador_arriba_dentro		;94bf
	ld bc,00001h		;94c1
	call casilla_enemigo		;94c4   ; casilla_enemigo: La casilla del mapa en
	jr nc,trepador_arriba_gira		;94c7
	ld a,(iy+00bh)		;94c9   ; +0x0B X
	add a,001h		;94cc
	and 007h		;94ce
	cp 005h		;94d0
	jr c,trepador_arriba_borde		;94d2
	inc hl			;94d4
trepador_arriba_borde:		; Casilla y tiros del borde [b03:B0A9]
	inc hl			;94d5
	ld a,(hl)			;94d6
	cp 050h		;94d7   ; pared? (las casillas de 0x50 en adelante)
	jr nc,trepador_arriba_gira		;94d9
	ld bc,0000ch		;94db
	call tiro_en		;94de   ; tiro_en: Algun tiro de 0xDC40
	jr c,trepador_arriba_esquina		;94e1
trepador_arriba_gira:		; Gira a la derecha (1) [b03:B0B7]
	ld (iy+017h),002h		;94e3
	ld (iy+007h),001h		;94e7   ; +0x07 direccion (0 der, 0xFF izq)
	jp trepador_sigue		;94eb   ; trepador_sigue: Despues de moverse
trepador_arriba_dentro:		; El 0x15 [b03:B0C2]
	ld bc,0000fh		;94ee
	call casilla_enemigo		;94f1   ; casilla_enemigo: La casilla del mapa en
	jr nc,trepador_arriba_dentro_gira		;94f4
	ld a,(iy+00bh)		;94f6   ; +0x0B X
	add a,00fh		;94f9
	and 007h		;94fb
	cp 003h		;94fd
	jr nc,trepador_arriba_dentro_borde		;94ff
	dec hl			;9501
trepador_arriba_dentro_borde:		; Casilla y tiros [b03:B0D6]
	dec hl			;9502
	ld a,(hl)			;9503
	cp 050h		;9504   ; pared? (las casillas de 0x50 en adelante)
	jr nc,trepador_arriba_dentro_gira		;9506
	ld bc,00001h		;9508
	call tiro_en		;950b   ; tiro_en: Algun tiro de 0xDC40
	jr c,trepador_arriba_esquina		;950e
trepador_arriba_dentro_gira:		; Gira a la izquierda (0) [b03:B0E4]
	ld (iy+017h),002h		;9510
	ld (iy+007h),000h		;9514   ; +0x07 direccion (0 der, 0xFF izq)
	jp trepador_sigue		;9518   ; trepador_sigue: Despues de moverse
trepador_arriba_esquina:		; En la esquina [b03:B0EF]
	ld a,(iy+017h)		;951b
	and a			;951e
	jr nz,trepador_arriba_esq_3		;951f
	ld bc,00110h		;9521
	call casilla_enemigo		;9524   ; casilla_enemigo: La casilla del mapa en
	jp nc,trepador_sigue		;9527   ; trepador_sigue: Despues de moverse
	ld de,00020h		;952a
	ld a,(iy+00dh)		;952d   ; +0x0D lineas en la fila
	add a,001h		;9530
	and 007h		;9532
	cp 001h		;9534
	jr nc,trepador_arriba_esq_mira		;9536
	add hl,de			;9538
trepador_arriba_esq_mira:		; Casilla y tiros [b03:B10D]
	add hl,de			;9539
	ld a,(hl)			;953a
	cp 050h		;953b   ; pared? (las casillas de 0x50 en adelante)
	jp nc,trepador_sigue		;953d   ; trepador_sigue: Despues de moverse
	ld bc,00f10h		;9540
	call tiro_en		;9543   ; tiro_en: Algun tiro de 0xDC40
	jp nc,trepador_sigue		;9546   ; trepador_sigue: Despues de moverse
	ld a,(iy+00dh)		;9549   ; +0x0D lineas en la fila
	and a			;954c
	jr nz,trepador_arriba_esq_2		;954d
	add hl,de			;954f
trepador_arriba_esq_2:		; El otro lado [b03:B124]
	ld a,(hl)			;9550   ; la casilla de al lado: pared?
	cp 050h		;9551   ; pared? (las casillas de 0x50 en adelante)
	jr nc,trepador_arriba_esq_gira		;9553
	ld bc,01010h		;9555   ; y los tiros clavados (como b03:AB77)
	call tiro_en		;9558   ; tiro_en: Algun tiro de 0xDC40
	jp c,trepador_sigue		;955b   ; trepador_sigue: Despues de moverse
trepador_arriba_esq_gira:		; Gira a la derecha [b03:B132]
	ld (iy+007h),001h		;955e   ; +0x07 direccion (0 der, 0xFF izq)
	ld (iy+017h),003h		;9562
	jp trepador_sigue		;9566   ; trepador_sigue: Despues de moverse
trepador_arriba_esq_3:		; La esquina del 0x15 [b03:B13D]
	ld bc,00100h		;9569
	call casilla_enemigo		;956c   ; casilla_enemigo: La casilla del mapa en
	jp nc,trepador_sigue		;956f   ; trepador_sigue: Despues de moverse
	ld de,00020h		;9572
	ld a,(iy+00dh)		;9575   ; +0x0D lineas en la fila
	add a,001h		;9578
	and 007h		;957a
	cp 002h		;957c
	jr c,trepador_arriba_esq_3_mira		;957e
	add hl,de			;9580
trepador_arriba_esq_3_mira:		; Casilla y tiros [b03:B155]
	add hl,de			;9581
	ld a,(hl)			;9582
	cp 050h		;9583   ; pared? (las casillas de 0x50 en adelante)
	jp nc,trepador_sigue		;9585   ; trepador_sigue: Despues de moverse
	ld bc,00f00h		;9588
	call tiro_en		;958b   ; tiro_en: Algun tiro de 0xDC40
	jp nc,trepador_sigue		;958e   ; trepador_sigue: Despues de moverse
	ld a,(iy+00dh)		;9591   ; +0x0D lineas en la fila
	cp 002h		;9594
	jr nc,trepador_arriba_esq_4		;9596
	add hl,de			;9598
trepador_arriba_esq_4:		; El otro lado [b03:B16D]
	ld a,(hl)			;9599   ; la casilla: pared?
	cp 050h		;959a   ; pared? (las casillas de 0x50 en adelante)
	jr nc,trepador_arriba_esq_gira_2		;959c
	ld bc,01000h		;959e   ; y los tiros clavados
	call tiro_en		;95a1   ; tiro_en: Algun tiro de 0xDC40
	jp c,trepador_sigue		;95a4   ; trepador_sigue: Despues de moverse
trepador_arriba_esq_gira_2:		; Gira a la izquierda [b03:B17B]
	ld (iy+007h),000h		;95a7   ; +0x07 direccion (0 der, 0xFF izq)
	ld (iy+017h),003h		;95ab
	jp trepador_sigue		;95af   ; trepador_sigue: Despues de moverse
trepador_abajo:		; Direccion 3: baja por la pared; al acabarse gira a un lado [b03:B186]
	call curva_paso		;95b2   ; curva_paso: HL = el punto de la curva +9
	ld a,(hl)			;95b5
	add a,(iy+00ah)		;95b6   ; +0x0A Y
	ld (iy+00ah),a		;95b9   ; +0x0A Y
	ld a,(hl)			;95bc
	add a,(iy+00dh)		;95bd   ; +0x0D lineas en la fila
	ld (iy+00dh),a		;95c0   ; +0x0D lineas en la fila
	cp 008h		;95c3
	jr c,L_95CF		;95c5
	and 007h		;95c7
	ld (iy+00dh),a		;95c9   ; +0x0D lineas en la fila
	dec (iy+00ch)		;95cc   ; +0x0C fila en el mapa
L_95CF:
	ld a,(iy+003h)		;95cf   ; +0x03 color
	and a			;95d2
	jr nz,trepador_abajo_dentro		;95d3
	ld bc,0100fh		;95d5
	call casilla_enemigo		;95d8   ; casilla_enemigo: La casilla del mapa en
	jr nc,L_95F7		;95db
	ld a,(iy+00bh)		;95dd   ; +0x0B X
	add a,00fh		;95e0
	and 007h		;95e2
	cp 003h		;95e4
	jr nc,L_95E9		;95e6
	dec hl			;95e8
L_95E9:
	dec hl			;95e9
	ld a,(hl)			;95ea
	cp 050h		;95eb   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_95F7		;95ed
	ld bc,01004h		;95ef
	call tiro_en		;95f2   ; tiro_en: Algun tiro de 0xDC40
	jr c,trepador_abajo_esquina		;95f5
L_95F7:
	ld (iy+017h),003h		;95f7
	ld (iy+007h),000h		;95fb   ; +0x07 direccion (0 der, 0xFF izq)
	jp trepador_sigue		;95ff   ; trepador_sigue: Despues de moverse
trepador_abajo_dentro:		; El 0x15: gira a la derecha [b03:B1D6]
	ld bc,01001h		;9602
	call casilla_enemigo		;9605   ; casilla_enemigo: La casilla del mapa en
	jr nc,L_9624		;9608
	ld a,(iy+00bh)		;960a   ; +0x0B X
	add a,001h		;960d
	and 007h		;960f
	cp 005h		;9611
	jr c,L_9616		;9613
	inc hl			;9615
L_9616:
	inc hl			;9616
	ld a,(hl)			;9617
	cp 050h		;9618   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_9624		;961a
	ld bc,0100ch		;961c
	call tiro_en		;961f   ; tiro_en: Algun tiro de 0xDC40
	jr c,trepador_abajo_esquina		;9622
L_9624:
	ld (iy+017h),003h		;9624
	ld (iy+007h),001h		;9628   ; +0x07 direccion (0 der, 0xFF izq)
	jp trepador_sigue		;962c   ; trepador_sigue: Despues de moverse
trepador_abajo_esquina:		; En la esquina [b03:B203]
	ld a,(iy+017h)		;962f
	and a			;9632
	jr nz,L_9679		;9633
	ld bc,01010h		;9635
	call casilla_enemigo		;9638   ; casilla_enemigo: La casilla del mapa en
	jp nc,trepador_sigue		;963b   ; trepador_sigue: Despues de moverse
	ld bc,0ffe0h		;963e
	ld a,(iy+00dh)		;9641   ; +0x0D lineas en la fila
	ld d,a			;9644
	cp 007h		;9645
	jr nc,L_964A		;9647
	add hl,bc			;9649
L_964A:
	add hl,bc			;964a
	ld a,(hl)			;964b
	cp 050h		;964c   ; pared? (las casillas de 0x50 en adelante)
	jr nc,trepador_sigue		;964e
	ld bc,00110h		;9650
	call tiro_en		;9653   ; tiro_en: Algun tiro de 0xDC40
	jr nc,trepador_sigue		;9656
	ld a,d			;9658
	cp 007h		;9659
	jr nz,L_9661		;965b
	ld bc,0ffe0h		;965d
	add hl,bc			;9660
L_9661:
	ld a,(hl)			;9661
	cp 050h		;9662   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_966F		;9664
	ld bc,00010h		;9666
	call tiro_en		;9669   ; tiro_en: Algun tiro de 0xDC40
	jp c,trepador_sigue		;966c   ; trepador_sigue: Despues de moverse
L_966F:
	ld (iy+007h),001h		;966f   ; +0x07 direccion (0 der, 0xFF izq)
	ld (iy+017h),002h		;9673
	jr trepador_sigue		;9677
L_9679:
	ld bc,01000h		;9679
	call casilla_enemigo		;967c   ; casilla_enemigo: La casilla del mapa en
	jp nc,trepador_sigue		;967f   ; trepador_sigue: Despues de moverse
	ld bc,0ffe0h		;9682
	ld a,(iy+00dh)		;9685   ; +0x0D lineas en la fila
	ld d,a			;9688
	cp 007h		;9689
	jr nc,L_968E		;968b
	add hl,bc			;968d
L_968E:
	add hl,bc			;968e
	ld a,(hl)			;968f
	cp 050h		;9690   ; pared? (las casillas de 0x50 en adelante)
	jr nc,trepador_sigue		;9692
	ld bc,00100h		;9694
	call tiro_en		;9697   ; tiro_en: Algun tiro de 0xDC40
	jr nc,trepador_sigue		;969a
	ld a,d			;969c
	cp 007h		;969d
	jr nz,L_96A5		;969f
	ld bc,0ffe0h		;96a1
	add hl,bc			;96a4
L_96A5:
	ld a,(hl)			;96a5
	cp 050h		;96a6   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_96B2		;96a8
	ld bc,00000h		;96aa
	call tiro_en		;96ad   ; tiro_en: Algun tiro de 0xDC40
	jr c,trepador_sigue		;96b0
L_96B2:
	ld (iy+007h),000h		;96b2   ; +0x07 direccion (0 der, 0xFF izq)
	ld (iy+017h),002h		;96b6
trepador_sigue:		; Despues de moverse: si sale de la vista, deja el hueco y espera (estado 3); si no, su dibujo [b03:B28E]
	ld a,(iy+005h)		;96ba   ; +0x05 estado
	cp 003h		;96bd
	jr z,trepador_vuelve		;96bf
	ld (iy+005h),002h		;96c1   ; +0x05 estado
	call sigue_en_vista		;96c5   ; sigue_en_vista: Sigue en la vista
	jr nc,trepador_dibujo		;96c8
	ld a,(iy+004h)		;96ca   ; +0x04 tipo
	ld (iy+01eh),a		;96cd   ; +0x1E tipo de antes
	ld (iy+005h),003h		;96d0   ; +0x05 estado
	call borra_hueco_jefe		;96d4   ; borra_hueco_jefe: Borra el hueco del jefe del numero de IY
	ret			;96d7
trepador_vuelve:		; Estado 3: al volver a la vista, a nacer [b03:B2AC]
	call entra_en_vista		;96d8   ; entra_en_vista: El enemigo esta en las 25 filas que se ven
	ret c			;96db
	ld (iy+005h),000h		;96dc   ; +0x05 estado
	ret			;96e0
trepador_dibujo:		; Dibujo: base + el de su direccion (0x9710 el 5, 0x9714 el 0x15) + el paso [b03:B2B5]
	ld a,(iy+004h)		;96e1   ; +0x04 tipo
	cp 005h		;96e4
	jr nz,L_96ED		;96e6
	ld hl,09710h		;96e8
	jr L_96F0		;96eb
L_96ED:
	ld hl,09714h		;96ed
L_96F0:
	ld a,(iy+007h)		;96f0   ; +0x07 direccion (0 der, 0xFF izq)
	add a,l			;96f3   ; HL + A
	jr nc,L_96F7		;96f4
	inc h			;96f6   ; acarreo
L_96F7:
	ld l,a			;96f7
	ld a,(hl)			;96f8
	ld b,(iy+00eh)		;96f9   ; +0x0E dibujo base
	add a,b			;96fc
	ld b,a			;96fd
	ld a,(0bd93h)		;96fe
	and 010h		;9701
	rrca			;9703
	add a,b			;9704
	ld (iy+002h),a		;9705   ; +0x02 dibujo
	add a,004h		;9708
	ld (iy+012h),a		;970a   ; +0x12 dibujo del segundo
	jp sprite_en_sitio		;970d   ; sprite_en_sitio: El sprite

; ----------------------------------------------------------------------
; DATOS trepador_dibujos: Lo que se suma al dibujo por direccion: el 5 y el
;   0x15 (4 + 4) [b03:B2E4]
;   0x9710..0x9718  (8 bytes)
DATA_trepador_dibujos:
	defb 000h,020h,030h,010h,020h,000h,030h,010h	; 9710  . 0. .0.

; ======================================================================
; CODIGO 0x9718..0x997f  (615 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== Aturdidos y marcas =====
; ----------------------------------------------------------------------
aturdido:		; Tipo 0x11, el enemigo aturdido: cuatro pasos de 12 cuadros (dibujos 0x74-0x80) y luego decide que sale [b03:B2EC]
	ld a,(iy+005h)		;9718   ; +0x05 estado
	and a			;971b
	jr nz,aturdido_paso		;971c
	inc (iy+005h)		;971e   ; +0x05 estado
	ld (iy+006h),00ch		;9721   ; +0x06 cuadros
	ld (iy+009h),00ch		;9725   ; +0x09 cuadros (recarga)
	ld (iy+002h),074h		;9729   ; +0x02 dibujo
	ld (iy+012h),078h		;972d   ; +0x12 dibujo del segundo
	call colores_enemigo		;9731   ; colores_enemigo: Los colores de los dos sprites del enemigo
aturdido_paso:		; Cada 12 cuadros, el dibujo siguiente [b03:B308]
	cp 004h		;9734
	jr nc,aturdido_fin		;9736
	dec (iy+006h)		;9738   ; +0x06 cuadros
	jr nz,L_9751		;973b
	ld a,(iy+009h)		;973d   ; +0x09 cuadros (recarga)
	ld (iy+006h),a		;9740   ; +0x06 cuadros
	ld a,(iy+002h)		;9743   ; +0x02 dibujo
	add a,004h		;9746
	ld (iy+002h),a		;9748   ; +0x02 dibujo
	ld (iy+012h),a		;974b   ; +0x12 dibujo del segundo
	inc (iy+005h)		;974e   ; +0x05 estado
L_9751:
	ld a,(iy+005h)		;9751   ; +0x05 estado
	cp 004h		;9754
	jr nc,aturdido_fin		;9756
aturdido_sprite:		; Un sprite solo, en su sitio [b03:B32C]
	ld a,(iy+00ah)		;9758   ; +0x0A Y
	ld (iy+000h),a		;975b   ; +0x00 Y del sprite
	ld a,(iy+00bh)		;975e   ; +0x0B X
	ld (iy+001h),a		;9761   ; +0x01 X del sprite
	ld (iy+010h),0ech		;9764   ; +0x10 Y del segundo sprite
	jp a_su_hueco		;9768   ; a_su_hueco: Copia Y, X, dibujo, color y tipo
aturdido_fin:		; Al cuarto paso: el 0 y el 6 vuelven a su hueco (0x8622); los demas, a veces, sueltan una marca [b03:B33F]
	cp 004h		;976b
	jr nz,marca_vida		;976d
	ld a,(iy+01eh)		;976f   ; +0x1E tipo de antes
	and a			;9772
	jp z,borra_ficha_y_hueco		;9773   ; enemigo_a_jefe: Borra la ficha IY
	cp 006h		;9776
	jp z,borra_ficha_y_hueco		;9778   ; enemigo_a_jefe: Borra la ficha IY
	ld a,(0bc13h)		;977b   ; una marca (1 de 8) si es la primera vuelta, no es la fase 0x32 y hace mas de 10 segundos de la ultima (0xBD44)
	and a			;977e
	jr nz,se_deshace		;977f
	ld a,(0bc10h)		;9781   ; 0xBC10 fase (0-0x33)
	cp 032h		;9784
	jr z,se_deshace		;9786
	ld a,(0bd44h)		;9788   ; 0xBD44 segundos desde la ultima cosa o marca
	cp 00bh		;978b
	jr c,se_deshace		;978d
	ld a,r		;978f   ; al azar (el registro R)
	and 007h		;9791
	cp 007h		;9793
	jr z,marca		;9795
se_deshace:		; Si no: tipo 0x16 (desaparece y revive mas tarde, b03:B578) y suelta el hueco [b03:B36B]
	ld (iy+004h),016h		;9797   ; +0x04 tipo
	ld (iy+005h),000h		;979b   ; +0x05 estado
	call borra_hueco_jefe		;979f   ; borra_hueco_jefe: Borra el hueco del jefe del numero de IY
	ret			;97a2
marca:		; La marca: una de las cuatro (0xBD93 & 3), dibujo 0x60 + 4n, 2 x 60 cuadros de vida; la proxima cosa 10 segundos mas tarde [b03:B377]
	xor a			;97a3
	ld (0bd44h),a		;97a4   ; 0xBD44 segundos desde la ultima cosa o marca
	ld a,(0bd43h)		;97a7   ; 0xBD43 segundos para la cosa siguiente (al azar)
	add a,00ah		;97aa
	ld (0bd43h),a		;97ac   ; 0xBD43 segundos para la cosa siguiente (al azar)
	ld (iy+005h),005h		;97af   ; +0x05 estado
	ld a,(0bd93h)		;97b3
	and 003h		;97b6
	ld (iy+00eh),a		;97b8   ; +0x0E dibujo base
	rlca			;97bb
	rlca			;97bc
	add a,060h		;97bd
	ld (iy+002h),a		;97bf   ; +0x02 dibujo
	ld (iy+006h),03ch		;97c2   ; +0x06 cuadros
	ld (iy+009h),002h		;97c6   ; +0x09 cuadros (recarga)
	ld (iy+010h),0ech		;97ca   ; +0x10 Y del segundo sprite
	ld a,(iy+00eh)		;97ce   ; colores: los del tipo 3 o los del 0x17
	and 001h		;97d1
	jr z,L_97D9		;97d3
	ld a,003h		;97d5
	jr L_97DB		;97d7
L_97D9:
	ld a,017h		;97d9
L_97DB:
	call colores_tipo		;97db   ; colores_tipo: Con el tipo en A
marca_vida:		; Cada 60 cuadros, uno menos de vida; al acabarse, humo [b03:B3B2]
	dec (iy+006h)		;97de   ; +0x06 cuadros
	jr nz,marca_coger		;97e1
	ld (iy+006h),03ch		;97e3   ; +0x06 cuadros
	dec (iy+009h)		;97e7   ; +0x09 cuadros (recarga)
	jr z,se_deshace		;97ea
marca_coger:		; La coge el jugador (o el 2)? 0x980C [b03:B3C0]
	call coge_marca		;97ec   ; coge_marca: El jugador IX a menos de 8 puntos
	jr c,se_deshace		;97ef
	ld a,(0bc09h)		;97f1   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	and a			;97f4
	jr z,marca_vista		;97f5
	push ix		;97f7   ; guarda IX
	ld ix,0dc20h		;97f9   ; 0xDC20 jugador 2
	call coge_marca		;97fd   ; coge_marca: El jugador IX a menos de 8 puntos
	pop ix		;9800
	jr c,se_deshace		;9802
marca_vista:		; Si sale de la vista, se pierde [b03:B3D8]
	call sigue_en_vista		;9804   ; sigue_en_vista: Sigue en la vista
	jr c,se_deshace		;9807
	jp aturdido_sprite		;9809   ; aturdido_sprite: Un sprite solo, en su sitio
coge_marca:		; El jugador IX a menos de 8 puntos: 200 puntos y la marca a 1 (0xBC26 + n); con las cuatro, a la fase de bonificacion [b03:B3E0]
	ld a,(ix+000h)		;980c   ; +0x00 Y del sprite de arriba
	ld b,(iy+00ah)		;980f   ; +0x0A Y
	sub b			;9812
	cp 0f8h		;9813   ; a menos de 8 puntos por un lado...
	jr nc,L_981B		;9815
	cp 008h		;9817   ; ...o por el otro
	jr nc,no_cogida		;9819
L_981B:
	ld a,(ix+001h)		;981b   ; +0x01 X
	ld b,(iy+00bh)		;981e   ; +0x0B X
	sub b			;9821
	cp 0f8h		;9822   ; a menos de 8 puntos por un lado...
	jr nc,L_982A		;9824
	cp 008h		;9826   ; ...o por el otro
	jr nc,no_cogida		;9828
L_982A:
	ld a,002h		;982a
	call 05b2ch		;982c   ; suma_centenas: Suma A
	ld a,(iy+00eh)		;982f   ; +0x0E dibujo base
	ld hl,0bc26h		;9832   ; 0xBC26 marca 0 cogida
	add a,l			;9835
	ld l,a			;9836
	ld (hl),001h		;9837
	ld hl,0bc26h		;9839   ; 0xBC26 marca 0 cogida
	ld b,004h		;983c
	xor a			;983e
L_983F:
	add a,(hl)			;983f
	inc hl			;9840
	djnz L_983F		;9841
	cp 004h		;9843
	jr nz,cogida		;9845
	ld a,00bh		;9847   ; las cuatro: 0xBC19 = 0x0B, fase superada (0xBD6C = 2), la paleta se apaga, y las marcas a 0
	ld (0bc19h),a		;9849   ; 0xBC19 fase de bonificacion (contrarreloj)
	ld a,002h		;984c
	ld (0bd6ch),a		;984e   ; 0xBD6C fase superada
	ld a,001h		;9851
	ld (0bd39h),a		;9853   ; 0xBD39 fundido de la paleta (1 apaga, 2/3 enciende)
	xor a			;9856
	ld (0bc26h),a		;9857   ; 0xBC26 marca 0 cogida
	ld (0bc27h),a		;985a   ; 0xBC27 marca 1 cogida
	ld (0bc28h),a		;985d   ; 0xBC28 marca 2 cogida
	ld (0bc29h),a		;9860   ; 0xBC29 marca 3 cogida
cogida:		; Cy = 1 [b03:B437]
	scf			;9863   ; Cy = 1
	ret			;9864
no_cogida:		; Cy = 0 [b03:B439]
	and a			;9865   ; Cy = 0
	ret			;9866

; ----------------------------------------------------------------------
; ===== La cosa que aparece al azar =====
; ----------------------------------------------------------------------
cosa_1d:		; Tipo 0x1D, la marca voladora: aparece por un lado a la altura de un jugador (0x30 por encima o 0x33 por debajo) y cruza la pantalla; no sale en la cobertura [b03:B43B]
	ld a,(iy+005h)		;9867   ; +0x05 estado
	and a			;986a
	jr nz,marca_vuela		;986b
	ld (iy+00bh),0ffh		;986d   ; +0x0B X
	ld (iy+001h),0ffh		;9871   ; +0x01 X del sprite
	ld a,(0bc09h)		;9875   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	and a			;9878
	jr nz,cosa_j2		;9879
cosa_altura:		; A la altura del jugador 1 [b03:B44F]
	ld a,(ix+000h)		;987b   ; +0x00 Y del sprite de arriba
	cp 070h		;987e
	jr c,L_9886		;9880
	sub 033h		;9882
	jr L_9888		;9884
L_9886:
	add a,030h		;9886
L_9888:
	ld (iy+00ah),a		;9888   ; +0x0A Y
	ld a,(ix+001h)		;988b   ; +0x01 X
	jr cosa_lado		;988e
cosa_j2:		; En 2P, a veces la del jugador 2 [b03:B464]
	ld a,r		;9890   ; al azar (el registro R)
	and 004h		;9892
	jr nz,cosa_altura		;9894
	ld a,(ix+020h)		;9896   ; +0x20 jugador 2: Y
	cp 070h		;9899
	jr c,L_98A1		;989b
	sub 020h		;989d
	jr L_98A3		;989f
L_98A1:
	add a,020h		;98a1
L_98A3:
	ld (iy+00ah),a		;98a3   ; +0x0A Y
	ld a,(ix+021h)		;98a6
cosa_lado:		; Si el jugador esta a la izquierda, sale por la derecha (+7 = 0) y al reves [b03:B47D]
	cp 080h		;98a9
	jr nc,L_98B3		;98ab
	ld (iy+007h),000h		;98ad   ; +0x07 direccion (0 der, 0xFF izq)
	jr marca_voladora		;98b1
L_98B3:
	ld (iy+007h),0ffh		;98b3   ; +0x07 direccion (0 der, 0xFF izq)
marca_voladora:		; Una de las cuatro marcas por turno (0xBD41), colores 7 o 0x0C, 2 cuadros por paso [b03:B48B]
	inc (iy+005h)		;98b7   ; +0x05 estado
	ld (iy+006h),002h		;98ba   ; +0x06 cuadros
	ld (iy+009h),002h		;98be   ; +0x09 cuadros (recarga)
	ld a,(0bd41h)		;98c2
	inc a			;98c5
	and 003h		;98c6
	ld (0bd41h),a		;98c8
	ld (iy+00eh),a		;98cb   ; +0x0E dibujo base
	ld b,a			;98ce
	rlca			;98cf
	rlca			;98d0
	add a,060h		;98d1
	ld (iy+002h),a		;98d3   ; +0x02 dibujo
	ld a,b			;98d6
	and 001h		;98d7
	jr z,L_98DF		;98d9
	ld a,007h		;98db
	jr L_98E1		;98dd
L_98DF:
	ld a,00ch		;98df
L_98E1:
	call color_hueco		;98e1   ; color_hueco: El color A en las 16 lineas del sprite del hueco IY
	ld a,(iy+005h)		;98e4   ; +0x05 estado
marca_vuela:		; Cada paso: la ola (0x997F, 24 pasos arriba y 24 abajo) y un punto de lado; al salir por el otro lado se va [b03:B4BB]
	cp 001h		;98e7
	jp nz,marca_hecha		;98e9   ; marca_hecha: Listo
	dec (iy+006h)		;98ec   ; +0x06 cuadros
	jr nz,marca_voladora_coger		;98ef
	ld a,(iy+009h)		;98f1   ; +0x09 cuadros (recarga)
	ld (iy+006h),a		;98f4   ; +0x06 cuadros
	ld a,(iy+008h)		;98f7   ; +0x08 persigue
	ld hl,0997fh		;98fa
	add a,l			;98fd   ; HL + A
	jr nc,L_9901		;98fe
	inc h			;9900   ; acarreo
L_9901:
	ld l,a			;9901
	ld a,(iy+00ch)		;9902   ; +0x0C fila en el mapa
	and a			;9905
	ld a,(hl)			;9906
	jr nz,ola_arriba		;9907
	add a,(iy+00ah)		;9909   ; +0x0A Y
	jr L_9913		;990c
ola_arriba:		; La otra mitad de la ola [b03:B4E2]
	ld b,a			;990e
	ld a,(iy+00ah)		;990f   ; +0x0A Y
	sub b			;9912
L_9913:
	ld (iy+00ah),a		;9913   ; +0x0A Y
	ld a,(iy+007h)		;9916   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;9919
	jr nz,marca_derecha		;991a
	dec (iy+00bh)		;991c   ; +0x0B X
	ld a,(iy+00bh)		;991f   ; +0x0B X
	ld (iy+001h),a		;9922   ; +0x01 X del sprite
	cp 004h		;9925
	jp c,L_8613		;9927   ; borra_cosa: Borra la ficha de 16 bytes IY y quita su sprite
	jr ola_paso		;992a
marca_derecha:		; Hacia la derecha [b03:B500]
	inc (iy+00bh)		;992c   ; +0x0B X
	ld a,(iy+00bh)		;992f   ; +0x0B X
	ld (iy+001h),a		;9932   ; +0x01 X del sprite
	cp 0ffh		;9935
	jr z,ola_paso		;9937
	cp 0f8h		;9939
	jp nc,L_8613		;993b   ; borra_cosa: Borra la ficha de 16 bytes IY y quita su sprite
ola_paso:		; Paso de la ola; a los 24, cambia de sentido (+0x0C) [b03:B512]
	ld a,(iy+008h)		;993e   ; +0x08 persigue
	inc a			;9941
	ld (iy+008h),a		;9942   ; +0x08 persigue
	cp 018h		;9945
	jr c,marca_voladora_coger		;9947
	ld a,(iy+00ch)		;9949   ; +0x0C fila en el mapa
	cpl			;994c
	ld (iy+00ch),a		;994d   ; +0x0C fila en el mapa
	ld (iy+008h),000h		;9950   ; +0x08 persigue
marca_voladora_coger:		; Si sale por arriba o por abajo se va; si la toca un jugador, la coge (0x980C) [b03:B528]
	ld a,(iy+00ah)		;9954   ; +0x0A Y
	ld (iy+000h),a		;9957   ; +0x00 Y del sprite
	cp 0d8h		;995a
	jp nc,L_8613		;995c   ; borra_cosa: Borra la ficha de 16 bytes IY y quita su sprite
	cp 010h		;995f
	jp c,L_8613		;9961   ; borra_cosa: Borra la ficha de 16 bytes IY y quita su sprite
	call coge_marca		;9964   ; coge_marca: El jugador IX a menos de 8 puntos
	jp c,L_8613		;9967   ; borra_cosa: Borra la ficha de 16 bytes IY y quita su sprite
	ld a,(0bc09h)		;996a   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	and a			;996d
	jr z,marca_hecha		;996e
	push ix		;9970   ; guarda IX
	ld ix,0dc20h		;9972   ; 0xDC20 jugador 2
	call coge_marca		;9976   ; coge_marca: El jugador IX a menos de 8 puntos
	pop ix		;9979
	jp c,L_8613		;997b   ; borra_cosa: Borra la ficha de 16 bytes IY y quita su sprite
marca_hecha:		; Listo [b03:B552]
	ret			;997e

; ----------------------------------------------------------------------
; DATOS ola: Los 24 pasos de la ola: puntos arriba o abajo [b03:B553]
;   0x997f..0x9997  (24 bytes)
DATA_ola:
	defb 002h,001h,001h,001h,001h,001h,000h,001h,000h,001h,000h,000h,000h,000h,0ffh,000h	; 997f  ................
	defb 0ffh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0feh	; 998f  ........

; ======================================================================
; CODIGO 0x9997..0x9c04  (621 bytes)
; ======================================================================


color_hueco:		; El color A en las 16 lineas del sprite del hueco IY (tabla 0xF8xx) [b03:B56B]
	push af			;9997
	push iy		;9998
	pop hl			;999a   ; HL = la ficha
	ld h,0f8h		;999b
	ld bc,00010h		;999d
	pop af			;99a0
	jp 05cddh		;99a1   ; rellena_vram: DE bytes de la VRAM HL con A

; ----------------------------------------------------------------------
; ===== Los que reviven =====
; ----------------------------------------------------------------------
revive:		; Tipo 0x16: el enemigo deshecho. Espera 7 x 60 cuadros (el 6 no), vuelve a salir parpadeando 64 cuadros (sonido 8) y es otra vez su tipo (+0x1E) [b03:B578]
	ld a,(iy+005h)		;99a4   ; +0x05 estado
	and a			;99a7
	jr nz,revive_espera		;99a8
	ld (iy+006h),03ch		;99aa   ; +0x06 cuadros
	ld (iy+009h),000h		;99ae   ; +0x09 cuadros (recarga)
	ld (iy+008h),03ch		;99b2   ; +0x08 persigue
	inc (iy+005h)		;99b6   ; +0x05 estado
	ld a,(iy+01eh)		;99b9   ; +0x1E tipo de antes
	cp 006h		;99bc
	ret nz			;99be
	inc (iy+005h)		;99bf   ; +0x05 estado
	ret			;99c2
revive_espera:		; Estado 1: la espera [b03:B597]
	cp 001h		;99c3
	jr nz,revive_sale		;99c5
	dec (iy+006h)		;99c7   ; +0x06 cuadros
	ret nz			;99ca
	ld a,(iy+008h)		;99cb   ; +0x08 persigue
	ld (iy+006h),a		;99ce   ; +0x06 cuadros
	inc (iy+009h)		;99d1   ; +0x09 cuadros (recarga)
	ld a,(iy+009h)		;99d4   ; +0x09 cuadros (recarga)
	cp 007h		;99d7
	ret c			;99d9
	inc (iy+005h)		;99da   ; +0x05 estado
	ld a,(iy+005h)		;99dd   ; +0x05 estado
revive_sale:		; Estado 2: al entrar en la vista sale (estado 3) [b03:B5B4]
	cp 002h		;99e0
	jr nz,revive_parpadea		;99e2
	call entra_en_vista		;99e4   ; entra_en_vista: El enemigo esta en las 25 filas que se ven
	jr nc,revive_aparece		;99e7
	ld (iy+005h),002h		;99e9   ; +0x05 estado
	ret			;99ed
revive_aparece:		; Dibujo de su tipo, 64 cuadros, sonido 8 [b03:B5C2, la rutina cambia en el disco]
	ld (iy+005h),003h		;99ee   ; +0x05 estado
	ld (iy+006h),060h		;99f2
	call dibujo_de_tipo		;99f6   ; dibujo_de_tipo: El dibujo base del tipo
	ld a,008h		;99f9
	call 057b4h		;99fb   ; pide_sonido: Efecto A
	jp sprite_en_sitio		;99fe   ; sprite_en_sitio: El sprite
revive_parpadea:		; Estado 3: parpadea (0xBD90); si sale de la vista, espera otra vez [b03:B5D5]
	cp 003h		;9a01
	jr nz,revive_tipo		;9a03
	call sigue_en_vista		;9a05   ; sigue_en_vista: Sigue en la vista
	jr nc,L_9A11		;9a08
	ld (iy+005h),002h		;9a0a   ; +0x05 estado
	jp borra_hueco_jefe		;9a0e   ; borra_hueco_jefe: Borra el hueco del jefe del numero de IY
L_9A11:
	dec (iy+006h)		;9a11   ; +0x06 cuadros
	jr z,revive_hecho		;9a14
	ld a,(0bd90h)		;9a16   ; 0xBD90 contador de cuadros 0
	and 008h		;9a19
	rrca			;9a1b
	add a,(iy+00eh)		;9a1c   ; +0x0E dibujo base
	ld (iy+002h),a		;9a1f   ; +0x02 dibujo
	ld (iy+012h),a		;9a22   ; +0x12 dibujo del segundo
	jp sprite_en_sitio		;9a25   ; sprite_en_sitio: El sprite
revive_hecho:		; Se acabo el parpadeo [b03:B5FC]
	inc (iy+005h)		;9a28   ; +0x05 estado
	call borra_hueco_jefe		;9a2b   ; borra_hueco_jefe: Borra el hueco del jefe del numero de IY
	ld a,(iy+005h)		;9a2e   ; +0x05 estado
revive_tipo:		; Vuelve a ser el de antes (+0x1E), a nacer [b03:B605, la rutina cambia en el disco]
	ld a,(iy+01eh)		;9a31   ; +0x1E tipo de antes
	ld (iy+004h),a		;9a34   ; +0x04 tipo
	ld (iy+005h),000h		;9a37   ; +0x05 estado
	ld (iy+008h),000h		;9a3b
	call borra_hueco_jefe		;9a3f   ; borra_hueco_jefe: Borra el hueco del jefe del numero de IY
	ret			;9a42

; ----------------------------------------------------------------------
; ===== Choques con los jugadores =====
; ===== Los que disparan =====
; ----------------------------------------------------------------------
dispara:		; Los tipos 7, 0x0C, 0x0D, 0x13, 5 (y el 0x10 cuando persigue) disparan si tienen delante a un jugador (0x9A78) [b03:B613]
	ld a,(iy+004h)		;9a43   ; +0x04 tipo
	cp 007h		;9a46   ; los que disparan: 7, 0x0C, 0x0D, 0x10 (si persigue), 0x13 y 5
	jr z,dispara_jugadores		;9a48
	cp 00ch		;9a4a
	jr z,dispara_jugadores		;9a4c
	cp 00dh		;9a4e
	jr z,dispara_jugadores		;9a50
	cp 010h		;9a52
	jr z,dispara_10		;9a54
	cp 013h		;9a56
	jr z,dispara_jugadores		;9a58
	cp 005h		;9a5a
	jr z,dispara_jugadores		;9a5c
	ret			;9a5e
dispara_10:		; El 0x10 solo cuando persigue [b03:B62F]
	ld a,(iy+008h)		;9a5f   ; +0x08 persigue
	and a			;9a62
	ret z			;9a63
dispara_jugadores:		; Al jugador 1 y, en 2P, al 2 [b03:B634]
	call tiene_delante		;9a64   ; tiene_delante: El jugador IX a menos de 24 puntos en Y y por delante en X
	ld a,(0bc09h)		;9a67   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	and a			;9a6a
	ret z			;9a6b
	push ix		;9a6c   ; guarda IX
	ld ix,0dc20h		;9a6e   ; 0xDC20 jugador 2
	call tiene_delante		;9a72   ; tiene_delante: El jugador IX a menos de 24 puntos en Y y por delante en X
	pop ix		;9a75
	ret			;9a77
tiene_delante:		; El jugador IX a menos de 24 puntos en Y y por delante en X: cada 0x60-0x9F cuadros al azar (+0x1D), una bala (0x9AE2) [b03:B648]
	ld a,(iy+004h)		;9a78   ; +0x04 tipo
	cp 005h		;9a7b
	jr z,dispara_5		;9a7d
delante_x:		; De lado: por delante segun su direccion [b03:B64F]
	ld a,(iy+00ah)		;9a7f   ; +0x0A Y
	ld b,(ix+00ah)		;9a82   ; +0x0A Y de los pies
	sub b			;9a85
	cp 018h		;9a86
	jr c,a_disparar		;9a88
	cp 0e8h		;9a8a
	jr c,no_dispara		;9a8c
	ld a,(iy+007h)		;9a8e   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;9a91
	ld a,(iy+00bh)		;9a92   ; +0x0B X
	ld b,(ix+00bh)		;9a95   ; +0x0B X
	jr nz,L_9A9F		;9a98
	sub b			;9a9a
	jr c,no_dispara		;9a9b
	jr a_disparar		;9a9d
L_9A9F:
	sub b			;9a9f
	jr nc,no_dispara		;9aa0
a_disparar:		; Cuenta atras y dispara [b03:B672]
	dec (iy+01dh)		;9aa2   ; +0x1D espera al azar
	ret nz			;9aa5
	ld a,r		;9aa6   ; al azar (el registro R)
	and 03fh		;9aa8
	add a,060h		;9aaa
	ld (iy+01dh),a		;9aac   ; +0x1D espera al azar
	call bala		;9aaf   ; bala: Una bala
no_dispara:		; Nada [b03:B682]
	ret			;9ab2
dispara_5:		; El 5 subiendo o bajando por la pared: mira en vertical [b03:B683]
	ld a,(iy+007h)		;9ab3   ; +0x07 direccion (0 der, 0xFF izq)
	cp 002h		;9ab6
	jr c,delante_x		;9ab8
	ld a,(iy+00bh)		;9aba   ; +0x0B X
	ld b,(ix+00bh)		;9abd   ; +0x0B X
	sub b			;9ac0
	cp 018h		;9ac1
	jr c,delante_y		;9ac3
	cp 0e8h		;9ac5
	jr c,no_dispara		;9ac7
	jr delante_y		;9ac9
delante_y:		; Por delante en Y [b03:B69B]
	ld a,(iy+007h)		;9acb   ; +0x07 direccion (0 der, 0xFF izq)
	cp 002h		;9ace
	ld a,(iy+00ah)		;9ad0   ; +0x0A Y
	ld b,(ix+00ah)		;9ad3   ; +0x0A Y de los pies
	jr nz,L_9ADD		;9ad6
	sub b			;9ad8
	jr c,no_dispara		;9ad9
	jr a_disparar		;9adb
L_9ADD:
	sub b			;9add
	jr nc,no_dispara		;9ade
	jr a_disparar		;9ae0
bala:		; Una bala (tipo 0x17) en un hueco libre de 0xDCA0, desde el enemigo y en su direccion (la izquierda 0xFF pasa a 1) [b03:B6B2]
	push ix		;9ae2
	ld ix,0dca0h		;9ae4
	ld b,004h		;9ae8
	ld de,00010h		;9aea
L_9AED:
	ld a,(ix+004h)		;9aed
	and a			;9af0
	jr z,bala_nueva		;9af1
	add ix,de		;9af3
	djnz L_9AED		;9af5
	pop ix		;9af7
	scf			;9af9   ; Cy = 1
	ret			;9afa
bala_nueva:		; Hueco libre: dibujo 0x70 [b03:B6CB]
	ld (ix+004h),017h		;9afb
	ld a,(iy+00ah)		;9aff   ; +0x0A Y
	ld (ix+00ah),a		;9b02   ; +0x0A Y de los pies
	ld a,(iy+00bh)		;9b05   ; +0x0B X
	ld (ix+00bh),a		;9b08   ; +0x0B X
	ld a,(iy+00ch)		;9b0b   ; +0x0C fila en el mapa
	ld (ix+00ch),a		;9b0e   ; +0x0C postura base
	ld a,(iy+00dh)		;9b11   ; +0x0D lineas en la fila
	ld (ix+00dh),a		;9b14   ; +0x0D mira a la izquierda
	ld (ix+002h),070h		;9b17   ; +0x02 dibujo
	ld a,(iy+007h)		;9b1b   ; +0x07 direccion (0 der, 0xFF izq)
	cp 0ffh		;9b1e
	jr z,bala_derecha		;9b20
	ld (ix+007h),a		;9b22   ; +0x07 paso del salto
	jr bala_hecha		;9b25
bala_derecha:		; Direccion 1 [b03:B6F7]
	ld (ix+007h),001h		;9b27   ; +0x07 paso del salto
bala_hecha:		; Cy = 0 [b03:B6FB]
	pop ix		;9b2b
	and a			;9b2d   ; Cy = 0
	ret			;9b2e

; ----------------------------------------------------------------------
; ===== Las balas =====
; ----------------------------------------------------------------------
bala_vuela:		; Tipo 0x17: color 7; avanza un punto por cuadro de lado, o con la curva arriba y abajo; contra una pared o fuera de la vista se acaba [b03:B6FF]
	ld a,(iy+005h)		;9b2f   ; +0x05 estado
	and a			;9b32
	jr nz,L_9B45		;9b33
	inc (iy+005h)		;9b35   ; +0x05 estado
	ld (iy+006h),000h		;9b38   ; +0x06 cuadros
	ld (iy+009h),000h		;9b3c   ; +0x09 cuadros (recarga)
	ld a,007h		;9b40
	call color_hueco		;9b42   ; color_hueco: El color A en las 16 lineas del sprite del hueco IY
L_9B45:
	ld a,(iy+007h)		;9b45   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;9b48
	jr nz,bala_derecha_mueve		;9b49
	dec (iy+00bh)		;9b4b   ; +0x0B X
	jr bala_choca		;9b4e
bala_derecha_mueve:		; A la derecha [b03:B720]
	cp 001h		;9b50
	jr nz,bala_arriba		;9b52
	inc (iy+00bh)		;9b54   ; +0x0B X
	jr bala_choca		;9b57
bala_arriba:		; Arriba [b03:B729]
	cp 002h		;9b59
	jr nz,bala_abajo		;9b5b
	call curva_paso		;9b5d   ; curva_paso: HL = el punto de la curva +9
	ld b,(hl)			;9b60
	ld a,(iy+00ah)		;9b61   ; +0x0A Y
	sub b			;9b64
	ld (iy+00ah),a		;9b65   ; +0x0A Y
	ld a,(iy+00dh)		;9b68   ; +0x0D lineas en la fila
	sub b			;9b6b
	jr c,L_9B73		;9b6c
	ld (iy+00dh),a		;9b6e   ; +0x0D lineas en la fila
	jr L_9B7B		;9b71
L_9B73:
	and 007h		;9b73
	ld (iy+00dh),a		;9b75   ; +0x0D lineas en la fila
	inc (iy+00ch)		;9b78   ; +0x0C fila en el mapa
L_9B7B:
	jr bala_choca		;9b7b
bala_abajo:		; Abajo [b03:B74D]
	call curva_paso		;9b7d   ; la curva (como b03:AA4A)
	ld a,(hl)			;9b80
	add a,(iy+00ah)		;9b81   ; Y + la curva
	ld (iy+00ah),a		;9b84   ; +0x0A Y
	ld a,(hl)			;9b87
	add a,(iy+00dh)		;9b88   ; y las lineas dentro de la casilla
	ld (iy+00dh),a		;9b8b   ; +0x0D lineas en la fila
	cp 008h		;9b8e
	jr c,bala_choca		;9b90
	and 007h		;9b92
	ld (iy+00dh),a		;9b94   ; +0x0D lineas en la fila
	dec (iy+00ch)		;9b97   ; +0x0C fila en el mapa
bala_choca:		; Pared o fuera: se va; si no, sprite y mira a los jugadores [b03:B76A]
	ld a,(iy+00bh)		;9b9a   ; +0x0B X
	cp 0f8h		;9b9d
	jp nc,L_8613		;9b9f   ; borra_cosa: Borra la ficha de 16 bytes IY y quita su sprite
	ld bc,00808h		;9ba2
	call casilla_enemigo		;9ba5   ; casilla_enemigo: La casilla del mapa en
	jp nc,L_8613		;9ba8   ; borra_cosa: Borra la ficha de 16 bytes IY y quita su sprite
	call sigue_en_vista		;9bab   ; sigue_en_vista: Sigue en la vista
	jp c,L_8613		;9bae   ; borra_cosa: Borra la ficha de 16 bytes IY y quita su sprite
	ld a,(iy+00ah)		;9bb1   ; +0x0A Y
	ld (iy+000h),a		;9bb4   ; +0x00 Y del sprite
	ld a,(iy+00bh)		;9bb7   ; +0x0B X
	ld (iy+001h),a		;9bba   ; +0x01 X del sprite
	call bala_contra_jugadores		;9bbd   ; bala_contra_jugadores: Le da a algun jugador?
	ret			;9bc0
bala_contra_jugadores:		; Le da a algun jugador? (0x9BDA) [b03:B791]
	push ix		;9bc1
	ld ix,0dc00h		;9bc3   ; 0xDC00 objetos-sprite (32 x 16 bytes)
	call bala_da		;9bc7   ; bala_da: A menos de 8 puntos del jugador IX
	ld a,(0bc09h)		;9bca   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	and a			;9bcd
	jr z,L_9BD7		;9bce
	ld ix,0dc20h		;9bd0   ; 0xDC20 jugador 2
	call bala_da		;9bd4   ; bala_da: A menos de 8 puntos del jugador IX
L_9BD7:
	pop ix		;9bd7
	ret			;9bd9
bala_da:		; A menos de 8 puntos del jugador IX: muere [b03:B7AA]
	ld a,(ix+000h)		;9bda   ; +0x00 Y del sprite de arriba
	ld b,(iy+00ah)		;9bdd   ; +0x0A Y
	sub b			;9be0
	cp 0f8h		;9be1   ; a menos de 8 puntos por un lado...
	jr nc,L_9BE9		;9be3
	cp 008h		;9be5   ; ...o por el otro
	jr nc,bala_no		;9be7
L_9BE9:
	ld a,(ix+001h)		;9be9   ; +0x01 X
	ld b,(iy+00bh)		;9bec   ; +0x0B X
	sub b			;9bef
	cp 0f8h		;9bf0   ; a menos de 8 puntos por un lado...
	jr nc,bala_mata		;9bf2
	cp 008h		;9bf4   ; ...o por el otro
	jr nc,bala_no		;9bf6
bala_mata:		; El jugador muere (0xBD6B = 1), sonido 1 [b03:B7C8]
	ld a,001h		;9bf8
	ld (0bd6bh),a		;9bfa   ; 0xBD6B vida perdida o tiempo acabado
	ld a,001h		;9bfd
	call 057b4h		;9bff   ; pide_sonido: Efecto A
	ret			;9c02
bala_no:		; Nada [b03:B7D3]
	ret			;9c03

; ----------------------------------------------------------------------
; DATOS ret_suelto_9c04: Un `ret` suelto al que no llega nadie
;   0x9c04..0x9c05  (1 bytes)
ret_suelto_b7d4:		; `ret` sin llamar [b03:B7D4]
	defb 0c9h	; 9c04

; ======================================================================
; CODIGO 0x9c05..0x9e2e  (553 bytes)
; ======================================================================


enemigo_toca:		; El enemigo toca a algun jugador (0x9C24) y dispara (0x9A43) [b03:B7D5]
	push ix		;9c05
	ld ix,0dc00h		;9c07   ; 0xDC00 objetos-sprite (32 x 16 bytes)
	call toca_jugador		;9c0b   ; toca_jugador: A menos de 8 puntos
	call dispara		;9c0e   ; dispara: Los tipos 7, 0x0C, 0x0D, 0x13, 5
	ld a,(0bc09h)		;9c11   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	and a			;9c14
	jr z,L_9C21		;9c15
	ld ix,0dc20h		;9c17   ; 0xDC20 jugador 2
	call toca_jugador		;9c1b   ; toca_jugador: A menos de 8 puntos
	call dispara		;9c1e   ; dispara: Los tipos 7, 0x0C, 0x0D, 0x13, 5
L_9C21:
	pop ix		;9c21
	ret			;9c23
toca_jugador:		; A menos de 8 puntos (12 los andadores 0x10, 0x12, 0x13) del jugador IX: muere, sonido 1 [b03:B7F4]
	ld a,(iy+004h)		;9c24   ; +0x04 tipo
	cp 010h		;9c27
	jr z,caja_andador		;9c29
	cp 012h		;9c2b
	jr z,caja_andador		;9c2d
	cp 013h		;9c2f
	jr z,caja_andador		;9c31
	jr caja_normal		;9c33
caja_andador:		; Caja de 12 puntos [b03:B805]
	ld de,0f40ch		;9c35
	jr caja_mira		;9c38
caja_normal:		; Caja de 8 puntos [b03:B80A]
	ld de,0f808h		;9c3a
caja_mira:		; Mira Y y X [b03:B80D]
	ld a,(ix+000h)		;9c3d   ; +0x00 Y del sprite de arriba
	ld b,(iy+00ah)		;9c40   ; +0x0A Y
	sub b			;9c43
	cp d			;9c44
	jr nc,L_9C4A		;9c45
	cp e			;9c47
	jr nc,no_toca		;9c48
L_9C4A:
	ld a,(ix+001h)		;9c4a   ; +0x01 X
	ld b,(iy+00bh)		;9c4d   ; +0x0B X
	sub b			;9c50
	cp d			;9c51
	jr nc,jugador_muere		;9c52
	cp e			;9c54
	jr nc,no_toca		;9c55
jugador_muere:		; Muere [b03:B827]
	ld a,001h		;9c57
	ld (0bd6bh),a		;9c59   ; 0xBD6B vida perdida o tiempo acabado
	ld a,001h		;9c5c
	call 057b4h		;9c5e   ; pide_sonido: Efecto A
	ret			;9c61
no_toca:		; Nada [b03:B832]
	ret			;9c62
tiros_aturden:		; Algun tiro (0x9CA5) le da: aturdido (0x11), sonido 5, 50 puntos y el tiro se va [b03:B833]
	push ix		;9c63
	ld de,00010h		;9c65
	ld b,006h		;9c68
	ld ix,0dc40h		;9c6a   ; 0xDC40 objetos del tablero
L_9C6E:
	push de			;9c6e   ; el tiro IX le da? (como b03:B83E)
	push bc			;9c6f
	call tiro_toca		;9c70   ; tiro_toca: El tiro IX
	pop bc			;9c73
	pop de			;9c74
	jr c,aturde		;9c75   ; si: aturdido
	add ix,de		;9c77
	djnz L_9C6E		;9c79
	pop ix		;9c7b
	ret			;9c7d
aturde:		; Pasa a 0x11 guardando el tipo (salvo si ya era 0x16) [b03:B84E]
	ld a,(iy+004h)		;9c7e   ; +0x04 tipo
	cp 016h		;9c81
	jr z,L_9C88		;9c83
	ld (iy+01eh),a		;9c85   ; +0x1E tipo de antes
L_9C88:
	ld (iy+004h),011h		;9c88   ; +0x04 tipo
	ld (iy+005h),000h		;9c8c   ; +0x05 estado
	ld (ix+004h),000h		;9c90
	ld (ix+000h),0ech		;9c94   ; +0x00 Y del sprite de arriba
	ld a,005h		;9c98
	call 057b4h		;9c9a   ; pide_sonido: Efecto A
	ld a,050h		;9c9d
	call 05b18h		;9c9f   ; suma_unidades: Suma A
	pop ix		;9ca2
	ret			;9ca4
tiro_toca:		; El tiro IX (volando) a menos de 8 puntos del enemigo IY? Cy [b03:B875]
	ld a,(ix+004h)		;9ca5
	and a			;9ca8
	jr z,tiro_no		;9ca9
	ld a,(ix+005h)		;9cab   ; +0x05 paso de la animacion
	cp 001h		;9cae
	jr nz,tiro_no		;9cb0
	ld a,(ix+007h)		;9cb2   ; +0x07 paso del salto
	cp 002h		;9cb5
	ld a,(ix+00ah)		;9cb7   ; +0x0A Y de los pies
	ld b,(iy+00ah)		;9cba   ; +0x0A Y
	sub b			;9cbd
	cp 0f8h		;9cbe   ; a menos de 8 puntos por un lado...
	jr nc,L_9CC6		;9cc0
	cp 008h		;9cc2   ; ...o por el otro
	jr nc,tiro_no		;9cc4
L_9CC6:
	ld a,(ix+00bh)		;9cc6   ; +0x0B X
	ld b,(iy+00bh)		;9cc9   ; +0x0B X
	sub b			;9ccc
	cp 0f8h		;9ccd   ; a menos de 8 puntos por un lado...
	jr nc,tiro_si		;9ccf
	cp 008h		;9cd1   ; ...o por el otro
	jr nc,tiro_no		;9cd3
tiro_si:		; Cy = 1 [b03:B8A5]
	scf			;9cd5   ; Cy = 1
	ret			;9cd6
tiro_no:		; Cy = 0 [b03:B8A7]
	and a			;9cd7   ; Cy = 0
	ret			;9cd8

; ----------------------------------------------------------------------
; ===== Puertas =====
; ----------------------------------------------------------------------
puerta:		; Objetos 0, 1 y 0x0F: la puerta. Al nacer se dibuja en el mapa (0x9E2E pequena, 0x9E43 grande en las fases de antes del jefe: (fase + 2) mod 10 = 0) [b03:B8A9]
	ld a,(iy+005h)		;9cd9   ; +0x05 estado
	and a			;9cdc
	jp nz,L_9D60		;9cdd
	inc (iy+005h)		;9ce0   ; +0x05 estado
	ld (iy+00fh),000h		;9ce3   ; +0x0F grande
	ld a,(0bc19h)		;9ce7   ; en la segunda vuelta el 1 no sale; en la primera el 0x0F tampoco
	and a			;9cea
	jr nz,puerta_dibuja		;9ceb
	ld a,(0bc13h)		;9ced   ; 0xBC13 segunda vuelta
	and a			;9cf0
	ld a,(iy+004h)		;9cf1   ; +0x04 tipo
	jr z,puerta_vuelta_1		;9cf4
	cp 001h		;9cf6
	jp z,borra_ficha		;9cf8   ; borra_ficha: Borra los 16 bytes de IY
	jr puerta_grande		;9cfb
puerta_vuelta_1:		; Primera vuelta: el 0x0F no [b03:B8CD]
	cp 00fh		;9cfd
	jp z,borra_ficha		;9cff   ; borra_ficha: Borra los 16 bytes de IY
puerta_grande:		; Fases 8, 18, 28...: grande (+0x0F = 0xFF) [b03:B8D2]
	ld a,(0bc10h)		;9d02   ; 0xBC10 fase (0-0x33)
	inc a			;9d05
	inc a			;9d06
L_9D07:
	sub 00ah		;9d07
	jr c,puerta_dibuja		;9d09
	jr nz,L_9D07		;9d0b
	ld (iy+00fh),0ffh		;9d0d   ; +0x0F grande
puerta_dibuja:		; En el mapa (0x9E07) y, si se ve, en la pantalla (0x7103) [b03:B8E1]
	call casilla_de_objeto		;9d11   ; casilla_de_objeto: La casilla de pantalla del objeto
	ld a,(iy+004h)		;9d14   ; +0x04 tipo
	cp 00fh		;9d17
	jr z,puerta_estado		;9d19
	ld l,(iy+006h)		;9d1b   ; +0x06 sitio en el mapa (bajo)
	ld h,(iy+007h)		;9d1e   ; +0x07 sitio en el mapa (alto)
	ld a,(iy+00fh)		;9d21   ; +0x0F grande
	and a			;9d24
	jr nz,puerta_grande_dibujo		;9d25
	ld de,09e2eh		;9d27
	jr L_9D33		;9d2a
puerta_grande_dibujo:		; La grande, dos filas mas arriba [b03:B8FC]
	ld de,0ffc0h		;9d2c
	add hl,de			;9d2f
	ld de,09e43h		;9d30
L_9D33:
	call dibujo_en_mapa		;9d33   ; dibujo_en_mapa: Pone el dibujo DE
	call L_9F67		;9d36   ; objeto_cerca: Esta cerca de la vista
	ret c			;9d39
	ld l,(iy+00ah)		;9d3a   ; +0x0A casilla de pantalla (baja)
	ld h,(iy+00bh)		;9d3d   ; +0x0B casilla de pantalla (alta)
	ld a,(iy+00fh)		;9d40   ; +0x0F grande
	and a			;9d43
	jr nz,puerta_grande_pantalla		;9d44
	ld de,09e2eh		;9d46
	jr L_9D56		;9d49
puerta_grande_pantalla:		; En pantalla, igual [b03:B91B]
	ld de,0ffc0h		;9d4b   ; dos filas mas arriba en la pantalla
	add hl,de			;9d4e
	ld a,h			;9d4f   ; sin salirse de los 0x400
	and 003h		;9d50
	ld h,a			;9d52
	ld de,09e43h		;9d53   ; la grande
L_9D56:
	xor a			;9d56
	ld (0bd7ch),a		;9d57
	call 07103h		;9d5a   ; b02 dibujo_letras: Un dibujo de letras en la casilla HL
puerta_estado:		; Estado 1: espera a que la abran (0x9F7F) [b03:B92D]
	ld a,(iy+005h)		;9d5d   ; +0x05 estado
L_9D60:
	cp 001h		;9d60
	jr nz,puerta_abierta		;9d62
	call L_9F7F		;9d64   ; objeto_entra: El objeto entra en la vista
	ret c			;9d67
	ld a,(iy+004h)		;9d68   ; +0x04 tipo
	cp 001h		;9d6b
	jr z,puerta_abierta		;9d6d
	cp 00fh		;9d6f
	jr z,puerta_abierta		;9d71
	jp objeto_visible		;9d73   ; los demas tipos: 0xA096
puerta_abierta:		; La puerta (1 o 0x0F): si alguien rompio sus casillas, se vuelven a dibujar enteras (0x9E38 / 0x9E35 la grande, 0x9E3F / 0x9E3C la pequena) [b03:B946]
	ld a,(iy+004h)		;9d76   ; +0x04 tipo
	cp 001h		;9d79
	jr z,L_9D82		;9d7b
	cp 00fh		;9d7d
	jp nz,objeto_enterrado		;9d7f   ; objeto_enterrado: Enterrado
L_9D82:
	ld l,(iy+006h)		;9d82   ; +0x06 sitio en el mapa (bajo)
	ld h,(iy+007h)		;9d85   ; +0x07 sitio en el mapa (alto)
	ld a,(iy+00fh)		;9d88   ; +0x0F grande
	and a			;9d8b
	jp z,puerta_pequena		;9d8c   ; puerta_pequena: La pequena
	ld de,0ffc0h		;9d8f
	add hl,de			;9d92
	ld de,09e38h		;9d93
	ld a,(hl)			;9d96
	cp 050h		;9d97   ; pared? (las casillas de 0x50 en adelante)
	jr nc,puerta_mira_abajo		;9d99
	ld a,(de)			;9d9b
	cp (hl)			;9d9c
	jr nz,puerta_rehace_arriba		;9d9d
	inc de			;9d9f
	inc hl			;9da0
	ld a,(de)			;9da1
	cp (hl)			;9da2
	jr nz,puerta_rehace_arriba		;9da3
	inc de			;9da5
	ld bc,0001fh		;9da6
	add hl,bc			;9da9
	ld a,(de)			;9daa
	cp (hl)			;9dab
	jr z,puerta_mira_abajo		;9dac
puerta_rehace_arriba:		; Rehace la mitad de arriba de la grande, en el mapa y en la pantalla [b03:B97E]
	ld de,09e35h		;9dae
	call dibujo_en_mapa		;9db1   ; dibujo_en_mapa: Pone el dibujo DE
	ld l,(iy+00ah)		;9db4   ; +0x0A casilla de pantalla (baja)
	ld h,(iy+00bh)		;9db7   ; +0x0B casilla de pantalla (alta)
	ld de,0ffc0h		;9dba
	add hl,de			;9dbd
	ld a,h			;9dbe
	and 003h		;9dbf
	ld h,a			;9dc1
	ld de,09e35h		;9dc2
	xor a			;9dc5
	ld (0bd7ch),a		;9dc6
	call 07103h		;9dc9   ; b02 dibujo_letras: Un dibujo de letras en la casilla HL
puerta_mira_abajo:		; La mitad de abajo [b03:B99C]
	ld l,(iy+006h)		;9dcc   ; +0x06 sitio en el mapa (bajo)
	ld h,(iy+007h)		;9dcf   ; +0x07 sitio en el mapa (alto)
	ld de,09e3fh		;9dd2
	ld a,(hl)			;9dd5
	cp 050h		;9dd6   ; pared? (las casillas de 0x50 en adelante)
	jp nc,puerta_entrar		;9dd8   ; puerta_entrar: La 0x0F siempre
	ld a,(de)			;9ddb
	cp (hl)			;9ddc
	jr nz,puerta_rehace_abajo		;9ddd
	inc de			;9ddf
	inc hl			;9de0
	ld a,(de)			;9de1
	cp (hl)			;9de2
	jr nz,puerta_rehace_abajo		;9de3
	inc de			;9de5
	ld bc,0001fh		;9de6
	add hl,bc			;9de9
	ld a,(de)			;9dea
	cp (hl)			;9deb
	jp z,puerta_entrar		;9dec   ; puerta_entrar: La 0x0F siempre
puerta_rehace_abajo:		; Rehace la mitad de abajo [b03:B9BF]
	ld de,09e3ch		;9def
	call dibujo_en_mapa		;9df2   ; dibujo_en_mapa: Pone el dibujo DE
	ld de,09e3ch		;9df5
	ld l,(iy+00ah)		;9df8   ; +0x0A casilla de pantalla (baja)
	ld h,(iy+00bh)		;9dfb   ; +0x0B casilla de pantalla (alta)
	xor a			;9dfe
	ld (0bd7ch),a		;9dff
	call 07103h		;9e02   ; b02 dibujo_letras: Un dibujo de letras en la casilla HL
	jr $+122		;9e05
dibujo_en_mapa:		; Pone el dibujo DE (2 de ancho; alto y Y de letras en la cabecera) en el mapa HL, con su Y de letras 0x1000 mas alla [b03:B9D7]
	ld a,(de)			;9e07   ; cabecera: la Y de las letras
	ld c,a			;9e08
	inc de			;9e09
	ld a,(de)			;9e0a   ; el alto
	ld b,a			;9e0b
	inc de			;9e0c
	ld a,c			;9e0d
	ld c,002h		;9e0e   ; dos de ancho
	inc de			;9e10
L_9E11:
	push bc			;9e11   ; la letra al mapa
	push af			;9e12
	ld a,(de)			;9e13
	ld (hl),a			;9e14
	pop af			;9e15
	push hl			;9e16
	ld bc,01000h		;9e17   ; y su Y de letras 0x1000 mas alla
	add hl,bc			;9e1a
	ld (hl),a			;9e1b
	pop hl			;9e1c
	inc hl			;9e1d   ; siguiente columna
	inc de			;9e1e
	pop bc			;9e1f
	dec c			;9e20
	jr nz,L_9E11		;9e21
	ld c,002h		;9e23
	push bc			;9e25
	ld bc,0001eh		;9e26
	add hl,bc			;9e29
	pop bc			;9e2a
	djnz L_9E11		;9e2b
	ret			;9e2d

; ----------------------------------------------------------------------
; DATOS dibujos_puerta: Los dibujos de las puertas: pequena (0x9E2E), mitades
;   de la grande (0x9E35/0x9E38/0x9E3C/0x9E3F) y la grande entera (0x9E43)
;   [b03:B9FE]
;   0x9e2e..0x9e4e  (32 bytes)
DATA_dibujos_puerta:
	defb 040h,002h,002h,018h,019h,01ch,01dh,040h,002h,002h,01ah,01bh,01eh,01fh,040h,002h	; 9e2e  @......@......@.
	defb 002h,008h,009h,00ch,00dh,040h,004h,002h,01ah,01bh,01eh,01fh,008h,009h,00ch,00dh	; 9e3e  .....@..........

; ======================================================================
; CODIGO 0x9e4e..0xa3d0  (1410 bytes)
; ======================================================================


puerta_pequena:		; La pequena: si la rompieron, se rehace (0x9E2E) [b03:BA1E]
	ld a,(hl)			;9e4e   ; su casilla: si es pared, alguien la tapo
	cp 050h		;9e4f   ; pared? (las casillas de 0x50 en adelante)
	jr nc,puerta_entrar		;9e51
	ld de,09e31h		;9e53   ; la pequena entera (0x9E31)?
	ld a,(de)			;9e56
	cp (hl)			;9e57   ; compara las tres casillas
	jr nz,L_9E69		;9e58
	inc de			;9e5a
	inc hl			;9e5b
	ld a,(de)			;9e5c
	cp (hl)			;9e5d
	jr nz,L_9E69		;9e5e
	inc de			;9e60
	ld bc,0001fh		;9e61
	add hl,bc			;9e64
	ld a,(de)			;9e65
	cp (hl)			;9e66
	jr z,puerta_entrar		;9e67
L_9E69:
	ld de,09e2eh		;9e69
	call dibujo_en_mapa		;9e6c   ; dibujo_en_mapa: Pone el dibujo DE
	ld l,(iy+00ah)		;9e6f   ; +0x0A casilla de pantalla (baja)
	ld h,(iy+00bh)		;9e72   ; +0x0B casilla de pantalla (alta)
	ld de,09e2eh		;9e75
	xor a			;9e78
	ld (0bd7ch),a		;9e79
	call 07103h		;9e7c   ; b02 dibujo_letras: Un dibujo de letras en la casilla HL
puerta_entrar:		; La 0x0F siempre; la 1 solo con +3 = 0: si sus casillas estan libres, los jugadores pueden entrar [b03:BA4F]
	ld a,(iy+004h)		;9e7f   ; +0x04 tipo
	cp 00fh		;9e82
	jr z,L_9E8B		;9e84
	ld a,(iy+003h)		;9e86   ; +0x03 color
	and a			;9e89
	ret nz			;9e8a
L_9E8B:
	ld l,(iy+006h)		;9e8b   ; +0x06 sitio en el mapa (bajo)
	ld h,(iy+007h)		;9e8e   ; +0x07 sitio en el mapa (alto)
	ld a,(hl)			;9e91
	cp 050h		;9e92   ; pared? (las casillas de 0x50 en adelante)
	ret nc			;9e94
	ld a,(iy+00fh)		;9e95   ; +0x0F grande
	and a			;9e98
	jr z,puerta_jugadores		;9e99
	ld de,0ffc0h		;9e9b
	add hl,de			;9e9e
	ld a,(hl)			;9e9f
	cp 050h		;9ea0   ; pared? (las casillas de 0x50 en adelante)
	ret nc			;9ea2
puerta_jugadores:		; El jugador 1 (con su palanca) y, en 2P, el 2 (0x9EE7) [b03:BA73, la rutina cambia en el disco]
	push ix		;9ea3
	ld ix,0dc00h		;9ea5   ; 0xDC00 objetos-sprite (32 x 16 bytes)
	call entra_puerta		;9ea9   ; entra_puerta: En el suelo, a menos de 8 puntos de la puerta y con la palanca arriba
	ld a,(0bd6ch)		;9eac   ; si entra, el turno de la fase de jefe a 0 (o a 1 si entro el 2 por la grande)
	and a			;9eaf
	jr z,puerta_j2		;9eb0
	xor a			;9eb2
	ld (0bd35h),a		;9eb3   ; 0xBD35 turno en la fase especial
	jr puerta_hecha		;9eb6
puerta_j2:		; El jugador 2 [b03:BA8E]
	ld a,(0bc09h)		;9eb8   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	and a			;9ebb
	jr z,puerta_hecha		;9ebc
	ld a,(0bd6dh)		;9ebe   ; 0xBD6D palanca del jugador 2
	ld (0bd68h),a		;9ec1   ; 0xE618 palanca del jugador que se mueve
	ld ix,0dc20h		;9ec4   ; 0xDC20 jugador 2
	call entra_puerta		;9ec8   ; entra_puerta: En el suelo, a menos de 8 puntos de la puerta y con la palanca arriba
	ld a,(0bd6ch)		;9ecb   ; 0xBD6C fase superada
	and a			;9ece
	jr z,puerta_hecha		;9ecf
	ld a,(iy+00fh)		;9ed1   ; +0x0F grande
	and a			;9ed4
	jr z,puerta_hecha		;9ed5
	ld a,001h		;9ed7
	ld (0bd35h),a		;9ed9   ; 0xBD35 turno en la fase especial
puerta_hecha:		; Sigue (0x9F49) [b03:BAB2, la rutina cambia en el disco]
	pop ix		;9edc
	ld a,(0bd6ch)		;9ede   ; 0xBD6C fase superada
	and a			;9ee1
	jp nz,borra_ficha		;9ee2
	jr puerta_sale_vista		;9ee5
entra_puerta:		; En el suelo, a menos de 8 puntos de la puerta y con la palanca arriba: fase superada (0xBD6C = 1) [b03:BAB6]
	ld a,(ix+006h)		;9ee7   ; +0x06 salto (0 no, 1 sube, 2 baja)
	and a			;9eea
	ret nz			;9eeb
	ld a,(ix+009h)		;9eec   ; +0x09 en el aire
	and a			;9eef
	ret nz			;9ef0
	ld a,(ix+000h)		;9ef1   ; +0x00 Y del sprite de arriba
	ld b,(iy+000h)		;9ef4   ; +0x00 Y del sprite
	sub b			;9ef7
	cp 0f8h		;9ef8   ; a menos de 8 puntos por un lado...
	jr nc,L_9F00		;9efa
	cp 008h		;9efc   ; ...o por el otro
	jr nc,no_entra		;9efe
L_9F00:
	ld a,(ix+001h)		;9f00   ; +0x01 X
	ld b,(iy+001h)		;9f03   ; +0x01 X del sprite
	sub b			;9f06
	cp 0f8h		;9f07   ; a menos de 8 puntos por un lado...
	jr nc,L_9F0F		;9f09
	cp 008h		;9f0b   ; ...o por el otro
	jr nc,no_entra		;9f0d
L_9F0F:
	ld a,(0bd68h)		;9f0f   ; 0xE618 palanca del jugador que se mueve
	cp 001h		;9f12
	jr nz,no_entra		;9f14
	ld a,(0bc19h)		;9f16   ; en la fase de bonificacion o por la grande: se acaba la bonificacion y la paleta se apaga
	and a			;9f19
	jr nz,sale_de_bonificacion		;9f1a
	ld a,(iy+00fh)		;9f1c   ; +0x0F grande
	and a			;9f1f
	jr z,puerta_grande_marca		;9f20
sale_de_bonificacion:		; 0xBC19 = 0, fundido [b03:BAF1]
	xor a			;9f22
	ld (0bc19h),a		;9f23   ; 0xBC19 fase de bonificacion (contrarreloj)
	ld a,001h		;9f26
	ld (0bd39h),a		;9f28   ; 0xBD39 fundido de la paleta (1 apaga, 2/3 enciende)
puerta_grande_marca:		; 0xBD38 = 1 si es la grande (sin animacion de fase superada) [b03:BAFA]
	xor a			;9f2b
	ld (0bd38h),a		;9f2c
	ld a,(iy+00fh)		;9f2f   ; +0x0F grande
	and a			;9f32
	jr z,fase_hecha		;9f33
	ld a,001h		;9f35
	ld (0bd38h),a		;9f37
fase_hecha:		; La casilla de la puerta en 0xBD36 (para la animacion) y 0xBD6C = 1 [b03:BB09]
	ld l,(iy+00ah)		;9f3a   ; +0x0A casilla de pantalla (baja)
	ld h,(iy+00bh)		;9f3d   ; +0x0B casilla de pantalla (alta)
	ld (0bd36h),hl		;9f40   ; 0xBD36 casilla de la animacion de fase superada
	ld a,001h		;9f43
	ld (0bd6ch),a		;9f45   ; 0xBD6C fase superada
no_entra:		; Nada [b03:BB17]
	ret			;9f48
puerta_sale_vista:		; Si sale de la vista: estado 1 (espera) [b03:BB18]
	call L_9F52		;9f49   ; objeto_en_vista: El objeto esta en las 24 filas que se ven? Cy = 1 si no
	ret nc			;9f4c
	ld (iy+005h),001h		;9f4d   ; +0x05 estado
	ret			;9f51
L_9F52:
	ld a,(iy+008h)		;9f52
	ld b,a			;9f55
	ld a,(0bc7bh)		;9f56   ; 0xBC7B scroll: fila de casillas de arriba
	cp b			;9f59
	jr z,L_9F5E		;9f5a
	jr nc,L_9F65		;9f5c
L_9F5E:
	add a,018h		;9f5e
	cp b			;9f60
	jr c,L_9F65		;9f61
	and a			;9f63   ; Cy = 0
	ret			;9f64
L_9F65:
	scf			;9f65   ; Cy = 1
	ret			;9f66
L_9F67:
	ld a,(iy+008h)		;9f67
	ld b,a			;9f6a
	ld a,(0bc7bh)		;9f6b   ; 0xBC7B scroll: fila de casillas de arriba
	ld c,a			;9f6e
	sub 002h		;9f6f
	jr nc,L_9F75		;9f71
	ld a,000h		;9f73
L_9F75:
	cp b			;9f75
	jr z,L_9F7A		;9f76
	jr nc,L_9FB0		;9f78
L_9F7A:
	ld a,c			;9f7a
	add a,01fh		;9f7b
	jr L_9F8F		;9f7d
L_9F7F:
	ld a,(iy+008h)		;9f7f
	ld b,a			;9f82
	ld a,(0bc7bh)		;9f83   ; 0xBC7B scroll: fila de casillas de arriba
	add a,002h		;9f86
	cp b			;9f88
	jr z,L_9F8D		;9f89
	jr nc,L_9FB0		;9f8b
L_9F8D:
	add a,015h		;9f8d
L_9F8F:
	cp b			;9f8f
	jr c,L_9FB0		;9f90
	inc (iy+005h)		;9f92
	ld a,(0bc7bh)		;9f95   ; 0xBC7B scroll: fila de casillas de arriba
	ld b,a			;9f98
	ld a,(iy+008h)		;9f99
	sub b			;9f9c
	and 01fh		;9f9d
	rlca			;9f9f   ; x2
	rlca			;9fa0   ; x4
	rlca			;9fa1   ; x8
	ld b,a			;9fa2
	ld a,0d0h		;9fa3
	sub b			;9fa5
	ld b,a			;9fa6
	ld a,(0bc43h)		;9fa7   ; 0xBC43 lineas de scroll dentro de la casilla
	add a,b			;9faa
	ld (iy+000h),a		;9fab
	and a			;9fae   ; Cy = 0
	ret			;9faf
L_9FB0:
	scf			;9fb0   ; Cy = 1
	ret			;9fb1
L_9FB2:
	ld a,(iy+005h)		;9fb2
	and a			;9fb5
	jp nz,salida_borra		;9fb6   ; salida_borra: La salida se borra
	ld a,(iy+008h)		;9fb9
	cp 017h		;9fbc
	jr c,L_9FE1		;9fbe
L_9FC0:
	ld a,(0bc7bh)		;9fc0   ; 0xBC7B scroll: fila de casillas de arriba
	ld b,a			;9fc3
	ld a,(0bc4fh)		;9fc4   ; 0xBC4F fila de arriba del todo del tablero
	cp b			;9fc7
	jr c,L_9FE1		;9fc8
	jr z,L_9FE1		;9fca
	push iy		;9fcc
	call 04c1ah		;9fce   ; sube_pantalla: Sube todo una linea (juego)
	call 07445h		;9fd1   ; pinta_fila: Cada cuadro de scroll pinta una de las 8 tiras de la fila de (juego)
	pop iy		;9fd4
	ld b,(iy+008h)		;9fd6
	ld a,(0bc7bh)		;9fd9   ; 0xBC7B scroll: fila de casillas de arriba
	cp b			;9fdc
	jr nc,L_9FE1		;9fdd
	jr L_9FC0		;9fdf
L_9FE1:
	ld a,(0bc7bh)		;9fe1   ; 0xBC7B scroll: fila de casillas de arriba
	ld b,a			;9fe4
	ld a,(iy+008h)		;9fe5
	sub b			;9fe8
	and 01fh		;9fe9
	rlca			;9feb   ; x2
	rlca			;9fec   ; x4
	rlca			;9fed   ; x8
	ld b,a			;9fee
	ld a,0d0h		;9fef
	sub b			;9ff1
	ld b,a			;9ff2
	ld a,(0bc43h)		;9ff3   ; 0xBC43 lineas de scroll dentro de la casilla
	add a,b			;9ff6
	ld (ix+00ah),a		;9ff7
	ld a,(iy+001h)		;9ffa
	ld (ix+00bh),a		;9ffd
	ld a,(0bc09h)		;a000   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	and a			;a003
	jr z,salida_borra		;a004
	ld a,(0bd34h)		;a006   ; 0xBD34 fase especial
	cp 006h		;a009
	jr nz,L_A011		;a00b
	ld a,00fh		;a00d
	jr L_A014		;a00f
L_A011:
	ld a,(iy+003h)		;a011
L_A014:
	ld b,a			;a014
	and 0f0h		;a015
	add a,(ix+00ah)		;a017
	ld (ix+02ah),a		;a01a
	ld a,b			;a01d
	and 00fh		;a01e
	rrca			;a020   ; nibble alto
	rrca			;a021
	rrca			;a022
	rrca			;a023   ; abajo
	add a,(ix+00bh)		;a024
	ld (ix+02bh),a		;a027
	ld a,(0bd34h)		;a02a   ; 0xBD34 fase especial
	and a			;a02d
	jr z,salida_borra		;a02e
	cp 006h		;a030
	jr z,salida_borra		;a032
	ld a,(0bd35h)		;a034   ; 0xBD35 turno en la fase especial
	and a			;a037
	jr z,salida_fuera_j2		;a038
	ld (ix+00ah),0dch		;a03a
	ld (ix+000h),0ech		;a03e   ; sprite fuera (Y 0xEC)
	ld (ix+010h),0ech		;a042
	jr salida_borra		;a046
salida_fuera_j2:		; El 2 fuera [b03:BC17]
	ld (ix+02ah),0dch		;a048
	ld (ix+020h),0ech		;a04c   ; +0x20 jugador 2: Y
	ld (ix+030h),0ech		;a050   ; +0x30 jugador 2: Y del segundo
salida_borra:		; La salida se borra [b03:BC23]
	jp borra_ficha		;a054   ; borra_ficha: Borra los 16 bytes de IY

; ----------------------------------------------------------------------
; ===== Los objetos que se cogen =====
; ----------------------------------------------------------------------
objeto_cogible:		; Objetos 3-8 y 0x0C-0x0E: los que se cogen (iconos). Al nacer, su casilla de pantalla (0xA06A) [b03:BC26]
	ld a,(iy+005h)		;a057   ; +0x05 estado
	and a			;a05a
	jp nz,L_9D60		;a05b
	inc (iy+005h)		;a05e   ; +0x05 estado
	call casilla_de_objeto		;a061   ; casilla_de_objeto: La casilla de pantalla del objeto
	ld a,(iy+005h)		;a064   ; +0x05 estado
	jp L_9D60		;a067
casilla_de_objeto:		; La casilla de pantalla del objeto: 0x340 - 32 * (fila mod 32) + columna [b03:BC39]
	ld a,(iy+008h)		;a06a   ; +0x08 fila
fila_mod_32:		; Fila mod 32 [b03:BC3C]
	cp 020h		;a06d
	jr c,casilla_fila		;a06f
	sub 020h		;a071
	jr fila_mod_32		;a073
casilla_fila:		; La casilla [b03:BC44]
	ld b,a			;a075
	ld hl,00340h		;a076
	ld de,00020h		;a079
	and a			;a07c
	jr z,L_A084		;a07d
L_A07F:
	and a			;a07f
	sbc hl,de		;a080
	djnz L_A07F		;a082
L_A084:
	ld a,h			;a084
	and 003h		;a085
	ld h,a			;a087
	ld a,(iy+006h)		;a088   ; +0x06 sitio en el mapa (bajo)
	and 01fh		;a08b
	add a,l			;a08d
	ld l,a			;a08e
	ld (iy+00ah),l		;a08f   ; +0x0A casilla de pantalla (baja)
	ld (iy+00bh),h		;a092   ; +0x0B casilla de pantalla (alta)
	ret			;a095
objeto_visible:		; Si no esta enterrado (+3 = 0), su icono (tipo - 3, 0x785D) en la pantalla; guarda las casillas que tapa [b03:BC65]
	ld a,(iy+003h)		;a096   ; +0x03 color
	and a			;a099
	jr nz,guarda_casillas		;a09a
	ld l,(iy+00ah)		;a09c   ; +0x0A casilla de pantalla (baja)
	ld h,(iy+00bh)		;a09f   ; +0x0B casilla de pantalla (alta)
	ld a,(iy+004h)		;a0a2   ; +0x04 tipo
	sub 003h		;a0a5
	push iy		;a0a7
	push hl			;a0a9
	pop iy		;a0aa
	call 0785dh		;a0ac   ; b02 icono_sin_cuenta: El icono A
	pop iy		;a0af
guarda_casillas:		; Las tres casillas que tapa (+0x0C, +0x0D, +0x0E) [b03:BC80]
	ld l,(iy+006h)		;a0b1   ; +0x06 sitio en el mapa (bajo)
	ld h,(iy+007h)		;a0b4   ; +0x07 sitio en el mapa (alto)
	ld a,(hl)			;a0b7
	ld (iy+00ch),a		;a0b8
	inc hl			;a0bb
	ld a,(hl)			;a0bc
	ld (iy+00dh),a		;a0bd
	ld de,0001fh		;a0c0
	add hl,de			;a0c3
	ld a,(hl)			;a0c4
	ld (iy+00eh),a		;a0c5
	ret			;a0c8
objeto_enterrado:		; Enterrado (+3 = 1): sale cuando se rompe la pared que lo tapa [b03:BC98]
	ld l,(iy+006h)		;a0c9   ; +0x06 sitio en el mapa (bajo)
	ld h,(iy+007h)		;a0cc   ; +0x07 sitio en el mapa (alto)
	ld a,(iy+003h)		;a0cf   ; +0x03 color
	and a			;a0d2
	jr z,objeto_listo		;a0d3
	ld a,(hl)			;a0d5
	cp 050h		;a0d6   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_A0E0		;a0d8
	ld (iy+003h),000h		;a0da   ; +0x03 color
	jr objeto_listo		;a0de
L_A0E0:
	ld a,(hl)			;a0e0
	ld (iy+00ch),a		;a0e1
	inc hl			;a0e4
	ld a,(hl)			;a0e5
	ld (iy+00dh),a		;a0e6
	ld de,0001fh		;a0e9
	add hl,de			;a0ec
	ld a,(hl)			;a0ed
	ld (iy+00eh),a		;a0ee
	jp puerta_sale_vista		;a0f1   ; puerta_sale_vista: Si sale de la vista
objeto_listo:		; Desenterrado: si alguien pisa sus casillas, se redibuja; los jugadores lo cogen (0xA126) [b03:BCC3]
	ld a,(iy+00ch)		;a0f4
	cp (hl)			;a0f7
	jr nz,objeto_visible		;a0f8
	inc hl			;a0fa
	ld a,(iy+00dh)		;a0fb
	cp (hl)			;a0fe
	jr nz,objeto_visible		;a0ff
	ld de,0001fh		;a101
	add hl,de			;a104
	ld a,(iy+00eh)		;a105
	cp (hl)			;a108
	jr nz,objeto_visible		;a109
	push ix		;a10b
	ld ix,0dc00h		;a10d   ; 0xDC00 objetos-sprite (32 x 16 bytes)
	call coge_icono		;a111   ; coge_icono: El jugador IX a menos de 8 puntos lo coge
	ld a,(0bc09h)		;a114   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	and a			;a117
	jr z,objeto_vista		;a118
	ld ix,0dc20h		;a11a   ; 0xDC20 jugador 2
	call coge_icono		;a11e   ; coge_icono: El jugador IX a menos de 8 puntos lo coge
objeto_vista:		; Si sale de la vista, espera [b03:BCF0]
	pop ix		;a121
	jp puerta_sale_vista		;a123   ; puerta_sale_vista: Si sale de la vista
coge_icono:		; El jugador IX a menos de 8 puntos lo coge: sonido 3 y segun el tipo [b03:BCF5]
	ld a,(ix+000h)		;a126   ; +0x00 Y del sprite de arriba
	ld b,(iy+000h)		;a129   ; +0x00 Y del sprite
	sub b			;a12c
	cp 0f8h		;a12d   ; a menos de 8 puntos por un lado...
	jr nc,L_A136		;a12f
	cp 008h		;a131   ; ...o por el otro
	jp nc,no_coge		;a133   ; no_coge: Nada
L_A136:
	ld a,(ix+001h)		;a136   ; +0x01 X
	ld b,(iy+001h)		;a139   ; +0x01 X del sprite
	sub b			;a13c
	cp 0f8h		;a13d   ; a menos de 8 puntos por un lado...
	jr nc,L_A146		;a13f
	cp 008h		;a141   ; ...o por el otro
	jp nc,no_coge		;a143   ; no_coge: Nada
L_A146:
	ld a,003h		;a146
	call 057b4h		;a148   ; pide_sonido: Efecto A
	ld a,(iy+004h)		;a14b   ; 0x0C reloj, 0x0D puntos, 0x0E vida; 3-7 los cinco que se lanzan, 8 el traje
	cp 00ch		;a14e
	jp z,objeto_reloj		;a150   ; objeto_reloj: Reloj
	cp 00dh		;a153
	jp z,objeto_puntos		;a155   ; objeto_puntos: 1.000 puntos
	cp 00eh		;a158
	jp z,objeto_vida		;a15a   ; objeto_vida: Una vida mas
	sub 003h		;a15d   ; uno mas (hasta 9) en 0xBC20 + tipo - 3, su cifra en el marcador y 100 puntos
	ld b,a			;a15f
	ld hl,0bc20h		;a160   ; 0xBC20 objetos que lleva el jugador (5)
	add a,l			;a163
	ld l,a			;a164
	ld a,(hl)			;a165
	inc a			;a166
	cp 009h		;a167
	jr c,cuenta_objeto		;a169
	ld a,009h		;a16b
cuenta_objeto:		; Cuantos lleva (C) [b03:BD3C]
	ld (hl),a			;a16d
	ld c,a			;a16e
	inc b			;a16f
	xor a			;a170
casilla_cifra:		; La cifra en el marcador: casilla 0x0420 + 4 * (tipo - 2) [b03:BD40]
	add a,004h		;a171
	djnz casilla_cifra		;a173
	ld hl,00420h		;a175
	add a,l			;a178
	ld l,a			;a179
	ld a,(iy+004h)		;a17a   ; +0x04 tipo
	cp 008h		;a17d
	jr z,borra_icono		;a17f
	push bc			;a181
	push hl			;a182
	call 04f5fh		;a183   ; orden_letras_98: La misma con la Y de origen 0x98
	ld a,0c0h		;a186
	ld (0bc32h),a		;a188   ; 0xBC32 Y de las letras en la pagina 3
	pop hl			;a18b
	pop bc			;a18c
	ld a,032h		;a18d
	call 04f68h		;a18f   ; letra: La letra A en la casilla HL
	ld a,c			;a192
	call 04f68h		;a193   ; letra: La letra A en la casilla HL
	ld a,001h		;a196
	call 05b2ch		;a198   ; suma_centenas: Suma A
borra_icono:		; Quita el icono: vuelve a pintar las cuatro casillas del mapa que tapaba [b03:BD6A]
	call 04f4dh		;a19b   ; orden_letras: Copia en 0xBDA0 la orden de b0
	ld e,(iy+006h)		;a19e   ; +0x06 sitio en el mapa (bajo)
	ld d,(iy+007h)		;a1a1   ; +0x07 sitio en el mapa (alto)
	ld hl,01000h		;a1a4
	add hl,de			;a1a7
	ld a,(hl)			;a1a8
	ld (0bc32h),a		;a1a9   ; 0xBC32 Y de las letras en la pagina 3
	ld l,(iy+00ah)		;a1ac   ; +0x0A casilla de pantalla (baja)
	ld h,(iy+00bh)		;a1af   ; +0x0B casilla de pantalla (alta)
	ld a,(de)			;a1b2
	call 04f68h		;a1b3   ; letra: La letra A en la casilla HL
	inc hl			;a1b6
	inc de			;a1b7
	ld a,(de)			;a1b8
	call 04f68h		;a1b9   ; letra: La letra A en la casilla HL
	ex de,hl			;a1bc
	ld bc,0001fh		;a1bd
	add hl,bc			;a1c0
	ex de,hl			;a1c1
	add hl,bc			;a1c2
	ld a,h			;a1c3
	and 003h		;a1c4
	ld h,a			;a1c6
	ld a,(de)			;a1c7
	call 04f68h		;a1c8   ; letra: La letra A en la casilla HL
	inc hl			;a1cb
	inc de			;a1cc
	ld a,(de)			;a1cd
	call 04f68h		;a1ce   ; letra: La letra A en la casilla HL
	ld a,(iy+004h)		;a1d1   ; el traje (8) sigue en b03:BDAB
	cp 008h		;a1d4
	jr z,traje		;a1d6
	call borra_ficha		;a1d8   ; borra_ficha: Borra los 16 bytes de IY
no_coge:		; Nada [b03:BDAA]
	ret			;a1db
traje:		; El traje: del 0 al 2 (con el 1 se cargan sus dibujos de b7:6280/0xA000; con el 2, los de b7:6300/6480) [b03:BDAB, la rutina cambia en el disco]
	ld a,(0bc25h)		;a1dc   ; 0xBC25 traje de los jugadores (0-2)
	cp 001h		;a1df
	jr nz,traje_2		;a1e1
	ld a,01bh		;a1e3
	call 05cceh		;a1e5   ; pon_r6: R#6 (juego)
	jp borra_ficha		;a1e8   ; borra_ficha: Borra los 16 bytes de IY
traje_2:		; Del 1 al 2 [b03:BDD5]
	cp 002h		;a1eb
	jr z,L_A1F7		;a1ed
	ld a,002h		;a1ef
	ld (0bc25h),a		;a1f1   ; 0xBC25 traje de los jugadores (0-2)
	jp borra_ficha		;a1f4   ; borra_ficha: Borra los 16 bytes de IY
L_A1F7:
	ld a,01ah		;a1f7
	call 05cceh		;a1f9   ; pon_r6: R#6 (juego)
	jp borra_ficha		;a1fc   ; borra_ficha: Borra los 16 bytes de IY
objeto_reloj:		; Reloj: 50 segundos mas (BCD, hasta 99) [b03:BE04]
	ld a,(0bd31h)		;a1ff   ; 0xBD31 reloj (BCD)
	add a,050h		;a202
	jr c,reloj_99		;a204
	daa			;a206
	jr nc,reloj_pon		;a207
reloj_99:		; Tope 99 [b03:BE0E]
	ld a,099h		;a209
reloj_pon:		; Al reloj y a lo dibujado [b03:BE10]
	ld (0bd31h),a		;a20b   ; 0xBD31 reloj (BCD)
	ld (0bd33h),a		;a20e   ; 0xBD33 reloj dibujado (BCD)
	jp borra_icono		;a211   ; borra_icono: Quita el icono
objeto_vida:		; Una vida mas (hasta 99) y su cara en el marcador [b03:BE19]
	ld a,(0bc11h)		;a214   ; 0xBC11 vidas de reserva (BCD)
	add a,001h		;a217   ; + 1
	daa			;a219   ; en BCD
	jr nc,vida_pon		;a21a
	ld a,099h		;a21c
vida_pon:		; En 0xBC11 y la cara en la casilla 0x0472 + vidas [b03:BE23]
	ld (0bc11h),a		;a21e   ; 0xBC11 vidas de reserva (BCD)
	ld hl,00472h		;a221
	add a,l			;a224   ; HL + A
	jr nc,L_A228		;a225
	inc h			;a227   ; acarreo
L_A228:
	ld l,a			;a228
	ld a,07bh		;a229
	call 04f68h		;a22b   ; letra: La letra A en la casilla HL
	jp borra_icono		;a22e   ; borra_icono: Quita el icono
objeto_puntos:		; 1.000 puntos [b03:BE36]
	ld a,010h		;a231
	call 05b2ch		;a233   ; suma_centenas: Suma A
	jp borra_icono		;a236   ; borra_icono: Quita el icono

; ----------------------------------------------------------------------
; ===== Los que sueltan enemigos =====
; ----------------------------------------------------------------------
nido:		; Objeto 9: suelta enemigos. Al entrar en la vista, cada 8 cuadros (+0x0A la recarga) intenta sacar uno (0xA277) [b03:BE3E]
	ld a,(iy+005h)		;a239   ; +0x05 estado
	and a			;a23c
	jr nz,nido_espera		;a23d
	inc (iy+005h)		;a23f   ; +0x05 estado
	ld (iy+009h),008h		;a242
	ld (iy+00ah),000h		;a246   ; +0x0A casilla de pantalla (baja)
	ret			;a24a
nido_espera:		; Estado 1: espera a entrar en la vista [b03:BE50]
	cp 001h		;a24b
	jr nz,nido_suelta		;a24d
	call L_9F7F		;a24f   ; objeto_entra: El objeto entra en la vista
	ret c			;a252
	ld a,(iy+005h)		;a253   ; +0x05 estado
nido_suelta:		; Estado 2: cuenta y suelta [b03:BE5B]
	cp 002h		;a256
	jr nz,nido_hecho		;a258
	dec (iy+009h)		;a25a
	jr nz,nido_vista		;a25d
	ld a,(iy+00ah)		;a25f   ; +0x0A casilla de pantalla (baja)
	ld (iy+009h),a		;a262
	call nido_saca		;a265   ; nido_saca: Si hay hueco de sprite y de enemigo
	jr nc,nido_vista		;a268
	ld (iy+009h),001h		;a26a
nido_vista:		; Si sale de la vista, espera [b03:BE73]
	call L_9F52		;a26e   ; objeto_en_vista: El objeto esta en las 24 filas que se ven? Cy = 1 si no
	ret nc			;a271
	ld (iy+005h),001h		;a272   ; +0x05 estado
nido_hecho:		; Nada [b03:BE7B]
	ret			;a276
nido_saca:		; Si hay hueco de sprite y de enemigo (0xCC00), uno nuevo: tipo 0x16 que revive como 6, en la columna y fila del nido, hacia la izquierda si +3 [b03:BE7C]
	push ix		;a277
	ld de,00020h		;a279
	ld ix,0dce0h		;a27c
	ld b,009h		;a280
L_A282:
	ld a,(ix+004h)		;a282   ; un hueco de sprite libre entre los 9?
	and a			;a285
	jr z,nido_busca		;a286
	add ix,de		;a288   ; el siguiente
	djnz L_A282		;a28a
	jr nido_lleno		;a28c   ; no hay
nido_busca:		; Busca enemigo libre [b03:BE93]
	ld ix,0cc00h		;a28e   ; 0xCC00 objetos (16 x 32 bytes)
	ld b,010h		;a292
L_A294:
	ld a,(ix+004h)		;a294
	and a			;a297
	jr z,nido_nuevo		;a298
	add ix,de		;a29a
	djnz L_A294		;a29c
nido_lleno:		; Cy = 1: no cabe [b03:BEA3]
	pop ix		;a29e
	scf			;a2a0   ; Cy = 1
	ret			;a2a1
nido_nuevo:		; El nuevo [b03:BEA7]
	ld a,(iy+003h)		;a2a2   ; +0x03 color
	and a			;a2a5
	jr z,L_A2AA		;a2a6
	ld a,0ffh		;a2a8
L_A2AA:
	ld (ix+007h),a		;a2aa   ; +0x07 paso del salto
	ld (ix+01eh),006h		;a2ad   ; +0x1E cuadros quieto
	ld a,(iy+001h)		;a2b1   ; +0x01 X del sprite
	ld (ix+00bh),a		;a2b4   ; +0x0B X
	ld a,(iy+008h)		;a2b7   ; +0x08 fila
	ld (ix+00ch),a		;a2ba   ; +0x0C postura base
	xor a			;a2bd
	ld (ix+00dh),a		;a2be   ; +0x0D mira a la izquierda
	ld (ix+005h),a		;a2c1   ; +0x05 paso de la animacion
	ld (ix+004h),016h		;a2c4
	pop ix		;a2c8
	and a			;a2ca   ; Cy = 0
	ret			;a2cb

; ----------------------------------------------------------------------
; ===== Los pinchos =====
; ----------------------------------------------------------------------
pinchos:		; Objeto 0x0A: una franja que mata al jugador que se pone encima (de 8 a 24 puntos por debajo y tan ancha como el nibble alto de +3 x 16) [b03:BED1]
	ld a,(iy+005h)		;a2cc   ; +0x05 estado
	and a			;a2cf
	jr nz,pinchos_espera		;a2d0
	inc (iy+005h)		;a2d2   ; +0x05 estado
pinchos_espera:		; Espera a entrar en la vista [b03:BEDA]
	cp 001h		;a2d5
	jr nz,pinchos_mira		;a2d7
	call L_9F7F		;a2d9   ; objeto_entra: El objeto entra en la vista
	ret c			;a2dc
	ld a,(iy+005h)		;a2dd   ; +0x05 estado
pinchos_mira:		; Mira a los dos jugadores [b03:BEE5]
	cp 002h		;a2e0
	jr nz,pinchos_nada		;a2e2
	call pinchos_toca		;a2e4   ; pinchos_toca: El jugador IX dentro
	ld a,(0bc09h)		;a2e7   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	and a			;a2ea
	jr z,pinchos_vista		;a2eb
	push ix		;a2ed   ; guarda IX
	ld ix,0dc20h		;a2ef   ; 0xDC20 jugador 2
	call pinchos_toca		;a2f3   ; pinchos_toca: El jugador IX dentro
	pop ix		;a2f6
pinchos_vista:		; Si sale de la vista, espera [b03:BEFD]
	call L_9F52		;a2f8   ; objeto_en_vista: El objeto esta en las 24 filas que se ven? Cy = 1 si no
	ret nc			;a2fb
	ld (iy+005h),001h		;a2fc   ; +0x05 estado
	ret			;a300
pinchos_toca:		; El jugador IX dentro: muere, sonido 1 [b03:BF06]
	ld a,(iy+000h)		;a301   ; +0x00 Y del sprite
	ld b,(ix+00ah)		;a304   ; +0x0A Y de los pies
	sub b			;a307
	cp 0f8h		;a308
	jr nc,pinchos_no		;a30a
	cp 0e8h		;a30c
	jr c,pinchos_no		;a30e
	ld a,(iy+001h)		;a310   ; +0x01 X del sprite
	sub 008h		;a313
	ld b,(ix+00bh)		;a315   ; +0x0B X
	cp b			;a318
	jr nc,pinchos_no		;a319
	ld a,(iy+003h)		;a31b   ; +0x03 color
	and 00fh		;a31e
	rrca			;a320   ; nibble alto
	rrca			;a321
	rrca			;a322
	rrca			;a323   ; abajo
	add a,(iy+001h)		;a324   ; +0x01 X del sprite
	sub 008h		;a327
	cp b			;a329
	jr c,pinchos_no		;a32a
	ld a,001h		;a32c
	ld (0bd6bh),a		;a32e   ; 0xBD6B vida perdida o tiempo acabado
	ld a,001h		;a331
	call 057b4h		;a333   ; pide_sonido: Efecto A
	ret			;a336
pinchos_no:		; Nada [b03:BF3C]
	ret			;a337
pinchos_nada:		; Nada [b03:BF3D]
	ret			;a338

; ----------------------------------------------------------------------
; ===== La entrada escondida a la fase de bonificacion =====
; ----------------------------------------------------------------------
entrada_bonus:		; Objeto 0x0B: tapado por una pared; al romperla, el que lo toca va a la fase de bonificacion numero (ultima cifra del reloj, 10 si es 0; en la segunda vuelta al azar). Despues de usarla una vez (0xBD3F), desaparece [b03:BF3E]
	ld a,(iy+005h)		;a339   ; +0x05 estado
	and a			;a33c
	jr nz,entrada_espera		;a33d
	ld a,(0bd3fh)		;a33f
	and a			;a342
	jr z,entrada_nace		;a343
	xor a			;a345
	ld (0bd3fh),a		;a346
	jp borra_ficha		;a349   ; borra_ficha: Borra los 16 bytes de IY
entrada_nace:		; Estado 1 [b03:BF51]
	inc (iy+005h)		;a34c   ; +0x05 estado
	ld a,(iy+005h)		;a34f   ; +0x05 estado
entrada_espera:		; Espera a entrar en la vista [b03:BF57]
	cp 001h		;a352
	jr nz,entrada_mira		;a354
	call L_9F7F		;a356   ; objeto_entra: El objeto entra en la vista
	ret c			;a359
entrada_mira:		; Si la pared ya no esta y la toca un jugador... [b03:BF5F, la rutina cambia en el disco]
	ld l,(iy+006h)		;a35a   ; +0x06 sitio en el mapa (bajo)
	ld h,(iy+007h)		;a35d   ; +0x07 sitio en el mapa (alto)
	ld a,(hl)			;a360
	cp 050h		;a361   ; pared? (las casillas de 0x50 en adelante)
	jr nc,entrada_vista		;a363
	call toca_entrada		;a365   ; toca_entrada: El jugador IX a menos de 8 puntos? Cy = 0
	jr nc,L_A37D		;a368
	ld a,(0bc09h)		;a36a   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	and a			;a36d
	jr z,entrada_vista		;a36e
	push ix		;a370   ; guarda IX
	ld ix,0dc20h		;a372   ; 0xDC20 jugador 2
	call toca_entrada		;a376   ; toca_entrada: El jugador IX a menos de 8 puntos? Cy = 0
	pop ix		;a379
	jr c,entrada_vista		;a37b
L_A37D:
	ld a,(0bc13h)		;a37d   ; 0xBC13 segunda vuelta
	and a			;a380
	jr z,entrada_reloj		;a381
	ld a,r		;a383   ; al azar (el registro R)
	and 00fh		;a385
	cp 00ah		;a387
	jr c,a_bonus		;a389
	jr entrada_10		;a38b
entrada_reloj:		; Primera vuelta: la ultima cifra del reloj [b03:BF94]
	ld a,(0bd31h)		;a38d   ; 0xBD31 reloj (BCD)
	and 00fh		;a390
	jr nz,a_bonus		;a392
entrada_10:		; Un 0 (o en la segunda vuelta, de 10 a 15): la 10 [b03:BF9B]
	ld a,00ah		;a394
a_bonus:		; 0xBC19 = numero, fundido y fase superada [b03:BF9D]
	ld (0bc19h),a		;a396   ; 0xBC19 fase de bonificacion (contrarreloj)
	ld a,001h		;a399
	ld (0bd39h),a		;a39b   ; 0xBD39 fundido de la paleta (1 apaga, 2/3 enciende)
	ld (0bd6ch),a		;a39e   ; 0xBD6C fase superada
	jp borra_ficha		;a3a1   ; borra_ficha: Borra los 16 bytes de IY
entrada_vista:		; Si sale de la vista, espera [b03:BFAB]
	call L_9F52		;a3a4   ; objeto_en_vista: El objeto esta en las 24 filas que se ven? Cy = 1 si no
	ret nc			;a3a7
	ld (iy+005h),001h		;a3a8   ; +0x05 estado
	ret			;a3ac
toca_entrada:		; El jugador IX a menos de 8 puntos? Cy = 0 [b03:BFB4]
	ld a,(ix+000h)		;a3ad   ; +0x00 Y del sprite de arriba
	ld b,(iy+000h)		;a3b0   ; +0x00 Y del sprite
	sub b			;a3b3
	cp 0f8h		;a3b4   ; a menos de 8 puntos por un lado...
	jr nc,L_A3BC		;a3b6
	cp 008h		;a3b8   ; ...o por el otro
	jr nc,toca_no		;a3ba
L_A3BC:
	ld a,(ix+001h)		;a3bc   ; +0x01 X
	ld b,(iy+001h)		;a3bf   ; +0x01 X del sprite
	sub b			;a3c2
	cp 0f8h		;a3c3   ; a menos de 8 puntos por un lado...
	jr nc,toca_si		;a3c5
	cp 008h		;a3c7   ; ...o por el otro
	jr nc,toca_no		;a3c9
toca_si:		; Cy = 0 [b03:BFD2]
	and a			;a3cb   ; Cy = 0
	ret			;a3cc
toca_no:		; Cy = 1 [b03:BFD4]
	scf			;a3cd   ; Cy = 1
	ret			;a3ce
objeto_nada:		; Objeto 0x10: nada [b03:BFD6, la rutina cambia en el disco]
	ret			;a3cf

; ----------------------------------------------------------------------
; DATOS sin_lectores_a3d0: Sus bytes no se leen: la unica lectura medida
;   (tramo_guion, 0x7306) es con el mapa de la fase cargado en 0x9C00-0xBBFF
;   (fase 0: 226 de 227 lecturas con otro contenido, work/prueba_bufer.py)
;   0xa3d0..0xa400  (48 bytes)
DATA_sin_lectores_a3d0:
	defb 000h,000h,000h,000h,020h,080h,000h,080h,010h,024h,000h,000h,000h,000h,000h,000h	; a3d0  .... ....$......
	defb 000h,000h,000h,000h,080h,080h,080h,080h,004h,008h,001h,00ch,000h,000h,000h,000h	; a3e0  ................
	defb 000h,000h,000h,000h,080h,020h,000h,000h,00dh,00ch,00dh,00ch,000h,000h,000h,000h	; a3f0  ..... ..........

; ----------------------------------------------------------------------
; DATOS pisado_por_la_musica: Los 256 ultimos bytes del modulo: al empezar la
;   fase, b:71E7 carga la musica en 0xA400-0xBBFF encima
;   0xa400..0xa500  (256 bytes)
DATA_pisado_por_la_musica:
	defb 000h,000h,000h,000h,080h,000h,039h,090h,004h,000h,000h,008h,000h,000h,000h,000h	; a400  ......9.........
	defb 000h,000h,000h,010h,020h,000h,080h,090h,000h,000h,008h,000h,000h,000h,000h,000h	; a410  .... ...........
	defb 000h,000h,000h,000h,020h,000h,000h,080h,004h,00ch,008h,000h,000h,000h,000h,000h	; a420  .... ...........
	defb 000h,000h,000h,000h,090h,080h,000h,0b0h,015h,00dh,004h,005h,000h,000h,000h,000h	; a430  ................
	defb 000h,000h,000h,000h,020h,020h,080h,000h,004h,00ch,00ch,000h,000h,000h,000h,000h	; a440  ....  ..........
	defb 000h,000h,000h,000h,020h,080h,080h,001h,000h,005h,004h,000h,000h,000h,000h,000h	; a450  .... ...........
	defb 000h,000h,000h,000h,000h,080h,020h,090h,00ch,008h,004h,00ch,000h,000h,000h,000h	; a460  ...... .........
	defb 000h,000h,000h,000h,000h,080h,000h,000h,000h,014h,004h,004h,000h,000h,000h,000h	; a470  ................
	defb 000h,000h,000h,000h,000h,080h,020h,090h,009h,001h,000h,004h,000h,000h,000h,000h	; a480  ...... .........
	defb 000h,000h,000h,000h,000h,020h,020h,000h,004h,006h,008h,008h,000h,000h,000h,000h	; a490  .....  .........
	defb 000h,000h,000h,000h,000h,000h,000h,080h,001h,004h,00dh,000h,000h,000h,000h,000h	; a4a0  ................
	defb 000h,000h,000h,000h,080h,000h,000h,000h,004h,000h,000h,004h,000h,000h,000h,000h	; a4b0  ................
	defb 000h,000h,000h,000h,080h,000h,080h,040h,00bh,008h,008h,000h,000h,000h,000h,000h	; a4c0  .......@........
	defb 000h,000h,000h,000h,090h,000h,000h,000h,001h,008h,004h,00ch,000h,000h,000h,000h	; a4d0  ................
	defb 000h,000h,000h,000h,000h,000h,082h,000h,000h,004h,01ch,009h,000h,000h,000h,000h	; a4e0  ................
	defb 000h,000h,000h,000h,000h,000h,080h,000h,004h,008h,000h,000h,000h,000h,000h,000h	; a4f0  ................
