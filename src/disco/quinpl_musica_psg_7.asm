; ==========================================================================
; QUINPL - disquete MSX2+ - musica_psg_7
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a400


; ======================================================================
; CODIGO 0xa400..0xadbd  (2493 bytes)
; ======================================================================


L_A400:
	ld a,(0bdd0h)		;a400   ; 0xBDD0 efecto pedido
L_A403:
	and a			;a403
L_A404:
	jr z,L_A413		;a404
L_A406:
	ld a,(0bdd0h)		;a406   ; 0xBDD0 efecto pedido
L_A409:
	ld (0bdd1h),a		;a409   ; 0xBDD1 efecto sonando
L_A40C:
	xor a			;a40c
L_A40D:
	ld (0bdd0h),a		;a40d   ; 0xBDD0 efecto pedido
L_A410:
	call L_AD31		;a410
L_A413:
	ld a,(0bdd2h)		;a413   ; 0xBDD2 musica pedida
L_A416:
	and a			;a416
L_A417:
	jr z,L_A435		;a417
L_A419:
	ld a,(0bdd3h)		;a419   ; 0xBDD3 musica sonando
L_A41C:
	and a			;a41c
L_A41D:
	jr z,L_A428		;a41d
L_A41F:
	ld b,a			;a41f
L_A420:
	ld a,(0bdd2h)		;a420   ; 0xBDD2 musica pedida
L_A423:
	cp b			;a423
L_A424:
	jr c,L_A42B		;a424
L_A426:
	jr L_A435		;a426
L_A428:
	ld a,(0bdd2h)		;a428   ; 0xBDD2 musica pedida
L_A42B:
	ld (0bdd3h),a		;a42b   ; 0xBDD3 musica sonando
L_A42E:
	xor a			;a42e
L_A42F:
	ld (0bdd2h),a		;a42f   ; 0xBDD2 musica pedida
L_A432:
	call L_AD5C		;a432
L_A435:
	di			;a435
L_A436:
	ld iy,0be20h		;a436
L_A43A:
	call L_A928		;a43a
L_A43D:
	call L_A8B8		;a43d
L_A440:
	ld iy,0be40h		;a440
L_A444:
	call L_A928		;a444
L_A447:
	call L_A8B8		;a447
L_A44A:
	ld iy,0be60h		;a44a
L_A44E:
	call L_A928		;a44e
L_A451:
	call L_A8B8		;a451
L_A454:
	ld iy,0be80h		;a454
L_A458:
	call L_AC45		;a458
L_A45B:
	ld a,(0be1dh)		;a45b
L_A45E:
	and a			;a45e
L_A45F:
	jr nz,L_A466		;a45f
L_A461:
	ld (0be1ch),a		;a461
L_A464:
	jr L_A4D0		;a464
L_A466:
	ld b,020h		;a466
	cp 001h		;a468
	jr z,L_A472		;a46a
	cp 002h		;a46c
	jr nz,L_A492		;a46e
	ld b,080h		;a470
L_A472:
	ld a,(0be1eh)		;a472
	inc a			;a475
	ld (0be1eh),a		;a476
	cp b			;a479
	jr c,L_A4D0		;a47a
	xor a			;a47c
	ld (0be1eh),a		;a47d
	ld a,(0be1ch)		;a480
	inc a			;a483
	cp 00ch		;a484
	jr c,L_A48D		;a486
	call L_ADD0		;a488
	jr L_A4D0		;a48b
L_A48D:
	ld (0be1ch),a		;a48d
	jr L_A4D0		;a490
L_A492:
	ld b,00ah		;a492
	cp 008h		;a494
	jr z,L_A49A		;a496
	ld b,020h		;a498
L_A49A:
	ld a,(0be1eh)		;a49a
	inc a			;a49d
	ld (0be1eh),a		;a49e
	cp b			;a4a1
	jr c,L_A4B5		;a4a2
	xor a			;a4a4
	ld (0be1eh),a		;a4a5
	ld a,(0be1fh)		;a4a8
	cp 003h		;a4ab
	jr nc,L_A4B1		;a4ad
	ld a,003h		;a4af
L_A4B1:
	inc a			;a4b1
	ld (0be1fh),a		;a4b2
L_A4B5:
	ld a,(0be1fh)		;a4b5
	ld b,a			;a4b8
	ld a,00fh		;a4b9
	sub b			;a4bb
	ld (0be1ch),a		;a4bc
	and a			;a4bf
	jr nz,L_A4D0		;a4c0
	ld (0be1ch),a		;a4c2
	ld (0be1dh),a		;a4c5
	ld (0be1eh),a		;a4c8
	ld (0be1fh),a		;a4cb
	jr L_A4D0		;a4ce
L_A4D0:
	ld a,(0be3dh)		;a4d0
L_A4D3:
	and a			;a4d3
L_A4D4:
	jr z,L_A4E3		;a4d4
	ld hl,0be39h		;a4d6
	inc (hl)			;a4d9
	ld a,(hl)			;a4da
	cp 00ch		;a4db
	jr nz,L_A507		;a4dd
	xor a			;a4df
	ld (hl),a			;a4e0
	jr L_A507		;a4e1
L_A4E3:
	ld hl,0be39h		;a4e3
L_A4E6:
	inc (hl)			;a4e6
L_A4E7:
	ld a,(hl)			;a4e7
L_A4E8:
	cp 008h		;a4e8
L_A4EA:
	jr nz,L_A4EE		;a4ea
L_A4EC:
	xor a			;a4ec
L_A4ED:
	ld (hl),a			;a4ed
L_A4EE:
	sub 002h		;a4ee
L_A4F0:
	cp 0f0h		;a4f0
L_A4F2:
	jr c,L_A4F6		;a4f2
L_A4F4:
	add a,008h		;a4f4
L_A4F6:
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
L_A507:
	ld a,(0be20h)		;a507
L_A50A:
	and a			;a50a
L_A50B:
	jr nz,L_A512		;a50b
L_A50D:
	ld (0be04h),a		;a50d
L_A510:
	jr L_A559		;a510
L_A512:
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
	jr nz,L_A53C		;a52b
	ld a,(0be26h)		;a52d
	ld (0be16h),a		;a530
	ld a,(0bc01h)		;a533
	res 3,a		;a536
	set 0,a		;a538
	jr L_A546		;a53a
L_A53C:
	ld (0be06h),a		;a53c
L_A53F:
	ld a,(0bc01h)		;a53f
L_A542:
	set 3,a		;a542
L_A544:
	res 0,a		;a544
L_A546:
	ld (0bc01h),a		;a546
L_A549:
	ld a,0ffh		;a549
L_A54B:
	ld (0be0dh),a		;a54b
L_A54E:
	ld (0be17h),a		;a54e
L_A551:
	jr L_A559		;a551
L_A553:
	ld a,(0be2fh)		;a553
