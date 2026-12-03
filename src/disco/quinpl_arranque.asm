; ==========================================================================
; QUINPL - disquete MSX2+ - arranque
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c000


; ----------------------------------------------------------------------
; DATOS cabecera_dos: La cabecera del sector de arranque: salto, "SNYJX103",
;   datos del formato (512 bytes por sector, 2 por grupo, 2 FAT de 3 sectores,
;   112 entradas) y "QUINPL -BIT2-"
;   0xc000..0xc01e  (30 bytes)
DATA_cabecera_dos:
	defb 0ebh,0feh,090h,053h,04eh,059h,04ah,058h,031h,030h,033h,000h,002h,002h,001h,000h	; c000  ...SNYJX103.....
	defb 002h,070h,000h,0a0h,005h,0f9h,003h,000h,009h,000h,002h,000h,000h,000h	; c010  .p............

; ======================================================================
; CODIGO 0xc01e..0xc020  (2 bytes)
; ======================================================================


arranque_entrada:		; La entrada de la BIOS del disco: `jr` al codigo
	jr $+16		;c01e

; ----------------------------------------------------------------------
; DATOS firma_disco: "QUINPL  -BIT2-" en ASCII en el sector de arranque: la
;   firma que DISK SAVE y DISK LOAD buscan (juego_8000:824B) para saber que el
;   disco metido es de Quinpl
;   0xc020..0xc02e  (14 bytes)
DATA_firma_disco:
	defb 051h,055h,049h,04eh,050h,04ch,020h,020h,02dh,042h,049h,054h,032h,02dh	; c020  QUINPL  -BIT2-

; ======================================================================
; CODIGO 0xc02e..0xc06f  (65 bytes)
; ======================================================================


arranque:		; Sin Cy (la segunda llamada de la BIOS) no hace nada; si hay menos de 0xD800 de HIMEM, mensaje; si no, lee el sector 1 en 0x8000 y salta alli
	ret nc			;c02e
	di			;c02f   ; sin interrupciones y H.TIMI, H.KEYI con `ret`
	ld a,0c9h		;c030
	ld (0fd9fh),a		;c032   ; 0xFD9F H.TIMI
	ld (0fd9ah),a		;c035
	ld hl,(0fc4ah)		;c038   ; HIMEM - 0xD800: hace falta RAM hasta 0xD800
	ld de,0d800h		;c03b
	and a			;c03e
	sbc hl,de		;c03f
	jr c,poca_memoria		;c041
	ld a,(0fb22h)		;c043   ; la pagina 1 al slot del disco (DRVINF 0xFB22)
	ld h,040h		;c046
	call 00024h		;c048   ; BIOS ENASLT - Switches to specified slot and page definitively
	and a			;c04b   ; PHYDIO (0x4010): unidad 0, 1 sector, medio 0xF9, sector 1, a 0x8000, leer
	ld a,000h		;c04c
	ld b,001h		;c04e
	ld c,0f9h		;c050
	ld de,00001h		;c052
	ld hl,08000h		;c055
	call 04010h		;c058
	jr c,$+59		;c05b   ; error de lectura: el mensaje de b:C096
	jp 08000h		;c05d   ; al cargador
poca_memoria:		; El mensaje de poca memoria (b:C06F) y se queda parado
	di			;c060
	ld hl,00108h		;c061   ; SCREEN 0 (INITXT, 0x00C6) con 0x0108 en HL
	call 000c6h		;c064   ; BIOS POSIT - Moves cursor to the specified position
	ld hl,0c06fh		;c067
	call escribe_texto		;c06a
L_C06D:
	jr L_C06D		;c06d

; ----------------------------------------------------------------------
; DATOS texto_memoria: El mensaje de poca memoria, cifrado (cada byte
;   cambiado; lo escribe b:C0C2 con CHPUT), 0xFF al final
;   0xc06f..0xc096  (39 bytes)
DATA_texto_memoria:
	defb 0d2h,0d3h,0d8h,096h,0deh,0e0h,0f8h,0efh,09eh,0fdh,020h,0bah,0ddh,0c4h,0dbh,0b0h	; c06f  .......... .....
	defb 0d9h,0b7h,0b0h,086h,095h,09ch,0e5h,096h,0deh,0f7h,020h,0d8h,0beh,0afh,0c4h,09ch	; c07f  .......... .....
	defb 0e3h,098h,0e0h,0deh,09bh,092h,0ffh	; c08f

; ======================================================================
; CODIGO 0xc096..0xc0a5  (15 bytes)
; ======================================================================


error_lectura:		; El mensaje de error de disco (b:C0A5) y se queda parado
	di			;c096
	ld hl,00108h		;c097
	call 000c6h		;c09a   ; BIOS POSIT - Moves cursor to the specified position
	ld hl,0c0a5h		;c09d
	call escribe_texto		;c0a0
L_C0A3:
	jr L_C0A3		;c0a3

; ----------------------------------------------------------------------
; DATOS texto_error: El mensaje de error de lectura, cifrado
;   0xc0a5..0xc0c2  (29 bytes)
DATA_texto_error:
	defb 0cch,0dfh,0dbh,0b8h,0deh,0d7h,0d1h,0c3h,0deh,0a8h,0bdh,0b8h,086h,092h,0fah,0e3h	; c0a5  ................
	defb 020h,0d8h,0beh,0afh,0c4h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0ffh	; c0b5   ............

; ======================================================================
; CODIGO 0xc0c2..0xc0ce  (12 bytes)
; ======================================================================


escribe_texto:		; Escribe los bytes de HL con CHPUT (0x00A2) hasta 0xFF
	ld a,(hl)			;c0c2
	cp 0ffh		;c0c3
	ret z			;c0c5
	push hl			;c0c6
	call 000a2h		;c0c7   ; BIOS CHPUT - Displays one character
	pop hl			;c0ca
	inc hl			;c0cb
	jr escribe_texto		;c0cc

; ----------------------------------------------------------------------
; DATOS relleno_arranque: Ceros hasta el final del sector
;   0xc0ce..0xc200  (306 bytes)
DATA_relleno_arranque:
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
