; ==========================================================================
; QUINPL - disquete MSX2+ - jefes
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08500


; ======================================================================
; CODIGO 0x8500..0x8546  (70 bytes)
; ======================================================================


L_8500:
	ld iy,0dce0h		;8500
	ld a,(iy+004h)		;8504
	and a			;8507
	jr z,L_850D		;8508
	call L_85BD		;850a
L_850D:
	ld de,00060h		;850d   ; la segunda pieza del jefe, 0x60 mas alla
	add iy,de		;8510
	ld a,(iy+004h)		;8512   ; si tiene tipo, su rutina
	and a			;8515
	jr z,L_851B		;8516
	call L_85BD		;8518
L_851B:
	ld iy,0dca0h		;851b
	ld b,004h		;851f
L_8521:
	push bc			;8521
	ld a,(iy+004h)		;8522
	and a			;8525
	jr nz,L_8533		;8526
L_8528:
	ld de,00010h		;8528   ; fichas de 16 bytes
	add iy,de		;852b   ; la siguiente
	pop bc			;852d
	djnz L_8521		;852e
	jp L_8584		;8530
L_8533:
	call L_8538		;8533
	jr L_8528		;8536
L_8538:
	ld hl,08546h		;8538
	add a,a			;853b   ; x2: palabras
	add a,l			;853c   ; HL + A
	jr nc,L_8540		;853d
	inc h			;853f
L_8540:
	ld l,a			;8540   ; la palabra de la tabla
	ld e,(hl)			;8541
	inc hl			;8542
	ld d,(hl)			;8543
	ex de,hl			;8544   ; y alli (como b03:A0BB)
	jp (hl)			;8545

; ----------------------------------------------------------------------
; DATOS tabla_enemigos_jefes: La rutina de cada tipo de cosa en las fases de
;   jefe (L_8538, 31 punteros): pieza_1b casi todas, pieza_18, pieza_1a y
;   explosion_jefe (0x95D5) para 0x1D y 0x1E
;   0x8546..0x8584  (62 bytes)
DATA_tabla_enemigos_jefes:
	defb 074h,08fh,074h,08fh,074h,08fh,074h,08fh,074h,08fh,074h,08fh,074h,08fh,074h,08fh	; 8546  t.t.t.t.t.t.t.t.
	defb 074h,08fh,074h,08fh,074h,08fh,074h,08fh,074h,08fh,074h,08fh,074h,08fh,074h,08fh	; 8556  t.t.t.t.t.t.t.t.
	defb 074h,08fh,074h,08fh,074h,08fh,074h,08fh,074h,08fh,074h,08fh,074h,08fh,074h,08fh	; 8566  t.t.t.t.t.t.t.t.
	defb 012h,090h,012h,090h,0e0h,08fh,074h,08fh,012h,090h,0d5h,095h,0d5h,095h	; 8576  ......t.......

; ======================================================================
; CODIGO 0x8584..0x85ad  (41 bytes)
; ======================================================================


L_8584:
	ld iy,0cf00h		;8584   ; 0xCF00 objetos (16 x 16 bytes)
	ld b,010h		;8588
L_858A:
	push bc			;858a
	ld a,(iy+004h)		;858b
	and a			;858e
	jr nz,L_859A		;858f
L_8591:
	ld de,00010h		;8591   ; fichas de 16 bytes
	add iy,de		;8594   ; la siguiente
	pop bc			;8596
	djnz L_858A		;8597
	ret			;8599
L_859A:
	call L_859F		;859a
	jr L_8591		;859d
L_859F:
	ld hl,085adh		;859f
	add a,a			;85a2   ; x2: palabras
	add a,l			;85a3   ; HL + A
	jr nc,L_85A7		;85a4
	inc h			;85a6
L_85A7:
	ld l,a			;85a7   ; la palabra de la tabla
	ld e,(hl)			;85a8
	inc hl			;85a9
	ld d,(hl)			;85aa
	ex de,hl			;85ab   ; y alli (como b03:A124)
	jp (hl)			;85ac

; ----------------------------------------------------------------------
; DATOS tabla_objetos_jefes: Los objetos en las fases de jefe (L_859F): los
;   ocho a 0x86AF
;   0x85ad..0x85bd  (16 bytes)
DATA_tabla_objetos_jefes:
	defb 0afh,086h,0afh,086h,0afh,086h,0afh,086h,0afh,086h,0afh,086h,0afh,086h,0afh,086h	; 85ad  ................

; ======================================================================
; CODIGO 0x85bd..0x85ce  (17 bytes)
; ======================================================================


L_85BD:
	ld hl,085ceh		;85bd   ; la tabla de las piezas del jefe (como b03:A16E)
	ld a,(iy+004h)		;85c0   ; el tipo de la pieza x 2
	add a,a			;85c3   ; x2: palabras
	add a,l			;85c4   ; HL + A
	jr nc,L_85C8		;85c5
	inc h			;85c7
L_85C8:
	ld l,a			;85c8   ; la palabra de la tabla
	ld e,(hl)			;85c9
	inc hl			;85ca
	ld d,(hl)			;85cb
	ex de,hl			;85cc   ; y alli (como b03:A17E)
	jp (hl)			;85cd

; ----------------------------------------------------------------------
; DATOS tabla_jefes: La rutina de cada jefe (L_85BD, 8 punteros): jefe_a,
;   jefe_b (0x8B9B), jefe_c (0x8D6F) y jefe_final (0x9211)
;   0x85ce..0x85de  (16 bytes)
DATA_tabla_jefes:
	defb 0a2h,087h,0a2h,087h,09bh,08bh,0a2h,087h,0a2h,087h,06fh,08dh,011h,092h,011h,092h	; 85ce  ..........o.....

; ======================================================================
; CODIGO 0x85de..0x8a7c  (1182 bytes)
; ======================================================================


huerfano_borra_ficha:		; Codigo sin llamar en jefes (ni call, ni jp, ni puntero): borra los 16 bytes de IY y pone +0 = 0xEC; es una rutina de la partida que se quedo en este modulo
	push iy		;85de
	pop hl			;85e0   ; HL = la ficha
	ld b,010h		;85e1
L_85E3:
	ld (hl),000h		;85e3
	inc hl			;85e5
	djnz L_85E3		;85e6
	ld (iy+000h),0ech		;85e8   ; sprite fuera (Y 0xEC)
	ret			;85ec
huerfano_borra_ficha_y_hueco:		; Codigo sin llamar en jefes: lo mismo que partida:8622 (borra la ficha IY y copia la ficha borrada a su hueco de 0xDCE0)
	ld a,(iy+00fh)		;85ed   ; +0x0F numero: el hueco es 0xDCE0 + numero * 32
	rrca			;85f0
	rrca			;85f1
	rrca			;85f2
	ld b,a			;85f3
	and 0e0h		;85f4
	ld e,a			;85f6
	ld a,b			;85f7
	and 003h		;85f8
	ld d,a			;85fa
	ld hl,0dce0h		;85fb   ; los huecos de 0xDCE0
	add hl,de			;85fe
	push hl			;85ff
	push iy		;8600
	pop hl			;8602   ; HL = la ficha
	push hl			;8603
	ld b,020h		;8604
L_8606:
	ld (hl),000h		;8606   ; la ficha a cero
	inc hl			;8608
	djnz L_8606		;8609
	ld (iy+000h),0ech		;860b   ; sprite fuera (Y 0xEC)
	ld (iy+010h),0ech		;860f
	pop hl			;8613   ; la ficha borrada al hueco (32 bytes)
	pop de			;8614
	ld bc,00020h		;8615
	ldir		;8618
	ret			;861a
huerfano_borra_hueco:		; Codigo sin llamar en jefes: lo mismo que partida:8650 (borra el hueco del numero de IY en 0xDCE0)
	push iy		;861b
	ld a,(iy+00fh)		;861d   ; +0x0F numero
	rrca			;8620
	rrca			;8621
	rrca			;8622
	ld b,a			;8623
	and 0e0h		;8624
	ld e,a			;8626
	ld a,b			;8627
	and 003h		;8628
	ld d,a			;862a
	ld hl,0dce0h		;862b   ; los huecos de 0xDCE0
	add hl,de			;862e
	push hl			;862f
	pop iy		;8630
	ld b,020h		;8632
L_8634:
	ld (hl),000h		;8634   ; a cero (32 bytes)
	inc hl			;8636
	djnz L_8634		;8637
	ld (iy+000h),0ech		;8639   ; sus dos sprites fuera (Y 0xEC)
	ld (iy+010h),0ech		;863d
	pop iy		;8641
	ret			;8643
L_8644:
	push iy		;8644
	pop hl			;8646   ; HL = la ficha
	ld b,010h		;8647
L_8649:
	ld (hl),000h		;8649
	inc hl			;864b
	djnz L_8649		;864c
	ret			;864e
huerfano_en_vista:		; Codigo sin llamar en jefes: la cosa IY esta en las 24 filas que se ven (0xBC7B)? Cy = 1 si no; como objeto_en_vista de la partida [b03:BB21]
	ld a,(iy+008h)		;864f
	ld b,a			;8652
	ld a,(0bc7bh)		;8653   ; 0xBC7B scroll: fila de casillas de arriba
	cp b			;8656
	jr z,L_865B		;8657
	jr nc,L_8662		;8659
L_865B:
	add a,018h		;865b
	cp b			;865d
	jr c,L_8662		;865e
	and a			;8660   ; Cy = 0
	ret			;8661
L_8662:
	scf			;8662   ; Cy = 1
	ret			;8663
huerfano_en_vista_2:		; Codigo sin llamar en jefes: como huerfano_en_vista, con 2 puntos de margen arriba
	ld a,(iy+008h)		;8664
	ld b,a			;8667
	ld a,(0bc7bh)		;8668   ; 0xBC7B scroll: fila de casillas de arriba
	ld c,a			;866b
	sub 002h		;866c
	jr nc,L_8672		;866e
	ld a,000h		;8670
L_8672:
	cp b			;8672
	jr z,L_8677		;8673
	jr nc,L_86AD		;8675
L_8677:
	ld a,c			;8677
	add a,01fh		;8678
	jr L_868C		;867a
huerfano_en_vista_3:		; Codigo sin llamar en jefes: otra variante (0x15 de margen)
	ld a,(iy+008h)		;867c   ; la Y de la cosa (+0x08) contra la de la pantalla (0xBC7B) + 2
	ld b,a			;867f
	ld a,(0bc7bh)		;8680   ; 0xBC7B scroll: fila de casillas de arriba
	add a,002h		;8683
	cp b			;8685
	jr z,L_868A		;8686
	jr nc,L_86AD		;8688
L_868A:
	add a,015h		;868a   ; + 0x15: por debajo de lo que se ve, Cy = 1
L_868C:
	cp b			;868c
	jr c,L_86AD		;868d
	inc (iy+005h)		;868f
	ld a,(0bc7bh)		;8692   ; 0xBC7B scroll: fila de casillas de arriba
	ld b,a			;8695
	ld a,(iy+008h)		;8696
	sub b			;8699
	and 01fh		;869a
	rlca			;869c   ; x2
	rlca			;869d   ; x4
	rlca			;869e   ; x8
	ld b,a			;869f
	ld a,0d0h		;86a0
	sub b			;86a2
	ld b,a			;86a3
	ld a,(0bc43h)		;86a4   ; 0xBC43 lineas de scroll dentro de la casilla
	add a,b			;86a7
	ld (iy+000h),a		;86a8
	and a			;86ab   ; Cy = 0
	ret			;86ac
L_86AD:
	scf			;86ad   ; Cy = 1
	ret			;86ae
L_86AF:
	ld a,(iy+005h)		;86af   ; estado 0: la salida del jugador (como b03:BB81)
	and a			;86b2
	jp nz,L_8751		;86b3
	ld a,(iy+008h)		;86b6   ; por debajo de la fila 0x17, no hace falta subir la pantalla
	cp 017h		;86b9
	jr c,L_86DE		;86bb
L_86BD:
	ld a,(0bc7bh)		;86bd   ; 0xBC7B scroll: fila de casillas de arriba
	ld b,a			;86c0
	ld a,(0bc4fh)		;86c1   ; 0xBC4F fila de arriba del todo del tablero
	cp b			;86c4
	jr c,L_86DE		;86c5
	jr z,L_86DE		;86c7
	push iy		;86c9
	call 04c1ah		;86cb   ; sube_pantalla: Sube todo una linea (juego)
	call 07445h		;86ce   ; pinta_fila: Cada cuadro de scroll pinta una de las 8 tiras de la fila de (juego)
	pop iy		;86d1
	ld b,(iy+008h)		;86d3
	ld a,(0bc7bh)		;86d6   ; 0xBC7B scroll: fila de casillas de arriba
	cp b			;86d9
	jr nc,L_86DE		;86da
	jr L_86BD		;86dc
L_86DE:
	ld a,(0bc7bh)		;86de   ; 0xBC7B scroll: fila de casillas de arriba
	ld b,a			;86e1
	ld a,(iy+008h)		;86e2
	sub b			;86e5
	and 01fh		;86e6
	rlca			;86e8   ; x2
	rlca			;86e9   ; x4
	rlca			;86ea   ; x8
	ld b,a			;86eb
	ld a,0d0h		;86ec
	sub b			;86ee
	ld b,a			;86ef
	ld a,(0bc43h)		;86f0   ; 0xBC43 lineas de scroll dentro de la casilla
	add a,b			;86f3
	ld (ix+00ah),a		;86f4
	ld a,(iy+001h)		;86f7
	ld (ix+00bh),a		;86fa
	ld a,(0bc09h)		;86fd   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	and a			;8700
	jr z,L_8751		;8701
	ld a,(0bd34h)		;8703   ; 0xBD34 fase especial
	cp 006h		;8706
	jr nz,L_870E		;8708
	ld a,00fh		;870a
	jr L_8711		;870c
L_870E:
	ld a,(iy+003h)		;870e
L_8711:
	ld b,a			;8711   ; el nibble alto: la distancia en Y del jugador 2
	and 0f0h		;8712
	add a,(ix+00ah)		;8714
	ld (ix+02ah),a		;8717
	ld a,b			;871a
	and 00fh		;871b   ; el bajo: en X
	rrca			;871d   ; nibble alto
	rrca			;871e
	rrca			;871f
	rrca			;8720   ; abajo
	add a,(ix+00bh)		;8721
	ld (ix+02bh),a		;8724
	ld a,(0bd34h)		;8727   ; 0xBD34 fase especial
	and a			;872a
	jr z,L_8751		;872b
	cp 006h		;872d
	jr z,L_8751		;872f
	ld a,(0bd35h)		;8731   ; 0xBD35 turno en la fase especial
	and a			;8734
	jr z,L_8745		;8735
	ld (ix+00ah),0dch		;8737
	ld (ix+000h),0ech		;873b   ; sprite fuera (Y 0xEC)
	ld (ix+010h),0ech		;873f
	jr L_8751		;8743
L_8745:
	ld (ix+02ah),0dch		;8745
	ld (ix+020h),0ech		;8749
	ld (ix+030h),0ech		;874d
L_8751:
	jp L_8644		;8751
L_8754:
	add a,l			;8754   ; HL + A
	jr nc,L_8758		;8755
	inc h			;8757   ; acarreo
L_8758:
	ld l,a			;8758
	ld a,(hl)			;8759
	ret			;875a

; ----------------------------------------------------------------------
; ===== Los jefes =====
; ----------------------------------------------------------------------
pieza_fuera:		; Borra la pieza IY (16 bytes) y quita su sprite [b15:70E0]
	push iy		;875b
	pop hl			;875d   ; HL = la ficha
	ld b,010h		;875e
pieza_fuera_bucle:		; Bucle [b15:70E5]
	ld (hl),000h		;8760
	inc hl			;8762
	djnz pieza_fuera_bucle		;8763
	ld (iy+000h),0ech		;8765   ; +0x00 Y del sprite
	ret			;8769
jefe_vencido:		; El jefe vencido: las cosas de 0xDCA0 a cero (0x878A) y en su sitio la explosion (una cosa 0x1E, b15:7F5A) [b15:70EF]
	ld b,(iy+00ah)		;876a   ; +0x0A Y
	ld c,(iy+00bh)		;876d   ; +0x0B X
	push bc			;8770
	call cosas_a_cero		;8771   ; cosas_a_cero: Las 16 cosas de 0xDCA0 a cero y sus sprites fuera
	ld a,01eh		;8774
	ld (0dca4h),a		;8776
	pop bc			;8779
	ld a,b			;877a
	ld (0dcaah),a		;877b
	ld a,c			;877e
	ld (0dcabh),a		;877f
	ld a,00ah		;8782
	ld (0bd34h),a		;8784   ; 0xBD34 fase especial
	jp 057f4h		;8787   ; silencio: Calla todo
cosas_a_cero:		; Las 16 cosas de 0xDCA0 a cero y sus sprites fuera [b15:710F]
	ld hl,0dca0h		;878a
	ld b,000h		;878d
cosas_a_cero_bucle:		; Bucle [b15:7114]
	ld (hl),000h		;878f   ; 256 bytes de 0xDCA0 a 0
	inc hl			;8791
	djnz cosas_a_cero_bucle		;8792
	ld b,010h		;8794   ; y las 16 Y a 0xEC
	ld hl,0dca0h		;8796
	ld de,00010h		;8799
cosas_fuera:		; Sprites fuera [b15:7121]
	ld (hl),0ech		;879c
	add hl,de			;879e
	djnz cosas_fuera		;879f
	ret			;87a1
jefe_a:		; Jefes de tipo 1, 3 y 4 (b03:A17F): estado 0 nace abajo a la derecha (Y 0x9F, X 0xC0) con sus piezas [b15:7127]
	ld a,(iy+005h)		;87a2   ; +0x05 estado
	and a			;87a5
	jr nz,jefe_a_anda		;87a6
	ld (iy+00ch),a		;87a8   ; +0x0C paso del dibujo
	ld (iy+007h),a		;87ab   ; +0x07 direccion (0 der, 0xFF izq)
	inc (iy+005h)		;87ae   ; +0x05 estado
	ld (iy+00ah),09fh		;87b1   ; +0x0A Y
	ld (iy+00bh),0c0h		;87b5   ; +0x0B X
	ld a,0ech		;87b9
	ld (iy+040h),a		;87bb   ; +0x40 pieza 3: Y
	ld (iy+050h),a		;87be   ; +0x50 pieza 4: Y
	ld a,005h		;87c1
	ld (iy+006h),a		;87c3   ; +0x06 cuadros
	ld (iy+009h),a		;87c6   ; +0x09 recarga
	ld (iy+008h),030h		;87c9   ; +0x08 cuenta
	ld (iy+00eh),020h		;87cd   ; +0x0E paso de la curva
	ld a,(iy+004h)		;87d1   ; +0x04 tipo
	cp 003h		;87d4
	jr nz,jefe_a_4		;87d6
	ld (iy+009h),003h		;87d8   ; +0x09 recarga
	jp jefe_a_dibujo		;87dc   ; jefe_a_dibujo: El dibujo segun tipo y direccion
jefe_a_4:		; El 4 con +9 = 2 [b15:7164]
	cp 004h		;87df
	jp nz,jefe_a_dibujo		;87e1   ; jefe_a_dibujo: El dibujo segun tipo y direccion
	ld (iy+009h),002h		;87e4   ; +0x09 recarga
	jp jefe_a_dibujo		;87e8   ; jefe_a_dibujo: El dibujo segun tipo y direccion
jefe_a_anda:		; Estado 1: anda de lado (0x8F0E), se vuelve hacia el jugador cada 0x20-0x3F cuadros; si toca al jugador, muere [b15:7170]
	cp 001h		;87eb
	jp nz,jefe_a_ataca		;87ed   ; jefe_a_ataca: Estado 2
	call toca_jefe_grande		;87f0   ; toca_jefe_grande: Choque con los jugadores con la caja grande
	dec (iy+006h)		;87f3   ; +0x06 cuadros
	jp nz,jefe_a_toca		;87f6   ; jefe_a_toca: Paso de la animacion y choque con los jugadores
	ld a,(iy+009h)		;87f9   ; +0x09 recarga
	ld (iy+006h),a		;87fc   ; +0x06 cuadros
	call jefe_bordes		;87ff   ; jefe_bordes: De lado un punto
	ld a,(iy+004h)		;8802   ; +0x04 tipo
	cp 004h		;8805
	jr nz,jefe_a_gira		;8807
	dec (iy+00eh)		;8809   ; +0x0E paso de la curva
	jr nz,jefe_a_gira		;880c
	ld a,r		;880e   ; al azar (el registro R)
	and 01fh		;8810
	add a,030h		;8812
	ld (iy+00eh),a		;8814   ; +0x0E paso de la curva
	ld a,(iy+007h)		;8817   ; +0x07 direccion (0 der, 0xFF izq)
	cpl			;881a
	ld (iy+007h),a		;881b   ; +0x07 direccion (0 der, 0xFF izq)
jefe_a_gira:		; Al acabarse la cuenta, estado 2 y mira hacia el jugador (el del turno) [b15:71A3]
	dec (iy+008h)		;881e   ; +0x08 cuenta
	jr nz,jefe_a_toca		;8821
	ld (iy+005h),002h		;8823   ; +0x05 estado
	ld (iy+006h),040h		;8827   ; +0x06 cuadros
	ld b,(ix+00bh)		;882b   ; +0x0B X
	ld a,(0bd35h)		;882e   ; 0xBD35 turno en la fase especial
	and a			;8831
	jr z,jefe_a_mira		;8832
	ld b,(ix+02bh)		;8834
jefe_a_mira:		; Hacia donde esta el jugador [b15:71BC]
	ld a,(iy+00bh)		;8837   ; +0x0B X
	cp b			;883a
	jr c,jefe_a_izq		;883b
	ld (iy+007h),000h		;883d   ; +0x07 direccion (0 der, 0xFF izq)
	jr jefe_a_cuenta		;8841
jefe_a_izq:		; A la izquierda [b15:71C8]
	ld (iy+007h),0ffh		;8843   ; +0x07 direccion (0 der, 0xFF izq)
jefe_a_cuenta:		; Cuenta nueva al azar [b15:71CC]
	ld a,r		;8847   ; al azar (el registro R)
	and 01fh		;8849
	add a,020h		;884b
	ld (iy+008h),a		;884d   ; +0x08 cuenta
jefe_a_toca:		; Paso de la animacion y choque con los jugadores (0x8897, 0x88A8) [b15:71D5]
	ld a,(0bd92h)		;8850   ; 0xBD92 contador de cuadros 2
	and 008h		;8853
	srl a		;8855   ; /2
	srl a		;8857   ; /4
	srl a		;8859   ; /8
	ld (iy+00ch),a		;885b   ; +0x0C paso del dibujo
	ld a,(ix+02ah)		;885e
	call cerca_y		;8861   ; cerca_y: Cy si la Y de A esta de 8 a 0x27 puntos por debajo del jefe
	jp nc,jefe_a_toca_j1		;8864   ; jefe_a_toca_j1: Con el jugador 1
	ld a,(ix+02bh)		;8867
	call cerca_x		;886a   ; cerca_x: Cy si la X de A esta a menos de 8 puntos del jefe
	jp nc,jefe_a_toca_j1		;886d   ; jefe_a_toca_j1: Con el jugador 1
jefe_mata:		; El jugador muere (0xBD6B) [b15:71F5]
	ld a,001h		;8870
	ld (0bd6bh),a		;8872   ; 0xBD6B vida perdida o tiempo acabado
	jp jefe_a_dibujo		;8875   ; jefe_a_dibujo: El dibujo segun tipo y direccion
jefe_a_toca_j1:		; Con el jugador 1 [b15:71FD]
	ld a,(ix+00ah)		;8878   ; +0x0A Y de los pies
	call cerca_y		;887b   ; cerca_y: Cy si la Y de A esta de 8 a 0x27 puntos por debajo del jefe
	jp nc,jefe_a_sigue		;887e   ; jefe_a_sigue: Sigue
	ld a,(ix+00bh)		;8881   ; +0x0B X
	call cerca_x		;8884   ; cerca_x: Cy si la X de A esta a menos de 8 puntos del jefe
	jp nc,jefe_a_sigue		;8887   ; jefe_a_sigue: Sigue
	jr jefe_mata		;888a
jefe_a_sigue:		; Sigue [b15:7211]
	ld a,(iy+004h)		;888c   ; +0x04 tipo
	cp 004h		;888f
	jp nz,jefe_a_dibujo		;8891   ; jefe_a_dibujo: El dibujo segun tipo y direccion
	jp jefe_a_golpes		;8894   ; jefe_a_golpes: Algun tiro le da?
cerca_y:		; Cy si la Y de A esta de 8 a 0x27 puntos por debajo del jefe [b15:721C]
	ld b,(iy+00ah)		;8897   ; +0x0A Y
	sub b			;889a
	cp 008h		;889b
	jr c,lejos_jefe		;889d
	cp 028h		;889f
	jp nc,lejos_jefe		;88a1   ; lejos_jefe: A = 0, NC
	scf			;88a4   ; Cy = 1
	ret			;88a5
lejos_jefe:		; A = 0, NC [b15:722B]
	xor a			;88a6
	ret			;88a7
cerca_x:		; Cy si la X de A esta a menos de 8 puntos del jefe [b15:722D]
	ld b,(iy+00bh)		;88a8   ; +0x0B X
	sub b			;88ab
	cp 008h		;88ac
	jr c,lejos_jefe		;88ae
	cp 0f8h		;88b0
	jp c,lejos_jefe		;88b2   ; lejos_jefe: A = 0, NC
	scf			;88b5   ; Cy = 1
	ret			;88b6
jefe_a_ataca:		; Estado 2: ataca soltando piezas (0x8B61, tipos 0x18 y 0x19) [b15:723C]
	cp 002h		;88b7
	jp nz,jefe_a_espera		;88b9   ; jefe_a_espera: Estado 3
	call toca_jefe_grande		;88bc   ; toca_jefe_grande: Choque con los jugadores con la caja grande
	ld (iy+00ch),002h		;88bf   ; +0x0C paso del dibujo
	dec (iy+006h)		;88c3   ; +0x06 cuadros
	jr nz,jefe_a_golpes		;88c6
	inc (iy+005h)		;88c8   ; +0x05 estado
	ld (iy+006h),010h		;88cb   ; +0x06 cuadros
	ld a,(iy+004h)		;88cf   ; +0x04 tipo
	cp 001h		;88d2
	jr z,jefe_a_suelta_18		;88d4
	cp 003h		;88d6
	jr z,jefe_a_suelta_19		;88d8
	ld l,01ah		;88da
	call suelta_pieza		;88dc   ; suelta_pieza: Una cosa de tipo L en 0xDCA0 en el sitio y direccion del jefe
	jr jefe_a_suelta_18		;88df
jefe_a_suelta_19:		; Una pieza 0x19 [b15:7266]
	ld l,019h		;88e1
	call suelta_pieza		;88e3   ; suelta_pieza: Una cosa de tipo L en 0xDCA0 en el sitio y direccion del jefe
jefe_a_suelta_18:		; Una pieza 0x18 [b15:726B]
	ld l,018h		;88e6
	call suelta_pieza		;88e8   ; suelta_pieza: Una cosa de tipo L en 0xDCA0 en el sitio y direccion del jefe
	jp jefe_a_dibujo		;88eb   ; jefe_a_dibujo: El dibujo segun tipo y direccion
jefe_a_golpes:		; Algun tiro le da? (0x890A) [b15:7273]
	push ix		;88ee
	ld ix,0dc40h		;88f0   ; 0xDC40 objetos del tablero
	ld b,006h		;88f4
jefe_a_golpes_bucle:		; Los seis tiros [b15:727B]
	push bc			;88f6
	call jefe_golpe		;88f7   ; jefe_golpe: El tiro IX le da al jefe IY segun su forma
	jp c,jefe_herido		;88fa   ; jefe_herido: Herido
	ld de,00010h		;88fd   ; fichas de 16 bytes
	add ix,de		;8900   ; la siguiente
	pop bc			;8902
	djnz jefe_a_golpes_bucle		;8903
	pop ix		;8905
	jp jefe_a_dibujo		;8907   ; jefe_a_dibujo: El dibujo segun tipo y direccion
jefe_golpe:		; El tiro IX le da al jefe IY segun su forma (tipos 1 y 3 con su caja) [b15:728F]
	ld a,(iy+004h)		;890a   ; +0x04 tipo
	cp 001h		;890d
	jr z,jefe_golpe_1		;890f
	cp 003h		;8911
	jr z,jefe_golpe_3		;8913
	ld a,(iy+00ah)		;8915   ; +0x0A Y
	ld b,(ix+000h)		;8918   ; +0x00 Y del sprite
	sub b			;891b
	cp 002h		;891c
	jp c,jefe_golpe_no		;891e   ; jefe_golpe_no: NC
	cp 00ch		;8921
	jr nc,jefe_golpe_no		;8923
	ld a,(iy+00bh)		;8925   ; +0x0B X
	ld b,(ix+001h)		;8928   ; +0x01 X del sprite
	sub b			;892b
	cp 008h		;892c
	jr c,jefe_golpe_abajo		;892e
	cp 0f8h		;8930
	jr c,jefe_golpe_no		;8932
jefe_golpe_abajo:		; Solo los tiros que suben [b15:72B9]
	ld a,(ix+005h)		;8934   ; solo los tiros que vuelan hacia arriba (como b15:72B9)
	cp 001h		;8937
	jr nz,jefe_golpe_pierde		;8939
	ld a,(ix+007h)		;893b   ; +0x07 direccion (0 izq, 1 der, 2 arriba, 3 abajo)
	cp 003h		;893e
	jr nz,jefe_golpe_pierde		;8940
	jr jefe_golpe_si		;8942
jefe_golpe_3:		; La caja del 3 [b15:72C9]
	ld b,(iy+00ah)		;8944   ; la caja del jefe 3 (como b15:72C9)
	ld a,(ix+000h)		;8947   ; +0x00 Y del sprite
	sub b			;894a
	cp 001h		;894b   ; debajo
	jr c,jefe_golpe_no		;894d
	cp 002h		;894f
	jr c,jefe_golpe_x2		;8951
	cp 008h		;8953   ; a menos de 8 puntos
	jr c,jefe_golpe_x		;8955
	cp 01ch		;8957
	jr c,jefe_golpe_x2		;8959
	jr jefe_golpe_no		;895b
jefe_golpe_1:		; La caja del 1 [b15:72E2]
	ld b,(iy+00ah)		;895d   ; la caja del jefe 1 (como b15:72E2)
	ld a,(ix+000h)		;8960   ; +0x00 Y del sprite
	sub b			;8963
	cp 001h		;8964   ; debajo
	jr c,jefe_golpe_no		;8966
	cp 00ch		;8968
	jr c,jefe_golpe_x2		;896a
	cp 018h		;896c   ; a menos de 0x18 puntos
	jr nc,jefe_golpe_no		;896e
jefe_golpe_x:		; En X [b15:72F5]
	ld a,(iy+00bh)		;8970   ; en X: a menos de 12 puntos (como b15:72F5)
	ld b,(ix+001h)		;8973   ; +0x01 X del sprite
	sub b			;8976
	cp 00ch		;8977
	jr c,jefe_golpe_frente		;8979
	cp 0f4h		;897b
	jr c,jefe_golpe_no		;897d
jefe_golpe_frente:		; Desde delante (direccion distinta) y volando: le da [b15:7304]
	ld a,(iy+007h)		;897f   ; desde delante y volando le da (como b15:7304)
	ld b,(ix+007h)		;8982   ; +0x07 direccion (0 izq, 1 der, 2 arriba, 3 abajo)
	cp b			;8985
	jr z,jefe_golpe_pierde		;8986
	ld a,(ix+005h)		;8988   ; volando
	cp 001h		;898b
	jr nz,jefe_golpe_pierde		;898d
jefe_golpe_si:		; El tiro rebota (0x16); Cy [b15:7314]
	ld (ix+004h),016h		;898f   ; +0x04 tipo (0x10 + objeto)
	ld (ix+006h),000h		;8993   ; +0x06 cuadros
	scf			;8997   ; Cy = 1
	ret			;8998
jefe_golpe_pierde:		; El tiro se pierde [b15:731E]
	ld (ix+004h),000h		;8999   ; +0x04 tipo (0x10 + objeto)
	ld (ix+000h),0ech		;899d   ; +0x00 Y del sprite
jefe_golpe_no:		; NC [b15:7326]
	xor a			;89a1
	ret			;89a2
jefe_golpe_x2:		; En X por el otro lado [b15:7328]
	ld a,(iy+00bh)		;89a3   ; en X por el otro lado (como b15:7328)
	ld b,(ix+001h)		;89a6   ; +0x01 X del sprite
	sub b			;89a9
	cp 00ch		;89aa
	jr c,jefe_golpe_pierde_2		;89ac
	cp 0f4h		;89ae
	jr c,jefe_golpe_no		;89b0
jefe_golpe_pierde_2:		; Se pierde [b15:7337]
	jr jefe_golpe_pierde		;89b2
jefe_herido:		; Herido: un golpe mas (+0x0F), sonido 9, estado 4 (16 cuadros) [b15:7339]
	pop bc			;89b4
	pop ix		;89b5
	inc (iy+00fh)		;89b7   ; +0x0F golpes
	ld a,009h		;89ba
	call 057b4h		;89bc   ; pide_sonido: Efecto A
	ld (iy+005h),004h		;89bf   ; +0x05 estado
	ld (iy+006h),010h		;89c3   ; +0x06 cuadros
	ld (iy+00ch),003h		;89c7   ; +0x0C paso del dibujo
	jr jefe_a_dibujo		;89cb
jefe_a_espera:		; Estado 3: espera [b15:7352]
	cp 003h		;89cd   ; estado 3: espera (como b15:7352)
	jr nz,jefe_a_herido		;89cf
	ld (iy+00ch),000h		;89d1   ; +0x0C paso del dibujo
	ld a,(iy+004h)		;89d5   ; el 1 con dibujo 0; los demas 1
	cp 001h		;89d8
	jr z,jefe_a_espera_cuenta		;89da
	ld (iy+00ch),001h		;89dc   ; +0x0C paso del dibujo
jefe_a_espera_cuenta:		; Cuenta y vuelve a andar; el 2, con una pausa al azar [b15:7365]
	dec (iy+006h)		;89e0   ; cuenta (como b15:7365)
	jr nz,jefe_a_dibujo		;89e3
	ld (iy+006h),003h		;89e5   ; y vuelve a andar
	ld (iy+005h),001h		;89e9   ; +0x05 estado
	ld a,(iy+004h)		;89ed   ; el 2, con pausa al azar
	cp 002h		;89f0
	jr nz,jefe_a_dibujo		;89f2
	ld a,r		;89f4   ; al azar (el registro R)
	and 003h		;89f6
	and a			;89f8
	jr nz,jefe_a_pausa		;89f9
	ld a,002h		;89fb
jefe_a_pausa:		; Guarda [b15:7382]
	ld (iy+009h),a		;89fd   ; +0x09 recarga
	jr jefe_a_dibujo		;8a00
jefe_a_herido:		; Estado 4: parpadea siete pasos (0x8A7C, 0x8A84, 0x8A8C segun el tipo); al cuarto golpe, vencido [b15:7387]
	dec (iy+006h)		;8a02   ; +0x06 cuadros
	jr nz,jefe_a_dibujo		;8a05
	ld (iy+006h),008h		;8a07   ; +0x06 cuadros
	inc (iy+00dh)		;8a0b   ; +0x0D paso
	ld a,(iy+00dh)		;8a0e   ; +0x0D paso
	cp 007h		;8a11
	jr nz,jefe_a_herido_dibujos		;8a13
	ld (iy+005h),001h		;8a15   ; +0x05 estado
	ld (iy+00dh),000h		;8a19   ; +0x0D paso
	ld a,(iy+00fh)		;8a1d   ; +0x0F golpes
	cp 004h		;8a20
	jp z,jefe_vencido		;8a22   ; jefe_vencido: El jefe vencido
	jr jefe_a_dibujo		;8a25
jefe_a_herido_dibujos:		; Los dibujos del parpadeo [b15:73AC]
	ld hl,08a7ch		;8a27
	ld a,(iy+004h)		;8a2a   ; +0x04 tipo
	cp 001h		;8a2d
	jr z,jefe_a_herido_pon		;8a2f
	ld hl,08a84h		;8a31
	cp 003h		;8a34
	jr z,jefe_a_herido_pon		;8a36
	ld hl,08a8ch		;8a38
jefe_a_herido_pon:		; Guarda [b15:73C0]
	ld a,(iy+00dh)		;8a3b   ; +0x0D paso
	call L_8754		;8a3e   ; b02 tabla_byte: A =
	ld (iy+00ch),a		;8a41   ; +0x0C paso del dibujo
jefe_a_dibujo:		; El dibujo segun tipo y direccion (0x8A94-0x8ADA) [b15:73C9]
	ld a,(iy+004h)		;8a44   ; +0x04 tipo
	cp 004h		;8a47
	jr nz,jefe_a_dibujo_1		;8a49
	ld hl,08acah		;8a4b
	ld a,(iy+007h)		;8a4e   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;8a51
	jr z,jefe_a_dibujo_4		;8a52
	ld hl,08adah		;8a54
jefe_a_dibujo_4:		; El 4 [b15:73DC]
	jr jefe_a_dibujo_pon		;8a57
jefe_a_dibujo_1:		; El 1 [b15:73DE]
	ld a,(iy+004h)		;8a59   ; +0x04 tipo
	cp 001h		;8a5c
	jr nz,jefe_a_dibujo_3		;8a5e
	ld hl,08a94h		;8a60
	ld a,(iy+007h)		;8a63   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;8a66
	jr z,jefe_a_dibujo_pon		;8a67
	ld hl,08aa0h		;8a69
jefe_a_dibujo_pon:		; Pinta [b15:73F1]
	jr $+126		;8a6c
jefe_a_dibujo_3:		; El 3 [b15:73F3]
	ld hl,08aach		;8a6e
	ld a,(iy+007h)		;8a71   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;8a74
	jr z,jefe_a_dibujo_pon		;8a75
	ld hl,08ab6h		;8a77
	jr jefe_a_dibujo_pon		;8a7a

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

; ======================================================================
; CODIGO 0x8aea..0x8d5f  (629 bytes)
; ======================================================================


jefe_piezas_sprites:		; Los cuatro sprites del jefe (+0, +0x10, +0x40, +0x50) con sus dibujos [b15:746F]
	ld a,(iy+00ch)		;8aea   ; +0x0C paso del dibujo
	add a,a			;8aed
	call L_8754		;8aee   ; b02 tabla_byte: A =
	ld (iy+002h),a		;8af1   ; +0x02 dibujo
	add a,004h		;8af4
	ld (iy+012h),a		;8af6   ; +0x12 dibujo del segundo
	inc hl			;8af9
	ld a,(hl)			;8afa
	ld (iy+022h),a		;8afb
	add a,004h		;8afe
	ld (iy+032h),a		;8b00
	ld a,(iy+00ah)		;8b03   ; +0x0A Y
	ld (iy+000h),a		;8b06   ; +0x00 Y del sprite
	ld (iy+010h),a		;8b09   ; +0x10 Y del segundo sprite
	add a,010h		;8b0c
	ld (iy+020h),a		;8b0e   ; +0x20 pieza 2: Y
	ld (iy+030h),a		;8b11
	ld a,(iy+00bh)		;8b14   ; +0x0B X
	ld (iy+001h),a		;8b17   ; +0x01 X del sprite
	ld (iy+011h),a		;8b1a
	ld (iy+021h),a		;8b1d   ; +0x21 pieza 2: X
	ld (iy+031h),a		;8b20
	ld a,(iy+004h)		;8b23   ; +0x04 tipo
	cp 003h		;8b26
	ret nz			;8b28
	ld a,(iy+020h)		;8b29   ; +0x20 pieza 2: Y
	ld (iy+040h),a		;8b2c   ; +0x40 pieza 3: Y
	ld (iy+050h),a		;8b2f   ; +0x50 pieza 4: Y
	ld b,0f0h		;8b32
	ld a,(iy+007h)		;8b34   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;8b37
	jr nz,jefe_piezas_x		;8b38
	ld b,010h		;8b3a
jefe_piezas_x:		; La X de las piezas de abajo [b15:74C1]
	ld a,(iy+021h)		;8b3c   ; +0x21 pieza 2: X
	add a,b			;8b3f
	ld (iy+041h),a		;8b40   ; +0x41 pieza 3: X
	ld (iy+051h),a		;8b43   ; +0x51 pieza 4: X
	ld hl,08ac0h		;8b46
	ld a,(iy+007h)		;8b49   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;8b4c
	jr z,jefe_piezas_dibujo		;8b4d
	ld hl,08ac5h		;8b4f
jefe_piezas_dibujo:		; El dibujo de las de abajo [b15:74D7]
	ld a,(iy+00ch)		;8b52   ; +0x0C paso del dibujo
	call L_8754		;8b55   ; b02 tabla_byte: A =
	ld (iy+042h),a		;8b58   ; +0x42 pieza 3: dibujo
	add a,004h		;8b5b
	ld (iy+052h),a		;8b5d   ; +0x52 pieza 4: dibujo
	ret			;8b60
suelta_pieza:		; Una cosa de tipo L en 0xDCA0 en el sitio y direccion del jefe [b15:74E6]
	push iy		;8b61
	ld b,(iy+00ah)		;8b63   ; +0x0A Y
	ld c,(iy+00bh)		;8b66   ; +0x0B X
	ld h,(iy+007h)		;8b69   ; +0x07 direccion (0 der, 0xFF izq)
	push bc			;8b6c
	ld iy,0dca0h		;8b6d
	ld b,004h		;8b71
suelta_busca:		; Busca hueco libre [b15:74F8]
	ld a,(iy+004h)		;8b73   ; un hueco libre en las cosas (como b15:74F8)
	and a			;8b76
	jr z,suelta_pon		;8b77
	ld de,00010h		;8b79   ; siguiente (16 bytes)
	add iy,de		;8b7c   ; la siguiente
	djnz suelta_busca		;8b7e
	pop bc			;8b80
	pop iy		;8b81
	xor a			;8b83
	ret			;8b84
suelta_pon:		; La pone [b15:750A]
	ld (iy+004h),l		;8b85   ; +0x04 tipo
	pop bc			;8b88
	ld (iy+000h),b		;8b89   ; +0x00 Y del sprite
	ld (iy+001h),c		;8b8c   ; +0x01 X del sprite
	ld (iy+007h),h		;8b8f   ; +0x07 direccion (0 der, 0xFF izq)
	pop iy		;8b92
	ld a,00ah		;8b94
	call 057b4h		;8b96   ; pide_sonido: Efecto A
	scf			;8b99   ; Cy = 1
	ret			;8b9a
jefe_b:		; Jefe de tipo 2 (b03:A17F): nace abajo (Y 0xAF, X 0xC0) [b15:7520]
	ld a,(iy+005h)		;8b9b   ; +0x05 estado
	and a			;8b9e
	jr nz,jefe_b_anda		;8b9f
jefe_b_nace:		; Nace [b15:7526]
	inc (iy+005h)		;8ba1   ; +0x05 estado
	ld (iy+00ah),0afh		;8ba4   ; +0x0A Y
	ld (iy+00bh),0c0h		;8ba8   ; +0x0B X
	ld a,005h		;8bac
	ld (iy+006h),a		;8bae   ; +0x06 cuadros
	ld (iy+009h),a		;8bb1   ; +0x09 recarga
	ld (iy+008h),003h		;8bb4   ; +0x08 cuenta
	ld a,0ech		;8bb8
	ld (iy+040h),a		;8bba   ; +0x40 pieza 3: Y
	ld (iy+050h),a		;8bbd   ; +0x50 pieza 4: Y
	ld (iy+00dh),00ah		;8bc0   ; +0x0D paso
	jp jefe_b_dibujo_dir		;8bc4   ; jefe_b_dibujo_dir: Segun la direccion
jefe_b_anda:		; Estado 1: anda y salta hacia el jugador; suelta piezas 0x1C cada 20 pasos [b15:754C]
	cp 001h		;8bc7
	jr nz,jefe_b_salto		;8bc9
	call toca_jefe		;8bcb   ; toca_jefe: Con la caja pequena
	dec (iy+006h)		;8bce   ; +0x06 cuadros
	jp nz,jefe_b_golpes		;8bd1   ; jefe_b_golpes: Algun tiro le da?
	ld a,(iy+009h)		;8bd4   ; +0x09 recarga
	ld (iy+006h),a		;8bd7   ; +0x06 cuadros
	call jefe_bordes		;8bda   ; jefe_bordes: De lado un punto
	jr c,jefe_b_salta		;8bdd
	ld b,(ix+00bh)		;8bdf   ; +0x0B X
	ld a,(0bd35h)		;8be2   ; 0xBD35 turno en la fase especial
	and a			;8be5
	jr z,jefe_b_mira		;8be6
	ld b,(ix+02bh)		;8be8
jefe_b_mira:		; Hacia el jugador [b15:7570]
	ld a,(iy+00bh)		;8beb   ; +0x0B X
	cp b			;8bee
	jr c,jefe_b_direccion		;8bef
	ld a,(iy+007h)		;8bf1   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;8bf4
	jr nz,jefe_b_salta		;8bf5
	jr jefe_b_suelta		;8bf7
jefe_b_direccion:		; Su direccion [b15:757E]
	ld a,(iy+007h)		;8bf9   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;8bfc
	jr z,jefe_b_salta		;8bfd
jefe_b_suelta:		; Cada 20 pasos una pieza 0x1C [b15:7584]
	dec (iy+00dh)		;8bff   ; +0x0D paso
	jr nz,jefe_b_golpes		;8c02
	ld (iy+00dh),014h		;8c04   ; +0x0D paso
	ld l,01ch		;8c08
	call suelta_pieza		;8c0a   ; suelta_pieza: Una cosa de tipo L en 0xDCA0 en el sitio y direccion del jefe
	jr jefe_b_golpes		;8c0d
jefe_b_salta:		; A saltar: 0x60 cuadros [b15:7594]
	inc (iy+005h)		;8c0f   ; +0x05 estado
	ld (iy+006h),060h		;8c12   ; +0x06 cuadros
	jp jefe_b_golpes		;8c16   ; jefe_b_golpes: Algun tiro le da?
jefe_b_salto:		; Estado 2: salta [b15:759E]
	cp 002h		;8c19
	jr nz,jefe_b_herido		;8c1b
	call toca_jefe		;8c1d   ; toca_jefe: Con la caja pequena
	dec (iy+006h)		;8c20   ; +0x06 cuadros
	jr z,jefe_b_vuelve		;8c23
	ld a,(0bd92h)		;8c25   ; 0xBD92 contador de cuadros 2
	and 004h		;8c28
	srl a		;8c2a
	srl a		;8c2c
	ld (iy+00ch),a		;8c2e   ; +0x0C paso del dibujo
	jr jefe_b_golpes		;8c31
jefe_b_vuelve:		; Da la vuelta [b15:75B8]
	ld (iy+006h),005h		;8c33   ; +0x06 cuadros
	ld (iy+005h),001h		;8c37   ; +0x05 estado
	ld a,(iy+007h)		;8c3b   ; +0x07 direccion (0 der, 0xFF izq)
	cpl			;8c3e
	ld (iy+007h),a		;8c3f   ; +0x07 direccion (0 der, 0xFF izq)
	jr jefe_b_golpes		;8c42
jefe_b_herido:		; Estado 3: herido [b15:75C9]
	dec (iy+006h)		;8c44   ; +0x06 cuadros
	jr nz,jefe_b_parpadeo		;8c47
	ld (iy+005h),001h		;8c49   ; +0x05 estado
	ld a,(iy+009h)		;8c4d   ; +0x09 recarga
	ld (iy+006h),a		;8c50   ; +0x06 cuadros
	inc (iy+00fh)		;8c53   ; +0x0F golpes
	ld a,009h		;8c56
	call 057b4h		;8c58   ; pide_sonido: Efecto A
	ld a,(iy+00fh)		;8c5b   ; +0x0F golpes
	cp 004h		;8c5e
	jp c,jefe_b_dibujo_dir		;8c60   ; jefe_b_dibujo_dir: Segun la direccion
	jp jefe_vencido		;8c63   ; jefe_vencido: El jefe vencido
jefe_b_parpadeo:		; Parpadeo [b15:75EB]
	ld a,(iy+006h)		;8c66   ; +0x06 cuadros
	and 010h		;8c69
	srl a		;8c6b   ; /2
	srl a		;8c6d   ; /4
	srl a		;8c6f   ; /8
	srl a		;8c71
	add a,002h		;8c73
	ld (iy+00ch),a		;8c75   ; +0x0C paso del dibujo
	jp jefe_b_dibujo_dir		;8c78   ; jefe_b_dibujo_dir: Segun la direccion
jefe_b_golpes:		; Algun tiro le da? (0x8CA1) [b15:7600]
	push ix		;8c7b
	ld ix,0dc40h		;8c7d   ; 0xDC40 objetos del tablero
	ld b,006h		;8c81
jefe_b_golpes_bucle:		; Los seis [b15:7608]
	push bc			;8c83
	call jefe_b_golpe		;8c84   ; jefe_b_golpe: El tiro IX le da
	pop bc			;8c87
	jr c,jefe_b_herido_ya		;8c88
	ld de,00010h		;8c8a   ; fichas de 16 bytes
	add ix,de		;8c8d   ; la siguiente
	djnz jefe_b_golpes_bucle		;8c8f
	pop ix		;8c91
	jr jefe_b_dibujo		;8c93
jefe_b_herido_ya:		; Herido: estado 3, 128 cuadros [b15:761A]
	pop ix		;8c95
	ld (iy+005h),003h		;8c97   ; +0x05 estado
	ld (iy+006h),080h		;8c9b   ; +0x06 cuadros
	jr jefe_b_dibujo		;8c9f
jefe_b_golpe:		; El tiro IX le da [b15:7626]
	ld a,(ix+004h)		;8ca1   ; +0x04 tipo (0x10 + objeto)
	and a			;8ca4
	ret z			;8ca5
	ld b,(iy+00ah)		;8ca6   ; +0x0A Y
	ld a,(ix+000h)		;8ca9   ; +0x00 Y del sprite
	sub b			;8cac
	cp 004h		;8cad
	jr c,jefe_b_golpe_no		;8caf
	cp 00ah		;8cb1
	jr nc,jefe_b_golpe_no		;8cb3
	ld a,(iy+007h)		;8cb5   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;8cb8
	jr nz,jefe_b_golpe_x		;8cb9
	ld b,(iy+00bh)		;8cbb   ; +0x0B X
	ld a,(ix+001h)		;8cbe   ; +0x01 X del sprite
	sub b			;8cc1
	cp 014h		;8cc2
	jr c,jefe_b_golpe_no		;8cc4
	cp 01eh		;8cc6
	jr nc,jefe_b_golpe_no		;8cc8
	ld a,(ix+007h)		;8cca   ; +0x07 direccion (0 izq, 1 der, 2 arriba, 3 abajo)
	and a			;8ccd
	jr nz,jefe_b_golpe_pierde		;8cce
	ld a,(ix+005h)		;8cd0   ; +0x05 paso (0 nuevo, 1 vuela, 2-3 clavado, 4 sobre otro)
	cp 001h		;8cd3
	jr nz,jefe_b_golpe_pierde		;8cd5
jefe_b_golpe_si:		; Rebota, Cy [b15:765C]
	ld (ix+004h),016h		;8cd7   ; +0x04 tipo (0x10 + objeto)
	ld (ix+006h),000h		;8cdb   ; +0x06 cuadros
	scf			;8cdf   ; Cy = 1
	ret			;8ce0
jefe_b_golpe_pierde:		; Se pierde [b15:7666]
	ld (ix+004h),000h		;8ce1   ; +0x04 tipo (0x10 + objeto)
	ld (ix+000h),0ech		;8ce5   ; +0x00 Y del sprite
jefe_b_golpe_no:		; NC [b15:766E]
	xor a			;8ce9
	ret			;8cea
jefe_b_golpe_x:		; En X [b15:7670]
	ld a,(iy+00bh)		;8ceb   ; +0x0B X
	ld b,(ix+001h)		;8cee   ; +0x01 X del sprite
	sub b			;8cf1
	cp 002h		;8cf2
	jr c,jefe_b_golpe_no		;8cf4
	cp 00ch		;8cf6
	jr nc,jefe_b_golpe_no		;8cf8
	ld a,(ix+007h)		;8cfa   ; +0x07 direccion (0 izq, 1 der, 2 arriba, 3 abajo)
	and a			;8cfd
	jr z,jefe_b_golpe_pierde		;8cfe
	ld a,(ix+005h)		;8d00   ; +0x05 paso (0 nuevo, 1 vuela, 2-3 clavado, 4 sobre otro)
	cp 001h		;8d03
	jr nz,jefe_b_golpe_no		;8d05
	jr jefe_b_golpe_si		;8d07
jefe_b_dibujo:		; El dibujo (paso de 0xBD92) [b15:768E]
	ld a,(0bd92h)		;8d09   ; 0xBD92 contador de cuadros 2
	and 010h		;8d0c
	srl a		;8d0e   ; /2
	srl a		;8d10   ; /4
	srl a		;8d12   ; /8
	srl a		;8d14
	ld (iy+00ch),a		;8d16   ; +0x0C paso del dibujo
jefe_b_dibujo_dir:		; Segun la direccion (0x8D5F, 0x8D67) [b15:769E]
	ld a,(iy+007h)		;8d19   ; +0x07 direccion (0 der, 0xFF izq)
	ld hl,08d5fh		;8d1c
	and a			;8d1f
	jr z,jefe_b_dibujo_pon		;8d20
	ld hl,08d67h		;8d22
jefe_b_dibujo_pon:		; Pinta [b15:76AA]
	ld a,(iy+00ch)		;8d25   ; +0x0C paso del dibujo
	add a,a			;8d28
	call L_8754		;8d29   ; b02 tabla_byte: A =
	ld (iy+002h),a		;8d2c   ; +0x02 dibujo
	add a,004h		;8d2f
	ld (iy+012h),a		;8d31   ; +0x12 dibujo del segundo
	inc hl			;8d34
	ld a,(hl)			;8d35
	ld (iy+022h),a		;8d36
	add a,004h		;8d39
	ld (iy+032h),a		;8d3b
	ld a,(iy+00ah)		;8d3e   ; +0x0A Y
	ld (iy+000h),a		;8d41   ; +0x00 Y del sprite
	ld (iy+010h),a		;8d44   ; +0x10 Y del segundo sprite
	ld (iy+020h),a		;8d47   ; +0x20 pieza 2: Y
	ld (iy+030h),a		;8d4a
	ld a,(iy+00bh)		;8d4d   ; +0x0B X
	ld (iy+001h),a		;8d50   ; +0x01 X del sprite
	ld (iy+011h),a		;8d53
	add a,010h		;8d56
	ld (iy+021h),a		;8d58   ; +0x21 pieza 2: X
	ld (iy+031h),a		;8d5b
	ret			;8d5e

; ----------------------------------------------------------------------
; DATOS jefe_b_dibujos: Los dibujos del jefe 2 por direccion [b15:76E4]
;   0x8d5f..0x8d6f  (16 bytes)
DATA_jefe_b_dibujos:
	defb 080h,0a0h,088h,0a8h,090h,0b0h,098h,0b8h,0e0h,0c0h,0e8h,0c8h,0f0h,0d0h,0f8h,0d8h	; 8d5f  ................

; ======================================================================
; CODIGO 0x8d6f..0x8ec2  (339 bytes)
; ======================================================================


jefe_c:		; Jefe de tipo 5 (b03:A17F) [b15:76F4]
	ld a,(iy+005h)		;8d6f   ; +0x05 estado
	and a			;8d72
	jr nz,jefe_c_vuela		;8d73
	jp jefe_b_nace		;8d75   ; jefe_b_nace: Nace
jefe_c_vuela:		; Estado 1: vuela en curva (0x8EC2) [b15:76FD]
	cp 001h		;8d78
	jr nz,jefe_c_ataca		;8d7a
	call toca_jefe		;8d7c   ; toca_jefe: Con la caja pequena
	dec (iy+006h)		;8d7f   ; +0x06 cuadros
	jr nz,jefe_c_curva		;8d82
	ld (iy+006h),002h		;8d84   ; +0x06 cuadros
	call jefe_bordes		;8d88   ; jefe_bordes: De lado un punto
jefe_c_curva:		; Al acabar la curva, hacia el jugador [b15:7710]
	ld a,(iy+00eh)		;8d8b   ; +0x0E paso de la curva
	cp 020h		;8d8e
	jr nz,jefe_c_paso		;8d90
	ld (iy+00eh),000h		;8d92   ; +0x0E paso de la curva
	ld b,(ix+00bh)		;8d96   ; +0x0B X
	ld a,(0bd35h)		;8d99   ; 0xBD35 turno en la fase especial
	and a			;8d9c
	jr z,jefe_c_mira		;8d9d
	ld b,(ix+02bh)		;8d9f
jefe_c_mira:		; Direccion [b15:7727]
	ld a,(iy+00bh)		;8da2   ; +0x0B X
	cp b			;8da5
	jr c,jefe_c_izq		;8da6
	ld (iy+007h),000h		;8da8   ; +0x07 direccion (0 der, 0xFF izq)
	jr jefe_c_cuenta		;8dac
jefe_c_izq:		; Izquierda [b15:7733]
	ld (iy+007h),0ffh		;8dae   ; +0x07 direccion (0 der, 0xFF izq)
jefe_c_cuenta:		; Cuenta al azar [b15:7737]
	dec (iy+008h)		;8db2   ; +0x08 cuenta
	jr nz,jefe_c_paso		;8db5
	ld a,r		;8db7   ; al azar (el registro R)
	and 007h		;8db9
	add a,002h		;8dbb
	ld (iy+008h),a		;8dbd   ; +0x08 cuenta
	ld (iy+005h),002h		;8dc0   ; +0x05 estado
	ld (iy+00eh),000h		;8dc4   ; +0x0E paso de la curva
	jr jefe_c_dibujo		;8dc8
jefe_c_paso:		; Paso de la curva [b15:774F]
	ld a,(iy+00eh)		;8dca   ; +0x0E paso de la curva
	ld hl,08ec2h		;8dcd
jefe_c_y:		; Y + la curva [b15:7755]
	call L_8754		;8dd0   ; b02 tabla_byte: A =
	ld b,(iy+00ah)		;8dd3   ; +0x0A Y
	add a,b			;8dd6
	ld (iy+00ah),a		;8dd7   ; +0x0A Y
	inc (iy+00eh)		;8dda   ; +0x0E paso de la curva
	ld a,(0bd92h)		;8ddd   ; 0xBD92 contador de cuadros 2
	and 008h		;8de0
	srl a		;8de2   ; /2
	srl a		;8de4   ; /4
	srl a		;8de6   ; /8
	ld (iy+00ch),a		;8de8   ; +0x0C paso del dibujo
	jr jefe_c_dibujo		;8deb
jefe_c_ataca:		; Estado 2: ataca [b15:7772]
	cp 002h		;8ded
	jp nz,jefe_c_baja		;8def   ; jefe_c_baja: Estado 3
	call toca_jefe		;8df2   ; toca_jefe: Con la caja pequena
	call jefe_bordes		;8df5   ; jefe_bordes: De lado un punto
	ld a,(0bd92h)		;8df8   ; 0xBD92 contador de cuadros 2
	and 008h		;8dfb
	srl a		;8dfd   ; /2
	srl a		;8dff   ; /4
	srl a		;8e01   ; /8
	ld (iy+00ch),a		;8e03   ; +0x0C paso del dibujo
	ld a,(iy+00eh)		;8e06   ; +0x0E paso de la curva
	cp 02ch		;8e09
	jr nz,jefe_c_golpes		;8e0b
	ld (iy+00eh),000h		;8e0d   ; +0x0E paso de la curva
	ld (iy+005h),001h		;8e11   ; +0x05 estado
	jp jefe_c_dibujo		;8e15   ; jefe_c_dibujo: Dibujo
jefe_c_golpes:		; Golpes de los tiros [b15:779D]
	push ix		;8e18
	ld ix,0dc40h		;8e1a   ; 0xDC40 objetos del tablero
	ld b,006h		;8e1e
jefe_c_golpes_bucle:		; Los seis [b15:77A5]
	push bc			;8e20
	call jefe_c_golpe		;8e21   ; jefe_c_golpe: El tiro IX le da
	jr c,jefe_c_herido		;8e24
	ld de,00010h		;8e26   ; fichas de 16 bytes
	add ix,de		;8e29   ; la siguiente
	pop bc			;8e2b
	djnz jefe_c_golpes_bucle		;8e2c
jefe_c_curva_2:		; La otra curva (0x8EE2) [b15:77B3]
	pop ix		;8e2e
	ld hl,08ee2h		;8e30
	ld a,(iy+00eh)		;8e33   ; +0x0E paso de la curva
	jr jefe_c_y		;8e36
jefe_c_dibujo:		; Dibujo [b15:77BD]
	jp jefe_b_dibujo_dir		;8e38   ; jefe_b_dibujo_dir: Segun la direccion
jefe_c_herido:		; Herido [b15:77C0]
	pop bc			;8e3b
	ld (iy+005h),003h		;8e3c   ; +0x05 estado
	ld (iy+006h),080h		;8e40   ; +0x06 cuadros
	jr jefe_c_curva_2		;8e44
jefe_c_golpe:		; El tiro IX le da (los que suben no) [b15:77CB]
	ld a,(ix+004h)		;8e46   ; +0x04 tipo (0x10 + objeto)
	and a			;8e49
	ret z			;8e4a
	ld a,(ix+007h)		;8e4b   ; +0x07 direccion (0 izq, 1 der, 2 arriba, 3 abajo)
	cp 002h		;8e4e
	jr z,jefe_c_golpe_y		;8e50
	xor a			;8e52
	ret			;8e53
jefe_c_golpe_y:		; En Y [b15:77D9]
	ld b,(iy+000h)		;8e54   ; +0x00 Y del sprite
	ld a,(ix+000h)		;8e57   ; +0x00 Y del sprite
	sub b			;8e5a
	cp 004h		;8e5b
	jr c,jefe_c_golpe_x		;8e5d
	cp 00eh		;8e5f
	jr c,jefe_c_golpe_x		;8e61
	xor a			;8e63
	ret			;8e64
jefe_c_golpe_x:		; En X [b15:77EA]
	ld b,(iy+001h)		;8e65   ; +0x01 X del sprite
	ld a,(ix+001h)		;8e68   ; +0x01 X del sprite
	sub b			;8e6b
	cp 008h		;8e6c
	jr c,jefe_c_golpe_si		;8e6e
	cp 018h		;8e70
	jr c,jefe_c_golpe_si		;8e72
	xor a			;8e74
	ret			;8e75