L_A556:
	ld (0be04h),a		;a556
L_A559:
	ld a,(0be80h)		;a559
L_A55C:
	and a			;a55c
L_A55D:
	jr nz,L_A5CB		;a55d
L_A55F:
	ld a,(0be40h)		;a55f
L_A562:
	and a			;a562
L_A563:
	jr nz,L_A56C		;a563
L_A565:
	xor a			;a565
L_A566:
	ld (0be07h),a		;a566
L_A569:
	jp L_A5FB		;a569
L_A56C:
	ld a,(0be15h)		;a56c
L_A56F:
	and a			;a56f
L_A570:
	jr z,L_A57F		;a570
L_A572:
	xor a			;a572
L_A573:
	ld (0be15h),a		;a573
L_A576:
	ld a,(0be40h)		;a576
L_A579:
	cp 002h		;a579
L_A57B:
	jr z,L_A586		;a57b
L_A57D:
	jr L_A58A		;a57d
L_A57F:
	ld a,(0be40h)		;a57f
L_A582:
	cp 002h		;a582
L_A584:
	jr nz,L_A5C3		;a584
L_A586:
	inc a			;a586
L_A587:
	ld (0be40h),a		;a587
L_A58A:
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
	jr nz,L_A5AC		;a59b
	ld a,(0be46h)		;a59d
	ld (0be16h),a		;a5a0
	ld a,(0bc01h)		;a5a3
	res 4,a		;a5a6
	set 1,a		;a5a8
	jr L_A5B6		;a5aa
L_A5AC:
	ld (0be09h),a		;a5ac
L_A5AF:
	ld a,(0bc01h)		;a5af
L_A5B2:
	set 4,a		;a5b2
L_A5B4:
	res 1,a		;a5b4
L_A5B6:
	ld (0bc01h),a		;a5b6
L_A5B9:
	ld a,0ffh		;a5b9
L_A5BB:
	ld (0be0eh),a		;a5bb
L_A5BE:
	ld (0be17h),a		;a5be
L_A5C1:
	jr L_A5FB		;a5c1
L_A5C3:
	ld a,(0be4fh)		;a5c3
L_A5C6:
	ld (0be07h),a		;a5c6
L_A5C9:
	jr L_A5FB		;a5c9
L_A5CB:
	cp 002h		;a5cb
L_A5CD:
	jr nz,L_A5F5		;a5cd
L_A5CF:
	inc a			;a5cf
L_A5D0:
	ld (0be80h),a		;a5d0
L_A5D3:
	ld a,(0be8fh)		;a5d3
L_A5D6:
	ld (0be07h),a		;a5d6
L_A5D9:
	ld a,(0be86h)		;a5d9
L_A5DC:
	ld (0be08h),a		;a5dc
L_A5DF:
	ld a,(0be87h)		;a5df
L_A5E2:
	cp 00fh		;a5e2
L_A5E4:
	jr nz,L_A5AC		;a5e4
L_A5E6:
	ld a,(0be86h)		;a5e6
L_A5E9:
	ld (0be16h),a		;a5e9
L_A5EC:
	ld a,(0bc01h)		;a5ec
L_A5EF:
	res 4,a		;a5ef
L_A5F1:
	set 1,a		;a5f1
L_A5F3:
	jr L_A5B6		;a5f3
L_A5F5:
	ld a,(0be8fh)		;a5f5
	ld (0be07h),a		;a5f8
L_A5FB:
	ld a,(0be60h)		;a5fb
L_A5FE:
	and a			;a5fe
L_A5FF:
	jr nz,L_A606		;a5ff
L_A601:
	ld (0be0ah),a		;a601
L_A604:
	jr L_A64D		;a604
L_A606:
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
	jr nz,L_A630		;a61f
	ld a,(0be66h)		;a621
	ld (0be16h),a		;a624
	ld a,(0bc01h)		;a627
	res 5,a		;a62a
	set 2,a		;a62c
	jr L_A63A		;a62e
L_A630:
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
	jr L_A64D		;a645
L_A647:
	ld a,(0be6fh)		;a647
L_A64A:
	ld (0be0ah),a		;a64a
L_A64D:
	ld iy,0be20h		;a64d
L_A651:
	ld a,(0be0dh)		;a651
L_A654:
	cp 0ffh		;a654
L_A656:
	jr z,L_A6B9		;a656
L_A658:
	call L_A678		;a658
L_A65B:
	ld a,(0be0dh)		;a65b
L_A65E:
	ld b,a			;a65e
L_A65F:
	ld a,(0be04h)		;a65f
L_A662:
	cp b			;a662
L_A663:
	jp nz,L_A6D1		;a663
L_A666:
	ld a,(iy+013h)		;a666
L_A669:
	and a			;a669
L_A66A:
	jp nz,L_A6E5		;a66a
L_A66D:
	ld a,(0be06h)		;a66d
L_A670:
	ld l,a			;a670
L_A671:
	ld a,(0be05h)		;a671
L_A674:
	ld h,a			;a674
L_A675:
	jp L_A6E5		;a675
L_A678:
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
	jr nz,L_A694		;a68f
L_A691:
	add hl,de			;a691
L_A692:
	jr L_A69C		;a692
L_A694:
	xor a			;a694
L_A695:
	sbc hl,de		;a695
L_A697:
	jr nc,L_A69C		;a697
	ld hl,00000h		;a699
L_A69C:
	ld a,(iy+012h)		;a69c
L_A69F:
	and a			;a69f
L_A6A0:
	jr z,L_A6AA		;a6a0
	ld a,h			;a6a2
	ld (0be05h),a		;a6a3
	ld a,l			;a6a6
	ld (0be06h),a		;a6a7
L_A6AA:
	ld a,h			;a6aa
L_A6AB:
	ld b,001h		;a6ab
L_A6AD:
	call L_ADB9		;a6ad
L_A6B0:
	ld a,l			;a6b0
L_A6B1:
	ld b,000h		;a6b1
L_A6B3:
	call L_ADB9		;a6b3
L_A6B6:
	ld a,001h		;a6b6
L_A6B8:
	ret			;a6b8
L_A6B9:
	call L_A678		;a6b9
L_A6BC:
	and a			;a6bc
L_A6BD:
	jr nz,L_A6D1		;a6bd
L_A6BF:
	ld a,(0be05h)		;a6bf
L_A6C2:
	ld h,a			;a6c2
L_A6C3:
	ld b,001h		;a6c3
L_A6C5:
	call L_ADB9		;a6c5
L_A6C8:
	ld a,(0be06h)		;a6c8
L_A6CB:
	ld l,a			;a6cb
L_A6CC:
	ld b,000h		;a6cc
L_A6CE:
	call L_ADB9		;a6ce
L_A6D1:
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
	jr nc,L_A6DF		;a6dc
	xor a			;a6de
L_A6DF:
	ld b,008h		;a6df
L_A6E1:
	ld e,a			;a6e1
L_A6E2:
	call L_AD9B		;a6e2
L_A6E5:
	ld a,(iy+01fh)		;a6e5
L_A6E8:
	and a			;a6e8
L_A6E9:
	jp z,L_A718		;a6e9
	ld a,(iy+01eh)		;a6ec
	add a,a			;a6ef
	ld de,0bf00h		;a6f0
	add a,e			;a6f3
	ld e,a			;a6f4
	ld a,(iy+01dh)		;a6f5
	and a			;a6f8
	jr z,L_A700		;a6f9
	ld a,(0be04h)		;a6fb
	jr L_A708		;a6fe
L_A700:
	ld a,(0be04h)		;a700
	sub 002h		;a703
	jr nc,L_A708		;a705
	xor a			;a707
L_A708:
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
L_A718:
	ld a,(0be80h)		;a718
L_A71B:
	and a			;a71b
L_A71C:
	jp nz,L_A759		;a71c
L_A71F:
	ld a,(iy+01dh)		;a71f
L_A722:
	and a			;a722
L_A723:
	jp z,L_A72D		;a723
	ld a,(iy+01eh)		;a726
	sub 004h		;a729
	jr L_A739		;a72b
L_A72D:
	ld a,(iy+01fh)		;a72d
L_A730:
	and a			;a730
L_A731:
	jp z,L_A759		;a731
	ld b,a			;a734
	ld a,(iy+01eh)		;a735
	sub b			;a738
L_A739:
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
	jp L_A7B5		;a756
L_A759:
	ld iy,0be40h		;a759
L_A75D:
	ld a,(0be0eh)		;a75d
L_A760:
	cp 0ffh		;a760
L_A762:
	jr z,L_A7AF		;a762
L_A764:
	call L_A773		;a764
L_A767:
	ld a,(0be0eh)		;a767
L_A76A:
	ld b,a			;a76a
L_A76B:
	ld a,(0be07h)		;a76b
L_A76E:
	cp b			;a76e
L_A76F:
	jr z,L_A7D9		;a76f
L_A771:
	jr L_A7C5		;a771
L_A773:
	ld a,(iy+013h)		;a773
L_A776:
	and a			;a776
L_A777:
	ret z			;a777
	ld a,(0be09h)		;a778
	ld l,a			;a77b
	ld a,(0be08h)		;a77c
	ld h,a			;a77f
	ld e,(iy+01ah)		;a780
	ld d,(iy+01bh)		;a783
	ld a,(iy+01ch)		;a786
	and a			;a789
	jr nz,L_A78F		;a78a
	add hl,de			;a78c
	jr L_A792		;a78d
L_A78F:
	xor a			;a78f
	sbc hl,de		;a790
L_A792:
	ld a,(iy+012h)		;a792
	and a			;a795
	jr nz,L_A7A0		;a796
	ld a,h			;a798
	ld (0be08h),a		;a799
	ld a,l			;a79c
	ld (0be09h),a		;a79d
L_A7A0:
	ld a,h			;a7a0
	ld b,003h		;a7a1
	call L_ADB9		;a7a3
	ld a,l			;a7a6
	ld b,002h		;a7a7
	call L_ADB9		;a7a9
	ld a,001h		;a7ac
	ret			;a7ae
L_A7AF:
	call L_A773		;a7af
L_A7B2:
	and a			;a7b2
L_A7B3:
	jr nz,L_A7C5		;a7b3
L_A7B5:
	ld a,(0be08h)		;a7b5
L_A7B8:
	ld b,003h		;a7b8
L_A7BA:
	call L_ADB9		;a7ba
L_A7BD:
	ld a,(0be09h)		;a7bd
L_A7C0:
	ld b,002h		;a7c0
L_A7C2:
	call L_ADB9		;a7c2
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
	jr nc,L_A7D3		;a7d0
	xor a			;a7d2
L_A7D3:
	ld b,009h		;a7d3
L_A7D5:
	ld e,a			;a7d5
L_A7D6:
	call L_AD9B		;a7d6
L_A7D9:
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
	jp L_A869		;a80a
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
	jr z,L_A88D		;a823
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
	jr L_A846		;a841
L_A843:
	xor a			;a843
L_A844:
	sbc hl,de		;a844
L_A846:
	ld a,(iy+013h)		;a846
L_A849:
	and a			;a849
L_A84A:
	jr nz,L_A854		;a84a
	ld a,h			;a84c
	ld (0be0bh),a		;a84d
	ld a,l			;a850
	ld (0be0ch),a		;a851
L_A854:
	ld a,h			;a854
L_A855:
	ld b,005h		;a855
L_A857:
	call L_ADB9		;a857
L_A85A:
	ld a,l			;a85a
L_A85B:
	ld b,004h		;a85b
L_A85D:
	call L_ADB9		;a85d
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
L_A869:
	ld a,(0be0bh)		;a869
L_A86C:
	ld b,005h		;a86c
L_A86E:
	call L_ADB9		;a86e
L_A871:
	ld a,(0be0ch)		;a871
L_A874:
	ld b,004h		;a874
L_A876:
	call L_ADB9		;a876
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
	jr nc,L_A887		;a884
	xor a			;a886
L_A887:
	ld b,00ah		;a887
L_A889:
	ld e,a			;a889
L_A88A:
	call L_AD9B		;a88a
L_A88D:
	ld a,(0be1ah)		;a88d
L_A890:
	and a			;a890
L_A891:
	jr z,L_A89F		;a891
L_A893:
	xor a			;a893
L_A894:
	ld (0be1ah),a		;a894
L_A897:
	ld a,(0be16h)		;a897
L_A89A:
	ld b,006h		;a89a
L_A89C:
	call L_ADB9		;a89c
L_A89F:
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
	call L_ADC2		;a8b4
L_A8B7:
	ret			;a8b7
L_A8B8:
	ld a,(iy+013h)		;a8b8
L_A8BB:
	and a			;a8bb
L_A8BC:
	jr nz,L_A8C7		;a8bc
L_A8BE:
	ld (iy+01ah),000h		;a8be
L_A8C2:
	ld (iy+01bh),000h		;a8c2
L_A8C6:
	ret			;a8c6
L_A8C7:
	dec (iy+017h)		;a8c7
L_A8CA:
	jr nz,L_A8E4		;a8ca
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
	jr nc,L_A8E4		;a8de
L_A8E0:
	add a,b			;a8e0
L_A8E1:
	ld (iy+018h),a		;a8e1
L_A8E4:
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
	jr z,L_A91F		;a914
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
L_A91F:
	ld a,l			;a91f
L_A920:
	ld (iy+01ah),a		;a920
L_A923:
	ld a,h			;a923
L_A924:
	ld (iy+01bh),a		;a924
