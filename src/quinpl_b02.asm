; ==========================================================================
; QUINPL - Bit2 (1988) - MSX2 - MegaROM de 256 KB (ASCII 8 KB) - banco 02
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS instruccion_partida_jefe: El ultimo byte de `ld de,0010h` (11 10 00)
;   que empieza en b15:7FFE: con el banco 0x15 en 0x6000, su codigo sigue aqui
;   0x8000..0x8001  (1 bytes)

; ----------------------------------------------------------------------
; ===== Lo que el jefe usa de este banco =====
; ----------------------------------------------------------------------
DATA_instruccion_partida_jefe:
	defb 000h	; 8000

; ======================================================================
; CODIGO 0x8001..0x8036  (53 bytes)
; ======================================================================


jefe_bucle_sigue:		; Sigue el bucle de b15:7F8D (piezas del jefe, 16 bytes): siguiente pieza
	add iy,de		;8001
	pop bc			;8003
	djnz $-83		;8004
	pop iy		;8006
	ld a,(0e62ah)		;8008   ; 0xE62A cuenta cuadros; a los 0x90, fase superada (0xE61C = 2), fundido y b15:710F
	inc a			;800b
	ld (0e62ah),a		;800c
	cp 090h		;800f
	ret c			;8011
	ld a,002h		;8012
	ld (0e61ch),a		;8014   ; 0xE61C fase superada
	dec a			;8017
	ld (0e239h),a		;8018   ; 0xE239 fundido de la paleta (1 apaga, 2/3 enciende)
	jp 0710fh		;801b   ; b15 cosas_a_cero: Las 16 cosas de 0xE7A0 a cero y sus sprites fuera
mueve_por_tabla:		; Mueve la pieza IY segun su modo (+7): rutina de b02:8036
	ld hl,08036h		;801e
	ld a,(iy+007h)		;8021   ; +0x07 direccion (0 der, 0xFF izq)
	call tabla_palabra		;8024   ; tabla_palabra: DE = palabra A de la tabla HL
	ex de,hl			;8027
	jp (hl)			;8028
mueve_por_tabla_2:		; Lo mismo con IY + 2
	push iy		;8029
	ld de,00002h		;802b
	add iy,de		;802e
	call mueve_por_tabla		;8030   ; mueve_por_tabla: Mueve la pieza IY segun su modo
	pop iy		;8033
	ret			;8035

; ----------------------------------------------------------------------
; DATOS modos_movimiento: Las 24 rutinas de movimiento de las piezas del jefe
;   0x8036..0x8066  (48 bytes)
DATA_modos_movimiento:
	defw 08076h	; 8036  -> y_menos_1
	defw 0809ah	; 8038  -> curva_a
	defw 0809fh	; 803a  -> curva_b
	defw 080a4h	; 803c  -> curva_c
	defw 08198h	; 803e  -> diagonal_arriba_der
	defw 080d8h	; 8040  -> curva_c_2
	defw 080d3h	; 8042  -> curva_b_2
	defw 080ceh	; 8044  -> curva_a_2
	defw 08080h	; 8046  -> x_mas_1
	defw 080f3h	; 8048  -> curva_a_3
	defw 080f8h	; 804a  -> curva_b_3
	defw 080fdh	; 804c  -> curva_c_3
	defw 081b1h	; 804e  -> diagonal_abajo_der
	defw 08125h	; 8050  -> curva_c_4
	defw 08120h	; 8052  -> curva_b_4
	defw 0811bh	; 8054  -> curva_a_4
	defw 0808ah	; 8056  -> y_mas_1
	defw 08141h	; 8058  -> curva_a_5
	defw 08146h	; 805a  -> curva_b_5
	defw 0814bh	; 805c  -> curva_c_5
	defw 081beh	; 805e  -> diagonal_abajo_izq
	defw 0815eh	; 8060  -> curva_c_6
	defw 08159h	; 8062  -> curva_b_6
	defw 08154h	; 8064  -> curva_a_6

; ----------------------------------------------------------------------
; DATOS relleno_8066: Bytes sin lectores tras la tabla
;   0x8066..0x8076  (16 bytes)
DATA_relleno_8066:
	defb 092h,080h,067h,081h,06ch,081h,071h,081h,0cbh,081h,084h,081h,07fh,081h,07ah,081h	; 8066  ..g.l.q.......z.

; ======================================================================
; CODIGO 0x8076..0x81f8  (386 bytes)
; ======================================================================


y_menos_1:		; Y - 1
	ld d,0ffh		;8076
y_mas_d:		; Y + D
	ld a,(iy+00ah)		;8078   ; +0x0A Y
	add a,d			;807b
pon_y:		; +0x0A = A
	ld (iy+00ah),a		;807c   ; +0x0A Y
	ret			;807f
x_mas_1:		; X + 1
	ld d,001h		;8080
x_mas_d:		; X + D
	ld a,(iy+00bh)		;8082   ; +0x0B X
	add a,d			;8085
pon_x:		; +0x0B = A
	ld (iy+00bh),a		;8086   ; +0x0B X
	ret			;8089
y_mas_1:		; Y + 1
	ld e,001h		;808a
y_mas_e:		; Y + E
	ld a,(iy+00ah)		;808c   ; +0x0A Y
	add a,e			;808f
	jr pon_y		;8090
y_mas_ff:		; Y - 1 (E = 0xFF)
	ld e,0ffh		;8092
x_mas_e:		; X + E
	ld a,(iy+00bh)		;8094   ; +0x0B X
	add a,e			;8097
	jr pon_x		;8098
curva_a:		; Movimiento por la curva de b02:81F8 (40 pasos): nibble alto Y - 1, bajo X + 1
	ld hl,081f8h		;809a
	jr L_80A7		;809d
curva_b:		; La curva de b02:8220
	ld hl,08220h		;809f
	jr L_80A7		;80a2
curva_c:		; La curva de b02:8248
	ld hl,08248h		;80a4
L_80A7:
	ld de,0ff01h		;80a7
curva_paso_jefe:		; Un paso de la curva (+6): nibble alto = Y + D, nibble bajo = X + E
	ld a,(iy+006h)		;80aa   ; +0x06 cuadros
	call tabla_byte		;80ad   ; tabla_byte: A =
	ld b,a			;80b0
	and 0f0h		;80b1
	jr z,L_80B8		;80b3
	call y_mas_d		;80b5   ; y_mas_d: Y + D
L_80B8:
	ld a,b			;80b8
	and 00fh		;80b9
	jr z,curva_siguiente		;80bb
L_80BD:
	call x_mas_e		;80bd   ; x_mas_e: X + E
curva_siguiente:		; Paso siguiente, de 0 a 39
	inc (iy+006h)		;80c0   ; +0x06 cuadros
	ld a,(iy+006h)		;80c3   ; +0x06 cuadros
	cp 028h		;80c6
	ret c			;80c8
	ld (iy+006h),000h		;80c9   ; +0x06 cuadros
	ret			;80cd
curva_a_2:		; Las mismas curvas con los nibbles al reves
	ld hl,081f8h		;80ce
	jr L_80DB		;80d1
curva_b_2:		; b02:8220
	ld hl,08220h		;80d3
	jr L_80DB		;80d6
curva_c_2:		; b02:8248
	ld hl,08248h		;80d8
L_80DB:
	ld de,0ff01h		;80db
curva_paso_2:		; Nibble bajo en Y, alto en X
	ld a,(iy+006h)		;80de   ; +0x06 cuadros
	call tabla_byte		;80e1   ; tabla_byte: A =
	ld b,a			;80e4
	and 00fh		;80e5
	jr z,L_80EC		;80e7
	call y_mas_d		;80e9   ; y_mas_d: Y + D
L_80EC:
	ld a,b			;80ec
	and 0f0h		;80ed
	jr z,curva_siguiente		;80ef
	jr L_80BD		;80f1
curva_a_3:		; Y + 1 y X + 1
	ld hl,081f8h		;80f3
	jr L_8100		;80f6
curva_b_3:		; b02:8220
	ld hl,08220h		;80f8
	jr L_8100		;80fb
curva_c_3:		; b02:8248
	ld hl,08248h		;80fd
L_8100:
	ld de,00101h		;8100
L_8103:
	ld a,(iy+006h)		;8103   ; +0x06 cuadros
	call tabla_byte		;8106   ; tabla_byte: A =
	ld b,a			;8109
	and 0f0h		;810a
	jr z,L_8111		;810c
	call x_mas_d		;810e   ; x_mas_d: X + D
L_8111:
	ld a,b			;8111
	and 00fh		;8112
	jr z,curva_siguiente		;8114
curva_y:		; Y + E
	call y_mas_e		;8116   ; y_mas_e: Y + E
	jr curva_siguiente		;8119
curva_a_4:		; Al reves, Y + 1 y X + 1
	ld hl,081f8h		;811b
	jr L_8128		;811e
curva_b_4:		; b02:8220
	ld hl,08220h		;8120
	jr L_8128		;8123
curva_c_4:		; b02:8248
	ld hl,08248h		;8125
L_8128:
	ld de,00101h		;8128
L_812B:
	ld a,(iy+006h)		;812b   ; +0x06 cuadros
	call tabla_byte		;812e   ; tabla_byte: A =
	ld b,a			;8131
	and 00fh		;8132
	jr z,L_8139		;8134
	call x_mas_d		;8136   ; x_mas_d: X + D
L_8139:
	ld a,b			;8139
	and 0f0h		;813a
	jp z,curva_siguiente		;813c   ; curva_siguiente: Paso siguiente, de 0 a 39
	jr curva_y		;813f
curva_a_5:		; Y + 1 y X - 1
	ld hl,081f8h		;8141
	jr L_814E		;8144
curva_b_5:		; b02:8220
	ld hl,08220h		;8146
	jr L_814E		;8149
curva_c_5:		; b02:8248
	ld hl,08248h		;814b
L_814E:
	ld de,001ffh		;814e
	jp curva_paso_jefe		;8151   ; curva_paso_jefe: Un paso de la curva
curva_a_6:		; Al reves, Y + 1 y X - 1
	ld hl,081f8h		;8154
	jr L_8161		;8157
curva_b_6:		; b02:8220
	ld hl,08220h		;8159
	jr L_8161		;815c
curva_c_6:		; b02:8248
	ld hl,08248h		;815e
L_8161:
	ld de,001ffh		;8161
	jp curva_paso_2		;8164   ; curva_paso_2: Nibble bajo en Y, alto en X
curva_a_7:		; Al reves, Y - 1 y X - 1 (b02:81F8)
	ld hl,081f8h		;8167
	jr L_8174		;816a
curva_b_7:		; b02:8220
	ld hl,08220h		;816c
	jr L_8174		;816f
curva_c_7:		; b02:8248
	ld hl,08248h		;8171
L_8174:
	ld de,0ffffh		;8174
	jp L_8103		;8177
curva_c_8:		; Y - 1 y X - 1, b02:8248
	ld hl,081f8h		;817a
	jr L_8187		;817d
curva_b_8:		; b02:8220
	ld hl,08220h		;817f
	jr L_8187		;8182
curva_a_8:		; b02:81F8
	ld hl,08248h		;8184
L_8187:
	ld de,0ffffh		;8187
	jp L_812B		;818a
paso_corto:		; El paso +6 de la curva corta de b02:8270 (10 pasos): Z si no se mueve en este paso
	ld hl,08270h		;818d
	ld a,(iy+006h)		;8190   ; +0x06 cuadros
	call tabla_byte		;8193   ; tabla_byte: A =
	and a			;8196   ; Cy = 0
	ret			;8197
diagonal_arriba_der:		; Si toca, Y - 1 y X + 1
	call paso_corto		;8198   ; paso_corto: El paso +6 de la curva corta de b02
	jr z,paso_corto_siguiente		;819b
	dec (iy+00ah)		;819d   ; +0x0A Y
	inc (iy+00bh)		;81a0   ; +0x0B X
paso_corto_siguiente:		; Paso siguiente, de 0 a 9
	inc (iy+006h)		;81a3   ; +0x06 cuadros
	ld a,(iy+006h)		;81a6   ; +0x06 cuadros
	cp 00ah		;81a9
	ret c			;81ab
	xor a			;81ac
	ld (iy+006h),a		;81ad   ; +0x06 cuadros
	ret			;81b0
diagonal_abajo_der:		; Y + 1 y X + 1
	call paso_corto		;81b1   ; paso_corto: El paso +6 de la curva corta de b02
	jr z,paso_corto_siguiente		;81b4
	inc (iy+00ah)		;81b6   ; +0x0A Y
	inc (iy+00bh)		;81b9   ; +0x0B X
	jr paso_corto_siguiente		;81bc
diagonal_abajo_izq:		; Y + 1 y X - 1
	call paso_corto		;81be   ; paso_corto: El paso +6 de la curva corta de b02
	jr z,paso_corto_siguiente		;81c1
	inc (iy+00ah)		;81c3   ; +0x0A Y
	dec (iy+00bh)		;81c6   ; +0x0B X
	jr paso_corto_siguiente		;81c9
diagonal_arriba_izq:		; Y - 1 y X - 1
	call paso_corto		;81cb   ; paso_corto: El paso +6 de la curva corta de b02
	jr z,paso_corto_siguiente		;81ce
	dec (iy+00ah)		;81d0   ; +0x0A Y
	dec (iy+00bh)		;81d3   ; +0x0B X
	jr paso_corto_siguiente		;81d6
parpadeo_jefe:		; Cada 8 cuadros cambia entre los dibujos de b02:8420 y b02:8427 en la casilla 0x014F
	ld a,(0e643h)		;81d8   ; cada 8 cuadros (0xE643)
	cp 008h		;81db
	ret c			;81dd
	xor a			;81de
	ld (0e643h),a		;81df
	inc (iy+015h)		;81e2   ; un paso mas de +0x15
	ld a,(iy+015h)		;81e5
	ld de,08420h		;81e8   ; paso par: el dibujo de b02:8420; impar: el de b02:8427
	and 001h		;81eb
	jr z,L_81F2		;81ed
	ld de,08427h		;81ef
L_81F2:
	ld hl,0014fh		;81f2
	jp dibujo_letras		;81f5   ; dibujo_letras: Un dibujo de letras en la casilla HL

; ----------------------------------------------------------------------
; DATOS curvas_jefe: Tres curvas de 40 pasos (nibble alto: paso en Y, bajo: en
;   X)
;   0x81f8..0x8270  (120 bytes)
DATA_curvas_jefe:
	defb 010h,010h,011h,010h,010h,010h,010h,011h	; 81f8  ........
	defb 010h,010h,010h,010h,011h,010h,010h,010h	; 8200  ........
	defb 010h,011h,010h,010h,010h,010h,011h,010h	; 8208  ........
	defb 010h,000h,010h,011h,010h,010h,010h,010h	; 8210  ........
	defb 011h,010h,010h,010h,010h,011h,010h,010h	; 8218  ........
	defb 010h,011h,010h,011h,010h,010h,001h,010h	; 8220  ........
	defb 010h,011h,010h,011h,010h,010h,011h,010h	; 8228  ........
	defb 011h,010h,010h,001h,010h,010h,011h,010h	; 8230  ........
	defb 011h,010h,010h,011h,010h,011h,010h,010h	; 8238  ........
	defb 001h,010h,010h,011h,010h,011h,010h,010h	; 8240  ........
	defb 011h,010h,011h,000h,011h,010h,011h,010h	; 8248  ........
	defb 001h,010h,011h,011h,010h,011h,010h,001h	; 8250  ........
	defb 010h,011h,010h,011h,000h,010h,011h,010h	; 8258  ........
	defb 011h,010h,011h,000h,011h,010h,011h,011h	; 8260  ........
	defb 010h,001h,010h,011h,010h,011h,000h,011h	; 8268  ........

; ----------------------------------------------------------------------
; DATOS curva_corta: La curva corta: 10 pasos (1 = se mueve)
;   0x8270..0x827a  (10 bytes)
DATA_curva_corta:
	defb 001h,000h,001h,001h,001h,000h,001h,001h,000h,001h	; 8270  ..........

; ----------------------------------------------------------------------
; DATOS textos_jefe: Textos y dibujos de letras que escribe el codigo de los
;   jefes (b15): letras del juego, 0xFF al final. Errata en b02:8316: "クインプル"
;   lleva 0x7B (el punto 。) en vez de 0x77 (゜) y en pantalla sale クインフ。ル
;   (medido con b0:5121 y la fuente del juego)
;   0x827a..0x8404  (394 bytes)
DATA_textos_jefe:
	defb 054h,045h,054h,045h,010h,063h,068h,054h,0ffh,04ch,078h,041h,05bh,078h,06dh,010h	; 827a  TETE.chT.LxA[xm.
	defb 045h,06dh,04fh,06dh,04fh,078h,076h,04fh,065h,042h,04bh,078h,073h,054h,0ffh,052h	; 828a  EmOmOxvOeBKxsT.R
	defb 078h,059h,010h,053h,078h,040h,06ch,010h,045h,047h,04bh,052h,04bh,05eh,076h,04fh	; 829a  xY.Sx@l.EGKRK^vO
	defb 066h,010h,04eh,042h,059h,041h,047h,05eh,041h,0ffh,04eh,058h,045h,06bh,067h,010h	; 82aa  f.NBYAG^A.NXEkg.
	defb 04bh,078h,045h,06dh,04dh,041h,048h,078h,06dh,06ch,010h,054h,047h,04bh,052h,063h	; 82ba  KxEmMAHxml.TGKRc
	defb 068h,0ffh,062h,042h,001h,053h,078h,010h,063h,076h,052h,05fh,068h,045h,078h,010h	; 82ca  h.bB.Sx.cvR_hEx.
	defb 065h,041h,0ffh,0ffh,042h,079h,060h,010h,049h,055h,047h,066h,04bh,041h,063h,051h	; 82da  eA..By`.IUGfKAcQ
	defb 04bh,078h,073h,0ffh,062h,042h,045h,078h,05eh,06dh,054h,066h,06dh,0ffh,04dh,078h	; 82ea  Kxs.bBEx^mTfm.Mx
	defb 076h,04fh,041h,010h,045h,043h,068h,055h,010h,04bh,052h,063h,068h,00ah,0ffh,0ffh	; 82fa  vOA.EChU.KRch...
	defb 059h,078h,045h,062h,06dh,00ah,0ffh,0ffh,047h,041h,06dh,05bh,07bh,068h,010h,05ah	; 830a  YxEbm...GAm[{h.Z
	defb 05eh,051h,05bh,078h,04bh,055h,0ffh,044h,05eh,043h,055h,010h,041h,04fh,04ch,078h	; 831a  ^Q[xKU.D^CU.AOLx
	defb 066h,04bh,04fh,0ffh,045h,05fh,04fh,050h,06ch,010h,064h,068h,04bh,052h,044h,047h	; 832a  fKO.E_OPl.dhKRDG
	defb 069h,010h,0ffh,0ffh,053h,078h,069h,052h,078h,062h,04ch,046h,054h,010h,047h,041h	; 833a  i...SxiRxbLFT.GA
	defb 06ch,0ffh,001h,051h,010h,043h,066h,05ah,078h,054h,04ah,041h,010h,0ffh,0ffh,044h	; 834a  l..Q.CfZxTJA...D
	defb 05eh,043h,059h,010h,05dh,06dh,053h,042h,055h,010h,065h,041h,049h,055h,010h,054h	; 835a  ^CY.]mSBU.eAIU.T
	defb 076h,04fh,057h,0ffh,046h,06dh,058h,010h,047h,041h,062h,010h,046h,078h,06dh,058h	; 836a  vOW.FmX.GAb.FxmX
	defb 047h,041h,062h,010h,05fh,054h,044h,05eh,043h,055h,063h,06ah,042h,0ffh,062h,076h	; 837a  GAb._TD^CUcjB.bv
	defb 053h,010h,062h,076h,053h,010h,065h,041h,049h,055h,010h,054h,068h,06dh,04fh,078h	; 838a  S.bvS.eAIU.ThmOx
	defb 065h,0ffh,0ffh,040h,05eh,067h,010h,065h,047h,045h,078h,010h,05bh,045h,041h,058h	; 839a  e..@^g.eGEx.[EAX
	defb 059h,010h,065h,047h,054h,041h,065h,0ffh,0ffh,010h,010h,010h,010h,010h,010h,010h	; 83aa  Y.eGTAe.........
	defb 010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,0ffh,0c0h	; 83ba  ................
	defb 007h,008h,000h,000h,000h,0c1h,0c2h,000h,000h,000h,000h,000h,0c4h,0c5h,0c6h,0c7h	; 83ca  ................
	defb 000h,000h,000h,0e3h,0c8h,0c0h,0c3h,0cbh,0e0h,000h,000h,0e7h,0cch,0cdh,0ceh,0cfh	; 83da  ................
	defb 0e4h,000h,000h,0ebh,0d0h,0d1h,0d2h,0d3h,0e8h,000h,0eeh,0efh,0d4h,0d5h,0d6h,0d7h	; 83ea  ................
	defb 0ech,0edh,0dch,0ddh,0d8h,0d9h,0dah,0dbh,0deh,0dfh	; 83fa  ..........

; ----------------------------------------------------------------------
; DATOS dibujos_jefe: Dibujos de 2 x 2 letras de los jefes (cabecera 0xC0,
;   alto, ancho y las letras)
;   0x8404..0x8440  (60 bytes)
DATA_dibujos_jefe:
	defb 0c0h,002h,002h,0f0h,0f1h,0f4h,0f5h,0c0h,002h,002h,0f2h,0f3h,0f6h,0f7h,0c0h,002h	; 8404  ................
	defb 002h,0f8h,0f9h,0fch,0fdh,0c0h,002h,002h,0fah,0fbh,0feh,0ffh,0c0h,001h,002h,0e1h	; 8414  ................
	defb 0e2h,0e5h,0e6h,0c0h,002h,002h,0cdh,0ceh,0d1h,0d2h,0c0h,001h,002h,0c9h,0cah,0c0h	; 8424  ................
	defb 002h,002h,0d0h,0d1h,0d4h,0d5h,000h,0eeh,0efh,0d4h,0d5h,0d6h	; 8434  ............

; ======================================================================
; CODIGO 0x8440..0x85b8  (376 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== El jugador =====
; ----------------------------------------------------------------------
jugador:		; Un cuadro del jugador IX: palanca, salto, choques con el tablero, postura y sprites
	ld a,(0e61bh)		;8440   ; nada si se acaba la vida o el tiempo
	and a			;8443
	ret nz			;8444
	ld a,(0e234h)		;8445   ; fase especial (salvo la 6): solo se mueve el jugador del turno (0xE235 = +0x1F)
	and a			;8448
	jr z,L_8457		;8449
	cp 006h		;844b
	jr z,L_8457		;844d
	ld a,(0e235h)		;844f   ; 0xE235 turno en la fase especial
	ld b,(ix+01fh)		;8452   ; +0x1F es el jugador 2
	cp b			;8455
	ret nz			;8456
L_8457:
	call tiros		;8457   ; b02:8A43 y b02:89F4 antes de mover
	call encima_del_otro		;845a   ; encima_del_otro: En 2P
	ld a,(ix+01ah)		;845d   ; ocupado con una accion (+0x1A): sin palanca
	and a			;8460
	jp nz,postura_0		;8461   ; postura_0: Postura 0
	ld (ix+00fh),000h		;8464   ; +0x0F agachado
	ld a,(0e618h)		;8468   ; la palanca: 1 arriba, 2-4 derecha, 5 abajo, 6-8 izquierda
	and a			;846b
	jr z,sin_palanca		;846c
	cp 001h		;846e
	jr z,quieto		;8470
	cp 002h		;8472
	jr z,derecha		;8474
	cp 003h		;8476
	jr z,derecha		;8478
	cp 004h		;847a
	jr z,derecha		;847c
	cp 005h		;847e
	jr z,abajo		;8480
	cp 006h		;8482
	jp z,izquierda		;8484   ; izquierda: A la izquierda
	cp 007h		;8487
	jp z,izquierda		;8489   ; izquierda: A la izquierda
	cp 008h		;848c
	jp z,izquierda		;848e   ; izquierda: A la izquierda
sin_palanca:		; Sin palanca: si iba saltando a un lado (+8 = 1 o 2) sigue hacia alli
	ld a,(ix+008h)		;8491   ; +0x08 salto/caida (0 nada, 1 sube, 2 baja)
	and a			;8494
	jr z,quieto		;8495
	cp 001h		;8497
	jr z,derecha		;8499
	cp 002h		;849b
	jp z,izquierda		;849d   ; izquierda: A la izquierda
quieto:		; Quieto: cuenta atras de +0x1E y postura 0
	ld a,(ix+01eh)		;84a0   ; +0x1E cuadros quieto
	and a			;84a3
	jr z,L_84A9		;84a4
	dec (ix+01eh)		;84a6   ; +0x1E cuadros quieto
L_84A9:
	ld (ix+00ch),000h		;84a9   ; +0x0C postura base
	jp postura_0		;84ad   ; postura_0: Postura 0
abajo:		; Abajo: agacharse (+0x0F = 1, postura 9) si esta en el suelo
	ld a,(ix+008h)		;84b0   ; +0x08 salto/caida (0 nada, 1 sube, 2 baja)
	cp 001h		;84b3
	jr z,derecha		;84b5
	cp 002h		;84b7
	jp z,izquierda		;84b9   ; izquierda: A la izquierda
	ld a,(ix+009h)		;84bc   ; +0x09 en el aire
	and a			;84bf
	jp nz,postura_0		;84c0   ; postura_0: Postura 0
	ld (ix+01eh),000h		;84c3   ; +0x1E cuadros quieto
	ld (ix+00fh),001h		;84c7   ; +0x0F agachado
	ld (ix+00ch),009h		;84cb   ; +0x0C postura base
	jp postura_0		;84cf   ; postura_0: Postura 0
derecha:		; A la derecha: si no choca (b02:8663) X + 1
	ld a,(ix+008h)		;84d2   ; +0x08 salto/caida (0 nada, 1 sube, 2 baja)
	cp 001h		;84d5
	jr z,L_84DD		;84d7
	ld (ix+008h),000h		;84d9   ; +0x08 salto/caida (0 nada, 1 sube, 2 baja)
L_84DD:
	ld (ix+01eh),000h		;84dd   ; +0x1E cuadros quieto
	ld (ix+00ch),000h		;84e1   ; +0x0C postura base
	ld (ix+00dh),000h		;84e5   ; +0x0D mira a la izquierda
	call choca_derecha_casillas		;84e9   ; choca_derecha_casillas: Choca a la derecha? casillas
	jp c,choca_derecha		;84ec   ; choca_derecha: Choca
	inc (ix+00bh)		;84ef   ; +0x0B X
L_84F2:
	ld a,(ix+008h)		;84f2   ; la postura sale de la X (andando) o de los cuadros (en el aire)
	and a			;84f5
	jr nz,L_850A		;84f6
	ld a,(ix+009h)		;84f8   ; +0x09 en el aire
	and a			;84fb
	jr z,L_8504		;84fc
	ld a,(ix+00bh)		;84fe   ; +0x0B X
	jp postura_x_aire		;8501   ; postura_x_aire: En el aire
L_8504:
	ld a,(ix+00bh)		;8504   ; +0x0B X
	jp postura_x		;8507   ; postura_x: Andando
L_850A:
	ld a,(ix+00dh)		;850a   ; +0x0D mira a la izquierda
	jp L_8541		;850d
choca_derecha:		; Choca: se queda
	ld (ix+008h),000h		;8510   ; +0x08 salto/caida (0 nada, 1 sube, 2 baja)
	jp postura_cuadros		;8514   ; postura_cuadros: Postura de los cuadros
izquierda:		; A la izquierda: si no choca (b02:8711) X - 1, mirando a la izquierda (+0x0D = 1)
	ld a,(ix+008h)		;8517   ; +0x08 salto/caida (0 nada, 1 sube, 2 baja)
	cp 002h		;851a
	jr z,L_8522		;851c
	ld (ix+008h),000h		;851e   ; +0x08 salto/caida (0 nada, 1 sube, 2 baja)
L_8522:
	ld (ix+01eh),000h		;8522   ; +0x1E cuadros quieto
	ld (ix+00ch),000h		;8526   ; +0x0C postura base
	ld (ix+00dh),001h		;852a   ; +0x0D mira a la izquierda
	call choca_izquierda_casillas		;852e   ; choca_izquierda_casillas: Choca a la izquierda? casillas
	jp c,L_8539		;8531
	dec (ix+00bh)		;8534   ; +0x0B X
	jr L_84F2		;8537
L_8539:
	ld (ix+008h),000h		;8539   ; +0x08 salto/caida (0 nada, 1 sube, 2 baja)
	jp postura_cuadros		;853d   ; postura_cuadros: Postura de los cuadros
postura_0:		; Postura 0
	xor a			;8540
L_8541:
	ld (ix+00eh),a		;8541   ; +0x0E postura
	jp postura_final		;8544   ; postura_final: Postura = base
postura_cuadros:		; Postura de los cuadros: (0xE642 & 0x0C) / 4
	ld a,(0e642h)		;8547   ; 0xE642 contador de cuadros 2
	and 00ch		;854a
	jr L_8555		;854c
postura_x_aire:		; En el aire: (X & 0x0C) / 4
	and 00ch		;854e
	jr L_8555		;8550
postura_x:		; Andando: (X & 0x18) / 8
	and 018h		;8552
	rrca			;8554
L_8555:
	rrca			;8555
	rrca			;8556
postura_final:		; Postura = base (+0x0C) + paso; quieto mucho (+0x1E), la 4
	ld b,a			;8557
	ld a,(ix+01eh)		;8558   ; +0x1E cuadros quieto
	and a			;855b
	jr z,L_8562		;855c
	ld a,004h		;855e
	jr L_8566		;8560
L_8562:
	ld a,(ix+00ch)		;8562   ; +0x0C postura base
	add a,b			;8565
L_8566:
	ld (ix+00eh),a		;8566   ; +0x0E postura
	call salto		;8569   ; los cuatro pasos del cuadro: b02:879A, 88C0, 8903, 8901
	call gravedad		;856c   ; gravedad: Si no salta ni se agarra ni pisa al otro
	call lanza		;856f   ; lanza: El boton A
	call nada		;8572   ; nada: `ret`
	ld hl,085b8h		;8575   ; los dibujos: b02:85B8 mirando a la derecha, b02:85C4 a la izquierda
	ld a,(ix+00dh)		;8578   ; +0x0D mira a la izquierda
	and a			;857b
	jr z,L_8581		;857c
	ld hl,085c4h		;857e
L_8581:
	ld a,(ix+00eh)		;8581   ; +0x0E postura
	add a,l			;8584   ; HL + A
	jr nc,L_8588		;8585
	inc h			;8587   ; acarreo
L_8588:
	ld l,a			;8588
	ld a,(hl)			;8589
	ld (ix+002h),a		;858a   ; dibujo de arriba y el de abajo (+4)
	add a,004h		;858d
	ld (ix+012h),a		;858f   ; +0x12 dibujo del segundo
	ld hl,085d0h		;8592   ; b02:85D0: el dibujo del arma y la altura de cada postura
	ld a,(ix+00eh)		;8595   ; +0x0E postura
	add a,a			;8598   ; x2: palabras
	add a,l			;8599   ; HL + A
	jr nc,L_859D		;859a
	inc h			;859c
L_859D:
	ld l,a			;859d
	ld a,(hl)			;859e
	ld (ix+014h),a		;859f   ; +0x14 altura
	inc hl			;85a2
	ld b,(hl)			;85a3
	ld a,(ix+00ah)		;85a4   ; Y del sprite = Y de los pies - la altura
	sub b			;85a7
	ld (ix+000h),a		;85a8   ; +0x00 Y del sprite de arriba
	ld (ix+010h),a		;85ab   ; +0x10 Y del segundo sprite
	ld a,(ix+00bh)		;85ae   ; X de los dos sprites
	ld (ix+001h),a		;85b1   ; +0x01 X
	ld (ix+011h),a		;85b4
	ret			;85b7

; ----------------------------------------------------------------------
; DATOS jugador_dibujos_der: Dibujo de cada postura mirando a la derecha (12)
;   0x85b8..0x85c4  (12 bytes)
DATA_jugador_dibujos_der:
	defb 010h,018h,010h,018h,038h,028h,028h,030h,038h,038h,038h,030h	; 85b8  ....8((08880

; ----------------------------------------------------------------------
; DATOS jugador_dibujos_izq: Mirando a la izquierda (12)
;   0x85c4..0x85d0  (12 bytes)
DATA_jugador_dibujos_izq:
	defb 000h,008h,000h,008h,038h,020h,020h,030h,038h,038h,038h,030h	; 85c4  ....8  08880

; ----------------------------------------------------------------------
; DATOS jugador_alturas: Por postura: dibujo del arma y altura del sprite (2
;   bytes)
;   0x85d0..0x85ec  (28 bytes)
DATA_jugador_alturas:
	defb 0f4h,010h	; 85d0
	defb 0f4h,010h	; 85d2
	defb 0f4h,010h	; 85d4
	defb 0f4h,010h	; 85d6
	defb 0f4h,010h	; 85d8
	defb 0f4h,010h	; 85da
	defb 0f4h,010h	; 85dc
	defb 0f4h,010h	; 85de
	defb 0f4h,010h	; 85e0
	defb 0f4h,010h	; 85e2
	defb 0f4h,010h	; 85e4
	defb 0f4h,010h	; 85e6
	defb 0f4h,010h	; 85e8
	defb 0f4h,010h	; 85ea

; ======================================================================
; CODIGO 0x85ec..0x8890  (676 bytes)
; ======================================================================


sube_un_punto:		; Sube el jugador un punto (salto): si choca arriba (b02:8648) no; cerca de arriba, sube la pantalla
	call choca_arriba		;85ec   ; choca_arriba: Choca arriba? las casillas encima de la cabeza
	ret c			;85ef
	ld a,(ix+00ah)		;85f0   ; por debajo de la Y 0x6F o arriba del todo del tablero (0xE04F): el jugador sube, no la pantalla
	cp 06fh		;85f3
	jr nc,sube_jugador		;85f5
	ld a,(0e04fh)		;85f7   ; 0xE04F fila de arriba del todo del tablero
	ld b,a			;85fa
	ld a,(0e07bh)		;85fb   ; 0xE07B scroll: fila de casillas de arriba
	cp b			;85fe
	jr z,sube_jugador		;85ff
	ld a,(0e009h)		;8601   ; en 2P la pantalla solo sube si este jugador es el de mas arriba; el otro baja con ella
	and a			;8604
	jr z,sube_pantalla_por_jugador		;8605
	ld a,(ix+01fh)		;8607   ; +0x1F es el jugador 2
	ld c,a			;860a
	and a			;860b
	jr z,L_8614		;860c
	ld iy,0e700h		;860e   ; 0xE700 objetos-sprite (32 x 16 bytes)
	jr L_8618		;8612
L_8614:
	ld iy,0e720h		;8614   ; 0xE720 jugador 2
L_8618:
	ld a,(ix+00ah)		;8618   ; +0x0A Y de los pies
	ld b,(iy+00ah)		;861b   ; +0x0A Y
	sub b			;861e
	jr z,L_8625		;861f
	jr nc,L_8630		;8621
	jr sube_jugador		;8623
L_8625:
	ld a,c			;8625
	and a			;8626
	jr z,L_8630		;8627
	ld a,(iy+006h)		;8629   ; +0x06 cuadros
	and a			;862c
	ret nz			;862d
	jr sube_jugador		;862e
L_8630:
	inc (iy+00ah)		;8630   ; +0x0A Y
sube_pantalla_por_jugador:		; La pantalla sube una linea (b0:4CB8) con 0xE041 = 0
	ld a,000h		;8633
	ld (0e041h),a		;8635   ; 0xE041 la pantalla ha subido (0) o bajado (1)
	call 04cb8h		;8638   ; sube_pantalla: Sube todo una linea
	xor a			;863b
	ret			;863c
sube_jugador:		; El jugador sube un punto (no por encima de la Y 0x20)
	ld a,(ix+00ah)		;863d   ; +0x0A Y de los pies
	cp 020h		;8640
	ret c			;8642
	dec (ix+00ah)		;8643   ; +0x0A Y de los pies
	xor a			;8646
	ret			;8647
choca_arriba:		; Choca arriba? las casillas encima de la cabeza (Y + altura - 1, X + 3 y X + 12); Cy si es pared
	ld b,(ix+014h)		;8648   ; +0x14 altura
	dec b			;864b
	ld c,003h		;864c
	call casilla_en		;864e   ; casilla_en: Casilla del mapa en
	ld (ix+015h),a		;8651   ; +0x15 casilla tocada 1
	ld b,(ix+014h)		;8654   ; +0x14 altura
	dec b			;8657
	ld c,00ch		;8658
	call casilla_en		;865a   ; casilla_en: Casilla del mapa en
	ld (ix+016h),a		;865d   ; +0x16 casilla tocada 2
	jp pared_en_15_16		;8660   ; pared_en_15_16: Cy si +0x15 o +0x16 son casillas de pared
choca_derecha_casillas:		; Choca a la derecha? casillas (Y, X + 13) y (Y + altura, X + 13); Cy si es pared
	ld bc,0000dh		;8663
	call casilla_en		;8666   ; casilla_en: Casilla del mapa en
	ld (ix+016h),a		;8669   ; +0x16 casilla tocada 2
	cp 050h		;866c   ; pared? (las casillas de 0x50 en adelante)
	jp nc,L_8739		;866e
	ld b,(ix+014h)		;8671   ; +0x14 altura
	ld c,00dh		;8674
	call casilla_en		;8676   ; casilla_en: Casilla del mapa en
	ld (ix+015h),a		;8679   ; +0x15 casilla tocada 1
	jp pared_en_15_16		;867c   ; pared_en_15_16: Cy si +0x15 o +0x16 son casillas de pared
baja_un_punto:		; Baja el jugador un punto (caida): si hay suelo (b02:86F6), deja de caer
	call hay_suelo		;867f   ; hay_suelo: Hay suelo? las casillas bajo los pies
	jr nc,L_8689		;8682
	ld (ix+008h),000h		;8684   ; +0x08 salto/caida (0 nada, 1 sube, 2 baja)
	ret			;8688
L_8689:
	ld a,(ix+00ah)		;8689   ; cerca de abajo (Y 0x9F) y con tablero por debajo, baja la pantalla
	cp 09fh		;868c
	jr c,baja_jugador		;868e
	ld a,(0e07bh)		;8690   ; 0xE07B scroll: fila de casillas de arriba
	and a			;8693
	jr z,abajo_del_todo		;8694
baja_pantalla_por_jugador:		; En 2P solo si es el de mas abajo; el otro sube con ella
	ld a,(0e009h)		;8696   ; 0xE009 modo: 0 = 1P, 1 = 2P
	and a			;8699
	jr z,L_86C6		;869a
	ld a,(ix+01fh)		;869c   ; +0x1F es el jugador 2
	ld c,a			;869f
	and a			;86a0
	jr z,L_86A9		;86a1
	ld iy,0e700h		;86a3   ; 0xE700 objetos-sprite (32 x 16 bytes)
	jr L_86AD		;86a7
L_86A9:
	ld iy,0e720h		;86a9   ; 0xE720 jugador 2
L_86AD:
	ld a,(ix+00ah)		;86ad   ; +0x0A Y de los pies
	ld b,(iy+00ah)		;86b0   ; +0x0A Y
	cp b			;86b3
	jr c,L_86C3		;86b4
	jr z,L_86BA		;86b6
	jr baja_jugador		;86b8
L_86BA:
	ld a,c			;86ba
	and a			;86bb
	jr z,L_86C3		;86bc
	ld a,(iy+009h)		;86be   ; +0x09 vida (copia)
	and a			;86c1
	ret nz			;86c2
L_86C3:
	dec (iy+00ah)		;86c3   ; +0x0A Y
L_86C6:
	ld a,001h		;86c6   ; la pantalla baja una linea (b0:4D32) con 0xE041 = 1
	ld (0e041h),a		;86c8   ; 0xE041 la pantalla ha subido (0) o bajado (1)
	call 04d32h		;86cb   ; baja_pantalla: Lo contrario
	xor a			;86ce
	ret			;86cf
abajo_del_todo:		; Abajo del todo del tablero: baja el jugador
	ld a,(0e043h)		;86d0   ; 0xE043 lineas de scroll dentro de la casilla
	and a			;86d3
	jr nz,baja_pantalla_por_jugador		;86d4
	ld a,(ix+00ah)		;86d6   ; +0x0A Y de los pies
baja_jugador:		; El jugador baja un punto hasta la Y 0xDF; en 2P, pasada la 0xD8 se cae fuera (0xE61B)
	cp 0dfh		;86d9
	jr nc,no_baja		;86db
	inc (ix+00ah)		;86dd   ; +0x0A Y de los pies
	ld a,(0e009h)		;86e0   ; 0xE009 modo: 0 = 1P, 1 = 2P
	and a			;86e3
	jr z,L_86F2		;86e4
	ld a,(ix+00ah)		;86e6   ; +0x0A Y de los pies
	cp 0d8h		;86e9
	jr c,L_86F2		;86eb
	ld a,001h		;86ed
	ld (0e61bh),a		;86ef   ; 0xE61B vida perdida o tiempo acabado
L_86F2:
	xor a			;86f2
	ret			;86f3
no_baja:		; Cy: no puede
	scf			;86f4   ; Cy = 1
	ret			;86f5
hay_suelo:		; Hay suelo? las casillas bajo los pies (Y + 1, X + 3 y X + 12); Cy si es pared
	ld a,(ix+00ah)		;86f6   ; +0x0A Y de los pies
	and 00fh		;86f9
	cp 00fh		;86fb
	ld bc,00103h		;86fd
	call casilla_en		;8700   ; casilla_en: Casilla del mapa en
	ld (ix+015h),a		;8703   ; +0x15 casilla tocada 1
	ld bc,0010ch		;8706
	call casilla_en		;8709   ; casilla_en: Casilla del mapa en
	ld (ix+016h),a		;870c   ; +0x16 casilla tocada 2
	jr pared_en_15_16		;870f
choca_izquierda_casillas:		; Choca a la izquierda? casillas (Y, X + 2) y (Y + altura, X + 2)
	ld bc,00002h		;8711
	call casilla_en		;8714   ; casilla_en: Casilla del mapa en
	ld (ix+016h),a		;8717   ; +0x16 casilla tocada 2
	cp 050h		;871a   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_8739		;871c
	ld b,(ix+014h)		;871e   ; +0x14 altura
	ld c,002h		;8721
	call casilla_en		;8723   ; casilla_en: Casilla del mapa en
	ld (ix+015h),a		;8726   ; +0x15 casilla tocada 1
pared_en_15_16:		; Cy si +0x15 o +0x16 son casillas de pared (>= 0x50)
	ld a,(ix+015h)		;8729   ; +0x15 casilla tocada 1
	cp 050h		;872c   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_8739		;872e
	ld a,(ix+016h)		;8730   ; +0x16 casilla tocada 2
	cp 050h		;8733   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_8739		;8735
	xor a			;8737
	ret			;8738
L_8739:
	scf			;8739   ; Cy = 1
	ret			;873a
mapa_de_pantalla:		; HL = la fila del mapa (0xC800 hacia atras) que esta arriba de la pantalla; E = lineas de scroll dentro de la casilla
	push bc			;873b
	ld de,(0e079h)		;873c   ; las lineas de scroll x 4 y la parte de fila: 32 casillas por fila
	ld b,002h		;8740
	ld a,e			;8742
L_8743:
	rlca			;8743   ; x 4 con el acarreo en D
	rl d		;8744
	djnz L_8743		;8746
	and 0e0h		;8748   ; la parte de fila: x 32
	ld e,a			;874a
	ld hl,0c800h		;874b   ; 0xC800 - eso: la fila de arriba en el mapa
	sbc hl,de		;874e
	ld a,(0e078h)		;8750   ; 0xE078 R#23: scroll vertical
	neg		;8753   ; las lineas de scroll dentro de la casilla (0-7)
	and 007h		;8755
	ld e,a			;8757
	pop bc			;8758
	ret			;8759
ret_suelto_875a:		; `ret` sin llamar (ni puntero en la ROM)
	ret			;875a
casilla_en:		; Casilla del mapa en (Y + B, X + C) del jugador IX: A = la casilla, HL su sitio
	call mapa_de_pantalla		;875b   ; mapa_de_pantalla: HL = la fila del mapa
	ld a,(ix+00ah)		;875e   ; +0x0A Y de los pies
	add a,b			;8761
	sub e			;8762
	ld b,a			;8763
	ld a,(ix+00bh)		;8764   ; +0x0B X
	add a,c			;8767
	ld c,a			;8768
	ld a,b			;8769   ; menos las 16 lineas del marcador
	sub 010h		;876a
	ld b,a			;876c
	ld a,b			;876d
	srl a		;876e   ; fila = Y / 8 (x 32 en DE)
	srl a		;8770   ; /4
	srl a		;8772   ; /8
	and a			;8774
	jr z,L_8784		;8775
	ld d,000h		;8777
	ld b,005h		;8779
L_877B:
	rlca			;877b   ; fila x 32 en DE
	rl d		;877c
	djnz L_877B		;877e
	and 0e0h		;8780
	ld e,a			;8782
	add hl,de			;8783   ; HL + fila
L_8784:
	ld a,c			;8784   ; columna = X / 8
	srl a		;8785   ; /2
	srl a		;8787   ; /4
	srl a		;8789   ; /8
	add a,l			;878b   ; HL + A
	jr nc,L_878F		;878c
	inc h			;878e   ; acarreo
L_878F:
	ld l,a			;878f
	ld a,h			;8790   ; fuera del mapa (por debajo de 0xC000): casilla 0
	cp 0c0h		;8791
	jr nc,lee_casilla		;8793
	ld a,000h		;8795
	ret			;8797
lee_casilla:		; A = la casilla de HL
	ld a,(hl)			;8798
	ret			;8799
salto:		; El boton B: saltar. Sube segun la curva de b02:8890; luego cae, o se agarra a lo de encima
	ld a,(ix+006h)		;879a   ; +0x06 salto (0 no, 1 sube, 2 baja)
	and a			;879d
	jr nz,salto_paso		;879e
	ld a,(0e60eh)		;87a0   ; 0xE60E: boton B pulsado en este cuadro
	and a			;87a3
	ret z			;87a4
	xor a			;87a5
	ld (0e60eh),a		;87a6   ; 0xE60E botones del jugador que se mueve (B)
	ld a,(0e618h)		;87a9   ; abajo + B: 0xE612 = 5, la pausa (como STOP)
	cp 005h		;87ac
	jr nz,L_87B5		;87ae
	ld a,005h		;87b0
	ld (0e612h),a		;87b2   ; 0xE612 STOP, la pausa (pulsado ahora)
L_87B5:
	ld a,(ix+009h)		;87b5   ; en el aire o agachado, no
	and a			;87b8
	ret nz			;87b9
	ld a,(ix+00fh)		;87ba   ; +0x0F agachado
	and a			;87bd
	ret nz			;87be
	inc (ix+006h)		;87bf   ; a saltar: sonido 2
	ld a,002h		;87c2
	call 05868h		;87c4   ; pide_sonido: Efecto A
	ld (ix+01bh),001h		;87c7   ; +0x1B cuadros de la accion
	ld a,(0e618h)		;87cb   ; con la palanca a un lado salta hacia alli (+8 = 1 derecha, 2 izquierda)
	cp 002h		;87ce
	jr c,salto_paso		;87d0
	cp 005h		;87d2
	jr c,L_87DE		;87d4
	jr z,salto_paso		;87d6
	ld (ix+008h),002h		;87d8   ; +0x08 salto/caida (0 nada, 1 sube, 2 baja)
	jr salto_paso		;87dc
L_87DE:
	ld (ix+008h),001h		;87de   ; +0x08 salto/caida (0 nada, 1 sube, 2 baja)
salto_paso:		; Subiendo: los puntos de este cuadro (b02:8890 + paso); pasado el 0x10 solo si se mantiene B (0xE60F)
	ld hl,08890h		;87e2
	ld a,(ix+006h)		;87e5   ; +0x06 salto (0 no, 1 sube, 2 baja)
	cp 001h		;87e8
	jp nz,salto_baja		;87ea   ; salto_baja: Bajando
	ld a,(ix+007h)		;87ed   ; +0x07 paso del salto
	cp 01eh		;87f0   ; paso 0x1E: arriba del todo, a bajar
	jr nc,L_881B		;87f2
	cp 010h		;87f4
	jr c,L_8800		;87f6
	ld b,a			;87f8
	ld a,(0e60fh)		;87f9
	and a			;87fc
	jr z,L_881B		;87fd
	ld a,b			;87ff
L_8800:
	inc (ix+007h)		;8800   ; +0x07 paso del salto
	add a,l			;8803   ; HL + A
	jr nc,L_8807		;8804
	inc h			;8806   ; acarreo
L_8807:
	ld l,a			;8807
	ld a,(hl)			;8808
	and a			;8809
	jp z,postura_aire		;880a   ; postura_aire: Postura del salto
	ld b,a			;880d
salto_sube:		; Sube punto a punto (b02:85EC) hasta chocar
	push bc			;880e
	call sube_un_punto		;880f   ; sube_un_punto: Sube el jugador un punto
	jr c,L_881A		;8812
	pop bc			;8814
	djnz salto_sube		;8815
	jp postura_aire		;8817   ; postura_aire: Postura del salto
L_881A:
	pop bc			;881a
L_881B:
	inc (ix+006h)		;881b   ; +0x06 salto (0 no, 1 sube, 2 baja)
	ret			;881e
salto_baja:		; Bajando: la misma curva al reves (b02:867F), hasta tocar suelo
	ld a,(ix+01ch)		;881f   ; +0x1C agarrado
	and a			;8822
	jp nz,L_8857		;8823
	ld a,(ix+01dh)		;8826   ; +0x1D pisa al otro (1) o lo lleva (2)
	cp 001h		;8829
	jp z,aterriza		;882b   ; aterriza: Fin del salto
	ld a,(ix+007h)		;882e   ; +0x07 paso del salto
	and a			;8831
	jr z,cae		;8832
	dec (ix+007h)		;8834   ; +0x07 paso del salto
	ld a,(ix+007h)		;8837   ; +0x07 paso del salto
	add a,l			;883a   ; HL + A
	jr nc,L_883E		;883b
	inc h			;883d   ; acarreo
L_883E:
	ld l,a			;883e
	ld a,(hl)			;883f
	and a			;8840
	jp z,postura_aire		;8841   ; postura_aire: Postura del salto
	ld b,a			;8844
L_8845:
	push bc			;8845
	call baja_un_punto		;8846   ; baja_un_punto: Baja el jugador un punto
	jr c,L_8851		;8849
	pop bc			;884b
	djnz L_8845		;884c
	jp postura_aire		;884e   ; postura_aire: Postura del salto
L_8851:
	pop bc			;8851
cae:		; Sigue cayendo un punto; al llegar al suelo, mira si cae sobre un objeto que se puede pisar
	call baja_un_punto		;8852   ; baja_un_punto: Baja el jugador un punto
	jr c,L_8877		;8855
L_8857:
	ld iy,0e740h		;8857   ; 0xE740 objetos del tablero
	ld b,006h		;885b
L_885D:
	ld a,(iy+00eh)		;885d   ; +0x0E se puede pisar
	and a			;8860
	jr nz,pisa_objeto		;8861
	ld de,00010h		;8863   ; fichas de 16 bytes
	add iy,de		;8866   ; la siguiente
	djnz L_885D		;8868
	ret			;886a
pisa_objeto:		; Lo pisa (+0x0D del objeto = 1)
	ld (iy+00dh),001h		;886b   ; +0x0D lo pisan
aterriza:		; Fin del salto: 16 cuadros quieto
	ld (ix+01eh),010h		;886f   ; +0x1E cuadros quieto
	ld (ix+008h),000h		;8873   ; +0x08 salto/caida (0 nada, 1 sube, 2 baja)
L_8877:
	xor a			;8877
	ld (ix+006h),a		;8878   ; +0x06 salto (0 no, 1 sube, 2 baja)
	ld (ix+007h),a		;887b   ; +0x07 paso del salto
	ld (0e60eh),a		;887e   ; 0xE60E botones del jugador que se mueve (B)
postura_aire:		; Postura del salto: (0xE642 & 0x18) / 8
	ld a,(0e642h)		;8881   ; 0xE642 contador de cuadros 2
	and 018h		;8884
	srl a		;8886   ; /2
	srl a		;8888   ; /4
	srl a		;888a   ; /8
	ld (ix+00eh),a		;888c   ; +0x0E postura
	ret			;888f

; ----------------------------------------------------------------------
; DATOS curva_salto: Puntos que sube el jugador en cada cuadro del salto (48)
;   0x8890..0x88c0  (48 bytes)
DATA_curva_salto:
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 8890  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 88a0  ................
	defb 000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 88b0  ................

; ======================================================================
; CODIGO 0x88c0..0x88df  (31 bytes)
; ======================================================================


gravedad:		; Si no salta ni se agarra ni pisa al otro: cae (b02:867F); +9 = en el aire
	ld a,(ix+01ch)		;88c0   ; +0x1C agarrado
	and a			;88c3
	ret nz			;88c4
	ld a,(ix+006h)		;88c5   ; +0x06 salto (0 no, 1 sube, 2 baja)
	and a			;88c8
	ret nz			;88c9
	ld a,(ix+01dh)		;88ca   ; +0x1D pisa al otro (1) o lo lleva (2)
	cp 001h		;88cd
	ret z			;88cf
	call baja_un_punto		;88d0   ; baja_un_punto: Baja el jugador un punto
	jr nc,L_88DA		;88d3
	ld (ix+009h),000h		;88d5   ; +0x09 en el aire
	ret			;88d9
L_88DA:
	ld (ix+009h),001h		;88da   ; +0x09 en el aire
	ret			;88de

; ----------------------------------------------------------------------
; DATOS relleno_88df: Bytes sin lectores tras b02:88DE (ni puntero ni lectura
;   en la cobertura)
;   0x88df..0x8901  (34 bytes)
DATA_relleno_88df:
	defb 0cdh,07fh,086h,0d8h,0ddh,036h,009h,001h,03ah,042h,0e6h,0e6h,00ch,0cbh,03fh,0cbh	; 88df  .....6..:B....?.
	defb 03fh,0ddh,077h,00eh,0c9h,0ddh,036h,009h,000h,0ddh,036h,008h,000h,0ddh,036h,01eh	; 88ef  ?.w...6...6...6.
	defb 008h,0c9h	; 88ff

; ======================================================================
; CODIGO 0x8901..0x8cbe  (957 bytes)
; ======================================================================


nada:		; `ret`: uno de los cuatro pasos del jugador, vacio
	ret			;8901
ret_suelto_8902:		; `ret` sin llamar
	ret			;8902
lanza:		; El boton A: lanzar el objeto que lleva en la mano en la direccion de la palanca
	ld a,(ix+01ah)		;8903   ; +0x1A ocupado (accion en curso)
	and a			;8906
	jp nz,lanza_pose		;8907   ; lanza_pose: Mantiene la postura de lanzar hasta que pasan los 8 cuadros
	ld a,(0e60ch)		;890a   ; 0xE60C: boton A en este cuadro
	and a			;890d
	ret z			;890e
	xor a			;890f
	ld (0e60ch),a		;8910   ; 0xE60C botones del jugador que se mueve (A)
	ld a,(ix+01fh)		;8913   ; sus tiros: 0xE740 (jugador 1) o 0xE770 (jugador 2), 2 a la vez (3 con traje)
	and a			;8916
	jr z,L_891F		;8917
	ld iy,0e770h		;8919
	jr L_8923		;891d
L_891F:
	ld iy,0e740h		;891f   ; 0xE740 objetos del tablero
L_8923:
	ld a,(ix+019h)		;8923   ; +0x19 tiro siguiente (hueco)
	and a			;8926
	jr z,L_8931		;8927
	ld b,a			;8929
	ld de,00010h		;892a   ; fichas de 16 bytes
L_892D:
	add iy,de		;892d   ; la siguiente
	djnz L_892D		;892f
L_8931:
	inc (ix+019h)		;8931   ; +0x19 tiro siguiente (hueco)
	ld b,002h		;8934
	ld a,(0e025h)		;8936   ; 0xE025 traje de los jugadores (0-2)
	and a			;8939
	ld a,(ix+019h)		;893a   ; +0x19 tiro siguiente (hueco)
	jr z,L_8940		;893d
	inc b			;893f
L_8940:
	cp b			;8940
	jr c,L_8947		;8941
	ld (ix+019h),000h		;8943   ; +0x19 tiro siguiente (hueco)
L_8947:
	ld a,(iy+004h)		;8947   ; ese hueco aun vuela (tipo 0x15 o 0x16): no
	cp 016h		;894a
	ret z			;894c
	cp 015h		;894d
	ret z			;894f
	call tiro_nuevo		;8950   ; tiro_nuevo: El tiro
	ret			;8953
tiro_nuevo:		; El tiro: tipo 0x10 + el objeto en la mano (0xE648 o 0xE64A); cada uso gasta uno y al acabar vuelve al 0
	ld a,(ix+01fh)		;8954   ; +0x1F es el jugador 2
	and a			;8957
	jr nz,L_896C		;8958
	ld a,(0e648h)		;895a   ; 0xE648 J1: objeto en la mano
	ld b,a			;895d
	ld a,(0e649h)		;895e   ; 0xE649 J1: usos que le quedan
	dec a			;8961
	ld (0e649h),a		;8962   ; 0xE649 J1: usos que le quedan
	jr nz,L_897C		;8965
	ld (0e648h),a		;8967   ; 0xE648 J1: objeto en la mano
	jr L_897C		;896a
L_896C:
	ld a,(0e64ah)		;896c   ; 0xE64A J2: objeto en la mano
	ld b,a			;896f
	ld a,(0e64bh)		;8970   ; 0xE64B J2: usos que le quedan
	dec a			;8973
	ld (0e64bh),a		;8974   ; 0xE64B J2: usos que le quedan
	jr nz,L_897C		;8977
	ld (0e64ah),a		;8979   ; 0xE64A J2: objeto en la mano
L_897C:
	ld a,b			;897c
	add a,010h		;897d
	ld (iy+004h),a		;897f   ; +0x04 tipo (0x10 + objeto)
	ld (iy+005h),000h		;8982   ; +0x05 paso (0 nuevo, 1 vuela, 2-3 clavado, 4 sobre otro)
	ld (iy+00dh),000h		;8986   ; +0x0D lo pisan
	ld a,(0e618h)		;898a   ; la direccion: la palanca (arriba 2, derecha 1, abajo 3, izquierda 0) o hacia donde mira
	and a			;898d
	jr nz,L_899E		;898e
	ld a,(ix+00dh)		;8990   ; +0x0D mira a la izquierda
	and a			;8993
	jr nz,L_899A		;8994
	ld b,001h		;8996
	jr L_89B3		;8998
L_899A:
	ld b,000h		;899a
	jr L_89B3		;899c
L_899E:
	ld a,(0e618h)		;899e   ; 0xE618 palanca del jugador que se mueve
	ld b,002h		;89a1
	cp 001h		;89a3
	jr z,L_89B3		;89a5
	ld b,001h		;89a7
	cp 005h		;89a9
	jr c,L_89B3		;89ab
	ld b,003h		;89ad
	jr z,L_89B3		;89af
	ld b,000h		;89b1
L_89B3:
	ld (iy+007h),b		;89b3   ; +0x07 direccion (0 izq, 1 der, 2 arriba, 3 abajo)
	ld a,005h		;89b6   ; la postura de lanzar: 5 + direccion
	add a,b			;89b8
	ld (ix+017h),a		;89b9   ; +0x17 postura al lanzar
	ld (iy+005h),000h		;89bc   ; +0x05 paso (0 nuevo, 1 vuela, 2-3 clavado, 4 sobre otro)
	ld a,(ix+00ah)		;89c0   ; sale de la cabeza (Y - 15) y su X
	sub 00fh		;89c3
	ld (iy+00ah),a		;89c5   ; +0x0A Y
	ld a,(ix+00bh)		;89c8   ; +0x0B X
	ld (iy+00bh),a		;89cb   ; +0x0B X
	ld a,004h		;89ce   ; sonido 4; ocupado 8 cuadros
	call 05868h		;89d0   ; pide_sonido: Efecto A
	ld (ix+01ah),001h		;89d3   ; +0x1A ocupado (accion en curso)
	ld (ix+01bh),008h		;89d7   ; +0x1B cuadros de la accion
lanza_pose:		; Mantiene la postura de lanzar hasta que pasan los 8 cuadros
	dec (ix+01bh)		;89db   ; +0x1B cuadros de la accion
	jr z,L_89E7		;89de
	ld a,(ix+017h)		;89e0   ; +0x17 postura al lanzar
	ld (ix+00eh),a		;89e3   ; +0x0E postura
	ret			;89e6
L_89E7:
	ld (ix+01bh),000h		;89e7   ; +0x1B cuadros de la accion
	ld (ix+01ah),000h		;89eb   ; +0x1A ocupado (accion en curso)
	xor a			;89ef
	ld (0e60ch),a		;89f0   ; 0xE60C botones del jugador que se mueve (A)
	ret			;89f3
encima_del_otro:		; En 2P: si los pies de uno tocan la cabeza del otro (a menos de 8 puntos), uno pisa (1) y el otro lleva (2)
	ld a,(0e009h)		;89f4   ; 0xE009 modo: 0 = 1P, 1 = 2P
	and a			;89f7
	ret z			;89f8
	ld a,(ix+01fh)		;89f9   ; +0x1F es el jugador 2
	and a			;89fc
	jr z,L_8A05		;89fd
	ld iy,0e700h		;89ff   ; 0xE700 objetos-sprite (32 x 16 bytes)
	jr L_8A09		;8a03
L_8A05:
	ld iy,0e720h		;8a05   ; 0xE720 jugador 2
L_8A09:
	ld a,(iy+004h)		;8a09   ; +0x04 tipo (0x10 + objeto)
	cp 015h		;8a0c
	jr z,no_encima		;8a0e
	cp 016h		;8a10
	jr z,no_encima		;8a12
	ld a,(ix+00bh)		;8a14   ; +0x0B X
	ld b,(iy+00bh)		;8a17   ; +0x0B X
	sub b			;8a1a
	cp 0f8h		;8a1b   ; a menos de 8 puntos por un lado...
	jr nc,L_8A23		;8a1d
	cp 008h		;8a1f   ; ...o por el otro
	jr nc,no_encima		;8a21
L_8A23:
	ld a,(ix+00ah)		;8a23   ; +0x0A Y de los pies
	ld b,(iy+00ah)		;8a26   ; +0x0A Y
	add a,00eh		;8a29
	cp b			;8a2b
	jr nz,no_encima		;8a2c
	ld (ix+01dh),001h		;8a2e   ; +0x1D pisa al otro (1) o lo lleva (2)
	ld (iy+01dh),002h		;8a32
	ld (ix+009h),000h		;8a36   ; +0x09 en el aire
	ret			;8a3a
no_encima:		; Nadie encima
	xor a			;8a3b
	ld (ix+01dh),a		;8a3c   ; +0x1D pisa al otro (1) o lo lleva (2)
	ld (iy+01dh),a		;8a3f
	ret			;8a42

; ----------------------------------------------------------------------
; ===== Los tiros =====
; ----------------------------------------------------------------------
tiros:		; Mueve los 6 tiros de 0xE740 (16 bytes); suma los que se pueden pisar bajo el jugador (+0x1C)
	ld iy,0e740h		;8a43   ; 0xE740 objetos del tablero
	ld b,006h		;8a47
	ld c,000h		;8a49
L_8A4B:
	push bc			;8a4b
	ld a,(iy+004h)		;8a4c   ; +0x04 tipo (0x10 + objeto)
	and a			;8a4f
	jr nz,L_8A67		;8a50
L_8A52:
	pop bc			;8a52
	ld a,(iy+00eh)		;8a53   ; +0x0E se puede pisar
	add a,c			;8a56
	ld c,a			;8a57
	ld de,00010h		;8a58   ; fichas de 16 bytes
	add iy,de		;8a5b   ; la siguiente
	djnz L_8A4B		;8a5d
	ld (ix+01ch),c		;8a5f   ; +0x1C agarrado
	ld (ix+009h),000h		;8a62   ; +0x09 en el aire
	ret			;8a66
L_8A67:
	cp 015h		;8a67   ; tipos 0x15/0x16 (b02:8DE5) y 0x17 (b02:8EB0) aparte
	jp z,explosion		;8a69   ; explosion: Tipos 0x15
	cp 016h		;8a6c
	jp z,explosion		;8a6e   ; explosion: Tipos 0x15
	cp 017h		;8a71
	jp z,tiro_rebota		;8a73   ; tiro_rebota: Tipo 0x17
	ld a,(iy+005h)		;8a76   ; tiro nuevo: su color del tipo (b02:9FA3) en la tabla de colores de sprites
	and a			;8a79
	jr nz,tiro_vuela		;8a7a
	ld (iy+00fh),000h		;8a7c   ; +0x0F paso de la curva
	inc (iy+005h)		;8a80   ; +0x05 paso (0 nuevo, 1 vuela, 2-3 clavado, 4 sobre otro)
	ld a,(iy+004h)		;8a83   ; +0x04 tipo (0x10 + objeto)
	sub 010h		;8a86
L_8A88:
	ld hl,09fa3h		;8a88
	add a,l			;8a8b   ; HL + A
	jr nc,L_8A8F		;8a8c
	inc h			;8a8e   ; acarreo
L_8A8F:
	ld l,a			;8a8f
	ld a,(hl)			;8a90
	push iy		;8a91
	pop hl			;8a93   ; HL = la ficha
	ld bc,0e700h		;8a94   ; 0xE700 objetos-sprite (32 x 16 bytes)
	and a			;8a97
	sbc hl,bc		;8a98
	ld bc,0f800h		;8a9a
	add hl,bc			;8a9d
	ld bc,00010h		;8a9e
	call 05d90h		;8aa1   ; rellena_vram: DE bytes de la VRAM HL con A
	ld a,(iy+004h)		;8aa4   ; +0x04 tipo (0x10 + objeto)
	cp 015h		;8aa7
	jp z,L_8A52		;8aa9
	cp 016h		;8aac
	jp z,L_8A52		;8aae
	ld b,(iy+007h)		;8ab1   ; dibujo = 0x40 + direccion * 4
	inc b			;8ab4
	ld a,03ch		;8ab5
L_8AB7:
	add a,004h		;8ab7
	djnz L_8AB7		;8ab9
	ld (iy+002h),a		;8abb   ; +0x02 dibujo
tiro_vuela:		; Paso 1: vuela; en la fase especial, solo los del jugador del turno
	cp 001h		;8abe
	jp nz,tiro_clavado_paso		;8ac0   ; tiro_clavado_paso: Clavado
	ld a,(0e235h)		;8ac3   ; 0xE235 turno en la fase especial
	and a			;8ac6
	jr nz,L_8AD0		;8ac7
	ld a,(ix+01fh)		;8ac9   ; +0x1F es el jugador 2
	and a			;8acc
	jp nz,L_8A52		;8acd
L_8AD0:
	ld a,(iy+007h)		;8ad0   ; direccion: 0 izquierda, 1 derecha, 2 arriba, 3 abajo
	and a			;8ad3
	jr z,tiro_izquierda		;8ad4
	cp 001h		;8ad6
	jr z,tiro_derecha		;8ad8
	cp 002h		;8ada
	jr z,tiro_arriba		;8adc
	inc (iy+00ah)		;8ade   ; abajo: 2 puntos por cuadro
	inc (iy+00ah)		;8ae1   ; +0x0A Y
	ld bc,00e08h		;8ae4
	jp tiro_choca		;8ae7   ; tiro_choca: Fuera de la pantalla, se acaba
tiro_arriba:		; Arriba: 2 puntos por cuadro
	dec (iy+00ah)		;8aea   ; +0x0A Y
	dec (iy+00ah)		;8aed   ; +0x0A Y
	ld bc,00208h		;8af0
	jp tiro_choca		;8af3   ; tiro_choca: Fuera de la pantalla, se acaba
tiro_izquierda:		; A la izquierda: 2 puntos y la curva de caida de b02:8CBE (el tipo 0x11 va recto)
	ld a,(iy+004h)		;8af6   ; +0x04 tipo (0x10 + objeto)
	cp 011h		;8af9
	jr z,tiro_x_izq		;8afb
	ld a,(iy+00fh)		;8afd   ; +0x0F paso de la curva
	cp 015h		;8b00
	jr nc,curva_fin		;8b02
	ld hl,08cbeh		;8b04
	add a,l			;8b07   ; HL + A
	jr nc,L_8B0B		;8b08
	inc h			;8b0a   ; acarreo
L_8B0B:
	ld l,a			;8b0b
	ld a,(hl)			;8b0c
tiro_cae:		; Y + lo que diga la curva
	add a,(iy+00ah)		;8b0d   ; +0x0A Y
	ld (iy+00ah),a		;8b10   ; +0x0A Y
	inc (iy+00fh)		;8b13   ; +0x0F paso de la curva
tiro_x_izq:		; X - 2 y mira la casilla de delante
	dec (iy+00bh)		;8b16   ; +0x0B X
	dec (iy+00bh)		;8b19   ; +0x0B X
	ld a,b			;8b1c
	cp 008h		;8b1d
	jr nc,L_8B26		;8b1f
	ld bc,0070ah		;8b21
	jr L_8B29		;8b24
L_8B26:
	ld bc,0090ah		;8b26
L_8B29:
	call pared_delante		;8b29   ; pared_delante: La casilla B, C del tiro
	jp nc,tiro_fuera		;8b2c   ; tiro_fuera: El tiro se acaba
	ld bc,00802h		;8b2f
	jr tiro_choca		;8b32
curva_fin:		; Pasado el paso 0x15, cae 4 puntos por cuadro
	ld (iy+00fh),01ch		;8b34   ; +0x0F paso de la curva
	ld a,004h		;8b38
	jr tiro_cae		;8b3a
L_8B3C:
	ld (iy+00fh),01ch		;8b3c   ; +0x0F paso de la curva
	ld a,004h		;8b40
	jr L_8B5C		;8b42
tiro_derecha:		; A la derecha, igual
	ld a,(iy+004h)		;8b44   ; +0x04 tipo (0x10 + objeto)
	cp 011h		;8b47
	jr z,L_8B65		;8b49
	ld a,(iy+00fh)		;8b4b   ; +0x0F paso de la curva
	cp 01ch		;8b4e
	ld b,a			;8b50
	jr nc,L_8B3C		;8b51
	ld hl,08cbeh		;8b53
	add a,l			;8b56   ; HL + A
	jr nc,L_8B5A		;8b57
	inc h			;8b59   ; acarreo
L_8B5A:
	ld l,a			;8b5a
	ld a,(hl)			;8b5b
L_8B5C:
	add a,(iy+00ah)		;8b5c   ; +0x0A Y
	ld (iy+00ah),a		;8b5f   ; +0x0A Y
	inc (iy+00fh)		;8b62   ; +0x0F paso de la curva
L_8B65:
	inc (iy+00bh)		;8b65   ; +0x0B X
	inc (iy+00bh)		;8b68   ; +0x0B X
	ld a,b			;8b6b
	cp 008h		;8b6c
	jr nc,L_8B75		;8b6e
	ld bc,00706h		;8b70
	jr L_8B78		;8b73
L_8B75:
	ld bc,00906h		;8b75
L_8B78:
	call pared_delante		;8b78   ; pared_delante: La casilla B, C del tiro
	jp nc,tiro_fuera		;8b7b   ; tiro_fuera: El tiro se acaba
	ld bc,0080eh		;8b7e
tiro_choca:		; Fuera de la pantalla, se acaba (b02:8D9B); si no, sprite y la casilla donde esta
	ld a,(iy+00ah)		;8b81   ; +0x0A Y
	cp 010h		;8b84
	jp c,tiro_fuera		;8b86   ; tiro_fuera: El tiro se acaba
	cp 0d8h		;8b89
	jp nc,tiro_fuera		;8b8b   ; tiro_fuera: El tiro se acaba
	ld (iy+000h),a		;8b8e   ; +0x00 Y del sprite
	ld a,(iy+00bh)		;8b91   ; +0x0B X
	cp 0f0h		;8b94
	jp nc,tiro_fuera		;8b96   ; tiro_fuera: El tiro se acaba
	ld (iy+001h),a		;8b99   ; +0x01 X del sprite
	push ix		;8b9c
	push iy		;8b9e
	pop ix		;8ba0
	call casilla_en		;8ba2   ; casilla_en: Casilla del mapa en
	pop ix		;8ba5
	cp 050h		;8ba7   ; casilla de pared (>= 0x50): se clava
	jp c,tiro_contra_tiro		;8ba9   ; tiro_contra_tiro: Con el traje 2, un tiro que alcanza a otro clavado en la misma direcci
	and 0f0h		;8bac   ; casillas 0xE0-0xEF: el tiro pasa a tipo 0x17
	cp 0e0h		;8bae
	jr nz,tiro_clava		;8bb0
	ld (iy+004h),017h		;8bb2   ; +0x04 tipo (0x10 + objeto)
	ld (iy+006h),000h		;8bb6   ; +0x06 cuadros
	jp L_8A52		;8bba
tiro_clava:		; Las paredes 0x50-0x6F se lo quedan: se guarda la casilla (+3, +0x0C); 0x60-0x6F cuentan dos pasos
	cp 070h		;8bbd
	jr nc,tiro_clavado		;8bbf
	inc (iy+005h)		;8bc1   ; +0x05 paso (0 nuevo, 1 vuela, 2-3 clavado, 4 sobre otro)
	cp 060h		;8bc4
	jr c,L_8BCB		;8bc6
	inc (iy+005h)		;8bc8   ; +0x05 paso (0 nuevo, 1 vuela, 2-3 clavado, 4 sobre otro)
L_8BCB:
	ld (iy+003h),h		;8bcb   ; +0x03 casilla clavada (alta)
	ld a,l			;8bce
	and 0deh		;8bcf
	ld (iy+00ch),a		;8bd1   ; +0x0C casilla clavada (baja)
tiro_clavado:		; Clavado: dibujo + 0x10, vida 60 cuadros; los tipos 0x13 y 0x14 duran otra cosa (+6 = 4, 0x14)
	inc (iy+005h)		;8bd4   ; +0x05 paso (0 nuevo, 1 vuela, 2-3 clavado, 4 sobre otro)
	ld a,(iy+002h)		;8bd7   ; +0x02 dibujo
	add a,010h		;8bda
	ld (iy+002h),a		;8bdc   ; +0x02 dibujo
	ld (iy+008h),03ch		;8bdf   ; +0x08 vida
	ld (iy+009h),03ch		;8be3   ; +0x09 vida (copia)
	ld (iy+006h),00ah		;8be7   ; +0x06 cuadros
	ld a,(iy+004h)		;8beb   ; +0x04 tipo (0x10 + objeto)
	cp 014h		;8bee
	jr z,L_8BFE		;8bf0
	cp 013h		;8bf2
	jp nz,L_8A52		;8bf4
	ld (iy+006h),004h		;8bf7   ; +0x06 cuadros
	jp L_8A52		;8bfb
L_8BFE:
	ld (iy+006h),014h		;8bfe   ; +0x06 cuadros
	jp L_8A52		;8c02
tiro_contra_tiro:		; Con el traje 2, un tiro que alcanza a otro clavado en la misma direccion se clava encima (paso 4)
	ld a,(0e025h)		;8c05   ; 0xE025 traje de los jugadores (0-2)
	cp 002h		;8c08
	jr nz,L_8C46		;8c0a
	push ix		;8c0c
	ld ix,0e740h		;8c0e   ; 0xE740 objetos del tablero
	ld b,006h		;8c12
L_8C14:
	ld a,(ix+004h)		;8c14
	and a			;8c17
	jr z,L_8C3D		;8c18
	ld a,(ix+005h)		;8c1a   ; +0x05 paso de la animacion
	cp 002h		;8c1d
	jr c,L_8C3D		;8c1f
	ld a,(iy+007h)		;8c21   ; +0x07 direccion (0 izq, 1 der, 2 arriba, 3 abajo)
	ld c,(ix+007h)		;8c24   ; +0x07 paso del salto
	cp c			;8c27
	jr nz,L_8C3D		;8c28
	call cerca_segun_direccion		;8c2a   ; cerca_segun_direccion: Cy = 0 si el tiro IY esta pegado al IX en su direccion
	jr c,L_8C3D		;8c2d
	ld (iy+005h),004h		;8c2f   ; +0x05 paso (0 nuevo, 1 vuela, 2-3 clavado, 4 sobre otro)
	push ix		;8c33
	pop hl			;8c35   ; HL = la ficha
	ld (iy+00ch),l		;8c36   ; +0x0C casilla clavada (baja)
	pop ix		;8c39
	jr tiro_clavado		;8c3b
L_8C3D:
	ld de,00010h		;8c3d   ; fichas de 16 bytes
	add ix,de		;8c40   ; la siguiente
	djnz L_8C14		;8c42
	pop ix		;8c44
L_8C46:
	jp L_8A52		;8c46
cerca_segun_direccion:		; Cy = 0 si el tiro IY esta pegado al IX en su direccion (12 puntos delante y 4 a los lados)
	and a			;8c49   ; 0: a la izquierda
	jr z,L_8C58		;8c4a
	cp 001h		;8c4c   ; 1: a la derecha
	jr z,L_8C74		;8c4e
	cp 002h		;8c50   ; 2: arriba
	jr z,L_8C81		;8c52
	cp 003h		;8c54   ; 3: abajo
	jr L_8C9D		;8c56
L_8C58:
	ld a,(iy+00bh)		;8c58   ; +0x0B X
	ld c,(ix+00bh)		;8c5b   ; +0x0B X
	sub c			;8c5e
	cp 00ch		;8c5f
	jr nc,lejos		;8c61
L_8C63:
	ld a,(iy+00ah)		;8c63   ; +0x0A Y
	ld c,(ix+00ah)		;8c66   ; +0x0A Y de los pies
	sub c			;8c69
	cp 0fch		;8c6a
	jr nc,cerca		;8c6c
	cp 004h		;8c6e
	jr nc,lejos		;8c70
	jr cerca		;8c72
L_8C74:
	ld a,(iy+00bh)		;8c74   ; +0x0B X
	ld c,(ix+00bh)		;8c77   ; +0x0B X
	sub c			;8c7a
	cp 0f4h		;8c7b
	jr c,lejos		;8c7d
	jr L_8C63		;8c7f
L_8C81:
	ld a,(iy+00ah)		;8c81   ; +0x0A Y
	ld c,(ix+00ah)		;8c84   ; +0x0A Y de los pies
	sub c			;8c87
	cp 00ch		;8c88
	jr nc,lejos		;8c8a
L_8C8C:
	ld a,(iy+00bh)		;8c8c   ; +0x0B X
	ld c,(ix+00bh)		;8c8f   ; +0x0B X
	sub c			;8c92
	cp 0fch		;8c93
	jr nc,cerca		;8c95
	cp 004h		;8c97
	jr nc,lejos		;8c99
	jr cerca		;8c9b
L_8C9D:
	ld a,(iy+00ah)		;8c9d   ; +0x0A Y
	ld c,(ix+00ah)		;8ca0   ; +0x0A Y de los pies
	sub c			;8ca3
	cp 0f4h		;8ca4
	jr c,lejos		;8ca6
	jr L_8C8C		;8ca8
lejos:		; Cy = 1: no
	scf			;8caa   ; Cy = 1
	ret			;8cab
cerca:		; Cy = 0: si
	and a			;8cac   ; Cy = 0
	ret			;8cad
pared_delante:		; La casilla B, C del tiro: Cy = 0 si es pared (>= 0x50)
	push ix		;8cae
	push iy		;8cb0
	pop ix		;8cb2
	call casilla_en		;8cb4   ; casilla_en: Casilla del mapa en
	pop ix		;8cb7
	cp 050h		;8cb9   ; pared? (las casillas de 0x50 en adelante)
	ret c			;8cbb
	and a			;8cbc   ; Cy = 0
	ret			;8cbd

; ----------------------------------------------------------------------
; DATOS curva_tiro: Lo que cae el tiro lanzado de lado en cada paso (29)
;   0x8cbe..0x8cdb  (29 bytes)
DATA_curva_tiro:
	defb 0feh,0feh,0feh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,001h	; 8cbe  ................
	defb 001h,001h,001h,002h,002h,002h,003h,003h,003h,003h,003h,003h,003h	; 8cce  .............

; ======================================================================
; CODIGO 0x8cdb..0x9136  (1115 bytes)
; ======================================================================


tiro_clavado_paso:		; Clavado: se puede pisar (+0x0E) si el jugador IX tiene los pies justo encima (4 puntos) y cerca en X
	ld a,(iy+007h)		;8cdb   ; los que apuntan arriba no se pisan
	cp 002h		;8cde
	jr z,no_se_pisa		;8ce0
	ld b,(iy+00ah)		;8ce2   ; +0x0A Y
	ld a,(ix+00ah)		;8ce5   ; +0x0A Y de los pies
	sub b			;8ce8
	cp 004h		;8ce9
	jr nz,no_se_pisa		;8ceb
	ld a,(iy+007h)		;8ced   ; los clavados hacia abajo, 8 puntos a cada lado; los de lado, 12
	cp 003h		;8cf0
	jr z,L_8D05		;8cf2
	ld a,(iy+00bh)		;8cf4   ; +0x0B X
	ld b,(ix+00bh)		;8cf7   ; +0x0B X
	sub b			;8cfa
	cp 00ch		;8cfb
	jr c,L_8D14		;8cfd
	cp 0f4h		;8cff
	jr c,no_se_pisa		;8d01
	jr L_8D14		;8d03
L_8D05:
	ld a,(iy+00bh)		;8d05   ; +0x0B X
	ld b,(ix+00bh)		;8d08   ; +0x0B X
	sub b			;8d0b
	cp 008h		;8d0c
	jr c,L_8D14		;8d0e
	cp 0fah		;8d10
	jr c,no_se_pisa		;8d12
L_8D14:
	ld (iy+00eh),001h		;8d14   ; +0x0E se puede pisar
	jr L_8D1E		;8d18
no_se_pisa:		; No
	ld (iy+00eh),000h		;8d1a   ; +0x0E se puede pisar
L_8D1E:
	ld a,(iy+005h)		;8d1e   ; paso 5: encima de otro tiro (b02:8DA1); si su pared ya no esta (< 0x50) cae
	cp 003h		;8d21
	jr c,tiro_dibuja		;8d23
	cp 005h		;8d25
	jr z,tiro_sobre_otro		;8d27
	ld l,(iy+00ch)		;8d29   ; +0x0C casilla clavada (baja)
	ld h,(iy+003h)		;8d2c   ; +0x03 casilla clavada (alta)
	ld a,(hl)			;8d2f
	cp 050h		;8d30   ; pared? (las casillas de 0x50 en adelante)
	jr c,tiro_fuera		;8d32
	cp 060h		;8d34   ; pared 0x60-0x6F: paso 4
	jr c,L_8D3C		;8d36
	ld (iy+005h),004h		;8d38   ; +0x05 paso (0 nuevo, 1 vuela, 2-3 clavado, 4 sobre otro)
L_8D3C:
	call pared_pisada		;8d3c   ; b02:8EFD: si toca, se acaba
	jr c,tiro_fuera		;8d3f
tiro_dibuja:		; Sprite en su sitio; en los 3 ultimos pasos de vida parpadea
	ld a,(0e235h)		;8d41   ; 0xE235 turno en la fase especial
	and a			;8d44
	jr nz,L_8D4E		;8d45
	ld a,(ix+01fh)		;8d47   ; +0x1F es el jugador 2
	and a			;8d4a
	jp nz,L_8A52		;8d4b
L_8D4E:
	ld a,(iy+00ah)		;8d4e   ; +0x0A Y
	ld (iy+000h),a		;8d51   ; +0x00 Y del sprite
	ld a,(iy+00bh)		;8d54   ; +0x0B X
	ld (iy+001h),a		;8d57   ; +0x01 X del sprite
	ld a,(iy+00ah)		;8d5a   ; +0x0A Y
	cp 0e0h		;8d5d
	jr nc,tiro_fuera		;8d5f
	cp 008h		;8d61
	jr c,tiro_fuera		;8d63
	ld a,(iy+006h)		;8d65   ; +0x06 cuadros
	cp 003h		;8d68
	jr nc,L_8D77		;8d6a
	ld a,(iy+008h)		;8d6c   ; +0x08 vida
	and 001h		;8d6f
	jr nz,L_8D77		;8d71
	ld (iy+000h),0ech		;8d73   ; +0x00 Y del sprite
L_8D77:
	dec (iy+008h)		;8d77   ; la vida (+8, recargada con +9) baja +6 veces; al acabar, se va
	jp nz,L_8A52		;8d7a
	ld a,(iy+009h)		;8d7d   ; +0x09 vida (copia)
	ld (iy+008h),a		;8d80   ; +0x08 vida
	dec (iy+006h)		;8d83   ; +0x06 cuadros
	jp nz,L_8A52		;8d86
	ld a,(iy+004h)		;8d89   ; la bomba (0x13) al acabarse no se va: explota (tipo 0x15)
	cp 013h		;8d8c
	jr nz,tiro_fuera		;8d8e
	ld (iy+006h),000h		;8d90   ; +0x06 cuadros
	ld (iy+004h),015h		;8d94   ; +0x04 tipo (0x10 + objeto)
	jp L_8A52		;8d98
tiro_fuera:		; El tiro se acaba (b03:A1E7)
	call 0a1e7h		;8d9b   ; b03 borra_cosa: Borra la ficha de 16 bytes IY y quita su sprite
	jp L_8A52		;8d9e
tiro_sobre_otro:		; Encima de otro tiro: vive lo que el de debajo + 4 y, si lo pisan, lo pisan a los dos
	ld hl,0e700h		;8da1   ; 0xE700 objetos-sprite (32 x 16 bytes)
	ld l,(iy+00ch)		;8da4   ; +0x0C casilla clavada (baja)
	push ix		;8da7
	push hl			;8da9
	pop ix		;8daa
	ld a,(ix+004h)		;8dac
	and a			;8daf
	jr z,tiro_sobre_nada		;8db0
	ld a,(iy+007h)		;8db2   ; +0x07 direccion (0 izq, 1 der, 2 arriba, 3 abajo)
	call cerca_segun_direccion		;8db5   ; cerca_segun_direccion: Cy = 0 si el tiro IY esta pegado al IX en su direccion
	jr c,tiro_sobre_nada		;8db8
	ld a,(ix+008h)		;8dba   ; +0x08 salto/caida (0 nada, 1 sube, 2 baja)
	add a,004h		;8dbd
	ld (iy+008h),a		;8dbf   ; +0x08 vida
	ld a,(ix+006h)		;8dc2   ; +0x06 salto (0 no, 1 sube, 2 baja)
	ld (iy+006h),a		;8dc5   ; +0x06 cuadros
	ld a,(ix+009h)		;8dc8   ; +0x09 en el aire
	ld (iy+009h),a		;8dcb   ; +0x09 vida (copia)
	ld a,(iy+00dh)		;8dce   ; +0x0D lo pisan
	and a			;8dd1
	jr z,L_8DD8		;8dd2
	ld (ix+00dh),001h		;8dd4   ; +0x0D mira a la izquierda
L_8DD8:
	ld (iy+00dh),000h		;8dd8   ; +0x0D lo pisan
	pop ix		;8ddc
	jp tiro_dibuja		;8dde   ; tiro_dibuja: Sprite en su sitio
tiro_sobre_nada:		; El de debajo ya no esta: fuera
	pop ix		;8de1
	jr tiro_fuera		;8de3

; ----------------------------------------------------------------------
; ===== Explosiones =====
; ----------------------------------------------------------------------
explosion:		; Tipos 0x15 (bomba, 32 cuadros) y 0x16 (6 cuadros): dibujo 0x74, se corre 6 puntos en su direccion
	ld a,(iy+006h)		;8de5   ; +0x06 cuadros
	and a			;8de8
	jr nz,explosion_paso		;8de9
	inc (iy+006h)		;8deb   ; +0x06 cuadros
	ld a,(iy+004h)		;8dee   ; +0x04 tipo (0x10 + objeto)
	cp 016h		;8df1
	jr nz,L_8DFB		;8df3
	ld (iy+008h),006h		;8df5   ; +0x08 vida
	jr L_8DFF		;8df9
L_8DFB:
	ld (iy+008h),020h		;8dfb   ; +0x08 vida
L_8DFF:
	ld (iy+002h),074h		;8dff   ; +0x02 dibujo
	ld a,(iy+007h)		;8e03   ; +0x07 direccion (0 izq, 1 der, 2 arriba, 3 abajo)
	and a			;8e06
	jr z,L_8E1E		;8e07
	cp 001h		;8e09
	jr z,L_8E2B		;8e0b
	cp 002h		;8e0d
	jr z,L_8E38		;8e0f
	ld a,(iy+00ah)		;8e11   ; +0x0A Y
	add a,006h		;8e14
	ld (iy+00ah),a		;8e16   ; +0x0A Y
	ld (iy+000h),a		;8e19   ; +0x00 Y del sprite
	jr L_8E43		;8e1c
L_8E1E:
	ld a,(iy+00bh)		;8e1e   ; +0x0B X
	sub 006h		;8e21
	ld (iy+00bh),a		;8e23   ; +0x0B X
	ld (iy+001h),a		;8e26   ; +0x01 X del sprite
	jr L_8E43		;8e29
L_8E2B:
	ld a,(iy+00bh)		;8e2b   ; +0x0B X
	add a,006h		;8e2e
	ld (iy+00bh),a		;8e30   ; +0x0B X
	ld (iy+001h),a		;8e33   ; +0x01 X del sprite
	jr L_8E43		;8e36
L_8E38:
	ld a,(iy+00ah)		;8e38   ; +0x0A Y
	sub 006h		;8e3b
	ld (iy+00ah),a		;8e3d   ; +0x0A Y
	ld (iy+000h),a		;8e40   ; +0x00 Y del sprite
L_8E43:
	ld a,002h		;8e43
	jp L_8A88		;8e45
explosion_paso:		; Al cuarto cuadro, si estaba clavada (paso >= 3), sonido 6 y rompe su casilla (b02:8F88)
	cp 004h		;8e48
	jr nz,L_8E61		;8e4a
	ld a,(iy+005h)		;8e4c   ; +0x05 paso (0 nuevo, 1 vuela, 2-3 clavado, 4 sobre otro)
	cp 003h		;8e4f
	jr c,L_8E61		;8e51
	ld a,006h		;8e53
	call 05868h		;8e55   ; pide_sonido: Efecto A
	ld l,(iy+00ch)		;8e58   ; +0x0C casilla clavada (baja)
	ld h,(iy+003h)		;8e5b   ; +0x03 casilla clavada (alta)
	call rompe_casilla		;8e5e   ; rompe_casilla: Quita la casilla HL y rehace los bordes de las de alrededor con el jue
L_8E61:
	inc (iy+006h)		;8e61   ; parpadeo de dibujo 0x74 / 0x78 cada 4 cuadros
	dec (iy+008h)		;8e64   ; +0x08 vida
	jp z,tiro_fuera		;8e67   ; tiro_fuera: El tiro se acaba
	ld a,(iy+008h)		;8e6a   ; +0x08 vida
	and 004h		;8e6d
	add a,074h		;8e6f
	ld (iy+002h),a		;8e71   ; +0x02 dibujo
	ld a,(iy+00ah)		;8e74   ; +0x0A Y
	ld (iy+000h),a		;8e77   ; +0x00 Y del sprite
	ld a,(iy+00bh)		;8e7a   ; +0x0B X
	ld (iy+001h),a		;8e7d   ; +0x01 X del sprite
	ld b,(ix+00bh)		;8e80   ; si el jugador esta a menos de 14 puntos (en X y en Y, contando su altura), muere (0xE61B = 1); la 0x16 no mata
	sub b			;8e83
	cp 0f2h		;8e84
	jr nc,L_8E8D		;8e86
	cp 00eh		;8e88
	jp nc,L_8A52		;8e8a
L_8E8D:
	ld a,(ix+00ah)		;8e8d   ; +0x0A Y de los pies
	sub 010h		;8e90
	ld b,a			;8e92
	ld a,(iy+00ah)		;8e93   ; +0x0A Y
	sub b			;8e96
	cp 0f2h		;8e97
	jr nc,L_8EA0		;8e99
	cp 00eh		;8e9b
	jp nc,L_8A52		;8e9d
L_8EA0:
	ld a,(iy+004h)		;8ea0   ; +0x04 tipo (0x10 + objeto)
	cp 016h		;8ea3
	jp z,L_8A52		;8ea5
	ld a,001h		;8ea8
	ld (0e61bh),a		;8eaa   ; 0xE61B vida perdida o tiempo acabado
	jp L_8A52		;8ead
tiro_rebota:		; Tipo 0x17 (choco con una casilla 0xE0-0xEF): cae en diagonal 8 cuadros y se va
	ld a,(iy+007h)		;8eb0   ; +0x07 direccion (0 izq, 1 der, 2 arriba, 3 abajo)
	and a			;8eb3
	jr nz,L_8EBE		;8eb4
	inc (iy+00ah)		;8eb6   ; +0x0A Y
	inc (iy+00bh)		;8eb9   ; +0x0B X
	jr L_8ED6		;8ebc
L_8EBE:
	cp 001h		;8ebe
	jr nz,L_8ECA		;8ec0
	inc (iy+00ah)		;8ec2   ; +0x0A Y
	dec (iy+00bh)		;8ec5   ; +0x0B X
	jr L_8ED6		;8ec8
L_8ECA:
	cp 002h		;8eca
	jr nz,L_8ED3		;8ecc
	inc (iy+00ah)		;8ece   ; +0x0A Y
	jr L_8ED6		;8ed1
L_8ED3:
	dec (iy+00ah)		;8ed3   ; +0x0A Y
L_8ED6:
	ld a,(iy+00ah)		;8ed6   ; +0x0A Y
	cp 018h		;8ed9
	jp c,tiro_fuera		;8edb   ; tiro_fuera: El tiro se acaba
	cp 0d8h		;8ede
	jp nc,tiro_fuera		;8ee0   ; tiro_fuera: El tiro se acaba
	inc (iy+006h)		;8ee3   ; +0x06 cuadros
	ld a,(iy+006h)		;8ee6   ; +0x06 cuadros
	cp 008h		;8ee9
	jp nc,tiro_fuera		;8eeb   ; tiro_fuera: El tiro se acaba
	ld a,(iy+00bh)		;8eee   ; +0x0B X
	ld (iy+001h),a		;8ef1   ; +0x01 X del sprite
	ld a,(iy+00ah)		;8ef4   ; +0x0A Y
	ld (iy+000h),a		;8ef7   ; +0x00 Y del sprite
	jp L_8A52		;8efa

; ----------------------------------------------------------------------
; ===== Las paredes que se rompen =====
; ----------------------------------------------------------------------
pared_pisada:		; Tiro clavado y pisado (+0x0D): paso 3 -> la pared se agrieta (sus 2 x 2 casillas + 0x10); paso 4 -> se rompe
	ld a,(iy+005h)		;8efd   ; +0x05 paso (0 nuevo, 1 vuela, 2-3 clavado, 4 sobre otro)
	cp 003h		;8f00   ; paso 3: agrietar; 4: romper
	jr nz,pared_rompe		;8f02
	ld a,(iy+00dh)		;8f04   ; +0x0D lo pisan
	and a			;8f07   ; sin pisar, nada
	ret z			;8f08
	ld a,(iy+004h)		;8f09   ; el tipo 0x12 no agrieta
	cp 012h		;8f0c   ; el 0x12 no
	ret z			;8f0e
	ld (iy+00dh),000h		;8f0f   ; +0x0D lo pisan
	inc (iy+005h)		;8f13   ; +0x05 paso (0 nuevo, 1 vuela, 2-3 clavado, 4 sobre otro)
	ld l,(iy+00ch)		;8f16   ; la casilla (+3, +0x0C) y su juego de letras (el bit 7 de la de 0x1000 mas alla)
	ld h,(iy+003h)		;8f19   ; +0x03 casilla clavada (alta)
	push hl			;8f1c   ; la casilla clavada
	ld a,(hl)			;8f1d
	sub 050h		;8f1e   ; el tipo de pared (casilla - 0x50)
	ld b,a			;8f20
	ld de,01000h		;8f21   ; + 2 si el bit 7 de su Y de letras (otro juego)
	add hl,de			;8f24
	ld a,(hl)			;8f25
	and 080h		;8f26
	rlca			;8f28
	rlca			;8f29
	add a,b			;8f2a
	ld b,a			;8f2b
	pop hl			;8f2c
	push hl			;8f2d   ; las cuatro casillas del bloque + 0x10, + 0x11, + 0x12, + 0x13: el dibujo agrietado
	ld a,(hl)			;8f2e   ; las cuatro casillas del bloque, + 0x10: el dibujo agrietado
	add a,010h		;8f2f
	ld (hl),a			;8f31
	inc hl			;8f32   ; la de la derecha + 1
	inc a			;8f33
	ld (hl),a			;8f34
	ld de,0001fh		;8f35
	add hl,de			;8f38
	inc a			;8f39
	ld (hl),a			;8f3a
	inc hl			;8f3b
	inc a			;8f3c
	ld (hl),a			;8f3d
	pop hl			;8f3e
	ld de,0913ch		;8f3f   ; su dibujo de b02:913C, en la pantalla (casilla = 0x340 - (0xCB00 - sitio))
	ld a,b			;8f42
	add a,e			;8f43
	jr nc,L_8F47		;8f44
	inc d			;8f46
L_8F47:
	ld e,a			;8f47   ; el puntero al dibujo agrietado de este tipo
	ld a,(de)			;8f48
	ld c,a			;8f49
	inc de			;8f4a
	ld a,(de)			;8f4b
	ld d,a			;8f4c
	ld e,c			;8f4d
	push de			;8f4e   ; la casilla de la pantalla: 0x340 - (0xCB00 - sitio)
	ex de,hl			;8f4f
	ld hl,0cb00h		;8f50   ; el mapa: la fila de abajo del todo
	and a			;8f53
	sbc hl,de		;8f54
	ex de,hl			;8f56
	ld hl,00340h		;8f57
	and a			;8f5a
	sbc hl,de		;8f5b
	ld a,h			;8f5d   ; sin salirse de los 0x400
	and 003h		;8f5e
	ld h,a			;8f60
	pop de			;8f61
	xor a			;8f62   ; pagina 0
	ld (0e62ch),a		;8f63
	call dibujo_letras		;8f66   ; dibujo_letras: Un dibujo de letras en la casilla HL
	ld a,001h		;8f69   ; sonido 1; Cy = 0: el tiro sigue
	call 05868h		;8f6b   ; pide_sonido: Efecto A
	and a			;8f6e   ; Cy = 0
	ret			;8f6f
pared_rompe:		; Paso 4 y pisado: la pared se rompe (b02:8F88)
	cp 004h		;8f70
	ret nz			;8f72
	ld a,(iy+00dh)		;8f73   ; +0x0D lo pisan
	and a			;8f76
	ret z			;8f77
	ld a,(iy+004h)		;8f78   ; +0x04 tipo (0x10 + objeto)
	cp 012h		;8f7b
	ret z			;8f7d
	ld (iy+00dh),000h		;8f7e   ; +0x0D lo pisan
	ld l,(iy+00ch)		;8f82   ; +0x0C casilla clavada (baja)
	ld h,(iy+003h)		;8f85   ; +0x03 casilla clavada (alta)
rompe_casilla:		; Quita la casilla HL y rehace los bordes de las de alrededor con el juego de la decena de fases (b02:9184; contrarreloj b02:9190)
	push hl			;8f88
	call 050bah		;8f89   ; orden_letras: Copia en 0xE650 la orden de b0
	ld a,(0e019h)		;8f8c   ; 0xE019 fase de bonificacion (contrarreloj)
	and a			;8f8f
	jr z,L_8F97		;8f90
	ld de,09190h		;8f92
	jr L_8FB1		;8f95
L_8F97:
	ld a,(0e010h)		;8f97   ; 0xE010 fase (0-0x33)
	ld c,000h		;8f9a
	ld b,00ah		;8f9c
L_8F9E:
	sub b			;8f9e
	jr c,L_8FA4		;8f9f
	inc c			;8fa1
	jr L_8F9E		;8fa2
L_8FA4:
	ld a,c			;8fa4
	add a,a			;8fa5
	ld hl,09184h		;8fa6
	add a,l			;8fa9   ; HL + A
	jr nc,L_8FAD		;8faa
	inc h			;8fac   ; acarreo
L_8FAD:
	ld l,a			;8fad
	ld e,(hl)			;8fae
	inc hl			;8faf
	ld d,(hl)			;8fb0
L_8FB1:
	ld a,(de)			;8fb1   ; el primer byte del juego: la Y de las letras
	ld (0e032h),a		;8fb2   ; 0xE032 Y de las letras en la pagina 3
	pop hl			;8fb5   ; la casilla de arriba a la izquierda
	push hl			;8fb6   ; guarda la casilla
	inc de			;8fb7
	push de			;8fb8   ; y el juego
	call borde_arriba_izq		;8fb9   ; las nueve casillas del 3 x 3, cada una con su regla (b02:9007 ... b02:90D2)
	pop de			;8fbc
	pop hl			;8fbd
	inc hl			;8fbe   ; la de arriba
	push hl			;8fbf
	push de			;8fc0
	call borde_arriba		;8fc1   ; borde_arriba: Casilla de arriba
	pop de			;8fc4
	pop hl			;8fc5
	inc hl			;8fc6   ; la de arriba a la derecha
	push hl			;8fc7
	push de			;8fc8
	call borde_arriba_der		;8fc9   ; borde_arriba_der: Casilla de arriba a la derecha
	pop de			;8fcc
	pop hl			;8fcd
	ld bc,0001eh		;8fce   ; fila siguiente: 30 mas (la de la izquierda)
	add hl,bc			;8fd1   ; + 30: la fila de abajo, a la izquierda
	push hl			;8fd2
	push de			;8fd3
	call borde_izq		;8fd4   ; borde_izq: Casilla de la izquierda
	pop de			;8fd7
	pop hl			;8fd8
	inc hl			;8fd9   ; la del centro
	push hl			;8fda
	push de			;8fdb
	call borde_centro		;8fdc   ; borde_centro: La del centro
	pop de			;8fdf
	pop hl			;8fe0
	inc hl			;8fe1   ; la de la derecha
	push hl			;8fe2
	push de			;8fe3
	call borde_der		;8fe4   ; borde_der: Casilla de la derecha
	pop de			;8fe7
	pop hl			;8fe8
	ld bc,0001eh		;8fe9   ; fila siguiente: abajo a la izquierda
	add hl,bc			;8fec
	push hl			;8fed
	push de			;8fee
	call borde_abajo_izq		;8fef   ; borde_abajo_izq: Abajo a la izquierda
	pop de			;8ff2
	pop hl			;8ff3
	inc hl			;8ff4   ; abajo
	push hl			;8ff5
	push de			;8ff6
	call borde_abajo		;8ff7   ; borde_abajo: Abajo
	pop de			;8ffa
	pop hl			;8ffb
	inc hl			;8ffc   ; abajo a la derecha
	call borde_abajo_der		;8ffd   ; borde_abajo_der: Abajo a la derecha
	ld a,001h		;9000   ; sonido 1; Cy = 1: el tiro se acaba
	call 05868h		;9002   ; pide_sonido: Efecto A
	scf			;9005   ; Cy = 1
	ret			;9006
borde_arriba_izq:		; Casilla de arriba a la izquierda: el dibujo segun las paredes de alrededor (0, +1, +2 o +3 en el juego)
	push hl			;9007
	push de			;9008
	dec hl			;9009
	ld c,(hl)			;900a
	ld de,0ffe0h		;900b
	add hl,de			;900e
	ld e,(hl)			;900f
	inc hl			;9010
	ld d,(hl)			;9011
	ld a,e			;9012
	cp 050h		;9013   ; pared? (las casillas de 0x50 en adelante)
	jr nc,borde_1		;9015
	ld a,d			;9017
	cp 050h		;9018   ; pared? (las casillas de 0x50 en adelante)
	jr nc,borde_2		;901a
	ld a,c			;901c
	cp 050h		;901d   ; pared? (las casillas de 0x50 en adelante)
	jr nc,borde_3		;901f
	pop de			;9021
pon_borde:		; Pone el dibujo DE en la casilla HL si cambia
	pop hl			;9022
pon_borde_sin_pila:		; (sin la pila)
	ld a,(de)			;9023
	cp (hl)			;9024
	ret z			;9025
	ld (hl),a			;9026
	push hl			;9027
	ld bc,01000h		;9028
	add hl,bc			;902b
	ld a,(0e032h)		;902c   ; 0xE032 Y de las letras en la pagina 3
	ld (hl),a			;902f
	pop hl			;9030
	jp pinta_casilla		;9031   ; pinta_casilla: Pinta la casilla del mapa DE en la pantalla
borde_2:		; Dibujo +2
	ld a,c			;9034
	cp 050h		;9035   ; pared? (las casillas de 0x50 en adelante)
	jr nc,borde_1		;9037
	pop de			;9039
	inc de			;903a
	inc de			;903b
	jr pon_borde		;903c
borde_3:		; Dibujo +3
	pop de			;903e
	inc de			;903f
	inc de			;9040
	inc de			;9041
	jr pon_borde		;9042
borde_1:		; Dibujo +1
	pop de			;9044
	inc de			;9045
	jr pon_borde		;9046
borde_arriba:		; Casilla de arriba (juego + 4)
	push hl			;9048
	ld bc,0ffe0h		;9049   ; la casilla de encima (32 menos)
	add hl,bc			;904c
	ld a,e			;904d   ; el dibujo + 4: los del borde de arriba
	add a,004h		;904e
	jr nc,L_9053		;9050
	inc d			;9052
L_9053:
	ld e,a			;9053
	ld a,(hl)			;9054
	cp 050h		;9055   ; pared? (las casillas de 0x50 en adelante)
	jr c,pon_borde		;9057
	inc de			;9059
	jr pon_borde		;905a
borde_arriba_der:		; Casilla de arriba a la derecha (solo si no es pared ni de las que no se tocan, b02:911C)
	ld a,(hl)			;905c
	cp 050h		;905d   ; pared? (las casillas de 0x50 en adelante)
	ret nc			;905f
	call no_se_toca		;9060   ; no_se_toca: Cy = 1 si la casilla es de la familia
	ret c			;9063
	push hl			;9064
	ld bc,0ffe0h		;9065
	add hl,bc			;9068
	ld c,(hl)			;9069
	dec hl			;906a
	ld b,(hl)			;906b
	ld a,b			;906c
	cp 050h		;906d   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_9077		;906f
	ld a,c			;9071
	cp 050h		;9072   ; pared? (las casillas de 0x50 en adelante)
	jr c,pon_borde		;9074
	inc de			;9076
L_9077:
	inc de			;9077
	jr pon_borde		;9078
borde_izq:		; Casilla de la izquierda
	push hl			;907a
	ld a,e			;907b
	add a,004h		;907c
	jr nc,L_9081		;907e
	inc d			;9080
L_9081:
	ld e,a			;9081
	dec hl			;9082
	ld a,(hl)			;9083
	cp 050h		;9084   ; pared? (las casillas de 0x50 en adelante)
	jr c,pon_borde		;9086
	inc de			;9088
	jr pon_borde		;9089
borde_centro:		; La del centro
	jr pon_borde_sin_pila		;908b
borde_der:		; Casilla de la derecha
	ld a,(hl)			;908d
	cp 050h		;908e   ; pared? (las casillas de 0x50 en adelante)
	ret nc			;9090
	call no_se_toca		;9091   ; no_se_toca: Cy = 1 si la casilla es de la familia
	ret c			;9094
	ld a,e			;9095
	add a,004h		;9096
	jr nc,L_909B		;9098
	inc d			;909a
L_909B:
	ld e,a			;909b
	jr pon_borde_sin_pila		;909c
borde_abajo_izq:		; Abajo a la izquierda
	ld a,(hl)			;909e
	cp 050h		;909f   ; pared? (las casillas de 0x50 en adelante)
	ret nc			;90a1
	call no_se_toca		;90a2   ; no_se_toca: Cy = 1 si la casilla es de la familia
	ret c			;90a5
	push hl			;90a6
	dec hl			;90a7
	ld a,(hl)			;90a8
	ld bc,0ffe0h		;90a9
	add hl,bc			;90ac
	ld b,(hl)			;90ad
	ld c,a			;90ae
	ld a,b			;90af
	cp 050h		;90b0   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_90BC		;90b2
	ld a,c			;90b4
	cp 050h		;90b5   ; pared? (las casillas de 0x50 en adelante)
	jp c,pon_borde		;90b7   ; pon_borde: Pone el dibujo DE en la casilla HL si cambia
	inc de			;90ba
	inc de			;90bb
L_90BC:
	inc de			;90bc
	jp pon_borde		;90bd   ; pon_borde: Pone el dibujo DE en la casilla HL si cambia
borde_abajo:		; Abajo
	ld a,(hl)			;90c0
	cp 050h		;90c1   ; pared? (las casillas de 0x50 en adelante)
	ret nc			;90c3
	call no_se_toca		;90c4   ; no_se_toca: Cy = 1 si la casilla es de la familia
	ret c			;90c7
	ld a,e			;90c8
	add a,004h		;90c9
	jr nc,L_90CE		;90cb
	inc d			;90cd
L_90CE:
	ld e,a			;90ce
	jp pon_borde_sin_pila		;90cf   ; pon_borde_sin_pila
borde_abajo_der:		; Abajo a la derecha
	ld a,(hl)			;90d2
	cp 050h		;90d3   ; pared? (las casillas de 0x50 en adelante)
	ret nc			;90d5
	call no_se_toca		;90d6   ; no_se_toca: Cy = 1 si la casilla es de la familia
	ret c			;90d9
	push hl			;90da
	dec hl			;90db
	ld a,(hl)			;90dc
	ld bc,0ffe1h		;90dd
	add hl,bc			;90e0
	ld c,(hl)			;90e1
	ld b,a			;90e2
	cp 050h		;90e3   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_90F4		;90e5
	ld a,c			;90e7
	cp 050h		;90e8   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_90EF		;90ea
	jp pon_borde		;90ec   ; pon_borde: Pone el dibujo DE en la casilla HL si cambia
L_90EF:
	inc de			;90ef
	inc de			;90f0
	jp pon_borde		;90f1   ; pon_borde: Pone el dibujo DE en la casilla HL si cambia
L_90F4:
	ld a,c			;90f4
	cp 050h		;90f5   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_90FF		;90f7
	inc de			;90f9
	inc de			;90fa
	inc de			;90fb
	jp pon_borde		;90fc   ; pon_borde: Pone el dibujo DE en la casilla HL si cambia
L_90FF:
	inc de			;90ff
	jp pon_borde		;9100   ; pon_borde: Pone el dibujo DE en la casilla HL si cambia
pinta_casilla:		; Pinta la casilla del mapa DE en la pantalla (b0:50D5), con la Y de letras de 0xE032 guardada 0x1000 mas alla
	ld a,(de)			;9103
	ld b,a			;9104
	ex de,hl			;9105
	ld hl,0cb00h		;9106   ; el mapa: la fila de abajo del todo
	and a			;9109
	sbc hl,de		;910a
	ex de,hl			;910c
	ld hl,00340h		;910d
	and a			;9110
	sbc hl,de		;9111
	ld a,h			;9113
	and 003h		;9114
	ld h,a			;9116
	ld a,b			;9117
	call 050d5h		;9118   ; letra: La letra A en la casilla HL
	ret			;911b
no_se_toca:		; Cy = 1 si la casilla es de la familia (nibble alto) que esta tanda de musica deja quieta (b02:9136)
	push hl			;911c
	push af			;911d
	ld a,(0e012h)		;911e   ; 0xE012 tanda de musica de la fase
	ld hl,09136h		;9121
	add a,l			;9124   ; HL + A
	jr nc,L_9128		;9125
	inc h			;9127   ; acarreo
L_9128:
	ld l,a			;9128
	ld b,(hl)			;9129
	pop af			;912a
	and 0f0h		;912b
	cp b			;912d
	jr z,L_9133		;912e
	pop hl			;9130
	and a			;9131   ; Cy = 0
	ret			;9132
L_9133:
	pop hl			;9133
	scf			;9134   ; Cy = 1
	ret			;9135

; ----------------------------------------------------------------------
; DATOS familia_quieta: La familia de casillas quieta de cada tanda (6)
;   0x9136..0x913c  (6 bytes)
DATA_familia_quieta:
	defb 020h,030h,040h,020h,030h,040h	; 9136

; ----------------------------------------------------------------------
; DATOS dibujos_grieta: Punteros a los dibujos 2 x 2 de las paredes agrietadas
;   (por tipo de pared)
;   0x913c..0x9184  (72 bytes)
DATA_dibujos_grieta:
	defw 0914ch	; 913c
	defw 09153h	; 913e
	defw 0915ah	; 9140
	defw 09161h	; 9142
	defw 09168h	; 9144
	defw 0916fh	; 9146
	defw 09176h	; 9148
	defw 0917dh	; 914a
	defw 00241h	; 914c
	defw 06002h	; 914e
	defw 06261h	; 9150
	defw 08163h	; 9152
	defw 00202h	; 9154
	defw 06160h	; 9156
	defw 06362h	; 9158
	defw 00241h	; 915a
	defw 06402h	; 915c
	defw 06665h	; 915e
	defw 08167h	; 9160  -> curva_a_7
	defw 00202h	; 9162
	defw 06564h	; 9164
	defw 06766h	; 9166
	defw 00241h	; 9168
	defw 06802h	; 916a
	defw 06a69h	; 916c
	defw 0816bh	; 916e
	defw 00202h	; 9170
	defw 06968h	; 9172
	defw 06b6ah	; 9174
	defw 00241h	; 9176
	defw 06c02h	; 9178
	defw 06e6dh	; 917a
	defw 0816fh	; 917c
	defw 00202h	; 917e
	defw 06d6ch	; 9180
	defw 06f6eh	; 9182

; ----------------------------------------------------------------------
; DATOS juegos_borde: Los juegos de bordes de cada decena de fases (punteros)
;   0x9184..0x9190  (12 bytes)
DATA_juegos_borde:
	defw 09197h	; 9184
	defw 0919eh	; 9186
	defw 091a5h	; 9188
	defw 091ach	; 918a
	defw 091b3h	; 918c
	defw 09190h	; 918e  -> DATA_juego_borde_datos

; ----------------------------------------------------------------------
; DATOS juego_borde_datos: Los juegos: Y de letras y los dibujos de cada borde
;   0x9190..0x91ba  (42 bytes)
DATA_juego_borde_datos:
	defb 080h,014h,018h,017h,01dh,015h,019h,040h,002h,006h,003h,007h,002h,006h,040h,00ah	; 9190  .......@......@.
	defb 00fh,00eh,00bh,00ah,00fh,080h,007h,003h,002h,006h,007h,003h,080h,012h,01ah,01eh	; 91a0  ................
	defb 01fh,013h,01bh,080h,00ah,00eh,00bh,00fh,00ah,00eh	; 91b0  ..........

; ======================================================================
; CODIGO 0x91ba..0x977e  (1476 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== Dibujos hechos de letras =====
; ----------------------------------------------------------------------
dibuja_guion:		; Dibuja un guion de piezas (DE) hasta 0xFF; 0xFE nn nn: llama a otro guion
	ld a,(de)			;91ba
	inc de			;91bb
	cp 0ffh		;91bc
	ret z			;91be
	cp 0feh		;91bf
	jr z,guion_llamada		;91c1
	call pieza		;91c3   ; pieza: Una pieza
	jr dibuja_guion		;91c6
guion_llamada:		; El guion de la direccion que sigue, y vuelve
	ld a,(de)			;91c8   ; el puntero al guion llamado
	inc de			;91c9
	ld l,a			;91ca
	ld a,(de)			;91cb
	inc de			;91cc
	ld h,a			;91cd
	push de			;91ce   ; guarda donde sigue este
	ex de,hl			;91cf
L_91D0:
	ld a,(de)			;91d0
	inc de			;91d1
	cp 0ffh		;91d2
	jr z,L_91DB		;91d4
	call pieza		;91d6   ; pieza: Una pieza
	jr L_91D0		;91d9
L_91DB:
	pop de			;91db
	jr dibuja_guion		;91dc
pieza:		; Una pieza: fila (A, con el bit 7 = repetida en mosaico) y columna; el dibujo de DE; la repite filas x columnas
	cp 080h		;91de
	jr c,pieza_simple		;91e0
	sub 080h		;91e2   ; repetida: fila, sitio en el mapa (b02:92FA), dibujo, veces en alto y en ancho
	call sitio_en_mapa		;91e4   ; sitio_en_mapa: HL = 0xC000 + fila A * 32 + columna
	ld (0e631h),hl		;91e7   ; 0xE631 pieza: sitio de la fila
	ld a,(de)			;91ea
	inc de			;91eb
	ld l,a			;91ec
	ld a,(de)			;91ed
	inc de			;91ee
	ld h,a			;91ef
	ld (0e623h),de		;91f0   ; 0xE623 donde sigue el guion
	ex de,hl			;91f4
	ld a,(de)			;91f5   ; bit 0 del primer byte: letras normales (b0:50BA) o las de 0x98 (b0:50CC)
	push de			;91f6
	and 001h		;91f7
	and a			;91f9
	jr nz,L_9201		;91fa
	call 050cch		;91fc   ; orden_letras_98: La misma con la Y de origen 0x98
	jr L_9204		;91ff
L_9201:
	call 050bah		;9201   ; orden_letras: Copia en 0xE650 la orden de b0
L_9204:
	pop de			;9204
	ld a,(de)			;9205
	inc de			;9206
	and 0f0h		;9207
	ld (0e032h),a		;9209   ; 0xE032 Y de las letras en la pagina 3
	ld a,(de)			;920c
	inc de			;920d
	ld (0e621h),a		;920e   ; 0xE621 pieza: filas que quedan
	ld (0e625h),a		;9211   ; 0xE625 alto del dibujo
	ld (0e635h),a		;9214   ; 0xE635 filas del dibujo que quedan
	ld a,(de)			;9217
	inc de			;9218
	ld (0e622h),a		;9219   ; 0xE622 pieza: columnas
	ld (0e626h),a		;921c   ; 0xE626 ancho del dibujo
	ld (0e627h),de		;921f   ; 0xE627 principio del dibujo
	ld (0e633h),de		;9223   ; 0xE633 fila del dibujo
	jp pieza_filas		;9227   ; pieza_filas: Fila a fila
pieza_simple:		; Pieza de una vez: alto, ancho y el dibujo
	call sitio_en_mapa		;922a   ; sitio_en_mapa: HL = 0xC000 + fila A * 32 + columna
	ld (0e631h),hl		;922d   ; 0xE631 pieza: sitio de la fila
	ld a,(de)			;9230
	inc de			;9231
	ld (0e621h),a		;9232   ; 0xE621 pieza: filas que quedan
	ld a,(de)			;9235
	inc de			;9236
	ld (0e622h),a		;9237   ; 0xE622 pieza: columnas
	ld a,(de)			;923a
	inc de			;923b
	ld l,a			;923c
	ld a,(de)			;923d
	inc de			;923e
	ld (0e623h),de		;923f   ; 0xE623 donde sigue el guion
	ld h,a			;9243
	ex de,hl			;9244
	ld a,(de)			;9245
	push de			;9246
	and 001h		;9247
	and a			;9249
	jr nz,L_9251		;924a
	call 050cch		;924c   ; orden_letras_98: La misma con la Y de origen 0x98
	jr L_9254		;924f
L_9251:
	call 050bah		;9251   ; orden_letras: Copia en 0xE650 la orden de b0
L_9254:
	pop de			;9254
	ld a,(de)			;9255
	inc de			;9256
	and 0f0h		;9257
	ld (0e032h),a		;9259   ; 0xE032 Y de las letras en la pagina 3
	ld a,(de)			;925c
	inc de			;925d
	ld (0e625h),a		;925e   ; 0xE625 alto del dibujo
	ld (0e635h),a		;9261   ; 0xE635 filas del dibujo que quedan
	ld a,(de)			;9264
	inc de			;9265
	ld (0e626h),a		;9266   ; 0xE626 ancho del dibujo
	ld (0e627h),de		;9269   ; 0xE627 principio del dibujo
	ld (0e633h),de		;926d   ; 0xE633 fila del dibujo
pieza_filas:		; Fila a fila: las letras del dibujo (0 = hueco) en la pantalla y en el mapa
	ld hl,(0e631h)		;9271   ; 0xE631 pieza: sitio de la fila
	ld a,(0e622h)		;9274   ; 0xE622 pieza: columnas
	ld b,a			;9277
L_9278:
	ld de,(0e633h)		;9278   ; 0xE633 fila del dibujo
	ld a,(0e626h)		;927c   ; 0xE626 ancho del dibujo
	ld c,a			;927f
L_9280:
	ld a,(de)			;9280   ; 0: hueco, no se pinta
	and a			;9281
	jr z,L_9291		;9282
	push hl			;9284
	push de			;9285
	push bc			;9286
	ld hl,(0e637h)		;9287   ; la casilla de la pantalla
	ld a,(de)			;928a
	call 050d5h		;928b   ; letra: La letra A en la casilla HL
	pop bc			;928e   ; vuelve
	pop de			;928f
	pop hl			;9290
L_9291:
	inc de			;9291   ; letra siguiente del dibujo y casilla siguiente
	inc hl			;9292
	push hl			;9293
	ld hl,(0e637h)		;9294   ; 0xE637 casilla
	inc hl			;9297
	ld (0e637h),hl		;9298   ; 0xE637 casilla
	pop hl			;929b
	dec b			;929c   ; quedan columnas?
	jr z,pieza_otra_vez		;929d
	dec c			;929f   ; mas del dibujo en esta fila?
	jr nz,L_9280		;92a0
	ld de,(0e627h)		;92a2   ; 0xE627 principio del dibujo
	jr L_9278		;92a6
pieza_otra_vez:		; Repite el mosaico en ancho o en alto
	ld a,(0e621h)		;92a8   ; 0xE621 pieza: filas que quedan
	dec a			;92ab
	ld (0e621h),a		;92ac   ; 0xE621 pieza: filas que quedan
	and a			;92af
	jr nz,L_92B7		;92b0
	ld de,(0e623h)		;92b2   ; 0xE623 donde sigue el guion
	ret			;92b6
L_92B7:
	dec c			;92b7
	jr z,L_92BD		;92b8
	inc de			;92ba
	jr L_92B7		;92bb
L_92BD:
	ld (0e633h),de		;92bd   ; donde sigue el dibujo
	ld a,(0e635h)		;92c1   ; filas de la repeticion
	dec a			;92c4
	ld (0e635h),a		;92c5   ; 0xE635 filas del dibujo que quedan
	and a			;92c8   ; acabadas: vuelve a empezar el dibujo
	jr z,L_92E9		;92c9
L_92CB:
	ld hl,(0e631h)		;92cb   ; fila siguiente: 32 casillas mas en el mapa...
	push de			;92ce
	ld de,00020h		;92cf
	add hl,de			;92d2
	pop de			;92d3
	ld (0e631h),hl		;92d4   ; 0xE631 pieza: sitio de la fila
	ld hl,(0e639h)		;92d7   ; ...y en la pantalla
	push de			;92da
	ld de,00020h		;92db
	add hl,de			;92de
	pop de			;92df
	ld (0e639h),hl		;92e0   ; 0xE639 casilla de la fila
	ld (0e637h),hl		;92e3   ; 0xE637 casilla
	jp pieza_filas		;92e6   ; pieza_filas: Fila a fila
L_92E9:
	ld a,(0e625h)		;92e9   ; 0xE625 alto del dibujo
	ld (0e635h),a		;92ec   ; 0xE635 filas del dibujo que quedan
	ld de,(0e627h)		;92ef   ; 0xE627 principio del dibujo
	ld (0e633h),de		;92f3   ; 0xE633 fila del dibujo
	jp L_92CB		;92f7
sitio_en_mapa:		; HL = 0xC000 + fila A * 32 + columna (DE); y su casilla en pantalla en 0xE637/0xE639 (con la pagina 0xE62C)
	ld hl,0c000h		;92fa   ; el mapa empieza en 0xC000
	and a			;92fd
	ld c,a			;92fe   ; A filas x 32
	jr z,L_930A		;92ff
	ld b,a			;9301
	push de			;9302
	ld de,00020h		;9303
L_9306:
	add hl,de			;9306
	djnz L_9306		;9307
	pop de			;9309
L_930A:
	ld a,(de)			;930a
	inc de			;930b
	ld b,a			;930c
	add a,l			;930d   ; HL + A
	jr nc,L_9311		;930e
	inc h			;9310   ; acarreo
L_9311:
	ld l,a			;9311   ; + la columna
	push hl			;9312
	ld hl,00000h		;9313   ; la casilla de pantalla: la pagina (0xE62C) en H
	ld a,(0e62ch)		;9316   ; 0xE62C pagina de la pantalla
	add a,h			;9319
	ld h,a			;931a
	ld a,c			;931b   ; + filas x 32
	and a			;931c
	jr z,L_932A		;931d
	ld c,b			;931f
	ld b,a			;9320
	push de			;9321
	ld de,00020h		;9322
L_9325:
	add hl,de			;9325
	djnz L_9325		;9326
	pop de			;9328
	ld b,c			;9329
L_932A:
	ld a,l			;932a
	add a,b			;932b
	jr nc,L_932F		;932c
	inc h			;932e
L_932F:
	ld l,a			;932f
	ld (0e639h),hl		;9330   ; 0xE639 casilla de la fila
	ld (0e637h),hl		;9333   ; 0xE637 casilla
	pop hl			;9336
	ret			;9337
dibujo_letras:		; Un dibujo de letras en la casilla HL: byte de cabecera (Y de las letras y juego), alto, ancho y las letras (0 = hueco)
	ld a,(0e62ch)		;9338   ; 0xE62C pagina de la pantalla
	ld b,a			;933b
	ld a,h			;933c   ; la pagina (0xE62C) en H; 0xE62E sus bits
	add a,b			;933d
	and 00fh		;933e
	ld h,a			;9340
	and 00ch		;9341
	ld (0e62eh),a		;9343   ; 0xE62E bits de la pagina
	ld a,(de)			;9346
	and 0f0h		;9347
	ld (0e032h),a		;9349   ; 0xE032 Y de las letras en la pagina 3
	ld a,(de)			;934c
	inc de			;934d
	and 00fh		;934e
	jr nz,L_9357		;9350
	call 050cch		;9352   ; orden_letras_98: La misma con la Y de origen 0x98
	jr L_935A		;9355
L_9357:
	call 050bah		;9357   ; orden_letras: Copia en 0xE650 la orden de b0
L_935A:
	ld a,(de)			;935a
	inc de			;935b
	ld b,a			;935c
	ld a,(de)			;935d
	inc de			;935e
	ld (0e621h),a		;935f   ; 0xE621 ancho del dibujo
L_9362:
	ld a,(0e621h)		;9362   ; una fila de letras
	ld c,a			;9365
	push hl			;9366
L_9367:
	ld a,(de)			;9367
	and a			;9368
	jr z,L_9372		;9369
	push hl			;936b
	push de			;936c
	call 050d5h		;936d   ; letra: La letra A en la casilla HL
	pop de			;9370
	pop hl			;9371
L_9372:
	inc de			;9372   ; letra y casilla siguientes
	inc hl			;9373
	dec c			;9374   ; el ancho
	jr nz,L_9367		;9375
	pop hl			;9377
	push de			;9378   ; fila siguiente (32 casillas)
	ld de,00020h		;9379   ; fila siguiente (32 casillas)
	add hl,de			;937c
	ld a,h			;937d   ; sin salirse de los 0x400 de la pantalla
	and 003h		;937e
	ld h,a			;9380
	ld a,(0e62eh)		;9381   ; con la pagina de 0xE62E
	or h			;9384
	ld h,a			;9385
	pop de			;9386
	djnz L_9362		;9387
	ret			;9389
tabla_byte_e012:		; Sin llamar: A = 0xE012 y sigue en tabla_byte
	ld a,(0e012h)		;938a   ; 0xE012 tanda de musica de la fase
tabla_byte:		; A = (HL + A)
	add a,l			;938d   ; HL + A
	jr nc,L_9391		;938e
	inc h			;9390   ; acarreo
L_9391:
	ld l,a			;9391
	ld a,(hl)			;9392
	ret			;9393
tabla_palabra_e015:		; Sin llamar: A = 0xE015 y sigue en tabla_palabra
	ld a,(0e015h)		;9394   ; 0xE015 tramo del mapa (3 abajo ... 0 arriba)
tabla_palabra:		; DE = palabra A de la tabla HL
	add a,a			;9397   ; x2: palabras
	add a,l			;9398   ; HL + A
	jr nc,L_939C		;9399
	inc h			;939b
L_939C:
	ld l,a			;939c
	ld e,(hl)			;939d
	inc hl			;939e
	ld d,(hl)			;939f
	ret			;93a0

; ----------------------------------------------------------------------
; ===== El tablero =====
; ----------------------------------------------------------------------
prepara_tablero:		; Borra el estado del tablero, pone la fila de suelo (0x32) en 0xCB00 y construye las 29 filas de abajo
	ld hl,0e03eh		;93a1
	ld b,024h		;93a4
L_93A6:
	ld (hl),000h		;93a6
	inc hl			;93a8
	djnz L_93A6		;93a9
	ld hl,0cb00h		;93ab   ; el mapa: la fila de abajo del todo
	ld de,01000h		;93ae
	ld b,020h		;93b1
L_93B3:
	ld (hl),032h		;93b3
	push hl			;93b5
	add hl,de			;93b6
	ld (hl),000h		;93b7
	pop hl			;93b9
	inc hl			;93ba
	djnz L_93B3		;93bb
	call mapa_de_fase		;93bd   ; b02:93F8: el mapa de la fase
	ld hl,00340h		;93c0   ; 0xE045 casilla de pantalla, 0xE047 sitio en el mapa: lo que va saliendo por arriba
	ld (0e045h),hl		;93c3   ; 0xE045 casilla de pantalla de arriba
	ld hl,0cb00h		;93c6   ; el mapa: la fila de abajo del todo
	ld (0e047h),hl		;93c9   ; 0xE047 sitio en el mapa de arriba
	xor a			;93cc
	ld (0e041h),a		;93cd   ; 0xE041 la pantalla ha subido (0) o bajado (1)
	ld b,01dh		;93d0   ; 29 filas de 8 lineas: b02:95EB las va pintando
L_93D2:
	ld c,008h		;93d2
L_93D4:
	push bc			;93d4
	call pinta_fila		;93d5   ; pinta_fila: Cada cuadro de scroll pinta una de las 8 tiras de la fila de casillas
	pop bc			;93d8
	dec c			;93d9
	jr nz,L_93D4		;93da
	xor a			;93dc
	ld (0e033h),a		;93dd   ; 0xE033 tira de la fila que entra (0-8)
	djnz L_93D2		;93e0
	ld hl,00380h		;93e2   ; 0xE04B / 0xE04D: lo que va saliendo por abajo
	ld (0e04bh),hl		;93e5   ; 0xE04B casilla de pantalla de abajo
	ld hl,0cb40h		;93e8
	ld (0e04dh),hl		;93eb   ; 0xE04D sitio en el mapa de abajo
	xor a			;93ee
	ld (0e042h),a		;93ef   ; 0xE042 filas de scroll
	ld a,009h		;93f2
	ld (0e033h),a		;93f4   ; 0xE033 tira de la fila que entra (0-8)
	ret			;93f7
mapa_de_fase:		; Monta el mapa de la fase en 0xC000: el banco de su decena (0x10-0x13, 0x17; bonificacion y fase 0x32 el 1) y hasta cuatro tramos de 22 filas
	ld a,(0e019h)		;93f8   ; 0xE019 fase de bonificacion (contrarreloj)
	and a			;93fb
	jr nz,contrarreloj_mapa		;93fc
	ld c,000h		;93fe   ; fase 0x33: como la 0x31; fase 0x32: banco 1, la 0x0B
	ld a,(0e010h)		;9400   ; 0xE010 fase (0-0x33)
	cp 033h		;9403
	jr z,fase_33		;9405
	cp 032h		;9407
	jr nz,decena		;9409
	ld b,00bh		;940b
	ld a,001h		;940d
	jr L_942C		;940f
fase_33:		; La 0x33 usa los datos de la 0x31
	ld a,031h		;9411
decena:		; Decena (C) y fase dentro de ella (B)
	cp 00ah		;9413
	jr c,decena_banco		;9415
	sub 00ah		;9417
	inc c			;9419
	jr decena		;941a
contrarreloj_mapa:		; Fase de bonificacion: banco 1 (A = 1 se queda por debajo de 8), la del numero que se eligio - 1
	dec a			;941c
	ld b,a			;941d
	ld a,001h		;941e
	jr L_942C		;9420
decena_banco:		; Banco = 8 + decena (la quinta, 7 + 8), y de 8 en adelante + 8: 0x10, 0x11, 0x12, 0x13, 0x17 (el 1 se queda)
	ld b,a			;9422
	ld a,c			;9423
	cp 004h		;9424
	jr nz,L_942A		;9426
	ld a,007h		;9428
L_942A:
	add a,008h		;942a
L_942C:
	cp 008h		;942c
	jr c,L_9432		;942e
	add a,008h		;9430
L_9432:
	ld (0e01ch),a		;9432   ; 0xE01C banco puesto en 0x6000
	ld (06800h),a		;9435   ; mapper: ventana 0x6000
	ld a,b			;9438   ; en 0x6080 cuatro bytes por fase: los tramos (0 = no hay mas)
	ld hl,06080h		;9439
	add a,a			;943c
	add a,a			;943d
	call tabla_byte		;943e   ; tabla_byte: A =
	ld b,004h		;9441
L_9443:
	ld a,b			;9443   ; 0xE015: el tramo (3 abajo del todo ... 0 arriba)
	dec a			;9444
	ld (0e015h),a		;9445   ; 0xE015 tramo del mapa (3 abajo ... 0 arriba)
	ld a,(hl)			;9448
	push bc			;9449
	push hl			;944a
	call tramo		;944b   ; tramo: Un tramo
	pop hl			;944e
	pop bc			;944f
	inc hl			;9450
	ld a,(hl)			;9451
	and a			;9452
	jr z,mapa_alto		;9453
	djnz L_9443		;9455
mapa_alto:		; La fila mas alta: 0xE04F = (3 - tramos de mas) * 22; encima, una fila de techo 0x32
	ld hl,0c000h		;9457
	ld a,(0e015h)		;945a   ; 0xE015 tramo del mapa (3 abajo ... 0 arriba)
	and a			;945d
	ld c,a			;945e
	jr z,L_9468		;945f
	ld de,002c0h		;9461
	ld b,a			;9464
L_9465:
	add hl,de			;9465
	djnz L_9465		;9466
L_9468:
	ld a,003h		;9468   ; 3 - tramos: las filas que sobran por arriba
	sub c			;946a
	jr z,L_9474		;946b
	ld b,a			;946d
	ld c,016h		;946e   ; 22 filas cada tramo
	xor a			;9470
L_9471:
	add a,c			;9471
	djnz L_9471		;9472
L_9474:
	ld (0e04fh),a		;9474   ; 0xE04F fila de arriba del todo del tablero
	ld a,(0e015h)		;9477   ; 0xE015 tramo del mapa (3 abajo ... 0 arriba)
	and a			;947a
	ret z			;947b
	ld de,000c0h		;947c
	sbc hl,de		;947f
	ld b,0c0h		;9481
	ld de,01000h		;9483
L_9486:
	ld (hl),032h		;9486   ; casilla de techo
	push hl			;9488
	add hl,de			;9489   ; y su Y de letras a 0 (0x1000 mas alla)
	ld (hl),000h		;948a
	pop hl			;948c
	inc hl			;948d   ; las 0xC0
	djnz L_9486		;948e
	ret			;9490
tramo:		; Un tramo: el guion de piezas de 0x6000 + 2 * A, en 0xC000 + 0x2C0 * tramo
	ld hl,06000h		;9491
	call tabla_palabra		;9494   ; tabla_palabra: DE = palabra A de la tabla HL
	push de			;9497
	ld hl,0c000h		;9498
	ld a,(0e015h)		;949b   ; 0xE015 tramo del mapa (3 abajo ... 0 arriba)
	ld de,002c0h		;949e
	and a			;94a1
	jr z,L_94A8		;94a2
	ld b,a			;94a4
L_94A5:
	add hl,de			;94a5
	djnz L_94A5		;94a6
L_94A8:
	ld (0e049h),hl		;94a8   ; 0xE049 sitio del tramo en el mapa
	pop de			;94ab
tramo_guion:		; Piezas hasta 0xFF; 0xFE nn nn llama a otro guion
	ld a,(de)			;94ac
	inc de			;94ad
	cp 0ffh		;94ae
	jp z,objetos_de_fase		;94b0   ; objetos_de_fase: Tras el guion del tramo
	cp 0feh		;94b3
	jr z,L_94BC		;94b5
	call tramo_pieza		;94b7   ; tramo_pieza: Una pieza del tramo
	jr tramo_guion		;94ba
L_94BC:
	ld a,(de)			;94bc   ; el puntero al guion llamado
	inc de			;94bd
	ld l,a			;94be
	ld a,(de)			;94bf
	inc de			;94c0
	ld h,a			;94c1
	push de			;94c2   ; guarda donde sigue este
	ex de,hl			;94c3
tramo_sub:		; El guion llamado
	ld a,(de)			;94c4
	inc de			;94c5
	cp 0ffh		;94c6
	jr z,L_94CF		;94c8
	call tramo_pieza		;94ca   ; tramo_pieza: Una pieza del tramo
	jr tramo_sub		;94cd
L_94CF:
	pop de			;94cf
	jr tramo_guion		;94d0
tramo_pieza:		; Una pieza del tramo (como b02:91DE, pero solo en el mapa: casilla y Y de letras 0x1000 mas alla)
	cp 080h		;94d2
	jr c,tramo_pieza_simple		;94d4
	sub 080h		;94d6
	call sitio_en_tramo		;94d8   ; sitio_en_tramo: HL = 0xE049 + fila * 32 + columna
	ld (0e631h),hl		;94db   ; 0xE631 pieza: sitio de la fila
	ld a,(de)			;94de
	inc de			;94df
	ld l,a			;94e0
	ld a,(de)			;94e1
	inc de			;94e2
	ld h,a			;94e3
	ld (0e623h),de		;94e4   ; 0xE623 donde sigue el guion
	ex de,hl			;94e8
	ld a,(de)			;94e9
	ld (0e032h),a		;94ea   ; 0xE032 Y de las letras en la pagina 3
	inc de			;94ed
	ld a,(de)			;94ee
	inc de			;94ef
	ld (0e621h),a		;94f0   ; 0xE621 pieza: filas que quedan
	ld (0e625h),a		;94f3   ; 0xE625 alto del dibujo
	ld (0e635h),a		;94f6   ; 0xE635 filas del dibujo que quedan
	ld a,(de)			;94f9
	inc de			;94fa
	ld (0e622h),a		;94fb   ; 0xE622 pieza: columnas
	ld (0e626h),a		;94fe   ; 0xE626 ancho del dibujo
	ld (0e627h),de		;9501   ; 0xE627 principio del dibujo
	ld (0e633h),de		;9505   ; 0xE633 fila del dibujo
	jp tramo_filas		;9509   ; tramo_filas: Fila a fila
tramo_pieza_simple:		; Pieza de una vez
	call sitio_en_tramo		;950c   ; sitio_en_tramo: HL = 0xE049 + fila * 32 + columna
	ld (0e631h),hl		;950f   ; 0xE631 pieza: sitio de la fila
	ld a,(de)			;9512
	inc de			;9513
	ld (0e621h),a		;9514   ; 0xE621 pieza: filas que quedan
	ld a,(de)			;9517
	inc de			;9518
	ld (0e622h),a		;9519   ; 0xE622 pieza: columnas
	ld a,(de)			;951c
	inc de			;951d
	ld l,a			;951e
	ld a,(de)			;951f
	inc de			;9520
	ld (0e623h),de		;9521   ; 0xE623 donde sigue el guion
	ld h,a			;9525
	ex de,hl			;9526
	ld a,(de)			;9527
	inc de			;9528
	ld (0e032h),a		;9529   ; 0xE032 Y de las letras en la pagina 3
	ld a,(de)			;952c
	inc de			;952d
	ld (0e625h),a		;952e   ; 0xE625 alto del dibujo
	ld (0e635h),a		;9531   ; 0xE635 filas del dibujo que quedan
	ld a,(de)			;9534
	inc de			;9535
	ld (0e626h),a		;9536   ; 0xE626 ancho del dibujo
	ld (0e627h),de		;9539   ; 0xE627 principio del dibujo
	ld (0e633h),de		;953d   ; 0xE633 fila del dibujo
tramo_filas:		; Fila a fila
	ld hl,(0e631h)		;9541   ; 0xE631 pieza: sitio de la fila
	ld a,(0e622h)		;9544   ; 0xE622 pieza: columnas
	ld b,a			;9547
L_9548:
	ld de,(0e633h)		;9548   ; 0xE633 fila del dibujo
	ld a,(0e626h)		;954c   ; 0xE626 ancho del dibujo
	ld c,a			;954f
L_9550:
	ld a,(de)			;9550   ; 0: hueco
	and a			;9551
	jr z,L_9563		;9552
	ld hl,(0e637h)		;9554   ; la letra al mapa
	ld a,(de)			;9557
	ld (hl),a			;9558
	push hl			;9559
	ld a,h			;955a   ; y su Y de letras 0x1000 mas alla
	add a,010h		;955b
	ld h,a			;955d
	ld a,(0e032h)		;955e   ; 0xE032 Y de las letras en la pagina 3
	ld (hl),a			;9561
	pop hl			;9562
L_9563:
	inc de			;9563   ; siguiente
	inc hl			;9564
	push hl			;9565
	ld hl,(0e637h)		;9566   ; 0xE637 casilla
	inc hl			;9569
	ld (0e637h),hl		;956a   ; 0xE637 casilla
	pop hl			;956d
	dec b			;956e   ; quedan columnas?
	jr z,tramo_repite		;956f
	dec c			;9571   ; mas del dibujo en esta fila?
	jr nz,L_9550		;9572
	ld de,(0e627h)		;9574   ; 0xE627 principio del dibujo
	jr L_9548		;9578
tramo_repite:		; Repite el mosaico
	ld a,(0e621h)		;957a   ; 0xE621 pieza: filas que quedan
	dec a			;957d
	ld (0e621h),a		;957e   ; 0xE621 pieza: filas que quedan
	and a			;9581
	jr nz,L_9589		;9582
	ld de,(0e623h)		;9584   ; 0xE623 donde sigue el guion
	ret			;9588
L_9589:
	dec c			;9589
	jr z,L_958F		;958a
	inc de			;958c
	jr L_9589		;958d
L_958F:
	ld (0e633h),de		;958f   ; donde sigue
	ld a,(0e635h)		;9593   ; filas de la repeticion
	dec a			;9596
	ld (0e635h),a		;9597   ; 0xE635 filas del dibujo que quedan
	and a			;959a   ; acabadas: el dibujo otra vez
	jr z,L_95BB		;959b
L_959D:
	ld hl,(0e631h)		;959d   ; fila siguiente en el mapa...
	push de			;95a0
	ld de,00020h		;95a1
	add hl,de			;95a4
	pop de			;95a5
	ld (0e631h),hl		;95a6   ; 0xE631 pieza: sitio de la fila
	ld hl,(0e639h)		;95a9   ; ...y en el sitio
	push de			;95ac
	ld de,00020h		;95ad
	add hl,de			;95b0
	pop de			;95b1
	ld (0e639h),hl		;95b2   ; 0xE639 casilla de la fila
	ld (0e637h),hl		;95b5   ; 0xE637 casilla
	jp tramo_filas		;95b8   ; tramo_filas: Fila a fila
L_95BB:
	ld a,(0e625h)		;95bb   ; 0xE625 alto del dibujo
	ld (0e635h),a		;95be   ; 0xE635 filas del dibujo que quedan
	ld de,(0e627h)		;95c1   ; 0xE627 principio del dibujo
	ld (0e633h),de		;95c5   ; 0xE633 fila del dibujo
	jp L_959D		;95c9
sitio_en_tramo:		; HL = 0xE049 + fila * 32 + columna
	ld hl,(0e049h)		;95cc   ; 0xE049 sitio del tramo en el mapa
	and a			;95cf
	ld c,a			;95d0
	jr z,L_95DC		;95d1
	ld b,a			;95d3
	push de			;95d4
	ld de,00020h		;95d5
L_95D8:
	add hl,de			;95d8
	djnz L_95D8		;95d9
	pop de			;95db
L_95DC:
	ld a,(de)			;95dc
	inc de			;95dd
	ld b,a			;95de
	add a,l			;95df   ; HL + A
	jr nc,L_95E3		;95e0
	inc h			;95e2   ; acarreo
L_95E3:
	ld l,a			;95e3
	ld (0e639h),hl		;95e4   ; 0xE639 casilla de la fila
	ld (0e637h),hl		;95e7   ; 0xE637 casilla
	ret			;95ea

; ----------------------------------------------------------------------
; ===== Pintar lo que entra con el scroll =====
; ----------------------------------------------------------------------
pinta_fila:		; Cada cuadro de scroll pinta una de las 8 tiras de la fila de casillas que entra (0xE033 cuenta)
	ld a,(0e033h)		;95eb   ; 0xE033 tira de la fila que entra (0-8)
	cp 008h		;95ee
	ret nc			;95f0
	inc a			;95f1
	ld (0e033h),a		;95f2   ; 0xE033 tira de la fila que entra (0-8)
	call 050bah		;95f5   ; orden_letras: Copia en 0xE650 la orden de b0
	ld a,(0e041h)		;95f8   ; 0xE041 la pantalla ha subido (0) o bajado (1)
	and a			;95fb
	jr z,pinta_fila_arriba		;95fc
	ld a,(0e033h)		;95fe   ; subiendo (0xE041): la fila de abajo, de 0xE04B (pantalla) y 0xE04D (mapa)
	push ix		;9601
	ld hl,(0e04bh)		;9603   ; 0xE04B casilla de pantalla de abajo
	dec a			;9606
	and a			;9607
	jr z,L_9611		;9608
	ld de,00004h		;960a
	ld b,a			;960d
L_960E:
	add hl,de			;960e
	djnz L_960E		;960f
L_9611:
	push hl			;9611
	ld hl,(0e04dh)		;9612   ; 0xE04D sitio en el mapa de abajo
	jr pinta_tira		;9615
pinta_fila_arriba:		; Bajando: la fila de arriba, de 0xE045 y 0xE047
	ld a,(0e033h)		;9617   ; 0xE033 tira de la fila que entra (0-8)
	push ix		;961a
	ld hl,(0e045h)		;961c   ; 0xE045 casilla de pantalla de arriba
	dec a			;961f
	and a			;9620
	jr z,L_962A		;9621
	ld de,00004h		;9623
	ld b,a			;9626
L_9627:
	add hl,de			;9627
	djnz L_9627		;9628
L_962A:
	push hl			;962a
	ld hl,(0e047h)		;962b   ; 0xE047 sitio en el mapa de arriba
pinta_tira:		; Cuatro casillas de la tira (0xE033) con su Y de letras (0x1000 mas alla, por IX)
	ld de,00004h		;962e
	ld a,(0e033h)		;9631   ; 0xE033 tira de la fila que entra (0-8)
	dec a			;9634
	and a			;9635
	jr z,L_963C		;9636
	ld b,a			;9638
L_9639:
	add hl,de			;9639
	djnz L_9639		;963a
L_963C:
	ex de,hl			;963c   ; HL = casilla de la pantalla
	pop hl			;963d
	push de			;963e
	ld a,d			;963f   ; IX = su Y de letras (0x1000 mas alla)
	add a,010h		;9640
	ld d,a			;9642
	push de			;9643
	pop ix		;9644
	pop de			;9646
	ld b,004h		;9647   ; cuatro casillas
	ld a,d			;9649   ; fuera del mapa (por debajo de 0xC000): casillas de techo 0x32
	cp 0c0h		;964a   ; fuera del mapa?
	jr c,pinta_techo		;964c
L_964E:
	ld a,(ix+000h)		;964e
	ld (0e032h),a		;9651   ; 0xE032 Y de las letras en la pagina 3
	ld a,(de)			;9654
	call 050d5h		;9655   ; letra: La letra A en la casilla HL
	inc hl			;9658
	inc de			;9659
	inc ix		;965a
	djnz L_964E		;965c
	pop ix		;965e
	jr fila_hecha		;9660   ; salta la depuracion de b02:9672
pinta_techo:		; Cuatro casillas de techo
	xor a			;9662
	ld (0e032h),a		;9663   ; 0xE032 Y de las letras en la pagina 3
L_9666:
	ld a,032h		;9666
	call 050d5h		;9668   ; letra: La letra A en la casilla HL
	inc hl			;966b
	djnz L_9666		;966c
	pop ix		;966e
	jr fila_hecha		;9670   ; salta la depuracion
depura_puntero:		; Codigo saltado (los dos `jr` de arriba): escribia en la pantalla el puntero del mapa (0xE047, 0xE048) en hexadecimal; resto de la depuracion
	call 050cch		;9672   ; orden_letras_98: La misma con la Y de origen 0x98
	xor a			;9675
	ld (0e032h),a		;9676   ; 0xE032 Y de las letras en la pagina 3
	ld hl,(0e045h)		;9679   ; 0xE045 casilla de pantalla de arriba
	ld a,h			;967c
	sub 0dbh		;967d
	ld h,a			;967f
	ld a,(0e048h)		;9680
	and 00fh		;9683
	call 050d5h		;9685   ; letra: La letra A en la casilla HL
	inc hl			;9688
	ld a,(0e047h)		;9689   ; 0xE047 sitio en el mapa de arriba
	and 0f0h		;968c
	srl a		;968e   ; /2
	srl a		;9690   ; /4
	srl a		;9692   ; /8
	srl a		;9694
	call 050d5h		;9696   ; letra: La letra A en la casilla HL
	inc hl			;9699
	ld a,(0e047h)		;969a   ; 0xE047 sitio en el mapa de arriba
	and 00fh		;969d
	call 050d5h		;969f   ; letra: La letra A en la casilla HL
fila_hecha:		; Al acabar las 8 tiras: los punteros de arriba y abajo una fila (32 casillas) mas alla, dando la vuelta a los 0x400 de la pantalla
	ld a,(0e033h)		;96a2   ; 0xE033 tira de la fila que entra (0-8)
	cp 008h		;96a5
	ret nz			;96a7
	inc a			;96a8
	ld (0e033h),a		;96a9   ; 0xE033 tira de la fila que entra (0-8)
	ld a,(0e041h)		;96ac   ; 0xE041 la pantalla ha subido (0) o bajado (1)
	and a			;96af
	jr z,fila_hecha_bajando		;96b0
	ld a,(0e042h)		;96b2   ; 0xE042 filas de scroll
	dec a			;96b5
	ld (0e042h),a		;96b6   ; 0xE042 filas de scroll
	ld hl,(0e04bh)		;96b9   ; 0xE04B casilla de pantalla de abajo
	ld de,00020h		;96bc
	add hl,de			;96bf
	ld a,h			;96c0
	cp 004h		;96c1
	jr nz,L_96C8		;96c3
	ld hl,00000h		;96c5
L_96C8:
	ld (0e04bh),hl		;96c8   ; 0xE04B casilla de pantalla de abajo
	ld hl,(0e045h)		;96cb   ; 0xE045 casilla de pantalla de arriba
	ld de,00020h		;96ce
	add hl,de			;96d1
	ld a,h			;96d2
	cp 004h		;96d3
	jr nz,L_96DA		;96d5
	ld hl,00000h		;96d7
L_96DA:
	ld (0e045h),hl		;96da   ; 0xE045 casilla de pantalla de arriba
	jr punteros_mapa		;96dd
fila_hecha_bajando:		; Bajando, una fila menos
	ld a,(0e042h)		;96df   ; 0xE042 filas de scroll
	inc a			;96e2
	ld (0e042h),a		;96e3   ; 0xE042 filas de scroll
	ld hl,(0e045h)		;96e6   ; 0xE045 casilla de pantalla de arriba
	ld de,0ffe0h		;96e9
	add hl,de			;96ec
	ld a,h			;96ed
	cp 0ffh		;96ee
	jr nz,L_96F5		;96f0
	ld hl,003e0h		;96f2
L_96F5:
	ld (0e045h),hl		;96f5   ; 0xE045 casilla de pantalla de arriba
	ld hl,(0e04bh)		;96f8   ; 0xE04B casilla de pantalla de abajo
	ld de,0ffe0h		;96fb
	add hl,de			;96fe
	ld a,h			;96ff
	cp 0ffh		;9700
	jr nz,L_9707		;9702
	ld hl,003e0h		;9704
L_9707:
	ld (0e04bh),hl		;9707   ; 0xE04B casilla de pantalla de abajo
punteros_mapa:		; Los punteros del mapa (0xE04D, 0xE047), una fila arriba o abajo
	ld a,(0e041h)		;970a   ; 0xE041 la pantalla ha subido (0) o bajado (1)
	and a			;970d
	jr z,L_9725		;970e
	ld hl,(0e04dh)		;9710   ; 0xE04D sitio en el mapa de abajo
	ld de,00020h		;9713
	add hl,de			;9716
	ld (0e04dh),hl		;9717   ; 0xE04D sitio en el mapa de abajo
	ld hl,(0e047h)		;971a   ; 0xE047 sitio en el mapa de arriba
	ld de,00020h		;971d
	add hl,de			;9720
	ld (0e047h),hl		;9721   ; 0xE047 sitio en el mapa de arriba
	ret			;9724
L_9725:
	ld hl,(0e047h)		;9725   ; 0xE047 sitio en el mapa de arriba
	ld de,0ffe0h		;9728
	add hl,de			;972b
	ld (0e047h),hl		;972c   ; 0xE047 sitio en el mapa de arriba
	ld hl,(0e04dh)		;972f   ; 0xE04D sitio en el mapa de abajo
	ld de,0ffe0h		;9732
	add hl,de			;9735
	ld (0e04dh),hl		;9736   ; 0xE04D sitio en el mapa de abajo
	ret			;9739
objetos_de_fase:		; Tras el guion del tramo: los objetos de 0xE900 (tipo, color, fila, columna) hasta 0xFF
	ld iy,0e900h		;973a   ; 0xE900 objetos (16 x 16 bytes)
L_973E:
	ld a,(de)			;973e   ; 0xFF: no hay mas objetos
	inc de			;973f
	cp 0ffh		;9740
	jp z,enemigos_de_fase		;9742   ; enemigos_de_fase: Los enemigos de 0xCC00
	ld (iy+004h),a		;9745   ; tipo
	ld a,(de)			;9748
	inc de			;9749
	ld (iy+003h),a		;974a   ; color
	ld a,(de)			;974d
	inc de			;974e
	ld (iy+008h),a		;974f   ; fila
	ld c,a			;9752
	ld a,(de)			;9753   ; columna (5 bits) * 8 = X
	and 01fh		;9754
	rlca			;9756   ; x2
	rlca			;9757   ; x4
	rlca			;9758   ; x8
	ld (iy+001h),a		;9759
	push de			;975c
	ld hl,0cb00h		;975d   ; el sitio en el mapa: 0xCB00 - fila * 32 + columna (+6, +7)
	ld de,0ffe0h		;9760   ; las filas hacia arriba desde la de abajo del todo
	ld a,c			;9763   ; fila
	and a			;9764
	jr z,L_976B		;9765
	ld b,a			;9767
L_9768:
	add hl,de			;9768
	djnz L_9768		;9769
L_976B:
	pop de			;976b   ; + la columna (byte siguiente)
	ld a,(de)			;976c
	inc de			;976d
	add a,l			;976e
	ld l,a			;976f
	ld (iy+006h),l		;9770   ; el sitio en el mapa (+6, +7)
	ld (iy+007h),h		;9773
	ld bc,00010h		;9776   ; objeto siguiente (16 bytes)
	add iy,bc		;9779
	jp L_973E		;977b

; ----------------------------------------------------------------------
; DATOS relleno_977e: Ocho bytes sin lectores tras el `jp` de b02:977B
;   0x977e..0x9786  (8 bytes)
DATA_relleno_977e:
	defb 0c0h,0ffh,070h,001h,020h,002h,0d0h,002h	; 977e  ..p. ...

; ======================================================================
; CODIGO 0x9786..0x9856  (208 bytes)
; ======================================================================


enemigos_de_fase:		; Los enemigos de 0xCC00 (32 bytes): tipo, color, Y y X, hasta 0xFF; en la fase especial no
	ld a,(0e234h)		;9786   ; 0xE234 fase especial
	and a			;9789
	jr nz,especial_objetos		;978a
	ld iy,0cc00h		;978c   ; 0xCC00 objetos (16 x 32 bytes)
	ld b,000h		;9790
L_9792:
	ld a,(de)			;9792   ; 0xFF: no hay mas enemigos
	cp 0ffh		;9793
	jr z,L_97B7		;9795
	ld (iy+004h),a		;9797   ; tipo
	inc de			;979a
	ld a,(de)			;979b   ; color
	inc de			;979c
	ld (iy+003h),a		;979d
	ld a,(de)			;97a0   ; Y
	inc de			;97a1
	ld (iy+00ch),a		;97a2
	ld a,(de)			;97a5   ; X
	inc de			;97a6
	ld (iy+00bh),a		;97a7
	ld (iy+00fh),b		;97aa   ; su numero
	push de			;97ad
	ld de,00020h		;97ae   ; fichas de 32 bytes
	add iy,de		;97b1   ; la siguiente
	pop de			;97b3
	inc b			;97b4
	jr L_9792		;97b5
L_97B7:
	ret			;97b7
especial_objetos:		; Fase especial: el tipo en el objeto 0xE7E0 (y en la 6, el 7 en 0xE840)
	ld iy,0e7e0h		;97b8   ; la pieza del jefe: tipo A
	ld (iy+004h),a		;97bc
	cp 006h		;97bf   ; el 6 tiene otra pieza, la 7, 0x60 mas alla
	ret nz			;97c1
	inc a			;97c2
	ld de,00060h		;97c3
	add iy,de		;97c6
	ld (iy+004h),a		;97c8
	ret			;97cb

; ----------------------------------------------------------------------
; ===== MSX-MUSIC y la SRAM del FM-PAC =====
; ----------------------------------------------------------------------
busca_msx_music:		; Busca en los 16 slots la ROM de MSX-MUSIC: "APRLOPLL" en 0x4018 (0xE00D = 1)
	di			;97cc
	xor a			;97cd
L_97CE:
	push af			;97ce
	ld b,a			;97cf
	ld a,(0e00bh)		;97d0   ; 0xE00B slot del cartucho (formato ENASLT)
	cp b			;97d3
	jr z,siguiente_slot		;97d4
	ld a,b			;97d6
	ld h,040h		;97d7
	call 00024h		;97d9   ; BIOS ENASLT - Switches to specified slot and page definitively | cada slot en la pagina 1 (ENASLT con H = 0x40)
	ld hl,04018h		;97dc
	ld de,09856h		;97df
	ld b,008h		;97e2
L_97E4:
	ld a,(de)			;97e4
	cp (hl)			;97e5
	jr nz,siguiente_slot		;97e6
	inc hl			;97e8
	inc de			;97e9
	djnz L_97E4		;97ea
	pop af			;97ec
	ld (0e00ch),a		;97ed   ; 0xE00C slot de MSX-MUSIC (0: no hay)
	ld a,001h		;97f0
	ld (0e00dh),a		;97f2   ; 0xE00D MSX-MUSIC: 1 APRLOPLL, 2 PAC2OPLL
	jp cierra_sram		;97f5   ; cierra_sram: La cierra y vuelve a poner el cartucho en la pagina 1
siguiente_slot:		; Slot siguiente: 0x00-0x03, luego los expandidos 0x80-0x8F
	pop af			;97f8   ; el slot siguiente
	inc a			;97f9
	cp 090h		;97fa   ; pasado el 0x8F, ninguno
	jr nc,busca_pac2		;97fc
	ld b,a			;97fe
	and 01fh		;97ff   ; el secundario: de 0 a 3, luego el primario siguiente
	cp 010h		;9801
	ld a,b			;9803
	jr c,L_97CE		;9804
	ld a,080h		;9806   ; del 0x0F... al 0x80 (expandido)
	jr L_97CE		;9808
busca_pac2:		; Si no: "PAC2OPLL" (el FM-PAC); se enciende su OPLL con 0x7FF6 = 1 (0xE00D = 2)
	xor a			;980a
L_980B:
	push af			;980b
	ld b,a			;980c
	ld a,(0e00bh)		;980d   ; 0xE00B slot del cartucho (formato ENASLT)
	cp b			;9810
	jr z,L_983A		;9811
	ld a,b			;9813
	ld h,040h		;9814
	call 00024h		;9816   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld hl,04018h		;9819
	ld de,0985eh		;981c
	ld b,008h		;981f
L_9821:
	ld a,(de)			;9821
	cp (hl)			;9822
	jr nz,L_983A		;9823
	inc hl			;9825
	inc de			;9826
	djnz L_9821		;9827
	pop af			;9829
	ld (0e00ch),a		;982a   ; 0xE00C slot de MSX-MUSIC (0: no hay)
	ld a,002h		;982d
	ld (0e00dh),a		;982f   ; 0xE00D MSX-MUSIC: 1 APRLOPLL, 2 PAC2OPLL
	ld a,001h		;9832
	ld (07ff6h),a		;9834
	jp cierra_sram		;9837   ; cierra_sram: La cierra y vuelve a poner el cartucho en la pagina 1
L_983A:
	pop af			;983a   ; el slot siguiente
	inc a			;983b
	cp 090h		;983c   ; pasado el 0x8F, ninguno
	jr nc,sin_fm		;983e
	ld b,a			;9840
	and 01fh		;9841   ; secundario de 0 a 3
	cp 010h		;9843
	ld a,b			;9845
	jr c,L_980B		;9846
	ld a,080h		;9848   ; expandido
	jr L_980B		;984a
sin_fm:		; Ninguno: 0xE00C = 0xE00D = 0
	xor a			;984c
	ld (0e00ch),a		;984d   ; 0xE00C slot de MSX-MUSIC (0: no hay)
	ld (0e00dh),a		;9850   ; 0xE00D MSX-MUSIC: 1 APRLOPLL, 2 PAC2OPLL
	jp cierra_sram		;9853   ; cierra_sram: La cierra y vuelve a poner el cartucho en la pagina 1

; ----------------------------------------------------------------------
; DATOS firmas_opll: Las dos firmas de 0x4018: "APRLOPLL" y "PAC2OPLL"
;   0x9856..0x9866  (16 bytes)
DATA_firmas_opll:
	defb 041h,050h,052h,04ch,04fh,050h,04ch,04ch,050h,041h,043h,032h,04fh,050h,04ch,04ch	; 9856  APRLOPLLPAC2OPLL

; ======================================================================
; CODIGO 0x9866..0x9957  (241 bytes)
; ======================================================================


busca_sram:		; Busca la SRAM del FM-PAC: en cada slot abre la SRAM (0x5FFE = 0x4D, 0x5FFF = 0x69) y prueba a escribir en 0x5400
	di			;9866
	xor a			;9867
L_9868:
	push af			;9868
	ld b,a			;9869
	ld a,(0e00bh)		;986a   ; 0xE00B slot del cartucho (formato ENASLT)
	cp b			;986d
	jr z,L_9890		;986e
	ld a,b			;9870
	ld h,040h		;9871
	call 00024h		;9873   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld de,(05ffeh)		;9876   ; guarda lo que habia en 0x5FFE y lo cierra para mirar si 0x5400 es RAM sin abrir (entonces no es)
	xor a			;987a
	ld (05ffeh),a		;987b
	ld (05fffh),a		;987e
	ld hl,05400h		;9881
	ld a,054h		;9884
	ld (hl),a			;9886
	cp (hl)			;9887
	jr nz,prueba_sram		;9888
	ld a,04fh		;988a
	ld (hl),a			;988c
	cp (hl)			;988d
	jr nz,prueba_sram		;988e
L_9890:
	ld (05ffeh),de		;9890   ; deja 0x5FFE, 0x5FFF como estaban
	pop af			;9894
	inc a			;9895   ; el slot siguiente
	cp 090h		;9896   ; pasado el 0x8F, no hay SRAM
	jr nc,sin_sram		;9898
	ld b,a			;989a
	and 01fh		;989b   ; secundario de 0 a 3
	cp 010h		;989d
	ld a,b			;989f
	jr c,L_9868		;98a0
	ld a,080h		;98a2
	jr L_9868		;98a4
sin_sram:		; Ninguna: 0xE00E = 0xE00F = 0
	xor a			;98a6
	ld (0e00eh),a		;98a7   ; 0xE00E SRAM del FM-PAC (0x54 si la hay)
	ld (0e00fh),a		;98aa   ; 0xE00F slot de la SRAM del FM-PAC
	jp cierra_sram		;98ad   ; cierra_sram: La cierra y vuelve a poner el cartucho en la pagina 1
prueba_sram:		; Abierta: si 0x5400 guarda 0x4D y 0x4F, es la SRAM (0xE00E = 0x54, 0xE00F = el slot)
	ld a,069h		;98b0
	ld (05fffh),a		;98b2
	ld a,04dh		;98b5
	ld (05ffeh),a		;98b7
	ld a,04dh		;98ba
	ld (hl),a			;98bc
	cp (hl)			;98bd
	jr nz,L_9890		;98be
	ld a,04fh		;98c0
	ld (hl),a			;98c2
	cp (hl)			;98c3
	jr nz,L_9890		;98c4
	pop af			;98c6
	ld (0e00fh),a		;98c7   ; 0xE00F slot de la SRAM del FM-PAC
	ld a,054h		;98ca
	ld (0e00eh),a		;98cc   ; 0xE00E SRAM del FM-PAC (0x54 si la hay)
	jr cierra_sram		;98cf
borra_partida:		; Borra la partida guardada (DEL al arrancar): firma de b02:9957 en 0x5600, fase 0 y 2 vidas, lo demas a 0
	ld a,(0e00eh)		;98d1   ; 0xE00E SRAM del FM-PAC (0x54 si la hay)
	and a			;98d4
	ret z			;98d5
	call abre_sram		;98d6   ; abre_sram: Pone la SRAM del FM-PAC en la pagina 1 y la abre
	ld de,05600h		;98d9
	ld bc,00010h		;98dc
	ld hl,09957h		;98df
	ldir		;98e2
	ex de,hl			;98e4
	ld (hl),000h		;98e5
	inc hl			;98e7
	ld (hl),002h		;98e8
	inc hl			;98ea
	ld b,018h		;98eb
L_98ED:
	ld (hl),000h		;98ed
	inc hl			;98ef
	djnz L_98ED		;98f0
	jr cierra_sram		;98f2
abre_sram:		; Pone la SRAM del FM-PAC en la pagina 1 y la abre (0x4D, 0x69)
	di			;98f4
	ld a,(0e00eh)		;98f5   ; 0xE00E SRAM del FM-PAC (0x54 si la hay)
	and a			;98f8
	ret z			;98f9
	ld a,(0e00fh)		;98fa   ; 0xE00F slot de la SRAM del FM-PAC
	ld h,040h		;98fd
	call 00024h		;98ff   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld a,069h		;9902
	ld (05fffh),a		;9904
	ld a,04dh		;9907
	ld (05ffeh),a		;9909
	ret			;990c
cierra_sram:		; La cierra y vuelve a poner el cartucho en la pagina 1 (y el banco 0, y el de 0xE01C)
	xor a			;990d
	ld (05ffeh),a		;990e
	ld (05fffh),a		;9911
	ld a,(0e00bh)		;9914   ; 0xE00B slot del cartucho (formato ENASLT)
	ld h,040h		;9917
	call 00024h		;9919   ; BIOS ENASLT - Switches to specified slot and page definitively
	xor a			;991c
	ld (06000h),a		;991d
	ld a,(0e01ch)		;9920   ; 0xE01C banco puesto en 0x6000
	ld (06800h),a		;9923
	ei			;9926
	ret			;9927
carga_partida:		; Si la SRAM tiene la firma, copia 26 bytes de 0x5610 y los reparte (b02:9967); A = 0; si no, A = 0xFF
	ld a,(0e00eh)		;9928   ; 0xE00E SRAM del FM-PAC (0x54 si la hay)
	and a			;992b
	jr z,L_9954		;992c
	call abre_sram		;992e   ; abre_sram: Pone la SRAM del FM-PAC en la pagina 1 y la abre
	ld hl,05600h		;9931
	ld de,09957h		;9934
	ld b,010h		;9937
L_9939:
	ld a,(de)			;9939
	cp (hl)			;993a
	jr nz,L_9951		;993b
	inc hl			;993d
	inc de			;993e
	djnz L_9939		;993f
	ld de,0e620h		;9941   ; 0xE620 casilla del reloj
	ld bc,0001ah		;9944
	ldir		;9947
	call cierra_sram		;9949   ; cierra_sram: La cierra y vuelve a poner el cartucho en la pagina 1
	call reparte_partida		;994c   ; reparte_partida: Fase, vidas, tanda y vuelta
	xor a			;994f
	ret			;9950
L_9951:
	call cierra_sram		;9951   ; cierra_sram: La cierra y vuelve a poner el cartucho en la pagina 1
L_9954:
	ld a,0ffh		;9954
	ret			;9956

; ----------------------------------------------------------------------
; DATOS firma_sram: La firma de la partida guardada en la SRAM (16 bytes)
;   0x9957..0x9967  (16 bytes)
DATA_firma_sram:
	defb 020h,051h,055h,049h,04eh,050h,04ch,020h,020h,062h,079h,020h,042h,049h,054h,032h	; 9957   QUINPL  by BIT2

; ======================================================================
; CODIGO 0x9967..0x9c96  (815 bytes)
; ======================================================================


reparte_partida:		; Fase, vidas, tanda y vuelta (4), objetos (10) y puntuacion (12) desde 0xE620
	ld hl,0e620h		;9967   ; 0xE620 casilla del reloj
	ld de,0e010h		;996a   ; 0xE010 fase (0-0x33)
	ld bc,00004h		;996d
	ldir		;9970
	ld de,0e020h		;9972   ; 0xE020 objetos que lleva el jugador (5)
	ld bc,0000ah		;9975
	ldir		;9978
	ld de,0e200h		;997a   ; 0xE200 puntuacion en cifras (8)
	ld bc,0000ch		;997d
	ldir		;9980
	ret			;9982
junta_partida:		; Lo contrario: los 26 bytes a 0xE620
	ld de,0e620h		;9983   ; 0xE620 casilla del reloj
	ld hl,0e010h		;9986   ; 0xE010 fase (0-0x33)
	ld bc,00004h		;9989
	ldir		;998c
	ld hl,0e020h		;998e   ; 0xE020 objetos que lleva el jugador (5)
	ld bc,0000ah		;9991
	ldir		;9994
	ld hl,0e200h		;9996   ; 0xE200 puntuacion en cifras (8)
	ld bc,0000ch		;9999
	ldir		;999c
	ret			;999e
guarda_partida:		; Junta la partida y, si hay SRAM, la escribe con la firma en 0x5600
	call junta_partida		;999f   ; junta_partida: Lo contrario
	ld a,(0e00eh)		;99a2   ; 0xE00E SRAM del FM-PAC (0x54 si la hay)
	and a			;99a5
	ret z			;99a6
	call abre_sram		;99a7   ; abre_sram: Pone la SRAM del FM-PAC en la pagina 1 y la abre
	ld de,05600h		;99aa
	ld hl,09957h		;99ad
	ld bc,00010h		;99b0
	ldir		;99b3
	ld hl,0e620h		;99b5   ; 0xE620 casilla del reloj
	ld bc,0001ah		;99b8
	ldir		;99bb
	jp cierra_sram		;99bd   ; cierra_sram: La cierra y vuelve a poner el cartucho en la pagina 1
pausa_pantalla:		; La pausa: guarda los sprites en la VRAM 0xDF80, los quita y pinta el letrero de pausa
	push af			;99c0
	ld hl,0e700h		;99c1   ; 0xE700 objetos-sprite (32 x 16 bytes)
	ld de,0df80h		;99c4
	ld bc,00040h		;99c7
	call 05da3h		;99ca   ; copia_a_vram: BC bytes de HL a la VRAM DE
	ld hl,0e700h		;99cd   ; 0xE700 objetos-sprite (32 x 16 bytes)
	ld b,040h		;99d0
L_99D2:
	ld (hl),000h		;99d2
	inc hl			;99d4
	djnz L_99D2		;99d5
	xor a			;99d7
	ld (0e62ch),a		;99d8
	ld a,(0e078h)		;99db   ; 0xE078 R#23: scroll vertical
	add a,0ech		;99de
	ld hl,0e680h		;99e0   ; 0xE680 atributos de los sprites
	ld de,00004h		;99e3
	ld b,020h		;99e6
L_99E8:
	ld (hl),a			;99e8   ; la Y de los 32 sprites
	add hl,de			;99e9
	djnz L_99E8		;99ea
	call 05498h		;99ec   ; manda_sprites: Los atributos de 0xE680 a la VRAM 0xFA00
	ld hl,09cc2h		;99ef   ; la orden de b02:9CC2 (guardar la parte de la pantalla de la ventana)
	ld de,0e650h		;99f2   ; 0xE650 orden del VDP (R#32-R#46)
	ld bc,0000fh		;99f5
	ldir		;99f8
	ld b,020h		;99fa   ; desde R#32
	call 05936h		;99fc   ; orden_vdp: Manda al VDP la orden de 0xE650 desde el registro B
	pop af			;99ff   ; A = 0: solo quitar los sprites
	and a			;9a00
	ret z			;9a01
	ld hl,(0e045h)		;9a02   ; la ventana, 4 filas y 8 casillas por debajo de la de arriba de la pantalla (0xE630)
	ld de,00104h		;9a05   ; 4 filas y 8 casillas por debajo de la de arriba
	add hl,de			;9a08
	ld a,h			;9a09
	and 003h		;9a0a
	ld h,a			;9a0c
	ld (0e630h),hl		;9a0d   ; 0xE630 casilla de la ventana
	call 050cch		;9a10   ; orden_letras_98: La misma con la Y de origen 0x98
	ld de,00162h		;9a13   ; la flecha (sprite IX) en su sitio
	call en_ventana		;9a16   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	ld a,h			;9a19   ; la Y de la flecha: (casilla / 32) * 8
	rrca			;9a1a
	rr l		;9a1b
	rrca			;9a1d
	rr l		;9a1e
	ld a,(0e078h)		;9a20   ; 0xE078 R#23: scroll vertical
	ld b,a			;9a23
	ld a,l			;9a24
	sub b			;9a25
	sub 008h		;9a26   ; - 8 y el scroll
	ld (ix+000h),a		;9a28
	ld (ix+001h),030h		;9a2b
	ld a,0c0h		;9a2f   ; el fondo: 19 filas de 18 casillas de la letra 0x32
	ld (0e032h),a		;9a31   ; 0xE032 Y de las letras en la pagina 3
	ld hl,(0e630h)		;9a34   ; 0xE630 casilla de la ventana
	ld (0e632h),hl		;9a37   ; 0xE632 fila de la ventana
	ld c,013h		;9a3a   ; 19 filas
L_9A3C:
	ld b,012h		;9a3c   ; de 18 casillas
L_9A3E:
	ld a,032h		;9a3e
	call 050d5h		;9a40   ; letra: La letra A en la casilla HL
	inc hl			;9a43
	djnz L_9A3E		;9a44
	ld hl,(0e632h)		;9a46   ; 0xE632 fila de la ventana
	ld de,00020h		;9a49
	add hl,de			;9a4c
	ld a,h			;9a4d
	and 003h		;9a4e
	ld h,a			;9a50
	ld (0e632h),hl		;9a51   ; 0xE632 fila de la ventana
	dec c			;9a54
	jr nz,L_9A3C		;9a55
	xor a			;9a57   ; el marco (letra 0x42): arriba, derecha, abajo e izquierda
	ld (0e032h),a		;9a58   ; 0xE032 Y de las letras en la pagina 3
	ld hl,(0e630h)		;9a5b   ; 0xE630 casilla de la ventana
	ld b,011h		;9a5e   ; arriba: 17 casillas
L_9A60:
	ld a,042h		;9a60
	call 050d5h		;9a62   ; letra: La letra A en la casilla HL
	inc hl			;9a65
	djnz L_9A60		;9a66
	ld b,012h		;9a68   ; derecha: 18
	ld de,00020h		;9a6a
L_9A6D:
	ld a,042h		;9a6d
	call 050d5h		;9a6f   ; letra: La letra A en la casilla HL
	add hl,de			;9a72
	ld a,h			;9a73
	and 003h		;9a74
	ld h,a			;9a76
	djnz L_9A6D		;9a77
	ld b,011h		;9a79   ; abajo: 17, hacia la izquierda
L_9A7B:
	ld a,042h		;9a7b
	call 050d5h		;9a7d   ; letra: La letra A en la casilla HL
	dec hl			;9a80
	djnz L_9A7B		;9a81
	ld b,012h		;9a83   ; izquierda: 18, hacia arriba
	ld de,0ffe0h		;9a85   ; una fila menos
L_9A88:
	ld a,042h		;9a88
	call 050d5h		;9a8a   ; letra: La letra A en la casilla HL
	and a			;9a8d
	add hl,de			;9a8e
	ld a,h			;9a8f
	and 003h		;9a90
	ld h,a			;9a92
	djnz L_9A88		;9a93
	ld de,00069h		;9a95   ; la cara (0x7B), y la del jugador 2 (0x45)
	call en_ventana		;9a98   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	ld a,07bh		;9a9b   ; la cara del jugador 1
	call 050d5h		;9a9d   ; letra: La letra A en la casilla HL
	ld a,(0e009h)		;9aa0   ; 0xE009 modo: 0 = 1P, 1 = 2P
	and a			;9aa3
	jr z,L_9AAC		;9aa4
	inc hl			;9aa6
	ld a,045h		;9aa7   ; y la del 2
	call 050d5h		;9aa9   ; letra: La letra A en la casilla HL
L_9AAC:
	ld a,0c0h		;9aac
	ld (0e032h),a		;9aae   ; 0xE032 Y de las letras en la pagina 3
	ld de,00062h		;9ab1   ; "PLAYER", el otro letrero (b02:9CE0) y "SCORE" (b02:9CE7)
	call en_ventana		;9ab4   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	ld de,09cb6h		;9ab7   ; "PLAYER"
	call 05129h		;9aba   ; texto: Las letras de DE en la casilla HL, seguidas, hasta 0xFF
	ld hl,(0e630h)		;9abd   ; 0xE630 casilla de la ventana
	ld de,000a2h		;9ac0
	add hl,de			;9ac3
	ld a,h			;9ac4
	and 003h		;9ac5
	ld h,a			;9ac7
	ld de,09ce0h		;9ac8   ; el otro letrero
	call 05129h		;9acb   ; texto: Las letras de DE en la casilla HL, seguidas, hasta 0xFF
	ld de,00146h		;9ace
	call en_ventana		;9ad1   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	ld de,09ce7h		;9ad4   ; "SCORE"
	call 05129h		;9ad7   ; texto: Las letras de DE en la casilla HL, seguidas, hasta 0xFF
	ld a,(0e019h)		;9ada   ; el nombre de la tanda de fases (b02:9CEC, de 0xE012) o "BONUS STAGE" en contrarreloj
	and a			;9add
	jr z,L_9AE5		;9ade
	ld de,09d00h		;9ae0   ; "BONUS STAGE"
	jr L_9AF4		;9ae3
L_9AE5:
	ld a,(0e012h)		;9ae5   ; 0xE012 tanda de musica de la fase
	ld hl,09cech		;9ae8   ; el nombre de la tanda
	add a,a			;9aeb   ; x2: palabras
	add a,l			;9aec   ; HL + A
	jr nz,L_9AF0		;9aed
	inc h			;9aef
L_9AF0:
	ld l,a			;9af0
	ld e,(hl)			;9af1
	inc hl			;9af2
	ld d,(hl)			;9af3
L_9AF4:
	ld hl,(0e630h)		;9af4   ; 0xE630 casilla de la ventana
	ld bc,00022h		;9af7
	add hl,bc			;9afa
	ld a,h			;9afb
	and 003h		;9afc
	ld h,a			;9afe
	call 05129h		;9aff   ; escrito
	ld de,000a8h		;9b02   ; la puntuacion y las vidas (BCD)
	call en_ventana		;9b05   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	ld de,0e200h		;9b08   ; la puntuacion
	ld b,008h		;9b0b
L_9B0D:
	ld a,(de)			;9b0d   ; las 8 cifras de la puntuacion
	call 050d5h		;9b0e   ; letra: La letra A en la casilla HL
	inc hl			;9b11   ; siguiente cifra y casilla
	inc de			;9b12
	djnz L_9B0D		;9b13
	ld de,0006ch		;9b15   ; la casilla de las vidas
	call en_ventana		;9b18   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	ld a,(0e011h)		;9b1b   ; 0xE011 vidas de reserva (BCD)
	push af			;9b1e   ; las vidas en BCD
	and 0f0h		;9b1f   ; decenas de las vidas
	rrca			;9b21   ; nibble alto
	rrca			;9b22
	rrca			;9b23
	rrca			;9b24   ; abajo
	call 050d5h		;9b25   ; letra: La letra A en la casilla HL
	pop af			;9b28
	and 00fh		;9b29   ; unidades
	inc hl			;9b2b
	call 050d5h		;9b2c   ; letra: La letra A en la casilla HL
	ld de,000e2h		;9b2f   ; la casilla de b02:9CBD
	call en_ventana		;9b32   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	ld de,09cbdh		;9b35   ; el letrero de b02:9CBD
	call 05129h		;9b38   ; texto: Las letras de DE en la casilla HL, seguidas, hasta 0xFF
	push iy		;9b3b   ; guarda IY
	ld de,00182h		;9b3d   ; los objetos 0-4 con su cifra
	call en_ventana		;9b40   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	ld (0e632h),hl		;9b43   ; 0xE632 fila de la ventana
	push hl			;9b46   ; IY = la casilla del icono
	pop iy		;9b47
	ld a,000h		;9b49   ; objeto 0
	ld hl,0e020h		;9b4b   ; 0xE020 objetos que lleva el jugador (5)
	call icono_con_cuenta		;9b4e   ; icono_con_cuenta: El icono A, la "x"
	ld de,00187h		;9b51   ; la casilla del objeto 1
	call en_ventana		;9b54   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	push hl			;9b57
	pop iy		;9b58
	ld a,001h		;9b5a   ; objeto 1 y su cuenta (0xE021)
	ld hl,0e021h		;9b5c
	call icono_con_cuenta		;9b5f   ; icono_con_cuenta: El icono A, la "x"
	ld de,0018ch		;9b62   ; la casilla del objeto 2
	call en_ventana		;9b65   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	push hl			;9b68
	pop iy		;9b69
	ld a,002h		;9b6b   ; objeto 2
	ld hl,0e022h		;9b6d   ; su cuenta
	call icono_con_cuenta		;9b70   ; icono_con_cuenta: El icono A, la "x"
	ld de,001e2h		;9b73   ; la casilla del objeto 3
	call en_ventana		;9b76   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	push hl			;9b79
	pop iy		;9b7a
	ld a,003h		;9b7c   ; objeto 3
	ld hl,0e023h		;9b7e   ; su cuenta
	call icono_con_cuenta		;9b81   ; icono_con_cuenta: El icono A, la "x"
	ld de,001e7h		;9b84   ; la casilla del objeto 4
	call en_ventana		;9b87   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	push hl			;9b8a
	pop iy		;9b8b
	ld a,004h		;9b8d   ; objeto 4
	ld hl,0e024h		;9b8f   ; su cuenta
	call icono_con_cuenta		;9b92   ; icono_con_cuenta: El icono A, la "x"
	ld a,(0e026h)		;9b95   ; los objetos de 0xE026-0xE029 que ya tiene (las llaves): b02:9BF7
	and a			;9b98
	jr z,L_9BAC		;9b99
	ld de,00107h		;9b9b   ; su casilla
	call en_ventana		;9b9e   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	push hl			;9ba1
	pop iy		;9ba2
	ld a,00ch		;9ba4   ; el icono 0x0C, sin cuenta
	ld hl,0e024h		;9ba6
	call icono_sin_cuenta		;9ba9   ; icono_sin_cuenta: El icono A
L_9BAC:
	ld a,(0e027h)		;9bac   ; 0xE027 marca 1 cogida
	and a			;9baf
	jr z,L_9BC3		;9bb0
	ld de,00109h		;9bb2   ; su casilla
	call en_ventana		;9bb5   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	push hl			;9bb8
	pop iy		;9bb9
	ld a,006h		;9bbb   ; el icono 6
	ld hl,0e024h		;9bbd
	call icono_sin_cuenta		;9bc0   ; icono_sin_cuenta: El icono A
L_9BC3:
	ld a,(0e028h)		;9bc3   ; 0xE028 marca 2 cogida
	and a			;9bc6
	jr z,L_9BDA		;9bc7
	ld de,0010bh		;9bc9   ; su casilla
	call en_ventana		;9bcc   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	push hl			;9bcf
	pop iy		;9bd0
	ld a,007h		;9bd2
	ld hl,0e024h		;9bd4
	call icono_sin_cuenta		;9bd7   ; icono_sin_cuenta: El icono A
L_9BDA:
	ld a,(0e029h)		;9bda   ; 0xE029 marca 3 cogida
	and a			;9bdd
	jr z,pausa_fin		;9bde
	ld de,0010dh		;9be0
	call en_ventana		;9be3   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	push hl			;9be6
	pop iy		;9be7
	ld a,008h		;9be9
	ld hl,0e024h		;9beb
	call icono_sin_cuenta		;9bee   ; icono_sin_cuenta: El icono A
pausa_fin:		; El cursor (b02:9DD3)
	call cursor_pausa		;9bf1   ; cursor_pausa: Los dibujos de la flecha a la VRAM
	pop iy		;9bf4
	ret			;9bf6
icono_sin_cuenta:		; El icono A (0xE634) sin numero
	ld de,0e634h		;9bf7   ; 0xE634 icono
	ld (de),a			;9bfa
	jp icono		;9bfb   ; icono: Pinta el icono 0xE634
icono_con_cuenta:		; El icono A, la "x" (0x0C) y la cifra de HL
	push hl			;9bfe   ; icono A en IY
	ld de,0e634h		;9bff   ; 0xE634 icono
	ld (de),a			;9c02
	call icono		;9c03   ; icono: Pinta el icono 0xE634
	ld a,0c0h		;9c06   ; letras de 0xC0
	ld (0e032h),a		;9c08   ; 0xE032 Y de las letras en la pagina 3
	ld de,00022h		;9c0b   ; la "x" dos filas mas abajo y dos casillas a la derecha
	add iy,de		;9c0e
	push iy		;9c10
	pop hl			;9c12   ; HL = la ficha
	ld a,h			;9c13
	and 003h		;9c14
	ld h,a			;9c16
	ld a,00ch		;9c17   ; 0x0C: la "x"
	call 050d5h		;9c19   ; letra: La letra A en la casilla HL
	pop hl			;9c1c
	ld a,(hl)			;9c1d   ; la cifra (nibble bajo)
	and 00fh		;9c1e
	ld de,00001h		;9c20   ; una casilla mas
	add iy,de		;9c23
	push iy		;9c25
	pop hl			;9c27   ; HL = la ficha
	ld d,a			;9c28
	ld a,h			;9c29
	and 003h		;9c2a
	ld h,a			;9c2c
	ld a,d			;9c2d
	jp 050d5h		;9c2e   ; letra: La letra A en la casilla HL
en_ventana:		; HL = la casilla DE dentro de la ventana de pausa (0xE630), dando la vuelta a los 0x400
	ld hl,(0e630h)		;9c31   ; la casilla de la ventana + DE
	add hl,de			;9c34
	ld a,h			;9c35   ; dando la vuelta a los 0x400
	and 003h		;9c36
	ld h,a			;9c38
	ret			;9c39
quita_pausa:		; Quita la ventana: sprites fuera, sus colores, los dibujos y los sprites guardados de la VRAM, y la orden de b02:9CD1 rehace la pantalla
	ld a,(0e078h)		;9c3a   ; 0xE078 R#23: scroll vertical
	add a,0ech		;9c3d
	ld (0e680h),a		;9c3f   ; 0xE680 atributos de los sprites
	ld (0e688h),a		;9c42
	call 05498h		;9c45   ; manda_sprites: Los atributos de 0xE680 a la VRAM 0xFA00
	ld hl,0f800h		;9c48
	ld a,00bh		;9c4b
	ld bc,00010h		;9c4d
	call 05d90h		;9c50   ; rellena_vram: DE bytes de la VRAM HL con A
	ld hl,0f820h		;9c53
	ld a,00bh		;9c56
	ld bc,00010h		;9c58
	call 05d90h		;9c5b   ; rellena_vram: DE bytes de la VRAM HL con A
	ld hl,0efe0h		;9c5e
	ld de,0e620h		;9c61   ; 0xE620 dibujos guardados
	ld bc,00020h		;9c64
	call 05dceh		;9c67   ; copia_de_vram: BC bytes de la VRAM HL a DE
	ld hl,0e620h		;9c6a   ; 0xE620 dibujos guardados
	ld de,0f000h		;9c6d
	ld bc,00020h		;9c70
	call 05da3h		;9c73   ; copia_a_vram: BC bytes de HL a la VRAM DE
	ld de,0e700h		;9c76   ; 0xE700 objetos-sprite (32 x 16 bytes)
	ld hl,0df80h		;9c79
	ld bc,00040h		;9c7c
	call 05dceh		;9c7f   ; copia_de_vram: BC bytes de la VRAM HL a DE
	ld hl,09cd1h		;9c82
	ld de,0e650h		;9c85   ; 0xE650 orden del VDP (R#32-R#46)
	ld bc,0000fh		;9c88
	ldir		;9c8b
	ld b,020h		;9c8d
	call 05936h		;9c8f   ; orden_vdp: Manda al VDP la orden de 0xE650 desde el registro B
	call 050bah		;9c92   ; orden_letras: Copia en 0xE650 la orden de b0
	ret			;9c95

; ----------------------------------------------------------------------
; DATOS flecha_dibujo: El dibujo de la flecha de la pausa (32 bytes)
;   0x9c96..0x9cb6  (32 bytes)
DATA_flecha_dibujo:
	defb 0feh,0feh,07ch,07ch,038h,038h,010h,010h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c96  ..||88..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9ca6  ................

; ----------------------------------------------------------------------
; DATOS letreros_pausa: "PLAYER" y "MARK" (letras del juego: 0x11 = A)
;   0x9cb6..0x9cc2  (12 bytes)
DATA_letreros_pausa:
	defb 020h,01ch,011h,029h,015h,022h,0ffh,01dh,011h,022h,01bh,0ffh	; 9cb6   ..)."..."..

; ----------------------------------------------------------------------
; DATOS ordenes_pausa: Las dos ordenes del VDP de la pausa (guardar y reponer
;   la pantalla, 15 bytes)
;   0x9cc2..0x9ce0  (30 bytes)
DATA_ordenes_pausa:
	defb 020h,000h,000h,000h,000h,000h,000h,002h,090h,000h,000h,001h,000h,000h,0d0h,000h	; 9cc2   ...............
	defb 000h,000h,002h,020h,000h,000h,000h,090h,000h,000h,001h,000h,000h,0d0h	; 9cd2  ... ..........

; ----------------------------------------------------------------------
; DATOS letreros_pausa_2: "SCORE" y el de las fases
;   0x9ce0..0x9cec  (12 bytes)
DATA_letreros_pausa_2:
	defb 023h,013h,01fh,022h,015h,0ffh,0ffh,040h,041h,052h,060h,0ffh	; 9ce0  #.."...@AR`.

; ----------------------------------------------------------------------
; DATOS nombres_tanda: Punteros a los nombres de cada tanda de fases
;   0x9cec..0x9d00  (20 bytes)
DATA_nombres_tanda:
	defw 09d0ch	; 9cec
	defw 09d16h	; 9cee
	defw 09d21h	; 9cf0
	defw 09d2dh	; 9cf2
	defw 09d38h	; 9cf4
	defw 09d38h	; 9cf6
	defw 09d38h	; 9cf8
	defw 09d38h	; 9cfa
	defw 09d38h	; 9cfc
	defw 09d38h	; 9cfe

; ----------------------------------------------------------------------
; DATOS nombres_tanda_textos: "BONUS STAGE" y los nombres de las tandas en
;   katakana (0xFF al final)
;   0x9d00..0x9d42  (66 bytes)
DATA_nombres_tanda_textos:
	defb 012h,01fh,01eh,025h,023h,010h,023h,024h,011h,017h,015h,0ffh,044h,045h,04bh,010h	; 9d00  ...%#.#$....DEK.
	defb 06bh,079h,068h,053h,078h,0ffh,048h,078h,079h,060h,010h,06bh,079h,068h,053h,078h	; 9d10  kyhSx.Hxy`.kyhSx
	defb 0ffh,044h,06dh,045h,078h,047h,010h,06bh,079h,068h,053h,078h,0ffh,044h,062h,050h	; 9d20  .DmExG.kyhSx.DbP
	defb 073h,010h,06bh,079h,068h,053h,078h,0ffh,063h,04ah,041h,010h,06bh,079h,068h,053h	; 9d30  s.kyhSx.cJA.kyhS
	defb 078h,0ffh	; 9d40

; ======================================================================
; CODIGO 0x9d42..0x9d5e  (28 bytes)
; ======================================================================


icono:		; Pinta el icono 0xE634 (sus letras de b02:9D5E) en la casilla IY de la ventana
	push de			;9d42
	ld hl,09d5eh		;9d43
	ld a,(de)			;9d46
	add a,a			;9d47   ; x2: palabras
	add a,l			;9d48   ; HL + A
	jr nc,L_9D4C		;9d49
	inc h			;9d4b
L_9D4C:
	ld l,a			;9d4c
	ld e,(hl)			;9d4d
	inc hl			;9d4e
	ld d,(hl)			;9d4f
	xor a			;9d50
	ld (0e62ch),a		;9d51
	push iy		;9d54
	pop hl			;9d56   ; HL = la ficha
	call dibujo_letras		;9d57   ; dibujo_letras: Un dibujo de letras en la casilla HL
	pop de			;9d5a
	inc hl			;9d5b
	inc de			;9d5c
	ret			;9d5d

; ----------------------------------------------------------------------
; DATOS iconos: Punteros a los dibujos de letras de los iconos de objetos
;   0x9d5e..0x9d78  (26 bytes)
DATA_iconos:
	defw 09d78h	; 9d5e  -> DATA_iconos_dibujos
	defw 09d7fh	; 9d60
	defw 09d86h	; 9d62
	defw 09d8dh	; 9d64
	defw 09d94h	; 9d66
	defw 09d9bh	; 9d68
	defw 09da2h	; 9d6a
	defw 09da9h	; 9d6c
	defw 09db0h	; 9d6e
	defw 09dbeh	; 9d70
	defw 09dc5h	; 9d72
	defw 09dcch	; 9d74
	defw 09db7h	; 9d76

; ----------------------------------------------------------------------
; DATOS iconos_dibujos: Los dibujos: cabecera, alto, ancho y letras (2 x 2)
;   0x9d78..0x9dd3  (91 bytes)
DATA_iconos_dibujos:
	defb 000h,002h,002h,08ch,08dh,0bch,0bdh,000h,002h,002h,08eh,08fh,0beh,0bdh,000h,002h	; 9d78  ................
	defb 002h,0ech,0edh,0eeh,0bdh,000h,002h,002h,04fh,0bfh,0efh,0bdh,000h,002h,002h,048h	; 9d88  ........O......H
	defb 049h,04ch,04dh,000h,002h,002h,04ah,04bh,04eh,0bdh,080h,002h,002h,0e0h,0e1h,0e2h	; 9d98  ILM...JKN.......
	defb 0e3h,080h,002h,002h,0e6h,0e7h,0eah,0ebh,080h,002h,002h,0e4h,0e5h,0e2h,0e3h,080h	; 9da8  ................
	defb 002h,002h,0e8h,0e9h,0eah,0ebh,040h,002h,002h,06ch,06dh,06eh,06fh,040h,002h,002h	; 9db8  ......@..lmno@..
	defb 0f8h,0f9h,0fah,0fbh,040h,002h,002h,078h,079h,07ah,07bh	; 9dc8  ....@..xyz{

; ======================================================================
; CODIGO 0x9dd3..0x9fa3  (464 bytes)
; ======================================================================


cursor_pausa:		; Los dibujos de la flecha a la VRAM (guardando los de alli), sus colores y la flecha junto al primer objeto (y la del J2)
	ld hl,0f000h		;9dd3
	ld de,0e620h		;9dd6   ; 0xE620 dibujos guardados
	ld bc,00020h		;9dd9
	call 05dceh		;9ddc   ; copia_de_vram: BC bytes de la VRAM HL a DE
	ld de,0efe0h		;9ddf
	ld hl,0e620h		;9de2   ; 0xE620 dibujos guardados
	ld bc,00020h		;9de5
	call 05da3h		;9de8   ; copia_a_vram: BC bytes de HL a la VRAM DE
	ld de,0f000h		;9deb
	ld hl,09c96h		;9dee
	ld bc,00020h		;9df1
	call 05da3h		;9df4   ; copia_a_vram: BC bytes de HL a la VRAM DE
	ld hl,0f800h		;9df7
	ld a,00ch		;9dfa
	ld bc,00010h		;9dfc
	call 05d90h		;9dff   ; rellena_vram: DE bytes de la VRAM HL con A
	ld hl,0f820h		;9e02
	ld a,007h		;9e05
	ld bc,00010h		;9e07
	call 05d90h		;9e0a   ; rellena_vram: DE bytes de la VRAM HL con A
	ld a,(0e234h)		;9e0d   ; 0xE234 fase especial
	and a			;9e10
	ret nz			;9e11
	ld iy,0e680h		;9e12   ; 0xE680 atributos de los sprites
	push iy		;9e16
	ld a,(0e078h)		;9e18   ; 0xE078 R#23: scroll vertical
	add a,0ech		;9e1b
	ld de,00004h		;9e1d
	ld b,020h		;9e20
L_9E22:
	ld (iy+000h),a		;9e22   ; los 32 sprites fuera (Y en la parte de abajo)
	add iy,de		;9e25   ; siguiente sprite
	djnz L_9E22		;9e27
	pop iy		;9e29
	xor a			;9e2b   ; la flecha: color 0, dibujo 0
	ld (iy+003h),a		;9e2c   ; colores de los primeros sprites a 0 (y +3/+7: fila y columna de la flecha)
	ld (iy+007h),a		;9e2f   ; columna 0 de la flecha
	ld (iy+00bh),a		;9e32
	ld (iy+00fh),a		;9e35
	ld (iy+002h),a		;9e38
	ld (iy+00ah),a		;9e3b
	ld hl,(0e045h)		;9e3e   ; 0xE045 casilla de pantalla de arriba
	ld de,00260h		;9e41   ; la flecha: casilla de la pantalla de arriba + 0x260
	add hl,de			;9e44
	ld a,h			;9e45
	and 003h		;9e46
	rra			;9e48   ; su Y
	rr l		;9e49
	rra			;9e4b
	rr l		;9e4c
	ld a,l			;9e4e
	dec a			;9e4f   ; una linea mas arriba
	ld (iy+000h),a		;9e50   ; Y de la flecha
	ld b,a			;9e53
	ld (iy+001h),030h		;9e54   ; X 0x30
	ld a,(0e009h)		;9e58   ; 0xE009 modo: 0 = 1P, 1 = 2P
	and a			;9e5b   ; en 2P la del jugador 2 al lado (X 0x38)
	jr z,L_9E66		;9e5c
	ld a,b			;9e5e
	ld (iy+008h),a		;9e5f
	ld (iy+009h),038h		;9e62
L_9E66:
	call 05498h		;9e66   ; manda_sprites: Los atributos de 0xE680 a la VRAM 0xFA00
	ret			;9e69
pausa_cuadro:		; Cada 16 cuadros: la flecha del jugador 1 con su palanca y botones, y la del 2 en 2P
	ld a,(0e641h)		;9e6a   ; 0xE641 contador de cuadros 1
	cp 010h		;9e6d
	jr c,pausa_j2		;9e6f
	ld iy,0e680h		;9e71   ; 0xE680 atributos de los sprites
	ld hl,(0e600h)		;9e75   ; 0xE600 J1 boton A (pulsado ahora)
	ld (0e60ch),hl		;9e78   ; 0xE60C botones del jugador que se mueve (A)
	ld hl,(0e602h)		;9e7b   ; 0xE602 J1 boton B (pulsado ahora)
	ld (0e60eh),hl		;9e7e   ; 0xE60E botones del jugador que se mueve (B)
	ld a,(0e619h)		;9e81   ; 0xE619 palanca del jugador 1
	ld (0e618h),a		;9e84   ; 0xE618 palanca del jugador que se mueve
	xor a			;9e87
	ld (0e600h),a		;9e88   ; 0xE600 J1 boton A (pulsado ahora)
	ld (0e602h),a		;9e8b   ; 0xE602 J1 boton B (pulsado ahora)
	call pausa_flecha		;9e8e   ; mueve la flecha (b02:9FAC) y mira los botones (b02:9ED7)
	ld (0e641h),a		;9e91   ; 0xE641 contador de cuadros 1
	call 05498h		;9e94   ; manda_sprites: Los atributos de 0xE680 a la VRAM 0xFA00
	call pausa_botones		;9e97   ; pausa_botones: Boton B
pausa_j2:		; La flecha del jugador 2 (sprite 0xE688)
	ld a,(0e009h)		;9e9a   ; 0xE009 modo: 0 = 1P, 1 = 2P
	and a			;9e9d
	ret z			;9e9e
	ld a,(0e642h)		;9e9f   ; 0xE642 contador de cuadros 2
	cp 010h		;9ea2
	ret c			;9ea4
	ld iy,0e688h		;9ea5
	ld a,(0e618h)		;9ea9   ; 0xE618 palanca del jugador que se mueve
	push af			;9eac
	ld a,(0e61dh)		;9ead   ; 0xE61D palanca del jugador 2
	ld (0e618h),a		;9eb0   ; 0xE618 palanca del jugador que se mueve
	ld hl,(0e604h)		;9eb3   ; 0xE604 J2 boton A (pulsado ahora)
	ld (0e60ch),hl		;9eb6   ; 0xE60C botones del jugador que se mueve (A)
	ld hl,(0e606h)		;9eb9   ; 0xE606 J2 boton B (pulsado ahora)
	ld (0e60eh),hl		;9ebc   ; 0xE60E botones del jugador que se mueve (B)
	xor a			;9ebf
	ld (0e604h),a		;9ec0   ; 0xE604 J2 boton A (pulsado ahora)
	ld (0e606h),a		;9ec3   ; 0xE606 J2 boton B (pulsado ahora)
	call pausa_flecha		;9ec6   ; pausa_flecha: Mueve la flecha de la pausa con la palanca
	ld (0e642h),a		;9ec9   ; 0xE642 contador de cuadros 2
	call 05498h		;9ecc   ; manda_sprites: Los atributos de 0xE680 a la VRAM 0xFA00
	call pausa_botones		;9ecf   ; pausa_botones: Boton B
	pop af			;9ed2
	ld (0e618h),a		;9ed3   ; 0xE618 palanca del jugador que se mueve
	ret			;9ed6
pausa_botones:		; Boton B: quita la pausa (0xE612); boton A sin palanca: coge el objeto de la flecha
	ld a,(0e60eh)		;9ed7   ; 0xE60E botones del jugador que se mueve (B)
	and a			;9eda
	jr z,L_9EE7		;9edb
	xor a			;9edd
	ld (0e60eh),a		;9ede   ; 0xE60E botones del jugador que se mueve (B)
	ld a,0ffh		;9ee1
	ld (0e612h),a		;9ee3   ; 0xE612 STOP, la pausa (pulsado ahora)
	ret			;9ee6
L_9EE7:
	ld a,(0e618h)		;9ee7   ; 0xE618 palanca del jugador que se mueve
	and a			;9eea
	ret nz			;9eeb
	ld a,(0e60ch)		;9eec   ; 0xE60C botones del jugador que se mueve (A)
	and a			;9eef
	ret z			;9ef0
	xor a			;9ef1
	ld (0e60ch),a		;9ef2   ; 0xE60C botones del jugador que se mueve (A)
	ld a,(0e234h)		;9ef5   ; 0xE234 fase especial
	and a			;9ef8
	ret nz			;9ef9
	ld a,(iy+003h)		;9efa   ; el objeto: fila (+3) + columna (+7); si no le queda ninguno, nada
	ld b,(iy+007h)		;9efd
	add a,b			;9f00
	ld b,a			;9f01
	ld hl,0e020h		;9f02   ; 0xE020 objetos que lleva el jugador (5)
	add a,l			;9f05   ; HL + A
	jr nc,L_9F09		;9f06
	inc h			;9f08   ; acarreo
L_9F09:
	ld l,a			;9f09
	ld a,(hl)			;9f0a
	and a			;9f0b
	ret z			;9f0c
	ld a,(0e019h)		;9f0d   ; en contrarreloj no se gastan
	and a			;9f10
	jr nz,coge_objeto		;9f11
	dec (hl)			;9f13   ; uno menos, y su cifra en la ventana y en el marcador
	push bc			;9f14
	push hl			;9f15
	call 050cch		;9f16   ; orden_letras_98: La misma con la Y de origen 0x98
	ld hl,(0e045h)		;9f19   ; 0xE045 casilla de pantalla de arriba
	ld de,002a9h		;9f1c
	add hl,de			;9f1f
	ld a,h			;9f20
	and 003h		;9f21
	ld h,a			;9f23
	ld a,(iy+007h)		;9f24
	and a			;9f27
	jr z,L_9F31		;9f28
	ld b,a			;9f2a
	ld a,l			;9f2b
L_9F2C:
	add a,005h		;9f2c
	djnz L_9F2C		;9f2e
	ld l,a			;9f30
L_9F31:
	ld a,(iy+003h)		;9f31   ; fila 1 de la ventana: 3 filas de casillas mas abajo
	and a			;9f34
	jr z,L_9F3F		;9f35
	ld de,00060h		;9f37
	add hl,de			;9f3a
	ld a,h			;9f3b
	and 003h		;9f3c
	ld h,a			;9f3e
L_9F3F:
	ld a,0c0h		;9f3f
	ld (0e032h),a		;9f41   ; 0xE032 Y de las letras en la pagina 3
	ld a,032h		;9f44
	call 050d5h		;9f46   ; letra: La letra A en la casilla HL
	pop de			;9f49
	ld a,(de)			;9f4a
	call 050d5h		;9f4b   ; letra: La letra A en la casilla HL
	pop bc			;9f4e
	push bc			;9f4f
	ld hl,00420h		;9f50
	inc b			;9f53
	xor a			;9f54
L_9F55:
	add a,004h		;9f55
	djnz L_9F55		;9f57
	add a,l			;9f59
	ld l,a			;9f5a
	ld a,032h		;9f5b
	call 050d5h		;9f5d   ; letra: La letra A en la casilla HL
	ld a,(de)			;9f60
	call 050d5h		;9f61   ; letra: La letra A en la casilla HL
	pop bc			;9f64
coge_objeto:		; El objeto 4 es "salir de la fase"; los demas a la mano (0xE648 / 0xE64A) con sus usos (b02:9FA8), sonido 0x0B
	ld a,b			;9f65
	cp 004h		;9f66
	jr z,sale_de_fase		;9f68
	ld hl,09fa8h		;9f6a
	add a,l			;9f6d   ; HL + A
	jr nc,L_9F71		;9f6e
	inc h			;9f70   ; acarreo
L_9F71:
	ld l,a			;9f71
	push iy		;9f72
	pop de			;9f74
	ld a,e			;9f75
	and 00fh		;9f76
	jr nz,coge_objeto_j2		;9f78
	ld a,b			;9f7a
	inc a			;9f7b
	ld (0e648h),a		;9f7c   ; 0xE648 J1: objeto en la mano
	ld a,(hl)			;9f7f
	ld (0e649h),a		;9f80   ; 0xE649 J1: usos que le quedan
	ld a,00bh		;9f83
	call 05868h		;9f85   ; pide_sonido: Efecto A
	ret			;9f88
coge_objeto_j2:		; Lo mismo para el jugador 2
	ld a,b			;9f89
	inc a			;9f8a
	ld (0e64ah),a		;9f8b   ; 0xE64A J2: objeto en la mano
	ld a,(hl)			;9f8e
	ld (0e64bh),a		;9f8f   ; 0xE64B J2: usos que le quedan
	ld a,00bh		;9f92
	call 05868h		;9f94   ; pide_sonido: Efecto A
	ret			;9f97
sale_de_fase:		; El objeto 4: fase superada a medias (0xE61C = 2), salvo en contrarreloj
	ld a,(0e019h)		;9f98   ; 0xE019 fase de bonificacion (contrarreloj)
	and a			;9f9b
	ret nz			;9f9c
	ld a,002h		;9f9d
	ld (0e61ch),a		;9f9f   ; 0xE61C fase superada
	ret			;9fa2

; ----------------------------------------------------------------------
; DATOS colores_tiros: Color de los tiros de cada tipo (0x10-0x14)
;   0x9fa3..0x9fa8  (5 bytes)
DATA_colores_tiros:
	defb 00ah,00fh,00eh,007h,00ch	; 9fa3

; ----------------------------------------------------------------------
; DATOS usos_objetos: Usos de cada objeto (0-3) al cogerlo
;   0x9fa8..0x9fac  (4 bytes)
DATA_usos_objetos:
	defb 00ah,00ah,001h,00ah	; 9fa8

; ======================================================================
; CODIGO 0x9fac..0x9fff  (83 bytes)
; ======================================================================


pausa_flecha:		; Mueve la flecha de la pausa con la palanca; A = 0x10 (los cuadros de espera)
	ld a,(0e234h)		;9fac   ; 0xE234 fase especial
	and a			;9faf   ; en fase de jefe no hay ventana
	ret nz			;9fb0
	ld a,(0e618h)		;9fb1   ; 0xE618 palanca del jugador que se mueve
	and a			;9fb4   ; sin palanca: nada
	jr z,L_9FD5		;9fb5
	cp 001h		;9fb7   ; 1 arriba; 2-4 derecha; 5 abajo; 6-8 izquierda
	jr z,flecha_arriba		;9fb9
	cp 002h		;9fbb
	jr z,flecha_derecha		;9fbd
	cp 003h		;9fbf
	jr z,flecha_derecha		;9fc1
	cp 004h		;9fc3
	jr z,flecha_derecha		;9fc5
	cp 005h		;9fc7
	jr z,$+86		;9fc9
	cp 006h		;9fcb
	jr z,$+109		;9fcd
	cp 007h		;9fcf
	jr z,$+105		;9fd1
	jr $+103		;9fd3
L_9FD5:
	ld a,010h		;9fd5
	ret			;9fd7
flecha_arriba:		; Arriba: a la fila 0 (24 puntos mas arriba)
	ld a,(iy+003h)		;9fd8   ; la fila de la flecha: el byte de color del primer sprite (+3)
	and a			;9fdb   ; ya en la 0
	jr z,L_9FD5		;9fdc
	ld (iy+003h),000h		;9fde   ; fila 0
	ld a,(iy+000h)		;9fe2   ; 24 puntos mas arriba
	sub 018h		;9fe5
	ld (iy+000h),a		;9fe7
	jr $+122		;9fea
flecha_derecha:		; Derecha: columna + 1 (de la 2 de la fila 0 pasa a la fila 1)
	ld a,(iy+007h)		;9fec
	cp 002h		;9fef
	jr nz,flecha_partida		;9ff1
	call 0a03ah		;9ff3   ; b03 flecha_izquierda: Izquierda
	call 0a03ah		;9ff6   ; b03 flecha_izquierda: Izquierda
	call 0a01fh		;9ff9   ; b03 flecha_abajo: Abajo
	jr $+104		;9ffc
flecha_partida:		; Sigue en b03:A000 (la instruccion de 9FFF esta partida entre los dos bancos)
	ld b,a			;9ffe

; ----------------------------------------------------------------------
; DATOS instruccion_partida: El 0xFD de `ld a,(iy+3)`: sus otros dos bytes son
;   los dos primeros del banco 3 (b03:A000)
;   0x9fff..0xa000  (1 bytes)
DATA_instruccion_partida:
	defb 0fdh	; 9fff
