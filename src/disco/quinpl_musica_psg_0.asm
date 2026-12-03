; ==========================================================================
; QUINPL - disquete MSX2+ - musica_psg_0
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
fm_efecto:		; El efecto pedido (0xBDD0) pasa a sonar (0xBDD1) y empieza (0xAD31) [b14:60D7]
	ld a,(0bdd0h)		;a400   ; 0xBDD0 efecto pedido
L_A403:
	and a			;a403
L_A404:
	jr z,fm		;a404
fm_musica_nueva:		; La pedida pasa a sonar y empieza (0xAD31) [b14:60CA]
	ld a,(0bdd0h)		;a406   ; 0xBDD0 efecto pedido
psg_musica_empieza:		; Pasa a sonar y empieza [b14:6679]
	ld (0bdd1h),a		;a409   ; 0xBDD1 efecto sonando
	xor a			;a40c
	ld (0bdd0h),a		;a40d   ; 0xBDD0 efecto pedido
	call L_AD31		;a410
fm:		; Un cuadro con MSX-MUSIC: la musica pedida (si es mas importante que la que suena), el efecto pedido y los seis canales FM de 0xBE20 (48 bytes) y la bateria [b14:60B5]
	ld a,(0bdd2h)		;a413   ; 0xBDD2 pedida contra 0xBDD3 sonando: gana el numero mas alto
L_A416:
	and a			;a416
L_A417:
	jr z,psg_pistas		;a417
L_A419:
	ld a,(0bdd3h)		;a419   ; 0xBDD3 musica sonando
L_A41C:
	and a			;a41c
L_A41D:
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
L_A42E:
	xor a			;a42e
L_A42F:
	ld (0bdd2h),a		;a42f   ; 0xBDD2 musica pedida
L_A432:
	call psg_empieza_musica		;a432   ; psg_empieza_musica: Empieza la musica 0xBDD3
psg_pistas:		; Las tres pistas: leer (0xA928) y la envolvente del tono (0xA8B8) [b14:6683]
	di			;a435
L_A436:
	ld iy,0be20h		;a436
L_A43A:
	call fm_pista		;a43a   ; psg_pista: Si toca
L_A43D:
	call envolvente		;a43d   ; envolvente: La envolvente de tono del canal IY
L_A440:
	ld iy,0be40h		;a440
L_A444:
	call fm_pista		;a444   ; psg_pista: Si toca
L_A447:
	call envolvente		;a447   ; envolvente: La envolvente de tono del canal IY
L_A44A:
	ld iy,0be60h		;a44a
L_A44E:
	call fm_pista		;a44e   ; psg_pista: Si toca
L_A451:
	call envolvente		;a451   ; envolvente: La envolvente de tono del canal IY
L_A454:
	ld iy,0be80h		;a454
L_A458:
	call psg_efecto_pista		;a458   ; psg_efecto_pista: La pista del canal de efectos
L_A45B:
	ld a,(0be1dh)		;a45b
L_A45E:
	and a			;a45e
L_A45F:
	jr nz,psg_fundido		;a45f
L_A461:
	ld (0be1ch),a		;a461
L_A464:
	jr eco		;a464
psg_fundido:		; El fundido de salida segun 0xBE1D (1: lento 0x20, 2: 0x80 cuadros por paso; 8: 0x0A) [b14:66B4]
	ld b,020h		;a466   ; fundido 1: un paso cada 0x20 cuadros
	cp 001h		;a468
	jr z,fundido_lento		;a46a
	cp 002h		;a46c   ; fundido 2: cada 0x80
	jr nz,fundido_otro		;a46e
	ld b,080h		;a470
fundido_lento:		; Un paso del fundido cada B cuadros: 0xBE1C (lo que se baja el volumen) [b14:66C0]
	ld a,(0be1eh)		;a472
	inc a			;a475
	ld (0be1eh),a		;a476
	cp b			;a479
	jr c,eco		;a47a
	xor a			;a47c
	ld (0be1eh),a		;a47d
	ld a,(0be1ch)		;a480
	inc a			;a483
	cp 00ch		;a484
	jr c,fundido_pon		;a486
	call psg_calla		;a488   ; psg_calla: Todo callado
	jr eco		;a48b
fundido_pon:		; Guarda [b14:66DB]
	ld (0be1ch),a		;a48d
	jr eco		;a490
fundido_otro:		; Otro fundido [b14:66E0]
	ld b,00ah		;a492
	cp 008h		;a494
	jr z,fundido_cuenta		;a496
	ld b,020h		;a498
fundido_cuenta:		; Cuenta [b14:66E8]
	ld a,(0be1eh)		;a49a
	inc a			;a49d
	ld (0be1eh),a		;a49e
	cp b			;a4a1
	jr c,fundido_volumen		;a4a2
	xor a			;a4a4
	ld (0be1eh),a		;a4a5
	ld a,(0be1fh)		;a4a8
	cp 003h		;a4ab
	jr nc,L_A4B1		;a4ad
	ld a,003h		;a4af
L_A4B1:
	inc a			;a4b1
	ld (0be1fh),a		;a4b2
fundido_volumen:		; 0xBE1C = 15 - pasos; a 0, se calla [b14:6703]
	ld a,(0be1fh)		;a4b5
	ld b,a			;a4b8
	ld a,00fh		;a4b9
	sub b			;a4bb
	ld (0be1ch),a		;a4bc
	and a			;a4bf
	jr nz,eco		;a4c0
	ld (0be1ch),a		;a4c2
	ld (0be1dh),a		;a4c5
	ld (0be1eh),a		;a4c8
	ld (0be1fh),a		;a4cb
	jr eco		;a4ce
eco:		; El eco: 0xBE39 cuenta la posicion en el bufer de 0xBF00; los canales B y C repiten al A unos cuadros mas tarde (0xBE59, 0xFD9A) [b14:671E]
	ld a,(0be3dh)		;a4d0
L_A4D3:
	and a			;a4d3
L_A4D4:
	jr z,eco_paso		;a4d4
	ld hl,0be39h		;a4d6
	inc (hl)			;a4d9
	ld a,(hl)			;a4da
	cp 00ch		;a4db
	jr nz,psg_canal_a		;a4dd
	xor a			;a4df
	ld (hl),a			;a4e0
	jr psg_canal_a		;a4e1
eco_paso:		; Posicion del eco, de 0 a 7 [b14:6731]
	ld hl,0be39h		;a4e3
L_A4E6:
	inc (hl)			;a4e6
L_A4E7:
	ld a,(hl)			;a4e7
L_A4E8:
	cp 008h		;a4e8
L_A4EA:
	jr nz,eco_b		;a4ea
L_A4EC:
	xor a			;a4ec
L_A4ED:
	ld (hl),a			;a4ed
eco_b:		; Retraso del canal B: 2 cuadros [b14:673C]
	sub 002h		;a4ee
L_A4F0:
	cp 0f0h		;a4f0
L_A4F2:
	jr c,eco_b_pon		;a4f2
L_A4F4:
	add a,008h		;a4f4
eco_b_pon:		; Guarda [b14:6744]
	ld (0be59h),a		;a4f6
L_A4F9:
	ld a,(0be39h)		;a4f9
L_A4FC:
	sub 004h		;a4fc
L_A4FE:
	cp 0f0h		;a4fe
L_A500:
	jr c,L_A504		;a500
L_A502:
	add a,008h		;a502
L_A504:
	ld (0be79h),a		;a504
psg_canal_a:		; El canal A: tono, volumen y mezclador (0xBE04-0xBE06) segun su estado [b14:6755]
	ld a,(0be20h)		;a507
L_A50A:
	and a			;a50a
L_A50B:
	jr nz,psg_canal_a_nota		;a50b
L_A50D:
	ld (0be04h),a		;a50d
L_A510:
	jr psg_canal_b		;a510
psg_canal_a_nota:		; Al empezar nota: volumen y frecuencia [b14:6760]
	cp 002h		;a512
L_A514:
	jr nz,L_A553		;a514
L_A516:
	inc a			;a516
L_A517:
	ld (0be20h),a		;a517
L_A51A:
	ld a,(0be2fh)		;a51a
L_A51D:
	ld (0be04h),a		;a51d
L_A520:
	ld a,(0be26h)		;a520
L_A523:
	ld (0be05h),a		;a523
L_A526:
	ld a,(0be27h)		;a526
L_A529:
	cp 00fh		;a529
L_A52B:
	jr nz,psg_canal_a_ruido		;a52b
	ld a,(0be26h)		;a52d
	ld (0be16h),a		;a530
	ld a,(0bc01h)		;a533
	res 3,a		;a536
	set 0,a		;a538
	jr psg_canal_a_mezcla		;a53a
psg_canal_a_ruido:		; Ruido o tono en el mezclador (0xBC01, el R#7 que se manda) [b14:678A]
	ld (0be06h),a		;a53c
L_A53F:
	ld a,(0bc01h)		;a53f
L_A542:
	set 3,a		;a542
L_A544:
	res 0,a		;a544
psg_canal_a_mezcla:		; Guarda el mezclador y marca el cambio (0xBE17) [b14:6794]
	ld (0bc01h),a		;a546
L_A549:
	ld a,0ffh		;a549
L_A54B:
	ld (0be0dh),a		;a54b
L_A54E:
	ld (0be17h),a		;a54e
L_A551:
	jr psg_canal_b		;a551
L_A553:
	ld a,(0be2fh)		;a553
L_A556:
	ld (0be04h),a		;a556
psg_canal_b:		; El canal B: el efecto (0xBE80) le gana a la musica (0xBE40) [b14:67A7]
	ld a,(0be80h)		;a559
L_A55C:
	and a			;a55c
L_A55D:
	jr nz,psg_canal_b_efecto		;a55d
L_A55F:
	ld a,(0be40h)		;a55f
L_A562:
	and a			;a562
L_A563:
	jr nz,psg_canal_b_musica		;a563
L_A565:
	xor a			;a565
L_A566:
	ld (0be07h),a		;a566
L_A569:
	jp L_A5FB		;a569
psg_canal_b_musica:		; La musica [b14:67BA]
	ld a,(0be15h)		;a56c
L_A56F:
	and a			;a56f
L_A570:
	jr z,psg_canal_b_estado		;a570
	xor a			;a572
	ld (0be15h),a		;a573
	ld a,(0be40h)		;a576
	cp 002h		;a579
	jr z,L_A586		;a57b
	jr psg_canal_b_pon		;a57d
psg_canal_b_estado:		; Estado [b14:67CD]
	ld a,(0be40h)		;a57f
L_A582:
	cp 002h		;a582
L_A584:
	jr nz,psg_canal_b_sigue		;a584
L_A586:
	inc a			;a586
L_A587:
	ld (0be40h),a		;a587
psg_canal_b_pon:		; Volumen y frecuencia [b14:67D8]
	ld a,(0be4fh)		;a58a
L_A58D:
	ld (0be07h),a		;a58d
L_A590:
	ld a,(0be46h)		;a590
L_A593:
	ld (0be08h),a		;a593
L_A596:
	ld a,(0be47h)		;a596
L_A599:
	cp 00fh		;a599
L_A59B:
	jr nz,psg_canal_b_ruido		;a59b
	ld a,(0be46h)		;a59d
	ld (0be16h),a		;a5a0
	ld a,(0bc01h)		;a5a3
	res 4,a		;a5a6
	set 1,a		;a5a8
	jr psg_canal_b_mezcla		;a5aa
psg_canal_b_ruido:		; Mezclador [b14:67FA]
	ld (0be09h),a		;a5ac
L_A5AF:
	ld a,(0bc01h)		;a5af
L_A5B2:
	set 4,a		;a5b2
L_A5B4:
	res 1,a		;a5b4
psg_canal_b_mezcla:		; Guarda [b14:6804]
	ld (0bc01h),a		;a5b6
L_A5B9:
	ld a,0ffh		;a5b9
L_A5BB:
	ld (0be0eh),a		;a5bb
L_A5BE:
	ld (0be17h),a		;a5be
L_A5C1:
	jr L_A5FB		;a5c1
psg_canal_b_sigue:		; Solo el volumen [b14:6811]
	ld a,(0be4fh)		;a5c3
L_A5C6:
	ld (0be07h),a		;a5c6
L_A5C9:
	jr L_A5FB		;a5c9
psg_canal_b_efecto:		; El efecto en el canal B [b14:6819]
	cp 002h		;a5cb
	jr nz,L_A5F5		;a5cd
	inc a			;a5cf
	ld (0be80h),a		;a5d0
	ld a,(0be8fh)		;a5d3
	ld (0be07h),a		;a5d6
	ld a,(0be86h)		;a5d9
	ld (0be08h),a		;a5dc
	ld a,(0be87h)		;a5df
	cp 00fh		;a5e2
	jr nz,psg_canal_b_ruido		;a5e4
	ld a,(0be86h)		;a5e6
	ld (0be16h),a		;a5e9
	ld a,(0bc01h)		;a5ec
	res 4,a		;a5ef
	set 1,a		;a5f1
	jr psg_canal_b_mezcla		;a5f3
L_A5F5:
	ld a,(0be8fh)		;a5f5
	ld (0be07h),a		;a5f8
L_A5FB:
	ld a,(0be60h)		;a5fb
L_A5FE:
	and a			;a5fe
L_A5FF:
	jr nz,psg_canal_c_nota		;a5ff
L_A601:
	ld (0be0ah),a		;a601
L_A604:
	jr psg_escribe_a		;a604
psg_canal_c_nota:		; Nota nueva [b14:6854]
	cp 002h		;a606
L_A608:
	jr nz,L_A647		;a608
L_A60A:
	inc a			;a60a
L_A60B:
	ld (0be60h),a		;a60b
L_A60E:
	ld a,(0be6fh)		;a60e
L_A611:
	ld (0be0ah),a		;a611
L_A614:
	ld a,(0be66h)		;a614
L_A617:
	ld (0be0bh),a		;a617
L_A61A:
	ld a,(0be67h)		;a61a
L_A61D:
	cp 00fh		;a61d
L_A61F:
	jr nz,psg_canal_c_ruido		;a61f
	ld a,(0be66h)		;a621
	ld (0be16h),a		;a624
	ld a,(0bc01h)		;a627
	res 5,a		;a62a
	set 2,a		;a62c
	jr L_A63A		;a62e
psg_canal_c_ruido:		; Mezclador [b14:687E]
	ld (0be0ch),a		;a630
L_A633:
	ld a,(0bc01h)		;a633
L_A636:
	set 5,a		;a636
L_A638:
	res 2,a		;a638
L_A63A:
	ld (0bc01h),a		;a63a
L_A63D:
	ld a,0ffh		;a63d
L_A63F:
	ld (0be0fh),a		;a63f
L_A642:
	ld (0be17h),a		;a642
L_A645:
	jr psg_escribe_a		;a645
L_A647:
	ld a,(0be6fh)		;a647
L_A64A:
	ld (0be0ah),a		;a64a
psg_escribe_a:		; Al PSG el canal A: frecuencia (con el vibrato, 0xA678), volumen menos el fundido, y al bufer del eco [b14:689B]
	ld iy,0be20h		;a64d
L_A651:
	ld a,(0be0dh)		;a651
L_A654:
	cp 0ffh		;a654
L_A656:
	jr z,psg_a_sin_cambio		;a656
L_A658:
	call vibrato_a		;a658   ; vibrato_a: Frecuencia - el vibrato
L_A65B:
	ld a,(0be0dh)		;a65b
L_A65E:
	ld b,a			;a65e
L_A65F:
	ld a,(0be04h)		;a65f
L_A662:
	cp b			;a662
L_A663:
	jp nz,volumen_a		;a663   ; volumen_c: R#10
L_A666:
	ld a,(iy+013h)		;a666
L_A669:
	and a			;a669
L_A66A:
	jp nz,eco_guarda		;a66a   ; eco_guarda: Si hay eco
L_A66D:
	ld a,(0be06h)		;a66d
L_A670:
	ld l,a			;a670
L_A671:
	ld a,(0be05h)		;a671
L_A674:
	ld h,a			;a674
L_A675:
	jp eco_guarda		;a675   ; eco_guarda: Si hay eco
vibrato_a:		; Frecuencia - el vibrato (+0x1A, +0x1B); A = 1 si lo hay [b14:68C6]
	ld a,(iy+013h)		;a678
L_A67B:
	and a			;a67b
L_A67C:
	ret z			;a67c
L_A67D:
	ld a,(0be06h)		;a67d
L_A680:
	ld l,a			;a680
L_A681:
	ld a,(0be05h)		;a681
L_A684:
	ld h,a			;a684
L_A685:
	ld e,(iy+01ah)		;a685
L_A688:
	ld d,(iy+01bh)		;a688
L_A68B:
	ld a,(iy+01ch)		;a68b
L_A68E:
	and a			;a68e
L_A68F:
	jr nz,vibrato_resta		;a68f
L_A691:
	add hl,de			;a691
L_A692:
	jr vibrato_guarda		;a692
vibrato_resta:		; Resta sin bajar de 0 [b14:68E2]
	xor a			;a694
L_A695:
	sbc hl,de		;a695
L_A697:
	jr nc,vibrato_guarda		;a697
L_A699:
	ld hl,00000h		;a699
vibrato_guarda:		; Si no es fijo (+0x12), se queda [b14:68EA]
	ld a,(iy+012h)		;a69c
L_A69F:
	and a			;a69f
L_A6A0:
	jr z,frecuencia_a		;a6a0
	ld a,h			;a6a2
	ld (0be05h),a		;a6a3
	ld a,l			;a6a6
	ld (0be06h),a		;a6a7
frecuencia_a:		; R#1 y R#0 [b14:68F8]
	ld a,h			;a6aa
L_A6AB:
	ld b,001h		;a6ab
L_A6AD:
	call psg_escribe		;a6ad   ; psg_escribe: Registro B = A
L_A6B0:
	ld a,l			;a6b0
L_A6B1:
	ld b,000h		;a6b1
L_A6B3:
	call psg_escribe		;a6b3   ; psg_escribe: Registro B = A
L_A6B6:
	ld a,001h		;a6b6
L_A6B8:
	ret			;a6b8
psg_a_sin_cambio:		; Sin cambio de nota: solo si hay vibrato [b14:6907]
	call vibrato_a		;a6b9   ; vibrato_a: Frecuencia - el vibrato
L_A6BC:
	and a			;a6bc
L_A6BD:
	jr nz,volumen_a		;a6bd
L_A6BF:
	ld a,(0be05h)		;a6bf
L_A6C2:
	ld h,a			;a6c2
L_A6C3:
	ld b,001h		;a6c3
L_A6C5:
	call psg_escribe		;a6c5   ; psg_escribe: Registro B = A
L_A6C8:
	ld a,(0be06h)		;a6c8
L_A6CB:
	ld l,a			;a6cb
L_A6CC:
	ld b,000h		;a6cc
L_A6CE:
	call psg_escribe		;a6ce   ; psg_escribe: Registro B = A
volumen_a:		; R#8 = volumen - fundido [b14:691F]
	ld a,(0be1ch)		;a6d1
L_A6D4:
	ld b,a			;a6d4
L_A6D5:
	ld a,(0be04h)		;a6d5
L_A6D8:
	ld (0be0dh),a		;a6d8
L_A6DB:
	sub b			;a6db
L_A6DC:
	jr nc,volumen_a_pon		;a6dc
	xor a			;a6de
volumen_a_pon:		; Escribe [b14:692D]
	ld b,008h		;a6df
L_A6E1:
	ld e,a			;a6e1
L_A6E2:
	call psg_volumen		;a6e2   ; psg_volumen: Registro B
eco_guarda:		; Si hay eco (+0x1F), guarda volumen y frecuencia en el bufer (0xBF00 + 2 * posicion) [b14:6933]
	ld a,(iy+01fh)		;a6e5
L_A6E8:
	and a			;a6e8
L_A6E9:
	jp z,psg_escribe_b		;a6e9   ; psg_escribe_b: El canal B
	ld a,(iy+01eh)		;a6ec
	add a,a			;a6ef
	ld de,0bf00h		;a6f0
	add a,e			;a6f3
	ld e,a			;a6f4
	ld a,(iy+01dh)		;a6f5
	and a			;a6f8
	jr z,eco_volumen		;a6f9
	ld a,(0be04h)		;a6fb
	jr eco_escribe		;a6fe
eco_volumen:		; El volumen del eco, 2 menos [b14:694E]
	ld a,(0be04h)		;a700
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
	inc (iy+01eh)		;a715
psg_escribe_b:		; El canal B: o el efecto, o el eco del A (+0x1D), o su musica [b14:6966]
	ld a,(0be80h)		;a718
L_A71B:
	and a			;a71b
L_A71C:
	jp nz,psg_escribe_b_musica		;a71c   ; psg_escribe_c: El canal C
L_A71F:
	ld a,(iy+01dh)		;a71f
L_A722:
	and a			;a722
L_A723:
	jp z,eco_b_lee		;a723   ; eco_b_lee: El eco del A con el retraso de 0xBE59
	ld a,(iy+01eh)		;a726
	sub 004h		;a729
	jr eco_lee		;a72b
eco_b_lee:		; El eco del A con el retraso de 0xBE59 [b14:697B]
	ld a,(iy+01fh)		;a72d
L_A730:
	and a			;a730
L_A731:
	jp z,psg_escribe_b_musica		;a731   ; psg_escribe_c: El canal C
	ld b,a			;a734
	ld a,(iy+01eh)		;a735
	sub b			;a738
eco_lee:		; Lee el bufer: volumen / 2 y la frecuencia [b14:6987]
	ld hl,0bf00h		;a739
	add a,a			;a73c
	add a,l			;a73d
	ld l,a			;a73e
	ld a,(hl)			;a73f
	srl a		;a740
	srl a		;a742
	srl a		;a744
	srl a		;a746
	ld (0be07h),a		;a748
	ld a,(hl)			;a74b
	and 00fh		;a74c
	ld (0be08h),a		;a74e
	inc hl			;a751
	ld a,(hl)			;a752
	ld (0be09h),a		;a753
	jp frecuencia_b_pon		;a756   ; frecuencia_b_pon: La de antes
psg_escribe_b_musica:		; La musica del canal B [b14:69A7]
	ld iy,0be40h		;a759
L_A75D:
	ld a,(0be0eh)		;a75d
L_A760:
	cp 0ffh		;a760
L_A762:
	jr z,psg_b_sin_cambio		;a762
L_A764:
	call vibrato_b		;a764   ; vibrato_c: Vibrato del C
L_A767:
	ld a,(0be0eh)		;a767
L_A76A:
	ld b,a			;a76a
L_A76B:
	ld a,(0be07h)		;a76b
L_A76E:
	cp b			;a76e
L_A76F:
	jr z,eco_c		;a76f
L_A771:
	jr L_A7C5		;a771
vibrato_b:		; Vibrato del B [b14:69C1]
	ld a,(iy+013h)		;a773
L_A776:
	and a			;a776
L_A777:
	ret z			;a777
L_A778:
	ld a,(0be09h)		;a778
L_A77B:
	ld l,a			;a77b
L_A77C:
	ld a,(0be08h)		;a77c
L_A77F:
	ld h,a			;a77f
L_A780:
	ld e,(iy+01ah)		;a780
L_A783:
	ld d,(iy+01bh)		;a783
L_A786:
	ld a,(iy+01ch)		;a786
L_A789:
	and a			;a789
L_A78A:
	jr nz,L_A78F		;a78a
L_A78C:
	add hl,de			;a78c
L_A78D:
	jr vibrato_b_guarda		;a78d
L_A78F:
	xor a			;a78f
L_A790:
	sbc hl,de		;a790
vibrato_b_guarda:		; Guarda [b14:69E0]
	ld a,(iy+012h)		;a792
L_A795:
	and a			;a795
L_A796:
	jr nz,frecuencia_b		;a796
L_A798:
	ld a,h			;a798
L_A799:
	ld (0be08h),a		;a799
L_A79C:
	ld a,l			;a79c
L_A79D:
	ld (0be09h),a		;a79d
frecuencia_b:		; R#3 y R#2 [b14:69EE]
	ld a,h			;a7a0
L_A7A1:
	ld b,003h		;a7a1
L_A7A3:
	call psg_escribe		;a7a3   ; psg_escribe: Registro B = A
L_A7A6:
	ld a,l			;a7a6
L_A7A7:
	ld b,002h		;a7a7
L_A7A9:
	call psg_escribe		;a7a9   ; psg_escribe: Registro B = A
L_A7AC:
	ld a,001h		;a7ac
L_A7AE:
	ret			;a7ae
psg_b_sin_cambio:		; Sin cambio [b14:69FD]
	call vibrato_b		;a7af   ; vibrato_c: Vibrato del C
L_A7B2:
	and a			;a7b2
L_A7B3:
	jr nz,L_A7C5		;a7b3
frecuencia_b_pon:		; La de antes [b14:6A03]
	ld a,(0be08h)		;a7b5
L_A7B8:
	ld b,003h		;a7b8
L_A7BA:
	call psg_escribe		;a7ba   ; psg_escribe: Registro B = A
L_A7BD:
	ld a,(0be09h)		;a7bd
L_A7C0:
	ld b,002h		;a7c0
L_A7C2:
	call psg_escribe		;a7c2   ; psg_escribe: Registro B = A
L_A7C5:
	ld a,(0be1ch)		;a7c5
L_A7C8:
	ld b,a			;a7c8
L_A7C9:
	ld a,(0be07h)		;a7c9
L_A7CC:
	ld (0be0eh),a		;a7cc
L_A7CF:
	sub b			;a7cf
L_A7D0:
	jr nc,volumen_b_pon		;a7d0
	xor a			;a7d2
volumen_b_pon:		; Escribe [b14:6A21]
	ld b,009h		;a7d3
L_A7D5:
	ld e,a			;a7d5
L_A7D6:
	call psg_volumen		;a7d6   ; psg_volumen: Registro B
eco_c:		; El eco en el canal C [b14:6A27]
	ld iy,0be20h		;a7d9
L_A7DD:
	ld a,(iy+01dh)		;a7dd
L_A7E0:
	and a			;a7e0
L_A7E1:
	jp z,L_A80D		;a7e1
	ld a,(iy+01eh)		;a7e4
	sub 008h		;a7e7
	ld hl,0bf00h		;a7e9
	add a,a			;a7ec
	add a,l			;a7ed
	ld l,a			;a7ee
	ld a,(hl)			;a7ef
	srl a		;a7f0
	srl a		;a7f2
	srl a		;a7f4
	srl a		;a7f6
	ld (0be0ah),a		;a7f8
	ld a,(hl)			;a7fb
	and 00fh		;a7fc
	ld (0be0bh),a		;a7fe
	inc hl			;a801
	ld a,(hl)			;a802
	ld (0be0ch),a		;a803
	ld iy,0be60h		;a806
	jp frecuencia_c_pon		;a80a   ; frecuencia_c_pon: La de antes
L_A80D:
	ld iy,0be60h		;a80d
L_A811:
	ld a,(0be0fh)		;a811
L_A814:
	cp 0ffh		;a814
L_A816:
	jr z,L_A863		;a816
L_A818:
	call L_A827		;a818
L_A81B:
	ld a,(0be0fh)		;a81b
L_A81E:
	ld b,a			;a81e
L_A81F:
	ld a,(0be0ah)		;a81f
L_A822:
	cp b			;a822
L_A823:
	jr z,psg_ruido		;a823
L_A825:
	jr L_A879		;a825
L_A827:
	ld a,(iy+013h)		;a827
L_A82A:
	and a			;a82a
L_A82B:
	ret z			;a82b
L_A82C:
	ld a,(0be0ch)		;a82c
L_A82F:
	ld l,a			;a82f
L_A830:
	ld a,(0be0bh)		;a830
L_A833:
	ld h,a			;a833
L_A834:
	ld e,(iy+01ah)		;a834
L_A837:
	ld d,(iy+01bh)		;a837
L_A83A:
	ld a,(iy+01ch)		;a83a
L_A83D:
	and a			;a83d
L_A83E:
	jr nz,L_A843		;a83e
L_A840:
	add hl,de			;a840
L_A841:
	jr vibrato_c_guarda		;a841
L_A843:
	xor a			;a843
L_A844:
	sbc hl,de		;a844
vibrato_c_guarda:		; Guarda [b14:6A94]
	ld a,(iy+013h)		;a846
L_A849:
	and a			;a849
L_A84A:
	jr nz,frecuencia_c		;a84a
	ld a,h			;a84c
	ld (0be0bh),a		;a84d
	ld a,l			;a850
	ld (0be0ch),a		;a851
frecuencia_c:		; R#5 y R#4 [b14:6AA2]
	ld a,h			;a854
L_A855:
	ld b,005h		;a855
L_A857:
	call psg_escribe		;a857   ; psg_escribe: Registro B = A
L_A85A:
	ld a,l			;a85a
L_A85B:
	ld b,004h		;a85b
L_A85D:
	call psg_escribe		;a85d   ; psg_escribe: Registro B = A
L_A860:
	ld a,001h		;a860
L_A862:
	ret			;a862
L_A863:
	call L_A827		;a863
L_A866:
	and a			;a866
L_A867:
	jr nz,L_A879		;a867
frecuencia_c_pon:		; La de antes [b14:6AB7]
	ld a,(0be0bh)		;a869
L_A86C:
	ld b,005h		;a86c
L_A86E:
	call psg_escribe		;a86e   ; psg_escribe: Registro B = A
L_A871:
	ld a,(0be0ch)		;a871
L_A874:
	ld b,004h		;a874
L_A876:
	call psg_escribe		;a876   ; psg_escribe: Registro B = A
L_A879:
	ld a,(0be1ch)		;a879
L_A87C:
	ld b,a			;a87c
L_A87D:
	ld a,(0be0ah)		;a87d
L_A880:
	ld (0be0fh),a		;a880
L_A883:
	sub b			;a883
L_A884:
	jr nc,volumen_c_pon		;a884
	xor a			;a886
volumen_c_pon:		; Escribe [b14:6AD5]
	ld b,00ah		;a887
L_A889:
	ld e,a			;a889
L_A88A:
	call psg_volumen		;a88a   ; psg_volumen: Registro B
psg_ruido:		; El ruido (R#6) si cambio (0xBE1A) [b14:6ADB]
	ld a,(0be1ah)		;a88d
L_A890:
	and a			;a890
L_A891:
	jr z,psg_mezclador		;a891
	xor a			;a893
	ld (0be1ah),a		;a894
	ld a,(0be16h)		;a897
	ld b,006h		;a89a
	call psg_escribe		;a89c   ; psg_escribe: Registro B = A
psg_mezclador:		; El mezclador (R#7) si cambio (0xBE17) [b14:6AED]
	ld a,(0be17h)		;a89f
L_A8A2:
	and a			;a8a2
L_A8A3:
	ret z			;a8a3
L_A8A4:
	xor a			;a8a4
L_A8A5:
	ld (0be17h),a		;a8a5
L_A8A8:
	ld a,(0be18h)		;a8a8
L_A8AB:
	ld b,a			;a8ab
L_A8AC:
	ld a,(0bc01h)		;a8ac
L_A8AF:
	cp b			;a8af
L_A8B0:
	ret z			;a8b0
L_A8B1:
	ld (0be18h),a		;a8b1
L_A8B4:
	call psg_mezclador_pon		;a8b4   ; psg_mezclador_pon: R#7 =
L_A8B7:
	ret			;a8b7
envolvente:		; La envolvente de tono del canal IY (+0x13): cada +0x14 cuadros un paso de su tabla (0xAEE0); 0 = nada [b14:6B06]
	ld a,(iy+013h)		;a8b8
L_A8BB:
	and a			;a8bb
L_A8BC:
	jr nz,envolvente_paso		;a8bc
L_A8BE:
	ld (iy+01ah),000h		;a8be
L_A8C2:
	ld (iy+01bh),000h		;a8c2
L_A8C6:
	ret			;a8c6
envolvente_paso:		; Paso siguiente [b14:6B15]
	dec (iy+017h)		;a8c7
L_A8CA:
	jr nz,envolvente_tabla		;a8ca
L_A8CC:
	ld a,(iy+014h)		;a8cc
L_A8CF:
	ld (iy+017h),a		;a8cf
L_A8D2:
	ld a,(iy+015h)		;a8d2
L_A8D5:
	ld b,a			;a8d5
L_A8D6:
	ld a,(iy+016h)		;a8d6
L_A8D9:
	ld c,a			;a8d9
L_A8DA:
	ld a,(iy+018h)		;a8da
L_A8DD:
	cp c			;a8dd
L_A8DE:
	jr nc,envolvente_tabla		;a8de
L_A8E0:
	add a,b			;a8e0
L_A8E1:
	ld (iy+018h),a		;a8e1
envolvente_tabla:		; La tabla de la envolvente [b14:6B32]
	ld hl,0aee0h		;a8e4
L_A8E7:
	ld a,(iy+01dh)		;a8e7
L_A8EA:
	and a			;a8ea
L_A8EB:
	jr nz,L_A8FD		;a8eb
L_A8ED:
	ld a,(iy+013h)		;a8ed
L_A8F0:
	add a,a			;a8f0
L_A8F1:
	ld hl,0aeech		;a8f1
L_A8F4:
	add a,l			;a8f4
L_A8F5:
	jr nc,L_A8F8		;a8f5
	inc h			;a8f7
L_A8F8:
	ld l,a			;a8f8
L_A8F9:
	ld e,(hl)			;a8f9
L_A8FA:
	inc hl			;a8fa
L_A8FB:
	ld d,(hl)			;a8fb
L_A8FC:
	ex de,hl			;a8fc
L_A8FD:
	ld a,(iy+019h)		;a8fd
L_A900:
	add a,l			;a900
L_A901:
	jr nc,L_A904		;a901
L_A903:
	inc h			;a903
L_A904:
	ld l,a			;a904
L_A905:
	ld a,(hl)			;a905
L_A906:
	ld c,a			;a906
L_A907:
	and 0f0h		;a907
L_A909:
	ld (iy+01ch),a		;a909
L_A90C:
	ld a,c			;a90c
L_A90D:
	and 00fh		;a90d
L_A90F:
	ld b,a			;a90f
L_A910:
	ld hl,00000h		;a910
L_A913:
	and a			;a913
L_A914:
	jr z,envolvente_guarda		;a914
L_A916:
	ld d,000h		;a916
L_A918:
	ld a,(iy+018h)		;a918
L_A91B:
	ld e,a			;a91b
L_A91C:
	add hl,de			;a91c
L_A91D:
	djnz L_A91C		;a91d
envolvente_guarda:		; En +0x1A, +0x1B [b14:6B6A]
	ld a,l			;a91f
L_A920:
	ld (iy+01ah),a		;a920
L_A923:
	ld a,h			;a923
L_A924:
	ld (iy+01bh),a		;a924
L_A927:
	ret			;a927

; ----------------------------------------------------------------------
; ===== Leer la pista de un canal FM =====
; ===== Leer la pista de un canal del PSG =====
; ----------------------------------------------------------------------
fm_pista:		; Si toca (+0 = 1), lee la pista (+1, +2): ordenes de 0xF7 en adelante, notas y silencios [b14:6214]
	ld a,(iy+000h)		;a928
L_A92B:
	and a			;a92b
L_A92C:
	ret z			;a92c
L_A92D:
	cp 001h		;a92d
L_A92F:
	jp nz,psg_espera		;a92f   ; psg_espera: Cuenta atras de la nota
L_A932:
	ld e,(iy+001h)		;a932
L_A935:
	ld d,(iy+002h)		;a935
psg_orden:		; Ordenes (medidas en la cadena de `cp`): 0xFF fin, 0xFE punto de vuelta, 0xFD dos bytes de volumen, 0xFC tempo, 0xFB vibrato, 0xFA eco, 0xF9 envolvente de tono, 0xF8 fundido [b14:6B83]
	ld a,(de)			;a938
L_A939:
	cp 0ffh		;a939
L_A93B:
	jp z,fm_fin		;a93b   ; psg_efecto_fin: Fin del efecto
L_A93E:
	cp 0feh		;a93e
L_A940:
	jp z,fm_vuelta		;a940   ; psg_efecto_vuelta: 0xFE en el efecto
L_A943:
	cp 0fdh		;a943
L_A945:
	jp z,fm_frase		;a945   ; psg_efecto_volumen_orden: 0xFD en el efecto
L_A948:
	cp 0fch		;a948
L_A94A:
	jp z,fm_tempo		;a94a   ; psg_tempo: Tempo
L_A94D:
	cp 0fbh		;a94d
L_A94F:
	jp z,psg_vibrato		;a94f   ; psg_vibrato: Vibrato
L_A952:
	cp 0fah		;a952
L_A954:
	jp z,psg_eco		;a954   ; psg_eco: Eco
L_A957:
	cp 0f9h		;a957
L_A959:
	jp z,psg_envolvente_orden		;a959   ; psg_envolvente_orden: Envolvente de tono
L_A95C:
	cp 0f8h		;a95c
L_A95E:
	jp z,psg_fundido_orden		;a95e   ; psg_fundido_orden: El fundido
L_A961:
	push af			;a961
L_A962:
	ld (iy+01ah),000h		;a962
L_A966:
	ld (iy+01bh),000h		;a966
L_A96A:
	ld (iy+018h),000h		;a96a
L_A96E:
	ld a,(iy+014h)		;a96e
L_A971:
	ld (iy+017h),a		;a971
L_A974:
	pop af			;a974
L_A975:
	and 0f0h		;a975
L_A977:
	and a			;a977
L_A978:
	jr nz,psg_ruido_nota		;a978
L_A97A:
	ld (iy+004h),a		;a97a
L_A97D:
	ld (iy+00fh),000h		;a97d
L_A981:
	ld a,(de)			;a981
L_A982:
	and 00fh		;a982
L_A984:
	cp 00fh		;a984
L_A986:
	jr nz,psg_silencio		;a986
	inc de			;a988
	ld a,(de)			;a989
	jr psg_silencio_pon		;a98a
psg_silencio:		; Silencio: su duracion de la tabla del tempo (0xBE19) [b14:6BD7]
	push af			;a98c
L_A98D:
	ld hl,0ade6h		;a98d
L_A990:
	ld a,(0be19h)		;a990
L_A993:
	add a,a			;a993
L_A994:
	add a,l			;a994
L_A995:
	ld l,a			;a995
L_A996:
	push de			;a996
L_A997:
	ld e,(hl)			;a997
L_A998:
	inc hl			;a998
L_A999:
	ld d,(hl)			;a999
L_A99A:
	ex de,hl			;a99a
L_A99B:
	pop de			;a99b
L_A99C:
	pop af			;a99c
L_A99D:
	add a,l			;a99d
L_A99E:
	jr nc,L_A9A1		;a99e
	inc h			;a9a0
L_A9A1:
	ld l,a			;a9a1
L_A9A2:
	ld a,(hl)			;a9a2
psg_silencio_pon:		; Duracion y a esperar [b14:6BEE]
	ld (iy+005h),a		;a9a3
L_A9A6:
	xor a			;a9a6
L_A9A7:
	jp fm_nota_hecha		;a9a7   ; psg_nota_hecha: +0 = 2 y guarda donde sigue la pista
psg_ruido_nota:		; Nota de ruido (nibble alto 1): la frecuencia del ruido de 0x4C14 [b14:6BF5]
	cp 010h		;a9aa
L_A9AC:
	jr nz,psg_nota		;a9ac
	ld (iy+00fh),00ah		;a9ae
	ld (iy+004h),001h		;a9b2
	ld a,(de)			;a9b6
	and 00fh		;a9b7
	cp 00fh		;a9b9
	jr nz,L_A9CA		;a9bb
	inc de			;a9bd
	ld a,(de)			;a9be
	ld (iy+005h),a		;a9bf
	inc de			;a9c2
	ld a,(de)			;a9c3
	ld (iy+003h),a		;a9c4
	jp psg_octava		;a9c7   ; psg_octava: La octava
L_A9CA:
	ld hl,0ae19h		;a9ca
	add a,l			;a9cd
	jr nc,psg_ruido_pon		;a9ce
	inc h			;a9d0
psg_ruido_pon:		; Guarda [b14:6C1C]
	ld l,a			;a9d1
	ld a,(hl)			;a9d2
	ld (iy+003h),a		;a9d3
	ld a,(de)			;a9d6
	and 00fh		;a9d7
	jp L_AA1B		;a9d9
psg_nota:		; La nota (nibble alto - 2) y su envolvente de volumen [b14:6C27]
	and 0f0h		;a9dc
L_A9DE:
	rrca			;a9de
L_A9DF:
	rrca			;a9df
L_A9E0:
	rrca			;a9e0
L_A9E1:
	rrca			;a9e1
L_A9E2:
	sub 002h		;a9e2
L_A9E4:
	add a,a			;a9e4
L_A9E5:
	ld hl,0af4ch		;a9e5
L_A9E8:
	add a,l			;a9e8
L_A9E9:
	jr nc,psg_nota_volumen		;a9e9
	inc h			;a9eb
psg_nota_volumen:		; Los dos bytes de volumen [b14:6C37]
	ld l,a			;a9ec
L_A9ED:
	ld a,(hl)			;a9ed
L_A9EE:
	ld (0be10h),a		;a9ee
L_A9F1:
	inc hl			;a9f1
L_A9F2:
	ld a,(hl)			;a9f2
L_A9F3:
	ld (0be11h),a		;a9f3
L_A9F6:
	ld hl,(0be10h)		;a9f6
L_A9F9:
	ld a,(hl)			;a9f9
L_A9FA:
	and 0f0h		;a9fa
L_A9FC:
	rrca			;a9fc
L_A9FD:
	rrca			;a9fd
L_A9FE:
	rrca			;a9fe
L_A9FF:
	rrca			;a9ff
L_AA00:
	ld (iy+00fh),a		;aa00
L_AA03:
	ld a,(0be10h)		;aa03
L_AA06:
	ld (iy+003h),a		;aa06
L_AA09:
	ld a,(0be11h)		;aa09
L_AA0C:
	ld (iy+004h),a		;aa0c
psg_duracion:		; La duracion (0x0F: el byte siguiente) [b14:6C5A]
	ld a,(de)			;aa0f
L_AA10:
	and 00fh		;aa10
L_AA12:
	cp 00fh		;aa12
L_AA14:
	jr nz,L_AA1B		;aa14
	inc de			;aa16
	ld a,(de)			;aa17
	jp L_AA32		;aa18
L_AA1B:
	push af			;aa1b
L_AA1C:
	ld hl,0ade6h		;aa1c
L_AA1F:
	ld a,(0be19h)		;aa1f
L_AA22:
	add a,a			;aa22
L_AA23:
	add a,l			;aa23
L_AA24:
	ld l,a			;aa24
L_AA25:
	push de			;aa25
L_AA26:
	ld e,(hl)			;aa26
L_AA27:
	inc hl			;aa27
L_AA28:
	ld d,(hl)			;aa28
L_AA29:
	ex de,hl			;aa29
L_AA2A:
	pop de			;aa2a
L_AA2B:
	pop af			;aa2b
L_AA2C:
	add a,l			;aa2c
L_AA2D:
	jr nc,L_AA30		;aa2d
	inc h			;aa2f
L_AA30:
	ld l,a			;aa30
L_AA31:
	ld a,(hl)			;aa31
L_AA32:
	ld (iy+005h),a		;aa32
psg_octava:		; La octava (byte siguiente) y la frecuencia de la nota (0x4C14) [b14:6C80]
	inc de			;aa35
L_AA36:
	ld a,(de)			;aa36
L_AA37:
	and 0f0h		;aa37
L_AA39:
	rrca			;aa39
L_AA3A:
	rrca			;aa3a
L_AA3B:
	rrca			;aa3b
L_AA3C:
	and a			;aa3c
L_AA3D:
	jr nz,L_AA5D		;aa3d
	ld a,(de)			;aa3f
	and 00fh		;aa40
	cp 00fh		;aa42
	jr nz,psg_frecuencia_directa		;aa44
	inc de			;aa46
	ld a,(de)			;aa47
	ld (iy+006h),a		;aa48
	ld (0be1ah),a		;aa4b
	ld (iy+007h),00fh		;aa4e
	jp fm_nota_hecha		;aa52   ; psg_nota_hecha: +0 = 2 y guarda donde sigue la pista
psg_frecuencia_directa:		; Frecuencia dada en la pista [b14:6CA0]
	ld (0be12h),a		;aa55
	inc de			;aa58
	ld a,(de)			;aa59
	jp psg_frecuencia_pon		;aa5a   ; psg_frecuencia_pon: En +6, +7
L_AA5D:
	ld hl,0ae28h		;aa5d
L_AA60:
	add a,l			;aa60
L_AA61:
	jr nc,psg_frecuencia_lee		;aa61
	inc h			;aa63
psg_frecuencia_lee:		; Lee [b14:6CAF]
	ld l,a			;aa64
L_AA65:
	ld a,(hl)			;aa65
L_AA66:
	ld (0be10h),a		;aa66
L_AA69:
	inc hl			;aa69
L_AA6A:
	ld a,(hl)			;aa6a
L_AA6B:
	ld (0be11h),a		;aa6b
L_AA6E:
	ld a,(de)			;aa6e
L_AA6F:
	and 00fh		;aa6f
L_AA71:
	rlca			;aa71
L_AA72:
	ld hl,(0be10h)		;aa72
L_AA75:
	add a,l			;aa75
L_AA76:
	jr nc,L_AA79		;aa76
	inc h			;aa78
L_AA79:
	ld l,a			;aa79
L_AA7A:
	ld a,(hl)			;aa7a
L_AA7B:
	ld (0be12h),a		;aa7b
L_AA7E:
	inc hl			;aa7e
L_AA7F:
	ld a,(hl)			;aa7f
psg_frecuencia_pon:		; En +6, +7 [b14:6CCB]
	ld (iy+007h),a		;aa80
L_AA83:
	ld a,(0be12h)		;aa83
L_AA86:
	ld (iy+006h),a		;aa86
fm_nota_hecha:		; +0 = 2: empieza en el cuadro siguiente [b14:6326]
	ld (iy+000h),002h		;aa89
fm_pista_sigue:		; Guarda donde sigue la pista [b14:632A]
	inc de			;aa8d
L_AA8E:
	ld a,e			;aa8e
L_AA8F:
	ld (iy+001h),a		;aa8f
L_AA92:
	ld a,d			;aa92
L_AA93:
	ld (iy+002h),a		;aa93
L_AA96:
	ret			;aa96
fm_fin:		; 0xFF: si hay que repetir (+0x10), vuelve al principio; si no, el canal se calla [b14:6334]
	ld a,(iy+010h)		;aa97
L_AA9A:
	and a			;aa9a
L_AA9B:
	jr z,psg_fin_calla		;aa9b
L_AA9D:
	ld a,(iy+00ch)		;aa9d
L_AAA0:
	sub 001h		;aaa0
L_AAA2:
	ld (iy+00ch),a		;aaa2
L_AAA5:
	and a			;aaa5
L_AAA6:
	jr z,fm_fin_repite		;aaa6
L_AAA8:
	ld a,(iy+00dh)		;aaa8
L_AAAB:
	ld (iy+001h),a		;aaab
L_AAAE:
	ld a,(iy+00eh)		;aaae
L_AAB1:
	ld (iy+002h),a		;aab1
L_AAB4:
	jp fm_pista		;aab4   ; psg_pista: Si toca
fm_fin_repite:		; Vuelve al principio guardado [b14:6354]
	ld a,(iy+00ah)		;aab7
L_AABA:
	ld (iy+001h),a		;aaba
L_AABD:
	ld a,(iy+00bh)		;aabd
L_AAC0:
	ld (iy+002h),a		;aac0
L_AAC3:
	ld (iy+000h),001h		;aac3
L_AAC7:
	ld (iy+010h),000h		;aac7
L_AACB:
	jp fm_pista		;aacb   ; psg_pista: Si toca
psg_fin_calla:		; Musica acabada (0xBDD3), mezclador callado, el canal a cero [b14:6D19]
	ld (0bdd3h),a		;aace   ; 0xBDD3 musica sonando
L_AAD1:
	ld a,0ffh		;aad1
L_AAD3:
	ld (0bc01h),a		;aad3
L_AAD6:
	ld b,060h		;aad6
L_AAD8:
	push iy		;aad8
L_AADA:
	pop hl			;aada
L_AADB:
	ld (hl),000h		;aadb
L_AADD:
	inc hl			;aadd
L_AADE:
	djnz L_AADB		;aade
L_AAE0:
	ret			;aae0
fm_vuelta:		; 0xFE nn nn: nuevo principio (+8, +9) y sigue alli [b14:6386]
	inc de			;aae1
	ld a,(de)			;aae2
	ld (iy+008h),a		;aae3
	ld (iy+001h),a		;aae6
	inc de			;aae9
	ld a,(de)			;aaea
	ld (iy+009h),a		;aaeb
	ld (iy+002h),a		;aaee
	jp fm_pista		;aaf1   ; psg_pista: Si toca
fm_frase:		; 0xFD n nn nn: toca la frase de nn n veces (guarda la vuelta en +0x0A, +0x0B y la cuenta en +0x0C) [b14:6399]
	inc de			;aaf4
L_AAF5:
	ld a,(de)			;aaf5
L_AAF6:
	ld (0be12h),a		;aaf6
L_AAF9:
	inc de			;aaf9
L_AAFA:
	ld a,(de)			;aafa
L_AAFB:
	ld (0be13h),a		;aafb
L_AAFE:
	inc de			;aafe
L_AAFF:
	ld a,(de)			;aaff
L_AB00:
	ld (0be14h),a		;ab00
L_AB03:
	inc de			;ab03
L_AB04:
	ld a,e			;ab04
L_AB05:
	ld (iy+00ah),a		;ab05
L_AB08:
	ld a,d			;ab08
L_AB09:
	ld (iy+00bh),a		;ab09
L_AB0C:
	ld a,(0be12h)		;ab0c
L_AB0F:
	ld (iy+00ch),a		;ab0f
L_AB12:
	ld a,(0be13h)		;ab12
L_AB15:
	ld (iy+001h),a		;ab15
L_AB18:
	ld (iy+00dh),a		;ab18
L_AB1B:
	ld a,(0be14h)		;ab1b
L_AB1E:
	ld (iy+002h),a		;ab1e
L_AB21:
	ld (iy+00eh),a		;ab21
L_AB24:
	ld (iy+010h),001h		;ab24
L_AB28:
	jp fm_pista		;ab28   ; psg_pista: Si toca
fm_tempo:		; 0xFC n: tempo (0xBE0C) [b14:63D0]
	inc de			;ab2b
L_AB2C:
	ld a,(de)			;ab2c
psg_fundido_pon:		; Guarda [b14:6E11]
	ld (0be19h),a		;ab2d
L_AB30:
	inc de			;ab30
L_AB31:
	jp psg_orden		;ab31   ; psg_orden: Ordenes
psg_vibrato:		; Vibrato: cuanto (+0x13), si se queda (+0x12) y su velocidad [b14:6D7F]
	inc de			;ab34
L_AB35:
	ld a,(de)			;ab35
L_AB36:
	and 00fh		;ab36
L_AB38:
	ld (iy+013h),a		;ab38
L_AB3B:
	and a			;ab3b
L_AB3C:
	jr nz,psg_vibrato_pon		;ab3c
	ld (iy+013h),a		;ab3e
	ld (iy+012h),a		;ab41
	jr L_AB5E		;ab44
psg_vibrato_pon:		; Guarda [b14:6D91]
	ld a,(de)			;ab46
L_AB47:
	and 0f0h		;ab47
L_AB49:
	ld (iy+012h),a		;ab49
L_AB4C:
	inc de			;ab4c
L_AB4D:
	ld a,(de)			;ab4d
L_AB4E:
	ld (iy+014h),a		;ab4e
L_AB51:
	inc de			;ab51
L_AB52:
	ld a,(de)			;ab52
L_AB53:
	ld (iy+015h),a		;ab53
L_AB56:
	ld (iy+017h),a		;ab56
L_AB59:
	inc de			;ab59
L_AB5A:
	ld a,(de)			;ab5a
L_AB5B:
	ld (iy+016h),a		;ab5b
L_AB5E:
	inc de			;ab5e
L_AB5F:
	jp psg_orden		;ab5f   ; psg_orden: Ordenes
psg_eco:		; Eco: el retraso (+0x1F) y el bufer a cero [b14:6DAD]
	inc de			;ab62
	ld a,(de)			;ab63
	and a			;ab64
	jr nz,psg_eco_pon		;ab65
	ld (iy+01fh),a		;ab67
	ld (iy+013h),a		;ab6a
	jr L_AB5E		;ab6d
psg_eco_pon:		; Guarda [b14:6DBA]
	ld (iy+01eh),000h		;ab6f
	ld (iy+01fh),a		;ab73
	inc de			;ab76
psg_eco_borra:		; Borra el bufer [b14:6DC2]
	ld a,(iy+01fh)		;ab77
	add a,a			;ab7a
	ld b,a			;ab7b
	ld hl,0c000h		;ab7c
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
	ld (iy+013h),a		;ab8f
	ld (iy+01dh),a		;ab92
	ld (iy+01fh),a		;ab95
	jr L_AB5E		;ab98
psg_envolvente_on:		; Encendida, de uno en uno [b14:6DE5]
	ld (iy+013h),001h		;ab9a
	ld (iy+014h),001h		;ab9e
	ld (iy+015h),001h		;aba2
	ld (iy+016h),001h		;aba6
	ld (iy+017h),001h		;abaa
	ld (iy+01fh),001h		;abae
	ld (iy+01dh),001h		;abb2
	jr psg_eco_borra		;abb6
psg_fundido_orden:		; El fundido (0xBE1D) [b14:6E03]
	inc de			;abb8
	ld a,(de)			;abb9
	and a			;abba
	jr nz,L_ABC6		;abbb
	ld (0be1ch),a		;abbd
	ld (0be1eh),a		;abc0
	ld (0be1fh),a		;abc3
L_ABC6:
	ld (0be1dh),a		;abc6
	inc de			;abc9
	jp psg_orden		;abca   ; psg_orden: Ordenes
psg_duracion_ruido:		; Cuenta atras de la nota de ruido [b14:6E18]
	ld a,(iy+005h)		;abcd
	sub 001h		;abd0
	ld (iy+005h),a		;abd2
	and a			;abd5
	jr nz,fm_tecla_fuera		;abd6
	ld (iy+000h),001h		;abd8
	call psg_volumen_env_paso		;abdc   ; psg_volumen_env_paso: Paso siguiente
	jp psg_efecto_pista		;abdf   ; psg_efecto_pista: La pista del canal de efectos
psg_espera:		; Cuenta atras de la nota; al acabar, a leer [b14:6E2D]
	ld a,(iy+005h)		;abe2
L_ABE5:
	sub 001h		;abe5
L_ABE7:
	ld (iy+005h),a		;abe7
L_ABEA:
	and a			;abea
L_ABEB:
	jr nz,fm_tecla_fuera		;abeb
fm_duracion_fin:		; A leer [b14:6456]
	ld (iy+000h),001h		;abed
L_ABF1:
	jp fm_pista		;abf1   ; psg_pista: Si toca
fm_tecla_fuera:		; La tecla se suelta un poco antes (+4) [b14:645D]
	ld a,(iy+004h)		;abf4
L_ABF7:
	and a			;abf7
L_ABF8:
	jr nz,psg_volumen_env_1		;abf8
L_ABFA:
	ret			;abfa
psg_volumen_env_1:		; Una sola vez [b14:6E46]
	cp 001h		;abfb
L_ABFD:
	jr nz,psg_volumen_env_paso		;abfd
	ld a,(iy+003h)		;abff
	sub 001h		;ac02
	ld (iy+003h),a		;ac04
	and a			;ac07
	ret nz			;ac08
	ld (iy+00fh),000h		;ac09
	ret			;ac0d
psg_volumen_env_paso:		; Paso siguiente [b14:6E59]
	ld a,(iy+003h)		;ac0e
L_AC11:
	ld e,a			;ac11
L_AC12:
	ld a,(iy+004h)		;ac12
L_AC15:
	ld d,a			;ac15
L_AC16:
	inc (iy+011h)		;ac16
L_AC19:
	ld a,(iy+011h)		;ac19
L_AC1C:
	and 001h		;ac1c
L_AC1E:
	and a			;ac1e
L_AC1F:
	jr z,psg_volumen_env_lee		;ac1f
L_AC21:
	ld a,(de)			;ac21
L_AC22:
	srl a		;ac22
L_AC24:
	srl a		;ac24
L_AC26:
	srl a		;ac26
L_AC28:
	srl a		;ac28
L_AC2A:
	jp psg_volumen_env_pon		;ac2a   ; psg_volumen_env_pon: Guarda
psg_volumen_env_lee:		; Volumen de este paso [b14:6E78]
	ld a,(de)			;ac2d
L_AC2E:
	and 00fh		;ac2e
L_AC30:
	and a			;ac30
L_AC31:
	jr z,psg_volumen_env_fin		;ac31
L_AC33:
	inc de			;ac33
L_AC34:
	jp psg_volumen_env_pon		;ac34   ; psg_volumen_env_pon: Guarda
psg_volumen_env_fin:		; Fin [b14:6E82]
	xor a			;ac37
L_AC38:
	ld d,a			;ac38
psg_volumen_env_pon:		; Guarda [b14:6E84]
	ld (iy+00fh),a		;ac39
L_AC3C:
	ld a,e			;ac3c
L_AC3D:
	ld (iy+003h),a		;ac3d
L_AC40:
	ld a,d			;ac40
L_AC41:
	ld (iy+004h),a		;ac41
L_AC44:
	ret			;ac44
psg_efecto_pista:		; La pista del canal de efectos (0xBE80) [b14:6E90]
	ld a,(iy+000h)		;ac45
L_AC48:
	and a			;ac48
L_AC49:
	ret z			;ac49
	cp 001h		;ac4a
	jp nz,psg_duracion_ruido		;ac4c   ; psg_duracion_ruido: Cuenta atras de la nota de ruido
	ld e,(iy+001h)		;ac4f
	ld d,(iy+002h)		;ac52
	ld a,(de)			;ac55
	cp 0ffh		;ac56
	jp z,L_AC9D		;ac58
	cp 0feh		;ac5b
	jp z,L_ACE7		;ac5d
	cp 0fdh		;ac60
	jp z,L_ACFA		;ac62
	cp 0f0h		;ac65
	jr nz,L_AC9A		;ac67
	inc de			;ac69
	ld a,(de)			;ac6a
	and 0f0h		;ac6b
	rrca			;ac6d
	rrca			;ac6e
	rrca			;ac6f
	ld hl,0af68h		;ac70
	add a,l			;ac73
	jr nc,L_AC77		;ac74
	inc h			;ac76
L_AC77:
	ld l,a			;ac77
	ld a,(hl)			;ac78
	ld (0be10h),a		;ac79
	inc hl			;ac7c
	ld a,(hl)			;ac7d
	ld (0be11h),a		;ac7e
	ld hl,(0be10h)		;ac81
	ld a,(hl)			;ac84
	and 0f0h		;ac85
	rrca			;ac87
	rrca			;ac88
	rrca			;ac89
	rrca			;ac8a
	ld (iy+00fh),a		;ac8b
	ld a,(0be10h)		;ac8e
	ld (iy+003h),a		;ac91
	ld a,(0be11h)		;ac94
	ld (iy+004h),a		;ac97
L_AC9A:
	jp psg_duracion		;ac9a   ; psg_duracion: La duracion
L_AC9D:
	ld a,(iy+010h)		;ac9d
	and a			;aca0
	jr z,psg_efecto_acaba		;aca1
	ld a,(iy+00ch)		;aca3
	sub 001h		;aca6
	ld (iy+00ch),a		;aca8
	and a			;acab
	jr z,L_ACBD		;acac
	ld a,(iy+00dh)		;acae
	ld (iy+001h),a		;acb1
	ld a,(iy+00eh)		;acb4
	ld (iy+002h),a		;acb7
	jp psg_efecto_pista		;acba   ; psg_efecto_pista: La pista del canal de efectos
L_ACBD:
	ld a,(iy+00ah)		;acbd
	ld (iy+001h),a		;acc0
	ld a,(iy+00bh)		;acc3
	ld (iy+002h),a		;acc6
	ld (iy+000h),001h		;acc9
	ld (iy+010h),000h		;accd
	jp psg_efecto_pista		;acd1   ; psg_efecto_pista: La pista del canal de efectos
psg_efecto_acaba:		; Efecto acabado (0xBDD1 = 0) y el canal B vuelve a la musica (0xBE15) [b14:6F1F]
	xor a			;acd4
	ld (0bdd1h),a		;acd5   ; 0xBDD1 efecto sonando
	inc a			;acd8
	ld (0be15h),a		;acd9
	ld b,020h		;acdc
	push iy		;acde
	pop hl			;ace0
L_ACE1:
	ld (hl),000h		;ace1
	inc hl			;ace3
	djnz L_ACE1		;ace4
	ret			;ace6
L_ACE7:
	inc de			;ace7
	ld a,(de)			;ace8
	ld (iy+008h),a		;ace9
	ld (iy+001h),a		;acec
	inc de			;acef
	ld a,(de)			;acf0
	ld (iy+009h),a		;acf1
	ld (iy+002h),a		;acf4
	jp psg_efecto_pista		;acf7   ; psg_efecto_pista: La pista del canal de efectos
L_ACFA:
	inc de			;acfa
	ld a,(de)			;acfb
	ld (0be12h),a		;acfc
	inc de			;acff
	ld a,(de)			;ad00
	ld (0be13h),a		;ad01
	inc de			;ad04
	ld a,(de)			;ad05
	ld (0be14h),a		;ad06
	inc de			;ad09
	ld a,e			;ad0a
	ld (iy+00ah),a		;ad0b
	ld a,d			;ad0e
	ld (iy+00bh),a		;ad0f
	ld a,(0be12h)		;ad12
	ld (iy+00ch),a		;ad15
	ld a,(0be13h)		;ad18
	ld (iy+001h),a		;ad1b
	ld (iy+00dh),a		;ad1e
	ld a,(0be14h)		;ad21
	ld (iy+002h),a		;ad24
	ld (iy+00eh),a		;ad27
	ld (iy+010h),001h		;ad2a
	jp psg_efecto_pista		;ad2e   ; psg_efecto_pista: La pista del canal de efectos
L_AD31:
	ld hl,0be80h		;ad31
	ld b,020h		;ad34
psg_efecto_cero_bucle:		; Bucle [b14:6F81]
	ld (hl),000h		;ad36
	inc hl			;ad38
	djnz psg_efecto_cero_bucle		;ad39
	ld iy,0be80h		;ad3b
	ld hl,0af32h		;ad3f
	ld a,(0bdd1h)		;ad42   ; 0xBDD1 efecto sonando
	add a,a			;ad45
	add a,l			;ad46
	ld l,a			;ad47
	ld a,(hl)			;ad48
	ld (iy+001h),a		;ad49
	ld (iy+008h),a		;ad4c
	inc hl			;ad4f
	ld a,(hl)			;ad50
	ld (iy+002h),a		;ad51
	ld (iy+009h),a		;ad54
	ld (iy+000h),001h		;ad57
	ret			;ad5b
psg_empieza_musica:		; Empieza la musica 0xBDD3: los tres canales a cero y sus pistas (0xAF7C, tres por cancion) [b14:6FA7]
	ld hl,0be20h		;ad5c
L_AD5F:
	ld b,060h		;ad5f
psg_musica_cero:		; Bucle [b14:6FAC]
	ld (hl),000h		;ad61
L_AD63:
	inc hl			;ad63
L_AD64:
	djnz psg_musica_cero		;ad64
L_AD66:
	ld iy,0be20h		;ad66
L_AD6A:
	ld hl,0af7ch		;ad6a
L_AD6D:
	ld a,(0bdd3h)		;ad6d   ; 0xBDD3 musica sonando
L_AD70:
	add a,a			;ad70
L_AD71:
	ld b,a			;ad71
L_AD72:
	add a,a			;ad72
L_AD73:
	add a,b			;ad73
L_AD74:
	add a,l			;ad74
L_AD75:
	jr nc,psg_musica_pistas		;ad75
	inc h			;ad77
psg_musica_pistas:		; Las tres pistas [b14:6FC3]
	ld l,a			;ad78
L_AD79:
	ld b,003h		;ad79
L_AD7B:
	ld de,00020h		;ad7b
psg_musica_pista:		; Una [b14:6FC9]
	ld a,(hl)			;ad7e
L_AD7F:
	ld (iy+001h),a		;ad7f
L_AD82:
	ld (iy+008h),a		;ad82
L_AD85:
	inc hl			;ad85
L_AD86:
	ld a,(hl)			;ad86
L_AD87:
	ld (iy+002h),a		;ad87
L_AD8A:
	ld (iy+009h),a		;ad8a
L_AD8D:
	ld (iy+000h),001h		;ad8d
L_AD91:
	inc hl			;ad91
L_AD92:
	add iy,de		;ad92
L_AD94:
	djnz psg_musica_pista		;ad94
L_AD96:
	xor a			;ad96
L_AD97:
	ld (0be19h),a		;ad97
L_AD9A:
	ret			;ad9a
psg_volumen:		; Registro B (8, 9 o 10: volumen) = E con 2 menos en el nibble bajo [b14:6FE6]
	ld e,a			;ad9b
L_AD9C:
	ld a,b			;ad9c
L_AD9D:
	cp 009h		;ad9d   ; los registros de volumen (8, 9, 10) bajan 2 en todo; los demas tal cual
L_AD9F:
	jr z,psg_volumen_resta		;ad9f
L_ADA1:
	cp 00ah		;ada1
L_ADA3:
	jr z,psg_volumen_resta		;ada3
L_ADA5:
	cp 008h		;ada5
L_ADA7:
	jr nz,L_ADB5		;ada7
psg_volumen_resta:		; 2 menos sin bajar de 0 [b14:6FF4]
	ld a,e			;ada9
L_ADAA:
	and 0f0h		;adaa   ; deja el bit de envolvente
L_ADAC:
	ld c,a			;adac
L_ADAD:
	ld a,e			;adad
L_ADAE:
	sub 002h		;adae   ; 2 menos sin bajar de 0
L_ADB0:
	jr nc,psg_volumen_pon		;adb0
L_ADB2:
	xor a			;adb2   ; 0
psg_volumen_pon:		; Guarda [b14:6FFE]
	add a,c			;adb3
L_ADB4:
	ld e,a			;adb4
L_ADB5:
	ld a,b			;adb5
L_ADB6:
	jp 00093h		;adb6   ; BIOS WRTPSG - Writes data to PSG-register
psg_escribe:		; Registro B = A [b14:7004]
	ld e,a			;adb9
L_ADBA:
	ld a,b			;adba
L_ADBB:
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
L_ADC4:
	add a,080h		;adc4
L_ADC6:
	ld e,a			;adc6
L_ADC7:
	ld a,007h		;adc7
L_ADC9:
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
	ld (0bc01h),a		;add2
	ld (0be18h),a		;add5
	call psg_mezclador_pon		;add8   ; psg_mezclador_pon: R#7 =
	ld hl,0be00h		;addb   ; 0xBE00 estado del motor de sonido
	ld b,0a0h		;adde
L_ADE0:
	ld (hl),000h		;ade0
	inc hl			;ade2
	djnz L_ADE0		;ade3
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
	defb 002h,003h,002h,001h,000h,011h,000h,011h,012h,013h,012h,011h,000h,001h,0edh,0b0h	; af26  ................
	defb 0ffh,0b0h,019h,0b1h,049h,0b1h,05dh,0b1h,06dh,0b1h,090h,0b1h,0a2h,0b1h,0d6h,0b1h	; af36  ....I.].m.......
	defb 0f0h,0b1h,046h,0b2h,04eh,0b2h,036h,0b0h,03ch,0b0h,043h,0b0h,04bh,0b0h,05dh,0b0h	; af46  ..F.N.6.<.C.K.].
	defb 0a7h,0b0h,079h,0b0h,0a7h,0b0h,086h,0b0h,08fh,0b0h,09dh,0b0h,0a1h,0b0h,0a7h,0b0h	; af56  ..y.............
	defb 0a7h,0b0h,09ah,0afh,09ah,0afh,0d9h,0afh,0efh,0afh,0efh,0afh,0fah,0afh,005h,0b0h	; af66  ................
	defb 027h,0b0h,005h,0b0h,005h,0b0h,005h,0b0h,005h,0b0h,005h,0b0h,06ch,0b2h,092h,0b2h	; af76  '...........l...
	defb 0b3h,0b2h,0fah,0b3h,019h,0b4h,04bh,0b4h,071h,0b4h,08ch,0b4h,09eh,0b4h,0dbh,0b4h	; af86  ......K.q.......
	defb 0e2h,0b4h,000h,0b5h,0ffh,0ffh,0ffh,011h,011h,011h,0ffh,0ffh,0ffh,011h,011h,011h	; af96  ................
	defb 0ffh,0ffh,0ffh,011h,011h,011h,0ffh,0ffh,0ffh,011h,011h,011h,0ffh,0ffh,0ffh,011h	; afa6  ................
	defb 011h,011h,0ffh,0ffh,0ffh,011h,011h,011h,0ffh,0ffh,0ffh,011h,011h,011h,0ffh,0ffh	; afb6  ................
	defb 0ffh,011h,011h,011h,0ffh,0ffh,0ffh,011h,011h,011h,0ffh,0ffh,0ffh,011h,011h,011h	; afc6  ................
	defb 0ffh,0ffh,000h,0fch,0efh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afd6  ................
	defb 0ffh,0feh,0dch,0bah,098h,076h,054h,032h,010h,0fah,05fh,0a5h,0deh,0ffh,0bch,0ddh	; afe6  .....vT2.._.....
	defb 09ah,0bbh,0bbh,000h,014h,08ch,0ffh,0f1h,036h,0adh,0ddh,013h,057h,0aah,0a0h,0fch	; aff6  ........6...W...
	defb 0efh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b006  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0dch,0bah,098h,076h,054h,032h	; b016  .............vT2
	defb 010h,0feh,0cfh,0ech,0efh,0ffh,0cdh,0ddh,0bch,0ddh,0ddh,0a9h,077h,055h,033h,020h	; b026  ............wU3
	defb 0fdh,0ddh,0ddh,0c9h,063h,000h,0fdh,0ddh,0ddh,0dch,0b9h,063h,010h,0edh,0ddh,0ddh	; b036  ....c......c....
	defb 0ddh,0cbh,097h,053h,000h,0edh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh	; b046  ...S............
	defb 0cch,0bbh,0a9h,087h,065h,043h,000h,0edh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh	; b056  ....eC..........
	defb 0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0cbh,0a9h,087h,065h	; b066  ...............e
	defb 054h,032h,000h,0cdh,0cch,0cch,0cch,0cch,0bbh,0aah,0a9h,087h,065h,043h,000h,000h	; b076  T2..........eC..
	defb 0cch,0bbh,0aah,099h,088h,076h,054h,032h,000h,0dch,0cch,0cch,0cch,0cch,0cch,0cch	; b086  .....vT2........
	defb 0cbh,0a9h,087h,065h,043h,021h,000h,0dbh,0bbh,084h,000h,0dbh,0bbh,0bbh,0bbh,084h	; b096  ...eC!..........
	defb 000h,0dch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; b0a6  ................
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; b0b6  ................
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; b0c6  ................
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; b0d6  ................
	defb 0cbh,0a9h,087h,065h,043h,021h,000h,0f0h,06dh,023h,00dh,026h,00dh,024h,00dh,029h	; b0e6  ...eC!..m#.&.$.)
	defb 00dh,024h,00dh,032h,00dh,036h,00dh,042h,0ffh,0f0h,02ch,057h,00ch,055h,00ch,059h	; b0f6  .$.2.6.B..,W.U.Y
	defb 00ch,062h,00ch,066h,00dh,069h,00dh,062h,00dh,059h,00dh,054h,00dh,050h,00dh,049h	; b106  .b.f.i.b.Y.T.P.I
	defb 00dh,047h,0ffh,0f0h,06ch,061h,00ch,063h,00ch,046h,00ch,049h,00ch,061h,00ch,063h	; b116  .G..la.c.F.I.a.c
	defb 00ch,046h,00ch,049h,00ch,061h,00ch,063h,00ch,046h,00ch,049h,00ch,059h,00ch,052h	; b126  .F.I.a.c.F.I.Y.R
	defb 00ch,046h,00ch,040h,00dh,023h,00dh,025h,00dh,029h,00dh,031h,00dh,02bh,00dh,032h	; b136  .F.@.#.%.).1.+.2
	defb 00dh,035h,0ffh,0f0h,06dh,00fh,002h,00dh,00fh,009h,00dh,047h,00dh,039h,00dh,052h	; b146  .5..m......G.9.R
	defb 00dh,059h,00dh,062h,00dh,066h,0ffh,0f0h,06dh,045h,00ch,042h,00dh,00fh,01dh,00dh	; b156  .Y.b.f..mE.B....
	defb 00fh,01ah,00dh,039h,00dh,036h,0ffh,0f0h,06ch,00fh,01dh,00ch,00fh,01ah,00ch,00fh	; b166  ...9.6..l.......
	defb 01dh,00ch,00fh,01ah,00ch,00fh,01dh,006h,00fh,009h,00ch,00fh,008h,00ch,00fh,006h	; b176  ................
	defb 00ch,00fh,004h,00ch,00fh,003h,00ah,00fh,001h,0ffh,0f0h,07dh,065h,00dh,069h,00dh	; b186  ...........}e.i.
	defb 072h,00ah,076h,00ah,076h,00ah,076h,00ah,076h,00ah,076h,0ffh,0f0h,06ch,068h,00ch	; b196  r.v.v.v.v.v..lh.
	defb 065h,00ch,062h,00ch,068h,00ch,072h,00ah,032h,00ah,033h,00ah,032h,00ah,033h,00ah	; b1a6  e.b.h.r.2.3.2.3.
	defb 032h,00dh,033h,00dh,032h,00dh,033h,00dh,032h,00ch,036h,00ch,039h,00ch,042h,00ch	; b1b6  2.3.2.3.2.6.9.B.
	defb 046h,00ch,049h,00ch,052h,00ch,056h,00ch,059h,00ch,062h,00ch,066h,006h,069h,0ffh	; b1c6  F.I.R.V.Y.b.f.i.
	defb 0f0h,02ch,075h,00ch,057h,00ch,078h,00ch,057h,00dh,045h,00dh,052h,00dh,05ah,00dh	; b1d6  .,u.W.x.W.E.R.Z.
	defb 062h,00dh,05ah,00dh,052h,00dh,045h,00dh,039h,0ffh,0f0h,06ch,038h,00dh,024h,00ch	; b1e6  b.Z.R.E.9..l8.$.
	defb 038h,00dh,024h,00ch,038h,00dh,024h,00ch,038h,00dh,024h,00ch,038h,00dh,030h,00dh	; b1f6  8.$.8.$.8.$.8.0.
	defb 021h,00dh,030h,00dh,024h,00dh,030h,00dh,022h,00dh,030h,00dh,021h,00dh,030h,00dh	; b206  !.0.$.0.".0.!.0.
	defb 024h,00dh,030h,00dh,022h,00dh,030h,00dh,021h,00dh,030h,00dh,024h,00dh,030h,00dh	; b216  $.0.".0.!.0.$.0.
	defb 022h,00dh,030h,00dh,021h,00dh,030h,00dh,024h,00dh,030h,00dh,022h,00dh,030h,00dh	; b226  ".0.!.0.$.0.".0.
	defb 021h,00dh,030h,00dh,030h,00dh,030h,00dh,032h,00dh,023h,00dh,035h,00dh,026h,0ffh	; b236  !.0.0.0.2.#.5.&.
	defb 0f0h,02dh,067h,00dh,057h,006h,070h,0ffh,0f0h,04dh,068h,00dh,058h,00dh,071h,00dh	; b246  .-g.W.p..Mh.X.q.
	defb 075h,0ffh,028h,022h,008h,028h,022h,0ffh,036h,022h,026h,032h,026h,031h,026h,032h	; b256  u.(".(".6"&2&1&2
	defb 0ffh,098h,059h,098h,05bh,0ffh,0fbh,001h,001h,001h,001h,006h,0fdh,002h,05eh,0b2h	; b266  ..Y.[.........^.
	defb 036h,029h,026h,039h,026h,038h,026h,039h,036h,029h,026h,039h,026h,038h,026h,039h	; b276  6)&9&8&96)&9&8&9
	defb 0fdh,002h,05eh,0b2h,054h,029h,054h,029h,061h,029h,006h,0ffh,0fbh,001h,001h,001h	; b286  ..^.T)T)a)......
	defb 002h,006h,093h,046h,093h,042h,094h,046h,093h,045h,093h,041h,094h,045h,093h,046h	; b296  ...F.B.F.E.A.E.F
	defb 093h,042h,094h,046h,094h,039h,094h,041h,061h,045h,006h,0ffh,00ah,048h,051h,048h	; b2a6  .B.F.9.AaE...HQH
	defb 052h,048h,055h,048h,056h,008h,048h,055h,048h,056h,008h,048h,051h,048h,052h,048h	; b2b6  RHUHV.HUHV.HQHRH
	defb 055h,048h,056h,048h,059h,008h,048h,059h,008h,048h,062h,008h,048h,059h,008h,048h	; b2c6  UHVHY.HY.Hb.HY.H
	defb 059h,008h,048h,05bh,008h,048h,059h,048h,05bh,008h,048h,059h,008h,048h,055h,048h	; b2d6  Y.H[.HYH[.HY.HUH
	defb 061h,008h,046h,059h,048h,056h,048h,056h,048h,055h,048h,056h,008h,048h,052h,008h	; b2e6  a.FYHVHVHUHV.HR.
	defb 048h,049h,048h,048h,048h,049h,048h,052h,048h,056h,008h,048h,059h,008h,048h,061h	; b2f6  HIHHHIHRHV.HY.Ha
	defb 0fdh,004h,067h,0b2h,061h,059h,006h,0ffh,026h,022h,026h,022h,026h,026h,026h,030h	; b306  ..g.aY..&"&"&&&0
	defb 006h,026h,02bh,006h,026h,029h,026h,026h,026h,026h,028h,027h,028h,029h,026h,030h	; b316  .&+.&)&&&&('()&0
	defb 006h,0ffh,036h,036h,026h,032h,036h,029h,026h,032h,036h,034h,026h,030h,036h,027h	; b326  ..66&26)&264&06'
	defb 026h,030h,036h,027h,028h,02bh,005h,0ffh,026h,022h,026h,022h,026h,032h,006h,026h	; b336  &06'(+..&"&"&2.&
	defb 030h,004h,026h,02bh,026h,030h,004h,026h,02bh,028h,030h,026h,029h,028h,029h,026h	; b346  0.&+&0.&+(0&)()&
	defb 028h,026h,029h,0ffh,048h,049h,008h,0ffh,048h,050h,008h,048h,049h,008h,048h,049h	; b356  (&).HI..HP.HI.HI
	defb 048h,049h,048h,049h,005h,0ffh,046h,039h,048h,042h,008h,048h,040h,008h,048h,042h	; b366  HIHI..F9HB.H@.HB
	defb 008h,046h,037h,048h,042h,008h,048h,040h,008h,048h,042h,008h,0ffh,046h,03bh,048h	; b376  .F7HB.H@.HB..F.H
	defb 042h,008h,048h,041h,008h,048h,042h,008h,0ffh,006h,048h,039h,008h,048h,042h,008h	; b386  B.HA.HB...H9.HB.
	defb 048h,046h,008h,048h,049h,008h,048h,047h,005h,048h,046h,005h,048h,042h,008h,048h	; b396  HF.HI.HG.HF.HB.H
	defb 040h,048h,03bh,048h,039h,005h,0ffh,048h,042h,008h,048h,042h,048h,050h,048h,052h	; b3a6  @H.H9..HB.HBHPHR
	defb 048h,059h,048h,062h,008h,048h,064h,008h,048h,060h,005h,048h,05bh,048h,060h,048h	; b3b6  HYHb.Hd.H`.H[H`H
	defb 067h,008h,048h,066h,008h,048h,060h,048h,05bh,048h,060h,005h,0ffh,006h,048h,042h	; b3c6  g.Hf.H`H[H`...HB
	defb 008h,048h,046h,008h,048h,049h,008h,048h,050h,008h,048h,04bh,005h,048h,049h,005h	; b3d6  .HF.HI.HP.HK.HI.
	defb 048h,046h,008h,048h,047h,048h,049h,048h,050h,008h,0ffh,048h,048h,048h,049h,048h	; b3e6  HF.HGHIHP..HHHIH
	defb 04bh,048h,050h,0ffh,0fch,002h,0fdh,001h,00eh,0b3h,026h,020h,028h,020h,036h,020h	; b3f6  KHP.......& ( 6
	defb 028h,021h,0fdh,001h,00eh,0b3h,028h,029h,028h,029h,028h,031h,028h,029h,028h,029h	; b406  (!....()()(1()()
	defb 028h,029h,0ffh,048h,047h,048h,048h,0fdh,007h,05ah,0b3h,0fdh,001h,05eh,0b3h,048h	; b416  ().HGHH..Z...^.H
	defb 041h,048h,040h,048h,03bh,048h,03ah,048h,039h,048h,038h,048h,047h,048h,048h,0fdh	; b426  AH@H.H:H9H8HGHH.
	defb 007h,05ah,0b3h,0fdh,001h,05eh,0b3h,048h,049h,048h,049h,048h,047h,048h,046h,048h	; b436  .Z...^.HIHIHGHFH
	defb 045h,048h,044h,0ffh,00ah,0fbh,001h,001h,001h,001h,0fdh,001h,0adh,0b3h,048h,050h	; b446  EHD...........HP
	defb 048h,050h,048h,04bh,048h,050h,048h,048h,048h,049h,0fdh,001h,0adh,0b3h,048h,060h	; b456  HPHKHPHHHI....H`
	defb 048h,060h,048h,05bh,048h,059h,048h,058h,048h,059h,0ffh,0fdh,001h,028h,0b3h,028h	; b466  H`H[HYHXHY...(.(
	defb 030h,005h,028h,031h,005h,028h,032h,008h,0fdh,001h,028h,0b3h,028h,031h,005h,028h	; b476  0.(1.(2...(.(1.(
	defb 032h,005h,028h,034h,008h,0ffh,0fdh,001h,06ch,0b3h,0fdh,002h,083h,0b3h,0fdh,001h	; b486  2.(4....l.......
	defb 06ch,0b3h,0fdh,002h,083h,0b3h,0ffh,00ah,0fbh,001h,001h,001h,001h,062h,049h,062h	; b496  l............bIb
	defb 052h,048h,054h,048h,056h,048h,057h,008h,046h,059h,046h,05ah,048h,059h,008h,048h	; b4a6  RHTHVHW.FYFZHY.H
	defb 057h,008h,048h,056h,008h,048h,054h,008h,062h,059h,062h,052h,046h,047h,048h,04bh	; b4b6  W.HV.HT.bYbRFGHK
	defb 048h,051h,048h,052h,046h,054h,048h,056h,048h,057h,008h,048h,054h,008h,048h,051h	; b4c6  HQHRFTHVHW.HT.HQ
	defb 008h,048h,04bh,008h,0ffh,0fch,002h,0fdh,002h,03eh,0b3h,0ffh,0fdh,001h,08fh,0b3h	; b4d6  .HK......>......
	defb 048h,044h,048h,044h,048h,043h,048h,044h,008h,048h,044h,0fdh,001h,08fh,0b3h,006h	; b4e6  HDHDHCHD.HD.....
	defb 048h,044h,048h,044h,048h,043h,048h,044h,0ffh,00ah,0fbh,001h,001h,001h,001h,0fdh	; b4f6  HDHDHCHD........
	defb 001h,0d3h,0b3h,006h,048h,049h,048h,049h,048h,048h,048h,049h,008h,048h,049h,0fdh	; b506  ....HIHIHHHI.HI.
	defb 001h,0d3h,0b3h,0fdh,002h,0f1h,0b3h,0ffh,05bh,006h,053h,059h,008h,0fdh,001h,0d7h	; b516  ........[.SY....
	defb 0b2h,048h,05bh,008h,048h,057h,048h,054h,048h,052h,048h,051h,048h,052h,004h,046h	; b526  .H[.HWHTHRHQHR.F
	defb 062h,008h,048h,047h,046h,048h,048h,049h,0feh,0beh,0b4h,006h,026h,022h,026h,032h	; b536  b.HGFHHI....&"&2
	defb 028h,022h,028h,022h,028h,030h,028h,030h,026h,020h,028h,030h,028h,020h,026h,02ah	; b546  ("("(0(0& (0( &*
	defb 026h,029h,0fbh,001h,001h,001h,002h,02dh,053h,02dh,050h,02dh,059h,02dh,056h,02dh	; b556  &).....-S-P-Y-V-
	defb 055h,02dh,052h,02dh,05ah,02dh,057h,02dh,053h,02dh,050h,02dh,059h,02dh,056h,02dh	; b566  U-R-Z-W-S-P-Y-V-
	defb 055h,02dh,052h,02dh,05ah,02dh,057h,0fbh,000h,026h,029h,026h,022h,0ffh,006h,048h	; b576  U-R-Z-W..&)&"..H
	defb 049h,008h,048h,059h,008h,055h,052h,048h,054h,048h,057h,008h,048h,057h,048h,056h	; b586  I.HY.URHTHW.HWHV
	defb 046h,055h,048h,056h,005h,048h,049h,008h,048h,049h,008h,0ffh,00ah,0fbh,001h,001h	; b596  FUHV.HI.HI......
	defb 001h,001h,048h,050h,048h,051h,048h,052h,008h,048h,062h,008h,055h,056h,048h,057h	; b5a6  ..HPHQHR.Hb.UVHW
	defb 048h,060h,008h,048h,05ah,048h,059h,046h,058h,048h,059h,006h,09ah,049h,09ah,051h	; b5b6  H`.HZHYFXHY..I.Q
	defb 09ah,054h,09ah,059h,008h,048h,052h,008h,0ffh,026h,022h,028h,022h,028h,032h,028h	; b5c6  .T.Y.HR..&"("(2(
	defb 031h,028h,032h,026h,027h,028h,027h,028h,037h,028h,036h,028h,037h,026h,029h,028h	; b5d6  1(2&'('(7(6(7&)(
	defb 029h,036h,029h,028h,029h,028h,029h,006h,036h,022h,008h,0ffh,048h,052h,008h,048h	; b5e6  )6)()().6"..HR.H
	defb 052h,046h,052h,048h,052h,048h,052h,008h,048h,052h,046h,052h,048h,052h,048h,054h	; b5f6  RFRHRHR.HRFRHRHT
	defb 008h,048h,045h,046h,046h,048h,045h,048h,046h,006h,046h,039h,008h,0ffh,00ah,0fbh	; b606  .HEFFHEHF.F9....
	defb 001h,001h,001h,001h,048h,056h,008h,048h,056h,046h,055h,048h,056h,048h,057h,008h	; b616  ....HV.HVFUHVHW.
	defb 048h,057h,046h,056h,048h,057h,048h,059h,008h,048h,048h,046h,049h,048h,048h,048h	; b626  HWFVHWHY.HHFIHHH
	defb 049h,006h,046h,042h,008h,0ffh,0fdh,004h,082h,0b2h,028h,029h,008h,028h,029h,028h	; b636  I.FB......().()(
	defb 029h,028h,030h,028h,031h,028h,032h,006h,026h,022h,008h,0ffh,048h,059h,008h,048h	; b646  )(0(1(2.&"..HY.H
	defb 059h,048h,059h,008h,048h,059h,046h,059h,048h,058h,046h,057h,048h,056h,005h,048h	; b656  YHY.HYFYHXFWHV.H
	defb 039h,048h,040h,048h,041h,048h,042h,006h,048h,059h,006h,0ffh,00ah,0fbh,001h,001h	; b666  9H@HAHB.HY......
	defb 001h,001h,048h,050h,008h,048h,049h,048h,050h,008h,048h,052h,048h,049h,008h,048h	; b676  ..HP.HIHP.HRHI.H
	defb 050h,048h,052h,008h,048h,050h,048h,039h,008h,048h,039h,048h,055h,048h,054h,048h	; b686  PHR.HPH9.H9HUHTH
	defb 053h,048h,052h,006h,048h,062h,006h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b696  SHR.Hb..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6d6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; b6f6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b706  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b716  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b726  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b736  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b746  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b756  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b766  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b776  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b786  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b796  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7d6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; b7f6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b806  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b816  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b826  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b836  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b846  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b856  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b866  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b876  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b886  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b896  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8d6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; b8f6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b906  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b916  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b926  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b936  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b946  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b956  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b966  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b976  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b986  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b996  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9a6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9b6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9c6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9d6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9e6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; b9f6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba06  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba16  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba26  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba36  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba46  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba56  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba66  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba76  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba86  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba96  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; baa6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bab6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bac6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bad6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bae6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; baf6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb06  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb16  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb26  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb36  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb46  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb56  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb66  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb76  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb86  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb96  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bba6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbb6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbc6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbd6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbe6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbf6  ..........