L_A927:
	ret			;a927
L_A928:
	ld a,(iy+000h)		;a928
L_A92B:
	and a			;a92b
L_A92C:
	ret z			;a92c
L_A92D:
	cp 001h		;a92d
L_A92F:
	jp nz,L_ABE2		;a92f
L_A932:
	ld e,(iy+001h)		;a932
L_A935:
	ld d,(iy+002h)		;a935
L_A938:
	ld a,(de)			;a938
L_A939:
	cp 0ffh		;a939
L_A93B:
	jp z,L_AA97		;a93b
L_A93E:
	cp 0feh		;a93e
L_A940:
	jp z,L_AAE1		;a940
L_A943:
	cp 0fdh		;a943
L_A945:
	jp z,L_AAF4		;a945
L_A948:
	cp 0fch		;a948
L_A94A:
	jp z,L_AB2B		;a94a
L_A94D:
	cp 0fbh		;a94d
L_A94F:
	jp z,L_AB34		;a94f
L_A952:
	cp 0fah		;a952
L_A954:
	jp z,L_AB62		;a954
L_A957:
	cp 0f9h		;a957
L_A959:
	jp z,L_AB8A		;a959
L_A95C:
	cp 0f8h		;a95c
L_A95E:
	jp z,L_ABB8		;a95e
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
	jr nz,L_A9AA		;a978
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
	jr nz,L_A98C		;a986
	inc de			;a988
	ld a,(de)			;a989
	jr L_A9A3		;a98a
L_A98C:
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
L_A9A3:
	ld (iy+005h),a		;a9a3
L_A9A6:
	xor a			;a9a6
L_A9A7:
	jp L_AA89		;a9a7
L_A9AA:
	cp 010h		;a9aa
L_A9AC:
	jr nz,L_A9DC		;a9ac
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
	jp L_AA35		;a9c7
L_A9CA:
	ld hl,0ae19h		;a9ca
	add a,l			;a9cd
	jr nc,L_A9D1		;a9ce
	inc h			;a9d0
L_A9D1:
	ld l,a			;a9d1
	ld a,(hl)			;a9d2
	ld (iy+003h),a		;a9d3
	ld a,(de)			;a9d6
	and 00fh		;a9d7
	jp L_AA1B		;a9d9
L_A9DC:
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
	jr nc,L_A9EC		;a9e9
	inc h			;a9eb
L_A9EC:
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
L_AA0F:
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
L_AA35:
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
L_AA3F:
	ld a,(de)			;aa3f
L_AA40:
	and 00fh		;aa40
L_AA42:
	cp 00fh		;aa42
L_AA44:
	jr nz,L_AA55		;aa44
L_AA46:
	inc de			;aa46
L_AA47:
	ld a,(de)			;aa47
L_AA48:
	ld (iy+006h),a		;aa48
L_AA4B:
	ld (0be1ah),a		;aa4b
L_AA4E:
	ld (iy+007h),00fh		;aa4e
L_AA52:
	jp L_AA89		;aa52
L_AA55:
	ld (0be12h),a		;aa55
	inc de			;aa58
	ld a,(de)			;aa59
	jp L_AA80		;aa5a
L_AA5D:
	ld hl,0ae28h		;aa5d
L_AA60:
	add a,l			;aa60
L_AA61:
	jr nc,L_AA64		;aa61
	inc h			;aa63
L_AA64:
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
L_AA80:
	ld (iy+007h),a		;aa80
L_AA83:
	ld a,(0be12h)		;aa83
L_AA86:
	ld (iy+006h),a		;aa86
L_AA89:
	ld (iy+000h),002h		;aa89
L_AA8D:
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
L_AA97:
	ld a,(iy+010h)		;aa97
L_AA9A:
	and a			;aa9a
L_AA9B:
	jr z,L_AACE		;aa9b
L_AA9D:
	ld a,(iy+00ch)		;aa9d
L_AAA0:
	sub 001h		;aaa0
L_AAA2:
	ld (iy+00ch),a		;aaa2
L_AAA5:
	and a			;aaa5
L_AAA6:
	jr z,L_AAB7		;aaa6
L_AAA8:
	ld a,(iy+00dh)		;aaa8
L_AAAB:
	ld (iy+001h),a		;aaab
L_AAAE:
	ld a,(iy+00eh)		;aaae
L_AAB1:
	ld (iy+002h),a		;aab1
L_AAB4:
	jp L_A928		;aab4
L_AAB7:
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
	jp L_A928		;aacb
L_AACE:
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
L_AAE1:
	inc de			;aae1
	ld a,(de)			;aae2
	ld (iy+008h),a		;aae3
	ld (iy+001h),a		;aae6
	inc de			;aae9
	ld a,(de)			;aaea
	ld (iy+009h),a		;aaeb
	ld (iy+002h),a		;aaee
	jp L_A928		;aaf1
L_AAF4:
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
	jp L_A928		;ab28
L_AB2B:
	inc de			;ab2b
L_AB2C:
	ld a,(de)			;ab2c
L_AB2D:
	ld (0be19h),a		;ab2d
L_AB30:
	inc de			;ab30
L_AB31:
	jp L_A938		;ab31
L_AB34:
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
	jr nz,L_AB46		;ab3c
L_AB3E:
	ld (iy+013h),a		;ab3e
L_AB41:
	ld (iy+012h),a		;ab41
L_AB44:
	jr L_AB5E		;ab44
L_AB46:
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
	jp L_A938		;ab5f
L_AB62:
	inc de			;ab62
	ld a,(de)			;ab63
	and a			;ab64
	jr nz,L_AB6F		;ab65
	ld (iy+01fh),a		;ab67
	ld (iy+013h),a		;ab6a
	jr L_AB5E		;ab6d
L_AB6F:
	ld (iy+01eh),000h		;ab6f
	ld (iy+01fh),a		;ab73
	inc de			;ab76
L_AB77:
	ld a,(iy+01fh)		;ab77
	add a,a			;ab7a
	ld b,a			;ab7b
	ld hl,0c000h		;ab7c
	ld a,l			;ab7f
	sub b			;ab80
	ld l,a			;ab81
L_AB82:
	ld (hl),000h		;ab82
	inc l			;ab84
	djnz L_AB82		;ab85
	jp L_A938		;ab87
L_AB8A:
	inc de			;ab8a
	ld a,(de)			;ab8b
	and a			;ab8c
	jr nz,L_AB9A		;ab8d
	ld (iy+013h),a		;ab8f
	ld (iy+01dh),a		;ab92
	ld (iy+01fh),a		;ab95
	jr L_AB5E		;ab98
L_AB9A:
	ld (iy+013h),001h		;ab9a
	ld (iy+014h),001h		;ab9e
	ld (iy+015h),001h		;aba2
	ld (iy+016h),001h		;aba6
	ld (iy+017h),001h		;abaa
	ld (iy+01fh),001h		;abae
	ld (iy+01dh),001h		;abb2
	jr L_AB77		;abb6
