; ==========================================================================
; QUINPL - disquete MSX2+ - musica_psg_8
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a400


; ======================================================================
; CODIGO 0xa400..0xade6  (2534 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== El motor del PSG =====
; ----------------------------------------------------------------------
psg:		; Un cuadro sin MSX-MUSIC: el efecto pedido (0xAD31) y la musica pedida (0xAD5C), las tres pistas de 0xBE20/0xBE40/0xBE60 y el canal de efectos de 0xBE80, y todo al PSG [b14:664E]
	ld a,(0bdd0h)		;a400   ; 0xBDD0 efecto pedido
	and a			;a403
	jr z,psg_musica		;a404
	ld a,(0bdd0h)		;a406   ; 0xBDD0 efecto pedido
	ld (0bdd1h),a		;a409   ; 0xBDD1 efecto sonando
	xor a			;a40c
	ld (0bdd0h),a		;a40d   ; 0xBDD0 efecto pedido
	call psg_empieza_efecto		;a410   ; psg_empieza_efecto: Empieza el efecto 0xBDD1
psg_musica:		; La musica pedida si gana a la que suena [b14:6661]
	ld a,(0bdd2h)		;a413   ; 0xBDD2 musica pedida
	and a			;a416
	jr z,psg_pistas		;a417
	ld a,(0bdd3h)		;a419   ; 0xBDD3 musica sonando
	and a			;a41c
	jr z,psg_musica_nueva		;a41d
	ld b,a			;a41f
	ld a,(0bdd2h)		;a420   ; 0xBDD2 musica pedida
	cp b			;a423
	jr c,psg_musica_empieza		;a424
	jr psg_pistas		;a426
psg_musica_nueva:		; La pedida [b14:6676]
	ld a,(0bdd2h)		;a428   ; 0xBDD2 musica pedida
psg_musica_empieza:		; Pasa a sonar y empieza [b14:6679]
	ld (0bdd3h),a		;a42b   ; 0xBDD3 musica sonando
	xor a			;a42e
	ld (0bdd2h),a		;a42f   ; 0xBDD2 musica pedida
	call psg_empieza_musica		;a432   ; psg_empieza_musica: Empieza la musica 0xBDD3
psg_pistas:		; Las tres pistas: leer (0xA928) y la envolvente del tono (0xA8B8) [b14:6683]
	di			;a435
	ld iy,0be20h		;a436   ; 0xBE20 canal A: estado
	call psg_pista		;a43a   ; psg_pista: Si toca
	call envolvente		;a43d   ; envolvente: La envolvente de tono del canal IY
	ld iy,0be40h		;a440   ; 0xBE40 canal B: estado
	call psg_pista		;a444   ; psg_pista: Si toca
	call envolvente		;a447   ; envolvente: La envolvente de tono del canal IY
	ld iy,0be60h		;a44a   ; 0xBE60 canal C: estado
	call psg_pista		;a44e   ; psg_pista: Si toca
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
	jr nc,fundido_paso		;a4ad
	ld a,003h		;a4af
fundido_paso:		; Paso siguiente [b14:66FF]
	inc a			;a4b1
	ld (0be1fh),a		;a4b2   ; 0xBE1F fundido: pasos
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
eco:		; El eco: 0xBE39 cuenta la posicion en el bufer de 0xBF00; los canales B y C repiten al A unos cuadros mas tarde (0xBE59, 0xBE79) [b14:671E]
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
	jr c,eco_c_pon		;a500
	add a,008h		;a502
eco_c_pon:		; El del canal C: 4 cuadros [b14:6752]
	ld (0be79h),a		;a504   ; 0xBE79 eco: retraso del C
psg_canal_a:		; El canal A: tono, volumen y mezclador (0xBE04-0xBE06) segun su estado [b14:6755]
	ld a,(0be20h)		;a507   ; 0xBE20 canal A: estado
	and a			;a50a
	jr nz,psg_canal_a_nota		;a50b
	ld (0be04h),a		;a50d   ; 0xBE04 canal A: volumen
	jr psg_canal_b		;a510
psg_canal_a_nota:		; Al empezar nota: volumen y frecuencia [b14:6760]
	cp 002h		;a512
	jr nz,psg_canal_a_sigue		;a514
	inc a			;a516
	ld (0be20h),a		;a517   ; 0xBE20 canal A: estado
	ld a,(0be2fh)		;a51a   ; 0xBE2F canal A: volumen
	ld (0be04h),a		;a51d   ; 0xBE04 canal A: volumen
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
	ld (0be0dh),a		;a54b   ; 0xBE0D canal A: volumen escrito (0xFF: reescribir)
	ld (0be17h),a		;a54e   ; 0xBE17 el mezclador cambio
	jr psg_canal_b		;a551
psg_canal_a_sigue:		; Solo el volumen [b14:67A1]
	ld a,(0be2fh)		;a553   ; 0xBE2F canal A: volumen
	ld (0be04h),a		;a556   ; 0xBE04 canal A: volumen
psg_canal_b:		; El canal B: el efecto (0xBE80) le gana a la musica (0xBE40) [b14:67A7]
	ld a,(0be80h)		;a559   ; 0xBE80 efecto: estado
	and a			;a55c
	jr nz,psg_canal_b_efecto		;a55d
	ld a,(0be40h)		;a55f   ; 0xBE40 canal B: estado
	and a			;a562
	jr nz,psg_canal_b_musica		;a563
	xor a			;a565
	ld (0be07h),a		;a566   ; 0xBE07 canal B: volumen
	jp psg_canal_c		;a569   ; psg_canal_c: El canal C
psg_canal_b_musica:		; La musica [b14:67BA]
	ld a,(0be15h)		;a56c   ; 0xBE15 el efecto acabo
	and a			;a56f
	jr z,psg_canal_b_estado		;a570
	xor a			;a572
	ld (0be15h),a		;a573   ; 0xBE15 el efecto acabo
	ld a,(0be40h)		;a576   ; 0xBE40 canal B: estado
	cp 002h		;a579
	jr z,psg_canal_b_nota		;a57b
	jr psg_canal_b_pon		;a57d
psg_canal_b_estado:		; Estado [b14:67CD]
	ld a,(0be40h)		;a57f   ; 0xBE40 canal B: estado
	cp 002h		;a582
	jr nz,psg_canal_b_sigue		;a584
psg_canal_b_nota:		; Nota nueva [b14:67D4]
	inc a			;a586
	ld (0be40h),a		;a587   ; 0xBE40 canal B: estado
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
	jr psg_canal_c		;a5c1
psg_canal_b_sigue:		; Solo el volumen [b14:6811]
	ld a,(0be4fh)		;a5c3   ; 0xBE4F canal B: volumen
	ld (0be07h),a		;a5c6   ; 0xBE07 canal B: volumen
	jr psg_canal_c		;a5c9
psg_canal_b_efecto:		; El efecto en el canal B [b14:6819]
	cp 002h		;a5cb
	jr nz,psg_canal_b_efecto_sigue		;a5cd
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
psg_canal_b_efecto_sigue:		; Volumen del efecto [b14:6843]
	ld a,(0be8fh)		;a5f5   ; 0xBE8F efecto: volumen
	ld (0be07h),a		;a5f8   ; 0xBE07 canal B: volumen
psg_canal_c:		; El canal C: igual que el A [b14:6849]
	ld a,(0be60h)		;a5fb   ; 0xBE60 canal C: estado
	and a			;a5fe
	jr nz,psg_canal_c_nota		;a5ff
	ld (0be0ah),a		;a601   ; 0xBE0A canal C: volumen
	jr psg_escribe_a		;a604
psg_canal_c_nota:		; Nota nueva [b14:6854]
	cp 002h		;a606
	jr nz,psg_canal_c_sigue		;a608
	inc a			;a60a
	ld (0be60h),a		;a60b   ; 0xBE60 canal C: estado
	ld a,(0be6fh)		;a60e   ; 0xBE6F canal C: volumen
	ld (0be0ah),a		;a611   ; 0xBE0A canal C: volumen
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
	jr psg_canal_c_mezcla		;a62e
psg_canal_c_ruido:		; Mezclador [b14:687E]
	ld (0be0ch),a		;a630   ; 0xBE0C canal C: frecuencia (baja)
	ld a,(0bc01h)		;a633   ; 0xBC01 R#7 del PSG (copia)
	set 5,a		;a636
	res 2,a		;a638
psg_canal_c_mezcla:		; Guarda [b14:6888]
	ld (0bc01h),a		;a63a   ; 0xBC01 R#7 del PSG (copia)
	ld a,0ffh		;a63d
	ld (0be0fh),a		;a63f   ; 0xBE0F canal C: volumen escrito
	ld (0be17h),a		;a642   ; 0xBE17 el mezclador cambio
	jr psg_escribe_a		;a645
psg_canal_c_sigue:		; Solo el volumen [b14:6895]
	ld a,(0be6fh)		;a647   ; 0xBE6F canal C: volumen
	ld (0be0ah),a		;a64a   ; 0xBE0A canal C: volumen
psg_escribe_a:		; Al PSG el canal A: frecuencia (con el vibrato, 0xA678), volumen menos el fundido, y al bufer del eco [b14:689B]
	ld iy,0be20h		;a64d   ; 0xBE20 canal A: estado
	ld a,(0be0dh)		;a651   ; 0xBE0D canal A: volumen escrito (0xFF: reescribir)
	cp 0ffh		;a654
	jr z,psg_a_sin_cambio		;a656
	call vibrato_a		;a658   ; vibrato_a: Frecuencia - el vibrato
	ld a,(0be0dh)		;a65b   ; 0xBE0D canal A: volumen escrito (0xFF: reescribir)
	ld b,a			;a65e
	ld a,(0be04h)		;a65f   ; 0xBE04 canal A: volumen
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
	ld a,(0be04h)		;a6d5   ; 0xBE04 canal A: volumen
	ld (0be0dh),a		;a6d8   ; 0xBE0D canal A: volumen escrito (0xFF: reescribir)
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
	ld a,(0be04h)		;a6fb   ; 0xBE04 canal A: volumen
	jr eco_escribe		;a6fe
eco_volumen:		; El volumen del eco, 2 menos [b14:694E]
	ld a,(0be04h)		;a700   ; 0xBE04 canal A: volumen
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
	jr volumen_b		;a771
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
	jr nz,vibrato_b_resta		;a78a
	add hl,de			;a78c
	jr vibrato_b_guarda		;a78d
vibrato_b_resta:		; Resta [b14:69DD]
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
	jr nz,volumen_b		;a7b3
frecuencia_b_pon:		; La de antes [b14:6A03]
	ld a,(0be08h)		;a7b5   ; 0xBE08 canal B: frecuencia (alta)
	ld b,003h		;a7b8
	call psg_escribe		;a7ba   ; psg_escribe: Registro B = A
	ld a,(0be09h)		;a7bd   ; 0xBE09 canal B: frecuencia (baja)
	ld b,002h		;a7c0
	call psg_escribe		;a7c2   ; psg_escribe: Registro B = A
volumen_b:		; R#9 [b14:6A13]
	ld a,(0be1ch)		;a7c5   ; el canal B: volumen - el fundido (como b14:6A13)
	ld b,a			;a7c8
	ld a,(0be07h)		;a7c9   ; 0xBE07 canal B: volumen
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
	jp z,psg_escribe_c		;a7e1   ; psg_escribe_c: El canal C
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
	ld (0be0ah),a		;a7f8   ; 0xBE0A canal C: volumen
	ld a,(hl)			;a7fb
	and 00fh		;a7fc
	ld (0be0bh),a		;a7fe   ; 0xBE0B canal C: frecuencia (alta)
	inc hl			;a801
	ld a,(hl)			;a802
	ld (0be0ch),a		;a803   ; 0xBE0C canal C: frecuencia (baja)
	ld iy,0be60h		;a806   ; 0xBE60 canal C: estado
	jp frecuencia_c_pon		;a80a   ; frecuencia_c_pon: La de antes
psg_escribe_c:		; El canal C [b14:6A5B]
	ld iy,0be60h		;a80d   ; el canal C (como b14:6A5B)
	ld a,(0be0fh)		;a811   ; 0xFF: reescribir
	cp 0ffh		;a814
	jr z,psg_c_sin_cambio		;a816
	call vibrato_c		;a818   ; vibrato del C
	ld a,(0be0fh)		;a81b   ; 0xBE0F canal C: volumen escrito
	ld b,a			;a81e
	ld a,(0be0ah)		;a81f   ; 0xBE0A canal C: volumen
	cp b			;a822
	jr z,psg_ruido		;a823
	jr volumen_c		;a825
vibrato_c:		; Vibrato del C [b14:6A75]
	ld a,(iy+013h)		;a827   ; sin vibrato, nada (como b14:6A75)
	and a			;a82a
	ret z			;a82b
	ld a,(0be0ch)		;a82c   ; la frecuencia del canal C
	ld l,a			;a82f
	ld a,(0be0bh)		;a830   ; 0xBE0B canal C: frecuencia (alta)
	ld h,a			;a833
	ld e,(iy+01ah)		;a834   ; menos el vibrato
	ld d,(iy+01bh)		;a837   ; +0x1B vibrato (alto)
	ld a,(iy+01ch)		;a83a
	and a			;a83d
	jr nz,vibrato_c_resta		;a83e
	add hl,de			;a840
	jr vibrato_c_guarda		;a841
vibrato_c_resta:		; Resta [b14:6A91]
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
psg_c_sin_cambio:		; Sin cambio [b14:6AB1]
	call vibrato_c		;a863   ; vibrato_c: Vibrato del C
	and a			;a866
	jr nz,volumen_c		;a867
frecuencia_c_pon:		; La de antes [b14:6AB7]
	ld a,(0be0bh)		;a869   ; 0xBE0B canal C: frecuencia (alta)
	ld b,005h		;a86c
	call psg_escribe		;a86e   ; psg_escribe: Registro B = A
	ld a,(0be0ch)		;a871   ; 0xBE0C canal C: frecuencia (baja)
	ld b,004h		;a874
	call psg_escribe		;a876   ; psg_escribe: Registro B = A
volumen_c:		; R#10 [b14:6AC7]
	ld a,(0be1ch)		;a879   ; el canal C: volumen - el fundido (como b14:6AC7)
	ld b,a			;a87c
	ld a,(0be0ah)		;a87d   ; 0xBE0A canal C: volumen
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
	jr nc,envolvente_ptr		;a8f5
	inc h			;a8f7   ; acarreo
envolvente_ptr:		; Su puntero [b14:6B46]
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
envolvente_suma:		; Suma [b14:6B67]
	add hl,de			;a91c
	djnz envolvente_suma		;a91d
envolvente_guarda:		; En +0x1A, +0x1B [b14:6B6A]
	ld a,l			;a91f
	ld (iy+01ah),a		;a920   ; +0x1A vibrato (bajo)
	ld a,h			;a923
	ld (iy+01bh),a		;a924   ; +0x1B vibrato (alto)
	ret			;a927

; ----------------------------------------------------------------------
; ===== Leer la pista de un canal del PSG =====
; ----------------------------------------------------------------------
psg_pista:		; Si toca (+0 = 1), lee la pista: ordenes desde 0xF7, notas y silencios [b14:6B73]
	ld a,(iy+000h)		;a928   ; +0x00 estado (0 libre, 1 leer, 2 nota nueva, 3 sonando)
	and a			;a92b
	ret z			;a92c
	cp 001h		;a92d
	jp nz,psg_espera		;a92f   ; psg_espera: Cuenta atras de la nota
	ld e,(iy+001h)		;a932   ; +0x01 pista (baja)
	ld d,(iy+002h)		;a935   ; +0x02 pista (alta)
psg_orden:		; Ordenes (medidas en la cadena de `cp`): 0xFF fin, 0xFE punto de vuelta, 0xFD dos bytes de volumen, 0xFC tempo, 0xFB vibrato, 0xFA eco, 0xF9 envolvente de tono, 0xF8 fundido [b14:6B83]
	ld a,(de)			;a938   ; el byte de la pista
	cp 0ffh		;a939   ; 0xFF fin
	jp z,psg_fin		;a93b   ; psg_fin: 0xFF
	cp 0feh		;a93e   ; 0xFE punto de vuelta
	jp z,psg_salta		;a940   ; psg_salta: 0xFE nn nn
	cp 0fdh		;a943   ; 0xFD volumen
	jp z,psg_volumen_orden		;a945   ; psg_volumen_orden: Orden con dos bytes de volumen
	cp 0fch		;a948   ; 0xFC tempo
	jp z,psg_tempo		;a94a   ; psg_tempo: Tempo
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
	jr nc,psg_silencio_lee		;a99e
	inc h			;a9a0   ; acarreo
psg_silencio_lee:		; Lee [b14:6BEC]
	ld l,a			;a9a1
	ld a,(hl)			;a9a2
psg_silencio_pon:		; Duracion y a esperar [b14:6BEE]
	ld (iy+005h),a		;a9a3   ; +0x05 duracion
	xor a			;a9a6
	jp psg_nota_hecha		;a9a7   ; psg_nota_hecha: +0 = 2 y guarda donde sigue la pista
psg_ruido_nota:		; Nota de ruido (nibble alto 1): la frecuencia del ruido de 0xAE19 [b14:6BF5]
	cp 010h		;a9aa
	jr nz,psg_nota		;a9ac
	ld (iy+00fh),00ah		;a9ae   ; +0x0F volumen
	ld (iy+004h),001h		;a9b2   ; +0x04 envolvente de volumen (alta)
	ld a,(de)			;a9b6
	and 00fh		;a9b7
	cp 00fh		;a9b9
	jr nz,psg_ruido_tabla		;a9bb
	inc de			;a9bd
	ld a,(de)			;a9be
	ld (iy+005h),a		;a9bf   ; +0x05 duracion
	inc de			;a9c2
	ld a,(de)			;a9c3
	ld (iy+003h),a		;a9c4   ; +0x03 envolvente de volumen (baja)
	jp psg_octava		;a9c7   ; psg_octava: La octava
psg_ruido_tabla:		; Tabla del ruido [b14:6C15]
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
	jp psg_duracion_tabla		;a9d9   ; psg_duracion_tabla: De la tabla del tempo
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
	jr nz,psg_duracion_tabla		;aa14
	inc de			;aa16
	ld a,(de)			;aa17
	jp psg_duracion_pon		;aa18   ; psg_duracion_pon: Guarda
psg_duracion_tabla:		; De la tabla del tempo [b14:6C66]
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
	jr nc,psg_duracion_lee		;aa2d
	inc h			;aa2f   ; acarreo
psg_duracion_lee:		; Lee [b14:6C7B]
	ld l,a			;aa30
	ld a,(hl)			;aa31
psg_duracion_pon:		; Guarda [b14:6C7D]
	ld (iy+005h),a		;aa32   ; +0x05 duracion
psg_octava:		; La octava (byte siguiente) y la frecuencia de la nota (0xAE28) [b14:6C80]
	inc de			;aa35   ; el byte de la octava
	ld a,(de)			;aa36
	and 0f0h		;aa37   ; la octava (nibble alto)
	rrca			;aa39
	rrca			;aa3a
	rrca			;aa3b
	and a			;aa3c
	jr nz,psg_frecuencia_tabla		;aa3d   ; distinta de 0: de la tabla
	ld a,(de)			;aa3f   ; 0x0F: la frecuencia viene en la pista
	and 00fh		;aa40
	cp 00fh		;aa42
	jr nz,psg_frecuencia_directa		;aa44
	inc de			;aa46   ; dos bytes de frecuencia
	ld a,(de)			;aa47
	ld (iy+006h),a		;aa48   ; +0x06 frecuencia (baja)
	ld (0be1ah),a		;aa4b   ; 0xBE1A el ruido cambio
	ld (iy+007h),00fh		;aa4e   ; +0x07 frecuencia (alta)
	jp psg_nota_hecha		;aa52   ; psg_nota_hecha: +0 = 2 y guarda donde sigue la pista
psg_frecuencia_directa:		; Frecuencia dada en la pista [b14:6CA0]
	ld (0be12h),a		;aa55   ; 0xBE12 byte de la orden (1)
	inc de			;aa58
	ld a,(de)			;aa59
	jp psg_frecuencia_pon		;aa5a   ; psg_frecuencia_pon: En +6, +7
psg_frecuencia_tabla:		; De la tabla de notas [b14:6CA8]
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
	jr nc,psg_frecuencia_alta		;aa76
	inc h			;aa78   ; acarreo
psg_frecuencia_alta:		; El byte alto [b14:6CC4]
	ld l,a			;aa79
	ld a,(hl)			;aa7a
	ld (0be12h),a		;aa7b   ; 0xBE12 byte de la orden (1)
	inc hl			;aa7e
	ld a,(hl)			;aa7f
psg_frecuencia_pon:		; En +6, +7 [b14:6CCB]
	ld (iy+007h),a		;aa80   ; +0x07 frecuencia (alta)
	ld a,(0be12h)		;aa83   ; 0xBE12 byte de la orden (1)
	ld (iy+006h),a		;aa86   ; +0x06 frecuencia (baja)
psg_nota_hecha:		; +0 = 2 y guarda donde sigue la pista [b14:6CD4]
	ld (iy+000h),002h		;aa89   ; +0x00 estado (0 libre, 1 leer, 2 nota nueva, 3 sonando)
	inc de			;aa8d
	ld a,e			;aa8e
	ld (iy+001h),a		;aa8f   ; +0x01 pista (baja)
	ld a,d			;aa92
	ld (iy+002h),a		;aa93   ; +0x02 pista (alta)
	ret			;aa96
psg_fin:		; 0xFF: repite si quedan vueltas (+0x0C), si no se calla y la musica acaba [b14:6CE2]
	ld a,(iy+010h)		;aa97   ; +0x10 repetir
	and a			;aa9a
	jr z,psg_fin_calla		;aa9b
	ld a,(iy+00ch)		;aa9d   ; +0x0C vueltas que quedan
	sub 001h		;aaa0
	ld (iy+00ch),a		;aaa2   ; +0x0C vueltas que quedan
	and a			;aaa5
	jr z,psg_fin_repite		;aaa6
	ld a,(iy+00dh)		;aaa8
	ld (iy+001h),a		;aaab   ; +0x01 pista (baja)
	ld a,(iy+00eh)		;aaae
	ld (iy+002h),a		;aab1   ; +0x02 pista (alta)
	jp psg_pista		;aab4   ; psg_pista: Si toca
psg_fin_repite:		; Al principio guardado [b14:6D02]
	ld a,(iy+00ah)		;aab7   ; +0x0A vuelta (baja)
	ld (iy+001h),a		;aaba   ; +0x01 pista (baja)
	ld a,(iy+00bh)		;aabd   ; +0x0B vuelta (alta)
	ld (iy+002h),a		;aac0   ; +0x02 pista (alta)
	ld (iy+000h),001h		;aac3   ; +0x00 estado (0 libre, 1 leer, 2 nota nueva, 3 sonando)
	ld (iy+010h),000h		;aac7   ; +0x10 repetir
	jp psg_pista		;aacb   ; psg_pista: Si toca
psg_fin_calla:		; Musica acabada (0xBDD3), mezclador callado, el canal a cero [b14:6D19]
	ld (0bdd3h),a		;aace   ; 0xBDD3 musica sonando
	ld a,0ffh		;aad1
	ld (0bc01h),a		;aad3   ; 0xBC01 R#7 del PSG (copia)
	ld b,060h		;aad6
	push iy		;aad8
	pop hl			;aada   ; HL = la ficha
psg_canal_cero:		; Bucle [b14:6D26]
	ld (hl),000h		;aadb
	inc hl			;aadd
	djnz psg_canal_cero		;aade
	ret			;aae0
psg_salta:		; 0xFE nn nn: el punto de vuelta [b14:6D2C]
	inc de			;aae1
	ld a,(de)			;aae2
	ld (iy+008h),a		;aae3   ; +0x08 principio (bajo)
	ld (iy+001h),a		;aae6   ; +0x01 pista (baja)
	inc de			;aae9
	ld a,(de)			;aaea
	ld (iy+009h),a		;aaeb   ; +0x09 principio (alto)
	ld (iy+002h),a		;aaee   ; +0x02 pista (alta)
	jp psg_pista		;aaf1   ; psg_pista: Si toca
psg_volumen_orden:		; Orden con dos bytes de volumen [b14:6D3F]
	inc de			;aaf4
	ld a,(de)			;aaf5
	ld (0be12h),a		;aaf6   ; 0xBE12 byte de la orden (1)
	inc de			;aaf9
	ld a,(de)			;aafa
	ld (0be13h),a		;aafb   ; 0xBE13 byte de la orden (2)
	inc de			;aafe
	ld a,(de)			;aaff
	ld (0be14h),a		;ab00
	inc de			;ab03
	ld a,e			;ab04
	ld (iy+00ah),a		;ab05   ; +0x0A vuelta (baja)
	ld a,d			;ab08
	ld (iy+00bh),a		;ab09   ; +0x0B vuelta (alta)
	ld a,(0be12h)		;ab0c   ; 0xBE12 byte de la orden (1)
	ld (iy+00ch),a		;ab0f   ; +0x0C vueltas que quedan
	ld a,(0be13h)		;ab12   ; 0xBE13 byte de la orden (2)
	ld (iy+001h),a		;ab15   ; +0x01 pista (baja)
	ld (iy+00dh),a		;ab18
	ld a,(0be14h)		;ab1b
	ld (iy+002h),a		;ab1e   ; +0x02 pista (alta)
	ld (iy+00eh),a		;ab21
	ld (iy+010h),001h		;ab24   ; +0x10 repetir
	jp psg_pista		;ab28   ; psg_pista: Si toca
psg_tempo:		; Tempo (0xBE19) [b14:6D76]
	inc de			;ab2b
	ld a,(de)			;ab2c
	ld (0be19h),a		;ab2d   ; 0xBE19 tempo
	inc de			;ab30
	jp psg_orden		;ab31   ; psg_orden: Ordenes
psg_vibrato:		; Vibrato: cuanto (+0x13), si se queda (+0x12) y su velocidad [b14:6D7F]
	inc de			;ab34
	ld a,(de)			;ab35
	and 00fh		;ab36
	ld (iy+013h),a		;ab38   ; +0x13 vibrato
	and a			;ab3b
	jr nz,psg_vibrato_pon		;ab3c
	ld (iy+013h),a		;ab3e   ; +0x13 vibrato
	ld (iy+012h),a		;ab41   ; +0x12 vibrato fijo
	jr psg_orden_sigue		;ab44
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
psg_orden_sigue:		; Byte siguiente [b14:6DA9]
	inc de			;ab5e
	jp psg_orden		;ab5f   ; psg_orden: Ordenes
psg_eco:		; Eco: el retraso (+0x1F) y el bufer a cero [b14:6DAD]
	inc de			;ab62
	ld a,(de)			;ab63
	and a			;ab64
	jr nz,psg_eco_pon		;ab65
	ld (iy+01fh),a		;ab67   ; +0x1F retraso del eco
	ld (iy+013h),a		;ab6a   ; +0x13 vibrato
	jr psg_orden_sigue		;ab6d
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
	jr psg_orden_sigue		;ab98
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
	jr nz,psg_fundido_pon		;abbb
	ld (0be1ch),a		;abbd   ; 0xBE1C fundido: lo que se resta
	ld (0be1eh),a		;abc0   ; 0xBE1E fundido: cuadros
	ld (0be1fh),a		;abc3   ; 0xBE1F fundido: pasos
psg_fundido_pon:		; Guarda [b14:6E11]
	ld (0be1dh),a		;abc6   ; 0xBE1D tipo de fundido
	inc de			;abc9
	jp psg_orden		;abca   ; psg_orden: Ordenes
psg_duracion_ruido:		; Cuenta atras de la nota de ruido [b14:6E18]
	ld a,(iy+005h)		;abcd   ; +0x05 duracion
	sub 001h		;abd0
	ld (iy+005h),a		;abd2   ; +0x05 duracion
	and a			;abd5
	jr nz,psg_volumen_env		;abd6
	ld (iy+000h),001h		;abd8   ; +0x00 estado (0 libre, 1 leer, 2 nota nueva, 3 sonando)
	call psg_volumen_env_paso		;abdc   ; psg_volumen_env_paso: Paso siguiente
	jp psg_efecto_pista		;abdf   ; psg_efecto_pista: La pista del canal de efectos
psg_espera:		; Cuenta atras de la nota; al acabar, a leer [b14:6E2D]
	ld a,(iy+005h)		;abe2   ; +0x05 duracion
	sub 001h		;abe5
	ld (iy+005h),a		;abe7   ; +0x05 duracion
	and a			;abea
	jr nz,psg_volumen_env		;abeb
	ld (iy+000h),001h		;abed   ; +0x00 estado (0 libre, 1 leer, 2 nota nueva, 3 sonando)
	jp psg_pista		;abf1   ; psg_pista: Si toca
psg_volumen_env:		; La envolvente de volumen (+3, +4: puntero; +0x11 el paso) [b14:6E3F]
	ld a,(iy+004h)		;abf4   ; +0x04 envolvente de volumen (alta)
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
	jp z,psg_efecto_fin		;ac58   ; psg_efecto_fin: Fin del efecto
	cp 0feh		;ac5b   ; 0xFE vuelta
	jp z,psg_efecto_vuelta		;ac5d   ; psg_efecto_vuelta: 0xFE en el efecto
	cp 0fdh		;ac60   ; 0xFD volumen
	jp z,psg_efecto_volumen_orden		;ac62   ; psg_efecto_volumen_orden: 0xFD en el efecto
	cp 0f0h		;ac65   ; 0xF0: nota de ruido
	jr nz,psg_efecto_duracion		;ac67
	inc de			;ac69
	ld a,(de)			;ac6a
	and 0f0h		;ac6b   ; la nota (nibble alto)
	rrca			;ac6d
	rrca			;ac6e
	rrca			;ac6f
	ld hl,0af68h		;ac70
	add a,l			;ac73   ; HL + A
	jr nc,psg_efecto_volumen		;ac74
	inc h			;ac76   ; acarreo
psg_efecto_volumen:		; Volumen del efecto [b14:6EC2]
	ld l,a			;ac77   ; los dos bytes de volumen del efecto (como b14:6EC2)
	ld a,(hl)			;ac78
	ld (0be10h),a		;ac79   ; 0xBE10 volumen de la nota (1)
	inc hl			;ac7c
	ld a,(hl)			;ac7d
	ld (0be11h),a		;ac7e   ; 0xBE11 volumen de la nota (2)
	ld hl,(0be10h)		;ac81   ; su envolvente
	ld a,(hl)			;ac84
	and 0f0h		;ac85
	rrca			;ac87   ; nibble alto
	rrca			;ac88
	rrca			;ac89
	rrca			;ac8a   ; abajo
	ld (iy+00fh),a		;ac8b   ; +0x0F volumen
	ld a,(0be10h)		;ac8e   ; 0xBE10 volumen de la nota (1)
	ld (iy+003h),a		;ac91   ; +0x03 envolvente de volumen (baja)
	ld a,(0be11h)		;ac94   ; 0xBE11 volumen de la nota (2)
	ld (iy+004h),a		;ac97   ; +0x04 envolvente de volumen (alta)
psg_efecto_duracion:		; Duracion [b14:6EE5]
	jp psg_duracion		;ac9a   ; psg_duracion: La duracion
psg_efecto_fin:		; Fin del efecto [b14:6EE8]
	ld a,(iy+010h)		;ac9d   ; fin del efecto: si repite (+0x10), otra vuelta (como b14:6EE8)
	and a			;aca0
	jr z,psg_efecto_acaba		;aca1
	ld a,(iy+00ch)		;aca3   ; vueltas - 1
	sub 001h		;aca6
	ld (iy+00ch),a		;aca8   ; +0x0C vueltas que quedan
	and a			;acab
	jr z,psg_efecto_repite		;acac   ; a 0: acaba
	ld a,(iy+00dh)		;acae
	ld (iy+001h),a		;acb1   ; +0x01 pista (baja)
	ld a,(iy+00eh)		;acb4
	ld (iy+002h),a		;acb7   ; +0x02 pista (alta)
	jp psg_efecto_pista		;acba   ; psg_efecto_pista: La pista del canal de efectos
psg_efecto_repite:		; El efecto vuelve a empezar [b14:6F08]
	ld a,(iy+00ah)		;acbd   ; al principio guardado (como b14:6F08)
	ld (iy+001h),a		;acc0   ; +0x01 pista (baja)
	ld a,(iy+00bh)		;acc3   ; +0x0B vuelta (alta)
	ld (iy+002h),a		;acc6   ; +0x02 pista (alta)
	ld (iy+000h),001h		;acc9   ; a leer
	ld (iy+010h),000h		;accd   ; +0x10 repetir
	jp psg_efecto_pista		;acd1   ; psg_efecto_pista: La pista del canal de efectos
psg_efecto_acaba:		; Efecto acabado (0xBDD1 = 0) y el canal B vuelve a la musica (0xBE15) [b14:6F1F]
	xor a			;acd4
	ld (0bdd1h),a		;acd5   ; 0xBDD1 efecto sonando
	inc a			;acd8
	ld (0be15h),a		;acd9   ; 0xBE15 el efecto acabo
	ld b,020h		;acdc
	push iy		;acde
	pop hl			;ace0   ; HL = la ficha
psg_efecto_cero:		; Bucle [b14:6F2C]
	ld (hl),000h		;ace1
	inc hl			;ace3
	djnz psg_efecto_cero		;ace4
	ret			;ace6
psg_efecto_vuelta:		; 0xFE en el efecto [b14:6F32]
	inc de			;ace7   ; 0xFE en el efecto: nuevo principio (como b14:6F32)
	ld a,(de)			;ace8
	ld (iy+008h),a		;ace9   ; +0x08 principio (bajo)
	ld (iy+001h),a		;acec   ; +0x01 pista (baja)
	inc de			;acef   ; y sigue alli
	ld a,(de)			;acf0
	ld (iy+009h),a		;acf1   ; +0x09 principio (alto)
	ld (iy+002h),a		;acf4   ; +0x02 pista (alta)
	jp psg_efecto_pista		;acf7   ; psg_efecto_pista: La pista del canal de efectos
psg_efecto_volumen_orden:		; 0xFD en el efecto [b14:6F45]
	inc de			;acfa   ; 0xFD en el efecto: dos bytes de volumen (como b14:6F45)
	ld a,(de)			;acfb   ; primer byte de volumen
	ld (0be12h),a		;acfc   ; 0xBE12 byte de la orden (1)
	inc de			;acff
	ld a,(de)			;ad00   ; segundo
	ld (0be13h),a		;ad01   ; 0xBE13 byte de la orden (2)
	inc de			;ad04   ; y otro
	ld a,(de)			;ad05
	ld (0be14h),a		;ad06
	inc de			;ad09
	ld a,e			;ad0a
	ld (iy+00ah),a		;ad0b   ; +0x0A vuelta (baja)
	ld a,d			;ad0e
	ld (iy+00bh),a		;ad0f   ; +0x0B vuelta (alta)
	ld a,(0be12h)		;ad12   ; 0xBE12 byte de la orden (1)
	ld (iy+00ch),a		;ad15   ; +0x0C vueltas que quedan
	ld a,(0be13h)		;ad18   ; 0xBE13 byte de la orden (2)
	ld (iy+001h),a		;ad1b   ; +0x01 pista (baja)
	ld (iy+00dh),a		;ad1e
	ld a,(0be14h)		;ad21
	ld (iy+002h),a		;ad24   ; +0x02 pista (alta)
	ld (iy+00eh),a		;ad27
	ld (iy+010h),001h		;ad2a   ; +0x10 repetir
	jp psg_efecto_pista		;ad2e   ; psg_efecto_pista: La pista del canal de efectos
psg_empieza_efecto:		; Empieza el efecto 0xBDD1: el canal 0xBE80 a cero y su pista (0xAA49) [b14:6F7C]
	ld hl,0be80h		;ad31   ; 0xBE80 efecto: estado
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
	jr nz,psg_registro_b		;ada7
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
psg_registro_b:		; Registro B [b14:7000]
	ld a,b			;adb5
psg_wrtpsg:		; WRTPSG (registro A, valor E) [b14:7001]
	jp 00093h		;adb6   ; BIOS WRTPSG - Writes data to PSG-register
psg_escribe:		; Registro B = A [b14:7004]
	ld e,a			;adb9
	ld a,b			;adba
	jr psg_wrtpsg		;adbb
psg_escribe_mas1:		; Registro B + 1 = A: sin llamadas en el disco (el motor de sonido del cartucho lo trae igual, b14:7008)
	ld e,a			;adbd
	ld a,b			;adbe
	inc a			;adbf
	jr psg_wrtpsg		;adc0
psg_mezclador_pon:		; R#7 = (A & 0x3F) | 0x80 [b14:700D]
	and 03fh		;adc2
	add a,080h		;adc4
	ld e,a			;adc6
	ld a,007h		;adc7
	jr psg_wrtpsg		;adc9
psg_r6:		; R#6 del PSG (frecuencia del ruido) = A: sin llamadas en el disco
	ld e,a			;adcb
	ld a,006h		;adcc
	jr psg_wrtpsg		;adce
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
; DATOS tablas_tempo: Las duraciones de cada tempo: tres punteros (0xADEC,
;   0xADFB, 0xAE0A) y sus tablas; psg_silencio (0xA997) y 0xAA26 [b14:65E5]
;   0xade6..0xae19  (51 bytes)
DATA_tablas_tempo:
	defb 0ech,0adh,0fbh,0adh,00ah,0aeh,080h,060h,040h,030h,020h,018h,010h,00ch,008h,006h	; ade6  .......`@0 .....
	defb 004h,003h,002h,001h,001h,070h,054h,038h,02ah,01ch,015h,00eh,00ah,007h,005h,003h	; adf6  .....pT8*.......
	defb 002h,001h,001h,001h,060h,048h,030h,024h,018h,012h,00ch,009h,006h,004h,003h,002h	; ae06  ....`H0$........
	defb 001h,001h,001h	; ae16

; ----------------------------------------------------------------------
; DATOS ruido_tabla: Frecuencias del ruido de las notas de ruido [b14:7031]
;   0xae19..0xae28  (15 bytes)
DATA_ruido_tabla:
	defb 050h,040h,02ah,01eh,014h,00fh,00ah,007h,004h,003h,001h,001h,001h,001h,001h	; ae19  P@*............

; ----------------------------------------------------------------------
; DATOS notas_psg: Los periodos del PSG de las notas (doce por octava, dos
;   bytes); psg_frecuencia_lee (0xAA65); 168 de los 184 bytes como el cartucho
;   [b14:7040]
;   0xae28..0xaee0  (184 bytes)
DATA_notas_psg:
	defb 038h,0aeh,038h,0aeh,050h,0aeh,068h,0aeh,080h,0aeh,098h,0aeh,0b0h,0aeh,0c8h,0aeh	; ae28  8.8.P.h.........
	defb 00dh,05dh,00ch,09ch,00bh,0e7h,00bh,03ch,00ah,09bh,00ah,002h,009h,073h,008h,0ebh	; ae38  .].....<.....s..
	defb 008h,06bh,007h,0f2h,007h,080h,007h,014h,006h,0aeh,006h,04eh,005h,0f4h,005h,09eh	; ae48  .k.........N....
	defb 005h,04dh,005h,001h,004h,0b9h,004h,075h,004h,035h,003h,0f9h,003h,0c0h,003h,08ah	; ae58  .M.....u.5......
	defb 003h,057h,003h,027h,002h,0fah,002h,0cfh,002h,0a7h,002h,081h,002h,05dh,002h,03bh	; ae68  .W.'.........]..
	defb 002h,01bh,001h,0fch,001h,0e0h,001h,0c5h,001h,0ach,001h,094h,001h,07dh,001h,068h	; ae78  .............}.h
	defb 001h,053h,001h,040h,001h,02eh,001h,01dh,001h,00dh,000h,0feh,000h,0f0h,000h,0e2h	; ae88  .S.@............
	defb 000h,0d6h,000h,0cah,000h,0beh,000h,0b4h,000h,0aah,000h,0a0h,000h,097h,000h,08fh	; ae98  ................
	defb 000h,087h,000h,07fh,000h,078h,000h,071h,000h,06bh,000h,065h,000h,05fh,000h,05ah	; aea8  .....x.q.k.e._.Z
	defb 000h,055h,000h,050h,000h,04ch,000h,047h,000h,043h,000h,040h,000h,03ch,000h,039h	; aeb8  .U.P.L.G.C.@.<.9
	defb 000h,035h,000h,032h,000h,030h,000h,02dh,000h,02ah,000h,028h,000h,026h,000h,024h	; aec8  .5.2.0.-.*.(.&.$
	defb 000h,022h,000h,020h,000h,01eh,000h,01ch	; aed8  .". ....

; ----------------------------------------------------------------------
; DATOS envolventes_tono: Las envolventes de tono (punteros y pasos),
;   envolvente_ptr (0xA8F9) [b14:70F8]
;   0xaee0..0xaf32  (82 bytes)
DATA_envolventes_tono:
	defb 000h,001h,002h,003h,002h,001h,000h,011h,012h,013h,012h,011h,0fch,0aeh,0fch,0aeh	; aee0  ................
	defb 004h,0afh,00ch,0afh,014h,0afh,01ch,0afh,024h,0afh,02ch,0afh,000h,001h,002h,001h	; aef0  ........$.,.....
	defb 000h,011h,012h,011h,000h,001h,002h,003h,004h,005h,006h,007h,007h,006h,005h,004h	; af00  ................
	defb 003h,002h,001h,000h,000h,011h,012h,013h,014h,015h,016h,017h,017h,016h,015h,014h	; af10  ................
	defb 013h,012h,011h,000h,000h,001h,002h,003h,002h,001h,000h,011h,000h,011h,012h,013h	; af20  ................
	defb 012h,011h	; af30

; ----------------------------------------------------------------------
; DATOS tabla_af32: La tabla de psg_efecto_cero_bucle (0xAD3F): una palabra
;   0x0100 y doce punteros a las pistas
;   0xaf32..0xaf4c  (26 bytes)
DATA_tabla_af32:
	defb 000h,001h,0f3h,0b0h,005h,0b1h,01fh,0b1h,04fh,0b1h,063h,0b1h,073h,0b1h,096h,0b1h	; af32  ........O.c.s...
	defb 0a8h,0b1h,0dch,0b1h,0f6h,0b1h,04ch,0b2h,054h,0b2h	; af42  ......L.T.

; ----------------------------------------------------------------------
; DATOS envolventes_volumen: Los punteros de las envolventes de volumen de
;   psg_nota (0xA9E5) [b14:77E8]
;   0xaf4c..0xaf68  (28 bytes)
DATA_envolventes_volumen:
	defb 03ch,0b0h,042h,0b0h,049h,0b0h,051h,0b0h,063h,0b0h,0adh,0b0h,07fh,0b0h,0adh,0b0h	; af4c  <.B.I.Q.c.......
	defb 08ch,0b0h,095h,0b0h,0a3h,0b0h,0a7h,0b0h,0adh,0b0h,0adh,0b0h	; af5c  ............

; ----------------------------------------------------------------------
; DATOS efectos: Los punteros de los efectos de sonido (psg_efecto_pista,
;   0xAC70) [b14:714A]
;   0xaf68..0xaf7c  (20 bytes)
DATA_efectos:
	defb 0a0h,0afh,0a0h,0afh,0dfh,0afh,0f5h,0afh,0f5h,0afh,000h,0b0h,00bh,0b0h,02dh,0b0h	; af68  ..............-.
	defb 00bh,0b0h,00bh,0b0h	; af78

; ----------------------------------------------------------------------
; DATOS canciones: Las canciones de este modulo: tres pistas cada una
;   (psg_musica_cero, 0xAD6A); solo caben la 0-4: pedir la 5 lee lo que sigue
;   [b14:7818]
;   0xaf7c..0xaf9a  (30 bytes)
DATA_canciones:
	defb 00bh,0b0h,00bh,0b0h,00bh,0b0h,026h,0b4h,031h,0b4h,040h,0b4h,04eh,0b4h,091h,0b4h	; af7c  ......&.1.@.N...
	defb 0b0h,0b4h,0dch,0b4h,0ffh,0b4h,022h,0b5h,0c4h,0b5h,0dah,0b5h,0fbh,0b5h	; af8c  ......".......

; ----------------------------------------------------------------------
; DATOS pistas: Las pistas de los efectos y de las canciones (cada modulo las
;   suyas): ordenes de 0xF0 en adelante, notas y silencios
;   0xaf9a..0xbc00  (3174 bytes)
DATA_pistas:
	defb 049h,0b5h,0a4h,0b5h,0b2h,0b5h,0ffh,0ffh,0ffh,011h,011h,011h,0ffh,0ffh,0ffh,011h	; af9a  I...............
	defb 011h,011h,0ffh,0ffh,0ffh,011h,011h,011h,0ffh,0ffh,0ffh,011h,011h,011h,0ffh,0ffh	; afaa  ................
	defb 0ffh,011h,011h,011h,0ffh,0ffh,0ffh,011h,011h,011h,0ffh,0ffh,0ffh,011h,011h,011h	; afba  ................
	defb 0ffh,0ffh,0ffh,011h,011h,011h,0ffh,0ffh,0ffh,011h,011h,011h,0ffh,0ffh,0ffh,011h	; afca  ................
	defb 011h,011h,0ffh,0ffh,000h,0fch,0efh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afda  ................
	defb 0ffh,0ffh,0ffh,0feh,0dch,0bah,098h,076h,054h,032h,010h,0fah,05fh,0a5h,0deh,0ffh	; afea  .......vT2.._...
	defb 0bch,0ddh,09ah,0bbh,0bbh,000h,014h,08ch,0ffh,0f1h,036h,0adh,0ddh,013h,057h,0aah	; affa  ..........6...W.
	defb 0a0h,0fch,0efh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b00a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0dch,0bah,098h,076h	; b01a  ...............v
	defb 054h,032h,010h,0feh,0cfh,0ech,0efh,0ffh,0cdh,0ddh,0bch,0ddh,0ddh,0a9h,077h,055h	; b02a  T2............wU
	defb 033h,020h,0fdh,0ddh,0ddh,0c9h,063h,000h,0fdh,0ddh,0ddh,0dch,0b9h,063h,010h,0edh	; b03a  3 ....c......c..
	defb 0ddh,0ddh,0ddh,0cbh,097h,053h,000h,0edh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh	; b04a  .....S..........
	defb 0ddh,0ddh,0cch,0bbh,0a9h,087h,065h,043h,000h,0edh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh	; b05a  ......eC........
	defb 0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0cbh,0a9h	; b06a  ................
	defb 087h,065h,054h,032h,000h,0cdh,0cch,0cch,0cch,0cch,0bbh,0aah,0a9h,087h,065h,043h	; b07a  .eT2..........eC
	defb 000h,000h,0cch,0bbh,0aah,099h,088h,076h,054h,032h,000h,0dch,0cch,0cch,0cch,0cch	; b08a  .......vT2......
	defb 0cch,0cch,0cbh,0a9h,087h,065h,043h,021h,000h,0dbh,0bbh,084h,000h,0dbh,0bbh,0bbh	; b09a  .....eC!........
	defb 0bbh,084h,000h,0dch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; b0aa  ................
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; b0ba  ................
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; b0ca  ................
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; b0da  ................
	defb 0cch,0cch,0cbh,0a9h,087h,065h,043h,021h,000h,0f0h,06dh,023h,00dh,026h,00dh,024h	; b0ea  .....eC!..m#.&.$
	defb 00dh,029h,00dh,024h,00dh,032h,00dh,036h,00dh,042h,0ffh,0f0h,02ch,057h,00ch,055h	; b0fa  .).$.2.6.B..,W.U
	defb 00ch,059h,00ch,062h,00ch,066h,00dh,069h,00dh,062h,00dh,059h,00dh,054h,00dh,050h	; b10a  .Y.b.f.i.b.Y.T.P
	defb 00dh,049h,00dh,047h,0ffh,0f0h,06ch,061h,00ch,063h,00ch,046h,00ch,049h,00ch,061h	; b11a  .I.G..la.c.F.I.a
	defb 00ch,063h,00ch,046h,00ch,049h,00ch,061h,00ch,063h,00ch,046h,00ch,049h,00ch,059h	; b12a  .c.F.I.a.c.F.I.Y
	defb 00ch,052h,00ch,046h,00ch,040h,00dh,023h,00dh,025h,00dh,029h,00dh,031h,00dh,02bh	; b13a  .R.F.@.#.%.).1.+
	defb 00dh,032h,00dh,035h,0ffh,0f0h,06dh,00fh,002h,00dh,00fh,009h,00dh,047h,00dh,039h	; b14a  .2.5..m......G.9
	defb 00dh,052h,00dh,059h,00dh,062h,00dh,066h,0ffh,0f0h,06dh,045h,00ch,042h,00dh,00fh	; b15a  .R.Y.b.f..mE.B..
	defb 01dh,00dh,00fh,01ah,00dh,039h,00dh,036h,0ffh,0f0h,06ch,00fh,01dh,00ch,00fh,01ah	; b16a  .....9.6..l.....
	defb 00ch,00fh,01dh,00ch,00fh,01ah,00ch,00fh,01dh,006h,00fh,009h,00ch,00fh,008h,00ch	; b17a  ................
	defb 00fh,006h,00ch,00fh,004h,00ch,00fh,003h,00ah,00fh,001h,0ffh,0f0h,07dh,065h,00dh	; b18a  .............}e.
	defb 069h,00dh,072h,00ah,076h,00ah,076h,00ah,076h,00ah,076h,00ah,076h,0ffh,0f0h,06ch	; b19a  i.r.v.v.v.v.v..l
	defb 068h,00ch,065h,00ch,062h,00ch,068h,00ch,072h,00ah,032h,00ah,033h,00ah,032h,00ah	; b1aa  h.e.b.h.r.2.3.2.
	defb 033h,00ah,032h,00dh,033h,00dh,032h,00dh,033h,00dh,032h,00ch,036h,00ch,039h,00ch	; b1ba  3.2.3.2.3.2.6.9.
	defb 042h,00ch,046h,00ch,049h,00ch,052h,00ch,056h,00ch,059h,00ch,062h,00ch,066h,006h	; b1ca  B.F.I.R.V.Y.b.f.
	defb 069h,0ffh,0f0h,02ch,075h,00ch,057h,00ch,078h,00ch,057h,00dh,045h,00dh,052h,00dh	; b1da  i..,u.W.x.W.E.R.
	defb 05ah,00dh,062h,00dh,05ah,00dh,052h,00dh,045h,00dh,039h,0ffh,0f0h,06ch,038h,00dh	; b1ea  Z.b.Z.R.E.9..l8.
	defb 024h,00ch,038h,00dh,024h,00ch,038h,00dh,024h,00ch,038h,00dh,024h,00ch,038h,00dh	; b1fa  $.8.$.8.$.8.$.8.
	defb 030h,00dh,021h,00dh,030h,00dh,024h,00dh,030h,00dh,022h,00dh,030h,00dh,021h,00dh	; b20a  0.!.0.$.0.".0.!.
	defb 030h,00dh,024h,00dh,030h,00dh,022h,00dh,030h,00dh,021h,00dh,030h,00dh,024h,00dh	; b21a  0.$.0.".0.!.0.$.
	defb 030h,00dh,022h,00dh,030h,00dh,021h,00dh,030h,00dh,024h,00dh,030h,00dh,022h,00dh	; b22a  0.".0.!.0.$.0.".
	defb 030h,00dh,021h,00dh,030h,00dh,030h,00dh,030h,00dh,032h,00dh,023h,00dh,035h,00dh	; b23a  0.!.0.0.0.2.#.5.
	defb 026h,0ffh,0f0h,02dh,067h,00dh,057h,006h,070h,0ffh,0f0h,04dh,068h,00dh,058h,00dh	; b24a  &..-g.W.p..Mh.X.
	defb 071h,00dh,075h,0ffh,026h,022h,026h,022h,026h,022h,026h,022h,028h,020h,028h,021h	; b25a  q.u.&"&"&"&"( (!
	defb 026h,022h,026h,022h,026h,022h,0ffh,026h,023h,026h,023h,026h,023h,028h,033h,026h	; b26a  &"&"&".&#&#&#(3&
	defb 023h,026h,023h,028h,023h,026h,033h,026h,023h,0ffh,028h,022h,008h,028h,022h,0ffh	; b27a  #&#(#&3&#.(".(".
	defb 036h,022h,046h,039h,046h,042h,046h,039h,046h,046h,046h,042h,0ffh,036h,029h,046h	; b28a  6"F9FBF9FFFB.6)F
	defb 039h,046h,041h,046h,039h,046h,045h,046h,041h,0ffh,036h,027h,046h,037h,046h,03bh	; b29a  9FAF9FEFA.6'F7F.
	defb 046h,037h,046h,042h,046h,03bh,0ffh,036h,029h,046h,039h,046h,041h,046h,039h,046h	; b2aa  F7FBF..6)F9FAF9F
	defb 044h,046h,041h,0ffh,036h,029h,046h,039h,046h,041h,046h,037h,046h,042h,046h,03bh	; b2ba  DFA.6)F9FAF7FBF.
	defb 0ffh,036h,02bh,046h,036h,046h,03bh,046h,036h,046h,043h,046h,03bh,0ffh,046h,046h	; b2ca  .6+F6F.F6FCF..FF
	defb 004h,046h,046h,006h,048h,039h,048h,039h,006h,048h,039h,048h,039h,0ffh,093h,047h	; b2da  .FF.H9H9.H9H9..G
	defb 094h,046h,093h,047h,0ffh,004h,046h,052h,006h,054h,052h,004h,046h,051h,006h,054h	; b2ea  .F.G..FR.TR.FQ.T
	defb 051h,0ffh,094h,052h,046h,049h,006h,046h,049h,006h,094h,049h,046h,052h,006h,046h	; b2fa  Q..RFI.FI..IFR.F
	defb 051h,006h,094h,052h,046h,04bh,006h,046h,047h,006h,094h,047h,046h,046h,006h,046h	; b30a  Q..RFK.FG..GFF.F
	defb 047h,006h,046h,049h,046h,048h,046h,049h,046h,04bh,054h,051h,094h,051h,046h,054h	; b31a  G.FIFHFIFKTQ.QFT
	defb 006h,046h,052h,006h,063h,051h,046h,052h,046h,054h,046h,056h,094h,057h,046h,054h	; b32a  .FR.cQFRFTFV.WFT
	defb 006h,046h,054h,006h,0ffh,092h,056h,094h,056h,094h,056h,094h,052h,094h,059h,046h	; b33a  .FT...V.V.V.R.YF
	defb 056h,006h,046h,056h,006h,046h,056h,006h,046h,056h,046h,059h,046h,057h,046h,056h	; b34a  V.FV.FV.FVFYFWFV
	defb 046h,053h,046h,04bh,094h,052h,046h,04bh,006h,046h,047h,006h,094h,042h,046h,042h	; b35a  FSFK.RFK.FG..BFB
	defb 046h,047h,046h,049h,046h,04bh,046h,049h,006h,046h,049h,046h,048h,046h,049h,046h	; b36a  FGFIFKFI.FIFHFIF
	defb 04bh,071h,051h,0ffh,046h,050h,004h,046h,050h,098h,042h,098h,043h,098h,042h,098h	; b37a  KqQ.FP.FP.B.C.B.
	defb 043h,098h,042h,098h,043h,098h,042h,098h,043h,0ffh,063h,050h,062h,04ah,006h,063h	; b38a  C.B.C.B.C.cPbJ.c
	defb 050h,054h,052h,054h,050h,046h,04ah,0ffh,004h,046h,056h,006h,054h,056h,004h,046h	; b39a  PTRTPFJ..FV.TV.F
	defb 055h,006h,054h,055h,0ffh,063h,056h,046h,055h,046h,056h,046h,055h,054h,056h,046h	; b3aa  U.TU.cVFUFVFUTVF
	defb 057h,006h,046h,059h,006h,063h,05bh,046h,05ah,046h,05bh,046h,05ah,054h,05bh,046h	; b3ba  W.FY.c[FZF[FZT[F
	defb 061h,006h,046h,062h,006h,046h,061h,046h,060h,046h,061h,046h,062h,054h,064h,054h	; b3ca  a.Fb.FaF`FaFbTdT
	defb 059h,046h,067h,006h,046h,066h,006h,063h,064h,046h,062h,046h,061h,046h,062h,062h	; b3da  YFg.Ff.cdFbFaFbb
	defb 061h,054h,059h,0ffh,062h,059h,054h,059h,054h,059h,054h,056h,054h,062h,046h,061h	; b3ea  aTY.bYTYTYTVTbFa
	defb 006h,046h,05bh,006h,046h,05ah,006h,071h,05bh,046h,062h,046h,061h,046h,05bh,046h	; b3fa  .F[.FZ.q[FbFaF[F
	defb 061h,046h,05bh,046h,059h,046h,057h,046h,056h,046h,054h,046h,056h,046h,054h,046h	; b40a  aF[FYFWFVFTFVFTF
	defb 052h,054h,051h,046h,052h,006h,046h,053h,006h,071h,054h,0ffh,0fch,002h,0fdh,004h	; b41a  RTQFR.FS.qT.....
	defb 05eh,0b2h,0fdh,004h,071h,0b2h,0ffh,0fdh,004h,0d8h,0b2h,0fbh,001h,001h,001h,001h	; b42a  ^...q...........
	defb 0fdh,004h,0e8h,0b2h,0ffh,00ah,0fbh,001h,001h,001h,001h,0fdh,004h,07eh,0b3h,0fdh	; b43a  .............~..
	defb 002h,094h,0b3h,0ffh,006h,026h,022h,026h,032h,028h,022h,028h,022h,028h,030h,028h	; b44a  .....&"&2("("(0(
	defb 030h,026h,020h,028h,030h,028h,020h,026h,02ah,026h,029h,0fbh,001h,001h,001h,002h	; b45a  0& (0( &*&).....
	defb 02dh,053h,02dh,050h,02dh,059h,02dh,056h,02dh,055h,02dh,052h,02dh,05ah,02dh,057h	; b46a  -S-P-Y-V-U-R-Z-W
	defb 02dh,053h,02dh,050h,02dh,059h,02dh,056h,02dh,055h,02dh,052h,02dh,05ah,02dh,057h	; b47a  -S-P-Y-V-U-R-Z-W
	defb 0fbh,000h,026h,029h,026h,022h,0ffh,006h,048h,049h,008h,048h,059h,008h,055h,052h	; b48a  ..&)&"..HI.HY.UR
	defb 048h,054h,048h,057h,008h,048h,057h,048h,056h,046h,055h,048h,056h,005h,048h,049h	; b49a  HTHW.HWHVFUHV.HI
	defb 008h,048h,049h,008h,0ffh,00ah,0fbh,001h,001h,001h,001h,048h,050h,048h,051h,048h	; b4aa  .HI........HPHQH
	defb 052h,008h,048h,062h,008h,055h,056h,048h,057h,048h,060h,008h,048h,05ah,048h,059h	; b4ba  R.Hb.UVHWH`.HZHY
	defb 046h,058h,048h,059h,006h,09ah,049h,09ah,051h,09ah,054h,09ah,059h,008h,048h,052h	; b4ca  FXHY..I.Q.T.Y.HR
	defb 008h,0ffh,026h,022h,028h,022h,028h,032h,028h,031h,028h,032h,026h,027h,028h,027h	; b4da  ..&"("(2(1(2&'('
	defb 028h,037h,028h,036h,028h,037h,026h,029h,028h,029h,036h,029h,028h,029h,028h,029h	; b4ea  (7(6(7&)()6)()()
	defb 006h,036h,022h,008h,0ffh,048h,052h,008h,048h,052h,046h,052h,048h,052h,048h,052h	; b4fa  .6"..HR.HRFRHRHR
	defb 008h,048h,052h,046h,052h,048h,052h,048h,054h,008h,048h,045h,046h,046h,048h,045h	; b50a  .HRFRHRHT.HEFFHE
	defb 048h,046h,006h,046h,039h,008h,0ffh,00ah,0fbh,001h,001h,001h,001h,048h,056h,008h	; b51a  HF.F9........HV.
	defb 048h,056h,046h,055h,048h,056h,048h,057h,008h,048h,057h,046h,056h,048h,057h,048h	; b52a  HVFUHVHW.HWFVHWH
	defb 059h,008h,048h,048h,046h,049h,048h,048h,048h,049h,006h,046h,042h,008h,0ffh,0fch	; b53a  Y.HHFIHHHI.FB...
	defb 002h,0fdh,001h,08ah,0b2h,0fdh,001h,097h,0b2h,0fdh,001h,08ah,0b2h,0fdh,001h,097h	; b54a  ................
	defb 0b2h,0fdh,002h,08ah,0b2h,0fdh,002h,0a4h,0b2h,0fdh,001h,0b1h,0b2h,0fdh,002h,0beh	; b55a  ................
	defb 0b2h,0fdh,001h,0b1h,0b2h,0fdh,002h,08ah,0b2h,0fdh,002h,0a4h,0b2h,0fdh,001h,0b1h	; b56a  ................
	defb 0b2h,0fdh,002h,0beh,0b2h,0fdh,001h,0b1h,0b2h,0fdh,002h,08ah,0b2h,0fdh,002h,0cbh	; b57a  ................
	defb 0b2h,0fdh,002h,0a4h,0b2h,0fdh,002h,0b1h,0b2h,0fdh,002h,08ah,0b2h,0fdh,002h,0cbh	; b58a  ................
	defb 0b2h,0fdh,002h,0a4h,0b2h,0fdh,002h,0b1h,0b2h,0ffh,0fdh,002h,0efh,0b2h,0fdh,002h	; b59a  ................
	defb 0fch,0b2h,0fdh,002h,03fh,0b3h,0ffh,00ah,0fbh,001h,001h,001h,001h,0fdh,002h,0a2h	; b5aa  ....?...........
	defb 0b3h,0fdh,002h,0afh,0b3h,0fdh,002h,0eeh,0b3h,0ffh,0fdh,004h,084h,0b2h,028h,029h	; b5ba  ..............()
	defb 008h,028h,029h,028h,029h,028h,030h,028h,031h,028h,032h,006h,026h,022h,008h,0ffh	; b5ca  .()()(0(1(2.&"..
	defb 048h,059h,008h,048h,059h,048h,059h,008h,048h,059h,046h,059h,048h,058h,046h,057h	; b5da  HY.HYHY.HYFYHXFW
	defb 048h,056h,005h,048h,039h,048h,040h,048h,041h,048h,042h,006h,048h,059h,006h,0ffh	; b5ea  HV.H9H@HAHB.HY..
	defb 00ah,0fbh,001h,001h,001h,001h,048h,050h,008h,048h,049h,048h,050h,008h,048h,052h	; b5fa  ......HP.HIHP.HR
	defb 048h,049h,008h,048h,050h,048h,052h,008h,048h,050h,048h,039h,008h,048h,039h,048h	; b60a  HI.HPHR.HPH9.H9H
	defb 055h,048h,054h,048h,053h,048h,052h,006h,048h,062h,006h,0ffh,0ffh,0ffh,0ffh,0ffh	; b61a  UHTHSHR.Hb......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b62a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b63a  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b64a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b65a  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b66a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b67a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b68a  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b69a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6aa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6ba  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6ca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6da  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6ea  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6fa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b70a  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b71a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b72a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b73a  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b74a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b75a  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b76a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b77a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b78a  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b79a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7aa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7ba  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7ca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7da  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7ea  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7fa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b80a  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b81a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b82a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b83a  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b84a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b85a  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b86a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b87a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b88a  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b89a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8aa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8ba  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8ca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8da  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8ea  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8fa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b90a  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b91a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b92a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b93a  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b94a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b95a  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b96a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b97a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b98a  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b99a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9aa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9ba  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9ca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9da  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9ea  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9fa  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba0a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba1a  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba2a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba3a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba4a  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba5a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba6a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba7a  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba8a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba9a  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; baaa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; baba  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; baca  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bada  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; baea  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bafa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb0a  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb1a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb2a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb3a  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb4a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb5a  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb6a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb7a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb8a  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb9a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbaa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbba  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbda  ................
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbea  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbfa
