; ==========================================================================
; QUINPL - disquete MSX2+ - musica_psg_8
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a400


; ======================================================================
; CODIGO 0xa400..0xadbd  (2493 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== El motor del PSG =====
; ----------------------------------------------------------------------
fm_efecto:		; El efecto pedido (0xBDD0) pasa a sonar (0xBDD1) y empieza (b14:6533) [b14:60D7]
	ld a,(0bdd0h)		;a400   ; 0xBDD0 efecto pedido
	and a			;a403
	jr z,fm		;a404
fm_musica_nueva:		; La pedida pasa a sonar y empieza (b14:6478) [b14:60CA]
	ld a,(0bdd0h)		;a406   ; 0xBDD2 musica pedida
psg_musica_empieza:		; Pasa a sonar y empieza [b14:6679]
	ld (0bdd1h),a		;a409   ; 0xBDD3 musica sonando
	xor a			;a40c
	ld (0bdd0h),a		;a40d   ; 0xBDD2 musica pedida
	call L_AD31		;a410   ; fm_empieza_musica: Empieza la musica 0xBDD3
fm:		; Un cuadro con MSX-MUSIC: la musica pedida (si es mas importante que la que suena), el efecto pedido y los seis canales FM de 0xBE20 (48 bytes) y la bateria [b14:60B5]
	ld a,(0bdd2h)		;a413   ; 0xBDD2 pedida contra 0xBDD3 sonando: gana el numero mas alto
	and a			;a416
	jr z,psg_pistas		;a417
	ld a,(0bdd3h)		;a419   ; 0xBDD3 musica sonando
	and a			;a41c
	jr z,L_A428		;a41d
	ld b,a			;a41f
	ld a,(0bdd2h)		;a420   ; 0xBDD2 musica pedida
	cp b			;a423
	jr c,L_A42B		;a424
	jr psg_pistas		;a426
L_A428:
	ld a,(0bdd2h)		;a428   ; 0xBDD2 musica pedida
L_A42B:
	ld (0bdd3h),a		;a42b   ; 0xBDD3 musica sonando
	xor a			;a42e
	ld (0bdd2h),a		;a42f   ; 0xBDD2 musica pedida
	call psg_empieza_musica		;a432
psg_pistas:		; Las tres pistas: leer (b14:6B73) y la envolvente del tono (0xA8B8) [b14:6683]
	di			;a435
	ld iy,0be20h		;a436   ; 0xBE20 canal A: estado
	call fm_pista		;a43a   ; psg_pista: Si toca
	call envolvente		;a43d   ; envolvente: La envolvente de tono del canal IY
	ld iy,0be40h		;a440   ; 0xBE40 canal B: estado
	call fm_pista		;a444   ; psg_pista: Si toca
	call envolvente		;a447   ; envolvente: La envolvente de tono del canal IY
	ld iy,0be60h		;a44a   ; 0xBE60 canal C: estado
	call fm_pista		;a44e   ; psg_pista: Si toca
	call envolvente		;a451   ; envolvente: La envolvente de tono del canal IY
	ld iy,0be80h		;a454   ; 0xBE80 efecto: estado
	call psg_efecto_pista		;a458   ; psg_efecto_pista: La pista del canal de efectos
	ld a,(0be1dh)		;a45b   ; 0xBE1D tipo de fundido
	and a			;a45e
	jr nz,psg_fundido		;a45f
	ld (0be1ch),a		;a461   ; 0xBE1C fundido: lo que se resta
	jr eco		;a464
psg_fundido:		; El fundido de salida segun 0xBE1D (1: lento 0x20, 2: 0x80 cuadros por paso; 8: 0x0A) [b14:66B4]
	ld b,020h		;a466   ; fundido 1: un paso cada 0x20 cuadros
	cp 001h		;a468
	jr z,fundido_lento		;a46a
	cp 002h		;a46c   ; fundido 2: cada 0x80
	jr nz,fundido_otro		;a46e
	ld b,080h		;a470
fundido_lento:		; Un paso del fundido cada B cuadros: 0xBE1C (lo que se baja el volumen) [b14:66C0]
	ld a,(0be1eh)		;a472   ; 0xBE1E fundido: cuadros
	inc a			;a475
	ld (0be1eh),a		;a476   ; 0xBE1E fundido: cuadros
	cp b			;a479
	jr c,eco		;a47a
	xor a			;a47c
	ld (0be1eh),a		;a47d   ; 0xBE1E fundido: cuadros
	ld a,(0be1ch)		;a480   ; 0xBE1C fundido: lo que se resta
	inc a			;a483
	cp 00ch		;a484
	jr c,fundido_pon		;a486
	call psg_calla		;a488   ; psg_calla: Todo callado
	jr eco		;a48b
fundido_pon:		; Guarda [b14:66DB]
	ld (0be1ch),a		;a48d   ; 0xBE1C fundido: lo que se resta
	jr eco		;a490
fundido_otro:		; Otro fundido [b14:66E0]
	ld b,00ah		;a492
	cp 008h		;a494
	jr z,fundido_cuenta		;a496
	ld b,020h		;a498
fundido_cuenta:		; Cuenta [b14:66E8]
	ld a,(0be1eh)		;a49a   ; 0xBE1E fundido: cuadros
	inc a			;a49d
	ld (0be1eh),a		;a49e   ; 0xBE1E fundido: cuadros
	cp b			;a4a1
	jr c,fundido_volumen		;a4a2
	xor a			;a4a4
	ld (0be1eh),a		;a4a5   ; 0xBE1E fundido: cuadros
	ld a,(0be1fh)		;a4a8   ; 0xBE1F fundido: pasos
	cp 003h		;a4ab
	jr nc,L_A4B1		;a4ad
	ld a,003h		;a4af
L_A4B1:
	inc a			;a4b1
	ld (0be1fh),a		;a4b2
fundido_volumen:		; 0xBE1C = 15 - pasos; a 0, se calla [b14:6703]
	ld a,(0be1fh)		;a4b5   ; 0xBE1F fundido: pasos
	ld b,a			;a4b8
	ld a,00fh		;a4b9
	sub b			;a4bb
	ld (0be1ch),a		;a4bc   ; 0xBE1C fundido: lo que se resta
	and a			;a4bf
	jr nz,eco		;a4c0
	ld (0be1ch),a		;a4c2   ; 0xBE1C fundido: lo que se resta
	ld (0be1dh),a		;a4c5   ; 0xBE1D tipo de fundido
	ld (0be1eh),a		;a4c8   ; 0xBE1E fundido: cuadros
	ld (0be1fh),a		;a4cb   ; 0xBE1F fundido: pasos
	jr eco		;a4ce
eco:		; El eco: 0xBE39 cuenta la posicion en el bufer de 0xBF00; los canales B y C repiten al A unos cuadros mas tarde (0xBE59, 0xFD9A) [b14:671E]
	ld a,(0be3dh)		;a4d0   ; 0xBE3D eco: lento
	and a			;a4d3
	jr z,eco_paso		;a4d4
	ld hl,0be39h		;a4d6   ; 0xBE39 eco: posicion
	inc (hl)			;a4d9
	ld a,(hl)			;a4da
	cp 00ch		;a4db
	jr nz,psg_canal_a		;a4dd
	xor a			;a4df
	ld (hl),a			;a4e0
	jr psg_canal_a		;a4e1
eco_paso:		; Posicion del eco, de 0 a 7 [b14:6731]
	ld hl,0be39h		;a4e3   ; 0xBE39 eco: posicion
	inc (hl)			;a4e6
	ld a,(hl)			;a4e7
	cp 008h		;a4e8
	jr nz,eco_b		;a4ea
	xor a			;a4ec
	ld (hl),a			;a4ed
eco_b:		; Retraso del canal B: 2 cuadros [b14:673C]
	sub 002h		;a4ee
	cp 0f0h		;a4f0
	jr c,eco_b_pon		;a4f2
	add a,008h		;a4f4
eco_b_pon:		; Guarda [b14:6744]
	ld (0be59h),a		;a4f6   ; 0xBE59 eco: retraso del B
	ld a,(0be39h)		;a4f9   ; 0xBE39 eco: posicion
	sub 004h		;a4fc
	cp 0f0h		;a4fe
	jr c,L_A504		;a500
	add a,008h		;a502
L_A504:
	ld (0be79h),a		;a504
psg_canal_a:		; El canal A: tono, volumen y mezclador (0xEE04-0xBE06) segun su estado [b14:6755]
	ld a,(0be20h)		;a507   ; 0xBE20 canal A: estado
	and a			;a50a
	jr nz,psg_canal_a_nota		;a50b
	ld (0be04h),a		;a50d   ; 0xEE04 canal A: volumen
	jr psg_canal_b		;a510
psg_canal_a_nota:		; Al empezar nota: volumen y frecuencia [b14:6760]
	cp 002h		;a512
	jr nz,L_A553		;a514
	inc a			;a516
	ld (0be20h),a		;a517   ; 0xBE20 canal A: estado
	ld a,(0be2fh)		;a51a   ; 0xBE2F canal A: volumen
	ld (0be04h),a		;a51d   ; 0xEE04 canal A: volumen
	ld a,(0be26h)		;a520   ; 0xBE26 canal A: frecuencia (baja)
	ld (0be05h),a		;a523   ; 0xBE05 canal A: frecuencia (alta)
	ld a,(0be27h)		;a526   ; 0xBE27 canal A: frecuencia (alta)
	cp 00fh		;a529
	jr nz,psg_canal_a_ruido		;a52b
	ld a,(0be26h)		;a52d   ; 0xBE26 canal A: frecuencia (baja)
	ld (0be16h),a		;a530   ; 0xBE16 frecuencia del ruido
	ld a,(0bc01h)		;a533   ; 0xBC01 R#7 del PSG (copia)
	res 3,a		;a536
	set 0,a		;a538
	jr psg_canal_a_mezcla		;a53a
psg_canal_a_ruido:		; Ruido o tono en el mezclador (0xBC01, el R#7 que se manda) [b14:678A]
	ld (0be06h),a		;a53c   ; 0xBE06 canal A: frecuencia (baja)
	ld a,(0bc01h)		;a53f   ; 0xBC01 R#7 del PSG (copia)
	set 3,a		;a542
	res 0,a		;a544
psg_canal_a_mezcla:		; Guarda el mezclador y marca el cambio (0xBE17) [b14:6794]
	ld (0bc01h),a		;a546   ; 0xBC01 R#7 del PSG (copia)
	ld a,0ffh		;a549
	ld (0be0dh),a		;a54b   ; 0xEE0D canal A: volumen escrito (0xFF: reescribir)
	ld (0be17h),a		;a54e   ; 0xBE17 el mezclador cambio
	jr psg_canal_b		;a551
L_A553:
	ld a,(0be2fh)		;a553
	ld (0be04h),a		;a556
psg_canal_b:		; El canal B: el efecto (0xBE80) le gana a la musica (0xBE40) [b14:67A7]
	ld a,(0be80h)		;a559   ; 0xBE80 efecto: estado
	and a			;a55c
	jr nz,psg_canal_b_efecto		;a55d
	ld a,(0be40h)		;a55f   ; 0xBE40 canal B: estado
	and a			;a562
	jr nz,psg_canal_b_musica		;a563
	xor a			;a565
	ld (0be07h),a		;a566   ; 0xBE07 canal B: volumen
	jp L_A5FB		;a569   ; psg_canal_c: El canal C
psg_canal_b_musica:		; La musica [b14:67BA]
	ld a,(0be15h)		;a56c   ; 0xBE15 el efecto acabo
	and a			;a56f
	jr z,psg_canal_b_estado		;a570
	xor a			;a572
	ld (0be15h),a		;a573   ; 0xBE15 el efecto acabo
	ld a,(0be40h)		;a576   ; 0xBE40 canal B: estado
	cp 002h		;a579
	jr z,L_A586		;a57b
	jr psg_canal_b_pon		;a57d
psg_canal_b_estado:		; Estado [b14:67CD]
	ld a,(0be40h)		;a57f   ; 0xBE40 canal B: estado
	cp 002h		;a582
	jr nz,psg_canal_b_sigue		;a584
L_A586:
	inc a			;a586
	ld (0be40h),a		;a587
psg_canal_b_pon:		; Volumen y frecuencia [b14:67D8]
	ld a,(0be4fh)		;a58a   ; 0xBE4F canal B: volumen
	ld (0be07h),a		;a58d   ; 0xBE07 canal B: volumen
	ld a,(0be46h)		;a590   ; 0xBE46 canal B: frecuencia (baja)
	ld (0be08h),a		;a593   ; 0xBE08 canal B: frecuencia (alta)
	ld a,(0be47h)		;a596   ; 0xBE47 canal B: frecuencia (alta)
	cp 00fh		;a599
	jr nz,psg_canal_b_ruido		;a59b
	ld a,(0be46h)		;a59d   ; 0xBE46 canal B: frecuencia (baja)
	ld (0be16h),a		;a5a0   ; 0xBE16 frecuencia del ruido
	ld a,(0bc01h)		;a5a3   ; 0xBC01 R#7 del PSG (copia)
	res 4,a		;a5a6
	set 1,a		;a5a8
	jr psg_canal_b_mezcla		;a5aa
psg_canal_b_ruido:		; Mezclador [b14:67FA]
	ld (0be09h),a		;a5ac   ; 0xBE09 canal B: frecuencia (baja)
	ld a,(0bc01h)		;a5af   ; 0xBC01 R#7 del PSG (copia)
	set 4,a		;a5b2
	res 1,a		;a5b4
psg_canal_b_mezcla:		; Guarda [b14:6804]
	ld (0bc01h),a		;a5b6   ; 0xBC01 R#7 del PSG (copia)
	ld a,0ffh		;a5b9
	ld (0be0eh),a		;a5bb   ; 0xBE0E canal B: volumen escrito
	ld (0be17h),a		;a5be   ; 0xBE17 el mezclador cambio
	jr L_A5FB		;a5c1
psg_canal_b_sigue:		; Solo el volumen [b14:6811]
	ld a,(0be4fh)		;a5c3   ; 0xBE4F canal B: volumen
	ld (0be07h),a		;a5c6   ; 0xBE07 canal B: volumen
	jr L_A5FB		;a5c9
psg_canal_b_efecto:		; El efecto en el canal B [b14:6819]
	cp 002h		;a5cb
	jr nz,L_A5F5		;a5cd
	inc a			;a5cf
	ld (0be80h),a		;a5d0   ; 0xBE80 efecto: estado
	ld a,(0be8fh)		;a5d3   ; 0xBE8F efecto: volumen
	ld (0be07h),a		;a5d6   ; 0xBE07 canal B: volumen
	ld a,(0be86h)		;a5d9   ; 0xBE86 efecto: frecuencia (baja)
	ld (0be08h),a		;a5dc   ; 0xBE08 canal B: frecuencia (alta)
	ld a,(0be87h)		;a5df   ; 0xBE87 efecto: frecuencia (alta)
	cp 00fh		;a5e2
	jr nz,psg_canal_b_ruido		;a5e4
	ld a,(0be86h)		;a5e6   ; 0xBE86 efecto: frecuencia (baja)
	ld (0be16h),a		;a5e9   ; 0xBE16 frecuencia del ruido
	ld a,(0bc01h)		;a5ec   ; 0xBC01 R#7 del PSG (copia)
	res 4,a		;a5ef
	set 1,a		;a5f1
	jr psg_canal_b_mezcla		;a5f3
L_A5F5:
	ld a,(0be8fh)		;a5f5
	ld (0be07h),a		;a5f8
L_A5FB:
	ld a,(0be60h)		;a5fb
	and a			;a5fe
	jr nz,psg_canal_c_nota		;a5ff
	ld (0be0ah),a		;a601
	jr psg_escribe_a		;a604
psg_canal_c_nota:		; Nota nueva [b14:6854]
	cp 002h		;a606
	jr nz,L_A647		;a608
	inc a			;a60a
	ld (0be60h),a		;a60b   ; 0xBE60 canal C: estado
	ld a,(0be6fh)		;a60e   ; 0xBE6F canal C: volumen
	ld (0be0ah),a		;a611   ; 0xEE0A canal C: volumen
	ld a,(0be66h)		;a614   ; 0xBE66 canal C: frecuencia (baja)
	ld (0be0bh),a		;a617   ; 0xBE0B canal C: frecuencia (alta)
	ld a,(0be67h)		;a61a   ; 0xBE67 canal C: frecuencia (alta)
	cp 00fh		;a61d
	jr nz,psg_canal_c_ruido		;a61f
	ld a,(0be66h)		;a621   ; 0xBE66 canal C: frecuencia (baja)
	ld (0be16h),a		;a624   ; 0xBE16 frecuencia del ruido
	ld a,(0bc01h)		;a627   ; 0xBC01 R#7 del PSG (copia)
	res 5,a		;a62a
	set 2,a		;a62c
	jr L_A63A		;a62e
psg_canal_c_ruido:		; Mezclador [b14:687E]
	ld (0be0ch),a		;a630   ; 0xBE0C canal C: frecuencia (baja)
	ld a,(0bc01h)		;a633   ; 0xBC01 R#7 del PSG (copia)
	set 5,a		;a636
	res 2,a		;a638
L_A63A:
	ld (0bc01h),a		;a63a
	ld a,0ffh		;a63d
	ld (0be0fh),a		;a63f
	ld (0be17h),a		;a642
	jr psg_escribe_a		;a645
L_A647:
	ld a,(0be6fh)		;a647
	ld (0be0ah),a		;a64a
psg_escribe_a:		; Al PSG el canal A: frecuencia (con el vibrato, 0xA678), volumen menos el fundido, y al bufer del eco [b14:689B]
	ld iy,0be20h		;a64d   ; 0xBE20 canal A: estado
	ld a,(0be0dh)		;a651   ; 0xEE0D canal A: volumen escrito (0xFF: reescribir)
	cp 0ffh		;a654
	jr z,psg_a_sin_cambio		;a656
	call vibrato_a		;a658   ; vibrato_a: Frecuencia - el vibrato
	ld a,(0be0dh)		;a65b   ; 0xEE0D canal A: volumen escrito (0xFF: reescribir)
	ld b,a			;a65e
	ld a,(0be04h)		;a65f   ; 0xEE04 canal A: volumen
	cp b			;a662
	jp nz,volumen_a		;a663   ; volumen_a: R#8 = volumen - fundido
	ld a,(iy+013h)		;a666   ; +0x13 vibrato
	and a			;a669
	jp nz,eco_guarda		;a66a   ; eco_guarda: Si hay eco
	ld a,(0be06h)		;a66d   ; 0xBE06 canal A: frecuencia (baja)
	ld l,a			;a670
	ld a,(0be05h)		;a671   ; 0xBE05 canal A: frecuencia (alta)
	ld h,a			;a674
	jp eco_guarda		;a675   ; eco_guarda: Si hay eco
vibrato_a:		; Frecuencia - el vibrato (+0x1A, +0x1B); A = 1 si lo hay [b14:68C6]
	ld a,(iy+013h)		;a678   ; +0x13 vibrato
	and a			;a67b
	ret z			;a67c
	ld a,(0be06h)		;a67d   ; 0xBE06 canal A: frecuencia (baja)
	ld l,a			;a680
	ld a,(0be05h)		;a681   ; 0xBE05 canal A: frecuencia (alta)
	ld h,a			;a684
	ld e,(iy+01ah)		;a685   ; +0x1A vibrato (bajo)
	ld d,(iy+01bh)		;a688   ; +0x1B vibrato (alto)
	ld a,(iy+01ch)		;a68b
	and a			;a68e
	jr nz,vibrato_resta		;a68f
	add hl,de			;a691
	jr vibrato_guarda		;a692
vibrato_resta:		; Resta sin bajar de 0 [b14:68E2]
	xor a			;a694
	sbc hl,de		;a695
	jr nc,vibrato_guarda		;a697
	ld hl,00000h		;a699
vibrato_guarda:		; Si no es fijo (+0x12), se queda [b14:68EA]
	ld a,(iy+012h)		;a69c   ; +0x12 vibrato fijo
	and a			;a69f
	jr z,frecuencia_a		;a6a0
	ld a,h			;a6a2
	ld (0be05h),a		;a6a3   ; 0xBE05 canal A: frecuencia (alta)
	ld a,l			;a6a6
	ld (0be06h),a		;a6a7   ; 0xBE06 canal A: frecuencia (baja)
frecuencia_a:		; R#1 y R#0 [b14:68F8]
	ld a,h			;a6aa
	ld b,001h		;a6ab
	call psg_escribe		;a6ad   ; psg_escribe: Registro B = A
	ld a,l			;a6b0
	ld b,000h		;a6b1
	call psg_escribe		;a6b3   ; psg_escribe: Registro B = A
	ld a,001h		;a6b6
	ret			;a6b8
psg_a_sin_cambio:		; Sin cambio de nota: solo si hay vibrato [b14:6907]
	call vibrato_a		;a6b9   ; vibrato_a: Frecuencia - el vibrato
	and a			;a6bc
	jr nz,volumen_a		;a6bd
	ld a,(0be05h)		;a6bf   ; 0xBE05 canal A: frecuencia (alta)
	ld h,a			;a6c2
	ld b,001h		;a6c3
	call psg_escribe		;a6c5   ; psg_escribe: Registro B = A
	ld a,(0be06h)		;a6c8   ; 0xBE06 canal A: frecuencia (baja)
	ld l,a			;a6cb
	ld b,000h		;a6cc
	call psg_escribe		;a6ce   ; psg_escribe: Registro B = A
volumen_a:		; R#8 = volumen - fundido [b14:691F]
	ld a,(0be1ch)		;a6d1   ; 0xBE1C fundido: lo que se resta
	ld b,a			;a6d4
	ld a,(0be04h)		;a6d5   ; 0xEE04 canal A: volumen
	ld (0be0dh),a		;a6d8   ; 0xEE0D canal A: volumen escrito (0xFF: reescribir)
	sub b			;a6db
	jr nc,volumen_a_pon		;a6dc
	xor a			;a6de
volumen_a_pon:		; Escribe [b14:692D]
	ld b,008h		;a6df
	ld e,a			;a6e1
	call psg_volumen		;a6e2   ; psg_volumen: Registro B
eco_guarda:		; Si hay eco (+0x1F), guarda volumen y frecuencia en el bufer (0xBF00 + 2 * posicion) [b14:6933]
	ld a,(iy+01fh)		;a6e5   ; +0x1F retraso del eco
	and a			;a6e8
	jp z,psg_escribe_b		;a6e9   ; psg_escribe_b: El canal B
	ld a,(iy+01eh)		;a6ec   ; +0x1E posicion del eco
	add a,a			;a6ef
	ld de,0bf00h		;a6f0   ; 0xBF00 bufer del eco
	add a,e			;a6f3
	ld e,a			;a6f4
	ld a,(iy+01dh)		;a6f5   ; +0x1D eco en este canal
	and a			;a6f8
	jr z,eco_volumen		;a6f9
	ld a,(0be04h)		;a6fb   ; 0xEE04 canal A: volumen
	jr eco_escribe		;a6fe
eco_volumen:		; El volumen del eco, 2 menos [b14:694E]
	ld a,(0be04h)		;a700   ; 0xEE04 canal A: volumen
	sub 002h		;a703
	jr nc,eco_escribe		;a705
	xor a			;a707
eco_escribe:		; Volumen * 16 + frecuencia alta, y la baja [b14:6956]
	rlc a		;a708
	rlc a		;a70a
	rlc a		;a70c
	rlc a		;a70e
	add a,h			;a710
	ld (de),a			;a711
	inc de			;a712
	ld a,l			;a713
	ld (de),a			;a714
	inc (iy+01eh)		;a715   ; +0x1E posicion del eco
psg_escribe_b:		; El canal B: o el efecto, o el eco del A (+0x1D), o su musica [b14:6966]
	ld a,(0be80h)		;a718   ; 0xBE80 efecto: estado
	and a			;a71b
	jp nz,psg_escribe_b_musica		;a71c   ; psg_escribe_b_musica: La musica del canal B
	ld a,(iy+01dh)		;a71f   ; +0x1D eco en este canal
	and a			;a722
	jp z,eco_b_lee		;a723   ; eco_b_lee: El eco del A con el retraso de 0xBE59
	ld a,(iy+01eh)		;a726   ; +0x1E posicion del eco
	sub 004h		;a729
	jr eco_lee		;a72b
eco_b_lee:		; El eco del A con el retraso de 0xBE59 [b14:697B]
	ld a,(iy+01fh)		;a72d   ; +0x1F retraso del eco
	and a			;a730
	jp z,psg_escribe_b_musica		;a731   ; psg_escribe_b_musica: La musica del canal B
	ld b,a			;a734
	ld a,(iy+01eh)		;a735   ; +0x1E posicion del eco
	sub b			;a738
eco_lee:		; Lee el bufer: volumen / 2 y la frecuencia [b14:6987]
	ld hl,0bf00h		;a739   ; 0xBF00 bufer del eco
	add a,a			;a73c   ; x2: palabras
	add a,l			;a73d   ; HL + A
	ld l,a			;a73e
	ld a,(hl)			;a73f
	srl a		;a740   ; /2
	srl a		;a742   ; /4
	srl a		;a744   ; /8
	srl a		;a746
	ld (0be07h),a		;a748   ; 0xBE07 canal B: volumen
	ld a,(hl)			;a74b
	and 00fh		;a74c
	ld (0be08h),a		;a74e   ; 0xBE08 canal B: frecuencia (alta)
	inc hl			;a751
	ld a,(hl)			;a752
	ld (0be09h),a		;a753   ; 0xBE09 canal B: frecuencia (baja)
	jp frecuencia_b_pon		;a756   ; frecuencia_b_pon: La de antes
psg_escribe_b_musica:		; La musica del canal B [b14:69A7]
	ld iy,0be40h		;a759   ; 0xBE40 canal B: estado
	ld a,(0be0eh)		;a75d   ; 0xBE0E canal B: volumen escrito
	cp 0ffh		;a760
	jr z,psg_b_sin_cambio		;a762
	call vibrato_b		;a764   ; vibrato_b: Vibrato del B
	ld a,(0be0eh)		;a767   ; 0xBE0E canal B: volumen escrito
	ld b,a			;a76a
	ld a,(0be07h)		;a76b   ; 0xBE07 canal B: volumen
	cp b			;a76e
	jr z,eco_c		;a76f
	jr L_A7C5		;a771
vibrato_b:		; Vibrato del B [b14:69C1]
	ld a,(iy+013h)		;a773   ; +0x13 vibrato
	and a			;a776
	ret z			;a777
	ld a,(0be09h)		;a778   ; 0xBE09 canal B: frecuencia (baja)
	ld l,a			;a77b
	ld a,(0be08h)		;a77c   ; 0xBE08 canal B: frecuencia (alta)
	ld h,a			;a77f
	ld e,(iy+01ah)		;a780   ; +0x1A vibrato (bajo)
	ld d,(iy+01bh)		;a783   ; +0x1B vibrato (alto)
	ld a,(iy+01ch)		;a786
	and a			;a789
	jr nz,L_A78F		;a78a
	add hl,de			;a78c
	jr vibrato_b_guarda		;a78d
L_A78F:
	xor a			;a78f
	sbc hl,de		;a790
vibrato_b_guarda:		; Guarda [b14:69E0]
	ld a,(iy+012h)		;a792   ; +0x12 vibrato fijo
	and a			;a795
	jr nz,frecuencia_b		;a796
	ld a,h			;a798
	ld (0be08h),a		;a799   ; 0xBE08 canal B: frecuencia (alta)
	ld a,l			;a79c
	ld (0be09h),a		;a79d   ; 0xBE09 canal B: frecuencia (baja)
frecuencia_b:		; R#3 y R#2 [b14:69EE]
	ld a,h			;a7a0
	ld b,003h		;a7a1
	call psg_escribe		;a7a3   ; psg_escribe: Registro B = A
	ld a,l			;a7a6
	ld b,002h		;a7a7
	call psg_escribe		;a7a9   ; psg_escribe: Registro B = A
	ld a,001h		;a7ac
	ret			;a7ae
psg_b_sin_cambio:		; Sin cambio [b14:69FD]
	call vibrato_b		;a7af   ; vibrato_b: Vibrato del B
	and a			;a7b2
	jr nz,L_A7C5		;a7b3
frecuencia_b_pon:		; La de antes [b14:6A03]
	ld a,(0be08h)		;a7b5   ; 0xBE08 canal B: frecuencia (alta)
	ld b,003h		;a7b8
	call psg_escribe		;a7ba   ; psg_escribe: Registro B = A
	ld a,(0be09h)		;a7bd   ; 0xBE09 canal B: frecuencia (baja)
	ld b,002h		;a7c0
	call psg_escribe		;a7c2   ; psg_escribe: Registro B = A
L_A7C5:
	ld a,(0be1ch)		;a7c5   ; el canal B: volumen - el fundido (como b14:6A13)
	ld b,a			;a7c8
	ld a,(0be07h)		;a7c9
	ld (0be0eh),a		;a7cc   ; lo escrito
	sub b			;a7cf
	jr nc,volumen_b_pon		;a7d0
	xor a			;a7d2   ; sin bajar de 0
volumen_b_pon:		; Escribe [b14:6A21]
	ld b,009h		;a7d3
	ld e,a			;a7d5
	call psg_volumen		;a7d6   ; psg_volumen: Registro B
eco_c:		; El eco en el canal C [b14:6A27]
	ld iy,0be20h		;a7d9   ; 0xBE20 canal A: estado
	ld a,(iy+01dh)		;a7dd   ; +0x1D eco en este canal
	and a			;a7e0
	jp z,L_A80D		;a7e1   ; psg_escribe_c: El canal C
	ld a,(iy+01eh)		;a7e4   ; +0x1E posicion del eco
	sub 008h		;a7e7
	ld hl,0bf00h		;a7e9   ; 0xBF00 bufer del eco
	add a,a			;a7ec   ; x2: palabras
	add a,l			;a7ed   ; HL + A
	ld l,a			;a7ee
	ld a,(hl)			;a7ef
	srl a		;a7f0   ; /2
	srl a		;a7f2   ; /4
	srl a		;a7f4   ; /8
	srl a		;a7f6
	ld (0be0ah),a		;a7f8   ; 0xEE0A canal C: volumen
	ld a,(hl)			;a7fb
	and 00fh		;a7fc
	ld (0be0bh),a		;a7fe   ; 0xBE0B canal C: frecuencia (alta)
	inc hl			;a801
	ld a,(hl)			;a802
	ld (0be0ch),a		;a803   ; 0xBE0C canal C: frecuencia (baja)
	ld iy,0be60h		;a806   ; 0xBE60 canal C: estado
	jp frecuencia_c_pon		;a80a   ; frecuencia_c_pon: La de antes
L_A80D:
	ld iy,0be60h		;a80d   ; el canal C (como b14:6A5B)
	ld a,(0be0fh)		;a811   ; 0xFF: reescribir
	cp 0ffh		;a814
	jr z,L_A863		;a816
	call L_A827		;a818   ; vibrato del C
	ld a,(0be0fh)		;a81b
	ld b,a			;a81e
	ld a,(0be0ah)		;a81f
	cp b			;a822
	jr z,psg_ruido		;a823
	jr L_A879		;a825
L_A827:
	ld a,(iy+013h)		;a827   ; sin vibrato, nada (como b14:6A75)
	and a			;a82a
	ret z			;a82b
	ld a,(0be0ch)		;a82c   ; la frecuencia del canal C
	ld l,a			;a82f
	ld a,(0be0bh)		;a830
	ld h,a			;a833
	ld e,(iy+01ah)		;a834   ; menos el vibrato
	ld d,(iy+01bh)		;a837   ; +0x1B vibrato (alto)
	ld a,(iy+01ch)		;a83a
	and a			;a83d
	jr nz,L_A843		;a83e
	add hl,de			;a840
	jr vibrato_c_guarda		;a841
L_A843:
	xor a			;a843
	sbc hl,de		;a844
vibrato_c_guarda:		; Guarda [b14:6A94]
	ld a,(iy+013h)		;a846   ; +0x13 vibrato
	and a			;a849
	jr nz,frecuencia_c		;a84a
	ld a,h			;a84c
	ld (0be0bh),a		;a84d   ; 0xBE0B canal C: frecuencia (alta)
	ld a,l			;a850
	ld (0be0ch),a		;a851   ; 0xBE0C canal C: frecuencia (baja)
frecuencia_c:		; R#5 y R#4 [b14:6AA2]
	ld a,h			;a854
	ld b,005h		;a855
	call psg_escribe		;a857   ; psg_escribe: Registro B = A
	ld a,l			;a85a
	ld b,004h		;a85b
	call psg_escribe		;a85d   ; psg_escribe: Registro B = A
	ld a,001h		;a860
	ret			;a862
L_A863:
	call L_A827		;a863
	and a			;a866
	jr nz,L_A879		;a867
frecuencia_c_pon:		; La de antes [b14:6AB7]
	ld a,(0be0bh)		;a869   ; 0xBE0B canal C: frecuencia (alta)
	ld b,005h		;a86c
	call psg_escribe		;a86e   ; psg_escribe: Registro B = A
	ld a,(0be0ch)		;a871   ; 0xBE0C canal C: frecuencia (baja)
	ld b,004h		;a874
	call psg_escribe		;a876   ; psg_escribe: Registro B = A
L_A879:
	ld a,(0be1ch)		;a879   ; el canal C: volumen - el fundido (como b14:6AC7)
	ld b,a			;a87c
	ld a,(0be0ah)		;a87d
	ld (0be0fh),a		;a880   ; lo escrito
	sub b			;a883
	jr nc,volumen_c_pon		;a884
	xor a			;a886   ; sin bajar de 0
volumen_c_pon:		; Escribe [b14:6AD5]
	ld b,00ah		;a887
	ld e,a			;a889
	call psg_volumen		;a88a   ; psg_volumen: Registro B
psg_ruido:		; El ruido (R#6) si cambio (0xBE1A) [b14:6ADB]
	ld a,(0be1ah)		;a88d   ; 0xBE1A el ruido cambio
	and a			;a890
	jr z,psg_mezclador		;a891
	xor a			;a893
	ld (0be1ah),a		;a894   ; 0xBE1A el ruido cambio
	ld a,(0be16h)		;a897   ; 0xBE16 frecuencia del ruido
	ld b,006h		;a89a
	call psg_escribe		;a89c   ; psg_escribe: Registro B = A
psg_mezclador:		; El mezclador (R#7) si cambio (0xBE17) [b14:6AED]
	ld a,(0be17h)		;a89f   ; 0xBE17 el mezclador cambio
	and a			;a8a2
	ret z			;a8a3
	xor a			;a8a4
	ld (0be17h),a		;a8a5   ; 0xBE17 el mezclador cambio
	ld a,(0be18h)		;a8a8   ; 0xBE18 mezclador escrito
	ld b,a			;a8ab
	ld a,(0bc01h)		;a8ac   ; 0xBC01 R#7 del PSG (copia)
	cp b			;a8af
	ret z			;a8b0
	ld (0be18h),a		;a8b1   ; 0xBE18 mezclador escrito
	call psg_mezclador_pon		;a8b4   ; psg_mezclador_pon: R#7 =
	ret			;a8b7
envolvente:		; La envolvente de tono del canal IY (+0x13): cada +0x14 cuadros un paso de su tabla (0xAEE0); 0 = nada [b14:6B06]
	ld a,(iy+013h)		;a8b8   ; +0x13 vibrato
	and a			;a8bb
	jr nz,envolvente_paso		;a8bc
	ld (iy+01ah),000h		;a8be   ; +0x1A vibrato (bajo)
	ld (iy+01bh),000h		;a8c2   ; +0x1B vibrato (alto)
	ret			;a8c6
envolvente_paso:		; Paso siguiente [b14:6B15]
	dec (iy+017h)		;a8c7   ; +0x17 cuenta del vibrato
	jr nz,envolvente_tabla		;a8ca
	ld a,(iy+014h)		;a8cc   ; +0x14 velocidad del vibrato
	ld (iy+017h),a		;a8cf   ; +0x17 cuenta del vibrato
	ld a,(iy+015h)		;a8d2   ; +0x15 vibrato: paso
	ld b,a			;a8d5
	ld a,(iy+016h)		;a8d6
	ld c,a			;a8d9
	ld a,(iy+018h)		;a8da
	cp c			;a8dd
	jr nc,envolvente_tabla		;a8de
	add a,b			;a8e0
	ld (iy+018h),a		;a8e1
envolvente_tabla:		; La tabla de la envolvente [b14:6B32]
	ld hl,0aee0h		;a8e4
	ld a,(iy+01dh)		;a8e7   ; +0x1D eco en este canal
	and a			;a8ea
	jr nz,envolvente_valor		;a8eb
	ld a,(iy+013h)		;a8ed   ; +0x13 vibrato
	add a,a			;a8f0
	ld hl,0aeech		;a8f1
	add a,l			;a8f4   ; HL + A
	jr nc,L_A8F8		;a8f5
	inc h			;a8f7   ; acarreo
L_A8F8:
	ld l,a			;a8f8
	ld e,(hl)			;a8f9
	inc hl			;a8fa
	ld d,(hl)			;a8fb
	ex de,hl			;a8fc
envolvente_valor:		; El valor de este paso (nibble alto: cuanto; bajo: veces) [b14:6B4B, la rutina cambia en el disco]
	ld a,(iy+019h)		;a8fd   ; +0x19 paso de la envolvente de tono
	add a,l			;a900   ; HL + el paso
	jr nc,L_A904		;a901
	inc h			;a903   ; acarreo
L_A904:
	ld l,a			;a904
	ld a,(hl)			;a905
	ld c,a			;a906
	and 0f0h		;a907   ; nibble alto: el signo y cuanto
	ld (iy+01ch),a		;a909
	ld a,c			;a90c
	and 00fh		;a90d   ; nibble bajo: las veces que se suma
	ld b,a			;a90f
	ld hl,00000h		;a910
	and a			;a913
	jr z,envolvente_guarda		;a914   ; 0: sin cambio
	ld d,000h		;a916
	ld a,(iy+018h)		;a918   ; +0x18 la cantidad base
	ld e,a			;a91b
L_A91C:
	add hl,de			;a91c
	djnz L_A91C		;a91d
envolvente_guarda:		; En +0x1A, +0x1B [b14:6B6A]
	ld a,l			;a91f
	ld (iy+01ah),a		;a920   ; +0x1A vibrato (bajo)
	ld a,h			;a923
	ld (iy+01bh),a		;a924   ; +0x1B vibrato (alto)
	ret			;a927

; ----------------------------------------------------------------------
; ===== Leer la pista de un canal FM =====
; ===== Leer la pista de un canal del PSG =====
; ----------------------------------------------------------------------
fm_pista:		; Si toca (+0 = 1), lee la pista (+1, +2): ordenes de 0xF7 en adelante, notas y silencios [b14:6214]
	ld a,(iy+000h)		;a928   ; +0x00 estado (0 libre, 1 leer, 2 nota nueva, 3 sonando)
	and a			;a92b
	ret z			;a92c
	cp 001h		;a92d
	jp nz,psg_espera		;a92f   ; fm_duracion: Mientras suena
	ld e,(iy+001h)		;a932   ; +0x01 pista (baja)
	ld d,(iy+002h)		;a935   ; +0x02 pista (alta)
psg_orden:		; Ordenes (medidas en la cadena de `cp`): 0xFF fin, 0xFE punto de vuelta, 0xFD dos bytes de volumen, 0xFC tempo, 0xFB vibrato, 0xFA eco, 0xF9 envolvente de tono, 0xF8 fundido [b14:6B83]
	ld a,(de)			;a938   ; el byte de la pista
	cp 0ffh		;a939   ; 0xFF fin
	jp z,fm_fin		;a93b   ; psg_fin: 0xFF
	cp 0feh		;a93e   ; 0xFE punto de vuelta
	jp z,fm_vuelta		;a940   ; psg_salta: 0xFE nn nn
	cp 0fdh		;a943   ; 0xFD volumen
	jp z,fm_frase		;a945   ; psg_volumen_orden: Orden con dos bytes de volumen
	cp 0fch		;a948   ; 0xFC tempo
	jp z,fm_tempo		;a94a   ; psg_tempo: Tempo
	cp 0fbh		;a94d   ; 0xFB vibrato
	jp z,psg_vibrato		;a94f   ; psg_vibrato: Vibrato
	cp 0fah		;a952   ; 0xFA eco
	jp z,psg_eco		;a954   ; psg_eco: Eco
	cp 0f9h		;a957   ; 0xF9 envolvente de tono
	jp z,psg_envolvente_orden		;a959   ; psg_envolvente_orden: Envolvente de tono
	cp 0f8h		;a95c   ; 0xF8 fundido
	jp z,psg_fundido_orden		;a95e   ; psg_fundido_orden: El fundido
	push af			;a961   ; una nota: guarda el byte
	ld (iy+01ah),000h		;a962   ; +0x1A vibrato (bajo)
	ld (iy+01bh),000h		;a966   ; +0x1B vibrato (alto)
	ld (iy+018h),000h		;a96a
	ld a,(iy+014h)		;a96e   ; +0x14 velocidad del vibrato
	ld (iy+017h),a		;a971   ; +0x17 cuenta del vibrato
	pop af			;a974
	and 0f0h		;a975   ; nibble alto 0: silencio
	and a			;a977
	jr nz,psg_ruido_nota		;a978   ; 1: ruido
	ld (iy+004h),a		;a97a   ; +0x04 envolvente de volumen (alta)
	ld (iy+00fh),000h		;a97d   ; +0x0F volumen
	ld a,(de)			;a981
	and 00fh		;a982
	cp 00fh		;a984
	jr nz,psg_silencio		;a986
	inc de			;a988
	ld a,(de)			;a989
	jr psg_silencio_pon		;a98a
psg_silencio:		; Silencio: su duracion de la tabla del tempo (0xBE19) [b14:6BD7]
	push af			;a98c   ; guarda A
	ld hl,0ade6h		;a98d   ; la tabla de duraciones
	ld a,(0be19h)		;a990   ; 0xBE19 tempo
	add a,a			;a993   ; x2: palabras
	add a,l			;a994   ; HL + A
	ld l,a			;a995
	push de			;a996
	ld e,(hl)			;a997   ; la del tempo actual
	inc hl			;a998
	ld d,(hl)			;a999
	ex de,hl			;a99a   ; en HL
	pop de			;a99b
	pop af			;a99c
	add a,l			;a99d   ; HL + A
	jr nc,L_A9A1		;a99e
	inc h			;a9a0   ; acarreo
L_A9A1:
	ld l,a			;a9a1
	ld a,(hl)			;a9a2
psg_silencio_pon:		; Duracion y a esperar [b14:6BEE]
	ld (iy+005h),a		;a9a3   ; +0x05 duracion
	xor a			;a9a6
	jp fm_nota_hecha		;a9a7   ; psg_nota_hecha: +0 = 2 y guarda donde sigue la pista
psg_ruido_nota:		; Nota de ruido (nibble alto 1): la frecuencia del ruido de b14:7031 [b14:6BF5]
	cp 010h		;a9aa
	jr nz,psg_nota		;a9ac
	ld (iy+00fh),00ah		;a9ae   ; +0x0F volumen
	ld (iy+004h),001h		;a9b2   ; +0x04 envolvente de volumen (alta)
	ld a,(de)			;a9b6
	and 00fh		;a9b7
	cp 00fh		;a9b9
	jr nz,L_A9CA		;a9bb
	inc de			;a9bd
	ld a,(de)			;a9be
	ld (iy+005h),a		;a9bf   ; +0x05 duracion
	inc de			;a9c2
	ld a,(de)			;a9c3
	ld (iy+003h),a		;a9c4   ; +0x03 envolvente de volumen (baja)
	jp psg_octava		;a9c7   ; psg_octava: La octava
L_A9CA:
	ld hl,0ae19h		;a9ca
	add a,l			;a9cd   ; HL + A
	jr nc,psg_ruido_pon		;a9ce
	inc h			;a9d0   ; acarreo
psg_ruido_pon:		; Guarda [b14:6C1C]
	ld l,a			;a9d1
	ld a,(hl)			;a9d2
	ld (iy+003h),a		;a9d3   ; +0x03 envolvente de volumen (baja)
	ld a,(de)			;a9d6
	and 00fh		;a9d7
	jp L_AA1B		;a9d9   ; psg_duracion_tabla: De la tabla del tempo
psg_nota:		; La nota (nibble alto - 2) y su envolvente de volumen [b14:6C27]
	and 0f0h		;a9dc
	rrca			;a9de   ; nibble alto
	rrca			;a9df
	rrca			;a9e0
	rrca			;a9e1   ; abajo
	sub 002h		;a9e2
	add a,a			;a9e4
	ld hl,0af4ch		;a9e5
	add a,l			;a9e8   ; HL + A
	jr nc,psg_nota_volumen		;a9e9
	inc h			;a9eb   ; acarreo
psg_nota_volumen:		; Los dos bytes de volumen [b14:6C37]
	ld l,a			;a9ec
	ld a,(hl)			;a9ed
	ld (0be10h),a		;a9ee   ; 0xBE10 volumen de la nota (1)
	inc hl			;a9f1
	ld a,(hl)			;a9f2
	ld (0be11h),a		;a9f3   ; 0xBE11 volumen de la nota (2)
	ld hl,(0be10h)		;a9f6   ; 0xBE10 volumen de la nota (1)
	ld a,(hl)			;a9f9
	and 0f0h		;a9fa
	rrca			;a9fc   ; nibble alto
	rrca			;a9fd
	rrca			;a9fe
	rrca			;a9ff   ; abajo
	ld (iy+00fh),a		;aa00   ; +0x0F volumen
	ld a,(0be10h)		;aa03   ; 0xBE10 volumen de la nota (1)
	ld (iy+003h),a		;aa06   ; +0x03 envolvente de volumen (baja)
	ld a,(0be11h)		;aa09   ; 0xBE11 volumen de la nota (2)
	ld (iy+004h),a		;aa0c   ; +0x04 envolvente de volumen (alta)
psg_duracion:		; La duracion (0x0F: el byte siguiente) [b14:6C5A]
	ld a,(de)			;aa0f
	and 00fh		;aa10
	cp 00fh		;aa12
	jr nz,L_AA1B		;aa14
	inc de			;aa16
	ld a,(de)			;aa17
	jp L_AA32		;aa18   ; psg_duracion_pon: Guarda
L_AA1B:
	push af			;aa1b   ; la duracion de la tabla del tempo (como b14:6C66)
	ld hl,0ade6h		;aa1c
	ld a,(0be19h)		;aa1f   ; el tempo x 2
	add a,a			;aa22   ; x2: palabras
	add a,l			;aa23   ; HL + A
	ld l,a			;aa24
	push de			;aa25
	ld e,(hl)			;aa26   ; la tabla de ese tempo
	inc hl			;aa27
	ld d,(hl)			;aa28
	ex de,hl			;aa29
	pop de			;aa2a
	pop af			;aa2b
	add a,l			;aa2c   ; HL + A
	jr nc,L_AA30		;aa2d
	inc h			;aa2f   ; acarreo
L_AA30:
	ld l,a			;aa30
	ld a,(hl)			;aa31
L_AA32:
	ld (iy+005h),a		;aa32   ; +0x05 duracion
psg_octava:		; La octava (byte siguiente) y la frecuencia de la nota (b14:7040) [b14:6C80]
	inc de			;aa35   ; el byte de la octava
	ld a,(de)			;aa36
	and 0f0h		;aa37   ; la octava (nibble alto)
	rrca			;aa39
	rrca			;aa3a
	rrca			;aa3b
	and a			;aa3c
	jr nz,L_AA5D		;aa3d   ; distinta de 0: de la tabla
	ld a,(de)			;aa3f   ; 0x0F: la frecuencia viene en la pista
	and 00fh		;aa40
	cp 00fh		;aa42
	jr nz,psg_frecuencia_directa		;aa44
	inc de			;aa46   ; dos bytes de frecuencia
	ld a,(de)			;aa47
	ld (iy+006h),a		;aa48   ; +0x06 frecuencia (baja)
	ld (0be1ah),a		;aa4b   ; 0xBE1A el ruido cambio
	ld (iy+007h),00fh		;aa4e   ; +0x07 frecuencia (alta)
	jp fm_nota_hecha		;aa52   ; psg_nota_hecha: +0 = 2 y guarda donde sigue la pista
psg_frecuencia_directa:		; Frecuencia dada en la pista [b14:6CA0]
	ld (0be12h),a		;aa55   ; 0xBE12 byte de la orden (1)
	inc de			;aa58
	ld a,(de)			;aa59
	jp psg_frecuencia_pon		;aa5a   ; psg_frecuencia_pon: En +6, +7
L_AA5D:
	ld hl,0ae28h		;aa5d
	add a,l			;aa60   ; HL + A
	jr nc,psg_frecuencia_lee		;aa61
	inc h			;aa63   ; acarreo
psg_frecuencia_lee:		; Lee [b14:6CAF]
	ld l,a			;aa64
	ld a,(hl)			;aa65
	ld (0be10h),a		;aa66   ; 0xBE10 volumen de la nota (1)
	inc hl			;aa69
	ld a,(hl)			;aa6a
	ld (0be11h),a		;aa6b   ; 0xBE11 volumen de la nota (2)
	ld a,(de)			;aa6e
	and 00fh		;aa6f
	rlca			;aa71
	ld hl,(0be10h)		;aa72   ; 0xBE10 volumen de la nota (1)
	add a,l			;aa75   ; HL + A
	jr nc,L_AA79		;aa76
	inc h			;aa78   ; acarreo
L_AA79:
	ld l,a			;aa79
	ld a,(hl)			;aa7a
	ld (0be12h),a		;aa7b
	inc hl			;aa7e
	ld a,(hl)			;aa7f
psg_frecuencia_pon:		; En +6, +7 [b14:6CCB]
	ld (iy+007h),a		;aa80   ; +0x07 frecuencia (alta)
	ld a,(0be12h)		;aa83   ; 0xBE12 byte de la orden (1)
	ld (iy+006h),a		;aa86   ; +0x06 frecuencia (baja)
fm_nota_hecha:		; +0 = 2: empieza en el cuadro siguiente [b14:6326]
	ld (iy+000h),002h		;aa89   ; +0x00 estado (0 libre, 1 leer, 2 nota nueva, 3 sonando)
fm_pista_sigue:		; Guarda donde sigue la pista [b14:632A]
	inc de			;aa8d
	ld a,e			;aa8e
	ld (iy+001h),a		;aa8f   ; +0x01 pista (baja)
	ld a,d			;aa92
	ld (iy+002h),a		;aa93   ; +0x02 pista (alta)
	ret			;aa96
fm_fin:		; 0xFF: si hay que repetir (+0x10), vuelve al principio; si no, el canal se calla [b14:6334]
	ld a,(iy+010h)		;aa97   ; +0x10 repetir
	and a			;aa9a
	jr z,psg_fin_calla		;aa9b
	ld a,(iy+00ch)		;aa9d   ; +0x0C veces de la frase
	sub 001h		;aaa0
	ld (iy+00ch),a		;aaa2   ; +0x0C veces de la frase
	and a			;aaa5
	jr z,fm_fin_repite		;aaa6
	ld a,(iy+00dh)		;aaa8   ; +0x0D frase (baja)
	ld (iy+001h),a		;aaab   ; +0x01 pista (baja)
	ld a,(iy+00eh)		;aaae   ; +0x0E frase (alta)
	ld (iy+002h),a		;aab1   ; +0x02 pista (alta)
	jp fm_pista		;aab4   ; fm_pista: Si toca
fm_fin_repite:		; Vuelve al principio guardado [b14:6354]
	ld a,(iy+00ah)		;aab7   ; +0x0A vuelta de la frase (baja)
	ld (iy+001h),a		;aaba   ; +0x01 pista (baja)
	ld a,(iy+00bh)		;aabd   ; +0x0B vuelta de la frase (alta)
	ld (iy+002h),a		;aac0   ; +0x02 pista (alta)
	ld (iy+000h),001h		;aac3   ; +0x00 estado (0 libre, 1 leer, 2 nota nueva, 3 sonando)
	ld (iy+010h),000h		;aac7   ; +0x10 repetir
	jp fm_pista		;aacb   ; fm_pista: Si toca
psg_fin_calla:		; Musica acabada (0xBDD3), mezclador callado, el canal a cero [b14:6D19]
	ld (0bdd3h),a		;aace   ; 0xBDD3 musica sonando
	ld a,0ffh		;aad1
	ld (0bc01h),a		;aad3   ; 0xBC01 R#7 del PSG (copia)
	ld b,060h		;aad6
	push iy		;aad8
	pop hl			;aada   ; HL = la ficha
L_AADB:
	ld (hl),000h		;aadb
	inc hl			;aadd
	djnz L_AADB		;aade
	ret			;aae0
fm_vuelta:		; 0xFE nn nn: nuevo principio (+8, +9) y sigue alli [b14:6386]
	inc de			;aae1
	ld a,(de)			;aae2
	ld (iy+008h),a		;aae3   ; +0x08 principio (bajo)
	ld (iy+001h),a		;aae6   ; +0x01 pista (baja)
	inc de			;aae9
	ld a,(de)			;aaea
	ld (iy+009h),a		;aaeb   ; +0x09 principio (alto)
	ld (iy+002h),a		;aaee   ; +0x02 pista (alta)
	jp fm_pista		;aaf1   ; fm_pista: Si toca
fm_frase:		; 0xFD n nn nn: toca la frase de nn n veces (guarda la vuelta en +0x0A, +0x0B y la cuenta en +0x0C) [b14:6399]
	inc de			;aaf4
	ld a,(de)			;aaf5
	ld (0be12h),a		;aaf6   ; 0xEE04 veces de la frase (orden 0xFD)
	inc de			;aaf9
	ld a,(de)			;aafa
	ld (0be13h),a		;aafb   ; 0xBE05 frase (baja)
	inc de			;aafe
	ld a,(de)			;aaff
	ld (0be14h),a		;ab00   ; 0xBE06 frase (alta)
	inc de			;ab03
	ld a,e			;ab04
	ld (iy+00ah),a		;ab05   ; +0x0A vuelta de la frase (baja)
	ld a,d			;ab08
	ld (iy+00bh),a		;ab09   ; +0x0B vuelta de la frase (alta)
	ld a,(0be12h)		;ab0c   ; 0xEE04 veces de la frase (orden 0xFD)
	ld (iy+00ch),a		;ab0f   ; +0x0C veces de la frase
	ld a,(0be13h)		;ab12   ; 0xBE05 frase (baja)
	ld (iy+001h),a		;ab15   ; +0x01 pista (baja)
	ld (iy+00dh),a		;ab18   ; +0x0D frase (baja)
	ld a,(0be14h)		;ab1b   ; 0xBE06 frase (alta)
	ld (iy+002h),a		;ab1e   ; +0x02 pista (alta)
	ld (iy+00eh),a		;ab21   ; +0x0E frase (alta)
	ld (iy+010h),001h		;ab24   ; +0x10 repetir
	jp fm_pista		;ab28   ; fm_pista: Si toca
fm_tempo:		; 0xFC n: tempo (0xBE0C) [b14:63D0]
	inc de			;ab2b
	ld a,(de)			;ab2c
psg_fundido_pon:		; Guarda [b14:6E11]
	ld (0be19h),a		;ab2d   ; 0xBE0C tempo
	inc de			;ab30
	jp psg_orden		;ab31   ; fm_orden: Ordenes
psg_vibrato:		; Vibrato: cuanto (+0x13), si se queda (+0x12) y su velocidad [b14:6D7F]
	inc de			;ab34
	ld a,(de)			;ab35
	and 00fh		;ab36
	ld (iy+013h),a		;ab38   ; +0x13 vibrato
	and a			;ab3b
	jr nz,psg_vibrato_pon		;ab3c
	ld (iy+013h),a		;ab3e   ; +0x13 vibrato
	ld (iy+012h),a		;ab41   ; +0x12 vibrato fijo
	jr L_AB5E		;ab44
psg_vibrato_pon:		; Guarda [b14:6D91]
	ld a,(de)			;ab46
	and 0f0h		;ab47
	ld (iy+012h),a		;ab49   ; +0x12 vibrato fijo
	inc de			;ab4c
	ld a,(de)			;ab4d
	ld (iy+014h),a		;ab4e   ; +0x14 velocidad del vibrato
	inc de			;ab51
	ld a,(de)			;ab52
	ld (iy+015h),a		;ab53   ; +0x15 vibrato: paso
	ld (iy+017h),a		;ab56   ; +0x17 cuenta del vibrato
	inc de			;ab59
	ld a,(de)			;ab5a
	ld (iy+016h),a		;ab5b
L_AB5E:
	inc de			;ab5e
	jp psg_orden		;ab5f
psg_eco:		; Eco: el retraso (+0x1F) y el bufer a cero [b14:6DAD]
	inc de			;ab62
	ld a,(de)			;ab63
	and a			;ab64
	jr nz,psg_eco_pon		;ab65
	ld (iy+01fh),a		;ab67   ; +0x1F retraso del eco
	ld (iy+013h),a		;ab6a   ; +0x13 vibrato
	jr L_AB5E		;ab6d
psg_eco_pon:		; Guarda [b14:6DBA]
	ld (iy+01eh),000h		;ab6f   ; +0x1E posicion del eco
	ld (iy+01fh),a		;ab73   ; +0x1F retraso del eco
	inc de			;ab76
psg_eco_borra:		; Borra el bufer [b14:6DC2]
	ld a,(iy+01fh)		;ab77   ; +0x1F retraso del eco
	add a,a			;ab7a
	ld b,a			;ab7b
	ld hl,0c000h		;ab7c   ; 0xBE00 estado del motor de sonido
	ld a,l			;ab7f
	sub b			;ab80
	ld l,a			;ab81
psg_eco_borra_bucle:		; Bucle [b14:6DCD]
	ld (hl),000h		;ab82
	inc l			;ab84
	djnz psg_eco_borra_bucle		;ab85
	jp psg_orden		;ab87   ; psg_orden: Ordenes
psg_envolvente_orden:		; Envolvente de tono: encendida o apagada [b14:6DD5]
	inc de			;ab8a
	ld a,(de)			;ab8b
	and a			;ab8c
	jr nz,psg_envolvente_on		;ab8d
	ld (iy+013h),a		;ab8f   ; +0x13 vibrato
	ld (iy+01dh),a		;ab92   ; +0x1D eco en este canal
	ld (iy+01fh),a		;ab95   ; +0x1F retraso del eco
	jr L_AB5E		;ab98
psg_envolvente_on:		; Encendida, de uno en uno [b14:6DE5]
	ld (iy+013h),001h		;ab9a   ; +0x13 vibrato
	ld (iy+014h),001h		;ab9e   ; +0x14 velocidad del vibrato
	ld (iy+015h),001h		;aba2   ; +0x15 vibrato: paso
	ld (iy+016h),001h		;aba6
	ld (iy+017h),001h		;abaa   ; +0x17 cuenta del vibrato
	ld (iy+01fh),001h		;abae   ; +0x1F retraso del eco
	ld (iy+01dh),001h		;abb2   ; +0x1D eco en este canal
	jr psg_eco_borra		;abb6
psg_fundido_orden:		; El fundido (0xBE1D) [b14:6E03]
	inc de			;abb8
	ld a,(de)			;abb9
	and a			;abba
	jr nz,L_ABC6		;abbb
	ld (0be1ch),a		;abbd   ; 0xBE1C fundido: lo que se resta
	ld (0be1eh),a		;abc0   ; 0xBE1E fundido: cuadros
	ld (0be1fh),a		;abc3   ; 0xBE1F fundido: pasos
L_ABC6:
	ld (0be1dh),a		;abc6
	inc de			;abc9
	jp psg_orden		;abca
psg_duracion_ruido:		; Cuenta atras de la nota de ruido [b14:6E18]
	ld a,(iy+005h)		;abcd   ; +0x05 duracion
	sub 001h		;abd0
	ld (iy+005h),a		;abd2   ; +0x05 duracion
	and a			;abd5
	jr nz,fm_tecla_fuera		;abd6
	ld (iy+000h),001h		;abd8   ; +0x00 estado (0 libre, 1 leer, 2 nota nueva, 3 sonando)
	call psg_volumen_env_paso		;abdc   ; psg_volumen_env_paso: Paso siguiente
	jp psg_efecto_pista		;abdf   ; psg_efecto_pista: La pista del canal de efectos
psg_espera:		; Cuenta atras de la nota; al acabar, a leer [b14:6E2D]
	ld a,(iy+005h)		;abe2   ; +0x05 duracion
	sub 001h		;abe5
	ld (iy+005h),a		;abe7   ; +0x05 duracion
	and a			;abea
	jr nz,fm_tecla_fuera		;abeb
fm_duracion_fin:		; A leer [b14:6456]
	ld (iy+000h),001h		;abed   ; +0x00 estado (0 libre, 1 leer, 2 nota nueva, 3 sonando)
	jp fm_pista		;abf1   ; fm_pista: Si toca
fm_tecla_fuera:		; La tecla se suelta un poco antes (+4) [b14:645D]
	ld a,(iy+004h)		;abf4   ; +0x04 tecla (1 dentro, 2 fuera)
	and a			;abf7
	jr nz,psg_volumen_env_1		;abf8
	ret			;abfa
psg_volumen_env_1:		; Una sola vez [b14:6E46]
	cp 001h		;abfb
	jr nz,psg_volumen_env_paso		;abfd
	ld a,(iy+003h)		;abff   ; +0x03 envolvente de volumen (baja)
	sub 001h		;ac02
	ld (iy+003h),a		;ac04   ; +0x03 envolvente de volumen (baja)
	and a			;ac07
	ret nz			;ac08
	ld (iy+00fh),000h		;ac09   ; +0x0F volumen
	ret			;ac0d
psg_volumen_env_paso:		; Paso siguiente [b14:6E59]
	ld a,(iy+003h)		;ac0e   ; +0x03 envolvente de volumen (baja)
	ld e,a			;ac11
	ld a,(iy+004h)		;ac12   ; +0x04 envolvente de volumen (alta)
	ld d,a			;ac15
	inc (iy+011h)		;ac16   ; +0x11 paso de la envolvente
	ld a,(iy+011h)		;ac19   ; +0x11 paso de la envolvente
	and 001h		;ac1c
	and a			;ac1e
	jr z,psg_volumen_env_lee		;ac1f
	ld a,(de)			;ac21
	srl a		;ac22   ; /2
	srl a		;ac24   ; /4
	srl a		;ac26   ; /8
	srl a		;ac28
	jp psg_volumen_env_pon		;ac2a   ; psg_volumen_env_pon: Guarda
psg_volumen_env_lee:		; Volumen de este paso [b14:6E78]
	ld a,(de)			;ac2d
	and 00fh		;ac2e
	and a			;ac30
	jr z,psg_volumen_env_fin		;ac31
	inc de			;ac33
	jp psg_volumen_env_pon		;ac34   ; psg_volumen_env_pon: Guarda
psg_volumen_env_fin:		; Fin [b14:6E82]
	xor a			;ac37
	ld d,a			;ac38
psg_volumen_env_pon:		; Guarda [b14:6E84]
	ld (iy+00fh),a		;ac39   ; +0x0F volumen
	ld a,e			;ac3c
	ld (iy+003h),a		;ac3d   ; +0x03 envolvente de volumen (baja)
	ld a,d			;ac40
	ld (iy+004h),a		;ac41   ; +0x04 envolvente de volumen (alta)
	ret			;ac44
psg_efecto_pista:		; La pista del canal de efectos (0xBE80) [b14:6E90]
	ld a,(iy+000h)		;ac45   ; +0x00 estado (0 libre, 1 leer, 2 nota nueva, 3 sonando)
	and a			;ac48   ; efecto libre: nada
	ret z			;ac49
	cp 001h		;ac4a   ; sonando: la duracion
	jp nz,psg_duracion_ruido		;ac4c   ; psg_duracion_ruido: Cuenta atras de la nota de ruido
	ld e,(iy+001h)		;ac4f   ; +0x01 pista (baja)
	ld d,(iy+002h)		;ac52   ; +0x02 pista (alta)
	ld a,(de)			;ac55   ; el byte de la pista del efecto
	cp 0ffh		;ac56   ; 0xFF fin
	jp z,L_AC9D		;ac58   ; psg_efecto_fin: Fin del efecto
	cp 0feh		;ac5b   ; 0xFE vuelta
	jp z,L_ACE7		;ac5d   ; psg_efecto_vuelta: 0xFE en el efecto
	cp 0fdh		;ac60   ; 0xFD volumen
	jp z,L_ACFA		;ac62   ; psg_efecto_volumen_orden: 0xFD en el efecto
	cp 0f0h		;ac65   ; 0xF0: nota de ruido
	jr nz,L_AC9A		;ac67
	inc de			;ac69
	ld a,(de)			;ac6a
	and 0f0h		;ac6b   ; la nota (nibble alto)
	rrca			;ac6d
	rrca			;ac6e
	rrca			;ac6f
	ld hl,0af68h		;ac70
	add a,l			;ac73   ; HL + A
	jr nc,L_AC77		;ac74
	inc h			;ac76   ; acarreo
L_AC77:
	ld l,a			;ac77   ; los dos bytes de volumen del efecto (como b14:6EC2)
	ld a,(hl)			;ac78
	ld (0be10h),a		;ac79
	inc hl			;ac7c
	ld a,(hl)			;ac7d
	ld (0be11h),a		;ac7e
	ld hl,(0be10h)		;ac81   ; su envolvente
	ld a,(hl)			;ac84
	and 0f0h		;ac85
	rrca			;ac87   ; nibble alto
	rrca			;ac88
	rrca			;ac89
	rrca			;ac8a   ; abajo
	ld (iy+00fh),a		;ac8b   ; +0x0F volumen
	ld a,(0be10h)		;ac8e
	ld (iy+003h),a		;ac91   ; +0x03 envolvente de volumen (baja)
	ld a,(0be11h)		;ac94
	ld (iy+004h),a		;ac97   ; +0x04 envolvente de volumen (alta)
L_AC9A:
	jp psg_duracion		;ac9a
L_AC9D:
	ld a,(iy+010h)		;ac9d   ; fin del efecto: si repite (+0x10), otra vuelta (como b14:6EE8)
	and a			;aca0
	jr z,psg_efecto_acaba		;aca1
	ld a,(iy+00ch)		;aca3   ; vueltas - 1
	sub 001h		;aca6
	ld (iy+00ch),a		;aca8   ; +0x0C vueltas que quedan
	and a			;acab
	jr z,L_ACBD		;acac   ; a 0: acaba
	ld a,(iy+00dh)		;acae
	ld (iy+001h),a		;acb1   ; +0x01 pista (baja)
	ld a,(iy+00eh)		;acb4
	ld (iy+002h),a		;acb7   ; +0x02 pista (alta)
	jp psg_efecto_pista		;acba
L_ACBD:
	ld a,(iy+00ah)		;acbd   ; al principio guardado (como b14:6F08)
	ld (iy+001h),a		;acc0   ; +0x01 pista (baja)
	ld a,(iy+00bh)		;acc3   ; +0x0B vuelta (alta)
	ld (iy+002h),a		;acc6   ; +0x02 pista (alta)
	ld (iy+000h),001h		;acc9   ; a leer
	ld (iy+010h),000h		;accd   ; +0x10 repetir
	jp psg_efecto_pista		;acd1
psg_efecto_acaba:		; Efecto acabado (0xBDD1 = 0) y el canal B vuelve a la musica (0xBE15) [b14:6F1F]
	xor a			;acd4
	ld (0bdd1h),a		;acd5   ; 0xBDD1 efecto sonando
	inc a			;acd8
	ld (0be15h),a		;acd9   ; 0xBE15 el efecto acabo
	ld b,020h		;acdc
	push iy		;acde
	pop hl			;ace0   ; HL = la ficha
L_ACE1:
	ld (hl),000h		;ace1
	inc hl			;ace3
	djnz L_ACE1		;ace4
	ret			;ace6
L_ACE7:
	inc de			;ace7   ; 0xFE en el efecto: nuevo principio (como b14:6F32)
	ld a,(de)			;ace8
	ld (iy+008h),a		;ace9   ; +0x08 principio (bajo)
	ld (iy+001h),a		;acec   ; +0x01 pista (baja)
	inc de			;acef   ; y sigue alli
	ld a,(de)			;acf0
	ld (iy+009h),a		;acf1   ; +0x09 principio (alto)
	ld (iy+002h),a		;acf4   ; +0x02 pista (alta)
	jp psg_efecto_pista		;acf7
L_ACFA:
	inc de			;acfa   ; 0xFD en el efecto: dos bytes de volumen (como b14:6F45)
	ld a,(de)			;acfb   ; primer byte de volumen
	ld (0be12h),a		;acfc
	inc de			;acff
	ld a,(de)			;ad00   ; segundo
	ld (0be13h),a		;ad01
	inc de			;ad04   ; y otro
	ld a,(de)			;ad05
	ld (0be14h),a		;ad06
	inc de			;ad09
	ld a,e			;ad0a
	ld (iy+00ah),a		;ad0b   ; +0x0A vuelta (baja)
	ld a,d			;ad0e
	ld (iy+00bh),a		;ad0f   ; +0x0B vuelta (alta)
	ld a,(0be12h)		;ad12
	ld (iy+00ch),a		;ad15   ; +0x0C vueltas que quedan
	ld a,(0be13h)		;ad18
	ld (iy+001h),a		;ad1b   ; +0x01 pista (baja)
	ld (iy+00dh),a		;ad1e
	ld a,(0be14h)		;ad21
	ld (iy+002h),a		;ad24   ; +0x02 pista (alta)
	ld (iy+00eh),a		;ad27
	ld (iy+010h),001h		;ad2a   ; +0x10 repetir
	jp psg_efecto_pista		;ad2e
L_AD31:
	ld hl,0be80h		;ad31
	ld b,020h		;ad34
psg_efecto_cero_bucle:		; Bucle [b14:6F81]
	ld (hl),000h		;ad36
	inc hl			;ad38
	djnz psg_efecto_cero_bucle		;ad39
	ld iy,0be80h		;ad3b   ; 0xBE80 efecto: estado
	ld hl,0af32h		;ad3f
	ld a,(0bdd1h)		;ad42   ; 0xBDD1 efecto sonando
	add a,a			;ad45   ; x2: palabras
	add a,l			;ad46   ; HL + A
	ld l,a			;ad47
	ld a,(hl)			;ad48
	ld (iy+001h),a		;ad49   ; +0x01 pista (baja)
	ld (iy+008h),a		;ad4c   ; +0x08 principio (bajo)
	inc hl			;ad4f
	ld a,(hl)			;ad50
	ld (iy+002h),a		;ad51   ; +0x02 pista (alta)
	ld (iy+009h),a		;ad54   ; +0x09 principio (alto)
	ld (iy+000h),001h		;ad57   ; +0x00 estado (0 libre, 1 leer, 2 nota nueva, 3 sonando)
	ret			;ad5b
psg_empieza_musica:		; Empieza la musica 0xBDD3: los tres canales a cero y sus pistas (0xAF7C, tres por cancion) [b14:6FA7]
	ld hl,0be20h		;ad5c   ; 0xBE20 canal A: estado
	ld b,060h		;ad5f
psg_musica_cero:		; Bucle [b14:6FAC]
	ld (hl),000h		;ad61
	inc hl			;ad63
	djnz psg_musica_cero		;ad64
	ld iy,0be20h		;ad66   ; 0xBE20 canal A: estado
	ld hl,0af7ch		;ad6a
	ld a,(0bdd3h)		;ad6d   ; 0xBDD3 musica sonando
	add a,a			;ad70
	ld b,a			;ad71
	add a,a			;ad72
	add a,b			;ad73
	add a,l			;ad74   ; HL + A
	jr nc,psg_musica_pistas		;ad75
	inc h			;ad77   ; acarreo
psg_musica_pistas:		; Las tres pistas [b14:6FC3]
	ld l,a			;ad78
	ld b,003h		;ad79
	ld de,00020h		;ad7b
psg_musica_pista:		; Una [b14:6FC9]
	ld a,(hl)			;ad7e
	ld (iy+001h),a		;ad7f   ; +0x01 pista (baja)
	ld (iy+008h),a		;ad82   ; +0x08 principio (bajo)
	inc hl			;ad85
	ld a,(hl)			;ad86
	ld (iy+002h),a		;ad87   ; +0x02 pista (alta)
	ld (iy+009h),a		;ad8a   ; +0x09 principio (alto)
	ld (iy+000h),001h		;ad8d   ; +0x00 estado (0 libre, 1 leer, 2 nota nueva, 3 sonando)
	inc hl			;ad91
	add iy,de		;ad92
	djnz psg_musica_pista		;ad94
	xor a			;ad96
	ld (0be19h),a		;ad97   ; 0xBE19 tempo
	ret			;ad9a
psg_volumen:		; Registro B (8, 9 o 10: volumen) = E con 2 menos en el nibble bajo [b14:6FE6]
	ld e,a			;ad9b
	ld a,b			;ad9c
	cp 009h		;ad9d   ; los registros de volumen (8, 9, 10) bajan 2 en todo; los demas tal cual
	jr z,psg_volumen_resta		;ad9f
	cp 00ah		;ada1
	jr z,psg_volumen_resta		;ada3
	cp 008h		;ada5
	jr nz,L_ADB5		;ada7
psg_volumen_resta:		; 2 menos sin bajar de 0 [b14:6FF4]
	ld a,e			;ada9
	and 0f0h		;adaa   ; deja el bit de envolvente
	ld c,a			;adac
	ld a,e			;adad
	sub 002h		;adae   ; 2 menos sin bajar de 0
	jr nc,psg_volumen_pon		;adb0
	xor a			;adb2   ; 0
psg_volumen_pon:		; Guarda [b14:6FFE]
	add a,c			;adb3
	ld e,a			;adb4
L_ADB5:
	ld a,b			;adb5
L_ADB6:
	jp 00093h		;adb6   ; BIOS WRTPSG - Writes data to PSG-register
psg_escribe:		; Registro B = A [b14:7004]
	ld e,a			;adb9
	ld a,b			;adba
	jr L_ADB6		;adbb

; ----------------------------------------------------------------------
; DATOS sin identificar  0xadbd..0xadc2  (5 bytes)
psg_registro_mas_1:		; Sin llamar: registro B + 1 = A [b14:7008]
	defb 05fh,078h,03ch,018h,0f4h	; adbd

; ======================================================================
; CODIGO 0xadc2..0xadcb  (9 bytes)
; ======================================================================


psg_mezclador_pon:		; R#7 = (A & 0x3F) | 0x80 [b14:700D]
	and 03fh		;adc2
	add a,080h		;adc4
	ld e,a			;adc6
	ld a,007h		;adc7
	jr $-19		;adc9

; ----------------------------------------------------------------------
; DATOS sin identificar  0xadcb..0xadd0  (5 bytes)
psg_ruido_r6:		; Sin llamar: R#6 (frecuencia del ruido) = A [b14:7016]
	defb 05fh,03eh,006h,018h,0e6h	; adcb

; ======================================================================
; CODIGO 0xadd0..0xade6  (22 bytes)
; ======================================================================


psg_calla:		; Todo callado: R#7 = 0xBF y el estado a cero [b14:701B]
	ld a,0ffh		;add0
	ld (0bc01h),a		;add2   ; 0xBC01 R#7 del PSG (copia)
	ld (0be18h),a		;add5   ; 0xBE18 mezclador escrito
	call psg_mezclador_pon		;add8   ; psg_mezclador_pon: R#7 =
	ld hl,0be00h		;addb   ; 0xBE00 estado del motor de sonido
	ld b,0a0h		;adde
psg_calla_bucle:		; Bucle [b14:702B, la rutina cambia en el disco]
	ld (hl),000h		;ade0
	inc hl			;ade2
	djnz psg_calla_bucle		;ade3
	ret			;ade5

; ----------------------------------------------------------------------
; DATOS sin identificar  0xade6..0xbc00  (3610 bytes)
DATA_ADE6:
	defb 0ech,0adh,0fbh,0adh,00ah,0aeh,080h,060h,040h,030h,020h,018h,010h,00ch,008h,006h	; ade6  .......`@0 .....
	defb 004h,003h,002h,001h,001h,070h,054h,038h,02ah,01ch,015h,00eh,00ah,007h,005h,003h	; adf6  .....pT8*.......
	defb 002h,001h,001h,001h,060h,048h,030h,024h,018h,012h,00ch,009h,006h,004h,003h,002h	; ae06  ....`H0$........
	defb 001h,001h,001h,050h,040h,02ah,01eh,014h,00fh,00ah,007h,004h,003h,001h,001h,001h	; ae16  ...P@*..........
	defb 001h,001h,038h,0aeh,038h,0aeh,050h,0aeh,068h,0aeh,080h,0aeh,098h,0aeh,0b0h,0aeh	; ae26  ..8.8.P.h.......
	defb 0c8h,0aeh,00dh,05dh,00ch,09ch,00bh,0e7h,00bh,03ch,00ah,09bh,00ah,002h,009h,073h	; ae36  ...].....<.....s
	defb 008h,0ebh,008h,06bh,007h,0f2h,007h,080h,007h,014h,006h,0aeh,006h,04eh,005h,0f4h	; ae46  ...k.........N..
	defb 005h,09eh,005h,04dh,005h,001h,004h,0b9h,004h,075h,004h,035h,003h,0f9h,003h,0c0h	; ae56  ...M.....u.5....
	defb 003h,08ah,003h,057h,003h,027h,002h,0fah,002h,0cfh,002h,0a7h,002h,081h,002h,05dh	; ae66  ...W.'.........]
	defb 002h,03bh,002h,01bh,001h,0fch,001h,0e0h,001h,0c5h,001h,0ach,001h,094h,001h,07dh	; ae76  ...............}
	defb 001h,068h,001h,053h,001h,040h,001h,02eh,001h,01dh,001h,00dh,000h,0feh,000h,0f0h	; ae86  .h.S.@..........
	defb 000h,0e2h,000h,0d6h,000h,0cah,000h,0beh,000h,0b4h,000h,0aah,000h,0a0h,000h,097h	; ae96  ................
	defb 000h,08fh,000h,087h,000h,07fh,000h,078h,000h,071h,000h,06bh,000h,065h,000h,05fh	; aea6  .......x.q.k.e._
	defb 000h,05ah,000h,055h,000h,050h,000h,04ch,000h,047h,000h,043h,000h,040h,000h,03ch	; aeb6  .Z.U.P.L.G.C.@.<
	defb 000h,039h,000h,035h,000h,032h,000h,030h,000h,02dh,000h,02ah,000h,028h,000h,026h	; aec6  .9.5.2.0.-.*.(.&
	defb 000h,024h,000h,022h,000h,020h,000h,01eh,000h,01ch,000h,001h,002h,003h,002h,001h	; aed6  .$.". ..........
	defb 000h,011h,012h,013h,012h,011h,0fch,0aeh,0fch,0aeh,004h,0afh,00ch,0afh,014h,0afh	; aee6  ................
	defb 01ch,0afh,024h,0afh,02ch,0afh,000h,001h,002h,001h,000h,011h,012h,011h,000h,001h	; aef6  ..$.,...........
	defb 002h,003h,004h,005h,006h,007h,007h,006h,005h,004h,003h,002h,001h,000h,000h,011h	; af06  ................
	defb 012h,013h,014h,015h,016h,017h,017h,016h,015h,014h,013h,012h,011h,000h,000h,001h	; af16  ................
	defb 002h,003h,002h,001h,000h,011h,000h,011h,012h,013h,012h,011h,000h,001h,0f3h,0b0h	; af26  ................
	defb 005h,0b1h,01fh,0b1h,04fh,0b1h,063h,0b1h,073h,0b1h,096h,0b1h,0a8h,0b1h,0dch,0b1h	; af36  ....O.c.s.......
	defb 0f6h,0b1h,04ch,0b2h,054h,0b2h,03ch,0b0h,042h,0b0h,049h,0b0h,051h,0b0h,063h,0b0h	; af46  ..L.T.<.B.I.Q.c.
	defb 0adh,0b0h,07fh,0b0h,0adh,0b0h,08ch,0b0h,095h,0b0h,0a3h,0b0h,0a7h,0b0h,0adh,0b0h	; af56  ................
	defb 0adh,0b0h,0a0h,0afh,0a0h,0afh,0dfh,0afh,0f5h,0afh,0f5h,0afh,000h,0b0h,00bh,0b0h	; af66  ................
	defb 02dh,0b0h,00bh,0b0h,00bh,0b0h,00bh,0b0h,00bh,0b0h,00bh,0b0h,026h,0b4h,031h,0b4h	; af76  -...........&.1.
	defb 040h,0b4h,04eh,0b4h,091h,0b4h,0b0h,0b4h,0dch,0b4h,0ffh,0b4h,022h,0b5h,0c4h,0b5h	; af86  @.N........."...
	defb 0dah,0b5h,0fbh,0b5h,049h,0b5h,0a4h,0b5h,0b2h,0b5h,0ffh,0ffh,0ffh,011h,011h,011h	; af96  ....I...........
	defb 0ffh,0ffh,0ffh,011h,011h,011h,0ffh,0ffh,0ffh,011h,011h,011h,0ffh,0ffh,0ffh,011h	; afa6  ................
	defb 011h,011h,0ffh,0ffh,0ffh,011h,011h,011h,0ffh,0ffh,0ffh,011h,011h,011h,0ffh,0ffh	; afb6  ................
	defb 0ffh,011h,011h,011h,0ffh,0ffh,0ffh,011h,011h,011h,0ffh,0ffh,0ffh,011h,011h,011h	; afc6  ................
	defb 0ffh,0ffh,0ffh,011h,011h,011h,0ffh,0ffh,000h,0fch,0efh,0ffh,0ffh,0ffh,0ffh,0ffh	; afd6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0dch,0bah,098h,076h,054h,032h,010h,0fah	; afe6  ...........vT2..
	defb 05fh,0a5h,0deh,0ffh,0bch,0ddh,09ah,0bbh,0bbh,000h,014h,08ch,0ffh,0f1h,036h,0adh	; aff6  _.............6.
	defb 0ddh,013h,057h,0aah,0a0h,0fch,0efh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b006  ..W.............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh	; b016  ................
	defb 0dch,0bah,098h,076h,054h,032h,010h,0feh,0cfh,0ech,0efh,0ffh,0cdh,0ddh,0bch,0ddh	; b026  ...vT2..........
	defb 0ddh,0a9h,077h,055h,033h,020h,0fdh,0ddh,0ddh,0c9h,063h,000h,0fdh,0ddh,0ddh,0dch	; b036  ..wU3 ....c.....
	defb 0b9h,063h,010h,0edh,0ddh,0ddh,0ddh,0cbh,097h,053h,000h,0edh,0ddh,0ddh,0ddh,0ddh	; b046  .c.......S......
	defb 0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0cch,0bbh,0a9h,087h,065h,043h,000h,0edh,0ddh,0ddh	; b056  ..........eC....
	defb 0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh	; b066  ................
	defb 0ddh,0ddh,0cbh,0a9h,087h,065h,054h,032h,000h,0cdh,0cch,0cch,0cch,0cch,0bbh,0aah	; b076  .....eT2........
	defb 0a9h,087h,065h,043h,000h,000h,0cch,0bbh,0aah,099h,088h,076h,054h,032h,000h,0dch	; b086  ..eC.......vT2..
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cbh,0a9h,087h,065h,043h,021h,000h,0dbh,0bbh,084h	; b096  .........eC!....
	defb 000h,0dbh,0bbh,0bbh,0bbh,084h,000h,0dch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; b0a6  ................
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; b0b6  ................
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; b0c6  ................
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; b0d6  ................
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cbh,0a9h,087h,065h,043h,021h,000h,0f0h,06dh,023h	; b0e6  .........eC!..m#
	defb 00dh,026h,00dh,024h,00dh,029h,00dh,024h,00dh,032h,00dh,036h,00dh,042h,0ffh,0f0h	; b0f6  .&.$.).$.2.6.B..
	defb 02ch,057h,00ch,055h,00ch,059h,00ch,062h,00ch,066h,00dh,069h,00dh,062h,00dh,059h	; b106  ,W.U.Y.b.f.i.b.Y
	defb 00dh,054h,00dh,050h,00dh,049h,00dh,047h,0ffh,0f0h,06ch,061h,00ch,063h,00ch,046h	; b116  .T.P.I.G..la.c.F
	defb 00ch,049h,00ch,061h,00ch,063h,00ch,046h,00ch,049h,00ch,061h,00ch,063h,00ch,046h	; b126  .I.a.c.F.I.a.c.F
	defb 00ch,049h,00ch,059h,00ch,052h,00ch,046h,00ch,040h,00dh,023h,00dh,025h,00dh,029h	; b136  .I.Y.R.F.@.#.%.)
	defb 00dh,031h,00dh,02bh,00dh,032h,00dh,035h,0ffh,0f0h,06dh,00fh,002h,00dh,00fh,009h	; b146  .1.+.2.5..m.....
	defb 00dh,047h,00dh,039h,00dh,052h,00dh,059h,00dh,062h,00dh,066h,0ffh,0f0h,06dh,045h	; b156  .G.9.R.Y.b.f..mE
	defb 00ch,042h,00dh,00fh,01dh,00dh,00fh,01ah,00dh,039h,00dh,036h,0ffh,0f0h,06ch,00fh	; b166  .B.......9.6..l.
	defb 01dh,00ch,00fh,01ah,00ch,00fh,01dh,00ch,00fh,01ah,00ch,00fh,01dh,006h,00fh,009h	; b176  ................
	defb 00ch,00fh,008h,00ch,00fh,006h,00ch,00fh,004h,00ch,00fh,003h,00ah,00fh,001h,0ffh	; b186  ................
	defb 0f0h,07dh,065h,00dh,069h,00dh,072h,00ah,076h,00ah,076h,00ah,076h,00ah,076h,00ah	; b196  .}e.i.r.v.v.v.v.
	defb 076h,0ffh,0f0h,06ch,068h,00ch,065h,00ch,062h,00ch,068h,00ch,072h,00ah,032h,00ah	; b1a6  v..lh.e.b.h.r.2.
	defb 033h,00ah,032h,00ah,033h,00ah,032h,00dh,033h,00dh,032h,00dh,033h,00dh,032h,00ch	; b1b6  3.2.3.2.3.2.3.2.
	defb 036h,00ch,039h,00ch,042h,00ch,046h,00ch,049h,00ch,052h,00ch,056h,00ch,059h,00ch	; b1c6  6.9.B.F.I.R.V.Y.
	defb 062h,00ch,066h,006h,069h,0ffh,0f0h,02ch,075h,00ch,057h,00ch,078h,00ch,057h,00dh	; b1d6  b.f.i..,u.W.x.W.
	defb 045h,00dh,052h,00dh,05ah,00dh,062h,00dh,05ah,00dh,052h,00dh,045h,00dh,039h,0ffh	; b1e6  E.R.Z.b.Z.R.E.9.
	defb 0f0h,06ch,038h,00dh,024h,00ch,038h,00dh,024h,00ch,038h,00dh,024h,00ch,038h,00dh	; b1f6  .l8.$.8.$.8.$.8.
	defb 024h,00ch,038h,00dh,030h,00dh,021h,00dh,030h,00dh,024h,00dh,030h,00dh,022h,00dh	; b206  $.8.0.!.0.$.0.".
	defb 030h,00dh,021h,00dh,030h,00dh,024h,00dh,030h,00dh,022h,00dh,030h,00dh,021h,00dh	; b216  0.!.0.$.0.".0.!.
	defb 030h,00dh,024h,00dh,030h,00dh,022h,00dh,030h,00dh,021h,00dh,030h,00dh,024h,00dh	; b226  0.$.0.".0.!.0.$.
	defb 030h,00dh,022h,00dh,030h,00dh,021h,00dh,030h,00dh,030h,00dh,030h,00dh,032h,00dh	; b236  0.".0.!.0.0.0.2.
	defb 023h,00dh,035h,00dh,026h,0ffh,0f0h,02dh,067h,00dh,057h,006h,070h,0ffh,0f0h,04dh	; b246  #.5.&..-g.W.p..M
	defb 068h,00dh,058h,00dh,071h,00dh,075h,0ffh,026h,022h,026h,022h,026h,022h,026h,022h	; b256  h.X.q.u.&"&"&"&"
	defb 028h,020h,028h,021h,026h,022h,026h,022h,026h,022h,0ffh,026h,023h,026h,023h,026h	; b266  ( (!&"&"&".&#&#&
	defb 023h,028h,033h,026h,023h,026h,023h,028h,023h,026h,033h,026h,023h,0ffh,028h,022h	; b276  #(3&#&#(#&3&#.("
	defb 008h,028h,022h,0ffh,036h,022h,046h,039h,046h,042h,046h,039h,046h,046h,046h,042h	; b286  .(".6"F9FBF9FFFB
	defb 0ffh,036h,029h,046h,039h,046h,041h,046h,039h,046h,045h,046h,041h,0ffh,036h,027h	; b296  .6)F9FAF9FEFA.6'
	defb 046h,037h,046h,03bh,046h,037h,046h,042h,046h,03bh,0ffh,036h,029h,046h,039h,046h	; b2a6  F7F.F7FBF..6)F9F
	defb 041h,046h,039h,046h,044h,046h,041h,0ffh,036h,029h,046h,039h,046h,041h,046h,037h	; b2b6  AF9FDFA.6)F9FAF7
	defb 046h,042h,046h,03bh,0ffh,036h,02bh,046h,036h,046h,03bh,046h,036h,046h,043h,046h	; b2c6  FBF..6+F6F.F6FCF
	defb 03bh,0ffh,046h,046h,004h,046h,046h,006h,048h,039h,048h,039h,006h,048h,039h,048h	; b2d6  ..FF.FF.H9H9.H9H
	defb 039h,0ffh,093h,047h,094h,046h,093h,047h,0ffh,004h,046h,052h,006h,054h,052h,004h	; b2e6  9..G.F.G..FR.TR.
	defb 046h,051h,006h,054h,051h,0ffh,094h,052h,046h,049h,006h,046h,049h,006h,094h,049h	; b2f6  FQ.TQ..RFI.FI..I
	defb 046h,052h,006h,046h,051h,006h,094h,052h,046h,04bh,006h,046h,047h,006h,094h,047h	; b306  FR.FQ..RFK.FG..G
	defb 046h,046h,006h,046h,047h,006h,046h,049h,046h,048h,046h,049h,046h,04bh,054h,051h	; b316  FF.FG.FIFHFIFKTQ
	defb 094h,051h,046h,054h,006h,046h,052h,006h,063h,051h,046h,052h,046h,054h,046h,056h	; b326  .QFT.FR.cQFRFTFV
	defb 094h,057h,046h,054h,006h,046h,054h,006h,0ffh,092h,056h,094h,056h,094h,056h,094h	; b336  .WFT.FT...V.V.V.
	defb 052h,094h,059h,046h,056h,006h,046h,056h,006h,046h,056h,006h,046h,056h,046h,059h	; b346  R.YFV.FV.FV.FVFY
	defb 046h,057h,046h,056h,046h,053h,046h,04bh,094h,052h,046h,04bh,006h,046h,047h,006h	; b356  FWFVFSFK.RFK.FG.
	defb 094h,042h,046h,042h,046h,047h,046h,049h,046h,04bh,046h,049h,006h,046h,049h,046h	; b366  .BFBFGFIFKFI.FIF
	defb 048h,046h,049h,046h,04bh,071h,051h,0ffh,046h,050h,004h,046h,050h,098h,042h,098h	; b376  HFIFKqQ.FP.FP.B.
	defb 043h,098h,042h,098h,043h,098h,042h,098h,043h,098h,042h,098h,043h,0ffh,063h,050h	; b386  C.B.C.B.C.B.C.cP
	defb 062h,04ah,006h,063h,050h,054h,052h,054h,050h,046h,04ah,0ffh,004h,046h,056h,006h	; b396  bJ.cPTRTPFJ..FV.
	defb 054h,056h,004h,046h,055h,006h,054h,055h,0ffh,063h,056h,046h,055h,046h,056h,046h	; b3a6  TV.FU.TU.cVFUFVF
	defb 055h,054h,056h,046h,057h,006h,046h,059h,006h,063h,05bh,046h,05ah,046h,05bh,046h	; b3b6  UTVFW.FY.c[FZF[F
	defb 05ah,054h,05bh,046h,061h,006h,046h,062h,006h,046h,061h,046h,060h,046h,061h,046h	; b3c6  ZT[Fa.Fb.FaF`FaF
	defb 062h,054h,064h,054h,059h,046h,067h,006h,046h,066h,006h,063h,064h,046h,062h,046h	; b3d6  bTdTYFg.Ff.cdFbF
	defb 061h,046h,062h,062h,061h,054h,059h,0ffh,062h,059h,054h,059h,054h,059h,054h,056h	; b3e6  aFbbaTY.bYTYTYTV
	defb 054h,062h,046h,061h,006h,046h,05bh,006h,046h,05ah,006h,071h,05bh,046h,062h,046h	; b3f6  TbFa.F[.FZ.q[FbF
	defb 061h,046h,05bh,046h,061h,046h,05bh,046h,059h,046h,057h,046h,056h,046h,054h,046h	; b406  aF[FaF[FYFWFVFTF
	defb 056h,046h,054h,046h,052h,054h,051h,046h,052h,006h,046h,053h,006h,071h,054h,0ffh	; b416  VFTFRTQFR.FS.qT.
	defb 0fch,002h,0fdh,004h,05eh,0b2h,0fdh,004h,071h,0b2h,0ffh,0fdh,004h,0d8h,0b2h,0fbh	; b426  ....^...q.......
	defb 001h,001h,001h,001h,0fdh,004h,0e8h,0b2h,0ffh,00ah,0fbh,001h,001h,001h,001h,0fdh	; b436  ................
	defb 004h,07eh,0b3h,0fdh,002h,094h,0b3h,0ffh,006h,026h,022h,026h,032h,028h,022h,028h	; b446  .~.......&"&2("(
	defb 022h,028h,030h,028h,030h,026h,020h,028h,030h,028h,020h,026h,02ah,026h,029h,0fbh	; b456  "(0(0& (0( &*&).
	defb 001h,001h,001h,002h,02dh,053h,02dh,050h,02dh,059h,02dh,056h,02dh,055h,02dh,052h	; b466  ....-S-P-Y-V-U-R
	defb 02dh,05ah,02dh,057h,02dh,053h,02dh,050h,02dh,059h,02dh,056h,02dh,055h,02dh,052h	; b476  -Z-W-S-P-Y-V-U-R
	defb 02dh,05ah,02dh,057h,0fbh,000h,026h,029h,026h,022h,0ffh,006h,048h,049h,008h,048h	; b486  -Z-W..&)&"..HI.H
	defb 059h,008h,055h,052h,048h,054h,048h,057h,008h,048h,057h,048h,056h,046h,055h,048h	; b496  Y.URHTHW.HWHVFUH
	defb 056h,005h,048h,049h,008h,048h,049h,008h,0ffh,00ah,0fbh,001h,001h,001h,001h,048h	; b4a6  V.HI.HI........H
	defb 050h,048h,051h,048h,052h,008h,048h,062h,008h,055h,056h,048h,057h,048h,060h,008h	; b4b6  PHQHR.Hb.UVHWH`.
	defb 048h,05ah,048h,059h,046h,058h,048h,059h,006h,09ah,049h,09ah,051h,09ah,054h,09ah	; b4c6  HZHYFXHY..I.Q.T.
	defb 059h,008h,048h,052h,008h,0ffh,026h,022h,028h,022h,028h,032h,028h,031h,028h,032h	; b4d6  Y.HR..&"("(2(1(2
	defb 026h,027h,028h,027h,028h,037h,028h,036h,028h,037h,026h,029h,028h,029h,036h,029h	; b4e6  &'('(7(6(7&)()6)
	defb 028h,029h,028h,029h,006h,036h,022h,008h,0ffh,048h,052h,008h,048h,052h,046h,052h	; b4f6  ()().6"..HR.HRFR
	defb 048h,052h,048h,052h,008h,048h,052h,046h,052h,048h,052h,048h,054h,008h,048h,045h	; b506  HRHR.HRFRHRHT.HE
	defb 046h,046h,048h,045h,048h,046h,006h,046h,039h,008h,0ffh,00ah,0fbh,001h,001h,001h	; b516  FFHEHF.F9.......
	defb 001h,048h,056h,008h,048h,056h,046h,055h,048h,056h,048h,057h,008h,048h,057h,046h	; b526  .HV.HVFUHVHW.HWF
	defb 056h,048h,057h,048h,059h,008h,048h,048h,046h,049h,048h,048h,048h,049h,006h,046h	; b536  VHWHY.HHFIHHHI.F
	defb 042h,008h,0ffh,0fch,002h,0fdh,001h,08ah,0b2h,0fdh,001h,097h,0b2h,0fdh,001h,08ah	; b546  B...............
	defb 0b2h,0fdh,001h,097h,0b2h,0fdh,002h,08ah,0b2h,0fdh,002h,0a4h,0b2h,0fdh,001h,0b1h	; b556  ................
	defb 0b2h,0fdh,002h,0beh,0b2h,0fdh,001h,0b1h,0b2h,0fdh,002h,08ah,0b2h,0fdh,002h,0a4h	; b566  ................
	defb 0b2h,0fdh,001h,0b1h,0b2h,0fdh,002h,0beh,0b2h,0fdh,001h,0b1h,0b2h,0fdh,002h,08ah	; b576  ................
	defb 0b2h,0fdh,002h,0cbh,0b2h,0fdh,002h,0a4h,0b2h,0fdh,002h,0b1h,0b2h,0fdh,002h,08ah	; b586  ................
	defb 0b2h,0fdh,002h,0cbh,0b2h,0fdh,002h,0a4h,0b2h,0fdh,002h,0b1h,0b2h,0ffh,0fdh,002h	; b596  ................
	defb 0efh,0b2h,0fdh,002h,0fch,0b2h,0fdh,002h,03fh,0b3h,0ffh,00ah,0fbh,001h,001h,001h	; b5a6  ........?.......
	defb 001h,0fdh,002h,0a2h,0b3h,0fdh,002h,0afh,0b3h,0fdh,002h,0eeh,0b3h,0ffh,0fdh,004h	; b5b6  ................
	defb 084h,0b2h,028h,029h,008h,028h,029h,028h,029h,028h,030h,028h,031h,028h,032h,006h	; b5c6  ..().()()(0(1(2.
	defb 026h,022h,008h,0ffh,048h,059h,008h,048h,059h,048h,059h,008h,048h,059h,046h,059h	; b5d6  &"..HY.HYHY.HYFY
	defb 048h,058h,046h,057h,048h,056h,005h,048h,039h,048h,040h,048h,041h,048h,042h,006h	; b5e6  HXFWHV.H9H@HAHB.
	defb 048h,059h,006h,0ffh,00ah,0fbh,001h,001h,001h,001h,048h,050h,008h,048h,049h,048h	; b5f6  HY........HP.HIH
	defb 050h,008h,048h,052h,048h,049h,008h,048h,050h,048h,052h,008h,048h,050h,048h,039h	; b606  P.HRHI.HPHR.HPH9
	defb 008h,048h,039h,048h,055h,048h,054h,048h,053h,048h,052h,006h,048h,062h,006h,0ffh	; b616  .H9HUHTHSHR.Hb..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; b626  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b636  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b646  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; b656  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b666  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b676  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; b686  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b696  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; b6a6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6b6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; b6d6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6f6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; b706  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b716  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; b726  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b736  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b746  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; b756  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b766  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b776  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; b786  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b796  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; b7a6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7b6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; b7d6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7f6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; b806  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b816  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; b826  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b836  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b846  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; b856  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b866  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b876  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; b886  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b896  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; b8a6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8b6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; b8d6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8f6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; b906  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b916  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; b926  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b936  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b946  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; b956  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b966  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b976  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; b986  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b996  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; b9a6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9b6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; b9d6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; b9f6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba06  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; ba16  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba26  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba36  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; ba46  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba56  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; ba66  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba76  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba86  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; ba96  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; baa6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bab6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; bac6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bad6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; bae6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; baf6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; bb06  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb16  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; bb26  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb36  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb46  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; bb56  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb66  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb76  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; bb86  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb96  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; bba6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbb6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbc6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; bbd6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbe6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbf6  ..........