jefe_c_golpe_si:		; Volando: rebota (Cy); clavado: se pierde [b15:77FB]
	ld a,(ix+005h)		;8e76   ; +0x05 paso (0 nuevo, 1 vuela, 2-3 clavado, 4 sobre otro)
	cp 001h		;8e79
	jr z,jefe_c_rebota		;8e7b
	ld (ix+004h),000h		;8e7d   ; +0x04 tipo (0x10 + objeto)
	ld (ix+000h),0ech		;8e81   ; +0x00 Y del sprite
	xor a			;8e85
	ret			;8e86
jefe_c_rebota:		; Rebota [b15:780C]
	ld (ix+004h),016h		;8e87   ; +0x04 tipo (0x10 + objeto)
	ld (ix+006h),000h		;8e8b   ; +0x06 cuadros
	scf			;8e8f   ; Cy = 1
	ret			;8e90
jefe_c_baja:		; Estado 3: baja hasta 0xAF [b15:7816]
	ld a,(iy+00ah)		;8e91   ; +0x0A Y
	cp 0afh		;8e94
	jr nc,jefe_c_herido_cuenta		;8e96
	inc (iy+00ah)		;8e98   ; +0x0A Y
jefe_c_herido_cuenta:		; Cuenta [b15:7820]
	dec (iy+006h)		;8e9b   ; +0x06 cuadros
	jp nz,jefe_b_parpadeo		;8e9e   ; jefe_b_parpadeo: Parpadeo
	ld (iy+005h),002h		;8ea1   ; +0x05 estado
	ld a,(iy+009h)		;8ea5   ; +0x09 recarga
	ld (iy+006h),a		;8ea8   ; +0x06 cuadros
	ld (iy+00eh),000h		;8eab   ; +0x0E paso de la curva
	inc (iy+00fh)		;8eaf   ; +0x0F golpes
	ld a,009h		;8eb2
	call 057b4h		;8eb4   ; pide_sonido: Efecto A
	ld a,(iy+00fh)		;8eb7   ; +0x0F golpes
	cp 003h		;8eba
	jp c,jefe_b_dibujo_dir		;8ebc   ; jefe_b_dibujo_dir: Segun la direccion
	jp jefe_vencido		;8ebf   ; jefe_vencido: El jefe vencido

; ----------------------------------------------------------------------
; DATOS jefe_c_curvas: Las curvas del jefe 5 [b15:7847]
;   0x8ec2..0x8f0e  (76 bytes)
DATA_jefe_c_curvas:
	defb 0fdh,0feh,0feh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; 8ec2  ................
	defb 000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,002h,002h,002h,003h	; 8ed2  ................
	defb 0fch,0fch,0fch,0fch,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0feh,0feh,0feh,0feh,0feh,0ffh	; 8ee2  ................
	defb 0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,002h,002h,002h	; 8ef2  ................
	defb 002h,002h,003h,003h,003h,003h,003h,003h,004h,004h,004h,004h	; 8f02  ............

; ======================================================================
; CODIGO 0x8f0e..0x9190  (642 bytes)
; ======================================================================


jefe_bordes:		; De lado un punto; en los bordes (0x10, 0xDF) da la vuelta; Cy si ha llegado [b15:7893]
	ld b,001h		;8f0e
	ld a,(iy+007h)		;8f10   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;8f13
	jr nz,jefe_bordes_mira		;8f14
	ld b,0ffh		;8f16
jefe_bordes_mira:		; Mira los bordes [b15:789D]
	ld a,(iy+00bh)		;8f18   ; de lado un punto (como b15:7893): en los bordes 0x10 y 0xE0 da la vuelta
	cp 010h		;8f1b
	jr c,jefe_borde_izq		;8f1d
	cp 0e0h		;8f1f
	jr nc,jefe_borde_der		;8f21
	add a,b			;8f23   ; X + B
	ld (iy+00bh),a		;8f24   ; +0x0B X
	xor a			;8f27
	ret			;8f28
jefe_borde_izq:		; El de la izquierda [b15:78AE]
	ld (iy+00bh),010h		;8f29   ; +0x0B X
	ld (iy+007h),0ffh		;8f2d   ; +0x07 direccion (0 der, 0xFF izq)
	scf			;8f31   ; Cy = 1
	ret			;8f32
jefe_borde_der:		; El de la derecha [b15:78B8]
	ld (iy+00bh),0dfh		;8f33   ; +0x0B X
	ld (iy+007h),000h		;8f37   ; +0x07 direccion (0 der, 0xFF izq)
	scf			;8f3b   ; Cy = 1
	ret			;8f3c
toca_jefe_grande:		; Choque con los jugadores con la caja grande (8 puntos a cada lado) [b15:78C2]
	ld de,0f8d8h		;8f3d
	ld hl,008f8h		;8f40
	jr toca_jefe_mira		;8f43
toca_jefe:		; Con la caja pequena [b15:78CA]
	ld de,0f8e8h		;8f45
	ld hl,008e8h		;8f48
toca_jefe_mira:		; El jugador del turno [b15:78D0]
	ld b,(ix+00ah)		;8f4b   ; +0x0A Y de los pies
	ld c,(ix+00bh)		;8f4e   ; +0x0B X
	ld a,(0bd35h)		;8f51   ; 0xBD35 turno en la fase especial
	and a			;8f54
	jr z,toca_jefe_caja		;8f55
	ld b,(ix+02ah)		;8f57
	ld c,(ix+02bh)		;8f5a
toca_jefe_caja:		; Dentro de la caja: muere [b15:78E2]
	ld a,(iy+00ah)		;8f5d   ; dentro de la caja del jefe en Y (como b15:78E2)
	sub b			;8f60
	cp e			;8f61
	ret c			;8f62
	cp d			;8f63
	ret nc			;8f64
	ld a,(iy+00bh)		;8f65   ; y en X
	sub c			;8f68
	cp h			;8f69
	jr c,jefe_mata_jugador		;8f6a
	cp l			;8f6c
	ret c			;8f6d
jefe_mata_jugador:		; El jugador muere (0xBD6B) [b15:78F3]
	ld a,001h		;8f6e
	ld (0bd6bh),a		;8f70   ; 0xBD6B vida perdida o tiempo acabado
	ret			;8f73

; ----------------------------------------------------------------------
; ===== Las piezas que sueltan los jefes =====
; ----------------------------------------------------------------------
pieza_1b:		; Pieza 0x1B (b03:A0BC): cae con su curva (0x91C1); con 0xBD40 en 8 o mas, se borra [b15:78F9]
	ld a,(0bd40h)		;8f74
	cp 008h		;8f77
	jp nc,pieza_fuera		;8f79   ; pieza_fuera: Borra la pieza IY
	ld a,(iy+005h)		;8f7c   ; +0x05 estado
	and a			;8f7f
	jr nz,pieza_1b_cae		;8f80
	inc (iy+005h)		;8f82   ; +0x05 estado
	ld a,r		;8f85   ; al azar (el registro R)
	and 003h		;8f87
	cp 003h		;8f89
	jr nz,pieza_1b_pon		;8f8b
	ld a,002h		;8f8d
pieza_1b_pon:		; Guarda [b15:7914]
	ld (iy+00eh),a		;8f8f   ; +0x0E paso de la curva
pieza_1b_cae:		; Cae [b15:7917]
	cp 001h		;8f92
	jp nz,pieza_1b_dibujo		;8f94   ; pieza_1b_dibujo: Dibujo 0xE0 + paso
	ld hl,091c1h		;8f97
	ld a,(iy+006h)		;8f9a   ; +0x06 cuadros
	cp 020h		;8f9d
	jr c,pieza_1b_curva		;8f9f
	ld a,(iy+000h)		;8fa1   ; +0x00 Y del sprite
	cp 0b2h		;8fa4
	jr c,pieza_1b_baja		;8fa6
	ld (iy+000h),0b2h		;8fa8   ; +0x00 Y del sprite
	inc (iy+005h)		;8fac   ; +0x05 estado
	ld (iy+006h),000h		;8faf   ; +0x06 cuadros
	jr pieza_1b_dibujo		;8fb3
pieza_1b_baja:		; 4 puntos [b15:793A]
	ld a,(iy+000h)		;8fb5   ; +0x00 Y del sprite
	add a,004h		;8fb8
	ld (iy+000h),a		;8fba   ; +0x00 Y del sprite
	jr pieza_1b_dibujo		;8fbd
pieza_1b_curva:		; La curva [b15:7944]
	call L_8754		;8fbf   ; b02 tabla_byte: A =
	ld b,(iy+000h)		;8fc2   ; +0x00 Y del sprite
	add a,b			;8fc5
	ld (iy+000h),a		;8fc6   ; +0x00 Y del sprite
	inc (iy+006h)		;8fc9   ; +0x06 cuadros
	jr pieza_1b_dibujo		;8fcc
pieza_1b_dibujo:		; Dibujo 0xE0 + paso [b15:7953]
	ld a,(0bd92h)		;8fce   ; 0xBD92 contador de cuadros 2
	and 010h		;8fd1
	srl a		;8fd3
	add a,0e0h		;8fd5
	ld (iy+002h),a		;8fd7   ; +0x02 dibujo
	ld a,(iy+005h)		;8fda   ; +0x05 estado
	jp pieza_18_vuela		;8fdd   ; pieza_18_vuela: Vuela
pieza_1a:		; Pieza 0x1A: sube y baja (0x91E1) [b15:7965]
	ld a,(iy+005h)		;8fe0   ; la pieza 0x1A (como b15:7965)
	and a			;8fe3
	jr nz,pieza_1a_paso		;8fe4
	ld a,(iy+000h)		;8fe6   ; 8 puntos mas arriba
	sub 008h		;8fe9
	ld (iy+000h),a		;8feb   ; +0x00 Y del sprite
	ld (iy+00eh),001h		;8fee   ; +0x0E paso de la curva
	jr pieza_18_nace		;8ff2
pieza_1a_paso:		; Paso [b15:7979]
	inc (iy+006h)		;8ff4   ; +0x06 cuadros
	ld a,(iy+006h)		;8ff7   ; +0x06 cuadros
	cp 030h		;8ffa
	jr c,pieza_1a_curva		;8ffc
	xor a			;8ffe
	ld (iy+006h),a		;8fff   ; +0x06 cuadros
pieza_1a_curva:		; La curva [b15:7987]
	ld hl,091e1h		;9002
	call L_8754		;9005   ; b02 tabla_byte: A =
	ld b,(iy+000h)		;9008   ; +0x00 Y del sprite
	add a,b			;900b
	ld (iy+000h),a		;900c   ; +0x00 Y del sprite
	jp pieza_x		;900f   ; pieza_x: Y de lado
pieza_18:		; Piezas 0x18, 0x19 y 0x1C: dibujo 0x70 y su vuelo [b15:7997]
	ld a,(iy+005h)		;9012   ; +0x05 estado
	and a			;9015
	jr nz,pieza_18_vuela		;9016
pieza_18_nace:		; Nace [b15:799D]
	inc (iy+005h)		;9018   ; +0x05 estado
	ld (iy+002h),070h		;901b   ; +0x02 dibujo
	ld (iy+006h),000h		;901f   ; +0x06 cuadros
	ld a,(iy+004h)		;9023   ; +0x04 tipo
	cp 019h		;9026
	jr nz,pieza_x		;9028
	ld (iy+00eh),001h		;902a   ; +0x0E paso de la curva
	jr pieza_x		;902e
pieza_18_vuela:		; Vuela [b15:79B5]
	cp 001h		;9030
	jr nz,pieza_18_otra		;9032
	ld a,(iy+004h)		;9034   ; +0x04 tipo
	cp 01ch		;9037
	jp z,pieza_x		;9039   ; pieza_x: Y de lado
	inc (iy+006h)		;903c   ; +0x06 cuadros
	ld a,(iy+006h)		;903f   ; +0x06 cuadros
	cp 00eh		;9042
	jr c,pieza_18_curva		;9044
	ld a,(iy+000h)		;9046   ; +0x00 Y del sprite
	cp 0b2h		;9049
	jr c,pieza_18_3		;904b
	ld (iy+006h),000h		;904d   ; +0x06 cuadros
	inc (iy+005h)		;9051   ; +0x05 estado
	jr pieza_x		;9054
pieza_18_3:		; 3 puntos [b15:79DB]
	ld a,003h		;9056
	jr pieza_18_y		;9058
pieza_18_curva:		; De 0x9190 [b15:79DF]
	ld hl,09190h		;905a
	call L_8754		;905d   ; b02 tabla_byte: A =
pieza_18_y:		; Y + A [b15:79E5]
	ld b,(iy+000h)		;9060   ; +0x00 Y del sprite
	add a,b			;9063
	ld (iy+000h),a		;9064   ; +0x00 Y del sprite
	jr pieza_x		;9067
pieza_18_otra:		; Las otras curvas (0x91A1, 0x91B1) [b15:79EE]
	ld hl,091a1h		;9069
	ld a,(iy+00eh)		;906c   ; +0x0E paso de la curva
	and a			;906f
	jr z,pieza_18_paso		;9070
	ld hl,091b1h		;9072
	cp 001h		;9075
	jr z,pieza_18_paso		;9077
	ld hl,091c1h		;9079
	ld a,(iy+006h)		;907c   ; +0x06 cuadros
	and 01fh		;907f
	jr pieza_18_y2		;9081
pieza_18_paso:		; Paso [b15:7A08]
	ld a,(iy+006h)		;9083   ; +0x06 cuadros
	and 00fh		;9086
pieza_18_y2:		; Y + la curva [b15:7A0D]
	call L_8754		;9088   ; b02 tabla_byte: A =
	ld b,(iy+000h)		;908b   ; +0x00 Y del sprite
	add a,b			;908e
	ld (iy+000h),a		;908f   ; +0x00 Y del sprite
	inc (iy+006h)		;9092   ; +0x06 cuadros
pieza_x:		; Y de lado: 1 o 2 puntos (cada 4 pasos) [b15:7A1A]
	inc (iy+008h)		;9095   ; +0x08 cuenta
	ld a,(iy+00eh)		;9098   ; +0x0E paso de la curva
	cp 001h		;909b
	jr nz,pieza_x_paso		;909d
	ld a,(iy+008h)		;909f   ; +0x08 cuenta
	and 001h		;90a2
	and a			;90a4
	jr z,pieza_x_1		;90a5
	jr pieza_x_2		;90a7
pieza_x_paso:		; Paso [b15:7A2E]
	ld a,(iy+008h)		;90a9   ; +0x08 cuenta
	and 003h		;90ac
	cp 003h		;90ae
	jr nz,pieza_x_1		;90b0
pieza_x_2:		; 2 puntos [b15:7A37]
	ld b,002h		;90b2
	ld a,(iy+007h)		;90b4   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;90b7
	jr nz,pieza_x_pon		;90b8
	ld b,0feh		;90ba
	jr pieza_x_pon		;90bc
pieza_x_1:		; 1 punto [b15:7A43]
	ld b,001h		;90be
	ld a,(iy+007h)		;90c0   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;90c3
	jr nz,pieza_x_pon		;90c4
	ld b,0ffh		;90c6
pieza_x_pon:		; Guarda; fuera de los bordes se borra [b15:7A4D]
	ld a,(iy+001h)		;90c8   ; +0x01 X del sprite
	add a,b			;90cb
	ld (iy+001h),a		;90cc   ; +0x01 X del sprite
	cp 00ch		;90cf
	jr c,pieza_fuera_2		;90d1
	cp 0e4h		;90d3
	jr c,pieza_choques		;90d5
pieza_fuera_2:		; Se borra [b15:7A5C]
	jp pieza_fuera		;90d7   ; pieza_fuera: Borra la pieza IY
pieza_choques:		; La 0x1B se puede romper con los tiros; las demas matan al tocar [b15:7A5F]
	ld a,(iy+004h)		;90da   ; +0x04 tipo
	cp 01bh		;90dd
	jr nz,pieza_mata		;90df
	push ix		;90e1
	ld ix,0dc40h		;90e3   ; 0xDC40 objetos del tablero
	ld b,006h		;90e7
pieza_choques_bucle:		; Los seis tiros [b15:7A6E]
	push bc			;90e9
	call pieza_tiro		;90ea   ; pieza_tiro: El tiro IX
	jr c,pieza_choques_fin		;90ed
	ld de,00010h		;90ef   ; fichas de 16 bytes
	add ix,de		;90f2   ; la siguiente
	pop bc			;90f4
	djnz pieza_choques_bucle		;90f5
	pop ix		;90f7
	jr pieza_mata		;90f9
pieza_choques_fin:		; Fin [b15:7A80]
	pop bc			;90fb
	pop ix		;90fc
	jp pieza_fuera		;90fe   ; pieza_fuera: Borra la pieza IY
pieza_tiro:		; El tiro IX [b15:7A86]
	ld a,(ix+004h)		;9101   ; +0x04 tipo (0x10 + objeto)
	and a			;9104
	jr nz,pieza_tiro_y		;9105
	ret			;9107
pieza_tiro_y:		; En Y [b15:7A8D]
	ld a,(iy+000h)		;9108   ; +0x00 Y del sprite
	ld b,(ix+000h)		;910b   ; +0x00 Y del sprite
	sub b			;910e
	cp 008h		;910f
	jr c,pieza_tiro_x		;9111
	cp 0f8h		;9113
	jr nc,pieza_tiro_x		;9115
	xor a			;9117
	ret			;9118
pieza_tiro_x:		; En X [b15:7A9E]
	ld a,(iy+001h)		;9119   ; +0x01 X del sprite
	ld b,(ix+001h)		;911c   ; +0x01 X del sprite
	sub b			;911f
	cp 00ah		;9120
	jr c,pieza_tiro_vuela		;9122
	cp 0f6h		;9124
	jr nc,pieza_tiro_vuela		;9126
	xor a			;9128
	ret			;9129
pieza_tiro_vuela:		; Solo volando [b15:7AAF]
	ld a,(ix+005h)		;912a   ; +0x05 paso (0 nuevo, 1 vuela, 2-3 clavado, 4 sobre otro)
	cp 001h		;912d
	jr z,pieza_rota		;912f
	xor a			;9131
	ret			;9132
pieza_rota:		; El tiro rebota, sonido 5, 0xBD40 [b15:7AB8]
	ld (ix+004h),016h		;9133   ; +0x04 tipo (0x10 + objeto)
	ld (ix+006h),000h		;9137   ; +0x06 cuadros
	ld a,005h		;913b
	call 057b4h		;913d   ; pide_sonido: Efecto A
	ld a,(0bd40h)		;9140
	inc a			;9143
	ld (0bd40h),a		;9144
	scf			;9147   ; Cy = 1
	ret			;9148
pieza_mata:		; La caja: 0x0A/0xF6 la 0x1B, 0x04/0xFC las demas [b15:7ACE]
	ld a,(iy+004h)		;9149   ; +0x04 tipo
	cp 01bh		;914c
	jr nz,pieza_mata_caja		;914e
	ld hl,00af6h		;9150
	jr pieza_mata_j1		;9153
pieza_mata_caja:		; Caja pequena [b15:7ADA]
	ld hl,004fch		;9155
pieza_mata_j1:		; El jugador 1 [b15:7ADD]
	ld a,(ix+000h)		;9158   ; +0x00 Y del sprite
	ld b,(iy+000h)		;915b   ; +0x00 Y del sprite
	sub b			;915e
	cp h			;915f
	jr c,pieza_mata_x		;9160
	cp l			;9162
	jr c,pieza_mata_j2		;9163
pieza_mata_x:		; En X [b15:7AEA]
	ld a,(ix+001h)		;9165   ; +0x01 X del sprite
	ld b,(iy+001h)		;9168   ; +0x01 X del sprite
	sub b			;916b
	cp h			;916c
	jr c,pieza_mata_si		;916d
	cp l			;916f
	jr c,pieza_mata_j2		;9170
pieza_mata_si:		; Muere [b15:7AF7]
	jp jefe_mata_jugador		;9172   ; jefe_mata_jugador: El jugador muere
pieza_mata_j2:		; El jugador 2 [b15:7AFA]
	ld a,(ix+020h)		;9175   ; +0x20 jugador 2: Y
	ld b,(iy+000h)		;9178   ; +0x00 Y del sprite
	sub b			;917b
	cp h			;917c
	jr c,pieza_mata_x2		;917d
	cp l			;917f
	ret c			;9180
pieza_mata_x2:		; En X [b15:7B06]
	ld a,(ix+021h)		;9181
	ld b,(iy+001h)		;9184   ; +0x01 X del sprite
	sub b			;9187
	cp h			;9188
	jr c,pieza_mata_si2		;9189
	cp l			;918b
	ret c			;918c
pieza_mata_si2:		; Muere [b15:7B12]
	jp jefe_mata_jugador		;918d   ; jefe_mata_jugador: El jugador muere

; ----------------------------------------------------------------------
; DATOS piezas_curvas: Las curvas de las piezas (0x9190, 0x91A1, 0x91B1,
;   0x91C1, 0x91E1) [b15:7B15]
;   0x9190..0x9211  (129 bytes)
DATA_piezas_curvas:
	defb 000h,000h,000h,001h,001h,001h,001h,002h,002h,002h,003h,003h,003h,003h,003h,003h	; 9190  ................
	defb 003h,0fdh,0fdh,0feh,0feh,0ffh,0ffh,000h,000h,000h,000h,001h,001h,002h,002h,003h	; 91a0  ................
	defb 003h,0fdh,0fdh,0fdh,0fdh,0feh,0feh,0ffh,0ffh,001h,001h,002h,002h,003h,003h,003h	; 91b0  ................
	defb 003h,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0feh,0feh,0feh,0feh,0feh,0ffh,0ffh,0ffh,000h	; 91c0  ................
	defb 000h,000h,000h,001h,001h,001h,002h,002h,002h,002h,002h,003h,003h,003h,003h,003h	; 91d0  ................
	defb 003h,0fdh,0fdh,0feh,0feh,0feh,0feh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,001h	; 91e0  ................
	defb 001h,001h,001h,002h,002h,002h,002h,003h,003h,003h,003h,002h,002h,002h,002h,001h	; 91f0  ................
	defb 001h,001h,001h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0feh,0feh,0feh,0feh,0fdh	; 9200  ................
	defb 0fdh	; 9210

