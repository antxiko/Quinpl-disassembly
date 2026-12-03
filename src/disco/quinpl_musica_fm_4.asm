; ==========================================================================
; QUINPL - disquete MSX2+ - musica_fm_4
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
; DATOS ret_suelto_a46e: Un `ret` suelto delante de los tonos de la bateria:
;   sin lectores [b14:6075]
;   0xa46e..0xa46f  (1 bytes)
DATA_ret_suelto_a46e:
	defb 0c9h	; a46e

; ----------------------------------------------------------------------
; DATOS bateria_tonos: Las frecuencias de los tres canales de bateria (tono
;   bajo, alto) que opll_bateria_tonos (0xA47A) escribe [b14:6076]
;   0xa46f..0xa475  (6 bytes)
DATA_bateria_tonos:
	defb 020h,003h,030h,005h,0c0h,001h	; a46f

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
; DATOS tablas_tempo: Las duraciones de cada tempo: bateria, silencios y notas
;   (bateria 0xA566, bateria_paso 0xA58E) [b14:65E5]
;   0xa9e2..0xaa49  (103 bytes)
DATA_tablas_tempo:
	defb 008h,007h,006h,0ebh,0a9h,0fah,0a9h,009h,0aah,080h,060h,040h,030h,020h,018h,010h	; a9e2  ..........`@0 ..
	defb 00ch,008h,006h,004h,003h,002h,001h,001h,070h,054h,038h,02ah,01ch,015h,00eh,00ah	; a9f2  ........pT8*....
	defb 007h,005h,003h,002h,001h,001h,001h,060h,048h,030h,024h,018h,012h,00ch,009h,006h	; aa02  .......`H0$.....
	defb 004h,003h,002h,001h,001h,001h,01eh,0aah,02dh,0aah,03ch,0aah,060h,040h,030h,020h	; aa12  ........-.<.`@0
	defb 018h,010h,00ch,008h,006h,004h,003h,002h,001h,000h,000h,054h,038h,02ah,01ch,015h	; aa22  ...........T8*..
	defb 00eh,00ah,007h,005h,003h,002h,000h,000h,000h,000h,048h,030h,024h,018h,012h,00ch	; aa32  ..........H0$...
	defb 009h,006h,004h,003h,002h,000h,000h	; aa42

; ----------------------------------------------------------------------
; DATOS efectos: Los efectos de sonido: dos bytes cada uno desde el 1
;   (fm_empieza_efecto, 0xA93D)
;   0xaa49..0xaa55  (12 bytes)
DATA_efectos:
	defb 000h,000h,028h,0afh,03ah,0afh,054h,0afh,084h,0afh,098h,0afh	; aa49  ..(.:.T.....

; ----------------------------------------------------------------------
; DATOS canciones: Las canciones de este modulo: 14 bytes cada una desde la 1
;   (seis pistas y la bateria), fm_empieza_musica (0xA8B9); caben la 1-5
;   [b14:7156]
;   0xaa55..0xaa9b  (70 bytes)
DATA_canciones:
	defb 0a8h,0afh,0cbh,0afh,0ddh,0afh,011h,0b0h,02bh,0b0h,081h,0b0h,089h,0b0h,06eh,0b1h	; aa55  ........+.....n.
	defb 027h,0afh,0adh,0b1h,027h,0afh,0efh,0b1h,0eeh,0b1h,009h,0afh,06ah,0b2h,027h,0afh	; aa65  '...'.......j.'.
	defb 0adh,0b2h,027h,0afh,0cch,0b2h,0cbh,0b2h,01dh,0afh,0f8h,0b2h,027h,0afh,01bh,0b3h	; aa75  ..'.........'...
	defb 027h,0afh,03eh,0b3h,03dh,0b3h,021h,0afh,065h,0b3h,027h,0afh,07bh,0b3h,027h,0afh	; aa85  '.>.=.!.e.'.{.'.
	defb 09ch,0b3h,09bh,0b3h,024h,0afh	; aa95

; ----------------------------------------------------------------------
; DATOS instrumentos_por_cancion: Puntero a los seis instrumentos de cada
;   cancion (0xA88A): cinco palabras, canciones 0-4; la 5 toma la palabra que
;   sigue [b14:721A]
;   0xaa9b..0xaaa5  (10 bytes)
DATA_instrumentos_por_cancion:
	defb 041h,0abh,03bh,0abh,041h,0abh,041h,0abh,041h,0abh	; aa9b  A...A.A.A.

; ----------------------------------------------------------------------
; DATOS bateria_frases: Las frases de bateria del OPLL: punteros y golpes
;   (bateria_nueva, 0xA5CE) [b14:723C]
;   0xaaa5..0xab31  (140 bytes)
DATA_bateria_frases:
	defb 057h,0abh,057h,0abh,068h,0abh,079h,0abh,08ah,0abh,09bh,0abh,0ach,0abh,0afh,0abh	; aaa5  W.W.h.y.........
	defb 0c6h,0abh,0d7h,0abh,0e8h,0abh,0f5h,0abh,002h,0ach,00fh,0ach,01ch,0ach,029h,0ach	; aab5  ..............).
	defb 036h,0ach,043h,0ach,050h,0ach,05dh,0ach,06eh,0ach,07fh,0ach,090h,0ach,0a1h,0ach	; aac5  6.C.P.].n.......
	defb 0b2h,0ach,0bfh,0ach,0cch,0ach,0d9h,0ach,0e6h,0ach,0f3h,0ach,000h,0adh,00dh,0adh	; aad5  ................
	defb 01ah,0adh,027h,0adh,034h,0adh,041h,0adh,04ah,0adh,05bh,0adh,06ch,0adh,07dh,0adh	; aae5  ..'.4.A.J.[.l.}.
	defb 08eh,0adh,09fh,0adh,0b0h,0adh,0c1h,0adh,0d2h,0adh,0e3h,0adh,0f4h,0adh,005h,0aeh	; aaf5  ................
	defb 016h,0aeh,027h,0aeh,038h,0aeh,049h,0aeh,05ah,0aeh,06bh,0aeh,07ch,0aeh,07ch,0aeh	; ab05  ..'.8.I.Z.k.|.|.
	defb 07ch,0aeh,07ch,0aeh,07ch,0aeh,07ch,0aeh,08dh,0aeh,094h,0aeh,0a1h,0aeh,0aeh,0aeh	; ab15  |.|.|.|.........
	defb 0bbh,0aeh,0c8h,0aeh,0d5h,0aeh,0e2h,0aeh,0efh,0aeh,0fch,0aeh	; ab25  ............

; ----------------------------------------------------------------------
; DATOS instrumento_propio_cancion: Puntero al instrumento propio (8 bytes,
;   R#0-R#7 del OPLL) de cada cancion (0xA8A3) [b14:72C8]
;   0xab31..0xab47  (22 bytes)
DATA_instrumento_propio_cancion:
	defb 047h,0abh,047h,0abh,04fh,0abh,04fh,0abh,04fh,0abh,0f0h,000h,070h,000h,000h,000h	; ab31  G.G.O.O.O...p...
	defb 0f0h,000h,090h,000h,000h,000h	; ab41

; ----------------------------------------------------------------------
; DATOS instrumentos_y_pistas: Los instrumentos propios, 8 bytes cada uno
;   (fm_instrumento_resta, 0xA811), y las pistas de efectos y canciones (cada
;   modulo las suyas) [b14:730E]
;   0xab47..0xbc00  (4281 bytes)
DATA_instrumentos_y_pistas:
	defb 061h,061h,01dh,027h,063h,080h,0ffh,0f6h,061h,061h,016h,060h,090h,070h,0f5h,0f5h	; ab47  aa.'c...aa.`.p..
	defb 011h,000h,001h,000h,009h,000h,011h,000h,011h,000h,001h,000h,009h,000h,001h,000h	; ab57  ................
	defb 0ffh,011h,000h,001h,000h,009h,000h,011h,000h,011h,000h,000h,000h,000h,000h,000h	; ab67  ................
	defb 000h,0ffh,019h,000h,009h,000h,001h,001h,012h,000h,019h,000h,001h,001h,001h,001h	; ab77  ................
	defb 002h,010h,0ffh,011h,000h,001h,001h,009h,000h,011h,000h,011h,001h,001h,000h,009h	; ab87  ................
	defb 000h,002h,000h,0ffh,019h,000h,009h,000h,001h,001h,012h,000h,019h,000h,001h,001h	; ab97  ................
	defb 001h,002h,001h,010h,0ffh,001h,001h,0ffh,012h,000h,000h,000h,000h,000h,000h,000h	; aba7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,011h	; abb7  ................
	defb 000h,008h,000h,001h,000h,008h,000h,011h,000h,008h,000h,001h,001h,008h,000h,0ffh	; abc7  ................
	defb 011h,000h,008h,000h,001h,000h,008h,000h,011h,000h,008h,000h,008h,008h,000h,008h	; abd7  ................
	defb 0ffh,018h,000h,001h,002h,000h,000h,000h,000h,001h,002h,000h,010h,0ffh,018h,000h	; abe7  ................
	defb 001h,002h,000h,000h,000h,000h,001h,011h,001h,011h,0ffh,011h,000h,000h,008h,000h	; abf7  ................
	defb 001h,011h,001h,001h,008h,000h,011h,0ffh,011h,001h,001h,008h,008h,008h,018h,000h	; ac07  ................
	defb 000h,010h,000h,000h,0ffh,011h,000h,000h,008h,000h,001h,011h,000h,001h,008h,000h	; ac17  ................
	defb 011h,0ffh,011h,000h,000h,008h,000h,001h,012h,000h,001h,008h,008h,018h,0ffh,018h	; ac27  ................
	defb 000h,001h,002h,000h,000h,018h,000h,001h,000h,000h,018h,0ffh,011h,000h,000h,008h	; ac37  ................
	defb 000h,001h,011h,001h,001h,008h,000h,019h,0ffh,018h,000h,001h,002h,000h,018h,000h	; ac47  ................
	defb 000h,001h,011h,001h,011h,0ffh,011h,000h,001h,000h,009h,000h,011h,000h,011h,000h	; ac57  ................
	defb 001h,000h,009h,000h,008h,000h,0ffh,011h,000h,001h,000h,009h,000h,011h,000h,011h	; ac67  ................
	defb 000h,001h,001h,009h,001h,008h,008h,0ffh,011h,000h,000h,001h,009h,000h,011h,000h	; ac77  ................
	defb 011h,000h,000h,001h,009h,000h,011h,000h,0ffh,011h,000h,000h,001h,009h,000h,011h	; ac87  ................
	defb 000h,011h,000h,001h,000h,008h,000h,018h,008h,0ffh,014h,004h,000h,004h,014h,004h	; ac97  ................
	defb 000h,004h,018h,000h,001h,000h,001h,000h,018h,000h,0ffh,011h,000h,002h,000h,000h	; aca7  ................
	defb 011h,002h,000h,000h,018h,001h,018h,0ffh,018h,000h,001h,001h,000h,01ah,000h,000h	; acb7  ................
	defb 010h,008h,008h,008h,0ffh,011h,000h,001h,002h,000h,000h,018h,000h,001h,002h,000h	; acc7  ................
	defb 010h,0ffh,011h,000h,001h,002h,000h,001h,018h,001h,009h,001h,000h,011h,0ffh,011h	; acd7  ................
	defb 001h,001h,008h,001h,008h,011h,001h,011h,008h,001h,008h,0ffh,000h,000h,000h,000h	; ace7  ................
	defb 010h,010h,001h,000h,002h,000h,000h,018h,0ffh,018h,000h,000h,011h,001h,001h,011h	; acf7  ................
	defb 001h,001h,011h,001h,011h,0ffh,011h,001h,001h,011h,001h,001h,011h,001h,001h,011h	; ad07  ................
	defb 001h,001h,0ffh,019h,009h,009h,019h,009h,009h,019h,009h,009h,019h,009h,009h,0ffh	; ad17  ................
	defb 019h,000h,001h,002h,000h,000h,018h,000h,001h,002h,000h,010h,0ffh,011h,000h,001h	; ad27  ................
	defb 002h,000h,000h,018h,001h,001h,008h,008h,018h,0ffh,000h,000h,001h,001h,018h,000h	; ad37  ................
	defb 018h,000h,0ffh,011h,000h,000h,000h,009h,000h,004h,000h,005h,000h,010h,000h,001h	; ad47  ................
	defb 000h,010h,000h,0ffh,011h,000h,000h,000h,009h,000h,004h,000h,005h,000h,010h,000h	; ad57  ................
	defb 009h,000h,018h,000h,0ffh,011h,000h,000h,000h,009h,000h,000h,010h,011h,000h,008h	; ad67  ................
	defb 000h,009h,001h,012h,000h,0ffh,014h,004h,000h,004h,001h,000h,001h,000h,018h,000h	; ad77  ................
	defb 000h,000h,010h,010h,018h,000h,0ffh,011h,000h,002h,000h,019h,000h,002h,000h,011h	; ad87  ................
	defb 000h,002h,000h,019h,000h,002h,000h,0ffh,011h,000h,002h,000h,019h,000h,002h,000h	; ad97  ................
	defb 011h,000h,008h,008h,011h,008h,010h,008h,0ffh,011h,000h,000h,001h,009h,000h,011h	; ada7  ................
	defb 000h,011h,000h,001h,000h,009h,000h,001h,000h,0ffh,011h,000h,000h,001h,009h,000h	; adb7  ................
	defb 011h,000h,011h,001h,008h,000h,001h,001h,018h,000h,0ffh,011h,001h,000h,001h,019h	; adc7  ................
	defb 000h,001h,000h,011h,000h,000h,001h,019h,000h,011h,001h,0ffh,011h,001h,000h,001h	; add7  ................
	defb 019h,000h,001h,000h,018h,000h,018h,000h,000h,000h,001h,001h,0ffh,010h,000h,000h	; ade7  ................
	defb 000h,009h,000h,010h,001h,011h,000h,009h,000h,009h,000h,008h,008h,0ffh,018h,008h	; adf7  ................
	defb 001h,008h,018h,001h,008h,001h,018h,000h,000h,000h,000h,000h,010h,010h,0ffh,011h	; ae07  ................
	defb 000h,000h,001h,009h,000h,011h,000h,011h,000h,000h,001h,009h,000h,001h,000h,0ffh	; ae17  ................
	defb 011h,001h,001h,001h,009h,001h,001h,011h,001h,001h,001h,001h,009h,001h,001h,001h	; ae27  ................
	defb 0ffh,011h,001h,001h,001h,009h,001h,001h,019h,000h,000h,000h,000h,000h,000h,001h	; ae37  ................
	defb 001h,0ffh,011h,001h,001h,001h,009h,001h,001h,011h,019h,001h,009h,001h,009h,009h	; ae47  ................
	defb 001h,001h,0ffh,011h,001h,001h,001h,001h,001h,019h,001h,001h,001h,019h,001h,001h	; ae57  ................
	defb 001h,001h,011h,0ffh,011h,001h,001h,001h,001h,001h,019h,001h,001h,001h,019h,001h	; ae67  ................
	defb 001h,001h,009h,019h,0ffh,011h,000h,009h,000h,011h,001h,002h,001h,011h,000h,009h	; ae77  ................
	defb 001h,018h,000h,018h,000h,0ffh,011h,011h,005h,000h,018h,000h,0ffh,011h,000h,001h	; ae87  ................
	defb 008h,000h,011h,011h,000h,001h,008h,000h,001h,0ffh,019h,000h,001h,001h,000h,011h	; ae97  ................
	defb 011h,000h,000h,018h,000h,000h,0ffh,010h,000h,000h,000h,001h,000h,000h,000h,012h	; aea7  ................
	defb 000h,000h,000h,0ffh,010h,000h,000h,000h,001h,000h,001h,000h,01ah,000h,001h,000h	; aeb7  ................
	defb 0ffh,012h,000h,000h,000h,009h,000h,001h,000h,009h,000h,001h,000h,0ffh,011h,000h	; aec7  ................
	defb 001h,000h,009h,000h,001h,000h,009h,000h,001h,000h,0ffh,012h,000h,000h,000h,009h	; aed7  ................
	defb 000h,008h,000h,008h,000h,008h,000h,0ffh,011h,000h,011h,019h,000h,011h,011h,000h	; aee7  ................
	defb 011h,01ah,000h,011h,0ffh,001h,000h,001h,008h,008h,008h,018h,000h,000h,014h,000h	; aef7  ................
	defb 000h,0ffh,023h,024h,024h,024h,025h,024h,024h,024h,025h,024h,026h,024h,025h,024h	; af07  ..#$$$%$$$%$&$%$
	defb 026h,024h,027h,0feh,00ah,0afh,006h,03bh,03ch,0ffh,03dh,03eh,0ffh,044h,045h,0ffh	; af17  &$'.....<.=>.DE.
	defb 0ffh,0f0h,06dh,023h,00dh,026h,00dh,024h,00dh,029h,00dh,024h,00dh,032h,00dh,036h	; af27  ..m#.&.$.).$.2.6
	defb 00dh,042h,0ffh,0f0h,02ch,057h,00ch,055h,00ch,059h,00ch,062h,00ch,066h,00dh,069h	; af37  .B..,W.U.Y.b.f.i
	defb 00dh,062h,00dh,059h,00dh,054h,00dh,050h,00dh,049h,00dh,047h,0ffh,0f0h,06ch,061h	; af47  .b.Y.T.P.I.G..la
	defb 00ch,063h,00ch,046h,00ch,049h,00ch,061h,00ch,063h,00ch,046h,00ch,049h,00ch,061h	; af57  .c.F.I.a.c.F.I.a
	defb 00ch,063h,00ch,046h,00ch,049h,00ch,059h,00ch,052h,00ch,046h,00ch,040h,00dh,023h	; af67  .c.F.I.Y.R.F.@.#
	defb 00dh,025h,00dh,029h,00dh,031h,00dh,02bh,00dh,032h,00dh,035h,0ffh,0f0h,06dh,00fh	; af77  .%.).1.+.2.5..m.
	defb 002h,00dh,00fh,009h,00dh,047h,00dh,039h,00dh,052h,00dh,059h,00dh,062h,00dh,066h	; af87  .....G.9.R.Y.b.f
	defb 0ffh,0f0h,06dh,045h,00ch,042h,00dh,00fh,01dh,00dh,00fh,01ah,00dh,039h,00dh,036h	; af97  ..mE.B.......9.6
	defb 0ffh,0f0h,06ch,00fh,01dh,00ch,00fh,01ah,00ch,00fh,01dh,00ch,00fh,01ah,00ch,00fh	; afa7  ..l.............
	defb 01dh,006h,00fh,009h,00ch,00fh,008h,00ch,00fh,006h,00ch,00fh,004h,00ch,00fh,003h	; afb7  ................
	defb 00ah,00fh,001h,0ffh,0f0h,07dh,065h,00dh,069h,00dh,072h,00ah,076h,00ah,076h,00ah	; afc7  .....}e.i.r.v.v.
	defb 076h,00ah,076h,00ah,076h,0ffh,0f0h,06ch,068h,00ch,065h,00ch,062h,00ch,068h,00ch	; afd7  v.v.v..lh.e.b.h.
	defb 072h,00ah,032h,00ah,033h,00ah,032h,00ah,033h,00ah,032h,00dh,033h,00dh,032h,00dh	; afe7  r.2.3.2.3.2.3.2.
	defb 033h,00dh,032h,00ch,036h,00ch,039h,00ch,042h,00ch,046h,00ch,049h,00ch,052h,00ch	; aff7  3.2.6.9.B.F.I.R.
	defb 056h,00ch,059h,00ch,062h,00ch,066h,006h,069h,0ffh,0f0h,02ch,075h,00ch,057h,00ch	; b007  V.Y.b.f.i..,u.W.
	defb 078h,00ch,057h,00dh,045h,00dh,052h,00dh,05ah,00dh,062h,00dh,05ah,00dh,052h,00dh	; b017  x.W.E.R.Z.b.Z.R.
	defb 045h,00dh,039h,0ffh,0f0h,06ch,038h,00dh,024h,00ch,038h,00dh,024h,00ch,038h,00dh	; b027  E.9..l8.$.8.$.8.
	defb 024h,00ch,038h,00dh,024h,00ch,038h,00dh,030h,00dh,021h,00dh,030h,00dh,024h,00dh	; b037  $.8.$.8.0.!.0.$.
	defb 030h,00dh,022h,00dh,030h,00dh,021h,00dh,030h,00dh,024h,00dh,030h,00dh,022h,00dh	; b047  0.".0.!.0.$.0.".
	defb 030h,00dh,021h,00dh,030h,00dh,024h,00dh,030h,00dh,022h,00dh,030h,00dh,021h,00dh	; b057  0.!.0.$.0.".0.!.
	defb 030h,00dh,024h,00dh,030h,00dh,022h,00dh,030h,00dh,021h,00dh,030h,00dh,030h,00dh	; b067  0.$.0.".0.!.0.0.
	defb 030h,00dh,032h,00dh,023h,00dh,035h,00dh,026h,0ffh,0f0h,02dh,067h,00dh,057h,006h	; b077  0.2.#.5.&..-g.W.
	defb 070h,0ffh,0f0h,04dh,068h,00dh,058h,00dh,071h,00dh,075h,0ffh,034h,022h,048h,049h	; b087  p..Mh.X.q.u.4"HI
	defb 008h,048h,046h,008h,0ffh,034h,029h,048h,044h,008h,048h,044h,008h,034h,029h,048h	; b097  .HF..4)HD.HD.4)H
	defb 049h,008h,048h,044h,008h,0ffh,034h,027h,048h,047h,008h,048h,042h,008h,0ffh,036h	; b0a7  I.HD..4'HG.HB..6
	defb 027h,004h,036h,026h,028h,027h,008h,036h,026h,028h,027h,008h,028h,02bh,008h,0ffh	; b0b7  '.6&('.6&('.(+..
	defb 034h,029h,048h,049h,008h,048h,044h,008h,0ffh,028h,022h,008h,028h,022h,0ffh,004h	; b0c7  4)HI.HD..(".("..
	defb 048h,046h,008h,048h,042h,008h,0ffh,004h,048h,041h,008h,048h,041h,008h,004h,048h	; b0d7  HF.HB...HA.HA..H
	defb 044h,008h,048h,041h,008h,0ffh,004h,048h,042h,008h,048h,03bh,008h,0ffh,046h,047h	; b0e7  D.HA...HB.H...FG
	defb 006h,048h,057h,006h,048h,056h,048h,054h,008h,048h,052h,008h,048h,051h,008h,0ffh	; b0f7  .HW.HVHT.HR.HQ..
	defb 004h,048h,044h,008h,048h,041h,008h,0ffh,048h,049h,048h,04bh,048h,051h,008h,048h	; b107  .HD.HA..HIHKHQ.H
	defb 049h,008h,0ffh,046h,052h,048h,056h,005h,048h,049h,008h,046h,052h,048h,056h,005h	; b117  I..FRHV.HI.FRHV.
	defb 048h,049h,008h,048h,052h,006h,048h,052h,048h,056h,008h,048h,05bh,008h,046h,059h	; b127  HI.HR.HRHV.H[.FY
	defb 048h,056h,008h,048h,052h,008h,048h,04bh,008h,094h,049h,006h,092h,059h,006h,094h	; b137  HV.HR.HK..I..Y..
	defb 049h,006h,0ffh,063h,05bh,09ah,059h,09ah,057h,09ah,056h,09ah,056h,093h,054h,098h	; b147  I..c[.Y.W.V.V.T.
	defb 056h,008h,054h,057h,048h,064h,006h,048h,062h,048h,061h,008h,0ffh,098h,059h,098h	; b157  V.TWHd.HbHa...Y.
	defb 05bh,0ffh,098h,061h,098h,062h,0ffh,002h,0fdh,004h,093h,0b0h,0fdh,002h,09ch,0b0h	; b167  [..a.b..........
	defb 0fdh,004h,093h,0b0h,0fdh,002h,09ch,0b0h,0fdh,002h,0adh,0b0h,0fdh,001h,0b6h,0b0h	; b177  ................
	defb 0fdh,004h,093h,0b0h,0fdh,002h,0adh,0b0h,0fdh,001h,0b6h,0b0h,0fdh,002h,0c7h,0b0h	; b187  ................
	defb 028h,029h,008h,048h,049h,008h,028h,028h,055h,048h,048h,049h,008h,028h,029h,008h	; b197  ().HI.((UHHI.().
	defb 036h,029h,006h,0feh,06fh,0b1h,002h,0fdh,004h,0d6h,0b0h,0fdh,002h,0deh,0b0h,0fdh	; b1a7  6)..o...........
	defb 004h,0d6h,0b0h,0fdh,002h,0deh,0b0h,0fdh,002h,0edh,0b0h,0fdh,001h,0f5h,0b0h,048h	; b1b7  ...............H
	defb 04bh,008h,0fdh,004h,0d6h,0b0h,0fdh,002h,0edh,0b0h,0fdh,001h,0f5h,0b0h,048h,052h	; b1c7  K.............HR
	defb 008h,0fdh,002h,007h,0b1h,006h,048h,044h,006h,055h,043h,048h,044h,005h,048h,044h	; b1d7  ......HD.UCHD.HD
	defb 008h,048h,041h,008h,0feh,0aeh,0b1h,00ah,0fbh,001h,001h,001h,001h,006h,0fdh,001h	; b1e7  .HA.............
	defb 00fh,0b1h,0fdh,001h,01ah,0b1h,094h,059h,0fdh,001h,00fh,0b1h,0fdh,001h,01ah,0b1h	; b1f7  .......Y........
	defb 093h,059h,048h,058h,008h,048h,059h,008h,0fdh,001h,04ah,0b1h,048h,061h,048h,062h	; b207  .YHX.HY...J.HaHb
	defb 048h,061h,008h,048h,05bh,008h,063h,059h,098h,056h,098h,057h,063h,059h,098h,05bh	; b217  Ha.H[.cY.V.WcY.[
	defb 098h,061h,063h,062h,098h,061h,098h,062h,046h,066h,048h,064h,008h,048h,062h,008h	; b227  .acb.a.bFfHd.Hb.
	defb 048h,059h,008h,0fdh,001h,04ah,0b1h,048h,05bh,008h,048h,059h,008h,048h,058h,008h	; b237  HY...J.H[.HY.HX.
	defb 0fdh,004h,064h,0b1h,0fdh,003h,069h,0b1h,098h,061h,098h,05bh,048h,059h,048h,059h	; b247  ..d...i..a.[HYHY
	defb 008h,048h,059h,048h,05bh,008h,048h,060h,008h,048h,061h,008h,0fdh,001h,00fh,0b1h	; b257  .HYH[.H`.Ha.....
	defb 0feh,0f9h,0b1h,006h,026h,022h,026h,032h,028h,022h,028h,022h,028h,030h,028h,030h	; b267  ....&"&2("("(0(0
	defb 026h,020h,028h,030h,028h,020h,026h,02ah,026h,029h,0fbh,001h,001h,001h,002h,02dh	; b277  & (0( &*&).....-
	defb 053h,02dh,050h,02dh,059h,02dh,056h,02dh,055h,02dh,052h,02dh,05ah,02dh,057h,02dh	; b287  S-P-Y-V-U-R-Z-W-
	defb 053h,02dh,050h,02dh,059h,02dh,056h,02dh,055h,02dh,052h,02dh,05ah,02dh,057h,0fbh	; b297  S-P-Y-V-U-R-Z-W.
	defb 000h,026h,029h,026h,022h,0ffh,006h,048h,049h,008h,048h,059h,008h,055h,052h,048h	; b2a7  .&)&"..HI.HY.URH
	defb 054h,048h,057h,008h,048h,057h,048h,056h,046h,055h,048h,056h,005h,048h,049h,008h	; b2b7  THW.HWHVFUHV.HI.
	defb 048h,049h,008h,0ffh,00ah,0fbh,001h,001h,001h,001h,048h,050h,048h,051h,048h,052h	; b2c7  HI........HPHQHR
	defb 008h,048h,062h,008h,055h,056h,048h,057h,048h,060h,008h,048h,05ah,048h,059h,046h	; b2d7  .Hb.UVHWH`.HZHYF
	defb 058h,048h,059h,006h,09ah,049h,09ah,051h,09ah,054h,09ah,059h,008h,048h,052h,008h	; b2e7  XHY..I.Q.T.Y.HR.
	defb 0ffh,026h,022h,028h,022h,028h,032h,028h,031h,028h,032h,026h,027h,028h,027h,028h	; b2f7  .&"("(2(1(2&'('(
	defb 037h,028h,036h,028h,037h,026h,029h,028h,029h,036h,029h,028h,029h,028h,029h,006h	; b307  7(6(7&)()6)()().
	defb 036h,022h,008h,0ffh,048h,052h,008h,048h,052h,046h,052h,048h,052h,048h,052h,008h	; b317  6"..HR.HRFRHRHR.
	defb 048h,052h,046h,052h,048h,052h,048h,054h,008h,048h,045h,046h,046h,048h,045h,048h	; b327  HRFRHRHT.HEFFHEH
	defb 046h,006h,046h,039h,008h,0ffh,00ah,0fbh,001h,001h,001h,001h,048h,056h,008h,048h	; b337  F.F9........HV.H
	defb 056h,046h,055h,048h,056h,048h,057h,008h,048h,057h,046h,056h,048h,057h,048h,059h	; b347  VFUHVHW.HWFVHWHY
	defb 008h,048h,048h,046h,049h,048h,048h,048h,049h,006h,046h,042h,008h,0ffh,0fdh,004h	; b357  .HHFIHHHI.FB....
	defb 0d0h,0b0h,028h,029h,008h,028h,029h,028h,029h,028h,030h,028h,031h,028h,032h,006h	; b367  ..().()()(0(1(2.
	defb 026h,022h,008h,0ffh,048h,059h,008h,048h,059h,048h,059h,008h,048h,059h,046h,059h	; b377  &"..HY.HYHY.HYFY
	defb 048h,058h,046h,057h,048h,056h,005h,048h,039h,048h,040h,048h,041h,048h,042h,006h	; b387  HXFWHV.H9H@HAHB.
	defb 048h,059h,006h,0ffh,00ah,0fbh,001h,001h,001h,001h,048h,050h,008h,048h,049h,048h	; b397  HY........HP.HIH
	defb 050h,008h,048h,052h,048h,049h,008h,048h,050h,048h,052h,008h,048h,050h,048h,039h	; b3a7  P.HRHI.HPHR.HPH9
	defb 008h,048h,039h,048h,055h,048h,054h,048h,053h,048h,052h,006h,048h,062h,006h,0ffh	; b3b7  .H9HUHTHSHR.Hb..
	defb 046h,051h,048h,054h,005h,046h,054h,048h,053h,0fdh,001h,053h,0b1h,0fdh,002h,076h	; b3c7  FQHT.FTHS..S...v
	defb 0b1h,0fdh,001h,083h,0b1h,0fdh,001h,053h,0b1h,0fdh,001h,09ch,0b1h,063h,059h,048h	; b3d7  .......S.....cYH
	defb 059h,048h,054h,048h,051h,048h,059h,048h,054h,048h,051h,0fdh,004h,0afh,0b1h,0fdh	; b3e7  YHTHQHYHTHQ.....
	defb 002h,0b6h,0b1h,046h,059h,006h,002h,001h,001h,001h,0fdh,002h,0c3h,0b1h,0feh,03eh	; b3f7  ...FY..........>
	defb 0b3h,00ah,0fbh,001h,001h,001h,001h,046h,046h,048h,052h,006h,048h,046h,048h,052h	; b407  .......FFHR.HFHR
	defb 006h,046h,041h,048h,040h,046h,042h,048h,04bh,006h,048h,042h,048h,04bh,006h,046h	; b417  .FAH@FBHK.HBHK.F
	defb 03bh,048h,040h,046h,044h,048h,051h,006h,048h,044h,048h,051h,006h,046h,041h,048h	; b427  .H@FDHQ.HDHQ.FAH
	defb 044h,048h,042h,008h,048h,047h,046h,048h,055h,049h,09ah,04bh,09ah,049h,09ah,04bh	; b437  DHB.HGFHUI.K.I.K
	defb 096h,049h,00ah,0fdh,001h,0dah,0b1h,048h,051h,008h,003h,048h,051h,046h,052h,048h	; b447  .I.....HQ..HQFRH
	defb 054h,0fdh,001h,0dah,0b1h,046h,051h,048h,052h,046h,054h,048h,059h,005h,046h,059h	; b457  T....FQHRFTHY.FY
	defb 048h,058h,0fdh,001h,001h,0b2h,0fdh,003h,022h,0b2h,0fdh,001h,02fh,0b2h,0fdh,001h	; b467  HX......".../...
	defb 001h,0b2h,0fdh,001h,03ch,0b2h,048h,061h,006h,048h,05bh,048h,05bh,048h,05bh,048h	; b477  ....<.Ha.H[H[H[H
	defb 059h,048h,059h,048h,059h,048h,057h,048h,057h,048h,057h,0fdh,001h,0dah,0b1h,048h	; b487  YHYHYHWHWHW....H
	defb 051h,008h,003h,048h,051h,046h,052h,048h,054h,0fdh,001h,0dah,0b1h,046h,051h,048h	; b497  Q..HQFRHT....FQH
	defb 052h,046h,054h,048h,059h,005h,046h,059h,048h,058h,0fdh,001h,001h,0b2h,0fdh,003h	; b4a7  RFTHY.FYHX......
	defb 022h,0b2h,0fdh,001h,02fh,0b2h,0fdh,001h,001h,0b2h,0fdh,001h,03ch,0b2h,071h,061h	; b4b7  ".../.......<.qa
	defb 0fdh,004h,04fh,0b2h,0fdh,004h,056h,0b2h,046h,062h,0fdh,001h,05dh,0b2h,048h,042h	; b4c7  ..O...V.Fb..].HB
	defb 008h,0fdh,001h,05dh,0b2h,0fdh,002h,071h,0b2h,0feh,009h,0b4h,006h,026h,022h,026h	; b4d7  ...]...q.....&"&
	defb 032h,028h,022h,028h,022h,028h,030h,028h,030h,026h,020h,028h,030h,028h,020h,026h	; b4e7  2("("(0(0& (0( &
	defb 02ah,026h,029h,0fbh,001h,001h,001h,002h,02dh,053h,02dh,050h,02dh,059h,02dh,056h	; b4f7  *&).....-S-P-Y-V
	defb 02dh,055h,02dh,052h,02dh,05ah,02dh,057h,02dh,053h,02dh,050h,02dh,059h,02dh,056h	; b507  -U-R-Z-W-S-P-Y-V
	defb 02dh,055h,02dh,052h,02dh,05ah,02dh,057h,0fbh,000h,026h,029h,026h,022h,0ffh,006h	; b517  -U-R-Z-W..&)&"..
	defb 048h,049h,008h,048h,059h,008h,055h,052h,048h,054h,048h,057h,008h,048h,057h,048h	; b527  HI.HY.URHTHW.HWH
	defb 056h,046h,055h,048h,056h,005h,048h,049h,008h,048h,049h,008h,0ffh,00ah,0fbh,001h	; b537  VFUHV.HI.HI.....
	defb 001h,001h,001h,048h,050h,048h,051h,048h,052h,008h,048h,062h,008h,055h,056h,048h	; b547  ...HPHQHR.Hb.UVH
	defb 057h,048h,060h,008h,048h,05ah,048h,059h,046h,058h,048h,059h,006h,09ah,049h,09ah	; b557  WH`.HZHYFXHY..I.
	defb 051h,09ah,054h,09ah,059h,008h,048h,052h,008h,0ffh,026h,022h,028h,022h,028h,032h	; b567  Q.T.Y.HR..&"("(2
	defb 028h,031h,028h,032h,026h,027h,028h,027h,028h,037h,028h,036h,028h,037h,026h,029h	; b577  (1(2&'('(7(6(7&)
	defb 028h,029h,036h,029h,028h,029h,028h,029h,006h,036h,022h,008h,0ffh,048h,052h,008h	; b587  ()6)()().6"..HR.
	defb 048h,052h,046h,052h,048h,052h,048h,052h,008h,048h,052h,046h,052h,048h,052h,048h	; b597  HRFRHRHR.HRFRHRH
	defb 054h,008h,048h,045h,046h,046h,048h,045h,048h,046h,006h,046h,039h,008h,0ffh,00ah	; b5a7  T.HEFFHEHF.F9...
	defb 0fbh,001h,001h,001h,001h,048h,056h,008h,048h,056h,046h,055h,048h,056h,048h,057h	; b5b7  .....HV.HVFUHVHW
	defb 008h,048h,057h,046h,056h,048h,057h,048h,059h,008h,048h,048h,046h,049h,048h,048h	; b5c7  .HWFVHWHY.HHFIHH
	defb 048h,049h,006h,046h,042h,008h,0ffh,0fdh,004h,026h,0b1h,028h,029h,008h,028h,029h	; b5d7  HI.FB....&.().()
	defb 028h,029h,028h,030h,028h,031h,028h,032h,006h,026h,022h,008h,0ffh,048h,059h,008h	; b5e7  ()(0(1(2.&"..HY.
	defb 048h,059h,048h,059h,008h,048h,059h,046h,059h,048h,058h,046h,057h,048h,056h,005h	; b5f7  HYHY.HYFYHXFWHV.
	defb 048h,039h,048h,040h,048h,041h,048h,042h,006h,048h,059h,006h,0ffh,00ah,0fbh,001h	; b607  H9H@HAHB.HY.....
	defb 001h,001h,001h,048h,050h,008h,048h,049h,048h,050h,008h,048h,052h,048h,049h,008h	; b617  ...HP.HIHP.HRHI.
	defb 048h,050h,048h,052h,008h,048h,050h,048h,039h,008h,048h,039h,048h,055h,048h,054h	; b627  HPHR.HPH9.H9HUHT
	defb 048h,053h,048h,052h,006h,048h,062h,006h,0ffh,006h,048h,062h,006h,0ffh,048h,054h	; b637  HSHR.Hb...Hb..HT
	defb 0fdh,001h,081h,0b3h,046h,051h,048h,052h,046h,054h,048h,059h,005h,046h,059h,048h	; b647  ....FQHRFTHY.FYH
	defb 058h,0fdh,001h,0a8h,0b3h,0fdh,003h,0c9h,0b3h,0fdh,001h,0d6h,0b3h,0fdh,001h,0a8h	; b657  X...............
	defb 0b3h,0fdh,001h,0e3h,0b3h,071h,061h,0fdh,004h,0f6h,0b3h,0fdh,004h,0fdh,0b3h,046h	; b667  .....qa........F
	defb 062h,0fdh,001h,004h,0b4h,048h,042h,008h,0fdh,001h,004h,0b4h,0fdh,002h,018h,0b4h	; b677  b....HB.........
	defb 0feh,0b0h,0b5h,006h,026h,022h,026h,032h,028h,022h,028h,022h,028h,030h,028h,030h	; b687  ....&"&2("("(0(0
	defb 026h,020h,028h,030h,028h,020h,026h,02ah,026h,029h,0fbh,001h,001h,001h,002h,02dh	; b697  & (0( &*&).....-
	defb 053h,02dh,050h,02dh,059h,02dh,056h,02dh,055h,02dh,052h,02dh,05ah,02dh,057h,02dh	; b6a7  S-P-Y-V-U-R-Z-W-
	defb 053h,02dh,050h,02dh,059h,02dh,056h,02dh,055h,02dh,052h,02dh,05ah,02dh,057h,0fbh	; b6b7  S-P-Y-V-U-R-Z-W.
	defb 000h,026h,029h,026h,022h,0ffh,006h,048h,049h,008h,048h,059h,008h,055h,052h,048h	; b6c7  .&)&"..HI.HY.URH
	defb 054h,048h,057h,008h,048h,057h,048h,056h,046h,055h,048h,056h,005h,048h,049h,008h	; b6d7  THW.HWHVFUHV.HI.
	defb 048h,049h,008h,0ffh,00ah,0fbh,001h,001h,001h,001h,048h,050h,048h,051h,048h,052h	; b6e7  HI........HPHQHR
	defb 008h,048h,062h,008h,055h,056h,048h,057h,048h,060h,008h,048h,05ah,048h,059h,046h	; b6f7  .Hb.UVHWH`.HZHYF
	defb 058h,048h,059h,006h,09ah,049h,09ah,051h,09ah,054h,09ah,059h,008h,048h,052h,008h	; b707  XHY..I.Q.T.Y.HR.
	defb 0ffh,026h,022h,028h,022h,028h,032h,028h,031h,028h,032h,026h,027h,028h,027h,028h	; b717  .&"("(2(1(2&'('(
	defb 037h,028h,036h,028h,037h,026h,029h,028h,029h,036h,029h,028h,029h,028h,029h,006h	; b727  7(6(7&)()6)()().
	defb 036h,022h,008h,0ffh,048h,052h,008h,048h,052h,046h,052h,048h,052h,048h,052h,008h	; b737  6"..HR.HRFRHRHR.
	defb 048h,052h,046h,052h,048h,052h,048h,054h,008h,048h,045h,046h,046h,048h,045h,048h	; b747  HRFRHRHT.HEFFHEH
	defb 046h,006h,046h,039h,008h,0ffh,00ah,0fbh,001h,001h,001h,001h,048h,056h,008h,048h	; b757  F.F9........HV.H
	defb 056h,046h,055h,048h,056h,048h,057h,008h,048h,057h,046h,056h,048h,057h,048h,059h	; b767  VFUHVHW.HWFVHWHY
	defb 008h,048h,048h,046h,049h,048h,048h,048h,049h,006h,046h,042h,008h,0ffh,0fdh,004h	; b777  .HHFIHHHI.FB....
	defb 0cdh,0b2h,028h,029h,008h,028h,029h,028h,029h,028h,030h,028h,031h,028h,032h,006h	; b787  ..().()()(0(1(2.
	defb 026h,022h,008h,0ffh,048h,059h,008h,048h,059h,048h,059h,008h,048h,059h,046h,059h	; b797  &"..HY.HYHY.HYFY
	defb 048h,058h,046h,057h,048h,056h,005h,048h,039h,048h,040h,048h,041h,048h,042h,006h	; b7a7  HXFWHV.H9H@HAHB.
	defb 048h,059h,006h,0ffh,00ah,0fbh,001h,001h,001h,001h,048h,050h,008h,048h,049h,048h	; b7b7  HY........HP.HIH
	defb 050h,008h,048h,052h,048h,049h,008h,048h,050h,048h,052h,008h,048h,050h,048h,039h	; b7c7  P.HRHI.HPHR.HPH9
	defb 008h,048h,039h,048h,055h,048h,054h,048h,053h,048h,052h,006h,048h,062h,006h,0ffh	; b7d7  .H9HUHTHSHR.Hb..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7e7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h	; b7f7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b807  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b817  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b827  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b837  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b847  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b857  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b867  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b877  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b887  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b897  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8a7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8b7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8c7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8d7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8e7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h	; b8f7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b907  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b917  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b927  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b937  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b947  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b957  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b967  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b977  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b987  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b997  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9a7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9b7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9c7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9d7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9e7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h	; b9f7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba07  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba17  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba27  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba37  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba47  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba57  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba67  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba77  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba87  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba97  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; baa7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bab7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bac7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bad7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bae7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h	; baf7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb07  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb17  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb27  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb37  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb47  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb57  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb67  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb77  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb87  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb97  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bba7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbb7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbc7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbd7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbe7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbf7  .........