L_ABB8:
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
	jp L_A938		;abca
L_ABCD:
	ld a,(iy+005h)		;abcd
L_ABD0:
	sub 001h		;abd0
L_ABD2:
	ld (iy+005h),a		;abd2
L_ABD5:
	and a			;abd5
L_ABD6:
	jr nz,L_ABF4		;abd6
L_ABD8:
	ld (iy+000h),001h		;abd8
L_ABDC:
	call L_AC0E		;abdc
L_ABDF:
	jp L_AC45		;abdf
L_ABE2:
	ld a,(iy+005h)		;abe2
L_ABE5:
	sub 001h		;abe5
L_ABE7:
	ld (iy+005h),a		;abe7
L_ABEA:
	and a			;abea
L_ABEB:
	jr nz,L_ABF4		;abeb
L_ABED:
	ld (iy+000h),001h		;abed
L_ABF1:
	jp L_A928		;abf1
L_ABF4:
	ld a,(iy+004h)		;abf4
L_ABF7:
	and a			;abf7
L_ABF8:
	jr nz,L_ABFB		;abf8
L_ABFA:
	ret			;abfa
L_ABFB:
	cp 001h		;abfb
L_ABFD:
	jr nz,L_AC0E		;abfd
	ld a,(iy+003h)		;abff
	sub 001h		;ac02
	ld (iy+003h),a		;ac04
	and a			;ac07
	ret nz			;ac08
	ld (iy+00fh),000h		;ac09
	ret			;ac0d
L_AC0E:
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
	jr z,L_AC2D		;ac1f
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
	jp L_AC39		;ac2a
L_AC2D:
	ld a,(de)			;ac2d
L_AC2E:
	and 00fh		;ac2e
L_AC30:
	and a			;ac30
L_AC31:
	jr z,L_AC37		;ac31
L_AC33:
	inc de			;ac33
L_AC34:
	jp L_AC39		;ac34
L_AC37:
	xor a			;ac37
L_AC38:
	ld d,a			;ac38
L_AC39:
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
L_AC45:
	ld a,(iy+000h)		;ac45
L_AC48:
	and a			;ac48
L_AC49:
	ret z			;ac49
L_AC4A:
	cp 001h		;ac4a
L_AC4C:
	jp nz,L_ABCD		;ac4c
L_AC4F:
	ld e,(iy+001h)		;ac4f
L_AC52:
	ld d,(iy+002h)		;ac52
L_AC55:
	ld a,(de)			;ac55
L_AC56:
	cp 0ffh		;ac56
L_AC58:
	jp z,L_AC9D		;ac58
L_AC5B:
	cp 0feh		;ac5b
L_AC5D:
	jp z,L_ACE7		;ac5d
L_AC60:
	cp 0fdh		;ac60
L_AC62:
	jp z,L_ACFA		;ac62
L_AC65:
	cp 0f0h		;ac65
L_AC67:
	jr nz,L_AC9A		;ac67
L_AC69:
	inc de			;ac69
L_AC6A:
	ld a,(de)			;ac6a
L_AC6B:
	and 0f0h		;ac6b
L_AC6D:
	rrca			;ac6d
L_AC6E:
	rrca			;ac6e
L_AC6F:
	rrca			;ac6f
L_AC70:
	ld hl,0af68h		;ac70
L_AC73:
	add a,l			;ac73
L_AC74:
	jr nc,L_AC77		;ac74
	inc h			;ac76
L_AC77:
	ld l,a			;ac77
L_AC78:
	ld a,(hl)			;ac78
L_AC79:
	ld (0be10h),a		;ac79
L_AC7C:
	inc hl			;ac7c
L_AC7D:
	ld a,(hl)			;ac7d
L_AC7E:
	ld (0be11h),a		;ac7e
L_AC81:
	ld hl,(0be10h)		;ac81
L_AC84:
	ld a,(hl)			;ac84
L_AC85:
	and 0f0h		;ac85
L_AC87:
	rrca			;ac87
L_AC88:
	rrca			;ac88
L_AC89:
	rrca			;ac89
L_AC8A:
	rrca			;ac8a
L_AC8B:
	ld (iy+00fh),a		;ac8b
L_AC8E:
	ld a,(0be10h)		;ac8e
L_AC91:
	ld (iy+003h),a		;ac91
L_AC94:
	ld a,(0be11h)		;ac94
L_AC97:
	ld (iy+004h),a		;ac97
L_AC9A:
	jp L_AA0F		;ac9a
L_AC9D:
	ld a,(iy+010h)		;ac9d
L_ACA0:
	and a			;aca0
L_ACA1:
	jr z,L_ACD4		;aca1
	ld a,(iy+00ch)		;aca3
	sub 001h		;aca6
	ld (iy+00ch),a		;aca8
	and a			;acab
	jr z,L_ACBD		;acac
	ld a,(iy+00dh)		;acae
	ld (iy+001h),a		;acb1
	ld a,(iy+00eh)		;acb4
	ld (iy+002h),a		;acb7
	jp L_AC45		;acba
L_ACBD:
	ld a,(iy+00ah)		;acbd
	ld (iy+001h),a		;acc0
	ld a,(iy+00bh)		;acc3
	ld (iy+002h),a		;acc6
	ld (iy+000h),001h		;acc9
	ld (iy+010h),000h		;accd
	jp L_AC45		;acd1
L_ACD4:
	xor a			;acd4
L_ACD5:
	ld (0bdd1h),a		;acd5   ; 0xBDD1 efecto sonando
L_ACD8:
	inc a			;acd8
L_ACD9:
	ld (0be15h),a		;acd9
L_ACDC:
	ld b,020h		;acdc
L_ACDE:
	push iy		;acde
L_ACE0:
	pop hl			;ace0
L_ACE1:
	ld (hl),000h		;ace1
L_ACE3:
	inc hl			;ace3
L_ACE4:
	djnz L_ACE1		;ace4
L_ACE6:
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
	jp L_AC45		;acf7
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
	jp L_AC45		;ad2e
L_AD31:
	ld hl,0be80h		;ad31
L_AD34:
	ld b,020h		;ad34
L_AD36:
	ld (hl),000h		;ad36
L_AD38:
	inc hl			;ad38
L_AD39:
	djnz L_AD36		;ad39
L_AD3B:
	ld iy,0be80h		;ad3b
L_AD3F:
	ld hl,0af32h		;ad3f
L_AD42:
	ld a,(0bdd1h)		;ad42   ; 0xBDD1 efecto sonando
L_AD45:
	add a,a			;ad45
L_AD46:
	add a,l			;ad46
L_AD47:
	ld l,a			;ad47
L_AD48:
	ld a,(hl)			;ad48
L_AD49:
	ld (iy+001h),a		;ad49
