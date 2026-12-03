; ==========================================================================
; QUINPL - Bit2 (1988) - MSX2 - MegaROM de 256 KB (ASCII 8 KB) - banco 14
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x06000


; ======================================================================
; CODIGO 0x6000..0x6075  (117 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== El motor de sonido =====
; ----------------------------------------------------------------------
sonido:		; Un cuadro de sonido: con MSX-MUSIC el motor FM (b14:60B5), si no el del PSG (b14:664E)
	ld a,(0e00ch)		;6000   ; 0xE00C slot de MSX-MUSIC (0: no hay)
	and a			;6003
	jp z,psg		;6004   ; psg: Un cuadro sin MSX-MUSIC
	jp fm		;6007   ; fm: Un cuadro con MSX-MUSIC
opll_instrumento_propio:		; Los 8 registros del instrumento propio del OPLL (R#0-R#7) desde 0xEE10
	ld hl,0ee10h		;600a
	ld c,000h		;600d
	ld b,008h		;600f
L_6011:
	ld a,c			;6011
	out (07ch),a		;6012
	call opll_espera		;6014   ; opll_espera: La espera entre los dos `out`
	ld a,(hl)			;6017
	out (07dh),a		;6018
	inc c			;601a
	inc hl			;601b
	djnz L_6011		;601c
	ret			;601e
opll_volumenes:		; Los volumenes de los canales 0-6 (R#0x30-0x36) con el volumen general (0xEE0D); y los de la bateria (R#0x36-0x38)
	ld hl,0ee18h		;601f
	ld c,030h		;6022
	ld b,007h		;6024
L_6026:
	push bc			;6026
	ld a,(hl)			;6027
	call opll_volumen		;6028   ; opll_volumen: El nibble bajo de A es el volumen
	pop bc			;602b
	inc hl			;602c
	inc c			;602d
	djnz L_6026		;602e
	ld a,002h		;6030
	ld c,036h		;6032
	call opll_volumen		;6034   ; opll_volumen: El nibble bajo de A es el volumen
	ld b,a			;6037
	and 00fh		;6038
	sla a		;603a
	sla a		;603c
	sla a		;603e
	sla a		;6040
	add a,b			;6042
	inc c			;6043
	call opll_escribe		;6044   ; opll_escribe: Registro C del OPLL = A
	inc c			;6047
	call opll_escribe		;6048   ; opll_escribe: Registro C del OPLL = A
	ret			;604b
opll_escribe:		; Registro C del OPLL = A (puerto 0x7C el registro, 0x7D el valor)
	ld b,a			;604c
	ld a,c			;604d
	out (07ch),a		;604e
	call opll_espera		;6050   ; opll_espera: La espera entre los dos `out`
	ld a,b			;6053
	out (07dh),a		;6054
	ld a,b			;6056
	ret			;6057
opll_volumen:		; El nibble bajo de A es el volumen (0 = el mas alto): se le suma 15 - 0xEE0D (tope 15) y se escribe en el registro C
	ld b,a			;6058
	ld a,(0ee0dh)		;6059
	ld e,a			;605c
	ld a,00fh		;605d
	sub e			;605f
	ld e,a			;6060
	ld a,b			;6061
	and 00fh		;6062
	add a,e			;6064
	cp 00fh		;6065
	jr c,L_606B		;6067
	ld a,00fh		;6069
L_606B:
	ld e,a			;606b
	ld a,b			;606c
	and 0f0h		;606d
	add a,e			;606f
	call opll_escribe		;6070   ; opll_escribe: Registro C del OPLL = A
	ret			;6073
opll_espera:		; La espera entre los dos `out`: un `ret`
	ret			;6074

; ----------------------------------------------------------------------
; DATOS opll_relleno (tramo): Bytes de la espera de antes (sin lectores)
;   0x6075..0x6076  (1 bytes)  de 0x6075..0x607c (7 bytes)
DATA_opll_relleno:
	defb 0c9h	; 6075

; ----------------------------------------------------------------------
; DATOS bateria_tonos: Las frecuencias de los tres canales de bateria (tono
;   bajo, alto)
;   0x6076..0x607c  (6 bytes)
DATA_bateria_tonos:
	defb 020h,003h,030h,005h,0c0h,001h	; 6076

; ======================================================================
; CODIGO 0x607c..0x609d  (33 bytes)
; ======================================================================


opll_bateria_tonos:		; R#0x0E = A y las frecuencias fijas de la bateria (b14:6076: R#0x16-0x18 y R#0x26-0x28)
	ld c,00eh		;607c
	call opll_escribe		;607e   ; opll_escribe: Registro C del OPLL = A
	ld de,06076h		;6081
	ld b,003h		;6084
	ld l,016h		;6086
	ld h,026h		;6088
L_608A:
	push bc			;608a
	ld a,(de)			;608b
	inc de			;608c
	ld c,l			;608d
	call opll_escribe		;608e   ; opll_escribe: Registro C del OPLL = A
	ld a,(de)			;6091
	inc de			;6092
	ld c,h			;6093
	call opll_escribe		;6094   ; opll_escribe: Registro C del OPLL = A
	inc l			;6097
	inc h			;6098
	pop bc			;6099
	djnz L_608A		;609a
	ret			;609c

; ----------------------------------------------------------------------
; DATOS frecuencias_fm: Los F-Number del OPLL de las doce notas (palabras de 9
;   bits: 0x157, 0x2B5 ... 0x343)
;   0x609d..0x60b5  (24 bytes)
DATA_frecuencias_fm:
	defw 00157h,002b5h,002c0h,002cch,002d8h,002e5h,002f2h,00301h,00310h,00320h,00331h,00343h	; 609d

; ======================================================================
; CODIGO 0x60b5..0x65e5  (1328 bytes)
; ======================================================================


fm:		; Un cuadro con MSX-MUSIC: la musica pedida (si es mas importante que la que suena), el efecto pedido y los seis canales FM de 0xEE20 (48 bytes) y la bateria
	ld a,(0ec02h)		;60b5   ; 0xEC02 pedida contra 0xEC03 sonando: gana el numero mas alto
	and a			;60b8
	jr z,fm_efecto		;60b9
	ld a,(0ec03h)		;60bb   ; 0xEC03 musica sonando
	and a			;60be
	jr z,fm_musica_nueva		;60bf
	ld b,a			;60c1
	ld a,(0ec02h)		;60c2   ; 0xEC02 musica pedida
	cp b			;60c5
	jr c,L_60CD		;60c6
	jr fm_efecto		;60c8
fm_musica_nueva:		; La pedida pasa a sonar y empieza (b14:6478)
	ld a,(0ec02h)		;60ca   ; 0xEC02 musica pedida
L_60CD:
	ld (0ec03h),a		;60cd   ; 0xEC03 musica sonando
	xor a			;60d0
	ld (0ec02h),a		;60d1   ; 0xEC02 musica pedida
	call fm_empieza_musica		;60d4   ; fm_empieza_musica: Empieza la musica 0xEC03
fm_efecto:		; El efecto pedido (0xEC00) pasa a sonar (0xEC01) y empieza (b14:6533)
	ld a,(0ec00h)		;60d7   ; 0xEC00 efecto pedido
	and a			;60da
	jr z,fm_canales		;60db
	ld a,(0ec00h)		;60dd   ; 0xEC00 efecto pedido
	ld (0ec01h),a		;60e0   ; 0xEC01 efecto sonando
	xor a			;60e3
	ld (0ec00h),a		;60e4   ; 0xEC00 efecto pedido
	call fm_empieza_efecto		;60e7   ; fm_empieza_efecto: Empieza el efecto 0xEC01
fm_canales:		; Los seis canales: leer la pista (b14:6214), tecla (b14:6106) y tono (b14:6132)
	ld iy,0ee20h		;60ea
	ld b,006h		;60ee
L_60F0:
	push bc			;60f0
	call fm_pista		;60f1   ; fm_pista: Si toca
	call fm_tecla_nota		;60f4   ; fm_tecla_nota: Al empezar nota
	call fm_tono		;60f7   ; fm_tono: Si hay vibrato
	ld de,00030h		;60fa
	add iy,de		;60fd
	pop bc			;60ff
	djnz L_60F0		;6100
	call bateria		;6102   ; bateria: La pista de bateria
	ret			;6105
fm_tecla_nota:		; Al empezar nota (+0 = 2): su frecuencia (+6, +7) a +0x22, +0x23 y la tecla puesta (0x10)
	ld a,(iy+000h)		;6106
	and a			;6109
	ret z			;610a
	cp 002h		;610b
	jr nz,fm_tecla_suelta		;610d
	inc a			;610f
	ld (iy+000h),a		;6110
	ld a,(iy+006h)		;6113
	ld (iy+022h),a		;6116
	ld a,(iy+007h)		;6119
	ld (iy+023h),a		;611c
	ld (iy+00fh),010h		;611f
	ret			;6123
fm_tecla_suelta:		; Al acabar (+4 = 2): tecla quitada (0x80)
	ld a,(iy+004h)		;6124
	cp 002h		;6127
	ret nz			;6129
	inc (iy+004h)		;612a
	ld (iy+00fh),080h		;612d
	ret			;6131
fm_tono:		; Si hay vibrato (+0x13) o cambio de tecla (+0x0F): R#0x20+canal (tecla, octava, bit 8) y R#0x10+canal (frecuencia baja)
	ld a,(iy+013h)		;6132
	and a			;6135
	jr nz,fm_tono_escribe		;6136
	ld a,(iy+00fh)		;6138
	and a			;613b
	ret z			;613c
fm_tono_escribe:		; Escribe los dos registros del canal (+0x25, +0x24)
	ld a,(iy+022h)		;613d
	ld l,a			;6140
	ld a,(iy+023h)		;6141
	ld h,a			;6144
	ld c,h			;6145
	ld a,(iy+00fh)		;6146
	and 07fh		;6149
	or c			;614b
	ld c,(iy+025h)		;614c
	call opll_escribe		;614f   ; opll_escribe: Registro C del OPLL = A
	ld a,l			;6152
	ld c,(iy+024h)		;6153
	call opll_escribe		;6156   ; opll_escribe: Registro C del OPLL = A
	ret			;6159

; ----------------------------------------------------------------------
; ===== La bateria =====
; ----------------------------------------------------------------------
bateria:		; La pista de bateria (0xEF40): cada golpe dura lo que diga el tempo (b14:65E5)
	ld iy,0ef40h		;615a
	ld a,(iy+000h)		;615e
	and a			;6161
	ret z			;6162
	cp 001h		;6163
	jr nz,bateria_paso		;6165
	inc (iy+000h)		;6167
	ld a,(0ee0ch)		;616a
	ld hl,065e5h		;616d
	call tabla_b14		;6170   ; tabla_b14: A =
	ld (iy+005h),a		;6173
	ld (iy+003h),a		;6176
	jr bateria_frase		;6179
bateria_paso:		; Cuenta atras; al acabarse, el golpe siguiente de la pista; 0xFF: se acaba la frase y se pasa a la siguiente
	dec (iy+003h)		;617b
	jr nz,bateria_suelta		;617e
	ld (iy+007h),000h		;6180
	ld a,(iy+005h)		;6184
	ld (iy+003h),a		;6187
	ld e,(iy+001h)		;618a
	ld d,(iy+002h)		;618d
	ld a,(de)			;6190
	cp 0ffh		;6191
	jr nz,bateria_golpe		;6193
	ld hl,065e5h		;6195
	ld a,(0ee0ch)		;6198
	call tabla_b14		;619b   ; tabla_b14: A =
	ld (iy+005h),a		;619e
	ld (iy+003h),a		;61a1
bateria_frase:		; La frase siguiente de la lista (+0x0A, +0x0B): 0xFF vuelve al principio de la lista (+8, +9); 0xFE nn nn salta
	ld e,(iy+00ah)		;61a4
	ld d,(iy+00bh)		;61a7
	ld a,(de)			;61aa
	cp 0ffh		;61ab
	jr z,bateria_vuelta		;61ad
	cp 0feh		;61af
	jr nz,bateria_nueva		;61b1
	inc de			;61b3
	ld a,(de)			;61b4
	ld (iy+00ah),a		;61b5
	inc de			;61b8
	ld a,(de)			;61b9
	ld (iy+00bh),a		;61ba
	jp bateria_frase		;61bd   ; bateria_frase: La frase siguiente de la lista
bateria_vuelta:		; Al principio de la lista
	ld a,(iy+008h)		;61c0
	ld (iy+00ah),a		;61c3
	ld a,(iy+009h)		;61c6
	ld (iy+00bh),a		;61c9
	jr bateria_frase		;61cc
bateria_nueva:		; La frase: su puntero de b14:723C
	inc de			;61ce
	ld (iy+00ah),e		;61cf
	ld (iy+00bh),d		;61d2
	ld hl,0723ch		;61d5
	call tabla_palabra_b14		;61d8   ; tabla_palabra_b14: DE = palabra A de HL
	ld a,(de)			;61db
bateria_golpe:		; Los instrumentos del golpe (bits 0-4) con el modo bateria (bit 5) en R#0x0E
	and 01fh		;61dc
	set 5,a		;61de
	ld (iy+006h),a		;61e0
	inc de			;61e3
	ld (iy+001h),e		;61e4
	ld (iy+002h),d		;61e7
	jr bateria_escribe		;61ea
bateria_suelta:		; Al cuadro siguiente los suelta
	cp 001h		;61ec
	jr nz,bateria_suelta_2		;61ee
	ld a,(iy+006h)		;61f0
	cp 022h		;61f3
	ret nz			;61f5
	ld (iy+006h),020h		;61f6
	jr bateria_escribe		;61fa
bateria_suelta_2:		; Los suelta (deja el bit 5 y el bombo)
	ld a,(iy+007h)		;61fc
	and a			;61ff
	ret nz			;6200
	inc (iy+007h)		;6201
	ld a,(iy+006h)		;6204
	and 022h		;6207
	ld (iy+006h),a		;6209
bateria_escribe:		; R#0x0E = A
	ld b,a			;620c
	ld a,b			;620d
	ld c,00eh		;620e
	call opll_escribe		;6210   ; opll_escribe: Registro C del OPLL = A
	ret			;6213

; ----------------------------------------------------------------------
; ===== Leer la pista de un canal FM =====
; ----------------------------------------------------------------------
fm_pista:		; Si toca (+0 = 1), lee la pista (+1, +2): ordenes de 0xF7 en adelante, notas y silencios
	ld a,(iy+000h)		;6214
	and a			;6217
	ret z			;6218
	cp 001h		;6219
	jp nz,fm_duracion		;621b   ; fm_duracion: Mientras suena
	ld e,(iy+001h)		;621e
	ld d,(iy+002h)		;6221
fm_orden:		; Ordenes (medidas en la cadena de `cp`): 0xFF fin, 0xFE punto de vuelta, 0xFD frase n veces, 0xFC tempo, 0xFB un byte (y tres mas si no es 0), 0xF7 instrumento propio
	ld a,(de)			;6224
	cp 0ffh		;6225
	jp z,fm_fin		;6227   ; fm_fin: 0xFF
	cp 0feh		;622a
	jp z,fm_vuelta		;622c   ; fm_vuelta: 0xFE nn nn
	cp 0fdh		;622f
	jp z,fm_frase		;6231   ; fm_frase: 0xFD n nn nn
	cp 0fch		;6234
	jp z,fm_tempo		;6236   ; fm_tempo: 0xFC n
	cp 0fbh		;6239
	jp z,fm_fb		;623b   ; fm_fb: 0xFB n
	cp 0f7h		;623e
	jp z,fm_instrumento		;6240   ; fm_instrumento: 0xF7
	cp 0f0h		;6243
	jr nz,fm_nota		;6245
	inc de			;6247
	jr fm_orden		;6248
fm_nota:		; Nota o silencio: el nibble alto es la nota (0 = silencio) y el bajo la duracion (0x0F: la da el byte de despues)
	push af			;624a
	ld (iy+01ah),000h		;624b
	ld (iy+01bh),000h		;624f
	ld (iy+018h),000h		;6253
	ld a,(iy+014h)		;6257
	ld (iy+017h),a		;625a
	pop af			;625d
	and 0f0h		;625e
	and a			;6260
	jr nz,fm_nota_tecla		;6261
	ld a,(iy+028h)		;6263
	cp 003h		;6266
	jr nz,fm_silencio		;6268
	ld a,(0ec01h)		;626a   ; 0xEC01 efecto sonando
	and a			;626d
	jp nz,fm_nota_tecla		;626e   ; fm_nota_tecla: Nota
fm_silencio:		; Silencio: tecla fuera (+4 = 2) y su duracion
	ld (iy+004h),002h		;6271
	ld a,(de)			;6275
	and 00fh		;6276
	cp 00fh		;6278
	jr nz,fm_silencio_tabla		;627a
	inc de			;627c
	ld a,(de)			;627d
	ld (iy+005h),a		;627e
	ld (iy+000h),003h		;6281
	jp fm_pista_sigue		;6285   ; fm_pista_sigue: Guarda donde sigue la pista
fm_silencio_tabla:		; Duracion de la tabla del tempo (b14:65E8)
	push af			;6288
	push de			;6289
	ld hl,065e8h		;628a
	ld a,(0ee0ch)		;628d
	call tabla_palabra_b14		;6290   ; tabla_palabra_b14: DE = palabra A de HL
	ex de,hl			;6293
	pop de			;6294
	pop af			;6295
	call tabla_b14		;6296   ; tabla_b14: A =
	ld (iy+005h),a		;6299
	ld (iy+000h),003h		;629c
	jp fm_pista_sigue		;62a0   ; fm_pista_sigue: Guarda donde sigue la pista
fm_nota_tecla:		; Nota: tecla dentro (+4 = 1) y su duracion
	ld (iy+004h),001h		;62a3
	ld a,(de)			;62a7
	and 00fh		;62a8
	cp 00fh		;62aa
	jr nz,fm_nota_tabla		;62ac
	inc de			;62ae
	ld a,(de)			;62af
	ld (iy+005h),a		;62b0
	dec a			;62b3
	ld (iy+003h),a		;62b4
	ld (iy+02bh),000h		;62b7
	jp fm_nota_octava		;62bb   ; fm_nota_octava: El byte siguiente
fm_nota_tabla:		; Duracion de la tabla del tempo (b14:661B)
	push af			;62be
	push de			;62bf
	ld a,(0ee0ch)		;62c0
	ld hl,0661bh		;62c3
	call tabla_palabra_b14		;62c6   ; tabla_palabra_b14: DE = palabra A de HL
	ex de,hl			;62c9
	pop de			;62ca
	pop af			;62cb
	call tabla_b14		;62cc   ; tabla_b14: A =
	ld (iy+003h),a		;62cf
	ld a,(de)			;62d2
	and 00fh		;62d3
	push af			;62d5
	push de			;62d6
	ld hl,065e8h		;62d7
	ld a,(0ee0ch)		;62da
	call tabla_palabra_b14		;62dd   ; tabla_palabra_b14: DE = palabra A de HL
	ex de,hl			;62e0
	pop de			;62e1
	pop af			;62e2
	call tabla_b14		;62e3   ; tabla_b14: A =
	ld (iy+005h),a		;62e6
fm_nota_octava:		; El byte siguiente: octava (nibble alto) o instrumento y volumen
	inc de			;62e9
	ld a,(de)			;62ea
	and 0f0h		;62eb
	srl a		;62ed   ; /2
	srl a		;62ef   ; /4
	srl a		;62f1   ; /8
	srl a		;62f3
	and a			;62f5
	jr nz,fm_nota_frecuencia		;62f6
	ld a,(de)			;62f8
	and 00fh		;62f9
	ld (iy+007h),a		;62fb
	inc de			;62fe
	ld a,(de)			;62ff
	ld (iy+006h),a		;6300
	jr fm_nota_hecha		;6303
fm_nota_frecuencia:		; La frecuencia de la nota
	ld a,(de)			;6305
	and 00fh		;6306
	ld hl,0609dh		;6308
	add a,a			;630b
	call tabla_b14		;630c   ; tabla_b14: A =
	ld (iy+006h),a		;630f
	inc hl			;6312
	ld b,(hl)			;6313
	ld a,(de)			;6314
	and 0f0h		;6315
	srl a		;6317   ; /2
	srl a		;6319   ; /4
	srl a		;631b   ; /8
	srl a		;631d
	dec a			;631f
	sla a		;6320
	add a,b			;6322
	ld (iy+007h),a		;6323
fm_nota_hecha:		; +0 = 2: empieza en el cuadro siguiente
	ld (iy+000h),002h		;6326
fm_pista_sigue:		; Guarda donde sigue la pista
	inc de			;632a
	ld a,e			;632b
	ld (iy+001h),a		;632c
	ld a,d			;632f
	ld (iy+002h),a		;6330
	ret			;6333
fm_fin:		; 0xFF: si hay que repetir (+0x10), vuelve al principio; si no, el canal se calla
	ld a,(iy+010h)		;6334
	and a			;6337
	jr z,fm_fin_calla		;6338
	ld a,(iy+00ch)		;633a
	sub 001h		;633d
	ld (iy+00ch),a		;633f
	and a			;6342
	jr z,fm_fin_repite		;6343
	ld a,(iy+00dh)		;6345
	ld (iy+001h),a		;6348
	ld a,(iy+00eh)		;634b
	ld (iy+002h),a		;634e
	jp fm_pista		;6351   ; fm_pista: Si toca
fm_fin_repite:		; Vuelve al principio guardado
	ld a,(iy+00ah)		;6354
	ld (iy+001h),a		;6357
	ld a,(iy+00bh)		;635a
	ld (iy+002h),a		;635d
	ld (iy+000h),001h		;6360
	ld (iy+010h),000h		;6364
	jp fm_pista		;6368   ; fm_pista: Si toca
fm_fin_calla:		; Se calla el canal; si es un efecto, se devuelve el canal a la musica (b14:6599)
	ld a,(iy+028h)		;636b
	cp 003h		;636e
	jr nz,fm_fin_efecto		;6370
	xor a			;6372
	ld (0ec01h),a		;6373   ; 0xEC01 efecto sonando
	ld b,020h		;6376
	jr fm_calla		;6378
fm_fin_efecto:		; El efecto acabo
	jp fm_silencio_total		;637a   ; fm_silencio_total: Todo callado
fm_calla:		; Canal a cero
	push iy		;637d
	pop hl			;637f   ; HL = la ficha
fm_calla_bucle:		; Los 48 bytes del canal a cero
	ld (hl),000h		;6380
	inc hl			;6382
	djnz fm_calla_bucle		;6383
	ret			;6385
fm_vuelta:		; 0xFE nn nn: nuevo principio (+8, +9) y sigue alli
	inc de			;6386
	ld a,(de)			;6387
	ld (iy+008h),a		;6388
	ld (iy+001h),a		;638b
	inc de			;638e
	ld a,(de)			;638f
	ld (iy+009h),a		;6390
	ld (iy+002h),a		;6393
	jp fm_pista		;6396   ; fm_pista: Si toca
fm_frase:		; 0xFD n nn nn: toca la frase de nn n veces (guarda la vuelta en +0x0A, +0x0B y la cuenta en +0x0C)
	inc de			;6399
	ld a,(de)			;639a
	ld (0ee04h),a		;639b
	inc de			;639e
	ld a,(de)			;639f
	ld (0ee05h),a		;63a0
	inc de			;63a3
	ld a,(de)			;63a4
	ld (0ee06h),a		;63a5
	inc de			;63a8
	ld a,e			;63a9
	ld (iy+00ah),a		;63aa
	ld a,d			;63ad
	ld (iy+00bh),a		;63ae
	ld a,(0ee04h)		;63b1
	ld (iy+00ch),a		;63b4
	ld a,(0ee05h)		;63b7
	ld (iy+001h),a		;63ba
	ld (iy+00dh),a		;63bd
	ld a,(0ee06h)		;63c0
	ld (iy+002h),a		;63c3
	ld (iy+00eh),a		;63c6
	ld (iy+010h),001h		;63c9
	jp fm_pista		;63cd   ; fm_pista: Si toca
fm_tempo:		; 0xFC n: tempo (0xEE0C)
	inc de			;63d0
	ld a,(de)			;63d1
	ld (0ee0ch),a		;63d2
	inc de			;63d5
	jp fm_orden		;63d6   ; fm_orden: Ordenes
fm_fb:		; 0xFB n: si n no es 0, se salta tres bytes mas
	inc de			;63d9
	ld a,(de)			;63da
	and a			;63db
	jr z,fm_orden_sigue		;63dc
	inc de			;63de
	inc de			;63df
	inc de			;63e0
fm_orden_sigue:		; Byte siguiente
	inc de			;63e1
	jp fm_orden		;63e2   ; fm_orden: Ordenes
fm_instrumento:		; 0xF7: instrumento propio (8 bytes) al OPLL
	inc de			;63e5
	ld a,(de)			;63e6
	cp 010h		;63e7
	jr nc,fm_instrumento_resta		;63e9
	sla a		;63eb
	sla a		;63ed
	sla a		;63ef
	sla a		;63f1
	ld b,a			;63f3
	ld a,(iy+027h)		;63f4
	and 00fh		;63f7
	add a,b			;63f9
	ld (iy+027h),a		;63fa
	inc de			;63fd
	ld hl,0ee18h		;63fe
	ld a,(iy+028h)		;6401
	call tabla_b14		;6404   ; tabla_b14: A =
	ld a,(iy+027h)		;6407
	ld (hl),a			;640a
	push de			;640b
	ld c,(iy+028h)		;640c
	call opll_volumen		;640f   ; opll_volumen: El nibble bajo de A es el volumen
	pop de			;6412
	jp fm_orden		;6413   ; fm_orden: Ordenes
fm_instrumento_resta:		; Indice - 0x10
	sub 010h		;6416
	ld hl,0730eh		;6418
	push de			;641b
	ld de,00008h		;641c
	ld b,a			;641f
	and a			;6420
	jr z,fm_instrumento_copia		;6421
fm_instrumento_ptr:		; Su puntero
	add hl,de			;6423
	djnz fm_instrumento_ptr		;6424
fm_instrumento_copia:		; Los 8 bytes a 0xEE10 y al OPLL
	ld de,0ee10h		;6426
	ld bc,00008h		;6429
	ldir		;642c
	call opll_instrumento_propio		;642e   ; opll_instrumento_propio: Los 8 registros del instrumento propio del OPLL
	pop de			;6431
	inc de			;6432
	jp fm_orden		;6433   ; fm_orden: Ordenes
fm_duracion:		; Mientras suena (+0 = 3): cuenta atras de la duracion (+5); al acabar, lee la siguiente
	dec (iy+005h)		;6436
	jr nz,fm_tecla_fuera		;6439
	ld a,(iy+003h)		;643b
	and a			;643e
	jr nz,fm_duracion_fin		;643f
	ld a,(iy+004h)		;6441
	cp 001h		;6444
	jr nz,fm_duracion_fin		;6446
	ld a,(iy+028h)		;6448
	add a,020h		;644b
	ld c,a			;644d
	ld a,(iy+023h)		;644e
	and 00fh		;6451
	call opll_escribe		;6453   ; opll_escribe: Registro C del OPLL = A
fm_duracion_fin:		; A leer
	ld (iy+000h),001h		;6456
	jp fm_pista		;645a   ; fm_pista: Si toca
fm_tecla_fuera:		; La tecla se suelta un poco antes (+4)
	ld a,(iy+004h)		;645d
	and a			;6460
	jr nz,fm_tecla_cuenta		;6461
	ret			;6463
fm_tecla_cuenta:		; Cuenta
	cp 001h		;6464
	jr nz,fm_nada		;6466
	ld a,(iy+003h)		;6468
	and a			;646b
	ret z			;646c
	dec a			;646d
	ld (iy+003h),a		;646e
	ret nz			;6471
	ld (iy+004h),002h		;6472
	ret			;6476
fm_nada:		; Nada
	ret			;6477
fm_empieza_musica:		; Empieza la musica 0xEC03 (FM): volumen general 15, canales a cero, sus registros, los instrumentos de la cancion y las seis pistas y la de bateria (b14:72C8)
	ld a,00fh		;6478
	ld (0ee0dh),a		;647a
	ld hl,0ee20h		;647d
	ld de,0ee21h		;6480
	ld (hl),000h		;6483
	ld bc,0014fh		;6485
	ldir		;6488
	call fm_canales_registros		;648a   ; fm_canales_registros: Los registros de cada canal
	xor a			;648d
	ld (0ee0ch),a		;648e
	ld hl,0721ah		;6491
	ld a,(0ec03h)		;6494   ; 0xEC03 musica sonando
	call tabla_palabra_b14		;6497   ; tabla_palabra_b14: DE = palabra A de HL
	ld hl,0ee18h		;649a
	ld b,006h		;649d
fm_instrumentos_cancion:		; Los numeros de instrumento de la cancion + 2 (los tonos de la bateria)
	ld a,(de)			;649f
	add a,002h		;64a0
	ld (hl),a			;64a2
	inc hl			;64a3
	inc de			;64a4
	djnz fm_instrumentos_cancion		;64a5
	ld a,(0ec03h)		;64a7   ; 0xEC03 musica sonando
	ld hl,072c8h		;64aa
	call tabla_palabra_b14		;64ad   ; tabla_palabra_b14: DE = palabra A de HL
	ex de,hl			;64b0
	ld de,0ee10h		;64b1
	ld bc,00008h		;64b4
	ldir		;64b7
	call opll_instrumento_propio		;64b9   ; opll_instrumento_propio: Los 8 registros del instrumento propio del OPLL
	ld iy,0ee20h		;64bc
	ld hl,07156h		;64c0
	ld a,(0ec03h)		;64c3   ; 0xEC03 musica sonando
	ld b,a			;64c6
	xor a			;64c7
fm_cancion_x14:		; Cada cancion ocupa 14 bytes en su tabla: seis pistas y la bateria
	add a,00eh		;64c8
	djnz fm_cancion_x14		;64ca
	add a,l			;64cc   ; HL + A
	jr nc,fm_pistas		;64cd
	inc h			;64cf   ; acarreo
fm_pistas:		; Seis canales: su pista (+1, +2) y el principio para repetir (+8, +9)
	ld l,a			;64d0
	ld b,006h		;64d1
fm_pista_una:		; Una pista; si empieza por 0xFF, el canal no suena
	ld a,(hl)			;64d3
	ld (iy+001h),a		;64d4
	ld (iy+008h),a		;64d7
	ld e,a			;64da
	inc hl			;64db
	ld a,(hl)			;64dc
	ld (iy+002h),a		;64dd
	ld (iy+009h),a		;64e0
	ld d,a			;64e3
	ld a,(de)			;64e4
	cp 0ffh		;64e5
	jr z,fm_pista_siguiente		;64e7
	ld (iy+000h),001h		;64e9
	push hl			;64ed
	ld hl,0ee18h		;64ee
	ld a,(iy+028h)		;64f1
	add a,l			;64f4
	ld l,a			;64f5
	ld a,(hl)			;64f6
	ld (iy+027h),a		;64f7
	and 00fh		;64fa
	ld (iy+020h),a		;64fc
	ld (iy+00fh),010h		;64ff
	pop hl			;6503
fm_pista_siguiente:		; Canal siguiente (48 bytes) y al final la bateria (0xEF40)
	ld de,00030h		;6504
	inc hl			;6507
	add iy,de		;6508
	djnz fm_pista_una		;650a
	ld a,(hl)			;650c
	ld (iy+008h),a		;650d
	ld (iy+00ah),a		;6510
	ld e,a			;6513
	inc hl			;6514
	ld a,(hl)			;6515
	ld (iy+009h),a		;6516
	ld (iy+00bh),a		;6519
	ld d,a			;651c
	ld a,(de)			;651d
	cp 0ffh		;651e
	jr z,fm_volumenes		;6520
	ld (iy+000h),001h		;6522
	ld a,(0ee1eh)		;6526
	ld (iy+020h),a		;6529
	call opll_bateria_tonos		;652c   ; opll_bateria_tonos: R#0x0E = A y las frecuencias fijas de la bateria
fm_volumenes:		; Los volumenes al OPLL
	call opll_volumenes		;652f   ; opll_volumenes: Los volumenes de los canales 0-6
	ret			;6532
fm_empieza_efecto:		; Empieza el efecto 0xEC01: su pista (b14:714A) en el canal de efectos (0xEEB0), que le quita uno a la musica
	ld hl,0eeb0h		;6533
	ld de,0eeb1h		;6536
	ld (hl),000h		;6539
	ld bc,0001fh		;653b
	ldir		;653e
	ld iy,0eeb0h		;6540
	ld hl,0714ah		;6544
	ld a,(0ec01h)		;6547   ; 0xEC01 efecto sonando
	ld b,a			;654a
	xor a			;654b
efecto_x2:		; Indice por dos
	add a,002h		;654c
	djnz efecto_x2		;654e
	add a,l			;6550   ; HL + A
	jr nc,efecto_pista		;6551
	inc h			;6553   ; acarreo
efecto_pista:		; Su pista y el canal en marcha
	ld l,a			;6554
	ld a,(hl)			;6555
	ld (iy+001h),a		;6556
	ld (iy+008h),a		;6559
	inc hl			;655c
	ld a,(hl)			;655d
	ld (iy+002h),a		;655e
	ld (iy+009h),a		;6561
	ld (iy+000h),001h		;6564
	ld hl,0ee18h		;6568
	ld a,(iy+028h)		;656b
	add a,l			;656e
	ld l,a			;656f
	ld a,0f0h		;6570
	ld (iy+027h),a		;6572
	ld (hl),a			;6575
	and 00fh		;6576
	ld (iy+020h),a		;6578
	ld (iy+00fh),010h		;657b
	ld c,033h		;657f
	ld a,(iy+027h)		;6581
	call opll_escribe		;6584   ; opll_escribe: Registro C del OPLL = A
	ret			;6587
tabla_b14:		; A = (HL + A)
	add a,l			;6588   ; HL + A
	jr nc,tabla_b14_lee		;6589
	inc h			;658b   ; acarreo
tabla_b14_lee:		; Lee
	ld l,a			;658c
	ld a,(hl)			;658d
	ret			;658e
tabla_palabra_b14:		; DE = palabra A de HL
	add a,a			;658f   ; x2: palabras
	add a,l			;6590   ; HL + A
	jr nc,tabla_palabra_b14_lee		;6591
	inc h			;6593
tabla_palabra_b14_lee:		; Lee
	ld l,a			;6594
	ld e,(hl)			;6595
	inc hl			;6596
	ld d,(hl)			;6597
	ret			;6598
fm_silencio_total:		; Todo callado: estado (0xEE00-0xEFFF) a cero, los nueve canales FM sin tecla y nada pedido ni sonando
	ld hl,0ee00h		;6599   ; 0xEE00 estado del motor de sonido
	ld de,0ee01h		;659c
	ld (hl),000h		;659f
	ld bc,001ffh		;65a1
	ldir		;65a4
	ld c,020h		;65a6
	ld d,009h		;65a8
fm_teclas_fuera:		; R#0x20-0x28 a 0
	xor a			;65aa
	call opll_escribe		;65ab   ; opll_escribe: Registro C del OPLL = A
	inc c			;65ae
	dec d			;65af
	jr nz,fm_teclas_fuera		;65b0
	xor a			;65b2
	ld (0ec02h),a		;65b3   ; 0xEC02 musica pedida
	ld (0ec03h),a		;65b6   ; 0xEC03 musica sonando
	ld (0ec00h),a		;65b9   ; 0xEC00 efecto pedido
	ld (0ec01h),a		;65bc   ; 0xEC01 efecto sonando
fm_canales_registros:		; Los registros de cada canal: 0x10+n (frecuencia), 0x20+n (tecla), 0x30+n (instrumento y volumen) y su numero
	ld iy,0ee20h		;65bf
	ld b,006h		;65c3
	ld c,000h		;65c5
	ld de,00030h		;65c7
	ld a,010h		;65ca
	ld h,020h		;65cc
	ld l,030h		;65ce
fm_canal_registros:		; Uno
	ld (iy+024h),a		;65d0
	ld (iy+025h),h		;65d3
	ld (iy+026h),l		;65d6
	ld (iy+028h),c		;65d9
	inc a			;65dc
	inc c			;65dd
	inc h			;65de
	inc l			;65df
	add iy,de		;65e0
	djnz fm_canal_registros		;65e2
	ret			;65e4

; ----------------------------------------------------------------------
; DATOS tablas_tempo: Las tablas de duraciones de cada tempo (0xEE0C): bateria
;   (65E5), silencios (65E8), notas (661B)
;   0x65e5..0x664e  (105 bytes)
DATA_tablas_tempo:
	defb 008h,007h,006h,0eeh,065h,0fdh,065h,00ch,066h,080h,060h,040h,030h,020h,018h,010h	; 65e5  ....e.e.f.`@0 ..
	defb 00ch,008h,006h,004h,003h,002h,001h,001h,070h,054h,038h,02ah,01ch,015h,00eh,00ah	; 65f5  ........pT8*....
	defb 007h,005h,003h,002h,001h,001h,001h,060h,048h,030h,024h,018h,012h,00ch,009h,006h	; 6605  .......`H0$.....
	defb 004h,003h,002h,001h,001h,001h,021h,066h,030h,066h,03fh,066h,060h,040h,030h,020h	; 6615  ......!f0f?f`@0
	defb 018h,010h,00ch,008h,006h,004h,003h,002h,001h,000h,000h,054h,038h,02ah,01ch,015h	; 6625  ...........T8*..
	defb 00eh,00ah,007h,005h,003h,002h,000h,000h,000h,000h,048h,030h,024h,018h,012h,00ch	; 6635  ..........H0$...
	defb 009h,006h,004h,003h,002h,000h,000h,000h,000h	; 6645  .........

; ======================================================================
; CODIGO 0x664e..0x7031  (2531 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== El motor del PSG =====
; ----------------------------------------------------------------------
psg:		; Un cuadro sin MSX-MUSIC: el efecto pedido (b14:6F7C) y la musica pedida (b14:6FA7), las tres pistas de 0xEE20/0xEE40/0xEE60 y el canal de efectos de 0xEE80, y todo al PSG
	ld a,(0ec00h)		;664e   ; 0xEC00 efecto pedido
	and a			;6651
	jr z,psg_musica		;6652
	ld a,(0ec00h)		;6654   ; 0xEC00 efecto pedido
	ld (0ec01h),a		;6657   ; 0xEC01 efecto sonando
	xor a			;665a
	ld (0ec00h),a		;665b   ; 0xEC00 efecto pedido
	call psg_empieza_efecto		;665e   ; psg_empieza_efecto: Empieza el efecto 0xEC01
psg_musica:		; La musica pedida si gana a la que suena
	ld a,(0ec02h)		;6661   ; 0xEC02 musica pedida
	and a			;6664
	jr z,psg_pistas		;6665
	ld a,(0ec03h)		;6667   ; 0xEC03 musica sonando
	and a			;666a
	jr z,psg_musica_nueva		;666b
	ld b,a			;666d
	ld a,(0ec02h)		;666e   ; 0xEC02 musica pedida
	cp b			;6671
	jr c,psg_musica_empieza		;6672
	jr psg_pistas		;6674
psg_musica_nueva:		; La pedida
	ld a,(0ec02h)		;6676   ; 0xEC02 musica pedida
psg_musica_empieza:		; Pasa a sonar y empieza
	ld (0ec03h),a		;6679   ; 0xEC03 musica sonando
	xor a			;667c
	ld (0ec02h),a		;667d   ; 0xEC02 musica pedida
	call psg_empieza_musica		;6680   ; psg_empieza_musica: Empieza la musica 0xEC03
psg_pistas:		; Las tres pistas: leer (b14:6B73) y la envolvente del tono (b14:6B06)
	di			;6683
	ld iy,0ee20h		;6684
	call psg_pista		;6688   ; psg_pista: Si toca
	call envolvente		;668b   ; envolvente: La envolvente de tono del canal IY
	ld iy,0ee40h		;668e
	call psg_pista		;6692   ; psg_pista: Si toca
	call envolvente		;6695   ; envolvente: La envolvente de tono del canal IY
	ld iy,0ee60h		;6698
	call psg_pista		;669c   ; psg_pista: Si toca
	call envolvente		;669f   ; envolvente: La envolvente de tono del canal IY
	ld iy,0ee80h		;66a2
	call psg_efecto_pista		;66a6   ; psg_efecto_pista: La pista del canal de efectos
	ld a,(0ee1dh)		;66a9
	and a			;66ac
	jr nz,psg_fundido		;66ad
	ld (0ee1ch),a		;66af
	jr eco		;66b2
psg_fundido:		; El fundido de salida segun 0xEE1D (1: lento 0x20, 2: 0x80 cuadros por paso; 8: 0x0A)
	ld b,020h		;66b4
	cp 001h		;66b6
	jr z,fundido_lento		;66b8
	cp 002h		;66ba
	jr nz,fundido_otro		;66bc
	ld b,080h		;66be
fundido_lento:		; Un paso del fundido cada B cuadros: 0xEE1C (lo que se baja el volumen)
	ld a,(0ee1eh)		;66c0
	inc a			;66c3
	ld (0ee1eh),a		;66c4
	cp b			;66c7
	jr c,eco		;66c8
	xor a			;66ca
	ld (0ee1eh),a		;66cb
	ld a,(0ee1ch)		;66ce
	inc a			;66d1
	cp 00ch		;66d2
	jr c,fundido_pon		;66d4
	call psg_calla		;66d6   ; psg_calla: Todo callado
	jr eco		;66d9
fundido_pon:		; Guarda
	ld (0ee1ch),a		;66db
	jr eco		;66de
fundido_otro:		; Otro fundido
	ld b,00ah		;66e0
	cp 008h		;66e2
	jr z,fundido_cuenta		;66e4
	ld b,020h		;66e6
fundido_cuenta:		; Cuenta
	ld a,(0ee1eh)		;66e8
	inc a			;66eb
	ld (0ee1eh),a		;66ec
	cp b			;66ef
	jr c,fundido_volumen		;66f0
	xor a			;66f2
	ld (0ee1eh),a		;66f3
	ld a,(0ee1fh)		;66f6
	cp 003h		;66f9
	jr nc,fundido_paso		;66fb
	ld a,003h		;66fd
fundido_paso:		; Paso siguiente
	inc a			;66ff
	ld (0ee1fh),a		;6700
fundido_volumen:		; 0xEE1C = 15 - pasos; a 0, se calla
	ld a,(0ee1fh)		;6703
	ld b,a			;6706
	ld a,00fh		;6707
	sub b			;6709
	ld (0ee1ch),a		;670a
	and a			;670d
	jr nz,eco		;670e
	ld (0ee1ch),a		;6710
	ld (0ee1dh),a		;6713
	ld (0ee1eh),a		;6716
	ld (0ee1fh),a		;6719
	jr eco		;671c
eco:		; El eco: 0xEE39 cuenta la posicion en el bufer de 0xED00; los canales B y C repiten al A unos cuadros mas tarde (0xEE59, 0xEE79)
	ld a,(0ee3dh)		;671e
	and a			;6721
	jr z,eco_paso		;6722
	ld hl,0ee39h		;6724
	inc (hl)			;6727
	ld a,(hl)			;6728
	cp 00ch		;6729
	jr nz,psg_canal_a		;672b
	xor a			;672d
	ld (hl),a			;672e
	jr psg_canal_a		;672f
eco_paso:		; Posicion del eco, de 0 a 7
	ld hl,0ee39h		;6731
	inc (hl)			;6734
	ld a,(hl)			;6735
	cp 008h		;6736
	jr nz,eco_b		;6738
	xor a			;673a
	ld (hl),a			;673b
eco_b:		; Retraso del canal B: 2 cuadros
	sub 002h		;673c
	cp 0f0h		;673e
	jr c,eco_b_pon		;6740
	add a,008h		;6742
eco_b_pon:		; Guarda
	ld (0ee59h),a		;6744
	ld a,(0ee39h)		;6747
	sub 004h		;674a
	cp 0f0h		;674c
	jr c,eco_c_pon		;674e
	add a,008h		;6750
eco_c_pon:		; El del canal C: 4 cuadros
	ld (0ee79h),a		;6752
psg_canal_a:		; El canal A: tono, volumen y mezclador (0xEE04-0xEE06) segun su estado
	ld a,(0ee20h)		;6755
	and a			;6758
	jr nz,psg_canal_a_nota		;6759
	ld (0ee04h),a		;675b
	jr psg_canal_b		;675e
psg_canal_a_nota:		; Al empezar nota: volumen y frecuencia
	cp 002h		;6760
	jr nz,psg_canal_a_sigue		;6762
	inc a			;6764
	ld (0ee20h),a		;6765
	ld a,(0ee2fh)		;6768
	ld (0ee04h),a		;676b
	ld a,(0ee26h)		;676e
	ld (0ee05h),a		;6771
	ld a,(0ee27h)		;6774
	cp 00fh		;6777
	jr nz,psg_canal_a_ruido		;6779
	ld a,(0ee26h)		;677b
	ld (0ee16h),a		;677e
	ld a,(0e001h)		;6781
	res 3,a		;6784
	set 0,a		;6786
	jr psg_canal_a_mezcla		;6788
psg_canal_a_ruido:		; Ruido o tono en el mezclador (0xE001, el R#7 que se manda)
	ld (0ee06h),a		;678a
	ld a,(0e001h)		;678d
	set 3,a		;6790
	res 0,a		;6792
psg_canal_a_mezcla:		; Guarda el mezclador y marca el cambio (0xEE17)
	ld (0e001h),a		;6794
	ld a,0ffh		;6797
	ld (0ee0dh),a		;6799
	ld (0ee17h),a		;679c
	jr psg_canal_b		;679f
psg_canal_a_sigue:		; Solo el volumen
	ld a,(0ee2fh)		;67a1
	ld (0ee04h),a		;67a4
psg_canal_b:		; El canal B: el efecto (0xEE80) le gana a la musica (0xEE40)
	ld a,(0ee80h)		;67a7
	and a			;67aa
	jr nz,psg_canal_b_efecto		;67ab
	ld a,(0ee40h)		;67ad
	and a			;67b0
	jr nz,psg_canal_b_musica		;67b1
	xor a			;67b3
	ld (0ee07h),a		;67b4
	jp psg_canal_c		;67b7   ; psg_canal_c: El canal C
psg_canal_b_musica:		; La musica
	ld a,(0ee15h)		;67ba
	and a			;67bd
	jr z,psg_canal_b_estado		;67be
	xor a			;67c0
	ld (0ee15h),a		;67c1
	ld a,(0ee40h)		;67c4
	cp 002h		;67c7
	jr z,psg_canal_b_nota		;67c9
	jr psg_canal_b_pon		;67cb
psg_canal_b_estado:		; Estado
	ld a,(0ee40h)		;67cd
	cp 002h		;67d0
	jr nz,psg_canal_b_sigue		;67d2
psg_canal_b_nota:		; Nota nueva
	inc a			;67d4
	ld (0ee40h),a		;67d5
psg_canal_b_pon:		; Volumen y frecuencia
	ld a,(0ee4fh)		;67d8
	ld (0ee07h),a		;67db
	ld a,(0ee46h)		;67de
	ld (0ee08h),a		;67e1
	ld a,(0ee47h)		;67e4
	cp 00fh		;67e7
	jr nz,psg_canal_b_ruido		;67e9
	ld a,(0ee46h)		;67eb
	ld (0ee16h),a		;67ee
	ld a,(0e001h)		;67f1
	res 4,a		;67f4
	set 1,a		;67f6
	jr psg_canal_b_mezcla		;67f8
psg_canal_b_ruido:		; Mezclador
	ld (0ee09h),a		;67fa
	ld a,(0e001h)		;67fd
	set 4,a		;6800
	res 1,a		;6802
psg_canal_b_mezcla:		; Guarda
	ld (0e001h),a		;6804
	ld a,0ffh		;6807
	ld (0ee0eh),a		;6809
	ld (0ee17h),a		;680c
	jr psg_canal_c		;680f
psg_canal_b_sigue:		; Solo el volumen
	ld a,(0ee4fh)		;6811
	ld (0ee07h),a		;6814
	jr psg_canal_c		;6817
psg_canal_b_efecto:		; El efecto en el canal B
	cp 002h		;6819
	jr nz,psg_canal_b_efecto_sigue		;681b
	inc a			;681d
	ld (0ee80h),a		;681e
	ld a,(0ee8fh)		;6821
	ld (0ee07h),a		;6824
	ld a,(0ee86h)		;6827
	ld (0ee08h),a		;682a
	ld a,(0ee87h)		;682d
	cp 00fh		;6830
	jr nz,psg_canal_b_ruido		;6832
	ld a,(0ee86h)		;6834
	ld (0ee16h),a		;6837
	ld a,(0e001h)		;683a
	res 4,a		;683d
	set 1,a		;683f
	jr psg_canal_b_mezcla		;6841
psg_canal_b_efecto_sigue:		; Volumen del efecto
	ld a,(0ee8fh)		;6843
	ld (0ee07h),a		;6846
psg_canal_c:		; El canal C: igual que el A
	ld a,(0ee60h)		;6849
	and a			;684c
	jr nz,psg_canal_c_nota		;684d
	ld (0ee0ah),a		;684f
	jr psg_escribe_a		;6852
psg_canal_c_nota:		; Nota nueva
	cp 002h		;6854
	jr nz,psg_canal_c_sigue		;6856
	inc a			;6858
	ld (0ee60h),a		;6859
	ld a,(0ee6fh)		;685c
	ld (0ee0ah),a		;685f
	ld a,(0ee66h)		;6862
	ld (0ee0bh),a		;6865
	ld a,(0ee67h)		;6868
	cp 00fh		;686b
	jr nz,psg_canal_c_ruido		;686d
	ld a,(0ee66h)		;686f
	ld (0ee16h),a		;6872
	ld a,(0e001h)		;6875
	res 5,a		;6878
	set 2,a		;687a
	jr psg_canal_c_mezcla		;687c
psg_canal_c_ruido:		; Mezclador
	ld (0ee0ch),a		;687e
	ld a,(0e001h)		;6881
	set 5,a		;6884
	res 2,a		;6886
psg_canal_c_mezcla:		; Guarda
	ld (0e001h),a		;6888
	ld a,0ffh		;688b
	ld (0ee0fh),a		;688d
	ld (0ee17h),a		;6890
	jr psg_escribe_a		;6893
psg_canal_c_sigue:		; Solo el volumen
	ld a,(0ee6fh)		;6895
	ld (0ee0ah),a		;6898
psg_escribe_a:		; Al PSG el canal A: frecuencia (con el vibrato, b14:68C6), volumen menos el fundido, y al bufer del eco
	ld iy,0ee20h		;689b
	ld a,(0ee0dh)		;689f
	cp 0ffh		;68a2
	jr z,psg_a_sin_cambio		;68a4
	call vibrato_a		;68a6   ; vibrato_a: Frecuencia - el vibrato
	ld a,(0ee0dh)		;68a9
	ld b,a			;68ac
	ld a,(0ee04h)		;68ad
	cp b			;68b0
	jp nz,volumen_a		;68b1   ; volumen_a: R#8 = volumen - fundido
	ld a,(iy+013h)		;68b4
	and a			;68b7
	jp nz,eco_guarda		;68b8   ; eco_guarda: Si hay eco
	ld a,(0ee06h)		;68bb
	ld l,a			;68be
	ld a,(0ee05h)		;68bf
	ld h,a			;68c2
	jp eco_guarda		;68c3   ; eco_guarda: Si hay eco
vibrato_a:		; Frecuencia - el vibrato (+0x1A, +0x1B); A = 1 si lo hay
	ld a,(iy+013h)		;68c6
	and a			;68c9
	ret z			;68ca
	ld a,(0ee06h)		;68cb
	ld l,a			;68ce
	ld a,(0ee05h)		;68cf
	ld h,a			;68d2
	ld e,(iy+01ah)		;68d3
	ld d,(iy+01bh)		;68d6
	ld a,(iy+01ch)		;68d9
	and a			;68dc
	jr nz,vibrato_resta		;68dd
	add hl,de			;68df
	jr vibrato_guarda		;68e0
vibrato_resta:		; Resta sin bajar de 0
	xor a			;68e2
	sbc hl,de		;68e3
	jr nc,vibrato_guarda		;68e5
	ld hl,00000h		;68e7
vibrato_guarda:		; Si no es fijo (+0x12), se queda
	ld a,(iy+012h)		;68ea
	and a			;68ed
	jr z,frecuencia_a		;68ee
	ld a,h			;68f0
	ld (0ee05h),a		;68f1
	ld a,l			;68f4
	ld (0ee06h),a		;68f5
frecuencia_a:		; R#1 y R#0
	ld a,h			;68f8
	ld b,001h		;68f9
	call psg_escribe		;68fb   ; psg_escribe: Registro B = A
	ld a,l			;68fe
	ld b,000h		;68ff
	call psg_escribe		;6901   ; psg_escribe: Registro B = A
	ld a,001h		;6904
	ret			;6906
psg_a_sin_cambio:		; Sin cambio de nota: solo si hay vibrato
	call vibrato_a		;6907   ; vibrato_a: Frecuencia - el vibrato
	and a			;690a
	jr nz,volumen_a		;690b
	ld a,(0ee05h)		;690d
	ld h,a			;6910
	ld b,001h		;6911
	call psg_escribe		;6913   ; psg_escribe: Registro B = A
	ld a,(0ee06h)		;6916
	ld l,a			;6919
	ld b,000h		;691a
	call psg_escribe		;691c   ; psg_escribe: Registro B = A
volumen_a:		; R#8 = volumen - fundido
	ld a,(0ee1ch)		;691f
	ld b,a			;6922
	ld a,(0ee04h)		;6923
	ld (0ee0dh),a		;6926
	sub b			;6929
	jr nc,volumen_a_pon		;692a
	xor a			;692c
volumen_a_pon:		; Escribe
	ld b,008h		;692d
	ld e,a			;692f
	call psg_volumen		;6930   ; psg_volumen: Registro B
eco_guarda:		; Si hay eco (+0x1F), guarda volumen y frecuencia en el bufer (0xED00 + 2 * posicion)
	ld a,(iy+01fh)		;6933
	and a			;6936
	jp z,psg_escribe_b		;6937   ; psg_escribe_b: El canal B
	ld a,(iy+01eh)		;693a
	add a,a			;693d
	ld de,0ed00h		;693e
	add a,e			;6941
	ld e,a			;6942
	ld a,(iy+01dh)		;6943
	and a			;6946
	jr z,eco_volumen		;6947
	ld a,(0ee04h)		;6949
	jr eco_escribe		;694c
eco_volumen:		; El volumen del eco, 2 menos
	ld a,(0ee04h)		;694e
	sub 002h		;6951
	jr nc,eco_escribe		;6953
	xor a			;6955
eco_escribe:		; Volumen * 16 + frecuencia alta, y la baja
	rlc a		;6956
	rlc a		;6958
	rlc a		;695a
	rlc a		;695c
	add a,h			;695e
	ld (de),a			;695f
	inc de			;6960
	ld a,l			;6961
	ld (de),a			;6962
	inc (iy+01eh)		;6963
psg_escribe_b:		; El canal B: o el efecto, o el eco del A (+0x1D), o su musica
	ld a,(0ee80h)		;6966
	and a			;6969
	jp nz,psg_escribe_b_musica		;696a   ; psg_escribe_b_musica: La musica del canal B
	ld a,(iy+01dh)		;696d
	and a			;6970
	jp z,eco_b_lee		;6971   ; eco_b_lee: El eco del A con el retraso de 0xEE59
	ld a,(iy+01eh)		;6974
	sub 004h		;6977
	jr eco_lee		;6979
eco_b_lee:		; El eco del A con el retraso de 0xEE59
	ld a,(iy+01fh)		;697b
	and a			;697e
	jp z,psg_escribe_b_musica		;697f   ; psg_escribe_b_musica: La musica del canal B
	ld b,a			;6982
	ld a,(iy+01eh)		;6983
	sub b			;6986
eco_lee:		; Lee el bufer: volumen / 2 y la frecuencia
	ld hl,0ed00h		;6987
	add a,a			;698a   ; x2: palabras
	add a,l			;698b   ; HL + A
	ld l,a			;698c
	ld a,(hl)			;698d
	srl a		;698e   ; /2
	srl a		;6990   ; /4
	srl a		;6992   ; /8
	srl a		;6994
	ld (0ee07h),a		;6996
	ld a,(hl)			;6999
	and 00fh		;699a
	ld (0ee08h),a		;699c
	inc hl			;699f
	ld a,(hl)			;69a0
	ld (0ee09h),a		;69a1
	jp frecuencia_b_pon		;69a4   ; frecuencia_b_pon: La de antes
psg_escribe_b_musica:		; La musica del canal B
	ld iy,0ee40h		;69a7
	ld a,(0ee0eh)		;69ab
	cp 0ffh		;69ae
	jr z,psg_b_sin_cambio		;69b0
	call vibrato_b		;69b2   ; vibrato_b: Vibrato del B
	ld a,(0ee0eh)		;69b5
	ld b,a			;69b8
	ld a,(0ee07h)		;69b9
	cp b			;69bc
	jr z,eco_c		;69bd
	jr volumen_b		;69bf
vibrato_b:		; Vibrato del B
	ld a,(iy+013h)		;69c1
	and a			;69c4
	ret z			;69c5
	ld a,(0ee09h)		;69c6
	ld l,a			;69c9
	ld a,(0ee08h)		;69ca
	ld h,a			;69cd
	ld e,(iy+01ah)		;69ce
	ld d,(iy+01bh)		;69d1
	ld a,(iy+01ch)		;69d4
	and a			;69d7
	jr nz,vibrato_b_resta		;69d8
	add hl,de			;69da
	jr vibrato_b_guarda		;69db
vibrato_b_resta:		; Resta
	xor a			;69dd
	sbc hl,de		;69de
vibrato_b_guarda:		; Guarda
	ld a,(iy+012h)		;69e0
	and a			;69e3
	jr nz,frecuencia_b		;69e4
	ld a,h			;69e6
	ld (0ee08h),a		;69e7
	ld a,l			;69ea
	ld (0ee09h),a		;69eb
frecuencia_b:		; R#3 y R#2
	ld a,h			;69ee
	ld b,003h		;69ef
	call psg_escribe		;69f1   ; psg_escribe: Registro B = A
	ld a,l			;69f4
	ld b,002h		;69f5
	call psg_escribe		;69f7   ; psg_escribe: Registro B = A
	ld a,001h		;69fa
	ret			;69fc
psg_b_sin_cambio:		; Sin cambio
	call vibrato_b		;69fd   ; vibrato_b: Vibrato del B
	and a			;6a00
	jr nz,volumen_b		;6a01
frecuencia_b_pon:		; La de antes
	ld a,(0ee08h)		;6a03
	ld b,003h		;6a06
	call psg_escribe		;6a08   ; psg_escribe: Registro B = A
	ld a,(0ee09h)		;6a0b
	ld b,002h		;6a0e
	call psg_escribe		;6a10   ; psg_escribe: Registro B = A
volumen_b:		; R#9
	ld a,(0ee1ch)		;6a13
	ld b,a			;6a16
	ld a,(0ee07h)		;6a17
	ld (0ee0eh),a		;6a1a
	sub b			;6a1d
	jr nc,volumen_b_pon		;6a1e
	xor a			;6a20
volumen_b_pon:		; Escribe
	ld b,009h		;6a21
	ld e,a			;6a23
	call psg_volumen		;6a24   ; psg_volumen: Registro B
eco_c:		; El eco en el canal C
	ld iy,0ee20h		;6a27
	ld a,(iy+01dh)		;6a2b
	and a			;6a2e
	jp z,psg_escribe_c		;6a2f   ; psg_escribe_c: El canal C
	ld a,(iy+01eh)		;6a32
	sub 008h		;6a35
	ld hl,0ed00h		;6a37
	add a,a			;6a3a   ; x2: palabras
	add a,l			;6a3b   ; HL + A
	ld l,a			;6a3c
	ld a,(hl)			;6a3d
	srl a		;6a3e   ; /2
	srl a		;6a40   ; /4
	srl a		;6a42   ; /8
	srl a		;6a44
	ld (0ee0ah),a		;6a46
	ld a,(hl)			;6a49
	and 00fh		;6a4a
	ld (0ee0bh),a		;6a4c
	inc hl			;6a4f
	ld a,(hl)			;6a50
	ld (0ee0ch),a		;6a51
	ld iy,0ee60h		;6a54
	jp frecuencia_c_pon		;6a58   ; frecuencia_c_pon: La de antes
psg_escribe_c:		; El canal C
	ld iy,0ee60h		;6a5b
	ld a,(0ee0fh)		;6a5f
	cp 0ffh		;6a62
	jr z,psg_c_sin_cambio		;6a64
	call vibrato_c		;6a66   ; vibrato_c: Vibrato del C
	ld a,(0ee0fh)		;6a69
	ld b,a			;6a6c
	ld a,(0ee0ah)		;6a6d
	cp b			;6a70
	jr z,psg_ruido		;6a71
	jr volumen_c		;6a73
vibrato_c:		; Vibrato del C
	ld a,(iy+013h)		;6a75
	and a			;6a78
	ret z			;6a79
	ld a,(0ee0ch)		;6a7a
	ld l,a			;6a7d
	ld a,(0ee0bh)		;6a7e
	ld h,a			;6a81
	ld e,(iy+01ah)		;6a82
	ld d,(iy+01bh)		;6a85
	ld a,(iy+01ch)		;6a88
	and a			;6a8b
	jr nz,vibrato_c_resta		;6a8c
	add hl,de			;6a8e
	jr vibrato_c_guarda		;6a8f
vibrato_c_resta:		; Resta
	xor a			;6a91
	sbc hl,de		;6a92
vibrato_c_guarda:		; Guarda
	ld a,(iy+013h)		;6a94
	and a			;6a97
	jr nz,frecuencia_c		;6a98
	ld a,h			;6a9a
	ld (0ee0bh),a		;6a9b
	ld a,l			;6a9e
	ld (0ee0ch),a		;6a9f
frecuencia_c:		; R#5 y R#4
	ld a,h			;6aa2
	ld b,005h		;6aa3
	call psg_escribe		;6aa5   ; psg_escribe: Registro B = A
	ld a,l			;6aa8
	ld b,004h		;6aa9
	call psg_escribe		;6aab   ; psg_escribe: Registro B = A
	ld a,001h		;6aae
	ret			;6ab0
psg_c_sin_cambio:		; Sin cambio
	call vibrato_c		;6ab1   ; vibrato_c: Vibrato del C
	and a			;6ab4
	jr nz,volumen_c		;6ab5
frecuencia_c_pon:		; La de antes
	ld a,(0ee0bh)		;6ab7
	ld b,005h		;6aba
	call psg_escribe		;6abc   ; psg_escribe: Registro B = A
	ld a,(0ee0ch)		;6abf
	ld b,004h		;6ac2
	call psg_escribe		;6ac4   ; psg_escribe: Registro B = A
volumen_c:		; R#10
	ld a,(0ee1ch)		;6ac7
	ld b,a			;6aca
	ld a,(0ee0ah)		;6acb
	ld (0ee0fh),a		;6ace
	sub b			;6ad1
	jr nc,volumen_c_pon		;6ad2
	xor a			;6ad4
volumen_c_pon:		; Escribe
	ld b,00ah		;6ad5
	ld e,a			;6ad7
	call psg_volumen		;6ad8   ; psg_volumen: Registro B
psg_ruido:		; El ruido (R#6) si cambio (0xEE1A)
	ld a,(0ee1ah)		;6adb
	and a			;6ade
	jr z,psg_mezclador		;6adf
	xor a			;6ae1
	ld (0ee1ah),a		;6ae2
	ld a,(0ee16h)		;6ae5
	ld b,006h		;6ae8
	call psg_escribe		;6aea   ; psg_escribe: Registro B = A
psg_mezclador:		; El mezclador (R#7) si cambio (0xEE17)
	ld a,(0ee17h)		;6aed
	and a			;6af0
	ret z			;6af1
	xor a			;6af2
	ld (0ee17h),a		;6af3
	ld a,(0ee18h)		;6af6
	ld b,a			;6af9
	ld a,(0e001h)		;6afa
	cp b			;6afd
	ret z			;6afe
	ld (0ee18h),a		;6aff
	call psg_mezclador_pon		;6b02   ; psg_mezclador_pon: R#7 =
	ret			;6b05
envolvente:		; La envolvente de tono del canal IY (+0x13): cada +0x14 cuadros un paso de su tabla (b14:70F8); 0 = nada
	ld a,(iy+013h)		;6b06
	and a			;6b09
	jr nz,envolvente_paso		;6b0a
	ld (iy+01ah),000h		;6b0c
	ld (iy+01bh),000h		;6b10
	ret			;6b14
envolvente_paso:		; Paso siguiente
	dec (iy+017h)		;6b15
	jr nz,envolvente_tabla		;6b18
	ld a,(iy+014h)		;6b1a
	ld (iy+017h),a		;6b1d
	ld a,(iy+015h)		;6b20
	ld b,a			;6b23
	ld a,(iy+016h)		;6b24
	ld c,a			;6b27
	ld a,(iy+018h)		;6b28
	cp c			;6b2b
	jr nc,envolvente_tabla		;6b2c
	add a,b			;6b2e
	ld (iy+018h),a		;6b2f
envolvente_tabla:		; La tabla de la envolvente
	ld hl,070f8h		;6b32
	ld a,(iy+01dh)		;6b35
	and a			;6b38
	jr nz,envolvente_valor		;6b39
	ld a,(iy+013h)		;6b3b
	add a,a			;6b3e
	ld hl,07104h		;6b3f
	add a,l			;6b42   ; HL + A
	jr nc,envolvente_ptr		;6b43
	inc h			;6b45   ; acarreo
envolvente_ptr:		; Su puntero
	ld l,a			;6b46
	ld e,(hl)			;6b47
	inc hl			;6b48
	ld d,(hl)			;6b49
	ex de,hl			;6b4a
envolvente_valor:		; El valor de este paso (nibble alto: cuanto; bajo: veces)
	ld a,(iy+019h)		;6b4b
	add a,l			;6b4e
	ld l,a			;6b4f
	ld a,(hl)			;6b50
	ld c,a			;6b51
	and 0f0h		;6b52
	ld (iy+01ch),a		;6b54
	ld a,c			;6b57
	and 00fh		;6b58
	ld b,a			;6b5a
	ld hl,00000h		;6b5b
	and a			;6b5e
	jr z,envolvente_guarda		;6b5f
	ld d,000h		;6b61
	ld a,(iy+018h)		;6b63
	ld e,a			;6b66
envolvente_suma:		; Suma
	add hl,de			;6b67
	djnz envolvente_suma		;6b68
envolvente_guarda:		; En +0x1A, +0x1B
	ld a,l			;6b6a
	ld (iy+01ah),a		;6b6b
	ld a,h			;6b6e
	ld (iy+01bh),a		;6b6f
	ret			;6b72

; ----------------------------------------------------------------------
; ===== Leer la pista de un canal del PSG =====
; ----------------------------------------------------------------------
psg_pista:		; Si toca (+0 = 1), lee la pista: ordenes desde 0xF7, notas y silencios
	ld a,(iy+000h)		;6b73
	and a			;6b76
	ret z			;6b77
	cp 001h		;6b78
	jp nz,psg_espera		;6b7a   ; psg_espera: Cuenta atras de la nota
	ld e,(iy+001h)		;6b7d
	ld d,(iy+002h)		;6b80
psg_orden:		; Ordenes (medidas en la cadena de `cp`): 0xFF fin, 0xFE punto de vuelta, 0xFD dos bytes de volumen, 0xFC tempo, 0xFB vibrato, 0xFA eco, 0xF9 envolvente de tono, 0xF8 fundido
	ld a,(de)			;6b83
	cp 0ffh		;6b84
	jp z,psg_fin		;6b86   ; psg_fin: 0xFF
	cp 0feh		;6b89
	jp z,psg_salta		;6b8b   ; psg_salta: 0xFE nn nn
	cp 0fdh		;6b8e
	jp z,psg_volumen_orden		;6b90   ; psg_volumen_orden: Orden con dos bytes de volumen
	cp 0fch		;6b93
	jp z,psg_tempo		;6b95   ; psg_tempo: Tempo
	cp 0fbh		;6b98
	jp z,psg_vibrato		;6b9a   ; psg_vibrato: Vibrato
	cp 0fah		;6b9d
	jp z,psg_eco		;6b9f   ; psg_eco: Eco
	cp 0f9h		;6ba2
	jp z,psg_envolvente_orden		;6ba4   ; psg_envolvente_orden: Envolvente de tono
	cp 0f8h		;6ba7
	jp z,psg_fundido_orden		;6ba9   ; psg_fundido_orden: El fundido
	push af			;6bac
	ld (iy+01ah),000h		;6bad
	ld (iy+01bh),000h		;6bb1
	ld (iy+018h),000h		;6bb5
	ld a,(iy+014h)		;6bb9
	ld (iy+017h),a		;6bbc
	pop af			;6bbf
	and 0f0h		;6bc0
	and a			;6bc2
	jr nz,psg_ruido_nota		;6bc3
	ld (iy+004h),a		;6bc5
	ld (iy+00fh),000h		;6bc8
	ld a,(de)			;6bcc
	and 00fh		;6bcd
	cp 00fh		;6bcf
	jr nz,psg_silencio		;6bd1
	inc de			;6bd3
	ld a,(de)			;6bd4
	jr psg_silencio_pon		;6bd5
psg_silencio:		; Silencio: su duracion de la tabla del tempo (0xEE19)
	push af			;6bd7
	ld hl,065e8h		;6bd8
	ld a,(0ee19h)		;6bdb
	add a,a			;6bde   ; x2: palabras
	add a,l			;6bdf   ; HL + A
	ld l,a			;6be0
	push de			;6be1
	ld e,(hl)			;6be2
	inc hl			;6be3
	ld d,(hl)			;6be4
	ex de,hl			;6be5
	pop de			;6be6
	pop af			;6be7
	add a,l			;6be8   ; HL + A
	jr nc,psg_silencio_lee		;6be9
	inc h			;6beb   ; acarreo
psg_silencio_lee:		; Lee
	ld l,a			;6bec
	ld a,(hl)			;6bed
psg_silencio_pon:		; Duracion y a esperar
	ld (iy+005h),a		;6bee
	xor a			;6bf1
	jp psg_nota_hecha		;6bf2   ; psg_nota_hecha: +0 = 2 y guarda donde sigue la pista
psg_ruido_nota:		; Nota de ruido (nibble alto 1): la frecuencia del ruido de b14:7031
	cp 010h		;6bf5
	jr nz,psg_nota		;6bf7
	ld (iy+00fh),00ah		;6bf9
	ld (iy+004h),001h		;6bfd
	ld a,(de)			;6c01
	and 00fh		;6c02
	cp 00fh		;6c04
	jr nz,psg_ruido_tabla		;6c06
	inc de			;6c08
	ld a,(de)			;6c09
	ld (iy+005h),a		;6c0a
	inc de			;6c0d
	ld a,(de)			;6c0e
	ld (iy+003h),a		;6c0f
	jp psg_octava		;6c12   ; psg_octava: La octava
psg_ruido_tabla:		; Tabla del ruido
	ld hl,07031h		;6c15
	add a,l			;6c18   ; HL + A
	jr nc,psg_ruido_pon		;6c19
	inc h			;6c1b   ; acarreo
psg_ruido_pon:		; Guarda
	ld l,a			;6c1c
	ld a,(hl)			;6c1d
	ld (iy+003h),a		;6c1e
	ld a,(de)			;6c21
	and 00fh		;6c22
	jp psg_duracion_tabla		;6c24   ; psg_duracion_tabla: De la tabla del tempo
psg_nota:		; La nota (nibble alto - 2) y su envolvente de volumen
	and 0f0h		;6c27
	rrca			;6c29   ; nibble alto
	rrca			;6c2a
	rrca			;6c2b
	rrca			;6c2c   ; abajo
	sub 002h		;6c2d
	add a,a			;6c2f
	ld hl,077e8h		;6c30
	add a,l			;6c33   ; HL + A
	jr nc,psg_nota_volumen		;6c34
	inc h			;6c36   ; acarreo
psg_nota_volumen:		; Los dos bytes de volumen
	ld l,a			;6c37
	ld a,(hl)			;6c38
	ld (0ee10h),a		;6c39
	inc hl			;6c3c
	ld a,(hl)			;6c3d
	ld (0ee11h),a		;6c3e
	ld hl,(0ee10h)		;6c41
	ld a,(hl)			;6c44
	and 0f0h		;6c45
	rrca			;6c47   ; nibble alto
	rrca			;6c48
	rrca			;6c49
	rrca			;6c4a   ; abajo
	ld (iy+00fh),a		;6c4b
	ld a,(0ee10h)		;6c4e
	ld (iy+003h),a		;6c51
	ld a,(0ee11h)		;6c54
	ld (iy+004h),a		;6c57
psg_duracion:		; La duracion (0x0F: el byte siguiente)
	ld a,(de)			;6c5a
	and 00fh		;6c5b
	cp 00fh		;6c5d
	jr nz,psg_duracion_tabla		;6c5f
	inc de			;6c61
	ld a,(de)			;6c62
	jp psg_duracion_pon		;6c63   ; psg_duracion_pon: Guarda
psg_duracion_tabla:		; De la tabla del tempo
	push af			;6c66
	ld hl,065e8h		;6c67
	ld a,(0ee19h)		;6c6a
	add a,a			;6c6d   ; x2: palabras
	add a,l			;6c6e   ; HL + A
	ld l,a			;6c6f
	push de			;6c70
	ld e,(hl)			;6c71
	inc hl			;6c72
	ld d,(hl)			;6c73
	ex de,hl			;6c74
	pop de			;6c75
	pop af			;6c76
	add a,l			;6c77   ; HL + A
	jr nc,psg_duracion_lee		;6c78
	inc h			;6c7a   ; acarreo
psg_duracion_lee:		; Lee
	ld l,a			;6c7b
	ld a,(hl)			;6c7c
psg_duracion_pon:		; Guarda
	ld (iy+005h),a		;6c7d
psg_octava:		; La octava (byte siguiente) y la frecuencia de la nota (b14:7040)
	inc de			;6c80
	ld a,(de)			;6c81
	and 0f0h		;6c82
	rrca			;6c84
	rrca			;6c85
	rrca			;6c86
	and a			;6c87
	jr nz,psg_frecuencia_tabla		;6c88
	ld a,(de)			;6c8a
	and 00fh		;6c8b
	cp 00fh		;6c8d
	jr nz,psg_frecuencia_directa		;6c8f
	inc de			;6c91
	ld a,(de)			;6c92
	ld (iy+006h),a		;6c93
	ld (0ee1ah),a		;6c96
	ld (iy+007h),00fh		;6c99
	jp psg_nota_hecha		;6c9d   ; psg_nota_hecha: +0 = 2 y guarda donde sigue la pista
psg_frecuencia_directa:		; Frecuencia dada en la pista
	ld (0ee12h),a		;6ca0
	inc de			;6ca3
	ld a,(de)			;6ca4
	jp psg_frecuencia_pon		;6ca5   ; psg_frecuencia_pon: En +6, +7
psg_frecuencia_tabla:		; De la tabla de notas
	ld hl,07040h		;6ca8
	add a,l			;6cab   ; HL + A
	jr nc,psg_frecuencia_lee		;6cac
	inc h			;6cae   ; acarreo
psg_frecuencia_lee:		; Lee
	ld l,a			;6caf
	ld a,(hl)			;6cb0
	ld (0ee10h),a		;6cb1
	inc hl			;6cb4
	ld a,(hl)			;6cb5
	ld (0ee11h),a		;6cb6
	ld a,(de)			;6cb9
	and 00fh		;6cba
	rlca			;6cbc
	ld hl,(0ee10h)		;6cbd
	add a,l			;6cc0   ; HL + A
	jr nc,psg_frecuencia_alta		;6cc1
	inc h			;6cc3   ; acarreo
psg_frecuencia_alta:		; El byte alto
	ld l,a			;6cc4
	ld a,(hl)			;6cc5
	ld (0ee12h),a		;6cc6
	inc hl			;6cc9
	ld a,(hl)			;6cca
psg_frecuencia_pon:		; En +6, +7
	ld (iy+007h),a		;6ccb
	ld a,(0ee12h)		;6cce
	ld (iy+006h),a		;6cd1
psg_nota_hecha:		; +0 = 2 y guarda donde sigue la pista
	ld (iy+000h),002h		;6cd4
	inc de			;6cd8
	ld a,e			;6cd9
	ld (iy+001h),a		;6cda
	ld a,d			;6cdd
	ld (iy+002h),a		;6cde
	ret			;6ce1
psg_fin:		; 0xFF: repite si quedan vueltas (+0x0C), si no se calla y la musica acaba
	ld a,(iy+010h)		;6ce2
	and a			;6ce5
	jr z,psg_fin_calla		;6ce6
	ld a,(iy+00ch)		;6ce8
	sub 001h		;6ceb
	ld (iy+00ch),a		;6ced
	and a			;6cf0
	jr z,psg_fin_repite		;6cf1
	ld a,(iy+00dh)		;6cf3
	ld (iy+001h),a		;6cf6
	ld a,(iy+00eh)		;6cf9
	ld (iy+002h),a		;6cfc
	jp psg_pista		;6cff   ; psg_pista: Si toca
psg_fin_repite:		; Al principio guardado
	ld a,(iy+00ah)		;6d02
	ld (iy+001h),a		;6d05
	ld a,(iy+00bh)		;6d08
	ld (iy+002h),a		;6d0b
	ld (iy+000h),001h		;6d0e
	ld (iy+010h),000h		;6d12
	jp psg_pista		;6d16   ; psg_pista: Si toca
psg_fin_calla:		; Musica acabada (0xEC03), mezclador callado, el canal a cero
	ld (0ec03h),a		;6d19   ; 0xEC03 musica sonando
	ld a,0ffh		;6d1c
	ld (0e001h),a		;6d1e
	ld b,060h		;6d21
	push iy		;6d23
	pop hl			;6d25   ; HL = la ficha
psg_canal_cero:		; Bucle
	ld (hl),000h		;6d26
	inc hl			;6d28
	djnz psg_canal_cero		;6d29
	ret			;6d2b
psg_salta:		; 0xFE nn nn: el punto de vuelta
	inc de			;6d2c
	ld a,(de)			;6d2d
	ld (iy+008h),a		;6d2e
	ld (iy+001h),a		;6d31
	inc de			;6d34
	ld a,(de)			;6d35
	ld (iy+009h),a		;6d36
	ld (iy+002h),a		;6d39
	jp psg_pista		;6d3c   ; psg_pista: Si toca
psg_volumen_orden:		; Orden con dos bytes de volumen
	inc de			;6d3f
	ld a,(de)			;6d40
	ld (0ee12h),a		;6d41
	inc de			;6d44
	ld a,(de)			;6d45
	ld (0ee13h),a		;6d46
	inc de			;6d49
	ld a,(de)			;6d4a
	ld (0ee14h),a		;6d4b
	inc de			;6d4e
	ld a,e			;6d4f
	ld (iy+00ah),a		;6d50
	ld a,d			;6d53
	ld (iy+00bh),a		;6d54
	ld a,(0ee12h)		;6d57
	ld (iy+00ch),a		;6d5a
	ld a,(0ee13h)		;6d5d
	ld (iy+001h),a		;6d60
	ld (iy+00dh),a		;6d63
	ld a,(0ee14h)		;6d66
	ld (iy+002h),a		;6d69
	ld (iy+00eh),a		;6d6c
	ld (iy+010h),001h		;6d6f
	jp psg_pista		;6d73   ; psg_pista: Si toca
psg_tempo:		; Tempo (0xEE19)
	inc de			;6d76
	ld a,(de)			;6d77
	ld (0ee19h),a		;6d78
	inc de			;6d7b
	jp psg_orden		;6d7c   ; psg_orden: Ordenes
psg_vibrato:		; Vibrato: cuanto (+0x13), si se queda (+0x12) y su velocidad
	inc de			;6d7f
	ld a,(de)			;6d80
	and 00fh		;6d81
	ld (iy+013h),a		;6d83
	and a			;6d86
	jr nz,psg_vibrato_pon		;6d87
	ld (iy+013h),a		;6d89
	ld (iy+012h),a		;6d8c
	jr psg_orden_sigue		;6d8f
psg_vibrato_pon:		; Guarda
	ld a,(de)			;6d91
	and 0f0h		;6d92
	ld (iy+012h),a		;6d94
	inc de			;6d97
	ld a,(de)			;6d98
	ld (iy+014h),a		;6d99
	inc de			;6d9c
	ld a,(de)			;6d9d
	ld (iy+015h),a		;6d9e
	ld (iy+017h),a		;6da1
	inc de			;6da4
	ld a,(de)			;6da5
	ld (iy+016h),a		;6da6
psg_orden_sigue:		; Byte siguiente
	inc de			;6da9
	jp psg_orden		;6daa   ; psg_orden: Ordenes
psg_eco:		; Eco: el retraso (+0x1F) y el bufer a cero
	inc de			;6dad
	ld a,(de)			;6dae
	and a			;6daf
	jr nz,psg_eco_pon		;6db0
	ld (iy+01fh),a		;6db2
	ld (iy+013h),a		;6db5
	jr psg_orden_sigue		;6db8
psg_eco_pon:		; Guarda
	ld (iy+01eh),000h		;6dba
	ld (iy+01fh),a		;6dbe
	inc de			;6dc1
psg_eco_borra:		; Borra el bufer
	ld a,(iy+01fh)		;6dc2
	add a,a			;6dc5
	ld b,a			;6dc6
	ld hl,0ee00h		;6dc7   ; 0xEE00 estado del motor de sonido
	ld a,l			;6dca
	sub b			;6dcb
	ld l,a			;6dcc
psg_eco_borra_bucle:		; Bucle
	ld (hl),000h		;6dcd
	inc l			;6dcf
	djnz psg_eco_borra_bucle		;6dd0
	jp psg_orden		;6dd2   ; psg_orden: Ordenes
psg_envolvente_orden:		; Envolvente de tono: encendida o apagada
	inc de			;6dd5
	ld a,(de)			;6dd6
	and a			;6dd7
	jr nz,psg_envolvente_on		;6dd8
	ld (iy+013h),a		;6dda
	ld (iy+01dh),a		;6ddd
	ld (iy+01fh),a		;6de0
	jr psg_orden_sigue		;6de3
psg_envolvente_on:		; Encendida, de uno en uno
	ld (iy+013h),001h		;6de5
	ld (iy+014h),001h		;6de9
	ld (iy+015h),001h		;6ded
	ld (iy+016h),001h		;6df1
	ld (iy+017h),001h		;6df5
	ld (iy+01fh),001h		;6df9
	ld (iy+01dh),001h		;6dfd
	jr psg_eco_borra		;6e01
psg_fundido_orden:		; El fundido (0xEE1D)
	inc de			;6e03
	ld a,(de)			;6e04
	and a			;6e05
	jr nz,psg_fundido_pon		;6e06
	ld (0ee1ch),a		;6e08
	ld (0ee1eh),a		;6e0b
	ld (0ee1fh),a		;6e0e
psg_fundido_pon:		; Guarda
	ld (0ee1dh),a		;6e11
	inc de			;6e14
	jp psg_orden		;6e15   ; psg_orden: Ordenes
psg_duracion_ruido:		; Cuenta atras de la nota de ruido
	ld a,(iy+005h)		;6e18
	sub 001h		;6e1b
	ld (iy+005h),a		;6e1d
	and a			;6e20
	jr nz,psg_volumen_env		;6e21
	ld (iy+000h),001h		;6e23
	call psg_volumen_env_paso		;6e27   ; psg_volumen_env_paso: Paso siguiente
	jp psg_efecto_pista		;6e2a   ; psg_efecto_pista: La pista del canal de efectos
psg_espera:		; Cuenta atras de la nota; al acabar, a leer
	ld a,(iy+005h)		;6e2d
	sub 001h		;6e30
	ld (iy+005h),a		;6e32
	and a			;6e35
	jr nz,psg_volumen_env		;6e36
	ld (iy+000h),001h		;6e38
	jp psg_pista		;6e3c   ; psg_pista: Si toca
psg_volumen_env:		; La envolvente de volumen (+3, +4: puntero; +0x11 el paso)
	ld a,(iy+004h)		;6e3f
	and a			;6e42
	jr nz,psg_volumen_env_1		;6e43
	ret			;6e45
psg_volumen_env_1:		; Una sola vez
	cp 001h		;6e46
	jr nz,psg_volumen_env_paso		;6e48
	ld a,(iy+003h)		;6e4a
	sub 001h		;6e4d
	ld (iy+003h),a		;6e4f
	and a			;6e52
	ret nz			;6e53
	ld (iy+00fh),000h		;6e54
	ret			;6e58
psg_volumen_env_paso:		; Paso siguiente
	ld a,(iy+003h)		;6e59
	ld e,a			;6e5c
	ld a,(iy+004h)		;6e5d
	ld d,a			;6e60
	inc (iy+011h)		;6e61
	ld a,(iy+011h)		;6e64
	and 001h		;6e67
	and a			;6e69
	jr z,psg_volumen_env_lee		;6e6a
	ld a,(de)			;6e6c
	srl a		;6e6d   ; /2
	srl a		;6e6f   ; /4
	srl a		;6e71   ; /8
	srl a		;6e73
	jp psg_volumen_env_pon		;6e75   ; psg_volumen_env_pon: Guarda
psg_volumen_env_lee:		; Volumen de este paso
	ld a,(de)			;6e78
	and 00fh		;6e79
	and a			;6e7b
	jr z,psg_volumen_env_fin		;6e7c
	inc de			;6e7e
	jp psg_volumen_env_pon		;6e7f   ; psg_volumen_env_pon: Guarda
psg_volumen_env_fin:		; Fin
	xor a			;6e82
	ld d,a			;6e83
psg_volumen_env_pon:		; Guarda
	ld (iy+00fh),a		;6e84
	ld a,e			;6e87
	ld (iy+003h),a		;6e88
	ld a,d			;6e8b
	ld (iy+004h),a		;6e8c
	ret			;6e8f
psg_efecto_pista:		; La pista del canal de efectos (0xEE80)
	ld a,(iy+000h)		;6e90
	and a			;6e93
	ret z			;6e94
	cp 001h		;6e95
	jp nz,psg_duracion_ruido		;6e97   ; psg_duracion_ruido: Cuenta atras de la nota de ruido
	ld e,(iy+001h)		;6e9a
	ld d,(iy+002h)		;6e9d
	ld a,(de)			;6ea0
	cp 0ffh		;6ea1
	jp z,psg_efecto_fin		;6ea3   ; psg_efecto_fin: Fin del efecto
	cp 0feh		;6ea6
	jp z,psg_efecto_vuelta		;6ea8   ; psg_efecto_vuelta: 0xFE en el efecto
	cp 0fdh		;6eab
	jp z,psg_efecto_volumen_orden		;6ead   ; psg_efecto_volumen_orden: 0xFD en el efecto
	cp 0f0h		;6eb0
	jr nz,psg_efecto_duracion		;6eb2
	inc de			;6eb4
	ld a,(de)			;6eb5
	and 0f0h		;6eb6
	rrca			;6eb8
	rrca			;6eb9
	rrca			;6eba
	ld hl,07804h		;6ebb
	add a,l			;6ebe   ; HL + A
	jr nc,psg_efecto_volumen		;6ebf
	inc h			;6ec1   ; acarreo
psg_efecto_volumen:		; Volumen del efecto
	ld l,a			;6ec2
	ld a,(hl)			;6ec3
	ld (0ee10h),a		;6ec4
	inc hl			;6ec7
	ld a,(hl)			;6ec8
	ld (0ee11h),a		;6ec9
	ld hl,(0ee10h)		;6ecc
	ld a,(hl)			;6ecf
	and 0f0h		;6ed0
	rrca			;6ed2   ; nibble alto
	rrca			;6ed3
	rrca			;6ed4
	rrca			;6ed5   ; abajo
	ld (iy+00fh),a		;6ed6
	ld a,(0ee10h)		;6ed9
	ld (iy+003h),a		;6edc
	ld a,(0ee11h)		;6edf
	ld (iy+004h),a		;6ee2
psg_efecto_duracion:		; Duracion
	jp psg_duracion		;6ee5   ; psg_duracion: La duracion
psg_efecto_fin:		; Fin del efecto
	ld a,(iy+010h)		;6ee8
	and a			;6eeb
	jr z,psg_efecto_acaba		;6eec
	ld a,(iy+00ch)		;6eee
	sub 001h		;6ef1
	ld (iy+00ch),a		;6ef3
	and a			;6ef6
	jr z,psg_efecto_repite		;6ef7
	ld a,(iy+00dh)		;6ef9
	ld (iy+001h),a		;6efc
	ld a,(iy+00eh)		;6eff
	ld (iy+002h),a		;6f02
	jp psg_efecto_pista		;6f05   ; psg_efecto_pista: La pista del canal de efectos
psg_efecto_repite:		; El efecto vuelve a empezar
	ld a,(iy+00ah)		;6f08
	ld (iy+001h),a		;6f0b
	ld a,(iy+00bh)		;6f0e
	ld (iy+002h),a		;6f11
	ld (iy+000h),001h		;6f14
	ld (iy+010h),000h		;6f18
	jp psg_efecto_pista		;6f1c   ; psg_efecto_pista: La pista del canal de efectos
psg_efecto_acaba:		; Efecto acabado (0xEC01 = 0) y el canal B vuelve a la musica (0xEE15)
	xor a			;6f1f
	ld (0ec01h),a		;6f20   ; 0xEC01 efecto sonando
	inc a			;6f23
	ld (0ee15h),a		;6f24
	ld b,020h		;6f27
	push iy		;6f29
	pop hl			;6f2b   ; HL = la ficha
psg_efecto_cero:		; Bucle
	ld (hl),000h		;6f2c
	inc hl			;6f2e
	djnz psg_efecto_cero		;6f2f
	ret			;6f31
psg_efecto_vuelta:		; 0xFE en el efecto
	inc de			;6f32
	ld a,(de)			;6f33
	ld (iy+008h),a		;6f34
	ld (iy+001h),a		;6f37
	inc de			;6f3a
	ld a,(de)			;6f3b
	ld (iy+009h),a		;6f3c
	ld (iy+002h),a		;6f3f
	jp psg_efecto_pista		;6f42   ; psg_efecto_pista: La pista del canal de efectos
psg_efecto_volumen_orden:		; 0xFD en el efecto
	inc de			;6f45
	ld a,(de)			;6f46
	ld (0ee12h),a		;6f47
	inc de			;6f4a
	ld a,(de)			;6f4b
	ld (0ee13h),a		;6f4c
	inc de			;6f4f
	ld a,(de)			;6f50
	ld (0ee14h),a		;6f51
	inc de			;6f54
	ld a,e			;6f55
	ld (iy+00ah),a		;6f56
	ld a,d			;6f59
	ld (iy+00bh),a		;6f5a
	ld a,(0ee12h)		;6f5d
	ld (iy+00ch),a		;6f60
	ld a,(0ee13h)		;6f63
	ld (iy+001h),a		;6f66
	ld (iy+00dh),a		;6f69
	ld a,(0ee14h)		;6f6c
	ld (iy+002h),a		;6f6f
	ld (iy+00eh),a		;6f72
	ld (iy+010h),001h		;6f75
	jp psg_efecto_pista		;6f79   ; psg_efecto_pista: La pista del canal de efectos
psg_empieza_efecto:		; Empieza el efecto 0xEC01: el canal 0xEE80 a cero y su pista (b14:714A)
	ld hl,0ee80h		;6f7c
	ld b,020h		;6f7f
psg_efecto_cero_bucle:		; Bucle
	ld (hl),000h		;6f81
	inc hl			;6f83
	djnz psg_efecto_cero_bucle		;6f84
	ld iy,0ee80h		;6f86
	ld hl,0714ah		;6f8a
	ld a,(0ec01h)		;6f8d   ; 0xEC01 efecto sonando
	add a,a			;6f90   ; x2: palabras
	add a,l			;6f91   ; HL + A
	ld l,a			;6f92
	ld a,(hl)			;6f93
	ld (iy+001h),a		;6f94
	ld (iy+008h),a		;6f97
	inc hl			;6f9a
	ld a,(hl)			;6f9b
	ld (iy+002h),a		;6f9c
	ld (iy+009h),a		;6f9f
	ld (iy+000h),001h		;6fa2
	ret			;6fa6
psg_empieza_musica:		; Empieza la musica 0xEC03: los tres canales a cero y sus pistas (b14:7818, tres por cancion)
	ld hl,0ee20h		;6fa7
	ld b,060h		;6faa
psg_musica_cero:		; Bucle
	ld (hl),000h		;6fac
	inc hl			;6fae
	djnz psg_musica_cero		;6faf
	ld iy,0ee20h		;6fb1
	ld hl,07818h		;6fb5
	ld a,(0ec03h)		;6fb8   ; 0xEC03 musica sonando
	add a,a			;6fbb
	ld b,a			;6fbc
	add a,a			;6fbd
	add a,b			;6fbe
	add a,l			;6fbf   ; HL + A
	jr nc,psg_musica_pistas		;6fc0
	inc h			;6fc2   ; acarreo
psg_musica_pistas:		; Las tres pistas
	ld l,a			;6fc3
	ld b,003h		;6fc4
	ld de,00020h		;6fc6
psg_musica_pista:		; Una
	ld a,(hl)			;6fc9
	ld (iy+001h),a		;6fca
	ld (iy+008h),a		;6fcd
	inc hl			;6fd0
	ld a,(hl)			;6fd1
	ld (iy+002h),a		;6fd2
	ld (iy+009h),a		;6fd5
	ld (iy+000h),001h		;6fd8
	inc hl			;6fdc
	add iy,de		;6fdd
	djnz psg_musica_pista		;6fdf
	xor a			;6fe1
	ld (0ee19h),a		;6fe2
	ret			;6fe5
psg_volumen:		; Registro B (8, 9 o 10: volumen) = E con 2 menos en el nibble bajo
	ld e,a			;6fe6
	ld a,b			;6fe7
	cp 009h		;6fe8
	jr z,psg_volumen_resta		;6fea
	cp 00ah		;6fec
	jr z,psg_volumen_resta		;6fee
	cp 008h		;6ff0
	jr nz,psg_registro_b		;6ff2
psg_volumen_resta:		; 2 menos sin bajar de 0
	ld a,e			;6ff4
	and 0f0h		;6ff5
	ld c,a			;6ff7
	ld a,e			;6ff8
	sub 002h		;6ff9
	jr nc,psg_volumen_pon		;6ffb
	xor a			;6ffd
psg_volumen_pon:		; Guarda
	add a,c			;6ffe
	ld e,a			;6fff
psg_registro_b:		; Registro B
	ld a,b			;7000
psg_wrtpsg:		; WRTPSG (registro A, valor E)
	jp 00093h		;7001   ; BIOS WRTPSG - Writes data to PSG-register
psg_escribe:		; Registro B = A
	ld e,a			;7004
	ld a,b			;7005
	jr psg_wrtpsg		;7006
psg_registro_mas_1:		; Sin llamar: registro B + 1 = A
	ld e,a			;7008
	ld a,b			;7009
	inc a			;700a
	jr psg_wrtpsg		;700b
psg_mezclador_pon:		; R#7 = (A & 0x3F) | 0x80
	and 03fh		;700d
	add a,080h		;700f
	ld e,a			;7011
	ld a,007h		;7012
	jr psg_wrtpsg		;7014
psg_ruido_r6:		; Sin llamar: R#6 (frecuencia del ruido) = A
	ld e,a			;7016
	ld a,006h		;7017
	jr psg_wrtpsg		;7019
psg_calla:		; Todo callado: R#7 = 0xBF y el estado a cero
	ld a,0ffh		;701b
	ld (0e001h),a		;701d
	ld (0ee18h),a		;7020
	call psg_mezclador_pon		;7023   ; psg_mezclador_pon: R#7 =
	ld hl,0ee00h		;7026   ; 0xEE00 estado del motor de sonido
	ld b,0a0h		;7029
psg_calla_bucle:		; Bucle
	ld (hl),000h		;702b
	inc hl			;702d
	djnz psg_calla_bucle		;702e
	ret			;7030

; ----------------------------------------------------------------------
; DATOS ruido_tabla: Frecuencias del ruido de las notas de ruido
;   0x7031..0x7040  (15 bytes)
DATA_ruido_tabla:
	defb 050h,040h,02ah,01eh,014h,00fh,00ah,007h,004h,003h,001h,001h,001h,001h,001h	; 7031  P@*............

; ----------------------------------------------------------------------
; DATOS notas_psg: Los periodos del PSG de las notas (doce por octava, dos
;   bytes)
;   0x7040..0x70f8  (184 bytes)
DATA_notas_psg:
	defw 07050h,07050h,07068h,07080h,07098h,070b0h,070c8h,070e0h,05d0dh,09c0ch,0e70bh,03c0bh	; 7040
	defw 09b0ah,0020ah,07309h,0eb08h,06b08h,0f207h,08007h,01407h,0ae06h,04e06h,0f405h,09e05h	; 7058
	defw 04d05h,00105h,0b904h,07504h,03504h,0f903h,0c003h,08a03h,05703h,02703h,0fa02h,0cf02h	; 7070
	defw 0a702h,08102h,05d02h,03b02h,01b02h,0fc01h,0e001h,0c501h,0ac01h,09401h,07d01h,06801h	; 7088
	defw 05301h,04001h,02e01h,01d01h,00d01h,0fe00h,0f000h,0e200h,0d600h,0ca00h,0be00h,0b400h	; 70a0
	defw 0aa00h,0a000h,09700h,08f00h,08700h,07f00h,07800h,07100h,06b00h,06500h,05f00h,05a00h	; 70b8
	defw 05500h,05000h,04c00h,04700h,04300h,04000h,03c00h,03900h,03500h,03200h,03000h,02d00h	; 70d0
	defw 02a00h,02800h,02600h,02400h,02200h,02000h,01e00h,01c00h	; 70e8

; ----------------------------------------------------------------------
; DATOS envolventes_tono: Las envolventes de tono (punteros y pasos)
;   0x70f8..0x714a  (82 bytes)
DATA_envolventes_tono:
	defb 000h,001h,002h,003h,002h,001h,000h,011h,012h,013h,012h,011h,014h,071h,014h,071h	; 70f8  .............q.q
	defb 01ch,071h,024h,071h,02ch,071h,034h,071h,03ch,071h,044h,071h,000h,001h,002h,001h	; 7108  .q$q,q4q<qDq....
	defb 000h,011h,012h,011h,000h,001h,002h,003h,004h,005h,006h,007h,007h,006h,005h,004h	; 7118  ................
	defb 003h,002h,001h,000h,000h,011h,012h,013h,014h,015h,016h,017h,017h,016h,015h,014h	; 7128  ................
	defb 013h,012h,011h,000h,000h,001h,002h,003h,002h,001h,000h,011h,000h,011h,012h,013h	; 7138  ................
	defb 012h,011h	; 7148

; ----------------------------------------------------------------------
; DATOS efectos: Los efectos de sonido: punteros (b14:714A) y sus pistas
;   0x714a..0x723c  (242 bytes)
DATA_efectos:
	defb 000h,001h,0bfh,079h,0d1h,079h,0ebh,079h,01bh,07ah,02fh,07ah,03fh,07ah,062h,07ah	; 714a  ...y.y.y.z/z?zbz
	defb 074h,07ah,0a8h,07ah,0c2h,07ah,018h,07bh,020h,07bh,0b6h,084h,0e7h,077h,0dch,084h	; 715a  tz.z.z.{ {...w..
	defb 0e7h,077h,0fdh,084h,0fch,084h,011h,077h,058h,085h,0e7h,077h,022h,086h,0e7h,077h	; 716a  .w.....wX..w"..w
	defb 0d6h,086h,0d5h,086h,017h,077h,0a3h,087h,0e7h,077h,0efh,087h,0e7h,077h,05bh,088h	; 717a  .....w...w...w[.
	defb 05ah,088h,02eh,077h,0efh,088h,0e7h,077h,0a5h,089h,0e7h,077h,070h,08ah,06fh,08ah	; 718a  Z..w...w...wp.o.
	defb 043h,077h,04ah,08bh,0e7h,077h,089h,08bh,0e7h,077h,0cbh,08bh,0cah,08bh,072h,077h	; 719a  CwJ..w...w....rw
	defb 046h,08ch,0e7h,077h,08dh,08ch,0e7h,077h,032h,08dh,031h,08dh,086h,077h,0e3h,08dh	; 71aa  F..w...w2.1..w..
	defb 0e7h,077h,0eeh,08dh,0e7h,077h,019h,08eh,018h,08eh,099h,077h,041h,08eh,0e7h,077h	; 71ba  .w...w.....wA..w
	defb 050h,08eh,0e7h,077h,05eh,08eh,05dh,08eh,0a2h,077h,0d4h,08eh,0e7h,077h,0dfh,08eh	; 71ca  P..w^.]..w...w..
	defb 0e7h,077h,0eeh,08eh,0edh,08eh,0afh,077h,0fch,08eh,0e7h,077h,03fh,08fh,0e7h,077h	; 71da  .w.....w...w?..w
	defb 05eh,08fh,05dh,08fh,0b8h,077h,08ah,08fh,0e7h,077h,0adh,08fh,0e7h,077h,0d0h,08fh	; 71ea  ^.]..w...w...w..
	defb 0cfh,08fh,0bch,077h,0f7h,08fh,0e7h,077h,052h,090h,0e7h,077h,060h,090h,05fh,090h	; 71fa  ...w...wR..w`._.
	defb 0bfh,077h,072h,090h,0e7h,077h,088h,090h,0e7h,077h,0a9h,090h,0a8h,090h,0e4h,077h	; 720a  .wr..w...w.....w
	defb 002h,073h,002h,073h,002h,073h,0f0h,072h,0f6h,072h,0eah,072h,0f0h,072h,0f6h,072h	; 721a  .s.s.s.r.r.r.r.r
	defb 0fch,072h,002h,073h,008h,073h,008h,073h,008h,073h,002h,073h,002h,073h,008h,073h	; 722a  .r.s.s.s.s.s.s.s
	defb 002h,073h	; 723a

; ----------------------------------------------------------------------
; DATOS bateria_frases: Las frases de bateria del OPLL (punteros y golpes)
;   0x723c..0x72c8  (140 bytes)
DATA_bateria_frases:
	defb 05eh,073h,05eh,073h,06fh,073h,080h,073h,091h,073h,0a2h,073h,0b3h,073h,0b6h,073h	; 723c  ^s^sos.s.s.s.s.s
	defb 0cdh,073h,0deh,073h,0efh,073h,0fch,073h,009h,074h,016h,074h,023h,074h,030h,074h	; 724c  .s.s.s.s.t.t#t0t
	defb 03dh,074h,04ah,074h,057h,074h,064h,074h,075h,074h,086h,074h,097h,074h,0a8h,074h	; 725c  =tJtWtdtut.t.t.t
	defb 0b9h,074h,0c6h,074h,0d3h,074h,0e0h,074h,0edh,074h,0fah,074h,007h,075h,014h,075h	; 726c  .t.t.t.t.t.t.u.u
	defb 021h,075h,02eh,075h,03bh,075h,048h,075h,051h,075h,062h,075h,073h,075h,084h,075h	; 727c  !u.u.uHuQubusu.u
	defb 095h,075h,0a6h,075h,0b7h,075h,0c8h,075h,0d9h,075h,0eah,075h,0fbh,075h,00ch,076h	; 728c  .u.u.u.u.u.u.u.v
	defb 01dh,076h,02eh,076h,03fh,076h,050h,076h,061h,076h,072h,076h,083h,076h,083h,076h	; 729c  .v.v?vPvavrv.v.v
	defb 083h,076h,083h,076h,083h,076h,083h,076h,094h,076h,09bh,076h,0a8h,076h,0b5h,076h	; 72ac  .v.v.v.v.v.v.v.v
	defb 0c2h,076h,0cfh,076h,0dch,076h,0e9h,076h,0f6h,076h,003h,077h	; 72bc  .v.v.v.v.v.w

; ----------------------------------------------------------------------
; DATOS canciones_fm: Las canciones de MSX-MUSIC: 14 bytes cada una (seis
;   pistas y la bateria) y sus pistas
;   0x72c8..0x7818  (1360 bytes)
DATA_canciones_fm:
	defb 00eh,073h,00eh,073h,01eh,073h,016h,073h,01eh,073h,026h,073h,02eh,073h,036h,073h	; 72c8  .s.s.s.s.s&s.s6s
	defb 03eh,073h,046h,073h,04eh,073h,04eh,073h,04eh,073h,04eh,073h,04eh,073h,056h,073h	; 72d8  >sFsNsNsNsNsNsVs
	defb 04eh,073h,0f0h,000h,070h,000h,000h,000h,0f0h,000h,030h,000h,000h,000h,0f0h,000h	; 72e8  Ns..p.....0.....
	defb 020h,000h,000h,000h,0f0h,000h,0a0h,000h,000h,000h,0f0h,000h,090h,000h,000h,000h	; 72f8   ...............
	defb 0e0h,000h,0c0h,000h,000h,000h,03bh,028h,00ah,060h,0fch,0f2h,07ah,0f5h,061h,061h	; 7308  .......(.`..z.aa
	defb 01dh,027h,063h,080h,0ffh,0f7h,061h,061h,016h,060h,090h,070h,0f5h,0f5h,061h,061h	; 7318  .'c...aa.`.p..aa
	defb 01dh,027h,063h,080h,0ffh,0f6h,061h,061h,015h,060h,0f1h,0f0h,0ffh,0f7h,061h,061h	; 7328  .'c...aa.`....aa
	defb 016h,060h,090h,070h,0f5h,0f5h,020h,0f0h,000h,020h,0f7h,0f0h,0ffh,0ffh,020h,072h	; 7338  .`.p.. .. .... r
	defb 007h,032h,0a3h,0a3h,079h,008h,061h,061h,016h,060h,090h,070h,0f5h,0f5h,03bh,028h	; 7348  .2..y.aa.`.p...(
	defb 00ah,060h,0fch,0f2h,07ah,0f5h,011h,000h,001h,000h,009h,000h,011h,000h,011h,000h	; 7358  .`..z...........
	defb 001h,000h,009h,000h,001h,000h,0ffh,011h,000h,001h,000h,009h,000h,011h,000h,011h	; 7368  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh,019h,000h,009h,000h,001h,001h,012h,000h	; 7378  ................
	defb 019h,000h,001h,001h,001h,001h,002h,010h,0ffh,011h,000h,001h,001h,009h,000h,011h	; 7388  ................
	defb 000h,011h,001h,001h,000h,009h,000h,002h,000h,0ffh,019h,000h,009h,000h,001h,001h	; 7398  ................
	defb 012h,000h,019h,000h,001h,001h,001h,002h,001h,010h,0ffh,001h,001h,0ffh,012h,000h	; 73a8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 73b8  ................
	defb 000h,000h,000h,000h,0ffh,011h,000h,008h,000h,001h,000h,008h,000h,011h,000h,008h	; 73c8  ................
	defb 000h,001h,001h,008h,000h,0ffh,011h,000h,008h,000h,001h,000h,008h,000h,011h,000h	; 73d8  ................
	defb 008h,000h,008h,008h,000h,008h,0ffh,018h,000h,001h,002h,000h,000h,000h,000h,001h	; 73e8  ................
	defb 002h,000h,010h,0ffh,018h,000h,001h,002h,000h,000h,000h,000h,001h,011h,001h,011h	; 73f8  ................
	defb 0ffh,011h,000h,000h,008h,000h,001h,011h,001h,001h,008h,000h,011h,0ffh,011h,001h	; 7408  ................
	defb 001h,008h,008h,008h,018h,000h,000h,010h,000h,000h,0ffh,011h,000h,000h,008h,000h	; 7418  ................
	defb 001h,011h,000h,001h,008h,000h,011h,0ffh,011h,000h,000h,008h,000h,001h,012h,000h	; 7428  ................
	defb 001h,008h,008h,018h,0ffh,018h,000h,001h,002h,000h,000h,018h,000h,001h,000h,000h	; 7438  ................
	defb 018h,0ffh,011h,000h,000h,008h,000h,001h,011h,001h,001h,008h,000h,019h,0ffh,018h	; 7448  ................
	defb 000h,001h,002h,000h,018h,000h,000h,001h,011h,001h,011h,0ffh,011h,000h,001h,000h	; 7458  ................
	defb 009h,000h,011h,000h,011h,000h,001h,000h,009h,000h,008h,000h,0ffh,011h,000h,001h	; 7468  ................
	defb 000h,009h,000h,011h,000h,011h,000h,001h,001h,009h,001h,008h,008h,0ffh,011h,000h	; 7478  ................
	defb 000h,001h,009h,000h,011h,000h,011h,000h,000h,001h,009h,000h,011h,000h,0ffh,011h	; 7488  ................
	defb 000h,000h,001h,009h,000h,011h,000h,011h,000h,001h,000h,008h,000h,018h,008h,0ffh	; 7498  ................
	defb 014h,004h,000h,004h,014h,004h,000h,004h,018h,000h,001h,000h,001h,000h,018h,000h	; 74a8  ................
	defb 0ffh,011h,000h,002h,000h,000h,011h,002h,000h,000h,018h,001h,018h,0ffh,018h,000h	; 74b8  ................
	defb 001h,001h,000h,01ah,000h,000h,010h,008h,008h,008h,0ffh,011h,000h,001h,002h,000h	; 74c8  ................
	defb 000h,018h,000h,001h,002h,000h,010h,0ffh,011h,000h,001h,002h,000h,001h,018h,001h	; 74d8  ................
	defb 009h,001h,000h,011h,0ffh,011h,001h,001h,008h,001h,008h,011h,001h,011h,008h,001h	; 74e8  ................
	defb 008h,0ffh,000h,000h,000h,000h,010h,010h,001h,000h,002h,000h,000h,018h,0ffh,018h	; 74f8  ................
	defb 000h,000h,011h,001h,001h,011h,001h,001h,011h,001h,011h,0ffh,011h,001h,001h,011h	; 7508  ................
	defb 001h,001h,011h,001h,001h,011h,001h,001h,0ffh,019h,009h,009h,019h,009h,009h,019h	; 7518  ................
	defb 009h,009h,019h,009h,009h,0ffh,019h,000h,001h,002h,000h,000h,018h,000h,001h,002h	; 7528  ................
	defb 000h,010h,0ffh,011h,000h,001h,002h,000h,000h,018h,001h,001h,008h,008h,018h,0ffh	; 7538  ................
	defb 000h,000h,001h,001h,018h,000h,018h,000h,0ffh,011h,000h,000h,000h,009h,000h,004h	; 7548  ................
	defb 000h,005h,000h,010h,000h,001h,000h,010h,000h,0ffh,011h,000h,000h,000h,009h,000h	; 7558  ................
	defb 004h,000h,005h,000h,010h,000h,009h,000h,018h,000h,0ffh,011h,000h,000h,000h,009h	; 7568  ................
	defb 000h,000h,010h,011h,000h,008h,000h,009h,001h,012h,000h,0ffh,014h,004h,000h,004h	; 7578  ................
	defb 001h,000h,001h,000h,018h,000h,000h,000h,010h,010h,018h,000h,0ffh,011h,000h,002h	; 7588  ................
	defb 000h,019h,000h,002h,000h,011h,000h,002h,000h,019h,000h,002h,000h,0ffh,011h,000h	; 7598  ................
	defb 002h,000h,019h,000h,002h,000h,011h,000h,008h,008h,011h,008h,010h,008h,0ffh,011h	; 75a8  ................
	defb 000h,000h,001h,009h,000h,011h,000h,011h,000h,001h,000h,009h,000h,001h,000h,0ffh	; 75b8  ................
	defb 011h,000h,000h,001h,009h,000h,011h,000h,011h,001h,008h,000h,001h,001h,018h,000h	; 75c8  ................
	defb 0ffh,011h,001h,000h,001h,019h,000h,001h,000h,011h,000h,000h,001h,019h,000h,011h	; 75d8  ................
	defb 001h,0ffh,011h,001h,000h,001h,019h,000h,001h,000h,018h,000h,018h,000h,000h,000h	; 75e8  ................
	defb 001h,001h,0ffh,010h,000h,000h,000h,009h,000h,010h,001h,011h,000h,009h,000h,009h	; 75f8  ................
	defb 000h,008h,008h,0ffh,018h,008h,001h,008h,018h,001h,008h,001h,018h,000h,000h,000h	; 7608  ................
	defb 000h,000h,010h,010h,0ffh,011h,000h,000h,001h,009h,000h,011h,000h,011h,000h,000h	; 7618  ................
	defb 001h,009h,000h,001h,000h,0ffh,011h,001h,001h,001h,009h,001h,001h,011h,001h,001h	; 7628  ................
	defb 001h,001h,009h,001h,001h,001h,0ffh,011h,001h,001h,001h,009h,001h,001h,019h,000h	; 7638  ................
	defb 000h,000h,000h,000h,000h,001h,001h,0ffh,011h,001h,001h,001h,009h,001h,001h,011h	; 7648  ................
	defb 019h,001h,009h,001h,009h,009h,001h,001h,0ffh,011h,001h,001h,001h,001h,001h,019h	; 7658  ................
	defb 001h,001h,001h,019h,001h,001h,001h,001h,011h,0ffh,011h,001h,001h,001h,001h,001h	; 7668  ................
	defb 019h,001h,001h,001h,019h,001h,001h,001h,009h,019h,0ffh,011h,000h,009h,000h,011h	; 7678  ................
	defb 001h,002h,001h,011h,000h,009h,001h,018h,000h,018h,000h,0ffh,011h,011h,005h,000h	; 7688  ................
	defb 018h,000h,0ffh,011h,000h,001h,008h,000h,011h,011h,000h,001h,008h,000h,001h,0ffh	; 7698  ................
	defb 019h,000h,001h,001h,000h,011h,011h,000h,000h,018h,000h,000h,0ffh,010h,000h,000h	; 76a8  ................
	defb 000h,001h,000h,000h,000h,012h,000h,000h,000h,0ffh,010h,000h,000h,000h,001h,000h	; 76b8  ................
	defb 001h,000h,01ah,000h,001h,000h,0ffh,012h,000h,000h,000h,009h,000h,001h,000h,009h	; 76c8  ................
	defb 000h,001h,000h,0ffh,011h,000h,001h,000h,009h,000h,001h,000h,009h,000h,001h,000h	; 76d8  ................
	defb 0ffh,012h,000h,000h,000h,009h,000h,008h,000h,008h,000h,008h,000h,0ffh,011h,000h	; 76e8  ................
	defb 011h,019h,000h,011h,011h,000h,011h,01ah,000h,011h,0ffh,001h,000h,001h,008h,008h	; 76f8  ................
	defb 008h,018h,000h,000h,014h,000h,000h,0ffh,0ffh,006h,008h,009h,008h,007h,0ffh,00ah	; 7708  ................
	defb 00bh,00ch,00dh,00eh,00eh,00eh,00fh,00eh,00eh,00eh,010h,00eh,00eh,00eh,011h,00eh	; 7718  ................
	defb 00eh,00eh,012h,0feh,01bh,077h,001h,013h,001h,014h,001h,001h,001h,013h,015h,015h	; 7728  .....w..........
	defb 015h,016h,001h,001h,001h,014h,001h,017h,0feh,032h,077h,018h,018h,018h,019h,01ah	; 7738  .........2w.....
	defb 01ah,01ah,01bh,01ah,01ah,01ah,01bh,01ch,01dh,01ah,01bh,01ch,01dh,01ah,01eh,01ah	; 7748  ................
	defb 01ah,01ah,01bh,01ah,01ah,01ah,01bh,01ch,01dh,01ah,01bh,01ch,01dh,01ah,01ah,01fh	; 7758  ................
	defb 020h,021h,01ah,01ah,022h,01ah,01ah,01ah,01bh,0ffh,023h,024h,024h,024h,025h,024h	; 7768   !..".....#$$$%$
	defb 024h,024h,025h,024h,026h,024h,025h,024h,026h,024h,027h,0feh,073h,077h,028h,028h	; 7778  $$%$&$%$&$'.sw((
	defb 028h,029h,02ah,02ah,02ah,02bh,02ch,02dh,02ah,02eh,030h,030h,030h,02fh,0feh,08ah	; 7788  ()***+,-*.000/..
	defb 077h,001h,002h,001h,002h,004h,005h,004h,003h,0ffh,031h,032h,031h,032h,031h,032h	; 7798  w.........121212
	defb 031h,032h,031h,033h,031h,033h,0ffh,034h,034h,034h,035h,031h,031h,031h,035h,0ffh	; 77a8  121313.44451115.
	defb 006h,03bh,03ch,0ffh,03dh,03eh,0ffh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 77b8  ..<.=>.?????????
	defb 03fh,03fh,040h,03fh,03fh,03fh,03fh,03fh,03fh,03fh,040h,041h,041h,041h,041h,041h	; 77c8  ??@???????@AAAAA
	defb 041h,041h,042h,041h,041h,041h,041h,041h,041h,041h,043h,0ffh,044h,045h,0ffh,0ffh	; 77d8  AABAAAAAAAC.DE..
	defb 008h,079h,00eh,079h,015h,079h,01dh,079h,02fh,079h,079h,079h,04bh,079h,079h,079h	; 77e8  .y.y.y.y/yyyKyyy
	defb 058h,079h,061h,079h,06fh,079h,073h,079h,079h,079h,079h,079h,06ch,078h,06ch,078h	; 77f8  Xyayoysyyyyylxlx
	defb 0abh,078h,0c1h,078h,0c1h,078h,0cch,078h,0d7h,078h,0f9h,078h,0d7h,078h,0d7h,078h	; 7808  .x.x.x.x.x.x.x.x

; ----------------------------------------------------------------------
; DATOS canciones_psg: Las canciones del PSG: tres pistas cada una (b14:7818)
;   y sus pistas
;   0x7818..0x8000  (2024 bytes)
DATA_canciones_psg:
	defb 0d7h,078h,0d7h,078h,0d7h,078h,0b6h,084h,0dch,084h,0fdh,084h,058h,085h,022h,086h	; 7818  .x.x.x......X.".
	defb 0d6h,086h,0a3h,087h,0efh,087h,05bh,088h,0efh,088h,0a5h,089h,070h,08ah,04ah,08bh	; 7828  ......[.....p.J.
	defb 089h,08bh,0cbh,08bh,046h,08ch,08dh,08ch,032h,08dh,0e3h,08dh,0eeh,08dh,019h,08eh	; 7838  ....F...2.......
	defb 041h,08eh,050h,08eh,05eh,08eh,0d4h,08eh,0dfh,08eh,0eeh,08eh,0fch,08eh,03fh,08fh	; 7848  A.P.^.........?.
	defb 05eh,08fh,08ah,08fh,0adh,08fh,0d0h,08fh,0f7h,08fh,052h,090h,060h,090h,072h,090h	; 7858  ^.........R.`.r.
	defb 088h,090h,0a9h,090h,0ffh,0ffh,0ffh,011h,011h,011h,0ffh,0ffh,0ffh,011h,011h,011h	; 7868  ................
	defb 0ffh,0ffh,0ffh,011h,011h,011h,0ffh,0ffh,0ffh,011h,011h,011h,0ffh,0ffh,0ffh,011h	; 7878  ................
	defb 011h,011h,0ffh,0ffh,0ffh,011h,011h,011h,0ffh,0ffh,0ffh,011h,011h,011h,0ffh,0ffh	; 7888  ................
	defb 0ffh,011h,011h,011h,0ffh,0ffh,0ffh,011h,011h,011h,0ffh,0ffh,0ffh,011h,011h,011h	; 7898  ................
	defb 0ffh,0ffh,000h,0fch,0efh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 78a8  ................
	defb 0ffh,0feh,0dch,0bah,098h,076h,054h,032h,010h,0fah,05fh,0a5h,0deh,0ffh,0bch,0ddh	; 78b8  .....vT2.._.....
	defb 09ah,0bbh,0bbh,000h,014h,08ch,0ffh,0f1h,036h,0adh,0ddh,013h,057h,0aah,0a0h,0fch	; 78c8  ........6...W...
	defb 0efh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 78d8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0dch,0bah,098h,076h,054h,032h	; 78e8  .............vT2
	defb 010h,0feh,0cfh,0ech,0efh,0ffh,0cdh,0ddh,0bch,0ddh,0ddh,0a9h,077h,055h,033h,020h	; 78f8  ............wU3
	defb 0fdh,0ddh,0ddh,0c9h,063h,000h,0fdh,0ddh,0ddh,0dch,0b9h,063h,010h,0edh,0ddh,0ddh	; 7908  ....c......c....
	defb 0ddh,0cbh,097h,053h,000h,0edh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh	; 7918  ...S............
	defb 0cch,0bbh,0a9h,087h,065h,043h,000h,0edh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh	; 7928  ....eC..........
	defb 0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0cbh,0a9h,087h,065h	; 7938  ...............e
	defb 054h,032h,000h,0cdh,0cch,0cch,0cch,0cch,0bbh,0aah,0a9h,087h,065h,043h,000h,000h	; 7948  T2..........eC..
	defb 0cch,0bbh,0aah,099h,088h,076h,054h,032h,000h,0dch,0cch,0cch,0cch,0cch,0cch,0cch	; 7958  .....vT2........
	defb 0cbh,0a9h,087h,065h,043h,021h,000h,0dbh,0bbh,084h,000h,0dbh,0bbh,0bbh,0bbh,084h	; 7968  ...eC!..........
	defb 000h,0dch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; 7978  ................
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; 7988  ................
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; 7998  ................
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; 79a8  ................
	defb 0cbh,0a9h,087h,065h,043h,021h,000h,0f0h,06dh,023h,00dh,026h,00dh,024h,00dh,029h	; 79b8  ...eC!..m#.&.$.)
	defb 00dh,024h,00dh,032h,00dh,036h,00dh,042h,0ffh,0f0h,02ch,057h,00ch,055h,00ch,059h	; 79c8  .$.2.6.B..,W.U.Y
	defb 00ch,062h,00ch,066h,00dh,069h,00dh,062h,00dh,059h,00dh,054h,00dh,050h,00dh,049h	; 79d8  .b.f.i.b.Y.T.P.I
	defb 00dh,047h,0ffh,0f0h,06ch,061h,00ch,063h,00ch,046h,00ch,049h,00ch,061h,00ch,063h	; 79e8  .G..la.c.F.I.a.c
	defb 00ch,046h,00ch,049h,00ch,061h,00ch,063h,00ch,046h,00ch,049h,00ch,059h,00ch,052h	; 79f8  .F.I.a.c.F.I.Y.R
	defb 00ch,046h,00ch,040h,00dh,023h,00dh,025h,00dh,029h,00dh,031h,00dh,02bh,00dh,032h	; 7a08  .F.@.#.%.).1.+.2
	defb 00dh,035h,0ffh,0f0h,06dh,00fh,002h,00dh,00fh,009h,00dh,047h,00dh,039h,00dh,052h	; 7a18  .5..m......G.9.R
	defb 00dh,059h,00dh,062h,00dh,066h,0ffh,0f0h,06dh,045h,00ch,042h,00dh,00fh,01dh,00dh	; 7a28  .Y.b.f..mE.B....
	defb 00fh,01ah,00dh,039h,00dh,036h,0ffh,0f0h,06ch,00fh,01dh,00ch,00fh,01ah,00ch,00fh	; 7a38  ...9.6..l.......
	defb 01dh,00ch,00fh,01ah,00ch,00fh,01dh,006h,00fh,009h,00ch,00fh,008h,00ch,00fh,006h	; 7a48  ................
	defb 00ch,00fh,004h,00ch,00fh,003h,00ah,00fh,001h,0ffh,0f0h,07dh,065h,00dh,069h,00dh	; 7a58  ...........}e.i.
	defb 072h,00ah,076h,00ah,076h,00ah,076h,00ah,076h,00ah,076h,0ffh,0f0h,06ch,068h,00ch	; 7a68  r.v.v.v.v.v..lh.
	defb 065h,00ch,062h,00ch,068h,00ch,072h,00ah,032h,00ah,033h,00ah,032h,00ah,033h,00ah	; 7a78  e.b.h.r.2.3.2.3.
	defb 032h,00dh,033h,00dh,032h,00dh,033h,00dh,032h,00ch,036h,00ch,039h,00ch,042h,00ch	; 7a88  2.3.2.3.2.6.9.B.
	defb 046h,00ch,049h,00ch,052h,00ch,056h,00ch,059h,00ch,062h,00ch,066h,006h,069h,0ffh	; 7a98  F.I.R.V.Y.b.f.i.
	defb 0f0h,02ch,075h,00ch,057h,00ch,078h,00ch,057h,00dh,045h,00dh,052h,00dh,05ah,00dh	; 7aa8  .,u.W.x.W.E.R.Z.
	defb 062h,00dh,05ah,00dh,052h,00dh,045h,00dh,039h,0ffh,0f0h,06ch,038h,00dh,024h,00ch	; 7ab8  b.Z.R.E.9..l8.$.
	defb 038h,00dh,024h,00ch,038h,00dh,024h,00ch,038h,00dh,024h,00ch,038h,00dh,030h,00dh	; 7ac8  8.$.8.$.8.$.8.0.
	defb 021h,00dh,030h,00dh,024h,00dh,030h,00dh,022h,00dh,030h,00dh,021h,00dh,030h,00dh	; 7ad8  !.0.$.0.".0.!.0.
	defb 024h,00dh,030h,00dh,022h,00dh,030h,00dh,021h,00dh,030h,00dh,024h,00dh,030h,00dh	; 7ae8  $.0.".0.!.0.$.0.
	defb 022h,00dh,030h,00dh,021h,00dh,030h,00dh,024h,00dh,030h,00dh,022h,00dh,030h,00dh	; 7af8  ".0.!.0.$.0.".0.
	defb 021h,00dh,030h,00dh,030h,00dh,030h,00dh,032h,00dh,023h,00dh,035h,00dh,026h,0ffh	; 7b08  !.0.0.0.2.#.5.&.
	defb 0f0h,02dh,067h,00dh,057h,006h,070h,0ffh,0f0h,04dh,068h,00dh,058h,00dh,071h,00dh	; 7b18  .-g.W.p..Mh.X.q.
	defb 075h,0ffh,028h,022h,004h,028h,022h,036h,032h,028h,029h,006h,028h,028h,028h,027h	; 7b28  u.(".("62().((('
	defb 006h,028h,027h,006h,0ffh,028h,022h,004h,028h,022h,036h,032h,028h,029h,006h,028h	; 7b38  .('..(".("62().(
	defb 028h,028h,02bh,006h,028h,02bh,006h,036h,033h,028h,02bh,006h,028h,026h,0ffh,026h	; 7b48  ((+.(+.63(+.(&.&
	defb 032h,026h,032h,046h,046h,026h,032h,026h,037h,026h,037h,046h,047h,026h,037h,026h	; 7b58  2&2FF&2&7&7FG&7&
	defb 038h,026h,038h,046h,048h,026h,038h,0ffh,026h,022h,026h,022h,026h,032h,026h,022h	; 7b68  8&8FH&8.&"&"&2&"
	defb 026h,027h,026h,027h,026h,037h,026h,027h,026h,022h,026h,022h,026h,032h,026h,022h	; 7b78  &'&'&7&'&"&"&2&"
	defb 026h,029h,026h,029h,026h,039h,026h,029h,0ffh,028h,027h,006h,028h,027h,036h,02bh	; 7b88  &)&)&9&).('.('6+
	defb 026h,032h,036h,037h,026h,032h,026h,02bh,026h,027h,028h,027h,026h,027h,028h,027h	; 7b98  &267&2&+&'('&'('
	defb 026h,027h,026h,028h,026h,029h,026h,034h,035h,029h,008h,0ffh,028h,022h,006h,028h	; 7ba8  &'&(&)&45)..(".(
	defb 022h,036h,029h,026h,032h,028h,022h,006h,028h,022h,036h,029h,026h,032h,028h,027h	; 7bb8  "6)&2(".("6)&2('
	defb 006h,028h,027h,036h,032h,026h,037h,028h,029h,006h,028h,029h,036h,034h,026h,039h	; 7bc8  .('62&7().()64&9
	defb 0ffh,026h,022h,028h,022h,035h,026h,035h,029h,035h,026h,026h,02bh,028h,02bh,035h	; 7bd8  .&"("5&5)5&&+(+5
	defb 026h,035h,033h,035h,02bh,026h,027h,028h,027h,035h,02bh,035h,032h,035h,02bh,026h	; 7be8  &535+&'('5+525+&
	defb 029h,028h,029h,035h,031h,0ffh,026h,027h,028h,027h,048h,052h,048h,052h,048h,052h	; 7bf8  )()51.&'('HRHRHR
	defb 026h,027h,028h,027h,048h,052h,048h,052h,048h,052h,004h,028h,026h,028h,027h,026h	; 7c08  &'('HRHRHR.(&('&
	defb 037h,035h,037h,0ffh,026h,022h,028h,022h,035h,026h,035h,029h,035h,026h,0ffh,026h	; 7c18  757.&"("5&5)5&.&
	defb 024h,028h,024h,035h,028h,035h,02bh,035h,028h,0ffh,028h,02ah,028h,02ah,0ffh,028h	; 7c28  $($5(5+5(.(*(*.(
	defb 030h,028h,030h,0ffh,026h,022h,028h,022h,035h,026h,035h,027h,035h,028h,026h,029h	; 7c38  0(0.&"("5&5'5(&)
	defb 028h,029h,035h,027h,035h,026h,035h,024h,0ffh,036h,022h,026h,032h,026h,022h,026h	; 7c48  ()5'5&5$.6"&2&"&
	defb 032h,036h,029h,026h,039h,026h,029h,026h,039h,036h,022h,026h,032h,026h,022h,026h	; 7c58  26)&9&)&96"&2&"&
	defb 032h,028h,029h,028h,039h,028h,041h,028h,045h,004h,0ffh,036h,02ah,026h,02ah,026h	; 7c68  2()(9(A(E..6*&*&
	defb 03ah,026h,02ah,036h,02ah,026h,02ah,026h,03ah,026h,02ah,036h,029h,026h,029h,026h	; 7c78  :&*6*&*&:&*6)&)&
	defb 039h,026h,029h,026h,029h,026h,034h,054h,039h,0ffh,034h,022h,048h,049h,008h,048h	; 7c88  9&)&)&4T9.4"HI.H
	defb 046h,008h,0ffh,034h,029h,048h,044h,008h,048h,044h,008h,034h,029h,048h,049h,008h	; 7c98  F..4)HD.HD.4)HI.
	defb 048h,044h,008h,0ffh,034h,027h,048h,047h,008h,048h,042h,008h,0ffh,036h,027h,004h	; 7ca8  HD..4'HG.HB..6'.
	defb 036h,026h,028h,027h,008h,036h,026h,028h,027h,008h,028h,02bh,008h,0ffh,034h,029h	; 7cb8  6&('.6&('.(+..4)
	defb 048h,049h,008h,048h,044h,008h,0ffh,026h,022h,026h,032h,026h,036h,026h,035h,008h	; 7cc8  HI.HD..&"&2&6&5.
	defb 026h,032h,028h,029h,026h,028h,026h,029h,026h,022h,026h,032h,028h,028h,026h,029h	; 7cd8  &2()&(&)&"&2((&)
	defb 028h,026h,002h,0ffh,026h,023h,026h,033h,026h,037h,026h,036h,008h,026h,033h,028h	; 7ce8  (&..&#&3&7&6.&3(
	defb 02ah,026h,029h,026h,02ah,026h,023h,026h,033h,028h,029h,026h,02ah,028h,027h,002h	; 7cf8  *&)&*&#&3()&*('.
	defb 0ffh,028h,024h,028h,027h,028h,02ah,028h,027h,028h,024h,028h,027h,028h,02ah,028h	; 7d08  .($('(*('($('(*(
	defb 027h,028h,031h,028h,02ah,028h,027h,028h,024h,028h,021h,028h,024h,028h,027h,028h	; 7d18  '(1(*('($(!($('(
	defb 02ah,0ffh,026h,022h,026h,022h,026h,022h,026h,022h,028h,020h,028h,021h,026h,022h	; 7d28  *.&"&"&"&"( (!&"
	defb 026h,022h,026h,022h,0ffh,026h,023h,026h,023h,026h,023h,028h,033h,026h,023h,026h	; 7d38  &"&".&#&#&#(3&#&
	defb 023h,028h,023h,026h,033h,026h,023h,0ffh,028h,022h,008h,028h,022h,0ffh,036h,022h	; 7d48  #(#&3&#.(".(".6"
	defb 026h,032h,026h,031h,026h,032h,0ffh,026h,022h,026h,022h,028h,032h,026h,022h,028h	; 7d58  &2&1&2.&"&"(2&"(
	defb 023h,026h,025h,026h,025h,028h,035h,026h,025h,028h,035h,026h,027h,026h,027h,028h	; 7d68  #&%&%(5&%(5&'&'(
	defb 037h,026h,027h,028h,037h,026h,029h,026h,029h,028h,039h,026h,029h,028h,039h,0ffh	; 7d78  7&'(7&)&)(9&)(9.
	defb 026h,022h,026h,022h,036h,025h,026h,026h,0ffh,036h,037h,026h,027h,026h,027h,026h	; 7d88  &"&"6%&&.67&'&'&
	defb 027h,026h,027h,026h,027h,0ffh,036h,039h,026h,029h,026h,029h,026h,029h,026h,029h	; 7d98  '&'&'.69&)&)&)&)
	defb 026h,029h,028h,029h,028h,031h,028h,034h,028h,039h,0ffh,036h,022h,046h,039h,046h	; 7da8  &)()(1(4(9.6"F9F
	defb 042h,046h,039h,046h,046h,046h,042h,0ffh,036h,029h,046h,039h,046h,041h,046h,039h	; 7db8  BF9FFFB.6)F9FAF9
	defb 046h,045h,046h,041h,0ffh,036h,027h,046h,037h,046h,03bh,046h,037h,046h,042h,046h	; 7dc8  FEFA.6'F7F.F7FBF
	defb 03bh,0ffh,036h,029h,046h,039h,046h,041h,046h,039h,046h,044h,046h,041h,0ffh,036h	; 7dd8  ..6)F9FAF9FDFA.6
	defb 029h,046h,039h,046h,041h,046h,037h,046h,042h,046h,03bh,0ffh,036h,02bh,046h,036h	; 7de8  )F9FAF7FBF..6+F6
	defb 046h,03bh,046h,036h,046h,043h,046h,03bh,0ffh,048h,049h,006h,048h,059h,008h,048h	; 7df8  F.F6FCF..HI.HY.H
	defb 056h,048h,059h,008h,048h,05bh,048h,057h,048h,058h,048h,059h,048h,057h,008h,048h	; 7e08  VHY.H[HWHXHYHW.H
	defb 057h,0ffh,086h,052h,088h,049h,086h,046h,085h,042h,088h,046h,086h,049h,088h,052h	; 7e18  W..R.I.F.B.F.I.R
	defb 086h,04bh,088h,046h,086h,043h,085h,03bh,088h,043h,086h,046h,088h,04bh,0ffh,048h	; 7e28  .K.F.C...C.F.K.H
	defb 049h,006h,048h,059h,008h,048h,056h,048h,057h,008h,046h,057h,008h,048h,047h,054h	; 7e38  I.HY.HVHW.FW.HGT
	defb 057h,046h,059h,008h,048h,059h,048h,057h,048h,056h,048h,054h,048h,052h,0ffh,048h	; 7e48  WFY.HYHWHVHTHR.H
	defb 057h,006h,048h,057h,048h,057h,008h,048h,057h,008h,048h,057h,008h,048h,057h,048h	; 7e58  W.HWHW.HW.HW.HWH
	defb 052h,048h,04bh,048h,047h,048h,042h,048h,03bh,048h,052h,048h,052h,008h,048h,052h	; 7e68  RHKHGHBH.HRHR.HR
	defb 048h,052h,008h,048h,053h,008h,048h,054h,008h,048h,054h,008h,054h,059h,0ffh,048h	; 7e78  HR.HS.HT.HT.TY.H
	defb 049h,006h,048h,052h,048h,056h,008h,048h,059h,008h,046h,062h,048h,059h,008h,048h	; 7e88  I.HRHV.HY.FbHY.H
	defb 052h,008h,048h,052h,008h,048h,054h,048h,053h,048h,054h,008h,048h,057h,048h,056h	; 7e98  R.HR.HTHSHT.HWHV
	defb 048h,057h,008h,048h,059h,008h,048h,051h,048h,054h,048h,059h,048h,051h,048h,054h	; 7ea8  HW.HY.HQHTHYHQHT
	defb 048h,059h,0ffh,048h,052h,048h,049h,048h,047h,048h,049h,0ffh,048h,052h,002h,048h	; 7eb8  HY.HRHIHGHI.HR.H
	defb 052h,048h,053h,048h,059h,048h,056h,002h,048h,056h,048h,054h,048h,053h,048h,054h	; 7ec8  RHSHYHV.HVHTHSHT
	defb 008h,048h,047h,046h,04bh,048h,052h,048h,052h,008h,048h,04bh,048h,04bh,048h,050h	; 7ed8  .HGFKHRHR.HKHKHP
	defb 048h,051h,0ffh,048h,042h,048h,03bh,048h,042h,048h,057h,048h,057h,048h,057h,048h	; 7ee8  HQ.HBH.HBHWHWHWH
	defb 042h,048h,03bh,048h,042h,048h,057h,048h,057h,048h,057h,048h,04bh,008h,054h,04bh	; 7ef8  BH.HBHWHWHWHK.TK
	defb 048h,04bh,008h,054h,04bh,0ffh,088h,052h,088h,054h,088h,056h,088h,054h,088h,052h	; 7f08  HK.TK..R.T.V.T.R
	defb 088h,049h,0ffh,088h,039h,088h,03bh,088h,041h,088h,042h,088h,044h,088h,046h,088h	; 7f18  .I..9...A.B.D.F.
	defb 047h,088h,046h,088h,042h,088h,039h,088h,037h,088h,036h,0ffh,046h,054h,048h,058h	; 7f28  G.F.B.9.7.6.FTHX
	defb 046h,05bh,048h,058h,046h,054h,048h,04bh,048h,054h,048h,058h,048h,05bh,0ffh,088h	; 7f38  F[HXFTHKHTHXH[..
	defb 055h,088h,052h,088h,04ah,0ffh,088h,047h,088h,050h,088h,047h,088h,044h,088h,047h	; 7f48  U.R.J..G.P.G.D.G
	defb 088h,050h,0ffh,088h,042h,008h,088h,042h,085h,046h,085h,047h,085h,048h,088h,049h	; 7f58  .P..B..B.F.G.H.I
	defb 008h,088h,049h,085h,047h,085h,046h,085h,044h,0ffh,048h,052h,008h,048h,046h,008h	; 7f68  ..I.G.F.D.HR.HF.
	defb 048h,052h,008h,048h,046h,008h,048h,051h,048h,050h,048h,049h,008h,048h,049h,048h	; 7f78  HR.HF.HQHPHI.HIH
	defb 048h,048h,049h,008h,048h,046h,048h,045h,048h,046h,008h,048h,042h,048h,041h,048h	; 7f88  HHI.HFHEHF.HBHAH
	defb 042h,008h,048h,039h,048h,041h,048h,045h,048h,049h,004h,0ffh,088h,052h,088h,04ah	; 7f98  B.H9HAHEHI...R.J
	defb 088h,045h,088h,04ah,0ffh,048h,054h,008h,048h,054h,008h,048h,051h,048h,050h,046h	; 7fa8  .E.J.HT.HT.HQHPF
	defb 051h,048h,054h,008h,0ffh,004h,048h,046h,008h,048h,042h,008h,0ffh,004h,048h,041h	; 7fb8  QHT...HF.HB...HA
	defb 008h,048h,041h,008h,004h,048h,044h,008h,048h,041h,008h,0ffh,004h,048h,042h,008h	; 7fc8  .HA..HD.HA...HB.
	defb 048h,03bh,008h,0ffh,046h,047h,006h,048h,057h,006h,048h,056h,048h,054h,008h,048h	; 7fd8  H...FG.HW.HVHT.H
	defb 052h,008h,048h,051h,008h,0ffh,004h,048h,044h,008h,048h,041h,008h,0ffh,048h,050h	; 7fe8  R.HQ...HD.HA..HP
	defb 008h,048h,049h,008h,048h,050h,008h,048h	; 7ff8  .HI.HP.H
