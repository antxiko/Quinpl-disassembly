; ==========================================================================
; QUINPL - disquete MSX2+ - juego
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; DATOS sin_cabecera: Ceros: el disco no lleva la cabecera "AB" del cartucho
;   (el cargador salta directo a 0x4010)
;   0x4000..0x4010  (16 bytes)
DATA_sin_cabecera:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4000  ................

; ======================================================================
; CODIGO 0x4010..0x43e7  (983 bytes)
; ======================================================================


L_4010:
	di			;4010
	ld sp,(0fc4ah)		;4011
	ld hl,0fd9fh		;4015   ; 0xFD9F H.TIMI
	ld de,08153h		;4018
	ld bc,00005h		;401b
	ldir		;401e
	ld a,0c9h		;4020   ; `ret` en H.KEYI y H.TIMI mientras se prepara todo
	ld (0fd9ah),a		;4022   ; 0xFD9A H.KEYI
	ld (0fd9fh),a		;4025   ; 0xFD9F H.TIMI
	call 00041h		;4028   ; BIOS DISSCR - Inhibits the screen display
	call 00138h		;402b   ; BIOS RSLREG - Reads the primary slot register | slot primario de la pagina 1 (la del cartucho)
	rrca			;402e   ; bits 2-3: el slot de la pagina 1
	rrca			;402f
	and 003h		;4030
	ld c,a			;4032   ; C = slot primario
	ld b,000h		;4033
	ld hl,0fcc1h		;4035   ; EXPTBL: si ese slot esta expandido
	add hl,bc			;4038
	ld c,a			;4039
	ld a,(hl)			;403a   ; bit 7 de EXPTBL: expandido
	and 080h		;403b
	or c			;403d
	ld c,a			;403e
	inc hl			;403f   ; SLTTBL del slot: el secundario de la pagina 1
	inc hl			;4040   ; SLTTBL esta 4 bytes mas alla
	inc hl			;4041
	inc hl			;4042
	ld a,(hl)			;4043
	and 00ch		;4044   ; bits 2-3: el secundario de la pagina 1
	or c			;4046
	ld (0bc0bh),a		;4047   ; guarda el slot del cartucho en 0xBC0B (formato ENASLT)
	di			;404a
	ld a,(0bc0bh)		;404b   ; 0xBC0B slot del cartucho (formato ENASLT)
	ld hl,0bc00h		;404e   ; 0xBC00 partida de verdad (1) o demo (0)
	ld (hl),000h		;4051
	ld de,0bc01h		;4053
	ld bc,02200h		;4056
	ldir		;4059
	ld (0bc0bh),a		;405b   ; 0xBC0B slot del cartucho (formato ENASLT)
	call 08500h		;405e   ; presentacion: El logotipo de Bit2 en SCREEN 2 con cuatro sprites que vuela (juego_8000)
	ld a,005h		;4061   ; SUB-ROM 0x01B5 = CHGMOD con A = 5: SCREEN 5
	ld ix,001b5h		;4063   ; IX = la rutina 0x01B5 de la SUB-ROM
	call 0015fh		;4067   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way
	call L_60F4		;406a
	ld hl,0fbf0h		;406d   ; la cola del teclado de la BIOS vaciada (PUTPNT = GETPNT)
	ld (0f3f8h),hl		;4070
	ld (0f3fah),hl		;4073
	ld hl,0bd10h		;4076   ; 0xBD10: la lista de registros que la interrupcion de linea manda al VDP (parte de abajo)
	ld (hl),000h		;4079
	inc hl			;407b
	ld (hl),097h		;407c
	inc hl			;407e
	ld a,(0ffe7h)		;407f   ; 0xFFE7 RG8SAV
	or 002h		;4082
	ld (hl),a			;4084
	inc hl			;4085
	ld (hl),088h		;4086
	inc hl			;4088
	ld (hl),03fh		;4089
	inc hl			;408b
	ld (hl),082h		;408c
	inc hl			;408e
	ld (hl),01ch		;408f
	inc hl			;4091
	ld (hl),093h		;4092
	inc hl			;4094
	ld a,(0f3dfh)		;4095   ; 0xF3DF RG0SAV
	or 010h		;4098
	ld (hl),a			;409a
	inc hl			;409b
	ld (hl),080h		;409c
	ld hl,0bd20h		;409e   ; 0xBD20: la lista del retrazado (parte de arriba)
	ld a,(0f3dfh)		;40a1   ; 0xF3DF RG0SAV
	and 0efh		;40a4
	ld (hl),a			;40a6
	inc hl			;40a7
	ld (hl),080h		;40a8
	inc hl			;40aa
	ld (hl),01fh		;40ab
	inc hl			;40ad
	ld (hl),082h		;40ae
	inc hl			;40b0
	inc hl			;40b1
	ld (hl),097h		;40b2
	inc hl			;40b4
	ld a,(0ffe7h)		;40b5   ; 0xFFE7 RG8SAV
	and 0fdh		;40b8
	ld (hl),a			;40ba
	inc hl			;40bb
	ld (hl),088h		;40bc
	inc hl			;40be
	call 08358h		;40bf   ; 0x8358 busca la SRAM del FM-PAC y 0x82BE el MSX-MUSIC
	call 082beh		;40c2   ; b02 busca_msx_music: Busca en los 16 slots la ROM de MSX-MUSIC
	call 0827ah		;40c5   ; es_msx2_mas: El numero del VDP en S#1 (juego_8000)
	ld a,00ah		;40c8   ; los cuatro juegos de letras desde el disco: b:8000 (A = 0x0A), b:8005 (8), b:800A (9) y el siguiente (7)
	call 08000h		;40ca
	ld a,008h		;40cd
	call 08005h		;40cf
	ld a,009h		;40d2
	call 0800ah		;40d4
	ld a,007h		;40d7
	call 0800fh		;40d9
	ld a,001h		;40dc
	ld (0bc02h),a		;40de
	call silencio		;40e1
	ld a,003h		;40e4   ; fila 3 bit 3 (tecla F) pulsada al arrancar: 0xBC0E = 0, no se usa la SRAM del FM-PAC
	call 00141h		;40e6   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 3,a		;40e9
	jr nz,L_40F1		;40eb
	xor a			;40ed
	ld (0bc0eh),a		;40ee   ; 0xBC0E SRAM del FM-PAC (0x54 si la hay)
L_40F1:
	ld a,008h		;40f1   ; fila 8 bit 3 (DEL) pulsada al arrancar: 0x83C5 borra la partida guardada en el FM-PAC; sin DEL ni se mira la BS
	call 00141h		;40f3   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 3,a		;40f6
	jr nz,L_410B		;40f8
	call 083c5h		;40fa   ; b02 borra_partida: Borra la partida guardada
	ld a,007h		;40fd   ; con DEL pulsada, tambien la BS (fila 7 bit 5): 0xBC03 = 1, vidas sin fin. Hay que mantener DEL y BS juntas
	call 00141h		;40ff   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 5,a		;4102
	jr nz,L_410B		;4104
	ld a,001h		;4106
	ld (0bc03h),a		;4108   ; 0xBC03 vidas sin fin (BS al arrancar)
L_410B:
	di			;410b   ; H.KEYI = jp 53B6: la interrupcion (b0:5521 en el cartucho)
	ld hl,053b6h		;410c
	ld (0fd9bh),hl		;410f
	ld a,0c3h		;4112
	ld (0fd9ah),a		;4114
	ei			;4117

; ----------------------------------------------------------------------
; ===== El titulo =====
; ----------------------------------------------------------------------
titulo:		; Pantalla del titulo: dibujo, letrero de 1P / 2P MODE, espera la eleccion o la demo [b00:416E, la rutina cambia en el disco]
	xor a			;4118
	ld (0bc05h),a		;4119   ; ni demo (0xBC05, 0xBC06) ni partida (0xBC00)
	ld (0bc06h),a		;411c   ; 0xBC06 la demo ya lee sus pulsaciones
	ld (0bc00h),a		;411f   ; 0xBC00 partida de verdad (1) o demo (0)
	inc a			;4122
	ld (0bc02h),a		;4123
	call 00041h		;4126   ; BIOS DISSCR - Inhibits the screen display
	call L_4FE1		;4129
	call silencio		;412c
	call borra_puntuacion		;412f
	call introduccion		;4132
	call borra_vram		;4135   ; borra_vram: Las paginas 0 y 1 de la VRAM
	xor a			;4138
	call pon_paleta		;4139   ; pon_paleta: Paleta A de la tabla de b0
	ld a,00dh		;413c
	call 08051h		;413e
	xor a			;4141
	ld (0bd7ch),a		;4142
	ld hl,09c00h		;4145
	ld e,(hl)			;4148
	inc hl			;4149
	ld d,(hl)			;414a
	call dibuja_guion		;414b   ; b02 dibuja_guion: Dibuja un guion de piezas
	ld a,0c0h		;414e   ; 0xBC32 = 0xC0: atributo de las letras
	ld (0bc32h),a		;4150   ; 0xBC32 Y de las letras en la pagina 3
	call orden_letras		;4153   ; orden_letras: Copia en 0xBDA0 la orden de b0
	ld hl,00267h		;4156
	ld de,058e1h		;4159
	call texto		;415c
	ld hl,002a7h		;415f
	ld de,058e9h		;4162
	call texto		;4165
	ld hl,002e7h		;4168
	ld de,058f1h		;416b
	call texto		;416e
	ld a,01eh		;4171
	call pon_r6		;4173
	ld iy,0dc00h		;4176   ; 0xDC00: el objeto del cursor (tipo 5)
	ld (iy+003h),005h		;417a
	call L_50A9		;417e   ; carga_sprites: Los patrones de sprites de la fase
	call borra_objetos		;4181   ; borra_objetos: A cero 0xDC40-0xE8FF y 0xCC00-0xCFFF, y los 32 sprites de 0xDC00 fuera
	call prepara_sprites		;4184   ; prepara_sprites: Los 32 objetos de 0xDC00
	ld iy,0bc80h		;4187   ; 0xBC80: la flecha del cursor, Y = 0x9B (1P)
	ld (iy+000h),093h		;418b
	ld (iy+001h),025h		;418f
	ld (iy+002h),044h		;4193
	call manda_sprites		;4197
	call L_71E7		;419a
	call 00044h		;419d   ; BIOS ENASCR - Displays the screen
	xor a			;41a0   ; 1P por defecto (0xBC09 = 0)
	ld (0bc09h),a		;41a1   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	xor a			;41a4
	ld (0bd90h),a		;41a5   ; 0xBD90 contador de cuadros 0
	ld (0bd50h),a		;41a8
	call silencio		;41ab   ; silencio: Calla todo
	ld a,001h		;41ae   ; la musica 1, la del titulo
	call pide_musica		;41b0   ; pide_musica: Musica A
titulo_espera:		; Espera: fin de la musica -> demo; boton -> partida; arriba/abajo mueven la flecha [b00:420B, la rutina cambia en el disco]
	ld a,(0bdd2h)		;41b3   ; 0xBDD2/0xBDD3: la musica sigue sonando? si acaba, a la demo con 0xBC00 = 0
	ld b,a			;41b6
	ld a,(0bdd3h)		;41b7   ; 0xBDD3 musica sonando
	or b			;41ba
	jr z,empieza		;41bb
	ld a,(0bd50h)		;41bd
	and a			;41c0
	jr nz,L_420E		;41c1
	ld a,(0bd90h)		;41c3   ; 0xBD90 contador de cuadros 0
	cp 008h		;41c6
	jr c,titulo_espera		;41c8
	xor a			;41ca
	ld (0bd90h),a		;41cb   ; 0xBD90 contador de cuadros 0
	ld a,(0bd68h)		;41ce
	cp 001h		;41d1
	jr z,L_41F4		;41d3
	cp 005h		;41d5
	jr nz,titulo_espera		;41d7
	ld a,(iy+000h)		;41d9
	cp 093h		;41dc
	jr z,L_41EC		;41de
	cp 0a3h		;41e0
	jr nz,titulo_espera		;41e2
	ld (iy+000h),0b3h		;41e4
	ld a,002h		;41e8
	jr L_4206		;41ea
L_41EC:
	ld (iy+000h),0a3h		;41ec
	ld a,001h		;41f0
	jr L_4206		;41f2
L_41F4:
	ld a,(iy+000h)		;41f4   ; la flecha en 2P (0xA3) o en DISK LOAD (0xB3)
	cp 0a3h		;41f7
	jr z,L_4201		;41f9
	cp 0b3h		;41fb   ; DISK LOAD
	jr z,L_41EC		;41fd
	jr titulo_espera		;41ff
L_4201:
	ld (iy+000h),093h		;4201
	xor a			;4205
L_4206:
	ld (0bc09h),a		;4206   ; 0xBC09 = modo (0 = 1P, 1 = 2P)
	call manda_sprites		;4209   ; manda_sprites: Los atributos de 0xBC80 a la VRAM 0xFA00
	jr titulo_espera		;420c
L_420E:
	xor a			;420e
	ld (0bd50h),a		;420f
	ld a,001h		;4212
	ld (0bc00h),a		;4214   ; 0xBC00 = 1: partida de verdad

; ----------------------------------------------------------------------
; ===== Empieza la partida (o la demo) =====
; ----------------------------------------------------------------------
empieza:		; Borra el estado de la partida (0xBC10-0xE08F, 0xE100-0xE1FF) y prepara la fase [b00:4252, la rutina cambia en el disco]
	call 00041h		;4217   ; BIOS DISSCR - Inhibits the screen display
	ld (iy+000h),0ech		;421a   ; sprite fuera (Y 0xEC)
	call manda_sprites		;421e
	call borra_vram		;4221   ; borra_vram: Las paginas 0 y 1 de la VRAM
	call silencio		;4224   ; silencio: Calla todo
	ld hl,0bc10h		;4227   ; 0xBC10 fase (0-0x33)
	ld b,080h		;422a
L_422C:
	ld (hl),000h		;422c
	inc hl			;422e
	djnz L_422C		;422f
	ld a,(0bc00h)		;4231   ; 0xBC00 partida de verdad (1) o demo (0)
	and a			;4234
	jr z,L_4254		;4235
	ld a,004h		;4237   ; partida nueva: 4 vidas de reserva (el cartucho da 2, b00:4275)
	ld (0bc11h),a		;4239   ; 0xBC11 vidas de reserva (BCD)
	ld a,(0bc09h)		;423c   ; el modo 2 es la tercera opcion del titulo, DISK LOAD: carga la partida del disco y juega en 1P
	cp 002h		;423f
	jr nz,L_424F		;4241
	xor a			;4243
	ld (0bc09h),a		;4244   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	call disk_load		;4247   ; DISK LOAD (b:5E22): si se sale con el boton B, al titulo
	jp c,titulo		;424a
	jr fase		;424d
L_424F:
	call 08412h		;424f   ; 1P o 2P: como el cartucho, la partida del FM-PAC si la hay (b:8412 = b02:9928)
	jr fase		;4252
L_4254:
	call elige_demo		;4254   ; elige_demo: En la demo
fase:		; Una fase: pantalla, jugadores y reloj [b00:4282, la rutina cambia en el disco]
	ld ix,0dc00h		;4257   ; 0xDC00 objetos-sprite (32 x 16 bytes)
	call 00041h		;425b   ; BIOS DISSCR - Inhibits the screen display
L_425E:
	call borra_objetos		;425e   ; 0x5055, 0x57F4 (silencio), 0x58FC (el marcador)
	call silencio		;4261   ; silencio: Calla todo
	call marcador		;4264   ; marcador: La parte de arriba
	ld (ix+00ah),080h		;4267   ; el jugador 1 (0xDC00): X = 0x80, Y = 0x78, tipo 0x0B, dibujo 0x6C
	ld (ix+00bh),078h		;426b   ; +0x0B X
	ld (ix+003h),00bh		;426f   ; +0x03 color
	ld (ix+013h),06ch		;4273   ; +0x13 color del segundo
	ld a,(0bc09h)		;4277   ; en 2P, el jugador 2 (0xDC20) al lado: X = 0x90, dibujo 0x67
	and a			;427a
	jr z,L_4299		;427b
	push ix		;427d   ; guarda IX
	ld ix,0dc20h		;427f   ; 0xDC20 jugador 2
	ld (ix+00ah),090h		;4283   ; +0x0A Y de los pies
	ld (ix+00bh),078h		;4287   ; +0x0B X
	ld (ix+003h),00bh		;428b   ; +0x03 color
	ld (ix+013h),067h		;428f   ; +0x13 color del segundo
	ld (ix+01fh),001h		;4293   ; +0x1F es el jugador 2
	pop ix		;4297
L_4299:
	ld a,(0bc25h)		;4299   ; 0xBC25 traje de los jugadores (0-2)
	and a			;429c
	jr nz,L_42A3		;429d
	ld a,01eh		;429f
	jr L_42AD		;42a1
L_42A3:
	cp 001h		;42a3
	jr nz,L_42AB		;42a5
	ld a,01bh		;42a7
	jr L_42AD		;42a9
L_42AB:
	ld a,01ah		;42ab
L_42AD:
	call pon_r6		;42ad   ; pon_r6: R#6
	call tanda_de_musica		;42b0   ; tanda_de_musica: La tanda de musica de la fase
	call L_50A9		;42b3   ; carga_sprites: Los patrones de sprites de la fase
	call L_716C		;42b6   ; b02 prepara_tablero: Borra el estado del tablero, pone la fila de suelo
	ld a,(0bc05h)		;42b9   ; el reloj (0xBD31, BCD): demo 0x10, contrarreloj 0x40, si 0xBC13 0x20, si no 0x99
	and a			;42bc
	jr nz,L_42D5		;42bd
	ld a,(0bc19h)		;42bf   ; 0xBC19 fase de bonificacion (contrarreloj)
	and a			;42c2
	jr nz,L_42EB		;42c3
	ld a,(0bc13h)		;42c5   ; 0xBC13 segunda vuelta
	and a			;42c8
	jr z,L_42E0		;42c9
	ld a,020h		;42cb
	ld (0bd31h),a		;42cd   ; 0xBD31 reloj (BCD)
	ld (0bd33h),a		;42d0   ; 0xBD33 reloj dibujado (BCD)
	jr L_42F5		;42d3
L_42D5:
	ld a,010h		;42d5
	ld (0bd31h),a		;42d7   ; 0xBD31 reloj (BCD)
	inc a			;42da
	ld (0bd33h),a		;42db   ; 0xBD33 reloj dibujado (BCD)
	jr L_42F5		;42de
L_42E0:
	ld a,099h		;42e0
	ld (0bd31h),a		;42e2   ; 0xBD31 reloj (BCD)
	xor a			;42e5
	ld (0bd33h),a		;42e6   ; 0xBD33 reloj dibujado (BCD)
	jr L_42F5		;42e9
L_42EB:
	ld a,040h		;42eb
	ld (0bd31h),a		;42ed   ; 0xBD31 reloj (BCD)
	ld a,041h		;42f0
	ld (0bd33h),a		;42f2   ; 0xBD33 reloj dibujado (BCD)
L_42F5:
	ld a,r		;42f5   ; R al azar: 0xBD43 = 0x28-0x47
	and 01fh		;42f7
	add a,028h		;42f9
	ld (0bd43h),a		;42fb   ; 0xBD43 segundos para la cosa siguiente (al azar)
	xor a			;42fe   ; borra los contadores del reloj y todas las pulsaciones (0xE600-0xE647)
	ld (0bd30h),a		;42ff   ; 0xBD30 cuadros del segundo
	ld (0bd32h),a		;4302   ; 0xBD32 cuarto del dibujo del reloj
	ld (0bd52h),a		;4305
	ld (0bd50h),a		;4308
	ld (0bd5ah),a		;430b   ; 0xBD5A demo: corta (boton A)
	ld (0bd68h),a		;430e
	ld (0bd90h),a		;4311   ; 0xBD90 contador de cuadros 0
	ld (0bd91h),a		;4314   ; 0xBD91 contador de cuadros 1
	ld (0bd97h),a		;4317
	ld (0bd54h),a		;431a   ; 0xBD54 J2 boton A (pulsado ahora)
	ld (0bd56h),a		;431d   ; 0xBD56 J2 boton B (pulsado ahora)
	ld (0bd60h),a		;4320   ; 0xBD60 F2 (pulsado ahora)
	ld (0bd65h),a		;4323   ; 0xBD65 F1: rendirse (pulsado ahora)
	call 08500h		;4326   ; presentacion: El logotipo de Bit2 en SCREEN 2 con cuatro sprites que vuela (juego_8000)
	call jugador		;4329   ; 0x6200: el jugador 1 (IX = 0xDC00); en 2P tambien el 2 (0xDC20)
	ld a,(0bc09h)		;432c   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	and a			;432f
	jr z,L_433D		;4330
	push ix		;4332   ; guarda IX
	ld ix,0dc20h		;4334   ; 0xDC20 jugador 2
	call jugador		;4338   ; b02 jugador: Un cuadro del jugador IX
	pop ix		;433b
L_433D:
	call 08500h		;433d   ; presentacion: El logotipo de Bit2 en SCREEN 2 con cuatro sprites que vuela (juego_8000)
	call prepara_sprites		;4340   ; sprites y marcador
	call manda_sprites		;4343   ; manda_sprites: Los atributos de 0xBC80 a la VRAM 0xFA00
	call cifras_puntuacion		;4346   ; cifras_puntuacion: Las 8 cifras de 0xBD08-0xBD0B en 0xBD00
	ld a,(0bc19h)		;4349   ; la paleta de la fase: contrarreloj 7, fase 0x32 la 7, 0xBD34 la 2; si no 2 + fase/10 (8 + fase/10 con 0xBC13)
	and a			;434c
	jr z,L_4353		;434d
	ld a,007h		;434f
	jr L_4383		;4351
L_4353:
	ld a,(0bc10h)		;4353   ; 0xBC10 fase (0-0x33)
	cp 032h		;4356
	jr nz,L_435E		;4358
	ld a,007h		;435a
	jr L_4383		;435c
L_435E:
	ld b,a			;435e
	ld a,(0bd34h)		;435f   ; 0xBD34 fase especial
	and a			;4362
	ld a,b			;4363
	jr z,L_436A		;4364
	ld a,002h		;4366
	jr L_4383		;4368
L_436A:
	ld b,000h		;436a
paleta_por_decenas:		; Fase / 10 en B (resta de 10 en 10) [b00:4380, la rutina cambia en el disco]
	sub 00ah		;436c
	jr c,L_4373		;436e
	inc b			;4370
	jr paleta_por_decenas		;4371
L_4373:
	ld a,(0bc13h)		;4373   ; 0xBC13 segunda vuelta
	and a			;4376
	jr z,L_437E		;4377
	ld a,b			;4379
	add a,008h		;437a
	jr L_4383		;437c
L_437E:
	ld a,b			;437e
	add a,002h		;437f
	jr L_4383		;4381
L_4383:
	call pon_paleta		;4383   ; pon_paleta: Paleta A de la tabla de b0
	ld a,(0bc10h)		;4386   ; las fases 10, 20, 30, 40, 50 (0x09, 0x13, 0x1D, 0x27, 0x31) cambian cuatro colores; la 0x33 la paleta 0x0D
	cp 009h		;4389
	jr z,L_43A3		;438b
	cp 013h		;438d
	jr z,L_43A8		;438f
	cp 01dh		;4391
	jr z,L_43AD		;4393
	cp 027h		;4395
	jr z,L_43B2		;4397
	cp 031h		;4399
	jr z,L_43B7		;439b
	cp 033h		;439d
	jr z,L_43BC		;439f
	jr $+106		;43a1
L_43A3:
	ld hl,043e7h		;43a3
	jr colores_de_fase		;43a6
L_43A8:
	ld hl,043ebh		;43a8
	jr colores_de_fase		;43ab
L_43AD:
	ld hl,043efh		;43ad
	jr colores_de_fase		;43b0
L_43B2:
	ld hl,043f3h		;43b2
	jr colores_de_fase		;43b5
L_43B7:
	ld hl,043f7h		;43b7
	jr colores_de_fase		;43ba
L_43BC:
	ld a,00dh		;43bc   ; paleta 0x0D
	call pon_paleta		;43be   ; pon_paleta: Paleta A de la tabla de b0
	jp fase_en_marcha		;43c1   ; fase_en_marcha: Enciende la pantalla y entra en el bucle del cuadro
colores_de_fase:		; Pone dos parejas de colores (0xBDBC, 0xBDC0) de la tabla HL y la tanda de 0x43FF en 0xBDB2 [b00:43D8, la rutina cambia en el disco]
	ld a,(hl)			;43c4
	ld (0bdbch),a		;43c5   ; primer color de la pareja 1: rojo * 16 + azul
	inc hl			;43c8
	ld a,(hl)			;43c9
	ld (0bdbdh),a		;43ca   ; y su verde
	inc hl			;43cd
	ld a,(hl)			;43ce
	ld (0bdc0h),a		;43cf   ; la pareja 2: rojo y azul
	inc hl			;43d2
	ld a,(hl)			;43d3
	ld (0bdc1h),a		;43d4   ; y verde
	ld hl,043ffh		;43d7   ; la tanda comun de 0x43FF: ocho bytes a 0xBDB2
	ld de,0bdb2h		;43da
	ld bc,00008h		;43dd
	ldir		;43e0
	call manda_paleta		;43e2   ; manda_paleta: Los 16 colores de 0xBDB0 al VDP
	jr $+38		;43e5

; ----------------------------------------------------------------------
; DATOS colores_decenas: Cuatro bytes de color (dos parejas RB, G) para las
;   fases 10, 20, 30, 40 y 50 [b00:43FB]
;   0x43e7..0x43ff  (24 bytes)
DATA_colores_decenas:
	defb 073h,003h,073h,005h,062h,003h,037h,002h,060h,003h,074h,004h,023h,005h,070h,000h	; 43e7  s.s.b.7.`.t.#.p.
	defb 073h,003h,073h,005h,073h,005h,036h,003h	; 43f7  s.s.s.6.

; ----------------------------------------------------------------------
; DATOS colores_comunes: Ocho bytes de paleta que colores_de_fase copia en
;   0xBDB2 [b00:4413]
;   0x43ff..0x4407  (8 bytes)
DATA_colores_comunes:
	defb 054h,005h,043h,004h,032h,003h,021h,002h	; 43ff  T.C.2.!.

; ----------------------------------------------------------------------
; DATOS fases_demo: Las fases de las cuatro demos (elige_demo, 0x5DC7): las
;   mismas que el cartucho; lo que leen como pulsaciones sale del disco
;   (sector 0x3C + demo), y esos cuatro sectores son copia de los 0x132-0x135
;   (el modulo de musica del PSG): otras "pulsaciones" que en el cartucho
;   0x4407..0x440b  (4 bytes)
DATA_fases_demo:
	defb 000h,00eh,017h,025h	; 4407

; ======================================================================
; CODIGO 0x440b..0x4b98  (1933 bytes)
; ======================================================================


fase_en_marcha:		; Enciende la pantalla y entra en el bucle del cuadro [b00:442B]
	call 00044h		;440b   ; BIOS ENASCR - Displays the screen
	ld a,(0bc19h)		;440e   ; contrarreloj: 0xBD39 = 2, la animacion de entrada
	and a			;4411
	jr z,L_4420		;4412
	ld a,002h		;4414
	ld (0bd39h),a		;4416   ; 0xBD39 fundido de la paleta (1 apaga, 2/3 enciende)
	xor a			;4419
	ld (0bd3bh),a		;441a   ; 0xBD3B cuadros del paso del fundido
	ld (0bd3ah),a		;441d   ; 0xBD3A pasos del fundido
L_4420:
	ld a,001h		;4420   ; 0xBC17 = 1: la interrupcion ya mueve la partida
	ld (0bc17h),a		;4422   ; 0xBC17 la interrupcion mueve la partida
	ld a,(0bc00h)		;4425   ; en la demo 0xBC06 = 1: se leen las pulsaciones de la demo
	and a			;4428
	jr nz,L_442F		;4429
	inc a			;442b
	ld (0bc06h),a		;442c   ; 0xBC06 la demo ya lee sus pulsaciones
L_442F:
	ld a,(0bc17h)		;442f   ; 0xBC17 la interrupcion mueve la partida
	and a			;4432
	jr nz,L_442F		;4433
	ld a,(0bd6ch)		;4435   ; 0xBD6C fase superada
	and a			;4438
	jp nz,fase_superada		;4439
	ld a,(0bd6bh)		;443c   ; 0xBD6B vida perdida o tiempo acabado
	and a			;443f
	jp nz,fin_de_vida		;4440
	ld a,(0bd62h)		;4443   ; 0xBD62 STOP, la pausa (pulsado ahora)
	and a			;4446
	jp nz,huerfano_pausa		;4447
	ld a,(0bd60h)		;444a   ; F2 (0xBD60): la propia interrupcion la borra en b0:55FF antes de que este bucle la mire (medido: con F2 solo corren b0:5638-5642 y b0:5605); y si llegara, b0:4541 vuelve a 0x4451. F2 no hace nada
	and a			;444d
	jp nz,L_446D		;444e
L_4451:
	ld a,(0bc00h)		;4451   ; en la demo, una pulsacion (0xBD5A) la corta y vuelve al titulo (0x4B20)
	and a			;4454
	jp nz,L_442F		;4455   ; bucle_cuadro: Bucle principal
	ld a,(0bd5ah)		;4458   ; 0xBD5A demo: corta (boton A)
	and a			;445b
	jp z,L_442F		;445c   ; bucle_cuadro: Bucle principal
	xor a			;445f
	ld (0bd5ah),a		;4460   ; 0xBD5A demo: corta (boton A)
	jp prepara_fase		;4463   ; prepara_fase: Limpia lo de la fase anterior y elige
huerfano_pausa:		; Codigo sin llamar (ni call, ni jp, ni puntero en la ROM; no corre en la cobertura): borra 0xBD62 y sigue en 0x4451. Esta justo delante de b0:4541, el destino de F2 [b00:453A, la rutina cambia en el disco]
	xor a			;4466
	ld (0bd62h),a		;4467   ; 0xBD62 STOP, la pausa (pulsado ahora)
	jp L_4451		;446a
L_446D:
	jp L_4451		;446d   ; el destino de F2: un salto de vuelta al bucle (resto de una tecla de pruebas desactivada)
musica_de_fase:		; Pone la musica que toca (0x57CB): la de la fase, la de contrarreloj o la de la fase extra [b00:4544, la rutina cambia en el disco]
	ld a,(0bd6ch)		;4470   ; nada si la fase ya se ha acabado
	and a			;4473
	ret nz			;4474
	ld a,(0bd6bh)		;4475   ; 0xBD6B vida perdida o tiempo acabado
	and a			;4478
	ret nz			;4479
	ld a,(0bd34h)		;447a   ; 0xBD34 fase especial
	and a			;447d
	jr nz,L_4484		;447e
L_4480:
	ld a,001h		;4480
	jr L_4499		;4482
L_4484:
	cp 006h		;4484   ; la musica de la fase especial (como b0:4561)
	jr z,L_4490		;4486
	cp 007h		;4488
	jr c,L_4480		;448a
	ld a,003h		;448c
	jr L_4499		;448e
L_4490:
	ld a,(0bd40h)		;4490
	cp 009h		;4493
	jr c,L_4480		;4495
	ld a,005h		;4497
L_4499:
	jp pide_musica		;4499   ; pide_musica: Musica A
fin_de_vida:		; Se acabo el tiempo o el jugador cayo: animacion, una vida menos o fin de la partida [b00:4585, la rutina cambia en el disco]
	ld a,001h		;449c
	ld (0bc17h),a		;449e   ; 0xBC17 la interrupcion mueve la partida
	ld a,(0bd64h)		;44a1   ; en pausa no
	and a			;44a4
	jr z,L_44AB		;44a5
	ld a,001h		;44a7
	jr L_44BC		;44a9
L_44AB:
	ld a,(0bc03h)		;44ab   ; 0xBC03 (BS al arrancar) fuera de la demo: vidas infinitas, se sigue jugando
	and a			;44ae
	jr z,L_44C2		;44af
	ld a,(0bc05h)		;44b1   ; 0xBC05 la demo esta en marcha
	and a			;44b4
	jr nz,L_44C2		;44b5
	xor a			;44b7
	ld (0bd6bh),a		;44b8   ; 0xBD6B vida perdida o tiempo acabado
	inc a			;44bb
L_44BC:
	ld (0bc17h),a		;44bc   ; 0xBC17 la interrupcion mueve la partida
	jp L_4451		;44bf
L_44C2:
	call silencio		;44c2   ; silencio y cuatro pasos del recuento
	ld b,004h		;44c5
L_44C7:
	push bc			;44c7
	call reloj_paso		;44c8   ; reloj_paso: Un paso del dibujo del reloj
	pop bc			;44cb
	djnz L_44C7		;44cc
	call jugador		;44ce   ; b02 jugador: Un cuadro del jugador IX
	ld a,(0bc09h)		;44d1   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	and a			;44d4
	jr z,L_44E2		;44d5
	push ix		;44d7   ; guarda IX
	ld ix,0dc20h		;44d9   ; 0xDC20 jugador 2
	call jugador		;44dd   ; b02 jugador: Un cuadro del jugador IX
	pop ix		;44e0
L_44E2:
	call L_4722		;44e2
	xor a			;44e5   ; 0xBD90: contador de la animacion de la caida
	ld (iy+005h),a		;44e6
	ld (0bd90h),a		;44e9   ; 0xBD90 contador de cuadros 0
	ld a,01dh		;44ec   ; R#6 = 0x1D
	call pon_r6		;44ee   ; pon_r6: R#6
	ld a,002h		;44f1
	call pide_musica		;44f3   ; pide_musica: Musica A
caida:		; El jugador parpadea (dibujos 0x00/0x04 y 0x30/0x34 cada 4 cuadros), luego 0x08/0x0C, hasta 0xB0 [b00:45DC]
	ld a,001h		;44f6
	ld (0bc17h),a		;44f8   ; 0xBC17 la interrupcion mueve la partida
	ld a,(0bd90h)		;44fb   ; 0xBD90 contador de cuadros 0
	cp 0b0h		;44fe
	jr nc,tras_caida		;4500
	cp 080h		;4502
	jr nc,L_453A		;4504
	and 004h		;4506
	jr z,L_4522		;4508
	ld (ix+002h),000h		;450a   ; +0x02 dibujo
	ld (ix+012h),004h		;450e   ; +0x12 dibujo del segundo
	ld a,(0bc09h)		;4512   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	and a			;4515
	jr z,L_4538		;4516
	ld (ix+022h),000h		;4518   ; +0x22 jugador 2: dibujo
	ld (ix+032h),004h		;451c   ; +0x32 jugador 2: dibujo del segundo
	jr L_4538		;4520
L_4522:
	ld (ix+002h),030h		;4522   ; +0x02 dibujo
	ld (ix+012h),034h		;4526   ; +0x12 dibujo del segundo
	ld a,(0bc09h)		;452a   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	and a			;452d
	jr z,L_4538		;452e
	ld (ix+022h),030h		;4530   ; +0x22 jugador 2: dibujo
	ld (ix+032h),034h		;4534   ; +0x32 jugador 2: dibujo del segundo
L_4538:
	jr caida		;4538
L_453A:
	ld (ix+002h),008h		;453a   ; +0x02 dibujo
	ld (ix+012h),00ch		;453e   ; +0x12 dibujo del segundo
	ld a,(0bc09h)		;4542   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	and a			;4545
	jr z,L_4538		;4546
	ld (ix+022h),008h		;4548   ; +0x22 jugador 2: dibujo
	ld (ix+032h),00ch		;454c   ; +0x32 jugador 2: dibujo del segundo
	jr L_4538		;4550
tras_caida:		; Limpia lo de la vida y decide: contrarreloj acaba, vida de reserva o GAME OVER [b00:4638]
	call espera_musica		;4552   ; espera_musica: Espera a que acabe la musica
	xor a			;4555
	ld (ix+006h),a		;4556   ; +0x06 salto (0 no, 1 sube, 2 baja)
	ld (ix+009h),a		;4559   ; +0x09 en el aire
	ld (ix+026h),a		;455c   ; +0x26 jugador 2: +6
	ld (ix+029h),a		;455f
	ld (0bc62h),a		;4562
	ld (0bc63h),a		;4565
	ld (0bc78h),a		;4568   ; 0xBC78 R#23: scroll vertical
	ld (0bc79h),a		;456b   ; 0xBC79 scroll: lineas (palabra)
	ld (0bc7ah),a		;456e
	ld (0bc7bh),a		;4571   ; 0xBC7B scroll: fila de casillas de arriba
	ld (0bd98h),a		;4574   ; 0xBD98 J1: objeto en la mano
	ld (0bd99h),a		;4577   ; 0xBD99 J1: usos que le quedan
	ld (0bd9ah),a		;457a   ; 0xBD9A J2: objeto en la mano
	ld (0bd9bh),a		;457d   ; 0xBD9B J2: usos que le quedan
	ld (0bc25h),a		;4580   ; 0xBC25 traje de los jugadores (0-2)
	ld (0bc17h),a		;4583   ; 0xBC17 la interrupcion mueve la partida
	call 00041h		;4586   ; BIOS DISSCR - Inhibits the screen display | pantalla apagada, tablero, marcador y sprites de nuevo
	call pon_r23		;4589   ; pon_r23: R#23
	call silencio		;458c   ; silencio: Calla todo
	call quita_sprites		;458f   ; quita_sprites: Los 8 sprites de 0xDC00 fuera
	call borra_e900		;4592   ; borra_e900: Los 16 objetos de 0xCF00 a cero
	call prepara_sprites		;4595   ; prepara_sprites: Los 32 objetos de 0xDC00
	call manda_sprites		;4598   ; manda_sprites: Los atributos de 0xBC80 a la VRAM 0xFA00
	call borra_vram		;459b   ; borra_vram: Las paginas 0 y 1 de la VRAM
	ld a,(0bd34h)		;459e   ; en la fase especial a dos, se cambia de jugador (0xBD35 = 1 - 0xBD35)
	and a			;45a1
	jr z,L_45B3		;45a2
	ld a,(0bc09h)		;45a4   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	and a			;45a7
	jr z,L_45B3		;45a8
	ld a,(0bd35h)		;45aa   ; 0xBD35 turno en la fase especial
	neg		;45ad
	inc a			;45af
	ld (0bd35h),a		;45b0   ; 0xBD35 turno en la fase especial
L_45B3:
	ld a,(0bc19h)		;45b3   ; contrarreloj (0xBC19): se vuelve al titulo con 0xBD3F = 1
	and a			;45b6
	jr z,L_45CA		;45b7
	xor a			;45b9
	ld (0bc19h),a		;45ba   ; 0xBC19 fase de bonificacion (contrarreloj)
	ld (0bd6bh),a		;45bd   ; 0xBD6B vida perdida o tiempo acabado
	ld (0bd65h),a		;45c0   ; 0xBD65 F1: rendirse (pulsado ahora)
	inc a			;45c3
	ld (0bd3fh),a		;45c4
	jp prepara_fase		;45c7   ; prepara_fase: Limpia lo de la fase anterior y elige
L_45CA:
	ld a,(0bc11h)		;45ca   ; 0xBC11: vidas de reserva; si queda alguna, se repite la fase
	and a			;45cd
	jp z,L_45DF		;45ce
	dec a			;45d1
	ld (0bc11h),a		;45d2   ; 0xBC11 vidas de reserva (BCD)
	xor a			;45d5
	ld (0bd6bh),a		;45d6   ; 0xBD6B vida perdida o tiempo acabado
	ld (0bd65h),a		;45d9   ; 0xBD65 F1: rendirse (pulsado ahora)
	jp L_425E		;45dc
L_45DF:
	ld a,(0bc00h)		;45df   ; sin vidas: en la demo, al titulo; en partida, GAME OVER y la puntuacion
	and a			;45e2
	jp z,al_titulo		;45e3   ; al_titulo: Pantalla apagada, sprites fuera y vuelta al titulo
game_over:		; Pantalla de GAME OVER con la puntuacion y la eleccion de CONTINUE / END [b00:46CC, la rutina cambia en el disco]
	ld a,0c0h		;45e6
	ld (0bc32h),a		;45e8   ; 0xBC32 Y de las letras en la pagina 3
	call orden_letras		;45eb   ; orden_letras: Copia en 0xBDA0 la orden de b0
	ld hl,0016ah		;45ee   ; letreros de b0:584C y 0x4BDB y la puntuacion (0xBD00, 8 cifras)
	ld de,05798h		;45f1
	call texto		;45f4   ; texto: Las letras de DE en la casilla HL, seguidas, hasta 0xFF
	ld hl,001c8h		;45f7   ; en la casilla 0x01C8
	ld de,04bdbh		;45fa   ; el texto
	call texto		;45fd   ; texto: Las letras de DE en la casilla HL, seguidas, hasta 0xFF
	ld hl,001ceh		;4600   ; en la casilla 0x01CE
	ld de,0bd00h		;4603   ; 0xBD00 puntuacion en cifras (8)
	ld b,008h		;4606
L_4608:
	ld a,(de)			;4608
	call letra		;4609   ; letra: La letra A en la casilla HL
	inc hl			;460c
	inc de			;460d
	djnz L_4608		;460e
	ld hl,00228h		;4610   ; los dos letreros de la eleccion (b0:5822 y b0:5831)
	ld de,0576eh		;4613
	call texto		;4616   ; texto: Las letras de DE en la casilla HL, seguidas, hasta 0xFF
	ld hl,00288h		;4619   ; en la casilla 0x0288
	ld de,0577dh		;461c
	call texto		;461f   ; texto: Las letras de DE en la casilla HL, seguidas, hasta 0xFF
	xor a			;4622
	ld (0bd90h),a		;4623   ; 0xBD90 contador de cuadros 0
	ld (0bd50h),a		;4626
	ld (0bd52h),a		;4629
	ld (0bd6bh),a		;462c   ; 0xBD6B vida perdida o tiempo acabado
	ld (0bd65h),a		;462f   ; 0xBD65 F1: rendirse (pulsado ahora)
	ld (0bc00h),a		;4632   ; 0xBC00 partida de verdad (1) o demo (0)
	call borra_e900		;4635   ; borra_e900: Los 16 objetos de 0xCF00 a cero
	call borra_objetos		;4638   ; borra_objetos: A cero 0xDC40-0xE8FF y 0xCC00-0xCFFF, y los 32 sprites de 0xDC00 fuera
	call titulo_pequeno		;463b   ; 0x48E7: el titulo pequeno
	ld a,008h		;463e   ; cursor de la eleccion: dibujos 8 y 0x0C
	ld (0bc82h),a		;4640
	ld (0bc8ah),a		;4643
	ld a,00ch		;4646
	ld (0bc86h),a		;4648
	ld (0bc8eh),a		;464b
	call manda_sprites		;464e   ; manda_sprites: Los atributos de 0xBC80 a la VRAM 0xFA00
	ld a,00dh		;4651   ; paleta 0x0D y la musica 0x0D
	call pon_paleta		;4653   ; pon_paleta: Paleta A de la tabla de b0
	call 00044h		;4656   ; BIOS ENASCR - Displays the screen
	ld a,004h		;4659
	call pide_musica		;465b   ; pide_musica: Musica A
	ld de,0600fh		;465e   ; 0x600F: el texto que se escribe letra a letra (0x49DC / 0x4A07), cada 3 cuadros (0xBD91)
	ld hl,0006dh		;4661
	ld a,l			;4664
	ld (0bd78h),a		;4665   ; 0xBD78 columna del texto
L_4668:
	ld a,(0bd91h)		;4668   ; 0xBD91 contador de cuadros 1
	cp 003h		;466b
	jr c,L_4668		;466d
	xor a			;466f
	ld (0bd91h),a		;4670   ; 0xBD91 contador de cuadros 1
	call escribe_letra		;4673   ; escribe_letra: Escribe la letra DE en la casilla HL
	jr nc,L_467D		;4676
	call muneco_habla		;4678   ; muneco_habla: Los dibujos del muneco del titulo pequeno segun el bit 3 de 0xBD92
	jr L_4668		;467b
L_467D:
	ld hl,00c00h		;467d   ; borra la parte de abajo (VRAM 0x0C00, 0x1C00 bytes)
	ld bc,01c00h		;4680
	xor a			;4683
	call 0016bh		;4684   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	xor a			;4687
	ld (0bd30h),a		;4688   ; 0xBD30 cuadros del segundo
	ld (0bd50h),a		;468b
	ld (0bd52h),a		;468e
	ld a,010h		;4691   ; el reloj de la eleccion: 10 (BCD)
	ld (0bd31h),a		;4693   ; 0xBD31 reloj (BCD)
	inc a			;4696
	ld (0bd33h),a		;4697   ; 0xBD33 reloj dibujado (BCD)
	ei			;469a
	call espera_musica		;469b   ; espera_musica: Espera a que acabe la musica
	ld a,03ch		;469e   ; 0xBD91 = 60
	ld (0bd91h),a		;46a0   ; 0xBD91 contador de cuadros 1
game_over_espera:		; Boton 1: terminar; boton 2: continuar; arriba/abajo mueven el cursor [b00:4795]
	ld a,(0bd50h)		;46a3   ; 0xE600 J1 boton A (pulsado ahora)
	and a			;46a6
	jr nz,al_titulo		;46a7
	ld a,(0bd52h)		;46a9   ; 0xE602 J1 boton B (pulsado ahora)
	and a			;46ac
	jr nz,continuar		;46ad
	ld a,(0bd91h)		;46af   ; cada 60 cuadros (0xBD91) un segundo menos
	cp 03ch		;46b2
	jr c,game_over_espera		;46b4
	xor a			;46b6
	ld (0bd91h),a		;46b7   ; 0xBD91 contador de cuadros 1
	ld a,(0bd31h)		;46ba   ; reloj a 0: se acaba, al titulo
	and a			;46bd
	jp z,al_titulo		;46be   ; al_titulo: Pantalla apagada, sprites fuera y vuelta al titulo
	ld hl,0008fh		;46c1   ; cuatro pasos del recuento en la casilla 0x008F
	ld (0bd70h),hl		;46c4   ; 0xBD70 casilla del reloj
	call L_5A67		;46c7
	call L_5A67		;46ca
	call L_5A67		;46cd
	call L_5A67		;46d0
	xor a			;46d3
	ld (0bd30h),a		;46d4   ; 0xBD30 cuadros del segundo
	ld (0bd6bh),a		;46d7   ; 0xBD6B vida perdida o tiempo acabado
	ld (0bd65h),a		;46da   ; 0xBD65 F1: rendirse (pulsado ahora)
	ld a,(0bd31h)		;46dd   ; reloj - 1 (BCD) y su copia + 1 en 0xBD33 para que se redibuje
	sub 001h		;46e0   ; - 1
	daa			;46e2   ; en BCD
	ld (0bd31h),a		;46e3   ; 0xBD31 reloj (BCD)
	inc a			;46e6
	ld (0bd33h),a		;46e7   ; 0xBD33 reloj dibujado (BCD)
	jr game_over_espera		;46ea
continuar:		; CONTINUE: puntuacion a cero (0xBC20, 10 bytes), 2 vidas y la misma fase [b00:47DE]
	call 00041h		;46ec   ; BIOS DISSCR - Inhibits the screen display
	ld hl,0bc20h		;46ef   ; 0xBC20 objetos que lleva el jugador (5)
	ld b,00ah		;46f2
L_46F4:
	ld (hl),000h		;46f4
	inc hl			;46f6
	djnz L_46F4		;46f7
	call borra_puntuacion		;46f9   ; borra_puntuacion: 0xBD00-0xBD0B a cero
	ld a,002h		;46fc
	ld (0bc11h),a		;46fe   ; 0xBC11 vidas de reserva (BCD)
	ld a,001h		;4701
	ld (0bc00h),a		;4703   ; 0xBC00 partida de verdad (1) o demo (0)
	jp prepara_fase		;4706   ; prepara_fase: Limpia lo de la fase anterior y elige
al_titulo:		; Pantalla apagada, sprites fuera y vuelta al titulo [b00:47FB]
	call 00041h		;4709   ; BIOS DISSCR - Inhibits the screen display
	call borra_vram		;470c   ; borra_vram: Las paginas 0 y 1 de la VRAM
	call prepara_sprites		;470f   ; prepara_sprites: Los 32 objetos de 0xDC00
	call manda_sprites		;4712   ; manda_sprites: Los atributos de 0xBC80 a la VRAM 0xFA00
	xor a			;4715
	ld (0bd6bh),a		;4716   ; 0xBD6B vida perdida o tiempo acabado
	ld (0bd65h),a		;4719   ; 0xBD65 F1: rendirse (pulsado ahora)
	ld (0bd6ch),a		;471c   ; 0xBD6C fase superada
	jp titulo		;471f   ; titulo: Pantalla del titulo
L_4722:
	ld hl,0dc40h		;4722   ; 0xDC40 objetos del tablero
	ld de,00010h		;4725
	ld b,006h		;4728
L_472A:
	ld (hl),0ech		;472a
	add hl,de			;472c
	djnz L_472A		;472d
	ret			;472f
fase_superada:		; Fase superada (0xBD6C): musica, animacion de los jugadores, recuento de la bonificacion [b00:4814, la rutina cambia en el disco]
	ld a,(0bd64h)		;4730   ; 0xBD64 en pausa
	and a			;4733
	jr z,L_473E		;4734
	ld a,001h		;4736
	ld (0bc17h),a		;4738   ; 0xBC17 la interrupcion mueve la partida
	jp L_4451		;473b
L_473E:
	ld a,(0bd6ch)		;473e   ; 0xBD6C = 3 (fase especial): sin la musica 0x0B
	cp 003h		;4741
	jr z,L_474D		;4743
	call silencio		;4745   ; silencio: Calla todo
	ld a,003h		;4748
	call pide_musica		;474a   ; pide_musica: Musica A
L_474D:
	ld b,004h		;474d   ; cuatro pasos del recuento
L_474F:
	push bc			;474f
	call reloj_paso		;4750   ; reloj_paso: Un paso del dibujo del reloj
	pop bc			;4753
	djnz L_474F		;4754
	call L_4722		;4756
	xor a			;4759
	ld (0bd90h),a		;475a   ; 0xBD90 contador de cuadros 0
	ld (ix+005h),a		;475d   ; +0x05 paso de la animacion
	inc a			;4760
	ld (0bc17h),a		;4761   ; 0xBC17 la interrupcion mueve la partida
	ld a,(0bc19h)		;4764   ; sin animacion: contrarreloj, 0xBD38 o 0xBD6C = 2
	and a			;4767
	jp nz,espera_animacion		;4768   ; espera_animacion: Espera a que 0xBD39 vuelva a 0
	ld a,(0bd38h)		;476b
	and a			;476e
	jr nz,espera_animacion		;476f
	ld a,(0bd6ch)		;4771   ; 0xBD6C fase superada
	cp 002h		;4774
	jr z,espera_animacion		;4776
	cp 003h		;4778   ; 0xBD6C = 3: directa a b0:48C5
	jr z,fase_especial_hecha		;477a
	ld (ix+002h),010h		;477c   ; los jugadores con los dibujos 0x10/0x14 (los brazos arriba)
	ld (ix+012h),014h		;4780   ; +0x12 dibujo del segundo
	ld a,(0bc09h)		;4784   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	and a			;4787
	jr z,L_4792		;4788
	ld (ix+022h),010h		;478a   ; +0x22 jugador 2: dibujo
	ld (ix+032h),014h		;478e   ; +0x32 jugador 2: dibujo del segundo
L_4792:
	ld a,01dh		;4792   ; R#6 = 0x1D
	call pon_r6		;4794   ; pon_r6: R#6
celebra:		; Cada 16 cuadros un paso (ix+5): en el 4 los sprites fuera; pinta los dibujos de 0x4BE1 en 0xBD36 [b00:4878]
	ld a,001h		;4797
	ld (0bc17h),a		;4799   ; 0xBC17 la interrupcion mueve la partida
	ld a,(0bd90h)		;479c   ; 0xBD90 contador de cuadros 0
	cp 010h		;479f
	jr c,celebra		;47a1
	xor a			;47a3
	ld (0bd90h),a		;47a4   ; 0xBD90 contador de cuadros 0
	ld a,(ix+005h)		;47a7   ; +0x05 paso de la animacion
	cp 004h		;47aa
	jr nz,L_47C5		;47ac
	ld a,0ech		;47ae
	ld (ix+000h),a		;47b0   ; +0x00 Y del sprite de arriba
	ld (ix+010h),a		;47b3   ; +0x10 Y del segundo sprite
	ld (ix+020h),a		;47b6   ; +0x20 jugador 2: Y
	ld (ix+030h),a		;47b9   ; +0x30 jugador 2: Y del segundo
	call prepara_sprites		;47bc   ; prepara_sprites: Los 32 objetos de 0xDC00
	call manda_sprites		;47bf   ; manda_sprites: Los atributos de 0xBC80 a la VRAM 0xFA00
	ld a,(ix+005h)		;47c2   ; +0x05 paso de la animacion
L_47C5:
	cp 008h		;47c5   ; en el paso 8 se acaba
	jr z,espera_animacion		;47c7
	ld hl,04be1h		;47c9
	add a,a			;47cc   ; x2: palabras
	add a,l			;47cd   ; HL + A
	jr nc,L_47D1		;47ce
	inc h			;47d0
L_47D1:
	ld l,a			;47d1
	ld e,(hl)			;47d2
	inc hl			;47d3
	ld d,(hl)			;47d4
	ld hl,(0bd36h)		;47d5   ; 0xBD36 casilla de la animacion de fase superada
	xor a			;47d8
	ld (0bd7ch),a		;47d9
	call dibujo_letras		;47dc   ; b02 dibujo_letras: Un dibujo de letras en la casilla HL
	inc (ix+005h)		;47df   ; +0x05 paso de la animacion
	jr celebra		;47e2
fase_especial_hecha:		; La fase especial: espera a la animacion de 0xBD39 [b00:48C5]
	call espera_musica		;47e4   ; espera_musica: Espera a que acabe la musica
	ld a,001h		;47e7
	ld (0bd39h),a		;47e9   ; 0xBD39 fundido de la paleta (1 apaga, 2/3 enciende)
espera_animacion:		; Espera a que 0xBD39 vuelva a 0 [b00:48CD]
	ld a,001h		;47ec
	ld (0bc17h),a		;47ee   ; 0xBC17 la interrupcion mueve la partida
	ld a,(0bd39h)		;47f1   ; 0xBD39 fundido de la paleta (1 apaga, 2/3 enciende)
	and a			;47f4
	jr nz,espera_animacion		;47f5
	call espera_musica		;47f7   ; espera_musica: Espera a que acabe la musica
	xor a			;47fa
	ld (0bd90h),a		;47fb   ; 0xBD90 contador de cuadros 0
	ld (0bc33h),a		;47fe   ; 0xBC33 tira de la fila que entra (0-8)
	call silencio		;4801   ; silencio: Calla todo
	call borra_objetos		;4804   ; borra_objetos: A cero 0xDC40-0xE8FF y 0xCC00-0xCFFF, y los 32 sprites de 0xDC00 fuera
	ld a,(0bc19h)		;4807   ; en el contrarreloj se vuelve al titulo
	and a			;480a
	jp nz,prepara_fase		;480b   ; prepara_fase: Limpia lo de la fase anterior y elige
resultados:		; Pantalla de resultados de la fase: tiempo que sobra x 3 de bonificacion [b00:48EF, la rutina cambia en el disco]
	xor a			;480e
	ld (0bc78h),a		;480f   ; 0xBC78 R#23: scroll vertical
	ld (0bc17h),a		;4812   ; 0xBC17 la interrupcion mueve la partida
	ld (0bc33h),a		;4815   ; 0xBC33 tira de la fila que entra (0-8)
	call 00041h		;4818   ; BIOS DISSCR - Inhibits the screen display
	call pon_r23		;481b   ; pon_r23: R#23
	call silencio		;481e   ; silencio: Calla todo
	call borra_objetos		;4821   ; borra_objetos: A cero 0xDC40-0xE8FF y 0xCC00-0xCFFF, y los 32 sprites de 0xDC00 fuera
	call borra_e900		;4824   ; borra_e900: Los 16 objetos de 0xCF00 a cero
	call borra_vram		;4827   ; borra_vram: Las paginas 0 y 1 de la VRAM
	ld a,(0bc10h)		;482a   ; 0xBC10 fase (0-0x33)
	cp 033h		;482d
	jr nz,L_4834		;482f
	call final_imagen		;4831
L_4834:
	ld a,00dh		;4834   ; paleta 0x0D
	call pon_paleta		;4836   ; pon_paleta: Paleta A de la tabla de b0
	call quita_sprites		;4839   ; quita_sprites: Los 8 sprites de 0xDC00 fuera
	call prepara_sprites		;483c   ; prepara_sprites: Los 32 objetos de 0xDC00
	call manda_sprites		;483f   ; manda_sprites: Los atributos de 0xBC80 a la VRAM 0xFA00
	ld a,0c0h		;4842
	ld (0bc32h),a		;4844   ; 0xBC32 Y de las letras en la pagina 3
	call orden_letras		;4847   ; orden_letras: Copia en 0xBDA0 la orden de b0
	ld a,(0bd6ch)		;484a   ; 0xBD6C = 3: la de la fase especial (0x4ACD)
	cp 003h		;484d
	jp z,resultados_especial		;484f   ; resultados_especial: Resultado de la fase especial
	ld hl,00264h		;4852
	ld de,05f94h		;4855
	call texto		;4858
	ld hl,00208h		;485b   ; el letrero de 0x4BDB y el numero de fase (0x4ABF)
	ld de,04bdbh		;485e   ; el texto
	call texto		;4861   ; texto: Las letras de DE en la casilla HL, seguidas, hasta 0xFF
	ld hl,0020eh		;4864
	call escribe_puntuacion		;4867   ; escribe_puntuacion: Las 8 cifras de 0xBD00 en la casilla HL
	ld hl,00188h		;486a   ; letrero de b0:4C6A y el tiempo sobrante (0xBD31, BCD)
	ld de,04bcch		;486d
	call texto		;4870   ; texto: Las letras de DE en la casilla HL, seguidas, hasta 0xFF
	ld hl,00191h		;4873
	ld a,(0bd31h)		;4876   ; 0xBD31 reloj (BCD)
	ld b,a			;4879
	and 0f0h		;487a
	jr z,L_4885		;487c
	rrca			;487e   ; nibble alto
	rrca			;487f
	rrca			;4880
	rrca			;4881   ; abajo
	call letra		;4882   ; letra: La letra A en la casilla HL
L_4885:
	ld a,b			;4885
	and 00fh		;4886
	inc hl			;4888
	call letra		;4889   ; letra: La letra A en la casilla HL
	ld c,000h		;488c   ; tiempo x 3 en BCD (C la cifra de mas)
	ld a,b			;488e
	add a,a			;488f
	daa			;4890
	jr nc,L_4894		;4891
	inc c			;4893
L_4894:
	add a,b			;4894
	daa			;4895
	jr nc,L_4899		;4896
	inc c			;4898
L_4899:
	ld b,a			;4899
	ld hl,001d2h		;489a   ; la bonificacion: centenas, decenas y unidades en 0xBD72-0xE624
	ld a,c			;489d
	ld (0bd72h),a		;489e   ; 0xBD72 bonificacion: centenas
	and a			;48a1
	jr z,L_48A7		;48a2
	call letra		;48a4   ; letra: La letra A en la casilla HL
L_48A7:
	inc hl			;48a7
	ld a,b			;48a8
	and 0f0h		;48a9
	or c			;48ab
	rrca			;48ac   ; nibble alto
	rrca			;48ad
	rrca			;48ae
	rrca			;48af   ; abajo
	ld c,a			;48b0
	and 00fh		;48b1
	ld (0bd73h),a		;48b3   ; 0xBD73 bonificacion: decenas
	ld d,a			;48b6
	ld a,(0bd72h)		;48b7   ; 0xBD72 bonificacion: centenas
	or d			;48ba
	ld a,d			;48bb
	jr z,L_48C1		;48bc
	call letra		;48be   ; letra: La letra A en la casilla HL
L_48C1:
	ld a,c			;48c1   ; se suma a la puntuacion (0x5B2C y 0x5B18)
	push hl			;48c2
	push bc			;48c3
	call suma_centenas		;48c4   ; suma_centenas: Suma A
	pop bc			;48c7
	pop hl			;48c8
	ld a,b			;48c9
	and 00fh		;48ca
	ld (0bd74h),a		;48cc
	ld b,a			;48cf
	inc hl			;48d0
	call letra		;48d1   ; letra: La letra A en la casilla HL
	xor a			;48d4
	inc hl			;48d5
	call letra		;48d6   ; letra: La letra A en la casilla HL
	ld a,b			;48d9
	rrca			;48da   ; nibble alto
	rrca			;48db
	rrca			;48dc
	rrca			;48dd   ; abajo
	call suma_unidades		;48de   ; suma_unidades: Suma A
	call titulo_pequeno		;48e1   ; titulo_pequeno: Los sprites del jugador
	jp resultados_texto		;48e4
titulo_pequeno:		; Los sprites del jugador (y el 2) junto al letrero, y el titulo pequeno [b00:49B5]
	ld a,01ch		;48e7   ; R#6 = 0x1C
	call pon_r6		;48e9   ; pon_r6: R#6
	call colores_sprites		;48ec   ; colores_sprites: Los colores de los 28 sprites
	ld iy,0bc80h		;48ef   ; los sprites 0 y 1 (0xBC80): el jugador 1 en (0x60, 0xB0)
	ld (iy+000h),0b0h		;48f3   ; +0x00 Y
	ld (iy+001h),060h		;48f7   ; +0x01 X
	ld (iy+002h),010h		;48fb   ; +0x02 dibujo
	ld (iy+004h),0b0h		;48ff
	ld (iy+005h),060h		;4903
	ld (iy+006h),014h		;4907
	ld a,(0bc09h)		;490b   ; en 2P el jugador 2 en (0x80, 0xB0)
	and a			;490e
	jr z,L_4929		;490f
	ld (iy+008h),0b0h		;4911
	ld (iy+009h),080h		;4915
	ld (iy+00ah),010h		;4919
	ld (iy+00ch),0b0h		;491d
	ld (iy+00dh),080h		;4921
	ld (iy+00eh),014h		;4925
L_4929:
	ld iy,0bcb8h		;4929   ; los seis sprites del titulo pequeno (0xBCB8): dos filas de tres en (0x20-0x30, 0x38-0x48)
	ld a,020h		;492d   ; fila de arriba: Y 0x20
	ld (iy+000h),a		;492f   ; +0x00 Y
	ld (iy+004h),a		;4932
	add a,010h		;4935   ; la de abajo: Y 0x30
	ld (iy+008h),a		;4937
	ld (iy+00ch),a		;493a
	ld (iy+010h),a		;493d
	ld (iy+014h),a		;4940
	ld a,040h		;4943   ; X 0x40 la primera columna
	ld (iy+001h),a		;4945   ; +0x01 X
	ld (iy+005h),a		;4948
	sub 008h		;494b   ; 0x38 la segunda
	ld (iy+009h),a		;494d
	ld (iy+00dh),a		;4950
	add a,010h		;4953   ; 0x48 la tercera
	ld (iy+011h),a		;4955
	ld (iy+015h),a		;4958
	ld (iy+002h),080h		;495b   ; sus dibujos: 0x80, 0xB0, 0xC8 y los de color (+4)
	ld (iy+006h),084h		;495f
	ld (iy+00ah),0b0h		;4963
	ld (iy+00eh),0b4h		;4967
	ld (iy+012h),0c8h		;496b
	ld (iy+016h),0cch		;496f
	ret			;4973
resultados_texto:		; El texto de 0x5FAD letra a letra; un boton lo acelera (0xBD91 = 0x10) [b00:4A42, la rutina cambia en el disco]
	call manda_sprites		;4974   ; manda_sprites: Los atributos de 0xBC80 a la VRAM 0xFA00
	call 00044h		;4977   ; BIOS ENASCR - Displays the screen
	call orden_letras		;497a   ; orden_letras: Copia en 0xBDA0 la orden de b0
	xor a			;497d
	ld (0bc1dh),a		;497e   ; la tecla S todavia no (0xBC1D)
	ld (0bd91h),a		;4981   ; 0xBD91 contador de cuadros 1
	ld (0bd50h),a		;4984   ; tampoco los botones A de los dos jugadores
	ld (0bd54h),a		;4987   ; 0xBD54 J2 boton A (pulsado ahora)
	ld de,05fadh		;498a
	ld hl,0006dh		;498d
	ld a,l			;4990
	ld (0bd78h),a		;4991   ; 0xBD78 columna del texto
L_4994:
	call tecla_s		;4994
	jr nz,L_49A5		;4997
	ld a,(0bd50h)		;4999
	and a			;499c
	jr nz,L_49A5		;499d
	ld a,(0bd54h)		;499f   ; 0xBD54 J2 boton A (pulsado ahora)
	and a			;49a2
	jr z,L_49AA		;49a3
L_49A5:
	ld a,010h		;49a5
	ld (0bd91h),a		;49a7   ; 0xBD91 contador de cuadros 1
L_49AA:
	call letra_si_toca		;49aa   ; una letra cada 8 cuadros (0x49D2); mientras, el muneco habla (0x4A07) y suena la musica (0x4480)
	jp nc,L_4A40		;49ad
	call muneco_habla		;49b0   ; muneco_habla: Los dibujos del muneco del titulo pequeno segun el bit 3 de 0xBD92
	push hl			;49b3
	push de			;49b4
	call L_4480		;49b5
	pop de			;49b8
	pop hl			;49b9
	jr L_4994		;49ba
tecla_s:		; Mientras sale el texto de resultados: la tecla S (fila 5 bit 0) pide guardar en el disco al acabar (0xBC1D = 1); A distinto de cero si se pulso
	ld a,(0bc1dh)		;49bc   ; ya pedido: A = 1 y el texto va deprisa
	and a			;49bf
	ret nz			;49c0
	push hl			;49c1
	push de			;49c2
	ld a,005h		;49c3   ; fila 5 de la matriz: S es el bit 0
	call 00141h		;49c5   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	pop de			;49c8
	pop hl			;49c9
	cpl			;49ca   ; a 1 si la S esta pulsada (la matriz da 0)
	and 001h		;49cb
	ret z			;49cd
	ld (0bc1dh),a		;49ce
	ret			;49d1
letra_si_toca:		; Cada 8 cuadros (0xBD91) escribe la letra siguiente; Cy = 1 si queda texto [b00:4A81]
	ld a,(0bd91h)		;49d2   ; 0xBD91 contador de cuadros 1
	cp 008h		;49d5
	ret c			;49d7
	xor a			;49d8
	ld (0bd91h),a		;49d9   ; 0xBD91 contador de cuadros 1
escribe_letra:		; Escribe la letra DE en la casilla HL; 0xFF salta de linea (dos filas abajo, columna de 0xBD78), 0xFF 0xFF acaba [b00:4A8B]
	call orden_letras		;49dc   ; orden_letras: Copia en 0xBDA0 la orden de b0
	ld a,0c0h		;49df
	ld (0bc32h),a		;49e1   ; 0xBC32 Y de las letras en la pagina 3
	ld a,(de)			;49e4
	cp 0ffh		;49e5
	jr nz,L_49FE		;49e7
	inc de			;49e9
	ld bc,00040h		;49ea
	add hl,bc			;49ed
	ld a,l			;49ee
	and 0e0h		;49ef
	ld l,a			;49f1
	ld a,(0bd78h)		;49f2   ; 0xBD78 columna del texto
	and 01fh		;49f5
	or l			;49f7
	ld l,a			;49f8
	ld a,(de)			;49f9
	cp 0ffh		;49fa
	jr z,L_4A05		;49fc
L_49FE:
	call letra		;49fe   ; letra: La letra A en la casilla HL
	inc hl			;4a01
	inc de			;4a02
	scf			;4a03   ; Cy = 1: queda texto
	ret			;4a04
L_4A05:
	and a			;4a05   ; Cy = 0: fin del texto
	ret			;4a06
muneco_habla:		; Los dibujos del muneco del titulo pequeno segun el bit 3 de 0xBD92 (0x4C14, dos juegos de tres) [b00:4AB6]
	push hl			;4a07
	push de			;4a08
	ld a,(0bd92h)		;4a09   ; 0xBD92 contador de cuadros 2
	and 008h		;4a0c
	rrca			;4a0e
	rrca			;4a0f
	rrca			;4a10
	ld b,a			;4a11
	add a,a			;4a12
	add a,b			;4a13
	ld hl,04c14h		;4a14
	add a,l			;4a17   ; HL + A
	jr nc,L_4A1B		;4a18
	inc h			;4a1a   ; acarreo
L_4A1B:
	ld l,a			;4a1b
	ld a,(hl)			;4a1c
	ld (iy+002h),a		;4a1d   ; +0x02 dibujo
	add a,004h		;4a20
	ld (iy+006h),a		;4a22
	inc hl			;4a25
	ld a,(hl)			;4a26
	ld (iy+00ah),a		;4a27
	add a,004h		;4a2a
	ld (iy+00eh),a		;4a2c
	inc hl			;4a2f
	ld a,(hl)			;4a30
	ld (iy+012h),a		;4a31
	add a,004h		;4a34
	ld (iy+016h),a		;4a36
	call manda_sprites		;4a39   ; manda_sprites: Los atributos de 0xBC80 a la VRAM 0xFA00
	pop de			;4a3c
	pop hl			;4a3d
	and a			;4a3e   ; Cy = 0
	ret			;4a3f
L_4A40:
	call tecla_s		;4a40
	jp nz,L_4B0D		;4a43
	ld a,(0bd91h)		;4a46   ; 0xBD91 contador de cuadros 1
	cp 003h		;4a49
	jr c,L_4A40		;4a4b
	xor a			;4a4d
	ld (0bd91h),a		;4a4e   ; 0xBD91 contador de cuadros 1
	call cifras_girando		;4a51   ; las cifras de la puntuacion dan vueltas (0x4A84)
	ld hl,001d2h		;4a54
	ld de,0bd72h		;4a57   ; 0xBD72 bonificacion: centenas
	ld b,003h		;4a5a
L_4A5C:
	call resta_cifra		;4a5c   ; resta_cifra: Una cifra de la bonificacion
	ld a,(de)			;4a5f
	and a			;4a60
	jr z,L_4A6D		;4a61
	ld a,00ch		;4a63   ; efecto 0x0C
	call pide_sonido		;4a65   ; pide_sonido: Efecto A
	call L_4480		;4a68
	jr L_4A40		;4a6b
L_4A6D:
	inc hl			;4a6d
	inc de			;4a6e
	djnz L_4A5C		;4a6f
	ld hl,0020eh		;4a71   ; al acabar, la puntuacion de verdad (0xBD00) y a la fase siguiente
	ld de,0bd00h		;4a74   ; 0xBD00 puntuacion en cifras (8)
	ld b,008h		;4a77
L_4A79:
	ld a,(de)			;4a79
	call letra		;4a7a   ; letra: La letra A en la casilla HL
	inc hl			;4a7d
	inc de			;4a7e
	djnz L_4A79		;4a7f
	jp L_4B0D		;4a81   ; a_la_siguiente: Espera 128 cuadros y fase + 1
cifras_girando:		; Las cifras de la puntuacion que no son espacio (0x10) pasan a 0xBD75 + 3, de 0 a 9 [b00:4B2D]
	ld hl,0020eh		;4a84
	ld de,0bd00h		;4a87   ; 0xBD00 puntuacion en cifras (8)
	ld b,008h		;4a8a
L_4A8C:
	ld a,(de)			;4a8c
	cp 010h		;4a8d
	jr z,L_4AA5		;4a8f
	ld c,003h		;4a91
	ld a,(0bd75h)		;4a93   ; 0xBD75 cifra que gira
L_4A96:
	inc a			;4a96
	cp 00ah		;4a97
	jr c,L_4A9C		;4a99
	xor a			;4a9b
L_4A9C:
	dec c			;4a9c
	jr nz,L_4A96		;4a9d
	ld (0bd75h),a		;4a9f   ; 0xBD75 cifra que gira
	call letra		;4aa2   ; letra: La letra A en la casilla HL
L_4AA5:
	inc de			;4aa5
	inc hl			;4aa6
	djnz L_4A8C		;4aa7
	ret			;4aa9
resta_cifra:		; Una cifra de la bonificacion (DE) menos 1; se escribe en HL; Cy = 1 si aun no es 0 (si lo es, espacio) [b00:4B53]
	ld a,(de)			;4aaa
	and a			;4aab
	jr z,L_4AB8		;4aac
	dec a			;4aae
	ld (de),a			;4aaf
	and a			;4ab0
	jr z,L_4AB8		;4ab1
	call letra		;4ab3   ; letra: La letra A en la casilla HL
	scf			;4ab6   ; Cy = 1
	ret			;4ab7
L_4AB8:
	ld a,010h		;4ab8   ; letra 0x10
	call letra		;4aba   ; letra: La letra A en la casilla HL
	and a			;4abd   ; Cy = 0
	ret			;4abe
escribe_puntuacion:		; Las 8 cifras de 0xBD00 en la casilla HL [b00:4B68]
	ld de,0bd00h		;4abf   ; 0xBD00 puntuacion en cifras (8)
	ld b,008h		;4ac2
L_4AC4:
	ld a,(de)			;4ac4
	call letra		;4ac5   ; letra: La letra A en la casilla HL
	inc hl			;4ac8
	inc de			;4ac9
	djnz L_4AC4		;4aca
	ret			;4acc
resultados_especial:		; Resultado de la fase especial: el letrero y la puntuacion, sin bonificacion [b00:4B76]
	ld hl,001a8h		;4acd   ; en la casilla 0x01A8
	ld de,04bdbh		;4ad0   ; el texto
	call texto		;4ad3   ; texto: Las letras de DE en la casilla HL, seguidas, hasta 0xFF
	ld hl,001aeh		;4ad6
	call escribe_puntuacion		;4ad9   ; escribe_puntuacion: Las 8 cifras de 0xBD00 en la casilla HL
	call titulo_pequeno		;4adc   ; titulo_pequeno: Los sprites del jugador
	ld iy,0bc80h		;4adf   ; los dos jugadores a Y = 0x50
	ld a,050h		;4ae3
	ld (iy+000h),a		;4ae5   ; +0x00 Y
	ld (iy+004h),a		;4ae8
	ld a,(0bc09h)		;4aeb   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	and a			;4aee
	jr z,L_4AF9		;4aef
	ld a,050h		;4af1
	ld (iy+008h),a		;4af3
	ld (iy+00ch),a		;4af6
L_4AF9:
	ld hl,0bc90h		;4af9   ; los sprites 4-19 fuera (Y = 0xEC)
	ld b,040h		;4afc
L_4AFE:
	ld (hl),0ech		;4afe
	inc hl			;4b00
	djnz L_4AFE		;4b01
	call manda_sprites		;4b03   ; manda_sprites: Los atributos de 0xBC80 a la VRAM 0xFA00
	call 00044h		;4b06   ; BIOS ENASCR - Displays the screen
	xor a			;4b09
	ld (0bd91h),a		;4b0a   ; 0xBD91 contador de cuadros 1
L_4B0D:
	call tecla_s		;4b0d
	jr nz,L_4B19		;4b10
	ld a,(0bd91h)		;4b12   ; 0xBD91 contador de cuadros 1
	cp 080h		;4b15
	jr c,L_4B0D		;4b17
L_4B19:
	ld a,(0bc10h)		;4b19   ; 0xBC10 fase (0-0x33)
	inc a			;4b1c
	ld (0bc10h),a		;4b1d   ; 0xBC10 fase (0-0x33)
prepara_fase:		; Limpia lo de la fase anterior y elige: fase especial, contrarreloj o la fase normal [b00:4BC4, la rutina cambia en el disco]
	xor a			;4b20
	ld (0bc78h),a		;4b21   ; 0xBC78 R#23: scroll vertical
	ld (0bc79h),a		;4b24   ; 0xBC79 scroll: lineas (palabra)
	ld (0bc7ah),a		;4b27
	ld (0bc7bh),a		;4b2a   ; 0xBC7B scroll: fila de casillas de arriba
	ld (0bc6dh),a		;4b2d
	ld (0bc6eh),a		;4b30
	ld (0bc17h),a		;4b33   ; 0xBC17 la interrupcion mueve la partida
	ld (0bc33h),a		;4b36   ; 0xBC33 tira de la fila que entra (0-8)
	ld (0bd40h),a		;4b39
	ld (0bd6ch),a		;4b3c   ; 0xBD6C fase superada
	ld (0bd65h),a		;4b3f   ; 0xBD65 F1: rendirse (pulsado ahora)
	ld (0bd6bh),a		;4b42   ; 0xBD6B vida perdida o tiempo acabado
	ld (0bd98h),a		;4b45   ; 0xBD98 J1: objeto en la mano
	ld (0bd99h),a		;4b48   ; 0xBD99 J1: usos que le quedan
	ld (0bd9ah),a		;4b4b   ; 0xBD9A J2: objeto en la mano
	ld (0bd9bh),a		;4b4e   ; 0xBD9B J2: usos que le quedan
	call 00041h		;4b51   ; BIOS DISSCR - Inhibits the screen display
	call pon_r23		;4b54   ; pon_r23: R#23
	call silencio		;4b57   ; silencio: Calla todo
	call borra_objetos		;4b5a   ; borra_objetos: A cero 0xDC40-0xE8FF y 0xCC00-0xCFFF, y los 32 sprites de 0xDC00 fuera
	call borra_e900		;4b5d   ; borra_e900: Los 16 objetos de 0xCF00 a cero
	call 00041h		;4b60   ; BIOS DISSCR - Inhibits the screen display
	call borra_vram		;4b63   ; borra_vram: Las paginas 0 y 1 de la VRAM
	call quita_sprites		;4b66   ; quita_sprites: Los 8 sprites de 0xDC00 fuera
	call prepara_sprites		;4b69   ; prepara_sprites: Los 32 objetos de 0xDC00
	call manda_sprites		;4b6c   ; manda_sprites: Los atributos de 0xBC80 a la VRAM 0xFA00
	ld a,(0bc00h)		;4b6f   ; en la demo, al titulo
	and a			;4b72
	jp z,titulo		;4b73   ; titulo: Pantalla del titulo
	ld a,(0bc10h)		;4b76   ; pasada la fase 0x33 (52 fases): vuelta a la 0 con 0xBC13 = 1, la segunda vuelta; acabada esa, al titulo
	cp 034h		;4b79
	jr c,L_4B8F		;4b7b
	xor a			;4b7d
	ld (0bc10h),a		;4b7e   ; 0xBC10 fase (0-0x33)
	ld (0bc12h),a		;4b81   ; 0xBC12 tanda de musica de la fase
	ld a,(0bc13h)		;4b84   ; 0xBC13 segunda vuelta
	and a			;4b87
	jp nz,titulo		;4b88   ; titulo: Pantalla del titulo
	inc a			;4b8b
	ld (0bc13h),a		;4b8c   ; 0xBC13 segunda vuelta
L_4B8F:
	call guarda_si_s		;4b8f   ; al acabar cada fase: DISK SAVE si se pulso S (b:5F0A); despues, la del FM-PAC (b:8489) como el cartucho
	call 08489h		;4b92   ; 0x8489 guarda la partida en el FM-PAC y a la fase
	jp L_425E		;4b95

; ----------------------------------------------------------------------
; DATOS musica_por_fase: La tanda de musica de cada fase (0xBC12) y 0xFF las
;   fases especiales (0x5DF4) [b00:4C36]
;   0x4b98..0x4bcc  (52 bytes)
DATA_musica_por_fase:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,001h,001h,001h,001h,001h,001h	; 4b98  ................
	defb 001h,001h,001h,0ffh,002h,002h,002h,002h,002h,002h,002h,002h,002h,0ffh,003h,003h	; 4ba8  ................
	defb 003h,003h,003h,003h,003h,003h,003h,0ffh,004h,004h,004h,004h,004h,004h,004h,004h	; 4bb8  ................
	defb 004h,0ffh,005h,0ffh	; 4bc8

; ----------------------------------------------------------------------
; DATOS letrero_tiempo: Letrero de los resultados: el tiempo que sobra
;   [b00:4C6A]
;   0x4bcc..0x4bdb  (15 bytes)
DATA_letrero_tiempo:
	defb 012h,01fh,01eh,025h,023h,010h,010h,010h,010h,010h,010h,00ch,003h,000h,0ffh	; 4bcc  ...%#..........

; ----------------------------------------------------------------------
; DATOS letrero_score: Letrero "SCORE" (0xFF al final) de game over y de los
;   resultados (0x45FA, 0x485E, 0x4AD0) [b00:4C79]
;   0x4bdb..0x4be1  (6 bytes)
DATA_letrero_score:
	defb 023h,013h,01fh,022h,015h,0ffh	; 4bdb

; ----------------------------------------------------------------------
; DATOS celebra_dibujos: Los 8 pasos de la animacion de fase superada:
;   punteros a sus dibujos de letras (L_47C5) [b00:4C7F]
;   0x4be1..0x4bf1  (16 bytes)
DATA_celebra_dibujos:
	defb 0f8h,04bh,0ffh,04bh,006h,04ch,00dh,04ch,006h,04ch,0ffh,04bh,0f8h,04bh,0f1h,04bh	; 4be1  .K.K.L.L.L.K.K.K

; ----------------------------------------------------------------------
; DATOS celebra_textos: Los textos de esos pasos [b00:4C8F]
;   0x4bf1..0x4c14  (35 bytes)
DATA_celebra_textos:
	defb 040h,002h,002h,018h,019h,01ch,01dh,040h,002h,002h,05ch,05dh,05eh,05fh,040h,002h	; 4bf1  @......@..\]^_@.
	defb 002h,0e4h,0e5h,0e6h,0e7h,040h,002h,002h,0f4h,0f5h,0f6h,0f7h,040h,002h,002h,0fdh	; 4c01  .....@......@...
	defb 0f2h,0fdh,0f3h	; 4c11

; ----------------------------------------------------------------------
; DATOS muneco_dibujos: Los dibujos de sprite del muneco que habla (0x80,
;   0xB0, 0xC8 y 0x88, 0xB8, 0xD0), para muneco_habla
;   0x4c14..0x4c1a  (6 bytes)
DATA_muneco_dibujos:
	defb 080h,0b0h,0c8h,088h,0b8h,0d0h	; 4c14

; ======================================================================
; CODIGO 0x4c1a..0x4d6d  (339 bytes)
; ======================================================================


sube_pantalla:		; Sube todo una linea: R#23 (0xBC78, 0xBC79) y la Y de los objetos de 0xDC40, 0xCC00 y 0xCF00 [b00:4CB8]
	ld a,(ix+00ah)		;4c1a   ; el jugador baja hasta 0x9F antes
	cp 09fh		;4c1d
	jr c,L_4C25		;4c1f
	dec (ix+00ah)		;4c21
	ret			;4c24
L_4C25:
	ld a,(0bc78h)		;4c25   ; 0xBC78 R#23: scroll vertical
	dec a			;4c28
	ld (0bc78h),a		;4c29   ; 0xBC78 R#23: scroll vertical
	ld hl,(0bc79h)		;4c2c   ; 0xBC7B = 0xBC79 / 8: la fila de casillas de arriba
	inc hl			;4c2f
	ld (0bc79h),hl		;4c30   ; 0xBC79 scroll: lineas (palabra)
	ld a,l			;4c33
	rrc h		;4c34
	rra			;4c36
	rrc h		;4c37
	rra			;4c39
	rrc h		;4c3a
	rra			;4c3c
	ld (0bc7bh),a		;4c3d   ; 0xBC7B scroll: fila de casillas de arriba
	ld iy,0dc40h		;4c40   ; los 10 objetos de 0xDC40 (16 bytes)
	ld de,00010h		;4c44
	ld b,00ah		;4c47
L_4C49:
	ld a,(iy+004h)		;4c49
	and a			;4c4c
	jr z,L_4C52		;4c4d
	inc (iy+00ah)		;4c4f
L_4C52:
	add iy,de		;4c52
	djnz L_4C49		;4c54
	ld iy,0cc00h		;4c56   ; los 16 de 0xCC00 (32 bytes)
	ld de,00020h		;4c5a
	ld b,010h		;4c5d
L_4C5F:
	ld a,(iy+004h)		;4c5f
	and a			;4c62
	jr z,L_4C68		;4c63
	inc (iy+00ah)		;4c65
L_4C68:
	add iy,de		;4c68
	djnz L_4C5F		;4c6a
	ld iy,0cf00h		;4c6c   ; los 16 de 0xCF00 (16 bytes; la Y en +0)
	ld de,00010h		;4c70
	ld b,010h		;4c73
L_4C75:
	ld a,(iy+004h)		;4c75
	and a			;4c78
	jr z,L_4C7E		;4c79
	inc (iy+000h)		;4c7b
L_4C7E:
	add iy,de		;4c7e
	djnz L_4C75		;4c80
	ld a,(0bc43h)		;4c82   ; cada 8 lineas (una casilla) 0xBC33 = 0
	inc a			;4c85
	ld (0bc43h),a		;4c86   ; 0xBC43 lineas de scroll dentro de la casilla
	cp 008h		;4c89
	ret c			;4c8b
	xor a			;4c8c
	ld (0bc43h),a		;4c8d   ; 0xBC43 lineas de scroll dentro de la casilla
	ld (0bc33h),a		;4c90   ; 0xBC33 tira de la fila que entra (0-8)
	ret			;4c93
baja_pantalla:		; Lo contrario: baja todo una linea [b00:4D32]
	ld a,(0bc78h)		;4c94   ; 0xBC78 R#23: scroll vertical
	inc a			;4c97
	ld (0bc78h),a		;4c98   ; 0xBC78 R#23: scroll vertical
	ld hl,(0bc79h)		;4c9b   ; 0xBC79 scroll: lineas (palabra)
	dec hl			;4c9e
	ld (0bc79h),hl		;4c9f   ; 0xBC79 scroll: lineas (palabra)
	ld a,l			;4ca2
	rrc h		;4ca3
	rra			;4ca5
	rrc h		;4ca6
	rra			;4ca8
	rrc h		;4ca9
	rra			;4cab
	ld (0bc7bh),a		;4cac   ; 0xBC7B scroll: fila de casillas de arriba
	ld iy,0dc40h		;4caf   ; 0xDC40 objetos del tablero
	ld de,00010h		;4cb3
	ld b,00ah		;4cb6
L_4CB8:
	ld a,(iy+004h)		;4cb8
	and a			;4cbb
	jr z,L_4CC1		;4cbc
	dec (iy+00ah)		;4cbe
L_4CC1:
	add iy,de		;4cc1
	djnz L_4CB8		;4cc3
	ld iy,0cc00h		;4cc5   ; 0xCC00 objetos (16 x 32 bytes)
	ld de,00020h		;4cc9
	ld b,010h		;4ccc
L_4CCE:
	ld a,(iy+004h)		;4cce
	and a			;4cd1
	jr z,L_4CD7		;4cd2
	dec (iy+00ah)		;4cd4
L_4CD7:
	add iy,de		;4cd7
	djnz L_4CCE		;4cd9
	ld iy,0cf00h		;4cdb   ; 0xCF00 objetos (16 x 16 bytes)
	ld de,00010h		;4cdf
	ld b,010h		;4ce2
L_4CE4:
	ld a,(iy+004h)		;4ce4
	and a			;4ce7
	jr z,L_4CED		;4ce8
	dec (iy+000h)		;4cea
L_4CED:
	add iy,de		;4ced
	djnz L_4CE4		;4cef
	ld a,(0bc43h)		;4cf1   ; 0xBC43 lineas de scroll dentro de la casilla
	dec a			;4cf4
	ld (0bc43h),a		;4cf5   ; 0xBC43 lineas de scroll dentro de la casilla
	cp 0ffh		;4cf8
	ret nz			;4cfa
	ld a,007h		;4cfb
	ld (0bc43h),a		;4cfd   ; 0xBC43 lineas de scroll dentro de la casilla
	xor a			;4d00
	ld (0bc33h),a		;4d01   ; 0xBC33 tira de la fila que entra (0-8)
	ret			;4d04
pon_r23:		; R#23 (scroll vertical) = 0xBC78 [b00:4DA3]
	di			;4d05
	ld a,(00007h)		;4d06   ; 0x0007 puerto del VDP de la BIOS
	inc a			;4d09   ; +1: el de control
	ld c,a			;4d0a   ; en C
	ld a,(0bc78h)		;4d0b   ; 0xBC78 R#23: scroll vertical
	out (c),a		;4d0e
	ld a,097h		;4d10
	out (c),a		;4d12
	ret			;4d14
huerfano_r23_cero:		; Codigo sin llamar (ni call, ni jp, ni puntero en el disco): R#23 = 0 [b00:4DB3]
	di			;4d15
	ld a,(00007h)		;4d16   ; 0x0007 puerto del VDP de la BIOS
	inc a			;4d19   ; +1: el de control
	ld c,a			;4d1a   ; en C
	xor a			;4d1b
	out (c),a		;4d1c
	ld a,097h		;4d1e
	out (c),a		;4d20
	ret			;4d22
pon_paleta:		; Paleta A de la tabla de 0x4D6D: a 0xBD3D y copiada en 0xBDB0 (en contrarreloj, todo a 0 para encenderla poco a poco) [b00:4DE3]
	ld hl,04d6dh		;4d23
	add a,a			;4d26   ; x2: palabras
	add a,l			;4d27   ; HL + A
	jr nc,L_4D2B		;4d28
	inc h			;4d2a
L_4D2B:
	ld l,a			;4d2b
	ld e,(hl)			;4d2c
	inc hl			;4d2d
	ld d,(hl)			;4d2e
	ex de,hl			;4d2f
	ld (0bd3dh),hl		;4d30   ; 0xBD3D paleta de destino (puntero)
	ld a,(0bc19h)		;4d33   ; 0xBC19 fase de bonificacion (contrarreloj)
	and a			;4d36
	jr z,L_4D45		;4d37
	ld hl,0bdb0h		;4d39   ; 0xBDB0 paleta en RAM (16 x 2)
	ld b,020h		;4d3c
L_4D3E:
	ld (hl),000h		;4d3e
	inc hl			;4d40
	djnz L_4D3E		;4d41
	jr manda_paleta		;4d43
L_4D45:
	ld hl,(0bd3dh)		;4d45   ; 0xBD3D paleta de destino (puntero)
	ld de,0bdb0h		;4d48   ; 0xBDB0 paleta en RAM (16 x 2)
	ld bc,00020h		;4d4b
	ldir		;4d4e
manda_paleta:		; Los 16 colores de 0xBDB0 al VDP (R#16 = 0 y 32 bytes por el puerto 0x9A) [b00:4E10, la rutina cambia en el disco]
	ld hl,0bdb0h		;4d50   ; 0xBDB0 paleta en RAM (16 x 2)
	ld d,000h		;4d53
	ld a,(00007h)		;4d55   ; 0x0007 puerto del VDP de la BIOS
	ld c,a			;4d58
	inc c			;4d59
	di			;4d5a
	xor a			;4d5b
	out (c),a		;4d5c
	ld a,090h		;4d5e
	out (c),a		;4d60
	inc c			;4d62
	ld b,020h		;4d63
L_4D65:
	outi		;4d65
	outi		;4d67
	jr nz,L_4D65		;4d69
	ei			;4d6b
	ret			;4d6c

; ----------------------------------------------------------------------
; DATOS paletas: Las paletas 0-14: punteros a sus 32 bytes (pon_paleta,
;   0x4D23) [b00:4E2D]
;   0x4d6d..0x4d8b  (30 bytes)
DATA_paletas:
	defb 08dh,04dh,0adh,04dh,0cdh,04dh,0edh,04dh,00dh,04eh,02dh,04eh,04dh,04eh,00dh,04fh	; 4d6d  .M.M.M.M.N-NMN.O
	defb 06dh,04eh,08dh,04eh,0adh,04eh,0cdh,04eh,0edh,04eh,02dh,04fh,02dh,04fh	; 4d7d  mN.N.N.N.N-O-O

; ----------------------------------------------------------------------
; DATOS paleta_15: El puntero de la paleta 15, la de la presentacion
;   (juego_8000:851F): 0x87C9, el principio de camino_presentacion; esos 32
;   bytes son a la vez la paleta y los primeros pasos del camino (como en el
;   cartucho, b01:78C9)
;   0x4d8b..0x4d8d  (2 bytes)
DATA_paleta_15:
	defb 0c9h,087h	; 4d8b

; ----------------------------------------------------------------------
; DATOS paletas_datos: Los colores de las paletas (16 x 2 bytes: rojo*16 +
;   azul, verde) [b00:4E4D]
;   0x4d8d..0x4f4d  (448 bytes)
DATA_paletas_datos:
	defb 020h,001h,031h,001h,041h,001h,051h,001h,064h,005h,074h,004h,063h,004h,073h,003h	; 4d8d   .1.A.Q.d.t.c.s.
	defb 073h,002h,033h,006h,044h,004h,033h,005h,011h,004h,022h,002h,077h,007h,000h,000h	; 4d9d  s.3.D.3...".w...
	defb 010h,003h,021h,004h,032h,005h,070h,006h,015h,001h,027h,002h,027h,004h,071h,001h	; 4dad  ..!.2.p...'.'.q.
	defb 055h,006h,062h,003h,041h,002h,070h,006h,072h,001h,030h,000h,077h,007h,000h,000h	; 4dbd  U.b.A.p.r.0.w...
	defb 030h,000h,053h,005h,030h,004h,071h,004h,060h,003h,074h,004h,073h,003h,060h,000h	; 4dcd  0.S.0.q.`.t.s.`.
	defb 042h,003h,031h,002h,020h,001h,073h,005h,027h,002h,037h,004h,077h,007h,000h,000h	; 4ddd  B.1. .s.'.7.w...
	defb 000h,004h,000h,003h,000h,002h,061h,003h,050h,002h,057h,005h,037h,004h,060h,000h	; 4ded  ......a.P.W.7.`.
	defb 041h,001h,031h,001h,020h,000h,073h,005h,027h,002h,044h,004h,077h,007h,000h,000h	; 4dfd  A.1. .s.'.D.w...
	defb 074h,004h,055h,005h,033h,003h,022h,002h,011h,001h,073h,003h,062h,002h,060h,000h	; 4e0d  t.U.3."...s.b.`.
	defb 034h,003h,023h,002h,012h,001h,073h,005h,027h,002h,003h,005h,077h,007h,000h,000h	; 4e1d  4.#...s.'...w...
	defb 041h,002h,074h,005h,073h,003h,003h,007h,000h,004h,017h,006h,017h,003h,060h,000h	; 4e2d  A.t.s.........`.
	defb 042h,003h,031h,002h,020h,001h,073h,005h,027h,002h,056h,003h,077h,007h,000h,000h	; 4e3d  B.1. .s.'.V.w...
	defb 071h,003h,073h,003h,042h,005h,022h,004h,000h,003h,056h,002h,034h,001h,060h,000h	; 4e4d  q.s.B."...V.4.`.
	defb 052h,003h,041h,002h,030h,001h,073h,005h,026h,001h,036h,005h,077h,007h,000h,000h	; 4e5d  R.A.0.s.&.6.w...
	defb 030h,000h,037h,004h,015h,001h,072h,005h,060h,003h,074h,004h,073h,003h,061h,001h	; 4e6d  0.7...r.`.t.s.a.
	defb 024h,002h,013h,001h,002h,000h,073h,005h,026h,001h,037h,004h,077h,007h,000h,000h	; 4e7d  $.....s.&.7.w...
	defb 066h,005h,044h,003h,033h,002h,060h,004h,050h,003h,057h,005h,037h,004h,060h,000h	; 4e8d  f.D.3.`.P.W.7.`.
	defb 043h,002h,032h,001h,021h,000h,073h,005h,027h,002h,044h,004h,077h,007h,000h,000h	; 4e9d  C.2.!.s.'.D.w...
	defb 074h,006h,055h,006h,033h,004h,022h,003h,011h,002h,072h,006h,061h,004h,060h,000h	; 4ead  t.U.3."...r.a.`.
	defb 042h,003h,031h,002h,020h,001h,073h,005h,027h,002h,003h,005h,077h,007h,000h,000h	; 4ebd  B.1. .s.'...w...
	defb 041h,002h,055h,007h,044h,005h,073h,003h,052h,002h,046h,004h,034h,003h,060h,000h	; 4ecd  A.U.D.s.R.F.4.`.
	defb 041h,002h,030h,001h,020h,000h,073h,005h,027h,002h,056h,003h,077h,007h,000h,000h	; 4edd  A.0. .s.'.V.w...
	defb 060h,004h,073h,002h,047h,006h,025h,004h,003h,002h,033h,005h,022h,004h,060h,000h	; 4eed  `.s.G.%...3.".`.
	defb 042h,003h,031h,002h,020h,001h,073h,005h,027h,002h,036h,005h,077h,007h,000h,000h	; 4efd  B.1. .s.'.6.w...
	defb 060h,004h,071h,006h,033h,007h,022h,004h,000h,003h,047h,003h,025h,001h,060h,000h	; 4f0d  `.q.3."...G.%.`.
	defb 042h,003h,031h,002h,020h,001h,073h,005h,027h,002h,013h,001h,077h,007h,000h,000h	; 4f1d  B.1. .s.'...w...
	defb 000h,000h,054h,005h,043h,004h,032h,003h,021h,002h,042h,005h,062h,004h,060h,000h	; 4f2d  ..T.C.2.!.B.b.`.
	defb 031h,004h,071h,006h,023h,001h,073h,005h,027h,002h,040h,002h,077h,007h,000h,000h	; 4f3d  1.q.#.s.'.@.w...

; ======================================================================
; CODIGO 0x4f4d..0x4fa5  (88 bytes)
; ======================================================================


orden_letras:		; Copia en 0xBDA0 la orden de 0x4FA5 (HMMM de 8 x 8: una letra de la pagina 3 a la pantalla) [b00:50BA]
	push bc			;4f4d   ; guarda BC, DE y HL
	push de			;4f4e
	push hl			;4f4f
	ld hl,04fa5h		;4f50   ; la orden de 0x4FA5 (15 bytes)
	ld de,0bda0h		;4f53   ; 0xBDA0 orden del VDP (R#32-R#46)
	ld bc,0000fh		;4f56
	ldir		;4f59   ; a 0xBDA0
	pop hl			;4f5b
	pop de			;4f5c
	pop bc			;4f5d
	ret			;4f5e
orden_letras_98:		; La misma con la Y de origen 0x98 [b00:50CC]
	call orden_letras		;4f5f   ; orden_letras: Copia en 0xBDA0 la orden de b0
	ld a,098h		;4f62
	ld (0bdaeh),a		;4f64   ; 0xBDAE orden: Y de origen (letras)
	ret			;4f67
letra:		; La letra A en la casilla HL (32 columnas, fila = HL / 32): de la pagina 3 (X = (A & 0x1F) * 8, Y = 0xBC32 + (A & 0xE0) / 4) [b00:50D5]
	push de			;4f68   ; guarda los registros
	push hl			;4f69
	push bc			;4f6a
	push af			;4f6b
	ld a,l			;4f6c   ; la casilla HL: fila (HL / 32) * 8 = Y de destino
	and 0e0h		;4f6d   ; la parte de fila de L
	rrc h		;4f6f   ; HL / 4: la fila * 8
	rra			;4f71
	rrc h		;4f72
	rra			;4f74
	ld (0bda6h),a		;4f75   ; 0xBDA6 orden: Y de destino
	ld a,h			;4f78   ; la pagina en 0xBDA7
	ld (0bda7h),a		;4f79
	ld a,l			;4f7c   ; columna * 8 = X de destino
	and 01fh		;4f7d   ; la columna
	rlca			;4f7f   ; x2
	rlca			;4f80   ; x4
	rlca			;4f81   ; x8
	ld (0bda4h),a		;4f82   ; X de destino
	pop af			;4f85   ; la letra A
	ld l,a			;4f86
	and 0e0h		;4f87   ; fila de la letra (A / 32) * 8 + 0xBC32 = Y de origen
	rrca			;4f89   ; / 4: la fila de la letra * 8
	rrca			;4f8a
	ld h,a			;4f8b
	ld a,(0bc32h)		;4f8c   ; + la Y de las letras
	add a,h			;4f8f
	ld (0bda2h),a		;4f90   ; 0xBDA2 orden: Y de origen
	ld a,l			;4f93   ; columna de la letra * 8 = X de origen
	and 01fh		;4f94   ; la columna de la letra
	rlca			;4f96   ; x2
	rlca			;4f97   ; x4
	rlca			;4f98   ; x8
	ld (0bda0h),a		;4f99   ; X de origen
	ld b,020h		;4f9c   ; la orden desde R#32
	call orden_vdp		;4f9e   ; orden_vdp: Manda al VDP la orden de 0xBDA0 desde el registro B
	pop bc			;4fa1
	pop hl			;4fa2
	pop de			;4fa3
	ret			;4fa4

; ----------------------------------------------------------------------
; DATOS orden_hmmm_letra: La orden HMMM de 8 x 8 de las letras (15 bytes)
;   [b00:5112]
;   0x4fa5..0x4fb4  (15 bytes)
DATA_orden_hmmm_letra:
	defb 000h,000h,000h,003h,000h,000h,000h,000h,008h,000h,008h,000h,000h,000h,0d0h	; 4fa5  ...............

; ======================================================================
; CODIGO 0x4fb4..0x5267  (691 bytes)
; ======================================================================


L_4FB4:
	ld a,0c0h		;4fb4
	ld (0bc32h),a		;4fb6   ; 0xBC32 Y de las letras en la pagina 3
	call orden_letras		;4fb9   ; orden_letras: Copia en 0xBDA0 la orden de b0
texto:		; Las letras de DE en la casilla HL, seguidas, hasta 0xFF [b00:5129, la rutina cambia en el disco]
	ld a,(de)			;4fbc
	cp 0ffh		;4fbd
	ret z			;4fbf
	call letra		;4fc0   ; letra: La letra A en la casilla HL
	inc de			;4fc3
	inc hl			;4fc4
	jr texto		;4fc5
huerfano_texto:		; Codigo sin llamar (no esta en el cartucho): escribe el texto DE desde la casilla HL, una letra cada 8 cuadros (0xBD90), hasta 0xFF
	xor a			;4fc7
	ld a,(0bd90h)		;4fc8   ; 0xBD90 contador de cuadros 0
L_4FCB:
	ld a,(0bd90h)		;4fcb   ; 0xBD90 contador de cuadros 0
	cp 008h		;4fce
	jr c,L_4FCB		;4fd0
	xor a			;4fd2
	ld (0bd90h),a		;4fd3   ; 0xBD90 contador de cuadros 0
	ld a,(de)			;4fd6
	cp 0ffh		;4fd7
	ret z			;4fd9
	call letra		;4fda
	inc de			;4fdd
	inc hl			;4fde
	jr L_4FCB		;4fdf
L_4FE1:
	call 00041h		;4fe1   ; BIOS DISSCR - Inhibits the screen display
	xor a			;4fe4
	ld (0bc10h),a		;4fe5   ; 0xBC10 fase (0-0x33)
	ld (0bc13h),a		;4fe8   ; 0xBC13 segunda vuelta
	ld (0bc12h),a		;4feb   ; 0xBC12 tanda de musica de la fase
	ld (0bc11h),a		;4fee   ; 0xBC11 vidas de reserva (BCD)
	ld hl,0bc17h		;4ff1   ; 0xBC17 la interrupcion mueve la partida
	ld bc,00050h		;4ff4
L_4FF7:
	ld (hl),000h		;4ff7   ; 0xBC18 + BC a cero, byte a byte
	inc hl			;4ff9
	dec bc			;4ffa
	ld a,c			;4ffb   ; hasta BC = 0
	or b			;4ffc
	jr nz,L_4FF7		;4ffd
	ld hl,0c000h		;4fff   ; y 0xC000-0xCFFF
	ld bc,01000h		;5002
L_5005:
	ld (hl),000h		;5005   ; a cero
	inc hl			;5007
	dec bc			;5008
	ld a,c			;5009   ; hasta BC = 0
	or b			;500a
	jr nz,L_5005		;500b
	ld hl,0c000h		;500d   ; otra vez 0xC000-0xC3FF
	ld bc,00400h		;5010
L_5013:
	ld (hl),000h		;5013   ; a cero
	inc hl			;5015
	dec bc			;5016
	ld a,c			;5017   ; hasta BC = 0
	or b			;5018
	jr nz,L_5013		;5019
quita_sprites:		; Los 8 sprites de 0xDC00 fuera (Y = 0xEC), objetos a cero y pulsaciones borradas [b00:517B, la rutina cambia en el disco]
	ld iy,0dc00h		;501b   ; 0xDC00 objetos-sprite (32 x 16 bytes)
	ld b,008h		;501f
	ld de,00010h		;5021
L_5024:
	ld (iy+000h),0ech		;5024   ; sprite fuera (Y 0xEC)
	add iy,de		;5028
	djnz L_5024		;502a
	call borra_objetos		;502c   ; borra_objetos: A cero 0xDC40-0xE8FF y 0xCC00-0xCFFF, y los 32 sprites de 0xDC00 fuera
	xor a			;502f
	ld (0bd5ah),a		;5030   ; 0xBD5A demo: corta (boton A)
	ld (0bd50h),a		;5033
	ld (0bd52h),a		;5036
	ld (0bd58h),a		;5039   ; 0xBD58 demo: boton B
	ld (0bd68h),a		;503c
	ret			;503f
borra_vram:		; Las paginas 0 y 1 de la VRAM (0x0000-0x7FFF) a 0 [b00:51A6]
	ld hl,00000h		;5040
	ld bc,08000h		;5043
	xor a			;5046
	jp 0016bh		;5047   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
borra_e900:		; Los 16 objetos de 0xCF00 a cero [b00:51B0]
	ld hl,0cf00h		;504a   ; 0xCF00 objetos (16 x 16 bytes)
	ld b,000h		;504d
L_504F:
	ld (hl),000h		;504f
	inc hl			;5051
	djnz L_504F		;5052
	ret			;5054
borra_objetos:		; A cero 0xDC40-0xE8FF y 0xCC00-0xCFFF, y los 32 sprites de 0xDC00 fuera (Y = 0xEC) [b00:51BB]
	ld hl,0dc40h		;5055   ; 0xDC40 objetos del tablero
	ld bc,001c0h		;5058
L_505B:
	ld (hl),000h		;505b
	inc hl			;505d
	dec bc			;505e
	ld a,c			;505f
	or b			;5060
	jr nz,L_505B		;5061
	ld hl,0cc00h		;5063   ; 0xCC00 objetos (16 x 32 bytes)
	ld bc,00400h		;5066
L_5069:
	ld (hl),000h		;5069
	inc hl			;506b
	dec bc			;506c
	ld a,c			;506d
	or b			;506e
	jr nz,L_5069		;506f
	ld hl,0dc00h		;5071   ; 0xDC00 objetos-sprite (32 x 16 bytes)
	ld b,020h		;5074
	ld de,00010h		;5076
L_5079:
	ld (hl),0ech		;5079
	add hl,de			;507b
	djnz L_5079		;507c
	ret			;507e
huerfano_borra_32:		; Codigo sin llamar: borra los 32 bytes de IY y quita sus dos sprites [b00:51E5]
	push iy		;507f
	pop hl			;5081   ; HL = la ficha
	ld b,020h		;5082
L_5084:
	ld (hl),000h		;5084
	inc hl			;5086
	djnz L_5084		;5087
	ld (iy+000h),0ech		;5089   ; sprite fuera (Y 0xEC)
	ld (iy+010h),0ech		;508d
	ret			;5091
huerfano_cerca_y:		; Codigo sin llamar: Cy si (Y de IY - Y de IX) esta entre B y C [b00:51F8]
	ld a,(iy+000h)		;5092
	sub (ix+000h)		;5095
L_5098:
	cp b			;5098
	ret c			;5099
	cp c			;509a
	jr c,L_509F		;509b
	scf			;509d   ; Cy = 1
	ret			;509e
L_509F:
	xor a			;509f
	ret			;50a0
huerfano_cerca_x:		; Codigo sin llamar: lo mismo con la X [b00:5207]
	ld a,(iy+001h)		;50a1
	sub (ix+001h)		;50a4
	jr L_5098		;50a7
L_50A9:
	ld a,001h		;50a9
	ld (0bc02h),a		;50ab
	ld a,00bh		;50ae
	call 08051h		;50b0
	ld hl,09c00h		;50b3
	ld de,0f000h		;50b6
	ld bc,00200h		;50b9
	call 0005ch		;50bc   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,09e00h		;50bf
	ld de,0f200h		;50c2
	ld bc,00080h		;50c5
	call 0005ch		;50c8   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,09f80h		;50cb
	ld de,0f280h		;50ce
	ld bc,00080h		;50d1
	call 0005ch		;50d4   ; BIOS LDIRVM - Block transfers to VRAM from memory
	jr L_50D9		;50d7
L_50D9:
	ld hl,05d33h		;50d9   ; 0xF300 los dibujos de 0x5D33 (las bolas), 0xF380 y 0xF3A0 los de 0xA240 y 0xA1C0
	ld de,0f300h		;50dc
	ld bc,00080h		;50df
	call 0005ch		;50e2   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0a240h		;50e5
	ld de,0f380h		;50e8
	ld bc,00020h		;50eb
	call 0005ch		;50ee   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0a1c0h		;50f1
	ld de,0f3a0h		;50f4
	ld bc,00060h		;50f7
	call 0005ch		;50fa   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld a,(0bc10h)		;50fd   ; las fases 10, 20, 30, 40, 50 y 0x33 traen su jefe entero del banco 0x16 (0x5235)
	cp 009h		;5100
	jp z,jefe_10		;5102   ; jefe_10: El jefe de la fase 10
	cp 013h		;5105
	jp z,jefe_20		;5107   ; jefe_20: El de la 20
	cp 01dh		;510a
	jp z,jefe_30		;510c   ; jefe_30: El de la 30
	cp 027h		;510f
	jp z,jefe_40		;5111   ; jefe_40: El de la 40
	cp 031h		;5114
	jp z,jefe_50		;5116   ; jefe_50: El de la 50
	cp 033h		;5119
	jp z,jefe_33		;511b   ; jefe_33: El de la fase 0x33
	ld hl,05267h		;511e   ; si no, los cuatro bloques de 256 bytes de los enemigos de la fase: 0x5267 da el juego, 0x529B sus cuatro piezas
	add a,l			;5121   ; HL + A
	jr nc,L_5125		;5122
	inc h			;5124   ; acarreo
L_5125:
	ld l,a			;5125
	ld a,(hl)			;5126
	add a,a			;5127
	add a,a			;5128
	ld hl,0529bh		;5129
	add a,l			;512c   ; HL + A
	jr nc,L_5130		;512d
	inc h			;512f   ; acarreo
L_5130:
	ld l,a			;5130
	ld de,0f400h		;5131
	ld b,004h		;5134
L_5136:
	push bc			;5136
	push hl			;5137
	ld a,(hl)			;5138   ; el numero de la pieza; 0: hueco
	and a			;5139
	jr z,L_516B		;513a
	cp 00bh		;513c   ; las piezas 0x0B y 0x0C son de 512 bytes
	jr z,L_5149		;513e
	cp 00ch		;5140
	jr z,L_5149		;5142
	ld bc,00100h		;5144   ; 256 bytes
	jr L_514C		;5147
L_5149:
	ld bc,00200h		;5149
L_514C:
	dec a			;514c   ; pieza n: su puntero en 0x52D7
	add a,a			;514d
	ld hl,052d7h		;514e
	add a,l			;5151   ; HL + A
	jr nc,L_5155		;5152
	inc h			;5154   ; acarreo
L_5155:
	ld l,a			;5155
	push de			;5156
	ld e,(hl)			;5157
	inc hl			;5158
	ld d,(hl)			;5159
	ex de,hl			;515a
	pop de			;515b
	call 0005ch		;515c   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_515F:
	ld bc,00100h		;515f   ; siguiente sitio de la VRAM: 256 mas alla
	add hl,bc			;5162
	ex de,hl			;5163
	pop hl			;5164
	pop bc			;5165
	inc hl			;5166   ; pieza siguiente; las cuatro
	djnz L_5136		;5167
	jr sprites_copia		;5169
L_516B:
	ex de,hl			;516b
	jr L_515F		;516c
sprites_copia:		; Copia la tabla de patrones de 0xF000 a 0xE800 (la otra mitad) y 0xBC00 para el doble bufer de sprites [b00:530E, la rutina cambia en el disco]
	ld hl,0f000h		;516e   ; la tabla de patrones de sprites (VRAM 0xF000, 2 KB) a la RAM 0xC000
	ld de,0c000h		;5171
	ld bc,00800h		;5174
	call 00059h		;5177   ; BIOS LDIRMV - Block transfers to memory from VRAM
	ld b,004h		;517a
	ld de,0e800h		;517c
L_517F:
	push bc			;517f
	ld hl,0c000h		;5180
	ld bc,00800h		;5183
	push de			;5186
	call 0005ch		;5187   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;518a
	ld de,00800h		;518b
	and a			;518e
	sbc hl,de		;518f
	ex de,hl			;5191
	pop bc			;5192
	djnz L_517F		;5193
	ld de,000b0h		;5195
	ld b,004h		;5198
	call 08113h		;519a
	ld hl,09e80h		;519d
	ld de,0da00h		;51a0
	ld bc,00080h		;51a3
	call 0005ch		;51a6   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0a000h		;51a9
	ld de,0da80h		;51ac
	ld bc,00080h		;51af
	call 0005ch		;51b2   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,09f00h		;51b5
	ld de,0d200h		;51b8
	ld bc,00080h		;51bb
	call 0005ch		;51be   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0a080h		;51c1
	ld de,0d280h		;51c4
	ld bc,00080h		;51c7
	call 0005ch		;51ca   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0a100h		;51cd
	ld de,0e800h		;51d0
	ld bc,000c0h		;51d3
	call 0005ch		;51d6   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0a100h		;51d9
	ld de,0e000h		;51dc   ; 0xBC00 partida de verdad (1) o demo (0)
	ld bc,000c0h		;51df
	call 0005ch		;51e2   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld de,000cah		;51e5
	ld b,002h		;51e8
	call 08113h		;51ea
	ld hl,09c00h		;51ed
	ld de,0e400h		;51f0
	ld bc,00400h		;51f3
	call 0005ch		;51f6   ; BIOS LDIRVM - Block transfers to VRAM from memory
colores_sprites:		; Los colores de los 28 sprites (0x5307) en +3 de cada uno, y su tabla de colores de 16 lineas en 0xF800 [b00:5366]
	ld hl,05307h		;51f9
	ld iy,0dc43h		;51fc
	ld de,00010h		;5200
	ld b,01ch		;5203
L_5205:
	ld a,(hl)			;5205
	ld (iy+000h),a		;5206
	add iy,de		;5209
	inc hl			;520b
	djnz L_5205		;520c
	ld hl,0c000h		;520e
	ld iy,0dc00h		;5211   ; 0xDC00 objetos-sprite (32 x 16 bytes)
	ld de,00010h		;5215
	ld c,020h		;5218
L_521A:
	ld a,(iy+003h)		;521a
	ld b,010h		;521d
L_521F:
	ld (hl),a			;521f   ; el color en las 16 lineas del sprite
	inc hl			;5220
	djnz L_521F		;5221
	add iy,de		;5223   ; siguiente objeto
	dec c			;5225
	jr nz,L_521A		;5226
	ld hl,0c000h		;5228   ; la tabla de colores de 0xC000 a la VRAM 0xF800 (512 bytes)
	ld de,0f800h		;522b
	ld bc,00200h		;522e
	call 0005ch		;5231   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ret			;5234
jefe_10:		; El jefe de la fase 10: banco 0x16 desde 0x9C00 [b00:53A2]
	ld hl,09c00h		;5235
	jr L_5251		;5238
jefe_20:		; El de la 20 (0xA000) [b00:53A7]
	ld hl,0a000h		;523a
	jr L_5251		;523d
jefe_30:		; El de la 30 (0xA400) [b00:53AC]
	ld hl,0a400h		;523f
	jr L_5251		;5242
jefe_40:		; El de la 40 (0xA800) [b00:53B1]
	ld hl,0a800h		;5244
	jr L_5251		;5247
jefe_50:		; El de la 50 (0xAC00) [b00:53B6]
	ld hl,0ac00h		;5249
	jr L_5251		;524c
jefe_33:		; El de la fase 0x33 (0xB000) [b00:53BB]
	ld hl,0b000h		;524e
L_5251:
	push hl			;5251
	ld de,000c0h		;5252
	ld b,00ch		;5255
	call 08113h		;5257
	pop hl			;525a
	ld de,0f400h		;525b
	ld bc,00800h		;525e
	call 0005ch		;5261   ; BIOS LDIRVM - Block transfers to VRAM from memory
	jp sprites_copia		;5264

; ----------------------------------------------------------------------
; DATOS enemigos_por_fase: El juego de enemigos de cada una de las 52 fases
;   (indice en 0x529B) [b00:53D2]
;   0x5267..0x529b  (52 bytes)
DATA_enemigos_por_fase:
	defb 001h,001h,001h,001h,001h,001h,000h,000h,000h,000h,002h,003h,002h,002h,002h,002h	; 5267  ................
	defb 003h,003h,003h,000h,004h,004h,004h,006h,004h,005h,005h,004h,004h,000h,00ah,008h	; 5277  ................
	defb 00ah,007h,00ah,00ah,009h,007h,009h,000h,00dh,00bh,00dh,00dh,00dh,00bh,00dh,00dh	; 5287  ................
	defb 00dh,000h,00eh,000h	; 5297

; ----------------------------------------------------------------------
; DATOS enemigos_juegos: Los juegos: cuatro piezas de 256 bytes cada uno (0 =
;   nada) [b00:5406]
;   0x529b..0x52d7  (60 bytes)
DATA_enemigos_juegos:
	defb 003h,012h,00fh,015h,003h,012h,005h,016h,004h,012h,00fh,007h,00bh,000h,005h,001h	; 529b  ................
	defb 00bh,000h,006h,00dh,017h,008h,018h,00dh,000h,013h,006h,00eh,00ch,000h,010h,014h	; 52ab  ................
	defb 00ch,000h,006h,001h,007h,009h,006h,001h,007h,014h,006h,001h,000h,008h,010h,00eh	; 52bb  ................
	defb 00ch,000h,018h,00ah,00ch,000h,001h,00eh,011h,013h,005h,001h	; 52cb  ............

; ----------------------------------------------------------------------
; DATOS piezas_punteros: Donde esta cada pieza (24 punteros de 0xA280 a
;   0xBB00): L_514C copia de alli BC bytes
;   0x52d7..0x5307  (48 bytes)
DATA_piezas_punteros:
	defb 080h,0a2h,080h,0a3h,000h,0a4h,000h,0a5h,000h,0a6h,000h,0a7h,000h,0a8h,000h,0a9h	; 52d7  ................
	defb 000h,0aah,000h,0abh,000h,0ach,000h,0aeh,000h,0b0h,000h,0b1h,000h,0b2h,000h,0b3h	; 52e7  ................
	defb 000h,0b4h,000h,0b5h,000h,0b6h,000h,0b7h,000h,0b8h,000h,0b9h,000h,0bah,000h,0bbh	; 52f7  ................

; ----------------------------------------------------------------------
; DATOS colores_sprites_tabla: Color de cada uno de los 28 sprites [b00:5472]
;   0x5307..0x5323  (28 bytes)
DATA_colores_sprites_tabla:
	defb 00ch,00ch,00ch,00ch,00ch,00ch,007h,007h,007h,007h,006h,068h,006h,068h,006h,068h	; 5307  ...........h.h.h
	defb 006h,068h,006h,068h,006h,068h,006h,068h,006h,068h,006h,068h	; 5317  .h.h.h.h.h.h

; ----------------------------------------------------------------------
; DATOS resto_5323: Cinco palabras 0x6806 detras de los colores de los
;   sprites: sin lectores (ni puntero ni lectura medida)
;   0x5323..0x532d  (10 bytes)
DATA_resto_5323:
	defb 006h,068h,006h,068h,006h,068h,006h,068h,006h,068h	; 5323  .h.h.h.h.h

; ======================================================================
; CODIGO 0x532d..0x53f3  (198 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== Sprites a la VRAM =====
; ----------------------------------------------------------------------
manda_sprites:		; Los atributos de 0xBC80 a la VRAM 0xFA00 (salta lo que hay debajo, de una version anterior) [b00:5498]
	jr manda_sprites_de_verdad		;532d
sprites_viejo:		; Codigo saltado (el jr de 0x532D): ponia la Y de los cuatro primeros sprites con R#23 (0xBC78 - 0x14) [b00:549A]
	ld a,(0bc78h)		;532f   ; 0xBC78 R#23: scroll vertical
	add a,0ech		;5332
	cp 0d8h		;5334
	jr nz,L_533A		;5336
	ld a,0d7h		;5338
L_533A:
	ld (0bc80h),a		;533a   ; 0xBC80 atributos de los sprites
	ld (0bc84h),a		;533d
	ld (0bc88h),a		;5340
	ld (0bc8ch),a		;5343
manda_sprites_de_verdad:		; 128 bytes de 0xBC80 a VRAM 0xFA00 (0x5D0C) [b00:54B1]
	ld de,0fa00h		;5346
	ld hl,0bc80h		;5349   ; 0xBC80 atributos de los sprites
	ld bc,00080h		;534c
	jp copia_a_vram		;534f   ; copia_a_vram: BC bytes de HL a la VRAM DE
sprites_fuera_viejo:		; Codigo saltado (detras del jp de 0x534F, sin llamadas): rellenaba los 128 bytes de atributos de 0xFA00 con R#23 - 0x14
	ld hl,0fa00h		;5352
	ld a,(0bc78h)		;5355   ; 0xBC78 R#23: scroll vertical
	add a,0ech		;5358
	ld bc,00080h		;535a
	jp rellena_vram		;535d   ; rellena_vram: DE bytes de la VRAM HL con A
prepara_sprites:		; Los 32 objetos de 0xDC00 (16 bytes) a la tabla de atributos de 0xBC80: Y + R#23, X y dibujo [b00:54CB]
	ld hl,0dc00h		;5360   ; 0xDC00 objetos-sprite (32 x 16 bytes)
	ld de,0bc80h		;5363   ; 0xBC80 atributos de los sprites
	ld b,020h		;5366
L_5368:
	push bc			;5368
	ld a,(0bc78h)		;5369   ; 0xBC78 R#23: scroll vertical
	add a,(hl)			;536c
	cp 0d8h		;536d   ; la Y 0xD8 apagaria los sprites de detras: 0xD7
	jr nz,L_5373		;536f
	ld a,0d7h		;5371
L_5373:
	ld (de),a			;5373
	inc de			;5374
	inc hl			;5375
	ld bc,00002h		;5376
	jr copia_xy		;5379   ; se salta `ld bc,3`: copia dos bytes (X y dibujo), el color no
bc_3:		; Codigo saltado: el jr de 0x5379 se salta este `ld bc,3` y entra en el ldir [b00:54E6]
	ld bc,00003h		;537b
copia_xy:		; X y dibujo [b00:54E9]
	ldir		;537e   ; X y dibujo
	inc de			;5380   ; se salta el color
	ld bc,0000dh		;5381   ; el resto de la ficha (13 bytes)
	add hl,bc			;5384
	pop bc			;5385
	djnz L_5368		;5386   ; los 32
	ret			;5388
colores_viejo:		; Codigo sin llamar: 512 bytes de 0xC000 a la tabla de colores de los sprites (0xF800) [b00:54F4]
	ld hl,0c000h		;5389
	ld de,0f800h		;538c
	ld bc,00200h		;538f
	jp 0005ch		;5392   ; BIOS LDIRVM - Block transfers to VRAM from memory
espera_musica:		; Espera a que acabe la musica (0xBDD2, 0xBDD3, 0xBDD1); en la demo, una pulsacion la corta [b00:5500]
	xor a			;5395
	ld (0bd90h),a		;5396   ; 0xBD90 contador de cuadros 0
L_5399:
	ld a,(0bc05h)		;5399   ; 0xBC05 la demo esta en marcha
	and a			;539c
	jr z,L_53A4		;539d
	ld a,(0bd5ah)		;539f   ; 0xBD5A demo: corta (boton A)
	and a			;53a2
	ret nz			;53a3
L_53A4:
	ld a,(0bdd2h)		;53a4   ; 0xBDD3 musica sonando
	ld b,a			;53a7
	ld a,(0bdd3h)		;53a8   ; 0xBDD2 musica pedida
	add a,b			;53ab
	and a			;53ac
	jr nz,L_5399		;53ad
	ld a,(0bdd1h)		;53af   ; 0xBDD1 efecto sonando
	and a			;53b2
	jr nz,L_5399		;53b3
	ret			;53b5

; ----------------------------------------------------------------------
; ===== La interrupcion =====
; ----------------------------------------------------------------------
interrupcion:		; H.KEYI: lee S#1 y S#2, mueve la partida y vuelve por su cuenta (pops de la BIOS y `ei`) [b00:5521]
	pop af			;53b6   ; se come la vuelta a la BIOS (0x0039)
	ld a,(00007h)		;53b7   ; 0x0007 puerto del VDP de la BIOS
	inc a			;53ba   ; +1: el de control
	ld c,a			;53bb   ; en C
	in a,(c)		;53bc   ; S#0 (borra el VBLANK)
	ld hl,053f3h		;53be   ; R#15 = 1 y lee S#1, R#15 = 2 y lee S#2, R#15 = 0
	outi		;53c1   ; R#15 = 1 (los dos bytes de 0x53F3)
	outi		;53c3
	in a,(c)		;53c5   ; lee S#1
	outi		;53c7   ; R#15 = 2
	outi		;53c9
	in a,(c)		;53cb   ; lee S#2
	outi		;53cd   ; R#15 = 0
	outi		;53cf
	ld b,a			;53d1   ; B = S#2
	ld a,(0bc18h)		;53d2   ; 0xBC18: anidamiento de la interrupcion
	inc a			;53d5   ; una interrupcion mas dentro
	ld (0bc18h),a		;53d6   ; 0xBC18 interrupciones anidadas
	call L_53F9		;53d9   ; cuadro: Lo de cada cuadro
	ld a,(0bc18h)		;53dc   ; 0xBC18 interrupciones anidadas
	dec a			;53df   ; y una menos
	ld (0bc18h),a		;53e0   ; 0xBC18 interrupciones anidadas
	pop ix		;53e3   ; los registros que guardo la BIOS y `ei; ret` al programa
	pop iy		;53e5   ; los registros guardados por la BIOS en 0x0038
	pop af			;53e7
	pop bc			;53e8
	pop de			;53e9
	pop hl			;53ea
	exx			;53eb   ; los alternativos
	ex af,af'			;53ec
	pop af			;53ed
	pop bc			;53ee
	pop de			;53ef
	pop hl			;53f0
	ei			;53f1
	ret			;53f2

; ----------------------------------------------------------------------
; DATOS registros_estado: Lo que la interrupcion (0x53BE) manda a R#15 con
;   outi: 1 (para leer S#1), 2 (S#2) y 0 (vuelve a S#0); cada valor con su
;   0x8F
;   0x53f3..0x53f9  (6 bytes)
DATA_registros_estado:
	defb 001h,08fh,002h,08fh,000h,08fh	; 53f3

; ======================================================================
; CODIGO 0x53f9..0x56b0  (695 bytes)
; ======================================================================


L_53F9:
	ld a,(0bc1fh)		;53f9
	and a			;53fc
	jp nz,L_5452		;53fd
cuadro:		; Lo de cada cuadro: con VR (S#2 bit 6), la lista de abajo (0xBD10) y los sprites; si no, la de arriba (0xE220), sonido y mandos [b00:5564]
	ld a,(0bc17h)		;5400   ; 0xBC17 la interrupcion mueve la partida
L_5403:
	and a			;5403
	jr z,retrazado		;5404
	bit 6,b		;5406
	jr z,retrazado		;5408
	ld hl,0bd10h		;540a   ; la lista de la interrupcion de linea: R#23, R#8, R#2 (pagina 0), R#19
	outi		;540d
	outi		;540f
	outi		;5411
	outi		;5413
	outi		;5415
	outi		;5417
	exx			;5419   ; sin pausa, los sprites (0x532D, 0x5360)
	ld a,(0bd64h)		;541a   ; 0xBD64 en pausa
	and a			;541d
	jr nz,L_5426		;541e
	call manda_sprites		;5420   ; manda_sprites: Los atributos de 0xBC80 a la VRAM 0xFA00
	call prepara_sprites		;5423   ; prepara_sprites: Los 32 objetos de 0xDC00
L_5426:
	exx			;5426   ; R#0 con IE1 y lo demas de la lista
	outi		;5427
	outi		;5429
	outi		;542b
	outi		;542d
	ld a,(0bc18h)		;542f   ; 0xBC18 interrupciones anidadas
	cp 001h		;5432
	ret nz			;5434
	call fundido		;5435   ; la paleta que se enciende poco a poco (0x5BC9)
	ret			;5438
retrazado:		; La parte de arriba: R#23 (0xBC78) en la lista de 0xBD20 y fuera [b00:559D, la rutina cambia en el disco]
	ld a,(0bc78h)		;5439   ; 0xBC78 R#23: scroll vertical
	ld (0bd24h),a		;543c   ; 0xBD24 R#23 en la lista del retrazado
	ld hl,0bd20h		;543f   ; 0xBD20 lista de registros del retrazado
	outi		;5442
	outi		;5444
	outi		;5446
	outi		;5448
	outi		;544a
	outi		;544c
	outi		;544e
	outi		;5450
L_5452:
	ld a,(0bc02h)		;5452   ; 0xBC02: motor de musica parado (se pone a 1 antes de tocar el disco, b:40DE y b:5F12; carga_musica, b:7224, lo deja a 0)
	and a			;5455
	jr nz,L_5469		;5456
	ld a,(0bc14h)		;5458   ; 0xBC14: el motor ya esta corriendo (no se reentra)
	and a			;545b
	jr nz,L_5469		;545c
	inc a			;545e
	ld (0bc14h),a		;545f
	call 0a400h		;5462   ; el motor del modulo de musica cargado en 0xA400
	xor a			;5465
	ld (0bc14h),a		;5466
L_5469:
	call mandos		;5469   ; los mandos (0x5560)
	ld a,(0bc17h)		;546c   ; 0xBC17 la interrupcion mueve la partida
	and a			;546f
	jp z,L_555F		;5470
	ld a,(0bc18h)		;5473   ; solo en la primera interrupcion: la musica de la fase (0x4470)
	cp 001h		;5476
	jp nz,L_553B		;5478
	ld a,(0bd62h)		;547b   ; 0xBD62 STOP, la pausa (pulsado ahora)
	and a			;547e
	jp z,L_54C0		;547f
	ld b,a			;5482
	xor a			;5483
	ld (0bd62h),a		;5484   ; 0xBD62 STOP, la pausa (pulsado ahora)
	ld a,(0bc00h)		;5487   ; 0xBC00 partida de verdad (1) o demo (0)
	and a			;548a
	jr z,L_54C0		;548b
	ld a,(0bd64h)		;548d   ; 0xBD64 en pausa
	cpl			;5490
	ld (0bd64h),a		;5491   ; 0xBD64 en pausa
	and a			;5494
	jr z,L_54B9		;5495
	ld a,(0bd6ch)		;5497   ; 0xBD6C fase superada
	and a			;549a
	jr nz,L_54BC		;549b
	ld a,(0bd6bh)		;549d   ; 0xBD6B vida perdida o tiempo acabado
	and a			;54a0
	jr nz,L_54BC		;54a1
	ld a,(0bd34h)		;54a3   ; 0xBD34 fase especial
	and a			;54a6
	jr nz,L_54BC		;54a7
	ld b,004h		;54a9
L_54AB:
	push bc			;54ab   ; cuatro pasos del recuento (como b0:4831)
	call reloj_paso		;54ac
	pop bc			;54af
	djnz L_54AB		;54b0
	ld a,0ffh		;54b2   ; la ventana de pausa
	call pausa_pantalla		;54b4
	jr L_54C0		;54b7
L_54B9:
	call quita_pausa		;54b9
L_54BC:
	xor a			;54bc
	ld (0bd64h),a		;54bd   ; 0xBD64 en pausa
L_54C0:
	ld a,(0bd64h)		;54c0   ; 0xBD64 en pausa
	and a			;54c3
	jr z,L_54CC		;54c4
	call pausa_cuadro		;54c6
	jp L_553B		;54c9
L_54CC:
	ld a,(0bd6bh)		;54cc   ; 0xBD6B vida perdida o tiempo acabado
	and a			;54cf
	jp nz,L_553B		;54d0
	ld a,(0bd6ch)		;54d3   ; 0xBD6C fase superada
	and a			;54d6
	jp nz,L_553B		;54d7
	call pinta_fila		;54da
	call jugador		;54dd
	ld a,(0bc09h)		;54e0   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	and a			;54e3
	jr z,L_5518		;54e4
	push ix		;54e6
	ld ix,0dc20h		;54e8   ; 0xDC20 jugador 2
	ld a,(0bd68h)		;54ec
	push af			;54ef
	ld a,(0bd6dh)		;54f0   ; 0xBD6D palanca del jugador 2
	ld (0bd68h),a		;54f3
	ld a,(0bd54h)		;54f6   ; 0xBD54 J2 boton A (pulsado ahora)
	ld (0bd50h),a		;54f9
	ld a,(0bd56h)		;54fc   ; 0xBD56 J2 boton B (pulsado ahora)
	ld (0bd52h),a		;54ff
	call jugador		;5502
	pop af			;5505
	ld (0bd68h),a		;5506
	xor a			;5509
	ld (0bd50h),a		;550a
	ld (0bd52h),a		;550d
	ld (0bd54h),a		;5510   ; 0xBD54 J2 boton A (pulsado ahora)
	ld (0bd56h),a		;5513   ; 0xBD56 J2 boton B (pulsado ahora)
	pop ix		;5516
L_5518:
	call 08500h		;5518   ; presentacion: El logotipo de Bit2 en SCREEN 2 con cuatro sprites que vuela (juego_8000)
	call reloj		;551b
	call reloj_letrero		;551e
	call musica_de_fase		;5521   ; musica_de_fase: Pone la musica que toca
	ld a,(0bd65h)		;5524   ; 0xBD65: el jugador se ha rendido (F1): 0xBD6B = 1
	and a			;5527
	jr z,L_5531		;5528
	ld a,001h		;552a
	ld (0bd6bh),a		;552c   ; 0xBD6B vida perdida o tiempo acabado
	jr L_553B		;552f
L_5531:
	ld a,(0bd60h)		;5531   ; 0xBD60 F2 (pulsado ahora)
	and a			;5534
	jr z,L_553B		;5535
	xor a			;5537
	ld (0bd60h),a		;5538   ; 0xBD60 F2 (pulsado ahora)
L_553B:
	ld a,(0bd6bh)		;553b   ; 0xBD6B vida perdida o tiempo acabado
	and a			;553e
	jr z,L_5545		;553f
	xor a			;5541
	ld (0bc17h),a		;5542   ; 0xBC17 la interrupcion mueve la partida
L_5545:
	ld a,(0bd6ch)		;5545   ; 0xBD6C fase superada
	and a			;5548
	jr z,L_554F		;5549
	xor a			;554b
	ld (0bc17h),a		;554c   ; 0xBC17 la interrupcion mueve la partida
L_554F:
	ld a,(0bc00h)		;554f   ; 0xBC00 partida de verdad (1) o demo (0)
	and a			;5552
	jr nz,L_555F		;5553
	ld a,(0bd5ah)		;5555   ; 0xBD5A demo: corta (boton A)
	and a			;5558
	jr z,L_555F		;5559
	xor a			;555b
	ld (0bc17h),a		;555c   ; 0xBC17 la interrupcion mueve la partida
L_555F:
	ret			;555f

; ----------------------------------------------------------------------
; ===== Teclado y mandos =====
; ----------------------------------------------------------------------
mandos:		; Lee teclas y mandos una vez por cuadro; en la demo, las pulsaciones de la demo (0x56BF) [b00:560A]
	ld a,(0bc00h)		;5560   ; partida de verdad: los mandos; si no, la demo
	and a			;5563
	jp z,mandos_demo		;5564   ; mandos_demo: En la demo
mandos_de_verdad:		; Fila 6: F1 (bit 5) y F2 (bit 6); fila 7: STOP (bit 4); botones de los dos jugadores; palancas [b00:5611]
	ld a,006h		;5567   ; fila 6
	call 00141h		;5569   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	ld b,a			;556c
	bit 5,a		;556d   ; F1: rendirse (0xBD65), solo al pulsar (0xBD66 la tecla de antes)
	jr z,L_5577		;556f
	xor a			;5571
	ld (0bd66h),a		;5572   ; 0xBD66 F1 (anterior)
	jr L_5584		;5575
L_5577:
	ld a,(0bd66h)		;5577   ; 0xBD66 F1 (anterior)
	and a			;557a
	jr nz,L_5584		;557b
	inc a			;557d
	ld (0bd65h),a		;557e   ; 0xBD65 F1: rendirse (pulsado ahora)
	ld (0bd66h),a		;5581   ; 0xBD66 F1 (anterior)
L_5584:
	bit 6,b		;5584   ; F2 (0xBD60, 0xBD61): como en el cartucho, se apunta y se borra en la misma interrupcion; no hace nada
	jr z,L_558E		;5586
	xor a			;5588
	ld (0bd61h),a		;5589   ; 0xBD61 F2 (anterior)
	jr L_559B		;558c
L_558E:
	ld a,(0bd61h)		;558e   ; 0xBD61 F2 (anterior)
	and a			;5591
	jr nz,L_559B		;5592
	inc a			;5594
	ld (0bd60h),a		;5595   ; 0xBD60 F2 (pulsado ahora)
	ld (0bd61h),a		;5598   ; 0xBD61 F2 (anterior)
L_559B:
	ld a,007h		;559b   ; fila 7: STOP, la pausa (0xBD62, 0xBD63)
	call 00141h		;559d   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 4,a		;55a0
	jr z,L_55AA		;55a2
	xor a			;55a4
	ld (0bd63h),a		;55a5   ; 0xBD63 STOP (anterior)
	jr L_55B7		;55a8
L_55AA:
	ld a,(0bd63h)		;55aa   ; 0xBD63 STOP (anterior)
	and a			;55ad
	jr nz,L_55B7		;55ae
	inc a			;55b0
	ld (0bd62h),a		;55b1   ; 0xBD62 STOP, la pausa (pulsado ahora)
	ld (0bd63h),a		;55b4   ; 0xBD63 STOP (anterior)
L_55B7:
	ld a,001h		;55b7   ; jugador 1, boton A: el disparador 1 del mando 1 o ESPACIO (fila 8 bit 0) -> 0xE600 (0xBD51 la de antes)
	call 000d8h		;55b9   ; BIOS GTTRIG - Returns current trigger status
	push af			;55bc
	ld a,008h		;55bd
	call 00141h		;55bf   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 0,a		;55c2
	jr z,L_55C9		;55c4
	xor a			;55c6
	jr L_55CB		;55c7
L_55C9:
	ld a,0ffh		;55c9
L_55CB:
	pop bc			;55cb
	or b			;55cc
	jr z,L_55D9		;55cd
	ld a,(0bd51h)		;55cf   ; 0xBD51 J1 boton A (cuadro anterior)
	and a			;55d2
	jr nz,L_55DC		;55d3
	dec a			;55d5
	ld (0bd50h),a		;55d6   ; 0xE600 J1 boton A (pulsado ahora)
L_55D9:
	ld (0bd51h),a		;55d9   ; 0xBD51 J1 boton A (cuadro anterior)
L_55DC:
	ld a,003h		;55dc   ; jugador 1, boton B: el disparador 2 del mando 1 o GRAPH (fila 6 bit 2) -> 0xE602
	call 000d8h		;55de   ; BIOS GTTRIG - Returns current trigger status
	push af			;55e1
	ld a,006h		;55e2
	call 00141h		;55e4   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 2,a		;55e7
	jr z,L_55EE		;55e9
	xor a			;55eb
	jr L_55F0		;55ec
L_55EE:
	ld a,0ffh		;55ee
L_55F0:
	pop bc			;55f0
	or b			;55f1
	jr z,L_55FE		;55f2
	ld a,(0bd53h)		;55f4   ; 0xBD53 J1 boton B (cuadro anterior)
	and a			;55f7
	jr nz,L_5601		;55f8
	dec a			;55fa
	ld (0bd52h),a		;55fb   ; 0xE602 J1 boton B (pulsado ahora)
L_55FE:
	ld (0bd53h),a		;55fe   ; 0xBD53 J1 boton B (cuadro anterior)
L_5601:
	ld a,000h		;5601   ; la palanca del jugador 1: cursores o mando 1 (0xE619)
	call 000d5h		;5603   ; BIOS GTSTCK - Returns the joystick status
	push af			;5606
	ld a,001h		;5607
	call 000d5h		;5609   ; BIOS GTSTCK - Returns the joystick status
	pop bc			;560c
	or b			;560d
	ld (0bd68h),a		;560e   ; 0xE619 palanca del jugador 1
	ld a,002h		;5611   ; la del jugador 2: mando 2 (0xBD6D)
	call 000d5h		;5613   ; BIOS GTSTCK - Returns the joystick status
	ld (0bd6dh),a		;5616   ; 0xBD6D palanca del jugador 2
	ld a,002h		;5619   ; jugador 2, boton A: disparador 1 del mando 2 o CTRL (fila 6 bit 1) -> 0xBD54
	call 000d8h		;561b   ; BIOS GTTRIG - Returns current trigger status
	push af			;561e
	ld a,006h		;561f
	call 00141h		;5621   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	cpl			;5624
	and 002h		;5625
	ld b,a			;5627
	pop af			;5628
	or b			;5629
	jr z,L_5636		;562a
	ld a,(0bd55h)		;562c   ; 0xBD55 J2 boton A (cuadro anterior)
	and a			;562f
	jr nz,L_5639		;5630
	dec a			;5632
	ld (0bd54h),a		;5633   ; 0xBD54 J2 boton A (pulsado ahora)
L_5636:
	ld (0bd55h),a		;5636   ; 0xBD55 J2 boton A (cuadro anterior)
L_5639:
	ld a,004h		;5639   ; jugador 2, boton B: disparador 2 del mando 2 o TAB (fila 7 bit 3) -> 0xBD56
	call 000d8h		;563b   ; BIOS GTTRIG - Returns current trigger status
	push af			;563e
	ld a,007h		;563f
	call 00141h		;5641   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	cpl			;5644
	and 008h		;5645
	ld b,a			;5647
	pop af			;5648
	or b			;5649
	jr z,L_5656		;564a
	ld a,(0bd57h)		;564c   ; 0xBD57 J2 boton B (cuadro anterior)
	and a			;564f
	jr nz,L_5659		;5650
	dec a			;5652
	ld (0bd56h),a		;5653   ; 0xBD56 J2 boton B (pulsado ahora)
L_5656:
	ld (0bd57h),a		;5656   ; 0xBD57 J2 boton B (cuadro anterior)
L_5659:
	ld a,002h		;5659   ; 0xBC6F: la palanca del mando 2 sola
	call 000d5h		;565b   ; BIOS GTSTCK - Returns the joystick status
	ld (0bc6fh),a		;565e
	ld b,000h		;5661   ; el jugador 2 tambien con teclas: A (fila 2 bit 6) izquierda
	push bc			;5663
	ld a,002h		;5664
	call 00141h		;5666   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	pop bc			;5669
	cpl			;566a
	and 040h		;566b
	jr z,L_5671		;566d
	set 3,b		;566f
L_5671:
	push bc			;5671
	ld a,005h		;5672   ; W (fila 5 bit 4) arriba y X (bit 5) abajo
	call 00141h		;5674   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	pop bc			;5677
	cpl			;5678
	ld c,a			;5679
	and 010h		;567a
	jr z,L_5680		;567c
	set 0,b		;567e
L_5680:
	ld a,c			;5680
	and 020h		;5681
	jr z,L_5687		;5683
	set 2,b		;5685
L_5687:
	push bc			;5687
	ld a,003h		;5688   ; D (fila 3 bit 1) derecha
	call 00141h		;568a   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	pop bc			;568d
	cpl			;568e
	and 002h		;568f
	jr z,L_5695		;5691
	set 1,b		;5693
L_5695:
	ld hl,056b0h		;5695   ; las cuatro teclas (bits 0-3) a direccion de palanca (0x56B0) y se suman a 0xBD6D
	ld a,b			;5698
	add a,l			;5699   ; HL + A
	jr nc,L_569D		;569a
	inc h			;569c   ; acarreo
L_569D:
	ld l,a			;569d
	ld b,(hl)			;569e
	ld a,(0bd6dh)		;569f   ; 0xBD6D palanca del jugador 2
	or b			;56a2
	ld (0bd6dh),a		;56a3   ; 0xBD6D palanca del jugador 2
cuenta_cuadros:		; Los ocho contadores de cuadros de 0xBD90-0xE647 + 1 [b00:5750]
	ld hl,0bd90h		;56a6   ; 0xBD90 contador de cuadros 0
	ld b,008h		;56a9
L_56AB:
	inc (hl)			;56ab
	inc hl			;56ac
	djnz L_56AB		;56ad
	ret			;56af

; ----------------------------------------------------------------------
; DATOS teclas_a_palanca: Las 16 combinaciones de
;   arriba/derecha/abajo/izquierda en direccion de GTSTCK (0-8) [b00:575A]
;   0x56b0..0x56bf  (15 bytes)
DATA_teclas_a_palanca:
	defb 000h,001h,003h,002h,005h,001h,004h,001h,007h,008h,003h,001h,006h,007h,000h	; 56b0  ...............

; ======================================================================
; CODIGO 0x56bf..0x5768  (169 bytes)
; ======================================================================


mandos_demo:		; En la demo: cualquier boton la corta (0xBD5A, 0x570B); las pulsaciones salen del banco 0x10 (0xBC07) [b00:5769, la rutina cambia en el disco]
	ld a,(0bc05h)		;56bf   ; 0xBC05 la demo esta en marcha
	and a			;56c2
	jp z,mandos_de_verdad		;56c3
	ld a,(0bc06h)		;56c6   ; 0xBC06 la demo ya lee sus pulsaciones
	and a			;56c9
	jr z,$-36		;56ca
	ld a,(0bd94h)		;56cc   ; cada 16 cuadros un byte nuevo
	cp 010h		;56cf
	jr c,demo_cortar		;56d1
	xor a			;56d3
	ld (0bd94h),a		;56d4   ; 0xBD94 contador de cuadros 4 (demo)
	ld hl,(0bc07h)		;56d7   ; banco 0x10: el byte grabado de la demo (palanca en el nibble bajo; 0x10 boton A, 0x20 boton B, 0x30 los dos)
	ld b,(hl)			;56da
	inc hl			;56db
	ld (0bc07h),hl		;56dc   ; 0xBC07 puntero a las pulsaciones de la demo (banco 0x10)
	ld a,b			;56df
	and 00fh		;56e0
	ld (0bd68h),a		;56e2
	ld a,b			;56e5
	and 0f0h		;56e6
	and a			;56e8
	jr z,demo_cortar		;56e9
	cp 010h		;56eb
	jr nz,L_56F4		;56ed
	ld (0bd50h),a		;56ef
	jr demo_cortar		;56f2
L_56F4:
	cp 020h		;56f4
	jr nz,L_56FD		;56f6
	ld (0bd52h),a		;56f8
	jr demo_cortar		;56fb
L_56FD:
	ld (0bd50h),a		;56fd
	ld (0bd52h),a		;5700
	jr demo_cortar		;5703
demo_cortar_viejo:		; Codigo saltado (el jr de 0x5703): llamaba a demo_cortar y seguia en 0x5601
	call demo_cortar		;5705   ; y los botones de verdad solo para cortar la demo
	jp L_5601		;5708
demo_cortar:		; Cualquier disparador 1 o ESPACIO -> 0xBD5A; disparador 2 o GRAPH -> 0xBD5B [b00:57BD, la rutina cambia en el disco]
	ld a,001h		;570b
	call 000d8h		;570d   ; BIOS GTTRIG - Returns current trigger status
	push af			;5710
	ld a,002h		;5711
	call 000d8h		;5713   ; BIOS GTTRIG - Returns current trigger status
	pop bc			;5716
	or b			;5717
	push af			;5718
	ld a,008h		;5719
	call 00141h		;571b   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 0,a		;571e
	jr z,L_5725		;5720
	xor a			;5722
	jr L_5727		;5723
L_5725:
	ld a,0ffh		;5725
L_5727:
	pop bc			;5727
	or b			;5728
	jr z,L_5732		;5729
	ld a,(0bd59h)		;572b   ; 0xBD59 demo: boton A (anterior)
	and a			;572e
	jr nz,L_5738		;572f
	dec a			;5731
L_5732:
	ld (0bd5ah),a		;5732   ; 0xBD5A demo: corta (boton A)
	ld (0bd59h),a		;5735   ; 0xBD59 demo: boton A (anterior)
L_5738:
	ld a,003h		;5738
	call 000d8h		;573a   ; BIOS GTTRIG - Returns current trigger status
	push af			;573d
	ld a,004h		;573e
	call 000d8h		;5740   ; BIOS GTTRIG - Returns current trigger status
	pop bc			;5743
	or b			;5744
	push af			;5745
	ld a,006h		;5746
	call 00141h		;5748   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 2,a		;574b
	jr z,L_5752		;574d
	xor a			;574f
	jr L_5754		;5750
L_5752:
	ld a,0ffh		;5752
L_5754:
	pop bc			;5754
	or b			;5755
	jr z,L_575F		;5756
	ld a,(0bd58h)		;5758   ; 0xBD58 demo: boton B
	and a			;575b
	jr nz,L_5765		;575c
	dec a			;575e
L_575F:
	ld (0bd58h),a		;575f   ; 0xBD58 demo: boton B
	ld (0bd5bh),a		;5762   ; 0xBD5B demo: corta (boton B)
L_5765:
	jp cuenta_cuadros		;5765   ; cuenta_cuadros: Los ocho contadores de cuadros de 0xBD90-0xE647 + 1

; ----------------------------------------------------------------------
; DATOS letreros_continue: Letreros de GAME OVER, CONTINUE y END (letras del
;   juego, 0xFF al final), para game_over (0x45F1, 0x4613, 0x461C) [b00:581A]
;   0x5768..0x57b4  (76 bytes)
DATA_letreros_continue:
	defb 023h,013h,01fh,022h,015h,00ah,015h,01eh,014h,010h,010h,010h,010h,010h,010h,024h	; 5768  #.."...........$
	defb 022h,017h,00dh,011h,0ffh,013h,01fh,01eh,024h,019h,01eh,025h,015h,010h,024h,022h	; 5778  ".......$..%..$"
	defb 017h,00dh,012h,0ffh,010h,010h,07bh,010h,045h,010h,07bh,010h,045h,010h,07bh,0ffh	; 5788  ......{.E.{.E.{.
	defb 017h,011h,01dh,015h,010h,01fh,026h,015h,022h,0ffh,0ffh,032h,032h,032h,032h,032h	; 5798  ......&."..22222
	defb 032h,032h,032h,032h,032h,032h,032h,032h,032h,032h,032h,0ffh	; 57a8  22222222222.

; ======================================================================
; CODIGO 0x57b4..0x58b6  (258 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== Sonido: lo que se pide al motor del banco 0x14 =====
; ----------------------------------------------------------------------
pide_sonido:		; Efecto A (0xBDD0) si es mas importante que el que suena; en la demo, ninguno [b00:5868]
	ld b,a			;57b4
	ld a,(0bc05h)		;57b5   ; 0xBC05 la demo esta en marcha
	and a			;57b8
	jr nz,L_57C6		;57b9
	ld a,(0bdd0h)		;57bb   ; 0xBDD0 efecto pedido
	cp b			;57be
	ret z			;57bf
	ret nc			;57c0
	ld a,b			;57c1
	ld (0bdd0h),a		;57c2   ; 0xBDD0 efecto pedido
	ret			;57c5
L_57C6:
	xor a			;57c6
	ld (0bdd0h),a		;57c7   ; 0xBDD0 efecto pedido
	ret			;57ca
pide_musica:		; Musica A (0xBDD2) si es mas importante que la que suena [b00:587F]
	ld b,a			;57cb
	ld a,(0bdd2h)		;57cc   ; 0xBDD2 musica pedida
	cp b			;57cf
	ret z			;57d0
	ret nc			;57d1
	ld a,b			;57d2
	ld (0bdd2h),a		;57d3   ; 0xBDD2 musica pedida
	ret			;57d6
psg_ruido_viejo:		; Codigo sin llamar: R#7 del PSG con A [b00:588B]
	and 03fh		;57d7
	add a,080h		;57d9
	ld e,a			;57db
	ld a,007h		;57dc
	jp 00093h		;57de   ; BIOS WRTPSG - Writes data to PSG-register
psg_r6_viejo:		; Codigo sin llamar: R#6 del PSG (frecuencia del ruido) [b00:5895]
	ld e,a			;57e1
	ld a,006h		;57e2
	jp 00093h		;57e4   ; BIOS WRTPSG - Writes data to PSG-register
opll:		; Registro C del OPLL (MSX-MUSIC, puertos 0x7C/0x7D) = A [b00:589B]
	ld b,a			;57e7
	ld a,c			;57e8
	out (07ch),a		;57e9
	call espera_opll		;57eb   ; espera_opll: La espera entre los dos `out`
	ld a,b			;57ee
	out (07dh),a		;57ef
	ld a,b			;57f1
	ret			;57f2
espera_opll:		; La espera entre los dos `out`: un `ret` solo [b00:58A7]
	ret			;57f3
silencio:		; Calla todo: con MSX-MUSIC (0xBC0C), los nueve canales FM a cero y sus instrumentos; si no, el PSG [b00:58A8]
	push iy		;57f4
	push hl			;57f6
	push de			;57f7
	push bc			;57f8
	ld a,(0bc0ch)		;57f9   ; 0xBC0C slot de MSX-MUSIC (0: no hay)
	and a			;57fc
	jr z,silencio_psg		;57fd
	di			;57ff
	ld hl,0be00h		;5800   ; el estado del motor (0xBE00-0xEFFF) a cero
	ld de,0be01h		;5803
	ld (hl),000h		;5806
	ld bc,001ffh		;5808
	ldir		;580b
	ld c,020h		;580d   ; R#0x20-0x28 del OPLL (tecla y octava) a 0
	ld d,009h		;580f
L_5811:
	xor a			;5811
	call opll		;5812   ; opll: Registro C del OPLL
	inc c			;5815
	dec d			;5816
	jr nz,L_5811		;5817
	xor a			;5819
	ld (0bdd2h),a		;581a   ; 0xBDD2 musica pedida
	ld (0bdd3h),a		;581d   ; 0xBDD3 musica sonando
	ld (0bdd0h),a		;5820   ; 0xBDD0 efecto pedido
	ld (0bdd1h),a		;5823   ; 0xBDD1 efecto sonando
	ld iy,0be20h		;5826   ; siete canales: sus registros de instrumento, volumen y tono (0x10+n, 0x20+n, 0x30+n)
	ld b,007h		;582a
	ld c,000h		;582c
	ld de,00030h		;582e
	ld a,010h		;5831
	ld h,020h		;5833
	ld l,030h		;5835
L_5837:
	ld (iy+024h),a		;5837   ; registro de frecuencia del canal: 0x10 + n
	ld (iy+025h),h		;583a   ; de tecla: 0x20 + n
	ld (iy+026h),l		;583d   ; de volumen: 0x30 + n
	ld (iy+028h),c		;5840   ; y su numero
	inc a			;5843
	inc c			;5844
	inc h			;5845
	inc l			;5846
	add iy,de		;5847   ; canal siguiente (48 bytes)
	djnz L_5837		;5849
	ei			;584b
	pop bc			;584c
	pop de			;584d
	pop hl			;584e
	pop iy		;584f
	ret			;5851
silencio_psg:		; Sin MSX-MUSIC: el estado a cero y R#7 del PSG = 0xBF (todo cortado) [b00:5906]
	di			;5852
	xor a			;5853
	ld (0bdd2h),a		;5854   ; 0xBDD2 musica pedida
	ld (0bdd3h),a		;5857   ; 0xBDD3 musica sonando
	ld (0bdd0h),a		;585a   ; 0xBDD0 efecto pedido
	ld (0bdd1h),a		;585d   ; 0xBDD1 efecto sonando
	ld hl,0be00h		;5860   ; 0xBE00 estado del motor de sonido
	ld de,0be01h		;5863
	ld bc,001ffh		;5866
	ld (hl),000h		;5869
	ldir		;586b
	ld a,0ffh		;586d
	ld (0bc01h),a		;586f
	and 03fh		;5872
	add a,080h		;5874
	ld e,a			;5876
	ld a,007h		;5877
	call 00093h		;5879   ; BIOS WRTPSG - Writes data to PSG-register
	pop bc			;587c
	pop de			;587d
	pop hl			;587e
	pop iy		;587f
	ret			;5881
orden_vdp:		; Manda al VDP la orden de 0xBDA0 desde el registro B (R#17 = B, con auto-incremento) hasta R#46, y espera [b00:5936]
	ld hl,0bda0h		;5882   ; 0xBDA0 orden del VDP (R#32-R#46)
	ld a,(00007h)		;5885   ; 0x0007 puerto del VDP de la BIOS
	ld c,a			;5888
	inc c			;5889
	di			;588a
	out (c),b		;588b
	ld a,091h		;588d
	out (c),a		;588f
	ld a,02fh		;5891   ; 0x2F - B registros (hasta R#46)
	sub b			;5893
	ld b,a			;5894
	inc c			;5895
	inc c			;5896
	otir		;5897
	dec c			;5899
	dec c			;589a
espera_orden:		; Espera a que el VDP acabe (S#2 bit 0, CE) [b00:594F, la rutina cambia en el disco]
	di			;589b
	ld a,002h		;589c
	out (c),a		;589e   ; dato
	ld a,08fh		;58a0   ; R#15
	out (c),a		;58a2
	in a,(c)		;58a4
	push af			;58a6
	xor a			;58a7
	out (c),a		;58a8   ; dato
	ld a,08fh		;58aa   ; R#15
	out (c),a		;58ac
	ei			;58ae
	pop af			;58af
	bit 0,a		;58b0
	jr nz,espera_orden		;58b2
	ei			;58b4
	ret			;58b5

; ----------------------------------------------------------------------
; DATOS letreros_nyancle: Los letreros del titulo de Gekiso Nyancle (Nyancle
;   Racing, Bit2/Matsushita 1988), sin usar, como en el cartucho (b0:596A):
;   "GEKISO NYANCLE", "(c)1988 BIT2", "(c)1988 MATSUSHITA"
;   0x58b6..0x58e1  (43 bytes)
DATA_letreros_nyancle:
	defb 017h,015h,01bh,019h,023h,01fh,010h,01eh,029h,011h,01eh,013h,01ch,015h,0ffh,06dh	; 58b6  ....#...)......m
	defb 001h,009h,008h,008h,010h,012h,019h,024h,02bh,0ffh,06dh,001h,009h,008h,008h,010h	; 58c6  .......$+.m.....
	defb 01dh,011h,024h,023h,025h,023h,018h,019h,024h,011h,0ffh	; 58d6  ..$#%#..$..

; ----------------------------------------------------------------------
; DATOS letreros_titulo: Letreros del titulo: 1P MODE (b:415A), 2P MODE
;   (b:4163) y DISK LOAD (b:416C), que en el disco sustituye a CONTINUE; 0xFF
;   al final de cada uno
;   0x58e1..0x58fc  (27 bytes)
DATA_letreros_titulo:
	defb 001h,020h,010h,01dh,01fh,014h,015h,0ffh,002h,020h,010h,01dh,01fh,014h,015h,0ffh	; 58e1  . ....... ......
	defb 014h,019h,023h,01bh,010h,01ch,01fh,011h,014h,0ffh,0c9h	; 58f1  ..#........

; ======================================================================
; CODIGO 0x58fc..0x59c7  (203 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== El marcador =====
; ----------------------------------------------------------------------
marcador:		; La parte de arriba (pagina 1): los cinco objetos con su numero, STAGE n, las vidas y lo que lleva el jugador [b00:59AF]
	ld a,000h		;58fc   ; pagina 0
	ld (0bd7ch),a		;58fe
	ld hl,08000h		;5901   ; la pagina 1 (0x8000-0x9FFF) a 0xFF
	ld bc,02000h		;5904   ; 8 KB de la pagina 1 a 0xFF
	ld a,0ffh		;5907
	call 0016bh		;5909   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	call orden_letras_98		;590c   ; orden_letras_98: La misma con la Y de origen 0x98
	ld a,0c0h		;590f   ; letras de 0xC0
	ld (0bc32h),a		;5911   ; 0xBC32 Y de las letras en la pagina 3
	ld hl,00423h		;5914   ; 0x59C7: la fila de "x0" de los objetos
	ld de,059c7h		;5917   ; el texto
	call texto		;591a   ; texto: Las letras de DE en la casilla HL, seguidas, hasta 0xFF
	ld hl,00401h		;591d   ; los cinco iconos de los objetos (0x7103): 0x59DA, 0x59E1, 0x59E8, 0x59EF, 0x59F6, y el reloj (0x59FD)
	ld de,059dah		;5920
	call dibujo_letras		;5923   ; b02 dibujo_letras: Un dibujo de letras en la casilla HL
	ld hl,00405h		;5926
	ld de,059e1h		;5929
	call dibujo_letras		;592c   ; b02 dibujo_letras: Un dibujo de letras en la casilla HL
	ld hl,00409h		;592f
	ld de,059e8h		;5932
	call dibujo_letras		;5935   ; b02 dibujo_letras: Un dibujo de letras en la casilla HL
	ld hl,0040dh		;5938
	ld de,059efh		;593b
	call dibujo_letras		;593e   ; b02 dibujo_letras: Un dibujo de letras en la casilla HL
	ld hl,00411h		;5941
	ld de,059f6h		;5944
	call dibujo_letras		;5947   ; b02 dibujo_letras: Un dibujo de letras en la casilla HL
	ld hl,0041ah		;594a
	ld de,059fdh		;594d
	call dibujo_letras		;5950   ; b02 dibujo_letras: Un dibujo de letras en la casilla HL
	ld a,0c0h		;5953   ; letras de 0xC0
	ld (0bc32h),a		;5955   ; 0xBC32 Y de las letras en la pagina 3
	call orden_letras_98		;5958   ; orden_letras_98: La misma con la Y de origen 0x98
	ld a,(0bc19h)		;595b   ; "STAGE" o, en contrarreloj, el otro letrero (0x5A29)
	and a			;595e
	jr z,L_5966		;595f
	ld de,05a29h		;5961
	jr L_5969		;5964
L_5966:
	ld de,05a10h		;5966   ; el texto
L_5969:
	ld hl,00461h		;5969   ; en la casilla 0x0461
	call texto		;596c   ; texto: Las letras de DE en la casilla HL, seguidas, hasta 0xFF
	ld a,(0bc19h)		;596f   ; el numero de fase (0xBC10 + 1) en dos cifras
	and a			;5972
	jr nz,L_5979		;5973
	ld a,(0bc10h)		;5975   ; 0xBC10 fase (0-0x33)
	inc a			;5978
L_5979:
	ld b,000h		;5979
	ld c,00ah		;597b
L_597D:
	sub c			;597d
	jr c,L_5983		;597e
	inc b			;5980
	jr L_597D		;5981
L_5983:
	add a,c			;5983
	ld c,a			;5984
	ld a,b			;5985
	and a			;5986
	jr z,L_598F		;5987
	ld hl,00467h		;5989   ; en la casilla 0x0467
	call letra		;598c   ; letra: La letra A en la casilla HL
L_598F:
	ld a,c			;598f
	ld hl,00468h		;5990   ; en la casilla 0x0468
	call letra		;5993   ; letra: La letra A en la casilla HL
	xor a			;5996
	ld (0bc32h),a		;5997   ; 0xBC32 Y de las letras en la pagina 3
	ld a,(0bc11h)		;599a   ; 0xBC11 vidas de reserva: tantas caras (letra 0x7B)
	ld b,a			;599d
	and a			;599e
	jr z,L_59AC		;599f
	ld hl,00473h		;59a1   ; en la casilla 0x0473
L_59A4:
	ld a,07bh		;59a4   ; letra 0x7B
	call letra		;59a6   ; letra: La letra A en la casilla HL
	inc hl			;59a9
	djnz L_59A4		;59aa
L_59AC:
	ld a,0c0h		;59ac
	ld (0bc32h),a		;59ae   ; 0xBC32 Y de las letras en la pagina 3
	ld de,0bc20h		;59b1   ; lo que lleva (0xBC20-0xE024): una cifra por objeto, cada 4 casillas
	ld hl,00424h		;59b4   ; en la casilla 0x0424
	ld b,005h		;59b7
L_59B9:
	ld a,(de)			;59b9
	and 00fh		;59ba
	call letra		;59bc   ; letra: La letra A en la casilla HL
	inc de			;59bf
	inc hl			;59c0
	inc hl			;59c1
	inc hl			;59c2
	inc hl			;59c3
	djnz L_59B9		;59c4
	ret			;59c6

; ----------------------------------------------------------------------
; DATOS marcador_letreros: Los letreros y dibujos del marcador (iconos de 2 x
;   2 letras: ancho, alto y letras) [b00:5A7A]
;   0x59c7..0x5a56  (143 bytes)
DATA_marcador_letreros:
	defb 00ch,032h,010h,010h,00ch,032h,010h,010h,00ch,032h,010h,010h,00ch,032h,010h,010h	; 59c7  .2...2...2...2..
	defb 00ch,032h,0ffh,001h,002h,002h,08ch,08dh,0bch,0bdh,001h,002h,002h,08eh,08fh,0beh	; 59d7  .2..............
	defb 0bdh,001h,002h,002h,0ech,0edh,0eeh,0bdh,001h,002h,002h,04fh,0bfh,0efh,0bdh,001h	; 59e7  ...........O....
	defb 002h,002h,048h,049h,04ch,04dh,001h,004h,004h,046h,02ch,02ch,047h,02dh,030h,030h	; 59f7  ..HILM...F,,G-00
	defb 02eh,02dh,034h,034h,02eh,043h,02fh,02fh,040h,023h,024h,011h,017h,015h,010h,010h	; 5a07  .-44.C//@#$.....
	defb 010h,010h,010h,010h,020h,01ch,011h,029h,015h,022h,010h,010h,010h,010h,010h,010h	; 5a17  .... ..)."......
	defb 010h,0ffh,012h,01fh,01eh,025h,023h,010h,010h,010h,010h,010h,010h,020h,01ch,011h	; 5a27  .....%#...... ..
	defb 029h,015h,022h,010h,010h,010h,010h,010h,010h,010h,0ffh,030h,031h,030h,033h,038h	; 5a37  )."........01038
	defb 039h,03ah,03bh,03dh,03eh,034h,035h,036h,037h,03ch,034h,034h,03fh,034h,037h	; 5a47  9:.=>4567<44?47

; ======================================================================
; CODIGO 0x5a56..0x5c15  (447 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== El reloj =====
; ----------------------------------------------------------------------
reloj_letrero:		; Redibuja el reloj si ha cambiado (no en la segunda vuelta salvo contrarreloj) [b00:5B09]
	ld a,(0bc19h)		;5a56   ; 0xBC19 fase de bonificacion (contrarreloj)
	and a			;5a59
	jr nz,reloj_paso		;5a5a
	ld a,(0bc13h)		;5a5c   ; 0xBC13 segunda vuelta
	and a			;5a5f
	ret nz			;5a60
reloj_paso:		; Un paso del dibujo del reloj (casilla 0x043B): cuatro pasos por cada cifra que cambia [b00:5B14]
	ld hl,0043bh		;5a61
	ld (0bd70h),hl		;5a64   ; 0xBD70 casilla del reloj
L_5A67:
	ld a,(0bd31h)		;5a67   ; 0xBD33: lo que hay dibujado; 0xBD31 lo que vale
	ld b,a			;5a6a
	ld a,(0bd33h)		;5a6b   ; 0xBD33 reloj dibujado (BCD)
	cp b			;5a6e
	ret z			;5a6f
	call orden_letras		;5a70   ; orden_letras: Copia en 0xBDA0 la orden de b0
	ld a,(0bd32h)		;5a73   ; 0xBD32: el cuarto que toca (arriba/abajo de cada cifra)
	and a			;5a76
	jr z,reloj_cuarto_0		;5a77
	cp 001h		;5a79
	jr z,reloj_cuarto_1		;5a7b
	cp 002h		;5a7d
	jr z,reloj_cuarto_2		;5a7f
	jr reloj_cuarto_3		;5a81
reloj_cuarto_0:		; Unidades, mitad de abajo (0x5A4C) [b00:5B36]
	ld hl,(0bd70h)		;5a83   ; 0xBD70 casilla del reloj
	ld de,00021h		;5a86
	add hl,de			;5a89
	ld de,05a4ch		;5a8a
L_5A8D:
	ld a,(0bd31h)		;5a8d   ; 0xBD31 reloj (BCD)
	and 00fh		;5a90
L_5A92:
	add a,e			;5a92
	jr nc,L_5A96		;5a93
	inc d			;5a95
L_5A96:
	ld e,a			;5a96
	xor a			;5a97
	ld (0bc32h),a		;5a98   ; 0xBC32 Y de las letras en la pagina 3
	ld a,(de)			;5a9b
	call letra		;5a9c   ; letra: La letra A en la casilla HL
	ld a,(0bd32h)		;5a9f   ; al cuarto paso, lo dibujado se pone al dia (BCD - 1)
	inc a			;5aa2
	ld (0bd32h),a		;5aa3   ; 0xBD32 cuarto del dibujo del reloj
	cp 004h		;5aa6
	ret c			;5aa8
	xor a			;5aa9
	ld (0bd32h),a		;5aaa   ; 0xBD32 cuarto del dibujo del reloj
	ld a,(0bd33h)		;5aad   ; 0xBD33 reloj dibujado (BCD)
	sub 001h		;5ab0   ; - 1
	daa			;5ab2   ; en BCD
	ld (0bd33h),a		;5ab3   ; 0xBD33 reloj dibujado (BCD)
	and a			;5ab6
	ret nz			;5ab7
	ld a,(0bc13h)		;5ab8   ; a 0: se acaba el tiempo (0xBD6B = 1); en la segunda vuelta solo en fase especial o contrarreloj
	and a			;5abb
	jr z,L_5AC9		;5abc
	ld a,(0bd34h)		;5abe   ; 0xBD34 fase especial
	and a			;5ac1
	jr nz,L_5AC9		;5ac2
	ld a,(0bc19h)		;5ac4   ; 0xBC19 fase de bonificacion (contrarreloj)
	and a			;5ac7
	ret z			;5ac8
L_5AC9:
	ld a,001h		;5ac9
	ld (0bd6bh),a		;5acb   ; 0xBD6B vida perdida o tiempo acabado
	ret			;5ace
reloj_cuarto_1:		; Unidades, mitad de arriba (0x5A42) [b00:5B82]
	ld hl,(0bd70h)		;5acf   ; 0xBD70 casilla del reloj
	inc hl			;5ad2
	ld de,05a42h		;5ad3
	jr L_5A8D		;5ad6
reloj_cuarto_2:		; Decenas, mitad de abajo [b00:5B8B]
	ld hl,(0bd70h)		;5ad8   ; 0xBD70 casilla del reloj
	ld de,00020h		;5adb
	add hl,de			;5ade
	ld de,05a4ch		;5adf
reloj_decenas:		; La cifra de las decenas de 0xBD31 [b00:5B95]
	ld a,(0bd31h)		;5ae2   ; 0xBD31 reloj (BCD)
	and 0f0h		;5ae5
	rrca			;5ae7   ; nibble alto
	rrca			;5ae8
	rrca			;5ae9
	rrca			;5aea   ; abajo
	jr L_5A92		;5aeb
reloj_cuarto_3:		; Decenas, mitad de arriba [b00:5BA0]
	ld hl,(0bd70h)		;5aed   ; 0xBD70 casilla del reloj
	ld de,05a42h		;5af0
	jr reloj_decenas		;5af3
reloj:		; Un segundo (0x60 cuadros... 96) menos en 0xBD31 (BCD); no en la segunda vuelta salvo contrarreloj [b00:5BA8]
	ld a,(0bc19h)		;5af5   ; 0xBC19 fase de bonificacion (contrarreloj)
	and a			;5af8
	jr nz,L_5B00		;5af9
	ld a,(0bc13h)		;5afb   ; 0xBC13 segunda vuelta
	and a			;5afe
	ret nz			;5aff
L_5B00:
	ld a,(0bd30h)		;5b00   ; 0xBD30 cuadros del segundo
	inc a			;5b03
	ld (0bd30h),a		;5b04   ; 0xBD30 cuadros del segundo
	cp 060h		;5b07
	ret c			;5b09
	xor a			;5b0a
	ld (0bd30h),a		;5b0b   ; 0xBD30 cuadros del segundo
	ld a,(0bd31h)		;5b0e   ; 0xBD31 reloj (BCD)
	sub 001h		;5b11   ; - 1
	daa			;5b13   ; en BCD
	ld (0bd31h),a		;5b14   ; 0xBD31 reloj (BCD)
	ret			;5b17

; ----------------------------------------------------------------------
; ===== La puntuacion =====
; ----------------------------------------------------------------------
suma_unidades:		; Suma A (BCD) a las dos ultimas cifras (0xBD0B); solo en partida de verdad [b00:5BCB]
	ld b,a			;5b18
	ld c,002h		;5b19
	ld a,(0bc00h)		;5b1b   ; 0xBC00 partida de verdad (1) o demo (0)
	and a			;5b1e
	ret z			;5b1f
	ld a,(0bd0bh)		;5b20   ; 0xBD0B puntuacion BCD (unidades)
	add a,b			;5b23
	daa			;5b24
	ld (0bd0bh),a		;5b25   ; 0xBD0B puntuacion BCD (unidades)
	jr nc,cifras_puntuacion		;5b28
	ld a,001h		;5b2a
suma_centenas:		; Suma A (BCD) a las centenas (0xBD0A); al pasar de 9.999, una vida (hasta 99) fuera de la segunda vuelta [b00:5BDF]
	ld c,004h		;5b2c
	ld b,a			;5b2e
	ld a,(0bc00h)		;5b2f   ; 0xBC00 partida de verdad (1) o demo (0)
	and a			;5b32
	ret z			;5b33
	ld a,(0bd0ah)		;5b34   ; 0xBD0A puntuacion BCD (centenas)
	add a,b			;5b37
	daa			;5b38
	ld (0bd0ah),a		;5b39   ; 0xBD0A puntuacion BCD (centenas)
	jr nc,cifras_puntuacion		;5b3c
	and 001h		;5b3e
	jr nz,suma_decenas_de_millar		;5b40
	ld a,(0bc13h)		;5b42   ; 0xBC13 segunda vuelta
	and a			;5b45
	jr nz,suma_decenas_de_millar		;5b46
	ld a,(0bc11h)		;5b48   ; 0xBC11 vidas de reserva (BCD)
	add a,001h		;5b4b   ; + 1
	daa			;5b4d   ; en BCD
	jr nc,L_5B52		;5b4e
	ld a,099h		;5b50
L_5B52:
	ld (0bc11h),a		;5b52   ; 0xBC11 vidas de reserva (BCD)
suma_decenas_de_millar:		; El acarreo a 0xBD09 [b00:5C08]
	ld a,001h		;5b55
	ld c,006h		;5b57
	ld b,a			;5b59
	ld a,(0bc00h)		;5b5a   ; 0xBC00 partida de verdad (1) o demo (0)
	and a			;5b5d
	ret z			;5b5e
	ld a,(0bd09h)		;5b5f   ; 0xBD09 puntuacion BCD (decenas de millar)
	add a,b			;5b62
	daa			;5b63
	ld (0bd09h),a		;5b64   ; 0xBD09 puntuacion BCD (decenas de millar)
	jr nc,cifras_puntuacion		;5b67
suma_millones:		; El acarreo a 0xBD08 [b00:5C1C]
	ld a,001h		;5b69
	ld c,008h		;5b6b
	ld b,a			;5b6d
	ld a,(0bc00h)		;5b6e   ; 0xBC00 partida de verdad (1) o demo (0)
	and a			;5b71
	ret z			;5b72
	ld a,(0bd08h)		;5b73   ; 0xBD08 puntuacion BCD (millones)
	add a,b			;5b76
	daa			;5b77
	ld (0bd08h),a		;5b78   ; 0xBD08 puntuacion BCD (millones)
	jr nc,cifras_puntuacion		;5b7b
cifras_puntuacion:		; Las 8 cifras de 0xBD08-0xBD0B en 0xBD00 (ceros de delante como espacio 0x10) [b00:5C30]
	ld hl,0bd00h		;5b7d   ; cuatro bytes BCD, dos cifras cada uno
	ld de,0bd08h		;5b80   ; 0xBD08 puntuacion BCD (millones)
	ld b,004h		;5b83
	xor a			;5b85
	ld (0bd71h),a		;5b86   ; 0xBD71 ya ha salido una cifra
L_5B89:
	ld a,(de)			;5b89
	ld c,a			;5b8a
	and 0f0h		;5b8b   ; 0xBD71: ya ha salido una cifra distinta de 0 (desde ahi los ceros se escriben)
	rrca			;5b8d   ; nibble alto
	rrca			;5b8e
	rrca			;5b8f
	rrca			;5b90   ; abajo
	and a			;5b91
	jr nz,L_5B9E		;5b92
	ld a,(0bd71h)		;5b94   ; 0xBD71 ya ha salido una cifra
	and a			;5b97
	jr nz,L_5BA3		;5b98
	ld a,010h		;5b9a
	jr L_5BA4		;5b9c
L_5B9E:
	ld (0bd71h),a		;5b9e   ; 0xBD71 ya ha salido una cifra
	jr L_5BA4		;5ba1
L_5BA3:
	xor a			;5ba3
L_5BA4:
	ld (hl),a			;5ba4   ; la cifra alta (o espacio)
	inc hl			;5ba5
	ld a,c			;5ba6   ; la baja
	and 00fh		;5ba7
	and a			;5ba9
	jr nz,L_5BB6		;5baa   ; distinta de 0: se escribe
	ld a,(0bd71h)		;5bac   ; 0xBD71 ya ha salido una cifra
	and a			;5baf
	jr nz,L_5BBB		;5bb0
	ld a,010h		;5bb2   ; 0 sin cifras antes: espacio
	jr L_5BBC		;5bb4
L_5BB6:
	ld (0bd71h),a		;5bb6   ; 0xBD71 ya ha salido una cifra
	jr L_5BBC		;5bb9
L_5BBB:
	xor a			;5bbb
L_5BBC:
	ld (hl),a			;5bbc
	inc hl			;5bbd
	inc de			;5bbe
	djnz L_5B89		;5bbf
	dec hl			;5bc1   ; la ultima cifra siempre se ve: 0 en vez de espacio
	ld a,(hl)			;5bc2
	cp 010h		;5bc3
	ret nz			;5bc5
	ld (hl),000h		;5bc6
	ret			;5bc8

; ----------------------------------------------------------------------
; ===== La paleta que se apaga o se enciende =====
; ----------------------------------------------------------------------
fundido:		; 0xBD39 = 1: la paleta baja un punto cada 8 cuadros, 8 veces (a negro); 2 o 3: sube hacia la de 0xBD3D [b00:5C7C]
	ld a,(0bd39h)		;5bc9   ; 0xBD39 fundido de la paleta (1 apaga, 2/3 enciende)
	cp 001h		;5bcc
	jp nz,encender		;5bce   ; encender: Sube la paleta un punto cada 8 cuadros hacia la de destino
	ld a,(0bd3bh)		;5bd1   ; 0xBD3B cuadros del paso del fundido
	inc a			;5bd4
	ld (0bd3bh),a		;5bd5   ; 0xBD3B cuadros del paso del fundido
	cp 008h		;5bd8
	ret c			;5bda
	xor a			;5bdb
	ld (0bd3bh),a		;5bdc   ; 0xBD3B cuadros del paso del fundido
	ld b,00fh		;5bdf   ; los 15 colores de 0xBDB0: rojo, azul y verde - 1 sin bajar de 0
	ld hl,0bdb0h		;5be1   ; 0xBDB0 paleta en RAM (16 x 2)
L_5BE4:
	ld a,(hl)			;5be4   ; azul (nibble bajo) - 1 sin bajar de 0
	and 00fh		;5be5
	ld c,a			;5be7
	jr z,L_5BEC		;5be8
	dec a			;5bea
	ld c,a			;5beb
L_5BEC:
	ld a,(hl)			;5bec
	and 0f0h		;5bed
	jr z,L_5BF3		;5bef
	sub 010h		;5bf1
L_5BF3:
	add a,c			;5bf3   ; rojo y azul de vuelta
	ld (hl),a			;5bf4
	inc hl			;5bf5
	ld a,(hl)			;5bf6   ; el verde
	and 00fh		;5bf7
	jr z,L_5BFD		;5bf9
	dec a			;5bfb   ; - 1 sin bajar de 0
	ld (hl),a			;5bfc
L_5BFD:
	inc hl			;5bfd
	djnz L_5BE4		;5bfe
	call manda_paleta		;5c00   ; manda_paleta: Los 16 colores de 0xBDB0 al VDP
	ld a,(0bd3ah)		;5c03   ; al octavo paso se acaba (0xBD39 = 0)
	inc a			;5c06
	ld (0bd3ah),a		;5c07   ; 0xBD3A pasos del fundido
	cp 008h		;5c0a
	ret c			;5c0c
	xor a			;5c0d
	ld (0bd3ah),a		;5c0e   ; 0xBD3A pasos del fundido
	ld (0bd39h),a		;5c11   ; 0xBD39 fundido de la paleta (1 apaga, 2/3 enciende)
	ret			;5c14

; ----------------------------------------------------------------------
; DATOS resto_5c15: `inc hl` y `jr 0x5BFC` detras de un ret: nadie llega (ni
;   salto ni puntero); un resto
;   0x5c15..0x5c18  (3 bytes)
DATA_resto_5c15:
	defb 023h,018h,0e5h	; 5c15

; ======================================================================
; CODIGO 0x5c18..0x5cb0  (152 bytes)
; ======================================================================


encender:		; Sube la paleta un punto cada 8 cuadros hacia la de destino (0xBD3D) [b00:5CCB]
	ld a,(0bd39h)		;5c18   ; 0xBD39 fundido de la paleta (1 apaga, 2/3 enciende)
	cp 003h		;5c1b
	jr z,L_5C26		;5c1d
	cp 002h		;5c1f
	ret nz			;5c21
	ld b,008h		;5c22
	jr L_5C28		;5c24
L_5C26:
	ld b,008h		;5c26
L_5C28:
	ld a,(0bd3bh)		;5c28   ; 0xBD3B cuadros del paso del fundido
	inc a			;5c2b
	ld (0bd3bh),a		;5c2c   ; 0xBD3B cuadros del paso del fundido
	cp b			;5c2f
	ret c			;5c30
	xor a			;5c31
	ld (0bd3bh),a		;5c32   ; 0xBD3B cuadros del paso del fundido
	ld hl,(0bd3dh)		;5c35   ; 0xBD3D paleta de destino (puntero)
	ld b,010h		;5c38
	ld de,0bdb0h		;5c3a   ; 0xBDB0 paleta en RAM (16 x 2)
L_5C3D:
	push bc			;5c3d
	ld a,(0bc00h)		;5c3e   ; 0xBC00 partida de verdad (1) o demo (0)
	and a			;5c41
	jr z,L_5C44		;5c42
L_5C44:
	ld a,(0bd3ch)		;5c44   ; 0xBD3C: un juego de colores que no se tocan (0x5CB0) mientras se enciende
	and a			;5c47
	jr z,L_5C69		;5c48
	push hl			;5c4a
	push de			;5c4b
	ld hl,05cb0h		;5c4c
	add a,a			;5c4f   ; x2: palabras
	add a,l			;5c50   ; HL + A
	jr nc,L_5C54		;5c51
	inc h			;5c53
L_5C54:
	ld l,a			;5c54
	ld e,(hl)			;5c55   ; el puntero a la lista de colores quietos
	inc hl			;5c56
	ld d,(hl)			;5c57
	ex de,hl			;5c58
	ld c,(hl)			;5c59   ; cuantos
	inc hl			;5c5a
	ld a,b			;5c5b   ; el numero de este color (16 - B)
	neg		;5c5c
	and 00fh		;5c5e
L_5C60:
	cp (hl)			;5c60   ; esta en la lista?
	jr z,color_quieto		;5c61
	inc hl			;5c63
	dec c			;5c64
	jr nz,L_5C60		;5c65   ; el siguiente de la lista
	pop de			;5c67
	pop hl			;5c68
L_5C69:
	ld a,(hl)			;5c69   ; rojo y azul + 1 hasta el de destino
	and 0f0h		;5c6a
	ld c,a			;5c6c
	ld a,(de)			;5c6d
	and 0f0h		;5c6e
	ld b,a			;5c70
	cp c			;5c71
	jr z,L_5C77		;5c72
	add a,010h		;5c74
	ld b,a			;5c76
L_5C77:
	ld a,(hl)			;5c77   ; azul del color actual
	and 00fh		;5c78
	ld c,a			;5c7a
	ld a,(de)			;5c7b   ; y del de destino
	and 00fh		;5c7c
	cp c			;5c7e
	jr z,L_5C82		;5c7f
	inc a			;5c81   ; si no ha llegado, + 1
L_5C82:
	add a,b			;5c82
	ld (de),a			;5c83
	inc de			;5c84
	inc hl			;5c85
	ld c,(hl)			;5c86   ; verde + 1
	ld a,(de)			;5c87
	cp c			;5c88
	jr z,L_5C8D		;5c89
	inc a			;5c8b
	ld (de),a			;5c8c
L_5C8D:
	inc de			;5c8d
	inc hl			;5c8e
	pop bc			;5c8f
	djnz L_5C3D		;5c90
	call manda_paleta		;5c92   ; al VDP; al octavo paso se acaba, tambien 0xBD3C
	ld a,(0bd3ah)		;5c95   ; 0xBD3A pasos del fundido
	inc a			;5c98
	ld (0bd3ah),a		;5c99   ; 0xBD3A pasos del fundido
	cp 008h		;5c9c
	ret c			;5c9e
	xor a			;5c9f
	ld (0bd3ah),a		;5ca0   ; 0xBD3A pasos del fundido
	ld (0bd39h),a		;5ca3   ; 0xBD39 fundido de la paleta (1 apaga, 2/3 enciende)
	ld (0bd3ch),a		;5ca6   ; 0xBD3C colores que no se encienden
	ret			;5ca9
color_quieto:		; Ese color no se toca: siguiente [b00:5D5D, la rutina cambia en el disco]
	pop de			;5caa
	pop hl			;5cab
	inc de			;5cac
	inc hl			;5cad
	jr L_5C8D		;5cae

; ----------------------------------------------------------------------
; DATOS colores_quietos: Los juegos de colores que no se encienden: punteros
;   (w) y listas (cuantos, colores), L_5C44 [b00:5D63]
;   0x5cb0..0x5cc3  (19 bytes)
DATA_colores_quietos:
	defb 0b8h,05ch,0b8h,05ch,0c1h,05ch,0c1h,05ch,008h,001h,002h,005h,006h,007h,008h,00eh	; 5cb0  .\.\.\.\........
	defb 00fh,001h,001h	; 5cc0

; ======================================================================
; CODIGO 0x5cc3..0x5d33  (112 bytes)
; ======================================================================


borra_puntuacion:		; 0xBD00-0xBD0B a cero [b00:5D76]
	ld hl,0bd00h		;5cc3   ; 0xBD00 puntuacion en cifras (8)
	ld b,00ch		;5cc6
L_5CC8:
	ld (hl),000h		;5cc8
	inc hl			;5cca
	djnz L_5CC8		;5ccb
	ret			;5ccd
pon_r6:		; R#6 (patrones de sprites) = A [b00:5D81]
	di			;5cce
	ld b,a			;5ccf
	ld a,(00007h)		;5cd0   ; 0x0007 puerto del VDP de la BIOS
	ld c,a			;5cd3
	inc c			;5cd4
	out (c),b		;5cd5
	ld a,086h		;5cd7
	out (c),a		;5cd9
	ei			;5cdb
	ret			;5cdc
rellena_vram:		; Rellena BC bytes de la VRAM desde HL (17 bits: H y L con R#14) con A
	di			;5cdd   ; sin interrupciones
	push bc			;5cde
	push af			;5cdf
	ld a,(00007h)		;5ce0   ; C = el puerto de control
	inc a			;5ce3   ; +1: el de control
	ld c,a			;5ce4   ; en C
	ld a,h			;5ce5   ; bits 14-15 de la direccion en R#14
	and 0c0h		;5ce6   ; bits 14-15 de la direccion
	rlca			;5ce8
	rlca			;5ce9
	out (c),a		;5cea
	ld a,08eh		;5cec
	out (c),a		;5cee
	ld a,l			;5cf0
	out (c),a		;5cf1
	ld a,h			;5cf3
	and 03fh		;5cf4
	or 040h		;5cf6
	out (c),a		;5cf8
	dec c			;5cfa
	ld h,c			;5cfb
	pop af			;5cfc
	ld l,a			;5cfd
	pop bc			;5cfe
rellena_vram_bucle:		; Un byte al puerto 0x98, BC veces
	push bc			;5cff   ; guarda BC
	ld c,h			;5d00
	out (c),l		;5d01   ; un byte al puerto 0x98
	ld h,c			;5d03
	pop bc			;5d04
	dec bc			;5d05   ; BC veces
	ld a,c			;5d06
	or b			;5d07
	jr nz,rellena_vram_bucle		;5d08
	ei			;5d0a
	ret			;5d0b
copia_a_vram:		; BC bytes de HL a la VRAM DE (direccion de 17 bits: R#14 con los bits altos) [b00:5DA3, la rutina cambia en el disco]
	push bc			;5d0c
vram_escribir:		; Pone la direccion DE de la VRAM para escribir (R#14 = bits 14-15, luego los 14 de abajo con 0x40); C = 0x98 [b00:5DB1, la rutina cambia en el disco]
	ld a,(00007h)		;5d0d   ; 0x0007 puerto del VDP de la BIOS
	inc a			;5d10   ; +1: el de control
	ld c,a			;5d11   ; en C
	ld a,d			;5d12
	and 0c0h		;5d13
	rlca			;5d15
	rlca			;5d16
	di			;5d17
	out (c),a		;5d18
	ld a,08eh		;5d1a
	out (c),a		;5d1c
	ld a,e			;5d1e
	out (c),a		;5d1f
	ld a,d			;5d21
	and 03fh		;5d22
	or 040h		;5d24
	out (c),a		;5d26
	dec c			;5d28
	pop de			;5d29
L_5D2A:
	outi		;5d2a
	dec de			;5d2c   ; DE veces
	ld a,d			;5d2d
	or e			;5d2e
	jr nz,L_5D2A		;5d2f
	ei			;5d31
	ret			;5d32

; ----------------------------------------------------------------------
; DATOS dibujos_bolas: Cuatro dibujos de sprite de 16 x 16 (32 bytes cada
;   uno): las bolas, a VRAM 0xF300 (b0:5279) [b00:5DF4]
;   0x5d33..0x5db3  (128 bytes)
DATA_dibujos_bolas:
	defb 000h,001h,003h,007h,00fh,01fh,03fh,03fh,07fh,07fh,07fh,03dh,001h,003h,007h,000h	; 5d33  ......??...=....
	defb 000h,000h,080h,0c0h,0e0h,0f0h,0f8h,0f8h,0fch,0fch,0fch,078h,000h,080h,0c0h,000h	; 5d43  ...........x....
	defb 000h,000h,03ch,07eh,07fh,07fh,07fh,03fh,03fh,01fh,00fh,007h,003h,001h,000h,000h	; 5d53  ..<~...??.......
	defb 000h,000h,078h,0fch,0fch,0fch,0fch,0f8h,0f8h,0f0h,0e0h,0c0h,080h,000h,000h,000h	; 5d63  ..x.............
	defb 000h,007h,00fh,00fh,00fh,007h,03fh,07fh,07fh,07fh,07fh,03dh,001h,003h,007h,000h	; 5d73  ......?....=....
	defb 000h,0c0h,0e0h,0e0h,0e0h,0c0h,0f8h,0fch,0fch,0fch,0fch,078h,000h,080h,0c0h,000h	; 5d83  ...........x....
	defb 000h,001h,003h,007h,00fh,01fh,03fh,07fh,07fh,03fh,01fh,00fh,007h,003h,001h,000h	; 5d93  ......?..?......
	defb 000h,000h,080h,0c0h,0e0h,0f0h,0f8h,0fch,0fch,0f8h,0f0h,0e0h,0c0h,080h,000h,000h	; 5da3  ................

; ======================================================================
; CODIGO 0x5db3..0x5f2b  (376 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== La demo =====
; ----------------------------------------------------------------------
elige_demo:		; En la demo: 0xBC05 = 1 y la siguiente de las cuatro (0xBC04): fase, modo y pulsaciones de 0x4407 [b00:5E74, la rutina cambia en el disco]
	ld a,(0bc00h)		;5db3   ; 0xBC00 partida de verdad (1) o demo (0)
	and a			;5db6
	ret nz			;5db7
	inc a			;5db8
	ld (0bc05h),a		;5db9   ; 0xBC05 la demo esta en marcha
	ld a,(0bc04h)		;5dbc   ; 0xBC04 la demo que toca (0-3)
	ld b,a			;5dbf
	inc a			;5dc0
	and 003h		;5dc1
	ld (0bc04h),a		;5dc3   ; 0xBC04 la demo que toca (0-3)
	ld a,b			;5dc6
	ld hl,04407h		;5dc7
	add a,l			;5dca   ; HL + A
	jr nc,L_5DCE		;5dcb
	inc h			;5dcd   ; acarreo
L_5DCE:
	ld l,a			;5dce
	ld a,(hl)			;5dcf
	ld (0bc10h),a		;5dd0   ; 0xBC10 fase (0-0x33)
	xor a			;5dd3
	ld (0bc09h),a		;5dd4   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	ld hl,07e00h		;5dd7
	ld (0bc07h),hl		;5dda
	ld a,b			;5ddd
	add a,03ch		;5dde
	ld e,a			;5de0
	ld d,000h		;5de1
	ld b,001h		;5de3
	call 08113h		;5de5
	ld hl,09c00h		;5de8
	ld de,07e00h		;5deb
	ld bc,00200h		;5dee
	ldir		;5df1
	ret			;5df3
tanda_de_musica:		; La tanda de musica de la fase (0x4B98 -> 0xBC12); 0xFF = fase especial: la de antes y 0xBD34 = 1 [b00:5F61, la rutina cambia en el disco]
	xor a			;5df4
	ld (0bd34h),a		;5df5   ; 0xBD34 fase especial
	ld a,(0bc10h)		;5df8   ; 0xBC10 fase (0-0x33)
	ld hl,04b98h		;5dfb
	add a,l			;5dfe   ; HL + A
	jr nc,L_5E02		;5dff
	inc h			;5e01   ; acarreo
L_5E02:
	ld l,a			;5e02
	ld a,(hl)			;5e03
	ld (0bc12h),a		;5e04   ; 0xBC12 tanda de musica de la fase
	cp 0ffh		;5e07
	jr nz,L_5E14		;5e09
	dec hl			;5e0b
	ld a,(hl)			;5e0c
	ld (0bc12h),a		;5e0d   ; 0xBC12 tanda de musica de la fase
	inc a			;5e10
	ld (0bd34h),a		;5e11   ; 0xBD34 fase especial
L_5E14:
	ld a,(0bd34h)		;5e14   ; 0xBD34 = 6 o 0: 0xBD35 (el turno) a 0
	and a			;5e17
	ret nz			;5e18
	ld (0bd35h),a		;5e19   ; 0xBD35 turno en la fase especial
	ret			;5e1c
L_5E1D:
	ld a,(0bd50h)		;5e1d
	and a			;5e20   ; Cy = 0
	ret			;5e21
disk_load:		; DISK LOAD: el letrero de meter el disco de partida, espera el boton, lee (b:8213) y, si vale, el de cargada; si no, el de error
	call borra_vram		;5e22
	call 00044h		;5e25   ; BIOS ENASCR - Displays the screen
	ld hl,00148h		;5e28
	ld de,05f2bh		;5e2b
	call L_4FB4		;5e2e   ; los dos letreros (b:5F2B)
	inc de			;5e31
	ld hl,00188h		;5e32
	call L_4FB4		;5e35
	xor a			;5e38
	ld (0bd50h),a		;5e39
disk_load_espera:		; Espera el boton A y lee el disco de partida (b:8213); Cy = 0 si no vale
	ld a,(0bd50h)		;5e3c   ; el boton A (0xBD50)
	and a			;5e3f
	jr z,disk_load_espera		;5e40
	call 08213h		;5e42   ; lee la partida del disco
	jr nc,disk_error		;5e45
	call borra_vram		;5e47   ; cargada: los tres letreros
	ld hl,00148h		;5e4a   ; los letreros de partida cargada (b:5F53, 5F5C, 5F69)
	ld de,05f53h		;5e4d
	call L_4FB4		;5e50
	ld hl,0018ah		;5e53
	ld de,05f5ch		;5e56
	call L_4FB4		;5e59
	ld hl,001cah		;5e5c
	ld de,05f69h		;5e5f
	call L_4FB4		;5e62
	xor a			;5e65
	ld (0bd50h),a		;5e66
	ld (0bd52h),a		;5e69
disk_load_confirma:		; Boton A: otra vez al principio; boton B: sale con la partida (Cy = 1)
	ld a,(0bd50h)		;5e6c   ; boton A: volver a empezar
	and a			;5e6f
	jr nz,disk_load_otra		;5e70
	ld a,(0bd52h)		;5e72   ; boton B: con la partida
	and a			;5e75
	jr z,disk_load_confirma		;5e76
	xor a			;5e78
	ld (0bd52h),a		;5e79
	call disk_error		;5e7c
	scf			;5e7f   ; Cy = 1
	ret			;5e80
disk_load_otra:		; Borra y vuelve a empezar
	call borra_vram		;5e81
	jr disk_load		;5e84
disk_error:		; El letrero de error (b:5F73) y espera el boton
	call borra_vram		;5e86   ; los dos letreros de error
	ld hl,00148h		;5e89
	ld de,05f73h		;5e8c
	call L_4FB4		;5e8f
	inc de			;5e92
	ld hl,00188h		;5e93
	call L_4FB4		;5e96
	xor a			;5e99
	ld (0bd50h),a		;5e9a
disk_error_espera:		; Espera el boton y prueba a guardar otra vez (b:824B)
	ld a,(0bd50h)		;5e9d   ; espera el boton A
	and a			;5ea0
	jr z,disk_error_espera		;5ea1
	call borra_vram		;5ea3
	call 0824bh		;5ea6   ; prueba otra vez (b:824B)
	ret nc			;5ea9
	jr disk_error		;5eaa
disk_save:		; DISK SAVE: el letrero de meter el disco de partida (b:5F2B) y espera el boton
	ld hl,00148h		;5eac   ; los dos letreros de meter el disco
	ld de,05f2bh		;5eaf
	call L_4FB4		;5eb2
	inc de			;5eb5
	ld hl,00188h		;5eb6
	call L_4FB4		;5eb9
	xor a			;5ebc
	ld (0bd50h),a		;5ebd
disk_save_espera:		; Boton A: escribe la partida (b:81B2); si no puede, error; si puede, el letrero de guardada (b:5F4A)
	ld a,(0bd50h)		;5ec0   ; espera el boton A
	and a			;5ec3
	jr z,disk_save_espera		;5ec4
	call 081b2h		;5ec6   ; escribe la partida en el disco
	jr nc,disk_error		;5ec9
	call borra_vram		;5ecb   ; guardada: los letreros
	ld hl,00148h		;5ece
	ld de,05f4ah		;5ed1
	call L_4FB4		;5ed4
	ld hl,00188h		;5ed7
	ld de,05f5ch		;5eda
	call L_4FB4		;5edd
	ld hl,001c8h		;5ee0
	ld de,05f69h		;5ee3
	call L_4FB4		;5ee6
	xor a			;5ee9
	ld (0bd50h),a		;5eea
	ld (0bd52h),a		;5eed
disk_save_confirma:		; Boton A: otra vez; boton B: sale (Cy = 1)
	ld a,(0bd50h)		;5ef0   ; boton A: otra vez
	and a			;5ef3
	jr nz,L_5F05		;5ef4
	ld a,(0bd52h)		;5ef6   ; boton B: salir
	and a			;5ef9
	jr z,disk_save_confirma		;5efa
	xor a			;5efc
	ld (0bd52h),a		;5efd
	call disk_error		;5f00
	scf			;5f03   ; Cy = 1
	ret			;5f04
L_5F05:
	call borra_vram		;5f05
	jr disk_save		;5f08
guarda_si_s:		; Entre fase y fase: si se pulso S en los resultados (0xBC1D), silencio, pantalla en negro y DISK SAVE (b:5EAC); luego la orden de pantalla de b:71E7
	ld a,(0bc1dh)		;5f0a   ; 0xBC1D: la S de los resultados
	and a			;5f0d
	ret z			;5f0e
	call silencio		;5f0f   ; callar, apagar la paleta (0xBC02 = 1) y borrar la VRAM
	ld a,001h		;5f12
	ld (0bc02h),a		;5f14
	call borra_vram		;5f17
	call 00044h		;5f1a   ; BIOS ENASCR - Displays the screen
	call disk_save		;5f1d   ; el letrero de meter el disco de partida y grabar
	call L_71E7		;5f20
	xor a			;5f23   ; la S ya no cuenta
	ld (0bc1dh),a		;5f24
	call 00041h		;5f27   ; BIOS DISSCR - Inhibits the screen display
	ret			;5f2a

; ----------------------------------------------------------------------
; DATOS disk_letreros: Los letreros de cargar y guardar en el disco y los
;   textos que se escriben letra a letra (letras del juego, 0xFF salta de
;   linea, 0xFF 0xFF acaba)
;   0x5f2b..0x6048  (285 bytes)
DATA_disk_letreros:
	defb 064h,079h,04ah,078h,052h,078h,06fh,04ch,047h,06ch,010h,041h,069h,052h,0ffh,011h	; 5f2b  dyJxRxoLGl.AiR..
	defb 05dh,078h,04fh,06dh,06ch,010h,044h,04bh,052h,047h,04fh,078h,04ah,041h,0ffh,04dh	; 5f3b  ]xOml.DKRGOxJA.M
	defb 079h,05bh,078h,010h,043h,066h,079h,0ffh,06ah,079h,053h,078h,010h,043h,066h,079h	; 5f4b  y[x.Cfy.jySx.Cfy
	defb 0ffh,024h,022h,017h,00dh,011h,010h,062h,042h,041h,050h,053h,078h,0ffh,024h,022h	; 5f5b  .$"....bBAPSx.$"
	defb 017h,00dh,012h,010h,063h,061h,068h,0ffh,05bh,077h,06ah,047h,078h,066h,060h,052h	; 5f6b  ....cah.[wjGxf`R
	defb 078h,06fh,04ch,047h,06ch,041h,069h,052h,0ffh,011h,05dh,078h,04fh,06dh,06ch,010h	; 5f7b  xoLGlAiR..]xOml.
	defb 044h,04bh,052h,047h,04fh,078h,04ah,041h,0ffh,014h,019h,023h,01bh,05ch,04dh,079h	; 5f8b  DKRGOxJA...#.\My
	defb 05bh,078h,059h,010h,023h,046h,079h,06ch,010h,044h,04bh,052h,047h,04fh,078h,04ah	; 5f9b  [xY.#Fyl.DKRGOxJ
	defb 041h,0ffh,05bh,06dh,00ah,010h,044h,05eh,043h,05fh,04fh,041h,054h,010h,063h,051h	; 5fab  A.[m..D^C_OAT.cQ
	defb 059h,0ffh,059h,063h,047h,010h,045h,043h,068h,055h,010h,04bh,052h,04bh,05eh,041h	; 5fbb  Y.YcG.EChU.KRK^A
	defb 04fh,041h,058h,055h,0ffh,055h,047h,066h,04bh,041h,063h,051h,061h,00ah,00ah,0ffh	; 5fcb  OAXU.UGfKAcQa...
	defb 0ffh,053h,042h,053h,042h,010h,049h,049h,05eh,052h,078h,010h,046h,04fh,045h,0ffh	; 5fdb  .SBSB.II^Rx.FOE.
	defb 04bh,045h,04fh,054h,041h,010h,051h,046h,078h,059h,010h,05dh,078h,04ch,04fh,078h	; 5feb  KEOTA.QFxY.]xLOx
	defb 00ah,0ffh,063h,076h,051h,048h,068h,058h,059h,010h,060h,04ch,078h,045h,04bh,041h	; 5ffb  ..cvQHhXY.`LxEKA
	defb 04eh,078h,0ffh,0ffh,05bh,06eh,05bh,06eh,05bh,06eh,00ah,010h,053h,078h,042h,04bh	; 600b  Nx..[n[n[n..SxBK
	defb 078h,073h,00bh,0ffh,060h,04ch,078h,045h,04bh,041h,04fh,078h,06ah,042h,010h,051h	; 601b  xs..`LxEKAOxjB.Q
	defb 051h,078h,048h,068h,045h,0ffh,063h,061h,068h,045h,010h,045h,06dh,045h,078h,043h	; 602b  QxHhE.cahE.EmExC
	defb 065h,0ffh,001h,000h,045h,04eh,078h,043h,068h,04eh,078h,0ffh,0ffh	; 603b  e...ENxChNx..

; ======================================================================
; CODIGO 0x6048..0x6161  (281 bytes)
; ======================================================================


final_imagen:		; El final con MSX2+ (0xBC0A): la imagen de 0x3D0 (0x440 en la segunda vuelta, 0xBC13) con la musica 5 hasta que acaba
	ld a,(0bc0ah)		;6048
	and a			;604b
	ret z			;604c
	ld (0bc1fh),a		;604d
	call 00041h		;6050   ; BIOS DISSCR - Inhibits the screen display
	call silencio		;6053
	ld de,003d0h		;6056
	ld a,(0bc13h)		;6059   ; 0xBC13 segunda vuelta
	and a			;605c
	jr z,L_6062		;605d
	ld de,00440h		;605f
L_6062:
	call pinta_imagen		;6062
	ld a,005h		;6065
	call pide_musica		;6067
L_606A:
	ld a,(0bdd2h)		;606a   ; 0xBDD2 musica pedida
	ld b,a			;606d
	ld a,(0bdd3h)		;606e   ; 0xBDD3 musica sonando
	or b			;6071
	jr nz,L_606A		;6072
	call 082a2h		;6074   ; vuelve_a_screen5: Despues de una imagen (juego_8000)
	call L_50A9		;6077
	ret			;607a
introduccion:		; La introduccion con MSX2+ (0xBC0A): las imagenes de los sectores 0x210, 0x280, 0x2F0 y 0x360, cada una hasta que acaba su tiempo o se pulsa (b:60C8: Cy)
	ld a,(0bc0ah)		;607b   ; solo con MSX2+
	and a			;607e
	ret z			;607f
	ld (0bc1fh),a		;6080
	call 00041h		;6083   ; BIOS DISSCR - Inhibits the screen display
	call silencio		;6086   ; silencio
	ld de,00210h		;6089   ; la primera imagen
	call pinta_imagen		;608c
	ld a,001h		;608f
	call L_60C8		;6091   ; su espera (1): Cy si se pulsa y se acaba la introduccion
	jr c,L_60BB		;6094
	ld de,00280h		;6096
	call pinta_imagen		;6099
	ld a,002h		;609c
	call L_60C8		;609e
	jr c,L_60BB		;60a1
	ld de,002f0h		;60a3
	call pinta_imagen		;60a6
	ld a,003h		;60a9
	call L_60C8		;60ab
	jr c,L_60BB		;60ae
	ld de,00360h		;60b0
	call pinta_imagen		;60b3
	ld a,004h		;60b6
	call L_60C8		;60b8
L_60BB:
	call 082a2h		;60bb   ; vuelve_a_screen5: Despues de una imagen (juego_8000)
	ret			;60be
pinta_imagen:		; La imagen de DE (b:809F), b:71E7 y ENASCR
	call 0809fh		;60bf   ; imagen: Una imagen de SCREEN 12 desde el sector DE (juego_8000)
	call L_71E7		;60c2
	jp 00044h		;60c5   ; BIOS ENASCR - Displays the screen
L_60C8:
	ld c,a			;60c8
	ld b,002h		;60c9
L_60CB:
	ld a,c			;60cb
	push bc			;60cc
	call pide_musica		;60cd
L_60D0:
	ld a,(0bdd2h)		;60d0   ; 0xBDD2 musica pedida
	ld b,a			;60d3
	ld a,(0bdd3h)		;60d4   ; 0xBDD3 musica sonando
	or b			;60d7
	jr z,L_60E9		;60d8
	ld a,(0bd50h)		;60da
	and a			;60dd
	jr z,L_60D0		;60de
	pop bc			;60e0
	call 00041h		;60e1   ; BIOS DISSCR - Inhibits the screen display
	call silencio		;60e4
	scf			;60e7   ; Cy = 1
	ret			;60e8
L_60E9:
	pop bc			;60e9
	djnz L_60CB		;60ea
	call 00041h		;60ec   ; BIOS DISSCR - Inhibits the screen display
	call silencio		;60ef
	and a			;60f2   ; Cy = 0
	ret			;60f3
L_60F4:
	xor a			;60f4
	ld (0f3eah),a		;60f5   ; 0xF3EA BAKCLR
	ld (0f3dbh),a		;60f8
	ld a,00fh		;60fb
	ld (0f3e9h),a		;60fd   ; 0xF3E9 FORCLR
	ld (0f3ebh),a		;6100   ; 0xF3EB BDRCLR
	call 00062h		;6103   ; BIOS CHGCLR - Changes the screen colors
	xor a			;6106
	call pon_paleta		;6107
	ld a,(0ffe7h)		;610a   ; 0xFFE7 RG8SAV
	set 5,a		;610d
	ld (0ffe7h),a		;610f   ; 0xFFE7 RG8SAV
	ld b,a			;6112
	ld c,008h		;6113
	call 00047h		;6115   ; BIOS WRTVDP - Writes data in the VDP-register
	call 00041h		;6118   ; BIOS DISSCR - Inhibits the screen display
	ld hl,00000h		;611b
	ld bc,08000h		;611e
	xor a			;6121
	call 0016bh		;6122   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	ld hl,08000h		;6125
	ld bc,08000h		;6128
	ld a,0ffh		;612b
	call 0016bh		;612d   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	call 00041h		;6130   ; BIOS DISSCR - Inhibits the screen display
	ld a,01eh		;6133
	call pon_r6		;6135
	di			;6138
	ld a,0f7h		;6139
	out (c),a		;613b
	ld a,085h		;613d
	out (c),a		;613f
	ld a,001h		;6141
	out (c),a		;6143
	ld a,08bh		;6145
	out (c),a		;6147
	ld a,(00007h)		;6149   ; el puerto de datos del VDP (BIOS)
	inc a			;614c   ; +1: el de control
	ld c,a			;614d   ; en C
	ld a,(0f3e0h)		;614e   ; 0xF3E0 RG1SAV
	set 1,a		;6151
	ld (0f3e0h),a		;6153   ; 0xF3E0 RG1SAV
	out (c),a		;6156
	ld a,081h		;6158
	out (c),a		;615a
	xor a			;615c
	ld (0bc1fh),a		;615d
	ret			;6160

; ----------------------------------------------------------------------
; DATOS sin_lectores_6161: 159 bytes delante de jugador (0x6200), en grupos de
;   cuatro iguales: ni puntero ni lectura medida
;   0x6161..0x6200  (159 bytes)
DATA_sin_lectores_6161:
	defb 000h,000h,000h,000h,000h,000h,000h,005h,005h,005h,004h,000h,000h,000h,000h,000h	; 6161  ................
	defb 000h,000h,000h,000h,000h,080h,000h,041h,041h,041h,043h,000h,000h,000h,000h,000h	; 6171  .......AAAC.....
	defb 000h,000h,000h,080h,0a0h,080h,080h,014h,014h,014h,014h,000h,000h,000h,000h,000h	; 6181  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6191  ................
	defb 000h,000h,000h,020h,020h,020h,020h,011h,011h,011h,011h,000h,000h,000h,000h,000h	; 61a1  ...    .........
	defb 000h,000h,000h,020h,020h,020h,020h,001h,001h,001h,000h,000h,000h,000h,000h,000h	; 61b1  ...    .........
	defb 000h,000h,000h,080h,080h,080h,080h,001h,081h,001h,001h,000h,000h,000h,000h,000h	; 61c1  ................
	defb 000h,000h,000h,080h,080h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 61d1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,002h,002h,002h,002h,000h,000h,000h,000h,000h	; 61e1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,019h,019h,019h,01bh,000h,000h,000h,000h	; 61f1  ...............

; ======================================================================
; CODIGO 0x6200..0x6378  (376 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== El jugador =====
; ----------------------------------------------------------------------
jugador:		; Un cuadro del jugador IX: palanca, salto, choques con el tablero, postura y sprites [b02:8440]
	ld a,(0bd6bh)		;6200   ; nada si se acaba la vida o el tiempo
	and a			;6203   ; Cy = 0
	ret nz			;6204
	ld a,(0bd34h)		;6205   ; fase especial (salvo la 6): solo se mueve el jugador del turno (0xBD35 = +0x1F)
	and a			;6208
	jr z,L_6217		;6209
	cp 006h		;620b
	jr z,L_6217		;620d
	ld a,(0bd35h)		;620f   ; 0xBD35 turno en la fase especial
	ld b,(ix+01fh)		;6212   ; +0x1F es el jugador 2
	cp b			;6215
	ret nz			;6216
L_6217:
	call tiros		;6217   ; 0x680E y 0x67BF antes de mover
	call encima_del_otro		;621a   ; encima_del_otro: En 2P
	ld a,(ix+01ah)		;621d   ; ocupado con una accion (+0x1A): sin palanca
	and a			;6220
	jp nz,postura_0		;6221   ; postura_0: Postura 0
	ld (ix+00fh),000h		;6224   ; +0x0F agachado
	ld a,(0bd68h)		;6228   ; la palanca: 1 arriba, 2-4 derecha, 5 abajo, 6-8 izquierda
	and a			;622b
	jr z,sin_palanca		;622c
	cp 001h		;622e
	jr z,quieto		;6230
	cp 002h		;6232
	jr z,derecha		;6234
	cp 003h		;6236
	jr z,derecha		;6238
	cp 004h		;623a
	jr z,derecha		;623c
	cp 005h		;623e
	jr z,abajo		;6240
	cp 006h		;6242
	jp z,izquierda		;6244   ; izquierda: A la izquierda
	cp 007h		;6247
	jp z,izquierda		;6249   ; izquierda: A la izquierda
	cp 008h		;624c
	jp z,izquierda		;624e   ; izquierda: A la izquierda
sin_palanca:		; Sin palanca: si iba saltando a un lado (+8 = 1 o 2) sigue hacia alli [b02:8491]
	ld a,(ix+008h)		;6251   ; +0x08 salto/caida (0 nada, 1 sube, 2 baja)
	and a			;6254
	jr z,quieto		;6255
	cp 001h		;6257
	jr z,derecha		;6259
	cp 002h		;625b
	jp z,izquierda		;625d   ; izquierda: A la izquierda
quieto:		; Quieto: cuenta atras de +0x1E y postura 0 [b02:84A0]
	ld a,(ix+01eh)		;6260   ; +0x1E cuadros quieto
	and a			;6263
	jr z,L_6269		;6264
	dec (ix+01eh)		;6266   ; +0x1E cuadros quieto
L_6269:
	ld (ix+00ch),000h		;6269   ; +0x0C postura base
	jp postura_0		;626d   ; postura_0: Postura 0
abajo:		; Abajo: agacharse (+0x0F = 1, postura 9) si esta en el suelo [b02:84B0]
	ld a,(ix+008h)		;6270   ; +0x08 salto/caida (0 nada, 1 sube, 2 baja)
	cp 001h		;6273
	jr z,derecha		;6275
	cp 002h		;6277
	jp z,izquierda		;6279   ; izquierda: A la izquierda
	ld a,(ix+009h)		;627c   ; +0x09 en el aire
	and a			;627f
	jp nz,postura_0		;6280   ; postura_0: Postura 0
	ld (ix+01eh),000h		;6283   ; +0x1E cuadros quieto
	ld (ix+00fh),001h		;6287   ; +0x0F agachado
	ld (ix+00ch),009h		;628b   ; +0x0C postura base
	jp postura_0		;628f   ; postura_0: Postura 0
derecha:		; A la derecha: si no choca (0x6423) X + 1 [b02:84D2]
	ld a,(ix+008h)		;6292   ; +0x08 salto/caida (0 nada, 1 sube, 2 baja)
	cp 001h		;6295
	jr z,L_629D		;6297
	ld (ix+008h),000h		;6299   ; +0x08 salto/caida (0 nada, 1 sube, 2 baja)
L_629D:
	ld (ix+01eh),000h		;629d   ; +0x1E cuadros quieto
	ld (ix+00ch),000h		;62a1   ; +0x0C postura base
	ld (ix+00dh),000h		;62a5   ; +0x0D mira a la izquierda
	call choca_derecha_casillas		;62a9   ; choca_derecha_casillas: Choca a la derecha? casillas
	jp c,choca_derecha		;62ac   ; choca_derecha: Choca
	inc (ix+00bh)		;62af   ; +0x0B X
L_62B2:
	ld a,(ix+008h)		;62b2   ; la postura sale de la X (andando) o de los cuadros (en el aire)
	and a			;62b5
	jr nz,L_62CA		;62b6
	ld a,(ix+009h)		;62b8   ; +0x09 en el aire
	and a			;62bb
	jr z,L_62C4		;62bc
	ld a,(ix+00bh)		;62be   ; +0x0B X
	jp postura_x_aire		;62c1   ; postura_x_aire: En el aire
L_62C4:
	ld a,(ix+00bh)		;62c4   ; +0x0B X
	jp postura_x		;62c7   ; postura_x: Andando
L_62CA:
	ld a,(ix+00dh)		;62ca   ; +0x0D mira a la izquierda
	jp L_6301		;62cd
choca_derecha:		; Choca: se queda [b02:8510]
	ld (ix+008h),000h		;62d0   ; +0x08 salto/caida (0 nada, 1 sube, 2 baja)
	jp postura_cuadros		;62d4   ; postura_cuadros: Postura de los cuadros
izquierda:		; A la izquierda: si no choca (0x64D1) X - 1, mirando a la izquierda (+0x0D = 1) [b02:8517]
	ld a,(ix+008h)		;62d7   ; +0x08 salto/caida (0 nada, 1 sube, 2 baja)
	cp 002h		;62da
	jr z,L_62E2		;62dc
	ld (ix+008h),000h		;62de   ; +0x08 salto/caida (0 nada, 1 sube, 2 baja)
L_62E2:
	ld (ix+01eh),000h		;62e2   ; +0x1E cuadros quieto
	ld (ix+00ch),000h		;62e6   ; +0x0C postura base
	ld (ix+00dh),001h		;62ea   ; +0x0D mira a la izquierda
	call choca_izquierda_casillas		;62ee   ; choca_izquierda_casillas: Choca a la izquierda? casillas
	jp c,L_62F9		;62f1
	dec (ix+00bh)		;62f4   ; +0x0B X
	jr L_62B2		;62f7
L_62F9:
	ld (ix+008h),000h		;62f9   ; +0x08 salto/caida (0 nada, 1 sube, 2 baja)
	jp postura_cuadros		;62fd   ; postura_cuadros: Postura de los cuadros
postura_0:		; Postura 0 [b02:8540]
	xor a			;6300
L_6301:
	ld (ix+00eh),a		;6301   ; +0x0E postura
	jp postura_final		;6304   ; postura_final: Postura = base
postura_cuadros:		; Postura de los cuadros: (0xBD92 & 0x0C) / 4 [b02:8547]
	ld a,(0bd92h)		;6307   ; 0xBD92 contador de cuadros 2
	and 00ch		;630a
	jr L_6315		;630c
postura_x_aire:		; En el aire: (X & 0x0C) / 4 [b02:854E]
	and 00ch		;630e
	jr L_6315		;6310
postura_x:		; Andando: (X & 0x18) / 8 [b02:8552]
	and 018h		;6312
	rrca			;6314
L_6315:
	rrca			;6315
	rrca			;6316
postura_final:		; Postura = base (+0x0C) + paso; quieto mucho (+0x1E), la 4 [b02:8557]
	ld b,a			;6317
	ld a,(ix+01eh)		;6318   ; +0x1E cuadros quieto
	and a			;631b
	jr z,L_6322		;631c
	ld a,004h		;631e
	jr L_6326		;6320
L_6322:
	ld a,(ix+00ch)		;6322   ; +0x0C postura base
	add a,b			;6325
L_6326:
	ld (ix+00eh),a		;6326   ; +0x0E postura
	call salto		;6329   ; los cuatro pasos del cuadro: 0x655A, 0x668B, 0x66CE, 0x66CC
	call gravedad		;632c   ; gravedad: Si no salta ni se agarra ni pisa al otro
	call lanza		;632f   ; lanza: El boton A
	call nada		;6332   ; nada: `ret`
	ld hl,06378h		;6335   ; los dibujos: 0x6378 mirando a la derecha, 0x6384 a la izquierda
	ld a,(ix+00dh)		;6338   ; +0x0D mira a la izquierda
	and a			;633b
	jr z,L_6341		;633c
	ld hl,06384h		;633e
L_6341:
	ld a,(ix+00eh)		;6341   ; +0x0E postura
	add a,l			;6344   ; HL + A
	jr nc,L_6348		;6345
	inc h			;6347   ; acarreo
L_6348:
	ld l,a			;6348
	ld a,(hl)			;6349
	ld (ix+002h),a		;634a   ; dibujo de arriba y el de abajo (+4)
	add a,004h		;634d
	ld (ix+012h),a		;634f   ; +0x12 dibujo del segundo
	ld hl,06390h		;6352   ; 0x6390: el dibujo del arma y la altura de cada postura
	ld a,(ix+00eh)		;6355   ; +0x0E postura
	add a,a			;6358   ; x2: palabras
	add a,l			;6359   ; HL + A
	jr nc,L_635D		;635a
	inc h			;635c
L_635D:
	ld l,a			;635d
	ld a,(hl)			;635e
	ld (ix+014h),a		;635f   ; +0x14 altura
	inc hl			;6362
	ld b,(hl)			;6363
	ld a,(ix+00ah)		;6364   ; Y del sprite = Y de los pies - la altura
	sub b			;6367
	ld (ix+000h),a		;6368   ; +0x00 Y del sprite de arriba
	ld (ix+010h),a		;636b   ; +0x10 Y del segundo sprite
	ld a,(ix+00bh)		;636e   ; X de los dos sprites
	ld (ix+001h),a		;6371   ; +0x01 X
	ld (ix+011h),a		;6374
	ret			;6377

; ----------------------------------------------------------------------
; DATOS jugador_dibujos_der: Dibujo de cada postura mirando a la derecha (12)
;   [b02:85B8]
;   0x6378..0x6384  (12 bytes)
DATA_jugador_dibujos_der:
	defb 010h,018h,010h,018h,038h,028h,028h,030h,038h,038h,038h,030h	; 6378  ....8((08880

; ----------------------------------------------------------------------
; DATOS jugador_dibujos_izq: Mirando a la izquierda (12) [b02:85C4]
;   0x6384..0x6390  (12 bytes)
DATA_jugador_dibujos_izq:
	defb 000h,008h,000h,008h,038h,020h,020h,030h,038h,038h,038h,030h	; 6384  ....8  08880

; ----------------------------------------------------------------------
; DATOS jugador_alturas: Por postura: dibujo del arma y altura del sprite (2
;   bytes) [b02:85D0]
;   0x6390..0x63ac  (28 bytes)
DATA_jugador_alturas:
	defb 0f4h,010h,0f4h,010h,0f4h,010h,0f4h,010h,0f4h,010h,0f4h,010h,0f4h,010h,0f4h,010h	; 6390  ................
	defb 0f4h,010h,0f4h,010h,0f4h,010h,0f4h,010h,0f4h,010h,0f4h,010h	; 63a0  ............

; ======================================================================
; CODIGO 0x63ac..0x651a  (366 bytes)
; ======================================================================


sube_un_punto:		; Sube el jugador un punto (salto): si choca arriba (0x6408) no; cerca de arriba, sube la pantalla [b02:85EC]
	call choca_arriba		;63ac   ; choca_arriba: Choca arriba? las casillas encima de la cabeza
	ret c			;63af
	ld a,(ix+00ah)		;63b0   ; por debajo de la Y 0x6F o arriba del todo del tablero (0xBC4F): el jugador sube, no la pantalla
	cp 06fh		;63b3
	jr nc,sube_jugador		;63b5
	ld a,(0bc4fh)		;63b7   ; 0xBC4F fila de arriba del todo del tablero
	ld b,a			;63ba
	ld a,(0bc7bh)		;63bb   ; 0xBC7B scroll: fila de casillas de arriba
	cp b			;63be
	jr z,sube_jugador		;63bf
	ld a,(0bc09h)		;63c1   ; en 2P la pantalla solo sube si este jugador es el de mas arriba; el otro baja con ella
	and a			;63c4
	jr z,sube_pantalla_por_jugador		;63c5
	ld a,(ix+01fh)		;63c7   ; +0x1F es el jugador 2
	ld c,a			;63ca
	and a			;63cb
	jr z,L_63D4		;63cc
	ld iy,0dc00h		;63ce   ; 0xDC00 objetos-sprite (32 x 16 bytes)
	jr L_63D8		;63d2
L_63D4:
	ld iy,0dc20h		;63d4   ; 0xDC20 jugador 2
L_63D8:
	ld a,(ix+00ah)		;63d8   ; +0x0A Y de los pies
	ld b,(iy+00ah)		;63db   ; +0x0A Y
	sub b			;63de
	jr z,L_63E5		;63df
	jr nc,L_63F0		;63e1
	jr sube_jugador		;63e3
L_63E5:
	ld a,c			;63e5
	and a			;63e6
	jr z,L_63F0		;63e7
	ld a,(iy+006h)		;63e9   ; +0x06 cuadros
	and a			;63ec
	ret nz			;63ed
	jr sube_jugador		;63ee
L_63F0:
	inc (iy+00ah)		;63f0   ; +0x0A Y
sube_pantalla_por_jugador:		; La pantalla sube una linea (0x4C1A) con 0xBC41 = 0 [b02:8633]
	ld a,000h		;63f3
	ld (0bc41h),a		;63f5   ; 0xBC41 la pantalla ha subido (0) o bajado (1)
	call sube_pantalla		;63f8   ; sube_pantalla: Sube todo una linea
	xor a			;63fb
	ret			;63fc
sube_jugador:		; El jugador sube un punto (no por encima de la Y 0x20) [b02:863D]
	ld a,(ix+00ah)		;63fd   ; +0x0A Y de los pies
	cp 020h		;6400
	ret c			;6402
	dec (ix+00ah)		;6403   ; +0x0A Y de los pies
	xor a			;6406
	ret			;6407
choca_arriba:		; Choca arriba? las casillas encima de la cabeza (Y + altura - 1, X + 3 y X + 12); Cy si es pared [b02:8648]
	ld b,(ix+014h)		;6408   ; +0x14 altura
	dec b			;640b
	ld c,003h		;640c
	call casilla_en		;640e   ; casilla_en: Casilla del mapa en
	ld (ix+015h),a		;6411   ; +0x15 casilla tocada 1
	ld b,(ix+014h)		;6414   ; +0x14 altura
	dec b			;6417
	ld c,00ch		;6418
	call casilla_en		;641a   ; casilla_en: Casilla del mapa en
	ld (ix+016h),a		;641d   ; +0x16 casilla tocada 2
	jp pared_en_15_16		;6420   ; pared_en_15_16: Cy si +0x15 o +0x16 son casillas de pared
choca_derecha_casillas:		; Choca a la derecha? casillas (Y, X + 13) y (Y + altura, X + 13); Cy si es pared [b02:8663]
	ld bc,0000dh		;6423
	call casilla_en		;6426   ; casilla_en: Casilla del mapa en
	ld (ix+016h),a		;6429   ; +0x16 casilla tocada 2
	cp 050h		;642c   ; pared? (las casillas de 0x50 en adelante)
	jp nc,L_64F9		;642e
	ld b,(ix+014h)		;6431   ; +0x14 altura
	ld c,00dh		;6434
	call casilla_en		;6436   ; casilla_en: Casilla del mapa en
	ld (ix+015h),a		;6439   ; +0x15 casilla tocada 1
	jp pared_en_15_16		;643c   ; pared_en_15_16: Cy si +0x15 o +0x16 son casillas de pared
baja_un_punto:		; Baja el jugador un punto (caida): si hay suelo (0x64B6), deja de caer [b02:867F]
	call hay_suelo		;643f   ; hay_suelo: Hay suelo? las casillas bajo los pies
	jr nc,L_6449		;6442
	ld (ix+008h),000h		;6444   ; +0x08 salto/caida (0 nada, 1 sube, 2 baja)
	ret			;6448
L_6449:
	ld a,(ix+00ah)		;6449   ; cerca de abajo (Y 0x9F) y con tablero por debajo, baja la pantalla
	cp 09fh		;644c
	jr c,baja_jugador		;644e
	ld a,(0bc7bh)		;6450   ; 0xBC7B scroll: fila de casillas de arriba
	and a			;6453
	jr z,abajo_del_todo		;6454
baja_pantalla_por_jugador:		; En 2P solo si es el de mas abajo; el otro sube con ella [b02:8696]
	ld a,(0bc09h)		;6456   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	and a			;6459
	jr z,L_6486		;645a
	ld a,(ix+01fh)		;645c   ; +0x1F es el jugador 2
	ld c,a			;645f
	and a			;6460
	jr z,L_6469		;6461
	ld iy,0dc00h		;6463   ; 0xDC00 objetos-sprite (32 x 16 bytes)
	jr L_646D		;6467
L_6469:
	ld iy,0dc20h		;6469   ; 0xDC20 jugador 2
L_646D:
	ld a,(ix+00ah)		;646d   ; +0x0A Y de los pies
	ld b,(iy+00ah)		;6470   ; +0x0A Y
	cp b			;6473
	jr c,L_6483		;6474
	jr z,L_647A		;6476
	jr baja_jugador		;6478
L_647A:
	ld a,c			;647a
	and a			;647b
	jr z,L_6483		;647c
	ld a,(iy+009h)		;647e   ; +0x09 vida (copia)
	and a			;6481
	ret nz			;6482
L_6483:
	dec (iy+00ah)		;6483   ; +0x0A Y
L_6486:
	ld a,001h		;6486   ; la pantalla baja una linea (0x4C94) con 0xBC41 = 1
	ld (0bc41h),a		;6488   ; 0xBC41 la pantalla ha subido (0) o bajado (1)
	call baja_pantalla		;648b   ; baja_pantalla: Lo contrario
	xor a			;648e
	ret			;648f
abajo_del_todo:		; Abajo del todo del tablero: baja el jugador [b02:86D0]
	ld a,(0bc43h)		;6490   ; 0xBC43 lineas de scroll dentro de la casilla
	and a			;6493
	jr nz,baja_pantalla_por_jugador		;6494
	ld a,(ix+00ah)		;6496   ; +0x0A Y de los pies
baja_jugador:		; El jugador baja un punto hasta la Y 0xDF; en 2P, pasada la 0xD8 se cae fuera (0xBD6B) [b02:86D9]
	cp 0dfh		;6499
	jr nc,no_baja		;649b
	inc (ix+00ah)		;649d   ; +0x0A Y de los pies
	ld a,(0bc09h)		;64a0   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	and a			;64a3
	jr z,L_64B2		;64a4
	ld a,(ix+00ah)		;64a6   ; +0x0A Y de los pies
	cp 0d8h		;64a9
	jr c,L_64B2		;64ab
	ld a,001h		;64ad
	ld (0bd6bh),a		;64af   ; 0xBD6B vida perdida o tiempo acabado
L_64B2:
	xor a			;64b2
	ret			;64b3
no_baja:		; Cy: no puede [b02:86F4]
	scf			;64b4   ; Cy = 1
	ret			;64b5
hay_suelo:		; Hay suelo? las casillas bajo los pies (Y + 1, X + 3 y X + 12); Cy si es pared [b02:86F6]
	ld a,(ix+00ah)		;64b6   ; +0x0A Y de los pies
	and 00fh		;64b9
	cp 00fh		;64bb
	ld bc,00103h		;64bd
	call casilla_en		;64c0   ; casilla_en: Casilla del mapa en
	ld (ix+015h),a		;64c3   ; +0x15 casilla tocada 1
	ld bc,0010ch		;64c6
	call casilla_en		;64c9   ; casilla_en: Casilla del mapa en
	ld (ix+016h),a		;64cc   ; +0x16 casilla tocada 2
	jr pared_en_15_16		;64cf
choca_izquierda_casillas:		; Choca a la izquierda? casillas (Y, X + 2) y (Y + altura, X + 2) [b02:8711]
	ld bc,00002h		;64d1
	call casilla_en		;64d4   ; casilla_en: Casilla del mapa en
	ld (ix+016h),a		;64d7   ; +0x16 casilla tocada 2
	cp 050h		;64da   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_64F9		;64dc
	ld b,(ix+014h)		;64de   ; +0x14 altura
	ld c,002h		;64e1
	call casilla_en		;64e3   ; casilla_en: Casilla del mapa en
	ld (ix+015h),a		;64e6   ; +0x15 casilla tocada 1
pared_en_15_16:		; Cy si +0x15 o +0x16 son casillas de pared (>= 0x50) [b02:8729]
	ld a,(ix+015h)		;64e9   ; +0x15 casilla tocada 1
	cp 050h		;64ec   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_64F9		;64ee
	ld a,(ix+016h)		;64f0   ; +0x16 casilla tocada 2
	cp 050h		;64f3   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_64F9		;64f5
	xor a			;64f7
	ret			;64f8
L_64F9:
	scf			;64f9   ; Cy = 1
	ret			;64fa
mapa_de_pantalla:		; HL = la fila del mapa (0xC800 hacia atras) que esta arriba de la pantalla; E = lineas de scroll dentro de la casilla [b02:873B]
	push bc			;64fb
	ld de,(0bc79h)		;64fc   ; las lineas de scroll x 4 y la parte de fila: 32 casillas por fila
	ld b,002h		;6500
	ld a,e			;6502
L_6503:
	rlca			;6503   ; x 4 con el acarreo en D
	rl d		;6504
	djnz L_6503		;6506
	and 0e0h		;6508   ; la parte de fila: x 32
	ld e,a			;650a
	ld hl,0c800h		;650b   ; 0xC800 - eso: la fila de arriba en el mapa
	sbc hl,de		;650e
	ld a,(0bc78h)		;6510   ; 0xBC78 R#23: scroll vertical
	neg		;6513   ; las lineas de scroll dentro de la casilla (0-7)
	and 007h		;6515
	ld e,a			;6517
	pop bc			;6518
	ret			;6519

; ----------------------------------------------------------------------
; DATOS ret_suelto_651a: Un `ret` suelto al que no llega nadie
;   0x651a..0x651b  (1 bytes)
DATA_ret_suelto_651a:
	defb 0c9h	; 651a

; ======================================================================
; CODIGO 0x651b..0x665b  (320 bytes)
; ======================================================================


casilla_en:		; Casilla del mapa en (Y + B, X + C) del jugador IX: A = la casilla, HL su sitio [b02:875B]
	call mapa_de_pantalla		;651b   ; mapa_de_pantalla: HL = la fila del mapa
	ld a,(ix+00ah)		;651e   ; +0x0A Y de los pies
	add a,b			;6521
	sub e			;6522
	ld b,a			;6523
	ld a,(ix+00bh)		;6524   ; +0x0B X
	add a,c			;6527
	ld c,a			;6528
	ld a,b			;6529   ; menos las 16 lineas del marcador
	sub 010h		;652a
	ld b,a			;652c
	ld a,b			;652d
	srl a		;652e   ; fila = Y / 8 (x 32 en DE)
	srl a		;6530   ; /4
	srl a		;6532   ; /8
	and a			;6534
	jr z,L_6544		;6535
	ld d,000h		;6537
	ld b,005h		;6539
L_653B:
	rlca			;653b   ; fila x 32 en DE
	rl d		;653c
	djnz L_653B		;653e
	and 0e0h		;6540
	ld e,a			;6542
	add hl,de			;6543   ; HL + fila
L_6544:
	ld a,c			;6544   ; columna = X / 8
	srl a		;6545   ; /2
	srl a		;6547   ; /4
	srl a		;6549   ; /8
	add a,l			;654b   ; HL + A
	jr nc,L_654F		;654c
	inc h			;654e   ; acarreo
L_654F:
	ld l,a			;654f
	ld a,h			;6550   ; fuera del mapa (por debajo de 0xC000): casilla 0
	cp 0c0h		;6551
	jr nc,lee_casilla		;6553
	ld a,000h		;6555
	ret			;6557
lee_casilla:		; A = la casilla de HL [b02:8798]
	ld a,(hl)			;6558
	ret			;6559
salto:		; El boton B: saltar. Sube segun la curva de b02:8890; luego cae, o se agarra a lo de encima [b02:879A]
	ld a,(ix+006h)		;655a   ; +0x06 salto (0 no, 1 sube, 2 baja)
	and a			;655d
	jr nz,salto_paso		;655e
	ld a,(0bd52h)		;6560   ; 0xE60E: boton B pulsado en este cuadro
	and a			;6563
	ret z			;6564
	xor a			;6565
	ld (0bd52h),a		;6566   ; 0xE60E botones del jugador que se mueve (B)
	ld a,(0bd68h)		;6569   ; abajo + B: 0xBD62 = 5, la pausa (como STOP)
	cp 005h		;656c
	jr nz,L_6575		;656e
	ld a,005h		;6570
	ld (0bd62h),a		;6572   ; 0xBD62 STOP, la pausa (pulsado ahora)
L_6575:
	ld a,(ix+009h)		;6575   ; en el aire o agachado, no
	and a			;6578
	ret nz			;6579
	ld a,(ix+00fh)		;657a   ; +0x0F agachado
	and a			;657d
	ret nz			;657e
	inc (ix+006h)		;657f   ; a saltar: sonido 2
	ld a,002h		;6582
	call pide_sonido		;6584   ; pide_sonido: Efecto A
	ld (ix+01bh),001h		;6587   ; +0x1B cuadros de la accion
	ld a,(0bd68h)		;658b   ; con la palanca a un lado salta hacia alli (+8 = 1 derecha, 2 izquierda)
	cp 002h		;658e
	jr c,salto_paso		;6590
	cp 005h		;6592
	jr c,L_659E		;6594
	jr z,salto_paso		;6596
	ld (ix+008h),002h		;6598   ; +0x08 salto/caida (0 nada, 1 sube, 2 baja)
	jr salto_paso		;659c
L_659E:
	ld (ix+008h),001h		;659e   ; +0x08 salto/caida (0 nada, 1 sube, 2 baja)
salto_paso:		; Subiendo: los puntos de este cuadro (0x665B + paso); pasado el 0x10 solo si se mantiene B (0xE60F) [b02:87E2, la rutina cambia en el disco]
	ld hl,0665bh		;65a2
	ld a,(ix+006h)		;65a5   ; +0x06 salto (0 no, 1 sube, 2 baja)
	cp 001h		;65a8
	jp nz,salto_baja		;65aa   ; salto_baja: Bajando
	ld a,(ix+007h)		;65ad   ; +0x07 paso del salto
	cp 01eh		;65b0   ; paso 0x1E: arriba del todo, a bajar
	jr nc,L_65E6		;65b2
	cp 010h		;65b4
	jr c,L_65CB		;65b6
	ld b,a			;65b8
	ld a,(ix+01fh)		;65b9
	and a			;65bc
	jr nz,L_65C4		;65bd
	ld a,(0bd53h)		;65bf   ; 0xBD53 J1 boton B (cuadro anterior)
	jr L_65C7		;65c2
L_65C4:
	ld a,(0bd57h)		;65c4   ; 0xBD57 J2 boton B (cuadro anterior)
L_65C7:
	and a			;65c7
	jr z,L_65E6		;65c8
	ld a,b			;65ca
L_65CB:
	inc (ix+007h)		;65cb   ; +0x07 paso del salto
	add a,l			;65ce   ; HL + A
	jr nc,L_65D2		;65cf
	inc h			;65d1   ; acarreo
L_65D2:
	ld l,a			;65d2
	ld a,(hl)			;65d3
	and a			;65d4
	jp z,postura_aire		;65d5   ; postura_aire: Postura del salto
	ld b,a			;65d8
salto_sube:		; Sube punto a punto (0x63AC) hasta chocar [b02:880E]
	push bc			;65d9
	call sube_un_punto		;65da   ; sube_un_punto: Sube el jugador un punto
	jr c,L_65E5		;65dd
	pop bc			;65df
	djnz salto_sube		;65e0
	jp postura_aire		;65e2   ; postura_aire: Postura del salto
L_65E5:
	pop bc			;65e5
L_65E6:
	inc (ix+006h)		;65e6   ; +0x06 salto (0 no, 1 sube, 2 baja)
	ret			;65e9
salto_baja:		; Bajando: la misma curva al reves (0x643F), hasta tocar suelo [b02:881F]
	ld a,(ix+01ch)		;65ea   ; +0x1C agarrado
	and a			;65ed
	jp nz,L_6622		;65ee
	ld a,(ix+01dh)		;65f1   ; +0x1D pisa al otro (1) o lo lleva (2)
	cp 001h		;65f4
	jp z,aterriza		;65f6   ; aterriza: Fin del salto
	ld a,(ix+007h)		;65f9   ; +0x07 paso del salto
	and a			;65fc
	jr z,cae		;65fd
	dec (ix+007h)		;65ff   ; +0x07 paso del salto
	ld a,(ix+007h)		;6602   ; +0x07 paso del salto
	add a,l			;6605   ; HL + A
	jr nc,L_6609		;6606
	inc h			;6608   ; acarreo
L_6609:
	ld l,a			;6609
	ld a,(hl)			;660a
	and a			;660b
	jp z,postura_aire		;660c   ; postura_aire: Postura del salto
	ld b,a			;660f
L_6610:
	push bc			;6610
	call baja_un_punto		;6611   ; baja_un_punto: Baja el jugador un punto
	jr c,L_661C		;6614
	pop bc			;6616
	djnz L_6610		;6617
	jp postura_aire		;6619   ; postura_aire: Postura del salto
L_661C:
	pop bc			;661c
cae:		; Sigue cayendo un punto; al llegar al suelo, mira si cae sobre un objeto que se puede pisar [b02:8852]
	call baja_un_punto		;661d   ; baja_un_punto: Baja el jugador un punto
	jr c,L_6642		;6620
L_6622:
	ld iy,0dc40h		;6622   ; 0xDC40 objetos del tablero
	ld b,006h		;6626
L_6628:
	ld a,(iy+00eh)		;6628   ; +0x0E se puede pisar
	and a			;662b
	jr nz,pisa_objeto		;662c
	ld de,00010h		;662e   ; fichas de 16 bytes
	add iy,de		;6631   ; la siguiente
	djnz L_6628		;6633
	ret			;6635
pisa_objeto:		; Lo pisa (+0x0D del objeto = 1) [b02:886B]
	ld (iy+00dh),001h		;6636   ; +0x0D lo pisan
aterriza:		; Fin del salto: 16 cuadros quieto [b02:886F]
	ld (ix+01eh),010h		;663a   ; +0x1E cuadros quieto
	ld (ix+008h),000h		;663e   ; +0x08 salto/caida (0 nada, 1 sube, 2 baja)
L_6642:
	xor a			;6642
	ld (ix+006h),a		;6643   ; +0x06 salto (0 no, 1 sube, 2 baja)
	ld (ix+007h),a		;6646   ; +0x07 paso del salto
	ld (0bd52h),a		;6649   ; 0xE60E botones del jugador que se mueve (B)
postura_aire:		; Postura del salto: (0xBD92 & 0x18) / 8 [b02:8881]
	ld a,(0bd92h)		;664c   ; 0xBD92 contador de cuadros 2
	and 018h		;664f
	srl a		;6651   ; /2
	srl a		;6653   ; /4
	srl a		;6655   ; /8
	ld (ix+00eh),a		;6657   ; +0x0E postura
	ret			;665a

; ----------------------------------------------------------------------
; DATOS curva_salto: Puntos que sube el jugador en cada cuadro del salto (48)
;   [b02:8890]
;   0x665b..0x668b  (48 bytes)
DATA_curva_salto:
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 665b  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 666b  ................
	defb 000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 667b  ................

; ======================================================================
; CODIGO 0x668b..0x66cd  (66 bytes)
; ======================================================================


gravedad:		; Si no salta ni se agarra ni pisa al otro: cae (0x643F); +9 = en el aire [b02:88C0, la rutina cambia en el disco]
	ld a,(ix+01ch)		;668b   ; +0x1C agarrado
	and a			;668e
	ret nz			;668f
	ld a,(ix+006h)		;6690   ; +0x06 salto (0 no, 1 sube, 2 baja)
	and a			;6693
	ret nz			;6694
	ld a,(ix+01dh)		;6695   ; +0x1D pisa al otro (1) o lo lleva (2)
	cp 001h		;6698
	ret z			;669a
	call baja_un_punto		;669b   ; baja_un_punto: Baja el jugador un punto
	jr nc,L_66A5		;669e
	ld (ix+009h),000h		;66a0   ; +0x09 en el aire
	ret			;66a4
L_66A5:
	ld (ix+009h),001h		;66a5   ; +0x09 en el aire
	ret			;66a9
huerfano_66aa:		; Codigo sin llamar (ni call, ni jp, ni puntero): llama a 0x643F y, si no hay acarreo, pone +9 = 1 y +0x0E con los bits 2-3 de 0xBD92; detras, otro trozo que pone +9, +8 = 0 y +0x1E = 8 [b02:88DF]
	call baja_un_punto		;66aa
	ret c			;66ad
	ld (ix+009h),001h		;66ae
	ld a,(0bd92h)		;66b2   ; 0xBD92 contador de cuadros 2
	and 00ch		;66b5
	srl a		;66b7
	srl a		;66b9
	ld (ix+00eh),a		;66bb
	ret			;66be
L_66BF:
	ld (ix+009h),000h		;66bf
	ld (ix+008h),000h		;66c3
	ld (ix+01eh),008h		;66c7
	ret			;66cb
nada:		; `ret`: uno de los cuatro pasos del jugador, vacio [b02:8901]
	ret			;66cc

; ----------------------------------------------------------------------
; DATOS ret_suelto_66cd: Un `ret` suelto al que no llega nadie
;   0x66cd..0x66ce  (1 bytes)
ret_suelto_8902:		; `ret` sin llamar [b02:8902]
	defb 0c9h	; 66cd

; ======================================================================
; CODIGO 0x66ce..0x6a89  (955 bytes)
; ======================================================================


lanza:		; El boton A: lanzar el objeto que lleva en la mano en la direccion de la palanca [b02:8903]
	ld a,(ix+01ah)		;66ce   ; +0x1A ocupado (accion en curso)
	and a			;66d1
	jp nz,lanza_pose		;66d2   ; lanza_pose: Mantiene la postura de lanzar hasta que pasan los 8 cuadros
	ld a,(0bd50h)		;66d5   ; 0xE60C: boton A en este cuadro
	and a			;66d8
	ret z			;66d9
	xor a			;66da
	ld (0bd50h),a		;66db   ; 0xE60C botones del jugador que se mueve (A)
	ld a,(ix+01fh)		;66de   ; sus tiros: 0xDC40 (jugador 1) o 0xDC70 (jugador 2), 2 a la vez (3 con traje)
	and a			;66e1
	jr z,L_66EA		;66e2
	ld iy,0dc70h		;66e4
	jr L_66EE		;66e8
L_66EA:
	ld iy,0dc40h		;66ea   ; 0xDC40 objetos del tablero
L_66EE:
	ld a,(ix+019h)		;66ee   ; +0x19 tiro siguiente (hueco)
	and a			;66f1
	jr z,L_66FC		;66f2
	ld b,a			;66f4
	ld de,00010h		;66f5   ; fichas de 16 bytes
L_66F8:
	add iy,de		;66f8   ; la siguiente
	djnz L_66F8		;66fa
L_66FC:
	inc (ix+019h)		;66fc   ; +0x19 tiro siguiente (hueco)
	ld b,002h		;66ff
	ld a,(0bc25h)		;6701   ; 0xBC25 traje de los jugadores (0-2)
	and a			;6704
	ld a,(ix+019h)		;6705   ; +0x19 tiro siguiente (hueco)
	jr z,L_670B		;6708
	inc b			;670a
L_670B:
	cp b			;670b
	jr c,L_6712		;670c
	ld (ix+019h),000h		;670e   ; +0x19 tiro siguiente (hueco)
L_6712:
	ld a,(iy+004h)		;6712   ; ese hueco aun vuela (tipo 0x15 o 0x16): no
	cp 016h		;6715
	ret z			;6717
	cp 015h		;6718
	ret z			;671a
	call tiro_nuevo		;671b   ; tiro_nuevo: El tiro
	ret			;671e
tiro_nuevo:		; El tiro: tipo 0x10 + el objeto en la mano (0xBD98 o 0xBD9A); cada uso gasta uno y al acabar vuelve al 0 [b02:8954]
	ld a,(ix+01fh)		;671f   ; +0x1F es el jugador 2
	and a			;6722
	jr nz,L_6737		;6723
	ld a,(0bd98h)		;6725   ; 0xBD98 J1: objeto en la mano
	ld b,a			;6728
	ld a,(0bd99h)		;6729   ; 0xBD99 J1: usos que le quedan
	dec a			;672c
	ld (0bd99h),a		;672d   ; 0xBD99 J1: usos que le quedan
	jr nz,L_6747		;6730
	ld (0bd98h),a		;6732   ; 0xBD98 J1: objeto en la mano
	jr L_6747		;6735
L_6737:
	ld a,(0bd9ah)		;6737   ; 0xBD9A J2: objeto en la mano
	ld b,a			;673a
	ld a,(0bd9bh)		;673b   ; 0xBD9B J2: usos que le quedan
	dec a			;673e
	ld (0bd9bh),a		;673f   ; 0xBD9B J2: usos que le quedan
	jr nz,L_6747		;6742
	ld (0bd9ah),a		;6744   ; 0xBD9A J2: objeto en la mano
L_6747:
	ld a,b			;6747
	add a,010h		;6748
	ld (iy+004h),a		;674a   ; +0x04 tipo (0x10 + objeto)
	ld (iy+005h),000h		;674d   ; +0x05 paso (0 nuevo, 1 vuela, 2-3 clavado, 4 sobre otro)
	ld (iy+00dh),000h		;6751   ; +0x0D lo pisan
	ld a,(0bd68h)		;6755   ; la direccion: la palanca (arriba 2, derecha 1, abajo 3, izquierda 0) o hacia donde mira
	and a			;6758
	jr nz,L_6769		;6759
	ld a,(ix+00dh)		;675b   ; +0x0D mira a la izquierda
	and a			;675e
	jr nz,L_6765		;675f
	ld b,001h		;6761
	jr L_677E		;6763
L_6765:
	ld b,000h		;6765
	jr L_677E		;6767
L_6769:
	ld a,(0bd68h)		;6769   ; 0xE618 palanca del jugador que se mueve
	ld b,002h		;676c
	cp 001h		;676e
	jr z,L_677E		;6770
	ld b,001h		;6772
	cp 005h		;6774
	jr c,L_677E		;6776
	ld b,003h		;6778
	jr z,L_677E		;677a
	ld b,000h		;677c
L_677E:
	ld (iy+007h),b		;677e   ; +0x07 direccion (0 izq, 1 der, 2 arriba, 3 abajo)
	ld a,005h		;6781   ; la postura de lanzar: 5 + direccion
	add a,b			;6783
	ld (ix+017h),a		;6784   ; +0x17 postura al lanzar
	ld (iy+005h),000h		;6787   ; +0x05 paso (0 nuevo, 1 vuela, 2-3 clavado, 4 sobre otro)
	ld a,(ix+00ah)		;678b   ; sale de la cabeza (Y - 15) y su X
	sub 00fh		;678e
	ld (iy+00ah),a		;6790   ; +0x0A Y
	ld a,(ix+00bh)		;6793   ; +0x0B X
	ld (iy+00bh),a		;6796   ; +0x0B X
	ld a,004h		;6799   ; sonido 4; ocupado 8 cuadros
	call pide_sonido		;679b   ; pide_sonido: Efecto A
	ld (ix+01ah),001h		;679e   ; +0x1A ocupado (accion en curso)
	ld (ix+01bh),008h		;67a2   ; +0x1B cuadros de la accion
lanza_pose:		; Mantiene la postura de lanzar hasta que pasan los 8 cuadros [b02:89DB]
	dec (ix+01bh)		;67a6   ; +0x1B cuadros de la accion
	jr z,L_67B2		;67a9
	ld a,(ix+017h)		;67ab   ; +0x17 postura al lanzar
	ld (ix+00eh),a		;67ae   ; +0x0E postura
	ret			;67b1
L_67B2:
	ld (ix+01bh),000h		;67b2   ; +0x1B cuadros de la accion
	ld (ix+01ah),000h		;67b6   ; +0x1A ocupado (accion en curso)
	xor a			;67ba
	ld (0bd50h),a		;67bb   ; 0xE60C botones del jugador que se mueve (A)
	ret			;67be
encima_del_otro:		; En 2P: si los pies de uno tocan la cabeza del otro (a menos de 8 puntos), uno pisa (1) y el otro lleva (2) [b02:89F4]
	ld a,(0bc09h)		;67bf   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	and a			;67c2
	ret z			;67c3
	ld a,(ix+01fh)		;67c4   ; +0x1F es el jugador 2
	and a			;67c7
	jr z,L_67D0		;67c8
	ld iy,0dc00h		;67ca   ; 0xDC00 objetos-sprite (32 x 16 bytes)
	jr L_67D4		;67ce
L_67D0:
	ld iy,0dc20h		;67d0   ; 0xDC20 jugador 2
L_67D4:
	ld a,(iy+004h)		;67d4   ; +0x04 tipo (0x10 + objeto)
	cp 015h		;67d7
	jr z,no_encima		;67d9
	cp 016h		;67db
	jr z,no_encima		;67dd
	ld a,(ix+00bh)		;67df   ; +0x0B X
	ld b,(iy+00bh)		;67e2   ; +0x0B X
	sub b			;67e5
	cp 0f8h		;67e6   ; a menos de 8 puntos por un lado...
	jr nc,L_67EE		;67e8
	cp 008h		;67ea   ; ...o por el otro
	jr nc,no_encima		;67ec
L_67EE:
	ld a,(ix+00ah)		;67ee   ; +0x0A Y de los pies
	ld b,(iy+00ah)		;67f1   ; +0x0A Y
	add a,00eh		;67f4
	cp b			;67f6
	jr nz,no_encima		;67f7
	ld (ix+01dh),001h		;67f9   ; +0x1D pisa al otro (1) o lo lleva (2)
	ld (iy+01dh),002h		;67fd
	ld (ix+009h),000h		;6801   ; +0x09 en el aire
	ret			;6805
no_encima:		; Nadie encima [b02:8A3B]
	xor a			;6806
	ld (ix+01dh),a		;6807   ; +0x1D pisa al otro (1) o lo lleva (2)
	ld (iy+01dh),a		;680a
	ret			;680d

; ----------------------------------------------------------------------
; ===== Los tiros =====
; ----------------------------------------------------------------------
tiros:		; Mueve los 6 tiros de 0xDC40 (16 bytes); suma los que se pueden pisar bajo el jugador (+0x1C) [b02:8A43]
	ld iy,0dc40h		;680e   ; 0xDC40 objetos del tablero
	ld b,006h		;6812
	ld c,000h		;6814
L_6816:
	push bc			;6816
	ld a,(iy+004h)		;6817   ; +0x04 tipo (0x10 + objeto)
	and a			;681a
	jr nz,L_6832		;681b
L_681D:
	pop bc			;681d
	ld a,(iy+00eh)		;681e   ; +0x0E se puede pisar
	add a,c			;6821
	ld c,a			;6822
	ld de,00010h		;6823   ; fichas de 16 bytes
	add iy,de		;6826   ; la siguiente
	djnz L_6816		;6828
	ld (ix+01ch),c		;682a   ; +0x1C agarrado
	ld (ix+009h),000h		;682d   ; +0x09 en el aire
	ret			;6831
L_6832:
	cp 015h		;6832   ; tipos 0x15/0x16 (0x6BB0) y 0x17 (0x6C7B) aparte
	jp z,explosion		;6834   ; explosion: Tipos 0x15
	cp 016h		;6837
	jp z,explosion		;6839   ; explosion: Tipos 0x15
	cp 017h		;683c
	jp z,tiro_rebota		;683e   ; tiro_rebota: Tipo 0x17
	ld a,(iy+005h)		;6841   ; tiro nuevo: su color del tipo (0x7BE1) en la tabla de colores de sprites
	and a			;6844
	jr nz,tiro_vuela		;6845
	ld (iy+00fh),000h		;6847   ; +0x0F paso de la curva
	inc (iy+005h)		;684b   ; +0x05 paso (0 nuevo, 1 vuela, 2-3 clavado, 4 sobre otro)
	ld a,(iy+004h)		;684e   ; +0x04 tipo (0x10 + objeto)
	sub 010h		;6851
L_6853:
	ld hl,07be1h		;6853
	add a,l			;6856   ; HL + A
	jr nc,L_685A		;6857
	inc h			;6859   ; acarreo
L_685A:
	ld l,a			;685a
	ld a,(hl)			;685b
	push iy		;685c
	pop hl			;685e   ; HL = la ficha
	ld bc,0dc00h		;685f   ; 0xDC00 objetos-sprite (32 x 16 bytes)
	and a			;6862
	sbc hl,bc		;6863
	ld bc,0f800h		;6865
	add hl,bc			;6868
	ld bc,00010h		;6869
	call rellena_vram		;686c   ; rellena_vram: DE bytes de la VRAM HL con A
	ld a,(iy+004h)		;686f   ; +0x04 tipo (0x10 + objeto)
	cp 015h		;6872
	jp z,L_681D		;6874
	cp 016h		;6877
	jp z,L_681D		;6879
	ld b,(iy+007h)		;687c   ; dibujo = 0x40 + direccion * 4
	inc b			;687f
	ld a,03ch		;6880
L_6882:
	add a,004h		;6882
	djnz L_6882		;6884
	ld (iy+002h),a		;6886   ; +0x02 dibujo
tiro_vuela:		; Paso 1: vuela; en la fase especial, solo los del jugador del turno [b02:8ABE]
	cp 001h		;6889
	jp nz,tiro_clavado_paso		;688b   ; tiro_clavado_paso: Clavado
	ld a,(0bd35h)		;688e   ; 0xBD35 turno en la fase especial
	and a			;6891
	jr nz,L_689B		;6892
	ld a,(ix+01fh)		;6894   ; +0x1F es el jugador 2
	and a			;6897
	jp nz,L_681D		;6898
L_689B:
	ld a,(iy+007h)		;689b   ; direccion: 0 izquierda, 1 derecha, 2 arriba, 3 abajo
	and a			;689e
	jr z,tiro_izquierda		;689f
	cp 001h		;68a1
	jr z,tiro_derecha		;68a3
	cp 002h		;68a5
	jr z,tiro_arriba		;68a7
	inc (iy+00ah)		;68a9   ; abajo: 2 puntos por cuadro
	inc (iy+00ah)		;68ac   ; +0x0A Y
	ld bc,00e08h		;68af
	jp tiro_choca		;68b2   ; tiro_choca: Fuera de la pantalla, se acaba
tiro_arriba:		; Arriba: 2 puntos por cuadro [b02:8AEA]
	dec (iy+00ah)		;68b5   ; +0x0A Y
	dec (iy+00ah)		;68b8   ; +0x0A Y
	ld bc,00208h		;68bb
	jp tiro_choca		;68be   ; tiro_choca: Fuera de la pantalla, se acaba
tiro_izquierda:		; A la izquierda: 2 puntos y la curva de caida de 0x6A89 (el tipo 0x11 va recto) [b02:8AF6]
	ld a,(iy+004h)		;68c1   ; +0x04 tipo (0x10 + objeto)
	cp 011h		;68c4
	jr z,tiro_x_izq		;68c6
	ld a,(iy+00fh)		;68c8   ; +0x0F paso de la curva
	cp 015h		;68cb
	jr nc,curva_fin		;68cd
	ld hl,06a89h		;68cf
	add a,l			;68d2   ; HL + A
	jr nc,L_68D6		;68d3
	inc h			;68d5   ; acarreo
L_68D6:
	ld l,a			;68d6
	ld a,(hl)			;68d7
tiro_cae:		; Y + lo que diga la curva [b02:8B0D]
	add a,(iy+00ah)		;68d8   ; +0x0A Y
	ld (iy+00ah),a		;68db   ; +0x0A Y
	inc (iy+00fh)		;68de   ; +0x0F paso de la curva
tiro_x_izq:		; X - 2 y mira la casilla de delante [b02:8B16]
	dec (iy+00bh)		;68e1   ; +0x0B X
	dec (iy+00bh)		;68e4   ; +0x0B X
	ld a,b			;68e7
	cp 008h		;68e8
	jr nc,L_68F1		;68ea
	ld bc,0070ah		;68ec
	jr L_68F4		;68ef
L_68F1:
	ld bc,0090ah		;68f1
L_68F4:
	call pared_delante		;68f4   ; pared_delante: La casilla B, C del tiro
	jp nc,tiro_fuera		;68f7   ; tiro_fuera: El tiro se acaba
	ld bc,00802h		;68fa
	jr tiro_choca		;68fd
curva_fin:		; Pasado el paso 0x15, cae 4 puntos por cuadro [b02:8B34]
	ld (iy+00fh),01ch		;68ff   ; +0x0F paso de la curva
	ld a,004h		;6903
	jr tiro_cae		;6905
L_6907:
	ld (iy+00fh),01ch		;6907   ; +0x0F paso de la curva
	ld a,004h		;690b
	jr L_6927		;690d
tiro_derecha:		; A la derecha, igual [b02:8B44]
	ld a,(iy+004h)		;690f   ; +0x04 tipo (0x10 + objeto)
	cp 011h		;6912
	jr z,L_6930		;6914
	ld a,(iy+00fh)		;6916   ; +0x0F paso de la curva
	cp 01ch		;6919
	ld b,a			;691b
	jr nc,L_6907		;691c
	ld hl,06a89h		;691e
	add a,l			;6921   ; HL + A
	jr nc,L_6925		;6922
	inc h			;6924   ; acarreo
L_6925:
	ld l,a			;6925
	ld a,(hl)			;6926
L_6927:
	add a,(iy+00ah)		;6927   ; +0x0A Y
	ld (iy+00ah),a		;692a   ; +0x0A Y
	inc (iy+00fh)		;692d   ; +0x0F paso de la curva
L_6930:
	inc (iy+00bh)		;6930   ; +0x0B X
	inc (iy+00bh)		;6933   ; +0x0B X
	ld a,b			;6936
	cp 008h		;6937
	jr nc,L_6940		;6939
	ld bc,00706h		;693b
	jr L_6943		;693e
L_6940:
	ld bc,00906h		;6940
L_6943:
	call pared_delante		;6943   ; pared_delante: La casilla B, C del tiro
	jp nc,tiro_fuera		;6946   ; tiro_fuera: El tiro se acaba
	ld bc,0080eh		;6949
tiro_choca:		; Fuera de la pantalla, se acaba (0x6B66); si no, sprite y la casilla donde esta [b02:8B81]
	ld a,(iy+00ah)		;694c   ; +0x0A Y
	cp 010h		;694f
	jp c,tiro_fuera		;6951   ; tiro_fuera: El tiro se acaba
	cp 0d8h		;6954
	jp nc,tiro_fuera		;6956   ; tiro_fuera: El tiro se acaba
	ld (iy+000h),a		;6959   ; +0x00 Y del sprite
	ld a,(iy+00bh)		;695c   ; +0x0B X
	cp 0f0h		;695f
	jp nc,tiro_fuera		;6961   ; tiro_fuera: El tiro se acaba
	ld (iy+001h),a		;6964   ; +0x01 X del sprite
	push ix		;6967
	push iy		;6969
	pop ix		;696b
	call casilla_en		;696d   ; casilla_en: Casilla del mapa en
	pop ix		;6970
	cp 050h		;6972   ; casilla de pared (>= 0x50): se clava
	jp c,tiro_contra_tiro		;6974   ; tiro_contra_tiro: Con el traje 2, un tiro que alcanza a otro clavado en la misma direcci
	and 0f0h		;6977   ; casillas 0xE0-0xEF: el tiro pasa a tipo 0x17
	cp 0e0h		;6979
	jr nz,tiro_clava		;697b
	ld (iy+004h),017h		;697d   ; +0x04 tipo (0x10 + objeto)
	ld (iy+006h),000h		;6981   ; +0x06 cuadros
	jp L_681D		;6985
tiro_clava:		; Las paredes 0x50-0x6F se lo quedan: se guarda la casilla (+3, +0x0C); 0x60-0x6F cuentan dos pasos [b02:8BBD]
	cp 070h		;6988
	jr nc,tiro_clavado		;698a
	inc (iy+005h)		;698c   ; +0x05 paso (0 nuevo, 1 vuela, 2-3 clavado, 4 sobre otro)
	cp 060h		;698f
	jr c,L_6996		;6991
	inc (iy+005h)		;6993   ; +0x05 paso (0 nuevo, 1 vuela, 2-3 clavado, 4 sobre otro)
L_6996:
	ld (iy+003h),h		;6996   ; +0x03 casilla clavada (alta)
	ld a,l			;6999
	and 0deh		;699a
	ld (iy+00ch),a		;699c   ; +0x0C casilla clavada (baja)
tiro_clavado:		; Clavado: dibujo + 0x10, vida 60 cuadros; los tipos 0x13 y 0x14 duran otra cosa (+6 = 4, 0x14) [b02:8BD4]
	inc (iy+005h)		;699f   ; +0x05 paso (0 nuevo, 1 vuela, 2-3 clavado, 4 sobre otro)
	ld a,(iy+002h)		;69a2   ; +0x02 dibujo
	add a,010h		;69a5
	ld (iy+002h),a		;69a7   ; +0x02 dibujo
	ld (iy+008h),03ch		;69aa   ; +0x08 vida
	ld (iy+009h),03ch		;69ae   ; +0x09 vida (copia)
	ld (iy+006h),00ah		;69b2   ; +0x06 cuadros
	ld a,(iy+004h)		;69b6   ; +0x04 tipo (0x10 + objeto)
	cp 014h		;69b9
	jr z,L_69C9		;69bb
	cp 013h		;69bd
	jp nz,L_681D		;69bf
	ld (iy+006h),004h		;69c2   ; +0x06 cuadros
	jp L_681D		;69c6
L_69C9:
	ld (iy+006h),014h		;69c9   ; +0x06 cuadros
	jp L_681D		;69cd
tiro_contra_tiro:		; Con el traje 2, un tiro que alcanza a otro clavado en la misma direccion se clava encima (paso 4) [b02:8C05]
	ld a,(0bc25h)		;69d0   ; 0xBC25 traje de los jugadores (0-2)
	cp 002h		;69d3
	jr nz,L_6A11		;69d5
	push ix		;69d7
	ld ix,0dc40h		;69d9   ; 0xDC40 objetos del tablero
	ld b,006h		;69dd
L_69DF:
	ld a,(ix+004h)		;69df
	and a			;69e2
	jr z,L_6A08		;69e3
	ld a,(ix+005h)		;69e5   ; +0x05 paso de la animacion
	cp 002h		;69e8
	jr c,L_6A08		;69ea
	ld a,(iy+007h)		;69ec   ; +0x07 direccion (0 izq, 1 der, 2 arriba, 3 abajo)
	ld c,(ix+007h)		;69ef   ; +0x07 paso del salto
	cp c			;69f2
	jr nz,L_6A08		;69f3
	call cerca_segun_direccion		;69f5   ; cerca_segun_direccion: Cy = 0 si el tiro IY esta pegado al IX en su direccion
	jr c,L_6A08		;69f8
	ld (iy+005h),004h		;69fa   ; +0x05 paso (0 nuevo, 1 vuela, 2-3 clavado, 4 sobre otro)
	push ix		;69fe
	pop hl			;6a00   ; HL = la ficha
	ld (iy+00ch),l		;6a01   ; +0x0C casilla clavada (baja)
	pop ix		;6a04
	jr tiro_clavado		;6a06
L_6A08:
	ld de,00010h		;6a08   ; fichas de 16 bytes
	add ix,de		;6a0b   ; la siguiente
	djnz L_69DF		;6a0d
	pop ix		;6a0f
L_6A11:
	jp L_681D		;6a11
cerca_segun_direccion:		; Cy = 0 si el tiro IY esta pegado al IX en su direccion (12 puntos delante y 4 a los lados) [b02:8C49]
	and a			;6a14   ; 0: a la izquierda
	jr z,L_6A23		;6a15
	cp 001h		;6a17   ; 1: a la derecha
	jr z,L_6A3F		;6a19
	cp 002h		;6a1b   ; 2: arriba
	jr z,L_6A4C		;6a1d
	cp 003h		;6a1f   ; 3: abajo
	jr L_6A68		;6a21
L_6A23:
	ld a,(iy+00bh)		;6a23   ; +0x0B X
	ld c,(ix+00bh)		;6a26   ; +0x0B X
	sub c			;6a29
	cp 00ch		;6a2a
	jr nc,lejos		;6a2c
L_6A2E:
	ld a,(iy+00ah)		;6a2e   ; +0x0A Y
	ld c,(ix+00ah)		;6a31   ; +0x0A Y de los pies
	sub c			;6a34
	cp 0fch		;6a35
	jr nc,cerca		;6a37
	cp 004h		;6a39
	jr nc,lejos		;6a3b
	jr cerca		;6a3d
L_6A3F:
	ld a,(iy+00bh)		;6a3f   ; +0x0B X
	ld c,(ix+00bh)		;6a42   ; +0x0B X
	sub c			;6a45
	cp 0f4h		;6a46
	jr c,lejos		;6a48
	jr L_6A2E		;6a4a
L_6A4C:
	ld a,(iy+00ah)		;6a4c   ; +0x0A Y
	ld c,(ix+00ah)		;6a4f   ; +0x0A Y de los pies
	sub c			;6a52
	cp 00ch		;6a53
	jr nc,lejos		;6a55
L_6A57:
	ld a,(iy+00bh)		;6a57   ; +0x0B X
	ld c,(ix+00bh)		;6a5a   ; +0x0B X
	sub c			;6a5d
	cp 0fch		;6a5e
	jr nc,cerca		;6a60
	cp 004h		;6a62
	jr nc,lejos		;6a64
	jr cerca		;6a66
L_6A68:
	ld a,(iy+00ah)		;6a68   ; +0x0A Y
	ld c,(ix+00ah)		;6a6b   ; +0x0A Y de los pies
	sub c			;6a6e
	cp 0f4h		;6a6f
	jr c,lejos		;6a71
	jr L_6A57		;6a73
lejos:		; Cy = 1: no [b02:8CAA]
	scf			;6a75   ; Cy = 1
	ret			;6a76
cerca:		; Cy = 0: si [b02:8CAC]
	and a			;6a77   ; Cy = 0
	ret			;6a78
pared_delante:		; La casilla B, C del tiro: Cy = 0 si es pared (>= 0x50) [b02:8CAE]
	push ix		;6a79
	push iy		;6a7b
	pop ix		;6a7d
	call casilla_en		;6a7f   ; casilla_en: Casilla del mapa en
	pop ix		;6a82
	cp 050h		;6a84   ; pared? (las casillas de 0x50 en adelante)
	ret c			;6a86
	and a			;6a87   ; Cy = 0
	ret			;6a88

; ----------------------------------------------------------------------
; DATOS curva_tiro: Lo que cae el tiro lanzado de lado en cada paso (29)
;   [b02:8CBE]
;   0x6a89..0x6aa6  (29 bytes)
DATA_curva_tiro:
	defb 0feh,0feh,0feh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,001h	; 6a89  ................
	defb 001h,001h,001h,002h,002h,002h,003h,003h,003h,003h,003h,003h,003h	; 6a99  .............

; ======================================================================
; CODIGO 0x6aa6..0x6f01  (1115 bytes)
; ======================================================================


tiro_clavado_paso:		; Clavado: se puede pisar (+0x0E) si el jugador IX tiene los pies justo encima (4 puntos) y cerca en X [b02:8CDB]
	ld a,(iy+007h)		;6aa6   ; los que apuntan arriba no se pisan
	cp 002h		;6aa9
	jr z,no_se_pisa		;6aab
	ld b,(iy+00ah)		;6aad   ; +0x0A Y
	ld a,(ix+00ah)		;6ab0   ; +0x0A Y de los pies
	sub b			;6ab3
	cp 004h		;6ab4
	jr nz,no_se_pisa		;6ab6
	ld a,(iy+007h)		;6ab8   ; los clavados hacia abajo, 8 puntos a cada lado; los de lado, 12
	cp 003h		;6abb
	jr z,L_6AD0		;6abd
	ld a,(iy+00bh)		;6abf   ; +0x0B X
	ld b,(ix+00bh)		;6ac2   ; +0x0B X
	sub b			;6ac5
	cp 00ch		;6ac6
	jr c,L_6ADF		;6ac8
	cp 0f4h		;6aca
	jr c,no_se_pisa		;6acc
	jr L_6ADF		;6ace
L_6AD0:
	ld a,(iy+00bh)		;6ad0   ; +0x0B X
	ld b,(ix+00bh)		;6ad3   ; +0x0B X
	sub b			;6ad6
	cp 008h		;6ad7
	jr c,L_6ADF		;6ad9
	cp 0fah		;6adb
	jr c,no_se_pisa		;6add
L_6ADF:
	ld (iy+00eh),001h		;6adf   ; +0x0E se puede pisar
	jr L_6AE9		;6ae3
no_se_pisa:		; No [b02:8D1A]
	ld (iy+00eh),000h		;6ae5   ; +0x0E se puede pisar
L_6AE9:
	ld a,(iy+005h)		;6ae9   ; paso 5: encima de otro tiro (b02:8DA1); si su pared ya no esta (< 0x50) cae
	cp 003h		;6aec
	jr c,tiro_dibuja		;6aee
	cp 005h		;6af0
	jr z,tiro_sobre_otro		;6af2
	ld l,(iy+00ch)		;6af4   ; +0x0C casilla clavada (baja)
	ld h,(iy+003h)		;6af7   ; +0x03 casilla clavada (alta)
	ld a,(hl)			;6afa
	cp 050h		;6afb   ; pared? (las casillas de 0x50 en adelante)
	jr c,tiro_fuera		;6afd
	cp 060h		;6aff   ; pared 0x60-0x6F: paso 4
	jr c,L_6B07		;6b01
	ld (iy+005h),004h		;6b03   ; +0x05 paso (0 nuevo, 1 vuela, 2-3 clavado, 4 sobre otro)
L_6B07:
	call pared_pisada		;6b07   ; 0x6CC8: si toca, se acaba
	jr c,tiro_fuera		;6b0a
tiro_dibuja:		; Sprite en su sitio; en los 3 ultimos pasos de vida parpadea [b02:8D41]
	ld a,(0bd35h)		;6b0c   ; 0xBD35 turno en la fase especial
	and a			;6b0f
	jr nz,L_6B19		;6b10
	ld a,(ix+01fh)		;6b12   ; +0x1F es el jugador 2
	and a			;6b15
	jp nz,L_681D		;6b16
L_6B19:
	ld a,(iy+00ah)		;6b19   ; +0x0A Y
	ld (iy+000h),a		;6b1c   ; +0x00 Y del sprite
	ld a,(iy+00bh)		;6b1f   ; +0x0B X
	ld (iy+001h),a		;6b22   ; +0x01 X del sprite
	ld a,(iy+00ah)		;6b25   ; +0x0A Y
	cp 0e0h		;6b28
	jr nc,tiro_fuera		;6b2a
	cp 008h		;6b2c
	jr c,tiro_fuera		;6b2e
	ld a,(iy+006h)		;6b30   ; +0x06 cuadros
	cp 003h		;6b33
	jr nc,L_6B42		;6b35
	ld a,(iy+008h)		;6b37   ; +0x08 vida
	and 001h		;6b3a
	jr nz,L_6B42		;6b3c
	ld (iy+000h),0ech		;6b3e   ; +0x00 Y del sprite
L_6B42:
	dec (iy+008h)		;6b42   ; la vida (+8, recargada con +9) baja +6 veces; al acabar, se va
	jp nz,L_681D		;6b45
	ld a,(iy+009h)		;6b48   ; +0x09 vida (copia)
	ld (iy+008h),a		;6b4b   ; +0x08 vida
	dec (iy+006h)		;6b4e   ; +0x06 cuadros
	jp nz,L_681D		;6b51
	ld a,(iy+004h)		;6b54   ; la bomba (0x13) al acabarse no se va: explota (tipo 0x15)
	cp 013h		;6b57
	jr nz,tiro_fuera		;6b59
	ld (iy+006h),000h		;6b5b   ; +0x06 cuadros
	ld (iy+004h),015h		;6b5f   ; +0x04 tipo (0x10 + objeto)
	jp L_681D		;6b63
tiro_fuera:		; El tiro se acaba (0x8613) [b02:8D9B]
	call L_7CA4		;6b66   ; b03 borra_cosa: Borra la ficha de 16 bytes IY y quita su sprite
	jp L_681D		;6b69
tiro_sobre_otro:		; Encima de otro tiro: vive lo que el de debajo + 4 y, si lo pisan, lo pisan a los dos [b02:8DA1]
	ld hl,0dc00h		;6b6c   ; 0xDC00 objetos-sprite (32 x 16 bytes)
	ld l,(iy+00ch)		;6b6f   ; +0x0C casilla clavada (baja)
	push ix		;6b72
	push hl			;6b74
	pop ix		;6b75
	ld a,(ix+004h)		;6b77
	and a			;6b7a
	jr z,tiro_sobre_nada		;6b7b
	ld a,(iy+007h)		;6b7d   ; +0x07 direccion (0 izq, 1 der, 2 arriba, 3 abajo)
	call cerca_segun_direccion		;6b80   ; cerca_segun_direccion: Cy = 0 si el tiro IY esta pegado al IX en su direccion
	jr c,tiro_sobre_nada		;6b83
	ld a,(ix+008h)		;6b85   ; +0x08 salto/caida (0 nada, 1 sube, 2 baja)
	add a,004h		;6b88
	ld (iy+008h),a		;6b8a   ; +0x08 vida
	ld a,(ix+006h)		;6b8d   ; +0x06 salto (0 no, 1 sube, 2 baja)
	ld (iy+006h),a		;6b90   ; +0x06 cuadros
	ld a,(ix+009h)		;6b93   ; +0x09 en el aire
	ld (iy+009h),a		;6b96   ; +0x09 vida (copia)
	ld a,(iy+00dh)		;6b99   ; +0x0D lo pisan
	and a			;6b9c
	jr z,L_6BA3		;6b9d
	ld (ix+00dh),001h		;6b9f   ; +0x0D mira a la izquierda
L_6BA3:
	ld (iy+00dh),000h		;6ba3   ; +0x0D lo pisan
	pop ix		;6ba7
	jp tiro_dibuja		;6ba9   ; tiro_dibuja: Sprite en su sitio
tiro_sobre_nada:		; El de debajo ya no esta: fuera [b02:8DE1]
	pop ix		;6bac
	jr tiro_fuera		;6bae

; ----------------------------------------------------------------------
; ===== Explosiones =====
; ----------------------------------------------------------------------
explosion:		; Tipos 0x15 (bomba, 32 cuadros) y 0x16 (6 cuadros): dibujo 0x74, se corre 6 puntos en su direccion [b02:8DE5]
	ld a,(iy+006h)		;6bb0   ; +0x06 cuadros
	and a			;6bb3
	jr nz,explosion_paso		;6bb4
	inc (iy+006h)		;6bb6   ; +0x06 cuadros
	ld a,(iy+004h)		;6bb9   ; +0x04 tipo (0x10 + objeto)
	cp 016h		;6bbc
	jr nz,L_6BC6		;6bbe
	ld (iy+008h),006h		;6bc0   ; +0x08 vida
	jr L_6BCA		;6bc4
L_6BC6:
	ld (iy+008h),020h		;6bc6   ; +0x08 vida
L_6BCA:
	ld (iy+002h),074h		;6bca   ; +0x02 dibujo
	ld a,(iy+007h)		;6bce   ; +0x07 direccion (0 izq, 1 der, 2 arriba, 3 abajo)
	and a			;6bd1
	jr z,L_6BE9		;6bd2
	cp 001h		;6bd4
	jr z,L_6BF6		;6bd6
	cp 002h		;6bd8
	jr z,L_6C03		;6bda
	ld a,(iy+00ah)		;6bdc   ; +0x0A Y
	add a,006h		;6bdf
	ld (iy+00ah),a		;6be1   ; +0x0A Y
	ld (iy+000h),a		;6be4   ; +0x00 Y del sprite
	jr L_6C0E		;6be7
L_6BE9:
	ld a,(iy+00bh)		;6be9   ; +0x0B X
	sub 006h		;6bec
	ld (iy+00bh),a		;6bee   ; +0x0B X
	ld (iy+001h),a		;6bf1   ; +0x01 X del sprite
	jr L_6C0E		;6bf4
L_6BF6:
	ld a,(iy+00bh)		;6bf6   ; +0x0B X
	add a,006h		;6bf9
	ld (iy+00bh),a		;6bfb   ; +0x0B X
	ld (iy+001h),a		;6bfe   ; +0x01 X del sprite
	jr L_6C0E		;6c01
L_6C03:
	ld a,(iy+00ah)		;6c03   ; +0x0A Y
	sub 006h		;6c06
	ld (iy+00ah),a		;6c08   ; +0x0A Y
	ld (iy+000h),a		;6c0b   ; +0x00 Y del sprite
L_6C0E:
	ld a,002h		;6c0e
	jp L_6853		;6c10
explosion_paso:		; Al cuarto cuadro, si estaba clavada (paso >= 3), sonido 6 y rompe su casilla (0x6D53) [b02:8E48]
	cp 004h		;6c13
	jr nz,L_6C2C		;6c15
	ld a,(iy+005h)		;6c17   ; +0x05 paso (0 nuevo, 1 vuela, 2-3 clavado, 4 sobre otro)
	cp 003h		;6c1a
	jr c,L_6C2C		;6c1c
	ld a,006h		;6c1e
	call pide_sonido		;6c20   ; pide_sonido: Efecto A
	ld l,(iy+00ch)		;6c23   ; +0x0C casilla clavada (baja)
	ld h,(iy+003h)		;6c26   ; +0x03 casilla clavada (alta)
	call rompe_casilla		;6c29   ; rompe_casilla: Quita la casilla HL y rehace los bordes de las de alrededor con el jue
L_6C2C:
	inc (iy+006h)		;6c2c   ; parpadeo de dibujo 0x74 / 0x78 cada 4 cuadros
	dec (iy+008h)		;6c2f   ; +0x08 vida
	jp z,tiro_fuera		;6c32   ; tiro_fuera: El tiro se acaba
	ld a,(iy+008h)		;6c35   ; +0x08 vida
	and 004h		;6c38
	add a,074h		;6c3a
	ld (iy+002h),a		;6c3c   ; +0x02 dibujo
	ld a,(iy+00ah)		;6c3f   ; +0x0A Y
	ld (iy+000h),a		;6c42   ; +0x00 Y del sprite
	ld a,(iy+00bh)		;6c45   ; +0x0B X
	ld (iy+001h),a		;6c48   ; +0x01 X del sprite
	ld b,(ix+00bh)		;6c4b   ; si el jugador esta a menos de 14 puntos (en X y en Y, contando su altura), muere (0xBD6B = 1); la 0x16 no mata
	sub b			;6c4e
	cp 0f2h		;6c4f
	jr nc,L_6C58		;6c51
	cp 00eh		;6c53
	jp nc,L_681D		;6c55
L_6C58:
	ld a,(ix+00ah)		;6c58   ; +0x0A Y de los pies
	sub 010h		;6c5b
	ld b,a			;6c5d
	ld a,(iy+00ah)		;6c5e   ; +0x0A Y
	sub b			;6c61
	cp 0f2h		;6c62
	jr nc,L_6C6B		;6c64
	cp 00eh		;6c66
	jp nc,L_681D		;6c68
L_6C6B:
	ld a,(iy+004h)		;6c6b   ; +0x04 tipo (0x10 + objeto)
	cp 016h		;6c6e
	jp z,L_681D		;6c70
	ld a,001h		;6c73
	ld (0bd6bh),a		;6c75   ; 0xBD6B vida perdida o tiempo acabado
	jp L_681D		;6c78
tiro_rebota:		; Tipo 0x17 (choco con una casilla 0xE0-0xEF): cae en diagonal 8 cuadros y se va [b02:8EB0]
	ld a,(iy+007h)		;6c7b   ; +0x07 direccion (0 izq, 1 der, 2 arriba, 3 abajo)
	and a			;6c7e
	jr nz,L_6C89		;6c7f
	inc (iy+00ah)		;6c81   ; +0x0A Y
	inc (iy+00bh)		;6c84   ; +0x0B X
	jr L_6CA1		;6c87
L_6C89:
	cp 001h		;6c89
	jr nz,L_6C95		;6c8b
	inc (iy+00ah)		;6c8d   ; +0x0A Y
	dec (iy+00bh)		;6c90   ; +0x0B X
	jr L_6CA1		;6c93
L_6C95:
	cp 002h		;6c95
	jr nz,L_6C9E		;6c97
	inc (iy+00ah)		;6c99   ; +0x0A Y
	jr L_6CA1		;6c9c
L_6C9E:
	dec (iy+00ah)		;6c9e   ; +0x0A Y
L_6CA1:
	ld a,(iy+00ah)		;6ca1   ; +0x0A Y
	cp 018h		;6ca4
	jp c,tiro_fuera		;6ca6   ; tiro_fuera: El tiro se acaba
	cp 0d8h		;6ca9
	jp nc,tiro_fuera		;6cab   ; tiro_fuera: El tiro se acaba
	inc (iy+006h)		;6cae   ; +0x06 cuadros
	ld a,(iy+006h)		;6cb1   ; +0x06 cuadros
	cp 008h		;6cb4
	jp nc,tiro_fuera		;6cb6   ; tiro_fuera: El tiro se acaba
	ld a,(iy+00bh)		;6cb9   ; +0x0B X
	ld (iy+001h),a		;6cbc   ; +0x01 X del sprite
	ld a,(iy+00ah)		;6cbf   ; +0x0A Y
	ld (iy+000h),a		;6cc2   ; +0x00 Y del sprite
	jp L_681D		;6cc5

; ----------------------------------------------------------------------
; ===== Las paredes que se rompen =====
; ----------------------------------------------------------------------
pared_pisada:		; Tiro clavado y pisado (+0x0D): paso 3 -> la pared se agrieta (sus 2 x 2 casillas + 0x10); paso 4 -> se rompe [b02:8EFD]
	ld a,(iy+005h)		;6cc8   ; +0x05 paso (0 nuevo, 1 vuela, 2-3 clavado, 4 sobre otro)
	cp 003h		;6ccb   ; paso 3: agrietar; 4: romper
	jr nz,pared_rompe		;6ccd
	ld a,(iy+00dh)		;6ccf   ; +0x0D lo pisan
	and a			;6cd2   ; sin pisar, nada
	ret z			;6cd3
	ld a,(iy+004h)		;6cd4   ; el tipo 0x12 no agrieta
	cp 012h		;6cd7   ; el 0x12 no
	ret z			;6cd9
	ld (iy+00dh),000h		;6cda   ; +0x0D lo pisan
	inc (iy+005h)		;6cde   ; +0x05 paso (0 nuevo, 1 vuela, 2-3 clavado, 4 sobre otro)
	ld l,(iy+00ch)		;6ce1   ; la casilla (+3, +0x0C) y su juego de letras (el bit 7 de la de 0x1000 mas alla)
	ld h,(iy+003h)		;6ce4   ; +0x03 casilla clavada (alta)
	push hl			;6ce7   ; la casilla clavada
	ld a,(hl)			;6ce8
	sub 050h		;6ce9   ; el tipo de pared (casilla - 0x50)
	ld b,a			;6ceb
	ld de,01000h		;6cec   ; + 2 si el bit 7 de su Y de letras (otro juego)
	add hl,de			;6cef
	ld a,(hl)			;6cf0
	and 080h		;6cf1
	rlca			;6cf3
	rlca			;6cf4
	add a,b			;6cf5
	ld b,a			;6cf6
	pop hl			;6cf7
	push hl			;6cf8   ; las cuatro casillas del bloque + 0x10, + 0x11, + 0x12, + 0x13: el dibujo agrietado
	ld a,(hl)			;6cf9   ; las cuatro casillas del bloque, + 0x10: el dibujo agrietado
	add a,010h		;6cfa
	ld (hl),a			;6cfc
	inc hl			;6cfd   ; la de la derecha + 1
	inc a			;6cfe
	ld (hl),a			;6cff
	ld de,0001fh		;6d00
	add hl,de			;6d03
	inc a			;6d04
	ld (hl),a			;6d05
	inc hl			;6d06
	inc a			;6d07
	ld (hl),a			;6d08
	pop hl			;6d09
	ld de,06f07h		;6d0a   ; su dibujo de 0x6F07, en la pantalla (casilla = 0x340 - (0xCB00 - sitio))
	ld a,b			;6d0d
	add a,e			;6d0e
	jr nc,L_6D12		;6d0f
	inc d			;6d11
L_6D12:
	ld e,a			;6d12   ; el puntero al dibujo agrietado de este tipo
	ld a,(de)			;6d13
	ld c,a			;6d14
	inc de			;6d15
	ld a,(de)			;6d16
	ld d,a			;6d17
	ld e,c			;6d18
	push de			;6d19   ; la casilla de la pantalla: 0x340 - (0xCB00 - sitio)
	ex de,hl			;6d1a
	ld hl,0cb00h		;6d1b   ; el mapa: la fila de abajo del todo
	and a			;6d1e
	sbc hl,de		;6d1f
	ex de,hl			;6d21
	ld hl,00340h		;6d22
	and a			;6d25
	sbc hl,de		;6d26
	ld a,h			;6d28   ; sin salirse de los 0x400
	and 003h		;6d29
	ld h,a			;6d2b
	pop de			;6d2c
	xor a			;6d2d   ; pagina 0
	ld (0bd7ch),a		;6d2e
	call dibujo_letras		;6d31   ; dibujo_letras: Un dibujo de letras en la casilla HL
	ld a,001h		;6d34   ; sonido 1; Cy = 0: el tiro sigue
	call pide_sonido		;6d36   ; pide_sonido: Efecto A
	and a			;6d39   ; Cy = 0
	ret			;6d3a
pared_rompe:		; Paso 4 y pisado: la pared se rompe (0x6D53) [b02:8F70]
	cp 004h		;6d3b
	ret nz			;6d3d
	ld a,(iy+00dh)		;6d3e   ; +0x0D lo pisan
	and a			;6d41
	ret z			;6d42
	ld a,(iy+004h)		;6d43   ; +0x04 tipo (0x10 + objeto)
	cp 012h		;6d46
	ret z			;6d48
	ld (iy+00dh),000h		;6d49   ; +0x0D lo pisan
	ld l,(iy+00ch)		;6d4d   ; +0x0C casilla clavada (baja)
	ld h,(iy+003h)		;6d50   ; +0x03 casilla clavada (alta)
rompe_casilla:		; Quita la casilla HL y rehace los bordes de las de alrededor con el juego de la decena de fases (0x6F4F; contrarreloj 0x6F5B) [b02:8F88]
	push hl			;6d53
	call orden_letras		;6d54   ; orden_letras: Copia en 0xBDA0 la orden de b0
	ld a,(0bc19h)		;6d57   ; 0xBC19 fase de bonificacion (contrarreloj)
	and a			;6d5a
	jr z,L_6D62		;6d5b
	ld de,06f5bh		;6d5d
	jr L_6D7C		;6d60
L_6D62:
	ld a,(0bc10h)		;6d62   ; 0xBC10 fase (0-0x33)
	ld c,000h		;6d65
	ld b,00ah		;6d67
L_6D69:
	sub b			;6d69
	jr c,L_6D6F		;6d6a
	inc c			;6d6c
	jr L_6D69		;6d6d
L_6D6F:
	ld a,c			;6d6f
	add a,a			;6d70
	ld hl,06f4fh		;6d71
	add a,l			;6d74   ; HL + A
	jr nc,L_6D78		;6d75
	inc h			;6d77   ; acarreo
L_6D78:
	ld l,a			;6d78
	ld e,(hl)			;6d79
	inc hl			;6d7a
	ld d,(hl)			;6d7b
L_6D7C:
	ld a,(de)			;6d7c   ; el primer byte del juego: la Y de las letras
	ld (0bc32h),a		;6d7d   ; 0xBC32 Y de las letras en la pagina 3
	pop hl			;6d80   ; la casilla de arriba a la izquierda
	push hl			;6d81   ; guarda la casilla
	inc de			;6d82
	push de			;6d83   ; y el juego
	call borde_arriba_izq		;6d84   ; las nueve casillas del 3 x 3, cada una con su regla (0x6DD2 ... 0x6E9D)
	pop de			;6d87
	pop hl			;6d88
	inc hl			;6d89   ; la de arriba
	push hl			;6d8a
	push de			;6d8b
	call borde_arriba		;6d8c   ; borde_arriba: Casilla de arriba
	pop de			;6d8f
	pop hl			;6d90
	inc hl			;6d91   ; la de arriba a la derecha
	push hl			;6d92
	push de			;6d93
	call borde_arriba_der		;6d94   ; borde_arriba_der: Casilla de arriba a la derecha
	pop de			;6d97
	pop hl			;6d98
	ld bc,0001eh		;6d99   ; fila siguiente: 30 mas (la de la izquierda)
	add hl,bc			;6d9c   ; + 30: la fila de abajo, a la izquierda
	push hl			;6d9d
	push de			;6d9e
	call borde_izq		;6d9f   ; borde_izq: Casilla de la izquierda
	pop de			;6da2
	pop hl			;6da3
	inc hl			;6da4   ; la del centro
	push hl			;6da5
	push de			;6da6
	call borde_centro		;6da7   ; borde_centro: La del centro
	pop de			;6daa
	pop hl			;6dab
	inc hl			;6dac   ; la de la derecha
	push hl			;6dad
	push de			;6dae
	call borde_der		;6daf   ; borde_der: Casilla de la derecha
	pop de			;6db2
	pop hl			;6db3
	ld bc,0001eh		;6db4   ; fila siguiente: abajo a la izquierda
	add hl,bc			;6db7
	push hl			;6db8
	push de			;6db9
	call borde_abajo_izq		;6dba   ; borde_abajo_izq: Abajo a la izquierda
	pop de			;6dbd
	pop hl			;6dbe
	inc hl			;6dbf   ; abajo
	push hl			;6dc0
	push de			;6dc1
	call borde_abajo		;6dc2   ; borde_abajo: Abajo
	pop de			;6dc5
	pop hl			;6dc6
	inc hl			;6dc7   ; abajo a la derecha
	call borde_abajo_der		;6dc8   ; borde_abajo_der: Abajo a la derecha
	ld a,001h		;6dcb   ; sonido 1; Cy = 1: el tiro se acaba
	call pide_sonido		;6dcd   ; pide_sonido: Efecto A
	scf			;6dd0   ; Cy = 1
	ret			;6dd1
borde_arriba_izq:		; Casilla de arriba a la izquierda: el dibujo segun las paredes de alrededor (0, +1, +2 o +3 en el juego) [b02:9007]
	push hl			;6dd2
	push de			;6dd3
	dec hl			;6dd4
	ld c,(hl)			;6dd5
	ld de,0ffe0h		;6dd6
	add hl,de			;6dd9
	ld e,(hl)			;6dda
	inc hl			;6ddb
	ld d,(hl)			;6ddc
	ld a,e			;6ddd
	cp 050h		;6dde   ; pared? (las casillas de 0x50 en adelante)
	jr nc,borde_1		;6de0
	ld a,d			;6de2
	cp 050h		;6de3   ; pared? (las casillas de 0x50 en adelante)
	jr nc,borde_2		;6de5
	ld a,c			;6de7
	cp 050h		;6de8   ; pared? (las casillas de 0x50 en adelante)
	jr nc,borde_3		;6dea
	pop de			;6dec
pon_borde:		; Pone el dibujo DE en la casilla HL si cambia [b02:9022]
	pop hl			;6ded
pon_borde_sin_pila:		; (sin la pila) [b02:9023]
	ld a,(de)			;6dee
	cp (hl)			;6def
	ret z			;6df0
	ld (hl),a			;6df1
	push hl			;6df2
	ld bc,01000h		;6df3
	add hl,bc			;6df6
	ld a,(0bc32h)		;6df7   ; 0xBC32 Y de las letras en la pagina 3
	ld (hl),a			;6dfa
	pop hl			;6dfb
	jp pinta_casilla		;6dfc   ; pinta_casilla: Pinta la casilla del mapa DE en la pantalla
borde_2:		; Dibujo +2 [b02:9034]
	ld a,c			;6dff
	cp 050h		;6e00   ; pared? (las casillas de 0x50 en adelante)
	jr nc,borde_1		;6e02
	pop de			;6e04
	inc de			;6e05
	inc de			;6e06
	jr pon_borde		;6e07
borde_3:		; Dibujo +3 [b02:903E]
	pop de			;6e09
	inc de			;6e0a
	inc de			;6e0b
	inc de			;6e0c
	jr pon_borde		;6e0d
borde_1:		; Dibujo +1 [b02:9044]
	pop de			;6e0f
	inc de			;6e10
	jr pon_borde		;6e11
borde_arriba:		; Casilla de arriba (juego + 4) [b02:9048]
	push hl			;6e13
	ld bc,0ffe0h		;6e14   ; la casilla de encima (32 menos)
	add hl,bc			;6e17
	ld a,e			;6e18   ; el dibujo + 4: los del borde de arriba
	add a,004h		;6e19
	jr nc,L_6E1E		;6e1b
	inc d			;6e1d
L_6E1E:
	ld e,a			;6e1e
	ld a,(hl)			;6e1f
	cp 050h		;6e20   ; pared? (las casillas de 0x50 en adelante)
	jr c,pon_borde		;6e22
	inc de			;6e24
	jr pon_borde		;6e25
borde_arriba_der:		; Casilla de arriba a la derecha (solo si no es pared ni de las que no se tocan, 0x6EE7) [b02:905C]
	ld a,(hl)			;6e27
	cp 050h		;6e28   ; pared? (las casillas de 0x50 en adelante)
	ret nc			;6e2a
	call no_se_toca		;6e2b   ; no_se_toca: Cy = 1 si la casilla es de la familia
	ret c			;6e2e
	push hl			;6e2f
	ld bc,0ffe0h		;6e30
	add hl,bc			;6e33
	ld c,(hl)			;6e34
	dec hl			;6e35
	ld b,(hl)			;6e36
	ld a,b			;6e37
	cp 050h		;6e38   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_6E42		;6e3a
	ld a,c			;6e3c
	cp 050h		;6e3d   ; pared? (las casillas de 0x50 en adelante)
	jr c,pon_borde		;6e3f
	inc de			;6e41
L_6E42:
	inc de			;6e42
	jr pon_borde		;6e43
borde_izq:		; Casilla de la izquierda [b02:907A]
	push hl			;6e45
	ld a,e			;6e46
	add a,004h		;6e47
	jr nc,L_6E4C		;6e49
	inc d			;6e4b
L_6E4C:
	ld e,a			;6e4c
	dec hl			;6e4d
	ld a,(hl)			;6e4e
	cp 050h		;6e4f   ; pared? (las casillas de 0x50 en adelante)
	jr c,pon_borde		;6e51
	inc de			;6e53
	jr pon_borde		;6e54
borde_centro:		; La del centro [b02:908B]
	jr pon_borde_sin_pila		;6e56
borde_der:		; Casilla de la derecha [b02:908D]
	ld a,(hl)			;6e58
	cp 050h		;6e59   ; pared? (las casillas de 0x50 en adelante)
	ret nc			;6e5b
	call no_se_toca		;6e5c   ; no_se_toca: Cy = 1 si la casilla es de la familia
	ret c			;6e5f
	ld a,e			;6e60
	add a,004h		;6e61
	jr nc,L_6E66		;6e63
	inc d			;6e65
L_6E66:
	ld e,a			;6e66
	jr pon_borde_sin_pila		;6e67
borde_abajo_izq:		; Abajo a la izquierda [b02:909E]
	ld a,(hl)			;6e69
	cp 050h		;6e6a   ; pared? (las casillas de 0x50 en adelante)
	ret nc			;6e6c
	call no_se_toca		;6e6d   ; no_se_toca: Cy = 1 si la casilla es de la familia
	ret c			;6e70
	push hl			;6e71
	dec hl			;6e72
	ld a,(hl)			;6e73
	ld bc,0ffe0h		;6e74
	add hl,bc			;6e77
	ld b,(hl)			;6e78
	ld c,a			;6e79
	ld a,b			;6e7a
	cp 050h		;6e7b   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_6E87		;6e7d
	ld a,c			;6e7f
	cp 050h		;6e80   ; pared? (las casillas de 0x50 en adelante)
	jp c,pon_borde		;6e82   ; pon_borde: Pone el dibujo DE en la casilla HL si cambia
	inc de			;6e85
	inc de			;6e86
L_6E87:
	inc de			;6e87
	jp pon_borde		;6e88   ; pon_borde: Pone el dibujo DE en la casilla HL si cambia
borde_abajo:		; Abajo [b02:90C0]
	ld a,(hl)			;6e8b
	cp 050h		;6e8c   ; pared? (las casillas de 0x50 en adelante)
	ret nc			;6e8e
	call no_se_toca		;6e8f   ; no_se_toca: Cy = 1 si la casilla es de la familia
	ret c			;6e92
	ld a,e			;6e93
	add a,004h		;6e94
	jr nc,L_6E99		;6e96
	inc d			;6e98
L_6E99:
	ld e,a			;6e99
	jp pon_borde_sin_pila		;6e9a   ; pon_borde_sin_pila
borde_abajo_der:		; Abajo a la derecha [b02:90D2]
	ld a,(hl)			;6e9d
	cp 050h		;6e9e   ; pared? (las casillas de 0x50 en adelante)
	ret nc			;6ea0
	call no_se_toca		;6ea1   ; no_se_toca: Cy = 1 si la casilla es de la familia
	ret c			;6ea4
	push hl			;6ea5
	dec hl			;6ea6
	ld a,(hl)			;6ea7
	ld bc,0ffe1h		;6ea8
	add hl,bc			;6eab
	ld c,(hl)			;6eac
	ld b,a			;6ead
	cp 050h		;6eae   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_6EBF		;6eb0
	ld a,c			;6eb2
	cp 050h		;6eb3   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_6EBA		;6eb5
	jp pon_borde		;6eb7   ; pon_borde: Pone el dibujo DE en la casilla HL si cambia
L_6EBA:
	inc de			;6eba
	inc de			;6ebb
	jp pon_borde		;6ebc   ; pon_borde: Pone el dibujo DE en la casilla HL si cambia
L_6EBF:
	ld a,c			;6ebf
	cp 050h		;6ec0   ; pared? (las casillas de 0x50 en adelante)
	jr nc,L_6ECA		;6ec2
	inc de			;6ec4
	inc de			;6ec5
	inc de			;6ec6
	jp pon_borde		;6ec7   ; pon_borde: Pone el dibujo DE en la casilla HL si cambia
L_6ECA:
	inc de			;6eca
	jp pon_borde		;6ecb   ; pon_borde: Pone el dibujo DE en la casilla HL si cambia
pinta_casilla:		; Pinta la casilla del mapa DE en la pantalla (0x4F68), con la Y de letras de 0xBC32 guardada 0x1000 mas alla [b02:9103]
	ld a,(de)			;6ece
	ld b,a			;6ecf
	ex de,hl			;6ed0
	ld hl,0cb00h		;6ed1   ; el mapa: la fila de abajo del todo
	and a			;6ed4
	sbc hl,de		;6ed5
	ex de,hl			;6ed7
	ld hl,00340h		;6ed8
	and a			;6edb
	sbc hl,de		;6edc
	ld a,h			;6ede
	and 003h		;6edf
	ld h,a			;6ee1
	ld a,b			;6ee2
	call letra		;6ee3   ; letra: La letra A en la casilla HL
	ret			;6ee6
no_se_toca:		; Cy = 1 si la casilla es de la familia (nibble alto) que esta tanda de musica deja quieta (b02:9136) [b02:911C, la rutina cambia en el disco]
	push hl			;6ee7
	push af			;6ee8
	ld a,(0bc12h)		;6ee9   ; 0xBC12 tanda de musica de la fase
	ld hl,06f01h		;6eec
	add a,l			;6eef   ; HL + A
	jr nc,L_6EF3		;6ef0
	inc h			;6ef2   ; acarreo
L_6EF3:
	ld l,a			;6ef3
	ld b,(hl)			;6ef4
	pop af			;6ef5
	and 0f0h		;6ef6
	cp b			;6ef8
	jr z,L_6EFE		;6ef9
	pop hl			;6efb
	and a			;6efc   ; Cy = 0
	ret			;6efd
L_6EFE:
	pop hl			;6efe
	scf			;6eff   ; Cy = 1
	ret			;6f00

; ----------------------------------------------------------------------
; DATOS familia_quieta: La familia de casillas quieta de cada tanda (6),
;   no_se_toca (0x6EEC) [b02:9136]
;   0x6f01..0x6f07  (6 bytes)
DATA_familia_quieta:
	defb 020h,030h,040h,020h,030h,040h	; 6f01

; ----------------------------------------------------------------------
; DATOS dibujos_grieta: Punteros a los dibujos 2 x 2 de las paredes agrietadas
;   (por tipo de pared), pared_pisada (0x6D0A) [b02:913C]
;   0x6f07..0x6f4f  (72 bytes)
DATA_dibujos_grieta:
	defb 017h,06fh,01eh,06fh,025h,06fh,02ch,06fh,033h,06fh,03ah,06fh,041h,06fh,048h,06fh	; 6f07  .o.o%o,o3o:oAoHo
	defb 041h,002h,002h,060h,061h,062h,063h,081h,002h,002h,060h,061h,062h,063h,041h,002h	; 6f17  A..`abc...`abcA.
	defb 002h,064h,065h,066h,067h,081h,002h,002h,064h,065h,066h,067h,041h,002h,002h,068h	; 6f27  .defg...defgA..h
	defb 069h,06ah,06bh,081h,002h,002h,068h,069h,06ah,06bh,041h,002h,002h,06ch,06dh,06eh	; 6f37  ijk...hijkA..lmn
	defb 06fh,081h,002h,002h,06ch,06dh,06eh,06fh	; 6f47  o...lmno

; ----------------------------------------------------------------------
; DATOS juegos_borde: Los juegos de bordes de cada decena de fases (6
;   punteros), L_6D6F [b02:9184]
;   0x6f4f..0x6f5b  (12 bytes)
DATA_juegos_borde:
	defb 062h,06fh,069h,06fh,070h,06fh,077h,06fh,07eh,06fh,05bh,06fh	; 6f4f  boiopowo~o[o

; ----------------------------------------------------------------------
; DATOS juego_borde_datos: Los juegos: Y de letras y los dibujos de cada borde
;   [b02:9190]
;   0x6f5b..0x6f85  (42 bytes)
DATA_juego_borde_datos:
	defb 080h,014h,018h,017h,01dh,015h,019h,040h,002h,006h,003h,007h,002h,006h,040h,00ah	; 6f5b  .......@......@.
	defb 00fh,00eh,00bh,00ah,00fh,080h,007h,003h,002h,006h,007h,003h,080h,012h,01ah,01eh	; 6f6b  ................
	defb 01fh,013h,01bh,080h,00ah,00eh,00bh,00fh,00ah,00eh	; 6f7b  ..........

; ======================================================================
; CODIGO 0x6f85..0x723b  (694 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== Dibujos hechos de letras =====
; ----------------------------------------------------------------------
dibuja_guion:		; Dibuja un guion de piezas (DE) hasta 0xFF; 0xFE nn nn: llama a otro guion [b02:91BA]
	ld a,(de)			;6f85
	inc de			;6f86
	cp 0ffh		;6f87
	ret z			;6f89
	cp 0feh		;6f8a
	jr z,guion_llamada		;6f8c
	call pieza		;6f8e   ; pieza: Una pieza
	jr dibuja_guion		;6f91
guion_llamada:		; El guion de la direccion que sigue, y vuelve [b02:91C8]
	ld a,(de)			;6f93   ; el puntero al guion llamado
	inc de			;6f94
	ld l,a			;6f95
	ld a,(de)			;6f96
	inc de			;6f97
	ld h,a			;6f98
	push de			;6f99   ; guarda donde sigue este
	ex de,hl			;6f9a
L_6F9B:
	ld a,(de)			;6f9b
	inc de			;6f9c
	cp 0ffh		;6f9d
	jr z,L_6FA6		;6f9f
	call pieza		;6fa1   ; pieza: Una pieza
	jr L_6F9B		;6fa4
L_6FA6:
	pop de			;6fa6
	jr dibuja_guion		;6fa7
pieza:		; Una pieza: fila (A, con el bit 7 = repetida en mosaico) y columna; el dibujo de DE; la repite filas x columnas [b02:91DE]
	cp 080h		;6fa9
	jr c,pieza_simple		;6fab
	sub 080h		;6fad   ; repetida: fila, sitio en el mapa (0x70C5), dibujo, veces en alto y en ancho
	call sitio_en_mapa		;6faf   ; sitio_en_mapa: HL = 0xC000 + fila A * 32 + columna
	ld (0bd81h),hl		;6fb2   ; 0xBD81 pieza: sitio de la fila
	ld a,(de)			;6fb5
	inc de			;6fb6
	ld l,a			;6fb7
	ld a,(de)			;6fb8
	inc de			;6fb9
	ld h,a			;6fba
	ld (0bd73h),de		;6fbb   ; 0xBD73 donde sigue el guion
	ex de,hl			;6fbf
	ld a,(de)			;6fc0   ; bit 0 del primer byte: letras normales (0x4F4D) o las de 0x98 (0x4F5F)
	push de			;6fc1
	and 001h		;6fc2
	and a			;6fc4
	jr nz,L_6FCC		;6fc5
	call orden_letras_98		;6fc7   ; orden_letras_98: La misma con la Y de origen 0x98
	jr L_6FCF		;6fca
L_6FCC:
	call orden_letras		;6fcc   ; orden_letras: Copia en 0xBDA0 la orden de b0
L_6FCF:
	pop de			;6fcf
	ld a,(de)			;6fd0
	inc de			;6fd1
	and 0f0h		;6fd2
	ld (0bc32h),a		;6fd4   ; 0xBC32 Y de las letras en la pagina 3
	ld a,(de)			;6fd7
	inc de			;6fd8
	ld (0bd71h),a		;6fd9   ; 0xBD71 pieza: filas que quedan
	ld (0bd75h),a		;6fdc   ; 0xBD75 alto del dibujo
	ld (0bd85h),a		;6fdf   ; 0xBD85 filas del dibujo que quedan
	ld a,(de)			;6fe2
	inc de			;6fe3
	ld (0bd72h),a		;6fe4   ; 0xBD72 pieza: columnas
	ld (0bd76h),a		;6fe7   ; 0xBD76 ancho del dibujo
	ld (0bd77h),de		;6fea   ; 0xBD77 principio del dibujo
	ld (0bd83h),de		;6fee   ; 0xBD83 fila del dibujo
	jp pieza_filas		;6ff2   ; pieza_filas: Fila a fila
pieza_simple:		; Pieza de una vez: alto, ancho y el dibujo [b02:922A]
	call sitio_en_mapa		;6ff5   ; sitio_en_mapa: HL = 0xC000 + fila A * 32 + columna
	ld (0bd81h),hl		;6ff8   ; 0xBD81 pieza: sitio de la fila
	ld a,(de)			;6ffb
	inc de			;6ffc
	ld (0bd71h),a		;6ffd   ; 0xBD71 pieza: filas que quedan
	ld a,(de)			;7000
	inc de			;7001
	ld (0bd72h),a		;7002   ; 0xBD72 pieza: columnas
	ld a,(de)			;7005
	inc de			;7006
	ld l,a			;7007
	ld a,(de)			;7008
	inc de			;7009
	ld (0bd73h),de		;700a   ; 0xBD73 donde sigue el guion
	ld h,a			;700e
	ex de,hl			;700f
	ld a,(de)			;7010
	push de			;7011
	and 001h		;7012
	and a			;7014
	jr nz,L_701C		;7015
	call orden_letras_98		;7017   ; orden_letras_98: La misma con la Y de origen 0x98
	jr L_701F		;701a
L_701C:
	call orden_letras		;701c   ; orden_letras: Copia en 0xBDA0 la orden de b0
L_701F:
	pop de			;701f
	ld a,(de)			;7020
	inc de			;7021
	and 0f0h		;7022
	ld (0bc32h),a		;7024   ; 0xBC32 Y de las letras en la pagina 3
	ld a,(de)			;7027
	inc de			;7028
	ld (0bd75h),a		;7029   ; 0xBD75 alto del dibujo
	ld (0bd85h),a		;702c   ; 0xBD85 filas del dibujo que quedan
	ld a,(de)			;702f
	inc de			;7030
	ld (0bd76h),a		;7031   ; 0xBD76 ancho del dibujo
	ld (0bd77h),de		;7034   ; 0xBD77 principio del dibujo
	ld (0bd83h),de		;7038   ; 0xBD83 fila del dibujo
pieza_filas:		; Fila a fila: las letras del dibujo (0 = hueco) en la pantalla y en el mapa [b02:9271]
	ld hl,(0bd81h)		;703c   ; 0xBD81 pieza: sitio de la fila
	ld a,(0bd72h)		;703f   ; 0xBD72 pieza: columnas
	ld b,a			;7042
L_7043:
	ld de,(0bd83h)		;7043   ; 0xBD83 fila del dibujo
	ld a,(0bd76h)		;7047   ; 0xBD76 ancho del dibujo
	ld c,a			;704a
L_704B:
	ld a,(de)			;704b   ; 0: hueco, no se pinta
	and a			;704c
	jr z,L_705C		;704d
	push hl			;704f
	push de			;7050
	push bc			;7051
	ld hl,(0bd87h)		;7052   ; la casilla de la pantalla
	ld a,(de)			;7055
	call letra		;7056   ; letra: La letra A en la casilla HL
	pop bc			;7059   ; vuelve
	pop de			;705a
	pop hl			;705b
L_705C:
	inc de			;705c   ; letra siguiente del dibujo y casilla siguiente
	inc hl			;705d
	push hl			;705e
	ld hl,(0bd87h)		;705f   ; 0xBD87 casilla
	inc hl			;7062
	ld (0bd87h),hl		;7063   ; 0xBD87 casilla
	pop hl			;7066
	dec b			;7067   ; quedan columnas?
	jr z,pieza_otra_vez		;7068
	dec c			;706a   ; mas del dibujo en esta fila?
	jr nz,L_704B		;706b
	ld de,(0bd77h)		;706d   ; 0xBD77 principio del dibujo
	jr L_7043		;7071
pieza_otra_vez:		; Repite el mosaico en ancho o en alto [b02:92A8]
	ld a,(0bd71h)		;7073   ; 0xBD71 pieza: filas que quedan
	dec a			;7076
	ld (0bd71h),a		;7077   ; 0xBD71 pieza: filas que quedan
	and a			;707a
	jr nz,L_7082		;707b
	ld de,(0bd73h)		;707d   ; 0xBD73 donde sigue el guion
	ret			;7081
L_7082:
	dec c			;7082
	jr z,L_7088		;7083
	inc de			;7085
	jr L_7082		;7086
L_7088:
	ld (0bd83h),de		;7088   ; donde sigue el dibujo
	ld a,(0bd85h)		;708c   ; filas de la repeticion
	dec a			;708f
	ld (0bd85h),a		;7090   ; 0xBD85 filas del dibujo que quedan
	and a			;7093   ; acabadas: vuelve a empezar el dibujo
	jr z,L_70B4		;7094
L_7096:
	ld hl,(0bd81h)		;7096   ; fila siguiente: 32 casillas mas en el mapa...
	push de			;7099
	ld de,00020h		;709a
	add hl,de			;709d
	pop de			;709e
	ld (0bd81h),hl		;709f   ; 0xBD81 pieza: sitio de la fila
	ld hl,(0bd89h)		;70a2   ; ...y en la pantalla
	push de			;70a5
	ld de,00020h		;70a6
	add hl,de			;70a9
	pop de			;70aa
	ld (0bd89h),hl		;70ab   ; 0xBD89 casilla de la fila
	ld (0bd87h),hl		;70ae   ; 0xBD87 casilla
	jp pieza_filas		;70b1   ; pieza_filas: Fila a fila
L_70B4:
	ld a,(0bd75h)		;70b4   ; 0xBD75 alto del dibujo
	ld (0bd85h),a		;70b7   ; 0xBD85 filas del dibujo que quedan
	ld de,(0bd77h)		;70ba   ; 0xBD77 principio del dibujo
	ld (0bd83h),de		;70be   ; 0xBD83 fila del dibujo
	jp L_7096		;70c2
sitio_en_mapa:		; HL = 0xC000 + fila A * 32 + columna (DE); y su casilla en pantalla en 0xBD87/0xBD89 (con la pagina 0xBD7C) [b02:92FA]
	ld hl,0c000h		;70c5   ; el mapa empieza en 0xC000
	and a			;70c8
	ld c,a			;70c9   ; A filas x 32
	jr z,L_70D5		;70ca
	ld b,a			;70cc
	push de			;70cd
	ld de,00020h		;70ce
L_70D1:
	add hl,de			;70d1
	djnz L_70D1		;70d2
	pop de			;70d4
L_70D5:
	ld a,(de)			;70d5
	inc de			;70d6
	ld b,a			;70d7
	add a,l			;70d8   ; HL + A
	jr nc,L_70DC		;70d9
	inc h			;70db   ; acarreo
L_70DC:
	ld l,a			;70dc   ; + la columna
	push hl			;70dd
	ld hl,00000h		;70de   ; la casilla de pantalla: la pagina (0xBD7C) en H
	ld a,(0bd7ch)		;70e1   ; 0xBD7C pagina de la pantalla
	add a,h			;70e4
	ld h,a			;70e5
	ld a,c			;70e6   ; + filas x 32
	and a			;70e7
	jr z,L_70F5		;70e8
	ld c,b			;70ea
	ld b,a			;70eb
	push de			;70ec
	ld de,00020h		;70ed
L_70F0:
	add hl,de			;70f0
	djnz L_70F0		;70f1
	pop de			;70f3
	ld b,c			;70f4
L_70F5:
	ld a,l			;70f5
	add a,b			;70f6
	jr nc,L_70FA		;70f7
	inc h			;70f9
L_70FA:
	ld l,a			;70fa
	ld (0bd89h),hl		;70fb   ; 0xBD89 casilla de la fila
	ld (0bd87h),hl		;70fe   ; 0xBD87 casilla
	pop hl			;7101
	ret			;7102
dibujo_letras:		; Un dibujo de letras en la casilla HL: byte de cabecera (Y de las letras y juego), alto, ancho y las letras (0 = hueco) [b02:9338]
	ld a,(0bd7ch)		;7103   ; 0xBD7C pagina de la pantalla
	ld b,a			;7106
	ld a,h			;7107   ; la pagina (0xBD7C) en H; 0xBD7E sus bits
	add a,b			;7108
	and 00fh		;7109
	ld h,a			;710b
	and 00ch		;710c
	ld (0bd7eh),a		;710e   ; 0xBD7E bits de la pagina
	ld a,(de)			;7111
	and 0f0h		;7112
	ld (0bc32h),a		;7114   ; 0xBC32 Y de las letras en la pagina 3
	ld a,(de)			;7117
	inc de			;7118
	and 00fh		;7119
	jr nz,L_7122		;711b
	call orden_letras_98		;711d   ; orden_letras_98: La misma con la Y de origen 0x98
	jr L_7125		;7120
L_7122:
	call orden_letras		;7122   ; orden_letras: Copia en 0xBDA0 la orden de b0
L_7125:
	ld a,(de)			;7125
	inc de			;7126
	ld b,a			;7127
	ld a,(de)			;7128
	inc de			;7129
	ld (0bd71h),a		;712a   ; 0xBD71 ancho del dibujo
L_712D:
	ld a,(0bd71h)		;712d   ; una fila de letras
	ld c,a			;7130
	push hl			;7131
L_7132:
	ld a,(de)			;7132
	and a			;7133
	jr z,L_713D		;7134
	push hl			;7136
	push de			;7137
	call letra		;7138   ; letra: La letra A en la casilla HL
	pop de			;713b
	pop hl			;713c
L_713D:
	inc de			;713d   ; letra y casilla siguientes
	inc hl			;713e
	dec c			;713f   ; el ancho
	jr nz,L_7132		;7140
	pop hl			;7142
	push de			;7143   ; fila siguiente (32 casillas)
	ld de,00020h		;7144   ; fila siguiente (32 casillas)
	add hl,de			;7147
	ld a,h			;7148   ; sin salirse de los 0x400 de la pantalla
	and 003h		;7149
	ld h,a			;714b
	ld a,(0bd7eh)		;714c   ; con la pagina de 0xBD7E
	or h			;714f
	ld h,a			;7150
	pop de			;7151
	djnz L_712D		;7152
	ret			;7154
tabla_byte_bc12:		; A = (HL + 0xBC12): sin llamadas en el disco [b02:938A]
	ld a,(0bc12h)		;7155   ; 0xBC12 tanda de musica de la fase
tabla_byte:		; A = (HL + A) [b02:938D]
	add a,l			;7158   ; HL + A
	jr nc,L_715C		;7159
	inc h			;715b   ; acarreo
L_715C:
	ld l,a			;715c
	ld a,(hl)			;715d
	ret			;715e
tabla_palabra_bc15:		; DE = palabra 0xBC15 de la tabla HL: sin llamadas en el disco [b02:9394]
	ld a,(0bc15h)		;715f   ; 0xBC15 tramo del mapa (3 abajo ... 0 arriba)
tabla_palabra:		; DE = palabra A de la tabla HL [b02:9397]
	add a,a			;7162   ; x2: palabras
	add a,l			;7163   ; HL + A
	jr nc,L_7167		;7164
	inc h			;7166
L_7167:
	ld l,a			;7167
	ld e,(hl)			;7168
	inc hl			;7169
	ld d,(hl)			;716a
	ret			;716b
L_716C:
	ld a,001h		;716c
	ld (0bc02h),a		;716e
	call silencio		;7171

; ----------------------------------------------------------------------
; ===== El tablero =====
; ----------------------------------------------------------------------
prepara_tablero:		; Borra el estado del tablero, pone la fila de suelo (0x32) en 0xCB00 y construye las 29 filas de abajo [b02:93A1, la rutina cambia en el disco]
	ld hl,0bc3eh		;7174
	ld b,024h		;7177
L_7179:
	ld (hl),000h		;7179
	inc hl			;717b
	djnz L_7179		;717c
	ld hl,0cb00h		;717e   ; el mapa: la fila de abajo del todo
	ld de,01000h		;7181
	ld b,020h		;7184
L_7186:
	ld (hl),032h		;7186
	push hl			;7188
	add hl,de			;7189
	ld (hl),000h		;718a
	pop hl			;718c
	inc hl			;718d
	djnz L_7186		;718e
	call mapa_de_fase		;7190   ; 0x725F: el mapa de la fase
	ld hl,00340h		;7193   ; 0xBC45 casilla de pantalla, 0xBC47 sitio en el mapa: lo que va saliendo por arriba
	ld (0bc45h),hl		;7196   ; 0xBC45 casilla de pantalla de arriba
	ld hl,0cb00h		;7199   ; el mapa: la fila de abajo del todo
	ld (0bc47h),hl		;719c   ; 0xBC47 sitio en el mapa de arriba
	xor a			;719f
	ld (0bc41h),a		;71a0   ; 0xBC41 la pantalla ha subido (0) o bajado (1)
	ld b,01dh		;71a3   ; 29 filas de 8 lineas: 0x7445 las va pintando
L_71A5:
	ld c,008h		;71a5
L_71A7:
	push bc			;71a7
	call pinta_fila		;71a8   ; pinta_fila: Cada cuadro de scroll pinta una de las 8 tiras de la fila de casillas
	pop bc			;71ab
	dec c			;71ac
	jr nz,L_71A7		;71ad
	xor a			;71af
	ld (0bc33h),a		;71b0   ; 0xBC33 tira de la fila que entra (0-8)
	djnz L_71A5		;71b3
	ld hl,00380h		;71b5   ; 0xBC4B / 0xBC4D: lo que va saliendo por abajo
	ld (0bc4bh),hl		;71b8   ; 0xBC4B casilla de pantalla de abajo
	ld hl,0cb40h		;71bb
	ld (0bc4dh),hl		;71be   ; 0xBC4D sitio en el mapa de abajo
	xor a			;71c1
	ld (0bc42h),a		;71c2   ; 0xBC42 filas de scroll
	ld a,009h		;71c5
	ld (0bc33h),a		;71c7   ; 0xBC33 tira de la fila que entra (0-8)
	call L_71D1		;71ca
	call L_71E7		;71cd
	ret			;71d0
L_71D1:
	ld a,(0bd34h)		;71d1   ; 0xBD34 fase especial
	and a			;71d4
	jr nz,L_71DC		;71d5
	ld de,00040h		;71d7
	jr L_71DF		;71da
L_71DC:
	ld de,00050h		;71dc
L_71DF:
	ld hl,08500h		;71df
	ld b,010h		;71e2
	jp 08116h		;71e4   ; lee_sectores: Lee B sectores desde DE a HL con PHYDIO (juego_8000)
L_71E7:
	ld a,(0bc0ch)		;71e7   ; 0xBC0C slot de MSX-MUSIC (0: no hay)
	and a			;71ea
	jr z,L_71F2		;71eb
	ld hl,0724dh		;71ed
	jr L_71F5		;71f0
L_71F2:
	ld hl,0723bh		;71f2
L_71F5:
	ld a,(0bc00h)		;71f5   ; 0xBC00 partida de verdad (1) o demo (0)
	ld b,a			;71f8
	ld a,(0bc05h)		;71f9   ; 0xBC05 la demo esta en marcha
	or b			;71fc
	jr z,L_7228		;71fd
	ld a,(0bc19h)		;71ff   ; 0xBC19 fase de bonificacion (contrarreloj)
	and a			;7202
	jr nz,L_722B		;7203
	ld a,(0bd34h)		;7205   ; 0xBD34 fase especial
	and a			;7208
	jr nz,L_722F		;7209
	ld a,(0bc12h)		;720b   ; 0xBC12 tanda de musica de la fase
	inc a			;720e
L_720F:
	add a,a			;720f   ; x2: palabras
	add a,l			;7210   ; HL + A
	jr nc,carga_musica		;7211
	inc h			;7213
carga_musica:		; El modulo de musica (12 sectores) de la tabla HL + A a 0xA400 (b:8116), silencio y 0xBC02 = 0
	ld l,a			;7214
	ld e,(hl)			;7215
	inc hl			;7216
	ld d,(hl)			;7217
	ld hl,0a400h		;7218   ; a 0xA400, 12 sectores
	ld b,00ch		;721b
	call 08116h		;721d   ; lee_sectores: Lee B sectores desde DE a HL con PHYDIO (juego_8000)
	call silencio		;7220
	xor a			;7223
	ld (0bc02h),a		;7224
	ret			;7227
L_7228:
	xor a			;7228
	jr L_720F		;7229
L_722B:
	ld a,006h		;722b
	jr L_720F		;722d
L_722F:
	cp 006h		;722f
	jr z,L_7237		;7231
	ld a,007h		;7233
	jr L_720F		;7235
L_7237:
	ld a,008h		;7237
	jr L_720F		;7239

; ----------------------------------------------------------------------
; DATOS sectores_musica_psg: Primer sector de los nueve modulos de musica del
;   PSG (0x130, 0x13C ... 0x190): titulo, tandas 1-5, contrarreloj, especial,
;   especial 6 (b:71F2)
;   0x723b..0x724d  (18 bytes)
DATA_sectores_musica_psg:
	defb 030h,001h,03ch,001h,048h,001h,054h,001h,060h,001h,06ch,001h,078h,001h,084h,001h	; 723b  0.<.H.T.`.l.x...
	defb 090h,001h	; 724b

; ----------------------------------------------------------------------
; DATOS sectores_musica_fm: Los de MSX-MUSIC (0x19C ... 0x1FC), con 0xBC0C
;   (b:71ED)
;   0x724d..0x725f  (18 bytes)
DATA_sectores_musica_fm:
	defb 09ch,001h,0a8h,001h,0b4h,001h,0c0h,001h,0cch,001h,0d8h,001h,0e4h,001h,0f0h,001h	; 724d  ................
	defb 0fch,001h	; 725d

; ======================================================================
; CODIGO 0x725f..0x75d8  (889 bytes)
; ======================================================================


mapa_de_fase:		; Monta el mapa de la fase en 0xC000: el banco de su decena (0x10-0x13, 0x17; bonificacion y fase 0x32 el 1) y hasta cuatro tramos de 22 filas [b02:93F8, la rutina cambia en el disco]
	ld a,(0bc19h)		;725f   ; 0xBC19 fase de bonificacion (contrarreloj)
	and a			;7262
	jr nz,contrarreloj_mapa		;7263
	ld c,000h		;7265   ; fase 0x33: como la 0x31; fase 0x32: banco 1, la 0x0B
	ld a,(0bc10h)		;7267   ; 0xBC10 fase (0-0x33)
	cp 033h		;726a
	jr z,fase_33		;726c
	cp 032h		;726e
	jr nz,decena		;7270
	ld b,00bh		;7272
	ld a,012h		;7274
	jr L_728D		;7276
fase_33:		; La 0x33 usa los datos de la 0x31 [b02:9411, la rutina cambia en el disco]
	ld a,031h		;7278
decena:		; Decena (C) y fase dentro de ella (B) [b02:9413, la rutina cambia en el disco]
	cp 00ah		;727a
	jr c,L_7289		;727c
	sub 00ah		;727e
	inc c			;7280
	jr decena		;7281
contrarreloj_mapa:		; Fase de bonificacion: banco 1 (A = 1 se queda por debajo de 8), la del numero que se eligio - 1 [b02:941C, la rutina cambia en el disco]
	dec a			;7283
	ld b,a			;7284
	ld a,012h		;7285
	jr L_728D		;7287
L_7289:
	ld b,a			;7289
	ld a,c			;728a
	add a,00dh		;728b
L_728D:
	push bc			;728d
	call 08051h		;728e
	pop bc			;7291
	ld a,b			;7292   ; en 0x6080 cuatro bytes por fase: los tramos (0 = no hay mas)
	ld hl,09c80h		;7293
	add a,a			;7296
	add a,a			;7297
	call tabla_byte		;7298
	ld b,004h		;729b
L_729D:
	ld a,b			;729d   ; 0xBC15: el tramo (3 abajo del todo ... 0 arriba)
	dec a			;729e
	ld (0bc15h),a		;729f   ; 0xBC15 tramo del mapa (3 abajo ... 0 arriba)
	ld a,(hl)			;72a2
	push bc			;72a3
	push hl			;72a4
	call tramo		;72a5
	pop hl			;72a8
	pop bc			;72a9
	inc hl			;72aa
	ld a,(hl)			;72ab
	and a			;72ac
	jr z,mapa_alto		;72ad
	djnz L_729D		;72af
mapa_alto:		; La fila mas alta: 0xBC4F = (3 - tramos de mas) * 22; encima, una fila de techo 0x32 [b02:9457]
	ld hl,0c000h		;72b1
	ld a,(0bc15h)		;72b4   ; 0xBC15 tramo del mapa (3 abajo ... 0 arriba)
	and a			;72b7
	ld c,a			;72b8
	jr z,L_72C2		;72b9
	ld de,002c0h		;72bb
	ld b,a			;72be
L_72BF:
	add hl,de			;72bf
	djnz L_72BF		;72c0
L_72C2:
	ld a,003h		;72c2   ; 3 - tramos: las filas que sobran por arriba
	sub c			;72c4
	jr z,L_72CE		;72c5
	ld b,a			;72c7
	ld c,016h		;72c8   ; 22 filas cada tramo
	xor a			;72ca
L_72CB:
	add a,c			;72cb
	djnz L_72CB		;72cc
L_72CE:
	ld (0bc4fh),a		;72ce   ; 0xBC4F fila de arriba del todo del tablero
	ld a,(0bc15h)		;72d1   ; 0xBC15 tramo del mapa (3 abajo ... 0 arriba)
	and a			;72d4
	ret z			;72d5
	ld de,000c0h		;72d6
	sbc hl,de		;72d9
	ld b,0c0h		;72db
	ld de,01000h		;72dd
L_72E0:
	ld (hl),032h		;72e0   ; casilla de techo
	push hl			;72e2
	add hl,de			;72e3   ; y su Y de letras a 0 (0x1000 mas alla)
	ld (hl),000h		;72e4
	pop hl			;72e6
	inc hl			;72e7   ; las 0xC0
	djnz L_72E0		;72e8
	ret			;72ea
tramo:		; Un tramo: el guion de piezas de 0x9C00 + 2 * A, en 0xC000 + 0x2C0 * tramo [b02:9491]
	ld hl,09c00h		;72eb
	call tabla_palabra		;72ee   ; tabla_palabra: DE = palabra A de la tabla HL
	push de			;72f1
	ld hl,0c000h		;72f2
	ld a,(0bc15h)		;72f5   ; 0xBC15 tramo del mapa (3 abajo ... 0 arriba)
	ld de,002c0h		;72f8
	and a			;72fb
	jr z,L_7302		;72fc
	ld b,a			;72fe
L_72FF:
	add hl,de			;72ff
	djnz L_72FF		;7300
L_7302:
	ld (0bc49h),hl		;7302   ; 0xBC49 sitio del tramo en el mapa
	pop de			;7305
tramo_guion:		; Piezas hasta 0xFF; 0xFE nn nn llama a otro guion [b02:94AC]
	ld a,(de)			;7306
	inc de			;7307
	cp 0ffh		;7308
	jp z,objetos_de_fase		;730a   ; objetos_de_fase: Tras el guion del tramo
	cp 0feh		;730d
	jr z,L_7316		;730f
	call tramo_pieza		;7311   ; tramo_pieza: Una pieza del tramo
	jr tramo_guion		;7314
L_7316:
	ld a,(de)			;7316   ; el puntero al guion llamado
	inc de			;7317
	ld l,a			;7318
	ld a,(de)			;7319
	inc de			;731a
	ld h,a			;731b
	push de			;731c   ; guarda donde sigue este
	ex de,hl			;731d
tramo_sub:		; El guion llamado [b02:94C4]
	ld a,(de)			;731e
	inc de			;731f
	cp 0ffh		;7320
	jr z,L_7329		;7322
	call tramo_pieza		;7324   ; tramo_pieza: Una pieza del tramo
	jr tramo_sub		;7327
L_7329:
	pop de			;7329
	jr tramo_guion		;732a
tramo_pieza:		; Una pieza del tramo (como 0x6FA9, pero solo en el mapa: casilla y Y de letras 0x1000 mas alla) [b02:94D2]
	cp 080h		;732c
	jr c,tramo_pieza_simple		;732e
	sub 080h		;7330
	call sitio_en_tramo		;7332   ; sitio_en_tramo: HL = 0xBC49 + fila * 32 + columna
	ld (0bd81h),hl		;7335   ; 0xBD81 pieza: sitio de la fila
	ld a,(de)			;7338
	inc de			;7339
	ld l,a			;733a
	ld a,(de)			;733b
	inc de			;733c
	ld h,a			;733d
	ld (0bd73h),de		;733e   ; 0xBD73 donde sigue el guion
	ex de,hl			;7342
	ld a,(de)			;7343
	ld (0bc32h),a		;7344   ; 0xBC32 Y de las letras en la pagina 3
	inc de			;7347
	ld a,(de)			;7348
	inc de			;7349
	ld (0bd71h),a		;734a   ; 0xBD71 pieza: filas que quedan
	ld (0bd75h),a		;734d   ; 0xBD75 alto del dibujo
	ld (0bd85h),a		;7350   ; 0xBD85 filas del dibujo que quedan
	ld a,(de)			;7353
	inc de			;7354
	ld (0bd72h),a		;7355   ; 0xBD72 pieza: columnas
	ld (0bd76h),a		;7358   ; 0xBD76 ancho del dibujo
	ld (0bd77h),de		;735b   ; 0xBD77 principio del dibujo
	ld (0bd83h),de		;735f   ; 0xBD83 fila del dibujo
	jp tramo_filas		;7363   ; tramo_filas: Fila a fila
tramo_pieza_simple:		; Pieza de una vez [b02:950C]
	call sitio_en_tramo		;7366   ; sitio_en_tramo: HL = 0xBC49 + fila * 32 + columna
	ld (0bd81h),hl		;7369   ; 0xBD81 pieza: sitio de la fila
	ld a,(de)			;736c
	inc de			;736d
	ld (0bd71h),a		;736e   ; 0xBD71 pieza: filas que quedan
	ld a,(de)			;7371
	inc de			;7372
	ld (0bd72h),a		;7373   ; 0xBD72 pieza: columnas
	ld a,(de)			;7376
	inc de			;7377
	ld l,a			;7378
	ld a,(de)			;7379
	inc de			;737a
	ld (0bd73h),de		;737b   ; 0xBD73 donde sigue el guion
	ld h,a			;737f
	ex de,hl			;7380
	ld a,(de)			;7381
	inc de			;7382
	ld (0bc32h),a		;7383   ; 0xBC32 Y de las letras en la pagina 3
	ld a,(de)			;7386
	inc de			;7387
	ld (0bd75h),a		;7388   ; 0xBD75 alto del dibujo
	ld (0bd85h),a		;738b   ; 0xBD85 filas del dibujo que quedan
	ld a,(de)			;738e
	inc de			;738f
	ld (0bd76h),a		;7390   ; 0xBD76 ancho del dibujo
	ld (0bd77h),de		;7393   ; 0xBD77 principio del dibujo
	ld (0bd83h),de		;7397   ; 0xBD83 fila del dibujo
tramo_filas:		; Fila a fila [b02:9541]
	ld hl,(0bd81h)		;739b   ; 0xBD81 pieza: sitio de la fila
	ld a,(0bd72h)		;739e   ; 0xBD72 pieza: columnas
	ld b,a			;73a1
L_73A2:
	ld de,(0bd83h)		;73a2   ; 0xBD83 fila del dibujo
	ld a,(0bd76h)		;73a6   ; 0xBD76 ancho del dibujo
	ld c,a			;73a9
L_73AA:
	ld a,(de)			;73aa   ; 0: hueco
	and a			;73ab
	jr z,L_73BD		;73ac
	ld hl,(0bd87h)		;73ae   ; la letra al mapa
	ld a,(de)			;73b1
	ld (hl),a			;73b2
	push hl			;73b3
	ld a,h			;73b4   ; y su Y de letras 0x1000 mas alla
	add a,010h		;73b5
	ld h,a			;73b7
	ld a,(0bc32h)		;73b8   ; 0xBC32 Y de las letras en la pagina 3
	ld (hl),a			;73bb
	pop hl			;73bc
L_73BD:
	inc de			;73bd   ; siguiente
	inc hl			;73be
	push hl			;73bf
	ld hl,(0bd87h)		;73c0   ; 0xBD87 casilla
	inc hl			;73c3
	ld (0bd87h),hl		;73c4   ; 0xBD87 casilla
	pop hl			;73c7
	dec b			;73c8   ; quedan columnas?
	jr z,tramo_repite		;73c9
	dec c			;73cb   ; mas del dibujo en esta fila?
	jr nz,L_73AA		;73cc
	ld de,(0bd77h)		;73ce   ; 0xBD77 principio del dibujo
	jr L_73A2		;73d2
tramo_repite:		; Repite el mosaico [b02:957A]
	ld a,(0bd71h)		;73d4   ; 0xBD71 pieza: filas que quedan
	dec a			;73d7
	ld (0bd71h),a		;73d8   ; 0xBD71 pieza: filas que quedan
	and a			;73db
	jr nz,L_73E3		;73dc
	ld de,(0bd73h)		;73de   ; 0xBD73 donde sigue el guion
	ret			;73e2
L_73E3:
	dec c			;73e3
	jr z,L_73E9		;73e4
	inc de			;73e6
	jr L_73E3		;73e7
L_73E9:
	ld (0bd83h),de		;73e9   ; donde sigue el dibujo
	ld a,(0bd85h)		;73ed   ; filas de la repeticion
	dec a			;73f0
	ld (0bd85h),a		;73f1   ; 0xBD85 filas del dibujo que quedan
	and a			;73f4   ; acabadas: el dibujo otra vez
	jr z,L_7415		;73f5
L_73F7:
	ld hl,(0bd81h)		;73f7   ; fila siguiente en el mapa...
	push de			;73fa
	ld de,00020h		;73fb
	add hl,de			;73fe
	pop de			;73ff
	ld (0bd81h),hl		;7400   ; 0xBD81 pieza: sitio de la fila
	ld hl,(0bd89h)		;7403   ; ...y en la pantalla
	push de			;7406
	ld de,00020h		;7407
	add hl,de			;740a
	pop de			;740b
	ld (0bd89h),hl		;740c   ; 0xBD89 casilla de la fila
	ld (0bd87h),hl		;740f   ; 0xBD87 casilla
	jp tramo_filas		;7412   ; tramo_filas: Fila a fila
L_7415:
	ld a,(0bd75h)		;7415   ; 0xBD75 alto del dibujo
	ld (0bd85h),a		;7418   ; 0xBD85 filas del dibujo que quedan
	ld de,(0bd77h)		;741b   ; 0xBD77 principio del dibujo
	ld (0bd83h),de		;741f   ; 0xBD83 fila del dibujo
	jp L_73F7		;7423
sitio_en_tramo:		; HL = 0xBC49 + fila * 32 + columna [b02:95CC]
	ld hl,(0bc49h)		;7426   ; 0xBC49 sitio del tramo en el mapa
	and a			;7429
	ld c,a			;742a
	jr z,L_7436		;742b
	ld b,a			;742d
	push de			;742e
	ld de,00020h		;742f
L_7432:
	add hl,de			;7432
	djnz L_7432		;7433
	pop de			;7435
L_7436:
	ld a,(de)			;7436
	inc de			;7437
	ld b,a			;7438
	add a,l			;7439   ; HL + A
	jr nc,L_743D		;743a
	inc h			;743c   ; acarreo
L_743D:
	ld l,a			;743d
	ld (0bd89h),hl		;743e   ; 0xBD89 casilla de la fila
	ld (0bd87h),hl		;7441   ; 0xBD87 casilla
	ret			;7444

; ----------------------------------------------------------------------
; ===== Pintar lo que entra con el scroll =====
; ----------------------------------------------------------------------
pinta_fila:		; Cada cuadro de scroll pinta una de las 8 tiras de la fila de casillas que entra (0xBC33 cuenta) [b02:95EB]
	ld a,(0bc33h)		;7445   ; 0xBC33 tira de la fila que entra (0-8)
	cp 008h		;7448
	ret nc			;744a
	inc a			;744b
	ld (0bc33h),a		;744c   ; 0xBC33 tira de la fila que entra (0-8)
	call orden_letras		;744f   ; orden_letras: Copia en 0xBDA0 la orden de b0
	ld a,(0bc41h)		;7452   ; 0xBC41 la pantalla ha subido (0) o bajado (1)
	and a			;7455
	jr z,pinta_fila_arriba		;7456
	ld a,(0bc33h)		;7458   ; subiendo (0xBC41): la fila de abajo, de 0xBC4B (pantalla) y 0xBC4D (mapa)
	push ix		;745b
	ld hl,(0bc4bh)		;745d   ; 0xBC4B casilla de pantalla de abajo
	dec a			;7460
	and a			;7461
	jr z,L_746B		;7462
	ld de,00004h		;7464
	ld b,a			;7467
L_7468:
	add hl,de			;7468
	djnz L_7468		;7469
L_746B:
	push hl			;746b
	ld hl,(0bc4dh)		;746c   ; 0xBC4D sitio en el mapa de abajo
	jr pinta_tira		;746f
pinta_fila_arriba:		; Bajando: la fila de arriba, de 0xBC45 y 0xBC47 [b02:9617]
	ld a,(0bc33h)		;7471   ; 0xBC33 tira de la fila que entra (0-8)
	push ix		;7474
	ld hl,(0bc45h)		;7476   ; 0xBC45 casilla de pantalla de arriba
	dec a			;7479
	and a			;747a
	jr z,L_7484		;747b
	ld de,00004h		;747d
	ld b,a			;7480
L_7481:
	add hl,de			;7481
	djnz L_7481		;7482
L_7484:
	push hl			;7484
	ld hl,(0bc47h)		;7485   ; 0xBC47 sitio en el mapa de arriba
pinta_tira:		; Cuatro casillas de la tira (0xBC33) con su Y de letras (0x1000 mas alla, por IX) [b02:962E]
	ld de,00004h		;7488
	ld a,(0bc33h)		;748b   ; 0xBC33 tira de la fila que entra (0-8)
	dec a			;748e
	and a			;748f
	jr z,L_7496		;7490
	ld b,a			;7492
L_7493:
	add hl,de			;7493
	djnz L_7493		;7494
L_7496:
	ex de,hl			;7496   ; HL = casilla de la pantalla
	pop hl			;7497
	push de			;7498
	ld a,d			;7499   ; IX = su Y de letras (0x1000 mas alla)
	add a,010h		;749a
	ld d,a			;749c
	push de			;749d
	pop ix		;749e
	pop de			;74a0
	ld b,004h		;74a1   ; cuatro casillas
	ld a,d			;74a3   ; fuera del mapa (por debajo de 0xC000): casillas de techo 0x32
	cp 0c0h		;74a4   ; fuera del mapa?
	jr c,pinta_techo		;74a6
L_74A8:
	ld a,(ix+000h)		;74a8
	ld (0bc32h),a		;74ab   ; 0xBC32 Y de las letras en la pagina 3
	ld a,(de)			;74ae
	call letra		;74af   ; letra: La letra A en la casilla HL
	inc hl			;74b2
	inc de			;74b3
	inc ix		;74b4
	djnz L_74A8		;74b6
	pop ix		;74b8
	jr fila_hecha		;74ba   ; salta la depuracion de b02:9672
pinta_techo:		; Cuatro casillas de techo [b02:9662]
	xor a			;74bc
	ld (0bc32h),a		;74bd   ; 0xBC32 Y de las letras en la pagina 3
L_74C0:
	ld a,032h		;74c0
	call letra		;74c2   ; letra: La letra A en la casilla HL
	inc hl			;74c5
	djnz L_74C0		;74c6
	pop ix		;74c8
	jr fila_hecha		;74ca   ; salta la depuracion
depura_puntero:		; Codigo saltado (el jr de 0x74CA): escribia en la pantalla el puntero del mapa (0xBC47, 0xBC48) en hexadecimal; resto de la depuracion [b02:9672]
	call orden_letras_98		;74cc   ; orden_letras_98: La misma con la Y de origen 0x98
	xor a			;74cf
	ld (0bc32h),a		;74d0   ; 0xBC32 Y de las letras en la pagina 3
	ld hl,(0bc45h)		;74d3   ; 0xBC45 casilla de pantalla de arriba
	ld a,h			;74d6
	sub 0dbh		;74d7
	ld h,a			;74d9
	ld a,(0bc48h)		;74da
	and 00fh		;74dd
	call letra		;74df   ; letra: La letra A en la casilla HL
	inc hl			;74e2
	ld a,(0bc47h)		;74e3   ; 0xBC47 sitio en el mapa de arriba
	and 0f0h		;74e6
	srl a		;74e8   ; /2
	srl a		;74ea   ; /4
	srl a		;74ec   ; /8
	srl a		;74ee
	call letra		;74f0   ; letra: La letra A en la casilla HL
	inc hl			;74f3
	ld a,(0bc47h)		;74f4   ; 0xBC47 sitio en el mapa de arriba
	and 00fh		;74f7
	call letra		;74f9   ; letra: La letra A en la casilla HL
fila_hecha:		; Al acabar las 8 tiras: los punteros de arriba y abajo una fila (32 casillas) mas alla, dando la vuelta a los 0x400 de la pantalla [b02:96A2]
	ld a,(0bc33h)		;74fc   ; 0xBC33 tira de la fila que entra (0-8)
	cp 008h		;74ff
	ret nz			;7501
	inc a			;7502
	ld (0bc33h),a		;7503   ; 0xBC33 tira de la fila que entra (0-8)
	ld a,(0bc41h)		;7506   ; 0xBC41 la pantalla ha subido (0) o bajado (1)
	and a			;7509
	jr z,fila_hecha_bajando		;750a
	ld a,(0bc42h)		;750c   ; 0xBC42 filas de scroll
	dec a			;750f
	ld (0bc42h),a		;7510   ; 0xBC42 filas de scroll
	ld hl,(0bc4bh)		;7513   ; 0xBC4B casilla de pantalla de abajo
	ld de,00020h		;7516
	add hl,de			;7519
	ld a,h			;751a
	cp 004h		;751b
	jr nz,L_7522		;751d
	ld hl,00000h		;751f
L_7522:
	ld (0bc4bh),hl		;7522   ; 0xBC4B casilla de pantalla de abajo
	ld hl,(0bc45h)		;7525   ; 0xBC45 casilla de pantalla de arriba
	ld de,00020h		;7528
	add hl,de			;752b
	ld a,h			;752c
	cp 004h		;752d
	jr nz,L_7534		;752f
	ld hl,00000h		;7531
L_7534:
	ld (0bc45h),hl		;7534   ; 0xBC45 casilla de pantalla de arriba
	jr punteros_mapa		;7537
fila_hecha_bajando:		; Bajando, una fila menos [b02:96DF]
	ld a,(0bc42h)		;7539   ; 0xBC42 filas de scroll
	inc a			;753c
	ld (0bc42h),a		;753d   ; 0xBC42 filas de scroll
	ld hl,(0bc45h)		;7540   ; 0xBC45 casilla de pantalla de arriba
	ld de,0ffe0h		;7543
	add hl,de			;7546
	ld a,h			;7547
	cp 0ffh		;7548
	jr nz,L_754F		;754a
	ld hl,003e0h		;754c
L_754F:
	ld (0bc45h),hl		;754f   ; 0xBC45 casilla de pantalla de arriba
	ld hl,(0bc4bh)		;7552   ; 0xBC4B casilla de pantalla de abajo
	ld de,0ffe0h		;7555
	add hl,de			;7558
	ld a,h			;7559
	cp 0ffh		;755a
	jr nz,L_7561		;755c
	ld hl,003e0h		;755e
L_7561:
	ld (0bc4bh),hl		;7561   ; 0xBC4B casilla de pantalla de abajo
punteros_mapa:		; Los punteros del mapa (0xBC4D, 0xBC47), una fila arriba o abajo [b02:970A]
	ld a,(0bc41h)		;7564   ; 0xBC41 la pantalla ha subido (0) o bajado (1)
	and a			;7567
	jr z,L_757F		;7568
	ld hl,(0bc4dh)		;756a   ; 0xBC4D sitio en el mapa de abajo
	ld de,00020h		;756d
	add hl,de			;7570
	ld (0bc4dh),hl		;7571   ; 0xBC4D sitio en el mapa de abajo
	ld hl,(0bc47h)		;7574   ; 0xBC47 sitio en el mapa de arriba
	ld de,00020h		;7577
	add hl,de			;757a
	ld (0bc47h),hl		;757b   ; 0xBC47 sitio en el mapa de arriba
	ret			;757e
L_757F:
	ld hl,(0bc47h)		;757f   ; 0xBC47 sitio en el mapa de arriba
	ld de,0ffe0h		;7582
	add hl,de			;7585
	ld (0bc47h),hl		;7586   ; 0xBC47 sitio en el mapa de arriba
	ld hl,(0bc4dh)		;7589   ; 0xBC4D sitio en el mapa de abajo
	ld de,0ffe0h		;758c
	add hl,de			;758f
	ld (0bc4dh),hl		;7590   ; 0xBC4D sitio en el mapa de abajo
	ret			;7593
objetos_de_fase:		; Tras el guion del tramo: los objetos de 0xCF00 (tipo, color, fila, columna) hasta 0xFF [b02:973A]
	ld iy,0cf00h		;7594   ; 0xCF00 objetos (16 x 16 bytes)
L_7598:
	ld a,(de)			;7598   ; 0xFF: no hay mas objetos
	inc de			;7599
	cp 0ffh		;759a
	jp z,enemigos_de_fase		;759c   ; enemigos_de_fase: Los enemigos de 0xCC00
	ld (iy+004h),a		;759f   ; tipo
	ld a,(de)			;75a2
	inc de			;75a3
	ld (iy+003h),a		;75a4   ; color
	ld a,(de)			;75a7
	inc de			;75a8
	ld (iy+008h),a		;75a9   ; fila
	ld c,a			;75ac
	ld a,(de)			;75ad   ; columna (5 bits) * 8 = X
	and 01fh		;75ae
	rlca			;75b0   ; x2
	rlca			;75b1   ; x4
	rlca			;75b2   ; x8
	ld (iy+001h),a		;75b3
	push de			;75b6
	ld hl,0cb00h		;75b7   ; el sitio en el mapa: 0xCB00 - fila * 32 + columna (+6, +7)
	ld de,0ffe0h		;75ba   ; las filas hacia arriba desde la de abajo del todo
	ld a,c			;75bd   ; fila
	and a			;75be
	jr z,L_75C5		;75bf
	ld b,a			;75c1
L_75C2:
	add hl,de			;75c2
	djnz L_75C2		;75c3
L_75C5:
	pop de			;75c5   ; + la columna (byte siguiente)
	ld a,(de)			;75c6
	inc de			;75c7
	add a,l			;75c8
	ld l,a			;75c9
	ld (iy+006h),l		;75ca   ; el sitio en el mapa (+6, +7)
	ld (iy+007h),h		;75cd
	ld bc,00010h		;75d0   ; objeto siguiente (16 bytes)
	add iy,bc		;75d3
	jp L_7598		;75d5

; ----------------------------------------------------------------------
; DATOS relleno_977e: Ocho bytes sin lectores tras el `jp` de b02:977B
;   [b02:977E]
;   0x75d8..0x75e0  (8 bytes)
DATA_relleno_977e:
	defb 0c0h,0ffh,070h,001h,020h,002h,0d0h,002h	; 75d8  ..p. ...

; ======================================================================
; CODIGO 0x75e0..0x7905  (805 bytes)
; ======================================================================


enemigos_de_fase:		; Los enemigos de 0xCC00 (32 bytes): tipo, color, Y y X, hasta 0xFF; en la fase especial no [b02:9786]
	ld a,(0bd34h)		;75e0   ; 0xBD34 fase especial
	and a			;75e3
	jr nz,especial_objetos		;75e4
	ld iy,0cc00h		;75e6   ; 0xCC00 objetos (16 x 32 bytes)
	ld b,000h		;75ea
L_75EC:
	ld a,(de)			;75ec   ; 0xFF: no hay mas enemigos
	cp 0ffh		;75ed
	jr z,L_7611		;75ef
	ld (iy+004h),a		;75f1   ; tipo
	inc de			;75f4
	ld a,(de)			;75f5   ; color
	inc de			;75f6
	ld (iy+003h),a		;75f7
	ld a,(de)			;75fa   ; Y
	inc de			;75fb
	ld (iy+00ch),a		;75fc
	ld a,(de)			;75ff   ; X
	inc de			;7600
	ld (iy+00bh),a		;7601
	ld (iy+00fh),b		;7604   ; su numero
	push de			;7607
	ld de,00020h		;7608   ; fichas de 32 bytes
	add iy,de		;760b   ; la siguiente
	pop de			;760d
	inc b			;760e
	jr L_75EC		;760f
L_7611:
	ret			;7611
especial_objetos:		; Fase especial: el tipo en el objeto 0xDCE0 (y en la 6, el 7 en 0xE840) [b02:97B8]
	ld iy,0dce0h		;7612   ; la pieza del jefe: tipo A
	ld (iy+004h),a		;7616
	cp 006h		;7619   ; el 6 tiene otra pieza, la 7, 0x60 mas alla
	ret nz			;761b
	inc a			;761c
	ld de,00060h		;761d
	add iy,de		;7620
	ld (iy+004h),a		;7622
	ret			;7625
pausa_pantalla:		; La pausa: guarda los sprites en la VRAM 0xCF80, los quita y pinta el letrero de pausa [b02:99C0, la rutina cambia en el disco]
	push af			;7626
	ld hl,0dc00h		;7627   ; 0xDC00 objetos-sprite (32 x 16 bytes)
	ld de,0cf80h		;762a
	ld bc,00040h		;762d
	call 0005ch		;7630   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0dc00h		;7633   ; 0xDC00 objetos-sprite (32 x 16 bytes)
	ld b,040h		;7636
L_7638:
	ld (hl),000h		;7638
	inc hl			;763a
	djnz L_7638		;763b
	xor a			;763d
	ld (0bd7ch),a		;763e
	ld a,(0bc78h)		;7641   ; 0xBC78 R#23: scroll vertical
	add a,0ech		;7644
	ld hl,0bc80h		;7646   ; 0xBC80 atributos de los sprites
	ld de,00004h		;7649
	ld b,020h		;764c
L_764E:
	ld (hl),a			;764e   ; la Y de los 32 sprites
	add hl,de			;764f
	djnz L_764E		;7650
	call manda_sprites		;7652   ; manda_sprites: Los atributos de 0xBC80 a la VRAM 0xFA00
	ld hl,07931h		;7655   ; la orden de 0x7931 (guardar la parte de la pantalla de la ventana)
	ld de,0bda0h		;7658   ; 0xBDA0 orden del VDP (R#32-R#46)
	ld bc,0000fh		;765b
	ldir		;765e
	ld b,020h		;7660   ; desde R#32
	call orden_vdp		;7662   ; orden_vdp: Manda al VDP la orden de 0xBDA0 desde el registro B
	pop af			;7665   ; A = 0: solo quitar los sprites
	and a			;7666
	ret z			;7667
	ld hl,(0bc45h)		;7668   ; la ventana, 4 filas y 8 casillas por debajo de la de arriba de la pantalla (0xBD80)
	ld de,00104h		;766b   ; 4 filas y 8 casillas por debajo de la de arriba
	add hl,de			;766e
	ld a,h			;766f
	and 003h		;7670
	ld h,a			;7672
	ld (0bd80h),hl		;7673   ; 0xBD80 casilla de la ventana
	call orden_letras_98		;7676   ; orden_letras_98: La misma con la Y de origen 0x98
	ld de,00162h		;7679   ; la flecha (sprite IX) en su sitio
	call en_ventana		;767c   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	ld a,h			;767f   ; la Y de la flecha: (casilla / 32) * 8
	rrca			;7680
	rr l		;7681
	rrca			;7683
	rr l		;7684
	ld a,(0bc78h)		;7686   ; 0xBC78 R#23: scroll vertical
	ld b,a			;7689
	ld a,l			;768a
	sub b			;768b
	sub 008h		;768c   ; - 8 y el scroll
	ld (ix+000h),a		;768e
	ld (ix+001h),030h		;7691
	ld a,0c0h		;7695   ; el fondo: 19 filas de 18 casillas de la letra 0x32
	ld (0bc32h),a		;7697   ; 0xBC32 Y de las letras en la pagina 3
	ld hl,(0bd80h)		;769a   ; 0xBD80 casilla de la ventana
	ld (0bd82h),hl		;769d   ; 0xBD82 fila de la ventana
	ld c,013h		;76a0   ; 19 filas
L_76A2:
	ld b,012h		;76a2   ; de 18 casillas
L_76A4:
	ld a,032h		;76a4
	call letra		;76a6   ; letra: La letra A en la casilla HL
	inc hl			;76a9
	djnz L_76A4		;76aa
	ld hl,(0bd82h)		;76ac   ; 0xBD82 fila de la ventana
	ld de,00020h		;76af
	add hl,de			;76b2
	ld a,h			;76b3
	and 003h		;76b4
	ld h,a			;76b6
	ld (0bd82h),hl		;76b7   ; 0xBD82 fila de la ventana
	dec c			;76ba
	jr nz,L_76A2		;76bb
	xor a			;76bd   ; el marco (letra 0x42): arriba, derecha, abajo e izquierda
	ld (0bc32h),a		;76be   ; 0xBC32 Y de las letras en la pagina 3
	ld hl,(0bd80h)		;76c1   ; 0xBD80 casilla de la ventana
	ld b,011h		;76c4   ; arriba: 17 casillas
L_76C6:
	ld a,042h		;76c6
	call letra		;76c8   ; letra: La letra A en la casilla HL
	inc hl			;76cb
	djnz L_76C6		;76cc
	ld b,012h		;76ce   ; derecha: 18
	ld de,00020h		;76d0
L_76D3:
	ld a,042h		;76d3
	call letra		;76d5   ; letra: La letra A en la casilla HL
	add hl,de			;76d8
	ld a,h			;76d9
	and 003h		;76da
	ld h,a			;76dc
	djnz L_76D3		;76dd
	ld b,011h		;76df   ; abajo: 17, hacia la izquierda
L_76E1:
	ld a,042h		;76e1
	call letra		;76e3   ; letra: La letra A en la casilla HL
	dec hl			;76e6
	djnz L_76E1		;76e7
	ld b,012h		;76e9   ; izquierda: 18, hacia arriba
	ld de,0ffe0h		;76eb   ; una fila menos
L_76EE:
	ld a,042h		;76ee
	call letra		;76f0   ; letra: La letra A en la casilla HL
	and a			;76f3
	add hl,de			;76f4
	ld a,h			;76f5
	and 003h		;76f6
	ld h,a			;76f8
	djnz L_76EE		;76f9
	ld de,00069h		;76fb   ; la cara (0x7B), y la del jugador 2 (0x45)
	call en_ventana		;76fe   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	ld a,07bh		;7701   ; la cara del jugador 1
	call letra		;7703   ; letra: La letra A en la casilla HL
	ld a,(0bc09h)		;7706   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	and a			;7709
	jr z,L_7712		;770a
	inc hl			;770c
	ld a,045h		;770d   ; y la del 2
	call letra		;770f   ; letra: La letra A en la casilla HL
L_7712:
	ld a,0c0h		;7712
	ld (0bc32h),a		;7714   ; 0xBC32 Y de las letras en la pagina 3
	ld de,00062h		;7717   ; "PLAYER", el otro letrero (0x794F) y "SCORE" (0x7956)
	call en_ventana		;771a   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	ld de,07925h		;771d   ; "PLAYER"
	call texto		;7720   ; texto: Las letras de DE en la casilla HL, seguidas, hasta 0xFF
	ld hl,(0bd80h)		;7723   ; 0xBD80 casilla de la ventana
	ld de,000a2h		;7726
	add hl,de			;7729
	ld a,h			;772a
	and 003h		;772b
	ld h,a			;772d
	ld de,0794fh		;772e   ; el otro letrero
	call texto		;7731   ; texto: Las letras de DE en la casilla HL, seguidas, hasta 0xFF
	ld de,00146h		;7734
	call en_ventana		;7737   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	ld de,07956h		;773a   ; "SCORE"
	call texto		;773d   ; texto: Las letras de DE en la casilla HL, seguidas, hasta 0xFF
	ld a,(0bc19h)		;7740   ; el nombre de la tanda de fases (0x795B, de 0xBC12) o "BONUS STAGE" en contrarreloj
	and a			;7743
	jr z,L_774B		;7744
	ld de,0796fh		;7746   ; "BONUS STAGE"
	jr L_775A		;7749
L_774B:
	ld a,(0bc12h)		;774b   ; 0xBC12 tanda de musica de la fase
	ld hl,0795bh		;774e   ; el nombre de la tanda
	add a,a			;7751   ; x2: palabras
	add a,l			;7752   ; HL + A
	jr nz,L_7756		;7753
	inc h			;7755
L_7756:
	ld l,a			;7756
	ld e,(hl)			;7757
	inc hl			;7758
	ld d,(hl)			;7759
L_775A:
	ld hl,(0bd80h)		;775a   ; 0xBD80 casilla de la ventana
	ld bc,00022h		;775d
	add hl,bc			;7760
	ld a,h			;7761
	and 003h		;7762
	ld h,a			;7764
	call texto		;7765   ; escrito
	ld de,000a8h		;7768   ; la puntuacion y las vidas (BCD)
	call en_ventana		;776b   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	ld de,0bd00h		;776e   ; la puntuacion
	ld b,008h		;7771
L_7773:
	ld a,(de)			;7773   ; las 8 cifras de la puntuacion
	call letra		;7774   ; letra: La letra A en la casilla HL
	inc hl			;7777   ; siguiente cifra y casilla
	inc de			;7778
	djnz L_7773		;7779
	ld de,0006ch		;777b   ; la casilla de las vidas
	call en_ventana		;777e   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	ld a,(0bc11h)		;7781   ; 0xBC11 vidas de reserva (BCD)
	push af			;7784   ; las vidas en BCD
	and 0f0h		;7785   ; decenas de las vidas
	rrca			;7787   ; nibble alto
	rrca			;7788
	rrca			;7789
	rrca			;778a   ; abajo
	call letra		;778b   ; letra: La letra A en la casilla HL
	pop af			;778e
	and 00fh		;778f   ; unidades
	inc hl			;7791
	call letra		;7792   ; letra: La letra A en la casilla HL
	ld de,000e2h		;7795   ; la casilla de 0x792C
	call en_ventana		;7798   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	ld de,0792ch		;779b   ; el letrero de 0x792C
	call texto		;779e   ; texto: Las letras de DE en la casilla HL, seguidas, hasta 0xFF
	push iy		;77a1   ; guarda IY
	ld de,00182h		;77a3   ; los objetos 0-4 con su cifra
	call en_ventana		;77a6   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	ld (0bd82h),hl		;77a9   ; 0xBD82 fila de la ventana
	push hl			;77ac   ; IY = la casilla del icono
	pop iy		;77ad
	ld a,000h		;77af   ; objeto 0
	ld hl,0bc20h		;77b1   ; 0xBC20 objetos que lleva el jugador (5)
	call icono_con_cuenta		;77b4   ; icono_con_cuenta: El icono A, la "x"
	ld de,00187h		;77b7   ; la casilla del objeto 1
	call en_ventana		;77ba   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	push hl			;77bd
	pop iy		;77be
	ld a,001h		;77c0   ; objeto 1 y su cuenta (0xBC21)
	ld hl,0bc21h		;77c2
	call icono_con_cuenta		;77c5   ; icono_con_cuenta: El icono A, la "x"
	ld de,0018ch		;77c8   ; la casilla del objeto 2
	call en_ventana		;77cb   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	push hl			;77ce
	pop iy		;77cf
	ld a,002h		;77d1   ; objeto 2
	ld hl,0bc22h		;77d3   ; su cuenta
	call icono_con_cuenta		;77d6   ; icono_con_cuenta: El icono A, la "x"
	ld de,001e2h		;77d9   ; la casilla del objeto 3
	call en_ventana		;77dc   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	push hl			;77df
	pop iy		;77e0
	ld a,003h		;77e2   ; objeto 3
	ld hl,0bc23h		;77e4   ; su cuenta
	call icono_con_cuenta		;77e7   ; icono_con_cuenta: El icono A, la "x"
	ld de,001e7h		;77ea   ; la casilla del objeto 4
	call en_ventana		;77ed   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	push hl			;77f0
	pop iy		;77f1
	ld a,004h		;77f3   ; objeto 4
	ld hl,0bc24h		;77f5   ; su cuenta
	call icono_con_cuenta		;77f8   ; icono_con_cuenta: El icono A, la "x"
	ld a,(0bc26h)		;77fb   ; los objetos de 0xBC26-0xBC29 que ya tiene (las llaves): 0x785D
	and a			;77fe
	jr z,L_7812		;77ff
	ld de,00107h		;7801   ; su casilla
	call en_ventana		;7804   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	push hl			;7807
	pop iy		;7808
	ld a,00ch		;780a   ; el icono 0x0C, sin cuenta
	ld hl,0bc24h		;780c
	call icono_sin_cuenta		;780f   ; icono_sin_cuenta: El icono A
L_7812:
	ld a,(0bc27h)		;7812   ; 0xBC27 marca 1 cogida
	and a			;7815
	jr z,L_7829		;7816
	ld de,00109h		;7818   ; su casilla
	call en_ventana		;781b   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	push hl			;781e
	pop iy		;781f
	ld a,006h		;7821   ; el icono 6
	ld hl,0bc24h		;7823
	call icono_sin_cuenta		;7826   ; icono_sin_cuenta: El icono A
L_7829:
	ld a,(0bc28h)		;7829   ; 0xBC28 marca 2 cogida
	and a			;782c
	jr z,L_7840		;782d
	ld de,0010bh		;782f   ; su casilla
	call en_ventana		;7832   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	push hl			;7835
	pop iy		;7836
	ld a,007h		;7838
	ld hl,0bc24h		;783a
	call icono_sin_cuenta		;783d   ; icono_sin_cuenta: El icono A
L_7840:
	ld a,(0bc29h)		;7840   ; 0xBC29 marca 3 cogida
	and a			;7843
	jr z,pausa_fin		;7844
	ld de,0010dh		;7846
	call en_ventana		;7849   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	push hl			;784c
	pop iy		;784d
	ld a,008h		;784f
	ld hl,0bc24h		;7851
	call icono_sin_cuenta		;7854   ; icono_sin_cuenta: El icono A
pausa_fin:		; El cursor (0x7A42) [b02:9BF1]
	call L_7A42		;7857   ; cursor_pausa: Los dibujos de la flecha a la VRAM
	pop iy		;785a
	ret			;785c
icono_sin_cuenta:		; El icono A (0xBD84) sin numero [b02:9BF7]
	ld de,0bd84h		;785d   ; 0xBD84 icono
	ld (de),a			;7860
	jp icono		;7861   ; icono: Pinta el icono 0xBD84
icono_con_cuenta:		; El icono A, la "x" (0x0C) y la cifra de HL [b02:9BFE]
	push hl			;7864   ; icono A en IY
	ld de,0bd84h		;7865   ; 0xBD84 icono
	ld (de),a			;7868
	call icono		;7869   ; icono: Pinta el icono 0xBD84
	ld a,0c0h		;786c   ; letras de 0xC0
	ld (0bc32h),a		;786e   ; 0xBC32 Y de las letras en la pagina 3
	ld de,00022h		;7871   ; la "x" dos filas mas abajo y dos casillas a la derecha
	add iy,de		;7874
	push iy		;7876
	pop hl			;7878   ; HL = la ficha
	ld a,h			;7879
	and 003h		;787a
	ld h,a			;787c
	ld a,00ch		;787d   ; 0x0C: la "x"
	call letra		;787f   ; letra: La letra A en la casilla HL
	pop hl			;7882
	ld a,(hl)			;7883   ; la cifra (nibble bajo)
	and 00fh		;7884
	ld de,00001h		;7886   ; una casilla mas
	add iy,de		;7889
	push iy		;788b
	pop hl			;788d   ; HL = la ficha
	ld d,a			;788e
	ld a,h			;788f
	and 003h		;7890
	ld h,a			;7892
	ld a,d			;7893
	jp letra		;7894   ; letra: La letra A en la casilla HL
en_ventana:		; HL = la casilla DE dentro de la ventana de pausa (0xBD80), dando la vuelta a los 0x400 [b02:9C31]
	ld hl,(0bd80h)		;7897   ; la casilla de la ventana + DE
	add hl,de			;789a
	ld a,h			;789b   ; dando la vuelta a los 0x400
	and 003h		;789c
	ld h,a			;789e
	ret			;789f
quita_pausa:		; Quita la ventana: sprites fuera, sus colores, los dibujos y los sprites guardados de la VRAM, y la orden de 0x7940 rehace la pantalla [b02:9C3A, la rutina cambia en el disco]
	ld a,(0bc78h)		;78a0   ; 0xBC78 R#23: scroll vertical
	add a,0ech		;78a3
	ld (0bc80h),a		;78a5   ; 0xBC80 atributos de los sprites
	ld (0bc88h),a		;78a8
	call manda_sprites		;78ab   ; manda_sprites: Los atributos de 0xBC80 a la VRAM 0xFA00
	ld hl,0f800h		;78ae
	ld a,00bh		;78b1
	ld bc,00010h		;78b3
	call 0016bh		;78b6   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	ld hl,0f820h		;78b9
	ld a,00bh		;78bc
	ld bc,00010h		;78be
	call 0016bh		;78c1   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	ld a,(0bc25h)		;78c4   ; 0xBC25 traje de los jugadores (0-2)
	and a			;78c7
	jr nz,L_78CE		;78c8
	ld a,01eh		;78ca
	jr L_78D8		;78cc
L_78CE:
	cp 001h		;78ce
	jr nz,L_78D6		;78d0
	ld a,01bh		;78d2
	jr L_78D8		;78d4
L_78D6:
	ld a,01ah		;78d6
L_78D8:
	call pon_r6		;78d8
	ld de,0dc00h		;78db   ; 0xDC00 objetos-sprite (32 x 16 bytes)
	ld hl,0cf80h		;78de
	ld bc,00040h		;78e1
	call 00059h		;78e4   ; BIOS LDIRMV - Block transfers to memory from VRAM
	ld hl,07940h		;78e7
	ld de,0bda0h		;78ea   ; 0xBDA0 orden del VDP (R#32-R#46)
	ld bc,0000fh		;78ed
	ldir		;78f0
	ld b,020h		;78f2
	call orden_vdp		;78f4   ; orden_vdp: Manda al VDP la orden de 0xBDA0 desde el registro B
	xor a			;78f7
	ld hl,0ffffh		;78f8
	ld bc,07000h		;78fb
	call 0016bh		;78fe   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	call orden_letras		;7901   ; orden_letras: Copia en 0xBDA0 la orden de b0
	ret			;7904

; ----------------------------------------------------------------------
; DATOS flecha_dibujo: El dibujo de la flecha de la pausa (32 bytes)
;   [b02:9C96]
;   0x7905..0x7925  (32 bytes)
DATA_flecha_dibujo:
	defb 0feh,0feh,07ch,07ch,038h,038h,010h,010h,000h,000h,000h,000h,000h,000h,000h,000h	; 7905  ..||88..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7915  ................

; ----------------------------------------------------------------------
; DATOS letreros_pausa: "PLAYER" y "MARK" (letras del juego: 0x11 = A)
;   [b02:9CB6]
;   0x7925..0x7931  (12 bytes)
DATA_letreros_pausa:
	defb 020h,01ch,011h,029h,015h,022h,0ffh,01dh,011h,022h,01bh,0ffh	; 7925   ..)."..."..

; ----------------------------------------------------------------------
; DATOS ordenes_pausa: Las dos ordenes del VDP de la pausa (guardar y reponer
;   la pantalla, 15 bytes) [b02:9CC2]
;   0x7931..0x794f  (30 bytes)
DATA_ordenes_pausa:
	defb 020h,000h,000h,000h,000h,000h,000h,002h,090h,000h,000h,001h,000h,000h,0d0h,000h	; 7931   ...............
	defb 000h,000h,002h,020h,000h,000h,000h,090h,000h,000h,001h,000h,000h,0d0h	; 7941  ... ..........

; ----------------------------------------------------------------------
; DATOS letreros_pausa_2: "SCORE" y el de las fases [b02:9CE0]
;   0x794f..0x795b  (12 bytes)
DATA_letreros_pausa_2:
	defb 023h,013h,01fh,022h,015h,0ffh,0ffh,040h,041h,052h,060h,0ffh	; 794f  #.."...@AR`.

; ----------------------------------------------------------------------
; DATOS nombres_tanda: Punteros a los nombres de cada tanda de fases (L_774B)
;   [b02:9CEC]
;   0x795b..0x796f  (20 bytes)
DATA_nombres_tanda:
	defb 07bh,079h,085h,079h,090h,079h,09ch,079h,0a7h,079h,0a7h,079h,0a7h,079h,0a7h,079h	; 795b  {y.y.y.y.y.y.y.y
	defb 0a7h,079h,0a7h,079h	; 796b

; ----------------------------------------------------------------------
; DATOS nombres_tanda_textos: "BONUS STAGE" y los nombres de las tandas en
;   katakana (0xFF al final) [b02:9D00]
;   0x796f..0x79b1  (66 bytes)
DATA_nombres_tanda_textos:
	defb 012h,01fh,01eh,025h,023h,010h,023h,024h,011h,017h,015h,0ffh,044h,045h,04bh,010h	; 796f  ...%#.#$....DEK.
	defb 06bh,079h,068h,053h,078h,0ffh,048h,078h,079h,060h,010h,06bh,079h,068h,053h,078h	; 797f  kyhSx.Hxy`.kyhSx
	defb 0ffh,044h,06dh,045h,078h,047h,010h,06bh,079h,068h,053h,078h,0ffh,044h,062h,050h	; 798f  .DmExG.kyhSx.DbP
	defb 073h,010h,06bh,079h,068h,053h,078h,0ffh,063h,04ah,041h,010h,06bh,079h,068h,053h	; 799f  s.kyhSx.cJA.kyhS
	defb 078h,0ffh	; 79af

; ======================================================================
; CODIGO 0x79b1..0x79cd  (28 bytes)
; ======================================================================


icono:		; Pinta el icono 0xBD84 (sus letras de 0x79CD) en la casilla IY de la ventana [b02:9D42, la rutina cambia en el disco]
	push de			;79b1
	ld hl,079cdh		;79b2
	ld a,(de)			;79b5
	add a,a			;79b6   ; x2: palabras
	add a,l			;79b7   ; HL + A
	jr nc,L_79BB		;79b8
	inc h			;79ba
L_79BB:
	ld l,a			;79bb
	ld e,(hl)			;79bc
	inc hl			;79bd
	ld d,(hl)			;79be
	xor a			;79bf
	ld (0bd7ch),a		;79c0
	push iy		;79c3
	pop hl			;79c5   ; HL = la ficha
	call dibujo_letras		;79c6   ; dibujo_letras: Un dibujo de letras en la casilla HL
	pop de			;79c9
	inc hl			;79ca
	inc de			;79cb
	ret			;79cc

; ----------------------------------------------------------------------
; DATOS iconos: Punteros a los dibujos de letras de los iconos de objetos
;   (icono, 0x79B2) [b02:9D5E]
;   0x79cd..0x79e7  (26 bytes)
DATA_iconos:
	defb 0e7h,079h,0eeh,079h,0f5h,079h,0fch,079h,003h,07ah,00ah,07ah,011h,07ah,018h,07ah	; 79cd  .y.y.y.y.z.z.z.z
	defb 01fh,07ah,02dh,07ah,034h,07ah,03bh,07ah,026h,07ah	; 79dd  .z-z4z.z&z

; ----------------------------------------------------------------------
; DATOS iconos_dibujos: Los dibujos: cabecera, alto, ancho y letras (2 x 2)
;   [b02:9D78]
;   0x79e7..0x7a42  (91 bytes)
DATA_iconos_dibujos:
	defb 000h,002h,002h,08ch,08dh,0bch,0bdh,000h,002h,002h,08eh,08fh,0beh,0bdh,000h,002h	; 79e7  ................
	defb 002h,0ech,0edh,0eeh,0bdh,000h,002h,002h,04fh,0bfh,0efh,0bdh,000h,002h,002h,048h	; 79f7  ........O......H
	defb 049h,04ch,04dh,000h,002h,002h,04ah,04bh,04eh,0bdh,080h,002h,002h,0e0h,0e1h,0e2h	; 7a07  ILM...JKN.......
	defb 0e3h,080h,002h,002h,0e6h,0e7h,0eah,0ebh,080h,002h,002h,0e4h,0e5h,0e2h,0e3h,080h	; 7a17  ................
	defb 002h,002h,0e8h,0e9h,0eah,0ebh,040h,002h,002h,06ch,06dh,06eh,06fh,040h,002h,002h	; 7a27  ......@..lmno@..
	defb 0f8h,0f9h,0fah,0fbh,040h,002h,002h,078h,079h,07ah,07bh	; 7a37  ....@..xyz{

; ======================================================================
; CODIGO 0x7a42..0x7be1  (415 bytes)
; ======================================================================


L_7A42:
	ld de,0c800h		;7a42
	ld hl,07905h		;7a45
	ld bc,00020h		;7a48
	call 0005ch		;7a4b   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0f800h		;7a4e
	ld a,00ch		;7a51
	ld bc,00010h		;7a53
	call 0016bh		;7a56   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	ld hl,0f820h		;7a59
	ld a,007h		;7a5c
	ld bc,00010h		;7a5e
	call 0016bh		;7a61   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	ld iy,0bc80h		;7a64   ; 0xBC80 atributos de los sprites
	push iy		;7a68
	ld a,(0bc78h)		;7a6a   ; 0xBC78 R#23: scroll vertical
	add a,0ech		;7a6d
	ld de,00004h		;7a6f
	ld b,020h		;7a72
L_7A74:
	ld (iy+000h),a		;7a74   ; los 32 sprites fuera (Y en la parte de abajo)
	add iy,de		;7a77   ; siguiente sprite
	djnz L_7A74		;7a79
	pop iy		;7a7b
	xor a			;7a7d   ; la flecha: color 0, dibujo 0
	ld (iy+003h),a		;7a7e   ; colores de los primeros sprites a 0 (y +3/+7: fila y columna de la flecha)
	ld (iy+007h),a		;7a81   ; columna 0 de la flecha
	ld (iy+00bh),a		;7a84
	ld (iy+00fh),a		;7a87
	ld (iy+002h),a		;7a8a
	ld (iy+00ah),a		;7a8d
	ld hl,(0bc45h)		;7a90   ; 0xBC45 casilla de pantalla de arriba
	ld de,00260h		;7a93   ; la flecha: casilla de la pantalla de arriba + 0x260
	add hl,de			;7a96
	ld a,h			;7a97
	and 003h		;7a98
	rra			;7a9a   ; su Y
	rr l		;7a9b
	rra			;7a9d
	rr l		;7a9e
	ld a,l			;7aa0
	dec a			;7aa1   ; una linea mas arriba
	ld (iy+000h),a		;7aa2   ; Y de la flecha
	ld b,a			;7aa5
	ld (iy+001h),030h		;7aa6   ; X 0x30
	ld a,(0bc09h)		;7aaa   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	and a			;7aad   ; en 2P la del jugador 2 al lado (X 0x38)
	jr z,L_7AB8		;7aae
	ld a,b			;7ab0
	ld (iy+008h),a		;7ab1
	ld (iy+009h),038h		;7ab4
L_7AB8:
	call manda_sprites		;7ab8   ; manda_sprites: Los atributos de 0xBC80 a la VRAM 0xFA00
	ld a,019h		;7abb
	call pon_r6		;7abd
	ret			;7ac0
pausa_cuadro:		; Cada 16 cuadros: la flecha del jugador 1 con su palanca y botones, y la del 2 en 2P [b02:9E6A, la rutina cambia en el disco]
	ld a,(0bd91h)		;7ac1   ; 0xBD91 contador de cuadros 1
	cp 010h		;7ac4
	jr c,pausa_j2		;7ac6
	ld iy,0bc80h		;7ac8   ; 0xBC80 atributos de los sprites
	call pausa_flecha		;7acc   ; mueve la flecha (0x7BEA) y mira los botones (0x7B15)
	ld (0bd91h),a		;7acf   ; 0xBD91 contador de cuadros 1
	call manda_sprites		;7ad2   ; manda_sprites: Los atributos de 0xBC80 a la VRAM 0xFA00
	call pausa_botones		;7ad5   ; pausa_botones: Boton B
pausa_j2:		; La flecha del jugador 2 (sprite 0xBC88) [b02:9E9A, la rutina cambia en el disco]
	ld a,(0bc09h)		;7ad8   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	and a			;7adb
	ret z			;7adc
	ld a,(0bd92h)		;7add   ; 0xBD92 contador de cuadros 2
	cp 010h		;7ae0
	ret c			;7ae2
	ld iy,0bc88h		;7ae3
	ld a,(0bd68h)		;7ae7
	push af			;7aea
	ld a,(0bd6dh)		;7aeb   ; 0xBD6D palanca del jugador 2
	ld (0bd68h),a		;7aee
	ld a,(0bd54h)		;7af1   ; 0xBD54 J2 boton A (pulsado ahora)
	ld (0bd50h),a		;7af4
	ld a,(0bd56h)		;7af7   ; 0xBD56 J2 boton B (pulsado ahora)
	ld (0bd52h),a		;7afa
	xor a			;7afd
	ld (0bd54h),a		;7afe   ; 0xBD54 J2 boton A (pulsado ahora)
	ld (0bd56h),a		;7b01   ; 0xBD56 J2 boton B (pulsado ahora)
	call pausa_flecha		;7b04   ; pausa_flecha: Mueve la flecha de la pausa con la palanca
	ld (0bd92h),a		;7b07   ; 0xBD92 contador de cuadros 2
	call manda_sprites		;7b0a   ; manda_sprites: Los atributos de 0xBC80 a la VRAM 0xFA00
	call pausa_botones		;7b0d   ; pausa_botones: Boton B
	pop af			;7b10
	ld (0bd68h),a		;7b11
	ret			;7b14
pausa_botones:		; Boton B: quita la pausa (0xBD62); boton A sin palanca: coge el objeto de la flecha [b02:9ED7]
	ld a,(0bd52h)		;7b15   ; 0xE60E botones del jugador que se mueve (B)
	and a			;7b18
	jr z,L_7B25		;7b19
	xor a			;7b1b
	ld (0bd52h),a		;7b1c   ; 0xE60E botones del jugador que se mueve (B)
	ld a,0ffh		;7b1f
	ld (0bd62h),a		;7b21   ; 0xBD62 STOP, la pausa (pulsado ahora)
	ret			;7b24
L_7B25:
	ld a,(0bd68h)		;7b25   ; 0xE618 palanca del jugador que se mueve
	and a			;7b28
	ret nz			;7b29
	ld a,(0bd50h)		;7b2a   ; 0xE60C botones del jugador que se mueve (A)
	and a			;7b2d
	ret z			;7b2e
	xor a			;7b2f
	ld (0bd50h),a		;7b30   ; 0xE60C botones del jugador que se mueve (A)
	ld a,(0bd34h)		;7b33   ; 0xBD34 fase especial
	and a			;7b36
	ret nz			;7b37
	ld a,(iy+003h)		;7b38   ; el objeto: fila (+3) + columna (+7); si no le queda ninguno, nada
	ld b,(iy+007h)		;7b3b
	add a,b			;7b3e
	ld b,a			;7b3f
	ld hl,0bc20h		;7b40   ; 0xBC20 objetos que lleva el jugador (5)
	add a,l			;7b43   ; HL + A
	jr nc,L_7B47		;7b44
	inc h			;7b46   ; acarreo
L_7B47:
	ld l,a			;7b47
	ld a,(hl)			;7b48
	and a			;7b49
	ret z			;7b4a
	ld a,(0bc19h)		;7b4b   ; en contrarreloj no se gastan
	and a			;7b4e
	jr nz,coge_objeto		;7b4f
	dec (hl)			;7b51   ; uno menos, y su cifra en la ventana y en el marcador
	push bc			;7b52
	push hl			;7b53
	call orden_letras_98		;7b54   ; orden_letras_98: La misma con la Y de origen 0x98
	ld hl,(0bc45h)		;7b57   ; 0xBC45 casilla de pantalla de arriba
	ld de,002a9h		;7b5a
	add hl,de			;7b5d
	ld a,h			;7b5e
	and 003h		;7b5f
	ld h,a			;7b61
	ld a,(iy+007h)		;7b62
	and a			;7b65
	jr z,L_7B6F		;7b66
	ld b,a			;7b68
	ld a,l			;7b69
L_7B6A:
	add a,005h		;7b6a
	djnz L_7B6A		;7b6c
	ld l,a			;7b6e
L_7B6F:
	ld a,(iy+003h)		;7b6f   ; fila 1 de la ventana: 3 filas de casillas mas abajo
	and a			;7b72
	jr z,L_7B7D		;7b73
	ld de,00060h		;7b75
	add hl,de			;7b78
	ld a,h			;7b79
	and 003h		;7b7a
	ld h,a			;7b7c
L_7B7D:
	ld a,0c0h		;7b7d
	ld (0bc32h),a		;7b7f   ; 0xBC32 Y de las letras en la pagina 3
	ld a,032h		;7b82
	call letra		;7b84   ; letra: La letra A en la casilla HL
	pop de			;7b87
	ld a,(de)			;7b88
	call letra		;7b89   ; letra: La letra A en la casilla HL
	pop bc			;7b8c
	push bc			;7b8d
	ld hl,00420h		;7b8e
	inc b			;7b91
	xor a			;7b92
L_7B93:
	add a,004h		;7b93
	djnz L_7B93		;7b95
	add a,l			;7b97
	ld l,a			;7b98
	ld a,032h		;7b99
	call letra		;7b9b   ; letra: La letra A en la casilla HL
	ld a,(de)			;7b9e
	call letra		;7b9f   ; letra: La letra A en la casilla HL
	pop bc			;7ba2
coge_objeto:		; El objeto 4 es "salir de la fase"; los demas a la mano (0xBD98 / 0xBD9A) con sus usos (0x7BE6), sonido 0x0B [b02:9F65]
	ld a,b			;7ba3
	cp 004h		;7ba4
	jr z,sale_de_fase		;7ba6
	ld hl,07be6h		;7ba8
	add a,l			;7bab   ; HL + A
	jr nc,L_7BAF		;7bac
	inc h			;7bae   ; acarreo
L_7BAF:
	ld l,a			;7baf   ; el puntero
	push iy		;7bb0   ; IY = el objeto
	pop de			;7bb2
	ld a,e			;7bb3   ; el jugador 1 o el 2 (por la direccion del objeto)
	and 00fh		;7bb4
	jr nz,coge_objeto_j2		;7bb6
	ld a,b			;7bb8
	inc a			;7bb9
	ld (0bd98h),a		;7bba   ; 0xBD98 J1: objeto en la mano
	ld a,(hl)			;7bbd
	ld (0bd99h),a		;7bbe   ; 0xBD99 J1: usos que le quedan
	ld a,00bh		;7bc1
	call pide_sonido		;7bc3   ; pide_sonido: Efecto A
	ret			;7bc6
coge_objeto_j2:		; Lo mismo para el jugador 2 [b02:9F89]
	ld a,b			;7bc7
	inc a			;7bc8
	ld (0bd9ah),a		;7bc9   ; 0xBD9A J2: objeto en la mano
	ld a,(hl)			;7bcc
	ld (0bd9bh),a		;7bcd   ; 0xBD9B J2: usos que le quedan
	ld a,00bh		;7bd0
	call pide_sonido		;7bd2   ; pide_sonido: Efecto A
	ret			;7bd5
sale_de_fase:		; El objeto 4: fase superada a medias (0xBD6C = 2), salvo en contrarreloj [b02:9F98]
	ld a,(0bc19h)		;7bd6   ; 0xBC19 fase de bonificacion (contrarreloj)
	and a			;7bd9
	ret nz			;7bda
	ld a,002h		;7bdb
	ld (0bd6ch),a		;7bdd   ; 0xBD6C fase superada
	ret			;7be0

; ----------------------------------------------------------------------
; DATOS colores_tiros: Color de los tiros de cada tipo (0x10-0x14), L_6853
;   [b02:9FA3]
;   0x7be1..0x7be6  (5 bytes)
DATA_colores_tiros:
	defb 00ah,00fh,00eh,007h,00ch	; 7be1

; ----------------------------------------------------------------------
; DATOS usos_objetos: Usos de cada objeto (0-3) al cogerlo (coge_objeto,
;   0x7BA8) [b02:9FA8]
;   0x7be6..0x7bea  (4 bytes)
DATA_usos_objetos:
	defb 00ah,00ah,001h,00ah	; 7be6

; ======================================================================
; CODIGO 0x7bea..0x7cb3  (201 bytes)
; ======================================================================


pausa_flecha:		; Mueve la flecha de la pausa con la palanca; A = 0x10 (los cuadros de espera) [b02:9FAC]
	ld a,(0bd34h)		;7bea   ; 0xBD34 fase especial
	and a			;7bed   ; en fase de jefe no hay ventana
	ret nz			;7bee
	ld a,(0bd68h)		;7bef   ; 0xE618 palanca del jugador que se mueve
	and a			;7bf2   ; sin palanca: nada
	jr z,L_7C13		;7bf3
	cp 001h		;7bf5   ; 1 arriba; 2-4 derecha; 5 abajo; 6-8 izquierda
	jr z,flecha_arriba		;7bf7
	cp 002h		;7bf9
	jr z,flecha_derecha		;7bfb
	cp 003h		;7bfd
	jr z,flecha_derecha		;7bff
	cp 004h		;7c01
	jr z,flecha_derecha		;7c03
	cp 005h		;7c05
	jr z,flecha_abajo		;7c07
	cp 006h		;7c09
	jr z,flecha_izquierda		;7c0b
	cp 007h		;7c0d
	jr z,flecha_izquierda		;7c0f
	jr flecha_izquierda		;7c11
L_7C13:
	ld a,010h		;7c13
	ret			;7c15
flecha_arriba:		; Arriba: a la fila 0 (24 puntos mas arriba) [b02:9FD8]
	ld a,(iy+003h)		;7c16   ; la fila de la flecha: el byte de color del primer sprite (+3)
	and a			;7c19   ; ya en la 0
	jr z,L_7C13		;7c1a
	ld (iy+003h),000h		;7c1c   ; fila 0
	ld a,(iy+000h)		;7c20   ; 24 puntos mas arriba
	sub 018h		;7c23
	ld (iy+000h),a		;7c25
	jr flecha_hecha		;7c28
flecha_derecha:		; Derecha: columna + 1 (de la 2 de la fila 0 pasa a la fila 1) [b02:9FEC]
	ld a,(iy+007h)		;7c2a
	cp 002h		;7c2d
	jr nz,flecha_partida		;7c2f
	call flecha_izquierda		;7c31   ; b03 flecha_izquierda: Izquierda
	call flecha_izquierda		;7c34   ; b03 flecha_izquierda: Izquierda
	call flecha_abajo		;7c37   ; b03 flecha_abajo: Abajo
	jr flecha_hecha		;7c3a
flecha_partida:		; Sigue en b03:A000 (la instruccion de 9FFF esta partida entre los dos bancos) [b02:9FFE]
	ld b,a			;7c3c
	ld a,(iy+003h)		;7c3d
flecha_sigue:		; La flecha de la pausa (viene de b02:9FFE) [b03:A002]
	and a			;7c40   ; en la fila de abajo y moviendo a la izquierda desde la columna 1: sube (0x7C16) y va al final
	jr z,flecha_der_mas		;7c41
	ld a,b			;7c43
	cp 001h		;7c44
	jr nz,flecha_der_mas		;7c46
	call flecha_arriba		;7c48   ; b02 flecha_arriba: Arriba
	call flecha_izquierda		;7c4b   ; flecha_izquierda: Izquierda
	jr flecha_hecha		;7c4e
flecha_der_mas:		; Columna + 1: 40 puntos a la derecha [b03:A012]
	inc (iy+007h)		;7c50
	ld a,(iy+001h)		;7c53
	add a,028h		;7c56
	ld (iy+001h),a		;7c58
	jr flecha_hecha		;7c5b
flecha_abajo:		; Abajo: de la fila 0 a la 1 (24 puntos mas abajo), salvo desde la columna 2 [b03:A01F]
	ld a,(iy+003h)		;7c5d   ; ya en la fila 1
	and a			;7c60
	jr nz,L_7C13		;7c61
	ld a,(iy+007h)		;7c63   ; desde la columna 2 no se baja
	cp 002h		;7c66
	jr z,L_7C13		;7c68
	ld (iy+003h),003h		;7c6a   ; fila 1 (en +3 vale 3)
	ld a,(iy+000h)		;7c6e   ; 24 puntos mas abajo
	add a,018h		;7c71
	ld (iy+000h),a		;7c73
	jr flecha_hecha		;7c76
flecha_izquierda:		; Izquierda: columna - 1; desde la 0 de la fila 1 pasa al final de la 0 [b03:A03A]
	ld a,(iy+007h)		;7c78
	and a			;7c7b
	jr nz,flecha_izq_menos		;7c7c
	ld a,(iy+003h)		;7c7e
	and a			;7c81
	jr nz,L_7C8C		;7c82
	call flecha_derecha		;7c84   ; b02 flecha_derecha: Derecha
	call flecha_abajo		;7c87   ; flecha_abajo: Abajo
	jr flecha_hecha		;7c8a
L_7C8C:
	call flecha_arriba		;7c8c   ; b02 flecha_arriba: Arriba
	call flecha_derecha		;7c8f   ; b02 flecha_derecha: Derecha
	call flecha_derecha		;7c92   ; b02 flecha_derecha: Derecha
	jr flecha_hecha		;7c95
flecha_izq_menos:		; 40 puntos a la izquierda [b03:A059]
	dec (iy+007h)		;7c97
	ld a,(iy+001h)		;7c9a
	sub 028h		;7c9d
	ld (iy+001h),a		;7c9f
flecha_hecha:		; A = 0 [b03:A064, la rutina cambia en el disco]
	xor a			;7ca2
	ret			;7ca3
L_7CA4:
	push iy		;7ca4
	pop hl			;7ca6   ; HL = la ficha
	ld b,010h		;7ca7
L_7CA9:
	ld (hl),000h		;7ca9
	inc hl			;7cab
	djnz L_7CA9		;7cac
	ld (iy+000h),0ech		;7cae   ; sprite fuera (Y 0xEC)
	ret			;7cb2

; ----------------------------------------------------------------------
; DATOS sin_lectores_7cb3: Sin lectores (ni puntero ni lectura medida):
;   bloques de 8 bytes 0xFF y 8 bytes de otra cosa
;   0x7cb3..0x7e00  (333 bytes)
DATA_sin_lectores_7cb3:
	defb 044h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a0h,080h,0a0h,082h,001h,048h,008h	; 7cb3  D.............H.
	defb 01ah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,084h,0a0h,0f0h,0a0h,00ch,0eeh,043h	; 7cc3  ...............C
	defb 01ah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a0h,0a0h,0a0h,0a0h,003h,00dh,002h	; 7cd3  ................
	defb 001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a2h,0f0h,0a0h,080h,027h,00ch,04ah	; 7ce3  .............'.J
	defb 0e0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,0e0h,0c0h,080h,008h,068h,008h	; 7cf3  ..............h.
	defb 02eh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,0c0h,0a2h,020h,008h,048h,004h	; 7d03  ............ .H.
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,0a0h,070h,0a0h,008h,08ah,02ah	; 7d13  ...........p...*
	defb 0a0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a0h,0a0h,0a0h,0a0h,04ch,0ceh,028h	; 7d23  .............L.(
	defb 024h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,0c0h,0b0h,0a2h,000h,07bh,01bh	; 7d33  $.............{.
	defb 0aah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a0h,0a0h,0a0h,0a0h,0aah,018h,020h	; 7d43  ...............
	defb 028h,0f7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a0h,0a0h,0a0h,080h,00bh,080h,000h	; 7d53  (...............
	defb 02bh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,0c0h,0f0h,030h,042h,0aah,0c0h	; 7d63  +...........0B..
	defb 08ch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a0h,0c0h,0e0h,0a0h,068h,044h,0a2h	; 7d73  .............hD.
	defb 089h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a0h,0c0h,068h,0e0h,02ch,03eh,009h	; 7d83  ...........h.,>.
	defb 080h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,082h,080h,080h,0b0h,001h,01ch,0a1h	; 7d93  ................
	defb 042h,0ffh,0ffh,0ffh,0fbh,0ffh,0ffh,0ffh,0ffh,0c0h,0a0h,0c0h,0a0h,090h,078h,06dh	; 7da3  B.............xm
	defb 00eh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0b2h,0a0h,0a2h,0a0h,02ch,0cdh,088h	; 7db3  .............,..
	defb 009h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e2h,002h,082h,060h,005h,08ch,000h	; 7dc3  ............`...
	defb 029h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a0h,0e0h,0a0h,0b2h,0a2h,020h,00fh	; 7dd3  )............. .
	defb 022h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,0c0h,020h,0e0h,000h,0a0h,0aeh	; 7de3  ".......... ....
	defb 028h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,080h,0a0h,0a0h	; 7df3  (............

; ----------------------------------------------------------------------
; DATOS bufer_demo: Donde elige_demo (0x5DD7) copia las pulsaciones de la demo
;   que toca (sector 0x3C + demo): lo que trae el disco aqui se pisa antes de
;   leerse
;   0x7e00..0x8000  (512 bytes)
DATA_bufer_demo:
	defb 0a8h,02ch,000h,08ah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,052h,080h,0a0h,082h	; 7e00  .,..........R...
	defb 02eh,00ah,086h,08ah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,060h,0aah,090h,0a0h	; 7e10  ............`...
	defb 02bh,04ah,08ch,082h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,080h,0e2h,0a2h	; 7e20  +J..............
	defb 002h,008h,080h,0c8h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,0c0h,083h,088h	; 7e30  ................
	defb 09ah,088h,04ah,0edh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,0e0h,0a0h,080h	; 7e40  ..J.............
	defb 005h,00bh,089h,008h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a2h,0e0h,0a0h,0c0h	; 7e50  ................
	defb 0a9h,0c8h,061h,080h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,0c0h,0e0h,0a8h	; 7e60  ..a.............
	defb 088h,089h,048h,0a8h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,082h,082h,0c0h	; 7e70  ..H.............
	defb 01dh,022h,0a3h,082h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a2h,0c2h,0b0h,0c0h	; 7e80  ."..............
	defb 008h,0e9h,020h,08eh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,020h,0e0h,0a0h	; 7e90  .. .......... ..
	defb 0c0h,002h,0aah,008h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,020h,080h,0f2h,06ah	; 7ea0  ............ ..j
	defb 032h,049h,008h,0f8h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,0b0h,072h,0f2h	; 7eb0  2I............r.
	defb 006h,0aah,008h,088h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a0h,0c0h,082h,0c0h	; 7ec0  ................
	defb 08ah,02ah,028h,021h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a2h,060h,0a2h,0a0h	; 7ed0  .*(!.........`..
	defb 044h,0a0h,089h,00eh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0d2h,0c2h,0a0h,0c2h	; 7ee0  D...............
	defb 0edh,084h,088h,009h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a0h,082h,0a0h,0a0h	; 7ef0  ................
	defb 048h,000h,084h,088h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a2h,0a0h,0f2h,0a0h	; 7f00  H...............
	defb 000h,0f8h,028h,024h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0b4h,0a0h,0f0h,0e2h	; 7f10  ..($............
	defb 02ah,063h,028h,042h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a2h,0c0h,0a2h,0f0h	; 7f20  *c(B............
	defb 0ceh,067h,00eh,008h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0b2h,0e2h,0a0h,0e0h	; 7f30  .g..............
	defb 0aeh,088h,08bh,080h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,024h,0f0h,080h	; 7f40  .............$..
	defb 008h,0e8h,068h,0a9h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e2h,0b2h,0a2h,0a2h	; 7f50  ..h.............
	defb 020h,00ah,06ch,02ch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a2h,0a0h,0c0h,0a0h	; 7f60   .l,............
	defb 02ah,088h,008h,028h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,0b2h,080h,0e0h	; 7f70  *..(............
	defb 029h,098h,088h,0a0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,080h,0a0h,0e0h	; 7f80  )...............
	defb 088h,03bh,098h,0a0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a0h,0b2h,0a0h,0b2h	; 7f90  ................
	defb 023h,0a1h,020h,0c8h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a2h,0a0h,0a0h,0fah	; 7fa0  #. .............
	defb 002h,002h,024h,08ah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,080h,080h,0e2h	; 7fb0  ..$.............
	defb 008h,022h,008h,088h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,022h,022h,0a2h,0fah	; 7fc0  ."..........""..
	defb 002h,02ah,084h,008h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0b0h,0e0h,0a0h,0a2h	; 7fd0  .*..............
	defb 042h,04ah,08ah,0a0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a0h,080h,0b0h,0e0h	; 7fe0  BJ..............
	defb 006h,086h,00bh,02ah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,002h,0d3h,020h,013h	; 7ff0  ...*.......... .