L_AD4C:
	ld (iy+008h),a		;ad4c
L_AD4F:
	inc hl			;ad4f
L_AD50:
	ld a,(hl)			;ad50
L_AD51:
	ld (iy+002h),a		;ad51
L_AD54:
	ld (iy+009h),a		;ad54
L_AD57:
	ld (iy+000h),001h		;ad57
L_AD5B:
	ret			;ad5b
L_AD5C:
	ld hl,0be20h		;ad5c
L_AD5F:
	ld b,060h		;ad5f
L_AD61:
	ld (hl),000h		;ad61
L_AD63:
	inc hl			;ad63
L_AD64:
	djnz L_AD61		;ad64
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
	jr nc,L_AD78		;ad75
	inc h			;ad77
L_AD78:
	ld l,a			;ad78
L_AD79:
	ld b,003h		;ad79
L_AD7B:
	ld de,00020h		;ad7b
L_AD7E:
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
	djnz L_AD7E		;ad94
L_AD96:
	xor a			;ad96
L_AD97:
	ld (0be19h),a		;ad97
L_AD9A:
	ret			;ad9a
L_AD9B:
	ld e,a			;ad9b
L_AD9C:
	ld a,b			;ad9c
L_AD9D:
	cp 009h		;ad9d
L_AD9F:
	jr z,L_ADA9		;ad9f
L_ADA1:
	cp 00ah		;ada1
L_ADA3:
	jr z,L_ADA9		;ada3
L_ADA5:
	cp 008h		;ada5
L_ADA7:
	jr nz,L_ADB5		;ada7
L_ADA9:
	ld a,e			;ada9
L_ADAA:
	and 0f0h		;adaa
L_ADAC:
	ld c,a			;adac
L_ADAD:
	ld a,e			;adad
L_ADAE:
	sub 002h		;adae
L_ADB0:
	jr nc,L_ADB3		;adb0
L_ADB2:
	xor a			;adb2
L_ADB3:
	add a,c			;adb3
L_ADB4:
	ld e,a			;adb4
L_ADB5:
	ld a,b			;adb5
L_ADB6:
	jp 00093h		;adb6   ; BIOS WRTPSG - Writes data to PSG-register
L_ADB9:
	ld e,a			;adb9
L_ADBA:
	ld a,b			;adba
L_ADBB:
	jr L_ADB6		;adbb

; ----------------------------------------------------------------------
; DATOS sin identificar  0xadbd..0xadc2  (5 bytes)
DATA_ADBD:
	defb 05fh,078h,03ch,018h,0f4h	; adbd

; ======================================================================
; CODIGO 0xadc2..0xadcb  (9 bytes)
; ======================================================================


L_ADC2:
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
DATA_ADCB:
	defb 05fh,03eh,006h,018h,0e6h	; adcb

; ======================================================================
; CODIGO 0xadd0..0xade6  (22 bytes)
; ======================================================================


