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
	ld iy,0cc00h		;8500   ; 0xCC00 objetos (16 x 32 bytes)
L_8504:
	ld b,010h		;8504
L_8506:
	push bc			;8506
L_8507:
	ld a,(iy+004h)		;8507
L_850A:
	and a			;850a
L_850B:
	jr nz,enemigo_uno		;850b
L_850D:
	ld de,00020h		;850d
L_8510:
	add iy,de		;8510
L_8512:
	pop bc			;8512
L_8513:
	djnz L_8506		;8513
cosas:		; Las cuatro cosas de 0xDCA0 (16 bytes), con la misma tabla [b03:A08C]
	ld iy,0dca0h		;8515
L_8519:
	ld b,004h		;8519
L_851B:
	push bc			;851b
L_851C:
	ld a,(iy+004h)		;851c
L_851F:
	and a			;851f
L_8520:
	jr nz,L_8532		;8520
L_8522:
	ld de,00010h		;8522
L_8525:
	add iy,de		;8525
L_8527:
	pop bc			;8527
L_8528:
	djnz L_851B		;8528
L_852A:
	jp objetos		;852a   ; objetos: Los 16 objetos de 0xCF00
enemigo_uno:		; Un enemigo [b03:A0A4]
	call L_8586		;852d
L_8530:
	jr L_850D		;8530
L_8532:
	call L_8586		;8532
L_8535:
	jr L_8522		;8535

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8537..0x8569  (50 bytes)
DATA_8537:
	defb 0a8h,08bh,0a8h,08bh,0a8h,08bh,0a8h,08bh,0d4h,090h,030h,092h,0a8h,08bh,0a8h,08bh	; 8537  ..........0.....
	defb 0a8h,08bh,0a8h,08bh,0a8h,08bh,0a8h,08bh,0a8h,08bh,0a8h,08bh,01bh,089h,01bh,089h	; 8547  ................
	defb 084h,086h,018h,097h,084h,086h,084h,086h,0d6h,089h,030h,092h,0a4h,099h,02fh,09bh	; 8557  ..........0.../.
	defb 067h,098h	; 8567

; ======================================================================
; CODIGO 0x8569..0x8599  (48 bytes)
; ======================================================================


objetos:		; Los 16 objetos de 0xCF00: su rutina de b03:A125 segun el tipo; luego la cosa que aparece al azar [b03:A0FA]
	ld iy,0cf00h		;8569   ; 0xCF00 objetos (16 x 16 bytes)
L_856D:
	ld b,010h		;856d
L_856F:
	push bc			;856f
L_8570:
	ld a,(iy+004h)		;8570
L_8573:
	and a			;8573
L_8574:
	jr nz,L_8581		;8574
L_8576:
	ld de,00010h		;8576
L_8579:
	add iy,de		;8579
L_857B:
	pop bc			;857b
L_857C:
	djnz L_856F		;857c
L_857E:
	jp aparece_cosa		;857e   ; aparece_cosa: Fuera de jefe, contrarreloj, traje 2 y segunda vuelta
L_8581:
	call L_8594		;8581
L_8584:
	jr L_8576		;8584
L_8586:
	ld hl,08537h		;8586
L_8589:
	add a,a			;8589
L_858A:
	add a,l			;858a
L_858B:
	jr nc,L_858E		;858b
	inc h			;858d
L_858E:
	ld l,a			;858e
L_858F:
	ld e,(hl)			;858f
L_8590:
	inc hl			;8590
L_8591:
	ld d,(hl)			;8591
L_8592:
	ex de,hl			;8592
L_8593:
	jp (hl)			;8593
L_8594:
	ld hl,08599h		;8594
L_8597:
	jr L_8589		;8597

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8599..0x85bb  (34 bytes)
DATA_8599:
	defb 0d9h,09ch,0d9h,09ch,0b2h,09fh,057h,0a0h,057h,0a0h,057h,0a0h,057h,0a0h,057h,0a0h	; 8599  ......W.W.W.W.W.
	defb 057h,0a0h,039h,0a2h,0cch,0a2h,039h,0a3h,057h,0a0h,057h,0a0h,057h,0a0h,0d9h,09ch	; 85a9  W.9...9.W.W.W...
	defb 0cfh,0a3h	; 85b9

; ======================================================================
; CODIGO 0x85bb..0x8b43  (1416 bytes)
; ======================================================================


aparece_cosa:		; Fuera de jefe, contrarreloj, traje 2 y segunda vuelta: cada 0x32-0x51 segundos (0xBD43, al azar) sale una cosa 0x1D en 0xDCA0 [b03:A18F]
	ld a,(0bd34h)		;85bb   ; 0xBD34 fase especial
L_85BE:
	and a			;85be
L_85BF:
	ret nz			;85bf
L_85C0:
	ld a,(0bc19h)		;85c0   ; 0xBC19 fase de bonificacion (contrarreloj)
L_85C3:
	and a			;85c3
L_85C4:
	ret nz			;85c4
L_85C5:
	ld a,(0bc25h)		;85c5   ; 0xBC25 traje de los jugadores (0-2)
L_85C8:
	cp 002h		;85c8
L_85CA:
	ret z			;85ca
L_85CB:
	ld a,(0bc13h)		;85cb   ; 0xBC13 segunda vuelta
L_85CE:
	and a			;85ce
L_85CF:
	ret nz			;85cf
L_85D0:
	ld a,(0bd42h)		;85d0   ; 0xBD42 cuenta los cuadros del segundo (60)
L_85D3:
	inc a			;85d3
L_85D4:
	ld (0bd42h),a		;85d4   ; 0xBD42 cuadros del segundo (cosas)
L_85D7:
	cp 03ch		;85d7
L_85D9:
	ret c			;85d9
L_85DA:
	xor a			;85da
L_85DB:
	ld (0bd42h),a		;85db   ; 0xBD42 cuadros del segundo (cosas)
L_85DE:
	ld a,(0bd44h)		;85de   ; 0xBD44 segundos desde la ultima cosa o marca
L_85E1:
	inc a			;85e1
L_85E2:
	ld (0bd44h),a		;85e2   ; 0xBD44 segundos desde la ultima cosa o marca
L_85E5:
	ld a,(0bd43h)		;85e5   ; 0xBD43 segundos para la cosa siguiente (al azar)
L_85E8:
	dec a			;85e8
L_85E9:
	ld (0bd43h),a		;85e9   ; 0xBD43 segundos para la cosa siguiente (al azar)
L_85EC:
	ret nz			;85ec
	ld a,r		;85ed
	and 01fh		;85ef
	add a,032h		;85f1
	ld (0bd43h),a		;85f3   ; 0xBD43 segundos para la cosa siguiente (al azar)
	ld iy,0dca0h		;85f6
	ld b,004h		;85fa
L_85FC:
	ld a,(iy+004h)		;85fc
	and a			;85ff
	jr z,L_860A		;8600
	ld de,00010h		;8602
	add iy,de		;8605
	djnz L_85FC		;8607
	ret			;8609
L_860A:
	ld (iy+004h),018h		;860a
	xor a			;860e
	ld (0bd44h),a		;860f   ; 0xBD44 segundos desde la ultima cosa o marca
	ret			;8612
L_8613:
	push iy		;8613
L_8615:
	pop hl			;8615
L_8616:
	ld b,010h		;8616
L_8618:
	ld (hl),000h		;8618
L_861A:
	inc hl			;861a
L_861B:
	djnz L_8618		;861b
L_861D:
	ld (iy+000h),0ech		;861d
L_8621:
	ret			;8621
enemigo_a_jefe:		; Copia el enemigo IY (32 bytes) al hueco del jefe de su numero (+0x0F) en 0xDCE0 y lo borra de aqui [b03:A1F6]
	ld a,(iy+00fh)		;8622
	rrca			;8625
	rrca			;8626
	rrca			;8627
	ld b,a			;8628
	and 0e0h		;8629
	ld e,a			;862b
	ld a,b			;862c
	and 003h		;862d
	ld d,a			;862f
	ld hl,0dce0h		;8630
	add hl,de			;8633
	push hl			;8634
	push iy		;8635
	pop hl			;8637
	push hl			;8638
	ld b,020h		;8639
L_863B:
	ld (hl),000h		;863b
	inc hl			;863d
	djnz L_863B		;863e
	ld (iy+000h),0ech		;8640
	ld (iy+010h),0ech		;8644
	pop hl			;8648
	pop de			;8649
	ld bc,00020h		;864a
	ldir		;864d
	ret			;864f
borra_hueco_jefe:		; Borra el hueco del jefe del numero de IY [b03:A224]
	push iy		;8650   ; el hueco: numero (+0x0F) * 32 desde 0xDCE0
L_8652:
	ld a,(iy+00fh)		;8652
L_8655:
	rrca			;8655
L_8656:
	rrca			;8656
L_8657:
	rrca			;8657
L_8658:
	ld b,a			;8658
L_8659:
	and 0e0h		;8659   ; bits 0-2 x 32 en E
L_865B:
	ld e,a			;865b
L_865C:
	ld a,b			;865c
L_865D:
	and 003h		;865d   ; bit 3 en D (256 mas)
L_865F:
	ld d,a			;865f
L_8660:
	ld hl,0dce0h		;8660
L_8663:
	add hl,de			;8663
L_8664:
	push hl			;8664
L_8665:
	pop iy		;8665
L_8667:
	ld b,020h		;8667
L_8669:
	ld (hl),000h		;8669
L_866B:
	inc hl			;866b
L_866C:
	djnz L_8669		;866c
L_866E:
	ld (iy+000h),0ech		;866e
L_8672:
	ld (iy+010h),0ech		;8672
L_8676:
	pop iy		;8676
L_8678:
	ret			;8678
borra_ficha:		; Borra los 16 bytes de IY [b03:A24D]
	push iy		;8679
L_867B:
	pop hl			;867b
L_867C:
	ld b,010h		;867c
L_867E:
	ld (hl),000h		;867e
L_8680:
	inc hl			;8680
L_8681:
	djnz L_867E		;8681
L_8683:
	ret			;8683

; ----------------------------------------------------------------------
; ===== Los enemigos que andan =====
; ----------------------------------------------------------------------
andador:		; Enemigo que anda por el suelo y cae (tipos 0x10, 0x12, 0x13): estado 0 nace, 1 espera, 2 anda, 3 cae [b03:A258]
	ld a,(iy+005h)		;8684
L_8687:
	and a			;8687
L_8688:
	jr nz,andador_espera		;8688
L_868A:
	call entra_en_vista		;868a   ; 0x8ECE lo pone en su sitio; espera 3 cuadros y otros 0x10-0x2F al azar (+0x1D)
L_868D:
	ret c			;868d
L_868E:
	ld a,003h		;868e
L_8690:
	ld (iy+006h),a		;8690
L_8693:
	ld (iy+009h),a		;8693
L_8696:
	ld a,r		;8696
L_8698:
	and 01fh		;8698
L_869A:
	add a,010h		;869a
L_869C:
	ld (iy+01dh),a		;869c
L_869F:
	call dibujo_de_tipo		;869f   ; dibujo_de_tipo: El dibujo base del tipo
L_86A2:
	jp sprite_en_sitio		;86a2   ; sprite_en_sitio: El sprite
andador_espera:		; Estado 1: espera (0x8F16) y vuelve a nacer [b03:A279]
	cp 001h		;86a5
L_86A7:
	jr nz,andador_anda		;86a7
	call sigue_en_vista		;86a9   ; sigue_en_vista: Sigue en la vista
	ret nc			;86ac
	ld (iy+005h),000h		;86ad
	ret			;86b1
andador_anda:		; Estado 2: si debajo no hay pared (casilla 0x10 mas abajo < 0x50) ni tiro que pisar, a caer [b03:A286]
	cp 002h		;86b2
L_86B4:
	jp nz,andador_cae		;86b4   ; andador_cae: Estado 3
L_86B7:
	ld bc,01008h		;86b7
L_86BA:
	call casilla_enemigo		;86ba   ; casilla_enemigo: La casilla del mapa en
L_86BD:
	cp 050h		;86bd
L_86BF:
	jr nc,L_86D1		;86bf
L_86C1:
	call hay_andador_debajo		;86c1   ; hay_andador_debajo: Hay un andador
L_86C4:
	jr nc,L_86D1		;86c4
L_86C6:
	ld a,(iy+00ah)		;86c6
L_86C9:
	cp 0c8h		;86c9
L_86CB:
	jr nc,L_86D1		;86cb
L_86CD:
	ld (iy+005h),003h		;86cd
L_86D1:
	call sigue_en_vista		;86d1   ; 0x8F16 lo mueve; si choca con el jugador, 0x4118
L_86D4:
	jp c,sale_de_pantalla		;86d4   ; sale_de_pantalla: Fuera de la vista
L_86D7:
	ld a,(iy+004h)		;86d7   ; el 0x10 mira al jugador; los demas solo andan
L_86DA:
	cp 010h		;86da
L_86DC:
	jr z,mira_jugador		;86dc
andador_dibujo:		; Dibujo base + paso (0xBD93) y el de abajo + 4 [b03:A2B2]
	ld b,(iy+00eh)		;86de
L_86E1:
	ld a,(0bd93h)		;86e1
L_86E4:
	and 030h		;86e4
L_86E6:
	rrca			;86e6
L_86E7:
	add a,b			;86e7
L_86E8:
	ld (iy+002h),a		;86e8
L_86EB:
	add a,004h		;86eb
L_86ED:
	ld (iy+012h),a		;86ed
L_86F0:
	jp sprite_en_sitio		;86f0   ; sprite_en_sitio: El sprite
mira_jugador:		; El tipo 0x10: cada pocos cuadros mira si el jugador esta a su altura (12 puntos) y se vuelve hacia el [b03:A2C7]
	ld a,(iy+005h)		;86f3
L_86F6:
	cp 003h		;86f6
L_86F8:
	jr z,andador_dibujo		;86f8
L_86FA:
	dec (iy+006h)		;86fa
L_86FD:
	jr z,L_8707		;86fd
L_86FF:
	ld a,(iy+008h)		;86ff
L_8702:
	and a			;8702
L_8703:
	jr z,no_persigue		;8703
	jr persigue		;8705
L_8707:
	ld a,(iy+009h)		;8707
L_870A:
	ld (iy+006h),a		;870a
L_870D:
	ld a,(iy+002h)		;870d
L_8710:
	cp 0c0h		;8710
L_8712:
	jr z,no_persigue		;8712
L_8714:
	ld a,(ix+000h)		;8714
L_8717:
	ld b,(iy+00ah)		;8717
L_871A:
	sub b			;871a
L_871B:
	cp 00ch		;871b
L_871D:
	jr c,persigue		;871d
L_871F:
	cp 0f4h		;871f
L_8721:
	jr c,no_persigue		;8721
persigue:		; Se vuelve hacia el jugador: dibujo 0xD0 a la derecha, 0xD8 a la izquierda [b03:A2F7]
	ld (iy+008h),001h		;8723
	ld a,(ix+001h)		;8727
	ld b,(iy+00bh)		;872a
	sub b			;872d
	jr nc,L_8738		;872e
	ld (iy+007h),000h		;8730
	ld a,0d0h		;8734
	jr L_875B		;8736
L_8738:
	ld (iy+007h),0ffh		;8738
	ld a,0d8h		;873c
	jr L_875B		;873e
no_persigue:		; Anda normal; dibujos 0xC8-0xCF [b03:A314]
	ld (iy+008h),000h		;8740
L_8744:
	ld a,(0bd93h)		;8744
L_8747:
	and 020h		;8747
L_8749:
	rrca			;8749
L_874A:
	rrca			;874a
L_874B:
	add a,(iy+00eh)		;874b
L_874E:
	ld b,a			;874e
L_874F:
	ld a,(iy+002h)		;874f
L_8752:
	cp 0d0h		;8752
L_8754:
	ld a,b			;8754
L_8755:
	jr c,L_875B		;8755
	cp 0c8h		;8757
	jr nz,L_86F0		;8759
L_875B:
	ld (iy+002h),a		;875b
L_875E:
	add a,004h		;875e
L_8760:
	ld (iy+012h),a		;8760
L_8763:
	jr L_86F0		;8763
andador_cae:		; Estado 3: cae un punto cada +9 cuadros (cada 8 puntos una fila menos) hasta tocar suelo [b03:A339]
	dec (iy+006h)		;8765
L_8768:
	jp nz,L_86D1		;8768
L_876B:
	ld a,(iy+009h)		;876b
L_876E:
	ld (iy+006h),a		;876e
L_8771:
	inc (iy+00ah)		;8771
L_8774:
	inc (iy+00dh)		;8774
L_8777:
	ld a,(iy+00dh)		;8777
L_877A:
	cp 008h		;877a
L_877C:
	jr c,L_8785		;877c
	ld (iy+00dh),000h		;877e
	dec (iy+00ch)		;8782
L_8785:
	ld bc,01008h		;8785
L_8788:
	call casilla_enemigo		;8788   ; casilla_enemigo: La casilla del mapa en
L_878B:
	cp 050h		;878b
L_878D:
	jr nc,andador_suelo		;878d
L_878F:
	call hay_andador_debajo		;878f   ; hay_andador_debajo: Hay un andador
L_8792:
	jp nc,andador_suelo		;8792   ; rodador_suelo: A andar
L_8795:
	ld a,(iy+00ah)		;8795
L_8798:
	cp 0d4h		;8798
L_879A:
	jp nc,andador_suelo		;879a   ; rodador_suelo: A andar
L_879D:
	jp L_86D1		;879d
andador_suelo:		; Al suelo: a andar [b03:A374]
	ld (iy+005h),002h		;87a0
L_87A4:
	jp L_86D1		;87a4
tiros_contra_enemigo:		; Algun tiro de 0xDC40 toca al enemigo (0x9CA5)? se vuelve tipo 0x17 (rebota) y sonido 6 [b03:A37B]
	push ix		;87a7
L_87A9:
	ld de,00010h		;87a9
L_87AC:
	ld b,006h		;87ac
L_87AE:
	ld ix,0dc40h		;87ae   ; 0xDC40 objetos del tablero
L_87B2:
	push de			;87b2
L_87B3:
	push bc			;87b3
L_87B4:
	call tiro_toca		;87b4   ; tiro_toca: El tiro IX
L_87B7:
	pop bc			;87b7
L_87B8:
	pop de			;87b8
L_87B9:
	jr c,L_87C2		;87b9
L_87BB:
	add ix,de		;87bb
L_87BD:
	djnz L_87B2		;87bd
L_87BF:
	pop ix		;87bf
L_87C1:
	ret			;87c1
L_87C2:
	ld (ix+006h),000h		;87c2
L_87C6:
	ld (ix+004h),017h		;87c6
L_87CA:
	ld a,006h		;87ca
L_87CC:
	call 057b4h		;87cc   ; pide_sonido: Efecto A (juego)
L_87CF:
	pop ix		;87cf
L_87D1:
	ret			;87d1
golpe_al_enemigo:		; Algun tiro le da (0x8826)? Cy: el enemigo queda tipo 0x11 (aturdido; el tipo de antes en +0x1E), 50 puntos; Z: el tiro se pierde [b03:A3A6]
	push ix		;87d2
L_87D4:
	ld de,00010h		;87d4
L_87D7:
	ld b,006h		;87d7
L_87D9:
	ld ix,0dc40h		;87d9   ; 0xDC40 objetos del tablero
L_87DD:
	push de			;87dd   ; cada tiro
L_87DE:
	push bc			;87de
L_87DF:
	call tiro_da		;87df   ; tiro_da: Le da el tiro IX
L_87E2:
	pop bc			;87e2
L_87E3:
	pop de			;87e3
L_87E4:
	jr c,pasa_a_aturdido		;87e4   ; Cy: le da (aturde)
L_87E6:
	jr z,tiro_perdido		;87e6   ; Z: rebota y se pierde
L_87E8:
	add ix,de		;87e8   ; el siguiente
L_87EA:
	djnz L_87DD		;87ea
L_87EC:
	pop ix		;87ec
L_87EE:
	ret			;87ee
pasa_a_aturdido:		; El enemigo pasa a 0x11 y el tiro desaparece [b03:A3C3]
	ld a,(iy+004h)		;87ef
	cp 016h		;87f2
	jr z,L_87F9		;87f4
	ld (iy+01eh),a		;87f6
L_87F9:
	ld (iy+004h),011h		;87f9
	ld (iy+005h),000h		;87fd
	ld (ix+004h),000h		;8801
	ld (ix+000h),0ech		;8805
	ld a,006h		;8809
	call 057b4h		;880b   ; pide_sonido: Efecto A (juego)
	ld a,050h		;880e
	call 05b18h		;8810   ; suma_unidades: Suma A (juego)
	pop ix		;8813
	ret			;8815
tiro_perdido:		; El tiro desaparece sin mas [b03:A3EA]
	ld (ix+004h),000h		;8816
L_881A:
	ld (ix+000h),0ech		;881a
L_881E:
	ld a,006h		;881e
L_8820:
	call 057b4h		;8820   ; pide_sonido: Efecto A (juego)
L_8823:
	pop ix		;8823
L_8825:
	ret			;8825
tiro_da:		; Le da el tiro IX (clavado no: volando, paso 1) al enemigo IY? Cy = le da por delante (aturde); Z = le da de frente y rebota; NZ = no [b03:A3FA]
	ld a,(ix+004h)		;8826
L_8829:
	and a			;8829
L_882A:
	jr z,no_le_da		;882a
L_882C:
	ld a,(ix+005h)		;882c
L_882F:
	cp 001h		;882f
L_8831:
	jr nz,no_le_da		;8831
L_8833:
	ld a,(iy+007h)		;8833   ; el enemigo va a la izquierda (0xFF) o a la derecha (0, 1): el golpe en X
L_8836:
	cp 0ffh		;8836
L_8838:
	jr z,L_883E		;8838
L_883A:
	cp 002h		;883a
L_883C:
	jr nc,enemigo_vertical		;883c
L_883E:
	ld a,(ix+00ah)		;883e   ; a menos de 8 puntos en Y
L_8841:
	ld b,(iy+00ah)		;8841
L_8844:
	sub b			;8844
L_8845:
	cp 0f8h		;8845
L_8847:
	jr nc,L_884D		;8847
L_8849:
	cp 008h		;8849
L_884B:
	jr nc,no_le_da		;884b
L_884D:
	ld a,(iy+007h)		;884d   ; enemigo a la derecha: el tiro tiene que venir de la izquierda (+7 = 0)
L_8850:
	and a			;8850
L_8851:
	jr nz,enemigo_izq		;8851
L_8853:
	ld a,(ix+00bh)		;8853
L_8856:
	ld b,(iy+00bh)		;8856
L_8859:
	sub b			;8859
L_885A:
	cp 0f8h		;885a
L_885C:
	jr nc,L_8888		;885c
L_885E:
	cp 008h		;885e
L_8860:
	jr nc,no_le_da		;8860
	ld a,(ix+007h)		;8862
	and a			;8865
	jr nz,L_8888		;8866
	jr L_886A		;8868
L_886A:
	scf			;886a
	ret			;886b
enemigo_izq:		; Yendo a la izquierda: el tiro tiene que ir a la derecha (+7 = 1) [b03:A440]
	ld a,(ix+00bh)		;886c
L_886F:
	ld b,(iy+00bh)		;886f
L_8872:
	sub b			;8872
L_8873:
	cp 008h		;8873
L_8875:
	jr c,L_8888		;8875
L_8877:
	cp 0f8h		;8877
L_8879:
	jr c,no_le_da		;8879
	ld a,(ix+007h)		;887b
	cp 001h		;887e
	jr nz,L_8888		;8880
	jr L_886A		;8882
no_le_da:		; A = 0xFF, NZ [b03:A458]
	ld a,0ffh		;8884
L_8886:
	and a			;8886
L_8887:
	ret			;8887
L_8888:
	xor a			;8888
L_8889:
	ret			;8889
enemigo_vertical:		; Los que van arriba o abajo: el tiro tiene que ir hacia ellos (2 arriba, 3 abajo) [b03:A45E]
	ld a,(ix+00bh)		;888a
L_888D:
	ld b,(iy+00bh)		;888d
L_8890:
	sub b			;8890
L_8891:
	cp 0f8h		;8891
L_8893:
	jr nc,L_8899		;8893
L_8895:
	cp 008h		;8895
L_8897:
	jr nc,no_le_da		;8897
L_8899:
	ld a,(iy+007h)		;8899
L_889C:
	cp 002h		;889c
L_889E:
	jr nz,enemigo_abajo		;889e
L_88A0:
	ld a,(ix+00ah)		;88a0
L_88A3:
	ld b,(iy+00ah)		;88a3
L_88A6:
	sub b			;88a6
L_88A7:
	cp 0f8h		;88a7
L_88A9:
	jr nc,L_8888		;88a9
L_88AB:
	cp 008h		;88ab
L_88AD:
	jr nc,no_le_da		;88ad
	ld a,(ix+007h)		;88af
	cp 002h		;88b2
	jr nz,L_8888		;88b4
	jr L_886A		;88b6
enemigo_abajo:		; Yendo abajo [b03:A48C]
	ld a,(ix+00ah)		;88b8
L_88BB:
	ld b,(iy+00ah)		;88bb
L_88BE:
	sub b			;88be
L_88BF:
	cp 008h		;88bf
L_88C1:
	jr c,L_8888		;88c1
L_88C3:
	cp 0f8h		;88c3
L_88C5:
	jr c,no_le_da		;88c5
	ld a,(ix+007h)		;88c7
	cp 003h		;88ca
	jr nz,L_8888		;88cc
	jr L_886A		;88ce
hay_andador_debajo:		; Hay un andador (0x10, 0x12, 0x13) andando justo debajo (8-15 puntos) de IY? Cy = 0 si lo hay (se puede pisar) [b03:A4A4]
	push ix		;88d0
L_88D2:
	ld ix,0cc00h		;88d2   ; 0xCC00 objetos (16 x 32 bytes)
L_88D6:
	ld b,010h		;88d6
L_88D8:
	ld a,(ix+004h)		;88d8
L_88DB:
	cp 010h		;88db
L_88DD:
	jr z,L_88E7		;88dd
L_88DF:
	cp 012h		;88df
L_88E1:
	jr z,L_88E7		;88e1
L_88E3:
	cp 013h		;88e3
L_88E5:
	jr nz,siguiente_andador		;88e5
L_88E7:
	ld a,(ix+005h)		;88e7
L_88EA:
	cp 002h		;88ea
L_88EC:
	jr nz,siguiente_andador		;88ec
L_88EE:
	ld c,(iy+00ah)		;88ee
L_88F1:
	ld a,(ix+00ah)		;88f1
L_88F4:
	sub c			;88f4
L_88F5:
	cp 008h		;88f5
L_88F7:
	jr c,siguiente_andador		;88f7
L_88F9:
	cp 010h		;88f9
L_88FB:
	jr nc,siguiente_andador		;88fb
L_88FD:
	ld a,(iy+00bh)		;88fd
L_8900:
	ld c,(ix+00bh)		;8900
L_8903:
	sub c			;8903
L_8904:
	cp 008h		;8904
L_8906:
	jr c,bala_hecha		;8906
L_8908:
	cp 0f8h		;8908
L_890A:
	jr c,siguiente_andador		;890a
bala_hecha:		; Cy = 0 [b03:B6FB]
	pop ix		;890c
L_890E:
	and a			;890e
L_890F:
	ret			;890f
siguiente_andador:		; El siguiente de los 16 [b03:A4E4]
	ld de,00020h		;8910
L_8913:
	add ix,de		;8913
L_8915:
	djnz L_88D8		;8915
nido_lleno:		; Cy = 1: no cabe [b03:BEA3]
	pop ix		;8917
L_8919:
	scf			;8919
L_891A:
	ret			;891a

; ----------------------------------------------------------------------
; ===== Los que vuelan =====
; ----------------------------------------------------------------------
volador_arriba:		; Enemigo que sube y baja en vertical (tipos 0x0E, 0x0F): estado 0 nace (espera al azar 0x30-0x4F), 1 espera, 2 vuela [b03:A4EF]
	ld a,(iy+005h)		;891b
L_891E:
	and a			;891e
L_891F:
	jr nz,L_8940		;891f
L_8921:
	call entra_en_vista		;8921   ; entra_en_vista: El enemigo esta en las 25 filas que se ven
L_8924:
	ret c			;8924
L_8925:
	ld a,r		;8925
L_8927:
	and 01fh		;8927
L_8929:
	add a,030h		;8929
L_892B:
	ld (iy+008h),a		;892b
L_892E:
	ld (iy+007h),000h		;892e
L_8932:
	ld (iy+006h),000h		;8932
L_8936:
	ld (iy+009h),0fbh		;8936
L_893A:
	call dibujo_de_tipo		;893a   ; dibujo_de_tipo: El dibujo base del tipo
L_893D:
	jp sprite_en_sitio		;893d   ; sprite_en_sitio: El sprite
L_8940:
	cp 001h		;8940
L_8942:
	jr nz,volador_vuela		;8942
	call sigue_en_vista		;8944   ; sigue_en_vista: Sigue en la vista
	ret nc			;8947
	ld (iy+005h),000h		;8948
	ret			;894c
volador_vuela:		; Sube (+7 = 0) con la curva de 0x8E76 hasta la Y 0x18 o una pared; luego baja [b03:A521]
	inc (iy+006h)		;894d
L_8950:
	ld a,(iy+007h)		;8950
L_8953:
	and a			;8953
L_8954:
	jr nz,volador_baja		;8954
L_8956:
	ld a,(iy+00ah)		;8956
L_8959:
	cp 018h		;8959
L_895B:
	jp c,volador_vuelve		;895b   ; volador_vuelve: Da la vuelta
L_895E:
	call curva_paso		;895e   ; curva_paso: HL = el punto de la curva +9
L_8961:
	ld b,(hl)			;8961
L_8962:
	ld a,(iy+00ah)		;8962
L_8965:
	sub b			;8965
L_8966:
	ld (iy+00ah),a		;8966
L_8969:
	ld a,(iy+00dh)		;8969
L_896C:
	sub b			;896c
L_896D:
	jr c,volador_fila		;896d
L_896F:
	ld (iy+00dh),a		;896f
L_8972:
	jr volador_choca		;8972
volador_fila:		; Cambio de fila en el mapa [b03:A548]
	and 007h		;8974
L_8976:
	ld (iy+00dh),a		;8976
L_8979:
	inc (iy+00ch)		;8979
volador_choca:		; Choca arriba (casilla 1, 8)? [b03:A550]
	ld bc,00108h		;897c
L_897F:
	call casilla_enemigo		;897f   ; casilla_enemigo: La casilla del mapa en
L_8982:
	jr nc,volador_vuelve		;8982
L_8984:
	jr volador_mueve		;8984
volador_baja:		; Baja con la misma curva hasta la Y 0xD8 o una pared [b03:A55A]
	ld a,(iy+00ah)		;8986
L_8989:
	cp 0d8h		;8989
L_898B:
	jp nc,volador_vuelve		;898b   ; volador_vuelve: Da la vuelta
L_898E:
	call curva_paso		;898e   ; curva_paso: HL = el punto de la curva +9
L_8991:
	ld a,(hl)			;8991
L_8992:
	add a,(iy+00ah)		;8992
L_8995:
	ld (iy+00ah),a		;8995
L_8998:
	ld a,(hl)			;8998
L_8999:
	add a,(iy+00dh)		;8999
L_899C:
	ld (iy+00dh),a		;899c
L_899F:
	sub 008h		;899f
L_89A1:
	jr c,L_89A9		;89a1
L_89A3:
	ld (iy+00dh),a		;89a3
L_89A6:
	dec (iy+00ch)		;89a6
L_89A9:
	ld bc,00f08h		;89a9
L_89AC:
	call casilla_enemigo		;89ac   ; casilla_enemigo: La casilla del mapa en
L_89AF:
	jr nc,volador_vuelve		;89af
volador_mueve:		; Lo mueve y mira si toca al jugador (0x8F16); si no, sigue (0x8DAA) [b03:A585]
	call sigue_en_vista		;89b1   ; sigue_en_vista: Sigue en la vista
L_89B4:
	jp nc,rodador_dibujo		;89b4   ; rodador_dibujo: Dibujo
	ld (iy+005h),000h		;89b7
	ret			;89bb
volador_vuelve:		; Da la vuelta (arriba <-> abajo; +9 = la curva de cada sentido) [b03:A590]
	ld a,(iy+007h)		;89bc
L_89BF:
	and a			;89bf
L_89C0:
	jr nz,volador_sube_otra		;89c0
L_89C2:
	ld (iy+007h),0ffh		;89c2
L_89C6:
	ld (iy+009h),0ffh		;89c6
L_89CA:
	jr volador_mueve		;89ca
volador_sube_otra:		; A subir otra vez [b03:A5A0]
	ld (iy+007h),000h		;89cc
L_89D0:
	ld (iy+009h),0fbh		;89d0
L_89D4:
	jr volador_mueve		;89d4
volador_lado:		; Enemigo que vuela de lado (tipo 0x14): nace con espera al azar, +9 = 0xFA [b03:A5AA]
	ld a,(iy+005h)		;89d6
L_89D9:
	and a			;89d9
L_89DA:
	jr nz,L_89F9		;89da
L_89DC:
	call entra_en_vista		;89dc   ; entra_en_vista: El enemigo esta en las 25 filas que se ven
L_89DF:
	ret c			;89df
L_89E0:
	ld a,r		;89e0
L_89E2:
	and 01fh		;89e2
L_89E4:
	ld (iy+008h),a		;89e4
L_89E7:
	ld (iy+007h),000h		;89e7
L_89EB:
	ld (iy+006h),000h		;89eb
L_89EF:
	ld (iy+009h),0fah		;89ef
L_89F3:
	call dibujo_de_tipo		;89f3   ; dibujo_de_tipo: El dibujo base del tipo
L_89F6:
	jp sprite_en_sitio		;89f6   ; sprite_en_sitio: El sprite
L_89F9:
	cp 001h		;89f9
L_89FB:
	jr nz,volador_lado_vuela		;89fb
	call sigue_en_vista		;89fd   ; sigue_en_vista: Sigue en la vista
	ret nc			;8a00
	ld (iy+005h),000h		;8a01
	ret			;8a05
volador_lado_vuela:		; Vuela en ocho direcciones (+7 = 0-7) con la curva de 0x8E76; contra una pared cambia [b03:A5DA]
	inc (iy+006h)		;8a06
L_8A09:
	call curva_paso		;8a09   ; curva_paso: HL = el punto de la curva +9
L_8A0C:
	ld a,(iy+007h)		;8a0c   ; 0 arriba; 1-3 hacia la derecha; 4 abajo; 5-7 hacia la izquierda
L_8A0F:
	and a			;8a0f
L_8A10:
	jr z,vuela_arriba		;8a10
L_8A12:
	cp 004h		;8a12
L_8A14:
	jr c,vuela_derecha		;8a14
L_8A16:
	jp z,vuela_abajo		;8a16   ; vuela_abajo: Abajo
L_8A19:
	jr vuela_izquierda		;8a19
vuela_derecha:		; A la derecha si la casilla de delante (y la de debajo, a media casilla) no es pared [b03:A5EF]
	push hl			;8a1b
L_8A1C:
	ld bc,0020fh		;8a1c
L_8A1F:
	call casilla_enemigo		;8a1f   ; casilla_enemigo: La casilla del mapa en
L_8A22:
	jr nc,L_8A37		;8a22
L_8A24:
	ld de,00020h		;8a24
L_8A27:
	ld a,(iy+00dh)		;8a27
L_8A2A:
	add a,002h		;8a2a
L_8A2C:
	and 007h		;8a2c
L_8A2E:
	cp 004h		;8a2e
L_8A30:
	jr c,L_8A33		;8a30
L_8A32:
	add hl,de			;8a32
L_8A33:
	add hl,de			;8a33
L_8A34:
	ld a,(hl)			;8a34
L_8A35:
	cp 050h		;8a35
L_8A37:
	pop hl			;8a37
L_8A38:
	jp nc,vuela_gira		;8a38   ; vuela_gira: ...o al chocar
L_8A3B:
	ld b,(hl)			;8a3b
L_8A3C:
	ld a,(iy+00bh)		;8a3c
L_8A3F:
	add a,b			;8a3f
L_8A40:
	ld (iy+00bh),a		;8a40
L_8A43:
	ld a,(iy+007h)		;8a43
L_8A46:
	cp 001h		;8a46
L_8A48:
	jr z,vuela_arriba		;8a48
L_8A4A:
	cp 003h		;8a4a
L_8A4C:
	jr z,vuela_abajo		;8a4c
L_8A4E:
	jp vuela_cuenta		;8a4e   ; vuela_cuenta: Al acabarse los cuadros de esta direccion
vuela_izquierda:		; A la izquierda [b03:A625]
	push hl			;8a51
L_8A52:
	ld bc,00201h		;8a52
L_8A55:
	call casilla_enemigo		;8a55   ; casilla_enemigo: La casilla del mapa en
L_8A58:
	jr nc,L_8A6D		;8a58
L_8A5A:
	ld de,00020h		;8a5a
L_8A5D:
	ld a,(iy+00dh)		;8a5d
L_8A60:
	add a,002h		;8a60
L_8A62:
	and 007h		;8a62
L_8A64:
	cp 004h		;8a64
L_8A66:
	jr c,L_8A69		;8a66
L_8A68:
	add hl,de			;8a68
L_8A69:
	add hl,de			;8a69
L_8A6A:
	ld a,(hl)			;8a6a
L_8A6B:
	cp 050h		;8a6b
L_8A6D:
	pop hl			;8a6d
L_8A6E:
	jp nc,vuela_gira		;8a6e   ; vuela_gira: ...o al chocar
L_8A71:
	ld b,(hl)			;8a71
L_8A72:
	ld a,(iy+00bh)		;8a72
L_8A75:
	sub b			;8a75
L_8A76:
	ld (iy+00bh),a		;8a76
L_8A79:
	ld a,(iy+007h)		;8a79
L_8A7C:
	cp 005h		;8a7c
L_8A7E:
	jr z,vuela_abajo		;8a7e
L_8A80:
	cp 007h		;8a80
L_8A82:
	jr z,vuela_arriba		;8a82
L_8A84:
	jr vuela_cuenta		;8a84
vuela_arriba:		; Arriba [b03:A65A]
	push hl			;8a86
L_8A87:
	ld bc,00102h		;8a87
L_8A8A:
	call casilla_enemigo		;8a8a   ; casilla_enemigo: La casilla del mapa en
L_8A8D:
	jr nc,L_8A9F		;8a8d
L_8A8F:
	ld a,(iy+00bh)		;8a8f
L_8A92:
	add a,002h		;8a92
L_8A94:
	and 007h		;8a94
L_8A96:
	cp 004h		;8a96
L_8A98:
	jr c,L_8A9B		;8a98
L_8A9A:
	inc hl			;8a9a
L_8A9B:
	inc hl			;8a9b
L_8A9C:
	ld a,(hl)			;8a9c
L_8A9D:
	cp 050h		;8a9d
L_8A9F:
	pop hl			;8a9f
L_8AA0:
	jr nc,vuela_gira		;8aa0
L_8AA2:
	ld b,(hl)			;8aa2
L_8AA3:
	ld a,(iy+00ah)		;8aa3
L_8AA6:
	sub b			;8aa6
L_8AA7:
	ld (iy+00ah),a		;8aa7
L_8AAA:
	ld a,(iy+00dh)		;8aaa
L_8AAD:
	sub b			;8aad
L_8AAE:
	ld (iy+00dh),a		;8aae
L_8AB1:
	jr nc,L_8ABB		;8ab1
L_8AB3:
	and 007h		;8ab3
L_8AB5:
	ld (iy+00dh),a		;8ab5
L_8AB8:
	inc (iy+00ch)		;8ab8
L_8ABB:
	jr vuela_cuenta		;8abb
vuela_abajo:		; Abajo [b03:A691]
	push hl			;8abd
L_8ABE:
	ld bc,00f02h		;8abe
L_8AC1:
	call casilla_enemigo		;8ac1   ; casilla_enemigo: La casilla del mapa en
L_8AC4:
	jr nc,L_8AD6		;8ac4
L_8AC6:
	ld a,(iy+00bh)		;8ac6
L_8AC9:
	add a,002h		;8ac9
L_8ACB:
	and 007h		;8acb
L_8ACD:
	cp 004h		;8acd
L_8ACF:
	jr c,L_8AD2		;8acf
L_8AD1:
	inc hl			;8ad1
L_8AD2:
	inc hl			;8ad2
L_8AD3:
	ld a,(hl)			;8ad3
L_8AD4:
	cp 050h		;8ad4
L_8AD6:
	pop hl			;8ad6
L_8AD7:
	jr nc,vuela_gira		;8ad7
L_8AD9:
	ld b,(hl)			;8ad9
L_8ADA:
	ld a,(iy+00ah)		;8ada
L_8ADD:
	add a,b			;8add
L_8ADE:
	ld (iy+00ah),a		;8ade
L_8AE1:
	ld a,(iy+00dh)		;8ae1
L_8AE4:
	add a,b			;8ae4
L_8AE5:
	ld (iy+00dh),a		;8ae5
L_8AE8:
	cp 008h		;8ae8
L_8AEA:
	jr c,vuela_cuenta		;8aea
L_8AEC:
	and 007h		;8aec
L_8AEE:
	ld (iy+00dh),a		;8aee
L_8AF1:
	dec (iy+00ch)		;8af1
vuela_cuenta:		; Al acabarse los cuadros de esta direccion (+8)... [b03:A6C8]
	dec (iy+008h)		;8af4
L_8AF7:
	jr nz,L_8B18		;8af7
vuela_gira:		; ...o al chocar: nuevos cuadros al azar y gira un octavo a un lado u otro [b03:A6CD]
	ld a,r		;8af9
L_8AFB:
	and 01fh		;8afb
L_8AFD:
	ld (iy+008h),a		;8afd
L_8B00:
	and 004h		;8b00
L_8B02:
	jr nz,gira_al_reves		;8b02
L_8B04:
	ld a,(iy+007h)		;8b04
L_8B07:
	inc a			;8b07
L_8B08:
	and 007h		;8b08
L_8B0A:
	ld (iy+007h),a		;8b0a
L_8B0D:
	jr L_8B18		;8b0d
gira_al_reves:		; Un octavo al otro lado [b03:A6E3]
	ld a,(iy+007h)		;8b0f
L_8B12:
	dec a			;8b12
L_8B13:
	and 007h		;8b13
L_8B15:
	ld (iy+007h),a		;8b15
L_8B18:
	call sigue_en_vista		;8b18   ; sigue_en_vista: Sigue en la vista
L_8B1B:
	jp nc,vuela_dibujo		;8b1b   ; vuela_dibujo: Dibujo base + el paso de 0x8B43
	ld (iy+005h),000h		;8b1e
	ret			;8b22
vuela_dibujo:		; Dibujo base + el paso de 0x8B43 (0xBD93) [b03:A6F7]
	ld a,(0bd93h)		;8b23
L_8B26:
	and 070h		;8b26
L_8B28:
	rrca			;8b28
L_8B29:
	rrca			;8b29
L_8B2A:
	rrca			;8b2a
L_8B2B:
	rrca			;8b2b
L_8B2C:
	ld hl,08b43h		;8b2c
L_8B2F:
	add a,l			;8b2f
L_8B30:
	jr nc,L_8B33		;8b30
	inc h			;8b32
L_8B33:
	ld l,a			;8b33
L_8B34:
	ld a,(hl)			;8b34
L_8B35:
	add a,(iy+00eh)		;8b35
L_8B38:
	ld (iy+002h),a		;8b38
L_8B3B:
	add a,004h		;8b3b
L_8B3D:
	ld (iy+012h),a		;8b3d
L_8B40:
	jp sprite_en_sitio		;8b40   ; sprite_en_sitio: El sprite

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8b43..0x8b4b  (8 bytes)
DATA_8B43:
	defb 000h,008h,010h,018h,018h,010h,008h,000h	; 8b43  ........

; ======================================================================
; CODIGO 0x8b4b..0x8b91  (70 bytes)
; ======================================================================


dibujo_de_tipo:		; El dibujo base del tipo (0x8B91); los tipos 0x12, 0x0B y 0x09 con color (+3) tienen otro (0xC0, 0xE0, 0x80) [b03:A71F]
	ld a,(iy+004h)		;8b4b
L_8B4E:
	ld b,a			;8b4e
L_8B4F:
	ld hl,08b91h		;8b4f
L_8B52:
	add a,l			;8b52
L_8B53:
	jr nc,L_8B56		;8b53
	inc h			;8b55
L_8B56:
	ld l,a			;8b56
L_8B57:
	ld a,(hl)			;8b57
L_8B58:
	ld (iy+00eh),a		;8b58
L_8B5B:
	ld a,b			;8b5b
L_8B5C:
	cp 012h		;8b5c
L_8B5E:
	jr z,dibujo_12		;8b5e
L_8B60:
	cp 00bh		;8b60
L_8B62:
	jr z,dibujo_0b		;8b62
L_8B64:
	cp 009h		;8b64
L_8B66:
	jr z,dibujo_09		;8b66
L_8B68:
	ret			;8b68
dibujo_12:		; Tipo 0x12 de color: 0xC0 [b03:A73D]
	ld a,(iy+003h)		;8b69
L_8B6C:
	and a			;8b6c
L_8B6D:
	jr z,L_8B68		;8b6d
L_8B6F:
	ld (iy+00eh),0c0h		;8b6f
L_8B73:
	jr L_8B68		;8b73
dibujo_0b:		; Tipo 0x0B de color distinto de 1: 0xE0 [b03:A749]
	ld a,(iy+003h)		;8b75
L_8B78:
	and a			;8b78
L_8B79:
	jr z,L_8B68		;8b79
L_8B7B:
	cp 001h		;8b7b
L_8B7D:
	jr z,L_8B68		;8b7d
L_8B7F:
	ld (iy+00eh),0e0h		;8b7f
L_8B83:
	jr L_8B68		;8b83
dibujo_09:		; Tipo 0x09 de color: 0x80 [b03:A759]
	ld a,(iy+003h)		;8b85
L_8B88:
	and a			;8b88
L_8B89:
	jr z,L_8B68		;8b89
L_8B8B:
	ld (iy+00eh),080h		;8b8b
L_8B8F:
	jr L_8B68		;8b8f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8b91..0x8ba8  (23 bytes)
DATA_8B91:
	defb 000h,080h,080h,0a0h,0c0h,080h,0e0h,0c0h,080h,0e0h,0a0h,0a0h,080h,0e0h,0e0h,0e0h	; 8b91  ................
	defb 0c0h,080h,0e0h,0a0h,080h,080h,078h	; 8ba1

; ======================================================================
; CODIGO 0x8ba8..0x8e96  (750 bytes)
; ======================================================================


rodador:		; Enemigos que van y vienen por un tramo (tipos 0x00-0x0D salvo los voladores): nacen con direccion y esperas al azar [b03:A77C]
	ld a,(iy+005h)		;8ba8
L_8BAB:
	and a			;8bab
L_8BAC:
	jp nz,L_8BF9		;8bac
L_8BAF:
	call entra_en_vista		;8baf   ; entra_en_vista: El enemigo esta en las 25 filas que se ven
L_8BB2:
	ret c			;8bb2
L_8BB3:
	ld a,(iy+004h)		;8bb3
L_8BB6:
	cp 006h		;8bb6
L_8BB8:
	jr z,L_8BD3		;8bb8
L_8BBA:
	ld a,r		;8bba
L_8BBC:
	and 01fh		;8bbc
L_8BBE:
	add a,030h		;8bbe
L_8BC0:
	ld (iy+008h),a		;8bc0
L_8BC3:
	and 001h		;8bc3
L_8BC5:
	neg		;8bc5
L_8BC7:
	ld (iy+007h),a		;8bc7
L_8BCA:
	ld a,r		;8bca
L_8BCC:
	and 01fh		;8bcc
L_8BCE:
	add a,010h		;8bce
L_8BD0:
	ld (iy+01dh),a		;8bd0
L_8BD3:
	ld (iy+006h),000h		;8bd3   ; la curva: +9 = 0xFB (0xFD los tipos 3 y 0x0B, 0 el 6)
L_8BD7:
	ld a,(iy+004h)		;8bd7
L_8BDA:
	cp 006h		;8bda
L_8BDC:
	jr z,L_8BEE		;8bdc
L_8BDE:
	cp 003h		;8bde
L_8BE0:
	jr z,rodador_lento		;8be0
L_8BE2:
	cp 00bh		;8be2
L_8BE4:
	jr z,rodador_lento		;8be4
L_8BE6:
	ld a,0fbh		;8be6
L_8BE8:
	jr rodador_nace		;8be8
rodador_lento:		; Curva 0xFD [b03:A7BE]
	ld a,0fdh		;8bea
L_8BEC:
	jr rodador_nace		;8bec
L_8BEE:
	ld a,000h		;8bee
rodador_nace:		; Curva, dibujo y sprite [b03:A7C4]
	ld (iy+009h),a		;8bf0
L_8BF3:
	call dibujo_de_tipo		;8bf3   ; dibujo_de_tipo: El dibujo base del tipo
L_8BF6:
	jp sprite_en_sitio		;8bf6   ; sprite_en_sitio: El sprite
L_8BF9:
	cp 001h		;8bf9
L_8BFB:
	jr nz,rodador_anda		;8bfb
	call sigue_en_vista		;8bfd   ; sigue_en_vista: Sigue en la vista
	ret nc			;8c00
	ld (iy+005h),000h		;8c01
	ret			;8c05
rodador_anda:		; Estado 2: a la izquierda (+7 = 0) o a la derecha (0xFF); estado 3: cae (0x8D49) [b03:A7DA]
	cp 002h		;8c06
L_8C08:
	jp nz,rodador_cae		;8c08   ; rodador_cae: Estado 3
L_8C0B:
	inc (iy+006h)		;8c0b
L_8C0E:
	ld a,(iy+007h)		;8c0e
L_8C11:
	and a			;8c11
L_8C12:
	jp nz,rodador_der		;8c12   ; rodador_der: A la derecha, igual
L_8C15:
	ld a,(iy+00bh)		;8c15   ; al borde de la pantalla o contra una pared, da la vuelta
L_8C18:
	cp 010h		;8c18
L_8C1A:
	jp c,rodador_vuelta		;8c1a   ; rodador_vuelta: Da la vuelta
L_8C1D:
	ld bc,00201h		;8c1d
L_8C20:
	call casilla_enemigo		;8c20   ; casilla_enemigo: La casilla del mapa en
L_8C23:
	cp 050h		;8c23
L_8C25:
	jp nc,rodador_vuelta		;8c25   ; rodador_vuelta: Da la vuelta
L_8C28:
	ld a,(iy+004h)		;8c28   ; los 3 y 0x0B no miran el suelo; los demas, si no hay suelo debajo, caen (estado 3)
L_8C2B:
	cp 003h		;8c2b
L_8C2D:
	jr z,rodador_izq		;8c2d
L_8C2F:
	cp 00bh		;8c2f
L_8C31:
	jr z,rodador_izq		;8c31
L_8C33:
	ld de,00040h		;8c33
L_8C36:
	add hl,de			;8c36
L_8C37:
	push hl			;8c37
L_8C38:
	ld a,(iy+004h)		;8c38
L_8C3B:
	cp 006h		;8c3b
L_8C3D:
	jr nz,L_8C44		;8c3d
L_8C3F:
	ld bc,0100eh		;8c3f
L_8C42:
	jr L_8C47		;8c42
L_8C44:
	ld bc,01007h		;8c44
L_8C47:
	call casilla_enemigo		;8c47   ; casilla_enemigo: La casilla del mapa en
L_8C4A:
	pop de			;8c4a
L_8C4B:
	cp 050h		;8c4b
L_8C4D:
	jr nc,L_8C5B		;8c4d
L_8C4F:
	ld a,(de)			;8c4f
L_8C50:
	cp 050h		;8c50
L_8C52:
	jr nc,L_8C5B		;8c52
L_8C54:
	ld (iy+005h),003h		;8c54
L_8C58:
	jp L_8DA4		;8c58
L_8C5B:
	ld a,(iy+004h)		;8c5b   ; los 1, 7, 9, 0x0A, 0x0C y 0x0D no se tiran: al borde del suelo dan la vuelta
L_8C5E:
	cp 001h		;8c5e   ; estos no se tiran por el borde
L_8C60:
	jr z,L_8C78		;8c60
L_8C62:
	cp 00dh		;8c62
L_8C64:
	jr z,L_8C78		;8c64
L_8C66:
	cp 00ch		;8c66
L_8C68:
	jr z,L_8C78		;8c68
L_8C6A:
	cp 00ah		;8c6a
L_8C6C:
	jr z,L_8C78		;8c6c
L_8C6E:
	cp 009h		;8c6e
L_8C70:
	jr z,L_8C78		;8c70
L_8C72:
	cp 007h		;8c72
L_8C74:
	jr z,L_8C78		;8c74
L_8C76:
	jr rodador_izq		;8c76
L_8C78:
	ld a,(de)			;8c78
L_8C79:
	cp 050h		;8c79
L_8C7B:
	jp c,rodador_vuelta		;8c7b   ; rodador_vuelta: Da la vuelta
rodador_izq:		; X - la curva (0x8E76) [b03:A852]
	call curva_paso		;8c7e   ; curva_paso: HL = el punto de la curva +9
L_8C81:
	ld b,(hl)			;8c81
L_8C82:
	ld a,(iy+00bh)		;8c82
L_8C85:
	sub b			;8c85
L_8C86:
	ld (iy+00bh),a		;8c86
L_8C89:
	jp rodador_cuenta		;8c89   ; rodador_cuenta: Salvo el 6, al acabarse los cuadros
rodador_der:		; A la derecha, igual [b03:A860]
	ld a,(iy+00bh)		;8c8c
L_8C8F:
	cp 0e0h		;8c8f
L_8C91:
	jp nc,rodador_vuelta		;8c91   ; rodador_vuelta: Da la vuelta
L_8C94:
	ld bc,0020eh		;8c94
L_8C97:
	call casilla_enemigo		;8c97   ; casilla_enemigo: La casilla del mapa en
L_8C9A:
	cp 050h		;8c9a
L_8C9C:
	jp nc,rodador_vuelta		;8c9c   ; rodador_vuelta: Da la vuelta
L_8C9F:
	ld a,(iy+004h)		;8c9f
L_8CA2:
	cp 003h		;8ca2
L_8CA4:
	jr z,rodador_der_mueve		;8ca4
L_8CA6:
	cp 00bh		;8ca6
L_8CA8:
	jr z,rodador_der_mueve		;8ca8
L_8CAA:
	ld de,00040h		;8caa
L_8CAD:
	add hl,de			;8cad
L_8CAE:
	push hl			;8cae
L_8CAF:
	ld a,(iy+004h)		;8caf
L_8CB2:
	cp 006h		;8cb2
L_8CB4:
	jr nz,L_8CBB		;8cb4
L_8CB6:
	ld bc,01002h		;8cb6
L_8CB9:
	jr L_8CBE		;8cb9
L_8CBB:
	ld bc,01009h		;8cbb
L_8CBE:
	call casilla_enemigo		;8cbe   ; casilla_enemigo: La casilla del mapa en
L_8CC1:
	pop de			;8cc1
L_8CC2:
	cp 050h		;8cc2
L_8CC4:
	jr nc,L_8CD2		;8cc4
	ld a,(de)			;8cc6
	cp 050h		;8cc7
	jr nc,L_8CD2		;8cc9
	ld (iy+005h),003h		;8ccb
	jp L_8DA4		;8ccf
L_8CD2:
	ld a,(iy+004h)		;8cd2
L_8CD5:
	cp 001h		;8cd5   ; estos no se tiran por el borde
L_8CD7:
	jr z,L_8CEF		;8cd7
L_8CD9:
	cp 00dh		;8cd9
L_8CDB:
	jr z,L_8CEF		;8cdb
L_8CDD:
	cp 00ch		;8cdd
L_8CDF:
	jr z,L_8CEF		;8cdf
L_8CE1:
	cp 00ah		;8ce1
L_8CE3:
	jr z,L_8CEF		;8ce3
L_8CE5:
	cp 009h		;8ce5
L_8CE7:
	jr z,L_8CEF		;8ce7
L_8CE9:
	cp 007h		;8ce9
L_8CEB:
	jr z,L_8CEF		;8ceb
L_8CED:
	jr rodador_der_mueve		;8ced
L_8CEF:
	ld a,(de)			;8cef
L_8CF0:
	cp 050h		;8cf0
L_8CF2:
	jr c,rodador_vuelta		;8cf2
rodador_der_mueve:		; X + la curva [b03:A8C8]
	call curva_paso		;8cf4   ; curva_paso: HL = el punto de la curva +9
L_8CF7:
	ld a,(hl)			;8cf7
L_8CF8:
	add a,(iy+00bh)		;8cf8
L_8CFB:
	ld (iy+00bh),a		;8cfb
rodador_cuenta:		; Salvo el 6, al acabarse los cuadros (+8) elige direccion al azar otra vez [b03:A8D2]
	ld a,(iy+004h)		;8cfe
L_8D01:
	cp 006h		;8d01
L_8D03:
	jp z,L_8DA4		;8d03
L_8D06:
	dec (iy+008h)		;8d06
L_8D09:
	jp nz,L_8DA4		;8d09
L_8D0C:
	ld a,r		;8d0c
L_8D0E:
	and 01fh		;8d0e
L_8D10:
	add a,030h		;8d10
L_8D12:
	ld (iy+008h),a		;8d12
L_8D15:
	and 001h		;8d15
L_8D17:
	neg		;8d17
L_8D19:
	ld (iy+007h),a		;8d19
L_8D1C:
	jp L_8DA4		;8d1c
rodador_vuelta:		; Da la vuelta; el 6, a la tercera (+0x17), queda aturdido (0x11) [b03:A8F3]
	ld a,(iy+007h)		;8d1f
L_8D22:
	cpl			;8d22
L_8D23:
	ld (iy+007h),a		;8d23
L_8D26:
	ld a,(iy+004h)		;8d26
L_8D29:
	cp 006h		;8d29
L_8D2B:
	jp nz,L_8DA4		;8d2b
L_8D2E:
	ld a,(iy+017h)		;8d2e
L_8D31:
	inc a			;8d31
L_8D32:
	ld (iy+017h),a		;8d32
L_8D35:
	cp 003h		;8d35
L_8D37:
	jp c,L_8DA4		;8d37
	ld a,(iy+004h)		;8d3a
	ld (iy+01eh),a		;8d3d
	ld (iy+004h),011h		;8d40
	ld (iy+005h),000h		;8d44
	ret			;8d48
rodador_cae:		; Estado 3: cae; al tocar suelo con la casilla entera, el 6 y los 0x0A y 0x0C siguen andando, los demas se quedan aturdidos (0x11) y el tiro que los tiro se va [b03:A91D]
	inc (iy+00ah)		;8d49
L_8D4C:
	inc (iy+00dh)		;8d4c
L_8D4F:
	ld a,(iy+00dh)		;8d4f
L_8D52:
	cp 008h		;8d52
L_8D54:
	jr c,L_8D5D		;8d54
L_8D56:
	ld (iy+00dh),000h		;8d56
L_8D5A:
	dec (iy+00ch)		;8d5a
L_8D5D:
	ld a,(0bc43h)		;8d5d   ; 0xBC43 lineas de scroll dentro de la casilla
L_8D60:
	ld b,a			;8d60
L_8D61:
	ld a,(iy+00ah)		;8d61
L_8D64:
	sub b			;8d64
L_8D65:
	and 007h		;8d65
L_8D67:
	jr nz,L_8DA4		;8d67
L_8D69:
	ld bc,01008h		;8d69
L_8D6C:
	call casilla_enemigo		;8d6c   ; casilla_enemigo: La casilla del mapa en
L_8D6F:
	cp 050h		;8d6f
L_8D71:
	jr c,L_8DA4		;8d71
L_8D73:
	ld a,(iy+004h)		;8d73
L_8D76:
	cp 006h		;8d76
L_8D78:
	jr z,rodador_6_suelo		;8d78
	cp 00ah		;8d7a
	jr z,L_8DA0		;8d7c
	cp 00ch		;8d7e
	jr z,L_8DA0		;8d80
	ld (iy+004h),011h		;8d82
	ld (iy+005h),000h		;8d86
	ld (iy+01eh),000h		;8d8a
	ld (ix+004h),000h		;8d8e
	ld (ix+000h),0ech		;8d92
	ld a,006h		;8d96
	call 057b4h		;8d98   ; pide_sonido: Efecto A (juego)
	ret			;8d9b
rodador_6_suelo:		; El 6 al suelo: cuenta de vueltas a 0 [b03:A970]
	ld (iy+017h),000h		;8d9c
L_8DA0:
	ld (iy+005h),002h		;8da0
L_8DA4:
	call sigue_en_vista		;8da4   ; sigue_en_vista: Sigue en la vista
L_8DA7:
	jp c,sale_de_pantalla		;8da7   ; sale_de_pantalla: Fuera de la vista
rodador_dibujo:		; Dibujo: base + direccion * 16 + el paso (0xBD93); el 6 aparte (0x921B) [b03:A97E]
	ld a,(iy+004h)		;8daa
L_8DAD:
	cp 006h		;8dad
L_8DAF:
	jp z,L_921B		;8daf
L_8DB2:
	ld a,(iy+007h)		;8db2
L_8DB5:
	neg		;8db5
L_8DB7:
	rlca			;8db7
L_8DB8:
	rlca			;8db8
L_8DB9:
	rlca			;8db9
L_8DBA:
	rlca			;8dba
L_8DBB:
	ld b,(iy+00eh)		;8dbb
L_8DBE:
	add a,b			;8dbe
L_8DBF:
	ld b,a			;8dbf
L_8DC0:
	ld a,(0bd93h)		;8dc0
L_8DC3:
	and 010h		;8dc3
L_8DC5:
	rrca			;8dc5
L_8DC6:
	add a,b			;8dc6
L_8DC7:
	ld (iy+002h),a		;8dc7
L_8DCA:
	add a,004h		;8dca
L_8DCC:
	ld (iy+012h),a		;8dcc
sprite_en_sitio:		; El sprite (y el de abajo) en la Y, X del enemigo [b03:A9A3]
	ld a,(iy+00ah)		;8dcf
L_8DD2:
	ld (iy+000h),a		;8dd2
L_8DD5:
	ld (iy+010h),a		;8dd5
L_8DD8:
	ld a,(iy+00bh)		;8dd8
L_8DDB:
	ld (iy+001h),a		;8ddb
L_8DDE:
	ld (iy+011h),a		;8dde
a_su_hueco:		; Copia Y, X, dibujo, color y tipo (los dos sprites) al hueco de sprites de 0xDCE0 de su numero (+0x0F) [b03:A9B5]
	ld a,(iy+00fh)		;8de1
L_8DE4:
	ld d,a			;8de4   ; el numero del hueco
L_8DE5:
	and 007h		;8de5   ; bits 0-2 x 32
L_8DE7:
	rrca			;8de7
L_8DE8:
	rrca			;8de8
L_8DE9:
	rrca			;8de9
L_8DEA:
	ld e,a			;8dea
L_8DEB:
	ld a,d			;8deb
L_8DEC:
	ld d,000h		;8dec
L_8DEE:
	and 008h		;8dee   ; bit 3: 256 mas
L_8DF0:
	jr z,L_8DF3		;8df0
L_8DF2:
	inc d			;8df2
L_8DF3:
	ld hl,0dce0h		;8df3   ; su sitio en 0xDCE0
L_8DF6:
	add hl,de			;8df6
L_8DF7:
	ex de,hl			;8df7
L_8DF8:
	push iy		;8df8
L_8DFA:
	pop hl			;8dfa
L_8DFB:
	ld bc,00005h		;8dfb   ; los 5 primeros bytes del sprite de arriba
L_8DFE:
	ldir		;8dfe
L_8E00:
	ld bc,0000bh		;8e00   ; y los 5 del de abajo, 16 mas alla
L_8E03:
	add hl,bc			;8e03
L_8E04:
	ex de,hl			;8e04
L_8E05:
	add hl,bc			;8e05
L_8E06:
	ex de,hl			;8e06
L_8E07:
	ld bc,00005h		;8e07
L_8E0A:
	ldir		;8e0a
L_8E0C:
	ld a,(iy+004h)		;8e0c   ; y segun el tipo, los golpes: 0x0F, 0x0B, 0x0A, 0x0C, 0x12, 0x13 y 0x15 rebotan los tiros (0x87A7); 9, 0x0D y 5 se aturden (0x87D2); 0x16 y 0x11 nada
L_8E0F:
	cp 00fh		;8e0f
L_8E11:
	jr z,golpe_rebota		;8e11
L_8E13:
	cp 00bh		;8e13
L_8E15:
	jr z,golpe_rebota		;8e15
L_8E17:
	cp 00ah		;8e17
L_8E19:
	jr z,golpe_rebota		;8e19
L_8E1B:
	cp 00ch		;8e1b
L_8E1D:
	jr z,golpe_rebota		;8e1d
L_8E1F:
	cp 015h		;8e1f
L_8E21:
	jr z,golpe_rebota		;8e21
L_8E23:
	cp 016h		;8e23
L_8E25:
	ret z			;8e25
L_8E26:
	cp 011h		;8e26
L_8E28:
	ret z			;8e28
L_8E29:
	cp 009h		;8e29
L_8E2B:
	jr z,golpe_aturde		;8e2b
L_8E2D:
	cp 00dh		;8e2d
L_8E2F:
	jr z,golpe_aturde		;8e2f
L_8E31:
	cp 005h		;8e31
L_8E33:
	jr z,golpe_aturde		;8e33
L_8E35:
	cp 010h		;8e35
L_8E37:
	jr z,golpe_10		;8e37
L_8E39:
	cp 012h		;8e39
L_8E3B:
	jr z,golpe_rebota		;8e3b
L_8E3D:
	cp 013h		;8e3d
L_8E3F:
	jr z,golpe_rebota		;8e3f
L_8E41:
	call L_9C63		;8e41
L_8E44:
	jp enemigo_toca		;8e44   ; enemigo_toca: El enemigo toca a algun jugador
golpe_10:		; El 0x10 de frente (dibujo 0xD0-0xDF) se aturde; de espaldas rebota [b03:AA1B]
	ld a,(iy+002h)		;8e47
L_8E4A:
	cp 0c0h		;8e4a
L_8E4C:
	ret z			;8e4c
L_8E4D:
	cp 0d0h		;8e4d
L_8E4F:
	jr nc,L_8E41		;8e4f
golpe_rebota:		; Rebota los tiros [b03:AA25]
	call tiros_contra_enemigo		;8e51   ; tiros_aturden: Algun tiro
L_8E54:
	jr L_8E44		;8e54
golpe_aturde:		; Se aturde con los tiros [b03:AA2A]
	call golpe_al_enemigo		;8e56   ; golpe_al_enemigo: Algun tiro le da
L_8E59:
	jr L_8E44		;8e59
sale_de_pantalla:		; Fuera de la vista: el 6 se guarda entero en su hueco (0x8622); los demas sueltan el hueco y vuelven a esperar (estado 0) [b03:AA2F]
	ld a,(iy+004h)		;8e5b
L_8E5E:
	cp 006h		;8e5e
L_8E60:
	jp z,enemigo_a_jefe		;8e60   ; enemigo_a_jefe: Copia el enemigo IY
L_8E63:
	call borra_hueco_jefe		;8e63   ; borra_hueco_jefe: Borra el hueco del jefe del numero de IY
L_8E66:
	ld a,0ech		;8e66
L_8E68:
	ld (iy+000h),a		;8e68
L_8E6B:
	ld (iy+010h),a		;8e6b
L_8E6E:
	xor a			;8e6e
L_8E6F:
	ld (iy+005h),a		;8e6f
L_8E72:
	ld (iy+00fh),a		;8e72
L_8E75:
	ret			;8e75
curva_paso:		; HL = el punto de la curva +9 (0x8EC6, 8 pasos por curva) en el paso +6 [b03:AA4A]
	ld d,000h		;8e76
L_8E78:
	ld a,(iy+009h)		;8e78
L_8E7B:
	and 01fh		;8e7b
L_8E7D:
	rlca			;8e7d
L_8E7E:
	rlca			;8e7e
L_8E7F:
	rlca			;8e7f
L_8E80:
	ld e,a			;8e80
L_8E81:
	bit 7,a		;8e81
L_8E83:
	jr z,L_8E87		;8e83
y_menos_1:		; Y - 1 [b02:8076]
	ld d,0ffh		;8e85
L_8E87:
	ld hl,08ec6h		;8e87
L_8E8A:
	add hl,de			;8e8a
L_8E8B:
	ld a,(iy+006h)		;8e8b
L_8E8E:
	and 007h		;8e8e
L_8E90:
	add a,l			;8e90
L_8E91:
	jr nc,L_8E94		;8e91
	inc h			;8e93
L_8E94:
	ld l,a			;8e94
L_8E95:
	ret			;8e95

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8e96..0x8ece  (56 bytes)
DATA_8E96:
	defb 000h,000h,001h,000h,000h,000h,001h,000h,000h,001h,000h,000h,001h,000h,000h,001h	; 8e96  ................
	defb 000h,001h,000h,001h,000h,001h,000h,001h,001h,000h,001h,000h,001h,001h,000h,001h	; 8ea6  ................
	defb 001h,000h,001h,001h,001h,000h,001h,001h,001h,001h,000h,001h,001h,001h,001h,001h	; 8eb6  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h	; 8ec6  ........

; ======================================================================
; CODIGO 0x8ece..0x9078  (426 bytes)
; ======================================================================


entra_en_vista:		; El enemigo esta en las 25 filas que se ven (0xBC7B)? Si hay hueco de sprite (0x8F2D), se pone en su sitio (estado 2); si no, espera (estado 1); Cy = 1 fuera de la vista [b03:AAA2]
	ld a,(iy+00ch)		;8ece
L_8ED1:
	add a,000h		;8ed1
L_8ED3:
	ld b,a			;8ed3
L_8ED4:
	ld a,(0bc7bh)		;8ed4   ; 0xBC7B scroll: fila de casillas de arriba
L_8ED7:
	cp b			;8ed7
L_8ED8:
	jr z,L_8EDC		;8ed8
L_8EDA:
	jr nc,L_8F14		;8eda
L_8EDC:
	add a,019h		;8edc
L_8EDE:
	cp b			;8ede
L_8EDF:
	jr c,L_8F14		;8edf
L_8EE1:
	call hueco_sprite		;8ee1   ; hueco_sprite: Busca hueco entre los 9 de 0xDCE0
L_8EE4:
	jr nc,L_8EEC		;8ee4
	ld (iy+005h),001h		;8ee6
	jr L_8F14		;8eea
L_8EEC:
	call L_902E		;8eec
L_8EEF:
	ld (iy+005h),002h		;8eef
L_8EF3:
	ld a,(0bc7bh)		;8ef3   ; 0xBC7B scroll: fila de casillas de arriba
L_8EF6:
	ld b,a			;8ef6
L_8EF7:
	ld a,(iy+00ch)		;8ef7
L_8EFA:
	sub b			;8efa
L_8EFB:
	and 01fh		;8efb
L_8EFD:
	rlca			;8efd
L_8EFE:
	rlca			;8efe
L_8EFF:
	rlca			;8eff
L_8F00:
	ld b,a			;8f00
L_8F01:
	ld a,0d0h		;8f01
L_8F03:
	sub b			;8f03
L_8F04:
	ld b,a			;8f04
L_8F05:
	ld a,(0bc43h)		;8f05   ; 0xBC43 lineas de scroll dentro de la casilla
L_8F08:
	add a,b			;8f08
L_8F09:
	ld b,a			;8f09
L_8F0A:
	ld a,(iy+00dh)		;8f0a
L_8F0D:
	add a,b			;8f0d
L_8F0E:
	dec a			;8f0e
L_8F0F:
	ld (iy+00ah),a		;8f0f
L_8F12:
	and a			;8f12
L_8F13:
	ret			;8f13
L_8F14:
	scf			;8f14
L_8F15:
	ret			;8f15
sigue_en_vista:		; Sigue en la vista (las filas 0xBC7B a +0x1B, con 2 de margen)? Cy = 1 si no [b03:AAEA]
	ld a,(iy+00ch)		;8f16
L_8F19:
	add a,002h		;8f19
L_8F1B:
	ld b,a			;8f1b
L_8F1C:
	ld a,(0bc7bh)		;8f1c   ; 0xBC7B scroll: fila de casillas de arriba
L_8F1F:
	cp b			;8f1f
L_8F20:
	jr z,L_8F24		;8f20
L_8F22:
	jr nc,L_8F2B		;8f22
L_8F24:
	add a,01bh		;8f24
L_8F26:
	cp b			;8f26
L_8F27:
	jr c,L_8F2B		;8f27
L_8F29:
	and a			;8f29
L_8F2A:
	ret			;8f2a
L_8F2B:
	scf			;8f2b
L_8F2C:
	ret			;8f2c
hueco_sprite:		; Busca hueco entre los 9 de 0xDCE0 (32 bytes): numero en +0x0F; Cy = 1 si no hay [b03:AB01]
	push iy		;8f2d
L_8F2F:
	ld iy,0dce0h		;8f2f
L_8F33:
	ld b,009h		;8f33
L_8F35:
	ld c,000h		;8f35
L_8F37:
	ld de,00020h		;8f37
L_8F3A:
	ld a,(iy+004h)		;8f3a
L_8F3D:
	and a			;8f3d
L_8F3E:
	jr z,hueco_libre		;8f3e
L_8F40:
	add iy,de		;8f40
L_8F42:
	inc c			;8f42
L_8F43:
	djnz L_8F3A		;8f43
	pop iy		;8f45
	ld (iy+00fh),000h		;8f47
	scf			;8f4b
	ret			;8f4c
hueco_libre:		; Este [b03:AB21]
	pop iy		;8f4d
L_8F4F:
	ld (iy+00fh),c		;8f4f
L_8F52:
	and a			;8f52
L_8F53:
	ret			;8f53
casilla_enemigo:		; La casilla del mapa en (Y + B, X + C) del enemigo IY (por su fila +0x0C y lineas +0x0D); Cy si no es pared; los tipos 5 y 0x15 miran ademas los objetos (0x8FA3) [b03:AB28]
	ld a,(iy+004h)		;8f54
L_8F57:
	cp 005h		;8f57
L_8F59:
	jr z,casilla_con_tiros		;8f59
L_8F5B:
	cp 015h		;8f5b
L_8F5D:
	jr z,casilla_con_tiros		;8f5d
casilla_mapa:		; 0xCB00 - fila * 32 + X / 8 [b03:AB33]
	ld a,(iy+00dh)		;8f5f
L_8F62:
	add a,b			;8f62
L_8F63:
	ld d,000h		;8f63
L_8F65:
	sub 008h		;8f65
L_8F67:
	jr c,L_8F6C		;8f67
L_8F69:
	inc d			;8f69
L_8F6A:
	jr L_8F65		;8f6a
L_8F6C:
	ld a,(iy+00ch)		;8f6c
L_8F6F:
	sub d			;8f6f
L_8F70:
	ld b,a			;8f70
L_8F71:
	ld a,(iy+00bh)		;8f71
L_8F74:
	add a,c			;8f74
L_8F75:
	ld c,a			;8f75
L_8F76:
	ld d,000h		;8f76
L_8F78:
	ld a,b			;8f78
L_8F79:
	rlca			;8f79
L_8F7A:
	rl d		;8f7a
L_8F7C:
	rlca			;8f7c
L_8F7D:
	rl d		;8f7d
L_8F7F:
	rlca			;8f7f
L_8F80:
	rl d		;8f80
L_8F82:
	rlca			;8f82
L_8F83:
	rl d		;8f83
L_8F85:
	rlca			;8f85
L_8F86:
	rl d		;8f86
L_8F88:
	and 0e0h		;8f88
L_8F8A:
	ld e,a			;8f8a
L_8F8B:
	ld hl,0cb00h		;8f8b
L_8F8E:
	and a			;8f8e
L_8F8F:
	sbc hl,de		;8f8f
L_8F91:
	ld a,c			;8f91
L_8F92:
	and 0f8h		;8f92
L_8F94:
	rrca			;8f94
L_8F95:
	rrca			;8f95
L_8F96:
	rrca			;8f96
L_8F97:
	add a,l			;8f97
L_8F98:
	ld l,a			;8f98
L_8F99:
	ld a,(hl)			;8f99
L_8F9A:
	cp 050h		;8f9a
L_8F9C:
	ret			;8f9c
casilla_con_tiros:		; Tipos 5 y 0x15: un tiro clavado en (Y + B, X + C) hace de pared (A = 0xFF); si no, la casilla [b03:AB71]
	call tiro_en		;8f9d   ; tiro_en: Algun tiro de 0xDC40
L_8FA0:
	jr c,casilla_mapa		;8fa0
L_8FA2:
	ret			;8fa2
tiro_en:		; Algun tiro de 0xDC40 (clavado: paso >= 2, salvo el tipo 0x0F) ocupa ese punto? A = 0xFF y NC; Cy si no [b03:AB77]
	push ix		;8fa3
L_8FA5:
	push de			;8fa5
L_8FA6:
	push bc			;8fa6
L_8FA7:
	ld ix,0dc40h		;8fa7   ; 0xDC40 objetos del tablero
L_8FAB:
	ld b,006h		;8fab
L_8FAD:
	ld a,(ix+004h)		;8fad
L_8FB0:
	and a			;8fb0
L_8FB1:
	jr z,tiro_siguiente		;8fb1
L_8FB3:
	cp 00fh		;8fb3
L_8FB5:
	jr z,tiro_siguiente		;8fb5
L_8FB7:
	ld a,(ix+005h)		;8fb7
L_8FBA:
	cp 002h		;8fba
L_8FBC:
	jr nc,tiro_horizontal		;8fbc
tiro_siguiente:		; El siguiente [b03:AB92]
	ld de,00010h		;8fbe
L_8FC1:
	add ix,de		;8fc1
L_8FC3:
	djnz L_8FAD		;8fc3
L_8FC5:
	pop bc			;8fc5
L_8FC6:
	pop de			;8fc6
L_8FC7:
	pop ix		;8fc7
L_8FC9:
	scf			;8fc9
L_8FCA:
	ret			;8fca
tiro_horizontal:		; Clavado de lado: 3 puntos en Y y 8 en X [b03:AB9F]
	ld d,b			;8fcb
L_8FCC:
	pop bc			;8fcc
L_8FCD:
	push bc			;8fcd
L_8FCE:
	ld a,(ix+007h)		;8fce
L_8FD1:
	cp 002h		;8fd1
L_8FD3:
	jr nc,tiro_vertical		;8fd3
L_8FD5:
	ld a,(iy+00ah)		;8fd5
L_8FD8:
	add a,b			;8fd8
L_8FD9:
	ld b,a			;8fd9
L_8FDA:
	ld a,(ix+00ah)		;8fda
L_8FDD:
	add a,008h		;8fdd
L_8FDF:
	sub b			;8fdf
L_8FE0:
	cp 0fdh		;8fe0
L_8FE2:
	jr nc,L_8FE8		;8fe2
L_8FE4:
	cp 003h		;8fe4
L_8FE6:
	jr nc,tiro_no_ocupa		;8fe6
L_8FE8:
	ld a,(iy+00bh)		;8fe8
L_8FEB:
	add a,c			;8feb
L_8FEC:
	ld b,a			;8fec
L_8FED:
	ld a,(ix+00bh)		;8fed
L_8FF0:
	add a,008h		;8ff0
L_8FF2:
	sub b			;8ff2
L_8FF3:
	cp 0f8h		;8ff3
L_8FF5:
	jr nc,tiro_ocupa		;8ff5
L_8FF7:
	cp 008h		;8ff7
L_8FF9:
	jr nc,tiro_no_ocupa		;8ff9
tiro_ocupa:		; Si: A = 0xFF, Cy = 0 [b03:ABCF]
	pop bc			;8ffb
L_8FFC:
	pop de			;8ffc
L_8FFD:
	pop ix		;8ffd
L_8FFF:
	ld a,0ffh		;8fff
L_9001:
	and a			;9001
L_9002:
	ret			;9002
tiro_no_ocupa:		; No [b03:ABD7]
	ld b,d			;9003
L_9004:
	jr tiro_siguiente		;9004
tiro_vertical:		; Clavado arriba o abajo: 3 puntos en X y 8 en Y [b03:ABDA]
	ld a,(iy+00bh)		;9006
L_9009:
	add a,c			;9009
L_900A:
	ld c,a			;900a
L_900B:
	ld a,(ix+00bh)		;900b
L_900E:
	add a,008h		;900e
L_9010:
	sub c			;9010
L_9011:
	cp 0fdh		;9011
L_9013:
	jr nc,L_9019		;9013
L_9015:
	cp 003h		;9015
L_9017:
	jr nc,tiro_no_ocupa		;9017
L_9019:
	ld a,(iy+00ah)		;9019
L_901C:
	add a,b			;901c
L_901D:
	ld b,a			;901d
L_901E:
	ld a,(ix+00ah)		;901e
L_9021:
	add a,008h		;9021
L_9023:
	sub b			;9023
L_9024:
	cp 0f8h		;9024
L_9026:
	jr nc,tiro_ocupa		;9026
L_9028:
	cp 008h		;9028
L_902A:
	jr nc,tiro_no_ocupa		;902a
	jr tiro_ocupa		;902c
L_902E:
	ld a,(iy+004h)		;902e
colores_tipo:		; Con el tipo en A [b03:AC05]
	ld hl,09078h		;9031
L_9034:
	dec a			;9034
L_9035:
	add a,a			;9035
L_9036:
	add a,a			;9036
L_9037:
	add a,l			;9037
L_9038:
	jr nc,L_903B		;9038
	inc h			;903a
L_903B:
	ld l,a			;903b
L_903C:
	ld a,(iy+003h)		;903c
L_903F:
	and a			;903f
L_9040:
	jr z,L_9049		;9040
L_9042:
	ld a,002h		;9042
L_9044:
	add a,l			;9044
L_9045:
	jr nc,L_9048		;9045
	inc h			;9047
L_9048:
	ld l,a			;9048
L_9049:
	ld a,(hl)			;9049   ; color del sprite de arriba
L_904A:
	ld (iy+015h),a		;904a
L_904D:
	inc hl			;904d
L_904E:
	ld a,(hl)			;904e   ; y del de abajo
L_904F:
	ld (iy+016h),a		;904f
L_9052:
	ld a,(iy+00fh)		;9052
L_9055:
	ld hl,0f8e0h		;9055   ; la tabla de colores del primer hueco (0xF8E0), 32 bytes por hueco
L_9058:
	ld de,00020h		;9058
L_905B:
	and a			;905b
L_905C:
	jr z,L_9062		;905c
L_905E:
	ld b,a			;905e
L_905F:
	add hl,de			;905f
L_9060:
	djnz L_905F		;9060
L_9062:
	ld a,(iy+015h)		;9062
L_9065:
	push hl			;9065
L_9066:
	ld bc,00010h		;9066
L_9069:
	call 05cddh		;9069
L_906C:
	pop hl			;906c
L_906D:
	ld bc,00010h		;906d
L_9070:
	add hl,bc			;9070
L_9071:
	ld a,(iy+016h)		;9071
L_9074:
	call 05cddh		;9074
L_9077:
	ret			;9077

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9078..0x90d4  (92 bytes)
DATA_9078:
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
	ld a,(iy+005h)		;90d4
L_90D7:
	and a			;90d7
L_90D8:
	jp nz,L_90F6		;90d8
L_90DB:
	call entra_en_vista		;90db   ; entra_en_vista: El enemigo esta en las 25 filas que se ven
L_90DE:
	ret c			;90de
L_90DF:
	ld a,r		;90df
L_90E1:
	and 003h		;90e1
L_90E3:
	inc a			;90e3
L_90E4:
	ld (iy+007h),a		;90e4
L_90E7:
	ld (iy+006h),000h		;90e7
L_90EB:
	ld (iy+009h),000h		;90eb
L_90EF:
	ld (iy+00eh),0c0h		;90ef
L_90F3:
	jp sprite_en_sitio		;90f3   ; sprite_en_sitio: El sprite
L_90F6:
	cp 001h		;90f6
L_90F8:
	jr nz,rebotador_x		;90f8
	call sigue_en_vista		;90fa   ; sigue_en_vista: Sigue en la vista
	ret nc			;90fd
	ld (iy+005h),000h		;90fe
	ret			;9102
rebotador_x:		; Direccion 2-3: a la derecha; 0-1: a la izquierda; contra pared cambia de lado [b03:ACD7]
	inc (iy+006h)		;9103
L_9106:
	ld a,(iy+007h)		;9106
L_9109:
	cp 002h		;9109
L_910B:
	jr c,rebotador_izq		;910b
L_910D:
	ld a,(iy+00bh)		;910d
L_9110:
	cp 0e0h		;9110
L_9112:
	jr nc,rebota_der		;9112
L_9114:
	call curva_paso		;9114   ; curva_paso: HL = el punto de la curva +9
L_9117:
	ld a,(hl)			;9117
L_9118:
	add a,(iy+00bh)		;9118
L_911B:
	ld (iy+00bh),a		;911b
L_911E:
	ld bc,0080eh		;911e
L_9121:
	call casilla_enemigo		;9121   ; casilla_enemigo: La casilla del mapa en
L_9124:
	cp 050h		;9124
L_9126:
	jr c,rebotador_y		;9126
rebota_der:		; Rebota contra la pared de la derecha [b03:ACFC]
	ld a,(iy+007h)		;9128
L_912B:
	cp 002h		;912b
L_912D:
	jr nz,L_9135		;912d
L_912F:
	dec a			;912f
L_9130:
	ld (iy+007h),a		;9130
L_9133:
	jr rebote_pared		;9133
L_9135:
	ld (iy+007h),000h		;9135
rebote_pared:		; Las paredes 0x50 y 0x60 (las que se rompen) dan igual [b03:AD0D]
	ld a,(hl)			;9139
L_913A:
	and 0f0h		;913a
L_913C:
	cp 050h		;913c
L_913E:
	jr z,L_9146		;913e
L_9140:
	cp 060h		;9140
L_9142:
	jr z,L_9148		;9142
L_9144:
	jr rebotador_y		;9144
L_9146:
	jr rebotador_y		;9146
L_9148:
	jr rebotador_y		;9148
rebotador_izq:		; A la izquierda [b03:AD1E]
	ld a,(iy+00bh)		;914a
L_914D:
	cp 010h		;914d
L_914F:
	jr c,rebota_izq		;914f
L_9151:
	call curva_paso		;9151   ; curva_paso: HL = el punto de la curva +9
L_9154:
	ld b,(hl)			;9154
L_9155:
	ld a,(iy+00bh)		;9155
L_9158:
	sub b			;9158
L_9159:
	ld (iy+00bh),a		;9159
L_915C:
	ld bc,00801h		;915c
L_915F:
	call casilla_enemigo		;915f   ; casilla_enemigo: La casilla del mapa en
L_9162:
	cp 050h		;9162
L_9164:
	jr c,rebotador_y		;9164
rebota_izq:		; Rebota contra la de la izquierda [b03:AD3A]
	ld a,(iy+007h)		;9166
L_9169:
	and a			;9169
L_916A:
	jr nz,rebota_techo_2		;916a
L_916C:
	ld (iy+007h),003h		;916c
L_9170:
	jr rebote_pared		;9170
rebota_techo_2:		; Direccion 2 [b03:AD93]
	ld (iy+007h),002h		;9172
L_9176:
	jr rebote_pared		;9176
rebotador_y:		; Direcciones 0 y 3: arriba; 1 y 2: abajo [b03:AD4C]
	ld a,(iy+007h)		;9178
L_917B:
	cp 001h		;917b
L_917D:
	jr z,rebotador_baja		;917d
L_917F:
	cp 002h		;917f
L_9181:
	jr z,rebotador_baja		;9181
L_9183:
	ld a,(iy+00ah)		;9183
L_9186:
	cp 018h		;9186
L_9188:
	jr c,rebota_techo		;9188
L_918A:
	call curva_paso		;918a   ; curva_paso: HL = el punto de la curva +9
L_918D:
	ld b,(hl)			;918d
L_918E:
	ld a,(iy+00ah)		;918e
L_9191:
	sub b			;9191
L_9192:
	ld (iy+00ah),a		;9192
L_9195:
	ld a,(iy+00dh)		;9195
L_9198:
	sub b			;9198
L_9199:
	jr c,L_91A0		;9199
L_919B:
	ld (iy+00dh),a		;919b
L_919E:
	jr rebotador_techo		;919e
L_91A0:
	and 007h		;91a0
L_91A2:
	ld (iy+00dh),a		;91a2
L_91A5:
	inc (iy+00ch)		;91a5
rebotador_techo:		; Choca arriba? [b03:AD7C]
	ld bc,00108h		;91a8
L_91AB:
	call casilla_enemigo		;91ab   ; casilla_enemigo: La casilla del mapa en
L_91AE:
	cp 050h		;91ae
L_91B0:
	jp c,L_9215		;91b0
rebota_techo:		; Rebota contra el techo [b03:AD87]
	ld a,(iy+007h)		;91b3
L_91B6:
	and a			;91b6
L_91B7:
	jr nz,L_91BF		;91b7
L_91B9:
	ld (iy+007h),001h		;91b9
L_91BD:
	jr rebote_suelo_pared		;91bd
L_91BF:
	ld (iy+007h),002h		;91bf
rebote_suelo_pared:		; Las paredes que se rompen dan igual [b03:AD97]
	ld a,(hl)			;91c3
L_91C4:
	and 0f0h		;91c4
L_91C6:
	cp 050h		;91c6
L_91C8:
	jr z,L_91D0		;91c8
L_91CA:
	cp 060h		;91ca
L_91CC:
	jr z,L_91D2		;91cc
L_91CE:
	jr L_9215		;91ce
L_91D0:
	jr L_9215		;91d0
L_91D2:
	jr L_9215		;91d2
rebotador_baja:		; Abajo [b03:ADA8]
	ld a,(iy+00ah)		;91d4
L_91D7:
	cp 0d8h		;91d7
L_91D9:
	jr nc,rebota_suelo		;91d9
bala_abajo:		; Abajo [b03:B74D]
	call curva_paso		;91db   ; curva_paso: HL = el punto de la curva +9
L_91DE:
	ld a,(hl)			;91de
L_91DF:
	add a,(iy+00ah)		;91df
L_91E2:
	ld (iy+00ah),a		;91e2
L_91E5:
	ld a,(hl)			;91e5
L_91E6:
	add a,(iy+00dh)		;91e6
L_91E9:
	ld (iy+00dh),a		;91e9
L_91EC:
	cp 008h		;91ec
L_91EE:
	jr c,L_91F8		;91ee
L_91F0:
	and 007h		;91f0
L_91F2:
	ld (iy+00dh),a		;91f2
L_91F5:
	dec (iy+00ch)		;91f5
L_91F8:
	ld bc,00e08h		;91f8
L_91FB:
	call casilla_enemigo		;91fb   ; casilla_enemigo: La casilla del mapa en
L_91FE:
	cp 050h		;91fe
L_9200:
	jr c,L_9215		;9200
rebota_suelo:		; Rebota contra el suelo [b03:ADD6]
	ld a,(iy+007h)		;9202
L_9205:
	cp 001h		;9205
L_9207:
	jr nz,rebota_suelo_2		;9207
L_9209:
	ld (iy+007h),000h		;9209
L_920D:
	jr rebote_suelo_pared		;920d
rebota_suelo_2:		; Direccion 3 [b03:ADE3]
	ld (iy+007h),003h		;920f
L_9213:
	jr rebote_suelo_pared		;9213
L_9215:
	call sigue_en_vista		;9215   ; sigue_en_vista: Sigue en la vista
L_9218:
	jp c,sale_de_pantalla		;9218   ; sale_de_pantalla: Fuera de la vista
L_921B:
	ld b,(iy+00eh)		;921b
L_921E:
	ld a,(0bd93h)		;921e
L_9221:
	and 030h		;9221
L_9223:
	rrca			;9223
L_9224:
	add a,b			;9224
L_9225:
	ld (iy+002h),a		;9225
L_9228:
	add a,004h		;9228
L_922A:
	ld (iy+012h),a		;922a
L_922D:
	jp sprite_en_sitio		;922d   ; sprite_en_sitio: El sprite

; ----------------------------------------------------------------------
; ===== Los que van pegados a las paredes =====
; ----------------------------------------------------------------------
trepador:		; Enemigo que va pegado a las paredes dandoles la vuelta (tipos 5 y 0x15): el 5 por fuera (+3 = 0), el 0x15 por dentro (+3 = 1) [b03:AE04]
	ld a,(iy+005h)		;9230
L_9233:
	and a			;9233
L_9234:
	jp nz,trepador_espera		;9234   ; trepador_espera: Estado 1
L_9237:
	call entra_en_vista		;9237   ; entra_en_vista: El enemigo esta en las 25 filas que se ven
L_923A:
	jr nc,trepador_en_vista		;923a
L_923C:
	ld (iy+005h),003h		;923c
L_9240:
	jr L_9246		;9240
trepador_en_vista:		; En la vista: estado 2 (si no, 3) [b03:AE16]
	ld (iy+005h),002h		;9242
L_9246:
	ld a,(iy+004h)		;9246
L_9249:
	ld (iy+01eh),a		;9249
L_924C:
	ld a,(iy+004h)		;924c
L_924F:
	cp 005h		;924f
L_9251:
	jr nz,trepador_dentro		;9251
L_9253:
	ld (iy+003h),000h		;9253
L_9257:
	jr trepador_nace		;9257
trepador_dentro:		; El 0x15: +3 = 1 [b03:AE2D]
	ld (iy+003h),001h		;9259
trepador_nace:		; Esperas al azar, curva 0xFC, dibujo 0x80 [b03:AE31]
	ld a,r		;925d
L_925F:
	and 01fh		;925f
L_9261:
	add a,010h		;9261
L_9263:
	ld (iy+01dh),a		;9263
L_9266:
	ld (iy+006h),000h		;9266
L_926A:
	ld (iy+009h),0fch		;926a
L_926E:
	ld (iy+00eh),080h		;926e
L_9272:
	ld a,(iy+005h)		;9272
L_9275:
	cp 003h		;9275
L_9277:
	ret z			;9277
L_9278:
	jp sprite_en_sitio		;9278   ; sprite_en_sitio: El sprite

; ----------------------------------------------------------------------
; DATOS sin identificar  0x927b..0x927c  (1 bytes)
DATA_927B:
	defb 0c9h	; 927b

; ======================================================================
; CODIGO 0x927c..0x9710  (1172 bytes)
; ======================================================================


trepador_espera:		; Estado 1: espera [b03:AE50]
	cp 001h		;927c
L_927E:
	jp nz,trepador_mueve		;927e   ; trepador_mueve: Direccion 1
	call sigue_en_vista		;9281   ; sigue_en_vista: Sigue en la vista
	ret nc			;9284
	ld (iy+005h),003h		;9285
	ret			;9289
trepador_mueve:		; Direccion 1: a la derecha por encima de la pared; si se le acaba, gira hacia abajo (3) o hacia arriba (2) [b03:AE5E]
	inc (iy+006h)		;928a
L_928D:
	ld a,(iy+007h)		;928d
L_9290:
	cp 001h		;9290
L_9292:
	jp nz,trepador_izq		;9292   ; trepador_izq: Direccion 0
L_9295:
	call curva_paso		;9295   ; curva_paso: HL = el punto de la curva +9
L_9298:
	ld a,(hl)			;9298
L_9299:
	add a,(iy+00bh)		;9299
L_929C:
	ld (iy+00bh),a		;929c
L_929F:
	ld a,(iy+003h)		;929f
L_92A2:
	and a			;92a2
L_92A3:
	jr nz,trepador_dentro_der		;92a3
L_92A5:
	ld bc,00110h		;92a5
L_92A8:
	call casilla_enemigo		;92a8   ; casilla_enemigo: La casilla del mapa en
L_92AB:
	jr nc,trepador_gira_abajo		;92ab
L_92AD:
	ld de,00020h		;92ad
L_92B0:
	ld a,(iy+00dh)		;92b0
L_92B3:
	add a,001h		;92b3
L_92B5:
	and 007h		;92b5
L_92B7:
	cp 005h		;92b7
L_92B9:
	jr c,L_92BC		;92b9
	add hl,de			;92bb
L_92BC:
	add hl,de			;92bc
L_92BD:
	ld a,(hl)			;92bd
L_92BE:
	cp 050h		;92be
L_92C0:
	jr nc,trepador_gira_abajo		;92c0
L_92C2:
	ld bc,00c10h		;92c2
L_92C5:
	call tiro_en		;92c5   ; tiro_en: Algun tiro de 0xDC40
L_92C8:
	jr c,trepador_esquina		;92c8
trepador_gira_abajo:		; Gira: direccion 3 [b03:AE9E]
	ld (iy+017h),000h		;92ca
L_92CE:
	ld (iy+007h),003h		;92ce
L_92D2:
	jp trepador_sigue		;92d2   ; trepador_sigue: Despues de moverse
trepador_dentro_der:		; El 0x15 a la derecha, por debajo [b03:AEA9]
	ld bc,00f10h		;92d5
L_92D8:
	call casilla_enemigo		;92d8   ; casilla_enemigo: La casilla del mapa en
L_92DB:
	jr nc,trepador_gira_arriba		;92db
L_92DD:
	ld de,0ffe0h		;92dd
L_92E0:
	ld a,(iy+00dh)		;92e0
L_92E3:
	add a,00fh		;92e3
L_92E5:
	and 007h		;92e5
L_92E7:
	cp 003h		;92e7
L_92E9:
	jr nc,L_92EC		;92e9
	add hl,de			;92eb
L_92EC:
	add hl,de			;92ec
L_92ED:
	ld a,(hl)			;92ed
L_92EE:
	cp 050h		;92ee
L_92F0:
	jr nc,trepador_gira_arriba		;92f0
L_92F2:
	ld bc,00410h		;92f2
L_92F5:
	call tiro_en		;92f5   ; tiro_en: Algun tiro de 0xDC40
L_92F8:
	jr c,trepador_esquina		;92f8
trepador_gira_arriba:		; Gira: direccion 2 [b03:AECE]
	ld (iy+017h),000h		;92fa
L_92FE:
	ld (iy+007h),002h		;92fe
L_9302:
	jp trepador_sigue		;9302   ; trepador_sigue: Despues de moverse
trepador_esquina:		; En una esquina (+0x17 = 2): mira la casilla de al lado y los tiros clavados para seguir la pared [b03:AED9]
	ld a,(iy+017h)		;9305
L_9308:
	cp 002h		;9308
L_930A:
	jr nz,trepador_esquina_2		;930a
L_930C:
	ld bc,00010h		;930c
L_930F:
	call casilla_enemigo		;930f   ; casilla_enemigo: La casilla del mapa en
L_9312:
	jp nc,trepador_sigue		;9312   ; trepador_sigue: Despues de moverse
L_9315:
	ld a,(iy+00bh)		;9315
L_9318:
	and 007h		;9318
L_931A:
	ld d,a			;931a
L_931B:
	cp 007h		;931b
L_931D:
	jr nc,L_9320		;931d
L_931F:
	dec hl			;931f
L_9320:
	dec hl			;9320
L_9321:
	ld a,(hl)			;9321
L_9322:
	cp 050h		;9322
L_9324:
	jp nc,trepador_sigue		;9324   ; trepador_sigue: Despues de moverse
L_9327:
	ld bc,00001h		;9327
L_932A:
	call tiro_en		;932a   ; tiro_en: Algun tiro de 0xDC40
L_932D:
	jp nc,trepador_sigue		;932d   ; trepador_sigue: Despues de moverse
L_9330:
	ld a,d			;9330
L_9331:
	cp 007h		;9331
L_9333:
	jr nz,L_9336		;9333
L_9335:
	dec hl			;9335
L_9336:
	ld a,(hl)			;9336
L_9337:
	cp 050h		;9337
L_9339:
	jr nc,trepador_esquina_gira		;9339
	ld bc,00000h		;933b
	call tiro_en		;933e   ; tiro_en: Algun tiro de 0xDC40
	jp c,trepador_sigue		;9341   ; trepador_sigue: Despues de moverse
trepador_esquina_gira:		; Gira hacia arriba [b03:AF18]
	ld (iy+007h),002h		;9344
L_9348:
	ld (iy+017h),001h		;9348
L_934C:
	jp trepador_sigue		;934c   ; trepador_sigue: Despues de moverse
trepador_esquina_2:		; La otra esquina [b03:AF23]
	ld bc,01010h		;934f
L_9352:
	call casilla_enemigo		;9352   ; casilla_enemigo: La casilla del mapa en
L_9355:
	jp nc,trepador_sigue		;9355   ; trepador_sigue: Despues de moverse
L_9358:
	ld a,(iy+00bh)		;9358
L_935B:
	and 007h		;935b
L_935D:
	ld d,a			;935d
L_935E:
	cp 007h		;935e
L_9360:
	jr nc,L_9363		;9360
L_9362:
	dec hl			;9362
L_9363:
	dec hl			;9363
L_9364:
	ld a,(hl)			;9364
L_9365:
	cp 050h		;9365
L_9367:
	jp nc,trepador_sigue		;9367   ; trepador_sigue: Despues de moverse
L_936A:
	ld bc,01001h		;936a
L_936D:
	call tiro_en		;936d   ; tiro_en: Algun tiro de 0xDC40
L_9370:
	jp nc,trepador_sigue		;9370   ; trepador_sigue: Despues de moverse
L_9373:
	ld a,d			;9373
L_9374:
	cp 007h		;9374
L_9376:
	jr nz,trepador_esquina_3		;9376
L_9378:
	dec hl			;9378
trepador_esquina_3:		; Sigue mirando la esquina [b03:AF4D]
	ld a,(hl)			;9379
L_937A:
	cp 050h		;937a
L_937C:
	jr nc,trepador_esquina_hecha		;937c
	ld bc,01000h		;937e
	call tiro_en		;9381   ; tiro_en: Algun tiro de 0xDC40
	jp c,trepador_sigue		;9384   ; trepador_sigue: Despues de moverse
trepador_esquina_hecha:		; Gira [b03:AF5B]
	ld (iy+007h),003h		;9387
L_938B:
	ld (iy+017h),001h		;938b
L_938F:
	jp trepador_sigue		;938f   ; trepador_sigue: Despues de moverse
trepador_izq:		; Direccion 0: a la izquierda (el 5 por debajo de la pared, el 0x15 por encima); al acabarse la pared gira arriba o abajo [b03:AF66]
	and a			;9392
L_9393:
	jp nz,trepador_arriba		;9393   ; trepador_arriba: Direccion 2
L_9396:
	call curva_paso		;9396   ; curva_paso: HL = el punto de la curva +9
L_9399:
	ld b,(hl)			;9399
L_939A:
	ld a,(iy+00bh)		;939a
L_939D:
	sub b			;939d
L_939E:
	ld (iy+00bh),a		;939e
L_93A1:
	ld a,(iy+003h)		;93a1
L_93A4:
	and a			;93a4
L_93A5:
	jr nz,trepador_izq_dentro		;93a5
L_93A7:
	ld bc,00f00h		;93a7
L_93AA:
	call casilla_enemigo		;93aa   ; casilla_enemigo: La casilla del mapa en
L_93AD:
	jr nc,trepador_izq_gira		;93ad
L_93AF:
	ld de,0ffe0h		;93af
L_93B2:
	ld a,(iy+00dh)		;93b2
L_93B5:
	add a,00fh		;93b5
L_93B7:
	and 007h		;93b7
L_93B9:
	cp 003h		;93b9
L_93BB:
	jr nc,trepador_izq_mira		;93bb
	add hl,de			;93bd
trepador_izq_mira:		; Mira la casilla y los tiros del borde [b03:AF92]
	add hl,de			;93be
L_93BF:
	ld a,(hl)			;93bf
L_93C0:
	cp 050h		;93c0
L_93C2:
	jr nc,trepador_izq_gira		;93c2
L_93C4:
	ld bc,00400h		;93c4
L_93C7:
	call tiro_en		;93c7   ; tiro_en: Algun tiro de 0xDC40
L_93CA:
	jr c,trepador_izq_esquina		;93ca
trepador_izq_gira:		; Gira hacia arriba (2) [b03:AFA0]
	ld (iy+017h),001h		;93cc
L_93D0:
	ld (iy+007h),002h		;93d0
L_93D4:
	jp trepador_sigue		;93d4   ; trepador_sigue: Despues de moverse
trepador_izq_dentro:		; El 0x15 [b03:AFAB]
	ld bc,00100h		;93d7
L_93DA:
	call casilla_enemigo		;93da   ; casilla_enemigo: La casilla del mapa en
L_93DD:
	jr nc,trepador_izq_dentro_gira		;93dd
L_93DF:
	ld de,00020h		;93df
L_93E2:
	ld a,(iy+00dh)		;93e2
L_93E5:
	add a,001h		;93e5
L_93E7:
	and 007h		;93e7
L_93E9:
	cp 005h		;93e9
L_93EB:
	jr c,trepador_izq_dentro_mira		;93eb
	add hl,de			;93ed
trepador_izq_dentro_mira:		; Mira el borde [b03:AFC2]
	add hl,de			;93ee
L_93EF:
	ld a,(hl)			;93ef
L_93F0:
	cp 050h		;93f0
L_93F2:
	jr nc,trepador_izq_dentro_gira		;93f2
L_93F4:
	ld bc,00c00h		;93f4
L_93F7:
	call tiro_en		;93f7   ; tiro_en: Algun tiro de 0xDC40
L_93FA:
	jr c,trepador_izq_esquina		;93fa
trepador_izq_dentro_gira:		; Gira hacia abajo (3) [b03:AFD0]
	ld (iy+017h),001h		;93fc
L_9400:
	ld (iy+007h),003h		;9400
L_9404:
	jp trepador_sigue		;9404   ; trepador_sigue: Despues de moverse
trepador_izq_esquina:		; En la esquina (+0x17): sigue la pared al otro lado [b03:AFDB]
	ld a,(iy+017h)		;9407
L_940A:
	cp 002h		;940a
L_940C:
	jr nz,trepador_izq_esq_3		;940c
L_940E:
	ld bc,00001h		;940e
L_9411:
	call casilla_enemigo		;9411   ; casilla_enemigo: La casilla del mapa en
L_9414:
	jp nc,trepador_sigue		;9414   ; trepador_sigue: Despues de moverse
L_9417:
	ld a,(iy+00bh)		;9417
L_941A:
	add a,001h		;941a
L_941C:
	and 007h		;941c
L_941E:
	ld d,a			;941e
L_941F:
	cp 002h		;941f
L_9421:
	jr c,trepador_izq_esq_mira		;9421
L_9423:
	inc hl			;9423
trepador_izq_esq_mira:		; Casilla y tiros [b03:AFF8]
	inc hl			;9424
L_9425:
	ld a,(hl)			;9425
L_9426:
	cp 050h		;9426
L_9428:
	jp nc,trepador_sigue		;9428   ; trepador_sigue: Despues de moverse
L_942B:
	ld bc,0000fh		;942b
L_942E:
	call tiro_en		;942e   ; tiro_en: Algun tiro de 0xDC40
L_9431:
	jp nc,trepador_sigue		;9431   ; trepador_sigue: Despues de moverse
L_9434:
	ld a,d			;9434
L_9435:
	cp 001h		;9435
L_9437:
	jr nz,trepador_izq_esq_2		;9437
L_9439:
	inc hl			;9439
trepador_izq_esq_2:		; El otro lado de la esquina [b03:B00E]
	ld a,(hl)			;943a
L_943B:
	cp 050h		;943b
L_943D:
	jr nc,trepador_izq_esq_gira		;943d
L_943F:
	ld bc,00010h		;943f
L_9442:
	call tiro_en		;9442   ; tiro_en: Algun tiro de 0xDC40
L_9445:
	jp c,trepador_sigue		;9445   ; trepador_sigue: Despues de moverse
trepador_izq_esq_gira:		; Gira hacia arriba [b03:B01C]
	ld (iy+007h),002h		;9448
L_944C:
	ld (iy+017h),000h		;944c
L_9450:
	jp trepador_sigue		;9450   ; trepador_sigue: Despues de moverse
trepador_izq_esq_3:		; La esquina del 0x15 [b03:B027]
	ld bc,01001h		;9453
L_9456:
	call casilla_enemigo		;9456   ; casilla_enemigo: La casilla del mapa en
L_9459:
	jp nc,trepador_sigue		;9459   ; trepador_sigue: Despues de moverse
L_945C:
	ld a,(iy+00bh)		;945c
L_945F:
	add a,001h		;945f
L_9461:
	and 007h		;9461
L_9463:
	ld d,a			;9463
L_9464:
	cp 002h		;9464
L_9466:
	jr c,trepador_izq_esq_3_mira		;9466
L_9468:
	inc hl			;9468
trepador_izq_esq_3_mira:		; Casilla y tiros [b03:B03D]
	inc hl			;9469
L_946A:
	ld a,(hl)			;946a
L_946B:
	cp 050h		;946b
L_946D:
	jp nc,trepador_sigue		;946d   ; trepador_sigue: Despues de moverse
L_9470:
	ld bc,0100fh		;9470
L_9473:
	call tiro_en		;9473   ; tiro_en: Algun tiro de 0xDC40
L_9476:
	jp nc,trepador_sigue		;9476   ; trepador_sigue: Despues de moverse
L_9479:
	ld a,d			;9479
L_947A:
	cp 001h		;947a
L_947C:
	jr nz,trepador_izq_esq_4		;947c
L_947E:
	inc hl			;947e
trepador_izq_esq_4:		; El otro lado [b03:B053]
	ld a,(hl)			;947f
L_9480:
	cp 050h		;9480
L_9482:
	jr nc,trepador_izq_esq_gira_2		;9482
L_9484:
	ld bc,01010h		;9484
L_9487:
	call tiro_en		;9487   ; tiro_en: Algun tiro de 0xDC40
L_948A:
	jp c,trepador_sigue		;948a   ; trepador_sigue: Despues de moverse
trepador_izq_esq_gira_2:		; Gira hacia abajo [b03:B061]
	ld (iy+007h),003h		;948d
L_9491:
	ld (iy+017h),000h		;9491
L_9495:
	jp trepador_sigue		;9495   ; trepador_sigue: Despues de moverse
trepador_arriba:		; Direccion 2: sube por la pared; al acabarse gira a un lado [b03:B06C]
	cp 002h		;9498
L_949A:
	jp nz,trepador_abajo		;949a   ; trepador_abajo: Direccion 3
L_949D:
	call curva_paso		;949d   ; curva_paso: HL = el punto de la curva +9
L_94A0:
	ld b,(hl)			;94a0
L_94A1:
	ld a,(iy+00ah)		;94a1
L_94A4:
	sub b			;94a4
L_94A5:
	ld (iy+00ah),a		;94a5
L_94A8:
	ld a,(iy+00dh)		;94a8
L_94AB:
	sub b			;94ab
L_94AC:
	jr c,L_94B3		;94ac
L_94AE:
	ld (iy+00dh),a		;94ae
L_94B1:
	jr trepador_arriba_mira		;94b1
L_94B3:
	and 007h		;94b3
L_94B5:
	ld (iy+00dh),a		;94b5
L_94B8:
	inc (iy+00ch)		;94b8
trepador_arriba_mira:		; El 5 o el 0x15 [b03:B08F]
	ld a,(iy+003h)		;94bb
L_94BE:
	and a			;94be
L_94BF:
	jr nz,trepador_arriba_dentro		;94bf
L_94C1:
	ld bc,00001h		;94c1
L_94C4:
	call casilla_enemigo		;94c4   ; casilla_enemigo: La casilla del mapa en
L_94C7:
	jr nc,trepador_arriba_gira		;94c7
L_94C9:
	ld a,(iy+00bh)		;94c9
L_94CC:
	add a,001h		;94cc
L_94CE:
	and 007h		;94ce
L_94D0:
	cp 005h		;94d0
L_94D2:
	jr c,trepador_arriba_borde		;94d2
	inc hl			;94d4
trepador_arriba_borde:		; Casilla y tiros del borde [b03:B0A9]
	inc hl			;94d5
L_94D6:
	ld a,(hl)			;94d6
L_94D7:
	cp 050h		;94d7
L_94D9:
	jr nc,trepador_arriba_gira		;94d9
L_94DB:
	ld bc,0000ch		;94db
L_94DE:
	call tiro_en		;94de   ; tiro_en: Algun tiro de 0xDC40
L_94E1:
	jr c,trepador_arriba_esquina		;94e1
trepador_arriba_gira:		; Gira a la derecha (1) [b03:B0B7]
	ld (iy+017h),002h		;94e3
L_94E7:
	ld (iy+007h),001h		;94e7
L_94EB:
	jp trepador_sigue		;94eb   ; trepador_sigue: Despues de moverse
trepador_arriba_dentro:		; El 0x15 [b03:B0C2]
	ld bc,0000fh		;94ee
L_94F1:
	call casilla_enemigo		;94f1   ; casilla_enemigo: La casilla del mapa en
L_94F4:
	jr nc,trepador_arriba_dentro_gira		;94f4
L_94F6:
	ld a,(iy+00bh)		;94f6
L_94F9:
	add a,00fh		;94f9
L_94FB:
	and 007h		;94fb
L_94FD:
	cp 003h		;94fd
L_94FF:
	jr nc,trepador_arriba_dentro_borde		;94ff
	dec hl			;9501
trepador_arriba_dentro_borde:		; Casilla y tiros [b03:B0D6]
	dec hl			;9502
L_9503:
	ld a,(hl)			;9503
L_9504:
	cp 050h		;9504
L_9506:
	jr nc,trepador_arriba_dentro_gira		;9506
L_9508:
	ld bc,00001h		;9508
L_950B:
	call tiro_en		;950b   ; tiro_en: Algun tiro de 0xDC40
L_950E:
	jr c,trepador_arriba_esquina		;950e
trepador_arriba_dentro_gira:		; Gira a la izquierda (0) [b03:B0E4]
	ld (iy+017h),002h		;9510
L_9514:
	ld (iy+007h),000h		;9514
L_9518:
	jp trepador_sigue		;9518   ; trepador_sigue: Despues de moverse
trepador_arriba_esquina:		; En la esquina [b03:B0EF]
	ld a,(iy+017h)		;951b
L_951E:
	and a			;951e
L_951F:
	jr nz,trepador_arriba_esq_3		;951f
L_9521:
	ld bc,00110h		;9521
L_9524:
	call casilla_enemigo		;9524   ; casilla_enemigo: La casilla del mapa en
L_9527:
	jp nc,trepador_sigue		;9527   ; trepador_sigue: Despues de moverse
L_952A:
	ld de,00020h		;952a
L_952D:
	ld a,(iy+00dh)		;952d
L_9530:
	add a,001h		;9530
L_9532:
	and 007h		;9532
L_9534:
	cp 001h		;9534
L_9536:
	jr nc,trepador_arriba_esq_mira		;9536
L_9538:
	add hl,de			;9538
trepador_arriba_esq_mira:		; Casilla y tiros [b03:B10D]
	add hl,de			;9539
L_953A:
	ld a,(hl)			;953a
L_953B:
	cp 050h		;953b
L_953D:
	jp nc,trepador_sigue		;953d   ; trepador_sigue: Despues de moverse
L_9540:
	ld bc,00f10h		;9540
L_9543:
	call tiro_en		;9543   ; tiro_en: Algun tiro de 0xDC40
L_9546:
	jp nc,trepador_sigue		;9546   ; trepador_sigue: Despues de moverse
L_9549:
	ld a,(iy+00dh)		;9549
L_954C:
	and a			;954c
L_954D:
	jr nz,L_9550		;954d
L_954F:
	add hl,de			;954f
L_9550:
	ld a,(hl)			;9550
L_9551:
	cp 050h		;9551
L_9553:
	jr nc,trepador_arriba_esq_gira		;9553
L_9555:
	ld bc,01010h		;9555
L_9558:
	call tiro_en		;9558   ; tiro_en: Algun tiro de 0xDC40
L_955B:
	jp c,trepador_sigue		;955b   ; trepador_sigue: Despues de moverse
trepador_arriba_esq_gira:		; Gira a la derecha [b03:B132]
	ld (iy+007h),001h		;955e
L_9562:
	ld (iy+017h),003h		;9562
L_9566:
	jp trepador_sigue		;9566   ; trepador_sigue: Despues de moverse
trepador_arriba_esq_3:		; La esquina del 0x15 [b03:B13D]
	ld bc,00100h		;9569
L_956C:
	call casilla_enemigo		;956c   ; casilla_enemigo: La casilla del mapa en
L_956F:
	jp nc,trepador_sigue		;956f   ; trepador_sigue: Despues de moverse
L_9572:
	ld de,00020h		;9572
L_9575:
	ld a,(iy+00dh)		;9575
L_9578:
	add a,001h		;9578
L_957A:
	and 007h		;957a
L_957C:
	cp 002h		;957c
L_957E:
	jr c,trepador_arriba_esq_3_mira		;957e
L_9580:
	add hl,de			;9580
trepador_arriba_esq_3_mira:		; Casilla y tiros [b03:B155]
	add hl,de			;9581
L_9582:
	ld a,(hl)			;9582
L_9583:
	cp 050h		;9583
L_9585:
	jp nc,trepador_sigue		;9585   ; trepador_sigue: Despues de moverse
L_9588:
	ld bc,00f00h		;9588
L_958B:
	call tiro_en		;958b   ; tiro_en: Algun tiro de 0xDC40
L_958E:
	jp nc,trepador_sigue		;958e   ; trepador_sigue: Despues de moverse
L_9591:
	ld a,(iy+00dh)		;9591
L_9594:
	cp 002h		;9594
L_9596:
	jr nc,L_9599		;9596
L_9598:
	add hl,de			;9598
L_9599:
	ld a,(hl)			;9599
L_959A:
	cp 050h		;959a
L_959C:
	jr nc,trepador_arriba_esq_gira_2		;959c
L_959E:
	ld bc,01000h		;959e
L_95A1:
	call tiro_en		;95a1   ; tiro_en: Algun tiro de 0xDC40
L_95A4:
	jp c,trepador_sigue		;95a4   ; trepador_sigue: Despues de moverse
trepador_arriba_esq_gira_2:		; Gira a la izquierda [b03:B17B]
	ld (iy+007h),000h		;95a7
L_95AB:
	ld (iy+017h),003h		;95ab
L_95AF:
	jp trepador_sigue		;95af   ; trepador_sigue: Despues de moverse
trepador_abajo:		; Direccion 3: baja por la pared; al acabarse gira a un lado [b03:B186]
	call curva_paso		;95b2   ; curva_paso: HL = el punto de la curva +9
L_95B5:
	ld a,(hl)			;95b5
L_95B6:
	add a,(iy+00ah)		;95b6
L_95B9:
	ld (iy+00ah),a		;95b9
L_95BC:
	ld a,(hl)			;95bc
L_95BD:
	add a,(iy+00dh)		;95bd
L_95C0:
	ld (iy+00dh),a		;95c0
L_95C3:
	cp 008h		;95c3
L_95C5:
	jr c,L_95CF		;95c5
L_95C7:
	and 007h		;95c7
L_95C9:
	ld (iy+00dh),a		;95c9
L_95CC:
	dec (iy+00ch)		;95cc
L_95CF:
	ld a,(iy+003h)		;95cf
L_95D2:
	and a			;95d2
L_95D3:
	jr nz,trepador_abajo_dentro		;95d3
L_95D5:
	ld bc,0100fh		;95d5
L_95D8:
	call casilla_enemigo		;95d8   ; casilla_enemigo: La casilla del mapa en
L_95DB:
	jr nc,L_95F7		;95db
L_95DD:
	ld a,(iy+00bh)		;95dd
L_95E0:
	add a,00fh		;95e0
L_95E2:
	and 007h		;95e2
L_95E4:
	cp 003h		;95e4
L_95E6:
	jr nc,L_95E9		;95e6
	dec hl			;95e8
L_95E9:
	dec hl			;95e9
L_95EA:
	ld a,(hl)			;95ea
L_95EB:
	cp 050h		;95eb
L_95ED:
	jr nc,L_95F7		;95ed
L_95EF:
	ld bc,01004h		;95ef
L_95F2:
	call tiro_en		;95f2   ; tiro_en: Algun tiro de 0xDC40
L_95F5:
	jr c,trepador_abajo_esquina		;95f5
L_95F7:
	ld (iy+017h),003h		;95f7
L_95FB:
	ld (iy+007h),000h		;95fb
L_95FF:
	jp trepador_sigue		;95ff   ; trepador_sigue: Despues de moverse
trepador_abajo_dentro:		; El 0x15: gira a la derecha [b03:B1D6]
	ld bc,01001h		;9602
L_9605:
	call casilla_enemigo		;9605   ; casilla_enemigo: La casilla del mapa en
L_9608:
	jr nc,L_9624		;9608
L_960A:
	ld a,(iy+00bh)		;960a
L_960D:
	add a,001h		;960d
L_960F:
	and 007h		;960f
L_9611:
	cp 005h		;9611
L_9613:
	jr c,L_9616		;9613
	inc hl			;9615
L_9616:
	inc hl			;9616
L_9617:
	ld a,(hl)			;9617
L_9618:
	cp 050h		;9618
L_961A:
	jr nc,L_9624		;961a
L_961C:
	ld bc,0100ch		;961c
L_961F:
	call tiro_en		;961f   ; tiro_en: Algun tiro de 0xDC40
L_9622:
	jr c,trepador_abajo_esquina		;9622
L_9624:
	ld (iy+017h),003h		;9624
L_9628:
	ld (iy+007h),001h		;9628
L_962C:
	jp trepador_sigue		;962c   ; trepador_sigue: Despues de moverse
trepador_abajo_esquina:		; En la esquina [b03:B203]
	ld a,(iy+017h)		;962f
L_9632:
	and a			;9632
L_9633:
	jr nz,L_9679		;9633
L_9635:
	ld bc,01010h		;9635
L_9638:
	call casilla_enemigo		;9638   ; casilla_enemigo: La casilla del mapa en
L_963B:
	jp nc,trepador_sigue		;963b   ; trepador_sigue: Despues de moverse
L_963E:
	ld bc,0ffe0h		;963e
L_9641:
	ld a,(iy+00dh)		;9641
L_9644:
	ld d,a			;9644
L_9645:
	cp 007h		;9645
L_9647:
	jr nc,L_964A		;9647
L_9649:
	add hl,bc			;9649
L_964A:
	add hl,bc			;964a
L_964B:
	ld a,(hl)			;964b
L_964C:
	cp 050h		;964c
L_964E:
	jr nc,trepador_sigue		;964e
L_9650:
	ld bc,00110h		;9650
L_9653:
	call tiro_en		;9653   ; tiro_en: Algun tiro de 0xDC40
L_9656:
	jr nc,trepador_sigue		;9656
L_9658:
	ld a,d			;9658
L_9659:
	cp 007h		;9659
L_965B:
	jr nz,L_9661		;965b
L_965D:
	ld bc,0ffe0h		;965d
L_9660:
	add hl,bc			;9660
L_9661:
	ld a,(hl)			;9661
L_9662:
	cp 050h		;9662
L_9664:
	jr nc,L_966F		;9664
	ld bc,00010h		;9666
	call tiro_en		;9669   ; tiro_en: Algun tiro de 0xDC40
	jp c,trepador_sigue		;966c   ; trepador_sigue: Despues de moverse
L_966F:
	ld (iy+007h),001h		;966f
L_9673:
	ld (iy+017h),002h		;9673
L_9677:
	jr trepador_sigue		;9677
L_9679:
	ld bc,01000h		;9679
L_967C:
	call casilla_enemigo		;967c   ; casilla_enemigo: La casilla del mapa en
L_967F:
	jp nc,trepador_sigue		;967f   ; trepador_sigue: Despues de moverse
L_9682:
	ld bc,0ffe0h		;9682
L_9685:
	ld a,(iy+00dh)		;9685
L_9688:
	ld d,a			;9688
L_9689:
	cp 007h		;9689
L_968B:
	jr nc,L_968E		;968b
L_968D:
	add hl,bc			;968d
L_968E:
	add hl,bc			;968e
L_968F:
	ld a,(hl)			;968f
L_9690:
	cp 050h		;9690
L_9692:
	jr nc,trepador_sigue		;9692
L_9694:
	ld bc,00100h		;9694
L_9697:
	call tiro_en		;9697   ; tiro_en: Algun tiro de 0xDC40
L_969A:
	jr nc,trepador_sigue		;969a
L_969C:
	ld a,d			;969c
L_969D:
	cp 007h		;969d
L_969F:
	jr nz,L_96A5		;969f
L_96A1:
	ld bc,0ffe0h		;96a1
L_96A4:
	add hl,bc			;96a4
L_96A5:
	ld a,(hl)			;96a5
L_96A6:
	cp 050h		;96a6
L_96A8:
	jr nc,L_96B2		;96a8
	ld bc,00000h		;96aa
	call tiro_en		;96ad   ; tiro_en: Algun tiro de 0xDC40
	jr c,trepador_sigue		;96b0
L_96B2:
	ld (iy+007h),000h		;96b2
L_96B6:
	ld (iy+017h),002h		;96b6
trepador_sigue:		; Despues de moverse: si sale de la vista, deja el hueco y espera (estado 3); si no, su dibujo [b03:B28E]
	ld a,(iy+005h)		;96ba
L_96BD:
	cp 003h		;96bd
L_96BF:
	jr z,trepador_vuelve		;96bf
L_96C1:
	ld (iy+005h),002h		;96c1
L_96C5:
	call sigue_en_vista		;96c5   ; sigue_en_vista: Sigue en la vista
L_96C8:
	jr nc,trepador_dibujo		;96c8
L_96CA:
	ld a,(iy+004h)		;96ca
L_96CD:
	ld (iy+01eh),a		;96cd
L_96D0:
	ld (iy+005h),003h		;96d0
L_96D4:
	call borra_hueco_jefe		;96d4   ; borra_hueco_jefe: Borra el hueco del jefe del numero de IY
L_96D7:
	ret			;96d7
trepador_vuelve:		; Estado 3: al volver a la vista, a nacer [b03:B2AC]
	call entra_en_vista		;96d8   ; entra_en_vista: El enemigo esta en las 25 filas que se ven
L_96DB:
	ret c			;96db
L_96DC:
	ld (iy+005h),000h		;96dc
L_96E0:
	ret			;96e0
trepador_dibujo:		; Dibujo: base + el de su direccion (0x9710 el 5, 0x9714 el 0x15) + el paso [b03:B2B5]
	ld a,(iy+004h)		;96e1
L_96E4:
	cp 005h		;96e4
L_96E6:
	jr nz,L_96ED		;96e6
L_96E8:
	ld hl,09710h		;96e8
L_96EB:
	jr L_96F0		;96eb
L_96ED:
	ld hl,09714h		;96ed
L_96F0:
	ld a,(iy+007h)		;96f0
L_96F3:
	add a,l			;96f3
L_96F4:
	jr nc,L_96F7		;96f4
	inc h			;96f6
L_96F7:
	ld l,a			;96f7
L_96F8:
	ld a,(hl)			;96f8
L_96F9:
	ld b,(iy+00eh)		;96f9
L_96FC:
	add a,b			;96fc
L_96FD:
	ld b,a			;96fd
L_96FE:
	ld a,(0bd93h)		;96fe
L_9701:
	and 010h		;9701
L_9703:
	rrca			;9703
L_9704:
	add a,b			;9704
L_9705:
	ld (iy+002h),a		;9705
L_9708:
	add a,004h		;9708
L_970A:
	ld (iy+012h),a		;970a
L_970D:
	jp sprite_en_sitio		;970d   ; sprite_en_sitio: El sprite

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9710..0x9718  (8 bytes)
DATA_9710:
	defb 000h,020h,030h,010h,020h,000h,030h,010h	; 9710  . 0. .0.

; ======================================================================
; CODIGO 0x9718..0x9867  (335 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== Aturdidos y marcas =====
; ----------------------------------------------------------------------
aturdido:		; Tipo 0x11, el enemigo aturdido: cuatro pasos de 12 cuadros (dibujos 0x74-0x80) y luego decide que sale [b03:B2EC]
	ld a,(iy+005h)		;9718
L_971B:
	and a			;971b
L_971C:
	jr nz,aturdido_paso		;971c
L_971E:
	inc (iy+005h)		;971e
L_9721:
	ld (iy+006h),00ch		;9721
L_9725:
	ld (iy+009h),00ch		;9725
L_9729:
	ld (iy+002h),074h		;9729
L_972D:
	ld (iy+012h),078h		;972d
L_9731:
	call L_902E		;9731
aturdido_paso:		; Cada 12 cuadros, el dibujo siguiente [b03:B308]
	cp 004h		;9734
L_9736:
	jr nc,aturdido_fin		;9736
L_9738:
	dec (iy+006h)		;9738
L_973B:
	jr nz,L_9751		;973b
L_973D:
	ld a,(iy+009h)		;973d
L_9740:
	ld (iy+006h),a		;9740
L_9743:
	ld a,(iy+002h)		;9743
L_9746:
	add a,004h		;9746
L_9748:
	ld (iy+002h),a		;9748
L_974B:
	ld (iy+012h),a		;974b
entrada_nace:		; Estado 1 [b03:BF51]
	inc (iy+005h)		;974e
L_9751:
	ld a,(iy+005h)		;9751
L_9754:
	cp 004h		;9754
L_9756:
	jr nc,aturdido_fin		;9756
aturdido_sprite:		; Un sprite solo, en su sitio [b03:B32C]
	ld a,(iy+00ah)		;9758
L_975B:
	ld (iy+000h),a		;975b
L_975E:
	ld a,(iy+00bh)		;975e
L_9761:
	ld (iy+001h),a		;9761
L_9764:
	ld (iy+010h),0ech		;9764
L_9768:
	jp a_su_hueco		;9768   ; a_su_hueco: Copia Y, X, dibujo, color y tipo
aturdido_fin:		; Al cuarto paso: el 0 y el 6 vuelven a su hueco (0x8622); los demas, a veces, sueltan una marca [b03:B33F]
	cp 004h		;976b
L_976D:
	jr nz,marca_vida		;976d
L_976F:
	ld a,(iy+01eh)		;976f
L_9772:
	and a			;9772
L_9773:
	jp z,enemigo_a_jefe		;9773   ; enemigo_a_jefe: Copia el enemigo IY
L_9776:
	cp 006h		;9776
L_9778:
	jp z,enemigo_a_jefe		;9778   ; enemigo_a_jefe: Copia el enemigo IY
L_977B:
	ld a,(0bc13h)		;977b   ; una marca (1 de 8) si es la primera vuelta, no es la fase 0x32 y hace mas de 10 segundos de la ultima (0xBD44)
L_977E:
	and a			;977e
L_977F:
	jr nz,se_deshace		;977f
L_9781:
	ld a,(0bc10h)		;9781   ; 0xBC10 fase (0-0x33)
L_9784:
	cp 032h		;9784
L_9786:
	jr z,se_deshace		;9786
L_9788:
	ld a,(0bd44h)		;9788   ; 0xBD44 segundos desde la ultima cosa o marca
L_978B:
	cp 00bh		;978b
L_978D:
	jr c,se_deshace		;978d
	ld a,r		;978f
	and 007h		;9791
	cp 007h		;9793
	jr z,marca		;9795
se_deshace:		; Si no: tipo 0x16 (desaparece y revive mas tarde, b03:B578) y suelta el hueco [b03:B36B]
	ld (iy+004h),016h		;9797
L_979B:
	ld (iy+005h),000h		;979b
L_979F:
	call borra_hueco_jefe		;979f   ; borra_hueco_jefe: Borra el hueco del jefe del numero de IY
L_97A2:
	ret			;97a2
marca:		; La marca: una de las cuatro (0xBD93 & 3), dibujo 0x60 + 4n, 2 x 60 cuadros de vida; la proxima cosa 10 segundos mas tarde [b03:B377]
	xor a			;97a3
	ld (0bd44h),a		;97a4   ; 0xBD44 segundos desde la ultima cosa o marca
	ld a,(0bd43h)		;97a7   ; 0xBD43 segundos para la cosa siguiente (al azar)
	add a,00ah		;97aa
	ld (0bd43h),a		;97ac   ; 0xBD43 segundos para la cosa siguiente (al azar)
	ld (iy+005h),005h		;97af
	ld a,(0bd93h)		;97b3
	and 003h		;97b6
	ld (iy+00eh),a		;97b8
	rlca			;97bb
	rlca			;97bc
	add a,060h		;97bd
	ld (iy+002h),a		;97bf
	ld (iy+006h),03ch		;97c2
	ld (iy+009h),002h		;97c6
	ld (iy+010h),0ech		;97ca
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
	dec (iy+006h)		;97de
	jr nz,marca_coger		;97e1
	ld (iy+006h),03ch		;97e3
	dec (iy+009h)		;97e7
	jr z,se_deshace		;97ea
marca_coger:		; La coge el jugador (o el 2)? 0x980C [b03:B3C0]
	call coge_marca		;97ec   ; coge_marca: El jugador IX a menos de 8 puntos
	jr c,se_deshace		;97ef
	ld a,(0bc09h)		;97f1   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	and a			;97f4
	jr z,marca_vista		;97f5
	push ix		;97f7
	ld ix,0dc20h		;97f9   ; 0xDC20 jugador 2
	call coge_marca		;97fd   ; coge_marca: El jugador IX a menos de 8 puntos
	pop ix		;9800
	jr c,se_deshace		;9802
marca_vista:		; Si sale de la vista, se pierde [b03:B3D8]
	call sigue_en_vista		;9804   ; sigue_en_vista: Sigue en la vista
	jr c,se_deshace		;9807
	jp aturdido_sprite		;9809   ; aturdido_sprite: Un sprite solo, en su sitio
coge_marca:		; El jugador IX a menos de 8 puntos: 200 puntos y la marca a 1 (0xBC26 + n); con las cuatro, a la fase de bonificacion [b03:B3E0]
	ld a,(ix+000h)		;980c
	ld b,(iy+00ah)		;980f
	sub b			;9812
	cp 0f8h		;9813
	jr nc,L_981B		;9815
	cp 008h		;9817
	jr nc,L_9865		;9819
L_981B:
	ld a,(ix+001h)		;981b
	ld b,(iy+00bh)		;981e
	sub b			;9821
	cp 0f8h		;9822
	jr nc,L_982A		;9824
	cp 008h		;9826
	jr nc,L_9865		;9828
L_982A:
	ld a,002h		;982a
	call 05b2ch		;982c   ; suma_centenas: Suma A (juego)
jefe_c_paso:		; Paso de la curva [b15:774F]
	ld a,(iy+00eh)		;982f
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
	jr nz,L_9863		;9845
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
L_9863:
	scf			;9863
	ret			;9864
L_9865:
	and a			;9865
	ret			;9866

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9867..0x9997  (304 bytes)
DATA_9867:
	defb 0fdh,07eh,005h,0a7h,020h,07ah,0fdh,036h,00bh,0ffh,0fdh,036h,001h,0ffh,03ah,009h	; 9867  .~.. z.6...6..:.
	defb 0bch,0a7h,020h,015h	; 9877
cosa_altura:		; A la altura del jugador 1 [b03:B44F]
	defb 0ddh,07eh,000h,0feh,070h,038h,004h,0d6h,033h,018h,002h,0c6h,030h,0fdh,077h,00ah	; 987b  .~..p8..3...0.w.
	defb 0ddh,07eh,001h,018h,019h	; 988b
cosa_j2:		; En 2P, a veces la del jugador 2 [b03:B464]
	defb 0edh,05fh,0e6h,004h,020h,0e5h,0ddh,07eh,020h,0feh,070h,038h,004h,0d6h,020h,018h	; 9890  ._.. ..~ .p8.. .
	defb 002h,0c6h,020h,0fdh,077h,00ah,0ddh,07eh,021h	; 98a0  .. .w..~!
cosa_lado:		; Si el jugador esta a la izquierda, sale por la derecha (+7 = 0) y al reves [b03:B47D]
	defb 0feh,080h,030h,006h,0fdh,036h,007h,000h,018h,004h,0fdh,036h,007h,0ffh,0fdh,034h	; 98a9  ..0..6.....6...4
	defb 005h,0fdh,036h,006h,002h,0fdh,036h,009h,002h,03ah,041h,0bdh,03ch,0e6h,003h,032h	; 98b9  ..6...6..:A.<..2
	defb 041h,0bdh,0fdh,077h,00eh,047h,007h,007h,0c6h,060h,0fdh,077h,002h,078h,0e6h,001h	; 98c9  A..w.G...`.w.x..
	defb 028h,004h,03eh,007h,018h,002h,03eh,00ch,0cdh,097h,099h,0fdh,07eh,005h,0feh,001h	; 98d9  (.>...>.....~...
	defb 0c2h,07eh,099h,0fdh,035h,006h,020h,063h,0fdh,07eh,009h,0fdh,077h,006h,0fdh,07eh	; 98e9  .~..5. c.~..w..~
	defb 008h,021h,07fh,099h,085h,030h,001h,024h,06fh,0fdh,07eh,00ch,0a7h,07eh,020h,005h	; 98f9  .!...0.$o.~..~ .
	defb 0fdh,086h,00ah,018h,005h,047h,0fdh,07eh,00ah,090h,0fdh,077h,00ah,0fdh,07eh,007h	; 9909  .....G.~...w..~.
	defb 0a7h,020h,010h,0fdh,035h,00bh,0fdh,07eh,00bh,0fdh,077h,001h,0feh,004h,0dah,013h	; 9919  . ..5..~..w.....
	defb 086h,018h,012h,0fdh,034h,00bh,0fdh,07eh,00bh,0fdh,077h,001h,0feh,0ffh,028h,005h	; 9929  ....4..~..w...(.
	defb 0feh,0f8h,0d2h,013h,086h	; 9939
ola_paso:		; Paso de la ola; a los 24, cambia de sentido (+0x0C) [b03:B512]
	defb 0fdh,07eh,008h,03ch,0fdh,077h,008h,0feh,018h,038h,00bh,0fdh,07eh,00ch,02fh,0fdh	; 993e  .~.<.w...8..~./.
	defb 077h,00ch,0fdh,036h,008h,000h,0fdh,07eh,00ah,0fdh,077h,000h,0feh,0d8h,0d2h,013h	; 994e  w..6...~..w.....
	defb 086h,0feh,010h,0dah,013h,086h,0cdh,00ch,098h,0dah,013h,086h,03ah,009h,0bch,0a7h	; 995e  ............:...
	defb 028h,00eh,0ddh,0e5h,0ddh,021h,020h,0dch,0cdh,00ch,098h,0ddh,0e1h,0dah,013h,086h	; 996e  (....! .........
marca_hecha:		; Listo [b03:B552]
	defb 0c9h,002h,001h,001h,001h,001h,001h,000h,001h,000h,001h,000h,000h,000h,000h,0ffh	; 997e  ................
	defb 000h,0ffh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0feh	; 998e  .........

; ======================================================================
; CODIGO 0x9997..0x9c04  (621 bytes)
; ======================================================================


color_hueco:		; El color A en las 16 lineas del sprite del hueco IY (tabla 0xF8xx) [b03:B56B]
	push af			;9997
L_9998:
	push iy		;9998
L_999A:
	pop hl			;999a
L_999B:
	ld h,0f8h		;999b
L_999D:
	ld bc,00010h		;999d
L_99A0:
	pop af			;99a0
L_99A1:
	jp 05cddh		;99a1

; ----------------------------------------------------------------------
; ===== Los que reviven =====
; ----------------------------------------------------------------------
revive:		; Tipo 0x16: el enemigo deshecho. Espera 7 x 60 cuadros (el 6 no), vuelve a salir parpadeando 64 cuadros (sonido 8) y es otra vez su tipo (+0x1E) [b03:B578]
	ld a,(iy+005h)		;99a4
L_99A7:
	and a			;99a7
L_99A8:
	jr nz,revive_espera		;99a8
L_99AA:
	ld (iy+006h),03ch		;99aa
L_99AE:
	ld (iy+009h),000h		;99ae
L_99B2:
	ld (iy+008h),03ch		;99b2
L_99B6:
	inc (iy+005h)		;99b6
L_99B9:
	ld a,(iy+01eh)		;99b9
L_99BC:
	cp 006h		;99bc
L_99BE:
	ret nz			;99be
L_99BF:
	inc (iy+005h)		;99bf
L_99C2:
	ret			;99c2
revive_espera:		; Estado 1: la espera [b03:B597]
	cp 001h		;99c3
L_99C5:
	jr nz,revive_sale		;99c5
L_99C7:
	dec (iy+006h)		;99c7
L_99CA:
	ret nz			;99ca
L_99CB:
	ld a,(iy+008h)		;99cb
L_99CE:
	ld (iy+006h),a		;99ce
L_99D1:
	inc (iy+009h)		;99d1
L_99D4:
	ld a,(iy+009h)		;99d4
L_99D7:
	cp 007h		;99d7
L_99D9:
	ret c			;99d9
	inc (iy+005h)		;99da
	ld a,(iy+005h)		;99dd
revive_sale:		; Estado 2: al entrar en la vista sale (estado 3) [b03:B5B4]
	cp 002h		;99e0
L_99E2:
	jr nz,revive_parpadea		;99e2
L_99E4:
	call entra_en_vista		;99e4   ; entra_en_vista: El enemigo esta en las 25 filas que se ven
L_99E7:
	jr nc,L_99EE		;99e7
	ld (iy+005h),002h		;99e9
	ret			;99ed
L_99EE:
	ld (iy+005h),003h		;99ee
L_99F2:
	ld (iy+006h),060h		;99f2
L_99F6:
	call dibujo_de_tipo		;99f6   ; dibujo_de_tipo: El dibujo base del tipo
L_99F9:
	ld a,008h		;99f9
L_99FB:
	call 057b4h		;99fb   ; pide_sonido: Efecto A (juego)
L_99FE:
	jp sprite_en_sitio		;99fe   ; sprite_en_sitio: El sprite
revive_parpadea:		; Estado 3: parpadea (0xBD90); si sale de la vista, espera otra vez [b03:B5D5]
	cp 003h		;9a01
L_9A03:
	jr nz,L_9A31		;9a03
L_9A05:
	call sigue_en_vista		;9a05   ; sigue_en_vista: Sigue en la vista
L_9A08:
	jr nc,L_9A11		;9a08
	ld (iy+005h),002h		;9a0a
	jp borra_hueco_jefe		;9a0e   ; borra_hueco_jefe: Borra el hueco del jefe del numero de IY
L_9A11:
	dec (iy+006h)		;9a11
L_9A14:
	jr z,revive_hecho		;9a14
L_9A16:
	ld a,(0bd90h)		;9a16   ; 0xBD90 contador de cuadros 0
L_9A19:
	and 008h		;9a19
L_9A1B:
	rrca			;9a1b
L_9A1C:
	add a,(iy+00eh)		;9a1c
L_9A1F:
	ld (iy+002h),a		;9a1f
L_9A22:
	ld (iy+012h),a		;9a22
L_9A25:
	jp sprite_en_sitio		;9a25   ; sprite_en_sitio: El sprite
revive_hecho:		; Se acabo el parpadeo [b03:B5FC]
	inc (iy+005h)		;9a28
L_9A2B:
	call borra_hueco_jefe		;9a2b   ; borra_hueco_jefe: Borra el hueco del jefe del numero de IY
L_9A2E:
	ld a,(iy+005h)		;9a2e
L_9A31:
	ld a,(iy+01eh)		;9a31
L_9A34:
	ld (iy+004h),a		;9a34
L_9A37:
	ld (iy+005h),000h		;9a37
L_9A3B:
	ld (iy+008h),000h		;9a3b
L_9A3F:
	call borra_hueco_jefe		;9a3f   ; borra_hueco_jefe: Borra el hueco del jefe del numero de IY
L_9A42:
	ret			;9a42

; ----------------------------------------------------------------------
; ===== Choques con los jugadores =====
; ===== Los que disparan =====
; ----------------------------------------------------------------------
dispara:		; Los tipos 7, 0x0C, 0x0D, 0x13, 5 (y el 0x10 cuando persigue) disparan si tienen delante a un jugador (0x9A78) [b03:B613]
	ld a,(iy+004h)		;9a43
L_9A46:
	cp 007h		;9a46   ; los que disparan: 7, 0x0C, 0x0D, 0x10 (si persigue), 0x13 y 5
L_9A48:
	jr z,dispara_jugadores		;9a48
L_9A4A:
	cp 00ch		;9a4a
L_9A4C:
	jr z,dispara_jugadores		;9a4c
L_9A4E:
	cp 00dh		;9a4e
L_9A50:
	jr z,dispara_jugadores		;9a50
L_9A52:
	cp 010h		;9a52
L_9A54:
	jr z,dispara_10		;9a54
L_9A56:
	cp 013h		;9a56
L_9A58:
	jr z,dispara_jugadores		;9a58
L_9A5A:
	cp 005h		;9a5a
L_9A5C:
	jr z,dispara_jugadores		;9a5c
L_9A5E:
	ret			;9a5e
dispara_10:		; El 0x10 solo cuando persigue [b03:B62F]
	ld a,(iy+008h)		;9a5f
L_9A62:
	and a			;9a62
L_9A63:
	ret z			;9a63
dispara_jugadores:		; Al jugador 1 y, en 2P, al 2 [b03:B634]
	call tiene_delante		;9a64   ; tiene_delante: El jugador IX a menos de 24 puntos en Y y por delante en X
L_9A67:
	ld a,(0bc09h)		;9a67   ; 0xBC09 modo: 0 = 1P, 1 = 2P
L_9A6A:
	and a			;9a6a
L_9A6B:
	ret z			;9a6b
	push ix		;9a6c
	ld ix,0dc20h		;9a6e   ; 0xDC20 jugador 2
	call tiene_delante		;9a72   ; tiene_delante: El jugador IX a menos de 24 puntos en Y y por delante en X
	pop ix		;9a75
	ret			;9a77
tiene_delante:		; El jugador IX a menos de 24 puntos en Y y por delante en X: cada 0x60-0x9F cuadros al azar (+0x1D), una bala (0x9AE2) [b03:B648]
	ld a,(iy+004h)		;9a78
L_9A7B:
	cp 005h		;9a7b
L_9A7D:
	jr z,dispara_5		;9a7d
delante_x:		; De lado: por delante segun su direccion [b03:B64F]
	ld a,(iy+00ah)		;9a7f
L_9A82:
	ld b,(ix+00ah)		;9a82
L_9A85:
	sub b			;9a85
L_9A86:
	cp 018h		;9a86
L_9A88:
	jr c,a_disparar		;9a88
L_9A8A:
	cp 0e8h		;9a8a
L_9A8C:
	jr c,L_9AB2		;9a8c
L_9A8E:
	ld a,(iy+007h)		;9a8e
L_9A91:
	and a			;9a91
L_9A92:
	ld a,(iy+00bh)		;9a92
L_9A95:
	ld b,(ix+00bh)		;9a95
L_9A98:
	jr nz,L_9A9F		;9a98
L_9A9A:
	sub b			;9a9a
L_9A9B:
	jr c,L_9AB2		;9a9b
L_9A9D:
	jr a_disparar		;9a9d
L_9A9F:
	sub b			;9a9f
L_9AA0:
	jr nc,L_9AB2		;9aa0
a_disparar:		; Cuenta atras y dispara [b03:B672]
	dec (iy+01dh)		;9aa2
L_9AA5:
	ret nz			;9aa5
L_9AA6:
	ld a,r		;9aa6
L_9AA8:
	and 03fh		;9aa8
L_9AAA:
	add a,060h		;9aaa
L_9AAC:
	ld (iy+01dh),a		;9aac
L_9AAF:
	call bala		;9aaf   ; bala: Una bala
L_9AB2:
	ret			;9ab2
dispara_5:		; El 5 subiendo o bajando por la pared: mira en vertical [b03:B683]
	ld a,(iy+007h)		;9ab3
L_9AB6:
	cp 002h		;9ab6
L_9AB8:
	jr c,delante_x		;9ab8
L_9ABA:
	ld a,(iy+00bh)		;9aba
L_9ABD:
	ld b,(ix+00bh)		;9abd
L_9AC0:
	sub b			;9ac0
L_9AC1:
	cp 018h		;9ac1
L_9AC3:
	jr c,delante_y		;9ac3
L_9AC5:
	cp 0e8h		;9ac5
L_9AC7:
	jr c,L_9AB2		;9ac7
L_9AC9:
	jr delante_y		;9ac9
delante_y:		; Por delante en Y [b03:B69B]
	ld a,(iy+007h)		;9acb
L_9ACE:
	cp 002h		;9ace
L_9AD0:
	ld a,(iy+00ah)		;9ad0
L_9AD3:
	ld b,(ix+00ah)		;9ad3
L_9AD6:
	jr nz,L_9ADD		;9ad6
L_9AD8:
	sub b			;9ad8
L_9AD9:
	jr c,L_9AB2		;9ad9
	jr a_disparar		;9adb
L_9ADD:
	sub b			;9add
L_9ADE:
	jr nc,L_9AB2		;9ade
L_9AE0:
	jr a_disparar		;9ae0
bala:		; Una bala (tipo 0x17) en un hueco libre de 0xDCA0, desde el enemigo y en su direccion (la izquierda 0xFF pasa a 1) [b03:B6B2]
	push ix		;9ae2
L_9AE4:
	ld ix,0dca0h		;9ae4
L_9AE8:
	ld b,004h		;9ae8
L_9AEA:
	ld de,00010h		;9aea
L_9AED:
	ld a,(ix+004h)		;9aed
L_9AF0:
	and a			;9af0
L_9AF1:
	jr z,bala_nueva		;9af1
L_9AF3:
	add ix,de		;9af3
L_9AF5:
	djnz L_9AED		;9af5
	pop ix		;9af7
	scf			;9af9
	ret			;9afa
bala_nueva:		; Hueco libre: dibujo 0x70 [b03:B6CB]
	ld (ix+004h),017h		;9afb
L_9AFF:
	ld a,(iy+00ah)		;9aff
L_9B02:
	ld (ix+00ah),a		;9b02
L_9B05:
	ld a,(iy+00bh)		;9b05
L_9B08:
	ld (ix+00bh),a		;9b08
L_9B0B:
	ld a,(iy+00ch)		;9b0b
L_9B0E:
	ld (ix+00ch),a		;9b0e
L_9B11:
	ld a,(iy+00dh)		;9b11
L_9B14:
	ld (ix+00dh),a		;9b14
L_9B17:
	ld (ix+002h),070h		;9b17
L_9B1B:
	ld a,(iy+007h)		;9b1b
L_9B1E:
	cp 0ffh		;9b1e
L_9B20:
	jr z,bala_derecha		;9b20
L_9B22:
	ld (ix+007h),a		;9b22
L_9B25:
	jr L_9B2B		;9b25
bala_derecha:		; Direccion 1 [b03:B6F7]
	ld (ix+007h),001h		;9b27
L_9B2B:
	pop ix		;9b2b
L_9B2D:
	and a			;9b2d
L_9B2E:
	ret			;9b2e

; ----------------------------------------------------------------------
; ===== Las balas =====
; ----------------------------------------------------------------------
bala_vuela:		; Tipo 0x17: color 7; avanza un punto por cuadro de lado, o con la curva arriba y abajo; contra una pared o fuera de la vista se acaba [b03:B6FF]
	ld a,(iy+005h)		;9b2f
L_9B32:
	and a			;9b32
L_9B33:
	jr nz,L_9B45		;9b33
L_9B35:
	inc (iy+005h)		;9b35
L_9B38:
	ld (iy+006h),000h		;9b38
L_9B3C:
	ld (iy+009h),000h		;9b3c
L_9B40:
	ld a,007h		;9b40
L_9B42:
	call color_hueco		;9b42   ; color_hueco: El color A en las 16 lineas del sprite del hueco IY
L_9B45:
	ld a,(iy+007h)		;9b45
L_9B48:
	and a			;9b48
L_9B49:
	jr nz,bala_derecha_mueve		;9b49
L_9B4B:
	dec (iy+00bh)		;9b4b
L_9B4E:
	jr bala_choca		;9b4e
bala_derecha_mueve:		; A la derecha [b03:B720]
	cp 001h		;9b50
L_9B52:
	jr nz,bala_arriba		;9b52
L_9B54:
	inc (iy+00bh)		;9b54
L_9B57:
	jr bala_choca		;9b57
bala_arriba:		; Arriba [b03:B729]
	cp 002h		;9b59
L_9B5B:
	jr nz,L_9B7D		;9b5b
	call curva_paso		;9b5d   ; curva_paso: HL = el punto de la curva +9
	ld b,(hl)			;9b60
	ld a,(iy+00ah)		;9b61
	sub b			;9b64
	ld (iy+00ah),a		;9b65
	ld a,(iy+00dh)		;9b68
	sub b			;9b6b
	jr c,L_9B73		;9b6c
	ld (iy+00dh),a		;9b6e
	jr L_9B7B		;9b71
L_9B73:
	and 007h		;9b73
	ld (iy+00dh),a		;9b75
	inc (iy+00ch)		;9b78
L_9B7B:
	jr bala_choca		;9b7b
L_9B7D:
	call curva_paso		;9b7d   ; curva_paso: HL = el punto de la curva +9
L_9B80:
	ld a,(hl)			;9b80
L_9B81:
	add a,(iy+00ah)		;9b81
L_9B84:
	ld (iy+00ah),a		;9b84
L_9B87:
	ld a,(hl)			;9b87
L_9B88:
	add a,(iy+00dh)		;9b88
L_9B8B:
	ld (iy+00dh),a		;9b8b
L_9B8E:
	cp 008h		;9b8e
L_9B90:
	jr c,bala_choca		;9b90
L_9B92:
	and 007h		;9b92
L_9B94:
	ld (iy+00dh),a		;9b94
L_9B97:
	dec (iy+00ch)		;9b97
bala_choca:		; Pared o fuera: se va; si no, sprite y mira a los jugadores [b03:B76A]
	ld a,(iy+00bh)		;9b9a
L_9B9D:
	cp 0f8h		;9b9d
L_9B9F:
	jp nc,L_8613		;9b9f
L_9BA2:
	ld bc,00808h		;9ba2
L_9BA5:
	call casilla_enemigo		;9ba5   ; casilla_enemigo: La casilla del mapa en
L_9BA8:
	jp nc,L_8613		;9ba8
L_9BAB:
	call sigue_en_vista		;9bab   ; sigue_en_vista: Sigue en la vista
L_9BAE:
	jp c,L_8613		;9bae
L_9BB1:
	ld a,(iy+00ah)		;9bb1
L_9BB4:
	ld (iy+000h),a		;9bb4
L_9BB7:
	ld a,(iy+00bh)		;9bb7
L_9BBA:
	ld (iy+001h),a		;9bba
L_9BBD:
	call bala_contra_jugadores		;9bbd   ; bala_contra_jugadores: Le da a algun jugador?
L_9BC0:
	ret			;9bc0
bala_contra_jugadores:		; Le da a algun jugador? (0x9BDA) [b03:B791]
	push ix		;9bc1
L_9BC3:
	ld ix,0dc00h		;9bc3   ; 0xDC00 objetos-sprite (32 x 16 bytes)
L_9BC7:
	call bala_da		;9bc7   ; bala_da: A menos de 8 puntos del jugador IX
L_9BCA:
	ld a,(0bc09h)		;9bca   ; 0xBC09 modo: 0 = 1P, 1 = 2P
L_9BCD:
	and a			;9bcd
L_9BCE:
	jr z,L_9BD7		;9bce
	ld ix,0dc20h		;9bd0   ; 0xDC20 jugador 2
	call bala_da		;9bd4   ; bala_da: A menos de 8 puntos del jugador IX
L_9BD7:
	pop ix		;9bd7
L_9BD9:
	ret			;9bd9
bala_da:		; A menos de 8 puntos del jugador IX: muere [b03:B7AA]
	ld a,(ix+000h)		;9bda
L_9BDD:
	ld b,(iy+00ah)		;9bdd
L_9BE0:
	sub b			;9be0
L_9BE1:
	cp 0f8h		;9be1
L_9BE3:
	jr nc,L_9BE9		;9be3
L_9BE5:
	cp 008h		;9be5
L_9BE7:
	jr nc,L_9C03		;9be7
L_9BE9:
	ld a,(ix+001h)		;9be9
L_9BEC:
	ld b,(iy+00bh)		;9bec
L_9BEF:
	sub b			;9bef
L_9BF0:
	cp 0f8h		;9bf0
L_9BF2:
	jr nc,bala_mata		;9bf2
L_9BF4:
	cp 008h		;9bf4
L_9BF6:
	jr nc,L_9C03		;9bf6
bala_mata:		; El jugador muere (0xBD6B = 1), sonido 1 [b03:B7C8]
	ld a,001h		;9bf8
L_9BFA:
	ld (0bd6bh),a		;9bfa   ; 0xBD6B vida perdida o tiempo acabado
L_9BFD:
	ld a,001h		;9bfd
L_9BFF:
	call 057b4h		;9bff   ; pide_sonido: Efecto A (juego)
L_9C02:
	ret			;9c02
L_9C03:
	ret			;9c03

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9c04..0x9c05  (1 bytes)
DATA_9C04:
	defb 0c9h	; 9c04

; ======================================================================
; CODIGO 0x9c05..0x9e2e  (553 bytes)
; ======================================================================


enemigo_toca:		; El enemigo toca a algun jugador (0x9C24) y dispara (0x9A43) [b03:B7D5]
	push ix		;9c05
L_9C07:
	ld ix,0dc00h		;9c07   ; 0xDC00 objetos-sprite (32 x 16 bytes)
L_9C0B:
	call toca_jugador		;9c0b   ; toca_jugador: A menos de 8 puntos
L_9C0E:
	call dispara		;9c0e   ; dispara: Los tipos 7, 0x0C, 0x0D, 0x13, 5
L_9C11:
	ld a,(0bc09h)		;9c11   ; 0xBC09 modo: 0 = 1P, 1 = 2P
L_9C14:
	and a			;9c14
L_9C15:
	jr z,L_9C21		;9c15
	ld ix,0dc20h		;9c17   ; 0xDC20 jugador 2
	call toca_jugador		;9c1b   ; toca_jugador: A menos de 8 puntos
	call dispara		;9c1e   ; dispara: Los tipos 7, 0x0C, 0x0D, 0x13, 5
L_9C21:
	pop ix		;9c21
L_9C23:
	ret			;9c23
toca_jugador:		; A menos de 8 puntos (12 los andadores 0x10, 0x12, 0x13) del jugador IX: muere, sonido 1 [b03:B7F4]
	ld a,(iy+004h)		;9c24
L_9C27:
	cp 010h		;9c27
L_9C29:
	jr z,L_9C35		;9c29
L_9C2B:
	cp 012h		;9c2b
L_9C2D:
	jr z,L_9C35		;9c2d
L_9C2F:
	cp 013h		;9c2f
L_9C31:
	jr z,L_9C35		;9c31
L_9C33:
	jr L_9C3A		;9c33
L_9C35:
	ld de,0f40ch		;9c35
L_9C38:
	jr caja_mira		;9c38
L_9C3A:
	ld de,0f808h		;9c3a
caja_mira:		; Mira Y y X [b03:B80D]
	ld a,(ix+000h)		;9c3d
L_9C40:
	ld b,(iy+00ah)		;9c40
L_9C43:
	sub b			;9c43
L_9C44:
	cp d			;9c44
L_9C45:
	jr nc,L_9C4A		;9c45
L_9C47:
	cp e			;9c47
L_9C48:
	jr nc,L_9C62		;9c48
L_9C4A:
	ld a,(ix+001h)		;9c4a
L_9C4D:
	ld b,(iy+00bh)		;9c4d
L_9C50:
	sub b			;9c50
L_9C51:
	cp d			;9c51
L_9C52:
	jr nc,L_9C57		;9c52
L_9C54:
	cp e			;9c54
L_9C55:
	jr nc,L_9C62		;9c55
L_9C57:
	ld a,001h		;9c57
L_9C59:
	ld (0bd6bh),a		;9c59   ; 0xBD6B vida perdida o tiempo acabado
L_9C5C:
	ld a,001h		;9c5c
L_9C5E:
	call 057b4h		;9c5e   ; pide_sonido: Efecto A (juego)
L_9C61:
	ret			;9c61
L_9C62:
	ret			;9c62
L_9C63:
	push ix		;9c63
L_9C65:
	ld de,00010h		;9c65
L_9C68:
	ld b,006h		;9c68
L_9C6A:
	ld ix,0dc40h		;9c6a   ; 0xDC40 objetos del tablero
L_9C6E:
	push de			;9c6e
L_9C6F:
	push bc			;9c6f
L_9C70:
	call tiro_toca		;9c70   ; tiro_toca: El tiro IX
L_9C73:
	pop bc			;9c73
L_9C74:
	pop de			;9c74
L_9C75:
	jr c,aturde		;9c75
L_9C77:
	add ix,de		;9c77
L_9C79:
	djnz L_9C6E		;9c79
L_9C7B:
	pop ix		;9c7b
L_9C7D:
	ret			;9c7d
aturde:		; Pasa a 0x11 guardando el tipo (salvo si ya era 0x16) [b03:B84E]
	ld a,(iy+004h)		;9c7e
L_9C81:
	cp 016h		;9c81
L_9C83:
	jr z,L_9C88		;9c83
L_9C85:
	ld (iy+01eh),a		;9c85
L_9C88:
	ld (iy+004h),011h		;9c88
L_9C8C:
	ld (iy+005h),000h		;9c8c
L_9C90:
	ld (ix+004h),000h		;9c90
L_9C94:
	ld (ix+000h),0ech		;9c94
L_9C98:
	ld a,005h		;9c98
L_9C9A:
	call 057b4h		;9c9a   ; pide_sonido: Efecto A (juego)
L_9C9D:
	ld a,050h		;9c9d
L_9C9F:
	call 05b18h		;9c9f   ; suma_unidades: Suma A (juego)
L_9CA2:
	pop ix		;9ca2
L_9CA4:
	ret			;9ca4
tiro_toca:		; El tiro IX (volando) a menos de 8 puntos del enemigo IY? Cy [b03:B875]
	ld a,(ix+004h)		;9ca5
L_9CA8:
	and a			;9ca8
L_9CA9:
	jr z,L_9CD7		;9ca9
L_9CAB:
	ld a,(ix+005h)		;9cab
L_9CAE:
	cp 001h		;9cae
L_9CB0:
	jr nz,L_9CD7		;9cb0
L_9CB2:
	ld a,(ix+007h)		;9cb2
L_9CB5:
	cp 002h		;9cb5
L_9CB7:
	ld a,(ix+00ah)		;9cb7
L_9CBA:
	ld b,(iy+00ah)		;9cba
L_9CBD:
	sub b			;9cbd
L_9CBE:
	cp 0f8h		;9cbe
L_9CC0:
	jr nc,L_9CC6		;9cc0
L_9CC2:
	cp 008h		;9cc2
L_9CC4:
	jr nc,L_9CD7		;9cc4
L_9CC6:
	ld a,(ix+00bh)		;9cc6
L_9CC9:
	ld b,(iy+00bh)		;9cc9
L_9CCC:
	sub b			;9ccc
L_9CCD:
	cp 0f8h		;9ccd
L_9CCF:
	jr nc,L_9CD5		;9ccf
L_9CD1:
	cp 008h		;9cd1
L_9CD3:
	jr nc,L_9CD7		;9cd3
L_9CD5:
	scf			;9cd5
L_9CD6:
	ret			;9cd6
L_9CD7:
	and a			;9cd7
L_9CD8:
	ret			;9cd8

; ----------------------------------------------------------------------
; ===== Puertas =====
; ----------------------------------------------------------------------
puerta:		; Objetos 0, 1 y 0x0F: la puerta. Al nacer se dibuja en el mapa (0x9E2E pequena, 0x9E43 grande en las fases de antes del jefe: (fase + 2) mod 10 = 0) [b03:B8A9]
	ld a,(iy+005h)		;9cd9
L_9CDC:
	and a			;9cdc
L_9CDD:
	jp nz,L_9D60		;9cdd
L_9CE0:
	inc (iy+005h)		;9ce0
L_9CE3:
	ld (iy+00fh),000h		;9ce3
L_9CE7:
	ld a,(0bc19h)		;9ce7   ; en la segunda vuelta el 1 no sale; en la primera el 0x0F tampoco
L_9CEA:
	and a			;9cea
L_9CEB:
	jr nz,puerta_dibuja		;9ceb
L_9CED:
	ld a,(0bc13h)		;9ced   ; 0xBC13 segunda vuelta
L_9CF0:
	and a			;9cf0
L_9CF1:
	ld a,(iy+004h)		;9cf1
L_9CF4:
	jr z,puerta_vuelta_1		;9cf4
	cp 001h		;9cf6
	jp z,borra_ficha		;9cf8   ; borra_ficha: Borra los 16 bytes de IY
	jr puerta_grande		;9cfb
puerta_vuelta_1:		; Primera vuelta: el 0x0F no [b03:B8CD]
	cp 00fh		;9cfd
L_9CFF:
	jp z,borra_ficha		;9cff   ; borra_ficha: Borra los 16 bytes de IY
puerta_grande:		; Fases 8, 18, 28...: grande (+0x0F = 0xFF) [b03:B8D2]
	ld a,(0bc10h)		;9d02   ; 0xBC10 fase (0-0x33)
L_9D05:
	inc a			;9d05
L_9D06:
	inc a			;9d06
L_9D07:
	sub 00ah		;9d07
L_9D09:
	jr c,puerta_dibuja		;9d09
L_9D0B:
	jr nz,L_9D07		;9d0b
L_9D0D:
	ld (iy+00fh),0ffh		;9d0d
puerta_dibuja:		; En el mapa (0x9E07) y, si se ve, en la pantalla (0x7103) [b03:B8E1]
	call L_A06A		;9d11
L_9D14:
	ld a,(iy+004h)		;9d14
L_9D17:
	cp 00fh		;9d17
L_9D19:
	jr z,puerta_estado		;9d19
L_9D1B:
	ld l,(iy+006h)		;9d1b
L_9D1E:
	ld h,(iy+007h)		;9d1e
L_9D21:
	ld a,(iy+00fh)		;9d21
L_9D24:
	and a			;9d24
L_9D25:
	jr nz,puerta_grande_dibujo		;9d25
L_9D27:
	ld de,09e2eh		;9d27
L_9D2A:
	jr L_9D33		;9d2a
puerta_grande_dibujo:		; La grande, dos filas mas arriba [b03:B8FC]
	ld de,0ffc0h		;9d2c
L_9D2F:
	add hl,de			;9d2f
L_9D30:
	ld de,09e43h		;9d30
L_9D33:
	call dibujo_en_mapa		;9d33   ; dibujo_en_mapa: Pone el dibujo DE
L_9D36:
	call objeto_cerca		;9d36   ; objeto_cerca: Esta cerca de la vista
L_9D39:
	ret c			;9d39
L_9D3A:
	ld l,(iy+00ah)		;9d3a
L_9D3D:
	ld h,(iy+00bh)		;9d3d
L_9D40:
	ld a,(iy+00fh)		;9d40
L_9D43:
	and a			;9d43
L_9D44:
	jr nz,puerta_grande_pantalla		;9d44
L_9D46:
	ld de,09e2eh		;9d46
L_9D49:
	jr L_9D56		;9d49
puerta_grande_pantalla:		; En pantalla, igual [b03:B91B]
	ld de,0ffc0h		;9d4b   ; dos filas mas arriba en la pantalla
L_9D4E:
	add hl,de			;9d4e
L_9D4F:
	ld a,h			;9d4f   ; sin salirse de los 0x400
L_9D50:
	and 003h		;9d50
L_9D52:
	ld h,a			;9d52
L_9D53:
	ld de,09e43h		;9d53   ; la grande
L_9D56:
	xor a			;9d56
L_9D57:
	ld (0bd7ch),a		;9d57
L_9D5A:
	call 07103h		;9d5a   ; dibujo_letras: Un dibujo de letras en la casilla HL (juego)
puerta_estado:		; Estado 1: espera a que la abran (0x9F7F) [b03:B92D]
	ld a,(iy+005h)		;9d5d
L_9D60:
	cp 001h		;9d60
L_9D62:
	jr nz,puerta_abierta		;9d62
L_9D64:
	call objeto_entra		;9d64   ; objeto_entra: El objeto entra en la vista
L_9D67:
	ret c			;9d67
L_9D68:
	ld a,(iy+004h)		;9d68
L_9D6B:
	cp 001h		;9d6b
L_9D6D:
	jr z,puerta_abierta		;9d6d
L_9D6F:
	cp 00fh		;9d6f
L_9D71:
	jr z,puerta_abierta		;9d71
L_9D73:
	jp objeto_visible		;9d73   ; los demas tipos: 0xA096
puerta_abierta:		; La puerta (1 o 0x0F): si alguien rompio sus casillas, se vuelven a dibujar enteras (0x9E38 / 0x9E35 la grande, 0x9E3F / 0x9E3C la pequena) [b03:B946]
	ld a,(iy+004h)		;9d76
L_9D79:
	cp 001h		;9d79
L_9D7B:
	jr z,L_9D82		;9d7b
L_9D7D:
	cp 00fh		;9d7d
L_9D7F:
	jp nz,objeto_enterrado		;9d7f   ; objeto_enterrado: Enterrado
L_9D82:
	ld l,(iy+006h)		;9d82
L_9D85:
	ld h,(iy+007h)		;9d85
L_9D88:
	ld a,(iy+00fh)		;9d88
L_9D8B:
	and a			;9d8b
L_9D8C:
	jp z,puerta_pequena		;9d8c   ; puerta_pequena: La pequena
L_9D8F:
	ld de,0ffc0h		;9d8f
L_9D92:
	add hl,de			;9d92
L_9D93:
	ld de,09e38h		;9d93
L_9D96:
	ld a,(hl)			;9d96
L_9D97:
	cp 050h		;9d97
L_9D99:
	jr nc,puerta_mira_abajo		;9d99
L_9D9B:
	ld a,(de)			;9d9b
L_9D9C:
	cp (hl)			;9d9c
L_9D9D:
	jr nz,puerta_rehace_arriba		;9d9d
L_9D9F:
	inc de			;9d9f
L_9DA0:
	inc hl			;9da0
L_9DA1:
	ld a,(de)			;9da1
L_9DA2:
	cp (hl)			;9da2
L_9DA3:
	jr nz,puerta_rehace_arriba		;9da3
L_9DA5:
	inc de			;9da5
L_9DA6:
	ld bc,0001fh		;9da6
L_9DA9:
	add hl,bc			;9da9
L_9DAA:
	ld a,(de)			;9daa
L_9DAB:
	cp (hl)			;9dab
L_9DAC:
	jr z,puerta_mira_abajo		;9dac
puerta_rehace_arriba:		; Rehace la mitad de arriba de la grande, en el mapa y en la pantalla [b03:B97E]
	ld de,09e35h		;9dae
	call dibujo_en_mapa		;9db1   ; dibujo_en_mapa: Pone el dibujo DE
	ld l,(iy+00ah)		;9db4
	ld h,(iy+00bh)		;9db7
	ld de,0ffc0h		;9dba
	add hl,de			;9dbd
	ld a,h			;9dbe
	and 003h		;9dbf
	ld h,a			;9dc1
	ld de,09e35h		;9dc2
	xor a			;9dc5
	ld (0bd7ch),a		;9dc6
	call 07103h		;9dc9   ; dibujo_letras: Un dibujo de letras en la casilla HL (juego)
puerta_mira_abajo:		; La mitad de abajo [b03:B99C]
	ld l,(iy+006h)		;9dcc
L_9DCF:
	ld h,(iy+007h)		;9dcf
L_9DD2:
	ld de,09e3fh		;9dd2
L_9DD5:
	ld a,(hl)			;9dd5
L_9DD6:
	cp 050h		;9dd6
L_9DD8:
	jp nc,puerta_entrar		;9dd8   ; puerta_entrar: La 0x0F siempre
L_9DDB:
	ld a,(de)			;9ddb
L_9DDC:
	cp (hl)			;9ddc
L_9DDD:
	jr nz,puerta_rehace_abajo		;9ddd
L_9DDF:
	inc de			;9ddf
L_9DE0:
	inc hl			;9de0
L_9DE1:
	ld a,(de)			;9de1
L_9DE2:
	cp (hl)			;9de2
L_9DE3:
	jr nz,puerta_rehace_abajo		;9de3
L_9DE5:
	inc de			;9de5
L_9DE6:
	ld bc,0001fh		;9de6
L_9DE9:
	add hl,bc			;9de9
L_9DEA:
	ld a,(de)			;9dea
L_9DEB:
	cp (hl)			;9deb
L_9DEC:
	jp z,puerta_entrar		;9dec   ; puerta_entrar: La 0x0F siempre
puerta_rehace_abajo:		; Rehace la mitad de abajo [b03:B9BF]
	ld de,09e3ch		;9def
	call dibujo_en_mapa		;9df2   ; dibujo_en_mapa: Pone el dibujo DE
	ld de,09e3ch		;9df5
	ld l,(iy+00ah)		;9df8
	ld h,(iy+00bh)		;9dfb
	xor a			;9dfe
	ld (0bd7ch),a		;9dff
	call 07103h		;9e02   ; dibujo_letras: Un dibujo de letras en la casilla HL (juego)
	jr $+122		;9e05
dibujo_en_mapa:		; Pone el dibujo DE (2 de ancho; alto y Y de letras en la cabecera) en el mapa HL, con su Y de letras 0x1000 mas alla [b03:B9D7]
	ld a,(de)			;9e07   ; cabecera: la Y de las letras
L_9E08:
	ld c,a			;9e08
L_9E09:
	inc de			;9e09
L_9E0A:
	ld a,(de)			;9e0a   ; el alto
L_9E0B:
	ld b,a			;9e0b
L_9E0C:
	inc de			;9e0c
L_9E0D:
	ld a,c			;9e0d
L_9E0E:
	ld c,002h		;9e0e   ; dos de ancho
L_9E10:
	inc de			;9e10
L_9E11:
	push bc			;9e11   ; la letra al mapa
L_9E12:
	push af			;9e12
L_9E13:
	ld a,(de)			;9e13
L_9E14:
	ld (hl),a			;9e14
L_9E15:
	pop af			;9e15
L_9E16:
	push hl			;9e16
L_9E17:
	ld bc,01000h		;9e17   ; y su Y de letras 0x1000 mas alla
L_9E1A:
	add hl,bc			;9e1a
L_9E1B:
	ld (hl),a			;9e1b
L_9E1C:
	pop hl			;9e1c
L_9E1D:
	inc hl			;9e1d   ; siguiente columna
L_9E1E:
	inc de			;9e1e
L_9E1F:
	pop bc			;9e1f
L_9E20:
	dec c			;9e20
L_9E21:
	jr nz,L_9E11		;9e21
L_9E23:
	ld c,002h		;9e23
L_9E25:
	push bc			;9e25
L_9E26:
	ld bc,0001eh		;9e26
L_9E29:
	add hl,bc			;9e29
L_9E2A:
	pop bc			;9e2a
L_9E2B:
	djnz L_9E11		;9e2b
L_9E2D:
	ret			;9e2d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9e2e..0x9e4e  (32 bytes)
DATA_9E2E:
	defb 040h,002h,002h,018h,019h,01ch,01dh,040h,002h,002h,01ah,01bh,01eh,01fh,040h,002h	; 9e2e  @......@......@.
	defb 002h,008h,009h,00ch,00dh,040h,004h,002h,01ah,01bh,01eh,01fh,008h,009h,00ch,00dh	; 9e3e  .....@..........

; ======================================================================
; CODIGO 0x9e4e..0xa3cf  (1409 bytes)
; ======================================================================


puerta_pequena:		; La pequena: si la rompieron, se rehace (0x9E2E) [b03:BA1E]
	ld a,(hl)			;9e4e   ; su casilla: si es pared, alguien la tapo
L_9E4F:
	cp 050h		;9e4f
L_9E51:
	jr nc,puerta_entrar		;9e51
L_9E53:
	ld de,09e31h		;9e53   ; la pequena entera (0x9E31)?
L_9E56:
	ld a,(de)			;9e56
L_9E57:
	cp (hl)			;9e57   ; compara las tres casillas
L_9E58:
	jr nz,L_9E69		;9e58
L_9E5A:
	inc de			;9e5a
L_9E5B:
	inc hl			;9e5b
L_9E5C:
	ld a,(de)			;9e5c
L_9E5D:
	cp (hl)			;9e5d
L_9E5E:
	jr nz,L_9E69		;9e5e
L_9E60:
	inc de			;9e60
L_9E61:
	ld bc,0001fh		;9e61
L_9E64:
	add hl,bc			;9e64
L_9E65:
	ld a,(de)			;9e65
L_9E66:
	cp (hl)			;9e66
L_9E67:
	jr z,puerta_entrar		;9e67
L_9E69:
	ld de,09e2eh		;9e69
	call dibujo_en_mapa		;9e6c   ; dibujo_en_mapa: Pone el dibujo DE
	ld l,(iy+00ah)		;9e6f
	ld h,(iy+00bh)		;9e72
	ld de,09e2eh		;9e75
	xor a			;9e78
	ld (0bd7ch),a		;9e79
	call 07103h		;9e7c   ; dibujo_letras: Un dibujo de letras en la casilla HL (juego)
puerta_entrar:		; La 0x0F siempre; la 1 solo con +3 = 0: si sus casillas estan libres, los jugadores pueden entrar [b03:BA4F]
	ld a,(iy+004h)		;9e7f
L_9E82:
	cp 00fh		;9e82
L_9E84:
	jr z,L_9E8B		;9e84
L_9E86:
	ld a,(iy+003h)		;9e86
L_9E89:
	and a			;9e89
L_9E8A:
	ret nz			;9e8a
L_9E8B:
	ld l,(iy+006h)		;9e8b
L_9E8E:
	ld h,(iy+007h)		;9e8e
L_9E91:
	ld a,(hl)			;9e91
L_9E92:
	cp 050h		;9e92
L_9E94:
	ret nc			;9e94
L_9E95:
	ld a,(iy+00fh)		;9e95
L_9E98:
	and a			;9e98
L_9E99:
	jr z,L_9EA3		;9e99
L_9E9B:
	ld de,0ffc0h		;9e9b
L_9E9E:
	add hl,de			;9e9e
L_9E9F:
	ld a,(hl)			;9e9f
L_9EA0:
	cp 050h		;9ea0
L_9EA2:
	ret nc			;9ea2
L_9EA3:
	push ix		;9ea3
L_9EA5:
	ld ix,0dc00h		;9ea5   ; 0xDC00 objetos-sprite (32 x 16 bytes)
L_9EA9:
	call entra_puerta		;9ea9   ; entra_puerta: En el suelo, a menos de 8 puntos de la puerta y con la palan
L_9EAC:
	ld a,(0bd6ch)		;9eac   ; 0xBD6C fase superada
L_9EAF:
	and a			;9eaf
L_9EB0:
	jr z,puerta_j2		;9eb0
	xor a			;9eb2
	ld (0bd35h),a		;9eb3   ; 0xBD35 turno en la fase especial
	jr L_9EDC		;9eb6
puerta_j2:		; El jugador 2 [b03:BA8E]
	ld a,(0bc09h)		;9eb8   ; 0xBC09 modo: 0 = 1P, 1 = 2P
L_9EBB:
	and a			;9ebb
L_9EBC:
	jr z,L_9EDC		;9ebc
	ld a,(0bd6dh)		;9ebe   ; 0xBD6D palanca del jugador 2
	ld (0bd68h),a		;9ec1   ; 0xBD68 palanca del jugador 1
	ld ix,0dc20h		;9ec4   ; 0xDC20 jugador 2
	call entra_puerta		;9ec8   ; entra_puerta: En el suelo, a menos de 8 puntos de la puerta y con la palan
	ld a,(0bd6ch)		;9ecb   ; 0xBD6C fase superada
	and a			;9ece
	jr z,L_9EDC		;9ecf
	ld a,(iy+00fh)		;9ed1
	and a			;9ed4
	jr z,L_9EDC		;9ed5
	ld a,001h		;9ed7
	ld (0bd35h),a		;9ed9   ; 0xBD35 turno en la fase especial
L_9EDC:
	pop ix		;9edc
L_9EDE:
	ld a,(0bd6ch)		;9ede   ; 0xBD6C fase superada
L_9EE1:
	and a			;9ee1
L_9EE2:
	jp nz,borra_ficha		;9ee2   ; borra_ficha: Borra los 16 bytes de IY
L_9EE5:
	jr puerta_sale_vista		;9ee5
entra_puerta:		; En el suelo, a menos de 8 puntos de la puerta y con la palanca arriba: fase superada (0xBD6C = 1) [b03:BAB6]
	ld a,(ix+006h)		;9ee7
L_9EEA:
	and a			;9eea
L_9EEB:
	ret nz			;9eeb
L_9EEC:
	ld a,(ix+009h)		;9eec
L_9EEF:
	and a			;9eef
L_9EF0:
	ret nz			;9ef0
L_9EF1:
	ld a,(ix+000h)		;9ef1
L_9EF4:
	ld b,(iy+000h)		;9ef4
L_9EF7:
	sub b			;9ef7
L_9EF8:
	cp 0f8h		;9ef8
L_9EFA:
	jr nc,L_9F00		;9efa
L_9EFC:
	cp 008h		;9efc
L_9EFE:
	jr nc,L_9F48		;9efe
L_9F00:
	ld a,(ix+001h)		;9f00
L_9F03:
	ld b,(iy+001h)		;9f03
L_9F06:
	sub b			;9f06
L_9F07:
	cp 0f8h		;9f07
L_9F09:
	jr nc,L_9F0F		;9f09
L_9F0B:
	cp 008h		;9f0b
L_9F0D:
	jr nc,L_9F48		;9f0d
L_9F0F:
	ld a,(0bd68h)		;9f0f   ; 0xBD68 palanca del jugador 1
	cp 001h		;9f12
	jr nz,L_9F48		;9f14
	ld a,(0bc19h)		;9f16   ; en la fase de bonificacion o por la grande: se acaba la bonificacion y la paleta se apaga
	and a			;9f19
	jr nz,L_9F22		;9f1a
	ld a,(iy+00fh)		;9f1c
	and a			;9f1f
	jr z,puerta_grande_marca		;9f20
L_9F22:
	xor a			;9f22
	ld (0bc19h),a		;9f23   ; 0xBC19 fase de bonificacion (contrarreloj)
	ld a,001h		;9f26
	ld (0bd39h),a		;9f28   ; 0xBD39 fundido de la paleta (1 apaga, 2/3 enciende)
puerta_grande_marca:		; 0xBD38 = 1 si es la grande (sin animacion de fase superada) [b03:BAFA]
	xor a			;9f2b
	ld (0bd38h),a		;9f2c
	ld a,(iy+00fh)		;9f2f
	and a			;9f32
	jr z,fase_hecha		;9f33
	ld a,001h		;9f35
	ld (0bd38h),a		;9f37
fase_hecha:		; La casilla de la puerta en 0xBD36 (para la animacion) y 0xBD6C = 1 [b03:BB09]
	ld l,(iy+00ah)		;9f3a
	ld h,(iy+00bh)		;9f3d
	ld (0bd36h),hl		;9f40   ; 0xBD36 casilla de la animacion de fase superada
	ld a,001h		;9f43
	ld (0bd6ch),a		;9f45   ; 0xBD6C fase superada
L_9F48:
	ret			;9f48
puerta_sale_vista:		; Si sale de la vista: estado 1 (espera) [b03:BB18]
	call objeto_en_vista		;9f49   ; objeto_en_vista: El objeto esta en las 24 filas que se ven? Cy = 1 si no
L_9F4C:
	ret nc			;9f4c
L_9F4D:
	ld (iy+005h),001h		;9f4d
L_9F51:
	ret			;9f51
objeto_en_vista:		; El objeto esta en las 24 filas que se ven? Cy = 1 si no [b03:BB21]
	ld a,(iy+008h)		;9f52
L_9F55:
	ld b,a			;9f55
L_9F56:
	ld a,(0bc7bh)		;9f56   ; 0xBC7B scroll: fila de casillas de arriba
L_9F59:
	cp b			;9f59
L_9F5A:
	jr z,L_9F5E		;9f5a
L_9F5C:
	jr nc,L_9F65		;9f5c
L_9F5E:
	add a,018h		;9f5e
L_9F60:
	cp b			;9f60
L_9F61:
	jr c,L_9F65		;9f61
L_9F63:
	and a			;9f63
L_9F64:
	ret			;9f64
L_9F65:
	scf			;9f65
L_9F66:
	ret			;9f66
objeto_cerca:		; Esta cerca de la vista (2 filas de margen arriba, 0x1F abajo)? Cy = 1 si no [b03:BB36]
	ld a,(iy+008h)		;9f67
L_9F6A:
	ld b,a			;9f6a
L_9F6B:
	ld a,(0bc7bh)		;9f6b   ; 0xBC7B scroll: fila de casillas de arriba
L_9F6E:
	ld c,a			;9f6e
L_9F6F:
	sub 002h		;9f6f
L_9F71:
	jr nc,L_9F75		;9f71
L_9F73:
	ld a,000h		;9f73
L_9F75:
	cp b			;9f75
L_9F76:
	jr z,cerca_abajo		;9f76
L_9F78:
	jr nc,L_9FB0		;9f78
cerca_abajo:		; Hasta 0x1F filas por debajo [b03:BB49]
	ld a,c			;9f7a
L_9F7B:
	add a,01fh		;9f7b
L_9F7D:
	jr entra_mira		;9f7d
objeto_entra:		; El objeto entra en la vista (fila 0xBC7B + 2 a + 0x17)? estado + 1 y su Y en pantalla; Cy = 1 si no [b03:BB4E]
	ld a,(iy+008h)		;9f7f
L_9F82:
	ld b,a			;9f82
L_9F83:
	ld a,(0bc7bh)		;9f83   ; 0xBC7B scroll: fila de casillas de arriba
L_9F86:
	add a,002h		;9f86
L_9F88:
	cp b			;9f88
L_9F89:
	jr z,entra_abajo		;9f89
L_9F8B:
	jr nc,L_9FB0		;9f8b
entra_abajo:		; Hasta 0x15 filas mas abajo [b03:BB5C]
	add a,015h		;9f8d
entra_mira:		; Dentro? [b03:BB5E]
	cp b			;9f8f
L_9F90:
	jr c,L_9FB0		;9f90
L_9F92:
	inc (iy+005h)		;9f92
L_9F95:
	ld a,(0bc7bh)		;9f95   ; 0xBC7B scroll: fila de casillas de arriba
L_9F98:
	ld b,a			;9f98
L_9F99:
	ld a,(iy+008h)		;9f99
L_9F9C:
	sub b			;9f9c
L_9F9D:
	and 01fh		;9f9d
L_9F9F:
	rlca			;9f9f
L_9FA0:
	rlca			;9fa0
L_9FA1:
	rlca			;9fa1
L_9FA2:
	ld b,a			;9fa2
L_9FA3:
	ld a,0d0h		;9fa3
L_9FA5:
	sub b			;9fa5
L_9FA6:
	ld b,a			;9fa6
L_9FA7:
	ld a,(0bc43h)		;9fa7   ; 0xBC43 lineas de scroll dentro de la casilla
L_9FAA:
	add a,b			;9faa
L_9FAB:
	ld (iy+000h),a		;9fab
L_9FAE:
	and a			;9fae
L_9FAF:
	ret			;9faf
L_9FB0:
	scf			;9fb0
L_9FB1:
	ret			;9fb1

; ----------------------------------------------------------------------
; ===== La salida del jugador =====
; ----------------------------------------------------------------------
salida:		; Objeto 2: donde sale el jugador. Sube la pantalla hasta que se vea su fila y pone alli al jugador (y al 2 al lado, segun +3); luego se borra [b03:BB81]
	ld a,(iy+005h)		;9fb2
L_9FB5:
	and a			;9fb5
L_9FB6:
	jp nz,L_A054		;9fb6
L_9FB9:
	ld a,(iy+008h)		;9fb9
L_9FBC:
	cp 017h		;9fbc
L_9FBE:
	jr c,salida_pon		;9fbe
salida_sube:		; Sube la pantalla fila a fila (0x4C1A, 0x7445) mientras quede tablero por arriba [b03:BB8F]
	ld a,(0bc7bh)		;9fc0   ; 0xBC7B scroll: fila de casillas de arriba
L_9FC3:
	ld b,a			;9fc3
L_9FC4:
	ld a,(0bc4fh)		;9fc4   ; 0xBC4F fila de arriba del todo del tablero
L_9FC7:
	cp b			;9fc7
L_9FC8:
	jr c,salida_pon		;9fc8
L_9FCA:
	jr z,salida_pon		;9fca
L_9FCC:
	push iy		;9fcc
L_9FCE:
	call 04c1ah		;9fce   ; sube_pantalla: Sube todo una linea (juego)
L_9FD1:
	call 07445h		;9fd1   ; pinta_fila: Cada cuadro de scroll pinta una de las 8 tiras de la fila de (juego)
L_9FD4:
	pop iy		;9fd4
L_9FD6:
	ld b,(iy+008h)		;9fd6
L_9FD9:
	ld a,(0bc7bh)		;9fd9   ; 0xBC7B scroll: fila de casillas de arriba
L_9FDC:
	cp b			;9fdc
L_9FDD:
	jr nc,salida_pon		;9fdd
L_9FDF:
	jr salida_sube		;9fdf
salida_pon:		; El jugador: Y de su fila en pantalla y su X [b03:BBB0]
	ld a,(0bc7bh)		;9fe1   ; 0xBC7B scroll: fila de casillas de arriba
L_9FE4:
	ld b,a			;9fe4
L_9FE5:
	ld a,(iy+008h)		;9fe5
L_9FE8:
	sub b			;9fe8
L_9FE9:
	and 01fh		;9fe9
L_9FEB:
	rlca			;9feb
L_9FEC:
	rlca			;9fec
L_9FED:
	rlca			;9fed
L_9FEE:
	ld b,a			;9fee
L_9FEF:
	ld a,0d0h		;9fef
L_9FF1:
	sub b			;9ff1
L_9FF2:
	ld b,a			;9ff2
L_9FF3:
	ld a,(0bc43h)		;9ff3   ; 0xBC43 lineas de scroll dentro de la casilla
L_9FF6:
	add a,b			;9ff6
L_9FF7:
	ld (ix+00ah),a		;9ff7
L_9FFA:
	ld a,(iy+001h)		;9ffa
L_9FFD:
	ld (ix+00bh),a		;9ffd
L_A000:
	ld a,(0bc09h)		;a000   ; en 2P el jugador 2 a la distancia de +3 (nibble alto en Y, bajo en X); en la fase de jefe 6, la 0x0F
L_A003:
	and a			;a003
L_A004:
	jr z,L_A054		;a004
	ld a,(0bd34h)		;a006   ; 0xBD34 fase especial
	cp 006h		;a009
	jr nz,L_A011		;a00b
	ld a,00fh		;a00d
	jr salida_pon_j2		;a00f
L_A011:
	ld a,(iy+003h)		;a011
salida_pon_j2:		; El jugador 2 [b03:BBE3]
	ld b,a			;a014
	and 0f0h		;a015
	add a,(ix+00ah)		;a017
	ld (ix+02ah),a		;a01a
	ld a,b			;a01d
	and 00fh		;a01e
	rrca			;a020
	rrca			;a021
	rrca			;a022
	rrca			;a023
	add a,(ix+00bh)		;a024
	ld (ix+02bh),a		;a027
	ld a,(0bd34h)		;a02a   ; en las fases de jefe (salvo la 6) solo juega uno: el otro fuera (Y 0xDC)
	and a			;a02d
	jr z,L_A054		;a02e
	cp 006h		;a030
	jr z,L_A054		;a032
	ld a,(0bd35h)		;a034   ; 0xBD35 turno en la fase especial
	and a			;a037
	jr z,salida_fuera_j2		;a038
	ld (ix+00ah),0dch		;a03a
	ld (ix+000h),0ech		;a03e
	ld (ix+010h),0ech		;a042
	jr L_A054		;a046
salida_fuera_j2:		; El 2 fuera [b03:BC17]
	ld (ix+02ah),0dch		;a048
	ld (ix+020h),0ech		;a04c
	ld (ix+030h),0ech		;a050
L_A054:
	jp borra_ficha		;a054   ; borra_ficha: Borra los 16 bytes de IY

; ----------------------------------------------------------------------
; ===== Los objetos que se cogen =====
; ----------------------------------------------------------------------
objeto_cogible:		; Objetos 3-8 y 0x0C-0x0E: los que se cogen (iconos). Al nacer, su casilla de pantalla (0xA06A) [b03:BC26]
	ld a,(iy+005h)		;a057
L_A05A:
	and a			;a05a
L_A05B:
	jp nz,L_9D60		;a05b
L_A05E:
	inc (iy+005h)		;a05e
L_A061:
	call L_A06A		;a061
L_A064:
	ld a,(iy+005h)		;a064
L_A067:
	jp L_9D60		;a067
L_A06A:
	ld a,(iy+008h)		;a06a
fila_mod_32:		; Fila mod 32 [b03:BC3C]
	cp 020h		;a06d
L_A06F:
	jr c,casilla_fila		;a06f
L_A071:
	sub 020h		;a071
L_A073:
	jr fila_mod_32		;a073
casilla_fila:		; La casilla [b03:BC44]
	ld b,a			;a075
L_A076:
	ld hl,00340h		;a076
L_A079:
	ld de,00020h		;a079
L_A07C:
	and a			;a07c
L_A07D:
	jr z,L_A084		;a07d
L_A07F:
	and a			;a07f
L_A080:
	sbc hl,de		;a080
L_A082:
	djnz L_A07F		;a082
L_A084:
	ld a,h			;a084
L_A085:
	and 003h		;a085
L_A087:
	ld h,a			;a087
L_A088:
	ld a,(iy+006h)		;a088
L_A08B:
	and 01fh		;a08b
L_A08D:
	add a,l			;a08d
L_A08E:
	ld l,a			;a08e
L_A08F:
	ld (iy+00ah),l		;a08f
L_A092:
	ld (iy+00bh),h		;a092
L_A095:
	ret			;a095
objeto_visible:		; Si no esta enterrado (+3 = 0), su icono (tipo - 3, 0x785D) en la pantalla; guarda las casillas que tapa [b03:BC65]
	ld a,(iy+003h)		;a096
L_A099:
	and a			;a099
L_A09A:
	jr nz,guarda_casillas		;a09a
L_A09C:
	ld l,(iy+00ah)		;a09c
L_A09F:
	ld h,(iy+00bh)		;a09f
L_A0A2:
	ld a,(iy+004h)		;a0a2
L_A0A5:
	sub 003h		;a0a5
L_A0A7:
	push iy		;a0a7
L_A0A9:
	push hl			;a0a9
L_A0AA:
	pop iy		;a0aa
L_A0AC:
	call 0785dh		;a0ac   ; icono_sin_cuenta: El icono A (juego)
L_A0AF:
	pop iy		;a0af
guarda_casillas:		; Las tres casillas que tapa (+0x0C, +0x0D, +0x0E) [b03:BC80]
	ld l,(iy+006h)		;a0b1
L_A0B4:
	ld h,(iy+007h)		;a0b4
L_A0B7:
	ld a,(hl)			;a0b7
L_A0B8:
	ld (iy+00ch),a		;a0b8
L_A0BB:
	inc hl			;a0bb
L_A0BC:
	ld a,(hl)			;a0bc
L_A0BD:
	ld (iy+00dh),a		;a0bd
L_A0C0:
	ld de,0001fh		;a0c0
L_A0C3:
	add hl,de			;a0c3
L_A0C4:
	ld a,(hl)			;a0c4
L_A0C5:
	ld (iy+00eh),a		;a0c5
L_A0C8:
	ret			;a0c8
objeto_enterrado:		; Enterrado (+3 = 1): sale cuando se rompe la pared que lo tapa [b03:BC98]
	ld l,(iy+006h)		;a0c9
L_A0CC:
	ld h,(iy+007h)		;a0cc
L_A0CF:
	ld a,(iy+003h)		;a0cf
L_A0D2:
	and a			;a0d2
L_A0D3:
	jr z,objeto_listo		;a0d3
L_A0D5:
	ld a,(hl)			;a0d5
L_A0D6:
	cp 050h		;a0d6
L_A0D8:
	jr nc,L_A0E0		;a0d8
	ld (iy+003h),000h		;a0da
	jr objeto_listo		;a0de
L_A0E0:
	ld a,(hl)			;a0e0
L_A0E1:
	ld (iy+00ch),a		;a0e1
L_A0E4:
	inc hl			;a0e4
L_A0E5:
	ld a,(hl)			;a0e5
L_A0E6:
	ld (iy+00dh),a		;a0e6
L_A0E9:
	ld de,0001fh		;a0e9
L_A0EC:
	add hl,de			;a0ec
L_A0ED:
	ld a,(hl)			;a0ed
L_A0EE:
	ld (iy+00eh),a		;a0ee
L_A0F1:
	jp puerta_sale_vista		;a0f1   ; entrada_vista: Si sale de la vista, espera
objeto_listo:		; Desenterrado: si alguien pisa sus casillas, se redibuja; los jugadores lo cogen (0xA126) [b03:BCC3]
	ld a,(iy+00ch)		;a0f4
L_A0F7:
	cp (hl)			;a0f7
L_A0F8:
	jr nz,objeto_visible		;a0f8
L_A0FA:
	inc hl			;a0fa
L_A0FB:
	ld a,(iy+00dh)		;a0fb
L_A0FE:
	cp (hl)			;a0fe
L_A0FF:
	jr nz,objeto_visible		;a0ff
L_A101:
	ld de,0001fh		;a101
L_A104:
	add hl,de			;a104
L_A105:
	ld a,(iy+00eh)		;a105
L_A108:
	cp (hl)			;a108
L_A109:
	jr nz,objeto_visible		;a109
L_A10B:
	push ix		;a10b
L_A10D:
	ld ix,0dc00h		;a10d   ; 0xDC00 objetos-sprite (32 x 16 bytes)
L_A111:
	call coge_icono		;a111   ; coge_icono: El jugador IX a menos de 8 puntos lo coge
L_A114:
	ld a,(0bc09h)		;a114   ; 0xBC09 modo: 0 = 1P, 1 = 2P
L_A117:
	and a			;a117
L_A118:
	jr z,L_A121		;a118
	ld ix,0dc20h		;a11a   ; 0xDC20 jugador 2
	call coge_icono		;a11e   ; coge_icono: El jugador IX a menos de 8 puntos lo coge
L_A121:
	pop ix		;a121
L_A123:
	jp puerta_sale_vista		;a123   ; entrada_vista: Si sale de la vista, espera
coge_icono:		; El jugador IX a menos de 8 puntos lo coge: sonido 3 y segun el tipo [b03:BCF5]
	ld a,(ix+000h)		;a126
L_A129:
	ld b,(iy+000h)		;a129
L_A12C:
	sub b			;a12c
L_A12D:
	cp 0f8h		;a12d
L_A12F:
	jr nc,L_A136		;a12f
L_A131:
	cp 008h		;a131
L_A133:
	jp nc,L_A1DB		;a133
L_A136:
	ld a,(ix+001h)		;a136
L_A139:
	ld b,(iy+001h)		;a139
L_A13C:
	sub b			;a13c
L_A13D:
	cp 0f8h		;a13d
L_A13F:
	jr nc,L_A146		;a13f
L_A141:
	cp 008h		;a141
L_A143:
	jp nc,L_A1DB		;a143
L_A146:
	ld a,003h		;a146
	call 057b4h		;a148   ; pide_sonido: Efecto A (juego)
	ld a,(iy+004h)		;a14b   ; 0x0C reloj, 0x0D puntos, 0x0E vida; 3-7 los cinco que se lanzan, 8 el traje
	cp 00ch		;a14e
	jp z,objeto_reloj		;a150   ; objeto_reloj: Reloj
	cp 00dh		;a153
	jp z,objeto_puntos		;a155   ; objeto_puntos: 1.000 puntos
	cp 00eh		;a158
	jp z,L_A214		;a15a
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
	ld a,(iy+004h)		;a17a
	cp 008h		;a17d
	jr z,borra_icono		;a17f
	push bc			;a181
	push hl			;a182
	call 04f5fh		;a183   ; orden_letras_98: La misma con la Y de origen 0x98 (juego)
	ld a,0c0h		;a186
	ld (0bc32h),a		;a188   ; 0xBC32 Y de las letras en la pagina 3
	pop hl			;a18b
	pop bc			;a18c
	ld a,032h		;a18d
	call 04f68h		;a18f   ; letra: La letra A en la casilla HL (juego)
	ld a,c			;a192
	call 04f68h		;a193   ; letra: La letra A en la casilla HL (juego)
	ld a,001h		;a196
	call 05b2ch		;a198   ; suma_centenas: Suma A (juego)
borra_icono:		; Quita el icono: vuelve a pintar las cuatro casillas del mapa que tapaba [b03:BD6A]
	call 04f4dh		;a19b   ; orden_letras: Copia en 0xBDA0 la orden de 0x4FA5 (juego)
	ld e,(iy+006h)		;a19e
	ld d,(iy+007h)		;a1a1
	ld hl,01000h		;a1a4
	add hl,de			;a1a7
	ld a,(hl)			;a1a8
	ld (0bc32h),a		;a1a9   ; 0xBC32 Y de las letras en la pagina 3
	ld l,(iy+00ah)		;a1ac
	ld h,(iy+00bh)		;a1af
	ld a,(de)			;a1b2
	call 04f68h		;a1b3   ; letra: La letra A en la casilla HL (juego)
	inc hl			;a1b6
	inc de			;a1b7
	ld a,(de)			;a1b8
	call 04f68h		;a1b9   ; letra: La letra A en la casilla HL (juego)
	ex de,hl			;a1bc
	ld bc,0001fh		;a1bd
	add hl,bc			;a1c0
	ex de,hl			;a1c1
	add hl,bc			;a1c2
	ld a,h			;a1c3
	and 003h		;a1c4
	ld h,a			;a1c6
	ld a,(de)			;a1c7
	call 04f68h		;a1c8   ; letra: La letra A en la casilla HL (juego)
	inc hl			;a1cb
	inc de			;a1cc
	ld a,(de)			;a1cd
	call 04f68h		;a1ce   ; letra: La letra A en la casilla HL (juego)
	ld a,(iy+004h)		;a1d1   ; el traje (8) sigue en b03:BDAB
	cp 008h		;a1d4
	jr z,L_A1DC		;a1d6
	call borra_ficha		;a1d8   ; borra_ficha: Borra los 16 bytes de IY
L_A1DB:
	ret			;a1db
L_A1DC:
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
	jr c,L_A209		;a204
	daa			;a206
	jr nc,L_A20B		;a207
L_A209:
	ld a,099h		;a209
L_A20B:
	ld (0bd31h),a		;a20b   ; 0xBD31 reloj (BCD)
	ld (0bd33h),a		;a20e   ; 0xBD33 reloj dibujado (BCD)
	jp borra_icono		;a211   ; borra_icono: Quita el icono
L_A214:
	ld a,(0bc11h)		;a214   ; 0xBC11 vidas de reserva (BCD)
	add a,001h		;a217
	daa			;a219
	jr nc,vida_pon		;a21a
	ld a,099h		;a21c
vida_pon:		; En 0xBC11 y la cara en la casilla 0x0472 + vidas [b03:BE23]
	ld (0bc11h),a		;a21e   ; 0xBC11 vidas de reserva (BCD)
	ld hl,00472h		;a221
	add a,l			;a224
	jr nc,L_A228		;a225
	inc h			;a227
L_A228:
	ld l,a			;a228
	ld a,07bh		;a229
	call 04f68h		;a22b   ; letra: La letra A en la casilla HL (juego)
	jp borra_icono		;a22e   ; borra_icono: Quita el icono
objeto_puntos:		; 1.000 puntos [b03:BE36]
	ld a,010h		;a231
	call 05b2ch		;a233   ; suma_centenas: Suma A (juego)
	jp borra_icono		;a236   ; borra_icono: Quita el icono

; ----------------------------------------------------------------------
; ===== Los que sueltan enemigos =====
; ----------------------------------------------------------------------
nido:		; Objeto 9: suelta enemigos. Al entrar en la vista, cada 8 cuadros (+0x0A la recarga) intenta sacar uno (0xA277) [b03:BE3E]
	ld a,(iy+005h)		;a239
L_A23C:
	and a			;a23c
L_A23D:
	jr nz,nido_espera		;a23d
L_A23F:
	inc (iy+005h)		;a23f
L_A242:
	ld (iy+009h),008h		;a242
L_A246:
	ld (iy+00ah),000h		;a246
L_A24A:
	ret			;a24a
nido_espera:		; Estado 1: espera a entrar en la vista [b03:BE50]
	cp 001h		;a24b
L_A24D:
	jr nz,nido_suelta		;a24d
L_A24F:
	call objeto_entra		;a24f   ; objeto_entra: El objeto entra en la vista
L_A252:
	ret c			;a252
L_A253:
	ld a,(iy+005h)		;a253
nido_suelta:		; Estado 2: cuenta y suelta [b03:BE5B]
	cp 002h		;a256
L_A258:
	jr nz,L_A276		;a258
L_A25A:
	dec (iy+009h)		;a25a
L_A25D:
	jr nz,L_A26E		;a25d
L_A25F:
	ld a,(iy+00ah)		;a25f
L_A262:
	ld (iy+009h),a		;a262
L_A265:
	call nido_saca		;a265   ; nido_saca: Si hay hueco de sprite y de enemigo
L_A268:
	jr nc,L_A26E		;a268
	ld (iy+009h),001h		;a26a
L_A26E:
	call objeto_en_vista		;a26e   ; objeto_en_vista: El objeto esta en las 24 filas que se ven? Cy = 1 si no
L_A271:
	ret nc			;a271
	ld (iy+005h),001h		;a272
L_A276:
	ret			;a276
nido_saca:		; Si hay hueco de sprite y de enemigo (0xCC00), uno nuevo: tipo 0x16 que revive como 6, en la columna y fila del nido, hacia la izquierda si +3 [b03:BE7C]
	push ix		;a277
L_A279:
	ld de,00020h		;a279
L_A27C:
	ld ix,0dce0h		;a27c
L_A280:
	ld b,009h		;a280
L_A282:
	ld a,(ix+004h)		;a282   ; un hueco de sprite libre entre los 9?
L_A285:
	and a			;a285
L_A286:
	jr z,nido_busca		;a286
L_A288:
	add ix,de		;a288   ; el siguiente
L_A28A:
	djnz L_A282		;a28a
	jr L_A29E		;a28c   ; no hay
nido_busca:		; Busca enemigo libre [b03:BE93]
	ld ix,0cc00h		;a28e   ; 0xCC00 objetos (16 x 32 bytes)
L_A292:
	ld b,010h		;a292
L_A294:
	ld a,(ix+004h)		;a294
L_A297:
	and a			;a297
L_A298:
	jr z,nido_nuevo		;a298
L_A29A:
	add ix,de		;a29a
L_A29C:
	djnz L_A294		;a29c
L_A29E:
	pop ix		;a29e
	scf			;a2a0
	ret			;a2a1
nido_nuevo:		; El nuevo [b03:BEA7]
	ld a,(iy+003h)		;a2a2
L_A2A5:
	and a			;a2a5
L_A2A6:
	jr z,L_A2AA		;a2a6
L_A2A8:
	ld a,0ffh		;a2a8
L_A2AA:
	ld (ix+007h),a		;a2aa
L_A2AD:
	ld (ix+01eh),006h		;a2ad
L_A2B1:
	ld a,(iy+001h)		;a2b1
L_A2B4:
	ld (ix+00bh),a		;a2b4
L_A2B7:
	ld a,(iy+008h)		;a2b7
L_A2BA:
	ld (ix+00ch),a		;a2ba
L_A2BD:
	xor a			;a2bd
L_A2BE:
	ld (ix+00dh),a		;a2be
L_A2C1:
	ld (ix+005h),a		;a2c1
L_A2C4:
	ld (ix+004h),016h		;a2c4
L_A2C8:
	pop ix		;a2c8
L_A2CA:
	and a			;a2ca
L_A2CB:
	ret			;a2cb

; ----------------------------------------------------------------------
; ===== Los pinchos =====
; ----------------------------------------------------------------------
pinchos:		; Objeto 0x0A: una franja que mata al jugador que se pone encima (de 8 a 24 puntos por debajo y tan ancha como el nibble alto de +3 x 16) [b03:BED1]
	ld a,(iy+005h)		;a2cc
L_A2CF:
	and a			;a2cf
L_A2D0:
	jr nz,L_A2D5		;a2d0
L_A2D2:
	inc (iy+005h)		;a2d2
L_A2D5:
	cp 001h		;a2d5
L_A2D7:
	jr nz,pinchos_mira		;a2d7
L_A2D9:
	call objeto_entra		;a2d9   ; objeto_entra: El objeto entra en la vista
L_A2DC:
	ret c			;a2dc
L_A2DD:
	ld a,(iy+005h)		;a2dd
pinchos_mira:		; Mira a los dos jugadores [b03:BEE5]
	cp 002h		;a2e0
L_A2E2:
	jr nz,L_A338		;a2e2
L_A2E4:
	call pinchos_toca		;a2e4   ; pinchos_toca: El jugador IX dentro
L_A2E7:
	ld a,(0bc09h)		;a2e7   ; 0xBC09 modo: 0 = 1P, 1 = 2P
L_A2EA:
	and a			;a2ea
L_A2EB:
	jr z,L_A2F8		;a2eb
	push ix		;a2ed
	ld ix,0dc20h		;a2ef   ; 0xDC20 jugador 2
	call pinchos_toca		;a2f3   ; pinchos_toca: El jugador IX dentro
	pop ix		;a2f6
L_A2F8:
	call objeto_en_vista		;a2f8   ; objeto_en_vista: El objeto esta en las 24 filas que se ven? Cy = 1 si no
L_A2FB:
	ret nc			;a2fb
	ld (iy+005h),001h		;a2fc
	ret			;a300
pinchos_toca:		; El jugador IX dentro: muere, sonido 1 [b03:BF06]
	ld a,(iy+000h)		;a301
L_A304:
	ld b,(ix+00ah)		;a304
L_A307:
	sub b			;a307
L_A308:
	cp 0f8h		;a308
L_A30A:
	jr nc,L_A337		;a30a
L_A30C:
	cp 0e8h		;a30c
L_A30E:
	jr c,L_A337		;a30e
L_A310:
	ld a,(iy+001h)		;a310
L_A313:
	sub 008h		;a313
L_A315:
	ld b,(ix+00bh)		;a315
L_A318:
	cp b			;a318
L_A319:
	jr nc,L_A337		;a319
L_A31B:
	ld a,(iy+003h)		;a31b
L_A31E:
	and 00fh		;a31e
L_A320:
	rrca			;a320
L_A321:
	rrca			;a321
L_A322:
	rrca			;a322
L_A323:
	rrca			;a323
L_A324:
	add a,(iy+001h)		;a324
L_A327:
	sub 008h		;a327
L_A329:
	cp b			;a329
L_A32A:
	jr c,L_A337		;a32a
L_A32C:
	ld a,001h		;a32c
L_A32E:
	ld (0bd6bh),a		;a32e   ; 0xBD6B vida perdida o tiempo acabado
L_A331:
	ld a,001h		;a331
L_A333:
	call 057b4h		;a333   ; pide_sonido: Efecto A (juego)
L_A336:
	ret			;a336
L_A337:
	ret			;a337
L_A338:
	ret			;a338

; ----------------------------------------------------------------------
; ===== La entrada escondida a la fase de bonificacion =====
; ----------------------------------------------------------------------
entrada_bonus:		; Objeto 0x0B: tapado por una pared; al romperla, el que lo toca va a la fase de bonificacion numero (ultima cifra del reloj, 10 si es 0; en la segunda vuelta al azar). Despues de usarla una vez (0xBD3F), desaparece [b03:BF3E]
	ld a,(iy+005h)		;a339
L_A33C:
	and a			;a33c
L_A33D:
	jr nz,entrada_espera		;a33d
L_A33F:
	ld a,(0bd3fh)		;a33f
L_A342:
	and a			;a342
L_A343:
	jr z,L_A34C		;a343
	xor a			;a345
	ld (0bd3fh),a		;a346
	jp borra_ficha		;a349   ; borra_ficha: Borra los 16 bytes de IY
L_A34C:
	inc (iy+005h)		;a34c
L_A34F:
	ld a,(iy+005h)		;a34f
entrada_espera:		; Espera a entrar en la vista [b03:BF57]
	cp 001h		;a352
L_A354:
	jr nz,L_A35A		;a354
L_A356:
	call objeto_entra		;a356   ; objeto_entra: El objeto entra en la vista
L_A359:
	ret c			;a359
L_A35A:
	ld l,(iy+006h)		;a35a
L_A35D:
	ld h,(iy+007h)		;a35d
L_A360:
	ld a,(hl)			;a360
L_A361:
	cp 050h		;a361
L_A363:
	jr nc,L_A3A4		;a363
L_A365:
	call toca_entrada		;a365   ; toca_entrada: El jugador IX a menos de 8 puntos? Cy = 0
L_A368:
	jr nc,L_A37D		;a368
L_A36A:
	ld a,(0bc09h)		;a36a   ; 0xBC09 modo: 0 = 1P, 1 = 2P
L_A36D:
	and a			;a36d
L_A36E:
	jr z,L_A3A4		;a36e
	push ix		;a370
	ld ix,0dc20h		;a372   ; 0xDC20 jugador 2
	call toca_entrada		;a376   ; toca_entrada: El jugador IX a menos de 8 puntos? Cy = 0
	pop ix		;a379
	jr c,L_A3A4		;a37b
L_A37D:
	ld a,(0bc13h)		;a37d   ; 0xBC13 segunda vuelta
	and a			;a380
	jr z,entrada_reloj		;a381
	ld a,r		;a383
	and 00fh		;a385
	cp 00ah		;a387
	jr c,a_bonus		;a389
	jr L_A394		;a38b
entrada_reloj:		; Primera vuelta: la ultima cifra del reloj [b03:BF94]
	ld a,(0bd31h)		;a38d   ; 0xBD31 reloj (BCD)
	and 00fh		;a390
	jr nz,a_bonus		;a392
L_A394:
	ld a,00ah		;a394
a_bonus:		; 0xBC19 = numero, fundido y fase superada [b03:BF9D]
	ld (0bc19h),a		;a396   ; 0xBC19 fase de bonificacion (contrarreloj)
	ld a,001h		;a399
	ld (0bd39h),a		;a39b   ; 0xBD39 fundido de la paleta (1 apaga, 2/3 enciende)
	ld (0bd6ch),a		;a39e   ; 0xBD6C fase superada
	jp borra_ficha		;a3a1   ; borra_ficha: Borra los 16 bytes de IY
L_A3A4:
	call objeto_en_vista		;a3a4   ; objeto_en_vista: El objeto esta en las 24 filas que se ven? Cy = 1 si no
L_A3A7:
	ret nc			;a3a7
	ld (iy+005h),001h		;a3a8
	ret			;a3ac
toca_entrada:		; El jugador IX a menos de 8 puntos? Cy = 0 [b03:BFB4]
	ld a,(ix+000h)		;a3ad
L_A3B0:
	ld b,(iy+000h)		;a3b0
L_A3B3:
	sub b			;a3b3
L_A3B4:
	cp 0f8h		;a3b4
L_A3B6:
	jr nc,L_A3BC		;a3b6
L_A3B8:
	cp 008h		;a3b8
L_A3BA:
	jr nc,L_A3CD		;a3ba
L_A3BC:
	ld a,(ix+001h)		;a3bc
L_A3BF:
	ld b,(iy+001h)		;a3bf
L_A3C2:
	sub b			;a3c2
L_A3C3:
	cp 0f8h		;a3c3
L_A3C5:
	jr nc,L_A3CB		;a3c5
L_A3C7:
	cp 008h		;a3c7
L_A3C9:
	jr nc,L_A3CD		;a3c9
L_A3CB:
	and a			;a3cb
	ret			;a3cc
L_A3CD:
	scf			;a3cd
L_A3CE:
	ret			;a3ce

; ----------------------------------------------------------------------
; DATOS sin identificar  0xa3cf..0xa500  (305 bytes)
DATA_A3CF:
	defb 0c9h,000h,000h,000h,000h,020h,080h,000h,080h,010h,024h,000h,000h,000h,000h,000h	; a3cf  ..... ....$.....
	defb 000h,000h,000h,000h,000h,080h,080h,080h,080h,004h,008h,001h,00ch,000h,000h,000h	; a3df  ................
	defb 000h,000h,000h,000h,000h,080h,020h,000h,000h,00dh,00ch,00dh,00ch,000h,000h,000h	; a3ef  ...... .........
	defb 000h,000h,000h,000h,000h,080h,000h,039h,090h,004h,000h,000h,008h,000h,000h,000h	; a3ff  .......9........
	defb 000h,000h,000h,000h,010h,020h,000h,080h,090h,000h,000h,008h,000h,000h,000h,000h	; a40f  ..... ..........
	defb 000h,000h,000h,000h,000h,020h,000h,000h,080h,004h,00ch,008h,000h,000h,000h,000h	; a41f  ..... ..........
	defb 000h,000h,000h,000h,000h,090h,080h,000h,0b0h,015h,00dh,004h,005h,000h,000h,000h	; a42f  ................
	defb 000h,000h,000h,000h,000h,020h,020h,080h,000h,004h,00ch,00ch,000h,000h,000h,000h	; a43f  .....  .........
	defb 000h,000h,000h,000h,000h,020h,080h,080h,001h,000h,005h,004h,000h,000h,000h,000h	; a44f  ..... ..........
	defb 000h,000h,000h,000h,000h,000h,080h,020h,090h,00ch,008h,004h,00ch,000h,000h,000h	; a45f  ....... ........
	defb 000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,014h,004h,004h,000h,000h,000h	; a46f  ................
	defb 000h,000h,000h,000h,000h,000h,080h,020h,090h,009h,001h,000h,004h,000h,000h,000h	; a47f  ....... ........
	defb 000h,000h,000h,000h,000h,000h,020h,020h,000h,004h,006h,008h,008h,000h,000h,000h	; a48f  ......  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,080h,001h,004h,00dh,000h,000h,000h,000h	; a49f  ................
	defb 000h,000h,000h,000h,000h,080h,000h,000h,000h,004h,000h,000h,004h,000h,000h,000h	; a4af  ................
	defb 000h,000h,000h,000h,000h,080h,000h,080h,040h,00bh,008h,008h,000h,000h,000h,000h	; a4bf  ........@.......
	defb 000h,000h,000h,000h,000h,090h,000h,000h,000h,001h,008h,004h,00ch,000h,000h,000h	; a4cf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,082h,000h,000h,004h,01ch,009h,000h,000h,000h	; a4df  ................
	defb 000h,000h,000h,000h,000h,000h,000h,080h,000h,004h,008h,000h,000h,000h,000h,000h	; a4ef  ................
	defb 000h	; a4ff
