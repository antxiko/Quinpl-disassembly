; ==========================================================================
; QUINPL - disquete MSX2+ - juego_8000
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; Etiquetas que no caen en ninguna posicion emitida del listado
; (destinos fuera del binario o dentro de una instruccion).
; ----------------------------------------------------------------------
x_mas_1:	equ 0x08559

; ======================================================================
; CODIGO 0x8000..0x8034  (52 bytes)
; ======================================================================


L_8000:
	ld hl,00300h		;8000
L_8003:
	jr L_8012		;8003
L_8005:
	ld hl,00340h		;8005
L_8008:
	jr L_8012		;8008
L_800A:
	ld hl,00380h		;800a
L_800D:
	jr L_8012		;800d
L_800F:
	ld hl,003c0h		;800f
L_8012:
	push hl			;8012
L_8013:
	call L_803F		;8013
L_8016:
	ld b,010h		;8016
L_8018:
	ld hl,09c00h		;8018
L_801B:
	call L_8116		;801b
L_801E:
	ld hl,08034h		;801e
L_8021:
	ld de,0bda0h		;8021   ; 0xBDA0 orden del VDP (R#32-R#46)
L_8024:
	ld bc,0000fh		;8024
L_8027:
	ldir		;8027
L_8029:
	pop hl			;8029
L_802A:
	ld (0bda2h),hl		;802a   ; 0xBDA2 orden: Y de origen
L_802D:
	ld hl,09c00h		;802d
L_8030:
	call L_805C		;8030
L_8033:
	ret			;8033

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8034..0x803f  (11 bytes)
DATA_8034:
	defb 000h,000h,040h,003h,000h,001h,040h,000h,000h,000h,0f0h	; 8034  ..@...@....

; ======================================================================
; CODIGO 0x803f..0x8153  (276 bytes)
; ======================================================================


L_803F:
	ld d,000h		;803f
L_8041:
	rlca			;8041
L_8042:
	rl d		;8042
L_8044:
	rlca			;8044
L_8045:
	rl d		;8045
L_8047:
	rlca			;8047
L_8048:
	rl d		;8048
L_804A:
	rlca			;804a
L_804B:
	rl d		;804b
L_804D:
	and 0f0h		;804d
L_804F:
	ld e,a			;804f
L_8050:
	ret			;8050
L_8051:
	call L_803F		;8051
L_8054:
	ld b,010h		;8054
L_8056:
	ld hl,09c00h		;8056
L_8059:
	jp L_8116		;8059
L_805C:
	di			;805c
L_805D:
	ld a,(hl)			;805d
L_805E:
	ld (0bda8h),a		;805e
L_8061:
	inc hl			;8061
L_8062:
	push hl			;8062
L_8063:
	ld a,(00007h)		;8063
L_8066:
	inc a			;8066
L_8067:
	ld c,a			;8067
L_8068:
	ld a,024h		;8068
L_806A:
	out (c),a		;806a
L_806C:
	ld a,091h		;806c
L_806E:
	out (c),a		;806e
L_8070:
	ld b,00bh		;8070
L_8072:
	ld hl,0bda0h		;8072   ; 0xBDA0 orden del VDP (R#32-R#46)
L_8075:
	inc c			;8075
L_8076:
	inc c			;8076
L_8077:
	otir		;8077
L_8079:
	dec c			;8079
L_807A:
	dec c			;807a
L_807B:
	pop hl			;807b
L_807C:
	ld a,002h		;807c
L_807E:
	out (c),a		;807e
L_8080:
	ld a,08fh		;8080
L_8082:
	out (c),a		;8082
L_8084:
	in a,(c)		;8084
L_8086:
	bit 0,a		;8086
L_8088:
	jr z,L_8096		;8088
L_808A:
	bit 7,a		;808a
L_808C:
	jr z,L_807C		;808c
L_808E:
	outi		;808e
L_8090:
	ld a,0ach		;8090
L_8092:
	out (c),a		;8092
L_8094:
	jr L_807C		;8094
L_8096:
	xor a			;8096
L_8097:
	out (c),a		;8097
L_8099:
	ld a,08fh		;8099
L_809B:
	out (c),a		;809b
L_809D:
	ei			;809d
L_809E:
	ret			;809e
L_809F:
	push de			;809f
L_80A0:
	call 00041h		;80a0   ; BIOS DISSCR - Inhibits the screen display
L_80A3:
	xor a			;80a3
L_80A4:
	ld (0f3eah),a		;80a4   ; 0xF3EA BAKCLR
L_80A7:
	ld (0f3e9h),a		;80a7   ; 0xF3E9 FORCLR
L_80AA:
	ld (0f3ebh),a		;80aa   ; 0xF3EB BDRCLR
L_80AD:
	call 00062h		;80ad   ; BIOS CHGCLR - Changes the screen colors
L_80B0:
	push ix		;80b0
L_80B2:
	ld a,008h		;80b2
L_80B4:
	ld ix,001b5h		;80b4
L_80B8:
	call 0015fh		;80b8   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way
L_80BB:
	pop ix		;80bb
L_80BD:
	ld a,(00007h)		;80bd
L_80C0:
	inc a			;80c0
L_80C1:
	ld c,a			;80c1
L_80C2:
	ld a,008h		;80c2
L_80C4:
	out (c),a		;80c4
L_80C6:
	ld a,099h		;80c6
L_80C8:
	out (c),a		;80c8
L_80CA:
	call 00041h		;80ca   ; BIOS DISSCR - Inhibits the screen display
L_80CD:
	xor a			;80cd
L_80CE:
	ld (0bda0h),a		;80ce   ; 0xBDA0 orden del VDP (R#32-R#46)
L_80D1:
	pop de			;80d1
L_80D2:
	push de			;80d2
L_80D3:
	pop de			;80d3
L_80D4:
	ld b,008h		;80d4
L_80D6:
	ld hl,09c00h		;80d6
L_80D9:
	push de			;80d9
L_80DA:
	call L_8116		;80da
L_80DD:
	ld a,(0bda0h)		;80dd   ; 0xBDA0 orden del VDP (R#32-R#46)
L_80E0:
	ld hl,081a7h		;80e0
L_80E3:
	ld de,0bda0h		;80e3   ; 0xBDA0 orden del VDP (R#32-R#46)
L_80E6:
	ld bc,0000fh		;80e6
L_80E9:
	ldir		;80e9
L_80EB:
	ld (0bda3h),a		;80eb
L_80EE:
	ld hl,09c00h		;80ee
L_80F1:
	call L_8158		;80f1
L_80F4:
	ld b,008h		;80f4
L_80F6:
	pop de			;80f6
L_80F7:
	ld a,008h		;80f7
L_80F9:
	add a,e			;80f9
L_80FA:
	jr nc,L_80FD		;80fa
L_80FC:
	inc d			;80fc
L_80FD:
	ld e,a			;80fd
L_80FE:
	ld hl,09c00h		;80fe
L_8101:
	push de			;8101
L_8102:
	call L_8116		;8102
L_8105:
	ld de,01000h		;8105
L_8108:
	ld hl,09c00h		;8108
L_810B:
	call L_8179		;810b
L_810E:
	jr c,L_80F4		;810e
L_8110:
	pop de			;8110
L_8111:
	ei			;8111
L_8112:
	ret			;8112
L_8113:
	ld hl,09c00h		;8113
L_8116:
	di			;8116
L_8117:
	exx			;8117
L_8118:
	ld a,001h		;8118
L_811A:
	ld (0bc02h),a		;811a
L_811D:
	ld a,(0fd9ah)		;811d
L_8120:
	push af			;8120
L_8121:
	ld a,0c9h		;8121
L_8123:
	ld (0fd9ah),a		;8123
L_8126:
	call 057f4h		;8126   ; silencio: Calla todo (juego)
L_8129:
	ld a,(0fb22h)		;8129
L_812C:
	ld h,040h		;812c
L_812E:
	call 00024h		;812e   ; BIOS ENASLT - Switches to specified slot and page definitively
L_8131:
	exx			;8131
L_8132:
	push ix		;8132
L_8134:
	push iy		;8134
L_8136:
	ld c,0f9h		;8136
L_8138:
	xor a			;8138
L_8139:
	call 04010h		;8139
L_813C:
	pop iy		;813c
L_813E:
	pop ix		;813e
L_8140:
	push af			;8140
L_8141:
	ld a,(0bc0bh)		;8141   ; 0xBC0B tanda de musica de la fase
L_8144:
	ld h,040h		;8144
L_8146:
	call 00024h		;8146   ; BIOS ENASLT - Switches to specified slot and page definitively
L_8149:
	pop af			;8149
L_814A:
	di			;814a
L_814B:
	ex af,af'			;814b
L_814C:
	pop af			;814c
L_814D:
	ld (0fd9ah),a		;814d
L_8150:
	ex af,af'			;8150
L_8151:
	ei			;8151
L_8152:
	ret			;8152

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8153..0x8158  (5 bytes)
DATA_8153:
	defb 0c9h,0c9h,0c9h,0c9h,0c9h	; 8153

; ======================================================================
; CODIGO 0x8158..0x81a7  (79 bytes)
; ======================================================================


L_8158:
	di			;8158
L_8159:
	ld a,(hl)			;8159
L_815A:
	ld (0bda8h),a		;815a
L_815D:
	inc hl			;815d
L_815E:
	push hl			;815e
L_815F:
	ld a,(00007h)		;815f
L_8162:
	inc a			;8162
L_8163:
	ld c,a			;8163
L_8164:
	ld a,024h		;8164
L_8166:
	out (c),a		;8166
L_8168:
	ld a,091h		;8168
L_816A:
	out (c),a		;816a
L_816C:
	ld b,00bh		;816c
L_816E:
	ld hl,0bda0h		;816e   ; 0xBDA0 orden del VDP (R#32-R#46)
L_8171:
	inc c			;8171
L_8172:
	inc c			;8172
L_8173:
	otir		;8173
L_8175:
	pop hl			;8175
L_8176:
	ld de,00fffh		;8176
L_8179:
	ld a,(00007h)		;8179
L_817C:
	inc a			;817c
L_817D:
	ld c,a			;817d
L_817E:
	di			;817e
L_817F:
	ld a,002h		;817f
L_8181:
	out (c),a		;8181
L_8183:
	ld a,08fh		;8183
L_8185:
	out (c),a		;8185
L_8187:
	in b,(c)		;8187
L_8189:
	xor a			;8189
L_818A:
	out (c),a		;818a
L_818C:
	ld a,08fh		;818c
L_818E:
	out (c),a		;818e
L_8190:
	bit 0,b		;8190
L_8192:
	jr z,L_81A5		;8192
L_8194:
	bit 7,b		;8194
L_8196:
	jr z,L_817E		;8196
L_8198:
	outi		;8198
L_819A:
	ld a,0ach		;819a
L_819C:
	out (c),a		;819c
L_819E:
	dec de			;819e
L_819F:
	ld a,d			;819f
L_81A0:
	or e			;81a0
L_81A1:
	jr nz,L_817E		;81a1
L_81A3:
	scf			;81a3
L_81A4:
	ret			;81a4
L_81A5:
	and a			;81a5
L_81A6:
	ret			;81a6

; ----------------------------------------------------------------------
; DATOS sin identificar  0x81a7..0x827a  (211 bytes)
DATA_81A7:
	defb 000h,000h,000h,000h,000h,001h,0d4h,000h,000h,000h,0f0h,0cdh,04bh,082h,030h,05ah	; 81a7  ............K.0Z
	defb 011h,000h,0ach,021h,041h,084h,001h,010h,000h,0edh,0b0h,0cdh,06dh,084h,021h,070h	; 81b7  ...!A.......m.!p
	defb 0bdh,011h,010h,0ach,001h,01ah,000h,0edh,0b0h,03ah,009h,0bch,012h,0f3h,03ah,09ah	; 81c7  .........:....:.
	defb 0fdh,0f5h,03eh,0c9h,032h,09ah,0fdh,03ah,022h,0fbh,026h,040h,0cdh,024h,000h,0ddh	; 81d7  ..>.2..:".&@.$..
	defb 0e5h,0fdh,0e5h,006h,001h,011h,0f0h,000h,021h,000h,0ach,00eh,0f9h,03eh,000h,037h	; 81e7  ........!....>.7
	defb 0cdh,010h,040h,0fdh,0e1h,0ddh,0e1h,008h,03ah,00bh,0bch,026h,040h,0cdh,024h,000h	; 81f7  ..@.....:..&@.$.
	defb 0f3h,0f1h,032h,09ah,0fdh,008h,038h,002h,0a7h,0c9h,037h,0c9h,0cdh,04bh,082h,030h	; 8207  ..2...8...7..K.0
	defb 0f9h,006h,001h,011h,0f0h,000h,021h,000h,0ach,0cdh,016h,081h,038h,024h,021h,041h	; 8217  ......!.....8$!A
	defb 084h,011h,000h,0ach,006h,010h,01ah,0beh,020h,018h,023h,013h,010h,0f8h,021h,010h	; 8227  ........ .#...!.
	defb 0ach,011h,070h,0bdh,001h,01ah,000h,0edh,0b0h,07eh,032h,009h,0bch,0cdh,051h,084h	; 8237  ..p......~2...Q.
	defb 0a7h,0c9h,037h,0c9h,021h,000h,09ch,011h,000h,000h,006h,001h,0cdh,016h,081h,038h	; 8247  ..7.!..........8
	defb 012h,021h,020h,09ch,011h,06ch,082h,006h,00eh,01ah,0beh,020h,006h,023h,013h,010h	; 8257  .! ..l..... .#..
	defb 0f8h,0a7h,0c9h,037h,0c9h,051h,055h,049h,04eh,050h,04ch,020h,020h,02dh,042h,049h	; 8267  ...7.QUINPL  -BI
	defb 054h,032h,02dh	; 8277

; ======================================================================
; CODIGO 0x827a..0x8348  (206 bytes)
; ======================================================================


L_827A:
	ld a,(00007h)		;827a
L_827D:
	inc a			;827d
L_827E:
	ld c,a			;827e
L_827F:
	ld a,001h		;827f
L_8281:
	out (c),a		;8281
L_8283:
	ld a,08fh		;8283
L_8285:
	out (c),a		;8285
L_8287:
	in b,(c)		;8287
L_8289:
	xor a			;8289
L_828A:
	out (c),a		;828a
L_828C:
	ld a,08fh		;828c
L_828E:
	out (c),a		;828e
L_8290:
	ld a,b			;8290
L_8291:
	and 03eh		;8291
L_8293:
	cp 004h		;8293
L_8295:
	jr nz,L_829D		;8295
L_8297:
	ld a,001h		;8297
L_8299:
	ld (0bc0ah),a		;8299
L_829C:
	ret			;829c
L_829D:
	xor a			;829d
L_829E:
	ld (0bc0ah),a		;829e
L_82A1:
	ret			;82a1
L_82A2:
	push ix		;82a2
L_82A4:
	ld a,005h		;82a4
L_82A6:
	ld ix,001b5h		;82a6
L_82AA:
	call 0015fh		;82aa   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way
L_82AD:
	pop ix		;82ad
L_82AF:
	ld a,(00007h)		;82af
L_82B2:
	inc a			;82b2
L_82B3:
	ld c,a			;82b3
L_82B4:
	xor a			;82b4
L_82B5:
	out (c),a		;82b5
L_82B7:
	ld a,099h		;82b7
L_82B9:
	out (c),a		;82b9
L_82BB:
	jp 060f4h		;82bb

; ----------------------------------------------------------------------
; ===== MSX-MUSIC y la SRAM del FM-PAC =====
; ----------------------------------------------------------------------
busca_msx_music:		; Busca en los 16 slots la ROM de MSX-MUSIC: "APRLOPLL" en 0x4018 (0xBC0D = 1) [b02:97CC]
	di			;82be
L_82BF:
	xor a			;82bf
L_82C0:
	push af			;82c0
L_82C1:
	ld b,a			;82c1
L_82C2:
	ld a,(0bc0bh)		;82c2   ; 0xBC0B tanda de musica de la fase
L_82C5:
	cp b			;82c5
L_82C6:
	jr z,siguiente_slot		;82c6
L_82C8:
	ld a,b			;82c8
L_82C9:
	ld h,040h		;82c9
L_82CB:
	call 00024h		;82cb   ; BIOS ENASLT - Switches to specified slot and page definitively | cada slot en la pagina 1 (ENASLT con H = 0x40)
L_82CE:
	ld hl,04018h		;82ce
L_82D1:
	ld de,08348h		;82d1
L_82D4:
	ld b,008h		;82d4
L_82D6:
	ld a,(de)			;82d6
L_82D7:
	cp (hl)			;82d7
L_82D8:
	jr nz,siguiente_slot		;82d8
	inc hl			;82da
	inc de			;82db
	djnz L_82D6		;82dc
	pop af			;82de
	ld (0bc0ch),a		;82df   ; 0xBC0C slot de MSX-MUSIC (0: no hay)
	ld a,001h		;82e2
	ld (0bc0dh),a		;82e4   ; 0xBC0D MSX-MUSIC: 1 APRLOPLL, 2 PAC2OPLL
	jp L_8401		;82e7
siguiente_slot:		; Slot siguiente: 0x00-0x03, luego los expandidos 0x80-0x8F [b02:97F8]
	pop af			;82ea   ; el slot siguiente
L_82EB:
	inc a			;82eb
L_82EC:
	cp 090h		;82ec   ; pasado el 0x8F, ninguno
L_82EE:
	jr nc,busca_pac2		;82ee
L_82F0:
	ld b,a			;82f0
L_82F1:
	and 01fh		;82f1   ; el secundario: de 0 a 3, luego el primario siguiente
L_82F3:
	cp 010h		;82f3
L_82F5:
	ld a,b			;82f5
L_82F6:
	jr c,L_82C0		;82f6
L_82F8:
	ld a,080h		;82f8   ; del 0x0F... al 0x80 (expandido)
L_82FA:
	jr L_82C0		;82fa
busca_pac2:		; Si no: "PAC2OPLL" (el FM-PAC); se enciende su OPLL con 0x7FF6 = 1 (0xBC0D = 2) [b02:980A]
	xor a			;82fc
L_82FD:
	push af			;82fd
L_82FE:
	ld b,a			;82fe
L_82FF:
	ld a,(0bc0bh)		;82ff   ; 0xBC0B tanda de musica de la fase
L_8302:
	cp b			;8302
L_8303:
	jr z,L_832C		;8303
L_8305:
	ld a,b			;8305
L_8306:
	ld h,040h		;8306
L_8308:
	call 00024h		;8308   ; BIOS ENASLT - Switches to specified slot and page definitively
L_830B:
	ld hl,04018h		;830b
L_830E:
	ld de,08350h		;830e
L_8311:
	ld b,008h		;8311
L_8313:
	ld a,(de)			;8313
L_8314:
	cp (hl)			;8314
L_8315:
	jr nz,L_832C		;8315
	inc hl			;8317
	inc de			;8318
	djnz L_8313		;8319
	pop af			;831b
	ld (0bc0ch),a		;831c   ; 0xBC0C slot de MSX-MUSIC (0: no hay)
	ld a,002h		;831f
	ld (0bc0dh),a		;8321   ; 0xBC0D MSX-MUSIC: 1 APRLOPLL, 2 PAC2OPLL
	ld a,001h		;8324
	ld (07ff6h),a		;8326
	jp L_8401		;8329
L_832C:
	pop af			;832c   ; el slot siguiente
L_832D:
	inc a			;832d
L_832E:
	cp 090h		;832e   ; pasado el 0x8F, ninguno
L_8330:
	jr nc,sin_fm		;8330
L_8332:
	ld b,a			;8332
L_8333:
	and 01fh		;8333   ; secundario de 0 a 3
L_8335:
	cp 010h		;8335
L_8337:
	ld a,b			;8337
L_8338:
	jr c,L_82FD		;8338
L_833A:
	ld a,080h		;833a   ; expandido
L_833C:
	jr L_82FD		;833c
sin_fm:		; Ninguno: 0xBC0C = 0xBC0D = 0 [b02:984C]
	xor a			;833e
L_833F:
	ld (0bc0ch),a		;833f   ; 0xBC0C slot de MSX-MUSIC (0: no hay)
L_8342:
	ld (0bc0dh),a		;8342   ; 0xBC0D MSX-MUSIC: 1 APRLOPLL, 2 PAC2OPLL
L_8345:
	jp L_8401		;8345

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8348..0x8358  (16 bytes)
DATA_8348:
	defb 041h,050h,052h,04ch,04fh,050h,04ch,04ch,050h,041h,043h,032h,04fh,050h,04ch,04ch	; 8348  APRLOPLLPAC2OPLL

; ======================================================================
; CODIGO 0x8358..0x83c5  (109 bytes)
; ======================================================================


L_8358:
	di			;8358
L_8359:
	xor a			;8359
L_835A:
	push af			;835a
L_835B:
	ld b,a			;835b
L_835C:
	ld a,(0bc0bh)		;835c   ; 0xBC0B tanda de musica de la fase
L_835F:
	cp b			;835f
L_8360:
	jr z,L_8384		;8360
L_8362:
	ld a,b			;8362
L_8363:
	ld h,040h		;8363
L_8365:
	call 00024h		;8365   ; BIOS ENASLT - Switches to specified slot and page definitively
L_8368:
	ld de,(05ffeh)		;8368
L_836C:
	xor a			;836c
L_836D:
	ld (05ffeh),a		;836d
L_8370:
	ld (05fffh),a		;8370
L_8373:
	ld hl,05400h		;8373
L_8376:
	ld b,(hl)			;8376
L_8377:
	ld a,054h		;8377
L_8379:
	ld (hl),a			;8379
L_837A:
	cp (hl)			;837a
L_837B:
	jr nz,prueba_sram		;837b
L_837D:
	ld a,04fh		;837d
L_837F:
	ld (hl),a			;837f
L_8380:
	cp (hl)			;8380
L_8381:
	jr nz,prueba_sram		;8381
L_8383:
	ld (hl),b			;8383
L_8384:
	ld (05ffeh),de		;8384
L_8388:
	pop af			;8388
L_8389:
	inc a			;8389
L_838A:
	cp 090h		;838a
L_838C:
	jr nc,L_839A		;838c
L_838E:
	ld b,a			;838e
L_838F:
	and 01fh		;838f
L_8391:
	cp 010h		;8391
L_8393:
	ld a,b			;8393
L_8394:
	jr c,L_835A		;8394
L_8396:
	ld a,080h		;8396
L_8398:
	jr L_835A		;8398
L_839A:
	xor a			;839a
L_839B:
	ld (0bc0eh),a		;839b   ; 0xBC0E SRAM del FM-PAC (0x54 si la hay)
L_839E:
	ld (0bc0fh),a		;839e   ; 0xBC0F slot de la SRAM del FM-PAC
L_83A1:
	jp L_8401		;83a1
prueba_sram:		; Abierta: si 0x5400 guarda 0x4D y 0x4F, es la SRAM (0xBC0E = 0x54, 0xBC0F = el slot) [b02:98B0]
	ld a,069h		;83a4
	ld (05fffh),a		;83a6
	ld a,04dh		;83a9
	ld (05ffeh),a		;83ab
	ld a,04dh		;83ae
	ld (hl),a			;83b0
	cp (hl)			;83b1
	jr nz,L_8384		;83b2
	ld a,04fh		;83b4
	ld (hl),a			;83b6
	cp (hl)			;83b7
	jr nz,L_8384		;83b8
	pop af			;83ba
	ld (0bc0fh),a		;83bb   ; 0xBC0F slot de la SRAM del FM-PAC
	ld a,054h		;83be
	ld (0bc0eh),a		;83c0   ; 0xBC0E SRAM del FM-PAC (0x54 si la hay)
	jr $+62		;83c3

; ----------------------------------------------------------------------
; DATOS sin identificar  0x83c5..0x83e8  (35 bytes)
DATA_83C5:
	defb 03ah,00eh,0bch,0a7h,0c8h,0cdh,0e8h,083h,011h,000h,056h,001h,010h,000h,021h,041h	; 83c5  :.........V...!A
	defb 084h,0edh,0b0h,0ebh,036h,000h,023h,036h,002h,023h,006h,018h,036h,000h,023h,010h	; 83d5  ....6.#6.#..6.#.
	defb 0fbh,018h,019h	; 83e5

; ======================================================================
; CODIGO 0x83e8..0x8441  (89 bytes)
; ======================================================================


abre_sram:		; Pone la SRAM del FM-PAC en la pagina 1 y la abre (0x4D, 0x69) [b02:98F4]
	di			;83e8
	ld a,(0bc0eh)		;83e9   ; 0xBC0E SRAM del FM-PAC (0x54 si la hay)
	and a			;83ec
	ret z			;83ed
	ld a,(0bc0fh)		;83ee   ; 0xBC0F slot de la SRAM del FM-PAC
	ld h,040h		;83f1
	call 00024h		;83f3   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld a,069h		;83f6
	ld (05fffh),a		;83f8
	ld a,04dh		;83fb
	ld (05ffeh),a		;83fd
	ret			;8400
L_8401:
	xor a			;8401
L_8402:
	ld (05ffeh),a		;8402
L_8405:
	ld (05fffh),a		;8405
L_8408:
	ld a,(0bc0bh)		;8408   ; 0xBC0B tanda de musica de la fase
L_840B:
	ld h,040h		;840b
L_840D:
	call 00024h		;840d   ; BIOS ENASLT - Switches to specified slot and page definitively
L_8410:
	ei			;8410
L_8411:
	ret			;8411
carga_partida:		; Si la SRAM tiene la firma, copia 26 bytes de 0x5610 y los reparte (0x8451); A = 0; si no, A = 0xFF [b02:9928]
	ld a,(0bc0eh)		;8412   ; 0xBC0E SRAM del FM-PAC (0x54 si la hay)
L_8415:
	and a			;8415
L_8416:
	jr z,L_843E		;8416
	call abre_sram		;8418   ; abre_sram: Pone la SRAM del FM-PAC en la pagina 1 y la abre
	ld hl,05600h		;841b
	ld de,08441h		;841e
	ld b,010h		;8421
L_8423:
	ld a,(de)			;8423
	cp (hl)			;8424
	jr nz,L_843B		;8425
	inc hl			;8427
	inc de			;8428
	djnz L_8423		;8429
	ld de,0bd70h		;842b   ; 0xBD70 casilla del reloj
	ld bc,0001ah		;842e
	ldir		;8431
	call L_8401		;8433
	call reparte_partida		;8436   ; reparte_partida: Fase, vidas, tanda y vuelta
	xor a			;8439
	ret			;843a
L_843B:
	call L_8401		;843b
L_843E:
	ld a,0ffh		;843e
L_8440:
	ret			;8440

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8441..0x8451  (16 bytes)
DATA_8441:
	defb 020h,051h,055h,049h,04eh,050h,04ch,020h,020h,062h,079h,020h,042h,049h,054h,032h	; 8441   QUINPL  by BIT2

; ======================================================================
; CODIGO 0x8451..0x846d  (28 bytes)
; ======================================================================


reparte_partida:		; Fase, vidas, tanda y vuelta (4), objetos (10) y puntuacion (12) desde 0xBD70 [b02:9967]
	ld hl,0bd70h		;8451   ; 0xBD70 casilla del reloj
	ld de,0bc10h		;8454   ; 0xBC10 fase (0-0x33)
	ld bc,00004h		;8457
	ldir		;845a
	ld de,0bc20h		;845c   ; 0xBC20 objetos que lleva el jugador (5)
	ld bc,0000ah		;845f
	ldir		;8462
	ld de,0bd00h		;8464   ; 0xBD00 puntuacion en cifras (8)
	ld bc,0000ch		;8467
	ldir		;846a
	ret			;846c

; ----------------------------------------------------------------------
; DATOS sin identificar  0x846d..0x8500  (147 bytes)
DATA_846D:
	defb 011h,070h,0bdh,021h,010h,0bch,001h,004h,000h,0edh,0b0h,021h,020h,0bch,001h,00ah	; 846d  .p.!.......! ...
	defb 000h,0edh,0b0h,021h,000h,0bdh,001h,00ch,000h,0edh,0b0h,0c9h,0cdh,06dh,084h,03ah	; 847d  ...!.........m.:
	defb 00eh,0bch,0a7h,0c8h,0cdh,0e8h,083h,011h,000h,056h,021h,041h,084h,001h,010h,000h	; 848d  .........V!A....
	defb 0edh,0b0h,021h,070h,0bdh,001h,01ah,000h,0edh,0b0h,0c3h,001h,084h,000h,000h,000h	; 849d  ..!p............
	defb 000h,000h,000h,000h,000h,000h,000h,010h,000h,020h,0c0h,00ch,00ch,00ch,008h,000h	; 84ad  ......... ......
	defb 000h,000h,000h,000h,000h,000h,000h,080h,000h,080h,000h,00ch,001h,005h,001h,000h	; 84bd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,048h,000h,000h,000h,000h,000h,004h,000h	; 84cd  ........H.......
	defb 000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,010h,000h,001h,004h,004h,000h	; 84dd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,044h,008h,004h,001h,000h	; 84ed  ...........D....
	defb 000h,000h,000h	; 84fd

; ======================================================================
; CODIGO 0x8500..0x86c5  (453 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== La presentacion de Bit2 =====
; ----------------------------------------------------------------------
presentacion:		; El logotipo de Bit2 en SCREEN 2 con cuatro sprites que vuelan 128 pasos; un boton (A del jugador 1) la salta [b01:7600]
	call 05e1dh		;8500
L_8503:
	jp nz,presentacion_fin		;8503   ; presentacion_fin: H.TIMI = `ret` otra vez
L_8506:
	xor a			;8506   ; fondo y borde 0, tinta 0xFF
L_8507:
	ld (0f3eah),a		;8507   ; 0xF3EA BAKCLR
L_850A:
	ld (0f3ebh),a		;850a   ; 0xF3EB BDRCLR
L_850D:
	ld (0f3dbh),a		;850d
L_8510:
	dec a			;8510
L_8511:
	ld (0f3e9h),a		;8511   ; 0xF3E9 FORCLR
L_8514:
	call 00062h		;8514   ; BIOS CHGCLR - Changes the screen colors
L_8517:
	ld a,002h		;8517   ; SCREEN 2 (CHGMOD con A = 2)
L_8519:
	ld (0fcafh),a		;8519
L_851C:
	call 0005fh		;851c   ; BIOS CHGMOD - Switches to given screen mode
L_851F:
	ld a,00fh		;851f   ; paleta 0x0F
L_8521:
	call 04d23h		;8521   ; pon_paleta: Paleta A de la tabla de 0x4D6D (juego)
L_8524:
	ld hl,00000h		;8524   ; VRAM 0x0000-0x7FFF a 0
L_8527:
	ld bc,08000h		;8527
L_852A:
	xor a			;852a
L_852B:
	call 00056h		;852b   ; BIOS FILVRM - Fills VRAM with value
L_852E:
	ld a,(0f3e0h)		;852e   ; R#1 bit 1: sprites de 16 x 16
L_8531:
	or 002h		;8531
L_8533:
	ld (0f3e0h),a		;8533   ; 0xF3E0 RG1SAV
L_8536:
	ld b,a			;8536
L_8537:
	ld c,001h		;8537
L_8539:
	call 00047h		;8539   ; BIOS WRTVDP - Writes data in the VDP-register
L_853C:
	ld hl,08be0h		;853c   ; los patrones del logotipo (0x8BE0, 0x190 bytes) en los tres tercios
L_853F:
	ld de,00670h		;853f
L_8542:
	ld bc,00190h		;8542
L_8545:
	call 0005ch		;8545   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_8548:
	ld hl,08be0h		;8548
L_854B:
	ld de,00e70h		;854b
L_854E:
	ld bc,00190h		;854e
L_8551:
	call 0005ch		;8551   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_8554:
	ld hl,08be0h		;8554
L_8557:
	ld de,01670h		;8557
L_855A:
	ld bc,00190h		;855a
L_855D:
	call 0005ch		;855d   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_8560:
	ld hl,08d70h		;8560   ; y sus colores (0x8D70) en los tres tercios
L_8563:
	ld de,02670h		;8563
L_8566:
	ld bc,00190h		;8566
L_8569:
	call 0005ch		;8569   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_856C:
	ld hl,08d70h		;856c
L_856F:
	ld de,02e70h		;856f
L_8572:
	ld bc,00190h		;8572
L_8575:
	call 0005ch		;8575   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_8578:
	ld hl,08d70h		;8578
L_857B:
	ld de,03670h		;857b
L_857E:
	ld bc,00190h		;857e
L_8581:
	call 0005ch		;8581   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_8584:
	ld hl,08749h		;8584   ; los patrones de los sprites (0x8749, 128 bytes) a VRAM 0x3800
L_8587:
	ld de,03800h		;8587
L_858A:
	ld bc,00080h		;858a
L_858D:
	call 0005ch		;858d   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_8590:
	ld ix,0dc00h		;8590   ; los cuatro sprites de 0xDC00: Y 0xE0, X 0, dibujos 0, 4, 8, 0x0C, colores 0x0A, 0x0B, 0x0F, 4
L_8594:
	ld a,0e0h		;8594
L_8596:
	ld (ix+000h),a		;8596
L_8599:
	ld (ix+010h),a		;8599
L_859C:
	ld (ix+020h),a		;859c
L_859F:
	ld (ix+030h),a		;859f
L_85A2:
	ld a,000h		;85a2
L_85A4:
	ld (ix+001h),a		;85a4
L_85A7:
	ld (ix+011h),a		;85a7
L_85AA:
	ld (ix+021h),a		;85aa
L_85AD:
	ld (ix+031h),a		;85ad
L_85B0:
	ld (ix+002h),000h		;85b0
L_85B4:
	ld (ix+012h),004h		;85b4
L_85B8:
	ld (ix+022h),008h		;85b8
L_85BC:
	ld (ix+032h),00ch		;85bc
L_85C0:
	ld (ix+003h),00ah		;85c0
L_85C4:
	ld (ix+013h),00bh		;85c4
L_85C8:
	ld (ix+023h),00fh		;85c8
L_85CC:
	ld (ix+033h),004h		;85cc
L_85D0:
	call sprites_presentacion		;85d0   ; sprites_presentacion: Los cuatro sprites de 0xDC00 a la tabla de 0xBC80
L_85D3:
	ld hl,086c5h		;85d3   ; el logotipo en la tabla de nombres: 11 filas de 12 (0x86C5) desde la casilla 0x18EA
L_85D6:
	ld de,018eah		;85d6
L_85D9:
	ld bc,0000ch		;85d9
L_85DC:
	call 0005ch		;85dc   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_85DF:
	ld b,00ah		;85df
L_85E1:
	push bc			;85e1
L_85E2:
	ld bc,00020h		;85e2
L_85E5:
	add hl,bc			;85e5
L_85E6:
	ex de,hl			;85e6
L_85E7:
	ld bc,0000ch		;85e7
L_85EA:
	call 0005ch		;85ea   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_85ED:
	pop bc			;85ed
L_85EE:
	djnz L_85E1		;85ee
L_85F0:
	di			;85f0   ; H.TIMI = jp 0x5560: los mandos en cada cuadro mientras dura
L_85F1:
	xor a			;85f1
L_85F2:
	ld (0bc17h),a		;85f2   ; 0xBC17 la interrupcion mueve la partida
L_85F5:
	ld hl,05560h		;85f5
L_85F8:
	ld (0fda0h),hl		;85f8
L_85FB:
	ld a,0c3h		;85fb
L_85FD:
	ld (0fd9fh),a		;85fd   ; 0xFD9F H.TIMI
L_8600:
	ei			;8600
L_8601:
	call 00044h		;8601   ; BIOS ENASCR - Displays the screen
L_8604:
	call 05e1dh		;8604
L_8607:
	jp nz,presentacion_fin		;8607   ; presentacion_fin: H.TIMI = `ret` otra vez
L_860A:
	call 05e1dh		;860a
L_860D:
	jp nz,presentacion_fin		;860d   ; presentacion_fin: H.TIMI = `ret` otra vez
L_8610:
	ld a,(0002dh)		;8610   ; MSX2 (0x002D): R#8 sin el bit 1 (sprites encendidos)
L_8613:
	and a			;8613
L_8614:
	jr z,presentacion_vuela		;8614
L_8616:
	ld a,(0ffe7h)		;8616   ; 0xFFE7 RG8SAV
L_8619:
	and 0fdh		;8619
L_861B:
	ld (0ffe7h),a		;861b   ; 0xFFE7 RG8SAV
L_861E:
	ld b,a			;861e
L_861F:
	ld c,008h		;861f
L_8621:
	call 00047h		;8621   ; BIOS WRTVDP - Writes data in the VDP-register
presentacion_vuela:		; Cada 3 cuadros, los cuatro sprites se mueven lo que diga el camino (0x87E9, 128 pasos de Y, X) [b01:7724]
	call sprites_presentacion		;8624   ; sprites_presentacion: Los cuatro sprites de 0xDC00 a la tabla de 0xBC80
L_8627:
	call L_86B8		;8627
L_862A:
	call 05e1dh		;862a
L_862D:
	jp nz,presentacion_fin		;862d   ; presentacion_fin: H.TIMI = `ret` otra vez
L_8630:
	ld a,(0bd90h)		;8630   ; 0xBD90 contador de cuadros 0
L_8633:
	cp 003h		;8633
L_8635:
	jr c,L_862A		;8635
L_8637:
	xor a			;8637
L_8638:
	ld (0bd90h),a		;8638   ; 0xBD90 contador de cuadros 0
L_863B:
	ld hl,087e9h		;863b
L_863E:
	ld a,(ix+006h)		;863e
L_8641:
	add a,a			;8641
L_8642:
	jr nc,L_8645		;8642
	inc h			;8644
L_8645:
	add a,l			;8645
L_8646:
	jr nc,L_8649		;8646
L_8648:
	inc h			;8648
L_8649:
	ld l,a			;8649
L_864A:
	ld a,(hl)			;864a
L_864B:
	add a,(ix+000h)		;864b
L_864E:
	ld (ix+000h),a		;864e
L_8651:
	ld (ix+010h),a		;8651
L_8654:
	ld (ix+020h),a		;8654
L_8657:
	ld (ix+030h),a		;8657
L_865A:
	inc hl			;865a
L_865B:
	ld a,(hl)			;865b
L_865C:
	add a,(ix+001h)		;865c
L_865F:
	ld (ix+001h),a		;865f
L_8662:
	ld (ix+011h),a		;8662
L_8665:
	ld (ix+021h),a		;8665
L_8668:
	ld (ix+031h),a		;8668
L_866B:
	call sprites_presentacion		;866b   ; sprites_presentacion: Los cuatro sprites de 0xDC00 a la tabla de 0xBC80
L_866E:
	call L_86B8		;866e
L_8671:
	inc (ix+006h)		;8671
L_8674:
	ld a,(ix+006h)		;8674
L_8677:
	cp 080h		;8677
L_8679:
	jr c,L_862A		;8679
L_867B:
	ld (ix+002h),000h		;867b   ; al acabar, los dibujos del final y 128 cuadros de espera
L_867F:
	ld (ix+012h),004h		;867f
L_8683:
	ld (ix+022h),008h		;8683
L_8687:
	xor a			;8687
L_8688:
	ld (0bd90h),a		;8688   ; 0xBD90 contador de cuadros 0
presentacion_espera:		; Espera 128 cuadros o el boton [b01:778B]
	call 05e1dh		;868b
L_868E:
	jp nz,presentacion_fin		;868e   ; presentacion_fin: H.TIMI = `ret` otra vez
L_8691:
	ld a,(0bd90h)		;8691   ; 0xBD90 contador de cuadros 0
L_8694:
	cp 080h		;8694
L_8696:
	jr c,presentacion_espera		;8696
L_8698:
	jp presentacion_fin		;8698   ; presentacion_fin: H.TIMI = `ret` otra vez
presentacion_fin:		; H.TIMI = `ret` otra vez [b01:779B]
	di			;869b
L_869C:
	ld a,0c9h		;869c
L_869E:
	ld (0fd9fh),a		;869e   ; 0xFD9F H.TIMI
L_86A1:
	ret			;86a1
sprites_presentacion:		; Los cuatro sprites de 0xDC00 a la tabla de 0xBC80 (4 bytes cada uno) [b01:77A2]
	ld hl,0dc00h		;86a2   ; 0xDC00 objetos-sprite (32 x 16 bytes)
L_86A5:
	ld de,0bc80h		;86a5   ; 0xBC80 atributos de los sprites
L_86A8:
	ld b,004h		;86a8
L_86AA:
	push bc			;86aa
L_86AB:
	ld bc,00004h		;86ab   ; Y, X, dibujo y color
L_86AE:
	ldir		;86ae
L_86B0:
	ld bc,0000ch		;86b0   ; el resto de la ficha (12 bytes)
L_86B3:
	add hl,bc			;86b3
L_86B4:
	pop bc			;86b4
L_86B5:
	djnz L_86AA		;86b5   ; los cuatro
L_86B7:
	ret			;86b7
L_86B8:
	ld hl,0bc80h		;86b8   ; 0xBC80 atributos de los sprites
L_86BB:
	ld de,01b00h		;86bb
L_86BE:
	ld bc,00010h		;86be
L_86C1:
	call 0005ch		;86c1   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_86C4:
	ret			;86c4

; ----------------------------------------------------------------------
; DATOS sin identificar  0x86c5..0x9000  (2363 bytes)
DATA_86C5:
	defb 0deh,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0d7h,0dfh,0dbh,0d1h,0d1h,0d1h	; 86c5  ................
	defb 0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d3h,0dbh,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h	; 86d5  ................
	defb 0d1h,0d1h,0d1h,0d3h,0dbh,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d3h	; 86e5  ................
	defb 0ceh,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0cfh,0ffh,0e0h,0e1h,0e2h	; 86f5  ................
	defb 0e3h,0d2h,0d2h,0d2h,0d2h,0d2h,0d2h,0ddh,0ffh,0e4h,0e5h,0e6h,0e7h,0d2h,0d2h,0d2h	; 8705  ................
	defb 0d2h,0d2h,0d2h,0ddh,0ffh,0e4h,0e9h,0eah,0ebh,0f4h,0f5h,0f6h,0f7h,0d4h,0d5h,0d6h	; 8715  ................
	defb 0ffh,0e4h,0eeh,0eeh,0efh,0f8h,0f9h,0fah,0fbh,0d8h,0d9h,0dah,0ffh,0f0h,0f1h,0f2h	; 8725  ................
	defb 0f3h,0fch,0fdh,0feh,0fbh,0dch,0d2h,0ddh,0e8h,0edh,0edh,0edh,0edh,0edh,0edh,0edh	; 8735  ................
	defb 0edh,0edh,0edh,0ech,000h,000h,000h,000h,000h,000h,000h,000h,040h,040h,030h,03fh	; 8745  ............@@0?
	defb 01fh,007h,000h,000h,000h,0c0h,030h,038h,018h,01ch,01ch,03ch,03ch,07ch,038h,0f8h	; 8755  ......08...<<|8.
	defb 0f0h,0c0h,000h,000h,000h,007h,003h,001h,000h,041h,063h,07fh,03eh,03dh,008h,000h	; 8765  .........Ac.>=..
	defb 000h,000h,000h,000h,000h,000h,0c0h,0c0h,060h,0a0h,0a0h,040h,0c0h,080h,000h,000h	; 8775  ........`..@....
	defb 000h,000h,000h,000h,000h,000h,01ch,03eh,03ch,03ah,01ch,000h,000h,000h,000h,000h	; 8785  .......><:......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8795  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,004h,000h,000h,001h,002h,007h,000h	; 87a5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,080h,040h,040h,080h,000h,000h,0c0h,000h	; 87b5  .........@@.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,013h,004h,024h,005h,014h,002h,025h,003h	; 87c5  ..........$...%.
	defb 000h,000h,037h,004h,000h,000h,000h,000h,072h,004h,074h,005h,000h,000h,000h,000h	; 87d5  ..7.....r.t.....
	defb 000h,000h,077h,007h,0a0h,0ffh,000h,0fdh,000h,0fdh,000h,0fdh,000h,0fdh,000h,0fdh	; 87e5  ..w.............
	defb 000h,0fdh,000h,0fdh,000h,0fdh,000h,0fdh,000h,0fdh,000h,0fdh,000h,0fdh,000h,0fdh	; 87f5  ................
	defb 000h,0fdh,000h,0fdh,000h,0fdh,000h,0fdh,000h,0fdh,000h,0fdh,000h,0fdh,000h,0fdh	; 8805  ................
	defb 000h,0fdh,000h,0fdh,000h,0fdh,0fch,0feh,0fch,0feh,0fch,0feh,0fch,0ffh,0fdh,0ffh	; 8815  ................
	defb 0fdh,0ffh,0fdh,0ffh,0feh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0ffh,000h,0ffh	; 8825  ................
	defb 000h,0ffh,001h,0ffh,001h,0ffh,001h,0ffh,001h,0ffh,002h,0ffh,002h,0ffh,000h,000h	; 8835  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8845  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8855  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8865  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,0ffh,000h	; 8875  ................
	defb 0ffh,001h,001h,0ffh,001h,001h,0ffh,0ffh,000h,0ffh,000h,001h,0ffh,0ffh,001h,001h	; 8885  ................
	defb 000h,001h,000h,0ffh,0ffh,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8895  ................
	defb 000h,000h,000h,000h,0fdh,0feh,0feh,0feh,0ffh,0feh,000h,0feh,000h,0feh,000h,0feh	; 88a5  ................
	defb 001h,0feh,002h,0feh,002h,0feh,003h,0feh,0fdh,0feh,0feh,0feh,0ffh,0feh,000h,0feh	; 88b5  ................
	defb 000h,0feh,000h,0feh,001h,0feh,002h,0feh,002h,0feh,003h,0feh,0fah,0ffh,0fah,0ffh	; 88c5  ................
	defb 0fch,0ffh,0fch,0ffh,0fch,0ffh,0fdh,0ffh,0fdh,0ffh,000h,0ffh,002h,0ffh,003h,0ffh	; 88d5  ................
	defb 003h,0ffh,004h,0ffh,061h,08bh,0c3h,044h,08ah,0ddh,0e5h,0ddh,021h,040h,0dch,006h	; 88e5  ....a..D....!@..
	defb 006h,0c5h,0cdh,00ah,089h,0dah,0b4h,089h,011h,010h,000h,0ddh,019h,0c1h,010h,0f1h	; 88f5  ................
	defb 0ddh,0e1h,0c3h,044h,08ah,0fdh,07eh,004h,0feh,001h,028h,04ch,0feh,003h,028h,02fh	; 8905  ...D..~...(L..(/
	defb 0fdh,07eh,00ah,0ddh,046h,000h,090h,0feh,002h,0dah,0a1h,089h,0feh,00ch,030h,07ch	; 8915  .~..F.........0|
	defb 0fdh,07eh,00bh,0ddh,046h,001h,090h,0feh,008h,038h,004h,0feh,0f8h,038h,06dh	; 8925  .~..F....8...8m
jefe_golpe_abajo:		; Solo los tiros que suben [b15:72B9]
	defb 0ddh,07eh,005h,0feh,001h,020h,05eh,0ddh,07eh,007h,0feh,003h,020h,057h,018h,04bh	; 8934  .~... ^.~... W.K
jefe_golpe_3:		; La caja del 3 [b15:72C9]
	defb 0fdh,046h,00ah,0ddh,07eh,000h,090h,0feh,001h,038h,052h,0feh,002h,038h,050h,0feh	; 8944  .F..~....8R..8P.
	defb 008h,038h,019h,0feh,01ch,038h,048h,018h,044h	; 8954  .8...8H.D
jefe_golpe_1:		; La caja del 1 [b15:72E2]
	defb 0fdh,046h,00ah,0ddh,07eh,000h,090h,0feh,001h,038h,039h,0feh,00ch,038h,037h,0feh	; 895d  .F..~....89..87.
	defb 018h,030h,031h	; 896d
jefe_golpe_x:		; En X [b15:72F5]
	defb 0fdh,07eh,00bh,0ddh,046h,001h,090h,0feh,00ch,038h,004h,0feh,0f4h,038h,022h	; 8970  .~..F....8...8"
jefe_golpe_frente:		; Desde delante (direccion distinta) y volando: le da [b15:7304]
	defb 0fdh,07eh,007h,0ddh,046h,007h,0b8h,028h,011h,0ddh,07eh,005h,0feh,001h,020h,00ah	; 897f  .~..F..(..~... .
jefe_golpe_si:		; El tiro rebota (0x16); Cy [b15:7314]
	defb 0ddh,036h,004h,016h,0ddh,036h,006h,000h,037h,0c9h	; 898f  .6...6..7.
jefe_golpe_pierde:		; El tiro se pierde [b15:731E]
	defb 0ddh,036h,004h,000h,0ddh,036h,000h,0ech,0afh,0c9h	; 8999  .6...6....
jefe_golpe_x2:		; En X por el otro lado [b15:7328]
	defb 0fdh,07eh,00bh,0ddh,046h,001h,090h,0feh,00ch,038h,004h,0feh,0f4h,038h,0efh,018h	; 89a3  .~..F....8...8..
	defb 0e5h,0c1h,0ddh,0e1h,0fdh,034h,00fh,03eh,009h,0cdh,0abh,057h,0fdh,036h,005h,004h	; 89b3  .....4.>...W.6..
	defb 0fdh,036h,006h,010h,0fdh,036h,00ch,003h,018h,077h	; 89c3  .6...6...w
jefe_a_espera:		; Estado 3: espera [b15:7352]
	defb 0feh,003h,020h,031h,0fdh,036h,00ch,000h,0fdh,07eh,004h,0feh,001h,028h,004h,0fdh	; 89cd  .. 1.6...~...(..
	defb 036h,00ch,001h	; 89dd
jefe_a_espera_cuenta:		; Cuenta y vuelve a andar; el 2, con una pausa al azar [b15:7365]
	defb 0fdh,035h,006h,020h,05fh,0fdh,036h,006h,003h,0fdh,036h,005h,001h,0fdh,07eh,004h	; 89e0  .5. _.6...6...~.
	defb 0feh,002h,020h,050h,0edh,05fh,0e6h,003h,0a7h,020h,002h,03eh,002h	; 89f0  .. P._... .>.
jefe_a_pausa:		; Guarda [b15:7382]
	defb 0fdh,077h,009h,018h,042h,0fdh,035h,006h,020h,03dh,0fdh,036h,006h,008h,0fdh,034h	; 89fd  .w..B.5. =.6...4
	defb 00dh,0fdh,07eh,00dh,0feh,007h,020h,012h,0fdh,036h,005h,001h,0fdh,036h,00dh,000h	; 8a0d  ..~... ..6...6..
	defb 0fdh,07eh,00fh,0feh,004h,0cah,06ah,087h,018h,01dh,021h,07ch,08ah,0fdh,07eh,004h	; 8a1d  .~....j...!|..~.
	defb 0feh,001h,028h,00ah,021h,084h,08ah,0feh,003h,028h,003h,021h,08ch,08ah,0fdh,07eh	; 8a2d  ..(.!....(.!...~
	defb 00dh,0cdh,054h,087h,0fdh,077h,00ch,0fdh,07eh,004h,0feh,004h,020h,00eh,021h,0cah	; 8a3d  ..T..w..~... .!.
	defb 08ah,0fdh,07eh,007h,0a7h,028h,003h,021h,0dah,08ah	; 8a4d  ..~..(.!..
jefe_a_dibujo_4:		; El 4 [b15:73DC]
	defb 018h,013h,0fdh,07eh,004h,0feh,001h,020h,00eh,021h,094h,08ah,0fdh,07eh,007h,0a7h	; 8a57  ...~... .!...~..
	defb 028h,003h,021h,0a0h,08ah	; 8a67
jefe_a_dibujo_pon:		; Pinta [b15:73F1]
	defb 018h,07ch,021h,0ach,08ah,0fdh,07eh,007h,0a7h,028h,0f5h,021h,0b6h,08ah,018h,0f0h	; 8a6c  .|!...~..(.!....
	defb 003h,004h,005h,004h,005h,004h,005h,004h,003h,004h,003h,004h,003h,004h,003h,004h	; 8a7c  ................
	defb 004h,005h,006h,007h,004h,005h,006h,007h,080h,098h,080h,0a0h,088h,0a8h,090h,0b0h	; 8a8c  ................
	defb 088h,098h,090h,0b8h,0c0h,0d8h,0c0h,0e0h,0c8h,0e8h,0d0h,0f0h,0c8h,0d8h,0d0h,0f8h	; 8a9c  ................
	defb 080h,0a0h,080h,0a8h,088h,0a0h,090h,0a0h,098h,0a0h,0c0h,0e0h,0c0h,0e8h,0c8h,0e0h	; 8aac  ................
	defb 0d0h,0e0h,0d8h,0e0h,0b0h,0b8h,0b0h,0b0h,0b8h,0f0h,0f8h,0f0h,0f0h,0f8h,080h,0b8h	; 8abc  ................
	defb 080h,0c0h,088h,0c8h,090h,0b8h,098h,0b8h,0a0h,0b8h,0a8h,0b8h,0b0h,0b8h,0d0h,0e8h	; 8acc  ................
	defb 0d0h,0f0h,0d8h,0f8h,0e0h,0e8h,0a8h,0e8h,0a0h,0e8h,098h,0e8h,0b0h,0e8h,0fdh,07eh	; 8adc  ...............~
	defb 00ch,087h,0cdh,054h,087h,0fdh,077h,002h,0c6h,004h,0fdh,077h,012h,023h,07eh,0fdh	; 8aec  ...T..w....w.#~.
	defb 077h,022h,0c6h,004h,0fdh,077h,032h,0fdh,07eh,00ah,0fdh,077h,000h,0fdh,077h,010h	; 8afc  w"...w2.~..w..w.
	defb 0c6h,010h,0fdh,077h,020h,0fdh,077h,030h,0fdh,07eh,00bh,0fdh,077h,001h,0fdh,077h	; 8b0c  ...w .w0.~..w..w
	defb 011h,0fdh,077h,021h,0fdh,077h,031h,0fdh,07eh,004h,0feh,003h,0c0h,0fdh,07eh,020h	; 8b1c  ..w!.w1.~.....~
	defb 0fdh,077h,040h,0fdh,077h,050h,006h,0f0h,0fdh,07eh,007h,0a7h,020h,002h,006h,010h	; 8b2c  .w@.wP...~.. ...
	defb 0fdh,07eh,021h,080h,0fdh,077h,041h,0fdh,077h,051h,021h,0c0h,08ah,0fdh,07eh,007h	; 8b3c  .~!..wA.wQ!...~.
	defb 0a7h,028h,003h,021h,0c5h,08ah,0fdh,07eh,00ch,0cdh,054h,087h,0fdh,077h,042h,0c6h	; 8b4c  .(.!...~..T..wB.
	defb 004h,0fdh,077h,052h,0c9h,0fdh,0e5h,0fdh,046h,00ah,0fdh,04eh,00bh,0fdh,066h,007h	; 8b5c  ..wR....F..N..f.
	defb 0c5h,0fdh,021h,0a0h,0dch,006h,004h	; 8b6c
suelta_busca:		; Busca hueco libre [b15:74F8]
	defb 0fdh,07eh,004h,0a7h,028h,00ch,011h,010h,000h,0fdh,019h,010h,0f3h,0c1h,0fdh,0e1h	; 8b73  .~..(...........
	defb 0afh,0c9h,0fdh,075h,004h,0c1h,0fdh,070h,000h,0fdh,071h,001h,0fdh,074h,007h,0fdh	; 8b83  ...u...p..q..t..
	defb 0e1h,03eh,00ah,0cdh,0abh,057h,037h,0c9h	; 8b93  .>...W7.
jefe_b:		; Jefe de tipo 2 (b03:A17F): nace abajo (Y 0xAF, X 0xC0) [b15:7520]
	defb 0fdh,07eh,005h,0a7h,020h,026h,0fdh,034h,005h,0fdh,036h,00ah,0afh,0fdh,036h,00bh	; 8b9b  .~.. &.4..6...6.
	defb 0c0h,03eh,005h,0fdh,077h,006h,0fdh,077h,009h,0fdh,036h,008h,003h,03eh,0ech,0fdh	; 8bab  .>..w..w..6..>..
	defb 077h,040h,0fdh,077h,050h,0fdh,036h,00dh,00ah,0c3h,019h,08dh,0feh,001h,020h,04eh	; 8bbb  w@.wP.6....... N
	defb 0cdh,045h,08fh,0fdh,035h,006h,0c2h,07bh,08ch,0fdh,07eh,009h,0fdh,077h,006h,0cdh	; 8bcb  .E..5..{..~..w..
	defb 00eh,08fh,038h,030h,0ddh,080h,080h,080h,080h,080h,080h,080h,080h,0ffh,0ffh,0ffh	; 8bdb  ..80............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8beb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8bfb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,0f0h,0e0h,0c0h	; 8c0b  ................
	defb 0c6h,0c6h,0fch,0f8h,0f0h,0ffh,080h,0c0h,0c0h,0c0h,0c0h,080h,0ffh,0ffh,0ffh,0ffh	; 8c1b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0e1h,0c3h,0c0h	; 8c2b  ................
	defb 0c0h,0c0h,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,0c0h,0c0h,0ffh,0ffh,0ffh,080h,080h,080h	; 8c3b  ................
	defb 080h,080h,080h,080h,080h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0ffh,0ffh,0ffh	; 8c4b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,080h,080h,080h,080h,080h,080h,080h,080h,0feh,0ffh,0ffh	; 8c5b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,080h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c6b  ................
	defb 0ffh,0ffh,0ffh,0fch,0f0h,0f8h,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,0f8h,0ffh,0ffh,0c0h	; 8c7b  ................
	defb 0e0h,0f0h,0f8h,0f8h,0fch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,0e0h,0c0h	; 8c8b  ................
	defb 0c0h,0c0h,0c0h,0c0h,0e0h,0fch,0fch,0feh,0feh,0feh,0feh,0feh,0fch,0fch,0fch,0feh	; 8c9b  ................
	defb 0feh,0feh,0feh,0fch,0fch,080h,080h,080h,080h,080h,080h,080h,080h,0e0h,0f0h,0fch	; 8cab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0f8h,0e0h,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0f8h,0f8h	; 8cbb  ................
	defb 0f0h,0f8h,0fch,0fch,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh	; 8ccb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0feh,0ffh	; 8cdb  ................
	defb 0ffh,0ffh,0ffh,0feh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,0ffh,0ffh,0ffh	; 8ceb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0feh,0fch,0fch	; 8cfb  ................
	defb 0f8h,0f0h,0e0h,080h,0ffh,0ffh,0ffh,0c0h,0c0h,0c0h,0c0h,0c1h,0c1h,0ffh,0ffh,0f0h	; 8d0b  ................
	defb 0fch,0feh,0feh,0e0h,0f0h,0ffh,0ffh,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0ffh,0ffh,0e0h	; 8d1b  ................
	defb 0e0h,0e0h,0e0h,0e0h,0feh,0c1h,0c1h,0c1h,0c0h,0c0h,0c0h,0c0h,0c1h,0f0h,0f0h,0e1h	; 8d2b  ................
	defb 0feh,0fch,0fch,0feh,0e1h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0feh,0feh,0feh	; 8d3b  ................
	defb 0feh,0feh,0feh,0feh,0feh,0c1h,0c1h,0c1h,0c1h,0c0h,0c0h,0c0h,0c0h,0f0h,0f0h,0f0h	; 8d4b  ................
	defb 0e0h,0feh,0feh,0fch,0f0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,080h,080h,080h	; 8d5b  ................
	defb 080h,080h,080h,080h,080h,032h,032h,032h,032h,054h,054h,054h,054h,020h,020h,020h	; 8d6b  .....2222TTTT
	defb 020h,040h,040h,040h,040h,020h,020h,020h,020h,040h,040h,040h,040h,020h,020h,020h	; 8d7b   @@@@    @@@@
	defb 020h,020h,020h,020h,020h,040h,040h,040h,040h,040h,040h,040h,040h,020h,020h,020h	; 8d8b       @@@@@@@@
	defb 020h,020h,020h,020h,020h,040h,040h,0f0h,0f0h,0f0h,0f0h,0f0h,0f4h,04fh,04fh,04fh	; 8d9b       @@......OOO
	defb 04fh,04fh,04fh,04fh,04fh,040h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,040h,030h,020h,020h	; 8dab  OOOOO@......@0
	defb 020h,020h,020h,020h,020h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,04fh,04fh,04fh	; 8dbb       ........OOO
	defb 04fh,04fh,040h,040h,040h,040h,040h,0f4h,0f4h,0f4h,040h,040h,040h,032h,032h,032h	; 8dcb  OO@@@@@...@@@222
	defb 032h,032h,032h,032h,032h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,040h,040h,040h	; 8ddb  22222........@@@
	defb 040h,040h,040h,040h,040h,003h,032h,032h,032h,032h,032h,032h,032h,030h,020h,020h	; 8deb  @@@@@.22222220
	defb 020h,020h,020h,020h,020h,047h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h	; 8dfb       Gpppppppppp
	defb 070h,070h,070h,074h,074h,074h,070h,070h,070h,070h,070h,047h,047h,040h,040h,074h	; 8e0b  ppptttpppppGG@@t
	defb 074h,074h,074h,074h,074h,070h,070h,070h,070h,070h,070h,070h,070h,074h,074h,074h	; 8e1b  tttttppppppppttt
	defb 074h,074h,074h,074h,074h,047h,047h,047h,047h,047h,047h,047h,047h,074h,074h,074h	; 8e2b  tttttGGGGGGGGttt
	defb 074h,074h,074h,074h,074h,054h,054h,054h,054h,054h,054h,054h,004h,074h,074h,074h	; 8e3b  tttttTTTTTTT.ttt
	defb 070h,070h,070h,070h,070h,047h,047h,047h,070h,070h,070h,070h,070h,074h,074h,074h	; 8e4b  pppppGGGpppppttt
	defb 074h,074h,074h,074h,074h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; 8e5b  ttttt@@@@@@@@@@@
	defb 040h,040h,040h,040h,040h,070h,070h,070h,070h,070h,070h,070h,070h,074h,074h,070h	; 8e6b  @@@@@ppppppppttp
	defb 070h,070h,070h,074h,074h,070h,070h,070h,070h,070h,070h,070h,047h,070h,070h,070h	; 8e7b  pppttpppppppGppp
	defb 070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,074h,074h,074h,074h	; 8e8b  pppppppppppptttt
	defb 074h,074h,074h,074h,040h,040h,040h,04fh,04fh,04fh,04fh,04fh,04fh,040h,040h,0f4h	; 8e9b  tttt@@@OOOOOO@@.
	defb 0f4h,0f4h,0f4h,04fh,04fh,040h,040h,04fh,04fh,04fh,04fh,04fh,04fh,040h,040h,04fh	; 8eab  ...OO@@OOOOOO@@O
	defb 04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh	; 8ebb  OOOOOOOOOOOOOOOO
	defb 0f4h,0f4h,0f4h,0f4h,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh	; 8ecb  ....OOOOOOOOOOOO
	defb 04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh	; 8edb  OOOOOOOOOOOOOOOO
	defb 04fh,0f4h,0f4h,0f4h,0f4h,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,054h,054h,054h	; 8eeb  O....OOOOOOOOTTT
	defb 054h,054h,054h,054h,054h,002h,002h,002h,002h,003h,003h,003h,003h,003h,003h,004h	; 8efb  TTTTT...........
	defb 004h,004h,004h	; 8f0b
jefe_bordes:		; De lado un punto; en los bordes (0x10, 0xDF) da la vuelta; Cy si ha llegado [b15:7893]
	defb 006h,001h,0fdh,07eh,007h,0a7h,020h,002h,006h,0ffh	; 8f0e  ...~.. ...
jefe_bordes_mira:		; Mira los bordes [b15:789D]
	defb 0fdh,07eh,00bh,0feh,010h,038h,00ah,0feh,0e0h,030h,010h,080h,0fdh,077h,00bh,0afh	; 8f18  .~...8...0...w..
	defb 0c9h	; 8f28
jefe_borde_izq:		; El de la izquierda [b15:78AE]
	defb 0fdh,036h,00bh,010h	; 8f29
jefe_a_izq:		; A la izquierda [b15:71C8]
	defb 0fdh,036h,007h,0ffh,037h,0c9h	; 8f2d
jefe_borde_der:		; El de la derecha [b15:78B8]
	defb 0fdh,036h,00bh,0dfh	; 8f33
rebota_der_2:		; Direccion 0 [b03:AD09]
	defb 0fdh,036h,007h,000h,037h,0c9h	; 8f37
toca_jefe_grande:		; Choque con los jugadores con la caja grande (8 puntos a cada lado) [b15:78C2]
	defb 011h,0d8h,0f8h,021h,0f8h,008h,018h,006h	; 8f3d  ...!....
toca_jefe:		; Con la caja pequena [b15:78CA]
	defb 011h,0e8h,0f8h,021h,0e8h,008h,0ddh,046h,00ah,0ddh,04eh,00bh,03ah,035h,0bdh,0a7h	; 8f45  ...!...F..N.:5..
	defb 028h,006h,0ddh,046h,02ah,0ddh,04eh,02bh	; 8f55  (..F*.N+
toca_jefe_caja:		; Dentro de la caja: muere [b15:78E2]
	defb 0fdh,07eh,00ah,090h,0bbh,0d8h,0bah,0d0h,0fdh,07eh,00bh,091h,0bch,038h,002h,0bdh	; 8f5d  .~.......~...8..
	defb 0d8h,03eh,001h,032h,06bh,0bdh,0c9h,03ah,040h,0bdh,0feh,008h,0d2h,05bh,087h,0fdh	; 8f6d  .>.2k..:@....[..
	defb 07eh,005h,0a7h,020h,010h,0fdh,034h,005h,0edh,05fh,0e6h,003h,0feh,003h,020h,002h	; 8f7d  ~.. ..4.._.... .
	defb 03eh,002h,0fdh,077h,00eh,0feh,001h,0c2h,0ceh,08fh,021h,0c1h,091h,0fdh,07eh,006h	; 8f8d  >..w......!...~.
	defb 0feh,020h,038h,01eh,0fdh,07eh,000h,0feh,0b2h,038h,00dh,0fdh,036h,000h,0b2h,0fdh	; 8f9d  . 8..~...8..6...
	defb 034h,005h,0fdh,036h,006h,000h,018h,019h	; 8fad  4..6....
pieza_1b_baja:		; 4 puntos [b15:793A]
	defb 0fdh,07eh,000h,0c6h,004h,0fdh,077h,000h,018h,00fh,0cdh,054h,087h,0fdh,046h,000h	; 8fb5  .~....w....T..F.
	defb 080h,0fdh,077h,000h,0fdh,034h,006h,018h,000h,03ah,092h,0bdh,0e6h,010h,0cbh,03fh	; 8fc5  ..w..4...:.....?
	defb 0c6h,0e0h,0fdh,077h,002h,0fdh,07eh,005h,0c3h,030h,090h	; 8fd5  ...w..~..0.
pieza_1a:		; Pieza 0x1A: sube y baja (0x91E1) [b15:7965]
	defb 0fdh,07eh,005h,0a7h,020h,00eh,0fdh,07eh,000h,0d6h,008h,0fdh,077h,000h,0fdh,036h	; 8fe0  .~.. ..~....w..6
	defb 00eh,001h,018h,024h,0fdh,034h,006h,0fdh,07eh,006h,0feh,030h,038h,004h,0afh,0fdh	; 8ff0  ...$.4..~..08...