L_ADD0:
	ld a,0ffh		;add0
	ld (0bc01h),a		;add2
	ld (0be18h),a		;add5
	call L_ADC2		;add8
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
	defb 027h,0b0h,005h,0b0h,005h,0b0h,005h,0b0h,005h,0b0h,005h,0b0h,051h,0b3h,060h,0b3h	; af76  '...........Q.`.
	defb 06eh,0b3h,0e4h,0b3h,027h,0b4h,046h,0b4h,072h,0b4h,095h,0b4h,0b8h,0b4h,0dfh,0b4h	; af86  n...'.F.r.......
	defb 0f5h,0b4h,016h,0b5h,0ffh,0ffh,0ffh,011h,011h,011h,0ffh,0ffh,0ffh,011h,011h,011h	; af96  ................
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
	defb 075h,0ffh,026h,022h,026h,032h,026h,036h,026h,035h,008h,026h,032h,028h,029h,026h	; b256  u.&"&2&6&5.&2()&
	defb 028h,026h,029h,026h,022h,026h,032h,028h,028h,026h,029h,028h,026h,002h,0ffh,026h	; b266  (&)&"&2((&)(&..&
	defb 023h,026h,033h,026h,037h,026h,036h,008h,026h,033h,028h,02ah,026h,029h,026h,02ah	; b276  #&3&7&6.&3(*&)&*
	defb 026h,023h,026h,033h,028h,029h,026h,02ah,028h,027h,002h,0ffh,028h,024h,028h,027h	; b286  &#&3()&*('..($('
	defb 028h,02ah,028h,027h,028h,024h,028h,027h,028h,02ah,028h,027h,028h,031h,028h,02ah	; b296  (*('($('(*('(1(*
	defb 028h,027h,028h,024h,028h,021h,028h,024h,028h,027h,028h,02ah,0ffh,028h,022h,008h	; b2a6  ('($(!($('(*.(".
	defb 028h,022h,0ffh,048h,050h,008h,048h,049h,008h,048h,050h,008h,048h,049h,008h,048h	; b2b6  (".HP.HI.HP.HI.H
	defb 050h,048h,049h,008h,048h,049h,048h,050h,008h,048h,049h,008h,048h,050h,008h,048h	; b2c6  PHI.HIHP.HI.HP.H
	defb 049h,008h,048h,050h,048h,049h,008h,048h,050h,002h,0ffh,048h,051h,008h,048h,04ah	; b2d6  I.HPHI.HP..HQ.HJ
	defb 008h,048h,051h,008h,048h,04ah,008h,048h,051h,048h,04ah,008h,048h,04ah,048h,051h	; b2e6  .HQ.HJ.HQHJ.HJHQ
	defb 008h,048h,04ah,008h,048h,051h,008h,048h,04ah,008h,048h,051h,048h,04ah,008h,048h	; b2f6  .HJ.HQ.HJ.HQHJ.H
	defb 051h,002h,0ffh,004h,098h,05ah,098h,059h,063h,05ah,098h,051h,098h,050h,062h,051h	; b306  Q....Z.YcZ.Q.PbQ
	defb 0a6h,051h,048h,057h,008h,048h,057h,008h,048h,057h,048h,057h,006h,0ffh,0c8h,058h	; b316  .QHW.HW.HWHW...X
	defb 0ffh,0c8h,059h,0ffh,098h,061h,098h,060h,063h,061h,098h,054h,098h,053h,063h,054h	; b326  ..Y..a.`ca.T.ScT
	defb 048h,054h,048h,054h,048h,054h,048h,054h,008h,048h,054h,048h,059h,048h,05ah,048h	; b336  HTHTHTHT.HTHYHZH
	defb 061h,008h,048h,060h,008h,048h,05ah,048h,060h,006h,0ffh,0fch,002h,0fdh,002h,058h	; b346  a.H`.HZH`......X
	defb 0b2h,0fdh,002h,075h,0b2h,0fdh,004h,092h,0b2h,0ffh,0fdh,002h,0b9h,0b2h,0fdh,002h	; b356  ...u............
	defb 0e1h,0b2h,0fdh,002h,009h,0b3h,0ffh,00ah,0fbh,002h,001h,001h,002h,0fdh,007h,024h	; b366  ...............$
	defb 0b3h,008h,048h,059h,0fdh,006h,024h,0b3h,008h,0fdh,006h,024h,0b3h,0fbh,000h,008h	; b376  ..HY..$....$....
	defb 048h,059h,002h,0fbh,002h,001h,001h,002h,0fdh,007h,024h,0b3h,008h,048h,059h,0fdh	; b386  HY........$..HY.
	defb 006h,024h,0b3h,008h,0fdh,006h,024h,0b3h,0fbh,000h,008h,048h,059h,002h,0fbh,002h	; b396  .$....$....HY...
	defb 001h,001h,002h,0fdh,007h,027h,0b3h,008h,048h,05ah,0fdh,006h,027h,0b3h,008h,0fdh	; b3a6  .....'..HZ..'...
	defb 006h,027h,0b3h,0fbh,000h,008h,048h,05ah,002h,0fbh,002h,001h,001h,002h,0fdh,007h	; b3b6  .'....HZ........
	defb 027h,0b3h,008h,048h,05ah,0fdh,006h,027h,0b3h,008h,0fdh,006h,027h,0b3h,0fbh,000h	; b3c6  '..HZ..'....'...
	defb 008h,048h,05ah,002h,0fbh,001h,001h,001h,001h,0fdh,002h,02ah,0b3h,0ffh,006h,026h	; b3d6  .HZ........*...&
	defb 022h,026h,032h,028h,022h,028h,022h,028h,030h,028h,030h,026h,020h,028h,030h,028h	; b3e6  "&2("("(0(0& (0(
	defb 020h,026h,02ah,026h,029h,0fbh,001h,001h,001h,002h,02dh,053h,02dh,050h,02dh,059h	; b3f6   &*&).....-S-P-Y
	defb 02dh,056h,02dh,055h,02dh,052h,02dh,05ah,02dh,057h,02dh,053h,02dh,050h,02dh,059h	; b406  -V-U-R-Z-W-S-P-Y
	defb 02dh,056h,02dh,055h,02dh,052h,02dh,05ah,02dh,057h,0fbh,000h,026h,029h,026h,022h	; b416  -V-U-R-Z-W..&)&"
	defb 0ffh,006h,048h,049h,008h,048h,059h,008h,055h,052h,048h,054h,048h,057h,008h,048h	; b426  ..HI.HY.URHTHW.H
	defb 057h,048h,056h,046h,055h,048h,056h,005h,048h,049h,008h,048h,049h,008h,0ffh,00ah	; b436  WHVFUHV.HI.HI...
	defb 0fbh,001h,001h,001h,001h,048h,050h,048h,051h,048h,052h,008h,048h,062h,008h,055h	; b446  .....HPHQHR.Hb.U
	defb 056h,048h,057h,048h,060h,008h,048h,05ah,048h,059h,046h,058h,048h,059h,006h,09ah	; b456  VHWH`.HZHYFXHY..
	defb 049h,09ah,051h,09ah,054h,09ah,059h,008h,048h,052h,008h,0ffh,026h,022h,028h,022h	; b466  I.Q.T.Y.HR..&"("
	defb 028h,032h,028h,031h,028h,032h,026h,027h,028h,027h,028h,037h,028h,036h,028h,037h	; b476  (2(1(2&'('(7(6(7
	defb 026h,029h,028h,029h,036h,029h,028h,029h,028h,029h,006h,036h,022h,008h,0ffh,048h	; b486  &)()6)()().6"..H
	defb 052h,008h,048h,052h,046h,052h,048h,052h,048h,052h,008h,048h,052h,046h,052h,048h	; b496  R.HRFRHRHR.HRFRH
	defb 052h,048h,054h,008h,048h,045h,046h,046h,048h,045h,048h,046h,006h,046h,039h,008h	; b4a6  RHT.HEFFHEHF.F9.
	defb 0ffh,00ah,0fbh,001h,001h,001h,001h,048h,056h,008h,048h,056h,046h,055h,048h,056h	; b4b6  .......HV.HVFUHV
	defb 048h,057h,008h,048h,057h,046h,056h,048h,057h,048h,059h,008h,048h,048h,046h,049h	; b4c6  HW.HWFVHWHY.HHFI
	defb 048h,048h,048h,049h,006h,046h,042h,008h,0ffh,0fdh,004h,0b3h,0b2h,028h,029h,008h	; b4d6  HHHI.FB......().
	defb 028h,029h,028h,029h,028h,030h,028h,031h,028h,032h,006h,026h,022h,008h,0ffh,048h	; b4e6  ()()(0(1(2.&"..H
	defb 059h,008h,048h,059h,048h,059h,008h,048h,059h,046h,059h,048h,058h,046h,057h,048h	; b4f6  Y.HYHY.HYFYHXFWH
	defb 056h,005h,048h,039h,048h,040h,048h,041h,048h,042h,006h,048h,059h,006h,0ffh,00ah	; b506  V.H9H@HAHB.HY...
	defb 0fbh,001h,001h,001h,001h,048h,050h,008h,048h,049h,048h,050h,008h,048h,052h,048h	; b516  .....HP.HIHP.HRH
	defb 049h,008h,048h,050h,048h,052h,008h,048h,050h,048h,039h,008h,048h,039h,048h,055h	; b526  I.HPHR.HPH9.H9HU
	defb 048h,054h,048h,053h,048h,052h,006h,048h,062h,006h,0ffh,055h,048h,056h,005h,048h	; b536  HTHSHR.Hb..UHV.H
	defb 049h,008h,048h,049h,008h,0ffh,00ah,0fbh,001h,001h,001h,001h,048h,050h,048h,051h	; b546  I.HI........HPHQ
	defb 048h,052h,008h,048h,062h,008h,055h,056h,048h,057h,048h,060h,008h,048h,05ah,048h	; b556  HR.Hb.UVHWH`.HZH
	defb 059h,046h,058h,048h,059h,006h,09ah,049h,09ah,051h,09ah,054h,09ah,059h,008h,048h	; b566  YFXHY..I.Q.T.Y.H
	defb 052h,008h,0ffh,026h,022h,028h,022h,028h,032h,028h,031h,028h,032h,026h,027h,028h	; b576  R..&"("(2(1(2&'(
	defb 027h,028h,037h,028h,036h,028h,037h,026h,029h,028h,029h,036h,029h,028h,029h,028h	; b586  '(7(6(7&)()6)()(
	defb 029h,006h,036h,022h,008h,0ffh,048h,052h,008h,048h,052h,046h,052h,048h,052h,048h	; b596  ).6"..HR.HRFRHRH
	defb 052h,008h,048h,052h,046h,052h,048h,052h,048h,054h,008h,048h,045h,046h,046h,048h	; b5a6  R.HRFRHRHT.HEFFH
	defb 045h,048h,046h,006h,046h,039h,008h,0ffh,00ah,0fbh,001h,001h,001h,001h,048h,056h	; b5b6  EHF.F9........HV
	defb 008h,048h,056h,046h,055h,048h,056h,048h,057h,008h,048h,057h,046h,056h,048h,057h	; b5c6  .HVFUHVHW.HWFVHW
	defb 048h,059h,008h,048h,048h,046h,049h,048h,048h,048h,049h,006h,046h,042h,008h,0ffh	; b5d6  HY.HHFIHHHI.FB..
	defb 0fdh,004h,058h,0b2h,028h,029h,008h,028h,029h,028h,029h,028h,030h,028h,031h,028h	; b5e6  ..X.().()()(0(1(
	defb 032h,006h,026h,022h,008h,0ffh,048h,059h,008h,048h,059h,048h,059h,008h,048h,059h	; b5f6  2.&"..HY.HYHY.HY
	defb 046h,059h,048h,058h,046h,057h,048h,056h,005h,048h,039h,048h,040h,048h,041h,048h	; b606  FYHXFWHV.H9H@HAH
	defb 042h,006h,048h,059h,006h,0ffh,00ah,0fbh,001h,001h,001h,001h,048h,050h,008h,048h	; b616  B.HY........HP.H
	defb 049h,048h,050h,008h,048h,052h,048h,049h,008h,048h,050h,048h,052h,008h,048h,050h	; b626  IHP.HRHI.HPHR.HP
	defb 048h,039h,008h,048h,039h,048h,055h,048h,054h,048h,053h,048h,052h,006h,048h,062h	; b636  H9.H9HUHTHSHR.Hb
	defb 006h,0ffh,048h,054h,0fdh,001h,084h,0b3h,046h,051h,048h,052h,046h,054h,048h,059h	; b646  ..HT....FQHRFTHY
	defb 005h,046h,059h,048h,058h,0fdh,001h,0abh,0b3h,0fdh,003h,0cch,0b3h,0fdh,001h,0d9h	; b656  .FYHX...........
	defb 0b3h,0fdh,001h,0abh,0b3h,0fdh,001h,0e6h,0b3h,071h,061h,0fdh,004h,0f9h,0b3h,0fdh	; b666  .........qa.....
	defb 004h,000h,0b4h,046h,062h,0fdh,001h,007h,0b4h,048h,042h,008h,0fdh,001h,007h,0b4h	; b676  ...Fb....HB.....
	defb 0fdh,002h,01bh,0b4h,0feh,0b3h,0b5h,006h,026h,022h,026h,032h,028h,022h,028h,022h	; b686  ........&"&2("("
	defb 028h,030h,028h,030h,026h,020h,028h,030h,028h,020h,026h,02ah,026h,029h,0fbh,001h	; b696  (0(0& (0( &*&)..
	defb 001h,001h,002h,02dh,053h,02dh,050h,02dh,059h,02dh,056h,02dh,055h,02dh,052h,02dh	; b6a6  ...-S-P-Y-V-U-R-
	defb 05ah,02dh,057h,02dh,053h,02dh,050h,02dh,059h,02dh,056h,02dh,055h,02dh,052h,02dh	; b6b6  Z-W-S-P-Y-V-U-R-
	defb 05ah,02dh,057h,0fbh,000h,026h,029h,026h,022h,0ffh,006h,048h,049h,008h,048h,059h	; b6c6  Z-W..&)&"..HI.HY
	defb 008h,055h,052h,048h,054h,048h,057h,008h,048h,057h,048h,056h,046h,055h,048h,056h	; b6d6  .URHTHW.HWHVFUHV
	defb 005h,048h,049h,008h,048h,049h,008h,0ffh,00ah,0fbh,001h,001h,001h,001h,048h,050h	; b6e6  .HI.HI........HP
	defb 048h,051h,048h,052h,008h,048h,062h,008h,055h,056h,048h,057h,048h,060h,008h,048h	; b6f6  HQHR.Hb.UVHWH`.H
	defb 05ah,048h,059h,046h,058h,048h,059h,006h,09ah,049h,09ah,051h,09ah,054h,09ah,059h	; b706  ZHYFXHY..I.Q.T.Y
	defb 008h,048h,052h,008h,0ffh,026h,022h,028h,022h,028h,032h,028h,031h,028h,032h,026h	; b716  .HR..&"("(2(1(2&
	defb 027h,028h,027h,028h,037h,028h,036h,028h,037h,026h,029h,028h,029h,036h,029h,028h	; b726  '('(7(6(7&)()6)(
	defb 029h,028h,029h,006h,036h,022h,008h,0ffh,048h,052h,008h,048h,052h,046h,052h,048h	; b736  )().6"..HR.HRFRH
	defb 052h,048h,052h,008h,048h,052h,046h,052h,048h,052h,048h,054h,008h,048h,045h,046h	; b746  RHR.HRFRHRHT.HEF
	defb 046h,048h,045h,048h,046h,006h,046h,039h,008h,0ffh,00ah,0fbh,001h,001h,001h,001h	; b756  FHEHF.F9........
	defb 048h,056h,008h,048h,056h,046h,055h,048h,056h,048h,057h,008h,048h,057h,046h,056h	; b766  HV.HVFUHVHW.HWFV
	defb 048h,057h,048h,059h,008h,048h,048h,046h,049h,048h,048h,048h,049h,006h,046h,042h	; b776  HWHY.HHFIHHHI.FB
	defb 008h,0ffh,0fdh,004h,0d0h,0b2h,028h,029h,008h,028h,029h,028h,029h,028h,030h,028h	; b786  ......().()()(0(
	defb 031h,028h,032h,006h,026h,022h,008h,0ffh,048h,059h,008h,048h,059h,048h,059h,008h	; b796  1(2.&"..HY.HYHY.
	defb 048h,059h,046h,059h,048h,058h,046h,057h,048h,056h,005h,048h,039h,048h,040h,048h	; b7a6  HYFYHXFWHV.H9H@H
	defb 041h,048h,042h,006h,048h,059h,006h,0ffh,00ah,0fbh,001h,001h,001h,001h,048h,050h	; b7b6  AHB.HY........HP
	defb 008h,048h,049h,048h,050h,008h,048h,052h,048h,049h,008h,048h,050h,048h,052h,008h	; b7c6  .HIHP.HRHI.HPHR.
	defb 048h,050h,048h,039h,008h,048h,039h,048h,055h,048h,054h,048h,053h,048h,052h,006h	; b7d6  HPH9.H9HUHTHSHR.
	defb 048h,062h,006h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7e6  Hb..............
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
