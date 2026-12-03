; ==========================================================================
; QUINPL - disquete MSX2+ - cargador
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ======================================================================
; CODIGO 0x8000..0x806d  (109 bytes)
; ======================================================================


L_8000:
	call L_80F4		;8000
L_8003:
	ld a,(0fcc1h)		;8003
L_8006:
	ld h,000h		;8006
L_8008:
	call 00024h		;8008   ; BIOS ENASLT - Switches to specified slot and page definitively
L_800B:
	ld sp,(0fc4ah)		;800b
L_800F:
	ld hl,0c200h		;800f
L_8012:
	ld (0f6c6h),hl		;8012
L_8015:
	ld hl,L_8023		;8015
L_8018:
	ld de,0c800h		;8018
L_801B:
	ld bc,00200h		;801b
L_801E:
	ldir		;801e
L_8020:
	jp 0c800h		;8020
L_8023:
	di			;8023
L_8024:
	ld a,0c9h		;8024
L_8026:
	ld (0fd9fh),a		;8026   ; 0xFD9F H.TIMI
L_8029:
	ld (0fd9ah),a		;8029
L_802C:
	and a			;802c
L_802D:
	ld a,000h		;802d
L_802F:
	ld b,020h		;802f
L_8031:
	ld c,0f9h		;8031
L_8033:
	ld de,00010h		;8033
L_8036:
	ld hl,L_8000		;8036
L_8039:
	call 04010h		;8039
L_803C:
	call 0c84bh		;803c
L_803F:
	ld hl,L_8000		;803f
L_8042:
	ld de,04000h		;8042
L_8045:
	ld bc,04000h		;8045
L_8048:
	ldir		;8048
L_804A:
	ld a,(0fb22h)		;804a
L_804D:
	ld h,040h		;804d
L_804F:
	call 00024h		;804f   ; BIOS ENASLT - Switches to specified slot and page definitively
L_8052:
	and a			;8052
L_8053:
	ld a,000h		;8053
L_8055:
	ld b,008h		;8055
L_8057:
	ld c,0f9h		;8057
L_8059:
	ld de,00030h		;8059
L_805C:
	ld hl,L_8000		;805c
L_805F:
	call 04010h		;805f
L_8062:
	ld a,(0c84ah)		;8062
L_8065:
	ld h,040h		;8065
L_8067:
	call 00024h		;8067   ; BIOS ENASLT - Switches to specified slot and page definitively
L_806A:
	jp 04010h		;806a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x806d..0x806e  (1 bytes)
DATA_806D:
	defb 000h	; 806d

; ======================================================================
; CODIGO 0x806e..0x80a6  (56 bytes)
; ======================================================================


L_806E:
	di			;806e
L_806F:
	xor a			;806f
L_8070:
	push af			;8070
L_8071:
	ld h,040h		;8071
L_8073:
	call 00024h		;8073   ; BIOS ENASLT - Switches to specified slot and page definitively
L_8076:
	ld hl,05400h		;8076
L_8079:
	ld a,054h		;8079
L_807B:
	ld (hl),a			;807b
L_807C:
	cp (hl)			;807c
L_807D:
	jr nz,L_8085		;807d
L_807F:
	ld a,04fh		;807f
L_8081:
	ld (hl),a			;8081
L_8082:
	cp (hl)			;8082
L_8083:
	jr z,$+52		;8083
L_8085:
	pop af			;8085
	inc a			;8086
	cp 090h		;8087
	jr nc,L_8097		;8089
	ld b,a			;808b
	and 01fh		;808c
	cp 010h		;808e
	ld a,b			;8090
	jr c,L_8070		;8091
	ld a,080h		;8093
	jr L_8070		;8095
L_8097:
	ld hl,00108h		;8097
	call 000c6h		;809a   ; BIOS POSIT - Moves cursor to the specified position
	ld hl,0c883h		;809d
	call 0c8c5h		;80a0
	jp 0c8a6h		;80a3

; ----------------------------------------------------------------------
; DATOS sin identificar  0x80a6..0x80b7  (17 bytes)
DATA_80A6:
	defb 0d2h,0b2h,0ddh,0d7h,0d1h,020h,036h,034h,04bh,0ebh,0e2h,0f6h,093h,0e3h,0deh,09dh	; 80a6  ..... 64K.......
	defb 0ffh	; 80b6

; ======================================================================
; CODIGO 0x80b7..0x80bc  (5 bytes)
; ======================================================================


L_80B7:
	pop af			;80b7
L_80B8:
	ld (0c84ah),a		;80b8
L_80BB:
	ret			;80bb

; ----------------------------------------------------------------------
; DATOS sin identificar  0x80bc..0x80f4  (56 bytes)
DATA_80BC:
	defb 0f3h,021h,008h,001h,0cdh,0c6h,000h,021h,0a8h,0c8h,0cdh,0c5h,0c8h,018h,0feh,0cch	; 80bc  .!.....!........
	defb 0dfh,0dbh,0b8h,0deh,0d7h,0d1h,0c3h,0deh,0a8h,0bdh,0b8h,086h,092h,0fah,0e3h,020h	; 80cc  ...............
	defb 0d8h,0beh,0afh,0c4h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0ffh,07eh,0feh,0ffh,0c8h	; 80dc  ............~...
	defb 0e5h,0cdh,0a2h,000h,0e1h,023h,018h,0f4h	; 80ec  .....#..

; ======================================================================
; CODIGO 0x80f4..0x8131  (61 bytes)
; ======================================================================


L_80F4:
	call L_8101		;80f4
L_80F7:
	ld a,(083a2h)		;80f7
L_80FA:
	or a			;80fa
L_80FB:
	jp z,L_812E		;80fb
L_80FE:
	jp L_812D		;80fe
L_8101:
	ld de,081a2h		;8101
L_8104:
	ld c,01ah		;8104
L_8106:
	call 0f37dh		;8106
L_8109:
	ld hl,(0f323h)		;8109
L_810C:
	push hl			;810c
L_810D:
	ld hl,083a3h		;810d
L_8110:
	ld (0f323h),hl		;8110
L_8113:
	ld hl,08131h		;8113
L_8116:
	ld (083a3h),hl		;8116
L_8119:
	ld a,l			;8119
L_811A:
	ld (083a2h),a		;811a
L_811D:
	ld de,0000eh		;811d
L_8120:
	ld hl,00100h		;8120
L_8123:
	ld c,02fh		;8123
L_8125:
	call 0f37dh		;8125
L_8128:
	pop hl			;8128
L_8129:
	ld (0f323h),hl		;8129
L_812C:
	ret			;812c
L_812D:
	ret			;812d
L_812E:
	jp L_80F4		;812e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8131..0x8200  (207 bytes)
DATA_8131:
	defb 079h,0feh,004h,028h,004h,0feh,008h,020h,059h,021h,0a2h,081h,0e5h,0cdh,06ch,081h	; 8131  y..(... Y!....l.
	defb 0feh,00ah,0e1h,028h,034h,021h,000h,0d0h,001h,000h,030h,03eh,0e5h,0beh,0cch,05ah	; 8141  ...(4!....0>...Z
	defb 081h,023h,00bh,078h,0b1h,020h,0f4h,018h,039h,0c5h,0e5h,0cdh,06ch,081h,0feh,00ah	; 8151  .#.x. ..9...l...
	defb 020h,006h,0e1h,0c1h,033h,033h,018h,011h,0e1h,0c1h,0c9h,001h,000h,002h,097h,086h	; 8161   ...33..........
	defb 023h,00bh,05fh,078h,0b1h,07bh,020h,0f7h,0c9h,001h,0f0h,000h,009h,011h,09ah,081h	; 8171  #._x.{ .........
	defb 006h,008h,01ah,0beh,020h,00ch,023h,013h,010h,0f8h,03eh,0ffh,032h,0a2h,083h,00eh	; 8181  .... .#...>.2...
	defb 000h,0c9h,097h,032h,0a2h,083h,00eh,000h,0c9h,048h,050h,052h,02dh,030h,030h,030h	; 8191  ...2.....HPR-000
	defb 036h,097h,032h,0b1h,083h,00eh,000h,0c9h,048h,050h,052h,02dh,030h,030h,030h,036h	; 81a1  6.2.....HPR-0006
	defb 0f0h,0cdh,04bh,082h,030h,05ah,011h,000h,0ach,021h,041h,084h,001h,010h,000h,0edh	; 81b1  ..K.0Z...!A.....
	defb 0b0h,0cdh,06dh,084h,021h,070h,0bdh,011h,010h,0ach,001h,01ah,000h,0edh,0b0h,03ah	; 81c1  ..m.!p.........:
	defb 009h,0bch,012h,0f3h,03ah,09ah,0fdh,0f5h,03eh,0c9h,032h,09ah,0fdh,03ah,022h,0fbh	; 81d1  ....:...>.2..:".
	defb 026h,040h,0cdh,024h,000h,0ddh,0e5h,0fdh,0e5h,006h,001h,011h,0f0h,000h,021h,000h	; 81e1  &@.$..........!.
	defb 0ach,00eh,0f9h,03eh,000h,037h,0cdh,010h,040h,0fdh,0e1h,0ddh,0e1h,008h,03ah	; 81f1  ...>.7..@.....:
