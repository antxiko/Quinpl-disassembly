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
L_8504:
	ld a,(iy+004h)		;8504
L_8507:
	and a			;8507
L_8508:
	jr z,L_850D		;8508
L_850A:
	call L_85BD		;850a
L_850D:
	ld de,00060h		;850d
L_8510:
	add iy,de		;8510
L_8512:
	ld a,(iy+004h)		;8512
L_8515:
	and a			;8515
L_8516:
	jr z,L_851B		;8516
L_8518:
	call L_85BD		;8518
L_851B:
	ld iy,0dca0h		;851b
L_851F:
	ld b,004h		;851f
L_8521:
	push bc			;8521
L_8522:
	ld a,(iy+004h)		;8522
L_8525:
	and a			;8525
L_8526:
	jr nz,L_8533		;8526
L_8528:
	ld de,00010h		;8528
L_852B:
	add iy,de		;852b
L_852D:
	pop bc			;852d
L_852E:
	djnz L_8521		;852e
L_8530:
	jp L_8584		;8530
L_8533:
	call L_8538		;8533
L_8536:
	jr L_8528		;8536
L_8538:
	ld hl,08546h		;8538
L_853B:
	add a,a			;853b
L_853C:
	add a,l			;853c
L_853D:
	jr nc,L_8540		;853d
	inc h			;853f
L_8540:
	ld l,a			;8540
L_8541:
	ld e,(hl)			;8541
L_8542:
	inc hl			;8542
L_8543:
	ld d,(hl)			;8543
L_8544:
	ex de,hl			;8544
L_8545:
	jp (hl)			;8545

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8546..0x8584  (62 bytes)
DATA_8546:
	defb 074h,08fh,074h,08fh,074h,08fh,074h,08fh,074h,08fh,074h,08fh,074h,08fh,074h,08fh	; 8546  t.t.t.t.t.t.t.t.
	defb 074h,08fh,074h,08fh,074h,08fh,074h,08fh,074h,08fh,074h,08fh,074h,08fh,074h,08fh	; 8556  t.t.t.t.t.t.t.t.
	defb 074h,08fh,074h,08fh,074h,08fh,074h,08fh,074h,08fh,074h,08fh,074h,08fh,074h,08fh	; 8566  t.t.t.t.t.t.t.t.
	defb 012h,090h,012h,090h,0e0h,08fh,074h,08fh,012h,090h,0d5h,095h,0d5h,095h	; 8576  ......t.......

; ======================================================================
; CODIGO 0x8584..0x85ad  (41 bytes)
; ======================================================================


L_8584:
	ld iy,0cf00h		;8584   ; 0xCF00 objetos (16 x 16 bytes)
L_8588:
	ld b,010h		;8588
L_858A:
	push bc			;858a
L_858B:
	ld a,(iy+004h)		;858b
L_858E:
	and a			;858e
L_858F:
	jr nz,L_859A		;858f
L_8591:
	ld de,00010h		;8591
L_8594:
	add iy,de		;8594
L_8596:
	pop bc			;8596
L_8597:
	djnz L_858A		;8597
L_8599:
	ret			;8599
L_859A:
	call L_859F		;859a
L_859D:
	jr L_8591		;859d
L_859F:
	ld hl,085adh		;859f
L_85A2:
	add a,a			;85a2
L_85A3:
	add a,l			;85a3
L_85A4:
	jr nc,L_85A7		;85a4
	inc h			;85a6
L_85A7:
	ld l,a			;85a7
L_85A8:
	ld e,(hl)			;85a8
L_85A9:
	inc hl			;85a9
L_85AA:
	ld d,(hl)			;85aa
L_85AB:
	ex de,hl			;85ab
L_85AC:
	jp (hl)			;85ac

; ----------------------------------------------------------------------
; DATOS sin identificar  0x85ad..0x85bd  (16 bytes)
DATA_85AD:
	defb 0afh,086h,0afh,086h,0afh,086h,0afh,086h,0afh,086h,0afh,086h,0afh,086h,0afh,086h	; 85ad  ................

; ======================================================================
; CODIGO 0x85bd..0x85ce  (17 bytes)
; ======================================================================


L_85BD:
	ld hl,085ceh		;85bd
L_85C0:
	ld a,(iy+004h)		;85c0
L_85C3:
	add a,a			;85c3
L_85C4:
	add a,l			;85c4
L_85C5:
	jr nc,L_85C8		;85c5
	inc h			;85c7
L_85C8:
	ld l,a			;85c8
L_85C9:
	ld e,(hl)			;85c9
L_85CA:
	inc hl			;85ca
L_85CB:
	ld d,(hl)			;85cb
L_85CC:
	ex de,hl			;85cc
L_85CD:
	jp (hl)			;85cd

; ----------------------------------------------------------------------
; DATOS sin identificar  0x85ce..0x8644  (118 bytes)
DATA_85CE:
	defb 0a2h,087h,0a2h,087h,09bh,08bh,0a2h,087h,0a2h,087h,06fh,08dh,011h,092h,011h,092h	; 85ce  ..........o.....
	defb 0fdh,0e5h,0e1h,006h,010h,036h,000h,023h,010h,0fbh,0fdh,036h,000h,0ech,0c9h,0fdh	; 85de  .....6.#...6....
	defb 07eh,00fh,00fh,00fh,00fh,047h,0e6h,0e0h,05fh,078h,0e6h,003h,057h,021h,0e0h,0dch	; 85ee  ~....G.._x..W!..
	defb 019h,0e5h,0fdh,0e5h,0e1h,0e5h,006h,020h,036h,000h,023h,010h,0fbh,0fdh,036h,000h	; 85fe  ....... 6.#...6.
	defb 0ech,0fdh,036h,010h,0ech,0e1h,0d1h,001h,020h,000h,0edh,0b0h,0c9h,0fdh,0e5h,0fdh	; 860e  ..6..... .......
	defb 07eh,00fh,00fh,00fh,00fh,047h,0e6h,0e0h,05fh,078h,0e6h,003h,057h,021h,0e0h,0dch	; 861e  ~....G.._x..W!..
	defb 019h,0e5h,0fdh,0e1h,006h,020h,036h,000h,023h,010h,0fbh,0fdh,036h,000h,0ech,0fdh	; 862e  ..... 6.#...6...
	defb 036h,010h,0ech,0fdh,0e1h,0c9h	; 863e

; ======================================================================
; CODIGO 0x8644..0x864f  (11 bytes)
; ======================================================================


L_8644:
	push iy		;8644
L_8646:
	pop hl			;8646
L_8647:
	ld b,010h		;8647
L_8649:
	ld (hl),000h		;8649
L_864B:
	inc hl			;864b
L_864C:
	djnz L_8649		;864c
L_864E:
	ret			;864e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x864f..0x86af  (96 bytes)
DATA_864F:
	defb 0fdh,07eh,008h,047h,03ah,07bh,0bch,0b8h,028h,002h,030h,007h,0c6h,018h,0b8h,038h	; 864f  .~.G:{..(.0....8
	defb 002h,0a7h,0c9h,037h,0c9h,0fdh,07eh,008h,047h,03ah,07bh,0bch,04fh,0d6h,002h,030h	; 865f  ...7..~.G:{.O..0
	defb 002h,03eh,000h,0b8h,028h,002h,030h,036h,079h,0c6h,01fh,018h,010h,0fdh,07eh,008h	; 866f  .>..(.06y.....~.
	defb 047h,03ah,07bh,0bch,0c6h,002h,0b8h,028h,002h,030h,023h,0c6h,015h,0b8h,038h,01eh	; 867f  G:{....(.0#...8.
	defb 0fdh,034h,005h,03ah,07bh,0bch,047h,0fdh,07eh,008h,090h,0e6h,01fh,007h,007h,007h	; 868f  .4.:{.G.~.......
	defb 047h,03eh,0d0h,090h,047h,03ah,043h,0bch,080h,0fdh,077h,000h,0a7h,0c9h,037h,0c9h	; 869f  G>..G:C...w...7.

; ======================================================================
; CODIGO 0x86af..0x8a7c  (973 bytes)
; ======================================================================


L_86AF:
	ld a,(iy+005h)		;86af
L_86B2:
	and a			;86b2
L_86B3:
	jp nz,L_8751		;86b3
L_86B6:
	ld a,(iy+008h)		;86b6
L_86B9:
	cp 017h		;86b9
L_86BB:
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
L_86E1:
	ld b,a			;86e1
L_86E2:
	ld a,(iy+008h)		;86e2
L_86E5:
	sub b			;86e5
L_86E6:
	and 01fh		;86e6
L_86E8:
	rlca			;86e8
L_86E9:
	rlca			;86e9
L_86EA:
	rlca			;86ea
L_86EB:
	ld b,a			;86eb
L_86EC:
	ld a,0d0h		;86ec
L_86EE:
	sub b			;86ee
L_86EF:
	ld b,a			;86ef
L_86F0:
	ld a,(0bc43h)		;86f0   ; 0xBC43 lineas de scroll dentro de la casilla
L_86F3:
	add a,b			;86f3
L_86F4:
	ld (ix+00ah),a		;86f4
L_86F7:
	ld a,(iy+001h)		;86f7
L_86FA:
	ld (ix+00bh),a		;86fa
L_86FD:
	ld a,(0bc09h)		;86fd   ; 0xBC09 modo: 0 = 1P, 1 = 2P
L_8700:
	and a			;8700
L_8701:
	jr z,L_8751		;8701
	ld a,(0bd34h)		;8703   ; 0xBD34 fase especial
	cp 006h		;8706
	jr nz,L_870E		;8708
	ld a,00fh		;870a
	jr L_8711		;870c
L_870E:
	ld a,(iy+003h)		;870e
L_8711:
	ld b,a			;8711
	and 0f0h		;8712
	add a,(ix+00ah)		;8714
	ld (ix+02ah),a		;8717
	ld a,b			;871a
	and 00fh		;871b
	rrca			;871d
	rrca			;871e
	rrca			;871f
	rrca			;8720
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
	ld (ix+000h),0ech		;873b
	ld (ix+010h),0ech		;873f
	jr L_8751		;8743
L_8745:
	ld (ix+02ah),0dch		;8745
	ld (ix+020h),0ech		;8749
	ld (ix+030h),0ech		;874d
L_8751:
	jp L_8644		;8751
L_8754:
	add a,l			;8754
L_8755:
	jr nc,L_8758		;8755
L_8757:
	inc h			;8757
L_8758:
	ld l,a			;8758
L_8759:
	ld a,(hl)			;8759
L_875A:
	ret			;875a
L_875B:
	push iy		;875b
L_875D:
	pop hl			;875d
L_875E:
	ld b,010h		;875e
L_8760:
	ld (hl),000h		;8760
L_8762:
	inc hl			;8762
L_8763:
	djnz L_8760		;8763
L_8765:
	ld (iy+000h),0ech		;8765
L_8769:
	ret			;8769
jefe_vencido:		; El jefe vencido: las cosas de 0xDCA0 a cero (0x878A) y en su sitio la explosion (una cosa 0x1E, b15:7F5A) [b15:70EF]
	ld b,(iy+00ah)		;876a
	ld c,(iy+00bh)		;876d
	push bc			;8770
	call L_878A		;8771
	ld a,01eh		;8774
	ld (0dca4h),a		;8776
	pop bc			;8779
	ld a,b			;877a
	ld (0dcaah),a		;877b
	ld a,c			;877e
	ld (0dcabh),a		;877f
	ld a,00ah		;8782
	ld (0bd34h),a		;8784   ; 0xBD34 fase especial
	jp 057f4h		;8787   ; silencio: Calla todo (juego)
L_878A:
	ld hl,0dca0h		;878a
	ld b,000h		;878d
cosas_a_cero_bucle:		; Bucle [b15:7114]
	ld (hl),000h		;878f   ; 256 bytes de 0xDCA0 a 0
	inc hl			;8791
	djnz cosas_a_cero_bucle		;8792
	ld b,010h		;8794   ; y las 16 Y a 0xEC
	ld hl,0dca0h		;8796
	ld de,00010h		;8799
L_879C:
	ld (hl),0ech		;879c
	add hl,de			;879e
	djnz L_879C		;879f
	ret			;87a1
jefe_a:		; Jefes de tipo 1, 3 y 4 (b03:A17F): estado 0 nace abajo a la derecha (Y 0x9F, X 0xC0) con sus piezas [b15:7127]
	ld a,(iy+005h)		;87a2
L_87A5:
	and a			;87a5
L_87A6:
	jr nz,jefe_a_anda		;87a6
L_87A8:
	ld (iy+00ch),a		;87a8
L_87AB:
	ld (iy+007h),a		;87ab
L_87AE:
	inc (iy+005h)		;87ae
L_87B1:
	ld (iy+00ah),09fh		;87b1
L_87B5:
	ld (iy+00bh),0c0h		;87b5
L_87B9:
	ld a,0ech		;87b9
L_87BB:
	ld (iy+040h),a		;87bb
L_87BE:
	ld (iy+050h),a		;87be
L_87C1:
	ld a,005h		;87c1
L_87C3:
	ld (iy+006h),a		;87c3
L_87C6:
	ld (iy+009h),a		;87c6
L_87C9:
	ld (iy+008h),030h		;87c9
L_87CD:
	ld (iy+00eh),020h		;87cd
L_87D1:
	ld a,(iy+004h)		;87d1
L_87D4:
	cp 003h		;87d4
L_87D6:
	jr nz,jefe_a_4		;87d6
L_87D8:
	ld (iy+009h),003h		;87d8
L_87DC:
	jp jefe_a_dibujo		;87dc   ; jefe_a_dibujo: El dibujo segun tipo y direccion
jefe_a_4:		; El 4 con +9 = 2 [b15:7164]
	cp 004h		;87df
L_87E1:
	jp nz,jefe_a_dibujo		;87e1   ; jefe_a_dibujo: El dibujo segun tipo y direccion
L_87E4:
	ld (iy+009h),002h		;87e4
L_87E8:
	jp jefe_a_dibujo		;87e8   ; jefe_a_dibujo: El dibujo segun tipo y direccion
jefe_a_anda:		; Estado 1: anda de lado (0x8F0E), se vuelve hacia el jugador cada 0x20-0x3F cuadros; si toca al jugador, muere [b15:7170]
	cp 001h		;87eb
L_87ED:
	jp nz,jefe_a_ataca		;87ed   ; jefe_a_ataca: Estado 2
L_87F0:
	call L_8F3D		;87f0   ; toca_jefe_grande: Choque con los jugadores con la caja grande (juego_8000)
L_87F3:
	dec (iy+006h)		;87f3
L_87F6:
	jp nz,jefe_a_toca		;87f6   ; jefe_a_toca: Paso de la animacion y choque con los jugadores
L_87F9:
	ld a,(iy+009h)		;87f9
L_87FC:
	ld (iy+006h),a		;87fc
L_87FF:
	call L_8F0E		;87ff   ; pieza_x_1: 1 punto (juego_8000)
L_8802:
	ld a,(iy+004h)		;8802
L_8805:
	cp 004h		;8805
L_8807:
	jr nz,jefe_a_gira		;8807
L_8809:
	dec (iy+00eh)		;8809
L_880C:
	jr nz,jefe_a_gira		;880c
L_880E:
	ld a,r		;880e
L_8810:
	and 01fh		;8810
L_8812:
	add a,030h		;8812
L_8814:
	ld (iy+00eh),a		;8814
L_8817:
	ld a,(iy+007h)		;8817
L_881A:
	cpl			;881a
L_881B:
	ld (iy+007h),a		;881b
jefe_a_gira:		; Al acabarse la cuenta, estado 2 y mira hacia el jugador (el del turno) [b15:71A3]
	dec (iy+008h)		;881e
L_8821:
	jr nz,jefe_a_toca		;8821
L_8823:
	ld (iy+005h),002h		;8823
L_8827:
	ld (iy+006h),040h		;8827
L_882B:
	ld b,(ix+00bh)		;882b
L_882E:
	ld a,(0bd35h)		;882e   ; 0xBD35 turno en la fase especial
L_8831:
	and a			;8831
L_8832:
	jr z,jefe_a_mira		;8832
	ld b,(ix+02bh)		;8834
jefe_a_mira:		; Hacia donde esta el jugador [b15:71BC]
	ld a,(iy+00bh)		;8837
L_883A:
	cp b			;883a
L_883B:
	jr c,L_8843		;883b
L_883D:
	ld (iy+007h),000h		;883d
L_8841:
	jr jefe_a_cuenta		;8841
L_8843:
	ld (iy+007h),0ffh		;8843
jefe_a_cuenta:		; Cuenta nueva al azar [b15:71CC]
	ld a,r		;8847
L_8849:
	and 01fh		;8849
L_884B:
	add a,020h		;884b
L_884D:
	ld (iy+008h),a		;884d
jefe_a_toca:		; Paso de la animacion y choque con los jugadores (0x8897, 0x88A8) [b15:71D5]
	ld a,(0bd92h)		;8850   ; 0xBD92 contador de cuadros 2
L_8853:
	and 008h		;8853
L_8855:
	srl a		;8855
L_8857:
	srl a		;8857
L_8859:
	srl a		;8859
L_885B:
	ld (iy+00ch),a		;885b
L_885E:
	ld a,(ix+02ah)		;885e
L_8861:
	call cerca_y		;8861   ; cerca_y: Cy si la Y de A esta de 8 a 0x27 puntos por debajo del jefe
L_8864:
	jp nc,jefe_a_toca_j1		;8864   ; jefe_a_toca_j1: Con el jugador 1
	ld a,(ix+02bh)		;8867
	call cerca_x		;886a   ; cerca_x: Cy si la X de A esta a menos de 8 puntos del jefe
	jp nc,jefe_a_toca_j1		;886d   ; jefe_a_toca_j1: Con el jugador 1
L_8870:
	ld a,001h		;8870
	ld (0bd6bh),a		;8872   ; 0xBD6B vida perdida o tiempo acabado
	jp jefe_a_dibujo		;8875   ; jefe_a_dibujo: El dibujo segun tipo y direccion
jefe_a_toca_j1:		; Con el jugador 1 [b15:71FD]
	ld a,(ix+00ah)		;8878
L_887B:
	call cerca_y		;887b   ; cerca_y: Cy si la Y de A esta de 8 a 0x27 puntos por debajo del jefe
L_887E:
	jp nc,jefe_a_sigue		;887e   ; jefe_a_sigue: Sigue
L_8881:
	ld a,(ix+00bh)		;8881
L_8884:
	call cerca_x		;8884   ; cerca_x: Cy si la X de A esta a menos de 8 puntos del jefe
L_8887:
	jp nc,jefe_a_sigue		;8887   ; jefe_a_sigue: Sigue
	jr L_8870		;888a
jefe_a_sigue:		; Sigue [b15:7211]
	ld a,(iy+004h)		;888c
L_888F:
	cp 004h		;888f
L_8891:
	jp nz,jefe_a_dibujo		;8891   ; jefe_a_dibujo: El dibujo segun tipo y direccion
L_8894:
	jp L_88EE		;8894
cerca_y:		; Cy si la Y de A esta de 8 a 0x27 puntos por debajo del jefe [b15:721C]
	ld b,(iy+00ah)		;8897
L_889A:
	sub b			;889a
L_889B:
	cp 008h		;889b
L_889D:
	jr c,L_88A6		;889d
L_889F:
	cp 028h		;889f
L_88A1:
	jp nc,L_88A6		;88a1
L_88A4:
	scf			;88a4
L_88A5:
	ret			;88a5
L_88A6:
	xor a			;88a6
L_88A7:
	ret			;88a7
cerca_x:		; Cy si la X de A esta a menos de 8 puntos del jefe [b15:722D]
	ld b,(iy+00bh)		;88a8
L_88AB:
	sub b			;88ab
L_88AC:
	cp 008h		;88ac
L_88AE:
	jr c,L_88A6		;88ae
L_88B0:
	cp 0f8h		;88b0
L_88B2:
	jp c,L_88A6		;88b2
	scf			;88b5
	ret			;88b6
jefe_a_ataca:		; Estado 2: ataca soltando piezas (0x8B61, tipos 0x18 y 0x19) [b15:723C]
	cp 002h		;88b7
L_88B9:
	jp nz,L_89CD		;88b9   ; jefe_a_espera: Estado 3 (juego_8000)
L_88BC:
	call L_8F3D		;88bc   ; toca_jefe_grande: Choque con los jugadores con la caja grande (juego_8000)
L_88BF:
	ld (iy+00ch),002h		;88bf
L_88C3:
	dec (iy+006h)		;88c3
L_88C6:
	jr nz,L_88EE		;88c6
L_88C8:
	inc (iy+005h)		;88c8
L_88CB:
	ld (iy+006h),010h		;88cb
L_88CF:
	ld a,(iy+004h)		;88cf
L_88D2:
	cp 001h		;88d2
L_88D4:
	jr z,jefe_a_suelta_18		;88d4
L_88D6:
	cp 003h		;88d6
L_88D8:
	jr z,jefe_a_suelta_19		;88d8
L_88DA:
	ld l,01ah		;88da
L_88DC:
	call suelta_pieza		;88dc   ; suelta_pieza: Una cosa de tipo L en 0xDCA0 en el sitio y direccion del jef
L_88DF:
	jr jefe_a_suelta_18		;88df
jefe_a_suelta_19:		; Una pieza 0x19 [b15:7266]
	ld l,019h		;88e1
L_88E3:
	call suelta_pieza		;88e3   ; suelta_pieza: Una cosa de tipo L en 0xDCA0 en el sitio y direccion del jef
jefe_a_suelta_18:		; Una pieza 0x18 [b15:726B]
	ld l,018h		;88e6
L_88E8:
	call suelta_pieza		;88e8   ; suelta_pieza: Una cosa de tipo L en 0xDCA0 en el sitio y direccion del jef
L_88EB:
	jp jefe_a_dibujo		;88eb   ; jefe_a_dibujo: El dibujo segun tipo y direccion
L_88EE:
	push ix		;88ee
L_88F0:
	ld ix,0dc40h		;88f0   ; 0xDC40 objetos del tablero
L_88F4:
	ld b,006h		;88f4
jefe_a_golpes_bucle:		; Los seis tiros [b15:727B]
	push bc			;88f6
L_88F7:
	call jefe_golpe		;88f7   ; jefe_golpe: El tiro IX le da al jefe IY segun su forma
L_88FA:
	jp c,jefe_herido		;88fa   ; jefe_herido: Herido
L_88FD:
	ld de,00010h		;88fd
L_8900:
	add ix,de		;8900
L_8902:
	pop bc			;8902
L_8903:
	djnz jefe_a_golpes_bucle		;8903
L_8905:
	pop ix		;8905
L_8907:
	jp jefe_a_dibujo		;8907   ; jefe_a_dibujo: El dibujo segun tipo y direccion
jefe_golpe:		; El tiro IX le da al jefe IY segun su forma (tipos 1 y 3 con su caja) [b15:728F]
	ld a,(iy+004h)		;890a
L_890D:
	cp 001h		;890d
L_890F:
	jr z,L_895D		;890f
L_8911:
	cp 003h		;8911
L_8913:
	jr z,L_8944		;8913
L_8915:
	ld a,(iy+00ah)		;8915
L_8918:
	ld b,(ix+000h)		;8918
L_891B:
	sub b			;891b
L_891C:
	cp 002h		;891c
L_891E:
	jp c,L_89A1		;891e
L_8921:
	cp 00ch		;8921
L_8923:
	jr nc,L_89A1		;8923
L_8925:
	ld a,(iy+00bh)		;8925
L_8928:
	ld b,(ix+001h)		;8928
L_892B:
	sub b			;892b
L_892C:
	cp 008h		;892c
L_892E:
	jr c,L_8934		;892e
L_8930:
	cp 0f8h		;8930
L_8932:
	jr c,L_89A1		;8932
L_8934:
	ld a,(ix+005h)		;8934
	cp 001h		;8937
	jr nz,L_8999		;8939
	ld a,(ix+007h)		;893b
	cp 003h		;893e
	jr nz,L_8999		;8940
	jr L_898F		;8942
L_8944:
	ld b,(iy+00ah)		;8944
L_8947:
	ld a,(ix+000h)		;8947
L_894A:
	sub b			;894a
L_894B:
	cp 001h		;894b
L_894D:
	jr c,L_89A1		;894d
L_894F:
	cp 002h		;894f
L_8951:
	jr c,L_89A3		;8951
L_8953:
	cp 008h		;8953
L_8955:
	jr c,L_8970		;8955
L_8957:
	cp 01ch		;8957
L_8959:
	jr c,L_89A3		;8959
L_895B:
	jr L_89A1		;895b
L_895D:
	ld b,(iy+00ah)		;895d
L_8960:
	ld a,(ix+000h)		;8960
L_8963:
	sub b			;8963
L_8964:
	cp 001h		;8964
L_8966:
	jr c,L_89A1		;8966
L_8968:
	cp 00ch		;8968
L_896A:
	jr c,L_89A3		;896a
L_896C:
	cp 018h		;896c
L_896E:
	jr nc,L_89A1		;896e
L_8970:
	ld a,(iy+00bh)		;8970
L_8973:
	ld b,(ix+001h)		;8973
L_8976:
	sub b			;8976
L_8977:
	cp 00ch		;8977
L_8979:
	jr c,L_897F		;8979
L_897B:
	cp 0f4h		;897b
L_897D:
	jr c,L_89A1		;897d
L_897F:
	ld a,(iy+007h)		;897f
	ld b,(ix+007h)		;8982
	cp b			;8985
	jr z,L_8999		;8986
	ld a,(ix+005h)		;8988
	cp 001h		;898b
	jr nz,L_8999		;898d
L_898F:
	ld (ix+004h),016h		;898f
	ld (ix+006h),000h		;8993
	scf			;8997
	ret			;8998
L_8999:
	ld (ix+004h),000h		;8999
	ld (ix+000h),0ech		;899d
L_89A1:
	xor a			;89a1
L_89A2:
	ret			;89a2
L_89A3:
	ld a,(iy+00bh)		;89a3
L_89A6:
	ld b,(ix+001h)		;89a6
L_89A9:
	sub b			;89a9
L_89AA:
	cp 00ch		;89aa
L_89AC:
	jr c,L_89B2		;89ac
L_89AE:
	cp 0f4h		;89ae
L_89B0:
	jr c,L_89A1		;89b0
L_89B2:
	jr L_8999		;89b2
jefe_herido:		; Herido: un golpe mas (+0x0F), sonido 9, estado 4 (16 cuadros) [b15:7339]
	pop bc			;89b4
	pop ix		;89b5
	inc (iy+00fh)		;89b7
	ld a,009h		;89ba
	call 057b4h		;89bc   ; pide_sonido: Efecto A (juego)
	ld (iy+005h),004h		;89bf
	ld (iy+006h),010h		;89c3
	ld (iy+00ch),003h		;89c7
	jr jefe_a_dibujo		;89cb
L_89CD:
	cp 003h		;89cd
L_89CF:
	jr nz,jefe_a_herido		;89cf
L_89D1:
	ld (iy+00ch),000h		;89d1
L_89D5:
	ld a,(iy+004h)		;89d5
L_89D8:
	cp 001h		;89d8
L_89DA:
	jr z,L_89E0		;89da
L_89DC:
	ld (iy+00ch),001h		;89dc
L_89E0:
	dec (iy+006h)		;89e0
L_89E3:
	jr nz,jefe_a_dibujo		;89e3
L_89E5:
	ld (iy+006h),003h		;89e5
L_89E9:
	ld (iy+005h),001h		;89e9
L_89ED:
	ld a,(iy+004h)		;89ed
L_89F0:
	cp 002h		;89f0
L_89F2:
	jr nz,jefe_a_dibujo		;89f2
	ld a,r		;89f4
	and 003h		;89f6
	and a			;89f8
	jr nz,L_89FD		;89f9
	ld a,002h		;89fb
L_89FD:
	ld (iy+009h),a		;89fd
	jr jefe_a_dibujo		;8a00
jefe_a_herido:		; Estado 4: parpadea siete pasos (0x8A7C, 0x8A84, 0x8A8C segun el tipo); al cuarto golpe, vencido [b15:7387]
	dec (iy+006h)		;8a02
	jr nz,jefe_a_dibujo		;8a05
	ld (iy+006h),008h		;8a07
	inc (iy+00dh)		;8a0b
	ld a,(iy+00dh)		;8a0e
	cp 007h		;8a11
	jr nz,jefe_a_herido_dibujos		;8a13
	ld (iy+005h),001h		;8a15
	ld (iy+00dh),000h		;8a19
	ld a,(iy+00fh)		;8a1d
	cp 004h		;8a20
	jp z,jefe_vencido		;8a22   ; jefe_vencido: El jefe vencido
	jr jefe_a_dibujo		;8a25
jefe_a_herido_dibujos:		; Los dibujos del parpadeo [b15:73AC]
	ld hl,08a7ch		;8a27
	ld a,(iy+004h)		;8a2a
	cp 001h		;8a2d
	jr z,jefe_a_herido_pon		;8a2f
	ld hl,08a84h		;8a31
	cp 003h		;8a34
	jr z,jefe_a_herido_pon		;8a36
	ld hl,08a8ch		;8a38
jefe_a_herido_pon:		; Guarda [b15:73C0]
	ld a,(iy+00dh)		;8a3b
	call L_8754		;8a3e
	ld (iy+00ch),a		;8a41
jefe_a_dibujo:		; El dibujo segun tipo y direccion (0x8A94-0x8ADA) [b15:73C9]
	ld a,(iy+004h)		;8a44
L_8A47:
	cp 004h		;8a47
L_8A49:
	jr nz,jefe_a_dibujo_1		;8a49
L_8A4B:
	ld hl,08acah		;8a4b
L_8A4E:
	ld a,(iy+007h)		;8a4e
L_8A51:
	and a			;8a51
L_8A52:
	jr z,L_8A57		;8a52
L_8A54:
	ld hl,08adah		;8a54
L_8A57:
	jr L_8A6C		;8a57
jefe_a_dibujo_1:		; El 1 [b15:73DE]
	ld a,(iy+004h)		;8a59
L_8A5C:
	cp 001h		;8a5c
L_8A5E:
	jr nz,jefe_a_dibujo_3		;8a5e
L_8A60:
	ld hl,08a94h		;8a60
L_8A63:
	ld a,(iy+007h)		;8a63
L_8A66:
	and a			;8a66
L_8A67:
	jr z,L_8A6C		;8a67
	ld hl,08aa0h		;8a69
L_8A6C:
	jr $+126		;8a6c
jefe_a_dibujo_3:		; El 3 [b15:73F3]
	ld hl,08aach		;8a6e
L_8A71:
	ld a,(iy+007h)		;8a71
L_8A74:
	and a			;8a74
L_8A75:
	jr z,L_8A6C		;8a75
	ld hl,08ab6h		;8a77
	jr L_8A6C		;8a7a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8a7c..0x8aea  (110 bytes)
DATA_8A7C:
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
	ld a,(iy+00ch)		;8aea
L_8AED:
	add a,a			;8aed
L_8AEE:
	call L_8754		;8aee
L_8AF1:
	ld (iy+002h),a		;8af1
L_8AF4:
	add a,004h		;8af4
L_8AF6:
	ld (iy+012h),a		;8af6
L_8AF9:
	inc hl			;8af9
L_8AFA:
	ld a,(hl)			;8afa
L_8AFB:
	ld (iy+022h),a		;8afb
L_8AFE:
	add a,004h		;8afe
L_8B00:
	ld (iy+032h),a		;8b00
L_8B03:
	ld a,(iy+00ah)		;8b03
L_8B06:
	ld (iy+000h),a		;8b06
L_8B09:
	ld (iy+010h),a		;8b09
L_8B0C:
	add a,010h		;8b0c
L_8B0E:
	ld (iy+020h),a		;8b0e
L_8B11:
	ld (iy+030h),a		;8b11
L_8B14:
	ld a,(iy+00bh)		;8b14
L_8B17:
	ld (iy+001h),a		;8b17
L_8B1A:
	ld (iy+011h),a		;8b1a
L_8B1D:
	ld (iy+021h),a		;8b1d
L_8B20:
	ld (iy+031h),a		;8b20
L_8B23:
	ld a,(iy+004h)		;8b23
L_8B26:
	cp 003h		;8b26
L_8B28:
	ret nz			;8b28
L_8B29:
	ld a,(iy+020h)		;8b29
L_8B2C:
	ld (iy+040h),a		;8b2c
L_8B2F:
	ld (iy+050h),a		;8b2f
L_8B32:
	ld b,0f0h		;8b32
L_8B34:
	ld a,(iy+007h)		;8b34
L_8B37:
	and a			;8b37
L_8B38:
	jr nz,jefe_piezas_x		;8b38
L_8B3A:
	ld b,010h		;8b3a
jefe_piezas_x:		; La X de las piezas de abajo [b15:74C1]
	ld a,(iy+021h)		;8b3c
L_8B3F:
	add a,b			;8b3f
L_8B40:
	ld (iy+041h),a		;8b40
L_8B43:
	ld (iy+051h),a		;8b43
L_8B46:
	ld hl,08ac0h		;8b46
L_8B49:
	ld a,(iy+007h)		;8b49
L_8B4C:
	and a			;8b4c
L_8B4D:
	jr z,jefe_piezas_dibujo		;8b4d
	ld hl,08ac5h		;8b4f
jefe_piezas_dibujo:		; El dibujo de las de abajo [b15:74D7]
	ld a,(iy+00ch)		;8b52
L_8B55:
	call L_8754		;8b55
L_8B58:
	ld (iy+042h),a		;8b58
L_8B5B:
	add a,004h		;8b5b
L_8B5D:
	ld (iy+052h),a		;8b5d
L_8B60:
	ret			;8b60
suelta_pieza:		; Una cosa de tipo L en 0xDCA0 en el sitio y direccion del jefe [b15:74E6]
	push iy		;8b61
L_8B63:
	ld b,(iy+00ah)		;8b63
L_8B66:
	ld c,(iy+00bh)		;8b66
L_8B69:
	ld h,(iy+007h)		;8b69
L_8B6C:
	push bc			;8b6c
L_8B6D:
	ld iy,0dca0h		;8b6d
L_8B71:
	ld b,004h		;8b71
L_8B73:
	ld a,(iy+004h)		;8b73
L_8B76:
	and a			;8b76
L_8B77:
	jr z,suelta_pon		;8b77
L_8B79:
	ld de,00010h		;8b79
L_8B7C:
	add iy,de		;8b7c
L_8B7E:
	djnz L_8B73		;8b7e
	pop bc			;8b80
	pop iy		;8b81
	xor a			;8b83
	ret			;8b84
suelta_pon:		; La pone [b15:750A]
	ld (iy+004h),l		;8b85
L_8B88:
	pop bc			;8b88
L_8B89:
	ld (iy+000h),b		;8b89
L_8B8C:
	ld (iy+001h),c		;8b8c
L_8B8F:
	ld (iy+007h),h		;8b8f
L_8B92:
	pop iy		;8b92
L_8B94:
	ld a,00ah		;8b94
L_8B96:
	call 057b4h		;8b96   ; pide_sonido: Efecto A (juego)
L_8B99:
	scf			;8b99
L_8B9A:
	ret			;8b9a
L_8B9B:
	ld a,(iy+005h)		;8b9b
L_8B9E:
	and a			;8b9e
L_8B9F:
	jr nz,jefe_b_anda		;8b9f
jefe_b_nace:		; Nace [b15:7526]
	inc (iy+005h)		;8ba1
L_8BA4:
	ld (iy+00ah),0afh		;8ba4
L_8BA8:
	ld (iy+00bh),0c0h		;8ba8
L_8BAC:
	ld a,005h		;8bac
L_8BAE:
	ld (iy+006h),a		;8bae
L_8BB1:
	ld (iy+009h),a		;8bb1
L_8BB4:
	ld (iy+008h),003h		;8bb4
L_8BB8:
	ld a,0ech		;8bb8
L_8BBA:
	ld (iy+040h),a		;8bba
L_8BBD:
	ld (iy+050h),a		;8bbd
L_8BC0:
	ld (iy+00dh),00ah		;8bc0
L_8BC4:
	jp jefe_b_dibujo_dir		;8bc4   ; jefe_b_dibujo_dir: Segun la direccion
jefe_b_anda:		; Estado 1: anda y salta hacia el jugador; suelta piezas 0x1C cada 20 pasos [b15:754C]
	cp 001h		;8bc7
L_8BC9:
	jr nz,jefe_b_salto		;8bc9
L_8BCB:
	call L_8F45		;8bcb   ; toca_jefe: Con la caja pequena (juego_8000)
L_8BCE:
	dec (iy+006h)		;8bce
L_8BD1:
	jp nz,L_8C7B		;8bd1
L_8BD4:
	ld a,(iy+009h)		;8bd4
L_8BD7:
	ld (iy+006h),a		;8bd7
L_8BDA:
	call L_8F0E		;8bda   ; pieza_x_1: 1 punto (juego_8000)
L_8BDD:
	jr c,jefe_b_salta		;8bdd
L_8BDF:
	ld b,(ix+00bh)		;8bdf
L_8BE2:
	ld a,(0bd35h)		;8be2   ; 0xBD35 turno en la fase especial
L_8BE5:
	and a			;8be5
L_8BE6:
	jr z,jefe_b_mira		;8be6
	ld b,(ix+02bh)		;8be8
jefe_b_mira:		; Hacia el jugador [b15:7570]
	ld a,(iy+00bh)		;8beb
L_8BEE:
	cp b			;8bee
L_8BEF:
	jr c,jefe_b_direccion		;8bef
L_8BF1:
	ld a,(iy+007h)		;8bf1
L_8BF4:
	and a			;8bf4
L_8BF5:
	jr nz,jefe_b_salta		;8bf5
L_8BF7:
	jr jefe_b_suelta		;8bf7
jefe_b_direccion:		; Su direccion [b15:757E]
	ld a,(iy+007h)		;8bf9
	and a			;8bfc
	jr z,jefe_b_salta		;8bfd
jefe_b_suelta:		; Cada 20 pasos una pieza 0x1C [b15:7584]
	dec (iy+00dh)		;8bff
L_8C02:
	jr nz,L_8C7B		;8c02
L_8C04:
	ld (iy+00dh),014h		;8c04
L_8C08:
	ld l,01ch		;8c08
L_8C0A:
	call suelta_pieza		;8c0a   ; suelta_pieza: Una cosa de tipo L en 0xDCA0 en el sitio y direccion del jef
L_8C0D:
	jr L_8C7B		;8c0d
jefe_b_salta:		; A saltar: 0x60 cuadros [b15:7594]
	inc (iy+005h)		;8c0f
	ld (iy+006h),060h		;8c12
	jp L_8C7B		;8c16
jefe_b_salto:		; Estado 2: salta [b15:759E]
	cp 002h		;8c19
	jr nz,jefe_b_herido		;8c1b
	call L_8F45		;8c1d   ; toca_jefe: Con la caja pequena (juego_8000)
	dec (iy+006h)		;8c20
	jr z,jefe_b_vuelve		;8c23
	ld a,(0bd92h)		;8c25   ; 0xBD92 contador de cuadros 2
	and 004h		;8c28
	srl a		;8c2a
	srl a		;8c2c
	ld (iy+00ch),a		;8c2e
	jr L_8C7B		;8c31
jefe_b_vuelve:		; Da la vuelta [b15:75B8]
	ld (iy+006h),005h		;8c33
	ld (iy+005h),001h		;8c37
	ld a,(iy+007h)		;8c3b
	cpl			;8c3e
	ld (iy+007h),a		;8c3f
	jr L_8C7B		;8c42
jefe_b_herido:		; Estado 3: herido [b15:75C9]
	dec (iy+006h)		;8c44
	jr nz,jefe_b_parpadeo		;8c47
	ld (iy+005h),001h		;8c49
	ld a,(iy+009h)		;8c4d
	ld (iy+006h),a		;8c50
	inc (iy+00fh)		;8c53
	ld a,009h		;8c56
	call 057b4h		;8c58   ; pide_sonido: Efecto A (juego)
	ld a,(iy+00fh)		;8c5b
	cp 004h		;8c5e
	jp c,jefe_b_dibujo_dir		;8c60   ; jefe_b_dibujo_dir: Segun la direccion
	jp jefe_vencido		;8c63   ; jefe_vencido: El jefe vencido
jefe_b_parpadeo:		; Parpadeo [b15:75EB]
	ld a,(iy+006h)		;8c66
	and 010h		;8c69
	srl a		;8c6b
	srl a		;8c6d
	srl a		;8c6f
	srl a		;8c71
	add a,002h		;8c73
	ld (iy+00ch),a		;8c75
	jp jefe_b_dibujo_dir		;8c78   ; jefe_b_dibujo_dir: Segun la direccion
L_8C7B:
	push ix		;8c7b
L_8C7D:
	ld ix,0dc40h		;8c7d   ; 0xDC40 objetos del tablero
L_8C81:
	ld b,006h		;8c81
jefe_b_golpes_bucle:		; Los seis [b15:7608]
	push bc			;8c83
L_8C84:
	call jefe_b_golpe		;8c84   ; jefe_b_golpe: El tiro IX le da
L_8C87:
	pop bc			;8c87
L_8C88:
	jr c,jefe_b_herido_ya		;8c88
L_8C8A:
	ld de,00010h		;8c8a
L_8C8D:
	add ix,de		;8c8d
L_8C8F:
	djnz jefe_b_golpes_bucle		;8c8f
L_8C91:
	pop ix		;8c91
L_8C93:
	jr jefe_b_dibujo		;8c93
jefe_b_herido_ya:		; Herido: estado 3, 128 cuadros [b15:761A]
	pop ix		;8c95
	ld (iy+005h),003h		;8c97
	ld (iy+006h),080h		;8c9b
	jr jefe_b_dibujo		;8c9f
jefe_b_golpe:		; El tiro IX le da [b15:7626]
	ld a,(ix+004h)		;8ca1
L_8CA4:
	and a			;8ca4
L_8CA5:
	ret z			;8ca5
L_8CA6:
	ld b,(iy+00ah)		;8ca6
L_8CA9:
	ld a,(ix+000h)		;8ca9
L_8CAC:
	sub b			;8cac
L_8CAD:
	cp 004h		;8cad
L_8CAF:
	jr c,L_8CE9		;8caf
L_8CB1:
	cp 00ah		;8cb1
L_8CB3:
	jr nc,L_8CE9		;8cb3
L_8CB5:
	ld a,(iy+007h)		;8cb5
L_8CB8:
	and a			;8cb8
L_8CB9:
	jr nz,jefe_b_golpe_x		;8cb9
L_8CBB:
	ld b,(iy+00bh)		;8cbb
L_8CBE:
	ld a,(ix+001h)		;8cbe
L_8CC1:
	sub b			;8cc1
L_8CC2:
	cp 014h		;8cc2
L_8CC4:
	jr c,L_8CE9		;8cc4
L_8CC6:
	cp 01eh		;8cc6
L_8CC8:
	jr nc,L_8CE9		;8cc8
	ld a,(ix+007h)		;8cca
	and a			;8ccd
	jr nz,L_8CE1		;8cce
	ld a,(ix+005h)		;8cd0
	cp 001h		;8cd3
	jr nz,L_8CE1		;8cd5
L_8CD7:
	ld (ix+004h),016h		;8cd7
	ld (ix+006h),000h		;8cdb
	scf			;8cdf
	ret			;8ce0
L_8CE1:
	ld (ix+004h),000h		;8ce1
	ld (ix+000h),0ech		;8ce5
L_8CE9:
	xor a			;8ce9
L_8CEA:
	ret			;8cea
jefe_b_golpe_x:		; En X [b15:7670]
	ld a,(iy+00bh)		;8ceb
	ld b,(ix+001h)		;8cee
	sub b			;8cf1
	cp 002h		;8cf2
	jr c,L_8CE9		;8cf4
	cp 00ch		;8cf6
	jr nc,L_8CE9		;8cf8
	ld a,(ix+007h)		;8cfa
	and a			;8cfd
	jr z,L_8CE1		;8cfe
	ld a,(ix+005h)		;8d00
	cp 001h		;8d03
	jr nz,L_8CE9		;8d05
	jr L_8CD7		;8d07
jefe_b_dibujo:		; El dibujo (paso de 0xBD92) [b15:768E]
	ld a,(0bd92h)		;8d09   ; 0xBD92 contador de cuadros 2
L_8D0C:
	and 010h		;8d0c
L_8D0E:
	srl a		;8d0e
L_8D10:
	srl a		;8d10
L_8D12:
	srl a		;8d12
L_8D14:
	srl a		;8d14
L_8D16:
	ld (iy+00ch),a		;8d16
jefe_b_dibujo_dir:		; Segun la direccion (0x8D5F, 0x8D67) [b15:769E]
	ld a,(iy+007h)		;8d19
L_8D1C:
	ld hl,08d5fh		;8d1c
L_8D1F:
	and a			;8d1f
L_8D20:
	jr z,jefe_b_dibujo_pon		;8d20
	ld hl,08d67h		;8d22
jefe_b_dibujo_pon:		; Pinta [b15:76AA]
	ld a,(iy+00ch)		;8d25
L_8D28:
	add a,a			;8d28
L_8D29:
	call L_8754		;8d29
L_8D2C:
	ld (iy+002h),a		;8d2c
L_8D2F:
	add a,004h		;8d2f
L_8D31:
	ld (iy+012h),a		;8d31
L_8D34:
	inc hl			;8d34
L_8D35:
	ld a,(hl)			;8d35
L_8D36:
	ld (iy+022h),a		;8d36
L_8D39:
	add a,004h		;8d39
L_8D3B:
	ld (iy+032h),a		;8d3b
L_8D3E:
	ld a,(iy+00ah)		;8d3e
L_8D41:
	ld (iy+000h),a		;8d41
L_8D44:
	ld (iy+010h),a		;8d44
L_8D47:
	ld (iy+020h),a		;8d47
L_8D4A:
	ld (iy+030h),a		;8d4a
L_8D4D:
	ld a,(iy+00bh)		;8d4d
L_8D50:
	ld (iy+001h),a		;8d50
L_8D53:
	ld (iy+011h),a		;8d53
L_8D56:
	add a,010h		;8d56
L_8D58:
	ld (iy+021h),a		;8d58
L_8D5B:
	ld (iy+031h),a		;8d5b
L_8D5E:
	ret			;8d5e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8d5f..0x8d6f  (16 bytes)
DATA_8D5F:
	defb 080h,0a0h,088h,0a8h,090h,0b0h,098h,0b8h,0e0h,0c0h,0e8h,0c8h,0f0h,0d0h,0f8h,0d8h	; 8d5f  ................

; ======================================================================
; CODIGO 0x8d6f..0x8ec2  (339 bytes)
; ======================================================================


jefe_c:		; Jefe de tipo 5 (b03:A17F) [b15:76F4]
	ld a,(iy+005h)		;8d6f
L_8D72:
	and a			;8d72
L_8D73:
	jr nz,jefe_c_vuela		;8d73
L_8D75:
	jp jefe_b_nace		;8d75   ; jefe_b_nace: Nace
jefe_c_vuela:		; Estado 1: vuela en curva (0xBC26) [b15:76FD]
	cp 001h		;8d78
L_8D7A:
	jr nz,jefe_c_ataca		;8d7a
L_8D7C:
	call L_8F45		;8d7c   ; toca_jefe: Con la caja pequena (juego_8000)
L_8D7F:
	dec (iy+006h)		;8d7f
L_8D82:
	jr nz,jefe_c_curva		;8d82
L_8D84:
	ld (iy+006h),002h		;8d84
L_8D88:
	call L_8F0E		;8d88   ; pieza_x_1: 1 punto (juego_8000)
jefe_c_curva:		; Al acabar la curva, hacia el jugador [b15:7710]
	ld a,(iy+00eh)		;8d8b
L_8D8E:
	cp 020h		;8d8e
L_8D90:
	jr nz,L_8DCA		;8d90
L_8D92:
	ld (iy+00eh),000h		;8d92
L_8D96:
	ld b,(ix+00bh)		;8d96
L_8D99:
	ld a,(0bd35h)		;8d99   ; 0xBD35 turno en la fase especial
L_8D9C:
	and a			;8d9c
L_8D9D:
	jr z,L_8DA2		;8d9d
	ld b,(ix+02bh)		;8d9f
L_8DA2:
	ld a,(iy+00bh)		;8da2
L_8DA5:
	cp b			;8da5
L_8DA6:
	jr c,L_8DAE		;8da6
L_8DA8:
	ld (iy+007h),000h		;8da8
L_8DAC:
	jr jefe_c_cuenta		;8dac
L_8DAE:
	ld (iy+007h),0ffh		;8dae
jefe_c_cuenta:		; Cuenta al azar [b15:7737]
	dec (iy+008h)		;8db2
L_8DB5:
	jr nz,L_8DCA		;8db5
L_8DB7:
	ld a,r		;8db7
L_8DB9:
	and 007h		;8db9
L_8DBB:
	add a,002h		;8dbb
L_8DBD:
	ld (iy+008h),a		;8dbd
L_8DC0:
	ld (iy+005h),002h		;8dc0
L_8DC4:
	ld (iy+00eh),000h		;8dc4
L_8DC8:
	jr L_8E38		;8dc8
L_8DCA:
	ld a,(iy+00eh)		;8dca
L_8DCD:
	ld hl,08ec2h		;8dcd
jefe_c_y:		; Y + la curva [b15:7755]
	call L_8754		;8dd0
L_8DD3:
	ld b,(iy+00ah)		;8dd3
L_8DD6:
	add a,b			;8dd6
L_8DD7:
	ld (iy+00ah),a		;8dd7
L_8DDA:
	inc (iy+00eh)		;8dda
L_8DDD:
	ld a,(0bd92h)		;8ddd   ; 0xBD92 contador de cuadros 2
L_8DE0:
	and 008h		;8de0
L_8DE2:
	srl a		;8de2
L_8DE4:
	srl a		;8de4
L_8DE6:
	srl a		;8de6
L_8DE8:
	ld (iy+00ch),a		;8de8
L_8DEB:
	jr L_8E38		;8deb
jefe_c_ataca:		; Estado 2: ataca [b15:7772]
	cp 002h		;8ded
L_8DEF:
	jp nz,jefe_c_baja		;8def   ; jefe_c_baja: Estado 3
L_8DF2:
	call L_8F45		;8df2   ; toca_jefe: Con la caja pequena (juego_8000)
L_8DF5:
	call L_8F0E		;8df5   ; pieza_x_1: 1 punto (juego_8000)
L_8DF8:
	ld a,(0bd92h)		;8df8   ; 0xBD92 contador de cuadros 2
L_8DFB:
	and 008h		;8dfb
L_8DFD:
	srl a		;8dfd
L_8DFF:
	srl a		;8dff
L_8E01:
	srl a		;8e01
L_8E03:
	ld (iy+00ch),a		;8e03
L_8E06:
	ld a,(iy+00eh)		;8e06
L_8E09:
	cp 02ch		;8e09
L_8E0B:
	jr nz,L_8E18		;8e0b
L_8E0D:
	ld (iy+00eh),000h		;8e0d
L_8E11:
	ld (iy+005h),001h		;8e11
L_8E15:
	jp L_8E38		;8e15
L_8E18:
	push ix		;8e18
L_8E1A:
	ld ix,0dc40h		;8e1a   ; 0xDC40 objetos del tablero
L_8E1E:
	ld b,006h		;8e1e
jefe_c_golpes_bucle:		; Los seis [b15:77A5]
	push bc			;8e20
L_8E21:
	call jefe_c_golpe		;8e21   ; jefe_c_golpe: El tiro IX le da
L_8E24:
	jr c,jefe_c_herido		;8e24
L_8E26:
	ld de,00010h		;8e26
L_8E29:
	add ix,de		;8e29
L_8E2B:
	pop bc			;8e2b
L_8E2C:
	djnz jefe_c_golpes_bucle		;8e2c
jefe_c_curva_2:		; La otra curva (0x8EE2) [b15:77B3]
	pop ix		;8e2e
L_8E30:
	ld hl,08ee2h		;8e30
L_8E33:
	ld a,(iy+00eh)		;8e33
L_8E36:
	jr jefe_c_y		;8e36
L_8E38:
	jp jefe_b_dibujo_dir		;8e38   ; jefe_b_dibujo_dir: Segun la direccion
jefe_c_herido:		; Herido [b15:77C0]
	pop bc			;8e3b
	ld (iy+005h),003h		;8e3c
	ld (iy+006h),080h		;8e40
	jr jefe_c_curva_2		;8e44
jefe_c_golpe:		; El tiro IX le da (los que suben no) [b15:77CB]
	ld a,(ix+004h)		;8e46
L_8E49:
	and a			;8e49
L_8E4A:
	ret z			;8e4a
L_8E4B:
	ld a,(ix+007h)		;8e4b
L_8E4E:
	cp 002h		;8e4e
L_8E50:
	jr z,jefe_c_golpe_y		;8e50
L_8E52:
	xor a			;8e52
L_8E53:
	ret			;8e53
jefe_c_golpe_y:		; En Y [b15:77D9]
	ld b,(iy+000h)		;8e54
L_8E57:
	ld a,(ix+000h)		;8e57
L_8E5A:
	sub b			;8e5a
L_8E5B:
	cp 004h		;8e5b
L_8E5D:
	jr c,jefe_c_golpe_x		;8e5d
L_8E5F:
	cp 00eh		;8e5f
L_8E61:
	jr c,jefe_c_golpe_x		;8e61
L_8E63:
	xor a			;8e63
L_8E64:
	ret			;8e64
jefe_c_golpe_x:		; En X [b15:77EA]
	ld b,(iy+001h)		;8e65
	ld a,(ix+001h)		;8e68
	sub b			;8e6b
	cp 008h		;8e6c
	jr c,jefe_c_golpe_si		;8e6e
	cp 018h		;8e70
	jr c,jefe_c_golpe_si		;8e72
	xor a			;8e74
	ret			;8e75
jefe_c_golpe_si:		; Volando: rebota (Cy); clavado: se pierde [b15:77FB]
	ld a,(ix+005h)		;8e76
	cp 001h		;8e79
	jr z,L_8E87		;8e7b
	ld (ix+004h),000h		;8e7d
	ld (ix+000h),0ech		;8e81
	xor a			;8e85
	ret			;8e86
L_8E87:
	ld (ix+004h),016h		;8e87
	ld (ix+006h),000h		;8e8b
	scf			;8e8f
	ret			;8e90
jefe_c_baja:		; Estado 3: baja hasta 0xAF [b15:7816]
	ld a,(iy+00ah)		;8e91
	cp 0afh		;8e94
	jr nc,jefe_c_herido_cuenta		;8e96
	inc (iy+00ah)		;8e98
jefe_c_herido_cuenta:		; Cuenta [b15:7820]
	dec (iy+006h)		;8e9b
	jp nz,jefe_b_parpadeo		;8e9e   ; jefe_b_parpadeo: Parpadeo
	ld (iy+005h),002h		;8ea1
	ld a,(iy+009h)		;8ea5
	ld (iy+006h),a		;8ea8
	ld (iy+00eh),000h		;8eab
	inc (iy+00fh)		;8eaf
	ld a,009h		;8eb2
	call 057b4h		;8eb4   ; pide_sonido: Efecto A (juego)
	ld a,(iy+00fh)		;8eb7
	cp 003h		;8eba
	jp c,jefe_b_dibujo_dir		;8ebc   ; jefe_b_dibujo_dir: Segun la direccion
	jp jefe_vencido		;8ebf   ; jefe_vencido: El jefe vencido

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8ec2..0x8f0e  (76 bytes)
DATA_8EC2:
	defb 0fdh,0feh,0feh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; 8ec2  ................
	defb 000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,002h,002h,002h,003h	; 8ed2  ................
	defb 0fch,0fch,0fch,0fch,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0feh,0feh,0feh,0feh,0feh,0ffh	; 8ee2  ................
	defb 0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,002h,002h,002h	; 8ef2  ................
	defb 002h,002h,003h,003h,003h,003h,003h,003h,004h,004h,004h,004h	; 8f02  ............

; ======================================================================
; CODIGO 0x8f0e..0x9190  (642 bytes)
; ======================================================================


L_8F0E:
	ld b,001h		;8f0e
L_8F10:
	ld a,(iy+007h)		;8f10
L_8F13:
	and a			;8f13
L_8F14:
	jr nz,L_8F18		;8f14
L_8F16:
	ld b,0ffh		;8f16
L_8F18:
	ld a,(iy+00bh)		;8f18
L_8F1B:
	cp 010h		;8f1b
L_8F1D:
	jr c,L_8F29		;8f1d
L_8F1F:
	cp 0e0h		;8f1f
L_8F21:
	jr nc,L_8F33		;8f21
L_8F23:
	add a,b			;8f23
L_8F24:
	ld (iy+00bh),a		;8f24
L_8F27:
	xor a			;8f27
L_8F28:
	ret			;8f28
L_8F29:
	ld (iy+00bh),010h		;8f29
	ld (iy+007h),0ffh		;8f2d
	scf			;8f31
	ret			;8f32
L_8F33:
	ld (iy+00bh),0dfh		;8f33
	ld (iy+007h),000h		;8f37
	scf			;8f3b
	ret			;8f3c
L_8F3D:
	ld de,0f8d8h		;8f3d
L_8F40:
	ld hl,008f8h		;8f40
L_8F43:
	jr toca_jefe_mira		;8f43
L_8F45:
	ld de,0f8e8h		;8f45
L_8F48:
	ld hl,008e8h		;8f48
toca_jefe_mira:		; El jugador del turno [b15:78D0]
	ld b,(ix+00ah)		;8f4b
L_8F4E:
	ld c,(ix+00bh)		;8f4e
L_8F51:
	ld a,(0bd35h)		;8f51   ; 0xBD35 turno en la fase especial
L_8F54:
	and a			;8f54
L_8F55:
	jr z,L_8F5D		;8f55
	ld b,(ix+02ah)		;8f57
	ld c,(ix+02bh)		;8f5a
L_8F5D:
	ld a,(iy+00ah)		;8f5d
L_8F60:
	sub b			;8f60
L_8F61:
	cp e			;8f61
L_8F62:
	ret c			;8f62
L_8F63:
	cp d			;8f63
L_8F64:
	ret nc			;8f64
L_8F65:
	ld a,(iy+00bh)		;8f65
L_8F68:
	sub c			;8f68
L_8F69:
	cp h			;8f69
L_8F6A:
	jr c,L_8F6E		;8f6a
L_8F6C:
	cp l			;8f6c
L_8F6D:
	ret c			;8f6d
L_8F6E:
	ld a,001h		;8f6e
L_8F70:
	ld (0bd6bh),a		;8f70   ; 0xBD6B vida perdida o tiempo acabado
L_8F73:
	ret			;8f73

; ----------------------------------------------------------------------
; ===== Las piezas que sueltan los jefes =====
; ----------------------------------------------------------------------
pieza_1b:		; Pieza 0x1B (b03:A0BC): cae con su curva (0x91C1); con 0xBD40 en 8 o mas, se borra [b15:78F9]
	ld a,(0bd40h)		;8f74
L_8F77:
	cp 008h		;8f77
L_8F79:
	jp nc,L_875B		;8f79
L_8F7C:
	ld a,(iy+005h)		;8f7c
L_8F7F:
	and a			;8f7f
L_8F80:
	jr nz,pieza_1b_cae		;8f80
L_8F82:
	inc (iy+005h)		;8f82
L_8F85:
	ld a,r		;8f85
L_8F87:
	and 003h		;8f87
L_8F89:
	cp 003h		;8f89
L_8F8B:
	jr nz,L_8F8F		;8f8b
L_8F8D:
	ld a,002h		;8f8d
L_8F8F:
	ld (iy+00eh),a		;8f8f
pieza_1b_cae:		; Cae [b15:7917]
	cp 001h		;8f92
L_8F94:
	jp nz,pieza_1b_dibujo		;8f94   ; pieza_1b_dibujo: Dibujo 0xE0 + paso
L_8F97:
	ld hl,091c1h		;8f97
L_8F9A:
	ld a,(iy+006h)		;8f9a
L_8F9D:
	cp 020h		;8f9d
L_8F9F:
	jr c,pieza_1b_curva		;8f9f
L_8FA1:
	ld a,(iy+000h)		;8fa1
L_8FA4:
	cp 0b2h		;8fa4
L_8FA6:
	jr c,L_8FB5		;8fa6
L_8FA8:
	ld (iy+000h),0b2h		;8fa8
L_8FAC:
	inc (iy+005h)		;8fac
L_8FAF:
	ld (iy+006h),000h		;8faf
L_8FB3:
	jr pieza_1b_dibujo		;8fb3
L_8FB5:
	ld a,(iy+000h)		;8fb5
L_8FB8:
	add a,004h		;8fb8
L_8FBA:
	ld (iy+000h),a		;8fba
L_8FBD:
	jr pieza_1b_dibujo		;8fbd
pieza_1b_curva:		; La curva [b15:7944]
	call L_8754		;8fbf
L_8FC2:
	ld b,(iy+000h)		;8fc2
L_8FC5:
	add a,b			;8fc5
L_8FC6:
	ld (iy+000h),a		;8fc6
L_8FC9:
	inc (iy+006h)		;8fc9
L_8FCC:
	jr pieza_1b_dibujo		;8fcc
pieza_1b_dibujo:		; Dibujo 0xE0 + paso [b15:7953]
	ld a,(0bd92h)		;8fce   ; 0xBD92 contador de cuadros 2
L_8FD1:
	and 010h		;8fd1
L_8FD3:
	srl a		;8fd3
L_8FD5:
	add a,0e0h		;8fd5
L_8FD7:
	ld (iy+002h),a		;8fd7
L_8FDA:
	ld a,(iy+005h)		;8fda
L_8FDD:
	jp pieza_18_vuela		;8fdd   ; pieza_18_vuela: Vuela
L_8FE0:
	ld a,(iy+005h)		;8fe0
L_8FE3:
	and a			;8fe3
L_8FE4:
	jr nz,pieza_1a_paso		;8fe4
L_8FE6:
	ld a,(iy+000h)		;8fe6
L_8FE9:
	sub 008h		;8fe9
L_8FEB:
	ld (iy+000h),a		;8feb
L_8FEE:
	ld (iy+00eh),001h		;8fee
L_8FF2:
	jr pieza_18_nace		;8ff2
pieza_1a_paso:		; Paso [b15:7979]
	inc (iy+006h)		;8ff4
L_8FF7:
	ld a,(iy+006h)		;8ff7
L_8FFA:
	cp 030h		;8ffa
L_8FFC:
	jr c,pieza_1a_curva		;8ffc
L_8FFE:
	xor a			;8ffe
L_8FFF:
	ld (iy+006h),a		;8fff
pieza_1a_curva:		; La curva [b15:7987]
	ld hl,091e1h		;9002
L_9005:
	call L_8754		;9005
L_9008:
	ld b,(iy+000h)		;9008
L_900B:
	add a,b			;900b
L_900C:
	ld (iy+000h),a		;900c
L_900F:
	jp pieza_x		;900f   ; pieza_x: Y de lado
pieza_18:		; Piezas 0x18, 0x19 y 0x1C: dibujo 0x70 y su vuelo [b15:7997]
	ld a,(iy+005h)		;9012
L_9015:
	and a			;9015
L_9016:
	jr nz,pieza_18_vuela		;9016
pieza_18_nace:		; Nace [b15:799D]
	inc (iy+005h)		;9018
L_901B:
	ld (iy+002h),070h		;901b
L_901F:
	ld (iy+006h),000h		;901f
L_9023:
	ld a,(iy+004h)		;9023
L_9026:
	cp 019h		;9026
L_9028:
	jr nz,pieza_x		;9028
L_902A:
	ld (iy+00eh),001h		;902a
L_902E:
	jr pieza_x		;902e
pieza_18_vuela:		; Vuela [b15:79B5]
	cp 001h		;9030
L_9032:
	jr nz,pieza_18_otra		;9032
L_9034:
	ld a,(iy+004h)		;9034
L_9037:
	cp 01ch		;9037
L_9039:
	jp z,pieza_x		;9039   ; pieza_x: Y de lado
L_903C:
	inc (iy+006h)		;903c
L_903F:
	ld a,(iy+006h)		;903f
L_9042:
	cp 00eh		;9042
L_9044:
	jr c,L_905A		;9044
L_9046:
	ld a,(iy+000h)		;9046
L_9049:
	cp 0b2h		;9049
L_904B:
	jr c,pieza_18_3		;904b
L_904D:
	ld (iy+006h),000h		;904d
L_9051:
	inc (iy+005h)		;9051
L_9054:
	jr pieza_x		;9054
pieza_18_3:		; 3 puntos [b15:79DB]
	ld a,003h		;9056
L_9058:
	jr pieza_18_y		;9058
L_905A:
	ld hl,09190h		;905a
L_905D:
	call L_8754		;905d
pieza_18_y:		; Y + A [b15:79E5]
	ld b,(iy+000h)		;9060
L_9063:
	add a,b			;9063
L_9064:
	ld (iy+000h),a		;9064
L_9067:
	jr pieza_x		;9067
pieza_18_otra:		; Las otras curvas (0x91A1, 0x91B1) [b15:79EE]
	ld hl,091a1h		;9069
L_906C:
	ld a,(iy+00eh)		;906c
L_906F:
	and a			;906f
L_9070:
	jr z,pieza_18_paso		;9070
L_9072:
	ld hl,091b1h		;9072
L_9075:
	cp 001h		;9075
L_9077:
	jr z,pieza_18_paso		;9077
L_9079:
	ld hl,091c1h		;9079
L_907C:
	ld a,(iy+006h)		;907c
L_907F:
	and 01fh		;907f
L_9081:
	jr L_9088		;9081
pieza_18_paso:		; Paso [b15:7A08]
	ld a,(iy+006h)		;9083
L_9086:
	and 00fh		;9086
L_9088:
	call L_8754		;9088
L_908B:
	ld b,(iy+000h)		;908b
L_908E:
	add a,b			;908e
L_908F:
	ld (iy+000h),a		;908f
L_9092:
	inc (iy+006h)		;9092
pieza_x:		; Y de lado: 1 o 2 puntos (cada 4 pasos) [b15:7A1A]
	inc (iy+008h)		;9095
L_9098:
	ld a,(iy+00eh)		;9098
L_909B:
	cp 001h		;909b
L_909D:
	jr nz,pieza_x_paso		;909d
L_909F:
	ld a,(iy+008h)		;909f
L_90A2:
	and 001h		;90a2
L_90A4:
	and a			;90a4
L_90A5:
	jr z,L_90BE		;90a5
L_90A7:
	jr pieza_x_2		;90a7
pieza_x_paso:		; Paso [b15:7A2E]
	ld a,(iy+008h)		;90a9
L_90AC:
	and 003h		;90ac
L_90AE:
	cp 003h		;90ae
L_90B0:
	jr nz,L_90BE		;90b0
pieza_x_2:		; 2 puntos [b15:7A37]
	ld b,002h		;90b2
L_90B4:
	ld a,(iy+007h)		;90b4
L_90B7:
	and a			;90b7
L_90B8:
	jr nz,pieza_x_pon		;90b8
L_90BA:
	ld b,0feh		;90ba
L_90BC:
	jr pieza_x_pon		;90bc
L_90BE:
	ld b,001h		;90be
L_90C0:
	ld a,(iy+007h)		;90c0
L_90C3:
	and a			;90c3
L_90C4:
	jr nz,pieza_x_pon		;90c4
L_90C6:
	ld b,0ffh		;90c6
pieza_x_pon:		; Guarda; fuera de los bordes se borra [b15:7A4D]
	ld a,(iy+001h)		;90c8
L_90CB:
	add a,b			;90cb
L_90CC:
	ld (iy+001h),a		;90cc
L_90CF:
	cp 00ch		;90cf
L_90D1:
	jr c,L_90D7		;90d1
L_90D3:
	cp 0e4h		;90d3
L_90D5:
	jr c,pieza_choques		;90d5
L_90D7:
	jp L_875B		;90d7
pieza_choques:		; La 0x1B se puede romper con los tiros; las demas matan al tocar [b15:7A5F]
	ld a,(iy+004h)		;90da
L_90DD:
	cp 01bh		;90dd
L_90DF:
	jr nz,pieza_mata		;90df
L_90E1:
	push ix		;90e1
L_90E3:
	ld ix,0dc40h		;90e3   ; 0xDC40 objetos del tablero
L_90E7:
	ld b,006h		;90e7
pieza_choques_bucle:		; Los seis tiros [b15:7A6E]
	push bc			;90e9
L_90EA:
	call pieza_tiro		;90ea   ; pieza_tiro: El tiro IX
L_90ED:
	jr c,pieza_choques_fin		;90ed
L_90EF:
	ld de,00010h		;90ef
L_90F2:
	add ix,de		;90f2
L_90F4:
	pop bc			;90f4
L_90F5:
	djnz pieza_choques_bucle		;90f5
L_90F7:
	pop ix		;90f7
L_90F9:
	jr pieza_mata		;90f9
pieza_choques_fin:		; Fin [b15:7A80]
	pop bc			;90fb
L_90FC:
	pop ix		;90fc
L_90FE:
	jp L_875B		;90fe
pieza_tiro:		; El tiro IX [b15:7A86]
	ld a,(ix+004h)		;9101
L_9104:
	and a			;9104
L_9105:
	jr nz,pieza_tiro_y		;9105
L_9107:
	ret			;9107
pieza_tiro_y:		; En Y [b15:7A8D]
	ld a,(iy+000h)		;9108
L_910B:
	ld b,(ix+000h)		;910b
L_910E:
	sub b			;910e
L_910F:
	cp 008h		;910f
L_9111:
	jr c,pieza_tiro_x		;9111
L_9113:
	cp 0f8h		;9113
L_9115:
	jr nc,pieza_tiro_x		;9115
L_9117:
	xor a			;9117
L_9118:
	ret			;9118
pieza_tiro_x:		; En X [b15:7A9E]
	ld a,(iy+001h)		;9119
L_911C:
	ld b,(ix+001h)		;911c
L_911F:
	sub b			;911f
L_9120:
	cp 00ah		;9120
L_9122:
	jr c,pieza_tiro_vuela		;9122
L_9124:
	cp 0f6h		;9124
L_9126:
	jr nc,pieza_tiro_vuela		;9126
L_9128:
	xor a			;9128
L_9129:
	ret			;9129
pieza_tiro_vuela:		; Solo volando [b15:7AAF]
	ld a,(ix+005h)		;912a
L_912D:
	cp 001h		;912d
L_912F:
	jr z,pieza_rota		;912f
L_9131:
	xor a			;9131
L_9132:
	ret			;9132
pieza_rota:		; El tiro rebota, sonido 5, 0xBD40 [b15:7AB8]
	ld (ix+004h),016h		;9133
L_9137:
	ld (ix+006h),000h		;9137
L_913B:
	ld a,005h		;913b
L_913D:
	call 057b4h		;913d   ; pide_sonido: Efecto A (juego)
L_9140:
	ld a,(0bd40h)		;9140
L_9143:
	inc a			;9143
L_9144:
	ld (0bd40h),a		;9144
L_9147:
	scf			;9147
L_9148:
	ret			;9148
pieza_mata:		; La caja: 0x0A/0xF6 la 0x1B, 0x04/0xFC las demas [b15:7ACE]
	ld a,(iy+004h)		;9149
L_914C:
	cp 01bh		;914c
L_914E:
	jr nz,pieza_mata_caja		;914e
L_9150:
	ld hl,00af6h		;9150
L_9153:
	jr pieza_mata_j1		;9153
pieza_mata_caja:		; Caja pequena [b15:7ADA]
	ld hl,004fch		;9155
pieza_mata_j1:		; El jugador 1 [b15:7ADD]
	ld a,(ix+000h)		;9158
L_915B:
	ld b,(iy+000h)		;915b
L_915E:
	sub b			;915e
L_915F:
	cp h			;915f
L_9160:
	jr c,pieza_mata_x		;9160
L_9162:
	cp l			;9162
L_9163:
	jr c,pieza_mata_j2		;9163
pieza_mata_x:		; En X [b15:7AEA]
	ld a,(ix+001h)		;9165
L_9168:
	ld b,(iy+001h)		;9168
L_916B:
	sub b			;916b
L_916C:
	cp h			;916c
L_916D:
	jr c,L_9172		;916d
L_916F:
	cp l			;916f
L_9170:
	jr c,pieza_mata_j2		;9170
L_9172:
	jp L_8F6E		;9172
pieza_mata_j2:		; El jugador 2 [b15:7AFA]
	ld a,(ix+020h)		;9175
L_9178:
	ld b,(iy+000h)		;9178
L_917B:
	sub b			;917b
L_917C:
	cp h			;917c
L_917D:
	jr c,pieza_mata_x2		;917d
L_917F:
	cp l			;917f
L_9180:
	ret c			;9180
pieza_mata_x2:		; En X [b15:7B06]
	ld a,(ix+021h)		;9181
	ld b,(iy+001h)		;9184
	sub b			;9187
	cp h			;9188
	jr c,pieza_mata_si2		;9189
	cp l			;918b
	ret c			;918c
pieza_mata_si2:		; Muere [b15:7B12]
	jp L_8F6E		;918d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9190..0x9211  (129 bytes)
DATA_9190:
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
	ld a,(iy+005h)		;9211
L_9214:
	and a			;9214
L_9215:
	jr nz,jefe_final_1		;9215
L_9217:
	inc (iy+005h)		;9217
L_921A:
	ld (iy+00ah),058h		;921a
L_921E:
	ld (iy+00bh),020h		;921e
L_9222:
	ld (iy+007h),0ffh		;9222
L_9226:
	ld (iy+008h),00ah		;9226
L_922A:
	ld (iy+009h),040h		;922a
L_922E:
	ld (iy+006h),003h		;922e
L_9232:
	ld (iy+00eh),004h		;9232
L_9236:
	ld a,(iy+004h)		;9236
L_9239:
	cp 007h		;9239
L_923B:
	jp nz,jefe_final_cuenta		;923b   ; jefe_final_cuenta: Cuenta al azar
L_923E:
	ld (iy+007h),000h		;923e
L_9242:
	ld (iy+00bh),0d0h		;9242
L_9246:
	ld (iy+00eh),003h		;9246
L_924A:
	ld (iy+00ah),068h		;924a
L_924E:
	jp jefe_final_cuenta		;924e   ; jefe_final_cuenta: Cuenta al azar
jefe_final_1:		; Estado 1 [b15:7BD6]
	cp 001h		;9251
L_9253:
	jr nz,jefe_final_2		;9253
L_9255:
	dec (iy+006h)		;9255
L_9258:
	jr nz,jefe_final_cuenta		;9258
L_925A:
	ld a,(iy+00eh)		;925a
L_925D:
	ld (iy+006h),a		;925d
L_9260:
	ld b,001h		;9260
L_9262:
	ld a,(iy+007h)		;9262
L_9265:
	and a			;9265
L_9266:
	jr nz,jefe_final_x		;9266
L_9268:
	ld b,0ffh		;9268
jefe_final_x:		; Se mueve de lado [b15:7BEF]
	ld a,(iy+00bh)		;926a
L_926D:
	add a,b			;926d
L_926E:
	ld (iy+00bh),a		;926e
L_9271:
	dec (iy+009h)		;9271
L_9274:
	jr nz,jefe_final_cuenta		;9274
	ld (iy+009h),040h		;9276
	ld a,(iy+007h)		;927a
	cpl			;927d
	ld (iy+007h),a		;927e
jefe_final_cuenta:		; Cuenta al azar [b15:7C06]
	dec (iy+008h)		;9281
L_9284:
	jr nz,jefe_final_paso		;9284
L_9286:
	ld a,r		;9286
L_9288:
	and 01fh		;9288
L_928A:
	add a,020h		;928a
L_928C:
	ld (iy+008h),a		;928c
L_928F:
	ld l,01bh		;928f
L_9291:
	call suelta_pieza		;9291   ; suelta_pieza: Una cosa de tipo L en 0xDCA0 en el sitio y direccion del jef
L_9294:
	ld (iy+005h),002h		;9294
L_9298:
	ld (iy+006h),030h		;9298
jefe_final_paso:		; Paso [b15:7C21]
	inc (iy+00fh)		;929c
L_929F:
	ld a,(iy+00fh)		;929f
L_92A2:
	cp 008h		;92a2
L_92A4:
	jp c,jefe_final_salta		;92a4   ; jefe_final_salta: Con 0xBD40 en 8 o mas, estado 3
L_92A7:
	ld (iy+00fh),000h		;92a7
L_92AB:
	inc (iy+00ch)		;92ab
L_92AE:
	jp jefe_final_salta		;92ae   ; jefe_final_salta: Con 0xBD40 en 8 o mas, estado 3
jefe_final_2:		; Estado 2 [b15:7C36]
	cp 002h		;92b1
L_92B3:
	jr nz,jefe_final_3		;92b3
L_92B5:
	dec (iy+006h)		;92b5
L_92B8:
	jr nz,jefe_final_2b		;92b8
L_92BA:
	ld (iy+006h),003h		;92ba
L_92BE:
	ld (iy+005h),001h		;92be
L_92C2:
	jp jefe_final_salta		;92c2   ; jefe_final_salta: Con 0xBD40 en 8 o mas, estado 3
jefe_final_2b:		; Sigue [b15:7C4A]
	ld b,002h		;92c5
L_92C7:
	jp jefe_final_sprite_tabla		;92c7   ; jefe_final_sprite_tabla: La tabla
jefe_final_3:		; Estado 3: sube hasta 0x30 [b15:7C4F]
	cp 003h		;92ca
	jr nz,jefe_final_4		;92cc
	ld a,(iy+00ah)		;92ce
	cp 030h		;92d1
	jr nc,jefe_final_sube		;92d3
	ld (iy+005h),004h		;92d5
	jp jefe_final_sprite		;92d9   ; jefe_final_sprite: El dibujo del jefe final
jefe_final_sube:		; Sube [b15:7C61]
	dec (iy+00ah)		;92dc
	jp L_9550		;92df
jefe_final_4:		; Estado 4: el texto letra a letra (0x49D2) [b15:7C67]
	cp 004h		;92e2
	jr nz,jefe_final_5		;92e4
	ld a,(iy+004h)		;92e6
	cp 007h		;92e9
	jp z,jefe_final_sprite		;92eb   ; jefe_final_sprite: El dibujo del jefe final
	ld a,(0bc13h)		;92ee   ; 0xBC13 segunda vuelta
	and a			;92f1
	jr nz,jefe_final_texto_2		;92f2
	ld hl,00164h		;92f4
	ld de,09938h		;92f7
jefe_final_texto:		; Guarda casilla y texto [b15:7C7F]
	ld (iy+006h),l		;92fa
	ld (iy+007h),h		;92fd
	ld (iy+008h),e		;9300
	ld (iy+009h),d		;9303
	ld a,l			;9306
	ld (0bd78h),a		;9307   ; 0xBD78 columna del texto
	inc (iy+005h)		;930a
	jp L_9550		;930d
jefe_final_texto_2:		; El de 0x999C [b15:7C95]
	ld hl,00164h		;9310
	ld de,0999ch		;9313
	jr jefe_final_texto		;9316
jefe_final_letra:		; Una letra [b15:7C9D]
	ld l,(iy+006h)		;9318
	ld h,(iy+007h)		;931b
	ld e,(iy+008h)		;931e
	ld d,(iy+009h)		;9321
	call 049d2h		;9324   ; letra_si_toca: Cada 8 cuadros (juego)
	ld (iy+006h),l		;9327
	ld (iy+007h),h		;932a
	ld (iy+008h),e		;932d
	ld (iy+009h),d		;9330
	ret			;9333
jefe_final_5:		; Estado 5 [b15:7CB9]
	cp 005h		;9334
	jr nz,jefe_final_6		;9336
	call jefe_final_letra		;9338   ; jefe_final_letra: Una letra
	jp c,jefe_final_sprite		;933b   ; jefe_final_sprite: El dibujo del jefe final
	inc (iy+005h)		;933e
	ld a,(0bc13h)		;9341   ; 0xBC13 segunda vuelta
	and a			;9344
	jp nz,jefe_final_musica		;9345   ; jefe_final_musica: Silencio, musica 0x0C, 0xBD40 = 9
	ld a,002h		;9348
	ld (0bd6ch),a		;934a   ; 0xBD6C fase superada
	jp L_9550		;934d
jefe_final_musica:		; Silencio, musica 0x0C, 0xBD40 = 9 [b15:7CD5]
	call 057f4h		;9350   ; silencio: Calla todo (juego)
	ld a,00ch		;9353
	call 057cbh		;9355   ; pide_musica: Musica A (juego)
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
	inc (iy+005h)		;9388
	ld (iy+00fh),040h		;938b
	jp L_9550		;938f
jefe_final_7:		; Estado 7 [b15:7D17]
	cp 007h		;9392
	jr nz,jefe_final_8		;9394
	dec (iy+00fh)		;9396
	jp nz,L_9550		;9399
	ld hl,000ech		;939c
	ld de,09a85h		;939f
	call 07103h		;93a2   ; dibujo_letras: Un dibujo de letras en la casilla HL (juego)
	ld hl,001e4h		;93a5
	ld de,09a6fh		;93a8
	call 04fb4h		;93ab
	ld hl,001e4h		;93ae
	ld de,099d0h		;93b1
	jp jefe_final_texto		;93b4   ; jefe_final_texto: Guarda casilla y texto
jefe_final_8:		; Estado 8: parpadeo (0x9896) [b15:7D3C]
	cp 008h		;93b7
	jr nz,jefe_final_9		;93b9
	call L_9896		;93bb
	call jefe_final_letra		;93be   ; jefe_final_letra: Una letra
	jp c,L_9550		;93c1
	inc (iy+005h)		;93c4
	ld (iy+00fh),00ah		;93c7
	ld (iy+003h),000h		;93cb
	ld (iy+00eh),000h		;93cf
	ld hl,0012fh		;93d3
	ld de,09aeah		;93d6
	call 07103h		;93d9   ; dibujo_letras: Un dibujo de letras en la casilla HL (juego)
	jp L_9550		;93dc
jefe_final_9:		; Estado 9 [b15:7D64]
	cp 009h		;93df
	jp nz,jefe_final_10		;93e1   ; jefe_final_10: Estado 0x0A
	dec (iy+00fh)		;93e4
	jp nz,L_9550		;93e7
	ld (iy+00fh),00ah		;93ea
	ld de,09ac0h		;93ee
	ld a,(iy+003h)		;93f1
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
	ld (iy+003h),000h		;940c
	inc (iy+00eh)		;9410
	ld a,(iy+00eh)		;9413
	cp 001h		;9416
	jr z,jefe_final_cosas		;9418
	cp 002h		;941a
	jr z,jefe_final_colores		;941c
	ld hl,0f8c0h		;941e
	ld bc,00010h		;9421
	ld a,00dh		;9424
	call 05cddh		;9426
	ld hl,0dcc0h		;9429
	ld (hl),09fh		;942c
	inc hl			;942e
	ld (hl),090h		;942f
	inc hl			;9431
	ld (hl),040h		;9432
	ld hl,0016eh		;9434
	ld de,09aefh		;9437
	call 07103h		;943a   ; dibujo_letras: Un dibujo de letras en la casilla HL (juego)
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
	inc (iy+003h)		;9461
	ld hl,0016eh		;9464
	call 07103h		;9467   ; dibujo_letras: Un dibujo de letras en la casilla HL (juego)
	jp L_9550		;946a
jefe_final_cosas:		; Las cosas del final [b15:7DF2]
	ld hl,0f8a0h		;946d
	ld bc,00010h		;9470
	ld a,009h		;9473
	call 05cddh		;9475
	ld hl,0dca0h		;9478
	ld a,060h		;947b
jefe_final_cosa:		; Una [b15:7E02]
	ld (hl),09fh		;947d
	inc hl			;947f
	ld (hl),a			;9480
	inc hl			;9481
	ld (hl),040h		;9482
	jp L_9550		;9484
jefe_final_colores:		; Colores de las cosas del final [b15:7E0C]
	ld hl,0f8b0h		;9487
	ld bc,00010h		;948a
	ld a,001h		;948d
	call 05cddh		;948f
	ld hl,0dcb0h		;9492
	ld a,078h		;9495
	jr jefe_final_cosa		;9497
jefe_final_10:		; Estado 0x0A [b15:7E1E]
	cp 00ah		;9499
	jr nz,jefe_final_11		;949b
	call L_9896		;949d
	call jefe_final_letra		;94a0   ; jefe_final_letra: Una letra
	jp c,L_9550		;94a3
	ld hl,001e4h		;94a6
	ld de,09a6fh		;94a9
	call 04fb4h		;94ac
	ld hl,00224h		;94af
	ld de,09a6fh		;94b2
	call 04fb4h		;94b5
	inc (iy+005h)		;94b8
	jp L_9550		;94bb
jefe_final_11:		; Estado 0x0B: espera a que los jugadores bajen (Y 0xA8) [b15:7E43]
	cp 00bh		;94be
	jr nz,jefe_final_12		;94c0
	ld a,(ix+000h)		;94c2
	cp 0a8h		;94c5
	jp nc,L_9550		;94c7
	ld a,(ix+001h)		;94ca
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
	jr z,L_9550		;94e9
	ld a,(ix+020h)		;94eb
	cp 0a8h		;94ee
	jr nc,L_9550		;94f0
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
	jr L_9550		;950d
jefe_final_texto_3:		; El texto de 0x9A59 [b15:7E94]
	ld hl,001e4h		;950f
	ld de,09a59h		;9512
	ld (iy+003h),000h		;9515
	inc (iy+005h)		;9519
	jp jefe_final_texto		;951c   ; jefe_final_texto: Guarda casilla y texto
jefe_final_texto_4:		; El texto de 0x9A15 [b15:7EA4]
	inc (iy+005h)		;951f
	ld (iy+003h),001h		;9522
	ld hl,001e4h		;9526
	ld de,09a15h		;9529
	jp jefe_final_texto		;952c   ; jefe_final_texto: Guarda casilla y texto
jefe_final_12:		; Ultimo estado: texto letra a letra [b15:7EB4]
	call L_9896		;952f
	call jefe_final_letra		;9532   ; jefe_final_letra: Una letra
	jr c,L_9550		;9535
	ld a,(iy+003h)		;9537
	and a			;953a
	jr z,jefe_final_texto_5		;953b
	ld a,003h		;953d
	ld (0bd6ch),a		;953f   ; 0xBD6C fase superada
	ret			;9542
jefe_final_texto_5:		; El de 0x9A6F [b15:7EC8]
	ld hl,001e4h		;9543
	ld de,09a6fh		;9546
	call 04fb4h		;9549
	ld (iy+005h),00bh		;954c
L_9550:
	jr jefe_final_sprite		;9550
jefe_final_salta:		; Con 0xBD40 en 8 o mas, estado 3 [b15:7ED7]
	ld a,(0bd40h)		;9552
L_9555:
	cp 008h		;9555
L_9557:
	jr c,jefe_final_sprite		;9557
	ld (iy+005h),003h		;9559
jefe_final_sprite:		; El dibujo del jefe final (0x95C3 o 0x95CC el 7) [b15:7EE2]
	ld a,(iy+00ch)		;955d
L_9560:
	and 001h		;9560
L_9562:
	ld b,a			;9562
jefe_final_sprite_tabla:		; La tabla [b15:7EE8]
	ld hl,095c3h		;9563
L_9566:
	ld a,(iy+004h)		;9566
L_9569:
	cp 007h		;9569
L_956B:
	jr nz,jefe_final_sprite_pon		;956b
L_956D:
	ld hl,095cch		;956d
jefe_final_sprite_pon:		; Pinta [b15:7EF5]
	ld a,b			;9570
L_9571:
	add a,a			;9571
L_9572:
	add a,b			;9572
L_9573:
	call L_8754		;9573
L_9576:
	ld (iy+002h),a		;9576
L_9579:
	add a,004h		;9579
L_957B:
	ld (iy+012h),a		;957b
L_957E:
	inc hl			;957e
L_957F:
	ld a,(hl)			;957f
L_9580:
	ld (iy+022h),a		;9580
L_9583:
	add a,004h		;9583
L_9585:
	ld (iy+032h),a		;9585
L_9588:
	inc hl			;9588
L_9589:
	ld a,(hl)			;9589
L_958A:
	ld (iy+042h),a		;958a
L_958D:
	add a,004h		;958d
L_958F:
	ld (iy+052h),a		;958f
L_9592:
	ld a,(iy+00ah)		;9592
L_9595:
	ld (iy+000h),a		;9595
L_9598:
	ld (iy+010h),a		;9598
L_959B:
	add a,010h		;959b
L_959D:
	ld (iy+020h),a		;959d
L_95A0:
	ld (iy+030h),a		;95a0
L_95A3:
	ld (iy+040h),a		;95a3
L_95A6:
	ld (iy+050h),a		;95a6
L_95A9:
	ld a,(iy+00bh)		;95a9
L_95AC:
	ld (iy+001h),a		;95ac
L_95AF:
	ld (iy+011h),a		;95af
L_95B2:
	sub 008h		;95b2
L_95B4:
	ld (iy+021h),a		;95b4
L_95B7:
	ld (iy+031h),a		;95b7
L_95BA:
	add a,010h		;95ba
L_95BC:
	ld (iy+041h),a		;95bc
L_95BF:
	ld (iy+051h),a		;95bf
L_95C2:
	ret			;95c2

; ----------------------------------------------------------------------
; DATOS sin identificar  0x95c3..0x9896  (723 bytes)
DATA_95C3:
	defb 080h,0b0h,0c8h,088h,0b8h,0d0h,090h,0c0h,0d8h,098h,0b0h,0c8h,0a0h,0b8h,0d0h,0a8h	; 95c3  ................
	defb 0c0h,0d8h,0fdh,07eh,003h,0a7h,020h,051h,0fdh,034h,003h,0afh,006h,010h,0fdh,0e5h	; 95d3  ...~.. Q.4......
	defb 0fdh,06eh,00ah,0fdh,066h,00bh,0fdh,075h,00ah,0fdh,074h,00bh,0fdh,075h,00ch,0fdh	; 95e3  .n..f..u..t..u..
	defb 074h,00dh,0fdh,075h,00eh,0fdh,074h,00fh,0fdh,077h,007h,03ch,0fdh,077h,009h,03ch	; 95f3  t..u..t..w.<.w.<
	defb 0fdh,036h,003h,001h,0fdh,036h,006h,000h,0fdh,036h,008h,000h,0fdh,036h,002h,070h	; 9603  .6...6...6...6.p
	defb 011h,010h,000h,0fdh,019h,010h,0cfh,0afh,032h,07ah,0bdh,021h,0a0h,0f8h,001h,000h	; 9613  ........2z.!....
	defb 001h,03eh,00eh,0cdh,0ddh,05ch,0fdh,0e1h,0c9h,0fdh,0e5h,006h,010h,0c5h,0cdh,0b2h	; 9623  .>...\..........
	defb 096h,0fdh,07eh,003h,0feh,014h,038h,005h,0cdh,0c3h,096h,018h,003h,0fdh,034h,003h	; 9633  ..~...8.......4.
	defb 0fdh,034h,005h,0fdh,07eh,005h,0e6h,001h,020h,00eh,0fdh,07eh,00ah,0fdh,077h,000h	; 9643  .4..~... ..~..w.
	defb 0fdh,07eh,00bh,0fdh,077h,001h,018h,013h,0fdh,07eh,003h,0feh,014h,038h,00ch,0fdh	; 9653  .~..w....~...8..
	defb 07eh,00ch,0fdh,077h,000h,0fdh,07eh,00dh,0fdh,077h,001h,0fdh,07eh,00ah,0feh,0b8h	; 9663  ~..w..~..w..~...
	defb 030h,00fh,0feh,020h,038h,00bh,0fdh,07eh,00bh,0feh,008h,038h,004h,0feh,0e8h,038h	; 9673  0.. 8..~...8...8
	defb 008h	; 9683
explosion_trozo_fuera:		; Fuera (Y 0xEC); sigue en 0x8000 (la instruccion de 7FFE esta partida) [b15:7FF6]
	defb 03eh,0ech,0fdh,077h,00ah,0fdh,077h,00ch,011h,010h,000h,0fdh,019h,0c1h,010h,09ch	; 9684  >..w..w.........
	defb 0fdh,0e1h,03eh,00bh,0cdh,0cbh,057h,03ah,07ah,0bdh,03ch,032h,07ah,0bdh,0feh,090h	; 9694  ..>...W:z.<2z...
	defb 0d8h,03eh,002h,032h,06ch,0bdh,03eh,001h,032h,039h,0bdh,0c3h,08ah,087h,021h,0d0h	; 96a4  .>.2l.>.29....!.
	defb 096h,0fdh,07eh,007h,087h,085h,030h,001h,024h,06fh,05eh,023h,056h,0ebh,0e9h,0fdh	; 96b4  ..~...0.$o^#V...
	defb 0e5h,011h,002h,000h,0fdh,019h,0cdh,0b2h,096h,0fdh,0e1h,0c9h,010h,097h,020h,097h	; 96c4  .............. .
	defb 025h,097h,02ah,097h,03ah,098h,066h,097h,061h,097h,05ch,097h,014h,097h,08ch,097h	; 96d4  %.*.:.f.a.\.....
	defb 091h,097h,096h,097h,05ah,098h,0c6h,097h,0c1h,097h,0bch,097h,018h,097h,0eeh,097h	; 96e4  ....Z...........
	defb 0f3h,097h,0f8h,097h,06eh,098h,00bh,098h,006h,098h,001h,098h,01ch,097h,014h,098h	; 96f4  ....n...........
	defb 019h,098h,01eh,098h,082h,098h,031h,098h,02ch,098h,027h,098h,0fdh,035h,00ah,0c9h	; 9704  ......1.,.'..5..
	defb 0fdh,034h,00bh,0c9h,0fdh,034h,00ah,0c9h,0fdh,035h,00bh,0c9h,021h,0b6h,098h,018h	; 9714  .4...4...5..!...
	defb 008h,021h,0deh,098h,018h,003h,021h,006h,099h,011h,001h,0ffh,0fdh,07eh,006h,0cdh	; 9724  .!....!......~..
	defb 054h,087h,047h,0e6h,0f0h,028h,007h	; 9734
y_mas_d:		; Y + D [b02:8078]
	defb 0fdh,07eh,00ah,082h,0fdh,077h,00ah,078h,0e6h,00fh,028h,007h,0fdh,07eh,00bh,083h	; 973b  .~...w.x..(..~..
	defb 0fdh,077h,00bh	; 974b
curva_siguiente:		; Paso siguiente, de 0 a 39 [b02:80C0]
	defb 0fdh,034h,006h,0fdh,07eh,006h,0feh,028h,0d8h,0fdh,036h,006h,000h,0c9h,021h,0b6h	; 974e  .4..~..(..6...!.
	defb 098h,018h,008h,021h,0deh,098h,018h,003h,021h,006h,099h,011h,001h,0ffh,0fdh,07eh	; 975e  ...!....!......~
	defb 006h,0cdh,054h,087h,047h,0e6h,00fh,028h,007h,0fdh,07eh,00ah,082h,0fdh,077h,00ah	; 976e  ..T.G..(..~...w.
	defb 078h,0e6h,0f0h,028h,0cbh,0fdh,07eh,00bh,083h,0fdh,077h,00bh,018h,0c2h,021h,0b6h	; 977e  x..(..~...w...!.
	defb 098h,018h,008h,021h,0deh,098h,018h,003h,021h,006h,099h,011h,001h,001h,0fdh,07eh	; 978e  ...!....!......~
	defb 006h,0cdh,054h,087h,047h,0e6h,0f0h,028h,007h	; 979e  ..T.G..(.
x_mas_d:		; X + D [b02:8082]
	defb 0fdh,07eh,00bh,082h,0fdh,077h,00bh,078h,0e6h,00fh,028h,09bh,0fdh,07eh,00ah,083h	; 97a7  .~...w.x..(..~..
	defb 0fdh,077h,00ah,018h,092h,021h,0b6h,098h,018h,008h,021h,0deh,098h,018h,003h,021h	; 97b7  .w...!....!....!
	defb 006h,099h,011h,001h,001h,0fdh,07eh,006h,0cdh,054h,087h,047h,0e6h,00fh,028h,007h	; 97c7  ......~..T.G..(.
	defb 0fdh,07eh,00bh,082h,0fdh,077h,00bh,078h,0e6h,0f0h,0cah,04eh,097h,0fdh,07eh,00ah	; 97d7  .~...w.x...N..~.
	defb 083h,0fdh,077h,00ah,0c3h,04eh,097h,021h,0b6h,098h,018h,008h,021h,0deh,098h,018h	; 97e7  ..w..N.!....!...
	defb 003h,021h,006h,099h,011h,0ffh,001h,0c3h,030h,097h,021h,0b6h,098h,018h,008h,021h	; 97f7  .!......0.!....!
	defb 0deh,098h,018h,003h,021h,006h,099h,011h,0ffh,001h,0c3h,06ch,097h,021h,0b6h,098h	; 9807  ....!......l.!..
	defb 018h,008h,021h,0deh,098h,018h,003h,021h,006h,099h,011h,0ffh,0ffh,0c3h,09ch,097h	; 9817  ..!....!........
	defb 021h,0b6h,098h,018h,008h,021h,0deh,098h,018h,003h,021h,006h,099h,011h,0ffh,0ffh	; 9827  !....!....!.....
	defb 0c3h,0cch,097h,021h,02eh,099h,0fdh,07eh,006h,0cdh,054h,087h,0a7h,028h,006h,0fdh	; 9837  ...!...~..T..(..
	defb 035h,00ah,0fdh,034h,00bh	; 9847
paso_corto_siguiente:		; Paso siguiente, de 0 a 9 [b02:81A3]
	defb 0fdh,034h,006h,0fdh,07eh,006h,0feh,00ah,0d8h,0afh,0fdh,077h,006h,0c9h,021h,02eh	; 984c  .4..~......w..!.
	defb 099h,0fdh,07eh,006h,0cdh,054h,087h,0a7h,028h,0e6h,0fdh,034h,00ah,0fdh,034h,00bh	; 985c  ..~..T..(..4..4.
	defb 018h,0deh,021h,02eh,099h,0fdh,07eh,006h,0cdh,054h,087h,0a7h,028h,0d2h,0fdh,034h	; 986c  ..!...~..T..(..4
	defb 00ah,0fdh,035h,00bh,018h,0cah,021h,02eh,099h,0fdh,07eh,006h,0cdh,054h,087h,0a7h	; 987c  ..5...!...~..T..
	defb 028h,0beh,0fdh,035h,00ah,0fdh,035h,00bh,018h,0b6h	; 988c  (..5..5...

; ======================================================================
; CODIGO 0x9896..0x98b6  (32 bytes)
; ======================================================================


L_9896:
	ld a,(0bd93h)		;9896
	cp 008h		;9899
	ret c			;989b
	xor a			;989c
	ld (0bd93h),a		;989d
	inc (iy+015h)		;98a0
	ld a,(iy+015h)		;98a3
	ld de,09adch		;98a6
	and 001h		;98a9
	jr z,L_98B0		;98ab
	ld de,09ae3h		;98ad
L_98B0:
	ld hl,0014fh		;98b0
	jp 07103h		;98b3   ; dibujo_letras: Un dibujo de letras en la casilla HL (juego)

; ----------------------------------------------------------------------
; DATOS sin identificar  0x98b6..0xa500  (3146 bytes)
DATA_98B6:
	defb 010h,010h,011h,010h,010h,010h,010h,011h,010h,010h,010h,010h,011h,010h,010h,010h	; 98b6  ................
	defb 010h,011h,010h,010h,010h,010h,011h,010h,010h,000h,010h,011h,010h,010h,010h,010h	; 98c6  ................
	defb 011h,010h,010h,010h,010h,011h,010h,010h,010h,011h,010h,011h,010h,010h,001h,010h	; 98d6  ................
	defb 010h,011h,010h,011h,010h,010h,011h,010h,011h,010h,010h,001h,010h,010h,011h,010h	; 98e6  ................
	defb 011h,010h,010h,011h,010h,011h,010h,010h,001h,010h,010h,011h,010h,011h,010h,010h	; 98f6  ................
	defb 011h,010h,011h,000h,011h,010h,011h,010h,001h,010h,011h,011h,010h,011h,010h,001h	; 9906  ................
	defb 010h,011h,010h,011h,000h,010h,011h,010h,011h,010h,011h,000h,011h,010h,011h,011h	; 9916  ................
	defb 010h,001h,010h,011h,010h,011h,000h,011h,001h,000h,001h,001h,001h,000h,001h,001h	; 9926  ................
	defb 000h,001h,054h,045h,054h,045h,010h,063h,068h,054h,0ffh,04ch,078h,041h,05bh,078h	; 9936  ..TETE.chT.LxA[x
	defb 06dh,010h,045h,06dh,04fh,06dh,04fh,078h,076h,04fh,065h,042h,04bh,078h,073h,054h	; 9946  m.EmOmOxvOeBKxsT
	defb 0ffh,052h,078h,059h,010h,053h,078h,040h,06ch,010h,045h,047h,04bh,052h,04bh,05eh	; 9956  .RxY.Sx@l.EGKRK^
	defb 076h,04fh,066h,010h,04eh,042h,059h,041h,047h,05eh,041h,0ffh,04eh,058h,045h,06bh	; 9966  vOf.NBYAG^A.NXEk
	defb 067h,010h,04bh,078h,045h,06dh,04dh,041h,048h,078h,06dh,06ch,010h,054h,047h,04bh	; 9976  g.KxEmMAHxml.TGK
	defb 052h,063h,068h,0ffh,062h,042h,001h,053h,078h,010h,063h,076h,052h,05fh,068h,045h	; 9986  Rch.bB.Sx.cvR_hE
	defb 078h,010h,065h,041h,0ffh,0ffh,042h,079h,060h,010h,049h,055h,047h,066h,04bh,041h	; 9996  x.eA..By`.IUGfKA
	defb 063h,051h,04bh,078h,073h,0ffh,062h,042h,045h,078h,05eh,06dh,054h,066h,06dh,0ffh	; 99a6  cQKxs.bBEx^mTfm.
	defb 04dh,078h,076h,04fh,041h,010h,045h,043h,068h,055h,010h,04bh,052h,063h,068h,00ah	; 99b6  MxvOA.EChU.KRch.
	defb 0ffh,0ffh,059h,078h,045h,062h,06dh,00ah,0ffh,0ffh,047h,041h,06dh,05bh,07bh,068h	; 99c6  ..YxEbm...GAm[{h
	defb 010h,05ah,05eh,051h,05bh,078h,04bh,055h,0ffh,044h,05eh,043h,055h,010h,041h,04fh	; 99d6  .Z^Q[xKU.D^CU.AO
	defb 04ch,078h,066h,04bh,04fh,0ffh,045h,05fh,04fh,050h,06ch,010h,064h,068h,04bh,052h	; 99e6  LxfKO.E_OPl.dhKR
	defb 044h,047h,069h,0ffh,0ffh,053h,078h,069h,052h,078h,062h,04ch,046h,054h,010h,047h	; 99f6  DGi..SxiRxbLFT.G
	defb 041h,06ch,0ffh,001h,051h,010h,043h,066h,05ah,078h,054h,04ah,041h,0ffh,0ffh,044h	; 9a06  Al..Q.CfZxTJA..D
	defb 05eh,043h,059h,010h,05dh,06dh,053h,042h,055h,010h,065h,041h,049h,055h,010h,054h	; 9a16  ^CY.]mSBU.eAIU.T
	defb 076h,04fh,057h,0ffh,046h,06dh,058h,010h,047h,041h,062h,010h,046h,078h,06dh,058h	; 9a26  vOW.FmX.GAb.FxmX
	defb 047h,041h,062h,010h,05fh,054h,044h,05eh,043h,055h,063h,06ah,042h,0ffh,062h,076h	; 9a36  GAb._TD^CUcjB.bv
	defb 053h,010h,062h,076h,053h,010h,065h,041h,049h,055h,010h,054h,068h,06dh,04fh,078h	; 9a46  S.bvS.eAIU.ThmOx
	defb 065h,0ffh,0ffh,040h,05eh,067h,010h,065h,047h,045h,078h,010h,05bh,045h,041h,058h	; 9a56  e..@^g.eGEx.[EAX
	defb 059h,010h,065h,047h,054h,041h,065h,0ffh,0ffh,010h,010h,010h,010h,010h,010h,010h	; 9a66  Y.eGTAe.........
	defb 010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,0ffh,0c0h	; 9a76  ................
	defb 007h,008h,000h,000h,000h,0c1h,0c2h,000h,000h,000h,000h,000h,0c4h,0c5h,0c6h,0c7h	; 9a86  ................
	defb 000h,000h,000h,0e3h,0c8h,0c0h,0c3h,0cbh,0e0h,000h,000h,0e7h,0cch,0cdh,0ceh,0cfh	; 9a96  ................
	defb 0e4h,000h,000h,0ebh,0d0h,0d1h,0d2h,0d3h,0e8h,000h,0eeh,0efh,0d4h,0d5h,0d6h,0d7h	; 9aa6  ................
	defb 0ech,0edh,0dch,0ddh,0d8h,0d9h,0dah,0dbh,0deh,0dfh,0c0h,002h,002h,0f0h,0f1h,0f4h	; 9ab6  ................
	defb 0f5h,0c0h,002h,002h,0f2h,0f3h,0f6h,0f7h,0c0h,002h,002h,0f8h,0f9h,0fch,0fdh,0c0h	; 9ac6  ................
	defb 002h,002h,0fah,0fbh,0feh,0ffh,0c0h,001h,002h,0e1h,0e2h,0e5h,0e6h,0c0h,002h,002h	; 9ad6  ................
	defb 0cdh,0ceh,0d1h,0d2h,0c0h,001h,002h,0c9h,0cah,0c0h,002h,002h,0d0h,0d1h,0d4h,0d5h	; 9ae6  ................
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
	defb 001h,01eh,000h,009h,0c1h,010h,0e4h,0c9h,040h,002h,002h,018h,019h,01ch,01dh,040h	; 9e26  ........@......@
	defb 002h,002h,01ah,01bh,01eh,01fh,040h,002h,002h,008h,009h,00ch,00dh,040h,004h,002h	; 9e36  ......@......@..
	defb 01ah,01bh,01eh,01fh,008h,009h,00ch,00dh,07eh,0feh,050h,030h,02ch,011h,031h,09eh	; 9e46  ........~.P0,.1.
	defb 01ah,0beh,020h,00fh,013h,023h,01ah,0beh,020h,009h,013h,001h,01fh,000h,009h,01ah	; 9e56  .. ..#.. .......
	defb 0beh,028h,016h,011h,02eh,09eh,0cdh,007h,09eh,0fdh,06eh,00ah,0fdh,066h,00bh,011h	; 9e66  .(........n..f..
	defb 02eh,09eh,0afh,032h,07ch,0bdh,0cdh,003h,071h,0fdh,07eh,004h,0feh,00fh,028h,005h	; 9e76  ...2|...q.~...(.
	defb 0fdh,07eh,003h,0a7h,0c0h,0fdh,06eh,006h,0fdh,066h,007h,07eh,0feh,050h,0d0h,0fdh	; 9e86  .~....n..f.~.P..
	defb 07eh,00fh,0a7h,028h,008h,011h,0c0h,0ffh,019h,07eh,0feh,050h,0d0h,0ddh,0e5h,0ddh	; 9e96  ~..(.....~.P....
	defb 021h,000h,0dch,0cdh,0e7h,09eh,03ah,06ch,0bdh,0a7h,028h,006h,0afh,032h,035h,0bdh	; 9ea6  !.....:l..(..25.
	defb 018h,024h,03ah,009h,0bch,0a7h,028h,01eh,03ah,06dh,0bdh,032h,068h,0bdh,0ddh,021h	; 9eb6  .$:...(.:m.2h..!
	defb 020h,0dch,0cdh,0e7h,09eh,03ah,06ch,0bdh,0a7h,028h,00bh,0fdh,07eh,00fh,0a7h,028h	; 9ec6   ....:l..(..~..(
	defb 005h,03eh,001h,032h,035h,0bdh,0ddh,0e1h,03ah,06ch,0bdh,0a7h,0c2h,079h,086h,018h	; 9ed6  .>.25...:l...y..
	defb 062h,0ddh,07eh,006h,0a7h,0c0h,0ddh,07eh,009h,0a7h,0c0h,0ddh,07eh,000h,0fdh,046h	; 9ee6  b.~....~....~..F
	defb 000h,090h,0feh,0f8h,030h,004h,0feh,008h,030h,048h,0ddh,07eh,001h,0fdh,046h,001h	; 9ef6  ....0...0H.~..F.
	defb 090h,0feh,0f8h,030h,004h,0feh,008h,030h,039h,03ah,068h,0bdh,0feh,001h,020h,032h	; 9f06  ...0...09:h... 2
	defb 03ah,019h,0bch,0a7h,020h,006h,0fdh,07eh,00fh,0a7h,028h,009h,0afh,032h,019h,0bch	; 9f16  :... ..~..(..2..
	defb 03eh,001h,032h,039h,0bdh,0afh,032h,038h,0bdh,0fdh,07eh,00fh,0a7h,028h,005h,03eh	; 9f26  >.29..28..~..(.>
	defb 001h,032h,038h,0bdh,0fdh,06eh,00ah,0fdh,066h,00bh,022h,036h,0bdh,03eh,001h,032h	; 9f36  .28..n..f."6.>.2
	defb 06ch,0bdh,0c9h,0cdh,052h,09fh,0d0h,0fdh,036h,005h,001h,0c9h,0fdh,07eh,008h,047h	; 9f46  l...R...6....~.G
	defb 03ah,07bh,0bch,0b8h,028h,002h,030h,007h,0c6h,018h,0b8h,038h,002h,0a7h,0c9h,037h	; 9f56  :{..(.0....8...7
	defb 0c9h,0fdh,07eh,008h,047h,03ah,07bh,0bch,04fh,0d6h,002h,030h,002h,03eh,000h,0b8h	; 9f66  ..~.G:{.O..0.>..
	defb 028h,002h,030h,036h,079h,0c6h,01fh,018h,010h,0fdh,07eh,008h,047h,03ah,07bh,0bch	; 9f76  (.06y.....~.G:{.
	defb 0c6h,002h,0b8h,028h,002h,030h,023h,0c6h,015h,0b8h,038h,01eh,0fdh,034h,005h,03ah	; 9f86  ...(.0#...8..4.:
	defb 07bh,0bch,047h,0fdh,07eh,008h,090h,0e6h,01fh,007h,007h,007h,047h,03eh,0d0h,090h	; 9f96  {.G.~.......G>..
	defb 047h,03ah,043h,0bch,080h,0fdh,077h,000h,0a7h,0c9h,037h,0c9h,0fdh,07eh,005h,0a7h	; 9fa6  G:C...w...7..~..
	defb 0c2h,054h,0a0h,0fdh,07eh,008h,0feh,017h,038h,021h,03ah,07bh,0bch,047h,03ah,04fh	; 9fb6  .T..~...8!:{.G:O
	defb 0bch,0b8h,038h,017h,028h,015h,0fdh,0e5h,0cdh,01ah,04ch,0cdh,045h,074h,0fdh,0e1h	; 9fc6  ..8.(.....L.Et..
	defb 0fdh,046h,008h,03ah,07bh,0bch,0b8h,030h,002h,018h,0dfh,03ah,07bh,0bch,047h,0fdh	; 9fd6  .F.:{..0...:{.G.
	defb 07eh,008h,090h,0e6h,01fh,007h,007h,007h,047h,03eh,0d0h,090h,047h,03ah,043h,0bch	; 9fe6  ~.......G>..G:C.
	defb 080h,0ddh,077h,00ah,0fdh,07eh,001h,0ddh,077h,00bh,01ah,013h,032h,072h,0bdh,01ah	; 9ff6  ..w..~..w...2r..
	defb 013h,06fh,01ah,013h,0edh,053h,073h,0bdh,067h,0ebh,01ah,0d5h,0e6h,001h,0a7h,020h	; a006  .o...Ss.g......
	defb 005h,0cdh,05fh,04fh,018h,003h,0cdh,04dh,04fh,0d1h,01ah,013h,0e6h,0f0h,032h,032h	; a016  .._O...MO.....22
	defb 0bch,01ah,013h,032h,075h,0bdh,032h,085h,0bdh,01ah,013h,032h,076h,0bdh,0edh,053h	; a026  ...2u.2....2v..S
	defb 077h,0bdh,0edh,053h,083h,0bdh,02ah,081h,0bdh,03ah,072h,0bdh,047h,0edh,05bh,083h	; a036  w..S..*..:r.G.[.
	defb 0bdh,03ah,076h,0bdh,04fh,01ah,0a7h,028h,00dh,0e5h,0d5h,0c5h,02ah,087h,0bdh,01ah	; a046  .:v.O..(....*...
	defb 0cdh,068h,04fh,0c1h,0d1h,0e1h,013h,023h,0e5h,02ah,087h,0bdh,023h,022h,087h,0bdh	; a056  .hO....#.*..#"..
	defb 0e1h,005h,028h,009h,00dh,020h,0deh,0edh,05bh,077h,0bdh,018h,0d0h,03ah,071h,0bdh	; a066  ..(.. ..[w...:q.
	defb 03dh,032h,071h,0bdh,0a7h,020h,005h,0edh,05bh,073h,0bdh,0c9h,00dh,028h,003h,013h	; a076  =2q.. ..[s...(..
	defb 018h,0fah,0edh,053h,083h,0bdh,03ah,085h,0bdh,03dh,032h,085h,0bdh,0a7h,028h,01eh	; a086  ...S..:..=2...(.
	defb 02ah,081h,0bdh,0d5h,011h,020h,000h,019h,0d1h,022h,081h,0bdh,02ah,089h,0bdh,0d5h	; a096  *.... ..."..*...
	defb 011h,020h,000h,019h,0d1h,022h,089h,0bdh,022h,087h,0bdh,0c3h,03ch,070h,03ah,075h	; a0a6  . ...".."...<p:u
	defb 0bdh,032h,085h,0bdh,0edh,05bh,077h,0bdh,0edh,053h,083h,0bdh,0c3h,096h,070h,021h	; a0b6  .2...[w..S....p!
	defb 000h,0c0h,0a7h,04fh,028h,009h,047h,0d5h,011h,020h,000h,019h,010h,0fdh,0d1h,01ah	; a0c6  ...O(.G.. ......
	defb 013h,047h,085h,030h,001h,024h,06fh,0e5h,021h,000h,000h,03ah,07ch,0bdh,084h,067h	; a0d6  .G.0.$o.!..:|..g
	defb 079h,0a7h,028h,00bh,048h,047h,0d5h,011h,020h,000h,019h,010h,0fdh,0d1h,041h,07dh	; a0e6  y.(.HG.. .....A}
	defb 080h,030h,001h,024h,06fh,022h,089h,0bdh,022h,087h,0bdh,0e1h,0c9h,03ah,07ch,0bdh	; a0f6  .0.$o".."....:|.
	defb 047h,07ch,080h,0e6h,00fh,067h,0e6h,00ch,032h,07eh,0bdh,01ah,0e6h,0f0h,032h,032h	; a106  G|...g..2~....22
	defb 0bch,01ah,013h,0e6h,00fh,020h,005h,0cdh,05fh,04fh,018h,003h,0cdh,04dh,04fh,01ah	; a116  ..... .._O...MO.
	defb 013h,047h,01ah,013h,032h,071h,0bdh,03ah,071h,0bdh,04fh,0e5h,01ah,0a7h,028h,007h	; a126  .G..2q.:q.O...(.
	defb 0e5h,0d5h,0cdh,068h,04fh,0d1h,0e1h,013h,023h,00dh,020h,0f0h,0e1h,0d5h,011h,020h	; a136  ...hO...#. ....
	defb 000h,019h,07ch,0e6h,003h,067h,03ah,07eh,0bdh,0b4h,067h,0d1h,010h,0d9h,0c9h,03ah	; a146  ..|..g:~..g....:
	defb 012h,0bch,085h,030h,001h,024h,06fh,07eh,0c9h,03ah,015h,0bch,087h,085h,030h,001h	; a156  ...0.$o~.:....0.
	defb 024h,06fh,05eh,023h,056h,0c9h,03eh,001h,032h,002h,0bch,0cdh,0f4h,057h,021h,03eh	; a166  $o^#V.>.2....W!>
	defb 0bch,006h,024h,036h,000h,023h,010h,0fbh,021h,000h,0cbh,011h,000h,010h,006h,020h	; a176  ..$6.#..!......
	defb 036h,032h,0e5h,019h,036h,000h,0e1h,023h,010h,0f6h,0cdh,05fh,072h,021h,040h,003h	; a186  62..6..#..._r!@.
	defb 022h,045h,0bch,021h,000h,0cbh,022h,047h,0bch,0afh,032h,041h,0bch,006h,01dh,00eh	; a196  "E.!.."G..2A....
	defb 008h,0c5h,0cdh,045h,074h,0c1h,00dh,020h,0f8h,0afh,032h,033h,0bch,010h,0f0h,021h	; a1a6  ...Et.. ..23...!
	defb 080h,003h,022h,04bh,0bch,021h,040h,0cbh,022h,04dh,0bch,0afh,032h,042h,0bch,03eh	; a1b6  .."K.!@."M..2B.>
	defb 009h,032h,033h,0bch,0cdh,0d1h,071h,0cdh,0e7h,071h,0c9h,03ah,034h,0bdh,0a7h,020h	; a1c6  .23...q..q.:4..
	defb 005h,011h,040h,000h,018h,003h,011h,050h,000h,021h,000h,085h,006h,010h,0c3h,016h	; a1d6  ..@....P.!......
	defb 081h,03ah,00ch,0bch,0a7h,028h,005h,021h,04dh,072h,018h,003h,021h,03bh,072h,03ah	; a1e6  .:...(.!Mr..!.r:
	defb 000h,0bch,047h,03ah,005h,0bch,0b0h,028h,029h,03ah,019h,0bch,0a7h,020h,026h,03ah	; a1f6  ..G:...():... &:
	defb 034h,0bdh,0a7h,020h,024h,03ah,012h,0bch,03ch,087h,085h,030h,001h,024h,06fh,05eh	; a206  4.. $:..<..0.$o^
	defb 023h,056h,021h,000h,0a4h,006h,00ch,0cdh,016h,081h,0cdh,0f4h,057h,0afh,032h,002h	; a216  #V!.........W.2.
	defb 0bch,0c9h,0afh,018h,0e4h,03eh,006h,018h,0e0h,0feh,006h,028h,004h,03eh,007h,018h	; a226  .....>.....(.>..
	defb 0d8h,03eh,008h,018h,0d4h,030h,001h,03ch,001h,048h,001h,054h,001h,060h,001h,06ch	; a236  .>...0.<.H.T.`.l
	defb 001h,078h,001h,084h,001h,090h,001h,09ch,001h,0a8h,001h,0b4h,001h,0c0h,001h,0cch	; a246  .x..............
	defb 001h,0d8h,001h,0e4h,001h,0f0h,001h,0fch,001h,03ah,019h,0bch,0a7h,020h,01eh,00eh	; a256  .........:... ..
	defb 000h,03ah,010h,0bch,0feh,033h,028h,00ah,0feh,032h,020h,008h,006h,00bh,03eh,012h	; a266  .:...3(..2 ...>.
	defb 018h,015h,03eh,031h,0feh,00ah,038h,00bh,0d6h,00ah,00ch,018h,0f7h,03dh,047h,03eh	; a276  ..>1..8......=G>
	defb 012h,018h,004h,047h,079h,0c6h,00dh,0c5h,0cdh,051h,080h,0c1h,078h,021h,080h,09ch	; a286  ...Gy....Q..x!..
	defb 087h,087h,0cdh,058h,071h,006h,004h,078h,03dh,032h,015h,0bch,07eh,0c5h,0e5h,0cdh	; a296  ...Xq..x=2..~...
	defb 0ebh,072h,0e1h,0c1h,023h,07eh,0a7h,028h,002h,010h,0ech,021h,000h,0c0h,03ah,015h	; a2a6  .r..#~.(...!..:.
	defb 0bch,0a7h,04fh,028h,007h,011h,0c0h,002h,047h,019h,010h,0fdh,03eh,003h,091h,028h	; a2b6  ..O(....G...>..(
	defb 007h,047h,00eh,016h,0afh,081h,010h,0fdh,032h,04fh,0bch,03ah,015h,0bch,0a7h,0c8h	; a2c6  .G......2O.:....
	defb 011h,0c0h,000h,0edh,052h,006h,0c0h,011h,000h,010h,036h,032h,0e5h,019h,036h,000h	; a2d6  ....R.....62..6.
	defb 0e1h,023h,010h,0f6h,0c9h,021h,000h,09ch,0cdh,062h,071h,0d5h,021h,000h,0c0h,03ah	; a2e6  .#...!...bq.!..:
	defb 015h,0bch,011h,0c0h,002h,0a7h,028h,004h,047h,019h,010h,0fdh,022h,049h,0bch,0d1h	; a2f6  ......(.G..."I..
	defb 01ah,013h,0feh,0ffh,0cah,094h,075h,0feh,0feh,028h,005h,0cdh,02ch,073h,018h,0f0h	; a306  ......u..(..,s..
	defb 01ah,013h,06fh,01ah,013h,067h,0d5h,0ebh,01ah,013h,0feh,0ffh,028h,005h,0cdh,02ch	; a316  ..o..g......(..,
	defb 073h,018h,0f5h,0d1h,018h,0dah,0feh,080h,038h,036h,0d6h,080h,0cdh,026h,074h,022h	; a326  s.......86...&t"
	defb 081h,0bdh,01ah,013h,06fh,01ah,013h,067h,0edh,053h,073h,0bdh,0ebh,01ah,032h,032h	; a336  ....o..g.Ss...22
	defb 0bch,013h,01ah,013h,032h,071h,0bdh,032h,075h,0bdh,032h,085h,0bdh,01ah,013h,032h	; a346  ....2q.2u.2....2
	defb 072h,0bdh,032h,076h,0bdh,0edh,053h,077h,0bdh,0edh,053h,083h,0bdh,0c3h,09bh,073h	; a356  r.2v..Sw..S....s
	defb 0cdh,026h,074h,022h,081h,0bdh,01ah,013h,032h,071h,0bdh,01ah,013h,032h,072h,0bdh	; a366  .&t"....2q...2r.
	defb 01ah,013h,06fh,01ah,013h,0edh,053h,073h,0bdh,067h,0ebh,01ah,013h,032h,032h,0bch	; a376  ..o...Ss.g...22.
	defb 01ah,013h,032h,075h,0bdh,032h,085h,0bdh,01ah,013h,032h,076h,0bdh,0edh,053h,077h	; a386  ..2u.2....2v..Sw
	defb 0bdh,0edh,053h,083h,0bdh,02ah,081h,0bdh,03ah,072h,0bdh,047h,0edh,05bh,083h,0bdh	; a396  ..S..*..:r.G.[..
	defb 03ah,076h,0bdh,04fh,01ah,0a7h,028h,00fh,02ah,087h,0bdh,01ah,077h,0e5h,07ch,0c6h	; a3a6  :v.O..(.*...w.|.
	defb 010h,067h,03ah,032h,0bch,077h,0e1h,013h,023h,0e5h,02ah,087h,0bdh,023h,022h,087h	; a3b6  .g:2.w..#.*..#".
	defb 0bdh,0e1h,005h,028h,009h,00dh,020h,0dch,0edh,05bh,077h,0bdh,018h,0ceh,03ah,071h	; a3c6  ...(.. ..[w...:q
	defb 0bdh,03dh,032h,071h,0bdh,0a7h,020h,005h,0edh,05bh,073h,0bdh,0c9h,00dh,028h,003h	; a3d6  .=2q.. ..[s...(.
	defb 013h,018h,0fah,0edh,053h,083h,0bdh,03ah,085h,0bdh,03dh,032h,085h,0bdh,0a7h,028h	; a3e6  ....S..:..=2...(
	defb 01eh,02ah,081h,0bdh,0d5h,011h,020h,000h,019h,0d1h,022h,081h,0bdh,02ah,089h,0bdh	; a3f6  .*.... ..."..*..
	defb 0d5h,011h,020h,000h,019h,0d1h,022h,089h,0bdh,022h,087h,0bdh,0c3h,09bh,073h,03ah	; a406  .. ...".."....s:
	defb 075h,0bdh,032h,085h,0bdh,0edh,05bh,077h,0bdh,0edh,053h,083h,0bdh,0c3h,0f7h,073h	; a416  u.2...[w..S....s
	defb 02ah,049h,0bch,0a7h,04fh,028h,009h,047h,0d5h,011h,020h,000h,019h,010h,0fdh,0d1h	; a426  *I..O(.G.. .....
	defb 01ah,013h,047h,085h,030h,001h,024h,06fh,022h,089h,0bdh,022h,087h,0bdh,0c9h,03ah	; a436  ..G.0.$o".."...:
	defb 033h,0bch,0feh,008h,0d0h,03ch,032h,033h,0bch,0cdh,04dh,04fh,03ah,041h,0bch,0a7h	; a446  3....<23..MO:A..
	defb 028h,019h,03ah,033h,0bch,0ddh,0e5h,02ah,04bh,0bch,03dh,0a7h,028h,007h,011h,004h	; a456  (.:3...*K.=.(...
	defb 000h,047h,019h,010h,0fdh,0e5h,02ah,04dh,0bch,018h,017h,03ah,033h,0bch,0ddh,0e5h	; a466  .G....*M...:3...
	defb 02ah,045h,0bch,03dh,0a7h,028h,007h,011h,004h,000h,047h,019h,010h,0fdh,0e5h,02ah	; a476  *E.=.(....G....*
	defb 047h,0bch,011h,004h,000h,03ah,033h,0bch,03dh,0a7h,028h,004h,047h,019h,010h,0fdh	; a486  G....:3.=.(.G...
	defb 0ebh,0e1h,0d5h,07ah,0c6h,010h,057h,0d5h,0ddh,0e1h,0d1h,006h,004h,07ah,0feh,0c0h	; a496  ...z..W......z..
	defb 038h,014h,0ddh,07eh,000h,032h,032h,0bch,01ah,0cdh,068h,04fh,023h,013h,0ddh,023h	; a4a6  8..~.22...hO#..#
	defb 010h,0f0h,0ddh,0e1h,018h,040h,0afh,032h,032h,0bch,03eh,032h,0cdh,068h,04fh,023h	; a4b6  .....@.22.>2.hO#
	defb 010h,0f8h,0ddh,0e1h,018h,030h,0cdh,05fh,04fh,0afh,032h,032h,0bch,02ah,045h,0bch	; a4c6  .....0._O.22.*E.
	defb 07ch,0d6h,0dbh,067h,03ah,048h,0bch,0e6h,00fh,0cdh,068h,04fh,023h,03ah,047h,0bch	; a4d6  |..g:H....hO#:G.
	defb 0e6h,0f0h,0cbh,03fh,0cbh,03fh,0cbh,03fh,0cbh,03fh,0cdh,068h,04fh,023h,03ah,047h	; a4e6  ...?.?.?.?.hO#:G
	defb 0bch,0e6h,00fh,0cdh,068h,04fh,03ah,033h,0bch,0feh	; a4f6  ....hO:3..
