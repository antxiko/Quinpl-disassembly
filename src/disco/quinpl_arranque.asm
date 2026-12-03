; ==========================================================================
; QUINPL - disquete MSX2+ - arranque
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c000


; ----------------------------------------------------------------------
; DATOS sin identificar  0xc000..0xc01e  (30 bytes)
DATA_C000:
	defb 0ebh,0feh,090h,053h,04eh,059h,04ah,058h,031h,030h,033h,000h,002h,002h,001h,000h	; c000  ...SNYJX103.....
	defb 002h,070h,000h,0a0h,005h,0f9h,003h,000h,009h,000h,002h,000h,000h,000h	; c010  .p............

; ======================================================================
; CODIGO 0xc01e..0xc020  (2 bytes)
; ======================================================================


L_C01E:
	jr $+16		;c01e

; ----------------------------------------------------------------------
; DATOS sin identificar  0xc020..0xc02e  (14 bytes)
DATA_C020:
	defb 051h,055h,049h,04eh,050h,04ch,020h,020h,02dh,042h,049h,054h,032h,02dh	; c020  QUINPL  -BIT2-

; ======================================================================
; CODIGO 0xc02e..0xc06f  (65 bytes)
; ======================================================================


L_C02E:
	ret nc			;c02e
L_C02F:
	di			;c02f
L_C030:
	ld a,0c9h		;c030
L_C032:
	ld (0fd9fh),a		;c032   ; 0xFD9F H.TIMI
L_C035:
	ld (0fd9ah),a		;c035
L_C038:
	ld hl,(0fc4ah)		;c038
L_C03B:
	ld de,0d800h		;c03b
L_C03E:
	and a			;c03e
L_C03F:
	sbc hl,de		;c03f
L_C041:
	jr c,L_C060		;c041
L_C043:
	ld a,(0fb22h)		;c043
L_C046:
	ld h,040h		;c046
L_C048:
	call 00024h		;c048   ; BIOS ENASLT - Switches to specified slot and page definitively
L_C04B:
	and a			;c04b
L_C04C:
	ld a,000h		;c04c
L_C04E:
	ld b,001h		;c04e
L_C050:
	ld c,0f9h		;c050
L_C052:
	ld de,00001h		;c052
L_C055:
	ld hl,08000h		;c055
L_C058:
	call 04010h		;c058
L_C05B:
	jr c,$+59		;c05b
L_C05D:
	jp 08000h		;c05d
L_C060:
	di			;c060
	ld hl,00108h		;c061
	call 000c6h		;c064   ; BIOS POSIT - Moves cursor to the specified position
	ld hl,0c06fh		;c067
	call L_C0C2		;c06a
L_C06D:
	jr L_C06D		;c06d

; ----------------------------------------------------------------------
; DATOS sin identificar  0xc06f..0xc096  (39 bytes)
DATA_C06F:
	defb 0d2h,0d3h,0d8h,096h,0deh,0e0h,0f8h,0efh,09eh,0fdh,020h,0bah,0ddh,0c4h,0dbh,0b0h	; c06f  .......... .....
	defb 0d9h,0b7h,0b0h,086h,095h,09ch,0e5h,096h,0deh,0f7h,020h,0d8h,0beh,0afh,0c4h,09ch	; c07f  .......... .....
	defb 0e3h,098h,0e0h,0deh,09bh,092h,0ffh	; c08f

; ======================================================================
; CODIGO 0xc096..0xc0a5  (15 bytes)
; ======================================================================


L_C096:
	di			;c096
	ld hl,00108h		;c097
	call 000c6h		;c09a   ; BIOS POSIT - Moves cursor to the specified position
	ld hl,0c0a5h		;c09d
	call L_C0C2		;c0a0
L_C0A3:
	jr L_C0A3		;c0a3

; ----------------------------------------------------------------------
; DATOS sin identificar  0xc0a5..0xc0c2  (29 bytes)
DATA_C0A5:
	defb 0cch,0dfh,0dbh,0b8h,0deh,0d7h,0d1h,0c3h,0deh,0a8h,0bdh,0b8h,086h,092h,0fah,0e3h	; c0a5  ................
	defb 020h,0d8h,0beh,0afh,0c4h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0ffh	; c0b5   ............

; ======================================================================
; CODIGO 0xc0c2..0xc0ce  (12 bytes)
; ======================================================================


L_C0C2:
	ld a,(hl)			;c0c2
	cp 0ffh		;c0c3
	ret z			;c0c5
	push hl			;c0c6
	call 000a2h		;c0c7   ; BIOS CHPUT - Displays one character
	pop hl			;c0ca
	inc hl			;c0cb
	jr L_C0C2		;c0cc

; ----------------------------------------------------------------------
; DATOS sin identificar  0xc0ce..0xc200  (306 bytes)
DATA_C0CE:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0ce  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0de  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0ee  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0fe  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c10e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c11e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c12e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c13e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c14e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c15e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c16e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c17e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c18e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c19e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1ae  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1be  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1ce  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1de  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1ee  ................
	defb 000h,000h	; c1fe
