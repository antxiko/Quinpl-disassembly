; ==========================================================================
; QUINPL - Bit2 (1988) - MSX2 - MegaROM de 256 KB (ASCII 8 KB) - banco 00
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; DATOS cabecera: Cabecera del cartucho: "AB", INIT = 0x4010, sin
;   STATEMENT/DEVICE/TEXT
;   0x4000..0x4010  (16 bytes)
DATA_cabecera:
	defb 041h,042h,010h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4000  AB.@............

; ======================================================================
; CODIGO 0x4010..0x43fb  (1003 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== Arranque (INIT) =====
; ----------------------------------------------------------------------
arranque:		; INIT: ganchos fuera, slot de la pagina 2, mapper, RAM a cero, SCREEN 5, VDP y al titulo
	di			;4010   ; sin interrupciones
	ld sp,0f380h		;4011   ; la pila de la BIOS
	ld a,0c9h		;4014   ; `ret` en H.KEYI y H.TIMI mientras se prepara todo
	ld (0fd9ah),a		;4016   ; 0xFD9A H.KEYI
	ld (0fd9fh),a		;4019   ; 0xFD9F H.TIMI
	call 00041h		;401c   ; BIOS DISSCR - Inhibits the screen display
	call 00138h		;401f   ; BIOS RSLREG - Reads the primary slot register | slot primario de la pagina 1 (la del cartucho)
	rrca			;4022   ; bits 2-3: el slot de la pagina 1
	rrca			;4023
	and 003h		;4024
	ld c,a			;4026   ; C = slot primario
	ld b,000h		;4027
	ld hl,0fcc1h		;4029   ; EXPTBL: si ese slot esta expandido
	add hl,bc			;402c
	ld c,a			;402d
	ld a,(hl)			;402e   ; bit 7 de EXPTBL: expandido
	and 080h		;402f
	or c			;4031
	ld c,a			;4032
	inc hl			;4033   ; SLTTBL del slot: el secundario de la pagina 1
	inc hl			;4034   ; SLTTBL esta 4 bytes mas alla
	inc hl			;4035
	inc hl			;4036
	ld a,(hl)			;4037
	and 00ch		;4038   ; bits 2-3: el secundario de la pagina 1
	or c			;403a
	ld (0e00bh),a		;403b   ; guarda el slot del cartucho en 0xE00B (formato ENASLT)
	ld h,080h		;403e   ; ENASLT pagina 2 (H = 0x80): el cartucho tambien en 0x8000-0xBFFF
	call 00024h		;4040   ; BIOS ENASLT - Switches to specified slot and page definitively
	di			;4043
	xor a			;4044   ; mapper ASCII8: 0x4000 = banco 0
	ld (06000h),a		;4045
	inc a			;4048
	ld (0e01ch),a		;4049   ; 0x6000 = banco 1 (copia en 0xE01C, la ventana que se cambia)
	ld (06800h),a		;404c   ; mapper: ventana 0x6000
	inc a			;404f
	ld (07000h),a		;4050   ; 0x8000 = banco 2
	inc a			;4053
	ld (07800h),a		;4054   ; 0xA000 = banco 3
	ld a,(0e00bh)		;4057   ; salva el slot mientras borra la RAM
	ld hl,0e000h		;405a   ; 0xE000-0xF37F a cero (0x13 x 0x80... B x C vueltas)
	ld bc,01380h		;405d
L_4060:
	ld (hl),000h		;4060   ; byte a cero
	inc hl			;4062
	dec c			;4063   ; C vueltas de 256...
	jr nz,L_4060		;4064
	djnz L_4060		;4066   ; ...B veces
	ld (0e00bh),a		;4068   ; 0xE00B slot del cartucho (formato ENASLT)
	ld sp,0f378h		;406b   ; la pila del juego, bajo la de la BIOS
	call 07600h		;406e   ; b01:7600, la preparacion del banco 1 (solo al arrancar)
	ld a,005h		;4071   ; SUB-ROM 0x01B5 = CHGMOD con A = 5: SCREEN 5
	ld ix,001b5h		;4073   ; IX = la rutina 0x01B5 de la SUB-ROM
	call 0015fh		;4077   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way
	xor a			;407a   ; fondo y borde negros (BAKCLR, BDRCLR)
	ld (0f3eah),a		;407b   ; 0xF3EA BAKCLR
	ld (0f3dbh),a		;407e   ; y el color de 0xF3DB
	ld a,00fh		;4081   ; tinta 15
	ld (0f3e9h),a		;4083   ; 0xF3E9 FORCLR
	ld (0f3ebh),a		;4086   ; 0xF3EB BDRCLR
	call 00062h		;4089   ; BIOS CHGCLR - Changes the screen colors
	xor a			;408c   ; paleta 0
	call pon_paleta		;408d   ; paleta 0 (b0:4DE3)
	ld a,(0ffe7h)		;4090   ; R#8 bit 5 (TP): el color 0 es un color mas, no transparente
	set 5,a		;4093   ; bit TP
	ld (0ffe7h),a		;4095   ; 0xFFE7 RG8SAV
	ld b,a			;4098
	ld c,008h		;4099   ; en R#8
	call 00047h		;409b   ; BIOS WRTVDP - Writes data in the VDP-register
	call 00041h		;409e   ; BIOS DISSCR - Inhibits the screen display
	ld hl,00000h		;40a1   ; VRAM 0x00000-0x07FFF a 0
	ld bc,08000h		;40a4   ; 32 KB
	xor a			;40a7
	call 0016bh		;40a8   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	ld hl,08000h		;40ab   ; VRAM 0x08000-0x0FFFF a 0xFF
	ld bc,08000h		;40ae   ; otros 32 KB
	ld a,0ffh		;40b1   ; a 0xFF
	call 0016bh		;40b3   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	call 00041h		;40b6   ; BIOS DISSCR - Inhibits the screen display
	ld a,01eh		;40b9   ; R#6 = 0x1E: patrones de sprites en 0xF000
	call pon_r6		;40bb   ; pon_r6: R#6
	di			;40be   ; el registro a mano (C = puerto 0x99)
	ld a,0f7h		;40bf   ; R#5 = 0xF7 y R#11 = 1: atributos de sprites en 0xFB80... (0x1FA00 >> 7)
	out (c),a		;40c1
	ld a,085h		;40c3
	out (c),a		;40c5
	ld a,001h		;40c7
	out (c),a		;40c9
	ld a,08bh		;40cb
	out (c),a		;40cd
	ld a,(00007h)		;40cf   ; 0x0007 puerto del VDP de la BIOS
	inc a			;40d2   ; +1: el de control
	ld c,a			;40d3   ; en C
	ld a,(0f3e0h)		;40d4   ; R#1 bit 1: sprites de 16 x 16
	set 1,a		;40d7
	ld (0f3e0h),a		;40d9   ; 0xF3E0 RG1SAV
	out (c),a		;40dc
	ld a,081h		;40de
	out (c),a		;40e0
	ld hl,0fbf0h		;40e2   ; la cola del teclado de la BIOS vaciada (PUTPNT = GETPNT)
	ld (0f3f8h),hl		;40e5
	ld (0f3fah),hl		;40e8
	ld hl,0e210h		;40eb   ; 0xE210: la lista de registros que la interrupcion de linea manda al VDP (parte de abajo)
	ld (hl),000h		;40ee
	inc hl			;40f0
	ld (hl),097h		;40f1
	inc hl			;40f3
	ld a,(0ffe7h)		;40f4   ; 0xFFE7 RG8SAV
	or 002h		;40f7
	ld (hl),a			;40f9
	inc hl			;40fa
	ld (hl),088h		;40fb
	inc hl			;40fd
	ld (hl),03fh		;40fe
	inc hl			;4100
	ld (hl),082h		;4101
	inc hl			;4103
	ld (hl),01ch		;4104
	inc hl			;4106
	ld (hl),093h		;4107
	inc hl			;4109
	ld a,(0f3dfh)		;410a   ; 0xF3DF RG0SAV
	or 010h		;410d
	ld (hl),a			;410f
	inc hl			;4110
	ld (hl),080h		;4111
	ld hl,0e220h		;4113   ; 0xE220: la lista del retrazado (parte de arriba)
	ld a,(0f3dfh)		;4116   ; 0xF3DF RG0SAV
	and 0efh		;4119
	ld (hl),a			;411b
	inc hl			;411c
	ld (hl),080h		;411d
	inc hl			;411f
	ld (hl),01fh		;4120
	inc hl			;4122
	ld (hl),082h		;4123
	inc hl			;4125
	inc hl			;4126
	ld (hl),097h		;4127
	inc hl			;4129
	ld a,(0ffe7h)		;412a   ; 0xFFE7 RG8SAV
	and 0fdh		;412d
	ld (hl),a			;412f
	inc hl			;4130
	ld (hl),088h		;4131
	inc hl			;4133
	call 09866h		;4134   ; b02:9866 busca la SRAM del FM-PAC y b02:97CC el MSX-MUSIC
	call 097cch		;4137   ; b02 busca_msx_music: Busca en los 16 slots la ROM de MSX-MUSIC
	di			;413a
	ld hl,05521h		;413b   ; H.KEYI = jp 5521: la interrupcion del juego
	ld (0fd9bh),hl		;413e   ; 0xFD9B H.KEYI + 1
	ld a,0c3h		;4141
	ld (0fd9ah),a		;4143   ; 0xFD9A H.KEYI
	ei			;4146
	ld a,003h		;4147   ; fila 3 bit 3 (tecla F) pulsada al arrancar: 0xE00E = 0, no se usa la SRAM del FM-PAC
	call 00141h		;4149   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 3,a		;414c
	jr nz,L_4154		;414e
	xor a			;4150
	ld (0e00eh),a		;4151   ; 0xE00E SRAM del FM-PAC (0x54 si la hay)
L_4154:
	ld a,008h		;4154   ; fila 8 bit 3 (DEL) pulsada al arrancar: b02:98D1 borra la partida guardada en el FM-PAC; sin DEL ni se mira la BS
	call 00141h		;4156   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 3,a		;4159
	jr nz,titulo		;415b
	call 098d1h		;415d   ; b02 borra_partida: Borra la partida guardada
	ld a,007h		;4160   ; con DEL pulsada, tambien la BS (fila 7 bit 5): 0xE003 = 1, vidas sin fin. Hay que mantener DEL y BS juntas
	call 00141h		;4162   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 5,a		;4165
	jr nz,titulo		;4167
	ld a,001h		;4169
	ld (0e003h),a		;416b   ; 0xE003 vidas sin fin (BS al arrancar)

; ----------------------------------------------------------------------
; ===== El titulo =====
; ----------------------------------------------------------------------
titulo:		; Pantalla del titulo: dibujo, letrero de 1P / 2P MODE, espera la eleccion o la demo
	xor a			;416e
	ld (0e005h),a		;416f   ; ni demo (0xE005, 0xE006) ni partida (0xE000)
	ld (0e006h),a		;4172   ; 0xE006 la demo ya lee sus pulsaciones
	ld (0e000h),a		;4175   ; 0xE000 partida de verdad (1) o demo (0)
	call 00041h		;4178   ; BIOS DISSCR - Inhibits the screen display
	call borra_todo		;417b   ; borra_todo: Pantalla apagada y a cero 0xE018-0xE067 y 0xC000-0xCFFF
	call silencio		;417e   ; silencio: Calla todo
	ld a,006h		;4181   ; los cuatro juegos de graficos del titulo
	call graficos_a_0		;4183   ; graficos_a_0: Descomprime el banco A
	ld a,004h		;4186   ; del banco 0x04
	call graficos_a_40		;4188   ; graficos_a_40: Igual, a partir de la Y 0x40
	ld a,005h		;418b   ; del banco 0x05
	call graficos_a_80		;418d   ; graficos_a_80: Igual, a partir de la Y 0x80
	ld a,016h		;4190   ; del banco 0x16
	call graficos_a_c0		;4192   ; graficos_a_c0: Igual, a partir de la Y 0xC0
	call fuente		;4195   ; fuente: Desempaqueta la fuente del banco 6
	call borra_puntuacion		;4198   ; borra_puntuacion: 0xE200-0xE20B a cero
	call borra_vram		;419b   ; borra_vram: Las paginas 0 y 1 de la VRAM
	xor a			;419e
	call pon_paleta		;419f   ; pon_paleta: Paleta A de la tabla de b0
	ld a,010h		;41a2   ; banco 0x10 en 0x6000: su primera palabra es el dibujo del titulo
	ld (0e01ch),a		;41a4   ; 0xE01C banco puesto en 0x6000
	ld (06800h),a		;41a7   ; mapper: ventana 0x6000
	xor a			;41aa
	ld (0e62ch),a		;41ab
	ld hl,06000h		;41ae
	ld e,(hl)			;41b1
	inc hl			;41b2
	ld d,(hl)			;41b3
	call 091bah		;41b4   ; b02 dibuja_guion: Dibuja un guion de piezas
	ld a,0c0h		;41b7   ; 0xE032 = 0xC0: atributo de las letras
	ld (0e032h),a		;41b9   ; 0xE032 Y de las letras en la pagina 3
	call orden_letras		;41bc   ; orden_letras: Copia en 0xE650 la orden de b0
	ld hl,00287h		;41bf   ; "1P MODE" y "2P MODE"
	ld de,05995h		;41c2   ; el texto
	call texto		;41c5   ; texto: Las letras de DE en la casilla HL, seguidas, hasta 0xFF
	ld hl,002c7h		;41c8   ; en la casilla 0x02C7
	ld de,0599dh		;41cb   ; el texto
	call texto		;41ce   ; texto: Las letras de DE en la casilla HL, seguidas, hasta 0xFF
	ld iy,0e700h		;41d1   ; 0xE700: el objeto del cursor (tipo 5)
	ld (iy+003h),005h		;41d5
	call carga_sprites		;41d9   ; carga_sprites: Los patrones de sprites de la fase
	call borra_objetos		;41dc   ; borra_objetos: A cero 0xE740-0xE8FF y 0xCC00-0xCFFF, y los 32 sprites de 0xE700 fuera
	call prepara_sprites		;41df   ; prepara_sprites: Los 32 objetos de 0xE700
	ld iy,0e680h		;41e2   ; 0xE680: la flecha del cursor, Y = 0x9B (1P)
	ld (iy+000h),09bh		;41e6
	ld (iy+001h),025h		;41ea
	ld (iy+002h),044h		;41ee
	call manda_sprites		;41f2   ; manda_sprites: Los atributos de 0xE680 a la VRAM 0xFA00
	call 00044h		;41f5   ; BIOS ENASCR - Displays the screen
	xor a			;41f8   ; 1P por defecto (0xE009 = 0)
	ld (0e009h),a		;41f9   ; 0xE009 modo: 0 = 1P, 1 = 2P
	xor a			;41fc
	ld (0e640h),a		;41fd   ; 0xE640 contador de cuadros 0
	ld (0e600h),a		;4200   ; 0xE600 J1 boton A (pulsado ahora)
	call silencio		;4203   ; silencio: Calla todo
	ld a,001h		;4206   ; la musica 1, la del titulo
	call pide_musica		;4208   ; pide_musica: Musica A
titulo_espera:		; Espera: fin de la musica -> demo; boton -> partida; arriba/abajo mueven la flecha
	ld a,(0ec02h)		;420b   ; 0xEC02/0xEC03: la musica sigue sonando? si acaba, a la demo con 0xE000 = 0
	ld b,a			;420e
	ld a,(0ec03h)		;420f   ; 0xEC03 musica sonando
	or b			;4212
	jr z,empieza		;4213
	ld a,(0e600h)		;4215   ; boton pulsado (0xE600): partida
	and a			;4218
	jr nz,L_4249		;4219
	ld a,(0e619h)		;421b   ; 0xE619: la palanca (1 arriba, 5 abajo)
	cp 001h		;421e
	jr z,L_4235		;4220
	cp 005h		;4222
	jr nz,titulo_espera		;4224
	ld a,(iy+000h)		;4226
	cp 09bh		;4229
	jr nz,titulo_espera		;422b
	ld (iy+000h),0abh		;422d   ; flecha abajo: 2P MODE
	ld a,001h		;4231
	jr L_4241		;4233
L_4235:
	ld a,(iy+000h)		;4235
	cp 0abh		;4238
	jr nz,titulo_espera		;423a
	ld (iy+000h),09bh		;423c   ; flecha arriba: 1P MODE
	xor a			;4240
L_4241:
	ld (0e009h),a		;4241   ; 0xE009 = modo (0 = 1P, 1 = 2P)
	call manda_sprites		;4244   ; manda_sprites: Los atributos de 0xE680 a la VRAM 0xFA00
	jr titulo_espera		;4247
L_4249:
	xor a			;4249
	ld (0e600h),a		;424a   ; 0xE600 J1 boton A (pulsado ahora)
	ld a,001h		;424d
	ld (0e000h),a		;424f   ; 0xE000 = 1: partida de verdad

; ----------------------------------------------------------------------
; ===== Empieza la partida (o la demo) =====
; ----------------------------------------------------------------------
empieza:		; Borra el estado de la partida (0xE010-0xE08F, 0xE100-0xE1FF) y prepara la fase
	call 00041h		;4252   ; BIOS DISSCR - Inhibits the screen display
	call borra_vram		;4255   ; borra_vram: Las paginas 0 y 1 de la VRAM
	call silencio		;4258   ; silencio: Calla todo
	ld hl,0e010h		;425b   ; 0xE010 fase (0-0x33)
	ld b,080h		;425e
L_4260:
	ld (hl),000h		;4260
	inc hl			;4262
	djnz L_4260		;4263
	ld hl,0e100h		;4265
	ld b,000h		;4268
L_426A:
	ld (hl),000h		;426a
	inc hl			;426c
	djnz L_426A		;426d
	ld a,(0e000h)		;426f   ; partida: 2 vidas de reserva y b02:9928 carga la partida guardada; demo: b0:5E74 elige cual
	and a			;4272
	jr z,L_427F		;4273
	ld a,002h		;4275
	ld (0e011h),a		;4277   ; 0xE011 vidas de reserva (BCD)
	call 09928h		;427a   ; b02 carga_partida: Si la SRAM tiene la firma, copia 26 bytes de 0x5610 y los reparte
	jr fase		;427d
L_427F:
	call elige_demo		;427f   ; elige_demo: En la demo
fase:		; Una fase: pantalla, jugadores y reloj
	ld ix,0e700h		;4282   ; 0xE700 objetos-sprite (32 x 16 bytes)
	call 00041h		;4286   ; BIOS DISSCR - Inhibits the screen display
L_4289:
	call borra_objetos		;4289   ; b0:51BB, b0:58A8 (silencio), b0:59AF (el marcador)
	call silencio		;428c   ; silencio: Calla todo
	call marcador		;428f   ; marcador: La parte de arriba
	ld (ix+00ah),080h		;4292   ; el jugador 1 (0xE700): X = 0x80, Y = 0x78, tipo 0x0B, dibujo 0x6C
	ld (ix+00bh),078h		;4296   ; +0x0B X
	ld (ix+003h),00bh		;429a   ; +0x03 color
	ld (ix+013h),06ch		;429e   ; +0x13 color del segundo
	ld a,(0e009h)		;42a2   ; en 2P, el jugador 2 (0xE720) al lado: X = 0x90, dibujo 0x67
	and a			;42a5
	jr z,L_42C4		;42a6
	push ix		;42a8   ; guarda IX
	ld ix,0e720h		;42aa   ; 0xE720 jugador 2
	ld (ix+00ah),090h		;42ae   ; +0x0A Y de los pies
	ld (ix+00bh),078h		;42b2   ; +0x0B X
	ld (ix+003h),00bh		;42b6   ; +0x03 color
	ld (ix+013h),067h		;42ba   ; +0x13 color del segundo
	ld (ix+01fh),001h		;42be   ; +0x1F es el jugador 2
	pop ix		;42c2
L_42C4:
	ld a,01eh		;42c4   ; R#6: patrones de sprites
	call pon_r6		;42c6   ; pon_r6: R#6
	call tanda_de_musica		;42c9   ; tanda_de_musica: La tanda de musica de la fase
	call carga_sprites		;42cc   ; carga_sprites: Los patrones de sprites de la fase
	call 093a1h		;42cf   ; b02 prepara_tablero: Borra el estado del tablero, pone la fila de suelo
	ld a,(0e005h)		;42d2   ; el reloj (0xE231, BCD): demo 0x10, contrarreloj 0x40, si 0xE013 0x20, si no 0x99
	and a			;42d5
	jr nz,L_42EB		;42d6
	ld a,(0e019h)		;42d8   ; 0xE019 fase de bonificacion (contrarreloj)
	and a			;42db
	jr nz,L_42F7		;42dc
	ld a,(0e013h)		;42de   ; 0xE013 segunda vuelta
	and a			;42e1
	jr z,L_42EF		;42e2
	ld a,020h		;42e4
	ld (0e231h),a		;42e6   ; 0xE231 reloj (BCD)
	jr L_42FD		;42e9
L_42EB:
	ld a,010h		;42eb
	jr L_42F9		;42ed
L_42EF:
	ld a,099h		;42ef
	ld (0e231h),a		;42f1   ; 0xE231 reloj (BCD)
	xor a			;42f4
	jr L_42FD		;42f5
L_42F7:
	ld a,040h		;42f7
L_42F9:
	ld (0e231h),a		;42f9   ; 0xE231 reloj (BCD)
	inc a			;42fc
L_42FD:
	ld (0e233h),a		;42fd   ; 0xE233 reloj dibujado (BCD)
	ld a,r		;4300   ; R al azar: 0xE243 = 0x28-0x47
	and 01fh		;4302
	add a,028h		;4304
	ld (0e243h),a		;4306   ; 0xE243 segundos para la cosa siguiente (al azar)
	xor a			;4309   ; borra los contadores del reloj y todas las pulsaciones (0xE600-0xE647)
	ld (0e230h),a		;430a   ; 0xE230 cuadros del segundo
	ld (0e232h),a		;430d   ; 0xE232 cuarto del dibujo del reloj
	ld (0e602h),a		;4310   ; 0xE602 J1 boton B (pulsado ahora)
	ld (0e600h),a		;4313   ; 0xE600 J1 boton A (pulsado ahora)
	ld (0e604h),a		;4316   ; 0xE604 J2 boton A (pulsado ahora)
	ld (0e606h),a		;4319   ; 0xE606 J2 boton B (pulsado ahora)
	ld (0e60ah),a		;431c   ; 0xE60A demo: corta (boton A)
	ld (0e618h),a		;431f   ; 0xE618 palanca del jugador que se mueve
	ld (0e640h),a		;4322   ; 0xE640 contador de cuadros 0
	ld (0e641h),a		;4325   ; 0xE641 contador de cuadros 1
	ld (0e647h),a		;4328   ; 0xE647 contador de cuadros 7 (el bucle)
	ld (0e604h),a		;432b   ; 0xE604 J2 boton A (pulsado ahora)
	ld (0e606h),a		;432e   ; 0xE606 J2 boton B (pulsado ahora)
	ld (0e610h),a		;4331   ; 0xE610 F2 (pulsado ahora)
	ld (0e615h),a		;4334   ; 0xE615 F1: rendirse (pulsado ahora)
	ld (0e614h),a		;4337   ; 0xE614 en pausa
	ld (0e612h),a		;433a   ; 0xE612 STOP, la pausa (pulsado ahora)
	call 0a070h		;433d   ; b03:A070 prepara el tablero de la fase
	call 08440h		;4340   ; b02:8440: el jugador 1 (IX = 0xE700); en 2P tambien el 2 (0xE720)
	ld a,(0e009h)		;4343   ; 0xE009 modo: 0 = 1P, 1 = 2P
	and a			;4346
	jr z,L_4354		;4347
	push ix		;4349   ; guarda IX
	ld ix,0e720h		;434b   ; 0xE720 jugador 2
	call 08440h		;434f   ; b02 jugador: Un cuadro del jugador IX
	pop ix		;4352
L_4354:
	call prepara_sprites		;4354   ; sprites y marcador
	call manda_sprites		;4357   ; manda_sprites: Los atributos de 0xE680 a la VRAM 0xFA00
	call cifras_puntuacion		;435a   ; cifras_puntuacion: Las 8 cifras de 0xE208-0xE20B en 0xE200
	ld a,(0e019h)		;435d   ; la paleta de la fase: contrarreloj 7, fase 0x32 la 7, 0xE234 la 2; si no 2 + fase/10 (8 + fase/10 con 0xE013)
	and a			;4360
	jr z,L_4367		;4361
	ld a,007h		;4363
	jr L_4397		;4365
L_4367:
	ld a,(0e010h)		;4367   ; 0xE010 fase (0-0x33)
	cp 032h		;436a
	jr nz,L_4372		;436c
	ld a,007h		;436e
	jr L_4397		;4370
L_4372:
	ld b,a			;4372
	ld a,(0e234h)		;4373   ; 0xE234 fase especial
	and a			;4376
	ld a,b			;4377
	jr z,L_437E		;4378
	ld a,002h		;437a
	jr L_4397		;437c
L_437E:
	ld b,000h		;437e
paleta_por_decenas:		; Fase / 10 en B (resta de 10 en 10)
	sub 00ah		;4380
	jr c,L_4387		;4382
	inc b			;4384
	jr paleta_por_decenas		;4385
L_4387:
	ld a,(0e013h)		;4387   ; 0xE013 segunda vuelta
	and a			;438a
	jr z,L_4392		;438b
	ld a,b			;438d
	add a,008h		;438e
	jr L_4397		;4390
L_4392:
	ld a,b			;4392
	add a,002h		;4393
	jr L_4397		;4395
L_4397:
	call pon_paleta		;4397   ; pon_paleta: Paleta A de la tabla de b0
	ld a,(0e010h)		;439a   ; las fases 10, 20, 30, 40, 50 (0x09, 0x13, 0x1D, 0x27, 0x31) cambian cuatro colores; la 0x33 la paleta 0x0D
	cp 009h		;439d
	jr z,L_43B7		;439f
	cp 013h		;43a1
	jr z,L_43BC		;43a3
	cp 01dh		;43a5
	jr z,L_43C1		;43a7
	cp 027h		;43a9
	jr z,L_43C6		;43ab
	cp 031h		;43ad
	jr z,L_43CB		;43af
	cp 033h		;43b1
	jr z,L_43D0		;43b3
	jr $+118		;43b5
L_43B7:
	ld hl,043fbh		;43b7
	jr colores_de_fase		;43ba
L_43BC:
	ld hl,043ffh		;43bc
	jr colores_de_fase		;43bf
L_43C1:
	ld hl,04403h		;43c1
	jr colores_de_fase		;43c4
L_43C6:
	ld hl,04407h		;43c6
	jr colores_de_fase		;43c9
L_43CB:
	ld hl,0440bh		;43cb
	jr colores_de_fase		;43ce
L_43D0:
	ld a,00dh		;43d0   ; paleta 0x0D
	call pon_paleta		;43d2   ; pon_paleta: Paleta A de la tabla de b0
	jp fase_en_marcha		;43d5   ; fase_en_marcha: Enciende la pantalla y entra en el bucle del cuadro
colores_de_fase:		; Pone dos parejas de colores (0xE66C, 0xE670) de la tabla HL y la tanda de 0x4413 en 0xE662
	ld a,(hl)			;43d8
	ld (0e66ch),a		;43d9   ; primer color de la pareja 1: rojo * 16 + azul
	inc hl			;43dc
	ld a,(hl)			;43dd
	ld (0e66dh),a		;43de   ; y su verde
	inc hl			;43e1
	ld a,(hl)			;43e2
	ld (0e670h),a		;43e3   ; la pareja 2: rojo y azul
	inc hl			;43e6
	ld a,(hl)			;43e7
	ld (0e671h),a		;43e8   ; y verde
	ld hl,04413h		;43eb   ; la tanda comun de b0:4413: ocho bytes a 0xE662
	ld de,0e662h		;43ee
	ld bc,00008h		;43f1
	ldir		;43f4
	call manda_paleta		;43f6   ; manda_paleta: Los 16 colores de 0xE660 al VDP
	jr $+50		;43f9

; ----------------------------------------------------------------------
; DATOS colores_decenas: Cuatro bytes de color (dos parejas RB, G) para las
;   fases 10, 20, 30, 40 y 50
;   0x43fb..0x4413  (24 bytes)
DATA_colores_decenas:
	defb 073h,003h,073h,005h,062h,003h,037h,002h,060h,003h,074h,004h,023h,005h,070h,000h	; 43fb  s.s.b.7.`.t.#.p.
	defb 073h,003h,073h,005h,073h,005h,036h,003h	; 440b  s.s.s.6.

; ----------------------------------------------------------------------
; DATOS colores_comunes: Ocho bytes de paleta que esas fases copian en 0xE662
;   0x4413..0x441b  (8 bytes)
DATA_colores_comunes:
	defb 054h,005h,043h,004h,032h,003h,021h,002h	; 4413  T.C.2.!.

; ----------------------------------------------------------------------
; DATOS demos: Las cuatro demos: fase, modo (0/1 = 1P/2P) y puntero a las
;   pulsaciones de la demo del banco 0x10
;   0x441b..0x442b  (16 bytes)
DATA_demos:
	defb 000h	; 441b
	defb 000h	; 441c
	defw 07800h	; 441d
	defw 0000eh	; 441f
	defw 07a00h	; 4421
	defw 00017h	; 4423
	defw 07c00h	; 4425
	defw 00025h	; 4427
	defw 07e00h	; 4429

; ======================================================================
; CODIGO 0x442b..0x4c36  (2059 bytes)
; ======================================================================


fase_en_marcha:		; Enciende la pantalla y entra en el bucle del cuadro
	call 00044h		;442b   ; BIOS ENASCR - Displays the screen
	ld a,(0e019h)		;442e   ; contrarreloj: 0xE239 = 2, la animacion de entrada
	and a			;4431
	jr z,L_4440		;4432
	ld a,002h		;4434
	ld (0e239h),a		;4436   ; 0xE239 fundido de la paleta (1 apaga, 2/3 enciende)
	xor a			;4439
	ld (0e23bh),a		;443a   ; 0xE23B cuadros del paso del fundido
	ld (0e23ah),a		;443d   ; 0xE23A pasos del fundido
L_4440:
	ld a,001h		;4440   ; 0xE017 = 1: la interrupcion ya mueve la partida
	ld (0e017h),a		;4442   ; 0xE017 la interrupcion mueve la partida
	ld a,(0e000h)		;4445   ; en la demo 0xE006 = 1: se leen las pulsaciones de la demo
	and a			;4448
	jr nz,bucle_cuadro		;4449
	inc a			;444b
	ld (0e006h),a		;444c   ; 0xE006 la demo ya lee sus pulsaciones
bucle_cuadro:		; Bucle principal: espera al cuadro (0xE647), pausa, jugadores, tablero y reloj
	ld a,(0e647h)		;444f   ; 0xE647 lo pone a 1 la interrupcion
	cp 001h		;4452
	jr c,bucle_cuadro		;4454
	xor a			;4456
	ld (0e647h),a		;4457   ; 0xE647 contador de cuadros 7 (el bucle)
	ld a,(0e612h)		;445a   ; 0xE612: tecla de pausa (STOP); en la demo no vale
	and a			;445d
	jp z,L_44AE		;445e
	ld b,a			;4461
	xor a			;4462
	ld (0e612h),a		;4463   ; 0xE612 STOP, la pausa (pulsado ahora)
	ld a,(0e000h)		;4466   ; 0xE000 partida de verdad (1) o demo (0)
	and a			;4469
	jr z,L_44AE		;446a
	ld a,(0e614h)		;446c   ; 0xE614 conmuta la pausa
	cpl			;446f
	ld (0e614h),a		;4470   ; 0xE614 en pausa
	and a			;4473
	jr z,L_449A		;4474
	ld a,(0e61bh)		;4476   ; no se pausa si ya se ha acabado la fase o la partida
	and a			;4479
	jp nz,L_4510		;447a
	ld a,(0e61ch)		;447d   ; 0xE61C fase superada
	and a			;4480
	jp nz,L_4510		;4481
	ld a,(0e234h)		;4484   ; 0xE234 fase especial
	and a			;4487
	jr nz,L_44AA		;4488
	ld b,004h		;448a   ; al pausar en una fase normal: cuatro pasos del recuento y b02:99C0 (A = 0xFF)
L_448C:
	push bc			;448c
	call reloj_paso		;448d   ; reloj_paso: Un paso del dibujo del reloj
	pop bc			;4490
	djnz L_448C		;4491
	ld a,0ffh		;4493
	call 099c0h		;4495   ; b02 pausa_pantalla: La pausa
	jr L_44AE		;4498
L_449A:
	call 09c3ah		;449a   ; al quitar la pausa: b02:9C3A y pulsaciones borradas
	xor a			;449d
	ld (0e600h),a		;449e   ; 0xE600 J1 boton A (pulsado ahora)
	ld (0e602h),a		;44a1   ; 0xE602 J1 boton B (pulsado ahora)
	ld (0e604h),a		;44a4   ; 0xE604 J2 boton A (pulsado ahora)
	ld (0e606h),a		;44a7   ; 0xE606 J2 boton B (pulsado ahora)
L_44AA:
	xor a			;44aa
	ld (0e614h),a		;44ab   ; 0xE614 en pausa
L_44AE:
	ld a,(0e614h)		;44ae   ; en pausa: b02:9E6A (el letrero) y nada mas
	and a			;44b1
	jr z,L_44BA		;44b2
	call 09e6ah		;44b4   ; b02 pausa_cuadro: Cada 16 cuadros
	jp L_4510		;44b7
L_44BA:
	call 095ebh		;44ba   ; b02:95EB y el jugador 1 con lo pulsado en este cuadro (0xE60C-0xE60F, 0xE618 la palanca)
	ld a,(0e619h)		;44bd   ; 0xE619 palanca del jugador 1
	ld (0e618h),a		;44c0   ; 0xE618 palanca del jugador que se mueve
	ld hl,(0e600h)		;44c3   ; 0xE600 J1 boton A (pulsado ahora)
	ld de,(0e602h)		;44c6   ; 0xE602 J1 boton B (pulsado ahora)
	xor a			;44ca
	ld (0e600h),a		;44cb   ; 0xE600 J1 boton A (pulsado ahora)
	ld (0e602h),a		;44ce   ; 0xE602 J1 boton B (pulsado ahora)
	ld (0e60ch),hl		;44d1   ; 0xE60C botones del jugador que se mueve (A)
	ld (0e60eh),de		;44d4   ; 0xE60E botones del jugador que se mueve (B)
	call 08440h		;44d8   ; b02 jugador: Un cuadro del jugador IX
	ld a,(0e009h)		;44db   ; en 2P el jugador 2 con lo suyo (0xE604-0xE607, 0xE61D)
	and a			;44de
	jr z,L_4507		;44df
	push ix		;44e1   ; guarda IX
	ld ix,0e720h		;44e3   ; 0xE720 jugador 2
	ld a,(0e61dh)		;44e7   ; 0xE61D palanca del jugador 2
	ld (0e618h),a		;44ea   ; 0xE618 palanca del jugador que se mueve
	ld hl,(0e604h)		;44ed   ; 0xE604 J2 boton A (pulsado ahora)
	ld de,(0e606h)		;44f0   ; 0xE606 J2 boton B (pulsado ahora)
	xor a			;44f4
	ld (0e604h),a		;44f5   ; 0xE604 J2 boton A (pulsado ahora)
	ld (0e606h),a		;44f8   ; 0xE606 J2 boton B (pulsado ahora)
	ld (0e60ch),hl		;44fb   ; 0xE60C botones del jugador que se mueve (A)
	ld (0e60eh),de		;44fe   ; 0xE60E botones del jugador que se mueve (B)
	call 08440h		;4502   ; b02 jugador: Un cuadro del jugador IX
	pop ix		;4505
L_4507:
	call 0a070h		;4507   ; el tablero (b03:A070), el reloj (b0:5BA8) y su letrero (b0:5B09)
	call reloj		;450a   ; reloj: Un segundo
	call reloj_letrero		;450d   ; reloj_letrero: Redibuja el reloj si ha cambiado
L_4510:
	ld a,(0e61ch)		;4510   ; 0xE61C: fase superada; 0xE61B: se acabo la partida o el tiempo
	and a			;4513
	jp nz,fase_superada		;4514   ; fase_superada: Fase superada
	ld a,(0e61bh)		;4517   ; 0xE61B vida perdida o tiempo acabado
	and a			;451a
	jp nz,fin_de_vida		;451b   ; fin_de_vida: Se acabo el tiempo o el jugador cayo
	ld a,(0e610h)		;451e   ; F2 (0xE610): la propia interrupcion la borra en b0:55FF antes de que este bucle la mire (medido: con F2 solo corren b0:5638-5642 y b0:5605); y si llegara, b0:4541 vuelve a b0:4525. F2 no hace nada
	and a			;4521
	jp nz,L_4541		;4522
L_4525:
	ld a,(0e000h)		;4525   ; en la demo, una pulsacion (0xE60A) la corta y vuelve al titulo (b0:4BC4)
	and a			;4528
	jp nz,bucle_cuadro		;4529   ; bucle_cuadro: Bucle principal
	ld a,(0e60ah)		;452c   ; 0xE60A demo: corta (boton A)
	and a			;452f
	jp z,bucle_cuadro		;4530   ; bucle_cuadro: Bucle principal
	xor a			;4533
	ld (0e60ah),a		;4534   ; 0xE60A demo: corta (boton A)
	jp prepara_fase		;4537   ; prepara_fase: Limpia lo de la fase anterior y elige
huerfano_pausa:		; Codigo sin llamar (ni call, ni jp, ni puntero en la ROM; no corre en la cobertura): borra 0xE612 y sigue en b0:4525. Esta justo delante de b0:4541, el destino de F2
	xor a			;453a
	ld (0e612h),a		;453b   ; 0xE612 STOP, la pausa (pulsado ahora)
	jp L_4525		;453e
L_4541:
	jp L_4525		;4541   ; el destino de F2: un salto de vuelta al bucle (resto de una tecla de pruebas desactivada)
musica_de_fase:		; Pone la musica que toca (b0:587F): la de la fase, la de contrarreloj o la de la fase extra
	ld a,(0e61ch)		;4544   ; nada si la fase ya se ha acabado
	and a			;4547
	ret nz			;4548
	ld a,(0e61bh)		;4549   ; 0xE61B vida perdida o tiempo acabado
	and a			;454c
	ret nz			;454d
	ld a,(0e234h)		;454e   ; 0xE234 fase especial
	and a			;4551
	jr nz,L_4561		;4552
	ld a,(0e019h)		;4554   ; 0xE019 fase de bonificacion (contrarreloj)
	and a			;4557
	jr nz,L_4580		;4558
L_455A:
	ld a,(0e012h)		;455a   ; normal: musica 0xE012 + 2 (la de la tanda de fases)
	add a,002h		;455d
	jr L_4582		;455f
L_4561:
	cp 006h		;4561   ; 0xE234 (fase especial): 8 hasta la 6, 0x0B de la 7 en adelante; en la 6, 9 o 0x0C segun 0xE240
	jr z,L_4571		;4563
	cp 007h		;4565
	jr nc,L_456D		;4567
	ld a,008h		;4569
	jr L_4582		;456b
L_456D:
	ld a,00bh		;456d
	jr L_4582		;456f
L_4571:
	ld a,(0e240h)		;4571
	cp 009h		;4574
	jr nc,L_457C		;4576
	ld a,009h		;4578
	jr L_4582		;457a
L_457C:
	ld a,00ch		;457c
	jr L_4582		;457e
L_4580:
	ld a,007h		;4580   ; contrarreloj: la 7
L_4582:
	jp pide_musica		;4582   ; pide_musica: Musica A
fin_de_vida:		; Se acabo el tiempo o el jugador cayo: animacion, una vida menos o fin de la partida
	ld a,001h		;4585
	ld (0e017h),a		;4587   ; 0xE017 la interrupcion mueve la partida
	ld a,(0e614h)		;458a   ; en pausa no
	and a			;458d
	jr z,L_4594		;458e
	ld a,001h		;4590
	jr L_45A5		;4592
L_4594:
	ld a,(0e003h)		;4594   ; 0xE003 (BS al arrancar) fuera de la demo: vidas infinitas, se sigue jugando
	and a			;4597
	jr z,L_45AB		;4598
	ld a,(0e005h)		;459a   ; 0xE005 la demo esta en marcha
	and a			;459d
	jr nz,L_45AB		;459e
	xor a			;45a0
	ld (0e61bh),a		;45a1   ; 0xE61B vida perdida o tiempo acabado
	inc a			;45a4
L_45A5:
	ld (0e017h),a		;45a5   ; 0xE017 la interrupcion mueve la partida
	jp L_4525		;45a8
L_45AB:
	call silencio		;45ab   ; silencio y cuatro pasos del recuento
	ld b,004h		;45ae
L_45B0:
	push bc			;45b0
	call reloj_paso		;45b1   ; reloj_paso: Un paso del dibujo del reloj
	pop bc			;45b4
	djnz L_45B0		;45b5
	call 08440h		;45b7   ; b02 jugador: Un cuadro del jugador IX
	ld a,(0e009h)		;45ba   ; 0xE009 modo: 0 = 1P, 1 = 2P
	and a			;45bd
	jr z,L_45CB		;45be
	push ix		;45c0   ; guarda IX
	ld ix,0e720h		;45c2   ; 0xE720 jugador 2
	call 08440h		;45c6   ; b02 jugador: Un cuadro del jugador IX
	pop ix		;45c9
L_45CB:
	xor a			;45cb   ; 0xE640: contador de la animacion de la caida
	ld (iy+005h),a		;45cc
	ld (0e640h),a		;45cf   ; 0xE640 contador de cuadros 0
	ld a,01dh		;45d2   ; R#6 = 0x1D
	call pon_r6		;45d4   ; pon_r6: R#6
	ld a,00ah		;45d7   ; la musica 0x0A
	call pide_musica		;45d9   ; pide_musica: Musica A
caida:		; El jugador parpadea (dibujos 0x00/0x04 y 0x30/0x34 cada 4 cuadros), luego 0x08/0x0C, hasta 0xB0
	ld a,001h		;45dc
	ld (0e017h),a		;45de   ; 0xE017 la interrupcion mueve la partida
	ld a,(0e640h)		;45e1   ; 0xE640 contador de cuadros 0
	cp 0b0h		;45e4
	jr nc,tras_caida		;45e6
	cp 080h		;45e8
	jr nc,L_4620		;45ea
	and 004h		;45ec
	jr z,L_4608		;45ee
	ld (ix+002h),000h		;45f0   ; +0x02 dibujo
	ld (ix+012h),004h		;45f4   ; +0x12 dibujo del segundo
	ld a,(0e009h)		;45f8   ; 0xE009 modo: 0 = 1P, 1 = 2P
	and a			;45fb
	jr z,L_461E		;45fc
	ld (ix+022h),000h		;45fe   ; +0x22 jugador 2: dibujo
	ld (ix+032h),004h		;4602   ; +0x32 jugador 2: dibujo del segundo
	jr L_461E		;4606
L_4608:
	ld (ix+002h),030h		;4608   ; +0x02 dibujo
	ld (ix+012h),034h		;460c   ; +0x12 dibujo del segundo
	ld a,(0e009h)		;4610   ; 0xE009 modo: 0 = 1P, 1 = 2P
	and a			;4613
	jr z,L_461E		;4614
	ld (ix+022h),030h		;4616   ; +0x22 jugador 2: dibujo
	ld (ix+032h),034h		;461a   ; +0x32 jugador 2: dibujo del segundo
L_461E:
	jr caida		;461e
L_4620:
	ld (ix+002h),008h		;4620   ; +0x02 dibujo
	ld (ix+012h),00ch		;4624   ; +0x12 dibujo del segundo
	ld a,(0e009h)		;4628   ; 0xE009 modo: 0 = 1P, 1 = 2P
	and a			;462b
	jr z,L_461E		;462c
	ld (ix+022h),008h		;462e   ; +0x22 jugador 2: dibujo
	ld (ix+032h),00ch		;4632   ; +0x32 jugador 2: dibujo del segundo
	jr L_461E		;4636
tras_caida:		; Limpia lo de la vida y decide: contrarreloj acaba, vida de reserva o GAME OVER
	call espera_musica		;4638   ; espera_musica: Espera a que acabe la musica
	xor a			;463b
	ld (ix+006h),a		;463c   ; +0x06 salto (0 no, 1 sube, 2 baja)
	ld (ix+009h),a		;463f   ; +0x09 en el aire
	ld (ix+026h),a		;4642   ; +0x26 jugador 2: +6
	ld (ix+029h),a		;4645
	ld (0e062h),a		;4648
	ld (0e063h),a		;464b
	ld (0e078h),a		;464e   ; 0xE078 R#23: scroll vertical
	ld (0e079h),a		;4651   ; 0xE079 scroll: lineas (palabra)
	ld (0e07ah),a		;4654
	ld (0e07bh),a		;4657   ; 0xE07B scroll: fila de casillas de arriba
	ld (0e648h),a		;465a   ; 0xE648 J1: objeto en la mano
	ld (0e649h),a		;465d   ; 0xE649 J1: usos que le quedan
	ld (0e64ah),a		;4660   ; 0xE64A J2: objeto en la mano
	ld (0e64bh),a		;4663   ; 0xE64B J2: usos que le quedan
	ld (0e025h),a		;4666   ; 0xE025 traje de los jugadores (0-2)
	ld (0e017h),a		;4669   ; 0xE017 la interrupcion mueve la partida
	call 00041h		;466c   ; BIOS DISSCR - Inhibits the screen display | pantalla apagada, tablero, marcador y sprites de nuevo
	call pon_r23		;466f   ; pon_r23: R#23
	call silencio		;4672   ; silencio: Calla todo
	call quita_sprites		;4675   ; quita_sprites: Los 8 sprites de 0xE700 fuera
	call borra_e900		;4678   ; borra_e900: Los 16 objetos de 0xE900 a cero
	call prepara_sprites		;467b   ; prepara_sprites: Los 32 objetos de 0xE700
	call manda_sprites		;467e   ; manda_sprites: Los atributos de 0xE680 a la VRAM 0xFA00
	call borra_vram		;4681   ; borra_vram: Las paginas 0 y 1 de la VRAM
	ld a,(0e234h)		;4684   ; en la fase especial a dos, se cambia de jugador (0xE235 = 1 - 0xE235)
	and a			;4687
	jr z,L_4699		;4688
	ld a,(0e009h)		;468a   ; 0xE009 modo: 0 = 1P, 1 = 2P
	and a			;468d
	jr z,L_4699		;468e
	ld a,(0e235h)		;4690   ; 0xE235 turno en la fase especial
	neg		;4693
	inc a			;4695
	ld (0e235h),a		;4696   ; 0xE235 turno en la fase especial
L_4699:
	ld a,(0e019h)		;4699   ; contrarreloj (0xE019): se vuelve al titulo con 0xE23F = 1
	and a			;469c
	jr z,L_46B0		;469d
	xor a			;469f
	ld (0e019h),a		;46a0   ; 0xE019 fase de bonificacion (contrarreloj)
	ld (0e61bh),a		;46a3   ; 0xE61B vida perdida o tiempo acabado
	ld (0e615h),a		;46a6   ; 0xE615 F1: rendirse (pulsado ahora)
	inc a			;46a9
	ld (0e23fh),a		;46aa
	jp prepara_fase		;46ad   ; prepara_fase: Limpia lo de la fase anterior y elige
L_46B0:
	ld a,(0e011h)		;46b0   ; 0xE011: vidas de reserva; si queda alguna, se repite la fase
	and a			;46b3
	jp z,L_46C5		;46b4
	dec a			;46b7
	ld (0e011h),a		;46b8   ; 0xE011 vidas de reserva (BCD)
	xor a			;46bb
	ld (0e61bh),a		;46bc   ; 0xE61B vida perdida o tiempo acabado
	ld (0e615h),a		;46bf   ; 0xE615 F1: rendirse (pulsado ahora)
	jp L_4289		;46c2
L_46C5:
	ld a,(0e000h)		;46c5   ; sin vidas: en la demo, al titulo; en partida, GAME OVER y la puntuacion
	and a			;46c8
	jp z,al_titulo		;46c9   ; al_titulo: Pantalla apagada, sprites fuera y vuelta al titulo
game_over:		; Pantalla de GAME OVER con la puntuacion y la eleccion de CONTINUE / END
	ld a,0c0h		;46cc
	ld (0e032h),a		;46ce   ; 0xE032 Y de las letras en la pagina 3
	call orden_letras		;46d1   ; orden_letras: Copia en 0xE650 la orden de b0
	ld hl,0016ah		;46d4   ; letreros de b0:584C y b0:4C79 y la puntuacion (0xE200, 8 cifras)
	ld de,0584ch		;46d7   ; el texto
	call texto		;46da   ; texto: Las letras de DE en la casilla HL, seguidas, hasta 0xFF
	ld hl,001c8h		;46dd   ; en la casilla 0x01C8
	ld de,04c79h		;46e0   ; el texto
	call texto		;46e3   ; texto: Las letras de DE en la casilla HL, seguidas, hasta 0xFF
	ld hl,001ceh		;46e6   ; en la casilla 0x01CE
	ld de,0e200h		;46e9   ; 0xE200 puntuacion en cifras (8)
	ld b,008h		;46ec
L_46EE:
	ld a,(de)			;46ee
	call letra		;46ef   ; letra: La letra A en la casilla HL
	inc hl			;46f2
	inc de			;46f3
	djnz L_46EE		;46f4
	ld hl,00228h		;46f6   ; los dos letreros de la eleccion (b0:5822 y b0:5831)
	ld de,05822h		;46f9   ; el texto
	call texto		;46fc   ; texto: Las letras de DE en la casilla HL, seguidas, hasta 0xFF
	ld hl,00288h		;46ff   ; en la casilla 0x0288
	ld de,05831h		;4702   ; el texto
	call texto		;4705   ; texto: Las letras de DE en la casilla HL, seguidas, hasta 0xFF
	xor a			;4708
	ld (0e640h),a		;4709   ; 0xE640 contador de cuadros 0
	ld (0e600h),a		;470c   ; 0xE600 J1 boton A (pulsado ahora)
	ld (0e602h),a		;470f   ; 0xE602 J1 boton B (pulsado ahora)
	ld (0e604h),a		;4712   ; 0xE604 J2 boton A (pulsado ahora)
	ld (0e606h),a		;4715   ; 0xE606 J2 boton B (pulsado ahora)
	ld (0e61bh),a		;4718   ; 0xE61B vida perdida o tiempo acabado
	ld (0e615h),a		;471b   ; 0xE615 F1: rendirse (pulsado ahora)
	ld (0e000h),a		;471e   ; 0xE000 partida de verdad (1) o demo (0)
	call borra_e900		;4721   ; borra_e900: Los 16 objetos de 0xE900 a cero
	call borra_objetos		;4724   ; borra_objetos: A cero 0xE740-0xE8FF y 0xCC00-0xCFFF, y los 32 sprites de 0xE700 fuera
	call titulo_pequeno		;4727   ; b0:49B5: el titulo pequeno
	ld a,008h		;472a   ; cursor de la eleccion: dibujos 8 y 0x0C
	ld (0e682h),a		;472c
	ld (0e68ah),a		;472f
	ld a,00ch		;4732
	ld (0e686h),a		;4734
	ld (0e68eh),a		;4737
	call manda_sprites		;473a   ; manda_sprites: Los atributos de 0xE680 a la VRAM 0xFA00
	ld a,00dh		;473d   ; paleta 0x0D y la musica 0x0D
	call pon_paleta		;473f   ; pon_paleta: Paleta A de la tabla de b0
	call 00044h		;4742   ; BIOS ENASCR - Displays the screen
	ld a,00dh		;4745   ; musica 0x0D
	call pide_musica		;4747   ; pide_musica: Musica A
	ld de,05fc3h		;474a   ; b0:5FC3: el texto que se escribe letra a letra (b0:4A8B / b0:4AB6), cada 3 cuadros (0xE641)
	ld hl,0006dh		;474d
	ld a,l			;4750
	ld (0e628h),a		;4751   ; 0xE628 columna del texto
L_4754:
	ld a,(0e641h)		;4754   ; 0xE641 contador de cuadros 1
	cp 003h		;4757
	jr c,L_4754		;4759
	xor a			;475b
	ld (0e641h),a		;475c   ; 0xE641 contador de cuadros 1
	call escribe_letra		;475f   ; escribe_letra: Escribe la letra DE en la casilla HL
	jr nc,L_4769		;4762
	call muneco_habla		;4764   ; muneco_habla: Los dibujos del muneco del titulo pequeno segun el bit 3 de 0xE642
	jr L_4754		;4767
L_4769:
	ld hl,00c00h		;4769   ; borra la parte de abajo (VRAM 0x0C00, 0x1C00 bytes)
	ld bc,01c00h		;476c
	xor a			;476f
	call 0016bh		;4770   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	xor a			;4773
	ld (0e230h),a		;4774   ; 0xE230 cuadros del segundo
	ld (0e600h),a		;4777   ; 0xE600 J1 boton A (pulsado ahora)
	ld (0e602h),a		;477a   ; 0xE602 J1 boton B (pulsado ahora)
	ld (0e604h),a		;477d   ; 0xE604 J2 boton A (pulsado ahora)
	ld (0e606h),a		;4780   ; 0xE606 J2 boton B (pulsado ahora)
	ld a,010h		;4783   ; el reloj de la eleccion: 10 (BCD)
	ld (0e231h),a		;4785   ; 0xE231 reloj (BCD)
	inc a			;4788
	ld (0e233h),a		;4789   ; 0xE233 reloj dibujado (BCD)
	ei			;478c
	call espera_musica		;478d   ; espera_musica: Espera a que acabe la musica
	ld a,03ch		;4790   ; 0xE641 = 60
	ld (0e641h),a		;4792   ; 0xE641 contador de cuadros 1
game_over_espera:		; Boton 1: terminar; boton 2: continuar; arriba/abajo mueven el cursor
	ld a,(0e600h)		;4795   ; 0xE600 J1 boton A (pulsado ahora)
	and a			;4798
	jr nz,al_titulo		;4799
	ld a,(0e602h)		;479b   ; 0xE602 J1 boton B (pulsado ahora)
	and a			;479e
	jr nz,continuar		;479f
	ld a,(0e641h)		;47a1   ; cada 60 cuadros (0xE641) un segundo menos
	cp 03ch		;47a4
	jr c,game_over_espera		;47a6
	xor a			;47a8
	ld (0e641h),a		;47a9   ; 0xE641 contador de cuadros 1
	ld a,(0e231h)		;47ac   ; reloj a 0: se acaba, al titulo
	and a			;47af
	jp z,al_titulo		;47b0   ; al_titulo: Pantalla apagada, sprites fuera y vuelta al titulo
	ld hl,0008fh		;47b3   ; cuatro pasos del recuento en la casilla 0x008F
	ld (0e620h),hl		;47b6   ; 0xE620 casilla del reloj
	call L_5B1A		;47b9
	call L_5B1A		;47bc
	call L_5B1A		;47bf
	call L_5B1A		;47c2
	xor a			;47c5
	ld (0e230h),a		;47c6   ; 0xE230 cuadros del segundo
	ld (0e61bh),a		;47c9   ; 0xE61B vida perdida o tiempo acabado
	ld (0e615h),a		;47cc   ; 0xE615 F1: rendirse (pulsado ahora)
	ld a,(0e231h)		;47cf   ; reloj - 1 (BCD) y su copia + 1 en 0xE233 para que se redibuje
	sub 001h		;47d2   ; - 1
	daa			;47d4   ; en BCD
	ld (0e231h),a		;47d5   ; 0xE231 reloj (BCD)
	inc a			;47d8
	ld (0e233h),a		;47d9   ; 0xE233 reloj dibujado (BCD)
	jr game_over_espera		;47dc
continuar:		; CONTINUE: puntuacion a cero (0xE020, 10 bytes), 2 vidas y la misma fase
	call 00041h		;47de   ; BIOS DISSCR - Inhibits the screen display
	ld hl,0e020h		;47e1   ; 0xE020 objetos que lleva el jugador (5)
	ld b,00ah		;47e4
L_47E6:
	ld (hl),000h		;47e6
	inc hl			;47e8
	djnz L_47E6		;47e9
	call borra_puntuacion		;47eb   ; borra_puntuacion: 0xE200-0xE20B a cero
	ld a,002h		;47ee
	ld (0e011h),a		;47f0   ; 0xE011 vidas de reserva (BCD)
	ld a,001h		;47f3
	ld (0e000h),a		;47f5   ; 0xE000 partida de verdad (1) o demo (0)
	jp prepara_fase		;47f8   ; prepara_fase: Limpia lo de la fase anterior y elige
al_titulo:		; Pantalla apagada, sprites fuera y vuelta al titulo
	call 00041h		;47fb   ; BIOS DISSCR - Inhibits the screen display
	call borra_vram		;47fe   ; borra_vram: Las paginas 0 y 1 de la VRAM
	call prepara_sprites		;4801   ; prepara_sprites: Los 32 objetos de 0xE700
	call manda_sprites		;4804   ; manda_sprites: Los atributos de 0xE680 a la VRAM 0xFA00
	xor a			;4807
	ld (0e61bh),a		;4808   ; 0xE61B vida perdida o tiempo acabado
	ld (0e615h),a		;480b   ; 0xE615 F1: rendirse (pulsado ahora)
	ld (0e61ch),a		;480e   ; 0xE61C fase superada
	jp titulo		;4811   ; titulo: Pantalla del titulo
fase_superada:		; Fase superada (0xE61C): musica, animacion de los jugadores, recuento de la bonificacion
	ld a,(0e614h)		;4814   ; 0xE614 en pausa
	and a			;4817
	jr z,L_4822		;4818
	ld a,001h		;481a
	ld (0e017h),a		;481c   ; 0xE017 la interrupcion mueve la partida
	jp L_4525		;481f
L_4822:
	ld a,(0e61ch)		;4822   ; 0xE61C = 3 (fase especial): sin la musica 0x0B
	cp 003h		;4825
	jr z,L_4831		;4827
	call silencio		;4829   ; silencio: Calla todo
	ld a,00bh		;482c   ; musica 0x0B
	call pide_musica		;482e   ; pide_musica: Musica A
L_4831:
	ld b,004h		;4831   ; cuatro pasos del recuento
L_4833:
	push bc			;4833
	call reloj_paso		;4834   ; reloj_paso: Un paso del dibujo del reloj
	pop bc			;4837
	djnz L_4833		;4838
	xor a			;483a
	ld (0e640h),a		;483b   ; 0xE640 contador de cuadros 0
	ld (ix+005h),a		;483e   ; +0x05 paso de la animacion
	inc a			;4841
	ld (0e017h),a		;4842   ; 0xE017 la interrupcion mueve la partida
	ld a,(0e019h)		;4845   ; sin animacion: contrarreloj, 0xE238 o 0xE61C = 2
	and a			;4848
	jp nz,espera_animacion		;4849   ; espera_animacion: Espera a que 0xE239 vuelva a 0
	ld a,(0e238h)		;484c
	and a			;484f
	jr nz,espera_animacion		;4850
	ld a,(0e61ch)		;4852   ; 0xE61C fase superada
	cp 002h		;4855
	jr z,espera_animacion		;4857
	cp 003h		;4859   ; 0xE61C = 3: directa a b0:48C5
	jr z,fase_especial_hecha		;485b
	ld (ix+002h),010h		;485d   ; los jugadores con los dibujos 0x10/0x14 (los brazos arriba)
	ld (ix+012h),014h		;4861   ; +0x12 dibujo del segundo
	ld a,(0e009h)		;4865   ; 0xE009 modo: 0 = 1P, 1 = 2P
	and a			;4868
	jr z,L_4873		;4869
	ld (ix+022h),010h		;486b   ; +0x22 jugador 2: dibujo
	ld (ix+032h),014h		;486f   ; +0x32 jugador 2: dibujo del segundo
L_4873:
	ld a,01dh		;4873   ; R#6 = 0x1D
	call pon_r6		;4875   ; pon_r6: R#6
celebra:		; Cada 16 cuadros un paso (ix+5): en el 4 los sprites fuera; pinta los dibujos de b0:4C7F en 0xE236
	ld a,001h		;4878
	ld (0e017h),a		;487a   ; 0xE017 la interrupcion mueve la partida
	ld a,(0e640h)		;487d   ; 0xE640 contador de cuadros 0
	cp 010h		;4880
	jr c,celebra		;4882
	xor a			;4884
	ld (0e640h),a		;4885   ; 0xE640 contador de cuadros 0
	ld a,(ix+005h)		;4888   ; +0x05 paso de la animacion
	cp 004h		;488b
	jr nz,L_48A6		;488d
	ld a,0ech		;488f
	ld (ix+000h),a		;4891   ; +0x00 Y del sprite de arriba
	ld (ix+010h),a		;4894   ; +0x10 Y del segundo sprite
	ld (ix+020h),a		;4897   ; +0x20 jugador 2: Y
	ld (ix+030h),a		;489a   ; +0x30 jugador 2: Y del segundo
	call prepara_sprites		;489d   ; prepara_sprites: Los 32 objetos de 0xE700
	call manda_sprites		;48a0   ; manda_sprites: Los atributos de 0xE680 a la VRAM 0xFA00
	ld a,(ix+005h)		;48a3   ; +0x05 paso de la animacion
L_48A6:
	cp 008h		;48a6   ; en el paso 8 se acaba
	jr z,espera_animacion		;48a8
	ld hl,04c7fh		;48aa
	add a,a			;48ad   ; x2: palabras
	add a,l			;48ae   ; HL + A
	jr nc,L_48B2		;48af
	inc h			;48b1
L_48B2:
	ld l,a			;48b2
	ld e,(hl)			;48b3
	inc hl			;48b4
	ld d,(hl)			;48b5
	ld hl,(0e236h)		;48b6   ; 0xE236 casilla de la animacion de fase superada
	xor a			;48b9
	ld (0e62ch),a		;48ba
	call 09338h		;48bd   ; b02 dibujo_letras: Un dibujo de letras en la casilla HL
	inc (ix+005h)		;48c0   ; +0x05 paso de la animacion
	jr celebra		;48c3
fase_especial_hecha:		; La fase especial: espera a la animacion de 0xE239
	call espera_musica		;48c5   ; espera_musica: Espera a que acabe la musica
	ld a,001h		;48c8
	ld (0e239h),a		;48ca   ; 0xE239 fundido de la paleta (1 apaga, 2/3 enciende)
espera_animacion:		; Espera a que 0xE239 vuelva a 0
	ld a,001h		;48cd
	ld (0e017h),a		;48cf   ; 0xE017 la interrupcion mueve la partida
	ld a,(0e239h)		;48d2   ; 0xE239 fundido de la paleta (1 apaga, 2/3 enciende)
	and a			;48d5
	jr nz,espera_animacion		;48d6
	call espera_musica		;48d8   ; espera_musica: Espera a que acabe la musica
	xor a			;48db
	ld (0e640h),a		;48dc   ; 0xE640 contador de cuadros 0
	ld (0e033h),a		;48df   ; 0xE033 tira de la fila que entra (0-8)
	call silencio		;48e2   ; silencio: Calla todo
	call borra_objetos		;48e5   ; borra_objetos: A cero 0xE740-0xE8FF y 0xCC00-0xCFFF, y los 32 sprites de 0xE700 fuera
	ld a,(0e019h)		;48e8   ; en el contrarreloj se vuelve al titulo
	and a			;48eb
	jp nz,prepara_fase		;48ec   ; prepara_fase: Limpia lo de la fase anterior y elige
resultados:		; Pantalla de resultados de la fase: tiempo que sobra x 3 de bonificacion
	xor a			;48ef
	ld (0e078h),a		;48f0   ; 0xE078 R#23: scroll vertical
	ld (0e017h),a		;48f3   ; 0xE017 la interrupcion mueve la partida
	ld (0e033h),a		;48f6   ; 0xE033 tira de la fila que entra (0-8)
	call 00041h		;48f9   ; BIOS DISSCR - Inhibits the screen display
	call pon_r23		;48fc   ; pon_r23: R#23
	call silencio		;48ff   ; silencio: Calla todo
	call borra_objetos		;4902   ; borra_objetos: A cero 0xE740-0xE8FF y 0xCC00-0xCFFF, y los 32 sprites de 0xE700 fuera
	call borra_e900		;4905   ; borra_e900: Los 16 objetos de 0xE900 a cero
	call borra_vram		;4908   ; borra_vram: Las paginas 0 y 1 de la VRAM
	ld a,00dh		;490b   ; paleta 0x0D
	call pon_paleta		;490d   ; pon_paleta: Paleta A de la tabla de b0
	call quita_sprites		;4910   ; quita_sprites: Los 8 sprites de 0xE700 fuera
	call prepara_sprites		;4913   ; prepara_sprites: Los 32 objetos de 0xE700
	call manda_sprites		;4916   ; manda_sprites: Los atributos de 0xE680 a la VRAM 0xFA00
	ld a,0c0h		;4919
	ld (0e032h),a		;491b   ; 0xE032 Y de las letras en la pagina 3
	call orden_letras		;491e   ; orden_letras: Copia en 0xE650 la orden de b0
	ld a,(0e61ch)		;4921   ; 0xE61C = 3: la de la fase especial (b0:4B76)
	cp 003h		;4924
	jp z,resultados_especial		;4926   ; resultados_especial: Resultado de la fase especial
	ld hl,00208h		;4929   ; el letrero de b0:4C79 y el numero de fase (b0:4B68)
	ld de,04c79h		;492c   ; el texto
	call texto		;492f   ; texto: Las letras de DE en la casilla HL, seguidas, hasta 0xFF
	ld hl,0020eh		;4932
	call escribe_puntuacion		;4935   ; escribe_puntuacion: Las 8 cifras de 0xE200 en la casilla HL
	ld hl,00188h		;4938   ; letrero de b0:4C6A y el tiempo sobrante (0xE231, BCD)
	ld de,04c6ah		;493b   ; el texto
	call texto		;493e   ; texto: Las letras de DE en la casilla HL, seguidas, hasta 0xFF
	ld hl,00191h		;4941
	ld a,(0e231h)		;4944   ; 0xE231 reloj (BCD)
	ld b,a			;4947
	and 0f0h		;4948
	jr z,L_4953		;494a
	rrca			;494c   ; nibble alto
	rrca			;494d
	rrca			;494e
	rrca			;494f   ; abajo
	call letra		;4950   ; letra: La letra A en la casilla HL
L_4953:
	ld a,b			;4953
	and 00fh		;4954
	inc hl			;4956
	call letra		;4957   ; letra: La letra A en la casilla HL
	ld c,000h		;495a   ; tiempo x 3 en BCD (C la cifra de mas)
	ld a,b			;495c
	add a,a			;495d
	daa			;495e
	jr nc,L_4962		;495f
	inc c			;4961
L_4962:
	add a,b			;4962
	daa			;4963
	jr nc,L_4967		;4964
	inc c			;4966
L_4967:
	ld b,a			;4967
	ld hl,001d2h		;4968   ; la bonificacion: centenas, decenas y unidades en 0xE622-0xE624
	ld a,c			;496b
	ld (0e622h),a		;496c   ; 0xE622 bonificacion: centenas
	and a			;496f
	jr z,L_4975		;4970
	call letra		;4972   ; letra: La letra A en la casilla HL
L_4975:
	inc hl			;4975
	ld a,b			;4976
	and 0f0h		;4977
	or c			;4979
	rrca			;497a   ; nibble alto
	rrca			;497b
	rrca			;497c
	rrca			;497d   ; abajo
	ld c,a			;497e
	and 00fh		;497f
	ld (0e623h),a		;4981   ; 0xE623 bonificacion: decenas
	ld d,a			;4984
	ld a,(0e622h)		;4985   ; 0xE622 bonificacion: centenas
	or d			;4988
	ld a,d			;4989
	jr z,L_498F		;498a
	call letra		;498c   ; letra: La letra A en la casilla HL
L_498F:
	ld a,c			;498f   ; se suma a la puntuacion (b0:5BDF y b0:5BCB)
	push hl			;4990
	push bc			;4991
	call suma_centenas		;4992   ; suma_centenas: Suma A
	pop bc			;4995
	pop hl			;4996
	ld a,b			;4997
	and 00fh		;4998
	ld (0e624h),a		;499a   ; 0xE624 bonificacion: unidades
	ld b,a			;499d
	inc hl			;499e
	call letra		;499f   ; letra: La letra A en la casilla HL
	xor a			;49a2
	inc hl			;49a3
	call letra		;49a4   ; letra: La letra A en la casilla HL
	ld a,b			;49a7
	rrca			;49a8   ; nibble alto
	rrca			;49a9
	rrca			;49aa
	rrca			;49ab   ; abajo
	call suma_unidades		;49ac   ; suma_unidades: Suma A
	call titulo_pequeno		;49af   ; titulo_pequeno: Los sprites del jugador
	jp resultados_texto		;49b2   ; resultados_texto: El texto de b0
titulo_pequeno:		; Los sprites del jugador (y el 2) junto al letrero, y el titulo pequeno
	ld a,01ch		;49b5   ; R#6 = 0x1C
	call pon_r6		;49b7   ; pon_r6: R#6
	call colores_sprites		;49ba   ; colores_sprites: Los colores de los 28 sprites
	ld iy,0e680h		;49bd   ; los sprites 0 y 1 (0xE680): el jugador 1 en (0x60, 0xB0)
	ld (iy+000h),0b0h		;49c1   ; +0x00 Y
	ld (iy+001h),060h		;49c5   ; +0x01 X
	ld (iy+002h),010h		;49c9   ; +0x02 dibujo
	ld (iy+004h),0b0h		;49cd
	ld (iy+005h),060h		;49d1
	ld (iy+006h),014h		;49d5
	ld a,(0e009h)		;49d9   ; en 2P el jugador 2 en (0x80, 0xB0)
	and a			;49dc
	jr z,L_49F7		;49dd
	ld (iy+008h),0b0h		;49df
	ld (iy+009h),080h		;49e3
	ld (iy+00ah),010h		;49e7
	ld (iy+00ch),0b0h		;49eb
	ld (iy+00dh),080h		;49ef
	ld (iy+00eh),014h		;49f3
L_49F7:
	ld iy,0e6b8h		;49f7   ; los seis sprites del titulo pequeno (0xE6B8): dos filas de tres en (0x20-0x30, 0x38-0x48)
	ld a,020h		;49fb   ; fila de arriba: Y 0x20
	ld (iy+000h),a		;49fd   ; +0x00 Y
	ld (iy+004h),a		;4a00
	add a,010h		;4a03   ; la de abajo: Y 0x30
	ld (iy+008h),a		;4a05
	ld (iy+00ch),a		;4a08
	ld (iy+010h),a		;4a0b
	ld (iy+014h),a		;4a0e
	ld a,040h		;4a11   ; X 0x40 la primera columna
	ld (iy+001h),a		;4a13   ; +0x01 X
	ld (iy+005h),a		;4a16
	sub 008h		;4a19   ; 0x38 la segunda
	ld (iy+009h),a		;4a1b
	ld (iy+00dh),a		;4a1e
	add a,010h		;4a21   ; 0x48 la tercera
	ld (iy+011h),a		;4a23
	ld (iy+015h),a		;4a26
	ld (iy+002h),080h		;4a29   ; sus dibujos: 0x80, 0xB0, 0xC8 y los de color (+4)
	ld (iy+006h),084h		;4a2d
	ld (iy+00ah),0b0h		;4a31
	ld (iy+00eh),0b4h		;4a35
	ld (iy+012h),0c8h		;4a39
	ld (iy+016h),0cch		;4a3d
	ret			;4a41
resultados_texto:		; El texto de b0:5F94 letra a letra; un boton lo acelera (0xE641 = 0x10)
	call manda_sprites		;4a42   ; manda_sprites: Los atributos de 0xE680 a la VRAM 0xFA00
	call 00044h		;4a45   ; BIOS ENASCR - Displays the screen
	call orden_letras		;4a48   ; orden_letras: Copia en 0xE650 la orden de b0
	xor a			;4a4b
	ld (0e641h),a		;4a4c   ; 0xE641 contador de cuadros 1
	ld (0e600h),a		;4a4f   ; 0xE600 J1 boton A (pulsado ahora)
	ld (0e604h),a		;4a52   ; 0xE604 J2 boton A (pulsado ahora)
	ld de,05f94h		;4a55
	ld hl,0006dh		;4a58
	ld a,l			;4a5b
	ld (0e628h),a		;4a5c   ; 0xE628 columna del texto
L_4A5F:
	ld a,(0e600h)		;4a5f   ; 0xE600 J1 boton A (pulsado ahora)
	and a			;4a62
	jr nz,L_4A6B		;4a63
	ld a,(0e604h)		;4a65   ; 0xE604 J2 boton A (pulsado ahora)
	and a			;4a68
	jr z,L_4A70		;4a69
L_4A6B:
	ld a,010h		;4a6b
	ld (0e641h),a		;4a6d   ; 0xE641 contador de cuadros 1
L_4A70:
	call letra_si_toca		;4a70   ; una letra cada 8 cuadros (b0:4A81); mientras, el muneco habla (b0:4AB6) y suena la musica (b0:455A)
	jr nc,cuenta_bonificacion		;4a73
	call muneco_habla		;4a75   ; muneco_habla: Los dibujos del muneco del titulo pequeno segun el bit 3 de 0xE642
	push hl			;4a78
	push de			;4a79
	call L_455A		;4a7a
	pop de			;4a7d
	pop hl			;4a7e
	jr L_4A5F		;4a7f
letra_si_toca:		; Cada 8 cuadros (0xE641) escribe la letra siguiente; Cy = 1 si queda texto
	ld a,(0e641h)		;4a81   ; 0xE641 contador de cuadros 1
	cp 008h		;4a84
	ret c			;4a86
	xor a			;4a87
	ld (0e641h),a		;4a88   ; 0xE641 contador de cuadros 1
escribe_letra:		; Escribe la letra DE en la casilla HL; 0xFF salta de linea (dos filas abajo, columna de 0xE628), 0xFF 0xFF acaba
	call orden_letras		;4a8b   ; orden_letras: Copia en 0xE650 la orden de b0
	ld a,0c0h		;4a8e
	ld (0e032h),a		;4a90   ; 0xE032 Y de las letras en la pagina 3
	ld a,(de)			;4a93
	cp 0ffh		;4a94
	jr nz,L_4AAD		;4a96
	inc de			;4a98
	ld bc,00040h		;4a99
	add hl,bc			;4a9c
	ld a,l			;4a9d
	and 0e0h		;4a9e
	ld l,a			;4aa0
	ld a,(0e628h)		;4aa1   ; 0xE628 columna del texto
	and 01fh		;4aa4
	or l			;4aa6
	ld l,a			;4aa7
	ld a,(de)			;4aa8
	cp 0ffh		;4aa9
	jr z,L_4AB4		;4aab
L_4AAD:
	call letra		;4aad   ; letra: La letra A en la casilla HL
	inc hl			;4ab0
	inc de			;4ab1
	scf			;4ab2   ; Cy = 1: queda texto
	ret			;4ab3
L_4AB4:
	and a			;4ab4   ; Cy = 0: fin del texto
	ret			;4ab5
muneco_habla:		; Los dibujos del muneco del titulo pequeno segun el bit 3 de 0xE642 (b0:4CB2, dos juegos de tres)
	push hl			;4ab6
	push de			;4ab7
	ld a,(0e642h)		;4ab8   ; 0xE642 contador de cuadros 2
	and 008h		;4abb
	rrca			;4abd
	rrca			;4abe
	rrca			;4abf
	ld b,a			;4ac0
	add a,a			;4ac1
	add a,b			;4ac2
	ld hl,04cb2h		;4ac3
	add a,l			;4ac6   ; HL + A
	jr nc,L_4ACA		;4ac7
	inc h			;4ac9   ; acarreo
L_4ACA:
	ld l,a			;4aca
	ld a,(hl)			;4acb
	ld (iy+002h),a		;4acc   ; +0x02 dibujo
	add a,004h		;4acf
	ld (iy+006h),a		;4ad1
	inc hl			;4ad4
	ld a,(hl)			;4ad5
	ld (iy+00ah),a		;4ad6
	add a,004h		;4ad9
	ld (iy+00eh),a		;4adb
	inc hl			;4ade
	ld a,(hl)			;4adf
	ld (iy+012h),a		;4ae0
	add a,004h		;4ae3
	ld (iy+016h),a		;4ae5
	call manda_sprites		;4ae8   ; manda_sprites: Los atributos de 0xE680 a la VRAM 0xFA00
	pop de			;4aeb
	pop hl			;4aec
	and a			;4aed   ; Cy = 0
	ret			;4aee
cuenta_bonificacion:		; Recuento: pasa la bonificacion (0xE622-0xE624) a la puntuacion de uno en uno con sonido 0x0C
	ld a,(0e641h)		;4aef   ; 0xE641 contador de cuadros 1
	cp 003h		;4af2
	jr c,cuenta_bonificacion		;4af4
	xor a			;4af6
	ld (0e641h),a		;4af7   ; 0xE641 contador de cuadros 1
	call cifras_girando		;4afa   ; las cifras de la puntuacion dan vueltas (b0:4B2D)
	ld hl,001d2h		;4afd
	ld de,0e622h		;4b00   ; 0xE622 bonificacion: centenas
	ld b,003h		;4b03
L_4B05:
	call resta_cifra		;4b05   ; resta_cifra: Una cifra de la bonificacion
	ld a,(de)			;4b08
	and a			;4b09
	jr z,L_4B16		;4b0a
	ld a,00ch		;4b0c   ; efecto 0x0C
	call pide_sonido		;4b0e   ; pide_sonido: Efecto A
	call L_455A		;4b11
	jr cuenta_bonificacion		;4b14
L_4B16:
	inc hl			;4b16
	inc de			;4b17
	djnz L_4B05		;4b18
	ld hl,0020eh		;4b1a   ; al acabar, la puntuacion de verdad (0xE200) y a la fase siguiente
	ld de,0e200h		;4b1d   ; 0xE200 puntuacion en cifras (8)
	ld b,008h		;4b20
L_4B22:
	ld a,(de)			;4b22
	call letra		;4b23   ; letra: La letra A en la casilla HL
	inc hl			;4b26
	inc de			;4b27
	djnz L_4B22		;4b28
	jp a_la_siguiente		;4b2a   ; a_la_siguiente: Espera 128 cuadros y fase + 1
cifras_girando:		; Las cifras de la puntuacion que no son espacio (0x10) pasan a 0xE625 + 3, de 0 a 9
	ld hl,0020eh		;4b2d
	ld de,0e200h		;4b30   ; 0xE200 puntuacion en cifras (8)
	ld b,008h		;4b33
L_4B35:
	ld a,(de)			;4b35
	cp 010h		;4b36
	jr z,L_4B4E		;4b38
	ld c,003h		;4b3a
	ld a,(0e625h)		;4b3c   ; 0xE625 cifra que gira
L_4B3F:
	inc a			;4b3f
	cp 00ah		;4b40
	jr c,L_4B45		;4b42
	xor a			;4b44
L_4B45:
	dec c			;4b45
	jr nz,L_4B3F		;4b46
	ld (0e625h),a		;4b48   ; 0xE625 cifra que gira
	call letra		;4b4b   ; letra: La letra A en la casilla HL
L_4B4E:
	inc de			;4b4e
	inc hl			;4b4f
	djnz L_4B35		;4b50
	ret			;4b52
resta_cifra:		; Una cifra de la bonificacion (DE) menos 1; se escribe en HL; Cy = 1 si aun no es 0 (si lo es, espacio)
	ld a,(de)			;4b53
	and a			;4b54
	jr z,L_4B61		;4b55
	dec a			;4b57
	ld (de),a			;4b58
	and a			;4b59
	jr z,L_4B61		;4b5a
	call letra		;4b5c   ; letra: La letra A en la casilla HL
	scf			;4b5f   ; Cy = 1
	ret			;4b60
L_4B61:
	ld a,010h		;4b61   ; letra 0x10
	call letra		;4b63   ; letra: La letra A en la casilla HL
	and a			;4b66   ; Cy = 0
	ret			;4b67
escribe_puntuacion:		; Las 8 cifras de 0xE200 en la casilla HL
	ld de,0e200h		;4b68   ; 0xE200 puntuacion en cifras (8)
	ld b,008h		;4b6b
L_4B6D:
	ld a,(de)			;4b6d
	call letra		;4b6e   ; letra: La letra A en la casilla HL
	inc hl			;4b71
	inc de			;4b72
	djnz L_4B6D		;4b73
	ret			;4b75
resultados_especial:		; Resultado de la fase especial: el letrero y la puntuacion, sin bonificacion
	ld hl,001a8h		;4b76   ; en la casilla 0x01A8
	ld de,04c79h		;4b79   ; el texto
	call texto		;4b7c   ; texto: Las letras de DE en la casilla HL, seguidas, hasta 0xFF
	ld hl,001aeh		;4b7f
	call escribe_puntuacion		;4b82   ; escribe_puntuacion: Las 8 cifras de 0xE200 en la casilla HL
	call titulo_pequeno		;4b85   ; titulo_pequeno: Los sprites del jugador
	ld iy,0e680h		;4b88   ; los dos jugadores a Y = 0x50
	ld a,050h		;4b8c
	ld (iy+000h),a		;4b8e   ; +0x00 Y
	ld (iy+004h),a		;4b91
	ld a,(0e009h)		;4b94   ; 0xE009 modo: 0 = 1P, 1 = 2P
	and a			;4b97
	jr z,L_4BA2		;4b98
	ld a,050h		;4b9a
	ld (iy+008h),a		;4b9c
	ld (iy+00ch),a		;4b9f
L_4BA2:
	ld hl,0e690h		;4ba2   ; los sprites 4-19 fuera (Y = 0xEC)
	ld b,040h		;4ba5
L_4BA7:
	ld (hl),0ech		;4ba7
	inc hl			;4ba9
	djnz L_4BA7		;4baa
	call manda_sprites		;4bac   ; manda_sprites: Los atributos de 0xE680 a la VRAM 0xFA00
	call 00044h		;4baf   ; BIOS ENASCR - Displays the screen
	xor a			;4bb2
	ld (0e641h),a		;4bb3   ; 0xE641 contador de cuadros 1
a_la_siguiente:		; Espera 128 cuadros y fase + 1 (0xE010)
	ld a,(0e641h)		;4bb6   ; 0xE641 contador de cuadros 1
	cp 080h		;4bb9
	jr c,a_la_siguiente		;4bbb
	ld a,(0e010h)		;4bbd   ; 0xE010 fase (0-0x33)
	inc a			;4bc0
	ld (0e010h),a		;4bc1   ; 0xE010 fase (0-0x33)
prepara_fase:		; Limpia lo de la fase anterior y elige: fase especial, contrarreloj o la fase normal
	xor a			;4bc4
	ld (0e078h),a		;4bc5   ; 0xE078 R#23: scroll vertical
	ld (0e079h),a		;4bc8   ; 0xE079 scroll: lineas (palabra)
	ld (0e07ah),a		;4bcb
	ld (0e07bh),a		;4bce   ; 0xE07B scroll: fila de casillas de arriba
	ld (0e06dh),a		;4bd1
	ld (0e06eh),a		;4bd4
	ld (0e017h),a		;4bd7   ; 0xE017 la interrupcion mueve la partida
	ld (0e033h),a		;4bda   ; 0xE033 tira de la fila que entra (0-8)
	ld (0e240h),a		;4bdd
	ld (0e61ch),a		;4be0   ; 0xE61C fase superada
	ld (0e61bh),a		;4be3   ; 0xE61B vida perdida o tiempo acabado
	ld (0e648h),a		;4be6   ; 0xE648 J1: objeto en la mano
	ld (0e649h),a		;4be9   ; 0xE649 J1: usos que le quedan
	ld (0e64ah),a		;4bec   ; 0xE64A J2: objeto en la mano
	ld (0e64bh),a		;4bef   ; 0xE64B J2: usos que le quedan
	call 00041h		;4bf2   ; BIOS DISSCR - Inhibits the screen display
	call pon_r23		;4bf5   ; pon_r23: R#23
	call silencio		;4bf8   ; silencio: Calla todo
	call borra_objetos		;4bfb   ; borra_objetos: A cero 0xE740-0xE8FF y 0xCC00-0xCFFF, y los 32 sprites de 0xE700 fuera
	call borra_e900		;4bfe   ; borra_e900: Los 16 objetos de 0xE900 a cero
	call 00041h		;4c01   ; BIOS DISSCR - Inhibits the screen display
	call borra_vram		;4c04   ; borra_vram: Las paginas 0 y 1 de la VRAM
	call quita_sprites		;4c07   ; quita_sprites: Los 8 sprites de 0xE700 fuera
	call prepara_sprites		;4c0a   ; prepara_sprites: Los 32 objetos de 0xE700
	call manda_sprites		;4c0d   ; manda_sprites: Los atributos de 0xE680 a la VRAM 0xFA00
	ld a,(0e000h)		;4c10   ; en la demo, al titulo
	and a			;4c13
	jp z,titulo		;4c14   ; titulo: Pantalla del titulo
	ld a,(0e010h)		;4c17   ; pasada la fase 0x33 (52 fases): vuelta a la 0 con 0xE013 = 1, la segunda vuelta; acabada esa, al titulo
	cp 034h		;4c1a
	jr c,L_4C30		;4c1c
	xor a			;4c1e
	ld (0e010h),a		;4c1f   ; 0xE010 fase (0-0x33)
	ld (0e012h),a		;4c22   ; 0xE012 tanda de musica de la fase
	ld a,(0e013h)		;4c25   ; 0xE013 segunda vuelta
	and a			;4c28
	jp nz,titulo		;4c29   ; titulo: Pantalla del titulo
	inc a			;4c2c
	ld (0e013h),a		;4c2d   ; 0xE013 segunda vuelta
L_4C30:
	call 0999fh		;4c30   ; b02:999F guarda la partida en el FM-PAC y a la fase
	jp L_4289		;4c33

; ----------------------------------------------------------------------
; DATOS musica_por_fase: La tanda de musica de cada fase (0xE012) y 0xFF las
;   fases especiales (b0:5F61)
;   0x4c36..0x4c6a  (52 bytes)
DATA_musica_por_fase:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,001h,001h,001h,001h,001h,001h	; 4c36  ................
	defb 001h,001h,001h,0ffh,002h,002h,002h,002h,002h,002h,002h,002h,002h,0ffh,003h,003h	; 4c46  ................
	defb 003h,003h,003h,003h,003h,003h,003h,0ffh,004h,004h,004h,004h,004h,004h,004h,004h	; 4c56  ................
	defb 004h,0ffh,005h,0ffh	; 4c66

; ----------------------------------------------------------------------
; DATOS letrero_tiempo: Letrero de los resultados: el tiempo que sobra
;   0x4c6a..0x4c79  (15 bytes)
DATA_letrero_tiempo:
	defb 012h,01fh,01eh,025h,023h,010h,010h,010h,010h,010h,010h,00ch,003h,000h,0ffh	; 4c6a  ...%#..........

; ----------------------------------------------------------------------
; DATOS letrero_score: Letrero "SCORE" de los resultados (los bytes dicen
;   SCORE: tools/textos.py)
;   0x4c79..0x4c7f  (6 bytes)
DATA_letrero_score:
	defb 023h,013h,01fh,022h,015h,0ffh	; 4c79

; ----------------------------------------------------------------------
; DATOS celebra_dibujos: Los 8 pasos de la animacion de fase superada:
;   punteros a sus dibujos de letras
;   0x4c7f..0x4c8f  (16 bytes)
DATA_celebra_dibujos:
	defw 04c96h	; 4c7f
	defw 04c9dh	; 4c81
	defw 04ca4h	; 4c83
	defw 04cabh	; 4c85
	defw 04ca4h	; 4c87
	defw 04c9dh	; 4c89
	defw 04c96h	; 4c8b
	defw 04c8fh	; 4c8d  -> DATA_celebra_textos

; ----------------------------------------------------------------------
; DATOS celebra_textos: Los textos de esos pasos
;   0x4c8f..0x4cb2  (35 bytes)
DATA_celebra_textos:
	defb 040h,002h,002h,018h,019h,01ch,01dh,040h,002h,002h,05ch,05dh,05eh,05fh,040h,002h	; 4c8f  @......@..\]^_@.
	defb 002h,0e4h,0e5h,0e6h,0e7h,040h,002h,002h,0f4h,0f5h,0f6h,0f7h,040h,002h,002h,0fdh	; 4c9f  .....@......@...
	defb 0f2h,0fdh,0f3h	; 4caf

; ----------------------------------------------------------------------
; DATOS muneco_dibujos: Las dos posturas del muneco que habla: tres dibujos
;   cada una
;   0x4cb2..0x4cb8  (6 bytes)
DATA_muneco_dibujos:
	defb 080h,0b0h,0c8h,088h,0b8h,0d0h	; 4cb2

; ======================================================================
; CODIGO 0x4cb8..0x4e2d  (373 bytes)
; ======================================================================


sube_pantalla:		; Sube todo una linea: R#23 (0xE078, 0xE079) y la Y de los objetos de 0xE740, 0xCC00 y 0xE900
	ld a,(ix+00ah)		;4cb8   ; el jugador baja hasta 0x9F antes
	cp 09fh		;4cbb
	jr c,L_4CC3		;4cbd
	dec (ix+00ah)		;4cbf
	ret			;4cc2
L_4CC3:
	ld a,(0e078h)		;4cc3   ; 0xE078 R#23: scroll vertical
	dec a			;4cc6
	ld (0e078h),a		;4cc7   ; 0xE078 R#23: scroll vertical
	ld hl,(0e079h)		;4cca   ; 0xE07B = 0xE079 / 8: la fila de casillas de arriba
	inc hl			;4ccd
	ld (0e079h),hl		;4cce   ; 0xE079 scroll: lineas (palabra)
	ld a,l			;4cd1
	rrc h		;4cd2
	rra			;4cd4
	rrc h		;4cd5
	rra			;4cd7
	rrc h		;4cd8
	rra			;4cda
	ld (0e07bh),a		;4cdb   ; 0xE07B scroll: fila de casillas de arriba
	ld iy,0e740h		;4cde   ; los 10 objetos de 0xE740 (16 bytes)
	ld de,00010h		;4ce2
	ld b,00ah		;4ce5
L_4CE7:
	ld a,(iy+004h)		;4ce7
	and a			;4cea
	jr z,L_4CF0		;4ceb
	inc (iy+00ah)		;4ced
L_4CF0:
	add iy,de		;4cf0
	djnz L_4CE7		;4cf2
	ld iy,0cc00h		;4cf4   ; los 16 de 0xCC00 (32 bytes)
	ld de,00020h		;4cf8
	ld b,010h		;4cfb
L_4CFD:
	ld a,(iy+004h)		;4cfd
	and a			;4d00
	jr z,L_4D06		;4d01
	inc (iy+00ah)		;4d03
L_4D06:
	add iy,de		;4d06
	djnz L_4CFD		;4d08
	ld iy,0e900h		;4d0a   ; los 16 de 0xE900 (16 bytes; la Y en +0)
	ld de,00010h		;4d0e
	ld b,010h		;4d11
L_4D13:
	ld a,(iy+004h)		;4d13
	and a			;4d16
	jr z,L_4D1C		;4d17
	inc (iy+000h)		;4d19
L_4D1C:
	add iy,de		;4d1c
	djnz L_4D13		;4d1e
	ld a,(0e043h)		;4d20   ; cada 8 lineas (una casilla) 0xE033 = 0
	inc a			;4d23
	ld (0e043h),a		;4d24   ; 0xE043 lineas de scroll dentro de la casilla
	cp 008h		;4d27
	ret c			;4d29
	xor a			;4d2a
	ld (0e043h),a		;4d2b   ; 0xE043 lineas de scroll dentro de la casilla
	ld (0e033h),a		;4d2e   ; 0xE033 tira de la fila que entra (0-8)
	ret			;4d31
baja_pantalla:		; Lo contrario: baja todo una linea
	ld a,(0e078h)		;4d32   ; 0xE078 R#23: scroll vertical
	inc a			;4d35
	ld (0e078h),a		;4d36   ; 0xE078 R#23: scroll vertical
	ld hl,(0e079h)		;4d39   ; 0xE079 scroll: lineas (palabra)
	dec hl			;4d3c
	ld (0e079h),hl		;4d3d   ; 0xE079 scroll: lineas (palabra)
	ld a,l			;4d40
	rrc h		;4d41
	rra			;4d43
	rrc h		;4d44
	rra			;4d46
	rrc h		;4d47
	rra			;4d49
	ld (0e07bh),a		;4d4a   ; 0xE07B scroll: fila de casillas de arriba
	ld iy,0e740h		;4d4d   ; 0xE740 objetos del tablero
	ld de,00010h		;4d51
	ld b,00ah		;4d54
L_4D56:
	ld a,(iy+004h)		;4d56
	and a			;4d59
	jr z,L_4D5F		;4d5a
	dec (iy+00ah)		;4d5c
L_4D5F:
	add iy,de		;4d5f
	djnz L_4D56		;4d61
	ld iy,0cc00h		;4d63   ; 0xCC00 objetos (16 x 32 bytes)
	ld de,00020h		;4d67
	ld b,010h		;4d6a
L_4D6C:
	ld a,(iy+004h)		;4d6c
	and a			;4d6f
	jr z,L_4D75		;4d70
	dec (iy+00ah)		;4d72
L_4D75:
	add iy,de		;4d75
	djnz L_4D6C		;4d77
	ld iy,0e900h		;4d79   ; 0xE900 objetos (16 x 16 bytes)
	ld de,00010h		;4d7d
	ld b,010h		;4d80
L_4D82:
	ld a,(iy+004h)		;4d82
	and a			;4d85
	jr z,L_4D8B		;4d86
	dec (iy+000h)		;4d88
L_4D8B:
	add iy,de		;4d8b
	djnz L_4D82		;4d8d
	ld a,(0e043h)		;4d8f   ; 0xE043 lineas de scroll dentro de la casilla
	dec a			;4d92
	ld (0e043h),a		;4d93   ; 0xE043 lineas de scroll dentro de la casilla
	cp 0ffh		;4d96
	ret nz			;4d98
	ld a,007h		;4d99
	ld (0e043h),a		;4d9b   ; 0xE043 lineas de scroll dentro de la casilla
	xor a			;4d9e
	ld (0e033h),a		;4d9f   ; 0xE033 tira de la fila que entra (0-8)
	ret			;4da2
pon_r23:		; R#23 (scroll vertical) = 0xE078
	di			;4da3
	ld a,(00007h)		;4da4   ; 0x0007 puerto del VDP de la BIOS
	inc a			;4da7   ; +1: el de control
	ld c,a			;4da8   ; en C
	ld a,(0e078h)		;4da9   ; 0xE078 R#23: scroll vertical
	out (c),a		;4dac
	ld a,097h		;4dae
	out (c),a		;4db0
	ret			;4db2
huerfano_r23_cero:		; Codigo sin llamar (igual que el de arriba): R#23 = 0
	di			;4db3
	ld a,(00007h)		;4db4   ; 0x0007 puerto del VDP de la BIOS
	inc a			;4db7   ; +1: el de control
	ld c,a			;4db8   ; en C
	xor a			;4db9
	out (c),a		;4dba
	ld a,097h		;4dbc
	out (c),a		;4dbe
	ret			;4dc0
huerfano_vida_menos:		; Codigo sin llamar: sonido 4 y una vida menos (0xE011, BCD); sin vidas, 0xE61B = 1
	ld a,004h		;4dc1   ; efecto 0x04
	call pide_sonido		;4dc3   ; pide_sonido: Efecto A
	ld a,(0e011h)		;4dc6   ; 0xE011 vidas de reserva (BCD)
	and a			;4dc9
	jr z,L_4DD4		;4dca
	sub 001h		;4dcc   ; - 1
	daa			;4dce   ; en BCD
	ld (0e011h),a		;4dcf   ; 0xE011 vidas de reserva (BCD)
	and a			;4dd2
	ret nz			;4dd3
L_4DD4:
	inc a			;4dd4
	ld (0e61bh),a		;4dd5   ; 0xE61B vida perdida o tiempo acabado
	ret			;4dd8
huerfano_vida_mas:		; Codigo sin llamar: una vida mas (0xE011, BCD)
	ld a,(0e011h)		;4dd9   ; 0xE011 vidas de reserva (BCD)
	add a,001h		;4ddc   ; + 1
	daa			;4dde   ; en BCD
	ld (0e011h),a		;4ddf   ; 0xE011 vidas de reserva (BCD)
	ret			;4de2
pon_paleta:		; Paleta A de la tabla de b0:4E2D: a 0xE23D y copiada en 0xE660 (en contrarreloj, todo a 0 para encenderla poco a poco)
	ld hl,04e2dh		;4de3
	add a,a			;4de6   ; x2: palabras
	add a,l			;4de7   ; HL + A
	jr nc,L_4DEB		;4de8
	inc h			;4dea
L_4DEB:
	ld l,a			;4deb
	ld e,(hl)			;4dec
	inc hl			;4ded
	ld d,(hl)			;4dee
	ex de,hl			;4def
	ld (0e23dh),hl		;4df0   ; 0xE23D paleta de destino (puntero)
	ld a,(0e019h)		;4df3   ; 0xE019 fase de bonificacion (contrarreloj)
	and a			;4df6
	jr z,L_4E05		;4df7
	ld hl,0e660h		;4df9   ; 0xE660 paleta en RAM (16 x 2)
	ld b,020h		;4dfc
L_4DFE:
	ld (hl),000h		;4dfe
	inc hl			;4e00
	djnz L_4DFE		;4e01
	jr manda_paleta		;4e03
L_4E05:
	ld hl,(0e23dh)		;4e05   ; 0xE23D paleta de destino (puntero)
	ld de,0e660h		;4e08   ; 0xE660 paleta en RAM (16 x 2)
	ld bc,00020h		;4e0b
	ldir		;4e0e
manda_paleta:		; Los 16 colores de 0xE660 al VDP (R#16 = 0 y 32 bytes por el puerto 0x9A)
	ld hl,0e660h		;4e10   ; 0xE660 paleta en RAM (16 x 2)
	ld d,000h		;4e13
	ld a,(00007h)		;4e15   ; 0x0007 puerto del VDP de la BIOS
	ld c,a			;4e18
	inc c			;4e19
	di			;4e1a
	xor a			;4e1b
	out (c),a		;4e1c
	ld a,090h		;4e1e
	out (c),a		;4e20
	inc c			;4e22
	ld b,020h		;4e23
L_4E25:
	outi		;4e25
	outi		;4e27
	jr nz,L_4E25		;4e29
	ei			;4e2b
	ret			;4e2c

; ----------------------------------------------------------------------
; DATOS paletas: Las 16 paletas: punteros a sus 32 bytes; la 15 (la de la
;   presentacion) apunta a b01:78C9, el principio de camino_presentacion: esos
;   32 bytes son a la vez paleta y pasos del camino
;   0x4e2d..0x4e4d  (32 bytes)
DATA_paletas:
	defw 04e4dh	; 4e2d  -> DATA_paletas_datos
	defw 04e6dh	; 4e2f
	defw 04e8dh	; 4e31
	defw 04eadh	; 4e33
	defw 04ecdh	; 4e35
	defw 04eedh	; 4e37
	defw 04f0dh	; 4e39
	defw 04fcdh	; 4e3b
	defw 04f2dh	; 4e3d
	defw 04f4dh	; 4e3f
	defw 04f6dh	; 4e41
	defw 04f8dh	; 4e43
	defw 04fadh	; 4e45
	defw 04fedh	; 4e47
	defw 04fedh	; 4e49
	defw 078c9h	; 4e4b

; ----------------------------------------------------------------------
; DATOS paletas_datos: Los colores de las paletas (16 x 2 bytes: rojo*16 +
;   azul, verde)
;   0x4e4d..0x500d  (448 bytes)
DATA_paletas_datos:
	defb 020h,001h	; 4e4d
	defb 031h,001h	; 4e4f
	defb 041h,001h	; 4e51
	defb 051h,001h	; 4e53
	defb 064h,005h	; 4e55
	defb 074h,004h	; 4e57
	defb 063h,004h	; 4e59
	defb 073h,003h	; 4e5b
	defb 073h,002h	; 4e5d
	defb 033h,006h	; 4e5f
	defb 044h,004h	; 4e61
	defb 033h,005h	; 4e63
	defb 011h,004h	; 4e65
	defb 022h,002h	; 4e67
	defb 077h,007h	; 4e69
	defb 000h,000h	; 4e6b
	defb 010h,003h	; 4e6d
	defb 021h,004h	; 4e6f
	defb 032h,005h	; 4e71
	defb 070h,006h	; 4e73
	defb 015h,001h	; 4e75
	defb 027h,002h	; 4e77
	defb 027h,004h	; 4e79
	defb 071h,001h	; 4e7b
	defb 055h,006h	; 4e7d
	defb 062h,003h	; 4e7f
	defb 041h,002h	; 4e81
	defb 070h,006h	; 4e83
	defb 072h,001h	; 4e85
	defb 030h,000h	; 4e87
	defb 077h,007h	; 4e89
	defb 000h,000h	; 4e8b
	defb 030h,000h	; 4e8d
	defb 053h,005h	; 4e8f
	defb 030h,004h	; 4e91
	defb 071h,004h	; 4e93
	defb 060h,003h	; 4e95
	defb 074h,004h	; 4e97
	defb 073h,003h	; 4e99
	defb 060h,000h	; 4e9b
	defb 042h,003h	; 4e9d
	defb 031h,002h	; 4e9f
	defb 020h,001h	; 4ea1
	defb 073h,005h	; 4ea3
	defb 027h,002h	; 4ea5
	defb 037h,004h	; 4ea7
	defb 077h,007h	; 4ea9
	defb 000h,000h	; 4eab
	defb 000h,004h	; 4ead
	defb 000h,003h	; 4eaf
	defb 000h,002h	; 4eb1
	defb 061h,003h	; 4eb3
	defb 050h,002h	; 4eb5
	defb 057h,005h	; 4eb7
	defb 037h,004h	; 4eb9
	defb 060h,000h	; 4ebb
	defb 041h,001h	; 4ebd
	defb 031h,001h	; 4ebf
	defb 020h,000h	; 4ec1
	defb 073h,005h	; 4ec3
	defb 027h,002h	; 4ec5
	defb 044h,004h	; 4ec7
	defb 077h,007h	; 4ec9
	defb 000h,000h	; 4ecb
	defb 074h,004h	; 4ecd
	defb 055h,005h	; 4ecf
	defb 033h,003h	; 4ed1
	defb 022h,002h	; 4ed3
	defb 011h,001h	; 4ed5
	defb 073h,003h	; 4ed7
	defb 062h,002h	; 4ed9
	defb 060h,000h	; 4edb
	defb 034h,003h	; 4edd
	defb 023h,002h	; 4edf
	defb 012h,001h	; 4ee1
	defb 073h,005h	; 4ee3
	defb 027h,002h	; 4ee5
	defb 003h,005h	; 4ee7
	defb 077h,007h	; 4ee9
	defb 000h,000h	; 4eeb
	defb 041h,002h	; 4eed
	defb 074h,005h	; 4eef
	defb 073h,003h	; 4ef1
	defb 003h,007h	; 4ef3
	defb 000h,004h	; 4ef5
	defb 017h,006h	; 4ef7
	defb 017h,003h	; 4ef9
	defb 060h,000h	; 4efb
	defb 042h,003h	; 4efd
	defb 031h,002h	; 4eff
	defb 020h,001h	; 4f01
	defb 073h,005h	; 4f03
	defb 027h,002h	; 4f05
	defb 056h,003h	; 4f07
	defb 077h,007h	; 4f09
	defb 000h,000h	; 4f0b
	defb 071h,003h	; 4f0d
	defb 073h,003h	; 4f0f
	defb 042h,005h	; 4f11
	defb 022h,004h	; 4f13
	defb 000h,003h	; 4f15
	defb 056h,002h	; 4f17
	defb 034h,001h	; 4f19
	defb 060h,000h	; 4f1b
	defb 052h,003h	; 4f1d
	defb 041h,002h	; 4f1f
	defb 030h,001h	; 4f21
	defb 073h,005h	; 4f23
	defb 026h,001h	; 4f25
	defb 036h,005h	; 4f27
	defb 077h,007h	; 4f29
	defb 000h,000h	; 4f2b
	defb 030h,000h	; 4f2d
	defb 037h,004h	; 4f2f
	defb 015h,001h	; 4f31
	defb 072h,005h	; 4f33
	defb 060h,003h	; 4f35
	defb 074h,004h	; 4f37
	defb 073h,003h	; 4f39
	defb 061h,001h	; 4f3b
	defb 024h,002h	; 4f3d
	defb 013h,001h	; 4f3f
	defb 002h,000h	; 4f41
	defb 073h,005h	; 4f43
	defb 026h,001h	; 4f45
	defb 037h,004h	; 4f47
	defb 077h,007h	; 4f49
	defb 000h,000h	; 4f4b
	defb 066h,005h	; 4f4d
	defb 044h,003h	; 4f4f
	defb 033h,002h	; 4f51
	defb 060h,004h	; 4f53
	defb 050h,003h	; 4f55
	defb 057h,005h	; 4f57
	defb 037h,004h	; 4f59
	defb 060h,000h	; 4f5b
	defb 043h,002h	; 4f5d
	defb 032h,001h	; 4f5f
	defb 021h,001h	; 4f61
	defb 073h,005h	; 4f63
	defb 027h,002h	; 4f65
	defb 044h,004h	; 4f67
	defb 077h,007h	; 4f69
	defb 000h,000h	; 4f6b
	defb 074h,006h	; 4f6d
	defb 055h,006h	; 4f6f
	defb 033h,004h	; 4f71
	defb 022h,003h	; 4f73
	defb 011h,002h	; 4f75
	defb 072h,006h	; 4f77
	defb 061h,004h	; 4f79
	defb 060h,000h	; 4f7b
	defb 042h,003h	; 4f7d
	defb 031h,002h	; 4f7f
	defb 020h,001h	; 4f81
	defb 073h,005h	; 4f83
	defb 027h,002h	; 4f85
	defb 003h,005h	; 4f87
	defb 077h,007h	; 4f89
	defb 000h,000h	; 4f8b
	defb 041h,002h	; 4f8d
	defb 055h,007h	; 4f8f
	defb 044h,005h	; 4f91
	defb 073h,003h	; 4f93
	defb 052h,002h	; 4f95
	defb 046h,004h	; 4f97
	defb 034h,003h	; 4f99
	defb 060h,000h	; 4f9b
	defb 041h,002h	; 4f9d
	defb 030h,001h	; 4f9f
	defb 020h,000h	; 4fa1
	defb 073h,005h	; 4fa3
	defb 027h,002h	; 4fa5
	defb 056h,003h	; 4fa7
	defb 077h,007h	; 4fa9
	defb 000h,000h	; 4fab
	defb 060h,004h	; 4fad
	defb 073h,002h	; 4faf
	defb 047h,006h	; 4fb1
	defb 025h,004h	; 4fb3
	defb 003h,002h	; 4fb5
	defb 033h,005h	; 4fb7
	defb 022h,004h	; 4fb9
	defb 060h,000h	; 4fbb
	defb 042h,003h	; 4fbd
	defb 031h,002h	; 4fbf
	defb 020h,001h	; 4fc1
	defb 073h,005h	; 4fc3
	defb 027h,002h	; 4fc5
	defb 036h,005h	; 4fc7
	defb 077h,007h	; 4fc9
	defb 000h,000h	; 4fcb
	defb 060h,004h	; 4fcd
	defb 071h,006h	; 4fcf
	defb 033h,007h	; 4fd1
	defb 022h,004h	; 4fd3
	defb 000h,003h	; 4fd5
	defb 047h,003h	; 4fd7
	defb 025h,001h	; 4fd9
	defb 060h,000h	; 4fdb
	defb 042h,003h	; 4fdd
	defb 031h,002h	; 4fdf
	defb 020h,001h	; 4fe1
	defb 073h,005h	; 4fe3
	defb 027h,002h	; 4fe5
	defb 013h,001h	; 4fe7
	defb 077h,007h	; 4fe9
	defb 000h,000h	; 4feb
	defb 000h,000h	; 4fed
	defb 054h,005h	; 4fef
	defb 043h,004h	; 4ff1
	defb 032h,003h	; 4ff3
	defb 021h,002h	; 4ff5
	defb 042h,005h	; 4ff7
	defb 062h,004h	; 4ff9
	defb 060h,000h	; 4ffb
	defb 031h,004h	; 4ffd
	defb 071h,006h	; 4fff
	defb 023h,001h	; 5001
	defb 073h,005h	; 5003
	defb 027h,002h	; 5005
	defb 040h,002h	; 5007
	defb 077h,007h	; 5009
	defb 000h,000h	; 500b

; ======================================================================
; CODIGO 0x500d..0x506d  (96 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== Graficos a la VRAM =====
; ----------------------------------------------------------------------
graficos_a_0:		; Descomprime el banco A (en 0x6000) en la pagina 3 de la VRAM, a partir de la Y 0x00
	ld (0e01ch),a		;500d   ; 0xE01C banco puesto en 0x6000
	ld (06800h),a		;5010   ; mapper: ventana 0x6000
	ld hl,06000h		;5013
	xor a			;5016
	ld (0e01eh),a		;5017   ; 0xE01E Y de destino de los graficos (pagina 3)
	jp descomprime		;501a   ; descomprime: La orden HMMC de b0
graficos_a_40:		; Igual, a partir de la Y 0x40
	ld (0e01ch),a		;501d   ; 0xE01C banco puesto en 0x6000
	ld (06800h),a		;5020   ; mapper: ventana 0x6000
	ld hl,06000h		;5023
	ld a,040h		;5026
	ld (0e01eh),a		;5028   ; 0xE01E Y de destino de los graficos (pagina 3)
	jp descomprime		;502b   ; descomprime: La orden HMMC de b0
graficos_a_80:		; Igual, a partir de la Y 0x80
	ld (0e01ch),a		;502e   ; 0xE01C banco puesto en 0x6000
	ld (06800h),a		;5031   ; mapper: ventana 0x6000
	ld hl,06000h		;5034
	ld a,080h		;5037
	ld (0e01eh),a		;5039   ; 0xE01E Y de destino de los graficos (pagina 3)
	jp descomprime		;503c   ; descomprime: La orden HMMC de b0
graficos_a_c0:		; Igual, a partir de la Y 0xC0
	ld (0e01ch),a		;503f   ; 0xE01C banco puesto en 0x6000
	ld (06800h),a		;5042   ; mapper: ventana 0x6000
	ld hl,06000h		;5045
	ld a,0c0h		;5048
	ld (0e01eh),a		;504a   ; 0xE01E Y de destino de los graficos (pagina 3)
descomprime:		; La orden HMMC de b0:506D con la Y de 0xE01E y los bytes de HL (b0:5078); despues el banco 1 en 0x6000
	push hl			;504d
	ld hl,0506dh		;504e
	ld de,0e650h		;5051   ; 0xE650 orden del VDP (R#32-R#46)
	ld bc,0000bh		;5054
	ldir		;5057
	ld a,(0e01eh)		;5059   ; 0xE01E Y de destino de los graficos (pagina 3)
	ld (0e652h),a		;505c   ; 0xE652 orden: Y de origen
	pop hl			;505f
	call hmmc		;5060   ; hmmc: HMMC
	ld a,001h		;5063
	ld (0e01ch),a		;5065   ; 0xE01C banco puesto en 0x6000
	ld (06800h),a		;5068   ; mapper: ventana 0x6000
	ei			;506b
	ret			;506c

; ----------------------------------------------------------------------
; DATOS orden_hmmc_pagina3: La orden del VDP (R#36-R#46) que pinta 256 x 64 en
;   la pagina 3 (Y = 0x300 + 0xE652)
;   0x506d..0x5078  (11 bytes)
DATA_orden_hmmc_pagina3:
	defb 000h,000h,000h,003h,000h,001h,040h,000h,000h,000h,0f0h	; 506d  ......@....

; ======================================================================
; CODIGO 0x5078..0x5112  (154 bytes)
; ======================================================================


hmmc:		; HMMC: manda los 11 registros de 0xE650 (desde R#36) con el primer byte de HL en R#44, y los demas por R#44 mientras el VDP los pida
	di			;5078
	ld a,(hl)			;5079
	ld (0e658h),a		;507a   ; 0xE658 orden: color / primer byte
	inc hl			;507d
	push hl			;507e
	ld a,(00007h)		;507f   ; 0x0007 puerto del VDP de la BIOS
	inc a			;5082   ; +1: el de control
	ld c,a			;5083   ; en C
	ld a,024h		;5084
	out (c),a		;5086
	ld a,091h		;5088
	out (c),a		;508a
	ld b,00bh		;508c
	ld hl,0e650h		;508e   ; 0xE650 orden del VDP (R#32-R#46)
	inc c			;5091
	inc c			;5092
	otir		;5093
	dec c			;5095
	dec c			;5096
	pop hl			;5097
L_5098:
	ld a,002h		;5098   ; S#2: TR (bit 7) pide otro byte; CE (bit 0) a 0, acabado
	out (c),a		;509a   ; dato
	ld a,08fh		;509c   ; R#15
	out (c),a		;509e
	in a,(c)		;50a0
	bit 0,a		;50a2
	jr z,L_50B2		;50a4
	bit 7,a		;50a6
	jr z,L_5098		;50a8
	outi		;50aa
	ld a,0ach		;50ac
	out (c),a		;50ae
	jr L_5098		;50b0
L_50B2:
	xor a			;50b2
	out (c),a		;50b3   ; dato
	ld a,08fh		;50b5   ; R#15
	out (c),a		;50b7
	ret			;50b9
orden_letras:		; Copia en 0xE650 la orden de b0:5112 (HMMM de 8 x 8: una letra de la pagina 3 a la pantalla)
	push bc			;50ba   ; guarda BC, DE y HL
	push de			;50bb
	push hl			;50bc
	ld hl,05112h		;50bd   ; la orden de b0:5112 (15 bytes)
	ld de,0e650h		;50c0   ; 0xE650 orden del VDP (R#32-R#46)
	ld bc,0000fh		;50c3
	ldir		;50c6   ; a 0xE650
	pop hl			;50c8
	pop de			;50c9
	pop bc			;50ca
	ret			;50cb
orden_letras_98:		; La misma con la Y de origen 0x98
	call orden_letras		;50cc   ; orden_letras: Copia en 0xE650 la orden de b0
	ld a,098h		;50cf
	ld (0e65eh),a		;50d1   ; 0xE65E orden: Y de origen (letras)
	ret			;50d4
letra:		; La letra A en la casilla HL (32 columnas, fila = HL / 32): de la pagina 3 (X = (A & 0x1F) * 8, Y = 0xE032 + (A & 0xE0) / 4)
	push de			;50d5   ; guarda los registros
	push hl			;50d6
	push bc			;50d7
	push af			;50d8
	ld a,l			;50d9   ; la casilla HL: fila (HL / 32) * 8 = Y de destino
	and 0e0h		;50da   ; la parte de fila de L
	rrc h		;50dc   ; HL / 4: la fila * 8
	rra			;50de
	rrc h		;50df
	rra			;50e1
	ld (0e656h),a		;50e2   ; 0xE656 orden: Y de destino
	ld a,h			;50e5   ; la pagina en 0xE657
	ld (0e657h),a		;50e6
	ld a,l			;50e9   ; columna * 8 = X de destino
	and 01fh		;50ea   ; la columna
	rlca			;50ec   ; x2
	rlca			;50ed   ; x4
	rlca			;50ee   ; x8
	ld (0e654h),a		;50ef   ; X de destino
	pop af			;50f2   ; la letra A
	ld l,a			;50f3
	and 0e0h		;50f4   ; fila de la letra (A / 32) * 8 + 0xE032 = Y de origen
	rrca			;50f6   ; / 4: la fila de la letra * 8
	rrca			;50f7
	ld h,a			;50f8
	ld a,(0e032h)		;50f9   ; + la Y de las letras
	add a,h			;50fc
	ld (0e652h),a		;50fd   ; 0xE652 orden: Y de origen
	ld a,l			;5100   ; columna de la letra * 8 = X de origen
	and 01fh		;5101   ; la columna de la letra
	rlca			;5103   ; x2
	rlca			;5104   ; x4
	rlca			;5105   ; x8
	ld (0e650h),a		;5106   ; X de origen
	ld b,020h		;5109   ; la orden desde R#32
	call orden_vdp		;510b   ; orden_vdp: Manda al VDP la orden de 0xE650 desde el registro B
	pop bc			;510e
	pop hl			;510f
	pop de			;5110
	ret			;5111

; ----------------------------------------------------------------------
; DATOS orden_hmmm_letra: La orden HMMM de 8 x 8 de las letras (15 bytes)
;   0x5112..0x5121  (15 bytes)
DATA_orden_hmmm_letra:
	defb 000h,000h,000h,003h,000h,000h,000h,000h,008h,000h,008h,000h,000h,000h,0d0h	; 5112  ...............

; ======================================================================
; CODIGO 0x5121..0x5134  (19 bytes)
; ======================================================================


L_5121:
	ld a,0c0h		;5121
	ld (0e032h),a		;5123   ; 0xE032 Y de las letras en la pagina 3
	call orden_letras		;5126   ; orden_letras: Copia en 0xE650 la orden de b0
texto:		; Las letras de DE en la casilla HL, seguidas, hasta 0xFF
	ld a,(de)			;5129
	cp 0ffh		;512a
	ret z			;512c
	call letra		;512d   ; letra: La letra A en la casilla HL
	inc de			;5130
	inc hl			;5131
	jr texto		;5132

; ----------------------------------------------------------------------
; DATOS textos_cortos: Letreros cortos (letras del juego, 0xFF al final)
;   0x5134..0x514e  (26 bytes)
DATA_textos_cortos:
	defb 0afh,03ah,040h,0e6h,03ah,040h,0e6h,0feh,008h,038h,0f9h,0afh,032h,040h,0e6h,01ah	; 5134  .:@.:@...8..2@..
	defb 0feh,0ffh,0c8h,0cdh,0d5h,050h,013h,023h,018h,0eah	; 5144  .....P.#..

; ======================================================================
; CODIGO 0x514e..0x53d2  (644 bytes)
; ======================================================================


borra_todo:		; Pantalla apagada y a cero 0xE018-0xE067 y 0xC000-0xCFFF
	call 00041h		;514e   ; BIOS DISSCR - Inhibits the screen display
	ld hl,0e018h		;5151   ; 0xE018 interrupciones anidadas
	ld bc,00050h		;5154
L_5157:
	ld (hl),000h		;5157   ; 0xE018 + BC a cero, byte a byte
	inc hl			;5159
	dec bc			;515a
	ld a,c			;515b   ; hasta BC = 0
	or b			;515c
	jr nz,L_5157		;515d
	ld hl,0c000h		;515f   ; y 0xC000-0xCFFF
	ld bc,01000h		;5162
L_5165:
	ld (hl),000h		;5165   ; a cero
	inc hl			;5167
	dec bc			;5168
	ld a,c			;5169   ; hasta BC = 0
	or b			;516a
	jr nz,L_5165		;516b
	ld hl,0c000h		;516d   ; otra vez 0xC000-0xC3FF
	ld bc,00400h		;5170
L_5173:
	ld (hl),000h		;5173   ; a cero
	inc hl			;5175
	dec bc			;5176
	ld a,c			;5177   ; hasta BC = 0
	or b			;5178
	jr nz,L_5173		;5179
quita_sprites:		; Los 8 sprites de 0xE700 fuera (Y = 0xEC), objetos a cero y pulsaciones borradas
	ld iy,0e700h		;517b   ; 0xE700 objetos-sprite (32 x 16 bytes)
	ld b,008h		;517f
	ld de,00010h		;5181
L_5184:
	ld (iy+000h),0ech		;5184   ; sprite fuera (Y 0xEC)
	add iy,de		;5188
	djnz L_5184		;518a
	call borra_objetos		;518c   ; borra_objetos: A cero 0xE740-0xE8FF y 0xCC00-0xCFFF, y los 32 sprites de 0xE700 fuera
	xor a			;518f
	ld (0e60ah),a		;5190   ; 0xE60A demo: corta (boton A)
	ld (0e600h),a		;5193   ; 0xE600 J1 boton A (pulsado ahora)
	ld (0e602h),a		;5196   ; 0xE602 J1 boton B (pulsado ahora)
	ld (0e604h),a		;5199   ; 0xE604 J2 boton A (pulsado ahora)
	ld (0e606h),a		;519c   ; 0xE606 J2 boton B (pulsado ahora)
	ld (0e608h),a		;519f   ; 0xE608 demo: boton B
	ld (0e618h),a		;51a2   ; 0xE618 palanca del jugador que se mueve
	ret			;51a5
borra_vram:		; Las paginas 0 y 1 de la VRAM (0x0000-0x7FFF) a 0
	ld hl,00000h		;51a6
	ld bc,08000h		;51a9
	xor a			;51ac
	jp 0016bh		;51ad   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
borra_e900:		; Los 16 objetos de 0xE900 a cero
	ld hl,0e900h		;51b0   ; 0xE900 objetos (16 x 16 bytes)
	ld b,000h		;51b3
L_51B5:
	ld (hl),000h		;51b5
	inc hl			;51b7
	djnz L_51B5		;51b8
	ret			;51ba
borra_objetos:		; A cero 0xE740-0xE8FF y 0xCC00-0xCFFF, y los 32 sprites de 0xE700 fuera (Y = 0xEC)
	ld hl,0e740h		;51bb   ; 0xE740 objetos del tablero
	ld bc,001c0h		;51be
L_51C1:
	ld (hl),000h		;51c1
	inc hl			;51c3
	dec bc			;51c4
	ld a,c			;51c5
	or b			;51c6
	jr nz,L_51C1		;51c7
	ld hl,0cc00h		;51c9   ; 0xCC00 objetos (16 x 32 bytes)
	ld bc,00400h		;51cc
L_51CF:
	ld (hl),000h		;51cf
	inc hl			;51d1
	dec bc			;51d2
	ld a,c			;51d3
	or b			;51d4
	jr nz,L_51CF		;51d5
	ld hl,0e700h		;51d7   ; 0xE700 objetos-sprite (32 x 16 bytes)
	ld b,020h		;51da
	ld de,00010h		;51dc
L_51DF:
	ld (hl),0ech		;51df
	add hl,de			;51e1
	djnz L_51DF		;51e2
	ret			;51e4
huerfano_borra_32:		; Codigo sin llamar (ni call, ni jp, ni puntero en la ROM): borra los 32 bytes de IY y quita sus dos sprites
	push iy		;51e5
	pop hl			;51e7   ; HL = la ficha
	ld b,020h		;51e8
L_51EA:
	ld (hl),000h		;51ea
	inc hl			;51ec
	djnz L_51EA		;51ed
	ld (iy+000h),0ech		;51ef   ; sprite fuera (Y 0xEC)
	ld (iy+010h),0ech		;51f3
	ret			;51f7
huerfano_cerca_y:		; Codigo sin llamar: Cy si (Y de IY - Y de IX) esta entre B y C
	ld a,(iy+000h)		;51f8
	sub (ix+000h)		;51fb
L_51FE:
	cp b			;51fe
	ret c			;51ff
	cp c			;5200
	jr c,L_5205		;5201
	scf			;5203   ; Cy = 1
	ret			;5204
L_5205:
	xor a			;5205
	ret			;5206
huerfano_cerca_x:		; Codigo sin llamar (ni call, ni jp, ni puntero en los bancos de codigo): lo mismo con la X
	ld a,(iy+001h)		;5207
	sub (ix+001h)		;520a
	jr L_51FE		;520d

; ----------------------------------------------------------------------
; ===== Los dibujos de los sprites =====
; ----------------------------------------------------------------------
carga_sprites:		; Los patrones de sprites de la fase: comunes del banco 7, los del jugador segun 0xE025, los de la fase y los colores
	ld a,007h		;520f   ; banco 7 en 0x6000: los patrones de 0x6000 a VRAM 0xF000 (64 dibujos de 8 x 8)
	ld (0e01ch),a		;5211   ; 0xE01C banco puesto en 0x6000
	ld (06800h),a		;5214   ; mapper: ventana 0x6000
	ld hl,06000h		;5217
	ld de,0f000h		;521a
	ld bc,00200h		;521d
	call 0005ch		;5220   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld a,(0e025h)		;5223   ; 0xE025 elige el traje de los jugadores: 0 (b7:6200/6380), 1 (b7:6280/6400), 2 (b7:6300/6480)
	and a			;5226
	jr nz,L_5243		;5227
	ld hl,06200h		;5229
	ld de,0f200h		;522c
	ld bc,00080h		;522f
	call 0005ch		;5232   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,06380h		;5235
	ld de,0f280h		;5238
	ld bc,00080h		;523b
	call 0005ch		;523e   ; BIOS LDIRVM - Block transfers to VRAM from memory
	jr L_5279		;5241
L_5243:
	cp 001h		;5243
	jr nz,L_5261		;5245
	ld hl,06280h		;5247
	ld de,0f200h		;524a
	ld bc,00080h		;524d
	call 0005ch		;5250   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,06400h		;5253
	ld de,0f280h		;5256
	ld bc,00080h		;5259
	call 0005ch		;525c   ; BIOS LDIRVM - Block transfers to VRAM from memory
	jr L_5279		;525f
L_5261:
	ld hl,06300h		;5261
	ld de,0f200h		;5264
	ld bc,00080h		;5267
	call 0005ch		;526a   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,06480h		;526d
	ld de,0f280h		;5270
	ld bc,00080h		;5273
	call 0005ch		;5276   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_5279:
	ld hl,05df4h		;5279   ; 0xF300 los dibujos de b0:5DF4 (las bolas), 0xF380 y 0xF3A0 los de b7:6640 y b7:65C0
	ld de,0f300h		;527c
	ld bc,00080h		;527f
	call 0005ch		;5282   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,06640h		;5285
	ld de,0f380h		;5288
	ld bc,00020h		;528b
	call 0005ch		;528e   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,065c0h		;5291
	ld de,0f3a0h		;5294
	ld bc,00060h		;5297
	call 0005ch		;529a   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld a,(0e010h)		;529d   ; las fases 10, 20, 30, 40, 50 y 0x33 traen su jefe entero del banco 0x16 (b0:53A2)
	cp 009h		;52a0
	jp z,jefe_10		;52a2   ; jefe_10: El jefe de la fase 10
	cp 013h		;52a5
	jp z,jefe_20		;52a7   ; jefe_20: El de la 20
	cp 01dh		;52aa
	jp z,jefe_30		;52ac   ; jefe_30: El de la 30
	cp 027h		;52af
	jp z,jefe_40		;52b1   ; jefe_40: El de la 40
	cp 031h		;52b4
	jp z,jefe_50		;52b6   ; jefe_50: El de la 50
	cp 033h		;52b9
	jp z,jefe_33		;52bb   ; jefe_33: El de la fase 0x33
	ld hl,053d2h		;52be   ; si no, los cuatro bloques de 256 bytes de los enemigos de la fase: b0:53D2 da el juego, b0:5406 sus cuatro piezas
	add a,l			;52c1   ; HL + A
	jr nc,L_52C5		;52c2
	inc h			;52c4   ; acarreo
L_52C5:
	ld l,a			;52c5
	ld a,(hl)			;52c6
	add a,a			;52c7
	add a,a			;52c8
	ld hl,05406h		;52c9
	add a,l			;52cc   ; HL + A
	jr nc,L_52D0		;52cd
	inc h			;52cf   ; acarreo
L_52D0:
	ld l,a			;52d0
	ld de,0f400h		;52d1
	ld b,004h		;52d4
L_52D6:
	push bc			;52d6
	push hl			;52d7
	ld a,(hl)			;52d8   ; el numero de la pieza; 0: hueco
	and a			;52d9
	jr z,L_530B		;52da
	cp 00bh		;52dc   ; las piezas 0x0B y 0x0C son de 512 bytes
	jr z,L_52E9		;52de
	cp 00ch		;52e0
	jr z,L_52E9		;52e2
	ld bc,00100h		;52e4   ; 256 bytes
	jr L_52EC		;52e7
L_52E9:
	ld bc,00200h		;52e9
L_52EC:
	dec a			;52ec   ; pieza n: su puntero en b0:5442
	add a,a			;52ed
	ld hl,05442h		;52ee
	add a,l			;52f1   ; HL + A
	jr nc,L_52F5		;52f2
	inc h			;52f4   ; acarreo
L_52F5:
	ld l,a			;52f5
	push de			;52f6
	ld e,(hl)			;52f7
	inc hl			;52f8
	ld d,(hl)			;52f9
	ex de,hl			;52fa
	pop de			;52fb
	call 0005ch		;52fc   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_52FF:
	ld bc,00100h		;52ff   ; siguiente sitio de la VRAM: 256 mas alla
	add hl,bc			;5302
	ex de,hl			;5303
	pop hl			;5304
	pop bc			;5305
	inc hl			;5306   ; pieza siguiente; las cuatro
	djnz L_52D6		;5307
	jr sprites_copia		;5309
L_530B:
	ex de,hl			;530b
	jr L_52FF		;530c
sprites_copia:		; Copia la tabla de patrones de 0xF000 a 0xE800 (la otra mitad) y 0xE000 para el doble bufer de sprites
	ld hl,0f000h		;530e
	ld de,0c000h		;5311
	ld bc,00800h		;5314
	call 00059h		;5317   ; BIOS LDIRMV - Block transfers to memory from VRAM
	ld hl,0c000h		;531a
	ld de,0e800h		;531d
	ld bc,00800h		;5320
	call 0005ch		;5323   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0c000h		;5326
	ld de,0e000h		;5329   ; 0xE000 partida de verdad (1) o demo (0)
	ld bc,00400h		;532c
	call 0005ch		;532f   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld a,007h		;5332   ; los colores de 64 lineas (b7:6500) en las dos tablas de colores (0xE800 / 0xE000)
	ld (0e01ch),a		;5334   ; 0xE01C banco puesto en 0x6000
	ld (06800h),a		;5337   ; mapper: ventana 0x6000
	ld hl,06500h		;533a
	ld de,0e800h		;533d
	ld bc,000c0h		;5340
	call 0005ch		;5343   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,06500h		;5346
	ld de,0e000h		;5349   ; 0xE000 partida de verdad (1) o demo (0)
	ld bc,000c0h		;534c
	call 0005ch		;534f   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld a,016h		;5352   ; banco 0x16: 0x7400, 1 KB a VRAM 0xE400
	ld (0e01ch),a		;5354   ; 0xE01C banco puesto en 0x6000
	ld (06800h),a		;5357   ; mapper: ventana 0x6000
	ld hl,07400h		;535a
	ld de,0e400h		;535d
	ld bc,00400h		;5360
	call 0005ch		;5363   ; BIOS LDIRVM - Block transfers to VRAM from memory
colores_sprites:		; Los colores de los 28 sprites (b0:5472) en +3 de cada uno, y su tabla de colores de 16 lineas en 0xF800
	ld hl,05472h		;5366
	ld iy,0e743h		;5369
	ld de,00010h		;536d
	ld b,01ch		;5370
L_5372:
	ld a,(hl)			;5372
	ld (iy+000h),a		;5373
	add iy,de		;5376
	inc hl			;5378
	djnz L_5372		;5379
	ld hl,0c000h		;537b
	ld iy,0e700h		;537e   ; 0xE700 objetos-sprite (32 x 16 bytes)
	ld de,00010h		;5382
	ld c,020h		;5385
L_5387:
	ld a,(iy+003h)		;5387
	ld b,010h		;538a
L_538C:
	ld (hl),a			;538c   ; el color en las 16 lineas del sprite
	inc hl			;538d
	djnz L_538C		;538e
	add iy,de		;5390   ; siguiente objeto
	dec c			;5392
	jr nz,L_5387		;5393
	ld hl,0c000h		;5395   ; la tabla de colores de 0xC000 a la VRAM 0xF800 (512 bytes)
	ld de,0f800h		;5398
	ld bc,00200h		;539b
	call 0005ch		;539e   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ret			;53a1
jefe_10:		; El jefe de la fase 10: banco 0x16 desde 0x6000
	ld hl,06000h		;53a2
	jr jefe_carga		;53a5
jefe_20:		; El de la 20 (0x6400)
	ld hl,06400h		;53a7
	jr jefe_carga		;53aa
jefe_30:		; El de la 30 (0x6800)
	ld hl,06800h		;53ac
	jr jefe_carga		;53af
jefe_40:		; El de la 40 (0x6C00)
	ld hl,06c00h		;53b1
	jr jefe_carga		;53b4
jefe_50:		; El de la 50 (0x7000)
	ld hl,07000h		;53b6
	jr jefe_carga		;53b9
jefe_33:		; El de la fase 0x33 (0x7400)
	ld hl,07400h		;53bb
jefe_carga:		; 2 KB del banco 0x16 a VRAM 0xF400
	ld a,016h		;53be
	ld (0e01ch),a		;53c0   ; 0xE01C banco puesto en 0x6000
	ld (06800h),a		;53c3   ; mapper: ventana 0x6000
	ld de,0f400h		;53c6
	ld bc,00800h		;53c9
	call 0005ch		;53cc   ; BIOS LDIRVM - Block transfers to VRAM from memory
	jp sprites_copia		;53cf   ; sprites_copia: Copia la tabla de patrones de 0xF000 a 0xE800

; ----------------------------------------------------------------------
; DATOS enemigos_por_fase: El juego de enemigos de cada una de las 52 fases
;   (indice en b0:5406)
;   0x53d2..0x5406  (52 bytes)
DATA_enemigos_por_fase:
	defb 001h,001h,001h,001h,001h,001h,000h,000h,000h,000h,002h,003h,002h,002h,002h,002h	; 53d2  ................
	defb 003h,003h,003h,000h,004h,004h,004h,006h,004h,005h,005h,004h,004h,000h,00ah,008h	; 53e2  ................
	defb 00ah,007h,00ah,00ah,009h,007h,009h,000h,00dh,00bh,00dh,00dh,00dh,00bh,00dh,00dh	; 53f2  ................
	defb 00dh,000h,00eh,000h	; 5402

; ----------------------------------------------------------------------
; DATOS enemigos_juegos: Los juegos: cuatro piezas de 256 bytes cada uno (0 =
;   nada)
;   0x5406..0x5442  (60 bytes)
DATA_enemigos_juegos:
	defb 003h,012h,00fh,015h	; 5406
	defb 003h,012h,005h,016h	; 540a
	defb 004h,012h,00fh,007h	; 540e
	defb 00bh,000h,005h,001h	; 5412
	defb 00bh,000h,006h,00dh	; 5416
	defb 017h,008h,018h,00dh	; 541a
	defb 000h,013h,006h,00eh	; 541e
	defb 00ch,000h,010h,014h	; 5422
	defb 00ch,000h,006h,001h	; 5426
	defb 007h,009h,006h,001h	; 542a
	defb 007h,014h,006h,001h	; 542e
	defb 000h,008h,010h,00eh	; 5432
	defb 00ch,000h,018h,00ah	; 5436
	defb 00ch,000h,001h,00eh	; 543a
	defb 011h,013h,005h,001h	; 543e

; ----------------------------------------------------------------------
; DATOS enemigos_piezas: Punteros a las piezas de dibujos de enemigos
;   0x5442..0x5472  (48 bytes)
DATA_enemigos_piezas:
	defw 06680h	; 5442
	defw 06780h	; 5444
	defw 06800h	; 5446
	defw 06900h	; 5448
	defw 06a00h	; 544a
	defw 06b00h	; 544c
	defw 06c00h	; 544e
	defw 06d00h	; 5450
	defw 06e00h	; 5452
	defw 06f00h	; 5454
	defw 07000h	; 5456
	defw 07200h	; 5458
	defw 07400h	; 545a
	defw 07500h	; 545c
	defw 07600h	; 545e
	defw 07700h	; 5460
	defw 07800h	; 5462
	defw 07900h	; 5464
	defw 07a00h	; 5466
	defw 07b00h	; 5468
	defw 07c00h	; 546a
	defw 07d00h	; 546c
	defw 07e00h	; 546e
	defw 07f00h	; 5470

; ----------------------------------------------------------------------
; DATOS colores_sprites_tabla: Color de cada uno de los 28 sprites
;   0x5472..0x548e  (28 bytes)
DATA_colores_sprites_tabla:
	defb 00ch,00ch,00ch,00ch,00ch,00ch,007h,007h,007h,007h,006h,068h,006h,068h,006h,068h	; 5472  ...........h.h.h
	defb 006h,068h,006h,068h,006h,068h,006h,068h,006h,068h,006h,068h	; 5482  .h.h.h.h.h.h

; ----------------------------------------------------------------------
; DATOS relleno_548e: Cinco veces `06 68`: sin lectores (ni puntero ni lectura
;   en la cobertura)
;   0x548e..0x5498  (10 bytes)
DATA_relleno_548e:
	defb 006h,068h,006h,068h,006h,068h,006h,068h,006h,068h	; 548e  .h.h.h.h.h

; ======================================================================
; CODIGO 0x5498..0x555e  (198 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== Sprites a la VRAM =====
; ----------------------------------------------------------------------
manda_sprites:		; Los atributos de 0xE680 a la VRAM 0xFA00 (salta lo que hay debajo, de una version anterior)
	jr manda_sprites_de_verdad		;5498
sprites_viejo:		; Codigo saltado: ponia la Y de los cuatro primeros sprites con R#23 (0xE078 - 0x14)
	ld a,(0e078h)		;549a   ; 0xE078 R#23: scroll vertical
	add a,0ech		;549d
	cp 0d8h		;549f
	jr nz,L_54A5		;54a1
	ld a,0d7h		;54a3
L_54A5:
	ld (0e680h),a		;54a5   ; 0xE680 atributos de los sprites
	ld (0e684h),a		;54a8
	ld (0e688h),a		;54ab
	ld (0e68ch),a		;54ae
manda_sprites_de_verdad:		; 128 bytes de 0xE680 a VRAM 0xFA00 (b0:5DA3)
	ld de,0fa00h		;54b1
	ld hl,0e680h		;54b4   ; 0xE680 atributos de los sprites
	ld bc,00080h		;54b7
	jp copia_a_vram		;54ba   ; copia_a_vram: BC bytes de HL a la VRAM DE
sprites_viejo_2:		; Codigo sin llamar: rellenaba la tabla de atributos con la Y de R#23
	ld hl,0fa00h		;54bd
	ld a,(0e078h)		;54c0   ; 0xE078 R#23: scroll vertical
	add a,0ech		;54c3
	ld bc,00080h		;54c5
	jp rellena_vram		;54c8   ; rellena_vram: DE bytes de la VRAM HL con A
prepara_sprites:		; Los 32 objetos de 0xE700 (16 bytes) a la tabla de atributos de 0xE680: Y + R#23, X y dibujo
	ld hl,0e700h		;54cb   ; 0xE700 objetos-sprite (32 x 16 bytes)
	ld de,0e680h		;54ce   ; 0xE680 atributos de los sprites
	ld b,020h		;54d1
L_54D3:
	push bc			;54d3
	ld a,(0e078h)		;54d4   ; 0xE078 R#23: scroll vertical
	add a,(hl)			;54d7
	cp 0d8h		;54d8   ; la Y 0xD8 apagaria los sprites de detras: 0xD7
	jr nz,L_54DE		;54da
	ld a,0d7h		;54dc
L_54DE:
	ld (de),a			;54de
	inc de			;54df
	inc hl			;54e0
	ld bc,00002h		;54e1
	jr copia_xy		;54e4   ; se salta `ld bc,3`: copia dos bytes (X y dibujo), el color no
bc_3:		; Codigo saltado (ver arriba)
	ld bc,00003h		;54e6
copia_xy:		; X y dibujo
	ldir		;54e9   ; X y dibujo
	inc de			;54eb   ; se salta el color
	ld bc,0000dh		;54ec   ; el resto de la ficha (13 bytes)
	add hl,bc			;54ef
	pop bc			;54f0
	djnz L_54D3		;54f1   ; los 32
	ret			;54f3
colores_viejo:		; Codigo sin llamar: 512 bytes de 0xC000 a la tabla de colores de los sprites (0xF800)
	ld hl,0c000h		;54f4
	ld de,0f800h		;54f7
	ld bc,00200h		;54fa
	jp 0005ch		;54fd   ; BIOS LDIRVM - Block transfers to VRAM from memory
espera_musica:		; Espera a que acabe la musica (0xEC02, 0xEC03, 0xEC01); en la demo, una pulsacion la corta
	xor a			;5500
	ld (0e640h),a		;5501   ; 0xE640 contador de cuadros 0
L_5504:
	ld a,(0e005h)		;5504   ; 0xE005 la demo esta en marcha
	and a			;5507
	jr z,L_550F		;5508
	ld a,(0e60ah)		;550a   ; 0xE60A demo: corta (boton A)
	and a			;550d
	ret nz			;550e
L_550F:
	ld a,(0ec03h)		;550f   ; 0xEC03 musica sonando
	ld b,a			;5512
	ld a,(0ec02h)		;5513   ; 0xEC02 musica pedida
	add a,b			;5516
	and a			;5517
	jr nz,L_5504		;5518
	ld a,(0ec01h)		;551a   ; 0xEC01 efecto sonando
	and a			;551d
	jr nz,L_5504		;551e
	ret			;5520

; ----------------------------------------------------------------------
; ===== La interrupcion =====
; ----------------------------------------------------------------------
interrupcion:		; H.KEYI: lee S#1 y S#2, mueve la partida y vuelve por su cuenta (pops de la BIOS y `ei`)
	pop af			;5521   ; se come la vuelta a la BIOS (0x0039)
	ld a,(00007h)		;5522   ; 0x0007 puerto del VDP de la BIOS
	inc a			;5525   ; +1: el de control
	ld c,a			;5526   ; en C
	in a,(c)		;5527   ; S#0 (borra el VBLANK)
	ld hl,0555eh		;5529   ; R#15 = 1 y lee S#1, R#15 = 2 y lee S#2, R#15 = 0
	outi		;552c   ; R#15 = 1 (los dos bytes de b0:555E)
	outi		;552e
	in a,(c)		;5530   ; lee S#1
	outi		;5532   ; R#15 = 2
	outi		;5534
	in a,(c)		;5536   ; lee S#2
	outi		;5538   ; R#15 = 0
	outi		;553a
	ld b,a			;553c   ; B = S#2
	ld a,(0e018h)		;553d   ; 0xE018: anidamiento de la interrupcion
	inc a			;5540   ; una interrupcion mas dentro
	ld (0e018h),a		;5541   ; 0xE018 interrupciones anidadas
	call cuadro		;5544   ; cuadro: Lo de cada cuadro
	ld a,(0e018h)		;5547   ; 0xE018 interrupciones anidadas
	dec a			;554a   ; y una menos
	ld (0e018h),a		;554b   ; 0xE018 interrupciones anidadas
	pop ix		;554e   ; los registros que guardo la BIOS y `ei; ret` al programa
	pop iy		;5550   ; los registros guardados por la BIOS en 0x0038
	pop af			;5552
	pop bc			;5553
	pop de			;5554
	pop hl			;5555
	exx			;5556   ; los alternativos
	ex af,af'			;5557
	pop af			;5558
	pop bc			;5559
	pop de			;555a
	pop hl			;555b
	ei			;555c
	ret			;555d

; ----------------------------------------------------------------------
; DATOS r15_lecturas: Pares (valor, registro 0x8F): R#15 = 1, 2, 0
;   0x555e..0x5564  (6 bytes)
DATA_r15_lecturas:
	defb 001h,08fh,002h,08fh,000h,08fh	; 555e

; ======================================================================
; CODIGO 0x5564..0x575a  (502 bytes)
; ======================================================================


cuadro:		; Lo de cada cuadro: con VR (S#2 bit 6), la lista de abajo (0xE210) y los sprites; si no, la de arriba (0xE220), sonido y mandos
	ld a,(0e017h)		;5564   ; 0xE017 la interrupcion mueve la partida
	and a			;5567
	jr z,retrazado		;5568
	bit 6,b		;556a
	jr z,retrazado		;556c
	ld hl,0e210h		;556e   ; la lista de la interrupcion de linea: R#23, R#8, R#2 (pagina 0), R#19
	outi		;5571
	outi		;5573
	outi		;5575
	outi		;5577
	outi		;5579
	outi		;557b
	exx			;557d   ; sin pausa, los sprites (b0:5498, b0:54CB)
	ld a,(0e614h)		;557e   ; 0xE614 en pausa
	and a			;5581
	jr nz,L_558A		;5582
	call manda_sprites		;5584   ; manda_sprites: Los atributos de 0xE680 a la VRAM 0xFA00
	call prepara_sprites		;5587   ; prepara_sprites: Los 32 objetos de 0xE700
L_558A:
	exx			;558a   ; R#0 con IE1 y lo demas de la lista
	outi		;558b
	outi		;558d
	outi		;558f
	outi		;5591
	ld a,(0e018h)		;5593   ; 0xE018 interrupciones anidadas
	cp 001h		;5596
	ret nz			;5598
	call fundido		;5599   ; la paleta que se enciende poco a poco (b0:5C7C)
	ret			;559c
retrazado:		; La parte de arriba: R#23 (0xE078) en la lista de 0xE220 y fuera
	ld a,(0e078h)		;559d   ; 0xE078 R#23: scroll vertical
	ld (0e224h),a		;55a0   ; 0xE224 R#23 en la lista del retrazado
	ld hl,0e220h		;55a3   ; 0xE220 lista de registros del retrazado
	outi		;55a6
	outi		;55a8
	outi		;55aa
	outi		;55ac
	outi		;55ae
	outi		;55b0
	outi		;55b2
	outi		;55b4
	ld a,(0e014h)		;55b6   ; 0xE014: el sonido ya esta corriendo (no se reentra)
	and a			;55b9
	jr nz,L_55DD		;55ba
	ld a,001h		;55bc
	ld (0e014h),a		;55be   ; 0xE014 el motor de sonido esta corriendo
	ld a,014h		;55c1   ; el motor de sonido: banco 0x14 en 0x6000 y 0x15 en 0x8000, b14:6000; luego el 2 y el de 0xE01C de vuelta
	ld (06800h),a		;55c3   ; mapper: ventana 0x6000
	ld a,015h		;55c6
	ld (07000h),a		;55c8
	call 06000h		;55cb   ; b14 sonido: Un cuadro de sonido
	ld a,002h		;55ce
	ld (07000h),a		;55d0
	ld a,(0e01ch)		;55d3   ; 0xE01C banco puesto en 0x6000
	ld (06800h),a		;55d6
	xor a			;55d9
	ld (0e014h),a		;55da   ; 0xE014 el motor de sonido esta corriendo
L_55DD:
	call mandos		;55dd   ; los mandos (b0:560A)
	ld a,(0e017h)		;55e0   ; 0xE017 la interrupcion mueve la partida
	and a			;55e3
	jp z,L_5609		;55e4
	ld a,(0e018h)		;55e7   ; solo en la primera interrupcion: la musica de la fase (b0:4544)
	cp 001h		;55ea
	jp nz,L_5609		;55ec
	call musica_de_fase		;55ef   ; musica_de_fase: Pone la musica que toca
	ld a,(0e615h)		;55f2   ; 0xE615: el jugador se ha rendido (F1): 0xE61B = 1
	and a			;55f5
	jr z,L_55FF		;55f6
	ld a,001h		;55f8
	ld (0e61bh),a		;55fa   ; 0xE61B vida perdida o tiempo acabado
	jr L_5609		;55fd
L_55FF:
	ld a,(0e610h)		;55ff   ; 0xE610 (F2) se borra aqui, en la misma interrupcion que la apunta: el bucle de b0:451E nunca la ve
	and a			;5602
	jr z,L_5609		;5603
	xor a			;5605
	ld (0e610h),a		;5606   ; 0xE610 F2 (pulsado ahora)
L_5609:
	ret			;5609

; ----------------------------------------------------------------------
; ===== Teclado y mandos =====
; ----------------------------------------------------------------------
mandos:		; Lee teclas y mandos una vez por cuadro; en la demo, las pulsaciones de la demo (b0:5769)
	ld a,(0e000h)		;560a   ; partida de verdad: los mandos; si no, la demo
	and a			;560d
	jp z,mandos_demo		;560e   ; mandos_demo: En la demo
mandos_de_verdad:		; Fila 6: F1 (bit 5) y F2 (bit 6); fila 7: STOP (bit 4); botones de los dos jugadores; palancas
	ld a,006h		;5611   ; fila 6
	call 00141h		;5613   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	ld b,a			;5616
	bit 5,a		;5617   ; F1: rendirse (0xE615), solo al pulsar (0xE616 la tecla de antes)
	jr z,L_5621		;5619
	xor a			;561b
	ld (0e616h),a		;561c   ; 0xE616 F1 (anterior)
	jr L_562E		;561f
L_5621:
	ld a,(0e616h)		;5621   ; 0xE616 F1 (anterior)
	and a			;5624
	jr nz,L_562E		;5625
	inc a			;5627
	ld (0e615h),a		;5628   ; 0xE615 F1: rendirse (pulsado ahora)
	ld (0e616h),a		;562b   ; 0xE616 F1 (anterior)
L_562E:
	bit 6,b		;562e   ; F2 (0xE610, 0xE611)
	jr z,L_5638		;5630
	xor a			;5632
	ld (0e611h),a		;5633   ; 0xE611 F2 (anterior)
	jr L_5645		;5636
L_5638:
	ld a,(0e611h)		;5638   ; 0xE611 F2 (anterior)
	and a			;563b
	jr nz,L_5645		;563c
	inc a			;563e
	ld (0e610h),a		;563f   ; 0xE610 F2 (pulsado ahora)
	ld (0e611h),a		;5642   ; 0xE611 F2 (anterior)
L_5645:
	ld a,007h		;5645   ; fila 7: STOP, la pausa (0xE612, 0xE613)
	call 00141h		;5647   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 4,a		;564a
	jr z,L_5654		;564c
	xor a			;564e
	ld (0e613h),a		;564f   ; 0xE613 STOP (anterior)
	jr L_5661		;5652
L_5654:
	ld a,(0e613h)		;5654   ; 0xE613 STOP (anterior)
	and a			;5657
	jr nz,L_5661		;5658
	inc a			;565a
	ld (0e612h),a		;565b   ; 0xE612 STOP, la pausa (pulsado ahora)
	ld (0e613h),a		;565e   ; 0xE613 STOP (anterior)
L_5661:
	ld a,001h		;5661   ; jugador 1, boton A: el disparador 1 del mando 1 o ESPACIO (fila 8 bit 0) -> 0xE600 (0xE601 la de antes)
	call 000d8h		;5663   ; BIOS GTTRIG - Returns current trigger status
	push af			;5666
	ld a,008h		;5667
	call 00141h		;5669   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 0,a		;566c
	jr z,L_5673		;566e
	xor a			;5670
	jr L_5675		;5671
L_5673:
	ld a,0ffh		;5673
L_5675:
	pop bc			;5675
	or b			;5676
	jr z,L_5683		;5677
	ld a,(0e601h)		;5679   ; 0xE601 J1 boton A (cuadro anterior)
	and a			;567c
	jr nz,L_5686		;567d
	dec a			;567f
	ld (0e600h),a		;5680   ; 0xE600 J1 boton A (pulsado ahora)
L_5683:
	ld (0e601h),a		;5683   ; 0xE601 J1 boton A (cuadro anterior)
L_5686:
	ld a,003h		;5686   ; jugador 1, boton B: el disparador 2 del mando 1 o GRAPH (fila 6 bit 2) -> 0xE602
	call 000d8h		;5688   ; BIOS GTTRIG - Returns current trigger status
	push af			;568b
	ld a,006h		;568c
	call 00141h		;568e   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 2,a		;5691
	jr z,L_5698		;5693
	xor a			;5695
	jr L_569A		;5696
L_5698:
	ld a,0ffh		;5698
L_569A:
	pop bc			;569a
	or b			;569b
	jr z,L_56A8		;569c
	ld a,(0e603h)		;569e   ; 0xE603 J1 boton B (cuadro anterior)
	and a			;56a1
	jr nz,L_56AB		;56a2
	dec a			;56a4
	ld (0e602h),a		;56a5   ; 0xE602 J1 boton B (pulsado ahora)
L_56A8:
	ld (0e603h),a		;56a8   ; 0xE603 J1 boton B (cuadro anterior)
L_56AB:
	ld a,000h		;56ab   ; la palanca del jugador 1: cursores o mando 1 (0xE619)
	call 000d5h		;56ad   ; BIOS GTSTCK - Returns the joystick status
	push af			;56b0
	ld a,001h		;56b1
	call 000d5h		;56b3   ; BIOS GTSTCK - Returns the joystick status
	pop bc			;56b6
	or b			;56b7
	ld (0e619h),a		;56b8   ; 0xE619 palanca del jugador 1
	ld a,002h		;56bb   ; la del jugador 2: mando 2 (0xE61D)
	call 000d5h		;56bd   ; BIOS GTSTCK - Returns the joystick status
	ld (0e61dh),a		;56c0   ; 0xE61D palanca del jugador 2
	ld a,002h		;56c3   ; jugador 2, boton A: disparador 1 del mando 2 o CTRL (fila 6 bit 1) -> 0xE604
	call 000d8h		;56c5   ; BIOS GTTRIG - Returns current trigger status
	push af			;56c8
	ld a,006h		;56c9
	call 00141h		;56cb   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	cpl			;56ce
	and 002h		;56cf
	ld b,a			;56d1
	pop af			;56d2
	or b			;56d3
	jr z,L_56E0		;56d4
	ld a,(0e605h)		;56d6   ; 0xE605 J2 boton A (cuadro anterior)
	and a			;56d9
	jr nz,L_56E3		;56da
	dec a			;56dc
	ld (0e604h),a		;56dd   ; 0xE604 J2 boton A (pulsado ahora)
L_56E0:
	ld (0e605h),a		;56e0   ; 0xE605 J2 boton A (cuadro anterior)
L_56E3:
	ld a,004h		;56e3   ; jugador 2, boton B: disparador 2 del mando 2 o TAB (fila 7 bit 3) -> 0xE606
	call 000d8h		;56e5   ; BIOS GTTRIG - Returns current trigger status
	push af			;56e8
	ld a,007h		;56e9
	call 00141h		;56eb   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	cpl			;56ee
	and 008h		;56ef
	ld b,a			;56f1
	pop af			;56f2
	or b			;56f3
	jr z,L_5700		;56f4
	ld a,(0e607h)		;56f6   ; 0xE607 J2 boton B (cuadro anterior)
	and a			;56f9
	jr nz,L_5703		;56fa
	dec a			;56fc
	ld (0e606h),a		;56fd   ; 0xE606 J2 boton B (pulsado ahora)
L_5700:
	ld (0e607h),a		;5700   ; 0xE607 J2 boton B (cuadro anterior)
L_5703:
	ld a,002h		;5703   ; 0xE06F: la palanca del mando 2 sola
	call 000d5h		;5705   ; BIOS GTSTCK - Returns the joystick status
	ld (0e06fh),a		;5708
	ld b,000h		;570b   ; el jugador 2 tambien con teclas: A (fila 2 bit 6) izquierda
	push bc			;570d
	ld a,002h		;570e
	call 00141h		;5710   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	pop bc			;5713
	cpl			;5714
	and 040h		;5715
	jr z,L_571B		;5717
	set 3,b		;5719
L_571B:
	push bc			;571b
	ld a,005h		;571c   ; W (fila 5 bit 4) arriba y X (bit 5) abajo
	call 00141h		;571e   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	pop bc			;5721
	cpl			;5722
	ld c,a			;5723
	and 010h		;5724
	jr z,L_572A		;5726
	set 0,b		;5728
L_572A:
	ld a,c			;572a
	and 020h		;572b
	jr z,L_5731		;572d
	set 2,b		;572f
L_5731:
	push bc			;5731
	ld a,003h		;5732   ; D (fila 3 bit 1) derecha
	call 00141h		;5734   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	pop bc			;5737
	cpl			;5738
	and 002h		;5739
	jr z,L_573F		;573b
	set 1,b		;573d
L_573F:
	ld hl,0575ah		;573f   ; las cuatro teclas (bits 0-3) a direccion de palanca (b0:575A) y se suman a 0xE61D
	ld a,b			;5742
	add a,l			;5743   ; HL + A
	jr nc,L_5747		;5744
	inc h			;5746   ; acarreo
L_5747:
	ld l,a			;5747
	ld b,(hl)			;5748
	ld a,(0e61dh)		;5749   ; 0xE61D palanca del jugador 2
	or b			;574c
	ld (0e61dh),a		;574d   ; 0xE61D palanca del jugador 2
cuenta_cuadros:		; Los ocho contadores de cuadros de 0xE640-0xE647 + 1
	ld hl,0e640h		;5750   ; 0xE640 contador de cuadros 0
	ld b,008h		;5753
L_5755:
	inc (hl)			;5755
	inc hl			;5756
	djnz L_5755		;5757
	ret			;5759

; ----------------------------------------------------------------------
; DATOS teclas_a_palanca: Las 16 combinaciones de
;   arriba/derecha/abajo/izquierda en direccion de GTSTCK (0-8)
;   0x575a..0x5769  (15 bytes)
DATA_teclas_a_palanca:
	defb 000h,001h,003h,002h,005h,001h,004h,001h,007h,008h,003h,001h,006h,007h,000h	; 575a  ...............

; ======================================================================
; CODIGO 0x5769..0x581a  (177 bytes)
; ======================================================================


mandos_demo:		; En la demo: cualquier boton la corta (0xE60A, b0:57BD); las pulsaciones salen del banco 0x10 (0xE007)
	ld a,(0e005h)		;5769   ; 0xE005 la demo esta en marcha
	and a			;576c
	jp z,mandos_de_verdad		;576d   ; mandos_de_verdad: Fila 6
	ld a,(0e006h)		;5770   ; 0xE006 la demo ya lee sus pulsaciones
	and a			;5773
	jr z,$-36		;5774
	ld a,(0e644h)		;5776   ; cada 16 cuadros un byte nuevo
	cp 010h		;5779
	jr c,demo_cortar		;577b
	xor a			;577d
	ld (0e644h),a		;577e   ; 0xE644 contador de cuadros 4 (demo)
	ld hl,(0e007h)		;5781   ; banco 0x10: el byte grabado de la demo (palanca en el nibble bajo; 0x10 boton A, 0x20 boton B, 0x30 los dos)
	ld a,010h		;5784
	ld (0e01ch),a		;5786   ; 0xE01C banco puesto en 0x6000
	ld (06800h),a		;5789   ; mapper: ventana 0x6000
	ld b,(hl)			;578c
	inc hl			;578d
	ld (0e007h),hl		;578e   ; 0xE007 puntero a las pulsaciones de la demo (banco 0x10)
	ld a,b			;5791
	and 00fh		;5792
	ld (0e619h),a		;5794   ; 0xE619 palanca del jugador 1
	ld a,b			;5797
	and 0f0h		;5798
	and a			;579a
	jr z,demo_cortar		;579b
	cp 010h		;579d
	jr nz,L_57A6		;579f
	ld (0e600h),a		;57a1   ; 0xE600 J1 boton A (pulsado ahora)
	jr demo_cortar		;57a4
L_57A6:
	cp 020h		;57a6
	jr nz,L_57AF		;57a8
	ld (0e602h),a		;57aa   ; 0xE602 J1 boton B (pulsado ahora)
	jr demo_cortar		;57ad
L_57AF:
	ld (0e600h),a		;57af   ; 0xE600 J1 boton A (pulsado ahora)
	ld (0e602h),a		;57b2   ; 0xE602 J1 boton B (pulsado ahora)
	jr demo_cortar		;57b5
L_57B7:
	call demo_cortar		;57b7   ; y los botones de verdad solo para cortar la demo
	jp L_56AB		;57ba
demo_cortar:		; Cualquier disparador 1 o ESPACIO -> 0xE60A; disparador 2 o GRAPH -> 0xE60B
	ld a,001h		;57bd
	call 000d8h		;57bf   ; BIOS GTTRIG - Returns current trigger status
	push af			;57c2
	ld a,002h		;57c3
	call 000d8h		;57c5   ; BIOS GTTRIG - Returns current trigger status
	pop bc			;57c8
	or b			;57c9
	push af			;57ca
	ld a,008h		;57cb
	call 00141h		;57cd   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 0,a		;57d0
	jr z,L_57D7		;57d2
	xor a			;57d4
	jr L_57D9		;57d5
L_57D7:
	ld a,0ffh		;57d7
L_57D9:
	pop bc			;57d9
	or b			;57da
	jr z,L_57E4		;57db
	ld a,(0e609h)		;57dd   ; 0xE609 demo: boton A (anterior)
	and a			;57e0
	jr nz,L_57EA		;57e1
	dec a			;57e3
L_57E4:
	ld (0e60ah),a		;57e4   ; 0xE60A demo: corta (boton A)
	ld (0e609h),a		;57e7   ; 0xE609 demo: boton A (anterior)
L_57EA:
	ld a,003h		;57ea
	call 000d8h		;57ec   ; BIOS GTTRIG - Returns current trigger status
	push af			;57ef
	ld a,004h		;57f0
	call 000d8h		;57f2   ; BIOS GTTRIG - Returns current trigger status
	pop bc			;57f5
	or b			;57f6
	push af			;57f7
	ld a,006h		;57f8
	call 00141h		;57fa   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 2,a		;57fd
	jr z,L_5804		;57ff
	xor a			;5801
	jr L_5806		;5802
L_5804:
	ld a,0ffh		;5804
L_5806:
	pop bc			;5806
	or b			;5807
	jr z,L_5811		;5808
	ld a,(0e608h)		;580a   ; 0xE608 demo: boton B
	and a			;580d
	jr nz,L_5817		;580e
	dec a			;5810
L_5811:
	ld (0e608h),a		;5811   ; 0xE608 demo: boton B
	ld (0e60bh),a		;5814   ; 0xE60B demo: corta (boton B)
L_5817:
	jp cuenta_cuadros		;5817   ; cuenta_cuadros: Los ocho contadores de cuadros de 0xE640-0xE647 + 1

; ----------------------------------------------------------------------
; DATOS letreros_continue: Letreros de GAME OVER, CONTINUE y END (letras del
;   juego, 0xFF al final)
;   0x581a..0x5868  (78 bytes)
DATA_letreros_continue:
	defb 018h,019h,023h,013h,01fh,022h,015h,00ah,015h,01eh,014h,010h,010h,010h,010h,010h	; 581a  ..#.."..........
	defb 010h,024h,022h,017h,00dh,011h,0ffh,013h,01fh,01eh,024h,019h,01eh,025h,015h,010h	; 582a  .$".......$..%..
	defb 024h,022h,017h,00dh,012h,0ffh,010h,010h,07bh,010h,045h,010h,07bh,010h,045h,010h	; 583a  $"......{.E.{.E.
	defb 07bh,0ffh,017h,011h,01dh,015h,010h,01fh,026h,015h,022h,0ffh,0ffh,032h,032h,032h	; 584a  {.......&."..222
	defb 032h,032h,032h,032h,032h,032h,032h,032h,032h,032h,032h,032h,032h,0ffh	; 585a  2222222222222.

; ======================================================================
; CODIGO 0x5868..0x596a  (258 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== Sonido: lo que se pide al motor del banco 0x14 =====
; ----------------------------------------------------------------------
pide_sonido:		; Efecto A (0xEC00) si es mas importante que el que suena; en la demo, ninguno
	ld b,a			;5868
	ld a,(0e005h)		;5869   ; 0xE005 la demo esta en marcha
	and a			;586c
	jr nz,L_587A		;586d
	ld a,(0ec00h)		;586f   ; 0xEC00 efecto pedido
	cp b			;5872
	ret z			;5873
	ret nc			;5874
	ld a,b			;5875
	ld (0ec00h),a		;5876   ; 0xEC00 efecto pedido
	ret			;5879
L_587A:
	xor a			;587a
	ld (0ec00h),a		;587b   ; 0xEC00 efecto pedido
	ret			;587e
pide_musica:		; Musica A (0xEC02) si es mas importante que la que suena
	ld b,a			;587f
	ld a,(0ec02h)		;5880   ; 0xEC02 musica pedida
	cp b			;5883
	ret z			;5884
	ret nc			;5885
	ld a,b			;5886
	ld (0ec02h),a		;5887   ; 0xEC02 musica pedida
	ret			;588a
psg_ruido_viejo:		; Codigo saltado: R#7 del PSG con A
	and 03fh		;588b
	add a,080h		;588d
	ld e,a			;588f
	ld a,007h		;5890
	jp 00093h		;5892   ; BIOS WRTPSG - Writes data to PSG-register
psg_r6_viejo:		; Codigo saltado: R#6 del PSG (frecuencia del ruido)
	ld e,a			;5895
	ld a,006h		;5896
	jp 00093h		;5898   ; BIOS WRTPSG - Writes data to PSG-register
opll:		; Registro C del OPLL (MSX-MUSIC, puertos 0x7C/0x7D) = A
	ld b,a			;589b
	ld a,c			;589c
	out (07ch),a		;589d
	call espera_opll		;589f   ; espera_opll: La espera entre los dos `out`
	ld a,b			;58a2
	out (07dh),a		;58a3
	ld a,b			;58a5
	ret			;58a6
espera_opll:		; La espera entre los dos `out`: un `ret` solo
	ret			;58a7
silencio:		; Calla todo: con MSX-MUSIC (0xE00C), los nueve canales FM a cero y sus instrumentos; si no, el PSG
	push iy		;58a8
	push hl			;58aa
	push de			;58ab
	push bc			;58ac
	ld a,(0e00ch)		;58ad   ; 0xE00C slot de MSX-MUSIC (0: no hay)
	and a			;58b0
	jr z,silencio_psg		;58b1
	di			;58b3
	ld hl,0ee00h		;58b4   ; el estado del motor (0xEE00-0xEFFF) a cero
	ld de,0ee01h		;58b7
	ld (hl),000h		;58ba
	ld bc,001ffh		;58bc
	ldir		;58bf
	ld c,020h		;58c1   ; R#0x20-0x28 del OPLL (tecla y octava) a 0
	ld d,009h		;58c3
L_58C5:
	xor a			;58c5
	call opll		;58c6   ; opll: Registro C del OPLL
	inc c			;58c9
	dec d			;58ca
	jr nz,L_58C5		;58cb
	xor a			;58cd
	ld (0ec02h),a		;58ce   ; 0xEC02 musica pedida
	ld (0ec03h),a		;58d1   ; 0xEC03 musica sonando
	ld (0ec00h),a		;58d4   ; 0xEC00 efecto pedido
	ld (0ec01h),a		;58d7   ; 0xEC01 efecto sonando
	ld iy,0ee20h		;58da   ; siete canales: sus registros de instrumento, volumen y tono (0x10+n, 0x20+n, 0x30+n)
	ld b,007h		;58de
	ld c,000h		;58e0
	ld de,00030h		;58e2
	ld a,010h		;58e5
	ld h,020h		;58e7
	ld l,030h		;58e9
L_58EB:
	ld (iy+024h),a		;58eb   ; registro de frecuencia del canal: 0x10 + n
	ld (iy+025h),h		;58ee   ; de tecla: 0x20 + n
	ld (iy+026h),l		;58f1   ; de volumen: 0x30 + n
	ld (iy+028h),c		;58f4   ; y su numero
	inc a			;58f7
	inc c			;58f8
	inc h			;58f9
	inc l			;58fa
	add iy,de		;58fb   ; canal siguiente (48 bytes)
	djnz L_58EB		;58fd
	ei			;58ff
	pop bc			;5900
	pop de			;5901
	pop hl			;5902
	pop iy		;5903
	ret			;5905
silencio_psg:		; Sin MSX-MUSIC: el estado a cero y R#7 del PSG = 0xBF (todo cortado)
	di			;5906
	xor a			;5907
	ld (0ec02h),a		;5908   ; 0xEC02 musica pedida
	ld (0ec03h),a		;590b   ; 0xEC03 musica sonando
	ld (0ec00h),a		;590e   ; 0xEC00 efecto pedido
	ld (0ec01h),a		;5911   ; 0xEC01 efecto sonando
	ld hl,0ee00h		;5914   ; 0xEE00 estado del motor de sonido
	ld de,0ee01h		;5917
	ld bc,001ffh		;591a
	ld (hl),000h		;591d
	ldir		;591f
	ld a,0ffh		;5921
	ld (0e001h),a		;5923
	and 03fh		;5926
	add a,080h		;5928
	ld e,a			;592a
	ld a,007h		;592b
	call 00093h		;592d   ; BIOS WRTPSG - Writes data to PSG-register
	pop bc			;5930
	pop de			;5931
	pop hl			;5932
	pop iy		;5933
	ret			;5935
orden_vdp:		; Manda al VDP la orden de 0xE650 desde el registro B (R#17 = B, con auto-incremento) hasta R#46, y espera
	ld hl,0e650h		;5936   ; 0xE650 orden del VDP (R#32-R#46)
	ld a,(00007h)		;5939   ; 0x0007 puerto del VDP de la BIOS
	ld c,a			;593c
	inc c			;593d
	di			;593e
	out (c),b		;593f
	ld a,091h		;5941
	out (c),a		;5943
	ld a,02fh		;5945   ; 0x2F - B registros (hasta R#46)
	sub b			;5947
	ld b,a			;5948
	inc c			;5949
	inc c			;594a
	otir		;594b
	dec c			;594d
	dec c			;594e
espera_orden:		; Espera a que el VDP acabe (S#2 bit 0, CE)
	di			;594f
	ld a,002h		;5950
	out (c),a		;5952   ; dato
	ld a,08fh		;5954   ; R#15
	out (c),a		;5956
	in a,(c)		;5958
	push af			;595a
	xor a			;595b
	out (c),a		;595c   ; dato
	ld a,08fh		;595e   ; R#15
	out (c),a		;5960
	ei			;5962
	pop af			;5963
	bit 0,a		;5964
	jr nz,espera_orden		;5966
	ei			;5968
	ret			;5969

; ----------------------------------------------------------------------
; DATOS letreros_nyancle: Los letreros del titulo de OTRO juego de Bit2 de
;   1988, Gekiso Nyancle (Nyancle Racing, publicado por Matsushita): "GEKISO
;   NYANCLE", "(c)1988 BIT2" y "(c)1988 MATSUSHITA" (con la fuente del titulo
;   0x6D es (c) y 0x2B el 2 pequeno). Nadie los lee: ni punteros en la ROM ni
;   lecturas en la cobertura
;   0x596a..0x5995  (43 bytes)
DATA_letreros_nyancle:
	defb 017h,015h,01bh,019h,023h,01fh,010h,01eh,029h,011h,01eh,013h,01ch,015h,0ffh,06dh	; 596a  ....#...)......m
	defb 001h,009h,008h,008h,010h,012h,019h,024h,02bh,0ffh,06dh,001h,009h,008h,008h,010h	; 597a  .......$+.m.....
	defb 01dh,011h,024h,023h,025h,023h,018h,019h,024h,011h,0ffh	; 598a  ..$#%#..$..

; ----------------------------------------------------------------------
; DATOS letreros_titulo: Letreros del titulo: 1P MODE (b0:5995), 2P MODE
;   (b0:599D) y CONTINUE (sin lectores: el titulo del cartucho solo tiene dos
;   opciones); 0xFF al final de cada uno
;   0x5995..0x59af  (26 bytes)
DATA_letreros_titulo:
	defb 001h,020h,010h,01dh,01fh,014h,015h,0ffh,002h,020h,010h,01dh,01fh,014h,015h,0ffh	; 5995  . ....... ......
	defb 013h,01fh,01eh,024h,019h,01eh,025h,015h,0ffh,0c9h	; 59a5  ...$..%...

; ======================================================================
; CODIGO 0x59af..0x5a7a  (203 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== El marcador =====
; ----------------------------------------------------------------------
marcador:		; La parte de arriba (pagina 1): los cinco objetos con su numero, STAGE n, las vidas y lo que lleva el jugador
	ld a,000h		;59af   ; pagina 0
	ld (0e62ch),a		;59b1
	ld hl,08000h		;59b4   ; la pagina 1 (0x8000-0x9FFF) a 0xFF
	ld bc,02000h		;59b7   ; 8 KB de la pagina 1 a 0xFF
	ld a,0ffh		;59ba
	call 0016bh		;59bc   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	call orden_letras_98		;59bf   ; orden_letras_98: La misma con la Y de origen 0x98
	ld a,0c0h		;59c2   ; letras de 0xC0
	ld (0e032h),a		;59c4   ; 0xE032 Y de las letras en la pagina 3
	ld hl,00423h		;59c7   ; b0:5A7A: la fila de "x0" de los objetos
	ld de,05a7ah		;59ca   ; el texto
	call texto		;59cd   ; texto: Las letras de DE en la casilla HL, seguidas, hasta 0xFF
	ld hl,00401h		;59d0   ; los cinco iconos de los objetos (b02:9338): b0:5A8D, 5A94, 5A9B, 5AA2, 5AA9, y el reloj (5AB0)
	ld de,05a8dh		;59d3
	call 09338h		;59d6   ; b02 dibujo_letras: Un dibujo de letras en la casilla HL
	ld hl,00405h		;59d9
	ld de,05a94h		;59dc
	call 09338h		;59df   ; b02 dibujo_letras: Un dibujo de letras en la casilla HL
	ld hl,00409h		;59e2
	ld de,05a9bh		;59e5
	call 09338h		;59e8   ; b02 dibujo_letras: Un dibujo de letras en la casilla HL
	ld hl,0040dh		;59eb
	ld de,05aa2h		;59ee
	call 09338h		;59f1   ; b02 dibujo_letras: Un dibujo de letras en la casilla HL
	ld hl,00411h		;59f4
	ld de,05aa9h		;59f7
	call 09338h		;59fa   ; b02 dibujo_letras: Un dibujo de letras en la casilla HL
	ld hl,0041ah		;59fd
	ld de,05ab0h		;5a00
	call 09338h		;5a03   ; b02 dibujo_letras: Un dibujo de letras en la casilla HL
	ld a,0c0h		;5a06   ; letras de 0xC0
	ld (0e032h),a		;5a08   ; 0xE032 Y de las letras en la pagina 3
	call orden_letras_98		;5a0b   ; orden_letras_98: La misma con la Y de origen 0x98
	ld a,(0e019h)		;5a0e   ; "STAGE" o, en contrarreloj, el otro letrero (b0:5ADC)
	and a			;5a11
	jr z,L_5A19		;5a12
	ld de,05adch		;5a14
	jr L_5A1C		;5a17
L_5A19:
	ld de,05ac3h		;5a19   ; el texto
L_5A1C:
	ld hl,00461h		;5a1c   ; en la casilla 0x0461
	call texto		;5a1f   ; texto: Las letras de DE en la casilla HL, seguidas, hasta 0xFF
	ld a,(0e019h)		;5a22   ; el numero de fase (0xE010 + 1) en dos cifras
	and a			;5a25
	jr nz,L_5A2C		;5a26
	ld a,(0e010h)		;5a28   ; 0xE010 fase (0-0x33)
	inc a			;5a2b
L_5A2C:
	ld b,000h		;5a2c
	ld c,00ah		;5a2e
L_5A30:
	sub c			;5a30
	jr c,L_5A36		;5a31
	inc b			;5a33
	jr L_5A30		;5a34
L_5A36:
	add a,c			;5a36
	ld c,a			;5a37
	ld a,b			;5a38
	and a			;5a39
	jr z,L_5A42		;5a3a
	ld hl,00467h		;5a3c   ; en la casilla 0x0467
	call letra		;5a3f   ; letra: La letra A en la casilla HL
L_5A42:
	ld a,c			;5a42
	ld hl,00468h		;5a43   ; en la casilla 0x0468
	call letra		;5a46   ; letra: La letra A en la casilla HL
	xor a			;5a49
	ld (0e032h),a		;5a4a   ; 0xE032 Y de las letras en la pagina 3
	ld a,(0e011h)		;5a4d   ; 0xE011 vidas de reserva: tantas caras (letra 0x7B)
	ld b,a			;5a50
	and a			;5a51
	jr z,L_5A5F		;5a52
	ld hl,00473h		;5a54   ; en la casilla 0x0473
L_5A57:
	ld a,07bh		;5a57   ; letra 0x7B
	call letra		;5a59   ; letra: La letra A en la casilla HL
	inc hl			;5a5c
	djnz L_5A57		;5a5d
L_5A5F:
	ld a,0c0h		;5a5f
	ld (0e032h),a		;5a61   ; 0xE032 Y de las letras en la pagina 3
	ld de,0e020h		;5a64   ; lo que lleva (0xE020-0xE024): una cifra por objeto, cada 4 casillas
	ld hl,00424h		;5a67   ; en la casilla 0x0424
	ld b,005h		;5a6a
L_5A6C:
	ld a,(de)			;5a6c
	and 00fh		;5a6d
	call letra		;5a6f   ; letra: La letra A en la casilla HL
	inc de			;5a72
	inc hl			;5a73
	inc hl			;5a74
	inc hl			;5a75
	inc hl			;5a76
	djnz L_5A6C		;5a77
	ret			;5a79

; ----------------------------------------------------------------------
; DATOS marcador_letreros: Los letreros y dibujos del marcador (iconos de 2 x
;   2 letras: ancho, alto y letras)
;   0x5a7a..0x5b09  (143 bytes)
DATA_marcador_letreros:
	defb 00ch,032h,010h,010h,00ch,032h,010h,010h,00ch,032h,010h,010h,00ch,032h,010h,010h	; 5a7a  .2...2...2...2..
	defb 00ch,032h,0ffh,001h,002h,002h,08ch,08dh,0bch,0bdh,001h,002h,002h,08eh,08fh,0beh	; 5a8a  .2..............
	defb 0bdh,001h,002h,002h,0ech,0edh,0eeh,0bdh,001h,002h,002h,04fh,0bfh,0efh,0bdh,001h	; 5a9a  ...........O....
	defb 002h,002h,048h,049h,04ch,04dh,001h,004h,004h,046h,02ch,02ch,047h,02dh,030h,030h	; 5aaa  ..HILM...F,,G-00
	defb 02eh,02dh,034h,034h,02eh,043h,02fh,02fh,040h,023h,024h,011h,017h,015h,010h,010h	; 5aba  .-44.C//@#$.....
	defb 010h,010h,010h,010h,020h,01ch,011h,029h,015h,022h,010h,010h,010h,010h,010h,010h	; 5aca  .... ..)."......
	defb 010h,0ffh,012h,01fh,01eh,025h,023h,010h,010h,010h,010h,010h,010h,020h,01ch,011h	; 5ada  .....%#...... ..
	defb 029h,015h,022h,010h,010h,010h,010h,010h,010h,010h,0ffh,030h,031h,030h,033h,038h	; 5aea  )."........01038
	defb 039h,03ah,03bh,03dh,03eh,034h,035h,036h,037h,03ch,034h,034h,03fh,034h,037h	; 5afa  9:.=>4567<44?47

; ======================================================================
; CODIGO 0x5b09..0x5d63  (602 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== El reloj =====
; ----------------------------------------------------------------------
reloj_letrero:		; Redibuja el reloj si ha cambiado (no en la segunda vuelta salvo contrarreloj)
	ld a,(0e019h)		;5b09   ; 0xE019 fase de bonificacion (contrarreloj)
	and a			;5b0c
	jr nz,reloj_paso		;5b0d
	ld a,(0e013h)		;5b0f   ; 0xE013 segunda vuelta
	and a			;5b12
	ret nz			;5b13
reloj_paso:		; Un paso del dibujo del reloj (casilla 0x043B): cuatro pasos por cada cifra que cambia
	ld hl,0043bh		;5b14
	ld (0e620h),hl		;5b17   ; 0xE620 casilla del reloj
L_5B1A:
	ld a,(0e231h)		;5b1a   ; 0xE233: lo que hay dibujado; 0xE231 lo que vale
	ld b,a			;5b1d
	ld a,(0e233h)		;5b1e   ; 0xE233 reloj dibujado (BCD)
	cp b			;5b21
	ret z			;5b22
	call orden_letras		;5b23   ; orden_letras: Copia en 0xE650 la orden de b0
	ld a,(0e232h)		;5b26   ; 0xE232: el cuarto que toca (arriba/abajo de cada cifra)
	and a			;5b29
	jr z,reloj_cuarto_0		;5b2a
	cp 001h		;5b2c
	jr z,reloj_cuarto_1		;5b2e
	cp 002h		;5b30
	jr z,reloj_cuarto_2		;5b32
	jr reloj_cuarto_3		;5b34
reloj_cuarto_0:		; Unidades, mitad de abajo (b0:5AFF)
	ld hl,(0e620h)		;5b36   ; 0xE620 casilla del reloj
	ld de,00021h		;5b39
	add hl,de			;5b3c
	ld de,05affh		;5b3d
L_5B40:
	ld a,(0e231h)		;5b40   ; 0xE231 reloj (BCD)
	and 00fh		;5b43
L_5B45:
	add a,e			;5b45
	jr nc,L_5B49		;5b46
	inc d			;5b48
L_5B49:
	ld e,a			;5b49
	xor a			;5b4a
	ld (0e032h),a		;5b4b   ; 0xE032 Y de las letras en la pagina 3
	ld a,(de)			;5b4e
	call letra		;5b4f   ; letra: La letra A en la casilla HL
	ld a,(0e232h)		;5b52   ; al cuarto paso, lo dibujado se pone al dia (BCD - 1)
	inc a			;5b55
	ld (0e232h),a		;5b56   ; 0xE232 cuarto del dibujo del reloj
	cp 004h		;5b59
	ret c			;5b5b
	xor a			;5b5c
	ld (0e232h),a		;5b5d   ; 0xE232 cuarto del dibujo del reloj
	ld a,(0e233h)		;5b60   ; 0xE233 reloj dibujado (BCD)
	sub 001h		;5b63   ; - 1
	daa			;5b65   ; en BCD
	ld (0e233h),a		;5b66   ; 0xE233 reloj dibujado (BCD)
	and a			;5b69
	ret nz			;5b6a
	ld a,(0e013h)		;5b6b   ; a 0: se acaba el tiempo (0xE61B = 1); en la segunda vuelta solo en fase especial o contrarreloj
	and a			;5b6e
	jr z,L_5B7C		;5b6f
	ld a,(0e234h)		;5b71   ; 0xE234 fase especial
	and a			;5b74
	jr nz,L_5B7C		;5b75
	ld a,(0e019h)		;5b77   ; 0xE019 fase de bonificacion (contrarreloj)
	and a			;5b7a
	ret z			;5b7b
L_5B7C:
	ld a,001h		;5b7c
	ld (0e61bh),a		;5b7e   ; 0xE61B vida perdida o tiempo acabado
	ret			;5b81
reloj_cuarto_1:		; Unidades, mitad de arriba (b0:5AF5)
	ld hl,(0e620h)		;5b82   ; 0xE620 casilla del reloj
	inc hl			;5b85
	ld de,05af5h		;5b86
	jr L_5B40		;5b89
reloj_cuarto_2:		; Decenas, mitad de abajo
	ld hl,(0e620h)		;5b8b   ; 0xE620 casilla del reloj
	ld de,00020h		;5b8e
	add hl,de			;5b91
	ld de,05affh		;5b92
reloj_decenas:		; La cifra de las decenas de 0xE231
	ld a,(0e231h)		;5b95   ; 0xE231 reloj (BCD)
	and 0f0h		;5b98
	rrca			;5b9a   ; nibble alto
	rrca			;5b9b
	rrca			;5b9c
	rrca			;5b9d   ; abajo
	jr L_5B45		;5b9e
reloj_cuarto_3:		; Decenas, mitad de arriba
	ld hl,(0e620h)		;5ba0   ; 0xE620 casilla del reloj
	ld de,05af5h		;5ba3
	jr reloj_decenas		;5ba6
reloj:		; Un segundo (0x60 cuadros... 96) menos en 0xE231 (BCD); no en la segunda vuelta salvo contrarreloj
	ld a,(0e019h)		;5ba8   ; 0xE019 fase de bonificacion (contrarreloj)
	and a			;5bab
	jr nz,L_5BB3		;5bac
	ld a,(0e013h)		;5bae   ; 0xE013 segunda vuelta
	and a			;5bb1
	ret nz			;5bb2
L_5BB3:
	ld a,(0e230h)		;5bb3   ; 0xE230 cuadros del segundo
	inc a			;5bb6
	ld (0e230h),a		;5bb7   ; 0xE230 cuadros del segundo
	cp 060h		;5bba
	ret c			;5bbc
	xor a			;5bbd
	ld (0e230h),a		;5bbe   ; 0xE230 cuadros del segundo
	ld a,(0e231h)		;5bc1   ; 0xE231 reloj (BCD)
	sub 001h		;5bc4   ; - 1
	daa			;5bc6   ; en BCD
	ld (0e231h),a		;5bc7   ; 0xE231 reloj (BCD)
	ret			;5bca

; ----------------------------------------------------------------------
; ===== La puntuacion =====
; ----------------------------------------------------------------------
suma_unidades:		; Suma A (BCD) a las dos ultimas cifras (0xE20B); solo en partida de verdad
	ld b,a			;5bcb
	ld c,002h		;5bcc
	ld a,(0e000h)		;5bce   ; 0xE000 partida de verdad (1) o demo (0)
	and a			;5bd1
	ret z			;5bd2
	ld a,(0e20bh)		;5bd3   ; 0xE20B puntuacion BCD (unidades)
	add a,b			;5bd6
	daa			;5bd7
	ld (0e20bh),a		;5bd8   ; 0xE20B puntuacion BCD (unidades)
	jr nc,cifras_puntuacion		;5bdb
	ld a,001h		;5bdd
suma_centenas:		; Suma A (BCD) a las centenas (0xE20A); al pasar de 9.999, una vida (hasta 99) fuera de la segunda vuelta
	ld c,004h		;5bdf
	ld b,a			;5be1
	ld a,(0e000h)		;5be2   ; 0xE000 partida de verdad (1) o demo (0)
	and a			;5be5
	ret z			;5be6
	ld a,(0e20ah)		;5be7   ; 0xE20A puntuacion BCD (centenas)
	add a,b			;5bea
	daa			;5beb
	ld (0e20ah),a		;5bec   ; 0xE20A puntuacion BCD (centenas)
	jr nc,cifras_puntuacion		;5bef
	and 001h		;5bf1
	jr nz,suma_decenas_de_millar		;5bf3
	ld a,(0e013h)		;5bf5   ; 0xE013 segunda vuelta
	and a			;5bf8
	jr nz,suma_decenas_de_millar		;5bf9
	ld a,(0e011h)		;5bfb   ; 0xE011 vidas de reserva (BCD)
	add a,001h		;5bfe   ; + 1
	daa			;5c00   ; en BCD
	jr nc,L_5C05		;5c01
	ld a,099h		;5c03
L_5C05:
	ld (0e011h),a		;5c05   ; 0xE011 vidas de reserva (BCD)
suma_decenas_de_millar:		; El acarreo a 0xE209
	ld a,001h		;5c08
	ld c,006h		;5c0a
	ld b,a			;5c0c
	ld a,(0e000h)		;5c0d   ; 0xE000 partida de verdad (1) o demo (0)
	and a			;5c10
	ret z			;5c11
	ld a,(0e209h)		;5c12   ; 0xE209 puntuacion BCD (decenas de millar)
	add a,b			;5c15
	daa			;5c16
	ld (0e209h),a		;5c17   ; 0xE209 puntuacion BCD (decenas de millar)
	jr nc,cifras_puntuacion		;5c1a
suma_millones:		; El acarreo a 0xE208
	ld a,001h		;5c1c
	ld c,008h		;5c1e
	ld b,a			;5c20
	ld a,(0e000h)		;5c21   ; 0xE000 partida de verdad (1) o demo (0)
	and a			;5c24
	ret z			;5c25
	ld a,(0e208h)		;5c26   ; 0xE208 puntuacion BCD (millones)
	add a,b			;5c29
	daa			;5c2a
	ld (0e208h),a		;5c2b   ; 0xE208 puntuacion BCD (millones)
	jr nc,cifras_puntuacion		;5c2e
cifras_puntuacion:		; Las 8 cifras de 0xE208-0xE20B en 0xE200 (ceros de delante como espacio 0x10)
	ld hl,0e200h		;5c30   ; cuatro bytes BCD, dos cifras cada uno
	ld de,0e208h		;5c33   ; 0xE208 puntuacion BCD (millones)
	ld b,004h		;5c36
	xor a			;5c38
	ld (0e621h),a		;5c39   ; 0xE621 ya ha salido una cifra
L_5C3C:
	ld a,(de)			;5c3c
	ld c,a			;5c3d
	and 0f0h		;5c3e   ; 0xE621: ya ha salido una cifra distinta de 0 (desde ahi los ceros se escriben)
	rrca			;5c40   ; nibble alto
	rrca			;5c41
	rrca			;5c42
	rrca			;5c43   ; abajo
	and a			;5c44
	jr nz,L_5C51		;5c45
	ld a,(0e621h)		;5c47   ; 0xE621 ya ha salido una cifra
	and a			;5c4a
	jr nz,L_5C56		;5c4b
	ld a,010h		;5c4d
	jr L_5C57		;5c4f
L_5C51:
	ld (0e621h),a		;5c51   ; 0xE621 ya ha salido una cifra
	jr L_5C57		;5c54
L_5C56:
	xor a			;5c56
L_5C57:
	ld (hl),a			;5c57   ; la cifra alta (o espacio)
	inc hl			;5c58
	ld a,c			;5c59   ; la baja
	and 00fh		;5c5a
	and a			;5c5c
	jr nz,L_5C69		;5c5d   ; distinta de 0: se escribe
	ld a,(0e621h)		;5c5f   ; 0xE621 ya ha salido una cifra
	and a			;5c62
	jr nz,L_5C6E		;5c63
	ld a,010h		;5c65   ; 0 sin cifras antes: espacio
	jr L_5C6F		;5c67
L_5C69:
	ld (0e621h),a		;5c69   ; 0xE621 ya ha salido una cifra
	jr L_5C6F		;5c6c
L_5C6E:
	xor a			;5c6e
L_5C6F:
	ld (hl),a			;5c6f
	inc hl			;5c70
	inc de			;5c71
	djnz L_5C3C		;5c72
	dec hl			;5c74   ; la ultima cifra siempre se ve: 0 en vez de espacio
	ld a,(hl)			;5c75
	cp 010h		;5c76
	ret nz			;5c78
	ld (hl),000h		;5c79
	ret			;5c7b

; ----------------------------------------------------------------------
; ===== La paleta que se apaga o se enciende =====
; ----------------------------------------------------------------------
fundido:		; 0xE239 = 1: la paleta baja un punto cada 8 cuadros, 8 veces (a negro); 2 o 3: sube hacia la de 0xE23D
	ld a,(0e239h)		;5c7c   ; 0xE239 fundido de la paleta (1 apaga, 2/3 enciende)
	cp 001h		;5c7f
	jp nz,encender		;5c81   ; encender: Sube la paleta un punto cada 8 cuadros hacia la de destino
	ld a,(0e23bh)		;5c84   ; 0xE23B cuadros del paso del fundido
	inc a			;5c87
	ld (0e23bh),a		;5c88   ; 0xE23B cuadros del paso del fundido
	cp 008h		;5c8b
	ret c			;5c8d
	xor a			;5c8e
	ld (0e23bh),a		;5c8f   ; 0xE23B cuadros del paso del fundido
	ld b,00fh		;5c92   ; los 15 colores de 0xE660: rojo, azul y verde - 1 sin bajar de 0
	ld hl,0e660h		;5c94   ; 0xE660 paleta en RAM (16 x 2)
L_5C97:
	ld a,(hl)			;5c97   ; azul (nibble bajo) - 1 sin bajar de 0
	and 00fh		;5c98
	ld c,a			;5c9a
	jr z,L_5C9F		;5c9b
	dec a			;5c9d
	ld c,a			;5c9e
L_5C9F:
	ld a,(hl)			;5c9f
	and 0f0h		;5ca0
	jr z,L_5CA6		;5ca2
	sub 010h		;5ca4
L_5CA6:
	add a,c			;5ca6   ; rojo y azul de vuelta
	ld (hl),a			;5ca7
	inc hl			;5ca8
	ld a,(hl)			;5ca9   ; el verde
	and 00fh		;5caa
	jr z,L_5CB0		;5cac
	dec a			;5cae   ; - 1 sin bajar de 0
	ld (hl),a			;5caf
L_5CB0:
	inc hl			;5cb0
	djnz L_5C97		;5cb1
	call manda_paleta		;5cb3   ; manda_paleta: Los 16 colores de 0xE660 al VDP
	ld a,(0e23ah)		;5cb6   ; al octavo paso se acaba (0xE239 = 0)
	inc a			;5cb9
	ld (0e23ah),a		;5cba   ; 0xE23A pasos del fundido
	cp 008h		;5cbd
	ret c			;5cbf
	xor a			;5cc0
	ld (0e23ah),a		;5cc1   ; 0xE23A pasos del fundido
	ld (0e239h),a		;5cc4   ; 0xE239 fundido de la paleta (1 apaga, 2/3 enciende)
	ret			;5cc7
huerfano_fundido:		; Codigo sin llamar: `inc hl` y vuelve al bucle del fundido
	inc hl			;5cc8
	jr L_5CB0		;5cc9
encender:		; Sube la paleta un punto cada 8 cuadros hacia la de destino (0xE23D)
	ld a,(0e239h)		;5ccb   ; 0xE239 fundido de la paleta (1 apaga, 2/3 enciende)
	cp 003h		;5cce
	jr z,L_5CD9		;5cd0
	cp 002h		;5cd2
	ret nz			;5cd4
	ld b,008h		;5cd5
	jr L_5CDB		;5cd7
L_5CD9:
	ld b,008h		;5cd9
L_5CDB:
	ld a,(0e23bh)		;5cdb   ; 0xE23B cuadros del paso del fundido
	inc a			;5cde
	ld (0e23bh),a		;5cdf   ; 0xE23B cuadros del paso del fundido
	cp b			;5ce2
	ret c			;5ce3
	xor a			;5ce4
	ld (0e23bh),a		;5ce5   ; 0xE23B cuadros del paso del fundido
	ld hl,(0e23dh)		;5ce8   ; 0xE23D paleta de destino (puntero)
	ld b,010h		;5ceb
	ld de,0e660h		;5ced   ; 0xE660 paleta en RAM (16 x 2)
L_5CF0:
	push bc			;5cf0
	ld a,(0e000h)		;5cf1   ; 0xE000 partida de verdad (1) o demo (0)
	and a			;5cf4
	jr z,L_5CF7		;5cf5
L_5CF7:
	ld a,(0e23ch)		;5cf7   ; 0xE23C: un juego de colores que no se tocan (b0:5D63) mientras se enciende
	and a			;5cfa
	jr z,L_5D1C		;5cfb
	push hl			;5cfd
	push de			;5cfe
	ld hl,05d63h		;5cff
	add a,a			;5d02   ; x2: palabras
	add a,l			;5d03   ; HL + A
	jr nc,L_5D07		;5d04
	inc h			;5d06
L_5D07:
	ld l,a			;5d07
	ld e,(hl)			;5d08   ; el puntero a la lista de colores quietos
	inc hl			;5d09
	ld d,(hl)			;5d0a
	ex de,hl			;5d0b
	ld c,(hl)			;5d0c   ; cuantos
	inc hl			;5d0d
	ld a,b			;5d0e   ; el numero de este color (16 - B)
	neg		;5d0f
	and 00fh		;5d11
L_5D13:
	cp (hl)			;5d13   ; esta en la lista?
	jr z,color_quieto		;5d14
	inc hl			;5d16
	dec c			;5d17
	jr nz,L_5D13		;5d18   ; el siguiente de la lista
	pop de			;5d1a
	pop hl			;5d1b
L_5D1C:
	ld a,(hl)			;5d1c   ; rojo y azul + 1 hasta el de destino
	and 0f0h		;5d1d
	ld c,a			;5d1f
	ld a,(de)			;5d20
	and 0f0h		;5d21
	ld b,a			;5d23
	cp c			;5d24
	jr z,L_5D2A		;5d25
	add a,010h		;5d27
	ld b,a			;5d29
L_5D2A:
	ld a,(hl)			;5d2a   ; azul del color actual
	and 00fh		;5d2b
	ld c,a			;5d2d
	ld a,(de)			;5d2e   ; y del de destino
	and 00fh		;5d2f
	cp c			;5d31
	jr z,L_5D35		;5d32
	inc a			;5d34   ; si no ha llegado, + 1
L_5D35:
	add a,b			;5d35
	ld (de),a			;5d36
	inc de			;5d37
	inc hl			;5d38
	ld c,(hl)			;5d39   ; verde + 1
	ld a,(de)			;5d3a
	cp c			;5d3b
	jr z,L_5D40		;5d3c
	inc a			;5d3e
	ld (de),a			;5d3f
L_5D40:
	inc de			;5d40
	inc hl			;5d41
	pop bc			;5d42
	djnz L_5CF0		;5d43
	call manda_paleta		;5d45   ; al VDP; al octavo paso se acaba, tambien 0xE23C
	ld a,(0e23ah)		;5d48   ; 0xE23A pasos del fundido
	inc a			;5d4b
	ld (0e23ah),a		;5d4c   ; 0xE23A pasos del fundido
	cp 008h		;5d4f
	ret c			;5d51
	xor a			;5d52
	ld (0e23ah),a		;5d53   ; 0xE23A pasos del fundido
	ld (0e239h),a		;5d56   ; 0xE239 fundido de la paleta (1 apaga, 2/3 enciende)
	ld (0e23ch),a		;5d59   ; 0xE23C colores que no se encienden
	ret			;5d5c
color_quieto:		; Ese color no se toca: siguiente
	pop de			;5d5d
	pop hl			;5d5e
	inc de			;5d5f
	inc hl			;5d60
	jr L_5D40		;5d61

; ----------------------------------------------------------------------
; DATOS colores_quietos: Los juegos de colores que no se encienden: punteros
;   (w) y listas (cuantos, colores)
;   0x5d63..0x5d76  (19 bytes)
DATA_colores_quietos:
	defb 06bh,05dh,06bh,05dh,074h,05dh,074h,05dh,008h,001h,002h,005h,006h,007h,008h,00eh	; 5d63  k]k]t]t]........
	defb 00fh,001h,001h	; 5d73

; ======================================================================
; CODIGO 0x5d76..0x5df4  (126 bytes)
; ======================================================================


borra_puntuacion:		; 0xE200-0xE20B a cero
	ld hl,0e200h		;5d76   ; 0xE200 puntuacion en cifras (8)
	ld b,00ch		;5d79
L_5D7B:
	ld (hl),000h		;5d7b
	inc hl			;5d7d
	djnz L_5D7B		;5d7e
	ret			;5d80
pon_r6:		; R#6 (patrones de sprites) = A
	di			;5d81
	ld b,a			;5d82
	ld a,(00007h)		;5d83   ; 0x0007 puerto del VDP de la BIOS
	ld c,a			;5d86
	inc c			;5d87
	out (c),b		;5d88
	ld a,086h		;5d8a
	out (c),a		;5d8c
	ei			;5d8e
	ret			;5d8f
rellena_vram:		; DE bytes de la VRAM HL con A (puerto 0x98)
	di			;5d90
	push bc			;5d91
	push af			;5d92
	ex de,hl			;5d93
	call vram_escribir		;5d94   ; vram_escribir: Pone la direccion DE de la VRAM para escribir
	pop af			;5d97
	ld l,a			;5d98
	pop de			;5d99
L_5D9A:
	out (c),l		;5d9a   ; el byte A al puerto 0x98
	dec de			;5d9c   ; DE veces
	ld a,e			;5d9d
	or d			;5d9e
	jr nz,L_5D9A		;5d9f
	ei			;5da1
	ret			;5da2
copia_a_vram:		; BC bytes de HL a la VRAM DE (direccion de 17 bits: R#14 con los bits altos)
	push bc			;5da3
	call vram_escribir		;5da4   ; vram_escribir: Pone la direccion DE de la VRAM para escribir
	pop de			;5da7
L_5DA8:
	outi		;5da8   ; un byte de HL al puerto 0x98
	dec de			;5daa   ; DE veces
	ld a,d			;5dab
	or e			;5dac
	jr nz,L_5DA8		;5dad
	ei			;5daf
	ret			;5db0
vram_escribir:		; Pone la direccion DE de la VRAM para escribir (R#14 = bits 14-15, luego los 14 de abajo con 0x40); C = 0x98
	ld a,(00007h)		;5db1   ; 0x0007 puerto del VDP de la BIOS
	inc a			;5db4   ; +1: el de control
	ld c,a			;5db5   ; en C
	ld a,d			;5db6
	and 0c0h		;5db7
	rlca			;5db9
	rlca			;5dba
	di			;5dbb
	out (c),a		;5dbc
	ld a,08eh		;5dbe
	out (c),a		;5dc0
	ld a,e			;5dc2
	out (c),a		;5dc3
	ld a,d			;5dc5
	and 03fh		;5dc6
	or 040h		;5dc8
	out (c),a		;5dca
	dec c			;5dcc
	ret			;5dcd
copia_de_vram:		; BC bytes de la VRAM HL a DE (para leer)
	push bc			;5dce
	ex de,hl			;5dcf
	ld a,(00007h)		;5dd0   ; 0x0007 puerto del VDP de la BIOS
	inc a			;5dd3   ; +1: el de control
	ld c,a			;5dd4   ; en C
	ld a,d			;5dd5
	and 0c0h		;5dd6
	rlca			;5dd8
	rlca			;5dd9
	di			;5dda
	out (c),a		;5ddb
	ld a,08eh		;5ddd
	out (c),a		;5ddf
	ld a,e			;5de1
	out (c),a		;5de2
	ld a,d			;5de4
	and 03fh		;5de5
	out (c),a		;5de7
	dec c			;5de9
	pop de			;5dea
L_5DEB:
	ini		;5deb   ; un byte del puerto 0x98 a HL
	dec de			;5ded   ; DE veces
	ld a,d			;5dee
	or e			;5def
	jr nz,L_5DEB		;5df0
	ei			;5df2
	ret			;5df3

; ----------------------------------------------------------------------
; DATOS dibujos_bolas: Cuatro dibujos de sprite de 16 x 16 (32 bytes cada
;   uno): las bolas, a VRAM 0xF300 (b0:5279)
;   0x5df4..0x5e74  (128 bytes)
DATA_dibujos_bolas:
	defb 000h,001h,003h,007h,00fh,01fh,03fh,03fh	; 5df4  ......??
	defb 07fh,07fh,07fh,03dh,001h,003h,007h,000h	; 5dfc  ...=....
	defb 000h,000h,080h,0c0h,0e0h,0f0h,0f8h,0f8h	; 5e04  ........
	defb 0fch,0fch,0fch,078h,000h,080h,0c0h,000h	; 5e0c  ...x....
	defb 000h,000h,03ch,07eh,07fh,07fh,07fh,03fh	; 5e14  ..<~...?
	defb 03fh,01fh,00fh,007h,003h,001h,000h,000h	; 5e1c  ?.......
	defb 000h,000h,078h,0fch,0fch,0fch,0fch,0f8h	; 5e24  ..x.....
	defb 0f8h,0f0h,0e0h,0c0h,080h,000h,000h,000h	; 5e2c  ........
	defb 000h,007h,00fh,00fh,00fh,007h,03fh,07fh	; 5e34  ......?.
	defb 07fh,07fh,07fh,03dh,001h,003h,007h,000h	; 5e3c  ...=....
	defb 000h,0c0h,0e0h,0e0h,0e0h,0c0h,0f8h,0fch	; 5e44  ........
	defb 0fch,0fch,0fch,078h,000h,080h,0c0h,000h	; 5e4c  ...x....
	defb 000h,001h,003h,007h,00fh,01fh,03fh,07fh	; 5e54  ......?.
	defb 07fh,03fh,01fh,00fh,007h,003h,001h,000h	; 5e5c  .?......
	defb 000h,000h,080h,0c0h,0e0h,0f0h,0f8h,0fch	; 5e64  ........
	defb 0fch,0f8h,0f0h,0e0h,0c0h,080h,000h,000h	; 5e6c  ........

; ======================================================================
; CODIGO 0x5e74..0x5ea4  (48 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== La demo =====
; ----------------------------------------------------------------------
elige_demo:		; En la demo: 0xE005 = 1 y la siguiente de las cuatro (0xE004): fase, modo y pulsaciones de b0:441B
	ld a,(0e000h)		;5e74   ; 0xE000 partida de verdad (1) o demo (0)
	and a			;5e77
	ret nz			;5e78
	inc a			;5e79
	ld (0e005h),a		;5e7a   ; 0xE005 la demo esta en marcha
	ld a,(0e004h)		;5e7d   ; 0xE004 la demo que toca (0-3)
	ld b,a			;5e80
	inc a			;5e81
	and 003h		;5e82
	ld (0e004h),a		;5e84   ; 0xE004 la demo que toca (0-3)
	ld a,b			;5e87
	ld hl,0441bh		;5e88
	add a,a			;5e8b
	add a,a			;5e8c   ; x2: palabras
	add a,l			;5e8d   ; HL + A
	jr nc,L_5E91		;5e8e
	inc h			;5e90
L_5E91:
	ld l,a			;5e91
	ld a,(hl)			;5e92
	ld (0e010h),a		;5e93   ; 0xE010 fase (0-0x33)
	inc hl			;5e96
	ld a,(hl)			;5e97
	ld (0e009h),a		;5e98   ; 0xE009 modo: 0 = 1P, 1 = 2P
	inc hl			;5e9b
	ld e,(hl)			;5e9c
	inc hl			;5e9d
	ld d,(hl)			;5e9e
	ld (0e007h),de		;5e9f   ; 0xE007 puntero a las pulsaciones de la demo (banco 0x10)
	ret			;5ea3

; ----------------------------------------------------------------------
; DATOS orden_hmmc_letras: La orden HMMC de 0xE650 para las letras: 8 x 8 en
;   la pagina 3, Y 0xC0
;   0x5ea4..0x5eaf  (11 bytes)
DATA_orden_hmmc_letras:
	defb 000h,000h,0c8h,003h,000h,001h,008h,000h,0ffh,000h,0c0h	; 5ea4  ...........

; ======================================================================
; CODIGO 0x5eaf..0x5f94  (229 bytes)
; ======================================================================


fuente:		; Desempaqueta la fuente del banco 6 (0x380 bytes, 2 puntos por cada par de bits: 0xE0 / 0x0E) en 0xC000 y la pinta en la pagina 3
	ld hl,05ea4h		;5eaf
	ld de,0e650h		;5eb2   ; 0xE650 orden del VDP (R#32-R#46)
	ld bc,0000bh		;5eb5
	ldir		;5eb8
	ld b,024h		;5eba   ; R#36-R#46 de la orden
	call orden_vdp		;5ebc   ; orden_vdp: Manda al VDP la orden de 0xE650 desde el registro B
	ld a,006h		;5ebf
	ld (0e01ch),a		;5ec1   ; 0xE01C banco puesto en 0x6000
	ld (06800h),a		;5ec4   ; mapper: ventana 0x6000
	ld hl,06000h		;5ec7
	ld de,0c000h		;5eca
	ld bc,00380h		;5ecd
L_5ED0:
	push bc			;5ed0
	ld b,004h		;5ed1
	ld c,(hl)			;5ed3   ; 4 bytes de salida por cada byte de entrada
L_5ED4:
	bit 7,c		;5ed4
	jr z,L_5EDD		;5ed6
	ld a,0e0h		;5ed8
	ld (de),a			;5eda
	jr L_5EDF		;5edb
L_5EDD:
	xor a			;5edd
	ld (de),a			;5ede
L_5EDF:
	rlc c		;5edf   ; el segundo bit de la pareja
	bit 7,c		;5ee1
	jr z,L_5EE9		;5ee3   ; a 1: el punto de la derecha tambien (0x0E)
	ld a,(de)			;5ee5   ; color 0xE en el nibble bajo
	add a,00eh		;5ee6
	ld (de),a			;5ee8
L_5EE9:
	rlc c		;5ee9
	inc de			;5eeb
	djnz L_5ED4		;5eec
	inc hl			;5eee
	pop bc			;5eef
	dec bc			;5ef0
	ld a,b			;5ef1
	or c			;5ef2
	jr nz,L_5ED0		;5ef3
	ld hl,0506dh		;5ef5   ; la orden de 32 x 8 de b0:506D, desde X = 8
	ld de,0e650h		;5ef8   ; 0xE650 orden del VDP (R#32-R#46)
	ld bc,0000bh		;5efb
	ldir		;5efe
	ld hl,00008h		;5f00
	ld (0e654h),hl		;5f03   ; 0xE654 orden: X de destino
	ld (0e656h),hl		;5f06   ; 0xE656 orden: Y de destino
	ld a,0c0h		;5f09
	ld (0e652h),a		;5f0b   ; 0xE652 orden: Y de origen
	ld hl,0c000h		;5f0e   ; 16 tiras de 32 x 8 en la fila de Y 0xC0, otras 16 en la de 0xC0 + 0x80, 12 en la siguiente y 64 mas
	ld de,00000h		;5f11
	ld b,010h		;5f14
	call fuente_tiras		;5f16   ; fuente_tiras: B tiras de 32 x 8
	ld de,00080h		;5f19
	ld b,010h		;5f1c
	call fuente_tiras		;5f1e   ; fuente_tiras: B tiras de 32 x 8
	ld a,(0e652h)		;5f21   ; 0xE652 orden: Y de origen
	add a,008h		;5f24
	ld (0e652h),a		;5f26   ; 0xE652 orden: Y de origen
	ld de,00000h		;5f29
	ld b,00ch		;5f2c
	call fuente_tiras		;5f2e   ; fuente_tiras: B tiras de 32 x 8
	ld b,002h		;5f31
L_5F33:
	push bc			;5f33
	ld a,(0e652h)		;5f34   ; 0xE652 orden: Y de origen
	add a,008h		;5f37
	ld (0e652h),a		;5f39   ; 0xE652 orden: Y de origen
	ld de,00000h		;5f3c
	ld b,020h		;5f3f
	call fuente_tiras		;5f41   ; fuente_tiras: B tiras de 32 x 8
	pop bc			;5f44
	djnz L_5F33		;5f45
	ret			;5f47
fuente_tiras:		; B tiras de 32 x 8 (32 bytes cada una, b0:5078) avanzando 8 puntos en X
	ld (0e650h),de		;5f48   ; 0xE650 orden del VDP (R#32-R#46)
	push bc			;5f4c
	push hl			;5f4d
	push de			;5f4e
	call hmmc		;5f4f   ; hmmc: HMMC
	pop hl			;5f52
	ld de,00008h		;5f53
	add hl,de			;5f56
	ex de,hl			;5f57
	pop hl			;5f58
	ld bc,00020h		;5f59
	add hl,bc			;5f5c
	pop bc			;5f5d
	djnz fuente_tiras		;5f5e
	ret			;5f60
tanda_de_musica:		; La tanda de musica de la fase (b0:4C36 -> 0xE012); 0xFF = fase especial: la de antes y 0xE234 = 1
	xor a			;5f61
	ld (0e234h),a		;5f62   ; 0xE234 fase especial
	ld a,(0e010h)		;5f65   ; 0xE010 fase (0-0x33)
	ld hl,04c36h		;5f68
	add a,l			;5f6b   ; HL + A
	jr nc,L_5F6F		;5f6c
	inc h			;5f6e   ; acarreo
L_5F6F:
	ld l,a			;5f6f
	ld a,(hl)			;5f70
	ld (0e012h),a		;5f71   ; 0xE012 tanda de musica de la fase
	cp 0ffh		;5f74
	jr nz,L_5F81		;5f76
	dec hl			;5f78
	ld a,(hl)			;5f79
	ld (0e012h),a		;5f7a   ; 0xE012 tanda de musica de la fase
	inc a			;5f7d
	ld (0e234h),a		;5f7e   ; 0xE234 fase especial
L_5F81:
	ld a,(0e234h)		;5f81   ; 0xE234 = 6 o 0: 0xE235 (el turno) a 0
	cp 006h		;5f84
	jr z,L_5F8A		;5f86
	and a			;5f88
	ret nz			;5f89
L_5F8A:
	xor a			;5f8a
	ld (0e235h),a		;5f8b   ; 0xE235 turno en la fase especial
	ret			;5f8e
boton_a:		; A = 0xE600 (el boton A del jugador 1) y Z si no esta
	ld a,(0e600h)		;5f8f   ; 0xE600 J1 boton A (pulsado ahora)
	and a			;5f92   ; Cy = 0
	ret			;5f93

; ----------------------------------------------------------------------
; DATOS textos_titulo_pequeno: Textos que se escriben letra a letra en GAME
;   OVER y resultados (0xFF salta de linea, 0xFF 0xFF acaba)
;   0x5f94..0x6000  (108 bytes)
DATA_textos_titulo_pequeno:
	defb 05bh,06dh,00ah,010h,044h,05eh,043h,05fh,04fh,041h,054h,010h,063h,051h,059h,0ffh	; 5f94  [m..D^C_OAT.cQY.
	defb 059h,063h,047h,010h,045h,043h,068h,055h,010h,04bh,052h,04bh,05eh,041h,04fh,041h	; 5fa4  YcG.EChU.KRK^AOA
	defb 058h,055h,0ffh,055h,047h,066h,04bh,041h,063h,051h,061h,00ah,00ah,0ffh,0ffh,05bh	; 5fb4  XU.UGfKAcQa....[
	defb 06eh,05bh,06eh,05bh,06eh,00ah,010h,053h,078h,042h,04bh,078h,073h,00bh,0ffh,060h	; 5fc4  n[n[n..SxBKxs..`
	defb 04ch,078h,045h,04bh,041h,04fh,078h,06ah,042h,010h,051h,051h,078h,048h,068h,045h	; 5fd4  LxEKAOxjB.QQxHhE
	defb 0ffh,063h,061h,068h,045h,010h,045h,06dh,045h,078h,043h,065h,0ffh,001h,000h,045h	; 5fe4  .cahE.EmExCe...E
	defb 04eh,078h,043h,068h,04eh,078h,0ffh,0ffh,051h,078h,048h,068h	; 5ff4  NxChNx..QxHh
