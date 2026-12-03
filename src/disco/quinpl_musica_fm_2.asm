; ==========================================================================
; QUINPL - disquete MSX2+ - musica_fm_2
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a400


; ======================================================================
; CODIGO 0xa400..0xa46e  (110 bytes)
; ======================================================================


L_A400:
	jp fm		;a400
opll_instrumento_propio:		; Los 8 registros del instrumento propio del OPLL (R#0-R#7) desde 0xBE10 [b14:600A]
	ld hl,0be10h		;a403   ; 0xBE10 instrumento propio (8 bytes)
	ld c,000h		;a406
	ld b,008h		;a408
L_A40A:
	ld a,c			;a40a
	out (07ch),a		;a40b
	call opll_espera		;a40d   ; opll_espera: La espera entre los dos `out`
	ld a,(hl)			;a410
	out (07dh),a		;a411
	inc c			;a413
	inc hl			;a414
	djnz L_A40A		;a415
	ret			;a417
opll_volumenes:		; Los volumenes de los canales 0-6 (R#0x30-0x36) con el volumen general (0xBE0D); y los de la bateria (R#0x36-0x38) [b14:601F]
	ld hl,0be18h		;a418   ; 0xBE18 volumenes de los canales
	ld c,030h		;a41b
	ld b,007h		;a41d
L_A41F:
	push bc			;a41f   ; guarda la cuenta
	ld a,(hl)			;a420   ; el volumen del canal
	call opll_volumen		;a421   ; opll_volumen: El nibble bajo de A es el volumen
	pop bc			;a424
	inc hl			;a425   ; canal siguiente
	inc c			;a426   ; su registro siguiente
	djnz L_A41F		;a427   ; los siete
	ld a,002h		;a429   ; la bateria: 2
	ld c,036h		;a42b   ; desde R#0x36
	call opll_volumen		;a42d   ; opll_volumen: El nibble bajo de A es el volumen
	ld b,a			;a430
	and 00fh		;a431   ; el nibble bajo...
	sla a		;a433   ; ...arriba
	sla a		;a435
	sla a		;a437
	sla a		;a439
	add a,b			;a43b   ; y abajo tambien: los dos tambores del registro
	inc c			;a43c
	call opll_escribe		;a43d   ; opll_escribe: Registro C del OPLL = A
	inc c			;a440
	call opll_escribe		;a441   ; opll_escribe: Registro C del OPLL = A
	ret			;a444
opll_escribe:		; Registro C del OPLL = A (puerto 0x7C el registro, 0x7D el valor) [b14:604C]
	ld b,a			;a445   ; registro C del OPLL = A (como b14:604C)
	ld a,c			;a446
	out (07ch),a		;a447   ; el registro
	call opll_espera		;a449   ; opll_espera: La espera entre los dos `out`
	ld a,b			;a44c
	out (07dh),a		;a44d   ; el valor
	ld a,b			;a44f
	ret			;a450
opll_volumen:		; El nibble bajo de A es el volumen (0 = el mas alto): se le suma 15 - 0xBE0D (tope 15) y se escribe en el registro C [b14:6058]
	ld b,a			;a451
	ld a,(0be0dh)		;a452   ; 0xBE0D volumen general (15 = todo)
	ld e,a			;a455
	ld a,00fh		;a456   ; 15 - volumen general: lo que se le suma (en el OPLL, mas es mas bajo)
	sub e			;a458
	ld e,a			;a459
	ld a,b			;a45a
	and 00fh		;a45b   ; el volumen de la nota
	add a,e			;a45d
	cp 00fh		;a45e   ; tope 15 (callado)
	jr c,L_A464		;a460
	ld a,00fh		;a462   ; 15
L_A464:
	ld e,a			;a464
	ld a,b			;a465
	and 0f0h		;a466
	add a,e			;a468
	call opll_escribe		;a469   ; opll_escribe: Registro C del OPLL = A
	ret			;a46c
opll_espera:		; La espera entre los dos `out`: un `ret` [b14:6074]
	ret			;a46d

; ----------------------------------------------------------------------
; DATOS sin identificar  0xa46e..0xa475  (7 bytes)
DATA_A46E:
	defb 0c9h,020h,003h,030h,005h,0c0h,001h	; a46e

; ======================================================================
; CODIGO 0xa475..0xa496  (33 bytes)
; ======================================================================


opll_bateria_tonos:		; R#0x0E = A y las frecuencias fijas de la bateria (0xA46F: R#0x16-0x18 y R#0x26-0x28) [b14:607C]
	ld c,00eh		;a475
	call opll_escribe		;a477   ; opll_escribe: Registro C del OPLL = A
	ld de,0a46fh		;a47a
	ld b,003h		;a47d
	ld l,016h		;a47f
	ld h,026h		;a481
L_A483:
	push bc			;a483
	ld a,(de)			;a484
	inc de			;a485
	ld c,l			;a486
	call opll_escribe		;a487   ; opll_escribe: Registro C del OPLL = A
	ld a,(de)			;a48a
	inc de			;a48b
	ld c,h			;a48c
	call opll_escribe		;a48d   ; opll_escribe: Registro C del OPLL = A
	inc l			;a490
	inc h			;a491
	pop bc			;a492
	djnz L_A483		;a493
	ret			;a495

; ----------------------------------------------------------------------
; DATOS frecuencias_fm: Los F-Number del OPLL de las doce notas (palabras de 9
;   bits: 0x157, 0x2B5 ... 0x343) [b14:609D]
;   0xa496..0xa4ae  (24 bytes)
DATA_frecuencias_fm:
	defb 057h,001h,0b5h,002h,0c0h,002h,0cch,002h,0d8h,002h,0e5h,002h,0f2h,002h,001h,003h	; a496  W...............
	defb 010h,003h,020h,003h,031h,003h,043h,003h	; a4a6  .. .1.C.

; ======================================================================
; CODIGO 0xa4ae..0xa9e2  (1332 bytes)
; ======================================================================


fm:		; Un cuadro con MSX-MUSIC: la musica pedida (si es mas importante que la que suena), el efecto pedido y los seis canales FM de 0xBE20 (48 bytes) y la bateria [b14:60B5, la rutina cambia en el disco]
	ld a,(0bdd2h)		;a4ae   ; 0xBDD2 pedida contra 0xBDD3 sonando: gana el numero mas alto
	and a			;a4b1
	jr z,fm_efecto		;a4b2
	ld a,(0bdd3h)		;a4b4   ; 0xBDD3 musica sonando
	and a			;a4b7
	jr z,fm_musica_nueva		;a4b8
	ld b,a			;a4ba
	ld a,(0bdd2h)		;a4bb   ; 0xBDD2 musica pedida
	cp b			;a4be
	jr c,L_A4C6		;a4bf
	jr fm_efecto		;a4c1
fm_musica_nueva:		; La pedida pasa a sonar y empieza (0xA871) [b14:60CA]
	ld a,(0bdd2h)		;a4c3   ; 0xBDD2 musica pedida
L_A4C6:
	ld (0bdd3h),a		;a4c6   ; 0xBDD3 musica sonando
	xor a			;a4c9
	ld (0bdd2h),a		;a4ca   ; 0xBDD2 musica pedida
	call fm_empieza_musica		;a4cd   ; fm_empieza_musica: Empieza la musica 0xBDD3
fm_efecto:		; El efecto pedido (0xBDD0) pasa a sonar (0xBDD1) y empieza (0xA92C) [b14:60D7]
	ld a,(0bdd0h)		;a4d0   ; 0xBDD0 efecto pedido
	and a			;a4d3
	jr z,fm_canales		;a4d4
	ld a,(0bdd0h)		;a4d6   ; 0xBDD0 efecto pedido
	ld (0bdd1h),a		;a4d9   ; 0xBDD1 efecto sonando
	xor a			;a4dc
	ld (0bdd0h),a		;a4dd   ; 0xBDD0 efecto pedido
	call fm_empieza_efecto		;a4e0   ; fm_empieza_efecto: Empieza el efecto 0xBDD1
fm_canales:		; Los seis canales: leer la pista (0xA60D), tecla (0xA4FF) y tono (0xA52B) [b14:60EA]
	ld iy,0be20h		;a4e3   ; 0xBE20 canal FM 0
	ld b,006h		;a4e7
L_A4E9:
	push bc			;a4e9
	call fm_pista		;a4ea   ; fm_pista: Si toca
	call fm_tecla_nota		;a4ed   ; fm_tecla_nota: Al empezar nota
	call fm_tono		;a4f0   ; fm_tono: Si hay vibrato
	ld de,00030h		;a4f3
	add iy,de		;a4f6
	pop bc			;a4f8
	djnz L_A4E9		;a4f9
	call bateria		;a4fb   ; bateria: La pista de bateria
	ret			;a4fe
fm_tecla_nota:		; Al empezar nota (+0 = 2): su frecuencia (+6, +7) a +0x22, +0x23 y la tecla puesta (0x10) [b14:6106]
	ld a,(iy+000h)		;a4ff   ; +0x00 estado (0 libre, 1 leer, 2 nota nueva, 3 sonando)
	and a			;a502
	ret z			;a503
	cp 002h		;a504
	jr nz,fm_tecla_suelta		;a506
	inc a			;a508
	ld (iy+000h),a		;a509   ; +0x00 estado (0 libre, 1 leer, 2 nota nueva, 3 sonando)
	ld a,(iy+006h)		;a50c   ; +0x06 frecuencia (baja)
	ld (iy+022h),a		;a50f   ; +0x22 frecuencia escrita (baja)
	ld a,(iy+007h)		;a512   ; +0x07 frecuencia (alta)
	ld (iy+023h),a		;a515   ; +0x23 frecuencia escrita (alta)
	ld (iy+00fh),010h		;a518   ; +0x0F cambio de tecla (0x10 dentro, 0x80 fuera)
	ret			;a51c
fm_tecla_suelta:		; Al acabar (+4 = 2): tecla quitada (0x80) [b14:6124]
	ld a,(iy+004h)		;a51d   ; +0x04 tecla (1 dentro, 2 fuera)
	cp 002h		;a520
	ret nz			;a522
	inc (iy+004h)		;a523   ; +0x04 tecla (1 dentro, 2 fuera)
	ld (iy+00fh),080h		;a526   ; +0x0F cambio de tecla (0x10 dentro, 0x80 fuera)
	ret			;a52a
fm_tono:		; Si hay vibrato (+0x13) o cambio de tecla (+0x0F): R#0x20+canal (tecla, octava, bit 8) y R#0x10+canal (frecuencia baja) [b14:6132]
	ld a,(iy+013h)		;a52b   ; +0x13 vibrato
	and a			;a52e
	jr nz,fm_tono_escribe		;a52f
	ld a,(iy+00fh)		;a531   ; +0x0F cambio de tecla (0x10 dentro, 0x80 fuera)
	and a			;a534
	ret z			;a535
fm_tono_escribe:		; Escribe los dos registros del canal (+0x25, +0x24) [b14:613D]
	ld a,(iy+022h)		;a536   ; +0x22 frecuencia escrita (baja)
	ld l,a			;a539
	ld a,(iy+023h)		;a53a   ; +0x23 frecuencia escrita (alta)
	ld h,a			;a53d
	ld c,h			;a53e
	ld a,(iy+00fh)		;a53f   ; +0x0F cambio de tecla (0x10 dentro, 0x80 fuera)
	and 07fh		;a542
	or c			;a544
	ld c,(iy+025h)		;a545   ; +0x25 registro de tecla (0x20+n)
	call opll_escribe		;a548   ; opll_escribe: Registro C del OPLL = A
	ld a,l			;a54b
	ld c,(iy+024h)		;a54c   ; +0x24 registro de frecuencia (0x10+n)
	call opll_escribe		;a54f   ; opll_escribe: Registro C del OPLL = A
	ret			;a552

; ----------------------------------------------------------------------
; ===== La bateria =====
; ----------------------------------------------------------------------
bateria:		; La pista de bateria (0xBF40): cada golpe dura lo que diga el tempo (0xA9E2) [b14:615A]
	ld iy,0bf40h		;a553   ; 0xBF40 pista de bateria
	ld a,(iy+000h)		;a557   ; +0x00 estado (0 libre, 1 leer, 2 nota nueva, 3 sonando)
	and a			;a55a
	ret z			;a55b
	cp 001h		;a55c
	jr nz,bateria_paso		;a55e
	inc (iy+000h)		;a560   ; +0x00 estado (0 libre, 1 leer, 2 nota nueva, 3 sonando)
	ld a,(0be0ch)		;a563   ; 0xBE0C tempo
	ld hl,0a9e2h		;a566
	call tabla_b14		;a569   ; tabla_b14: A =
	ld (iy+005h),a		;a56c   ; +0x05 duracion
	ld (iy+003h),a		;a56f   ; +0x03 cuenta de la tecla
	jr bateria_frase		;a572
bateria_paso:		; Cuenta atras; al acabarse, el golpe siguiente de la pista; 0xFF: se acaba la frase y se pasa a la siguiente [b14:617B]
	dec (iy+003h)		;a574   ; +0x03 cuenta de la tecla
	jr nz,bateria_suelta		;a577
	ld (iy+007h),000h		;a579   ; +0x07 frecuencia (alta)
	ld a,(iy+005h)		;a57d   ; +0x05 duracion
	ld (iy+003h),a		;a580   ; +0x03 cuenta de la tecla
	ld e,(iy+001h)		;a583   ; +0x01 pista (baja)
	ld d,(iy+002h)		;a586   ; +0x02 pista (alta)
	ld a,(de)			;a589
	cp 0ffh		;a58a
	jr nz,bateria_golpe		;a58c
	ld hl,0a9e2h		;a58e
	ld a,(0be0ch)		;a591   ; 0xBE0C tempo
	call tabla_b14		;a594   ; tabla_b14: A =
	ld (iy+005h),a		;a597   ; +0x05 duracion
	ld (iy+003h),a		;a59a   ; +0x03 cuenta de la tecla
bateria_frase:		; La frase siguiente de la lista (+0x0A, +0x0B): 0xFF vuelve al principio de la lista (+8, +9); 0xFE nn nn salta [b14:61A4]
	ld e,(iy+00ah)		;a59d   ; +0x0A vuelta de la frase (baja)
	ld d,(iy+00bh)		;a5a0   ; +0x0B vuelta de la frase (alta)
	ld a,(de)			;a5a3
	cp 0ffh		;a5a4
	jr z,bateria_vuelta		;a5a6
	cp 0feh		;a5a8
	jr nz,bateria_nueva		;a5aa
	inc de			;a5ac
	ld a,(de)			;a5ad
	ld (iy+00ah),a		;a5ae   ; +0x0A vuelta de la frase (baja)
	inc de			;a5b1
	ld a,(de)			;a5b2
	ld (iy+00bh),a		;a5b3   ; +0x0B vuelta de la frase (alta)
	jp bateria_frase		;a5b6   ; bateria_frase: La frase siguiente de la lista
bateria_vuelta:		; Al principio de la lista [b14:61C0]
	ld a,(iy+008h)		;a5b9   ; +0x08 principio (bajo)
	ld (iy+00ah),a		;a5bc   ; +0x0A vuelta de la frase (baja)
	ld a,(iy+009h)		;a5bf   ; +0x09 principio (alto)
	ld (iy+00bh),a		;a5c2   ; +0x0B vuelta de la frase (alta)
	jr bateria_frase		;a5c5
bateria_nueva:		; La frase: su puntero de 0x88B7 [b14:61CE]
	inc de			;a5c7
	ld (iy+00ah),e		;a5c8   ; +0x0A vuelta de la frase (baja)
	ld (iy+00bh),d		;a5cb   ; +0x0B vuelta de la frase (alta)
	ld hl,0aaa5h		;a5ce
	call tabla_palabra_b14		;a5d1   ; tabla_palabra_b14: DE = palabra A de HL
	ld a,(de)			;a5d4
bateria_golpe:		; Los instrumentos del golpe (bits 0-4) con el modo bateria (bit 5) en R#0x0E [b14:61DC]
	and 01fh		;a5d5
	set 5,a		;a5d7
	ld (iy+006h),a		;a5d9   ; +0x06 frecuencia (baja)
	inc de			;a5dc
	ld (iy+001h),e		;a5dd   ; +0x01 pista (baja)
	ld (iy+002h),d		;a5e0   ; +0x02 pista (alta)
	jr bateria_escribe		;a5e3
bateria_suelta:		; Al cuadro siguiente los suelta [b14:61EC]
	cp 001h		;a5e5
	jr nz,bateria_suelta_2		;a5e7
	ld a,(iy+006h)		;a5e9   ; +0x06 frecuencia (baja)
	cp 022h		;a5ec
	ret nz			;a5ee
	ld (iy+006h),020h		;a5ef   ; +0x06 frecuencia (baja)
	jr bateria_escribe		;a5f3
bateria_suelta_2:		; Los suelta (deja el bit 5 y el bombo) [b14:61FC]
	ld a,(iy+007h)		;a5f5   ; +0x07 frecuencia (alta)
	and a			;a5f8
	ret nz			;a5f9
	inc (iy+007h)		;a5fa   ; +0x07 frecuencia (alta)
	ld a,(iy+006h)		;a5fd   ; +0x06 frecuencia (baja)
	and 022h		;a600
	ld (iy+006h),a		;a602   ; +0x06 frecuencia (baja)
bateria_escribe:		; R#0x0E = A [b14:620C]
	ld b,a			;a605
	ld a,b			;a606
	ld c,00eh		;a607
	call opll_escribe		;a609   ; opll_escribe: Registro C del OPLL = A
	ret			;a60c

; ----------------------------------------------------------------------
; ===== Leer la pista de un canal FM =====
; ----------------------------------------------------------------------
fm_pista:		; Si toca (+0 = 1), lee la pista (+1, +2): ordenes de 0xF7 en adelante, notas y silencios [b14:6214]
	ld a,(iy+000h)		;a60d   ; canal libre: nada (como b14:6214)
	and a			;a610
	ret z			;a611
	cp 001h		;a612   ; sonando: la duracion
	jp nz,fm_duracion		;a614   ; fm_duracion: Mientras suena
	ld e,(iy+001h)		;a617   ; la pista
	ld d,(iy+002h)		;a61a   ; +0x02 pista (alta)
fm_orden:		; Ordenes (medidas en la cadena de `cp`): 0xFF fin, 0xFE punto de vuelta, 0xFD frase n veces, 0xFC tempo, 0xFB un byte (y tres mas si no es 0), 0xF7 instrumento propio [b14:6224]
	ld a,(de)			;a61d
	cp 0ffh		;a61e
	jp z,fm_fin		;a620   ; fm_fin: 0xFF
	cp 0feh		;a623
	jp z,fm_vuelta		;a625   ; fm_vuelta: 0xFE nn nn
	cp 0fdh		;a628
	jp z,fm_frase		;a62a   ; fm_frase: 0xFD n nn nn
	cp 0fch		;a62d
	jp z,fm_tempo		;a62f   ; fm_tempo: 0xFC n
	cp 0fbh		;a632
	jp z,fm_fb		;a634   ; fm_fb: 0xFB n
	cp 0f7h		;a637
	jp z,fm_instrumento		;a639   ; fm_instrumento: 0xF7
	cp 0f0h		;a63c
	jr nz,fm_nota		;a63e
	inc de			;a640
	jr fm_orden		;a641
fm_nota:		; Nota o silencio: el nibble alto es la nota (0 = silencio) y el bajo la duracion (0x0F: la da el byte de despues) [b14:624A]
	push af			;a643
	ld (iy+01ah),000h		;a644   ; +0x1A vibrato (bajo)
	ld (iy+01bh),000h		;a648   ; +0x1B vibrato (alto)
	ld (iy+018h),000h		;a64c   ; +0x18 paso del vibrato
	ld a,(iy+014h)		;a650   ; +0x14 velocidad del vibrato
	ld (iy+017h),a		;a653   ; +0x17 cuenta del vibrato
	pop af			;a656
	and 0f0h		;a657
	and a			;a659
	jr nz,fm_nota_tecla		;a65a
	ld a,(iy+028h)		;a65c   ; +0x28 numero de canal
	cp 003h		;a65f
	jr nz,fm_silencio		;a661
	ld a,(0bdd1h)		;a663   ; 0xBDD1 efecto sonando
	and a			;a666
	jp nz,fm_nota_tecla		;a667   ; fm_nota_tecla: Nota
fm_silencio:		; Silencio: tecla fuera (+4 = 2) y su duracion [b14:6271]
	ld (iy+004h),002h		;a66a   ; +0x04 tecla (1 dentro, 2 fuera)
	ld a,(de)			;a66e
	and 00fh		;a66f
	cp 00fh		;a671
	jr nz,fm_silencio_tabla		;a673
	inc de			;a675
	ld a,(de)			;a676
	ld (iy+005h),a		;a677   ; +0x05 duracion
	ld (iy+000h),003h		;a67a   ; +0x00 estado (0 libre, 1 leer, 2 nota nueva, 3 sonando)
	jp fm_pista_sigue		;a67e   ; fm_pista_sigue: Guarda donde sigue la pista
fm_silencio_tabla:		; Duracion de la tabla del tempo (0xA9E5) [b14:6288]
	push af			;a681
	push de			;a682
	ld hl,0a9e5h		;a683
	ld a,(0be0ch)		;a686   ; 0xBE0C tempo
	call tabla_palabra_b14		;a689   ; tabla_palabra_b14: DE = palabra A de HL
	ex de,hl			;a68c
	pop de			;a68d
	pop af			;a68e
	call tabla_b14		;a68f   ; tabla_b14: A =
	ld (iy+005h),a		;a692   ; +0x05 duracion
	ld (iy+000h),003h		;a695   ; +0x00 estado (0 libre, 1 leer, 2 nota nueva, 3 sonando)
	jp fm_pista_sigue		;a699   ; fm_pista_sigue: Guarda donde sigue la pista
fm_nota_tecla:		; Nota: tecla dentro (+4 = 1) y su duracion [b14:62A3]
	ld (iy+004h),001h		;a69c   ; +0x04 tecla (1 dentro, 2 fuera)
	ld a,(de)			;a6a0
	and 00fh		;a6a1
	cp 00fh		;a6a3
	jr nz,fm_nota_tabla		;a6a5
	inc de			;a6a7
	ld a,(de)			;a6a8
	ld (iy+005h),a		;a6a9   ; +0x05 duracion
	dec a			;a6ac
	ld (iy+003h),a		;a6ad   ; +0x03 cuenta de la tecla
	ld (iy+02bh),000h		;a6b0   ; +0x2B cuenta de la nota
	jp fm_nota_octava		;a6b4   ; fm_nota_octava: El byte siguiente
fm_nota_tabla:		; Duracion de la tabla del tempo (0xAA18) [b14:62BE]
	push af			;a6b7   ; guarda A y DE
	push de			;a6b8
	ld a,(0be0ch)		;a6b9   ; 0xBE0C tempo
	ld hl,0aa18h		;a6bc   ; la tabla de duraciones de las notas
	call tabla_palabra_b14		;a6bf   ; tabla_palabra_b14: DE = palabra A de HL
	ex de,hl			;a6c2   ; la del tempo actual
	pop de			;a6c3
	pop af			;a6c4
	call tabla_b14		;a6c5   ; tabla_b14: A =
	ld (iy+003h),a		;a6c8   ; +0x03 cuenta de la tecla
	ld a,(de)			;a6cb   ; la nota
	and 00fh		;a6cc   ; su duracion (nibble bajo)
	push af			;a6ce
	push de			;a6cf
	ld hl,0a9e5h		;a6d0   ; la tabla de los silencios
	ld a,(0be0ch)		;a6d3   ; 0xBE0C tempo
	call tabla_palabra_b14		;a6d6   ; tabla_palabra_b14: DE = palabra A de HL
	ex de,hl			;a6d9
	pop de			;a6da
	pop af			;a6db
	call tabla_b14		;a6dc   ; tabla_b14: A =
	ld (iy+005h),a		;a6df   ; +0x05 duracion
fm_nota_octava:		; El byte siguiente: octava (nibble alto) o instrumento y volumen [b14:62E9]
	inc de			;a6e2
	ld a,(de)			;a6e3
	and 0f0h		;a6e4
	srl a		;a6e6   ; /2
	srl a		;a6e8   ; /4
	srl a		;a6ea   ; /8
	srl a		;a6ec
	and a			;a6ee
	jr nz,fm_nota_frecuencia		;a6ef
	ld a,(de)			;a6f1
	and 00fh		;a6f2
	ld (iy+007h),a		;a6f4   ; +0x07 frecuencia (alta)
	inc de			;a6f7
	ld a,(de)			;a6f8
	ld (iy+006h),a		;a6f9   ; +0x06 frecuencia (baja)
	jr fm_nota_hecha		;a6fc
fm_nota_frecuencia:		; La frecuencia de la nota [b14:6305]
	ld a,(de)			;a6fe
	and 00fh		;a6ff
	ld hl,0a496h		;a701
	add a,a			;a704
	call tabla_b14		;a705   ; tabla_b14: A =
	ld (iy+006h),a		;a708   ; +0x06 frecuencia (baja)
	inc hl			;a70b
	ld b,(hl)			;a70c
	ld a,(de)			;a70d
	and 0f0h		;a70e
	srl a		;a710   ; /2
	srl a		;a712   ; /4
	srl a		;a714   ; /8
	srl a		;a716
	dec a			;a718
	sla a		;a719
	add a,b			;a71b
	ld (iy+007h),a		;a71c   ; +0x07 frecuencia (alta)
fm_nota_hecha:		; +0 = 2: empieza en el cuadro siguiente [b14:6326]
	ld (iy+000h),002h		;a71f   ; +0x00 estado (0 libre, 1 leer, 2 nota nueva, 3 sonando)
fm_pista_sigue:		; Guarda donde sigue la pista [b14:632A]
	inc de			;a723   ; guarda donde sigue la pista (como b14:632A)
	ld a,e			;a724
	ld (iy+001h),a		;a725   ; +0x01 pista (baja)
	ld a,d			;a728
	ld (iy+002h),a		;a729   ; +0x02 pista (alta)
	ret			;a72c
fm_fin:		; 0xFF: si hay que repetir (+0x10), vuelve al principio; si no, el canal se calla [b14:6334]
	ld a,(iy+010h)		;a72d   ; 0xFF: si repite, otra vuelta (como b14:6334)
	and a			;a730
	jr z,fm_fin_calla		;a731
	ld a,(iy+00ch)		;a733   ; vueltas - 1
	sub 001h		;a736
	ld (iy+00ch),a		;a738   ; +0x0C veces de la frase
	and a			;a73b
	jr z,fm_fin_repite		;a73c   ; a 0: se calla
	ld a,(iy+00dh)		;a73e   ; +0x0D frase (baja)
	ld (iy+001h),a		;a741   ; +0x01 pista (baja)
	ld a,(iy+00eh)		;a744   ; +0x0E frase (alta)
	ld (iy+002h),a		;a747   ; +0x02 pista (alta)
	jp fm_pista		;a74a   ; fm_pista: Si toca
fm_fin_repite:		; Vuelve al principio guardado [b14:6354]
	ld a,(iy+00ah)		;a74d   ; al principio guardado (como b14:6354)
	ld (iy+001h),a		;a750   ; +0x01 pista (baja)
	ld a,(iy+00bh)		;a753   ; +0x0B vuelta de la frase (alta)
	ld (iy+002h),a		;a756   ; +0x02 pista (alta)
	ld (iy+000h),001h		;a759   ; a leer
	ld (iy+010h),000h		;a75d   ; +0x10 repetir
	jp fm_pista		;a761   ; fm_pista: Si toca
fm_fin_calla:		; Se calla el canal; si es un efecto, se devuelve el canal a la musica (0xA992) [b14:636B]
	ld a,(iy+028h)		;a764   ; +0x28 numero de canal
	cp 003h		;a767
	jr nz,fm_fin_efecto		;a769
	xor a			;a76b
	ld (0bdd1h),a		;a76c   ; 0xBDD1 efecto sonando
	ld b,020h		;a76f
	jr fm_calla		;a771
fm_fin_efecto:		; El efecto acabo [b14:637A]
	jp L_A992		;a773   ; fm_silencio_total: Todo callado
fm_calla:		; Canal a cero [b14:637D]
	push iy		;a776
	pop hl			;a778   ; HL = la ficha
fm_calla_bucle:		; Los 48 bytes del canal a cero [b14:6380]
	ld (hl),000h		;a779
	inc hl			;a77b
	djnz fm_calla_bucle		;a77c
	ret			;a77e
fm_vuelta:		; 0xFE nn nn: nuevo principio (+8, +9) y sigue alli [b14:6386]
	inc de			;a77f   ; 0xFE nn nn: nuevo principio (como b14:6386)
	ld a,(de)			;a780
	ld (iy+008h),a		;a781   ; +0x08 principio (bajo)
	ld (iy+001h),a		;a784   ; +0x01 pista (baja)
	inc de			;a787   ; y sigue alli
	ld a,(de)			;a788
	ld (iy+009h),a		;a789   ; +0x09 principio (alto)
	ld (iy+002h),a		;a78c   ; +0x02 pista (alta)
	jp fm_pista		;a78f   ; fm_pista: Si toca
fm_frase:		; 0xFD n nn nn: toca la frase de nn n veces (guarda la vuelta en +0x0A, +0x0B y la cuenta en +0x0C) [b14:6399]
	inc de			;a792   ; 0xFD n nn nn: la frase n veces (como b14:6399)
	ld a,(de)			;a793   ; las veces
	ld (0be04h),a		;a794   ; 0xBE04 veces de la frase (orden 0xFD)
	inc de			;a797
	ld a,(de)			;a798   ; la frase (baja)
	ld (0be05h),a		;a799   ; 0xBE05 frase (baja)
	inc de			;a79c   ; la frase
	ld a,(de)			;a79d   ; la frase (alta)
	ld (0be06h),a		;a79e   ; 0xBE06 frase (alta)
	inc de			;a7a1
	ld a,e			;a7a2
	ld (iy+00ah),a		;a7a3   ; +0x0A vuelta de la frase (baja)
	ld a,d			;a7a6
	ld (iy+00bh),a		;a7a7   ; +0x0B vuelta de la frase (alta)
	ld a,(0be04h)		;a7aa   ; 0xBE04 veces de la frase (orden 0xFD)
	ld (iy+00ch),a		;a7ad   ; +0x0C veces de la frase
	ld a,(0be05h)		;a7b0   ; 0xBE05 frase (baja)
	ld (iy+001h),a		;a7b3   ; +0x01 pista (baja)
	ld (iy+00dh),a		;a7b6   ; +0x0D frase (baja)
	ld a,(0be06h)		;a7b9   ; 0xBE06 frase (alta)
	ld (iy+002h),a		;a7bc   ; +0x02 pista (alta)
	ld (iy+00eh),a		;a7bf   ; +0x0E frase (alta)
	ld (iy+010h),001h		;a7c2   ; +0x10 repetir
	jp fm_pista		;a7c6   ; fm_pista: Si toca
fm_tempo:		; 0xFC n: tempo (0xBE0C) [b14:63D0]
	inc de			;a7c9
	ld a,(de)			;a7ca
	ld (0be0ch),a		;a7cb   ; 0xBE0C tempo
	inc de			;a7ce
	jp fm_orden		;a7cf   ; fm_orden: Ordenes
fm_fb:		; 0xFB n: si n no es 0, se salta tres bytes mas [b14:63D9]
	inc de			;a7d2
	ld a,(de)			;a7d3
	and a			;a7d4   ; 0: nada mas
	jr z,fm_orden_sigue		;a7d5
	inc de			;a7d7   ; si no, tres bytes que no se usan
	inc de			;a7d8
	inc de			;a7d9
fm_orden_sigue:		; Byte siguiente [b14:63E1]
	inc de			;a7da
	jp fm_orden		;a7db   ; fm_orden: Ordenes
fm_instrumento:		; 0xF7: instrumento propio (8 bytes) al OPLL [b14:63E5]
	inc de			;a7de   ; el numero de instrumento
	ld a,(de)			;a7df
	cp 010h		;a7e0   ; de 0x10 en adelante, uno propio
	jr nc,fm_instrumento_resta		;a7e2
	sla a		;a7e4   ; los de la ROM del OPLL: el numero en el nibble alto
	sla a		;a7e6
	sla a		;a7e8
	sla a		;a7ea
	ld b,a			;a7ec
	ld a,(iy+027h)		;a7ed   ; con el volumen del canal (+0x27)
	and 00fh		;a7f0
	add a,b			;a7f2
	ld (iy+027h),a		;a7f3   ; guarda
	inc de			;a7f6   ; byte siguiente
	ld hl,0be18h		;a7f7   ; 0xBE18 volumenes de los canales
	ld a,(iy+028h)		;a7fa   ; +0x28 numero de canal
	call tabla_b14		;a7fd   ; tabla_b14: A =
	ld a,(iy+027h)		;a800   ; instrumento y volumen
	ld (hl),a			;a803
	push de			;a804
	ld c,(iy+028h)		;a805   ; +0x28 numero de canal
	call opll_volumen		;a808   ; opll_volumen: El nibble bajo de A es el volumen
	pop de			;a80b
	jp fm_orden		;a80c   ; fm_orden: Ordenes
fm_instrumento_resta:		; Indice - 0x10 [b14:6416]
	sub 010h		;a80f   ; los propios empiezan en 0x10
	ld hl,0ab47h		;a811   ; la tabla de instrumentos propios (0xAB47), 8 bytes cada uno
	push de			;a814
	ld de,00008h		;a815
	ld b,a			;a818
	and a			;a819
	jr z,fm_instrumento_copia		;a81a   ; el 0x10: el primero
fm_instrumento_ptr:		; Su puntero [b14:6423]
	add hl,de			;a81c
	djnz fm_instrumento_ptr		;a81d
fm_instrumento_copia:		; Los 8 bytes a 0xBE10 y al OPLL [b14:6426]
	ld de,0be10h		;a81f   ; 0xBE10 instrumento propio (8 bytes)
	ld bc,00008h		;a822
	ldir		;a825
	call opll_instrumento_propio		;a827   ; opll_instrumento_propio: Los 8 registros del instrumento propio del OPLL
	pop de			;a82a
	inc de			;a82b
	jp fm_orden		;a82c   ; fm_orden: Ordenes
fm_duracion:		; Mientras suena (+0 = 3): cuenta atras de la duracion (+5); al acabar, lee la siguiente [b14:6436]
	dec (iy+005h)		;a82f   ; +0x05 duracion
	jr nz,fm_tecla_fuera		;a832
	ld a,(iy+003h)		;a834   ; +0x03 cuenta de la tecla
	and a			;a837
	jr nz,fm_duracion_fin		;a838
	ld a,(iy+004h)		;a83a   ; +0x04 tecla (1 dentro, 2 fuera)
	cp 001h		;a83d
	jr nz,fm_duracion_fin		;a83f
	ld a,(iy+028h)		;a841   ; +0x28 numero de canal
	add a,020h		;a844
	ld c,a			;a846
	ld a,(iy+023h)		;a847   ; +0x23 frecuencia escrita (alta)
	and 00fh		;a84a
	call opll_escribe		;a84c   ; opll_escribe: Registro C del OPLL = A
fm_duracion_fin:		; A leer [b14:6456]
	ld (iy+000h),001h		;a84f   ; +0x00 estado (0 libre, 1 leer, 2 nota nueva, 3 sonando)
	jp fm_pista		;a853   ; fm_pista: Si toca
fm_tecla_fuera:		; La tecla se suelta un poco antes (+4) [b14:645D]
	ld a,(iy+004h)		;a856   ; +0x04 tecla (1 dentro, 2 fuera)
	and a			;a859
	jr nz,fm_tecla_cuenta		;a85a
	ret			;a85c
fm_tecla_cuenta:		; Cuenta [b14:6464]
	cp 001h		;a85d
	jr nz,fm_nada		;a85f
	ld a,(iy+003h)		;a861   ; +0x03 cuenta de la tecla
	and a			;a864
	ret z			;a865
	dec a			;a866
	ld (iy+003h),a		;a867   ; +0x03 cuenta de la tecla
	ret nz			;a86a
	ld (iy+004h),002h		;a86b   ; +0x04 tecla (1 dentro, 2 fuera)
	ret			;a86f
fm_nada:		; Nada [b14:6477]
	ret			;a870
fm_empieza_musica:		; Empieza la musica 0xBDD3 (FM): volumen general 15, canales a cero, sus registros, los instrumentos de la cancion y las seis pistas y la de bateria (0xAB31) [b14:6478]
	ld a,00fh		;a871
	ld (0be0dh),a		;a873   ; 0xBE0D volumen general (15 = todo)
	ld hl,0be20h		;a876   ; 0xBE20 canal FM 0
	ld de,0be21h		;a879
	ld (hl),000h		;a87c
	ld bc,0014fh		;a87e
	ldir		;a881
	call L_A9B8		;a883   ; fm_canales_registros: Los registros de cada canal
	xor a			;a886
	ld (0be0ch),a		;a887   ; 0xBE0C tempo
	ld hl,0aa9bh		;a88a
	ld a,(0bdd3h)		;a88d   ; 0xBDD3 musica sonando
	call tabla_palabra_b14		;a890   ; tabla_palabra_b14: DE = palabra A de HL
	ld hl,0be18h		;a893   ; 0xBE18 volumenes de los canales
	ld b,006h		;a896
fm_instrumentos_cancion:		; Los numeros de instrumento de la cancion + 2 (los tonos de la bateria) [b14:649F]
	ld a,(de)			;a898
	add a,002h		;a899
	ld (hl),a			;a89b
	inc hl			;a89c
	inc de			;a89d
	djnz fm_instrumentos_cancion		;a89e
	ld a,(0bdd3h)		;a8a0   ; 0xBDD3 musica sonando
	ld hl,0ab31h		;a8a3
	call tabla_palabra_b14		;a8a6   ; tabla_palabra_b14: DE = palabra A de HL
	ex de,hl			;a8a9
	ld de,0be10h		;a8aa   ; 0xBE10 instrumento propio (8 bytes)
	ld bc,00008h		;a8ad
	ldir		;a8b0
	call opll_instrumento_propio		;a8b2   ; opll_instrumento_propio: Los 8 registros del instrumento propio del OPLL
	ld iy,0be20h		;a8b5   ; 0xBE20 canal FM 0
	ld hl,0aa55h		;a8b9
	ld a,(0bdd3h)		;a8bc   ; 0xBDD3 musica sonando
	ld b,a			;a8bf
	xor a			;a8c0
fm_cancion_x14:		; Cada cancion ocupa 14 bytes en su tabla: seis pistas y la bateria [b14:64C8]
	add a,00eh		;a8c1
	djnz fm_cancion_x14		;a8c3
	add a,l			;a8c5   ; HL + A
	jr nc,fm_pistas		;a8c6
	inc h			;a8c8   ; acarreo
fm_pistas:		; Seis canales: su pista (+1, +2) y el principio para repetir (+8, +9) [b14:64D0]
	ld l,a			;a8c9
	ld b,006h		;a8ca
fm_pista_una:		; Una pista; si empieza por 0xFF, el canal no suena [b14:64D3]
	ld a,(hl)			;a8cc   ; la pista (baja)
	ld (iy+001h),a		;a8cd   ; +0x01 pista (baja)
	ld (iy+008h),a		;a8d0   ; +0x08 principio (bajo)
	ld e,a			;a8d3
	inc hl			;a8d4
	ld a,(hl)			;a8d5   ; la pista (alta)
	ld (iy+002h),a		;a8d6   ; +0x02 pista (alta)
	ld (iy+009h),a		;a8d9   ; +0x09 principio (alto)
	ld d,a			;a8dc
	ld a,(de)			;a8dd   ; su primer byte
	cp 0ffh		;a8de   ; 0xFF: el canal no suena
	jr z,fm_pista_siguiente		;a8e0
	ld (iy+000h),001h		;a8e2   ; +0x00 estado (0 libre, 1 leer, 2 nota nueva, 3 sonando)
	push hl			;a8e6   ; guarda HL
	ld hl,0be18h		;a8e7   ; 0xBE18 volumenes de los canales
	ld a,(iy+028h)		;a8ea   ; +0x28 numero de canal
	add a,l			;a8ed
	ld l,a			;a8ee
	ld a,(hl)			;a8ef   ; el instrumento y volumen de la cancion
	ld (iy+027h),a		;a8f0   ; en +0x27
	and 00fh		;a8f3   ; el volumen
	ld (iy+020h),a		;a8f5   ; en +0x20
	ld (iy+00fh),010h		;a8f8   ; +0x0F cambio de tecla (0x10 dentro, 0x80 fuera)
	pop hl			;a8fc
fm_pista_siguiente:		; Canal siguiente (48 bytes) y al final la bateria (0xBF40) [b14:6504]
	ld de,00030h		;a8fd   ; canal siguiente (48 bytes)
	inc hl			;a900
	add iy,de		;a901
	djnz fm_pista_una		;a903
	ld a,(hl)			;a905   ; la pista de bateria (baja)
	ld (iy+008h),a		;a906   ; +0x08 principio (bajo)
	ld (iy+00ah),a		;a909   ; +0x0A vuelta de la frase (baja)
	ld e,a			;a90c
	inc hl			;a90d
	ld a,(hl)			;a90e   ; la alta
	ld (iy+009h),a		;a90f   ; +0x09 principio (alto)
	ld (iy+00bh),a		;a912   ; +0x0B vuelta de la frase (alta)
	ld d,a			;a915
	ld a,(de)			;a916   ; su primer byte
	cp 0ffh		;a917   ; 0xFF: sin bateria
	jr z,fm_volumenes		;a919
	ld (iy+000h),001h		;a91b   ; +0x00 estado (0 libre, 1 leer, 2 nota nueva, 3 sonando)
	ld a,(0be1eh)		;a91f   ; el tempo de la bateria
	ld (iy+020h),a		;a922
	call opll_bateria_tonos		;a925   ; opll_bateria_tonos: R#0x0E = A y las frecuencias fijas de la bateria
fm_volumenes:		; Los volumenes al OPLL [b14:652F]
	call opll_volumenes		;a928   ; opll_volumenes: Los volumenes de los canales 0-6
	ret			;a92b
fm_empieza_efecto:		; Empieza el efecto 0xBDD1: su pista (0xAA49) en el canal de efectos (0xBEB0), que le quita uno a la musica [b14:6533]
	ld hl,0beb0h		;a92c   ; 0xBEB0 canal de efectos
	ld de,0beb1h		;a92f
	ld (hl),000h		;a932
	ld bc,0001fh		;a934
	ldir		;a937
	ld iy,0beb0h		;a939   ; 0xBEB0 canal de efectos
	ld hl,0aa49h		;a93d
	ld a,(0bdd1h)		;a940   ; 0xBDD1 efecto sonando
	ld b,a			;a943
	xor a			;a944
efecto_x2:		; Indice por dos [b14:654C]
	add a,002h		;a945
	djnz efecto_x2		;a947
	add a,l			;a949   ; HL + A
	jr nc,efecto_pista		;a94a
	inc h			;a94c   ; acarreo
efecto_pista:		; Su pista y el canal en marcha [b14:6554]
	ld l,a			;a94d
	ld a,(hl)			;a94e
	ld (iy+001h),a		;a94f   ; +0x01 pista (baja)
	ld (iy+008h),a		;a952   ; +0x08 principio (bajo)
	inc hl			;a955
	ld a,(hl)			;a956
	ld (iy+002h),a		;a957   ; +0x02 pista (alta)
	ld (iy+009h),a		;a95a   ; +0x09 principio (alto)
	ld (iy+000h),001h		;a95d   ; +0x00 estado (0 libre, 1 leer, 2 nota nueva, 3 sonando)
	ld hl,0be18h		;a961   ; 0xBE18 volumenes de los canales
	ld a,(iy+028h)		;a964   ; +0x28 numero de canal
	add a,l			;a967
	ld l,a			;a968
	ld a,0f0h		;a969
	ld (iy+027h),a		;a96b
	ld (hl),a			;a96e
	and 00fh		;a96f
	ld (iy+020h),a		;a971
	ld (iy+00fh),010h		;a974   ; +0x0F cambio de tecla (0x10 dentro, 0x80 fuera)
	ld c,033h		;a978
	ld a,(iy+027h)		;a97a
	call opll_escribe		;a97d   ; opll_escribe: Registro C del OPLL = A
	ret			;a980
tabla_b14:		; A = (HL + A) [b14:6588]
	add a,l			;a981   ; HL + A
	jr nc,tabla_b14_lee		;a982
	inc h			;a984   ; acarreo
tabla_b14_lee:		; Lee [b14:658C]
	ld l,a			;a985
	ld a,(hl)			;a986
	ret			;a987
tabla_palabra_b14:		; DE = palabra A de HL [b14:658F]
	add a,a			;a988   ; x2: palabras
	add a,l			;a989   ; HL + A
	jr nc,tabla_palabra_b14_lee		;a98a
	inc h			;a98c
tabla_palabra_b14_lee:		; Lee [b14:6594]
	ld l,a			;a98d
	ld e,(hl)			;a98e
	inc hl			;a98f
	ld d,(hl)			;a990
	ret			;a991
L_A992:
	ld hl,0be00h		;a992   ; 0xBE00 estado del motor de sonido
	ld de,0be01h		;a995
	ld (hl),000h		;a998
	ld bc,001ffh		;a99a
	ldir		;a99d
	ld c,020h		;a99f
	ld d,009h		;a9a1
fm_teclas_fuera:		; R#0x20-0x28 a 0 [b14:65AA]
	xor a			;a9a3
	call opll_escribe		;a9a4   ; opll_escribe: Registro C del OPLL = A
	inc c			;a9a7
	dec d			;a9a8
	jr nz,fm_teclas_fuera		;a9a9
	xor a			;a9ab
	ld (0bdd2h),a		;a9ac   ; 0xBDD2 musica pedida
	ld (0bdd3h),a		;a9af   ; 0xBDD3 musica sonando
	ld (0bdd0h),a		;a9b2   ; 0xBDD0 efecto pedido
	ld (0bdd1h),a		;a9b5   ; 0xBDD1 efecto sonando
L_A9B8:
	push iy		;a9b8
fm_canales_registros:		; Los registros de cada canal: 0x10+n (frecuencia), 0x20+n (tecla), 0x30+n (instrumento y volumen) y su numero [b14:65BF]
	ld iy,0be20h		;a9ba   ; 0xBE20 canal FM 0
	ld b,006h		;a9be
	ld c,000h		;a9c0
	ld de,00030h		;a9c2
	ld a,010h		;a9c5
	ld h,020h		;a9c7
	ld l,030h		;a9c9
L_A9CB:
	ld (iy+024h),a		;a9cb   ; +0x24 registro de frecuencia (0x10+n)
	ld (iy+025h),h		;a9ce   ; +0x25 registro de tecla (0x20+n)
	ld (iy+026h),l		;a9d1   ; +0x26 registro de volumen (0x30+n)
	ld (iy+028h),c		;a9d4   ; +0x28 numero de canal
	inc a			;a9d7
	inc c			;a9d8
	inc h			;a9d9
	inc l			;a9da
	add iy,de		;a9db
	djnz L_A9CB		;a9dd
	pop iy		;a9df
	ret			;a9e1

; ----------------------------------------------------------------------
; DATOS sin identificar  0xa9e2..0xbc00  (4638 bytes)
DATA_A9E2:
	defb 008h,007h,006h,0ebh,0a9h,0fah,0a9h,009h,0aah,080h,060h,040h,030h,020h,018h,010h	; a9e2  ..........`@0 ..
	defb 00ch,008h,006h,004h,003h,002h,001h,001h,070h,054h,038h,02ah,01ch,015h,00eh,00ah	; a9f2  ........pT8*....
	defb 007h,005h,003h,002h,001h,001h,001h,060h,048h,030h,024h,018h,012h,00ch,009h,006h	; aa02  .......`H0$.....
	defb 004h,003h,002h,001h,001h,001h,01eh,0aah,02dh,0aah,03ch,0aah,060h,040h,030h,020h	; aa12  ........-.<.`@0
	defb 018h,010h,00ch,008h,006h,004h,003h,002h,001h,000h,000h,054h,038h,02ah,01ch,015h	; aa22  ...........T8*..
	defb 00eh,00ah,007h,005h,003h,002h,000h,000h,000h,000h,048h,030h,024h,018h,012h,00ch	; aa32  ..........H0$...
	defb 009h,006h,004h,003h,002h,000h,000h,000h,000h,029h,0afh,03bh,0afh,055h,0afh,085h	; aa42  .........)...U..
	defb 0afh,099h,0afh,0a9h,0afh,0cch,0afh,0deh,0afh,012h,0b0h,02ch,0b0h,082h,0b0h,08ah	; aa52  ...........,....
	defb 0b0h,04ah,0b2h,028h,0afh,096h,0b2h,028h,0afh,002h,0b3h,001h,0b3h,009h,0afh,096h	; aa62  .J.(...(........
	defb 0b3h,028h,0afh,0d9h,0b3h,028h,0afh,0f8h,0b3h,0f7h,0b3h,01eh,0afh,024h,0b4h,028h	; aa72  .(...(.......$.(
	defb 0afh,047h,0b4h,028h,0afh,06ah,0b4h,069h,0b4h,022h,0afh,091h,0b4h,028h,0afh,0a7h	; aa82  .G.(.j.i."...(..
	defb 0b4h,028h,0afh,0c8h,0b4h,0c7h,0b4h,025h,0afh,041h,0abh,03bh,0abh,041h,0abh,041h	; aa92  .(.....%.A...A.A
	defb 0abh,041h,0abh,057h,0abh,057h,0abh,068h,0abh,079h,0abh,08ah,0abh,09bh,0abh,0ach	; aaa2  .A.W.W.h.y......
	defb 0abh,0afh,0abh,0c6h,0abh,0d7h,0abh,0e8h,0abh,0f5h,0abh,002h,0ach,00fh,0ach,01ch	; aab2  ................
	defb 0ach,029h,0ach,036h,0ach,043h,0ach,050h,0ach,05dh,0ach,06eh,0ach,07fh,0ach,090h	; aac2  .).6.C.P.].n....
	defb 0ach,0a1h,0ach,0b2h,0ach,0bfh,0ach,0cch,0ach,0d9h,0ach,0e6h,0ach,0f3h,0ach,000h	; aad2  ................
	defb 0adh,00dh,0adh,01ah,0adh,027h,0adh,034h,0adh,041h,0adh,04ah,0adh,05bh,0adh,06ch	; aae2  .....'.4.A.J.[.l
	defb 0adh,07dh,0adh,08eh,0adh,09fh,0adh,0b0h,0adh,0c1h,0adh,0d2h,0adh,0e3h,0adh,0f4h	; aaf2  .}..............
	defb 0adh,005h,0aeh,016h,0aeh,027h,0aeh,038h,0aeh,049h,0aeh,05ah,0aeh,06bh,0aeh,07ch	; ab02  .....'.8.I.Z.k.|
	defb 0aeh,07ch,0aeh,07ch,0aeh,07ch,0aeh,07ch,0aeh,07ch,0aeh,08dh,0aeh,094h,0aeh,0a1h	; ab12  .|.|.|.|.|......
	defb 0aeh,0aeh,0aeh,0bbh,0aeh,0c8h,0aeh,0d5h,0aeh,0e2h,0aeh,0efh,0aeh,0fch,0aeh,047h	; ab22  ...............G
	defb 0abh,047h,0abh,04fh,0abh,04fh,0abh,04fh,0abh,0f0h,000h,030h,000h,000h,000h,0f0h	; ab32  .G.O.O.O...0....
	defb 000h,090h,000h,000h,000h,061h,061h,01dh,027h,063h,080h,0ffh,0f7h,061h,061h,016h	; ab42  .....aa.'c...aa.
	defb 060h,090h,070h,0f5h,0f5h,011h,000h,001h,000h,009h,000h,011h,000h,011h,000h,001h	; ab52  `.p.............
	defb 000h,009h,000h,001h,000h,0ffh,011h,000h,001h,000h,009h,000h,011h,000h,011h,000h	; ab62  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,019h,000h,009h,000h,001h,001h,012h,000h,019h	; ab72  ................
	defb 000h,001h,001h,001h,001h,002h,010h,0ffh,011h,000h,001h,001h,009h,000h,011h,000h	; ab82  ................
	defb 011h,001h,001h,000h,009h,000h,002h,000h,0ffh,019h,000h,009h,000h,001h,001h,012h	; ab92  ................
	defb 000h,019h,000h,001h,001h,001h,002h,001h,010h,0ffh,001h,001h,0ffh,012h,000h,000h	; aba2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abb2  ................
	defb 000h,000h,000h,0ffh,011h,000h,008h,000h,001h,000h,008h,000h,011h,000h,008h,000h	; abc2  ................
	defb 001h,001h,008h,000h,0ffh,011h,000h,008h,000h,001h,000h,008h,000h,011h,000h,008h	; abd2  ................
	defb 000h,008h,008h,000h,008h,0ffh,018h,000h,001h,002h,000h,000h,000h,000h,001h,002h	; abe2  ................
	defb 000h,010h,0ffh,018h,000h,001h,002h,000h,000h,000h,000h,001h,011h,001h,011h,0ffh	; abf2  ................
	defb 011h,000h,000h,008h,000h,001h,011h,001h,001h,008h,000h,011h,0ffh,011h,001h,001h	; ac02  ................
	defb 008h,008h,008h,018h,000h,000h,010h,000h,000h,0ffh,011h,000h,000h,008h,000h,001h	; ac12  ................
	defb 011h,000h,001h,008h,000h,011h,0ffh,011h,000h,000h,008h,000h,001h,012h,000h,001h	; ac22  ................
	defb 008h,008h,018h,0ffh,018h,000h,001h,002h,000h,000h,018h,000h,001h,000h,000h,018h	; ac32  ................
	defb 0ffh,011h,000h,000h,008h,000h,001h,011h,001h,001h,008h,000h,019h,0ffh,018h,000h	; ac42  ................
	defb 001h,002h,000h,018h,000h,000h,001h,011h,001h,011h,0ffh,011h,000h,001h,000h,009h	; ac52  ................
	defb 000h,011h,000h,011h,000h,001h,000h,009h,000h,008h,000h,0ffh,011h,000h,001h,000h	; ac62  ................
	defb 009h,000h,011h,000h,011h,000h,001h,001h,009h,001h,008h,008h,0ffh,011h,000h,000h	; ac72  ................
	defb 001h,009h,000h,011h,000h,011h,000h,000h,001h,009h,000h,011h,000h,0ffh,011h,000h	; ac82  ................
	defb 000h,001h,009h,000h,011h,000h,011h,000h,001h,000h,008h,000h,018h,008h,0ffh,014h	; ac92  ................
	defb 004h,000h,004h,014h,004h,000h,004h,018h,000h,001h,000h,001h,000h,018h,000h,0ffh	; aca2  ................
	defb 011h,000h,002h,000h,000h,011h,002h,000h,000h,018h,001h,018h,0ffh,018h,000h,001h	; acb2  ................
	defb 001h,000h,01ah,000h,000h,010h,008h,008h,008h,0ffh,011h,000h,001h,002h,000h,000h	; acc2  ................
	defb 018h,000h,001h,002h,000h,010h,0ffh,011h,000h,001h,002h,000h,001h,018h,001h,009h	; acd2  ................
	defb 001h,000h,011h,0ffh,011h,001h,001h,008h,001h,008h,011h,001h,011h,008h,001h,008h	; ace2  ................
	defb 0ffh,000h,000h,000h,000h,010h,010h,001h,000h,002h,000h,000h,018h,0ffh,018h,000h	; acf2  ................
	defb 000h,011h,001h,001h,011h,001h,001h,011h,001h,011h,0ffh,011h,001h,001h,011h,001h	; ad02  ................
	defb 001h,011h,001h,001h,011h,001h,001h,0ffh,019h,009h,009h,019h,009h,009h,019h,009h	; ad12  ................
	defb 009h,019h,009h,009h,0ffh,019h,000h,001h,002h,000h,000h,018h,000h,001h,002h,000h	; ad22  ................
	defb 010h,0ffh,011h,000h,001h,002h,000h,000h,018h,001h,001h,008h,008h,018h,0ffh,000h	; ad32  ................
	defb 000h,001h,001h,018h,000h,018h,000h,0ffh,011h,000h,000h,000h,009h,000h,004h,000h	; ad42  ................
	defb 005h,000h,010h,000h,001h,000h,010h,000h,0ffh,011h,000h,000h,000h,009h,000h,004h	; ad52  ................
	defb 000h,005h,000h,010h,000h,009h,000h,018h,000h,0ffh,011h,000h,000h,000h,009h,000h	; ad62  ................
	defb 000h,010h,011h,000h,008h,000h,009h,001h,012h,000h,0ffh,014h,004h,000h,004h,001h	; ad72  ................
	defb 000h,001h,000h,018h,000h,000h,000h,010h,010h,018h,000h,0ffh,011h,000h,002h,000h	; ad82  ................
	defb 019h,000h,002h,000h,011h,000h,002h,000h,019h,000h,002h,000h,0ffh,011h,000h,002h	; ad92  ................
	defb 000h,019h,000h,002h,000h,011h,000h,008h,008h,011h,008h,010h,008h,0ffh,011h,000h	; ada2  ................
	defb 000h,001h,009h,000h,011h,000h,011h,000h,001h,000h,009h,000h,001h,000h,0ffh,011h	; adb2  ................
	defb 000h,000h,001h,009h,000h,011h,000h,011h,001h,008h,000h,001h,001h,018h,000h,0ffh	; adc2  ................
	defb 011h,001h,000h,001h,019h,000h,001h,000h,011h,000h,000h,001h,019h,000h,011h,001h	; add2  ................
	defb 0ffh,011h,001h,000h,001h,019h,000h,001h,000h,018h,000h,018h,000h,000h,000h,001h	; ade2  ................
	defb 001h,0ffh,010h,000h,000h,000h,009h,000h,010h,001h,011h,000h,009h,000h,009h,000h	; adf2  ................
	defb 008h,008h,0ffh,018h,008h,001h,008h,018h,001h,008h,001h,018h,000h,000h,000h,000h	; ae02  ................
	defb 000h,010h,010h,0ffh,011h,000h,000h,001h,009h,000h,011h,000h,011h,000h,000h,001h	; ae12  ................
	defb 009h,000h,001h,000h,0ffh,011h,001h,001h,001h,009h,001h,001h,011h,001h,001h,001h	; ae22  ................
	defb 001h,009h,001h,001h,001h,0ffh,011h,001h,001h,001h,009h,001h,001h,019h,000h,000h	; ae32  ................
	defb 000h,000h,000h,000h,001h,001h,0ffh,011h,001h,001h,001h,009h,001h,001h,011h,019h	; ae42  ................
	defb 001h,009h,001h,009h,009h,001h,001h,0ffh,011h,001h,001h,001h,001h,001h,019h,001h	; ae52  ................
	defb 001h,001h,019h,001h,001h,001h,001h,011h,0ffh,011h,001h,001h,001h,001h,001h,019h	; ae62  ................
	defb 001h,001h,001h,019h,001h,001h,001h,009h,019h,0ffh,011h,000h,009h,000h,011h,001h	; ae72  ................
	defb 002h,001h,011h,000h,009h,001h,018h,000h,018h,000h,0ffh,011h,011h,005h,000h,018h	; ae82  ................
	defb 000h,0ffh,011h,000h,001h,008h,000h,011h,011h,000h,001h,008h,000h,001h,0ffh,019h	; ae92  ................
	defb 000h,001h,001h,000h,011h,011h,000h,000h,018h,000h,000h,0ffh,010h,000h,000h,000h	; aea2  ................
	defb 001h,000h,000h,000h,012h,000h,000h,000h,0ffh,010h,000h,000h,000h,001h,000h,001h	; aeb2  ................
	defb 000h,01ah,000h,001h,000h,0ffh,012h,000h,000h,000h,009h,000h,001h,000h,009h,000h	; aec2  ................
	defb 001h,000h,0ffh,011h,000h,001h,000h,009h,000h,001h,000h,009h,000h,001h,000h,0ffh	; aed2  ................
	defb 012h,000h,000h,000h,009h,000h,008h,000h,008h,000h,008h,000h,0ffh,011h,000h,011h	; aee2  ................
	defb 019h,000h,011h,011h,000h,011h,01ah,000h,011h,0ffh,001h,000h,001h,008h,008h,008h	; aef2  ................
	defb 018h,000h,000h,014h,000h,000h,0ffh,001h,013h,001h,014h,001h,001h,001h,013h,015h	; af02  ................
	defb 015h,015h,016h,001h,001h,001h,014h,001h,017h,0feh,00dh,0afh,006h,03bh,03ch,0ffh	; af12  ..............<.
	defb 03dh,03eh,0ffh,044h,045h,0ffh,0ffh,0f0h,06dh,023h,00dh,026h,00dh,024h,00dh,029h	; af22  =>.DE...m#.&.$.)
	defb 00dh,024h,00dh,032h,00dh,036h,00dh,042h,0ffh,0f0h,02ch,057h,00ch,055h,00ch,059h	; af32  .$.2.6.B..,W.U.Y
	defb 00ch,062h,00ch,066h,00dh,069h,00dh,062h,00dh,059h,00dh,054h,00dh,050h,00dh,049h	; af42  .b.f.i.b.Y.T.P.I
	defb 00dh,047h,0ffh,0f0h,06ch,061h,00ch,063h,00ch,046h,00ch,049h,00ch,061h,00ch,063h	; af52  .G..la.c.F.I.a.c
	defb 00ch,046h,00ch,049h,00ch,061h,00ch,063h,00ch,046h,00ch,049h,00ch,059h,00ch,052h	; af62  .F.I.a.c.F.I.Y.R
	defb 00ch,046h,00ch,040h,00dh,023h,00dh,025h,00dh,029h,00dh,031h,00dh,02bh,00dh,032h	; af72  .F.@.#.%.).1.+.2
	defb 00dh,035h,0ffh,0f0h,06dh,00fh,002h,00dh,00fh,009h,00dh,047h,00dh,039h,00dh,052h	; af82  .5..m......G.9.R
	defb 00dh,059h,00dh,062h,00dh,066h,0ffh,0f0h,06dh,045h,00ch,042h,00dh,00fh,01dh,00dh	; af92  .Y.b.f..mE.B....
	defb 00fh,01ah,00dh,039h,00dh,036h,0ffh,0f0h,06ch,00fh,01dh,00ch,00fh,01ah,00ch,00fh	; afa2  ...9.6..l.......
	defb 01dh,00ch,00fh,01ah,00ch,00fh,01dh,006h,00fh,009h,00ch,00fh,008h,00ch,00fh,006h	; afb2  ................
	defb 00ch,00fh,004h,00ch,00fh,003h,00ah,00fh,001h,0ffh,0f0h,07dh,065h,00dh,069h,00dh	; afc2  ...........}e.i.
	defb 072h,00ah,076h,00ah,076h,00ah,076h,00ah,076h,00ah,076h,0ffh,0f0h,06ch,068h,00ch	; afd2  r.v.v.v.v.v..lh.
	defb 065h,00ch,062h,00ch,068h,00ch,072h,00ah,032h,00ah,033h,00ah,032h,00ah,033h,00ah	; afe2  e.b.h.r.2.3.2.3.
	defb 032h,00dh,033h,00dh,032h,00dh,033h,00dh,032h,00ch,036h,00ch,039h,00ch,042h,00ch	; aff2  2.3.2.3.2.6.9.B.
	defb 046h,00ch,049h,00ch,052h,00ch,056h,00ch,059h,00ch,062h,00ch,066h,006h,069h,0ffh	; b002  F.I.R.V.Y.b.f.i.
	defb 0f0h,02ch,075h,00ch,057h,00ch,078h,00ch,057h,00dh,045h,00dh,052h,00dh,05ah,00dh	; b012  .,u.W.x.W.E.R.Z.
	defb 062h,00dh,05ah,00dh,052h,00dh,045h,00dh,039h,0ffh,0f0h,06ch,038h,00dh,024h,00ch	; b022  b.Z.R.E.9..l8.$.
	defb 038h,00dh,024h,00ch,038h,00dh,024h,00ch,038h,00dh,024h,00ch,038h,00dh,030h,00dh	; b032  8.$.8.$.8.$.8.0.
	defb 021h,00dh,030h,00dh,024h,00dh,030h,00dh,022h,00dh,030h,00dh,021h,00dh,030h,00dh	; b042  !.0.$.0.".0.!.0.
	defb 024h,00dh,030h,00dh,022h,00dh,030h,00dh,021h,00dh,030h,00dh,024h,00dh,030h,00dh	; b052  $.0.".0.!.0.$.0.
	defb 022h,00dh,030h,00dh,021h,00dh,030h,00dh,024h,00dh,030h,00dh,022h,00dh,030h,00dh	; b062  ".0.!.0.$.0.".0.
	defb 021h,00dh,030h,00dh,030h,00dh,030h,00dh,032h,00dh,023h,00dh,035h,00dh,026h,0ffh	; b072  !.0.0.0.2.#.5.&.
	defb 0f0h,02dh,067h,00dh,057h,006h,070h,0ffh,0f0h,04dh,068h,00dh,058h,00dh,071h,00dh	; b082  .-g.W.p..Mh.X.q.
	defb 075h,0ffh,026h,032h,026h,032h,046h,046h,026h,032h,026h,037h,026h,037h,046h,047h	; b092  u.&2&2FF&2&7&7FG
	defb 026h,037h,026h,038h,026h,038h,046h,048h,026h,038h,0ffh,026h,022h,026h,022h,026h	; b0a2  &7&8&8FH&8.&"&"&
	defb 032h,026h,022h,026h,027h,026h,027h,026h,037h,026h,027h,026h,022h,026h,022h,026h	; b0b2  2&"&'&'&7&'&"&"&
	defb 032h,026h,022h,026h,029h,026h,029h,026h,039h,026h,029h,0ffh,028h,027h,006h,028h	; b0c2  2&"&)&)&9&).('.(
	defb 027h,036h,02bh,026h,032h,036h,037h,026h,032h,026h,02bh,026h,027h,028h,027h,026h	; b0d2  '6+&267&2&+&'('&
	defb 027h,028h,027h,026h,027h,026h,028h,026h,029h,026h,034h,035h,029h,008h,0ffh,028h	; b0e2  '('&'&(&)&45)..(
	defb 022h,006h,028h,022h,036h,029h,026h,032h,028h,022h,006h,028h,022h,036h,029h,026h	; b0f2  ".("6)&2(".("6)&
	defb 032h,028h,027h,006h,028h,027h,036h,032h,026h,037h,028h,029h,006h,028h,029h,036h	; b102  2('.('62&7().()6
	defb 034h,026h,039h,0ffh,028h,022h,008h,028h,022h,0ffh,048h,049h,006h,048h,059h,008h	; b112  4&9.(".(".HI.HY.
	defb 048h,056h,048h,057h,008h,046h,057h,008h,048h,047h,054h,057h,046h,059h,008h,048h	; b122  HVHW.FW.HGTWFY.H
	defb 059h,048h,057h,048h,056h,048h,054h,048h,052h,0ffh,048h,057h,006h,048h,057h,048h	; b132  YHWHVHTHR.HW.HWH
	defb 057h,008h,048h,057h,008h,048h,057h,008h,048h,057h,048h,052h,048h,04bh,048h,047h	; b142  W.HW.HW.HWHRHKHG
	defb 048h,042h,048h,03bh,048h,052h,048h,052h,008h,048h,052h,048h,052h,008h,048h,053h	; b152  HBH.HRHR.HRHR.HS
	defb 008h,048h,054h,008h,048h,054h,008h,054h,059h,0ffh,048h,049h,006h,048h,052h,048h	; b162  .HT.HT.TY.HI.HRH
	defb 056h,008h,048h,059h,008h,046h,062h,048h,059h,008h,048h,052h,008h,048h,052h,008h	; b172  V.HY.FbHY.HR.HR.
	defb 048h,054h,048h,053h,048h,054h,008h,048h,057h,048h,056h,048h,057h,008h,048h,059h	; b182  HTHSHT.HWHVHW.HY
	defb 008h,048h,051h,048h,054h,048h,059h,048h,051h,048h,054h,048h,059h,0ffh,048h,052h	; b192  .HQHTHYHQHTHY.HR
	defb 048h,049h,048h,047h,048h,049h,0ffh,006h,048h,055h,048h,056h,048h,059h,008h,048h	; b1a2  HIHGHI..HUHVHY.H
	defb 062h,005h,048h,05ah,048h,05bh,048h,062h,008h,048h,067h,008h,09ah,068h,09ah,069h	; b1b2  b.HZH[Hb.Hg..h.i
	defb 048h,068h,048h,064h,008h,048h,062h,008h,046h,063h,048h,064h,008h,0ffh,048h,052h	; b1c2  HhHd.Hb.FcHd..HR
	defb 006h,048h,062h,008h,048h,05ah,048h,05bh,008h,048h,062h,006h,048h,052h,048h,05bh	; b1d2  .Hb.HZH[.Hb.HRH[
	defb 048h,059h,048h,05bh,048h,061h,048h,062h,006h,048h,061h,048h,05bh,048h,059h,048h	; b1e2  HYH[HaHb.HaH[HYH
	defb 057h,048h,056h,0ffh,048h,05ah,048h,05bh,008h,048h,05ah,048h,05bh,008h,048h,061h	; b1f2  WHV.HZH[.HZH[.Ha
	defb 008h,048h,062h,008h,048h,05bh,008h,046h,057h,048h,052h,008h,048h,057h,048h,057h	; b202  .Hb.H[.FWHR.HWHW
	defb 008h,048h,057h,048h,057h,008h,048h,058h,008h,048h,059h,008h,048h,057h,048h,058h	; b212  .HWHW.HX.HY.HWHX
	defb 0ffh,048h,052h,048h,051h,048h,052h,048h,056h,048h,059h,008h,048h,062h,008h,046h	; b222  .HRHQHRHVHY.Hb.F
	defb 066h,048h,062h,008h,048h,058h,008h,048h,059h,008h,063h,05bh,048h,061h,048h,062h	; b232  fHb.HX.HY.c[HaHb
	defb 048h,064h,008h,048h,063h,048h,064h,0ffh,0fdh,001h,094h,0b0h,026h,039h,026h,039h	; b242  Hd.HcHd.....&9&9
	defb 046h,049h,026h,039h,0fdh,001h,094h,0b0h,026h,039h,028h,029h,028h,029h,028h,039h	; b252  FI&9....&9()()(9
	defb 028h,029h,008h,028h,029h,0fdh,002h,0adh,0b0h,0fdh,002h,0ceh,0b0h,0fdh,002h,0f1h	; b262  ().()...........
	defb 0b0h,028h,022h,006h,028h,022h,036h,026h,026h,029h,036h,032h,026h,029h,026h,026h	; b272  .(".("6&&)62&)&&
	defb 026h,022h,026h,022h,028h,025h,026h,026h,026h,029h,028h,032h,028h,036h,005h,034h	; b282  &"&"(%&&&)(2(6.4
	defb 029h,0feh,067h,0b2h,004h,046h,049h,003h,046h,04bh,006h,004h,046h,04bh,003h,046h	; b292  ).g..FI.FK..FK.F
	defb 051h,006h,004h,046h,049h,003h,046h,04bh,006h,004h,046h,04bh,006h,048h,059h,008h	; b2a2  Q..FI.FK..FK.HY.
	defb 048h,054h,048h,054h,048h,049h,048h,047h,048h,046h,048h,044h,0fdh,001h,01ch,0b1h	; b2b2  HTHTHIHGHFHD....
	defb 048h,054h,008h,048h,049h,008h,046h,04bh,048h,051h,008h,0fdh,001h,01ch,0b1h,048h	; b2c2  HT.HI.FKHQ.....H
	defb 054h,008h,048h,051h,008h,048h,04bh,008h,048h,049h,008h,0fdh,002h,03ch,0b1h,0fdh	; b2d2  T.HQ.HK.HI...<..
	defb 002h,06ch,0b1h,0fdh,004h,0a0h,0b1h,048h,059h,008h,048h,042h,048h,042h,008h,048h	; b2e2  .l.....HY.HBHB.H
	defb 042h,008h,048h,042h,048h,052h,008h,048h,049h,008h,054h,044h,0feh,0beh,0b2h,00ah	; b2f2  B.HBHR.HI.TD....
	defb 0fdh,001h,0a9h,0b1h,048h,061h,048h,059h,048h,05bh,048h,059h,048h,057h,048h,054h	; b302  ....HaHYH[HYHWHT
	defb 0fdh,001h,0a9h,0b1h,048h,059h,048h,059h,048h,058h,048h,059h,048h,05bh,048h,061h	; b312  ....HYHYHXHYH[Ha
	defb 0fdh,001h,0d0h,0b1h,048h,057h,008h,048h,056h,008h,054h,054h,0fdh,001h,0d0h,0b1h	; b322  ....HW.HV.TT....
	defb 046h,057h,048h,059h,008h,048h,05bh,008h,048h,061h,008h,0fdh,001h,0f6h,0b1h,048h	; b332  FWHY.H[.Ha.....H
	defb 051h,048h,050h,048h,051h,048h,052h,0fdh,001h,0f6h,0b1h,048h,049h,048h,047h,048h	; b342  QHPHQHR....HIHGH
	defb 046h,048h,044h,0fbh,001h,001h,001h,001h,0fdh,001h,023h,0b2h,054h,069h,0fdh,001h	; b352  FHD.......#.Ti..
	defb 023h,0b2h,046h,069h,046h,064h,063h,062h,048h,065h,048h,066h,048h,061h,048h,062h	; b362  #.FiFdcbHeHfHaHb
	defb 048h,058h,048h,059h,046h,062h,046h,066h,048h,062h,008h,048h,057h,048h,056h,048h	; b372  HXHYFbFfHb.HWHVH
	defb 052h,048h,049h,048h,048h,048h,049h,048h,056h,008h,048h,052h,008h,054h,049h,0fbh	; b382  RHIHHHIHV.HR.TI.
	defb 000h,0feh,022h,0b3h,006h,026h,022h,026h,032h,028h,022h,028h,022h,028h,030h,028h	; b392  .."..&"&2("("(0(
	defb 030h,026h,020h,028h,030h,028h,020h,026h,02ah,026h,029h,0fbh,001h,001h,001h,002h	; b3a2  0& (0( &*&).....
	defb 02dh,053h,02dh,050h,02dh,059h,02dh,056h,02dh,055h,02dh,052h,02dh,05ah,02dh,057h	; b3b2  -S-P-Y-V-U-R-Z-W
	defb 02dh,053h,02dh,050h,02dh,059h,02dh,056h,02dh,055h,02dh,052h,02dh,05ah,02dh,057h	; b3c2  -S-P-Y-V-U-R-Z-W
	defb 0fbh,000h,026h,029h,026h,022h,0ffh,006h,048h,049h,008h,048h,059h,008h,055h,052h	; b3d2  ..&)&"..HI.HY.UR
	defb 048h,054h,048h,057h,008h,048h,057h,048h,056h,046h,055h,048h,056h,005h,048h,049h	; b3e2  HTHW.HWHVFUHV.HI
	defb 008h,048h,049h,008h,0ffh,00ah,0fbh,001h,001h,001h,001h,048h,050h,048h,051h,048h	; b3f2  .HI........HPHQH
	defb 052h,008h,048h,062h,008h,055h,056h,048h,057h,048h,060h,008h,048h,05ah,048h,059h	; b402  R.Hb.UVHWH`.HZHY
	defb 046h,058h,048h,059h,006h,09ah,049h,09ah,051h,09ah,054h,09ah,059h,008h,048h,052h	; b412  FXHY..I.Q.T.Y.HR
	defb 008h,0ffh,026h,022h,028h,022h,028h,032h,028h,031h,028h,032h,026h,027h,028h,027h	; b422  ..&"("(2(1(2&'('
	defb 028h,037h,028h,036h,028h,037h,026h,029h,028h,029h,036h,029h,028h,029h,028h,029h	; b432  (7(6(7&)()6)()()
	defb 006h,036h,022h,008h,0ffh,048h,052h,008h,048h,052h,046h,052h,048h,052h,048h,052h	; b442  .6"..HR.HRFRHRHR
	defb 008h,048h,052h,046h,052h,048h,052h,048h,054h,008h,048h,045h,046h,046h,048h,045h	; b452  .HRFRHRHT.HEFFHE
	defb 048h,046h,006h,046h,039h,008h,0ffh,00ah,0fbh,001h,001h,001h,001h,048h,056h,008h	; b462  HF.F9........HV.
	defb 048h,056h,046h,055h,048h,056h,048h,057h,008h,048h,057h,046h,056h,048h,057h,048h	; b472  HVFUHVHW.HWFVHWH
	defb 059h,008h,048h,048h,046h,049h,048h,048h,048h,049h,006h,046h,042h,008h,0ffh,0fdh	; b482  Y.HHFIHHHI.FB...
	defb 004h,016h,0b1h,028h,029h,008h,028h,029h,028h,029h,028h,030h,028h,031h,028h,032h	; b492  ...().()()(0(1(2
	defb 006h,026h,022h,008h,0ffh,048h,059h,008h,048h,059h,048h,059h,008h,048h,059h,046h	; b4a2  .&"..HY.HYHY.HYF
	defb 059h,048h,058h,046h,057h,048h,056h,005h,048h,039h,048h,040h,048h,041h,048h,042h	; b4b2  YHXFWHV.H9H@HAHB
	defb 006h,048h,059h,006h,0ffh,00ah,0fbh,001h,001h,001h,001h,048h,050h,008h,048h,049h	; b4c2  .HY........HP.HI
	defb 048h,050h,008h,048h,052h,048h,049h,008h,048h,050h,048h,052h,008h,048h,050h,048h	; b4d2  HP.HRHI.HPHR.HPH
	defb 039h,008h,048h,039h,048h,055h,048h,054h,048h,053h,048h,052h,006h,048h,062h,006h	; b4e2  9.H9HUHTHSHR.Hb.
	defb 0ffh,0e0h,010h,0f8h,06ah,0aah,03ch,0ech,024h,048h,0a8h,010h,060h,080h,000h,000h	; b4f2  ....j.<.$H..`...
	defb 000h,001h,002h,00ch,03ch,000h,003h,007h,007h,00fh,00fh,00fh,007h,003h,000h,030h	; b502  ....<..........0
	defb 018h,000h,000h,000h,000h,040h,0c8h,0d0h,0c0h,0e0h,0f8h,0f8h,0f8h,0f0h,000h,001h	; b512  .....@..........
	defb 003h,007h,007h,003h,003h,003h,007h,024h,028h,020h,030h,020h,000h,000h,000h,0c0h	; b522  .......$( 0 ....
	defb 0e0h,0f0h,0f0h,0f0h,0e0h,0c8h,094h,06ch,07ch,038h,018h,006h,006h,00ch,000h,000h	; b532  .......l|8......
	defb 002h,004h,018h,078h,000h,003h,007h,007h,00fh,00fh,00fh,007h,003h,000h,060h,030h	; b542  ...x..........`0
	defb 000h,000h,000h,000h,040h,0e0h,0f0h,090h,008h,048h,0d8h,0d8h,0f0h,000h,003h,007h	; b552  ....@....H......
	defb 00fh,00fh,007h,007h,007h,007h,024h,028h,021h,031h,020h,000h,000h,000h,080h,0c0h	; b562  ......$(!1 .....
	defb 0e0h,0e0h,0e0h,0c0h,0c0h,080h,000h,060h,0f0h,0b0h,0b0h,074h,02eh,018h,000h,00ch	; b572  .......`...t....
	defb 018h,000h,000h,000h,000h,002h,013h,00bh,003h,007h,01fh,01fh,01fh,00fh,000h,000h	; b582  ................
	defb 000h,080h,040h,030h,03ch,000h,0c0h,0e0h,0e0h,0f0h,0f0h,0f0h,0e0h,0c0h,000h,003h	; b592  ..@0<...........
	defb 007h,00fh,00fh,00fh,007h,013h,029h,036h,03eh,01ch,018h,060h,060h,030h,000h,080h	; b5a2  ......)6>..``0..
	defb 0c0h,0e0h,0e0h,0c0h,0c0h,0c0h,0e0h,024h,014h,004h,00ch,004h,000h,000h,006h,00ch	; b5b2  .......$........
	defb 000h,000h,000h,000h,002h,007h,00fh,009h,010h,012h,01bh,01bh,00fh,000h,000h,000h	; b5c2  ................
	defb 040h,020h,018h,01eh,000h,0c0h,0e0h,0e0h,0f0h,0f0h,0f0h,0e0h,0c0h,000h,001h,003h	; b5d2  @ ..............
	defb 007h,007h,007h,003h,003h,001h,000h,006h,00fh,00dh,00dh,02eh,074h,018h,0c0h,0e0h	; b5e2  ............t...
	defb 0f0h,0f0h,0e0h,0e0h,0e0h,0e0h,024h,014h,084h,08ch,004h,000h,000h,000h,000h,003h	; b5f2  ......$.........
	defb 004h,00fh,00fh,00fh,010h,01fh,030h,07ch,07ch,070h,028h,004h,003h,000h,0fch,004h	; b602  ......0||p(.....
	defb 008h,0c4h,084h,004h,022h,0d2h,012h,024h,004h,004h,004h,002h,081h,07eh,000h,003h	; b612  ...."..$.....~..
	defb 007h,00fh,00bh,00fh,01fh,01fh,03fh,043h,05fh,05fh,02fh,007h,003h,000h,0fch,0fch	; b622  ......?C__/.....
	defb 0f8h,0fch,0fch,0fch,0deh,0eeh,0feh,0fch,0fch,0fch,0fch,0feh,0ffh,07eh,000h,001h	; b632  .............~..
	defb 002h,00fh,00fh,00fh,010h,01fh,010h,030h,07ch,07ch,070h,028h,007h,000h,07ch,082h	; b642  .......0||p(..|.
	defb 00ch,0c4h,084h,004h,022h,0d2h,012h,024h,004h,004h,008h,006h,001h,0feh,000h,001h	; b652  ...."..$........
	defb 003h,00fh,00bh,00fh,01fh,01fh,01fh,03fh,043h,05fh,05fh,02fh,007h,000h,07ch,0feh	; b662  .......?C__/..|.
	defb 0fch,0fch,0fch,0fch,0deh,0eeh,0feh,0fch,0fch,0fch,0f8h,0feh,0ffh,0feh,03fh,020h	; b672  ..............?
	defb 010h,023h,021h,020h,044h,04bh,048h,024h,020h,020h,020h,040h,081h,07eh,000h,0c0h	; b682  .#! DKH$   @.~..
	defb 020h,0f0h,0f0h,0f0h,008h,0f8h,00ch,03eh,03eh,00eh,014h,020h,0c0h,000h,03fh,03fh	; b692   ......>>.. ..??
	defb 01fh,03fh,03fh,03fh,07bh,077h,07fh,03fh,03fh,03fh,03fh,07fh,0ffh,07eh,000h,0c0h	; b6a2  .???{w.????..~..
	defb 0e0h,0f0h,0d0h,0f0h,0f8h,0f8h,0fch,0c2h,0fah,0fah,0f4h,0e0h,0c0h,000h,03eh,041h	; b6b2  ..............>A
	defb 030h,023h,021h,020h,044h,04bh,048h,024h,020h,020h,010h,060h,080h,07fh,000h,080h	; b6c2  0#! DKH$  .`....
	defb 040h,0f0h,0f0h,0f0h,008h,0f8h,008h,00ch,03eh,03eh,00eh,014h,0e0h,000h,03eh,07fh	; b6d2  @.......>>....>.
	defb 03fh,03fh,03fh,03fh,07bh,077h,07fh,03fh,03fh,03fh,01fh,07fh,0ffh,07fh,000h,080h	; b6e2  ????{w.???......
	defb 0c0h,0f0h,0d0h,0f0h,0f8h,0f8h,0f8h,0fch,0c2h,0fah,0fah,0f4h,0e0h,000h,000h,00fh	; b6f2  ................
	defb 007h,001h,00fh,033h,02fh,07fh,07fh,07fh,07eh,07fh,03fh,016h,020h,01fh,000h,010h	; b702  ...3/...~.?. ...
	defb 0f0h,080h,080h,0c0h,0e0h,0fdh,0ffh,0ffh,0feh,0f0h,0f0h,0e0h,030h,0f0h,000h,000h	; b712  ............0...
	defb 006h,000h,00fh,03fh,03fh,07fh,07fh,07eh,079h,008h,008h,01fh,01fh,01fh,000h,0f0h	; b722  ...??..~y.......
	defb 0f0h,080h,080h,082h,087h,003h,095h,043h,05eh,090h,0b0h,0e0h,0d0h,0f0h,000h,03fh	; b732  .......C^......?
	defb 001h,00fh,033h,02fh,07fh,07fh,07fh,07eh,07fh,03fh,016h,020h,01fh,000h,000h,0feh	; b742  ..3/...~.?. ....
	defb 080h,080h,0c0h,0e0h,0fah,0ffh,0ffh,0feh,0f0h,0f0h,0e0h,030h,0f0h,000h,07fh,03eh	; b752  ...........0...>
	defb 000h,00fh,03fh,03fh,07fh,07fh,07eh,079h,008h,008h,01fh,01fh,01fh,000h,0fch,0feh	; b762  ..??..~y........
	defb 080h,080h,085h,082h,005h,095h,043h,05eh,090h,0b0h,0e0h,0d0h,0f0h,000h,000h,000h	; b772  ......C^........
	defb 003h,000h,001h,003h,007h,03fh,07fh,03fh,01fh,007h,003h,001h,004h,003h,000h,0f0h	; b782  .....?.?........
	defb 0f8h,0c0h,0f0h,0cch,0f6h,0feh,0ffh,0ffh,07fh,0ffh,0ffh,06eh,004h,0feh,000h,007h	; b792  ...........n....
	defb 003h,000h,001h,041h,0e1h,040h,029h,002h,01ah,001h,001h,001h,003h,003h,000h,000h	; b7a2  ...A.@).........
	defb 078h,040h,0f0h,0fch,0feh,0feh,0ffh,07fh,09fh,011h,013h,0feh,0f8h,0feh,000h,01fh	; b7b2  x@..............
	defb 000h,001h,003h,007h,03fh,07fh,03fh,01fh,007h,003h,001h,004h,003h,000h,000h,0f8h	; b7c2  ....?.?.........
	defb 0c0h,0f0h,0cch,0f6h,0feh,0ffh,0ffh,07fh,0ffh,0ffh,06eh,004h,0feh,000h,03fh,01fh	; b7d2  ..........n...?.
	defb 000h,001h,041h,0e1h,040h,029h,002h,01ah,001h,001h,001h,003h,003h,000h,0feh,078h	; b7e2  ..A.@).........x
	defb 040h,0f0h,0fch,0feh,0feh,0ffh,07fh,09fh,011h,013h,0feh,0f8h,0feh,000h,000h,003h	; b7f2  @...............
	defb 037h,03fh,04dh,068h,00ah,00ch,00fh,00bh,00dh,017h,013h,00bh,005h,001h,000h,0c0h	; b802  7?Mh............
	defb 0ech,0fch,0b2h,016h,050h,030h,0f0h,0d0h,0b0h,0e8h,0c8h,0d0h,0a0h,000h,000h,033h	; b812  ....P0.........3
	defb 04fh,0cfh,0bfh,09fh,07fh,01fh,01bh,034h,07ah,07ch,03fh,00eh,005h,000h,000h,0cch	; b822  O......4z|?.....
	defb 0f2h,0f3h,0fdh,0f9h,0feh,0f8h,0d8h,02ch,05eh,03eh,0fch,070h,0a0h,000h,003h,007h	; b832  .......,^>.p....
	defb 00fh,01dh,018h,00ah,01ch,00fh,00bh,00dh,017h,013h,00bh,005h,000h,000h,0c0h,0e0h	; b842  ................
	defb 0f0h,0b8h,018h,050h,038h,0f0h,0d0h,0b0h,0e8h,0c8h,0d0h,0a0h,080h,000h,003h,00fh	; b852  ...P8...........
	defb 01fh,02fh,02fh,03fh,02fh,01bh,014h,03ah,03ch,01fh,00eh,005h,000h,000h,0c0h,0f0h	; b862  .//?/..:<.......
	defb 0f8h,0f4h,0f4h,0fch,0f4h,0d8h,028h,05ch,03ch,0f8h,070h,0a0h,000h,000h,003h,037h	; b872  ......(\<.p....7
	defb 01fh,02dh,038h,00ah,00ch,00fh,00bh,015h,013h,00bh,007h,001h,001h,000h,0c0h,0ech	; b882  .-8.............
	defb 0f8h,0b4h,01ch,050h,030h,0f0h,0d0h,0a8h,0c8h,0d0h,0e0h,080h,000h,000h,033h,04fh	; b892  ...P0.........3O
	defb 06fh,05fh,04fh,03fh,01fh,01bh,03ch,07eh,07eh,03fh,004h,001h,000h,000h,0cch,0f2h	; b8a2  o_O?..<~~?......
	defb 0f6h,0fah,0f2h,0fch,0f8h,0d8h,03ch,07eh,07eh,0fch,020h,080h,000h,000h,003h,037h	; b8b2  ......<~~. ....7
	defb 01fh,02dh,038h,00ah,00ch,00fh,00bh,00dh,017h,013h,00bh,005h,000h,000h,0c0h,0ech	; b8c2  .-8.............
	defb 0f8h,0b4h,01ch,050h,030h,0f0h,0d0h,0b0h,0e8h,0c8h,0d0h,0a0h,080h,000h,033h,04fh	; b8d2  ...P0.........3O
	defb 06fh,05fh,04fh,03fh,01fh,01bh,034h,07ah,07ch,03fh,00eh,005h,000h,000h,0cch,0f2h	; b8e2  o_O?..4z|?......
	defb 0f6h,0fah,0f2h,0fch,0f8h,0d8h,02ch,05eh,03eh,0fch,070h,0a0h,000h,000h,000h,007h	; b8f2  ......,^>.p.....
	defb 00bh,01dh,01eh,01bh,015h,013h,02dh,02fh,027h,037h,07fh,07fh,03ch,018h,000h,0e0h	; b902  ......-/'7..<...
	defb 0d0h,0b8h,078h,0d8h,0a8h,0c8h,0b4h,0f4h,0e4h,0ech,0feh,0feh,03ch,018h,070h,0ffh	; b912  ..x.........<.p.
	defb 0fch,0f2h,077h,03eh,01eh,01eh,03eh,03bh,03ch,03bh,04ch,047h,024h,018h,00eh,0ffh	; b922  ..w>..>.<.LG$...
	defb 03fh,04fh,0eeh,07ch,078h,078h,07ch,0dch,03ch,0dch,032h,0e2h,024h,018h,007h,00bh	; b932  ?O.|xx|.<.2.$...
	defb 01dh,01eh,01bh,015h,013h,01dh,03fh,037h,037h,07fh,07fh,03ch,018h,000h,0e0h,0d0h	; b942  ......?77..<....
	defb 0b8h,078h,0d8h,0a8h,0c8h,0b8h,0fch,0ech,0ech,0feh,0feh,03ch,018h,000h,007h,00ch	; b952  .x.........<....
	defb 012h,037h,07eh,07eh,07eh,02eh,02bh,02ch,03bh,04ch,047h,024h,018h,000h,0e0h,030h	; b962  .7~~~.+,.LG$...0
	defb 048h,0ech,07eh,07eh,07eh,074h,0d4h,034h,0dch,032h,0e2h,024h,018h,000h,007h,00bh	; b972  H.~~~t.4.2.$....
	defb 01dh,01eh,01bh,015h,013h,01dh,017h,013h,03dh,07dh,07fh,03ch,018h,000h,0e0h,0d0h	; b982  ........=}.<....
	defb 0b8h,078h,0d8h,0a8h,0c8h,0b8h,0e8h,098h,0bch,0feh,0feh,03ch,018h,000h,007h,00ch	; b992  .x.........<....
	defb 012h,037h,07eh,07eh,07eh,03eh,01bh,01eh,03fh,04fh,047h,024h,018h,000h,0e0h,030h	; b9a2  .7~~~>..?OG$...0
	defb 048h,0ech,07eh,07eh,07eh,07ch,0d8h,078h,0fch,072h,0e2h,024h,018h,000h,007h,00dh	; b9b2  H.~~~|.x.r.$....
	defb 01dh,01eh,01bh,015h,013h,01dh,017h,019h,03dh,07fh,07fh,03ch,018h,000h,0e0h,0b0h	; b9c2  ........=..<....
	defb 0b8h,078h,0d8h,0a8h,0c8h,0b8h,0e8h,0c8h,0bch,0beh,0feh,03ch,018h,000h,007h,00ah	; b9d2  .x.........<....
	defb 012h,037h,07eh,07eh,07eh,03eh,01bh,01fh,03fh,04fh,047h,024h,018h,000h,0e0h,050h	; b9e2  .7~~~>..?OG$...P
	defb 048h,0ech,07eh,07eh,07eh,07ch,0d8h,078h,0fch,072h,0e2h,024h,018h,000h,000h,007h	; b9f2  H.~~~|.x.r.$....
	defb 018h,020h,051h,040h,084h,040h,03fh,030h,058h,078h,030h,000h,000h,000h,000h,0e0h	; ba02  . Q@.@?0Xx0.....
	defb 018h,024h,002h,00ah,001h,042h,0fch,000h,000h,000h,000h,000h,000h,000h,000h,007h	; ba12  .$...B..........
	defb 01eh,028h,040h,040h,090h,040h,03fh,002h,024h,000h,000h,000h,000h,000h,000h,0e0h	; ba22  .(@@.@?.$.......
	defb 018h,004h,002h,002h,001h,002h,0fch,000h,000h,000h,000h,000h,000h,000h,007h,018h	; ba32  ................
	defb 020h,042h,040h,080h,090h,084h,060h,01fh,000h,000h,006h,00bh,00fh,006h,0e0h,058h	; ba42   B@...`........X
	defb 004h,00ah,002h,041h,001h,009h,006h,0f8h,000h,000h,000h,000h,000h,000h,007h,018h	; ba52  ...A............
	defb 02ch,050h,040h,0a0h,080h,080h,060h,01fh,001h,001h,000h,004h,000h,000h,0e0h,018h	; ba62  ,P@...`.........
	defb 004h,002h,002h,001h,001h,001h,006h,0f8h,000h,000h,000h,000h,000h,000h,000h,007h	; ba72  ................
	defb 018h,020h,051h,040h,084h,040h,03fh,000h,000h,000h,000h,000h,000h,000h,000h,0e0h	; ba82  . Q@.@?.........
	defb 018h,024h,002h,00ah,001h,042h,0fch,000h,000h,060h,0d0h,0f0h,060h,000h,000h,007h	; ba92  .$...B...`..`...
	defb 01eh,028h,040h,040h,090h,040h,03fh,000h,000h,000h,000h,000h,000h,000h,000h,0e0h	; baa2  .(@@.@?.........
	defb 018h,004h,002h,002h,001h,002h,0fch,080h,080h,000h,020h,000h,000h,000h,007h,018h	; bab2  .......... .....
	defb 020h,042h,040h,080h,090h,084h,060h,01fh,000h,000h,000h,000h,000h,000h,0e0h,058h	; bac2   B@...`........X
	defb 004h,00ah,002h,041h,001h,009h,006h,0f8h,00ch,016h,01eh,00ch,000h,000h,007h,018h	; bad2  ...A............
	defb 02ch,050h,040h,0a0h,080h,080h,060h,01fh,000h,000h,000h,000h,000h,000h,0e0h,018h	; bae2  ,P@...`.........
	defb 004h,002h,002h,001h,001h,001h,006h,0f8h,040h,028h,000h,000h,000h,000h,000h,000h	; baf2  ........@(......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0bfh,000h,000h	; bb02  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0feh,0ffh,000h,000h	; bb12  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0c0h,000h,000h	; bb22  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0feh,001h,000h,000h	; bb32  ................
	defb 000h,000h,000h,001h,002h,003h,00fh,013h,021h,065h,073h,07fh,040h,0efh,000h,000h	; bb42  ........!es.@...
	defb 000h,000h,000h,080h,040h,0c0h,0f0h,0c8h,084h,0a6h,0ceh,0feh,002h,0f7h,000h,000h	; bb52  ....@...........
	defb 000h,000h,000h,001h,003h,003h,00ch,01ch,03eh,05eh,04ch,07fh,07fh,0b0h,000h,000h	; bb62  ........>^L.....
	defb 000h,000h,000h,080h,0c0h,0c0h,030h,038h,07ch,07ah,032h,0feh,0feh,00dh,000h,003h	; bb72  ......08|z2.....
	defb 01fh,027h,043h,0d3h,0e7h,0ffh,002h,004h,008h,010h,022h,01ch,020h,041h,070h,088h	; bb82  .'C.......". Ap.
	defb 0e8h,0f8h,0feh,0f9h,0fah,0fch,0fah,0f9h,07ah,07ch,07ch,07ch,0feh,0ffh,000h,003h	; bb92  ........z|||....
	defb 01ch,038h,07ch,0bch,098h,0ffh,003h,007h,00fh,01fh,03dh,013h,03fh,07eh,070h,0f8h	; bba2  .8|.......=.?~p.
	defb 018h,008h,006h,007h,006h,004h,006h,007h,086h,084h,084h,084h,002h,001h,00eh,011h	; bbb2  ................
	defb 017h,01fh,07fh,09fh,05fh,03fh,05fh,09fh,05eh,03eh,03eh,03eh,07fh,0ffh,000h,0c0h	; bbc2  ...._?_.^>>>....
	defb 0f8h,0e4h,0c2h,0cbh,0e7h,0ffh,040h,020h,010h,008h,044h,038h,004h,082h,00eh,01fh	; bbd2  ......@ ..D8....
	defb 018h,010h,060h,0e0h,060h,020h,060h,0e0h,061h,021h,021h,021h,040h,080h,000h,0c0h	; bbe2  ..`.` `.a!!!@...
	defb 038h,01ch,03eh,03dh,019h,0ffh,0c0h,0e0h,0f0h,0f8h,0bch,0c8h,0fch,07eh	; bbf2  8.>=.........~