; ======================================================================
; CODIGO 0x9211..0x95c3  (946 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== El ultimo jefe y el final =====
; ----------------------------------------------------------------------
jefe_final:		; Jefe de tipo 6 (la fase 0x33): estados 0-9, con los textos del final (0x999C, 0x9A6F) y la musica 0x0C [b15:7B96]
	ld a,(iy+005h)		;9211   ; +0x05 estado
	and a			;9214
	jr nz,jefe_final_1		;9215
	inc (iy+005h)		;9217   ; +0x05 estado
	ld (iy+00ah),058h		;921a   ; +0x0A Y
	ld (iy+00bh),020h		;921e   ; +0x0B X
	ld (iy+007h),0ffh		;9222   ; +0x07 direccion (0 der, 0xFF izq)
	ld (iy+008h),00ah		;9226   ; +0x08 cuenta
	ld (iy+009h),040h		;922a   ; +0x09 recarga
	ld (iy+006h),003h		;922e   ; +0x06 cuadros
	ld (iy+00eh),004h		;9232   ; +0x0E paso de la curva
	ld a,(iy+004h)		;9236   ; +0x04 tipo
	cp 007h		;9239
	jp nz,jefe_final_cuenta		;923b   ; jefe_final_cuenta: Cuenta al azar
	ld (iy+007h),000h		;923e   ; +0x07 direccion (0 der, 0xFF izq)
	ld (iy+00bh),0d0h		;9242   ; +0x0B X
	ld (iy+00eh),003h		;9246   ; +0x0E paso de la curva
	ld (iy+00ah),068h		;924a   ; +0x0A Y
	jp jefe_final_cuenta		;924e   ; jefe_final_cuenta: Cuenta al azar
jefe_final_1:		; Estado 1 [b15:7BD6]
	cp 001h		;9251
	jr nz,jefe_final_2		;9253
	dec (iy+006h)		;9255   ; +0x06 cuadros
	jr nz,jefe_final_cuenta		;9258
	ld a,(iy+00eh)		;925a   ; +0x0E paso de la curva
	ld (iy+006h),a		;925d   ; +0x06 cuadros
	ld b,001h		;9260
	ld a,(iy+007h)		;9262   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;9265
	jr nz,jefe_final_x		;9266
	ld b,0ffh		;9268
jefe_final_x:		; Se mueve de lado [b15:7BEF]
	ld a,(iy+00bh)		;926a   ; +0x0B X
	add a,b			;926d
	ld (iy+00bh),a		;926e   ; +0x0B X
	dec (iy+009h)		;9271   ; +0x09 recarga
	jr nz,jefe_final_cuenta		;9274
	ld (iy+009h),040h		;9276   ; +0x09 recarga
	ld a,(iy+007h)		;927a   ; +0x07 direccion (0 der, 0xFF izq)
	cpl			;927d
	ld (iy+007h),a		;927e   ; +0x07 direccion (0 der, 0xFF izq)
jefe_final_cuenta:		; Cuenta al azar [b15:7C06]
	dec (iy+008h)		;9281   ; +0x08 cuenta
	jr nz,jefe_final_paso		;9284
	ld a,r		;9286   ; al azar (el registro R)
	and 01fh		;9288
	add a,020h		;928a
	ld (iy+008h),a		;928c   ; +0x08 cuenta
	ld l,01bh		;928f
	call suelta_pieza		;9291   ; suelta_pieza: Una cosa de tipo L en 0xDCA0 en el sitio y direccion del jefe
	ld (iy+005h),002h		;9294   ; +0x05 estado
	ld (iy+006h),030h		;9298   ; +0x06 cuadros
jefe_final_paso:		; Paso [b15:7C21]
	inc (iy+00fh)		;929c   ; +0x0F golpes
	ld a,(iy+00fh)		;929f   ; +0x0F golpes
	cp 008h		;92a2
	jp c,jefe_final_salta		;92a4   ; jefe_final_salta: Con 0xBD40 en 8 o mas, estado 3
	ld (iy+00fh),000h		;92a7   ; +0x0F golpes
	inc (iy+00ch)		;92ab   ; +0x0C paso del dibujo
	jp jefe_final_salta		;92ae   ; jefe_final_salta: Con 0xBD40 en 8 o mas, estado 3
jefe_final_2:		; Estado 2 [b15:7C36]
	cp 002h		;92b1
	jr nz,jefe_final_3		;92b3
	dec (iy+006h)		;92b5   ; +0x06 cuadros
	jr nz,jefe_final_2b		;92b8
	ld (iy+006h),003h		;92ba   ; +0x06 cuadros
	ld (iy+005h),001h		;92be   ; +0x05 estado
	jp jefe_final_salta		;92c2   ; jefe_final_salta: Con 0xBD40 en 8 o mas, estado 3
jefe_final_2b:		; Sigue [b15:7C4A]
	ld b,002h		;92c5
	jp jefe_final_sprite_tabla		;92c7   ; jefe_final_sprite_tabla: La tabla
jefe_final_3:		; Estado 3: sube hasta 0x30 [b15:7C4F]
	cp 003h		;92ca
	jr nz,jefe_final_4		;92cc
	ld a,(iy+00ah)		;92ce   ; +0x0A Y
	cp 030h		;92d1
	jr nc,jefe_final_sube		;92d3
	ld (iy+005h),004h		;92d5   ; +0x05 estado
	jp jefe_final_sprite		;92d9   ; jefe_final_sprite: El dibujo del jefe final
jefe_final_sube:		; Sube [b15:7C61]
	dec (iy+00ah)		;92dc   ; +0x0A Y
	jp jefe_final_dibuja		;92df   ; jefe_final_dibuja: Al dibujo
jefe_final_4:		; Estado 4: el texto letra a letra (0x49D2) [b15:7C67]
	cp 004h		;92e2
	jr nz,jefe_final_5		;92e4
	ld a,(iy+004h)		;92e6   ; +0x04 tipo
	cp 007h		;92e9
	jp z,jefe_final_sprite		;92eb   ; jefe_final_sprite: El dibujo del jefe final
	ld a,(0bc13h)		;92ee   ; 0xBC13 segunda vuelta
	and a			;92f1
	jr nz,jefe_final_texto_2		;92f2
	ld hl,00164h		;92f4
	ld de,09938h		;92f7
jefe_final_texto:		; Guarda casilla y texto [b15:7C7F]
	ld (iy+006h),l		;92fa   ; +0x06 cuadros
	ld (iy+007h),h		;92fd   ; +0x07 direccion (0 der, 0xFF izq)
	ld (iy+008h),e		;9300   ; +0x08 cuenta
	ld (iy+009h),d		;9303   ; +0x09 recarga
	ld a,l			;9306
	ld (0bd78h),a		;9307   ; 0xBD78 columna del texto
	inc (iy+005h)		;930a   ; +0x05 estado
	jp jefe_final_dibuja		;930d   ; jefe_final_dibuja: Al dibujo
jefe_final_texto_2:		; El de 0x999C [b15:7C95]
	ld hl,00164h		;9310
	ld de,0999ch		;9313
	jr jefe_final_texto		;9316
jefe_final_letra:		; Una letra [b15:7C9D]
	ld l,(iy+006h)		;9318   ; +0x06 cuadros
	ld h,(iy+007h)		;931b   ; +0x07 direccion (0 der, 0xFF izq)
	ld e,(iy+008h)		;931e   ; +0x08 cuenta
	ld d,(iy+009h)		;9321   ; +0x09 recarga
	call 049d2h		;9324   ; letra_si_toca: Cada 8 cuadros
	ld (iy+006h),l		;9327   ; +0x06 cuadros
	ld (iy+007h),h		;932a   ; +0x07 direccion (0 der, 0xFF izq)
	ld (iy+008h),e		;932d   ; +0x08 cuenta
	ld (iy+009h),d		;9330   ; +0x09 recarga
	ret			;9333
jefe_final_5:		; Estado 5 [b15:7CB9]
	cp 005h		;9334
	jr nz,jefe_final_6		;9336
	call jefe_final_letra		;9338   ; jefe_final_letra: Una letra
	jp c,jefe_final_sprite		;933b   ; jefe_final_sprite: El dibujo del jefe final
	inc (iy+005h)		;933e   ; +0x05 estado
	ld a,(0bc13h)		;9341   ; 0xBC13 segunda vuelta
	and a			;9344
	jp nz,jefe_final_musica		;9345   ; jefe_final_musica: Silencio, musica 0x0C, 0xBD40 = 9
	ld a,002h		;9348
	ld (0bd6ch),a		;934a   ; 0xBD6C fase superada
	jp jefe_final_dibuja		;934d   ; jefe_final_dibuja: Al dibujo
jefe_final_musica:		; Silencio, musica 0x0C, 0xBD40 = 9 [b15:7CD5]
	call 057f4h		;9350   ; silencio: Calla todo
	ld a,00ch		;9353   ; la 0x0C del cartucho, pero en la fase 0x33 el modulo de musica cargado es el 8 (b:71E7), que solo trae las canciones 1-5: el motor lee fuera de su tabla. Medido en openMSX (FS-A1GT): con PSG silencio; con MSX-MUSIC 9,5 s de algo que no es ninguna cancion y silencio. En el disco el final de la segunda vuelta se queda sin su musica
	call 057cbh		;9355   ; pide_musica: Musica A
	ld a,009h		;9358
	ld (0bd40h),a		;935a
	jp jefe_final_sprite		;935d   ; jefe_final_sprite: El dibujo del jefe final
jefe_final_6:		; Estado 6: el texto de 0x9A6F [b15:7CE5]
	cp 006h		;9360
	jr nz,jefe_final_7		;9362
	ld hl,00164h		;9364
	ld de,09a6fh		;9367
	call 04fb4h		;936a
	ld hl,001a4h		;936d
	ld de,09a6fh		;9370
	call 04fb4h		;9373
	ld hl,001e4h		;9376
	ld de,09a6fh		;9379
	call 04fb4h		;937c
	ld hl,001edh		;937f
	ld de,099c8h		;9382
	call 04fb4h		;9385
	inc (iy+005h)		;9388   ; +0x05 estado
	ld (iy+00fh),040h		;938b   ; +0x0F golpes
	jp jefe_final_dibuja		;938f   ; jefe_final_dibuja: Al dibujo
jefe_final_7:		; Estado 7 [b15:7D17]
	cp 007h		;9392
	jr nz,jefe_final_8		;9394
	dec (iy+00fh)		;9396   ; +0x0F golpes
	jp nz,jefe_final_dibuja		;9399   ; jefe_final_dibuja: Al dibujo
	ld hl,000ech		;939c
	ld de,09a85h		;939f
	call 07103h		;93a2   ; b02 dibujo_letras: Un dibujo de letras en la casilla HL
	ld hl,001e4h		;93a5
	ld de,09a6fh		;93a8
	call 04fb4h		;93ab
	ld hl,001e4h		;93ae
	ld de,099d0h		;93b1
	jp jefe_final_texto		;93b4   ; jefe_final_texto: Guarda casilla y texto
jefe_final_8:		; Estado 8: parpadeo (0x9896) [b15:7D3C]
	cp 008h		;93b7
	jr nz,jefe_final_9		;93b9
	call parpadeo_jefe		;93bb   ; b02 parpadeo_jefe: Cada 8 cuadros cambia entre los dibujos de b02
	call jefe_final_letra		;93be   ; jefe_final_letra: Una letra
	jp c,jefe_final_dibuja		;93c1   ; jefe_final_dibuja: Al dibujo
	inc (iy+005h)		;93c4   ; +0x05 estado
	ld (iy+00fh),00ah		;93c7   ; +0x0F golpes
	ld (iy+003h),000h		;93cb   ; +0x03 trozo (paso)
	ld (iy+00eh),000h		;93cf   ; +0x0E paso de la curva
	ld hl,0012fh		;93d3
	ld de,09aeah		;93d6
	call 07103h		;93d9   ; b02 dibujo_letras: Un dibujo de letras en la casilla HL
	jp jefe_final_dibuja		;93dc   ; jefe_final_dibuja: Al dibujo
jefe_final_9:		; Estado 9 [b15:7D64]
	cp 009h		;93df
	jp nz,jefe_final_10		;93e1   ; jefe_final_10: Estado 0x0A
	dec (iy+00fh)		;93e4   ; +0x0F golpes
	jp nz,jefe_final_dibuja		;93e7   ; jefe_final_dibuja: Al dibujo
	ld (iy+00fh),00ah		;93ea   ; +0x0F golpes
	ld de,09ac0h		;93ee
	ld a,(iy+003h)		;93f1   ; +0x03 trozo (paso)
	and a			;93f4
	jr z,jefe_final_dibujo		;93f5
	ld de,09ac7h		;93f7
	cp 001h		;93fa
	jr z,jefe_final_dibujo		;93fc
	ld de,09aceh		;93fe
	cp 002h		;9401
	jr z,jefe_final_dibujo		;9403
	ld de,09ad5h		;9405
	cp 003h		;9408
	jr z,jefe_final_dibujo		;940a
	ld (iy+003h),000h		;940c   ; +0x03 trozo (paso)
	inc (iy+00eh)		;9410   ; +0x0E paso de la curva
	ld a,(iy+00eh)		;9413   ; +0x0E paso de la curva
	cp 001h		;9416
	jr z,jefe_final_cosas		;9418
	cp 002h		;941a
	jr z,jefe_final_colores		;941c
	ld hl,0f8c0h		;941e
	ld bc,00010h		;9421
	ld a,00dh		;9424
	call 05cddh		;9426   ; rellena_vram: DE bytes de la VRAM HL con A
	ld hl,0dcc0h		;9429
	ld (hl),09fh		;942c
	inc hl			;942e
	ld (hl),090h		;942f
	inc hl			;9431
	ld (hl),040h		;9432
	ld hl,0016eh		;9434
	ld de,09aefh		;9437
	call 07103h		;943a   ; b02 dibujo_letras: Un dibujo de letras en la casilla HL
	ld hl,00224h		;943d
	ld de,09a6fh		;9440
	call 04fb4h		;9443
	ld hl,00264h		;9446
	ld de,09a6fh		;9449
	call 04fb4h		;944c
	ld hl,001e4h		;944f
	ld de,09a6fh		;9452
	call 04fb4h		;9455
	ld de,099fbh		;9458
	ld hl,001e4h		;945b
	jp jefe_final_texto		;945e   ; jefe_final_texto: Guarda casilla y texto
jefe_final_dibujo:		; Dibujo en la casilla 0x016E [b15:7DE6]
	inc (iy+003h)		;9461   ; +0x03 trozo (paso)
	ld hl,0016eh		;9464
	call 07103h		;9467   ; b02 dibujo_letras: Un dibujo de letras en la casilla HL
	jp jefe_final_dibuja		;946a   ; jefe_final_dibuja: Al dibujo
jefe_final_cosas:		; Las cosas del final [b15:7DF2]
	ld hl,0f8a0h		;946d
	ld bc,00010h		;9470
	ld a,009h		;9473
	call 05cddh		;9475   ; rellena_vram: DE bytes de la VRAM HL con A
	ld hl,0dca0h		;9478
	ld a,060h		;947b
jefe_final_cosa:		; Una [b15:7E02]
	ld (hl),09fh		;947d
	inc hl			;947f
	ld (hl),a			;9480
	inc hl			;9481
	ld (hl),040h		;9482
	jp jefe_final_dibuja		;9484   ; jefe_final_dibuja: Al dibujo
jefe_final_colores:		; Colores de las cosas del final [b15:7E0C]
	ld hl,0f8b0h		;9487
	ld bc,00010h		;948a
	ld a,001h		;948d
	call 05cddh		;948f   ; rellena_vram: DE bytes de la VRAM HL con A
	ld hl,0dcb0h		;9492
	ld a,078h		;9495
	jr jefe_final_cosa		;9497
jefe_final_10:		; Estado 0x0A [b15:7E1E]
	cp 00ah		;9499
	jr nz,jefe_final_11		;949b
	call parpadeo_jefe		;949d   ; b02 parpadeo_jefe: Cada 8 cuadros cambia entre los dibujos de b02
	call jefe_final_letra		;94a0   ; jefe_final_letra: Una letra
	jp c,jefe_final_dibuja		;94a3   ; jefe_final_dibuja: Al dibujo
	ld hl,001e4h		;94a6
	ld de,09a6fh		;94a9
	call 04fb4h		;94ac
	ld hl,00224h		;94af
	ld de,09a6fh		;94b2
	call 04fb4h		;94b5
	inc (iy+005h)		;94b8   ; +0x05 estado
	jp jefe_final_dibuja		;94bb   ; jefe_final_dibuja: Al dibujo
jefe_final_11:		; Estado 0x0B: espera a que los jugadores bajen (Y 0xA8) [b15:7E43]
	cp 00bh		;94be
	jr nz,jefe_final_12		;94c0
	ld a,(ix+000h)		;94c2   ; +0x00 Y del sprite de arriba
	cp 0a8h		;94c5
	jp nc,jefe_final_dibuja		;94c7   ; jefe_final_dibuja: Al dibujo
	ld a,(ix+001h)		;94ca   ; +0x01 X
	cp 058h		;94cd
	jr c,jefe_final_j2		;94cf
	cp 068h		;94d1
	jr c,jefe_final_texto_3		;94d3
	cp 070h		;94d5
	jr c,jefe_final_j2		;94d7
	cp 080h		;94d9
	jr c,jefe_final_texto_3		;94db
	cp 088h		;94dd
	jr c,jefe_final_j2		;94df
	cp 098h		;94e1
	jr c,jefe_final_texto_4		;94e3
jefe_final_j2:		; El jugador 2 [b15:7E6A]
	ld a,(0bc09h)		;94e5   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	and a			;94e8
	jr z,jefe_final_dibuja		;94e9
	ld a,(ix+020h)		;94eb   ; +0x20 jugador 2: Y
	cp 0a8h		;94ee
	jr nc,jefe_final_dibuja		;94f0
	ld a,(ix+021h)		;94f2
	cp 058h		;94f5
	jr c,jefe_final_j2		;94f7
	cp 068h		;94f9
	jr c,jefe_final_texto_3		;94fb
	cp 070h		;94fd
	jr c,jefe_final_j2		;94ff
	cp 080h		;9501
	jr c,jefe_final_texto_3		;9503
	cp 088h		;9505
	jr c,jefe_final_j2		;9507
	cp 098h		;9509
	jr c,jefe_final_texto_4		;950b
	jr jefe_final_dibuja		;950d
jefe_final_texto_3:		; El texto de 0x9A59 [b15:7E94]
	ld hl,001e4h		;950f
	ld de,09a59h		;9512
	ld (iy+003h),000h		;9515   ; +0x03 trozo (paso)
	inc (iy+005h)		;9519   ; +0x05 estado
	jp jefe_final_texto		;951c   ; jefe_final_texto: Guarda casilla y texto
jefe_final_texto_4:		; El texto de 0x9A15 [b15:7EA4]
	inc (iy+005h)		;951f   ; +0x05 estado
	ld (iy+003h),001h		;9522   ; +0x03 trozo (paso)
	ld hl,001e4h		;9526
	ld de,09a15h		;9529
	jp jefe_final_texto		;952c   ; jefe_final_texto: Guarda casilla y texto
jefe_final_12:		; Ultimo estado: texto letra a letra [b15:7EB4]
	call parpadeo_jefe		;952f   ; b02 parpadeo_jefe: Cada 8 cuadros cambia entre los dibujos de b02
	call jefe_final_letra		;9532   ; jefe_final_letra: Una letra
	jr c,jefe_final_dibuja		;9535
	ld a,(iy+003h)		;9537   ; +0x03 trozo (paso)
	and a			;953a
	jr z,jefe_final_texto_5		;953b
	ld a,003h		;953d
	ld (0bd6ch),a		;953f   ; 0xBD6C fase superada
	ret			;9542
jefe_final_texto_5:		; El de 0x9A6F [b15:7EC8]
	ld hl,001e4h		;9543
	ld de,09a6fh		;9546
	call 04fb4h		;9549
	ld (iy+005h),00bh		;954c   ; +0x05 estado
jefe_final_dibuja:		; Al dibujo [b15:7ED5]
	jr jefe_final_sprite		;9550
jefe_final_salta:		; Con 0xBD40 en 8 o mas, estado 3 [b15:7ED7]
	ld a,(0bd40h)		;9552
	cp 008h		;9555
	jr c,jefe_final_sprite		;9557
	ld (iy+005h),003h		;9559   ; +0x05 estado
jefe_final_sprite:		; El dibujo del jefe final (0x95C3 o 0x95CC el 7) [b15:7EE2]
	ld a,(iy+00ch)		;955d   ; +0x0C paso del dibujo
	and 001h		;9560
	ld b,a			;9562
jefe_final_sprite_tabla:		; La tabla [b15:7EE8]
	ld hl,095c3h		;9563
	ld a,(iy+004h)		;9566   ; +0x04 tipo
	cp 007h		;9569
	jr nz,jefe_final_sprite_pon		;956b
	ld hl,095cch		;956d
jefe_final_sprite_pon:		; Pinta [b15:7EF5]
	ld a,b			;9570
	add a,a			;9571
	add a,b			;9572
	call L_8754		;9573   ; b02 tabla_byte: A =
	ld (iy+002h),a		;9576   ; +0x02 dibujo
	add a,004h		;9579
	ld (iy+012h),a		;957b   ; +0x12 dibujo del segundo
	inc hl			;957e
	ld a,(hl)			;957f
	ld (iy+022h),a		;9580
	add a,004h		;9583
	ld (iy+032h),a		;9585
	inc hl			;9588
	ld a,(hl)			;9589
	ld (iy+042h),a		;958a   ; +0x42 pieza 3: dibujo
	add a,004h		;958d
	ld (iy+052h),a		;958f   ; +0x52 pieza 4: dibujo
	ld a,(iy+00ah)		;9592   ; +0x0A Y
	ld (iy+000h),a		;9595   ; +0x00 Y del sprite
	ld (iy+010h),a		;9598   ; +0x10 Y del segundo sprite
	add a,010h		;959b
	ld (iy+020h),a		;959d   ; +0x20 pieza 2: Y
	ld (iy+030h),a		;95a0
	ld (iy+040h),a		;95a3   ; +0x40 pieza 3: Y
	ld (iy+050h),a		;95a6   ; +0x50 pieza 4: Y
	ld a,(iy+00bh)		;95a9   ; +0x0B X
	ld (iy+001h),a		;95ac   ; +0x01 X del sprite
	ld (iy+011h),a		;95af
	sub 008h		;95b2
	ld (iy+021h),a		;95b4   ; +0x21 pieza 2: X
	ld (iy+031h),a		;95b7
	add a,010h		;95ba
	ld (iy+041h),a		;95bc   ; +0x41 pieza 3: X
	ld (iy+051h),a		;95bf   ; +0x51 pieza 4: X
	ret			;95c2

; ----------------------------------------------------------------------
; DATOS jefe_final_dibujos: Los dibujos del jefe final (3 bytes por paso)
;   [b15:7F48]
;   0x95c3..0x95d5  (18 bytes)
DATA_jefe_final_dibujos:
	defb 080h,0b0h,0c8h,088h,0b8h,0d0h,090h,0c0h,0d8h,098h,0b0h,0c8h,0a0h,0b8h,0d0h,0a8h	; 95c3  ................
	defb 0c0h,0d8h	; 95d3

; ======================================================================
; CODIGO 0x95d5..0x96d0  (251 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== La explosion del jefe =====
; ----------------------------------------------------------------------
explosion_jefe:		; Cosa 0x1E (y 0x1D) en las fases de jefe: 16 trozos desde el centro del jefe vencido; no corre en la cobertura [b15:7F5A, la rutina cambia en el disco: pone +3 = 1 antes]
	ld a,(iy+003h)		;95d5   ; +0x03 trozo (paso)
	and a			;95d8
	jr nz,explosion_mueve		;95d9
	inc (iy+003h)		;95db
	xor a			;95de
	ld b,010h		;95df
	push iy		;95e1
	ld l,(iy+00ah)		;95e3   ; +0x0A Y
	ld h,(iy+00bh)		;95e6   ; +0x0B X
explosion_trozo:		; Cada trozo en el sitio del jefe [b15:7F6A]
	ld (iy+00ah),l		;95e9   ; +0x0A Y
	ld (iy+00bh),h		;95ec   ; +0x0B X
	ld (iy+00ch),l		;95ef   ; +0x0C paso del dibujo
	ld (iy+00dh),h		;95f2   ; +0x0D paso
	ld (iy+00eh),l		;95f5   ; +0x0E paso de la curva
	ld (iy+00fh),h		;95f8   ; +0x0F golpes
	ld (iy+007h),a		;95fb   ; +0x07 direccion (0 der, 0xFF izq)
	inc a			;95fe
	ld (iy+009h),a		;95ff   ; +0x09 recarga
	inc a			;9602
	ld (iy+003h),001h		;9603   ; +0x03 trozo (paso)
	ld (iy+006h),000h		;9607   ; +0x06 cuadros
	ld (iy+008h),000h		;960b   ; +0x08 cuenta
	ld (iy+002h),070h		;960f   ; +0x02 dibujo
	ld de,00010h		;9613   ; fichas de 16 bytes
	add iy,de		;9616   ; la siguiente
	djnz explosion_trozo		;9618
	xor a			;961a
	ld (0bd7ah),a		;961b
	ld hl,0f8a0h		;961e
	ld bc,00100h		;9621
	ld a,00eh		;9624
	call 05cddh		;9626   ; rellena_vram: DE bytes de la VRAM HL con A
	pop iy		;9629
	ret			;962b
explosion_mueve:		; Los 16 trozos se mueven (0x96B2) y parpadean [b15:7FAD, la rutina cambia en el disco]
	push iy		;962c
	ld b,010h		;962e
L_9630:
	push bc			;9630
	call mueve_por_tabla		;9631   ; b02 mueve_por_tabla: Mueve la pieza IY segun su modo
	ld a,(iy+003h)		;9634
	cp 014h		;9637
	jr c,L_9640		;9639
	call mueve_por_tabla_2		;963b
	jr L_9643		;963e
L_9640:
	inc (iy+003h)		;9640
L_9643:
	inc (iy+005h)		;9643   ; cuenta los cuadros (+0x05): uno si y uno no
	ld a,(iy+005h)		;9646
	and 001h		;9649
	jr nz,L_965B		;964b
	ld a,(iy+00ah)		;964d   ; cuadro par: el sprite en la Y, X del trozo (+0x0A, +0x0B)
	ld (iy+000h),a		;9650
	ld a,(iy+00bh)		;9653
	ld (iy+001h),a		;9656
	jr L_966E		;9659
L_965B:
	ld a,(iy+003h)		;965b   ; cuadro impar, desde el paso 0x14 (+0x03): el sprite en la segunda posicion (+0x0C, +0x0D)
	cp 014h		;965e
	jr c,L_966E		;9660
	ld a,(iy+00ch)		;9662
	ld (iy+000h),a		;9665
	ld a,(iy+00dh)		;9668
	ld (iy+001h),a		;966b
L_966E:
	ld a,(iy+00ah)		;966e   ; +0x0A Y
	cp 0b8h		;9671
	jr nc,explosion_trozo_fuera		;9673
	cp 020h		;9675
	jr c,explosion_trozo_fuera		;9677
	ld a,(iy+00bh)		;9679   ; +0x0B X
	cp 008h		;967c
	jr c,explosion_trozo_fuera		;967e
	cp 0e8h		;9680
	jr c,L_968C		;9682
explosion_trozo_fuera:		; Fuera (Y 0xEC); sigue en 0x8000 (la instruccion de 7FFE esta partida) [b15:7FF6, la rutina cambia en el disco]
	ld a,0ech		;9684
	ld (iy+00ah),a		;9686   ; +0x0A Y
	ld (iy+00ch),a		;9689
L_968C:
	ld de,00010h		;968c   ; fichas de 16 bytes
	add iy,de		;968f   ; la siguiente
	pop bc			;9691
	djnz L_9630		;9692
	pop iy		;9694
	ld a,00bh		;9696
	call 057cbh		;9698   ; pide_musica: Musica A (juego)
	ld a,(0bd7ah)		;969b   ; 0xBD7A cuenta cuadros; a los 0x90, fase superada (0xBD6C = 2), fundido y 0x878A
	inc a			;969e
	ld (0bd7ah),a		;969f
	cp 090h		;96a2
	ret c			;96a4
	ld a,002h		;96a5
	ld (0bd6ch),a		;96a7   ; 0xBD6C fase superada
	ld a,001h		;96aa
	ld (0bd39h),a		;96ac   ; 0xBD39 fundido de la paleta (1 apaga, 2/3 enciende)
	jp cosas_a_cero		;96af   ; b15 cosas_a_cero: Las 16 cosas de 0xDCA0 a cero y sus sprites fuera
mueve_por_tabla:		; Mueve la pieza IY segun su modo (+7): rutina de 0x96D0 [b02:801E, la rutina cambia en el disco]
	ld hl,096d0h		;96b2
	ld a,(iy+007h)		;96b5   ; +0x07 direccion (0 der, 0xFF izq)
	add a,a			;96b8   ; x2: palabras
	add a,l			;96b9   ; HL + A
	jr nc,L_96BD		;96ba
	inc h			;96bc
L_96BD:
	ld l,a			;96bd   ; la palabra del modo en la tabla de 0x96D0
	ld e,(hl)			;96be
	inc hl			;96bf
	ld d,(hl)			;96c0
	ex de,hl			;96c1
	jp (hl)			;96c2   ; a la rutina del modo
mueve_por_tabla_2:		; Lo mismo con IY + 2 [b02:8029, la rutina cambia en el disco]
	push iy		;96c3
	ld de,00002h		;96c5
	add iy,de		;96c8
	call mueve_por_tabla		;96ca   ; mueve_por_tabla: Mueve la pieza IY segun su modo
	pop iy		;96cd
	ret			;96cf

; ----------------------------------------------------------------------
; DATOS explosion_modos: Los 32 modos de movimiento de los trozos de la
;   explosion (+7 de la ficha): punteros a sus rutinas (0x9710-0x9882), el `jp
;   (hl)` de 0x96C2
;   0x96d0..0x9710  (64 bytes)
DATA_explosion_modos:
	defb 010h,097h,020h,097h,025h,097h,02ah,097h,03ah,098h,066h,097h,061h,097h,05ch,097h	; 96d0  .. .%.*.:.f.a.\.
	defb 014h,097h,08ch,097h,091h,097h,096h,097h,05ah,098h,0c6h,097h,0c1h,097h,0bch,097h	; 96e0  ........Z.......
	defb 018h,097h,0eeh,097h,0f3h,097h,0f8h,097h,06eh,098h,00bh,098h,006h,098h,001h,098h	; 96f0  ........n.......
	defb 01ch,097h,014h,098h,019h,098h,01eh,098h,082h,098h,031h,098h,02ch,098h,027h,098h	; 9700  ..........1.,.'.

; ======================================================================
; CODIGO 0x9710..0x98b6  (422 bytes)
; ======================================================================


L_9710:
	dec (iy+00ah)		;9710
	ret			;9713
L_9714:
	inc (iy+00bh)		;9714
	ret			;9717
L_9718:
	inc (iy+00ah)		;9718
	ret			;971b
L_971C:
	dec (iy+00bh)		;971c
	ret			;971f
curva_a:		; Movimiento por la curva de 0x98B6 (40 pasos): nibble alto Y - 1, bajo X + 1 [b02:809A, la rutina cambia en el disco]
	ld hl,098b6h		;9720
	jr L_972D		;9723
curva_b:		; La curva de 0x98DE [b02:809F, la rutina cambia en el disco]
	ld hl,098deh		;9725
	jr L_972D		;9728
curva_c:		; La curva de 0x9906 [b02:80A4, la rutina cambia en el disco]
	ld hl,09906h		;972a
L_972D:
	ld de,0ff01h		;972d
curva_paso_jefe:		; Un paso de la curva (+6): nibble alto = Y + D, nibble bajo = X + E [b02:80AA, la rutina cambia en el disco]
	ld a,(iy+006h)		;9730   ; +0x06 cuadros
	call L_8754		;9733   ; tabla_byte: A =
	ld b,a			;9736
	and 0f0h		;9737
	jr z,L_9742		;9739
	ld a,(iy+00ah)		;973b
	add a,d			;973e
	ld (iy+00ah),a		;973f
L_9742:
	ld a,b			;9742   ; nibble bajo del paso: 0 = siguiente
	and 00fh		;9743
	jr z,curva_siguiente		;9745
	ld a,(iy+00bh)		;9747   ; X + E
	add a,e			;974a
	ld (iy+00bh),a		;974b
curva_siguiente:		; Paso siguiente, de 0 a 39 [b02:80C0]
	inc (iy+006h)		;974e   ; +0x06 cuadros
	ld a,(iy+006h)		;9751   ; +0x06 cuadros
	cp 028h		;9754
	ret c			;9756
	ld (iy+006h),000h		;9757   ; +0x06 cuadros
	ret			;975b
curva_a_2:		; Las mismas curvas con los nibbles al reves [b02:80CE]
	ld hl,098b6h		;975c
	jr L_9769		;975f
curva_b_2:		; 0x98DE [b02:80D3, la rutina cambia en el disco]
	ld hl,098deh		;9761
	jr L_9769		;9764
curva_c_2:		; 0x9906 [b02:80D8, la rutina cambia en el disco]
	ld hl,09906h		;9766
L_9769:
	ld de,0ff01h		;9769
curva_paso_2:		; Nibble bajo en Y, alto en X [b02:80DE, la rutina cambia en el disco]
	ld a,(iy+006h)		;976c   ; +0x06 cuadros
	call L_8754		;976f   ; tabla_byte: A =
	ld b,a			;9772
	and 00fh		;9773
	jr z,L_977E		;9775
	ld a,(iy+00ah)		;9777
	add a,d			;977a
	ld (iy+00ah),a		;977b
L_977E:
	ld a,b			;977e   ; nibble alto del paso: 0 = siguiente
	and 0f0h		;977f
	jr z,curva_siguiente		;9781
	ld a,(iy+00bh)		;9783   ; X + E
	add a,e			;9786
	ld (iy+00bh),a		;9787
	jr curva_siguiente		;978a
curva_a_3:		; Y + 1 y X + 1 [b02:80F3, la rutina cambia en el disco]
	ld hl,098b6h		;978c
	jr L_9799		;978f
curva_b_3:		; 0x98DE [b02:80F8, la rutina cambia en el disco]
	ld hl,098deh		;9791
	jr L_9799		;9794
curva_c_3:		; 0x9906 [b02:80FD, la rutina cambia en el disco]
	ld hl,09906h		;9796
L_9799:
	ld de,00101h		;9799
L_979C:
	ld a,(iy+006h)		;979c   ; +0x06 cuadros
	call L_8754		;979f   ; tabla_byte: A =
	ld b,a			;97a2
	and 0f0h		;97a3
	jr z,L_97AE		;97a5
	ld a,(iy+00bh)		;97a7
	add a,d			;97aa
	ld (iy+00bh),a		;97ab
L_97AE:
	ld a,b			;97ae   ; nibble bajo del paso: 0 = siguiente
	and 00fh		;97af
	jr z,curva_siguiente		;97b1
	ld a,(iy+00ah)		;97b3   ; Y + E
	add a,e			;97b6
	ld (iy+00ah),a		;97b7
	jr curva_siguiente		;97ba
curva_a_4:		; Al reves, Y + 1 y X + 1 [b02:811B, la rutina cambia en el disco]
	ld hl,098b6h		;97bc
	jr L_97C9		;97bf
curva_b_4:		; 0x98DE [b02:8120, la rutina cambia en el disco]
	ld hl,098deh		;97c1
	jr L_97C9		;97c4
curva_c_4:		; 0x9906 [b02:8125, la rutina cambia en el disco]
	ld hl,09906h		;97c6
L_97C9:
	ld de,00101h		;97c9
L_97CC:
	ld a,(iy+006h)		;97cc   ; +0x06 cuadros
	call L_8754		;97cf   ; tabla_byte: A =
	ld b,a			;97d2
	and 00fh		;97d3
	jr z,L_97DE		;97d5
	ld a,(iy+00bh)		;97d7
	add a,d			;97da
	ld (iy+00bh),a		;97db
L_97DE:
	ld a,b			;97de   ; nibble alto del paso: 0 = siguiente
	and 0f0h		;97df
	jp z,curva_siguiente		;97e1
	ld a,(iy+00ah)		;97e4   ; Y + E
	add a,e			;97e7
	ld (iy+00ah),a		;97e8
	jp curva_siguiente		;97eb
curva_a_5:		; Y + 1 y X - 1 [b02:8141, la rutina cambia en el disco]
	ld hl,098b6h		;97ee
	jr L_97FB		;97f1
curva_b_5:		; 0x98DE [b02:8146, la rutina cambia en el disco]
	ld hl,098deh		;97f3
	jr L_97FB		;97f6
curva_c_5:		; 0x9906 [b02:814B, la rutina cambia en el disco]
	ld hl,09906h		;97f8
L_97FB:
	ld de,001ffh		;97fb
	jp curva_paso_jefe		;97fe   ; curva_paso_jefe: Un paso de la curva
curva_a_6:		; Al reves, Y + 1 y X - 1 [b02:8154, la rutina cambia en el disco]
	ld hl,098b6h		;9801
	jr L_980E		;9804
curva_b_6:		; 0x98DE [b02:8159, la rutina cambia en el disco]
	ld hl,098deh		;9806
	jr L_980E		;9809
curva_c_6:		; 0x9906 [b02:815E, la rutina cambia en el disco]
	ld hl,09906h		;980b
L_980E:
	ld de,001ffh		;980e
	jp curva_paso_2		;9811   ; curva_paso_2: Nibble bajo en Y, alto en X
curva_a_7:		; Al reves, Y - 1 y X - 1 (0x98B6) [b02:8167, la rutina cambia en el disco]
	ld hl,098b6h		;9814
	jr L_9821		;9817
curva_b_7:		; 0x98DE [b02:816C]
	ld hl,098deh		;9819
	jr L_9821		;981c
curva_c_7:		; 0x9906 [b02:8171]
	ld hl,09906h		;981e
L_9821:
	ld de,0ffffh		;9821
	jp L_979C		;9824
curva_c_8:		; Y - 1 y X - 1, 0x9906 [b02:817A]
	ld hl,098b6h		;9827
	jr L_9834		;982a
curva_b_8:		; 0x98DE [b02:817F, la rutina cambia en el disco]
	ld hl,098deh		;982c
	jr L_9834		;982f
curva_a_8:		; 0x98B6 [b02:8184, la rutina cambia en el disco]
	ld hl,09906h		;9831
L_9834:
	ld de,0ffffh		;9834
	jp L_97CC		;9837
paso_corto:		; El paso +6 de la curva corta de 0x992E (10 pasos): Z si no se mueve en este paso [b02:818D, la rutina cambia en el disco]
	ld hl,0992eh		;983a
	ld a,(iy+006h)		;983d   ; +0x06 cuadros
	call L_8754		;9840   ; tabla_byte: A =
	and a			;9843   ; Cy = 0
	jr z,paso_corto_siguiente		;9844
	dec (iy+00ah)		;9846   ; +0x0A Y
	inc (iy+00bh)		;9849   ; +0x0B X
paso_corto_siguiente:		; Paso siguiente, de 0 a 9 [b02:81A3, la rutina cambia en el disco]
	inc (iy+006h)		;984c   ; +0x06 cuadros
	ld a,(iy+006h)		;984f   ; +0x06 cuadros
	cp 00ah		;9852
	ret c			;9854
	xor a			;9855
	ld (iy+006h),a		;9856   ; +0x06 cuadros
	ret			;9859
L_985A:
	ld hl,0992eh		;985a   ; la tabla de pasos cortos (0x992E) segun +0x06
	ld a,(iy+006h)		;985d
	call L_8754		;9860
	and a			;9863
	jr z,paso_corto_siguiente		;9864
	inc (iy+00ah)		;9866   ; Y + 1 y X + 1
	inc (iy+00bh)		;9869
	jr paso_corto_siguiente		;986c
L_986E:
	ld hl,0992eh		;986e   ; la misma tabla
	ld a,(iy+006h)		;9871
	call L_8754		;9874
	and a			;9877
	jr z,paso_corto_siguiente		;9878
	inc (iy+00ah)		;987a   ; Y + 1 y X - 1
	dec (iy+00bh)		;987d
	jr paso_corto_siguiente		;9880
L_9882:
	ld hl,0992eh		;9882   ; la misma tabla
	ld a,(iy+006h)		;9885
	call L_8754		;9888
	and a			;988b
	jr z,paso_corto_siguiente		;988c
	dec (iy+00ah)		;988e   ; Y - 1 y X - 1
	dec (iy+00bh)		;9891
	jr paso_corto_siguiente		;9894
parpadeo_jefe:		; Cada 8 cuadros cambia entre los dibujos de 0x9ADC y 0x9AE3 en la casilla 0x014F [b02:81D8, la rutina cambia en el disco]
	ld a,(0bd93h)		;9896   ; cada 8 cuadros (como b02:81D8)
	cp 008h		;9899
	ret c			;989b
	xor a			;989c
	ld (0bd93h),a		;989d
	inc (iy+015h)		;98a0   ; un paso mas
	ld a,(iy+015h)		;98a3
	ld de,09adch		;98a6   ; paso par: el dibujo de 0x9ADC; impar: el de 0x9AE3
	and 001h		;98a9
	jr z,L_98B0		;98ab
	ld de,09ae3h		;98ad
L_98B0:
	ld hl,0014fh		;98b0
	jp 07103h		;98b3   ; dibujo_letras: Un dibujo de letras en la casilla HL

; ----------------------------------------------------------------------
; DATOS curvas_jefe: Tres curvas de 40 pasos (nibble alto: paso en Y, bajo: en
;   X) [b02:81F8]
;   0x98b6..0x992e  (120 bytes)
DATA_curvas_jefe:
	defb 010h,010h,011h,010h,010h,010h,010h,011h,010h,010h,010h,010h,011h,010h,010h,010h	; 98b6  ................
	defb 010h,011h,010h,010h,010h,010h,011h,010h,010h,000h,010h,011h,010h,010h,010h,010h	; 98c6  ................
	defb 011h,010h,010h,010h,010h,011h,010h,010h,010h,011h,010h,011h,010h,010h,001h,010h	; 98d6  ................
	defb 010h,011h,010h,011h,010h,010h,011h,010h,011h,010h,010h,001h,010h,010h,011h,010h	; 98e6  ................
	defb 011h,010h,010h,011h,010h,011h,010h,010h,001h,010h,010h,011h,010h,011h,010h,010h	; 98f6  ................
	defb 011h,010h,011h,000h,011h,010h,011h,010h,001h,010h,011h,011h,010h,011h,010h,001h	; 9906  ................
	defb 010h,011h,010h,011h,000h,010h,011h,010h,011h,010h,011h,000h,011h,010h,011h,011h	; 9916  ................
	defb 010h,001h,010h,011h,010h,011h,000h,011h	; 9926  ........

; ----------------------------------------------------------------------
; DATOS curva_corta: La curva corta: 10 pasos (1 = se mueve) [b02:8270]
;   0x992e..0x9938  (10 bytes)
DATA_curva_corta:
	defb 001h,000h,001h,001h,001h,000h,001h,001h,000h,001h	; 992e  ..........

; ----------------------------------------------------------------------
; DATOS textos_jefe: Los textos del jefe final (letras del juego, 0xFF salta
;   de linea), con la errata de クインフ。ル (0x99D4); los escriben jefe_final_4 a
;   jefe_final_texto_5 [b02:827A]
;   0x9938..0x9a85  (333 bytes)
DATA_textos_jefe:
	defb 054h,045h,054h,045h,010h,063h,068h,054h,0ffh,04ch,078h,041h,05bh,078h,06dh,010h	; 9938  TETE.chT.LxA[xm.
	defb 045h,06dh,04fh,06dh,04fh,078h,076h,04fh,065h,042h,04bh,078h,073h,054h,0ffh,052h	; 9948  EmOmOxvOeBKxsT.R
	defb 078h,059h,010h,053h,078h,040h,06ch,010h,045h,047h,04bh,052h,04bh,05eh,076h,04fh	; 9958  xY.Sx@l.EGKRK^vO
	defb 066h,010h,04eh,042h,059h,041h,047h,05eh,041h,0ffh,04eh,058h,045h,06bh,067h,010h	; 9968  f.NBYAG^A.NXEkg.
	defb 04bh,078h,045h,06dh,04dh,041h,048h,078h,06dh,06ch,010h,054h,047h,04bh,052h,063h	; 9978  KxEmMAHxml.TGKRc
	defb 068h,0ffh,062h,042h,001h,053h,078h,010h,063h,076h,052h,05fh,068h,045h,078h,010h	; 9988  h.bB.Sx.cvR_hEx.
	defb 065h,041h,0ffh,0ffh,042h,079h,060h,010h,049h,055h,047h,066h,04bh,041h,063h,051h	; 9998  eA..By`.IUGfKAcQ
	defb 04bh,078h,073h,0ffh,062h,042h,045h,078h,05eh,06dh,054h,066h,06dh,0ffh,04dh,078h	; 99a8  Kxs.bBEx^mTfm.Mx
	defb 076h,04fh,041h,010h,045h,043h,068h,055h,010h,04bh,052h,063h,068h,00ah,0ffh,0ffh	; 99b8  vOA.EChU.KRch...
	defb 059h,078h,045h,062h,06dh,00ah,0ffh,0ffh,047h,041h,06dh,05bh,07bh,068h,010h,05ah	; 99c8  YxEbm...GAm[{h.Z
	defb 05eh,051h,05bh,078h,04bh,055h,0ffh,044h,05eh,043h,055h,010h,041h,04fh,04ch,078h	; 99d8  ^Q[xKU.D^CU.AOLx
	defb 066h,04bh,04fh,0ffh,045h,05fh,04fh,050h,06ch,010h,064h,068h,04bh,052h,044h,047h	; 99e8  fKO.E_OPl.dhKRDG
	defb 069h,0ffh,0ffh,053h,078h,069h,052h,078h,062h,04ch,046h,054h,010h,047h,041h,06ch	; 99f8  i..SxiRxbLFT.GAl
	defb 0ffh,001h,051h,010h,043h,066h,05ah,078h,054h,04ah,041h,0ffh,0ffh,044h,05eh,043h	; 9a08  ..Q.CfZxTJA..D^C
	defb 059h,010h,05dh,06dh,053h,042h,055h,010h,065h,041h,049h,055h,010h,054h,076h,04fh	; 9a18  Y.]mSBU.eAIU.TvO
	defb 057h,0ffh,046h,06dh,058h,010h,047h,041h,062h,010h,046h,078h,06dh,058h,047h,041h	; 9a28  W.FmX.GAb.FxmXGA
	defb 062h,010h,05fh,054h,044h,05eh,043h,055h,063h,06ah,042h,0ffh,062h,076h,053h,010h	; 9a38  b._TD^CUcjB.bvS.
	defb 062h,076h,053h,010h,065h,041h,049h,055h,010h,054h,068h,06dh,04fh,078h,065h,0ffh	; 9a48  bvS.eAIU.ThmOxe.
	defb 0ffh,040h,05eh,067h,010h,065h,047h,045h,078h,010h,05bh,045h,041h,058h,059h,010h	; 9a58  .@^g.eGEx.[EAXY.
	defb 065h,047h,054h,041h,065h,0ffh,0ffh,010h,010h,010h,010h,010h,010h,010h,010h,010h	; 9a68  eGTAe...........
	defb 010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,0ffh	; 9a78  .............

; ----------------------------------------------------------------------
; DATOS dibujos_jefe: Dibujos de letras del final (cabecera 0xC0, alto, ancho
;   y las letras): jefe_final y parpadeo_jefe (0x9ADC, 0x9AE3) [b02:8404]
;   0x9a85..0x9af6  (113 bytes)
DATA_dibujos_jefe:
	defb 0c0h,007h,008h,000h,000h,000h,0c1h,0c2h,000h,000h,000h,000h,000h,0c4h,0c5h,0c6h	; 9a85  ................
	defb 0c7h,000h,000h,000h,0e3h,0c8h,0c0h,0c3h,0cbh,0e0h,000h,000h,0e7h,0cch,0cdh,0ceh	; 9a95  ................
	defb 0cfh,0e4h,000h,000h,0ebh,0d0h,0d1h,0d2h,0d3h,0e8h,000h,0eeh,0efh,0d4h,0d5h,0d6h	; 9aa5  ................
	defb 0d7h,0ech,0edh,0dch,0ddh,0d8h,0d9h,0dah,0dbh,0deh,0dfh,0c0h,002h,002h,0f0h,0f1h	; 9ab5  ................
	defb 0f4h,0f5h,0c0h,002h,002h,0f2h,0f3h,0f6h,0f7h,0c0h,002h,002h,0f8h,0f9h,0fch,0fdh	; 9ac5  ................
	defb 0c0h,002h,002h,0fah,0fbh,0feh,0ffh,0c0h,001h,002h,0e1h,0e2h,0e5h,0e6h,0c0h,002h	; 9ad5  ................
	defb 002h,0cdh,0ceh,0d1h,0d2h,0c0h,001h,002h,0c9h,0cah,0c0h,002h,002h,0d0h,0d1h,0d4h	; 9ae5  ................
	defb 0d5h	; 9af5

; ----------------------------------------------------------------------
; DATOS resto_partida: Desde aqui hasta 0x9FFF, byte a byte lo mismo que el
;   modulo partida en estas direcciones: restos; las lecturas medidas en esta
;   zona (tramo_guion, 0x7306) son del mapa de la fase cargado en 0x9C00, no
;   de estos bytes
;   0x9af6..0x9e2e  (824 bytes)
DATA_resto_partida:
	defb 0f6h,0ddh,0e1h,037h,0c9h,0ddh,036h,004h,017h,0fdh,07eh,00ah,0ddh,077h,00ah,0fdh	; 9af6  ...7..6...~..w..
	defb 07eh,00bh,0ddh,077h,00bh,0fdh,07eh,00ch,0ddh,077h,00ch,0fdh,07eh,00dh,0ddh,077h	; 9b06  ~..w..~..w..~..w
	defb 00dh,0ddh,036h,002h,070h,0fdh,07eh,007h,0feh,0ffh,028h,005h,0ddh,077h,007h,018h	; 9b16  ..6.p.~...(..w..
	defb 004h,0ddh,036h,007h,001h,0ddh,0e1h,0a7h,0c9h,0fdh,07eh,005h,0a7h,020h,010h,0fdh	; 9b26  ..6.......~.. ..
	defb 034h,005h,0fdh,036h,006h,000h,0fdh,036h,009h,000h,03eh,007h,0cdh,097h,099h,0fdh	; 9b36  4..6...6..>.....
	defb 07eh,007h,0a7h,020h,005h,0fdh,035h,00bh,018h,04ah,0feh,001h,020h,005h,0fdh,034h	; 9b46  ~.. ..5..J.. ..4
	defb 00bh,018h,041h,0feh,002h,020h,020h,0cdh,076h,08eh,046h,0fdh,07eh,00ah,090h,0fdh	; 9b56  ..A..  .v.F.~...
	defb 077h,00ah,0fdh,07eh,00dh,090h,038h,005h,0fdh,077h,00dh,018h,008h,0e6h,007h,0fdh	; 9b66  w..~..8..w......
	defb 077h,00dh,0fdh,034h,00ch,018h,01dh,0cdh,076h,08eh,07eh,0fdh,086h,00ah,0fdh,077h	; 9b76  w..4....v.~....w
	defb 00ah,07eh,0fdh,086h,00dh,0fdh,077h,00dh,0feh,008h,038h,008h,0e6h,007h,0fdh,077h	; 9b86  .~....w...8....w
	defb 00dh,0fdh,035h,00ch,0fdh,07eh,00bh,0feh,0f8h,0d2h,013h,086h,001h,008h,008h,0cdh	; 9b96  ..5..~..........
	defb 054h,08fh,0d2h,013h,086h,0cdh,016h,08fh,0dah,013h,086h,0fdh,07eh,00ah,0fdh,077h	; 9ba6  T...........~..w
	defb 000h,0fdh,07eh,00bh,0fdh,077h,001h,0cdh,0c1h,09bh,0c9h,0ddh,0e5h,0ddh,021h,000h	; 9bb6  ..~..w........!.
	defb 0dch,0cdh,0dah,09bh,03ah,009h,0bch,0a7h,028h,007h,0ddh,021h,020h,0dch,0cdh,0dah	; 9bc6  ....:...(..! ...
	defb 09bh,0ddh,0e1h,0c9h,0ddh,07eh,000h,0fdh,046h,00ah,090h,0feh,0f8h,030h,004h,0feh	; 9bd6  .....~..F....0..
	defb 008h,030h,01ah,0ddh,07eh,001h,0fdh,046h,00bh,090h,0feh,0f8h,030h,004h,0feh,008h	; 9be6  .0..~..F....0...
	defb 030h,00bh,03eh,001h,032h,06bh,0bdh,03eh,001h,0cdh,0b4h,057h,0c9h,0c9h,0c9h,0ddh	; 9bf6  0.>.2k.>...W....
	defb 0e5h,0ddh,021h,000h,0dch,0cdh,024h,09ch,0cdh,043h,09ah,03ah,009h,0bch,0a7h,028h	; 9c06  ..!...$..C.:...(
	defb 00ah,0ddh,021h,020h,0dch,0cdh,024h,09ch,0cdh,043h,09ah,0ddh,0e1h,0c9h,0fdh,07eh	; 9c16  ..! ..$..C.....~
	defb 004h,0feh,010h,028h,00ah,0feh,012h,028h,006h,0feh,013h,028h,002h,018h,005h,011h	; 9c26  ...(...(...(....
	defb 00ch,0f4h,018h,003h,011h,008h,0f8h,0ddh,07eh,000h,0fdh,046h,00ah,090h,0bah,030h	; 9c36  ........~..F...0
	defb 003h,0bbh,030h,018h,0ddh,07eh,001h,0fdh,046h,00bh,090h,0bah,030h,003h,0bbh,030h	; 9c46  ..0..~..F...0..0
	defb 00bh,03eh,001h,032h,06bh,0bdh,03eh,001h,0cdh,0b4h,057h,0c9h,0c9h,0ddh,0e5h,011h	; 9c56  .>.2k.>...W.....
	defb 010h,000h,006h,006h,0ddh,021h,040h,0dch,0d5h,0c5h,0cdh,0a5h,09ch,0c1h,0d1h,038h	; 9c66  .....!@........8
	defb 007h,0ddh,019h,010h,0f3h,0ddh,0e1h,0c9h,0fdh,07eh,004h,0feh,016h,028h,003h,0fdh	; 9c76  .........~...(..
	defb 077h,01eh,0fdh,036h,004h,011h,0fdh,036h,005h,000h,0ddh,036h,004h,000h,0ddh,036h	; 9c86  w..6...6...6...6
	defb 000h,0ech,03eh,005h,0cdh,0b4h,057h,03eh,050h,0cdh,018h,05bh,0ddh,0e1h,0c9h,0ddh	; 9c96  ..>...W>P..[....
	defb 07eh,004h,0a7h,028h,02ch,0ddh,07eh,005h,0feh,001h,020h,025h,0ddh,07eh,007h,0feh	; 9ca6  ~..(,.~... %.~..
	defb 002h,0ddh,07eh,00ah,0fdh,046h,00ah,090h,0feh,0f8h,030h,004h,0feh,008h,030h,011h	; 9cb6  ..~..F....0...0.
	defb 0ddh,07eh,00bh,0fdh,046h,00bh,090h,0feh,0f8h,030h,004h,0feh,008h,030h,002h,037h	; 9cc6  .~..F....0...0.7
	defb 0c9h,0a7h,0c9h,0fdh,07eh,005h,0a7h,0c2h,060h,09dh,0fdh,034h,005h,0fdh,036h,00fh	; 9cd6  ....~...`..4..6.
	defb 000h,03ah,019h,0bch,0a7h,020h,024h,03ah,013h,0bch,0a7h,0fdh,07eh,004h,028h,007h	; 9ce6  .:... $:....~.(.
	defb 0feh,001h,0cah,079h,086h,018h,005h,0feh,00fh,0cah,079h,086h,03ah,010h,0bch,03ch	; 9cf6  ...y......y.:..<
	defb 03ch,0d6h,00ah,038h,006h,020h,0fah,0fdh,036h,00fh,0ffh,0cdh,06ah,0a0h,0fdh,07eh	; 9d06  <..8. ..6...j..~
	defb 004h,0feh,00fh,028h,042h,0fdh,06eh,006h,0fdh,066h,007h,0fdh,07eh,00fh,0a7h,020h	; 9d16  ...(B.n..f..~..
	defb 005h,011h,02eh,09eh,018h,007h,011h,0c0h,0ffh,019h,011h,043h,09eh,0cdh,007h,09eh	; 9d26  ...........C....
	defb 0cdh,067h,09fh,0d8h,0fdh,06eh,00ah,0fdh,066h,00bh,0fdh,07eh,00fh,0a7h,020h,005h	; 9d36  .g...n..f..~.. .
	defb 011h,02eh,09eh,018h,00bh,011h,0c0h,0ffh,019h,07ch,0e6h,003h,067h,011h,043h,09eh	; 9d46  .........|..g.C.
	defb 0afh,032h,07ch,0bdh,0cdh,003h,071h,0fdh,07eh,005h,0feh,001h,020h,012h,0cdh,07fh	; 9d56  .2|...q.~... ...
	defb 09fh,0d8h,0fdh,07eh,004h,0feh,001h,028h,007h,0feh,00fh,028h,003h,0c3h,096h,0a0h	; 9d66  ...~...(...(....
	defb 0fdh,07eh,004h,0feh,001h,028h,005h,0feh,00fh,0c2h,0c9h,0a0h,0fdh,06eh,006h,0fdh	; 9d76  .~...(.......n..
	defb 066h,007h,0fdh,07eh,00fh,0a7h,0cah,04eh,09eh,011h,0c0h,0ffh,019h,011h,038h,09eh	; 9d86  f..~...N......8.
	defb 07eh,0feh,050h,030h,031h,01ah,0beh,020h,00fh,013h,023h,01ah,0beh,020h,009h,013h	; 9d96  ~.P01.. ..#.. ..
	defb 001h,01fh,000h,009h,01ah,0beh,028h,01eh,011h,035h,09eh,0cdh,007h,09eh,0fdh,06eh	; 9da6  ......(..5.....n
	defb 00ah,0fdh,066h,00bh,011h,0c0h,0ffh,019h,07ch,0e6h,003h,067h,011h,035h,09eh,0afh	; 9db6  ..f.....|..g.5..
	defb 032h,07ch,0bdh,0cdh,003h,071h,0fdh,06eh,006h,0fdh,066h,007h,011h,03fh,09eh,07eh	; 9dc6  2|...q.n..f..?.~
	defb 0feh,050h,0d2h,07fh,09eh,01ah,0beh,020h,010h,013h,023h,01ah,0beh,020h,00ah,013h	; 9dd6  .P..... ..#.. ..
	defb 001h,01fh,000h,009h,01ah,0beh,0cah,07fh,09eh,011h,03ch,09eh,0cdh,007h,09eh,011h	; 9de6  ..........<.....
	defb 03ch,09eh,0fdh,06eh,00ah,0fdh,066h,00bh,0afh,032h,07ch,0bdh,0cdh,003h,071h,018h	; 9df6  <..n..f..2|...q.
	defb 078h,01ah,04fh,013h,01ah,047h,013h,079h,00eh,002h,013h,0c5h,0f5h,01ah,077h,0f1h	; 9e06  x.O..G.y......w.
	defb 0e5h,001h,000h,010h,009h,077h,0e1h,023h,013h,0c1h,00dh,020h,0eeh,00eh,002h,0c5h	; 9e16  .....w.#... ....
	defb 001h,01eh,000h,009h,0c1h,010h,0e4h,0c9h	; 9e26  ........

; ----------------------------------------------------------------------
; DATOS resto_partida_2: Sigue la copia de partida (alli, los dibujos de las
;   puertas): aqui sin lectores
;   0x9e2e..0x9e4e  (32 bytes)
DATA_resto_partida_2:
	defb 040h,002h,002h,018h,019h,01ch,01dh,040h,002h,002h,01ah,01bh,01eh,01fh,040h,002h	; 9e2e  @......@......@.
	defb 002h,008h,009h,00ch,00dh,040h,004h,002h,01ah,01bh,01eh,01fh,008h,009h,00ch,00dh	; 9e3e  .....@..........

; ----------------------------------------------------------------------
; DATOS resto_partida_3: Sigue la copia de partida: sin lectores
;   0x9e4e..0xa000  (434 bytes)
DATA_resto_partida_3:
	defb 07eh,0feh,050h,030h,02ch,011h,031h,09eh,01ah,0beh,020h,00fh,013h,023h,01ah,0beh	; 9e4e  ~.P0,.1... ..#..
	defb 020h,009h,013h,001h,01fh,000h,009h,01ah,0beh,028h,016h,011h,02eh,09eh,0cdh,007h	; 9e5e   ........(......
	defb 09eh,0fdh,06eh,00ah,0fdh,066h,00bh,011h,02eh,09eh,0afh,032h,07ch,0bdh,0cdh,003h	; 9e6e  ..n..f.....2|...
	defb 071h,0fdh,07eh,004h,0feh,00fh,028h,005h,0fdh,07eh,003h,0a7h,0c0h,0fdh,06eh,006h	; 9e7e  q.~...(..~....n.
	defb 0fdh,066h,007h,07eh,0feh,050h,0d0h,0fdh,07eh,00fh,0a7h,028h,008h,011h,0c0h,0ffh	; 9e8e  .f.~.P..~..(....
	defb 019h,07eh,0feh,050h,0d0h,0ddh,0e5h,0ddh,021h,000h,0dch,0cdh,0e7h,09eh,03ah,06ch	; 9e9e  .~.P....!.....:l
	defb 0bdh,0a7h,028h,006h,0afh,032h,035h,0bdh,018h,024h,03ah,009h,0bch,0a7h,028h,01eh	; 9eae  ..(..25..$:...(.
	defb 03ah,06dh,0bdh,032h,068h,0bdh,0ddh,021h,020h,0dch,0cdh,0e7h,09eh,03ah,06ch,0bdh	; 9ebe  :m.2h..! ....:l.
	defb 0a7h,028h,00bh,0fdh,07eh,00fh,0a7h,028h,005h,03eh,001h,032h,035h,0bdh,0ddh,0e1h	; 9ece  .(..~..(.>.25...
	defb 03ah,06ch,0bdh,0a7h,0c2h,079h,086h,018h,062h,0ddh,07eh,006h,0a7h,0c0h,0ddh,07eh	; 9ede  :l...y..b.~....~
	defb 009h,0a7h,0c0h,0ddh,07eh,000h,0fdh,046h,000h,090h,0feh,0f8h,030h,004h,0feh,008h	; 9eee  ....~..F....0...
	defb 030h,048h,0ddh,07eh,001h,0fdh,046h,001h,090h,0feh,0f8h,030h,004h,0feh,008h,030h	; 9efe  0H.~..F....0...0
	defb 039h,03ah,068h,0bdh,0feh,001h,020h,032h,03ah,019h,0bch,0a7h,020h,006h,0fdh,07eh	; 9f0e  9:h... 2:... ..~
	defb 00fh,0a7h,028h,009h,0afh,032h,019h,0bch,03eh,001h,032h,039h,0bdh,0afh,032h,038h	; 9f1e  ..(..2..>.29..28
	defb 0bdh,0fdh,07eh,00fh,0a7h,028h,005h,03eh,001h,032h,038h,0bdh,0fdh,06eh,00ah,0fdh	; 9f2e  ..~..(.>.28..n..
	defb 066h,00bh,022h,036h,0bdh,03eh,001h,032h,06ch,0bdh,0c9h,0cdh,052h,09fh,0d0h,0fdh	; 9f3e  f."6.>.2l...R...
	defb 036h,005h,001h,0c9h,0fdh,07eh,008h,047h,03ah,07bh,0bch,0b8h,028h,002h,030h,007h	; 9f4e  6....~.G:{..(.0.
	defb 0c6h,018h,0b8h,038h,002h,0a7h,0c9h,037h,0c9h,0fdh,07eh,008h,047h,03ah,07bh,0bch	; 9f5e  ...8...7..~.G:{.
	defb 04fh,0d6h,002h,030h,002h,03eh,000h,0b8h,028h,002h,030h,036h,079h,0c6h,01fh,018h	; 9f6e  O..0.>..(.06y...
	defb 010h,0fdh,07eh,008h,047h,03ah,07bh,0bch,0c6h,002h,0b8h,028h,002h,030h,023h,0c6h	; 9f7e  ..~.G:{....(.0#.
	defb 015h,0b8h,038h,01eh,0fdh,034h,005h,03ah,07bh,0bch,047h,0fdh,07eh,008h,090h,0e6h	; 9f8e  ..8..4.:{.G.~...
	defb 01fh,007h,007h,007h,047h,03eh,0d0h,090h,047h,03ah,043h,0bch,080h,0fdh,077h,000h	; 9f9e  ....G>..G:C...w.
	defb 0a7h,0c9h,037h,0c9h,0fdh,07eh,005h,0a7h,0c2h,054h,0a0h,0fdh,07eh,008h,0feh,017h	; 9fae  ..7..~...T..~...
	defb 038h,021h,03ah,07bh,0bch,047h,03ah,04fh,0bch,0b8h,038h,017h,028h,015h,0fdh,0e5h	; 9fbe  8!:{.G:O..8.(...
	defb 0cdh,01ah,04ch,0cdh,045h,074h,0fdh,0e1h,0fdh,046h,008h,03ah,07bh,0bch,0b8h,030h	; 9fce  ..L.Et...F.:{..0
	defb 002h,018h,0dfh,03ah,07bh,0bch,047h,0fdh,07eh,008h,090h,0e6h,01fh,007h,007h,007h	; 9fde  ...:{.G.~.......
	defb 047h,03eh,0d0h,090h,047h,03ah,043h,0bch,080h,0ddh,077h,00ah,0fdh,07eh,001h,0ddh	; 9fee  G>..G:C...w..~..
	defb 077h,00bh	; 9ffe

; ----------------------------------------------------------------------
; DATOS resto_juego: Byte a byte lo mismo que el modulo juego en
;   0x7000-0x74FF: restos, sin lectores (y 0xA400-0xA4FF lo pisa la musica)
;   0xa000..0xa500  (1280 bytes)
DATA_resto_juego:
	defb 01ah,013h,032h,072h,0bdh,01ah,013h,06fh,01ah,013h,0edh,053h,073h,0bdh,067h,0ebh	; a000  ..2r...o...Ss.g.
	defb 01ah,0d5h,0e6h,001h,0a7h,020h,005h,0cdh,05fh,04fh,018h,003h,0cdh,04dh,04fh,0d1h	; a010  ..... .._O...MO.
	defb 01ah,013h,0e6h,0f0h,032h,032h,0bch,01ah,013h,032h,075h,0bdh,032h,085h,0bdh,01ah	; a020  ....22...2u.2...
	defb 013h,032h,076h,0bdh,0edh,053h,077h,0bdh,0edh,053h,083h,0bdh,02ah,081h,0bdh,03ah	; a030  .2v..Sw..S..*..:
	defb 072h,0bdh,047h,0edh,05bh,083h,0bdh,03ah,076h,0bdh,04fh,01ah,0a7h,028h,00dh,0e5h	; a040  r.G.[..:v.O..(..
	defb 0d5h,0c5h,02ah,087h,0bdh,01ah,0cdh,068h,04fh,0c1h,0d1h,0e1h,013h,023h,0e5h,02ah	; a050  ..*....hO....#.*
	defb 087h,0bdh,023h,022h,087h,0bdh,0e1h,005h,028h,009h,00dh,020h,0deh,0edh,05bh,077h	; a060  ..#"....(.. ..[w
	defb 0bdh,018h,0d0h,03ah,071h,0bdh,03dh,032h,071h,0bdh,0a7h,020h,005h,0edh,05bh,073h	; a070  ...:q.=2q.. ..[s
	defb 0bdh,0c9h,00dh,028h,003h,013h,018h,0fah,0edh,053h,083h,0bdh,03ah,085h,0bdh,03dh	; a080  ...(.....S..:..=
	defb 032h,085h,0bdh,0a7h,028h,01eh,02ah,081h,0bdh,0d5h,011h,020h,000h,019h,0d1h,022h	; a090  2...(.*.... ..."
	defb 081h,0bdh,02ah,089h,0bdh,0d5h,011h,020h,000h,019h,0d1h,022h,089h,0bdh,022h,087h	; a0a0  ..*.... ..."..".
	defb 0bdh,0c3h,03ch,070h,03ah,075h,0bdh,032h,085h,0bdh,0edh,05bh,077h,0bdh,0edh,053h	; a0b0  ..<p:u.2...[w..S
	defb 083h,0bdh,0c3h,096h,070h,021h,000h,0c0h,0a7h,04fh,028h,009h,047h,0d5h,011h,020h	; a0c0  ....p!...O(.G..
	defb 000h,019h,010h,0fdh,0d1h,01ah,013h,047h,085h,030h,001h,024h,06fh,0e5h,021h,000h	; a0d0  .......G.0.$o.!.
	defb 000h,03ah,07ch,0bdh,084h,067h,079h,0a7h,028h,00bh,048h,047h,0d5h,011h,020h,000h	; a0e0  .:|..gy.(.HG.. .
	defb 019h,010h,0fdh,0d1h,041h,07dh,080h,030h,001h,024h,06fh,022h,089h,0bdh,022h,087h	; a0f0  ....A}.0.$o"..".
	defb 0bdh,0e1h,0c9h,03ah,07ch,0bdh,047h,07ch,080h,0e6h,00fh,067h,0e6h,00ch,032h,07eh	; a100  ...:|.G|...g..2~
	defb 0bdh,01ah,0e6h,0f0h,032h,032h,0bch,01ah,013h,0e6h,00fh,020h,005h,0cdh,05fh,04fh	; a110  ....22..... .._O
	defb 018h,003h,0cdh,04dh,04fh,01ah,013h,047h,01ah,013h,032h,071h,0bdh,03ah,071h,0bdh	; a120  ...MO..G..2q.:q.
	defb 04fh,0e5h,01ah,0a7h,028h,007h,0e5h,0d5h,0cdh,068h,04fh,0d1h,0e1h,013h,023h,00dh	; a130  O...(....hO...#.
	defb 020h,0f0h,0e1h,0d5h,011h,020h,000h,019h,07ch,0e6h,003h,067h,03ah,07eh,0bdh,0b4h	; a140   .... ..|..g:~..
	defb 067h,0d1h,010h,0d9h,0c9h,03ah,012h,0bch,085h,030h,001h,024h,06fh,07eh,0c9h,03ah	; a150  g....:...0.$o~.:
	defb 015h,0bch,087h,085h,030h,001h,024h,06fh,05eh,023h,056h,0c9h,03eh,001h,032h,002h	; a160  ....0.$o^#V.>.2.
	defb 0bch,0cdh,0f4h,057h,021h,03eh,0bch,006h,024h,036h,000h,023h,010h,0fbh,021h,000h	; a170  ...W!>..$6.#..!.
	defb 0cbh,011h,000h,010h,006h,020h,036h,032h,0e5h,019h,036h,000h,0e1h,023h,010h,0f6h	; a180  ..... 62..6..#..
	defb 0cdh,05fh,072h,021h,040h,003h,022h,045h,0bch,021h,000h,0cbh,022h,047h,0bch,0afh	; a190  ._r!@."E.!.."G..
	defb 032h,041h,0bch,006h,01dh,00eh,008h,0c5h,0cdh,045h,074h,0c1h,00dh,020h,0f8h,0afh	; a1a0  2A.......Et.. ..
	defb 032h,033h,0bch,010h,0f0h,021h,080h,003h,022h,04bh,0bch,021h,040h,0cbh,022h,04dh	; a1b0  23...!.."K.!@."M
	defb 0bch,0afh,032h,042h,0bch,03eh,009h,032h,033h,0bch,0cdh,0d1h,071h,0cdh,0e7h,071h	; a1c0  ..2B.>.23...q..q
	defb 0c9h,03ah,034h,0bdh,0a7h,020h,005h,011h,040h,000h,018h,003h,011h,050h,000h,021h	; a1d0  .:4.. ..@....P.!
	defb 000h,085h,006h,010h,0c3h,016h,081h,03ah,00ch,0bch,0a7h,028h,005h,021h,04dh,072h	; a1e0  .......:...(.!Mr
	defb 018h,003h,021h,03bh,072h,03ah,000h,0bch,047h,03ah,005h,0bch,0b0h,028h,029h,03ah	; a1f0  ..!.r:..G:...():
	defb 019h,0bch,0a7h,020h,026h,03ah,034h,0bdh,0a7h,020h,024h,03ah,012h,0bch,03ch,087h	; a200  ... &:4.. $:..<.
	defb 085h,030h,001h,024h,06fh,05eh,023h,056h,021h,000h,0a4h,006h,00ch,0cdh,016h,081h	; a210  .0.$o^#V!.......
	defb 0cdh,0f4h,057h,0afh,032h,002h,0bch,0c9h,0afh,018h,0e4h,03eh,006h,018h,0e0h,0feh	; a220  ..W.2......>....
	defb 006h,028h,004h,03eh,007h,018h,0d8h,03eh,008h,018h,0d4h,030h,001h,03ch,001h,048h	; a230  .(.>...>...0.<.H
	defb 001h,054h,001h,060h,001h,06ch,001h,078h,001h,084h,001h,090h,001h,09ch,001h,0a8h	; a240  .T.`.l.x........
	defb 001h,0b4h,001h,0c0h,001h,0cch,001h,0d8h,001h,0e4h,001h,0f0h,001h,0fch,001h,03ah	; a250  ...............:
	defb 019h,0bch,0a7h,020h,01eh,00eh,000h,03ah,010h,0bch,0feh,033h,028h,00ah,0feh,032h	; a260  ... ...:...3(..2
	defb 020h,008h,006h,00bh,03eh,012h,018h,015h,03eh,031h,0feh,00ah,038h,00bh,0d6h,00ah	; a270   ...>...>1..8...
	defb 00ch,018h,0f7h,03dh,047h,03eh,012h,018h,004h,047h,079h,0c6h,00dh,0c5h,0cdh,051h	; a280  ...=G>...Gy....Q
	defb 080h,0c1h,078h,021h,080h,09ch,087h,087h,0cdh,058h,071h,006h,004h,078h,03dh,032h	; a290  ..x!.....Xq..x=2
	defb 015h,0bch,07eh,0c5h,0e5h,0cdh,0ebh,072h,0e1h,0c1h,023h,07eh,0a7h,028h,002h,010h	; a2a0  ..~....r..#~.(..
	defb 0ech,021h,000h,0c0h,03ah,015h,0bch,0a7h,04fh,028h,007h,011h,0c0h,002h,047h,019h	; a2b0  .!..:...O(....G.
	defb 010h,0fdh,03eh,003h,091h,028h,007h,047h,00eh,016h,0afh,081h,010h,0fdh,032h,04fh	; a2c0  ..>..(.G......2O
	defb 0bch,03ah,015h,0bch,0a7h,0c8h,011h,0c0h,000h,0edh,052h,006h,0c0h,011h,000h,010h	; a2d0  .:........R.....
	defb 036h,032h,0e5h,019h,036h,000h,0e1h,023h,010h,0f6h,0c9h,021h,000h,09ch,0cdh,062h	; a2e0  62..6..#...!...b
	defb 071h,0d5h,021h,000h,0c0h,03ah,015h,0bch,011h,0c0h,002h,0a7h,028h,004h,047h,019h	; a2f0  q.!..:......(.G.
	defb 010h,0fdh,022h,049h,0bch,0d1h,01ah,013h,0feh,0ffh,0cah,094h,075h,0feh,0feh,028h	; a300  .."I........u..(
	defb 005h,0cdh,02ch,073h,018h,0f0h,01ah,013h,06fh,01ah,013h,067h,0d5h,0ebh,01ah,013h	; a310  ..,s....o..g....
	defb 0feh,0ffh,028h,005h,0cdh,02ch,073h,018h,0f5h,0d1h,018h,0dah,0feh,080h,038h,036h	; a320  ..(..,s.......86
	defb 0d6h,080h,0cdh,026h,074h,022h,081h,0bdh,01ah,013h,06fh,01ah,013h,067h,0edh,053h	; a330  ...&t"....o..g.S
	defb 073h,0bdh,0ebh,01ah,032h,032h,0bch,013h,01ah,013h,032h,071h,0bdh,032h,075h,0bdh	; a340  s...22....2q.2u.
	defb 032h,085h,0bdh,01ah,013h,032h,072h,0bdh,032h,076h,0bdh,0edh,053h,077h,0bdh,0edh	; a350  2....2r.2v..Sw..
	defb 053h,083h,0bdh,0c3h,09bh,073h,0cdh,026h,074h,022h,081h,0bdh,01ah,013h,032h,071h	; a360  S....s.&t"....2q
	defb 0bdh,01ah,013h,032h,072h,0bdh,01ah,013h,06fh,01ah,013h,0edh,053h,073h,0bdh,067h	; a370  ...2r...o...Ss.g
	defb 0ebh,01ah,013h,032h,032h,0bch,01ah,013h,032h,075h,0bdh,032h,085h,0bdh,01ah,013h	; a380  ...22...2u.2....
	defb 032h,076h,0bdh,0edh,053h,077h,0bdh,0edh,053h,083h,0bdh,02ah,081h,0bdh,03ah,072h	; a390  2v..Sw..S..*..:r
	defb 0bdh,047h,0edh,05bh,083h,0bdh,03ah,076h,0bdh,04fh,01ah,0a7h,028h,00fh,02ah,087h	; a3a0  .G.[..:v.O..(.*.
	defb 0bdh,01ah,077h,0e5h,07ch,0c6h,010h,067h,03ah,032h,0bch,077h,0e1h,013h,023h,0e5h	; a3b0  ..w.|..g:2.w..#.
	defb 02ah,087h,0bdh,023h,022h,087h,0bdh,0e1h,005h,028h,009h,00dh,020h,0dch,0edh,05bh	; a3c0  *..#"....(.. ..[
	defb 077h,0bdh,018h,0ceh,03ah,071h,0bdh,03dh,032h,071h,0bdh,0a7h,020h,005h,0edh,05bh	; a3d0  w...:q.=2q.. ..[
	defb 073h,0bdh,0c9h,00dh,028h,003h,013h,018h,0fah,0edh,053h,083h,0bdh,03ah,085h,0bdh	; a3e0  s...(.....S..:..
	defb 03dh,032h,085h,0bdh,0a7h,028h,01eh,02ah,081h,0bdh,0d5h,011h,020h,000h,019h,0d1h	; a3f0  =2...(.*.... ...
	defb 022h,081h,0bdh,02ah,089h,0bdh,0d5h,011h,020h,000h,019h,0d1h,022h,089h,0bdh,022h	; a400  "..*.... ...".."
	defb 087h,0bdh,0c3h,09bh,073h,03ah,075h,0bdh,032h,085h,0bdh,0edh,05bh,077h,0bdh,0edh	; a410  ....s:u.2...[w..
	defb 053h,083h,0bdh,0c3h,0f7h,073h,02ah,049h,0bch,0a7h,04fh,028h,009h,047h,0d5h,011h	; a420  S....s*I..O(.G..
	defb 020h,000h,019h,010h,0fdh,0d1h,01ah,013h,047h,085h,030h,001h,024h,06fh,022h,089h	; a430   .......G.0.$o".
	defb 0bdh,022h,087h,0bdh,0c9h,03ah,033h,0bch,0feh,008h,0d0h,03ch,032h,033h,0bch,0cdh	; a440  ."...:3....<23..
	defb 04dh,04fh,03ah,041h,0bch,0a7h,028h,019h,03ah,033h,0bch,0ddh,0e5h,02ah,04bh,0bch	; a450  MO:A..(.:3...*K.
	defb 03dh,0a7h,028h,007h,011h,004h,000h,047h,019h,010h,0fdh,0e5h,02ah,04dh,0bch,018h	; a460  =.(....G....*M..
	defb 017h,03ah,033h,0bch,0ddh,0e5h,02ah,045h,0bch,03dh,0a7h,028h,007h,011h,004h,000h	; a470  .:3...*E.=.(....
	defb 047h,019h,010h,0fdh,0e5h,02ah,047h,0bch,011h,004h,000h,03ah,033h,0bch,03dh,0a7h	; a480  G....*G....:3.=.
	defb 028h,004h,047h,019h,010h,0fdh,0ebh,0e1h,0d5h,07ah,0c6h,010h,057h,0d5h,0ddh,0e1h	; a490  (.G......z..W...
	defb 0d1h,006h,004h,07ah,0feh,0c0h,038h,014h,0ddh,07eh,000h,032h,032h,0bch,01ah,0cdh	; a4a0  ...z..8..~.22...
	defb 068h,04fh,023h,013h,0ddh,023h,010h,0f0h,0ddh,0e1h,018h,040h,0afh,032h,032h,0bch	; a4b0  hO#..#.....@.22.
	defb 03eh,032h,0cdh,068h,04fh,023h,010h,0f8h,0ddh,0e1h,018h,030h,0cdh,05fh,04fh,0afh	; a4c0  >2.hO#.....0._O.
	defb 032h,032h,0bch,02ah,045h,0bch,07ch,0d6h,0dbh,067h,03ah,048h,0bch,0e6h,00fh,0cdh	; a4d0  22.*E.|..g:H....
	defb 068h,04fh,023h,03ah,047h,0bch,0e6h,0f0h,0cbh,03fh,0cbh,03fh,0cbh,03fh,0cbh,03fh	; a4e0  hO#:G....?.?.?.?
	defb 0cdh,068h,04fh,023h,03ah,047h,0bch,0e6h,00fh,0cdh,068h,04fh,03ah,033h,0bch,0feh	; a4f0  .hO#:G....hO:3..
