; ==========================================================================
; QUINPL - disquete MSX2+ - juego
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; Etiquetas que no caen en ninguna posicion emitida del listado
; (destinos fuera del binario o dentro de una instruccion).
; ----------------------------------------------------------------------
espera_opll:	equ 0x04021
pon_borde:	equ 0x0412a
psg_registro_b:	equ 0x0426e
pieza_18_curva:	equ 0x04335
flecha_partida:	equ 0x06a2d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4000..0x4010  (16 bytes)
DATA_4000:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4000  ................

; ======================================================================
; CODIGO 0x4010..0x43e7  (983 bytes)
; ======================================================================


L_4010:
	di			;4010
L_4011:
	ld sp,(0fc4ah)		;4011
jefe_33:		; El de la fase 0x33 (0xFD9F) [b00:53BB]
	ld hl,0fd9fh		;4015   ; 0xFD9F H.TIMI
caja_normal:		; Caja de 8 puntos [b03:B80A]
	ld de,08153h		;4018
L_401B:
	ld bc,00005h		;401b
L_401E:
	ldir		;401e
L_4020:
	ld a,0c9h		;4020
eco_c_pon:		; El del canal C: 4 cuadros [b14:6752]
	ld (0fd9ah),a		;4022
L_4025:
	ld (0fd9fh),a		;4025   ; 0xFD9F H.TIMI
L_4028:
	call 00041h		;4028   ; BIOS DISSCR - Inhibits the screen display
L_402B:
	call 00138h		;402b   ; BIOS RSLREG - Reads the primary slot register
L_402E:
	rrca			;402e
L_402F:
	rrca			;402f
L_4030:
	and 003h		;4030
L_4032:
	ld c,a			;4032
L_4033:
	ld b,000h		;4033
L_4035:
	ld hl,0fcc1h		;4035
L_4038:
	add hl,bc			;4038
L_4039:
	ld c,a			;4039
L_403A:
	ld a,(hl)			;403a
L_403B:
	and 080h		;403b
L_403D:
	or c			;403d
L_403E:
	ld c,a			;403e
L_403F:
	inc hl			;403f
L_4040:
	inc hl			;4040
L_4041:
	inc hl			;4041
L_4042:
	inc hl			;4042
L_4043:
	ld a,(hl)			;4043
L_4044:
	and 00ch		;4044
L_4046:
	or c			;4046
L_4047:
	ld (0bc0bh),a		;4047   ; 0xBC0B tanda de musica de la fase
L_404A:
	di			;404a
tabla_byte_e012:		; Sin llamar: A = 0xBC0B y sigue en tabla_byte [b02:938A]
	ld a,(0bc0bh)		;404b   ; 0xBC0B tanda de musica de la fase
L_404E:
	ld hl,0bc00h		;404e   ; 0xBC00 partida de verdad (1) o demo (0)
L_4051:
	ld (hl),000h		;4051
L_4053:
	ld de,0bc01h		;4053
L_4056:
	ld bc,02200h		;4056
L_4059:
	ldir		;4059
L_405B:
	ld (0bc0bh),a		;405b   ; 0xBC0B tanda de musica de la fase
golpe_comun:		; Los demas: 0x8500 y el choque con el jugador (0x440B) [b03:AA15]
	call 08500h		;405e   ; presentacion: El logotipo de Bit2 en SCREEN 2 con cuatro sprites que vuela (juego_8000)
L_4061:
	ld a,005h		;4061
L_4063:
	ld ix,001b5h		;4063
L_4067:
	call 0015fh		;4067   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way
L_406A:
	call L_60F4		;406a
L_406D:
	ld hl,0fbf0h		;406d
L_4070:
	ld (0f3f8h),hl		;4070
L_4073:
	ld (0f3fah),hl		;4073
L_4076:
	ld hl,0bd10h		;4076   ; 0xBD10 lista de registros de la interrupcion de linea
L_4079:
	ld (hl),000h		;4079
L_407B:
	inc hl			;407b
L_407C:
	ld (hl),097h		;407c
L_407E:
	inc hl			;407e
L_407F:
	ld a,(0ffe7h)		;407f   ; 0xFFE7 RG8SAV
L_4082:
	or 002h		;4082
L_4084:
	ld (hl),a			;4084
L_4085:
	inc hl			;4085
L_4086:
	ld (hl),088h		;4086
L_4088:
	inc hl			;4088
L_4089:
	ld (hl),03fh		;4089
L_408B:
	inc hl			;408b
L_408C:
	ld (hl),082h		;408c
L_408E:
	inc hl			;408e
L_408F:
	ld (hl),01ch		;408f
L_4091:
	inc hl			;4091
L_4092:
	ld (hl),093h		;4092
L_4094:
	inc hl			;4094
L_4095:
	ld a,(0f3dfh)		;4095
L_4098:
	or 010h		;4098
L_409A:
	ld (hl),a			;409a
L_409B:
	inc hl			;409b
L_409C:
	ld (hl),080h		;409c
L_409E:
	ld hl,0bd20h		;409e
L_40A1:
	ld a,(0f3dfh)		;40a1
L_40A4:
	and 0efh		;40a4
L_40A6:
	ld (hl),a			;40a6
L_40A7:
	inc hl			;40a7
L_40A8:
	ld (hl),080h		;40a8
L_40AA:
	inc hl			;40aa
L_40AB:
	ld (hl),01fh		;40ab
L_40AD:
	inc hl			;40ad
L_40AE:
	ld (hl),082h		;40ae
L_40B0:
	inc hl			;40b0
L_40B1:
	inc hl			;40b1
L_40B2:
	ld (hl),097h		;40b2
L_40B4:
	inc hl			;40b4
L_40B5:
	ld a,(0ffe7h)		;40b5   ; 0xFFE7 RG8SAV
L_40B8:
	and 0fdh		;40b8
L_40BA:
	ld (hl),a			;40ba
L_40BB:
	inc hl			;40bb
L_40BC:
	ld (hl),088h		;40bc
L_40BE:
	inc hl			;40be
L_40BF:
	call 08358h		;40bf
L_40C2:
	call 082beh		;40c2   ; busca_msx_music: Busca en los 16 slots la ROM de MSX-MUSIC (juego_8000)
L_40C5:
	call 0827ah		;40c5
entrada_10:		; Un 0 (o en la segunda vuelta, de 10 a 15): la 10 [b03:BF9B]
	ld a,00ah		;40c8
L_40CA:
	call 08000h		;40ca
L_40CD:
	ld a,008h		;40cd
L_40CF:
	call 08005h		;40cf
L_40D2:
	ld a,009h		;40d2
L_40D4:
	call 0800ah		;40d4
L_40D7:
	ld a,007h		;40d7
fase_especial_hecha:		; La fase especial: espera a la animacion de 0xBD39 [b00:48C5]
	call 0800fh		;40d9
L_40DC:
	ld a,001h		;40dc
L_40DE:
	ld (0bc02h),a		;40de
L_40E1:
	call silencio		;40e1   ; silencio: Calla todo
L_40E4:
	ld a,003h		;40e4
L_40E6:
	call 00141h		;40e6   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
L_40E9:
	bit 3,a		;40e9
L_40EB:
	jr nz,L_40F1		;40eb
	xor a			;40ed
	ld (0bc0eh),a		;40ee   ; 0xBC0E SRAM del FM-PAC (0x54 si la hay)
L_40F1:
	ld a,008h		;40f1
L_40F3:
	call 00141h		;40f3   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
L_40F6:
	bit 3,a		;40f6
L_40F8:
	jr nz,L_410B		;40f8
	call 083c5h		;40fa
	ld a,007h		;40fd
	call 00141h		;40ff   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 5,a		;4102
	jr nz,L_410B		;4104
	ld a,001h		;4106
	ld (0bc03h),a		;4108
L_410B:
	di			;410b
L_410C:
	ld hl,053b6h		;410c
L_410F:
	ld (0fd9bh),hl		;410f
L_4112:
	ld a,0c3h		;4112
L_4114:
	ld (0fd9ah),a		;4114
L_4117:
	ei			;4117
L_4118:
	xor a			;4118
L_4119:
	ld (0bc05h),a		;4119   ; 0xBC05 la demo esta en marcha
L_411C:
	ld (0bc06h),a		;411c   ; 0xBC06 la demo ya lee sus pulsaciones
L_411F:
	ld (0bc00h),a		;411f   ; 0xBC00 partida de verdad (1) o demo (0)
fundido_paso:		; Paso siguiente [b14:66FF]
	inc a			;4122
L_4123:
	ld (0bc02h),a		;4123
L_4126:
	call 00041h		;4126   ; BIOS DISSCR - Inhibits the screen display
L_4129:
	call L_4FE1		;4129
L_412C:
	call silencio		;412c   ; silencio: Calla todo
L_412F:
	call borra_puntuacion		;412f   ; borra_puntuacion: 0xBD00-0xBD0B a cero
L_4132:
	call L_607B		;4132
L_4135:
	call borra_vram		;4135   ; borra_vram: Las paginas 0 y 1 de la VRAM
L_4138:
	xor a			;4138
L_4139:
	call pon_paleta		;4139   ; pon_paleta: Paleta A de la tabla de 0x4D6D
L_413C:
	ld a,00dh		;413c
L_413E:
	call 08051h		;413e
L_4141:
	xor a			;4141
L_4142:
	ld (0bd7ch),a		;4142
L_4145:
	ld hl,09c00h		;4145
L_4148:
	ld e,(hl)			;4148
L_4149:
	inc hl			;4149
L_414A:
	ld d,(hl)			;414a
L_414B:
	call dibuja_guion		;414b   ; dibuja_guion: Dibuja un guion de piezas
L_414E:
	ld a,0c0h		;414e
L_4150:
	ld (0bc32h),a		;4150   ; 0xBC32 Y de las letras en la pagina 3
L_4153:
	call orden_letras		;4153   ; orden_letras: Copia en 0xBDA0 la orden de 0x4FA5
L_4156:
	ld hl,00267h		;4156
L_4159:
	ld de,058e1h		;4159
L_415C:
	call L_4FBC		;415c
L_415F:
	ld hl,002a7h		;415f
L_4162:
	ld de,058e9h		;4162
L_4165:
	call L_4FBC		;4165
L_4168:
	ld hl,002e7h		;4168
L_416B:
	ld de,058f1h		;416b
L_416E:
	call L_4FBC		;416e
L_4171:
	ld a,01eh		;4171
L_4173:
	call pon_r6		;4173   ; pon_r6: R#6
L_4176:
	ld iy,0dc00h		;4176   ; 0xDC00 objetos-sprite (32 x 16 bytes)
L_417A:
	ld (iy+003h),005h		;417a
L_417E:
	call L_50A9		;417e
L_4181:
	call borra_objetos		;4181   ; borra_objetos: A cero 0xDC40-0xE8FF y 0xCC00-0xCFFF, y los 32 sprites de 0x
L_4184:
	call prepara_sprites		;4184   ; prepara_sprites: Los 32 objetos de 0xDC00
L_4187:
	ld iy,0bc80h		;4187   ; 0xBC80 atributos de los sprites
L_418B:
	ld (iy+000h),093h		;418b
L_418F:
	ld (iy+001h),025h		;418f
L_4193:
	ld (iy+002h),044h		;4193
L_4197:
	call L_532D		;4197
L_419A:
	call L_71E7		;419a
L_419D:
	call 00044h		;419d   ; BIOS ENASCR - Displays the screen
L_41A0:
	xor a			;41a0
L_41A1:
	ld (0bc09h),a		;41a1   ; 0xBC09 modo: 0 = 1P, 1 = 2P
L_41A4:
	xor a			;41a4
L_41A5:
	ld (0bd90h),a		;41a5   ; 0xBD90 contador de cuadros 0
L_41A8:
	ld (0bd50h),a		;41a8   ; 0xBD50 botones del jugador que se mueve (A)
L_41AB:
	call silencio		;41ab   ; silencio: Calla todo
L_41AE:
	ld a,001h		;41ae
L_41B0:
	call pide_musica		;41b0   ; pide_musica: Musica A
L_41B3:
	ld a,(0bdd2h)		;41b3   ; 0xBDD2 musica pedida
L_41B6:
	ld b,a			;41b6
L_41B7:
	ld a,(0bdd3h)		;41b7   ; 0xBDD3 musica sonando
L_41BA:
	or b			;41ba
L_41BB:
	jr z,L_4217		;41bb
L_41BD:
	ld a,(0bd50h)		;41bd   ; 0xBD50 botones del jugador que se mueve (A)
L_41C0:
	and a			;41c0
L_41C1:
	jr nz,sale_de_bonificacion		;41c1
L_41C3:
	ld a,(0bd90h)		;41c3   ; 0xBD90 contador de cuadros 0
L_41C6:
	cp 008h		;41c6
L_41C8:
	jr c,L_41B3		;41c8
L_41CA:
	xor a			;41ca
L_41CB:
	ld (0bd90h),a		;41cb   ; 0xBD90 contador de cuadros 0
L_41CE:
	ld a,(0bd68h)		;41ce   ; 0xBD68 palanca del jugador 1
L_41D1:
	cp 001h		;41d1
L_41D3:
	jr z,L_41F4		;41d3
L_41D5:
	cp 005h		;41d5
L_41D7:
	jr nz,L_41B3		;41d7
	ld a,(iy+000h)		;41d9
	cp 093h		;41dc
	jr z,L_41EC		;41de
	cp 0a3h		;41e0
	jr nz,L_41B3		;41e2
	ld (iy+000h),0b3h		;41e4
	ld a,002h		;41e8
	jr L_4206		;41ea
L_41EC:
	ld (iy+000h),0a3h		;41ec
	ld a,001h		;41f0
	jr L_4206		;41f2
L_41F4:
	ld a,(iy+000h)		;41f4
	cp 0a3h		;41f7
	jr z,L_4201		;41f9
	cp 0b3h		;41fb
	jr z,L_41EC		;41fd
	jr L_41B3		;41ff
L_4201:
	ld (iy+000h),093h		;4201
	xor a			;4205
L_4206:
	ld (0bc09h),a		;4206   ; 0xBC09 modo: 0 = 1P, 1 = 2P
curva_y:		; Y + E [b02:8116]
	call L_532D		;4209
	jr L_41B3		;420c
sale_de_bonificacion:		; 0xBC19 = 0, fundido [b03:BAF1]
	xor a			;420e
L_420F:
	ld (0bd50h),a		;420f   ; 0xBD50 botones del jugador que se mueve (A)
L_4212:
	ld a,001h		;4212
L_4214:
	ld (0bc00h),a		;4214   ; 0xBC00 partida de verdad (1) o demo (0)
L_4217:
	call 00041h		;4217   ; BIOS DISSCR - Inhibits the screen display
L_421A:
	ld (iy+000h),0ech		;421a
L_421E:
	call L_532D		;421e
L_4221:
	call borra_vram		;4221   ; borra_vram: Las paginas 0 y 1 de la VRAM
L_4224:
	call silencio		;4224   ; silencio: Calla todo
L_4227:
	ld hl,0bc10h		;4227   ; 0xBC10 fase (0-0x33)
L_422A:
	ld b,080h		;422a
L_422C:
	ld (hl),000h		;422c
L_422E:
	inc hl			;422e
L_422F:
	djnz L_422C		;422f
L_4231:
	ld a,(0bc00h)		;4231   ; 0xBC00 partida de verdad (1) o demo (0)
L_4234:
	and a			;4234
L_4235:
	jr z,L_4254		;4235
L_4237:
	ld a,004h		;4237
L_4239:
	ld (0bc11h),a		;4239   ; 0xBC11 vidas de reserva (BCD)
L_423C:
	ld a,(0bc09h)		;423c   ; 0xBC09 modo: 0 = 1P, 1 = 2P
L_423F:
	cp 002h		;423f
L_4241:
	jr nz,L_424F		;4241
	xor a			;4243
	ld (0bc09h),a		;4244   ; 0xBC09 modo: 0 = 1P, 1 = 2P
rodador_toca:		; Mueve y mira si toca al jugador (0x8F16): 0x4118 [b03:A978]
	call L_5E22		;4247
	jp c,L_4118		;424a
	jr L_4257		;424d
L_424F:
	call 08412h		;424f   ; carga_partida: Si la SRAM tiene la firma, copia 26 bytes de 0x5610 y los re (juego_8000)
L_4252:
	jr L_4257		;4252
L_4254:
	call L_5DB3		;4254
L_4257:
	ld ix,0dc00h		;4257   ; 0xDC00 objetos-sprite (32 x 16 bytes)
L_425B:
	call 00041h		;425b   ; BIOS DISSCR - Inhibits the screen display
L_425E:
	call borra_objetos		;425e   ; borra_objetos: A cero 0xDC40-0xE8FF y 0xCC00-0xCFFF, y los 32 sprites de 0x
L_4261:
	call silencio		;4261   ; silencio: Calla todo
L_4264:
	call marcador		;4264   ; marcador: La parte de arriba
L_4267:
	ld (ix+00ah),080h		;4267
L_426B:
	ld (ix+00bh),078h		;426b
L_426F:
	ld (ix+003h),00bh		;426f
L_4273:
	ld (ix+013h),06ch		;4273
L_4277:
	ld a,(0bc09h)		;4277   ; 0xBC09 modo: 0 = 1P, 1 = 2P
L_427A:
	and a			;427a
L_427B:
	jr z,L_4299		;427b
	push ix		;427d
	ld ix,0dc20h		;427f   ; 0xDC20 jugador 2
	ld (ix+00ah),090h		;4283
	ld (ix+00bh),078h		;4287
	ld (ix+003h),00bh		;428b
	ld (ix+013h),067h		;428f
	ld (ix+01fh),001h		;4293
	pop ix		;4297
L_4299:
	ld a,(0bc25h)		;4299   ; 0xBC25 traje de los jugadores (0-2)
L_429C:
	and a			;429c
L_429D:
	jr nz,L_42A3		;429d
L_429F:
	ld a,01eh		;429f
L_42A1:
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
L_42B0:
	call L_5DF4		;42b0
L_42B3:
	call L_50A9		;42b3
L_42B6:
	call L_716C		;42b6
L_42B9:
	ld a,(0bc05h)		;42b9   ; 0xBC05 la demo esta en marcha
L_42BC:
	and a			;42bc
L_42BD:
	jr nz,L_42D5		;42bd
L_42BF:
	ld a,(0bc19h)		;42bf   ; 0xBC19 fase de bonificacion (contrarreloj)
L_42C2:
	and a			;42c2
L_42C3:
	jr nz,L_42EB		;42c3
L_42C5:
	ld a,(0bc13h)		;42c5   ; 0xBC13 segunda vuelta
L_42C8:
	and a			;42c8
L_42C9:
	jr z,reloj_99		;42c9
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
reloj_99:		; Tope 99 [b03:BE0E]
	ld a,099h		;42e0
L_42E2:
	ld (0bd31h),a		;42e2   ; 0xBD31 reloj (BCD)
L_42E5:
	xor a			;42e5
L_42E6:
	ld (0bd33h),a		;42e6   ; 0xBD33 reloj dibujado (BCD)
L_42E9:
	jr L_42F5		;42e9
L_42EB:
	ld a,040h		;42eb
	ld (0bd31h),a		;42ed   ; 0xBD31 reloj (BCD)
	ld a,041h		;42f0
	ld (0bd33h),a		;42f2   ; 0xBD33 reloj dibujado (BCD)
L_42F5:
	ld a,r		;42f5
L_42F7:
	and 01fh		;42f7
L_42F9:
	add a,028h		;42f9
L_42FB:
	ld (0bd43h),a		;42fb   ; 0xBD43 segundos para la cosa siguiente (al azar)
L_42FE:
	xor a			;42fe
L_42FF:
	ld (0bd30h),a		;42ff   ; 0xBD30 cuadros del segundo
L_4302:
	ld (0bd32h),a		;4302   ; 0xBD32 cuarto del dibujo del reloj
L_4305:
	ld (0bd52h),a		;4305   ; 0xBD52 botones del jugador que se mueve (B)
L_4308:
	ld (0bd50h),a		;4308   ; 0xBD50 botones del jugador que se mueve (A)
L_430B:
	ld (0bd5ah),a		;430b   ; 0xBD5A demo: corta (boton A)
L_430E:
	ld (0bd68h),a		;430e   ; 0xBD68 palanca del jugador 1
L_4311:
	ld (0bd90h),a		;4311   ; 0xBD90 contador de cuadros 0
L_4314:
	ld (0bd91h),a		;4314   ; 0xBD91 contador de cuadros 1
L_4317:
	ld (0bd97h),a		;4317
L_431A:
	ld (0bd54h),a		;431a   ; 0xBD54 J2 boton A (pulsado ahora)
L_431D:
	ld (0bd56h),a		;431d   ; 0xBD56 J2 boton B (pulsado ahora)
L_4320:
	ld (0bd60h),a		;4320   ; 0xBD60 F2 (pulsado ahora)
L_4323:
	ld (0bd65h),a		;4323   ; 0xBD65 F1: rendirse (pulsado ahora)
L_4326:
	call 08500h		;4326   ; presentacion: El logotipo de Bit2 en SCREEN 2 con cuatro sprites que vuela (juego_8000)
L_4329:
	call jugador		;4329   ; jugador: Un cuadro del jugador IX
L_432C:
	ld a,(0bc09h)		;432c   ; 0xBC09 modo: 0 = 1P, 1 = 2P
L_432F:
	and a			;432f
L_4330:
	jr z,L_433D		;4330
	push ix		;4332
	ld ix,0dc20h		;4334   ; 0xDC20 jugador 2
	call jugador		;4338   ; jugador: Un cuadro del jugador IX
	pop ix		;433b
L_433D:
	call 08500h		;433d   ; presentacion: El logotipo de Bit2 en SCREEN 2 con cuatro sprites que vuela (juego_8000)
L_4340:
	call prepara_sprites		;4340   ; prepara_sprites: Los 32 objetos de 0xDC00
L_4343:
	call L_532D		;4343
L_4346:
	call cifras_puntuacion		;4346   ; cifras_puntuacion: Las 8 cifras de 0xBD08-0xBD0B en 0xBD00
L_4349:
	ld a,(0bc19h)		;4349   ; 0xBC19 fase de bonificacion (contrarreloj)
L_434C:
	and a			;434c
L_434D:
	jr z,L_4353		;434d
	ld a,007h		;434f
	jr L_4383		;4351
L_4353:
	ld a,(0bc10h)		;4353   ; 0xBC10 fase (0-0x33)
L_4356:
	cp 032h		;4356
L_4358:
	jr nz,L_435E		;4358
L_435A:
	ld a,007h		;435a
L_435C:
	jr L_4383		;435c
L_435E:
	ld b,a			;435e
L_435F:
	ld a,(0bd34h)		;435f   ; 0xBD34 fase especial
L_4362:
	and a			;4362
L_4363:
	ld a,b			;4363
L_4364:
	jr z,L_436A		;4364
L_4366:
	ld a,002h		;4366
L_4368:
	jr L_4383		;4368
L_436A:
	ld b,000h		;436a
L_436C:
	sub 00ah		;436c
L_436E:
	jr c,L_4373		;436e
L_4370:
	inc b			;4370
L_4371:
	jr L_436C		;4371
L_4373:
	ld a,(0bc13h)		;4373   ; 0xBC13 segunda vuelta
L_4376:
	and a			;4376
L_4377:
	jr z,L_437E		;4377
	ld a,b			;4379
	add a,008h		;437a
	jr L_4383		;437c
L_437E:
	ld a,b			;437e
L_437F:
	add a,002h		;437f
L_4381:
	jr L_4383		;4381
L_4383:
	call pon_paleta		;4383   ; pon_paleta: Paleta A de la tabla de 0x4D6D
L_4386:
	ld a,(0bc10h)		;4386   ; 0xBC10 fase (0-0x33)
L_4389:
	cp 009h		;4389
L_438B:
	jr z,L_43A3		;438b
L_438D:
	cp 013h		;438d
L_438F:
	jr z,jefe_10		;438f
L_4391:
	cp 01dh		;4391
L_4393:
	jr z,jefe_20		;4393
L_4395:
	cp 027h		;4395
L_4397:
	jr z,jefe_30		;4397
L_4399:
	cp 031h		;4399
L_439B:
	jr z,jefe_40		;439b
L_439D:
	cp 033h		;439d
L_439F:
	jr z,L_43BC		;439f
L_43A1:
	jr $+106		;43a1
L_43A3:
	ld hl,043e7h		;43a3
L_43A6:
	jr L_43C4		;43a6
jefe_10:		; El jefe de la fase 10: banco 0x16 desde 0x43EB [b00:53A2]
	ld hl,043ebh		;43a8

; ----------------------------------------------------------------------
; ===== Sprites a la VRAM =====
; ----------------------------------------------------------------------
manda_sprites:		; Los atributos de 0xBC80 a la VRAM 0xFA00 (salta lo que hay debajo, de una version anterior) [b00:5498]
	jr L_43C4		;43ab
jefe_20:		; El de la 20 (0x43EF) [b00:53A7]
	ld hl,043efh		;43ad
L_43B0:
	jr L_43C4		;43b0
jefe_30:		; El de la 30 (0x43F3) [b00:53AC]
	ld hl,043f3h		;43b2
L_43B5:
	jr L_43C4		;43b5
jefe_40:		; El de la 40 (0x43F7) [b00:53B1]
	ld hl,043f7h		;43b7
L_43BA:
	jr L_43C4		;43ba
L_43BC:
	ld a,00dh		;43bc
tiro_fuera:		; El tiro se acaba (0x8613) [b02:8D9B]
	call pon_paleta		;43be   ; pon_paleta: Paleta A de la tabla de 0x4D6D
choque_jugador:		; El choque con el jugador [b03:AA18]
	jp fase_en_marcha		;43c1   ; fase_en_marcha: Enciende la pantalla y entra en el bucle del cuadro
L_43C4:
	ld a,(hl)			;43c4
L_43C5:
	ld (0bdbch),a		;43c5
L_43C8:
	inc hl			;43c8
L_43C9:
	ld a,(hl)			;43c9
L_43CA:
	ld (0bdbdh),a		;43ca
L_43CD:
	inc hl			;43cd
L_43CE:
	ld a,(hl)			;43ce
L_43CF:
	ld (0bdc0h),a		;43cf
L_43D2:
	inc hl			;43d2
L_43D3:
	ld a,(hl)			;43d3
L_43D4:
	ld (0bdc1h),a		;43d4
L_43D7:
	ld hl,043ffh		;43d7
L_43DA:
	ld de,0bdb2h		;43da
L_43DD:
	ld bc,00008h		;43dd
L_43E0:
	ldir		;43e0
L_43E2:
	call L_4D50		;43e2
L_43E5:
	jr $+38		;43e5

; ----------------------------------------------------------------------
; DATOS sin identificar  0x43e7..0x440b  (36 bytes)
DATA_43E7:
	defb 073h,003h,073h,005h,062h,003h,037h,002h,060h,003h,074h,004h,023h,005h,070h,000h	; 43e7  s.s.b.7.`.t.#.p.
	defb 073h,003h,073h,005h,073h,005h,036h,003h,054h,005h,043h,004h,032h,003h,021h,002h	; 43f7  s.s.s.6.T.C.2.!.
	defb 000h,00eh,017h,025h	; 4407

; ======================================================================
; CODIGO 0x440b..0x4b98  (1933 bytes)
; ======================================================================


fase_en_marcha:		; Enciende la pantalla y entra en el bucle del cuadro [b00:442B]
	call 00044h		;440b   ; BIOS ENASCR - Displays the screen
L_440E:
	ld a,(0bc19h)		;440e   ; contrarreloj: 0xBD39 = 2, la animacion de entrada
L_4411:
	and a			;4411
L_4412:
	jr z,L_4420		;4412
	ld a,002h		;4414
	ld (0bd39h),a		;4416   ; 0xBD39 fundido de la paleta (1 apaga, 2/3 enciende)
	xor a			;4419
	ld (0bd3bh),a		;441a   ; 0xBD3B cuadros del paso del fundido
	ld (0bd3ah),a		;441d   ; 0xBD3A pasos del fundido
L_4420:
	ld a,001h		;4420   ; 0xBC17 = 1: la interrupcion ya mueve la partida
L_4422:
	ld (0bc17h),a		;4422   ; 0xBC17 la interrupcion mueve la partida
L_4425:
	ld a,(0bc00h)		;4425   ; en la demo 0xBC06 = 1: se leen las pulsaciones grabadas
L_4428:
	and a			;4428
L_4429:
	jr nz,L_442F		;4429
	inc a			;442b
	ld (0bc06h),a		;442c   ; 0xBC06 la demo ya lee sus pulsaciones
L_442F:
	ld a,(0bc17h)		;442f   ; 0xBC17 la interrupcion mueve la partida
L_4432:
	and a			;4432
L_4433:
	jr nz,L_442F		;4433
L_4435:
	ld a,(0bd6ch)		;4435   ; 0xBD6C fase superada
L_4438:
	and a			;4438
L_4439:
	jp nz,L_4730		;4439
L_443C:
	ld a,(0bd6bh)		;443c   ; 0xBD6B vida perdida o tiempo acabado
L_443F:
	and a			;443f
L_4440:
	jp nz,L_449C		;4440
	ld a,(0bd62h)		;4443   ; 0xBD62 STOP, la pausa (pulsado ahora)
	and a			;4446
	jp nz,huerfano_pausa		;4447   ; huerfano_pausa: Codigo sin llamar
	ld a,(0bd60h)		;444a   ; 0xBD60 F2 (pulsado ahora)
	and a			;444d
	jp nz,L_446D		;444e
L_4451:
	ld a,(0bc00h)		;4451   ; 0xBC00 partida de verdad (1) o demo (0)
	and a			;4454
	jp nz,L_442F		;4455

; ----------------------------------------------------------------------
; ===== Teclado y mandos =====
; ----------------------------------------------------------------------
mandos:		; Lee teclas y mandos una vez por cuadro; en la demo, las pulsaciones grabadas (0x442F) [b00:560A]
	ld a,(0bd5ah)		;4458   ; partida de verdad: los mandos; si no, la demo
	and a			;445b
	jp z,L_442F		;445c
	xor a			;445f
	ld (0bd5ah),a		;4460   ; 0xBD5A demo: corta (boton A)
	jp L_4B20		;4463
huerfano_pausa:		; Codigo sin llamar (ni call, ni jp, ni puntero en la ROM; no corre en la cobertura): borra 0xBD62 y sigue en 0x4451 [b00:453A]
	xor a			;4466
	ld (0bd62h),a		;4467   ; 0xBD62 STOP, la pausa (pulsado ahora)
	jp L_4451		;446a
L_446D:
	jp L_4451		;446d
L_4470:
	ld a,(0bd6ch)		;4470   ; 0xBD6C fase superada
L_4473:
	and a			;4473
L_4474:
	ret nz			;4474
L_4475:
	ld a,(0bd6bh)		;4475   ; 0xBD6B vida perdida o tiempo acabado
L_4478:
	and a			;4478
L_4479:
	ret nz			;4479
L_447A:
	ld a,(0bd34h)		;447a   ; 0xBD34 fase especial
L_447D:
	and a			;447d
L_447E:
	jr nz,L_4484		;447e
L_4480:
	ld a,001h		;4480
L_4482:
	jr L_4499		;4482
L_4484:
	cp 006h		;4484
L_4486:
	jr z,L_4490		;4486
L_4488:
	cp 007h		;4488
L_448A:
	jr c,L_4480		;448a
	ld a,003h		;448c
	jr L_4499		;448e
L_4490:
	ld a,(0bd40h)		;4490
L_4493:
	cp 009h		;4493
L_4495:
	jr c,L_4480		;4495
	ld a,005h		;4497
L_4499:
	jp pide_musica		;4499   ; pide_musica: Musica A
L_449C:
	ld a,001h		;449c
L_449E:
	ld (0bc17h),a		;449e   ; 0xBC17 la interrupcion mueve la partida
L_44A1:
	ld a,(0bd64h)		;44a1   ; 0xBD64 en pausa
L_44A4:
	and a			;44a4
L_44A5:
	jr z,L_44AB		;44a5
	ld a,001h		;44a7
	jr L_44BC		;44a9
L_44AB:
	ld a,(0bc03h)		;44ab
L_44AE:
	and a			;44ae
L_44AF:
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
	call silencio		;44c2   ; silencio: Calla todo
L_44C5:
	ld b,004h		;44c5
L_44C7:
	push bc			;44c7
L_44C8:
	call reloj_paso		;44c8   ; reloj_paso: Un paso del dibujo del reloj
L_44CB:
	pop bc			;44cb
L_44CC:
	djnz L_44C7		;44cc
L_44CE:
	call jugador		;44ce   ; jugador: Un cuadro del jugador IX
L_44D1:
	ld a,(0bc09h)		;44d1   ; 0xBC09 modo: 0 = 1P, 1 = 2P
L_44D4:
	and a			;44d4
L_44D5:
	jr z,L_44E2		;44d5
	push ix		;44d7
	ld ix,0dc20h		;44d9   ; 0xDC20 jugador 2
	call jugador		;44dd   ; jugador: Un cuadro del jugador IX
	pop ix		;44e0
L_44E2:
	call L_4722		;44e2
L_44E5:
	xor a			;44e5
psg_duracion_pon:		; Guarda [b14:6C7D]
	ld (iy+005h),a		;44e6
L_44E9:
	ld (0bd90h),a		;44e9   ; 0xBD90 contador de cuadros 0
L_44EC:
	ld a,01dh		;44ec
L_44EE:
	call pon_r6		;44ee   ; pon_r6: R#6
L_44F1:
	ld a,002h		;44f1
L_44F3:
	call pide_musica		;44f3   ; pide_musica: Musica A
caida:		; El jugador parpadea (dibujos 0x00/0x04 y 0x30/0x34 cada 4 cuadros), luego 0x08/0x0C, hasta 0xB0 [b00:45DC]
	ld a,001h		;44f6
L_44F8:
	ld (0bc17h),a		;44f8   ; 0xBC17 la interrupcion mueve la partida
L_44FB:
	ld a,(0bd90h)		;44fb   ; 0xBD90 contador de cuadros 0
L_44FE:
	cp 0b0h		;44fe
L_4500:
	jr nc,tras_caida		;4500
L_4502:
	cp 080h		;4502
L_4504:
	jr nc,L_453A		;4504
L_4506:
	and 004h		;4506
L_4508:
	jr z,L_4522		;4508
L_450A:
	ld (ix+002h),000h		;450a
L_450E:
	ld (ix+012h),004h		;450e
L_4512:
	ld a,(0bc09h)		;4512   ; 0xBC09 modo: 0 = 1P, 1 = 2P
L_4515:
	and a			;4515
L_4516:
	jr z,L_4538		;4516
	ld (ix+022h),000h		;4518
	ld (ix+032h),004h		;451c
	jr L_4538		;4520
L_4522:
	ld (ix+002h),030h		;4522
L_4526:
	ld (ix+012h),034h		;4526
L_452A:
	ld a,(0bc09h)		;452a   ; 0xBC09 modo: 0 = 1P, 1 = 2P
L_452D:
	and a			;452d
L_452E:
	jr z,L_4538		;452e
	ld (ix+022h),030h		;4530
	ld (ix+032h),034h		;4534
L_4538:
	jr caida		;4538
L_453A:
	ld (ix+002h),008h		;453a
L_453E:
	ld (ix+012h),00ch		;453e
L_4542:
	ld a,(0bc09h)		;4542   ; 0xBC09 modo: 0 = 1P, 1 = 2P
L_4545:
	and a			;4545
L_4546:
	jr z,L_4538		;4546
	ld (ix+022h),008h		;4548
	ld (ix+032h),00ch		;454c
	jr L_4538		;4550
tras_caida:		; Limpia lo de la vida y decide: contrarreloj acaba, vida de reserva o GAME OVER [b00:4638]
	call espera_musica		;4552   ; espera_musica: Espera a que acabe la musica
L_4555:
	xor a			;4555
L_4556:
	ld (ix+006h),a		;4556
L_4559:
	ld (ix+009h),a		;4559
L_455C:
	ld (ix+026h),a		;455c
L_455F:
	ld (ix+029h),a		;455f
L_4562:
	ld (0bc62h),a		;4562
L_4565:
	ld (0bc63h),a		;4565
L_4568:
	ld (0bc78h),a		;4568   ; 0xBC78 R#23: scroll vertical
L_456B:
	ld (0bc79h),a		;456b   ; 0xBC79 scroll: lineas (palabra)
L_456E:
	ld (0bc7ah),a		;456e
L_4571:
	ld (0bc7bh),a		;4571   ; 0xBC7B scroll: fila de casillas de arriba
L_4574:
	ld (0bd98h),a		;4574   ; 0xBD98 J1: objeto en la mano
L_4577:
	ld (0bd99h),a		;4577   ; 0xBD99 J1: usos que le quedan
L_457A:
	ld (0bd9ah),a		;457a   ; 0xBD9A J2: objeto en la mano
L_457D:
	ld (0bd9bh),a		;457d   ; 0xBD9B J2: usos que le quedan
L_4580:
	ld (0bc25h),a		;4580   ; 0xBC25 traje de los jugadores (0-2)
L_4583:
	ld (0bc17h),a		;4583   ; 0xBC17 la interrupcion mueve la partida
L_4586:
	call 00041h		;4586   ; BIOS DISSCR - Inhibits the screen display | pantalla apagada, tablero, marcador y sprites de nuevo
L_4589:
	call pon_r23		;4589   ; pon_r23: R#23
L_458C:
	call silencio		;458c   ; silencio: Calla todo
L_458F:
	call L_501B		;458f
L_4592:
	call borra_e900		;4592   ; cosas_a_cero: Las 16 cosas de 0xDCA0 a cero y sus sprites fuera
L_4595:
	call prepara_sprites		;4595   ; prepara_sprites: Los 32 objetos de 0xDC00
L_4598:
	call L_532D		;4598
L_459B:
	call borra_vram		;459b   ; borra_vram: Las paginas 0 y 1 de la VRAM
L_459E:
	ld a,(0bd34h)		;459e   ; en la fase especial a dos, se cambia de jugador (0xBD35 = 1 - 0xBD35)
L_45A1:
	and a			;45a1
L_45A2:
	jr z,L_45B3		;45a2
L_45A4:
	ld a,(0bc09h)		;45a4   ; 0xBC09 modo: 0 = 1P, 1 = 2P
L_45A7:
	and a			;45a7
L_45A8:
	jr z,L_45B3		;45a8
	ld a,(0bd35h)		;45aa   ; 0xBD35 turno en la fase especial
	neg		;45ad
	inc a			;45af
	ld (0bd35h),a		;45b0   ; 0xBD35 turno en la fase especial
L_45B3:
	ld a,(0bc19h)		;45b3   ; contrarreloj (0xBC19): se vuelve al titulo con 0xBD3F = 1
L_45B6:
	and a			;45b6
L_45B7:
	jr z,L_45CA		;45b7
	xor a			;45b9
	ld (0bc19h),a		;45ba   ; 0xBC19 fase de bonificacion (contrarreloj)
	ld (0bd6bh),a		;45bd   ; 0xBD6B vida perdida o tiempo acabado
	ld (0bd65h),a		;45c0   ; 0xBD65 F1: rendirse (pulsado ahora)
	inc a			;45c3
	ld (0bd3fh),a		;45c4
	jp L_4B20		;45c7
L_45CA:
	ld a,(0bc11h)		;45ca   ; 0xBC11: vidas de reserva; si queda alguna, se repite la fase
L_45CD:
	and a			;45cd
L_45CE:
	jp z,L_45DF		;45ce
L_45D1:
	dec a			;45d1
L_45D2:
	ld (0bc11h),a		;45d2   ; 0xBC11 vidas de reserva (BCD)
sin_sram:		; Ninguna: 0xBC0E = 0xBC0F = 0 [b02:98A6]
	xor a			;45d5
reloj_pon:		; Al reloj y a lo dibujado [b03:BE10]
	ld (0bd6bh),a		;45d6   ; 0xBD6B vida perdida o tiempo acabado
L_45D9:
	ld (0bd65h),a		;45d9   ; 0xBD65 F1: rendirse (pulsado ahora)
L_45DC:
	jp L_425E		;45dc
L_45DF:
	ld a,(0bc00h)		;45df   ; sin vidas: en la demo, al titulo; en partida, GAME OVER y la puntuacion
	and a			;45e2
	jp z,al_titulo		;45e3   ; al_titulo: Pantalla apagada, sprites fuera y vuelta al titulo
	ld a,0c0h		;45e6
	ld (0bc32h),a		;45e8   ; 0xBC32 Y de las letras en la pagina 3
	call orden_letras		;45eb   ; orden_letras: Copia en 0xBDA0 la orden de 0x4FA5
	ld hl,0016ah		;45ee
	ld de,05798h		;45f1
	call L_4FBC		;45f4
	ld hl,001c8h		;45f7
	ld de,04bdbh		;45fa
	call L_4FBC		;45fd
	ld hl,001ceh		;4600
	ld de,0bd00h		;4603   ; 0xBD00 puntuacion en cifras (8)
	ld b,008h		;4606
L_4608:
	ld a,(de)			;4608
	call letra		;4609   ; letra: La letra A en la casilla HL
	inc hl			;460c
	inc de			;460d
	djnz L_4608		;460e
	ld hl,00228h		;4610
	ld de,0576eh		;4613
	call L_4FBC		;4616
	ld hl,00288h		;4619
	ld de,0577dh		;461c
	call L_4FBC		;461f
	xor a			;4622
	ld (0bd90h),a		;4623   ; 0xBD90 contador de cuadros 0
	ld (0bd50h),a		;4626   ; 0xBD50 botones del jugador que se mueve (A)
	ld (0bd52h),a		;4629   ; 0xBD52 botones del jugador que se mueve (B)
	ld (0bd6bh),a		;462c   ; 0xBD6B vida perdida o tiempo acabado
	ld (0bd65h),a		;462f   ; 0xBD65 F1: rendirse (pulsado ahora)
	ld (0bc00h),a		;4632   ; 0xBC00 partida de verdad (1) o demo (0)
	call borra_e900		;4635   ; cosas_a_cero: Las 16 cosas de 0xDCA0 a cero y sus sprites fuera
	call borra_objetos		;4638   ; borra_objetos: A cero 0xDC40-0xE8FF y 0xCC00-0xCFFF, y los 32 sprites de 0x
	call titulo_pequeno		;463b   ; titulo_pequeno: Los sprites del jugador
	ld a,008h		;463e
	ld (0bc82h),a		;4640
	ld (0bc8ah),a		;4643
	ld a,00ch		;4646
	ld (0bc86h),a		;4648
	ld (0bc8eh),a		;464b
	call L_532D		;464e
	ld a,00dh		;4651
	call pon_paleta		;4653   ; pon_paleta: Paleta A de la tabla de 0x4D6D
	call 00044h		;4656   ; BIOS ENASCR - Displays the screen
	ld a,004h		;4659
	call pide_musica		;465b   ; pide_musica: Musica A
	ld de,0600fh		;465e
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
cosa_una:		; Una cosa [b03:A0A9]
	call muneco_habla		;4678   ; muneco_habla: Los dibujos del muneco del titulo pequeno segun el bit 3 de
	jr L_4668		;467b
L_467D:
	ld hl,00c00h		;467d
	ld bc,01c00h		;4680
	xor a			;4683
	call 0016bh		;4684   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	xor a			;4687
	ld (0bd30h),a		;4688   ; 0xBD30 cuadros del segundo
	ld (0bd50h),a		;468b   ; 0xBD50 botones del jugador que se mueve (A)
	ld (0bd52h),a		;468e   ; 0xBD52 botones del jugador que se mueve (B)
	ld a,010h		;4691
	ld (0bd31h),a		;4693   ; 0xBD31 reloj (BCD)
	inc a			;4696
	ld (0bd33h),a		;4697   ; 0xBD33 reloj dibujado (BCD)
	ei			;469a
	call espera_musica		;469b   ; espera_musica: Espera a que acabe la musica
	ld a,03ch		;469e
	ld (0bd91h),a		;46a0   ; 0xBD91 contador de cuadros 1
game_over_espera:		; Boton 1: terminar; boton 2: continuar; arriba/abajo mueven el cursor [b00:4795]
	ld a,(0bd50h)		;46a3   ; 0xBD50 botones del jugador que se mueve (A)
	and a			;46a6
	jr nz,al_titulo		;46a7
	ld a,(0bd52h)		;46a9   ; 0xBD52 botones del jugador que se mueve (B)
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
	sub 001h		;46e0
	daa			;46e2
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
jefe_mata:		; El jugador muere (0xBD6B) [b15:71F5]
	ld a,001h		;4701
	ld (0bc00h),a		;4703   ; 0xBC00 partida de verdad (1) o demo (0)
	jp L_4B20		;4706
al_titulo:		; Pantalla apagada, sprites fuera y vuelta al titulo [b00:47FB]
	call 00041h		;4709   ; BIOS DISSCR - Inhibits the screen display
	call borra_vram		;470c   ; borra_vram: Las paginas 0 y 1 de la VRAM
	call prepara_sprites		;470f   ; prepara_sprites: Los 32 objetos de 0xDC00
	call L_532D		;4712
	xor a			;4715
	ld (0bd6bh),a		;4716   ; 0xBD6B vida perdida o tiempo acabado
	ld (0bd65h),a		;4719   ; 0xBD65 F1: rendirse (pulsado ahora)
	ld (0bd6ch),a		;471c   ; 0xBD6C fase superada
	jp L_4118		;471f
L_4722:
	ld hl,0dc40h		;4722   ; 0xDC40 objetos del tablero
L_4725:
	ld de,00010h		;4725
L_4728:
	ld b,006h		;4728
cosas_fuera:		; Sprites fuera [b15:7121]
	ld (hl),0ech		;472a
L_472C:
	add hl,de			;472c
L_472D:
	djnz cosas_fuera		;472d
L_472F:
	ret			;472f
L_4730:
	ld a,(0bd64h)		;4730   ; 0xBD64 en pausa
	and a			;4733
	jr z,L_473E		;4734
	ld a,001h		;4736
	ld (0bc17h),a		;4738   ; 0xBC17 la interrupcion mueve la partida
	jp L_4451		;473b
L_473E:
	ld a,(0bd6ch)		;473e   ; 0xBD6C fase superada
	cp 003h		;4741
	jr z,L_474D		;4743
	call silencio		;4745   ; silencio: Calla todo
	ld a,003h		;4748
	call pide_musica		;474a   ; pide_musica: Musica A
L_474D:
	ld b,004h		;474d
L_474F:
	push bc			;474f
	call reloj_paso		;4750   ; reloj_paso: Un paso del dibujo del reloj
	pop bc			;4753
	djnz L_474F		;4754
	call L_4722		;4756
	xor a			;4759
	ld (0bd90h),a		;475a   ; 0xBD90 contador de cuadros 0
	ld (ix+005h),a		;475d
	inc a			;4760
	ld (0bc17h),a		;4761   ; 0xBC17 la interrupcion mueve la partida
	ld a,(0bc19h)		;4764   ; 0xBC19 fase de bonificacion (contrarreloj)
	and a			;4767
	jp nz,espera_animacion		;4768   ; espera_animacion: Espera a que 0xBD39 vuelva a 0
	ld a,(0bd38h)		;476b
	and a			;476e
	jr nz,espera_animacion		;476f
	ld a,(0bd6ch)		;4771   ; 0xBD6C fase superada
	cp 002h		;4774
	jr z,espera_animacion		;4776
	cp 003h		;4778
	jr z,L_47E4		;477a
	ld (ix+002h),010h		;477c
	ld (ix+012h),014h		;4780
	ld a,(0bc09h)		;4784   ; 0xBC09 modo: 0 = 1P, 1 = 2P
	and a			;4787
	jr z,L_4792		;4788
	ld (ix+022h),010h		;478a
	ld (ix+032h),014h		;478e
L_4792:
	ld a,01dh		;4792
	call pon_r6		;4794   ; pon_r6: R#6
celebra:		; Cada 16 cuadros un paso (ix+5): en el 4 los sprites fuera; pinta los dibujos de 0x4BE1 en 0xBD36 [b00:4878]
	ld a,001h		;4797
	ld (0bc17h),a		;4799   ; 0xBC17 la interrupcion mueve la partida
	ld a,(0bd90h)		;479c   ; 0xBD90 contador de cuadros 0
	cp 010h		;479f
	jr c,celebra		;47a1
	xor a			;47a3
	ld (0bd90h),a		;47a4   ; 0xBD90 contador de cuadros 0
	ld a,(ix+005h)		;47a7
	cp 004h		;47aa
	jr nz,L_47C5		;47ac
	ld a,0ech		;47ae
	ld (ix+000h),a		;47b0
	ld (ix+010h),a		;47b3
	ld (ix+020h),a		;47b6
	ld (ix+030h),a		;47b9
	call prepara_sprites		;47bc   ; prepara_sprites: Los 32 objetos de 0xDC00
	call L_532D		;47bf
	ld a,(ix+005h)		;47c2
L_47C5:
	cp 008h		;47c5   ; en el paso 8 se acaba
	jr z,espera_animacion		;47c7
	ld hl,04be1h		;47c9
tabla_palabra_b14:		; DE = palabra A de HL [b14:658F]
	add a,a			;47cc
tabla_b14:		; A = (HL + A) [b14:6588]
	add a,l			;47cd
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
	call dibujo_letras		;47dc   ; dibujo_letras: Un dibujo de letras en la casilla HL
	inc (ix+005h)		;47df
	jr celebra		;47e2
L_47E4:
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
	call borra_objetos		;4804   ; borra_objetos: A cero 0xDC40-0xE8FF y 0xCC00-0xCFFF, y los 32 sprites de 0x
	ld a,(0bc19h)		;4807   ; en el contrarreloj se vuelve al titulo
	and a			;480a
	jp nz,L_4B20		;480b
	xor a			;480e
	ld (0bc78h),a		;480f   ; 0xBC78 R#23: scroll vertical
	ld (0bc17h),a		;4812   ; 0xBC17 la interrupcion mueve la partida
	ld (0bc33h),a		;4815   ; 0xBC33 tira de la fila que entra (0-8)
	call 00041h		;4818   ; BIOS DISSCR - Inhibits the screen display
	call pon_r23		;481b   ; pon_r23: R#23
	call silencio		;481e   ; silencio: Calla todo
	call borra_objetos		;4821   ; borra_objetos: A cero 0xDC40-0xE8FF y 0xCC00-0xCFFF, y los 32 sprites de 0x
	call borra_e900		;4824   ; cosas_a_cero: Las 16 cosas de 0xDCA0 a cero y sus sprites fuera
	call borra_vram		;4827   ; borra_vram: Las paginas 0 y 1 de la VRAM
	ld a,(0bc10h)		;482a   ; 0xBC10 fase (0-0x33)
	cp 033h		;482d
	jr nz,L_4834		;482f
	call L_6048		;4831
L_4834:
	ld a,00dh		;4834
	call pon_paleta		;4836   ; pon_paleta: Paleta A de la tabla de 0x4D6D
	call L_501B		;4839
	call prepara_sprites		;483c   ; prepara_sprites: Los 32 objetos de 0xDC00
	call L_532D		;483f
	ld a,0c0h		;4842
	ld (0bc32h),a		;4844   ; 0xBC32 Y de las letras en la pagina 3
	call orden_letras		;4847   ; orden_letras: Copia en 0xBDA0 la orden de 0x4FA5
	ld a,(0bd6ch)		;484a   ; 0xBD6C fase superada
	cp 003h		;484d
	jp z,resultados_especial		;484f   ; resultados_especial: Resultado de la fase especial
	ld hl,00264h		;4852
	ld de,05f94h		;4855
	call L_4FBC		;4858
	ld hl,00208h		;485b
	ld de,04bdbh		;485e
	call L_4FBC		;4861
	ld hl,0020eh		;4864
	call escribe_puntuacion		;4867   ; escribe_puntuacion: Las 8 cifras de 0xBD00 en la casilla HL
	ld hl,00188h		;486a
	ld de,04bcch		;486d
	call L_4FBC		;4870
	ld hl,00191h		;4873
	ld a,(0bd31h)		;4876   ; 0xBD31 reloj (BCD)
	ld b,a			;4879
	and 0f0h		;487a
	jr z,L_4885		;487c
	rrca			;487e
	rrca			;487f
	rrca			;4880
	rrca			;4881
	call letra		;4882   ; letra: La letra A en la casilla HL
L_4885:
	ld a,b			;4885
	and 00fh		;4886
	inc hl			;4888
	call letra		;4889   ; letra: La letra A en la casilla HL
	ld c,000h		;488c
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
	ld hl,001d2h		;489a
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
	rrca			;48ac
	rrca			;48ad
	rrca			;48ae
	rrca			;48af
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
	ld a,c			;48c1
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
	rrca			;48da
	rrca			;48db
	rrca			;48dc
	rrca			;48dd
	call suma_unidades		;48de   ; suma_unidades: Suma A
	call titulo_pequeno		;48e1   ; titulo_pequeno: Los sprites del jugador
	jp L_4974		;48e4
titulo_pequeno:		; Los sprites del jugador (y el 2) junto al letrero, y el titulo pequeno [b00:49B5]
	ld a,01ch		;48e7   ; R#6 = 0x1C
	call pon_r6		;48e9   ; pon_r6: R#6
	call colores_sprites		;48ec   ; colores_sprites: Los colores de los 28 sprites
	ld iy,0bc80h		;48ef   ; los sprites 0 y 1 (0xBC80): el jugador 1 en (0x60, 0xB0)
	ld (iy+000h),0b0h		;48f3
	ld (iy+001h),060h		;48f7
	ld (iy+002h),010h		;48fb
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
	ld (iy+000h),a		;492f
	ld (iy+004h),a		;4932
	add a,010h		;4935   ; la de abajo: Y 0x30
	ld (iy+008h),a		;4937
	ld (iy+00ch),a		;493a
	ld (iy+010h),a		;493d
	ld (iy+014h),a		;4940
	ld a,040h		;4943   ; X 0x40 la primera columna
	ld (iy+001h),a		;4945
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
L_4974:
	call L_532D		;4974
	call 00044h		;4977   ; BIOS ENASCR - Displays the screen
	call orden_letras		;497a   ; orden_letras: Copia en 0xBDA0 la orden de 0x4FA5
	xor a			;497d
	ld (0bc1dh),a		;497e
	ld (0bd91h),a		;4981   ; 0xBD91 contador de cuadros 1
	ld (0bd50h),a		;4984   ; 0xBD50 botones del jugador que se mueve (A)
	ld (0bd54h),a		;4987   ; 0xBD54 J2 boton A (pulsado ahora)
	ld de,05fadh		;498a
	ld hl,0006dh		;498d
	ld a,l			;4990
	ld (0bd78h),a		;4991   ; 0xBD78 columna del texto
L_4994:
	call L_49BC		;4994
	jr nz,L_49A5		;4997
	ld a,(0bd50h)		;4999   ; 0xBD50 botones del jugador que se mueve (A)
	and a			;499c
	jr nz,L_49A5		;499d
	ld a,(0bd54h)		;499f   ; 0xBD54 J2 boton A (pulsado ahora)
	and a			;49a2
	jr z,L_49AA		;49a3
L_49A5:
	ld a,010h		;49a5
	ld (0bd91h),a		;49a7   ; 0xBD91 contador de cuadros 1
L_49AA:
	call letra_si_toca		;49aa   ; letra_si_toca: Cada 8 cuadros
	jp nc,L_4A40		;49ad
	call muneco_habla		;49b0   ; muneco_habla: Los dibujos del muneco del titulo pequeno segun el bit 3 de
	push hl			;49b3
	push de			;49b4
	call L_4480		;49b5
	pop de			;49b8
	pop hl			;49b9
	jr L_4994		;49ba
L_49BC:
	ld a,(0bc1dh)		;49bc
	and a			;49bf
	ret nz			;49c0
	push hl			;49c1
	push de			;49c2
	ld a,005h		;49c3
	call 00141h		;49c5   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	pop de			;49c8
	pop hl			;49c9
	cpl			;49ca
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
	call orden_letras		;49dc   ; orden_letras: Copia en 0xBDA0 la orden de 0x4FA5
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
	jr z,cerca		;49fc
L_49FE:
	call letra		;49fe   ; letra: La letra A en la casilla HL
	inc hl			;4a01
	inc de			;4a02
no_baja:		; Cy: no puede [b02:86F4]
	scf			;4a03   ; Cy = 1: queda texto
	ret			;4a04
cerca:		; Cy = 0: si [b02:8CAC]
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
psg_ruido_tabla:		; Tabla del ruido [b14:6C15]
	ld hl,04c14h		;4a14
	add a,l			;4a17
	jr nc,psg_silencio_lee		;4a18
	inc h			;4a1a
psg_silencio_lee:		; Lee [b14:6BEC]
	ld l,a			;4a1b
	ld a,(hl)			;4a1c
	ld (iy+002h),a		;4a1d
	add a,004h		;4a20
	ld (iy+006h),a		;4a22
	inc hl			;4a25
	ld a,(hl)			;4a26
	ld (iy+00ah),a		;4a27
	add a,004h		;4a2a
pieza_1b_pon:		; Guarda [b15:7914]
	ld (iy+00eh),a		;4a2c
	inc hl			;4a2f
	ld a,(hl)			;4a30
	ld (iy+012h),a		;4a31
	add a,004h		;4a34
	ld (iy+016h),a		;4a36
	call L_532D		;4a39
	pop de			;4a3c
	pop hl			;4a3d
	and a			;4a3e
	ret			;4a3f
L_4A40:
	call L_49BC		;4a40
	jp nz,L_4B0D		;4a43
	ld a,(0bd91h)		;4a46   ; 0xBD91 contador de cuadros 1
	cp 003h		;4a49
	jr c,L_4A40		;4a4b
	xor a			;4a4d
	ld (0bd91h),a		;4a4e   ; 0xBD91 contador de cuadros 1
	call cifras_girando		;4a51   ; cifras_girando: Las cifras de la puntuacion que no son espacio
	ld hl,001d2h		;4a54
	ld de,0bd72h		;4a57   ; 0xBD72 bonificacion: centenas
	ld b,003h		;4a5a
L_4A5C:
	call resta_cifra		;4a5c   ; resta_cifra: Una cifra de la bonificacion
	ld a,(de)			;4a5f
	and a			;4a60
	jr z,L_4A6D		;4a61
	ld a,00ch		;4a63
	call pide_sonido		;4a65   ; pide_sonido: Efecto A
	call L_4480		;4a68
	jr L_4A40		;4a6b
L_4A6D:
	inc hl			;4a6d
	inc de			;4a6e
	djnz L_4A5C		;4a6f
	ld hl,0020eh		;4a71
	ld de,0bd00h		;4a74   ; 0xBD00 puntuacion en cifras (8)
	ld b,008h		;4a77
L_4A79:
	ld a,(de)			;4a79
	call letra		;4a7a   ; letra: La letra A en la casilla HL
	inc hl			;4a7d
	inc de			;4a7e
	djnz L_4A79		;4a7f
	jp L_4B0D		;4a81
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
	scf			;4ab6
	ret			;4ab7
L_4AB8:
	ld a,010h		;4ab8
	call letra		;4aba   ; letra: La letra A en la casilla HL
	and a			;4abd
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
	ld hl,001a8h		;4acd
	ld de,04bdbh		;4ad0
	call L_4FBC		;4ad3
	ld hl,001aeh		;4ad6
	call escribe_puntuacion		;4ad9   ; escribe_puntuacion: Las 8 cifras de 0xBD00 en la casilla HL
	call titulo_pequeno		;4adc   ; titulo_pequeno: Los sprites del jugador
	ld iy,0bc80h		;4adf   ; los dos jugadores a Y = 0x50
	ld a,050h		;4ae3
	ld (iy+000h),a		;4ae5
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
	call L_532D		;4b03
	call 00044h		;4b06   ; BIOS ENASCR - Displays the screen
	xor a			;4b09
	ld (0bd91h),a		;4b0a   ; 0xBD91 contador de cuadros 1
L_4B0D:
	call L_49BC		;4b0d
	jr nz,L_4B19		;4b10
	ld a,(0bd91h)		;4b12   ; 0xBD91 contador de cuadros 1
	cp 080h		;4b15
	jr c,L_4B0D		;4b17
L_4B19:
	ld a,(0bc10h)		;4b19   ; 0xBC10 fase (0-0x33)
	inc a			;4b1c
	ld (0bc10h),a		;4b1d   ; 0xBC10 fase (0-0x33)
L_4B20:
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
	call borra_objetos		;4b5a   ; borra_objetos: A cero 0xDC40-0xE8FF y 0xCC00-0xCFFF, y los 32 sprites de 0x
	call borra_e900		;4b5d   ; cosas_a_cero: Las 16 cosas de 0xDCA0 a cero y sus sprites fuera
	call 00041h		;4b60   ; BIOS DISSCR - Inhibits the screen display
	call borra_vram		;4b63   ; borra_vram: Las paginas 0 y 1 de la VRAM
	call L_501B		;4b66
	call prepara_sprites		;4b69   ; prepara_sprites: Los 32 objetos de 0xDC00
	call L_532D		;4b6c
	ld a,(0bc00h)		;4b6f   ; 0xBC00 partida de verdad (1) o demo (0)
	and a			;4b72
	jp z,L_4118		;4b73
	ld a,(0bc10h)		;4b76   ; 0xBC10 fase (0-0x33)
	cp 034h		;4b79
	jr c,L_4B8F		;4b7b
	xor a			;4b7d
	ld (0bc10h),a		;4b7e   ; 0xBC10 fase (0-0x33)
	ld (0bc12h),a		;4b81
	ld a,(0bc13h)		;4b84   ; 0xBC13 segunda vuelta
	and a			;4b87
	jp nz,L_4118		;4b88
	inc a			;4b8b
	ld (0bc13h),a		;4b8c   ; 0xBC13 segunda vuelta
L_4B8F:
	call L_5F0A		;4b8f
	call 08489h		;4b92
	jp L_425E		;4b95

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4b98..0x4c1a  (130 bytes)
DATA_4B98:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,001h,001h,001h,001h,001h,001h	; 4b98  ................
	defb 001h,001h,001h,0ffh,002h,002h,002h,002h,002h,002h,002h,002h,002h,0ffh,003h,003h	; 4ba8  ................
	defb 003h,003h,003h,003h,003h,003h,003h,0ffh,004h,004h,004h,004h,004h,004h,004h,004h	; 4bb8  ................
	defb 004h,0ffh,005h,0ffh,012h,01fh,01eh,025h,023h,010h,010h,010h,010h,010h,010h,00ch	; 4bc8  .......%#.......
	defb 003h,000h,0ffh,023h,013h,01fh,022h,015h,0ffh,0f8h,04bh,0ffh,04bh,006h,04ch,00dh	; 4bd8  ...#.."...K.K.L.
	defb 04ch,006h,04ch,0ffh,04bh,0f8h,04bh,0f1h,04bh,040h,002h,002h,018h,019h,01ch,01dh	; 4be8  L.L.K.K.K@......
	defb 040h,002h,002h,05ch,05dh,05eh,05fh,040h,002h,002h,0e4h,0e5h,0e6h,0e7h,040h,002h	; 4bf8  @..\]^_@......@.
	defb 002h,0f4h,0f5h,0f6h,0f7h,040h,002h,002h,0fdh,0f2h,0fdh,0f3h,080h,0b0h,0c8h,088h	; 4c08  .....@..........
	defb 0b8h,0d0h	; 4c18

; ======================================================================
; CODIGO 0x4c1a..0x4d15  (251 bytes)
; ======================================================================


sube_pantalla:		; Sube todo una linea: R#23 (0xBC78, 0xBC79) y la Y de los objetos de 0xDC40, 0xCC00 y 0xCF00 [b00:4CB8]
	ld a,(ix+00ah)		;4c1a   ; el jugador baja hasta 0x9F antes
L_4C1D:
	cp 09fh		;4c1d
L_4C1F:
	jr c,L_4C25		;4c1f
	dec (ix+00ah)		;4c21
	ret			;4c24
L_4C25:
	ld a,(0bc78h)		;4c25   ; 0xBC78 R#23: scroll vertical
L_4C28:
	dec a			;4c28
L_4C29:
	ld (0bc78h),a		;4c29   ; 0xBC78 R#23: scroll vertical
L_4C2C:
	ld hl,(0bc79h)		;4c2c   ; 0xBC7B = 0xBC79 / 8: la fila de casillas de arriba
L_4C2F:
	inc hl			;4c2f
L_4C30:
	ld (0bc79h),hl		;4c30   ; 0xBC79 scroll: lineas (palabra)
L_4C33:
	ld a,l			;4c33
L_4C34:
	rrc h		;4c34
L_4C36:
	rra			;4c36
L_4C37:
	rrc h		;4c37
L_4C39:
	rra			;4c39
L_4C3A:
	rrc h		;4c3a
L_4C3C:
	rra			;4c3c
L_4C3D:
	ld (0bc7bh),a		;4c3d   ; 0xBC7B scroll: fila de casillas de arriba
L_4C40:
	ld iy,0dc40h		;4c40   ; los 10 objetos de 0xDC40 (16 bytes)
L_4C44:
	ld de,00010h		;4c44
L_4C47:
	ld b,00ah		;4c47
colores_enemigo:		; Los colores de los dos sprites del enemigo (0x9078, por tipo y +3) en su hueco de la tabla de colores (0xF8E0 + 32 * hueco) [b03:AC02]
	ld a,(iy+004h)		;4c49
L_4C4C:
	and a			;4c4c
L_4C4D:
	jr z,L_4C52		;4c4d
L_4C4F:
	inc (iy+00ah)		;4c4f
L_4C52:
	add iy,de		;4c52
L_4C54:
	djnz colores_enemigo		;4c54
L_4C56:
	ld iy,0cc00h		;4c56   ; los 16 de 0xCC00 (32 bytes)
L_4C5A:
	ld de,00020h		;4c5a
L_4C5D:
	ld b,010h		;4c5d
L_4C5F:
	ld a,(iy+004h)		;4c5f
L_4C62:
	and a			;4c62
L_4C63:
	jr z,L_4C68		;4c63
L_4C65:
	inc (iy+00ah)		;4c65
L_4C68:
	add iy,de		;4c68
L_4C6A:
	djnz L_4C5F		;4c6a
L_4C6C:
	ld iy,0cf00h		;4c6c   ; los 16 de 0xCF00 (16 bytes; la Y en +0)
L_4C70:
	ld de,00010h		;4c70
L_4C73:
	ld b,010h		;4c73
L_4C75:
	ld a,(iy+004h)		;4c75
L_4C78:
	and a			;4c78
L_4C79:
	jr z,L_4C7E		;4c79
L_4C7B:
	inc (iy+000h)		;4c7b
L_4C7E:
	add iy,de		;4c7e
L_4C80:
	djnz L_4C75		;4c80
L_4C82:
	ld a,(0bc43h)		;4c82   ; cada 8 lineas (una casilla) 0xBC33 = 0
L_4C85:
	inc a			;4c85
L_4C86:
	ld (0bc43h),a		;4c86   ; 0xBC43 lineas de scroll dentro de la casilla
L_4C89:
	cp 008h		;4c89
L_4C8B:
	ret c			;4c8b
L_4C8C:
	xor a			;4c8c
L_4C8D:
	ld (0bc43h),a		;4c8d   ; 0xBC43 lineas de scroll dentro de la casilla
L_4C90:
	ld (0bc33h),a		;4c90   ; 0xBC33 tira de la fila que entra (0-8)
L_4C93:
	ret			;4c93
baja_pantalla:		; Lo contrario: baja todo una linea [b00:4D32]
	ld a,(0bc78h)		;4c94   ; 0xBC78 R#23: scroll vertical
L_4C97:
	inc a			;4c97
L_4C98:
	ld (0bc78h),a		;4c98   ; 0xBC78 R#23: scroll vertical
L_4C9B:
	ld hl,(0bc79h)		;4c9b   ; 0xBC79 scroll: lineas (palabra)
L_4C9E:
	dec hl			;4c9e
L_4C9F:
	ld (0bc79h),hl		;4c9f   ; 0xBC79 scroll: lineas (palabra)
L_4CA2:
	ld a,l			;4ca2
L_4CA3:
	rrc h		;4ca3
L_4CA5:
	rra			;4ca5
L_4CA6:
	rrc h		;4ca6
L_4CA8:
	rra			;4ca8
L_4CA9:
	rrc h		;4ca9
L_4CAB:
	rra			;4cab
L_4CAC:
	ld (0bc7bh),a		;4cac   ; 0xBC7B scroll: fila de casillas de arriba
L_4CAF:
	ld iy,0dc40h		;4caf   ; 0xDC40 objetos del tablero
L_4CB3:
	ld de,00010h		;4cb3
L_4CB6:
	ld b,00ah		;4cb6
L_4CB8:
	ld a,(iy+004h)		;4cb8
L_4CBB:
	and a			;4cbb
L_4CBC:
	jr z,L_4CC1		;4cbc
L_4CBE:
	dec (iy+00ah)		;4cbe
L_4CC1:
	add iy,de		;4cc1
L_4CC3:
	djnz L_4CB8		;4cc3
L_4CC5:
	ld iy,0cc00h		;4cc5   ; 0xCC00 objetos (16 x 32 bytes)
L_4CC9:
	ld de,00020h		;4cc9
L_4CCC:
	ld b,010h		;4ccc
L_4CCE:
	ld a,(iy+004h)		;4cce
L_4CD1:
	and a			;4cd1
L_4CD2:
	jr z,L_4CD7		;4cd2
L_4CD4:
	dec (iy+00ah)		;4cd4
L_4CD7:
	add iy,de		;4cd7
L_4CD9:
	djnz L_4CCE		;4cd9
L_4CDB:
	ld iy,0cf00h		;4cdb   ; 0xCF00 objetos (16 x 16 bytes)
L_4CDF:
	ld de,00010h		;4cdf
L_4CE2:
	ld b,010h		;4ce2
L_4CE4:
	ld a,(iy+004h)		;4ce4
L_4CE7:
	and a			;4ce7
L_4CE8:
	jr z,L_4CED		;4ce8
L_4CEA:
	dec (iy+000h)		;4cea
L_4CED:
	add iy,de		;4ced
L_4CEF:
	djnz L_4CE4		;4cef
L_4CF1:
	ld a,(0bc43h)		;4cf1   ; 0xBC43 lineas de scroll dentro de la casilla
L_4CF4:
	dec a			;4cf4
L_4CF5:
	ld (0bc43h),a		;4cf5   ; 0xBC43 lineas de scroll dentro de la casilla
L_4CF8:
	cp 0ffh		;4cf8
L_4CFA:
	ret nz			;4cfa
L_4CFB:
	ld a,007h		;4cfb
L_4CFD:
	ld (0bc43h),a		;4cfd   ; 0xBC43 lineas de scroll dentro de la casilla
L_4D00:
	xor a			;4d00
L_4D01:
	ld (0bc33h),a		;4d01   ; 0xBC33 tira de la fila que entra (0-8)
L_4D04:
	ret			;4d04
pon_r23:		; R#23 (scroll vertical) = 0xBC78 [b00:4DA3]
	di			;4d05
L_4D06:
	ld a,(00007h)		;4d06
L_4D09:
	inc a			;4d09
L_4D0A:
	ld c,a			;4d0a
L_4D0B:
	ld a,(0bc78h)		;4d0b   ; 0xBC78 R#23: scroll vertical
L_4D0E:
	out (c),a		;4d0e
L_4D10:
	ld a,097h		;4d10
L_4D12:
	out (c),a		;4d12
L_4D14:
	ret			;4d14

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4d15..0x4d23  (14 bytes)
huerfano_r23_cero:		; Codigo sin llamar (igual que el de arriba): R#23 = 0 [b00:4DB3]
	defb 0f3h,03ah,007h,000h,03ch,04fh,0afh,0edh,079h,03eh,097h,0edh,079h,0c9h	; 4d15  .:..<O..y>..y.

; ======================================================================
; CODIGO 0x4d23..0x4d6d  (74 bytes)
; ======================================================================


pon_paleta:		; Paleta A de la tabla de 0x4D6D: a 0xBD3D y copiada en 0xBDB0 (en contrarreloj, todo a 0 para encenderla poco a poco) [b00:4DE3]
	ld hl,04d6dh		;4d23
L_4D26:
	add a,a			;4d26
L_4D27:
	add a,l			;4d27
L_4D28:
	jr nc,envolvente_ptr		;4d28
	inc h			;4d2a
envolvente_ptr:		; Su puntero [b14:6B46]
	ld l,a			;4d2b
L_4D2C:
	ld e,(hl)			;4d2c
L_4D2D:
	inc hl			;4d2d
L_4D2E:
	ld d,(hl)			;4d2e
L_4D2F:
	ex de,hl			;4d2f
L_4D30:
	ld (0bd3dh),hl		;4d30   ; 0xBD3D paleta de destino (puntero)
L_4D33:
	ld a,(0bc19h)		;4d33   ; 0xBC19 fase de bonificacion (contrarreloj)
L_4D36:
	and a			;4d36
L_4D37:
	jr z,L_4D45		;4d37
psg_empieza_efecto:		; Empieza el efecto 0xBDD1: el canal 0xBE80 a cero y su pista (0xAF32) [b14:6F7C]
	ld hl,0bdb0h		;4d39   ; 0xBDB0 paleta en RAM (16 x 2)
	ld b,020h		;4d3c
L_4D3E:
	ld (hl),000h		;4d3e
	inc hl			;4d40
	djnz L_4D3E		;4d41
jefe_final_dibuja:		; Al dibujo [b15:7ED5]
	jr L_4D50		;4d43
L_4D45:
	ld hl,(0bd3dh)		;4d45   ; 0xBD3D paleta de destino (puntero)
L_4D48:
	ld de,0bdb0h		;4d48   ; 0xBDB0 paleta en RAM (16 x 2)
L_4D4B:
	ld bc,00020h		;4d4b
L_4D4E:
	ldir		;4d4e
L_4D50:
	ld hl,0bdb0h		;4d50   ; 0xBDB0 paleta en RAM (16 x 2)
L_4D53:
	ld d,000h		;4d53
L_4D55:
	ld a,(00007h)		;4d55
L_4D58:
	ld c,a			;4d58
L_4D59:
	inc c			;4d59
L_4D5A:
	di			;4d5a
L_4D5B:
	xor a			;4d5b
L_4D5C:
	out (c),a		;4d5c
L_4D5E:
	ld a,090h		;4d5e
L_4D60:
	out (c),a		;4d60
L_4D62:
	inc c			;4d62
L_4D63:
	ld b,020h		;4d63
L_4D65:
	outi		;4d65
L_4D67:
	outi		;4d67
L_4D69:
	jr nz,L_4D65		;4d69
L_4D6B:
	ei			;4d6b
L_4D6C:
	ret			;4d6c

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4d6d..0x4f4d  (480 bytes)
DATA_4D6D:
	defb 08dh,04dh,0adh,04dh,0cdh,04dh,0edh,04dh,00dh,04eh,02dh,04eh,04dh,04eh,00dh,04fh	; 4d6d  .M.M.M.M.N-NMN.O
	defb 06dh,04eh,08dh,04eh,0adh,04eh,0cdh,04eh,0edh,04eh,02dh,04fh,02dh,04fh,0c9h,087h	; 4d7d  mN.N.N.N.N-O-O..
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
L_4F4E:
	push de			;4f4e
L_4F4F:
	push hl			;4f4f
L_4F50:
	ld hl,04fa5h		;4f50   ; la orden de 0x4FA5 (15 bytes)
L_4F53:
	ld de,0bda0h		;4f53   ; 0xBDA0 orden del VDP (R#32-R#46)
L_4F56:
	ld bc,0000fh		;4f56
L_4F59:
	ldir		;4f59   ; a 0xBDA0
L_4F5B:
	pop hl			;4f5b
L_4F5C:
	pop de			;4f5c
L_4F5D:
	pop bc			;4f5d
L_4F5E:
	ret			;4f5e
orden_letras_98:		; La misma con la Y de origen 0x98 [b00:50CC]
	call orden_letras		;4f5f   ; orden_letras: Copia en 0xBDA0 la orden de 0x4FA5
L_4F62:
	ld a,098h		;4f62
L_4F64:
	ld (0bdaeh),a		;4f64   ; 0xBDAE orden: Y de origen (letras)
L_4F67:
	ret			;4f67
letra:		; La letra A en la casilla HL (32 columnas, fila = HL / 32): de la pagina 3 (X = (A & 0x1F) * 8, Y = 0xBC32 + (A & 0xE0) / 4) [b00:50D5]
	push de			;4f68   ; guarda los registros
L_4F69:
	push hl			;4f69
L_4F6A:
	push bc			;4f6a
L_4F6B:
	push af			;4f6b
L_4F6C:
	ld a,l			;4f6c   ; la casilla HL: fila (HL / 32) * 8 = Y de destino
L_4F6D:
	and 0e0h		;4f6d   ; la parte de fila de L
L_4F6F:
	rrc h		;4f6f   ; HL / 4: la fila * 8
L_4F71:
	rra			;4f71
L_4F72:
	rrc h		;4f72
L_4F74:
	rra			;4f74
L_4F75:
	ld (0bda6h),a		;4f75   ; 0xBDA6 orden: Y de destino
L_4F78:
	ld a,h			;4f78   ; la pagina en 0xBDA7
L_4F79:
	ld (0bda7h),a		;4f79
L_4F7C:
	ld a,l			;4f7c   ; columna * 8 = X de destino
L_4F7D:
	and 01fh		;4f7d   ; la columna
L_4F7F:
	rlca			;4f7f
L_4F80:
	rlca			;4f80
L_4F81:
	rlca			;4f81
L_4F82:
	ld (0bda4h),a		;4f82   ; X de destino
L_4F85:
	pop af			;4f85   ; la letra A
L_4F86:
	ld l,a			;4f86
L_4F87:
	and 0e0h		;4f87   ; fila de la letra (A / 32) * 8 + 0xBC32 = Y de origen
L_4F89:
	rrca			;4f89   ; / 4: la fila de la letra * 8
L_4F8A:
	rrca			;4f8a
L_4F8B:
	ld h,a			;4f8b
L_4F8C:
	ld a,(0bc32h)		;4f8c   ; + la Y de las letras
L_4F8F:
	add a,h			;4f8f
L_4F90:
	ld (0bda2h),a		;4f90   ; 0xBDA2 orden: Y de origen
L_4F93:
	ld a,l			;4f93   ; columna de la letra * 8 = X de origen
L_4F94:
	and 01fh		;4f94   ; la columna de la letra
L_4F96:
	rlca			;4f96
L_4F97:
	rlca			;4f97
L_4F98:
	rlca			;4f98
L_4F99:
	ld (0bda0h),a		;4f99   ; X de origen
L_4F9C:
	ld b,020h		;4f9c   ; la orden desde R#32
L_4F9E:
	call orden_vdp		;4f9e   ; orden_vdp: Manda al VDP la orden de 0xBDA0 desde el registro B
L_4FA1:
	pop bc			;4fa1
L_4FA2:
	pop hl			;4fa2
L_4FA3:
	pop de			;4fa3
L_4FA4:
	ret			;4fa4

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4fa5..0x4fb4  (15 bytes)
DATA_4FA5:
	defb 000h,000h,000h,003h,000h,000h,000h,000h,008h,000h,008h,000h,000h,000h,0d0h	; 4fa5  ...............

; ======================================================================
; CODIGO 0x4fb4..0x4fc7  (19 bytes)
; ======================================================================


L_4FB4:
	ld a,0c0h		;4fb4
	ld (0bc32h),a		;4fb6   ; 0xBC32 Y de las letras en la pagina 3
	call orden_letras		;4fb9   ; orden_letras: Copia en 0xBDA0 la orden de 0x4FA5
L_4FBC:
	ld a,(de)			;4fbc
L_4FBD:
	cp 0ffh		;4fbd
L_4FBF:
	ret z			;4fbf
L_4FC0:
	call letra		;4fc0   ; letra: La letra A en la casilla HL
L_4FC3:
	inc de			;4fc3
L_4FC4:
	inc hl			;4fc4
L_4FC5:
	jr L_4FBC		;4fc5

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4fc7..0x4fe1  (26 bytes)
DATA_4FC7:
	defb 0afh,03ah,090h,0bdh,03ah,090h,0bdh,0feh,008h,038h,0f9h,0afh,032h,090h,0bdh,01ah	; 4fc7  .:..:....8..2...
	defb 0feh,0ffh,0c8h,0cdh,068h,04fh,013h,023h,018h,0eah	; 4fd7  ....hO.#..

; ======================================================================
; CODIGO 0x4fe1..0x507f  (158 bytes)
; ======================================================================


L_4FE1:
	call 00041h		;4fe1   ; BIOS DISSCR - Inhibits the screen display
L_4FE4:
	xor a			;4fe4
L_4FE5:
	ld (0bc10h),a		;4fe5   ; 0xBC10 fase (0-0x33)
L_4FE8:
	ld (0bc13h),a		;4fe8   ; 0xBC13 segunda vuelta
L_4FEB:
	ld (0bc12h),a		;4feb
L_4FEE:
	ld (0bc11h),a		;4fee   ; 0xBC11 vidas de reserva (BCD)
L_4FF1:
	ld hl,0bc17h		;4ff1   ; 0xBC17 la interrupcion mueve la partida
L_4FF4:
	ld bc,00050h		;4ff4
L_4FF7:
	ld (hl),000h		;4ff7
L_4FF9:
	inc hl			;4ff9
L_4FFA:
	dec bc			;4ffa
L_4FFB:
	ld a,c			;4ffb
L_4FFC:
	or b			;4ffc
L_4FFD:
	jr nz,L_4FF7		;4ffd
L_4FFF:
	ld hl,0c000h		;4fff
L_5002:
	ld bc,01000h		;5002
L_5005:
	ld (hl),000h		;5005
L_5007:
	inc hl			;5007
L_5008:
	dec bc			;5008
L_5009:
	ld a,c			;5009
L_500A:
	or b			;500a
L_500B:
	jr nz,L_5005		;500b
L_500D:
	ld hl,0c000h		;500d
L_5010:
	ld bc,00400h		;5010
L_5013:
	ld (hl),000h		;5013
L_5015:
	inc hl			;5015
L_5016:
	dec bc			;5016
L_5017:
	ld a,c			;5017
L_5018:
	or b			;5018
L_5019:
	jr nz,L_5013		;5019
L_501B:
	ld iy,0dc00h		;501b   ; 0xDC00 objetos-sprite (32 x 16 bytes)
L_501F:
	ld b,008h		;501f
L_5021:
	ld de,00010h		;5021
L_5024:
	ld (iy+000h),0ech		;5024
L_5028:
	add iy,de		;5028
L_502A:
	djnz L_5024		;502a
L_502C:
	call borra_objetos		;502c   ; borra_objetos: A cero 0xDC40-0xE8FF y 0xCC00-0xCFFF, y los 32 sprites de 0x
L_502F:
	xor a			;502f
L_5030:
	ld (0bd5ah),a		;5030   ; 0xBD5A demo: corta (boton A)
L_5033:
	ld (0bd50h),a		;5033   ; 0xBD50 botones del jugador que se mueve (A)
L_5036:
	ld (0bd52h),a		;5036   ; 0xBD52 botones del jugador que se mueve (B)
L_5039:
	ld (0bd58h),a		;5039
L_503C:
	ld (0bd68h),a		;503c   ; 0xBD68 palanca del jugador 1
L_503F:
	ret			;503f
borra_vram:		; Las paginas 0 y 1 de la VRAM (0x0000-0x7FFF) a 0 [b00:51A6]
	ld hl,00000h		;5040
L_5043:
	ld bc,08000h		;5043
L_5046:
	xor a			;5046
L_5047:
	jp 0016bh		;5047   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
borra_e900:		; Los 16 objetos de 0xCF00 a cero [b00:51B0]
	ld hl,0cf00h		;504a   ; 0xCF00 objetos (16 x 16 bytes)
L_504D:
	ld b,000h		;504d
fm_calla_bucle:		; Los 48 bytes del canal a cero [b14:6380]
	ld (hl),000h		;504f
L_5051:
	inc hl			;5051
L_5052:
	djnz fm_calla_bucle		;5052
L_5054:
	ret			;5054
borra_objetos:		; A cero 0xDC40-0xE8FF y 0xCC00-0xCFFF, y los 32 sprites de 0xDC00 fuera (Y = 0xEC) [b00:51BB]
	ld hl,0dc40h		;5055   ; 0xDC40 objetos del tablero
L_5058:
	ld bc,001c0h		;5058
L_505B:
	ld (hl),000h		;505b
L_505D:
	inc hl			;505d
L_505E:
	dec bc			;505e
L_505F:
	ld a,c			;505f
L_5060:
	or b			;5060
L_5061:
	jr nz,L_505B		;5061
L_5063:
	ld hl,0cc00h		;5063   ; 0xCC00 objetos (16 x 32 bytes)
L_5066:
	ld bc,00400h		;5066
L_5069:
	ld (hl),000h		;5069
L_506B:
	inc hl			;506b
L_506C:
	dec bc			;506c
L_506D:
	ld a,c			;506d
L_506E:
	or b			;506e
L_506F:
	jr nz,L_5069		;506f
L_5071:
	ld hl,0dc00h		;5071   ; 0xDC00 objetos-sprite (32 x 16 bytes)
L_5074:
	ld b,020h		;5074
L_5076:
	ld de,00010h		;5076
L_5079:
	ld (hl),0ech		;5079
L_507B:
	add hl,de			;507b
L_507C:
	djnz L_5079		;507c
L_507E:
	ret			;507e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x507f..0x50a9  (42 bytes)
huerfano_borra_32:		; Codigo sin llamar (ni call, ni jp, ni puntero en la ROM): borra los 32 bytes de IY y quita sus dos sprites [b00:51E5]
	defb 0fdh,0e5h,0e1h,006h,020h,036h,000h,023h,010h,0fbh,0fdh,036h,000h,0ech,0fdh,036h	; 507f  .... 6.#...6...6
	defb 010h,0ech,0c9h	; 508f
huerfano_cerca_y:		; Codigo sin llamar: Cy si (Y de IY - Y de IX) esta entre B y C [b00:51F8]
	defb 0fdh,07eh,000h,0ddh,096h,000h,0b8h,0d8h,0b9h,038h,002h,037h,0c9h	; 5092  .~.......8.7.
rebota:		; A = 0, Z [b03:A45C]
	defb 0afh,0c9h	; 509f
huerfano_cerca_x:		; Codigo sin llamar (ni call, ni jp, ni puntero en los bancos de codigo): lo mismo con la X [b00:5207]
	defb 0fdh,07eh,001h,0ddh,096h,001h,018h,0efh	; 50a1  .~......

; ======================================================================
; CODIGO 0x50a9..0x5267  (446 bytes)
; ======================================================================


L_50A9:
	ld a,001h		;50a9
L_50AB:
	ld (0bc02h),a		;50ab
L_50AE:
	ld a,00bh		;50ae
L_50B0:
	call 08051h		;50b0
L_50B3:
	ld hl,09c00h		;50b3
L_50B6:
	ld de,0f000h		;50b6
L_50B9:
	ld bc,00200h		;50b9
L_50BC:
	call 0005ch		;50bc   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_50BF:
	ld hl,09e00h		;50bf
L_50C2:
	ld de,0f200h		;50c2
L_50C5:
	ld bc,00080h		;50c5
L_50C8:
	call 0005ch		;50c8   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_50CB:
	ld hl,09f80h		;50cb
L_50CE:
	ld de,0f280h		;50ce
L_50D1:
	ld bc,00080h		;50d1
L_50D4:
	call 0005ch		;50d4   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_50D7:
	jr L_50D9		;50d7
L_50D9:
	ld hl,05d33h		;50d9
L_50DC:
	ld de,0f300h		;50dc
L_50DF:
	ld bc,00080h		;50df
L_50E2:
	call 0005ch		;50e2   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_50E5:
	ld hl,0a240h		;50e5
L_50E8:
	ld de,0f380h		;50e8
L_50EB:
	ld bc,00020h		;50eb
L_50EE:
	call 0005ch		;50ee   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_50F1:
	ld hl,0a1c0h		;50f1
L_50F4:
	ld de,0f3a0h		;50f4
L_50F7:
	ld bc,00060h		;50f7
L_50FA:
	call 0005ch		;50fa   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_50FD:
	ld a,(0bc10h)		;50fd   ; 0xBC10 fase (0-0x33)
L_5100:
	cp 009h		;5100
L_5102:
	jp z,L_5235		;5102
L_5105:
	cp 013h		;5105
L_5107:
	jp z,L_523A		;5107
L_510A:
	cp 01dh		;510a
L_510C:
	jp z,L_523F		;510c
L_510F:
	cp 027h		;510f
L_5111:
	jp z,L_5244		;5111
L_5114:
	cp 031h		;5114
L_5116:
	jp z,jefe_50		;5116   ; curva_b_8: 0xAC00
L_5119:
	cp 033h		;5119
L_511B:
	jp z,L_524E		;511b
L_511E:
	ld hl,05267h		;511e
L_5121:
	add a,l			;5121
L_5122:
	jr nc,L_5125		;5122
	inc h			;5124
L_5125:
	ld l,a			;5125
L_5126:
	ld a,(hl)			;5126
L_5127:
	add a,a			;5127
L_5128:
	add a,a			;5128
L_5129:
	ld hl,0529bh		;5129
L_512C:
	add a,l			;512c
L_512D:
	jr nc,L_5130		;512d
	inc h			;512f
L_5130:
	ld l,a			;5130
L_5131:
	ld de,0f400h		;5131
L_5134:
	ld b,004h		;5134
L_5136:
	push bc			;5136
L_5137:
	push hl			;5137
L_5138:
	ld a,(hl)			;5138
L_5139:
	and a			;5139
L_513A:
	jr z,L_516B		;513a
L_513C:
	cp 00bh		;513c
L_513E:
	jr z,L_5149		;513e
L_5140:
	cp 00ch		;5140
L_5142:
	jr z,L_5149		;5142
L_5144:
	ld bc,00100h		;5144
L_5147:
	jr L_514C		;5147
L_5149:
	ld bc,00200h		;5149
L_514C:
	dec a			;514c
L_514D:
	add a,a			;514d
L_514E:
	ld hl,052d7h		;514e
L_5151:
	add a,l			;5151
L_5152:
	jr nc,L_5155		;5152
L_5154:
	inc h			;5154
L_5155:
	ld l,a			;5155
L_5156:
	push de			;5156
L_5157:
	ld e,(hl)			;5157
L_5158:
	inc hl			;5158
L_5159:
	ld d,(hl)			;5159
L_515A:
	ex de,hl			;515a
L_515B:
	pop de			;515b
L_515C:
	call 0005ch		;515c   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_515F:
	ld bc,00100h		;515f
L_5162:
	add hl,bc			;5162
L_5163:
	ex de,hl			;5163
L_5164:
	pop hl			;5164
L_5165:
	pop bc			;5165
L_5166:
	inc hl			;5166
L_5167:
	djnz L_5136		;5167
L_5169:
	jr L_516E		;5169
L_516B:
	ex de,hl			;516b
L_516C:
	jr L_515F		;516c
L_516E:
	ld hl,0f000h		;516e
L_5171:
	ld de,0c000h		;5171
L_5174:
	ld bc,00800h		;5174
L_5177:
	call 00059h		;5177   ; BIOS LDIRMV - Block transfers to memory from VRAM
L_517A:
	ld b,004h		;517a
L_517C:
	ld de,0e800h		;517c
L_517F:
	push bc			;517f
L_5180:
	ld hl,0c000h		;5180
L_5183:
	ld bc,00800h		;5183
L_5186:
	push de			;5186
L_5187:
	call 0005ch		;5187   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_518A:
	pop hl			;518a
L_518B:
	ld de,00800h		;518b
L_518E:
	and a			;518e
L_518F:
	sbc hl,de		;518f
L_5191:
	ex de,hl			;5191
L_5192:
	pop bc			;5192
L_5193:
	djnz L_517F		;5193
L_5195:
	ld de,000b0h		;5195
L_5198:
	ld b,004h		;5198
L_519A:
	call 08113h		;519a
L_519D:
	ld hl,09e80h		;519d
L_51A0:
	ld de,0da00h		;51a0
L_51A3:
	ld bc,00080h		;51a3
L_51A6:
	call 0005ch		;51a6   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_51A9:
	ld hl,0a000h		;51a9
L_51AC:
	ld de,0da80h		;51ac
L_51AF:
	ld bc,00080h		;51af
L_51B2:
	call 0005ch		;51b2   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_51B5:
	ld hl,09f00h		;51b5
L_51B8:
	ld de,0d200h		;51b8
L_51BB:
	ld bc,00080h		;51bb
L_51BE:
	call 0005ch		;51be   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_51C1:
	ld hl,0a080h		;51c1
L_51C4:
	ld de,0d280h		;51c4
L_51C7:
	ld bc,00080h		;51c7
L_51CA:
	call 0005ch		;51ca   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_51CD:
	ld hl,0a100h		;51cd
L_51D0:
	ld de,0e800h		;51d0
L_51D3:
	ld bc,000c0h		;51d3
L_51D6:
	call 0005ch		;51d6   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_51D9:
	ld hl,0a100h		;51d9
L_51DC:
	ld de,0e000h		;51dc
L_51DF:
	ld bc,000c0h		;51df
L_51E2:
	call 0005ch		;51e2   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_51E5:
	ld de,000cah		;51e5
L_51E8:
	ld b,002h		;51e8
L_51EA:
	call 08113h		;51ea
L_51ED:
	ld hl,09c00h		;51ed
L_51F0:
	ld de,0e400h		;51f0
L_51F3:
	ld bc,00400h		;51f3
L_51F6:
	call 0005ch		;51f6   ; BIOS LDIRVM - Block transfers to VRAM from memory
colores_sprites:		; Los colores de los 28 sprites (0x5307) en +3 de cada uno, y su tabla de colores de 16 lineas en 0xF800 [b00:5366]
	ld hl,05307h		;51f9
L_51FC:
	ld iy,0dc43h		;51fc
L_5200:
	ld de,00010h		;5200
L_5203:
	ld b,01ch		;5203
L_5205:
	ld a,(hl)			;5205
L_5206:
	ld (iy+000h),a		;5206
L_5209:
	add iy,de		;5209
L_520B:
	inc hl			;520b
L_520C:
	djnz L_5205		;520c
L_520E:
	ld hl,0c000h		;520e
L_5211:
	ld iy,0dc00h		;5211   ; 0xDC00 objetos-sprite (32 x 16 bytes)
L_5215:
	ld de,00010h		;5215
L_5218:
	ld c,020h		;5218
salida_j2:		; Distancia del +3 [b03:BBE0]
	ld a,(iy+003h)		;521a
L_521D:
	ld b,010h		;521d
L_521F:
	ld (hl),a			;521f   ; el color en las 16 lineas del sprite
L_5220:
	inc hl			;5220
L_5221:
	djnz L_521F		;5221
L_5223:
	add iy,de		;5223   ; siguiente objeto
L_5225:
	dec c			;5225
L_5226:
	jr nz,salida_j2		;5226
L_5228:
	ld hl,0c000h		;5228   ; la tabla de colores de 0xC000 a la VRAM 0xF800 (512 bytes)
L_522B:
	ld de,0f800h		;522b
L_522E:
	ld bc,00200h		;522e
L_5231:
	call 0005ch		;5231   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_5234:
	ret			;5234
L_5235:
	ld hl,09c00h		;5235
L_5238:
	jr L_5251		;5238
L_523A:
	ld hl,0a000h		;523a
L_523D:
	jr L_5251		;523d
L_523F:
	ld hl,0a400h		;523f
L_5242:
	jr L_5251		;5242
L_5244:
	ld hl,0a800h		;5244
L_5247:
	jr L_5251		;5247
jefe_50:		; El de la 50 (0xAC00) [b00:53B6]
	ld hl,0ac00h		;5249
L_524C:
	jr L_5251		;524c
L_524E:
	ld hl,0b000h		;524e
L_5251:
	push hl			;5251
L_5252:
	ld de,000c0h		;5252
L_5255:
	ld b,00ch		;5255
L_5257:
	call 08113h		;5257
L_525A:
	pop hl			;525a
L_525B:
	ld de,0f400h		;525b
L_525E:
	ld bc,00800h		;525e
L_5261:
	call 0005ch		;5261   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_5264:
	jp L_516E		;5264

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5267..0x532d  (198 bytes)
DATA_5267:
	defb 001h,001h,001h,001h,001h,001h,000h,000h,000h,000h,002h,003h,002h,002h,002h,002h	; 5267  ................
	defb 003h,003h,003h,000h,004h,004h,004h,006h,004h,005h,005h,004h,004h,000h,00ah,008h	; 5277  ................
	defb 00ah,007h,00ah,00ah,009h,007h,009h,000h,00dh,00bh,00dh,00dh,00dh,00bh,00dh,00dh	; 5287  ................
	defb 00dh,000h,00eh,000h,003h,012h,00fh,015h,003h,012h,005h,016h,004h,012h,00fh,007h	; 5297  ................
	defb 00bh,000h,005h,001h,00bh,000h,006h,00dh,017h,008h,018h,00dh,000h,013h,006h,00eh	; 52a7  ................
	defb 00ch,000h,010h,014h,00ch,000h,006h,001h,007h,009h,006h,001h,007h,014h,006h,001h	; 52b7  ................
	defb 000h,008h,010h,00eh,00ch,000h,018h,00ah,00ch,000h,001h,00eh,011h,013h,005h,001h	; 52c7  ................
	defb 080h,0a2h,080h,0a3h,000h,0a4h,000h,0a5h,000h,0a6h,000h,0a7h,000h,0a8h,000h,0a9h	; 52d7  ................
	defb 000h,0aah,000h,0abh,000h,0ach,000h,0aeh,000h,0b0h,000h,0b1h,000h,0b2h,000h,0b3h	; 52e7  ................
	defb 000h,0b4h,000h,0b5h,000h,0b6h,000h,0b7h,000h,0b8h,000h,0b9h,000h,0bah,000h,0bbh	; 52f7  ................
	defb 00ch,00ch,00ch,00ch,00ch,00ch,007h,007h,007h,007h,006h,068h,006h,068h,006h,068h	; 5307  ...........h.h.h
	defb 006h,068h,006h,068h,006h,068h,006h,068h,006h,068h,006h,068h,006h,068h,006h,068h	; 5317  .h.h.h.h.h.h.h.h
	defb 006h,068h,006h,068h,006h,068h	; 5327

; ======================================================================
; CODIGO 0x532d..0x532f  (2 bytes)
; ======================================================================


L_532D:
	jr $+25		;532d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x532f..0x5346  (23 bytes)
DATA_532F:
	defb 03ah,078h,0bch,0c6h,0ech,0feh,0d8h,020h,002h,03eh,0d7h,032h,080h,0bch,032h,084h	; 532f  :x..... .>.2..2.
	defb 0bch,032h,088h,0bch,032h,08ch,0bch	; 533f

; ======================================================================
; CODIGO 0x5346..0x5352  (12 bytes)
; ======================================================================


manda_sprites_de_verdad:		; 128 bytes de 0xBC80 a VRAM 0xFA00 (0x5D0C) [b00:54B1]
	ld de,0fa00h		;5346
L_5349:
	ld hl,0bc80h		;5349   ; 0xBC80 atributos de los sprites
L_534C:
	ld bc,00080h		;534c
L_534F:
	jp L_5D0C		;534f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5352..0x5360  (14 bytes)
DATA_5352:
	defb 021h,000h,0fah,03ah,078h,0bch,0c6h,0ech,001h,080h,000h,0c3h,0ddh,05ch	; 5352  !..:x........\

; ======================================================================
; CODIGO 0x5360..0x537b  (27 bytes)
; ======================================================================


prepara_sprites:		; Los 32 objetos de 0xDC00 (16 bytes) a la tabla de atributos de 0xBC80: Y + R#23, X y dibujo [b00:54CB]
	ld hl,0dc00h		;5360   ; 0xDC00 objetos-sprite (32 x 16 bytes)
L_5363:
	ld de,0bc80h		;5363   ; 0xBC80 atributos de los sprites
L_5366:
	ld b,020h		;5366
L_5368:
	push bc			;5368
L_5369:
	ld a,(0bc78h)		;5369   ; 0xBC78 R#23: scroll vertical
L_536C:
	add a,(hl)			;536c
L_536D:
	cp 0d8h		;536d   ; la Y 0xD8 apagaria los sprites de detras: 0xD7
L_536F:
	jr nz,L_5373		;536f
L_5371:
	ld a,0d7h		;5371
L_5373:
	ld (de),a			;5373
L_5374:
	inc de			;5374
L_5375:
	inc hl			;5375
L_5376:
	ld bc,00002h		;5376
L_5379:
	jr $+5		;5379   ; se salta `ld bc,3`: copia dos bytes (X y dibujo), el color no

; ----------------------------------------------------------------------
; DATOS sin identificar  0x537b..0x537e  (3 bytes)
bc_3:		; Codigo saltado (ver arriba) [b00:54E6]
	defb 001h,003h,000h	; 537b

; ======================================================================
; CODIGO 0x537e..0x5389  (11 bytes)
; ======================================================================


copia_xy:		; X y dibujo [b00:54E9]
	ldir		;537e   ; X y dibujo
L_5380:
	inc de			;5380   ; se salta el color
L_5381:
	ld bc,0000dh		;5381   ; el resto de la ficha (13 bytes)
L_5384:
	add hl,bc			;5384
L_5385:
	pop bc			;5385
L_5386:
	djnz $-30		;5386   ; los 32
L_5388:
	ret			;5388

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5389..0x5395  (12 bytes)
colores_viejo:		; Codigo sin llamar: 512 bytes de 0xC000 a la tabla de colores de los sprites (0xF800) [b00:54F4]
	defb 021h,000h,0c0h,011h,000h,0f8h,001h,000h,002h,0c3h,05ch,000h	; 5389  !.........\.

; ======================================================================
; CODIGO 0x5395..0x53f3  (94 bytes)
; ======================================================================


espera_musica:		; Espera a que acabe la musica (0xBDD2, 0xBDD3, 0xBDD1); en la demo, una pulsacion la corta [b00:5500]
	xor a			;5395
L_5396:
	ld (0bd90h),a		;5396   ; 0xBD90 contador de cuadros 0
L_5399:
	ld a,(0bc05h)		;5399   ; 0xBC05 la demo esta en marcha
L_539C:
	and a			;539c
L_539D:
	jr z,L_53A4		;539d
	ld a,(0bd5ah)		;539f   ; 0xBD5A demo: corta (boton A)
	and a			;53a2
	ret nz			;53a3
L_53A4:
	ld a,(0bdd2h)		;53a4   ; 0xBDD2 musica pedida
L_53A7:
	ld b,a			;53a7
L_53A8:
	ld a,(0bdd3h)		;53a8   ; 0xBDD3 musica sonando
L_53AB:
	add a,b			;53ab
L_53AC:
	and a			;53ac
L_53AD:
	jr nz,L_5399		;53ad
L_53AF:
	ld a,(0bdd1h)		;53af   ; 0xBDD1 efecto sonando
L_53B2:
	and a			;53b2
L_53B3:
	jr nz,L_5399		;53b3
L_53B5:
	ret			;53b5

; ----------------------------------------------------------------------
; ===== La interrupcion =====
; ----------------------------------------------------------------------
interrupcion:		; H.KEYI: lee S#1 y S#2, mueve la partida y vuelve por su cuenta (pops de la BIOS y `ei`) [b00:5521]
	pop af			;53b6   ; se come la vuelta a la BIOS (0x0039)
L_53B7:
	ld a,(00007h)		;53b7
L_53BA:
	inc a			;53ba
L_53BB:
	ld c,a			;53bb
L_53BC:
	in a,(c)		;53bc   ; S#0 (borra el VBLANK)
L_53BE:
	ld hl,053f3h		;53be   ; R#15 = 1 y lee S#1, R#15 = 2 y lee S#2, R#15 = 0
L_53C1:
	outi		;53c1   ; R#15 = 1 (los dos bytes de 0x53F3)
L_53C3:
	outi		;53c3
L_53C5:
	in a,(c)		;53c5   ; lee S#1
L_53C7:
	outi		;53c7   ; R#15 = 2
L_53C9:
	outi		;53c9
L_53CB:
	in a,(c)		;53cb   ; lee S#2
L_53CD:
	outi		;53cd   ; R#15 = 0
L_53CF:
	outi		;53cf
L_53D1:
	ld b,a			;53d1   ; B = S#2
L_53D2:
	ld a,(0bc18h)		;53d2   ; 0xBC18: anidamiento de la interrupcion
L_53D5:
	inc a			;53d5   ; una interrupcion mas dentro
L_53D6:
	ld (0bc18h),a		;53d6   ; 0xBC18 interrupciones anidadas
L_53D9:
	call L_53F9		;53d9
L_53DC:
	ld a,(0bc18h)		;53dc   ; 0xBC18 interrupciones anidadas
L_53DF:
	dec a			;53df   ; y una menos
L_53E0:
	ld (0bc18h),a		;53e0   ; 0xBC18 interrupciones anidadas
L_53E3:
	pop ix		;53e3   ; los registros que guardo la BIOS y `ei; ret` al programa
L_53E5:
	pop iy		;53e5   ; los registros guardados por la BIOS en 0x0038
L_53E7:
	pop af			;53e7
L_53E8:
	pop bc			;53e8
L_53E9:
	pop de			;53e9
L_53EA:
	pop hl			;53ea
L_53EB:
	exx			;53eb   ; los alternativos
L_53EC:
	ex af,af'			;53ec
L_53ED:
	pop af			;53ed
L_53EE:
	pop bc			;53ee
L_53EF:
	pop de			;53ef
L_53F0:
	pop hl			;53f0
L_53F1:
	ei			;53f1
L_53F2:
	ret			;53f2

; ----------------------------------------------------------------------
; DATOS sin identificar  0x53f3..0x53f9  (6 bytes)
DATA_53F3:
	defb 001h,08fh,002h,08fh,000h,08fh	; 53f3

; ======================================================================
; CODIGO 0x53f9..0x56b0  (695 bytes)
; ======================================================================


L_53F9:
	ld a,(0bc1fh)		;53f9
L_53FC:
	and a			;53fc
L_53FD:
	jp nz,L_5452		;53fd
cuadro:		; Lo de cada cuadro: con VR (S#2 bit 6), la lista de abajo (0xBD10) y los sprites; si no, la de arriba (0xE220), sonido y mandos [b00:5564]
	ld a,(0bc17h)		;5400   ; 0xBC17 la interrupcion mueve la partida
L_5403:
	and a			;5403
L_5404:
	jr z,psg_canal_a_sigue		;5404
L_5406:
	bit 6,b		;5406
L_5408:
	jr z,psg_canal_a_sigue		;5408
L_540A:
	ld hl,0bd10h		;540a   ; la lista de la interrupcion de linea: R#23, R#8, R#2 (pagina 0), R#19
L_540D:
	outi		;540d
L_540F:
	outi		;540f
L_5411:
	outi		;5411
L_5413:
	outi		;5413
L_5415:
	outi		;5415
L_5417:
	outi		;5417
L_5419:
	exx			;5419   ; sin pausa, los sprites (0x532D, 0x5360)
L_541A:
	ld a,(0bd64h)		;541a   ; 0xBD64 en pausa
L_541D:
	and a			;541d
L_541E:
	jr nz,L_5426		;541e
L_5420:
	call L_532D		;5420
L_5423:
	call prepara_sprites		;5423   ; prepara_sprites: Los 32 objetos de 0xDC00
L_5426:
	exx			;5426   ; R#0 con IE1 y lo demas de la lista
L_5427:
	outi		;5427
L_5429:
	outi		;5429
L_542B:
	outi		;542b
L_542D:
	outi		;542d
L_542F:
	ld a,(0bc18h)		;542f   ; 0xBC18 interrupciones anidadas
L_5432:
	cp 001h		;5432
L_5434:
	ret nz			;5434
fm_volumenes:		; Los volumenes al OPLL [b14:652F]
	call fundido		;5435   ; la paleta que se enciende poco a poco (0x5BC9)
L_5438:
	ret			;5438
psg_canal_a_sigue:		; Solo el volumen [b14:67A1]
	ld a,(0bc78h)		;5439   ; 0xBC78 R#23: scroll vertical
L_543C:
	ld (0bd24h),a		;543c
L_543F:
	ld hl,0bd20h		;543f
L_5442:
	outi		;5442
L_5444:
	outi		;5444
L_5446:
	outi		;5446
L_5448:
	outi		;5448
L_544A:
	outi		;544a
L_544C:
	outi		;544c
L_544E:
	outi		;544e
L_5450:
	outi		;5450
L_5452:
	ld a,(0bc02h)		;5452
L_5455:
	and a			;5455
L_5456:
	jr nz,L_5469		;5456
L_5458:
	ld a,(0bc14h)		;5458
L_545B:
	and a			;545b
L_545C:
	jr nz,L_5469		;545c
L_545E:
	inc a			;545e
L_545F:
	ld (0bc14h),a		;545f
L_5462:
	call 0a400h		;5462
L_5465:
	xor a			;5465
L_5466:
	ld (0bc14h),a		;5466
L_5469:
	call L_5560		;5469
L_546C:
	ld a,(0bc17h)		;546c   ; 0xBC17 la interrupcion mueve la partida
L_546F:
	and a			;546f
L_5470:
	jp z,L_555F		;5470
L_5473:
	ld a,(0bc18h)		;5473   ; 0xBC18 interrupciones anidadas
L_5476:
	cp 001h		;5476
L_5478:
	jp nz,L_553B		;5478
L_547B:
	ld a,(0bd62h)		;547b   ; 0xBD62 STOP, la pausa (pulsado ahora)
L_547E:
	and a			;547e
L_547F:
	jp z,L_54C0		;547f
L_5482:
	ld b,a			;5482
L_5483:
	xor a			;5483
L_5484:
	ld (0bd62h),a		;5484   ; 0xBD62 STOP, la pausa (pulsado ahora)
L_5487:
	ld a,(0bc00h)		;5487   ; 0xBC00 partida de verdad (1) o demo (0)
L_548A:
	and a			;548a
L_548B:
	jr z,L_54C0		;548b
L_548D:
	ld a,(0bd64h)		;548d   ; 0xBD64 en pausa
L_5490:
	cpl			;5490
L_5491:
	ld (0bd64h),a		;5491   ; 0xBD64 en pausa
L_5494:
	and a			;5494
L_5495:
	jr z,L_54B9		;5495
L_5497:
	ld a,(0bd6ch)		;5497   ; 0xBD6C fase superada
L_549A:
	and a			;549a
L_549B:
	jr nz,L_54BC		;549b
L_549D:
	ld a,(0bd6bh)		;549d   ; 0xBD6B vida perdida o tiempo acabado
L_54A0:
	and a			;54a0
L_54A1:
	jr nz,L_54BC		;54a1
L_54A3:
	ld a,(0bd34h)		;54a3   ; 0xBD34 fase especial
L_54A6:
	and a			;54a6
L_54A7:
	jr nz,L_54BC		;54a7
L_54A9:
	ld b,004h		;54a9
L_54AB:
	push bc			;54ab
L_54AC:
	call reloj_paso		;54ac   ; reloj_paso: Un paso del dibujo del reloj
L_54AF:
	pop bc			;54af
L_54B0:
	djnz L_54AB		;54b0
L_54B2:
	ld a,0ffh		;54b2
L_54B4:
	call L_7626		;54b4
L_54B7:
	jr L_54C0		;54b7
L_54B9:
	call L_78A0		;54b9
L_54BC:
	xor a			;54bc
L_54BD:
	ld (0bd64h),a		;54bd   ; 0xBD64 en pausa
L_54C0:
	ld a,(0bd64h)		;54c0   ; 0xBD64 en pausa
L_54C3:
	and a			;54c3
L_54C4:
	jr z,L_54CC		;54c4
L_54C6:
	call L_7AC1		;54c6
L_54C9:
	jp L_553B		;54c9
L_54CC:
	ld a,(0bd6bh)		;54cc   ; 0xBD6B vida perdida o tiempo acabado
L_54CF:
	and a			;54cf
L_54D0:
	jp nz,L_553B		;54d0
L_54D3:
	ld a,(0bd6ch)		;54d3   ; 0xBD6C fase superada
L_54D6:
	and a			;54d6
L_54D7:
	jp nz,L_553B		;54d7
L_54DA:
	call pinta_fila		;54da   ; pinta_fila: Cada cuadro de scroll pinta una de las 8 tiras de la fila de
L_54DD:
	call jugador		;54dd   ; jugador: Un cuadro del jugador IX
L_54E0:
	ld a,(0bc09h)		;54e0   ; 0xBC09 modo: 0 = 1P, 1 = 2P
L_54E3:
	and a			;54e3
L_54E4:
	jr z,L_5518		;54e4
	push ix		;54e6
	ld ix,0dc20h		;54e8   ; 0xDC20 jugador 2
	ld a,(0bd68h)		;54ec   ; 0xBD68 palanca del jugador 1
	push af			;54ef
	ld a,(0bd6dh)		;54f0   ; 0xBD6D palanca del jugador 2
	ld (0bd68h),a		;54f3   ; 0xBD68 palanca del jugador 1
	ld a,(0bd54h)		;54f6   ; 0xBD54 J2 boton A (pulsado ahora)
	ld (0bd50h),a		;54f9   ; 0xBD50 botones del jugador que se mueve (A)
	ld a,(0bd56h)		;54fc   ; 0xBD56 J2 boton B (pulsado ahora)
	ld (0bd52h),a		;54ff   ; 0xBD52 botones del jugador que se mueve (B)
	call jugador		;5502   ; jugador: Un cuadro del jugador IX
	pop af			;5505
	ld (0bd68h),a		;5506   ; 0xBD68 palanca del jugador 1
	xor a			;5509
	ld (0bd50h),a		;550a   ; 0xBD50 botones del jugador que se mueve (A)
	ld (0bd52h),a		;550d   ; 0xBD52 botones del jugador que se mueve (B)
	ld (0bd54h),a		;5510   ; 0xBD54 J2 boton A (pulsado ahora)
	ld (0bd56h),a		;5513   ; 0xBD56 J2 boton B (pulsado ahora)
	pop ix		;5516
L_5518:
	call 08500h		;5518   ; presentacion: El logotipo de Bit2 en SCREEN 2 con cuatro sprites que vuela (juego_8000)
L_551B:
	call reloj		;551b   ; reloj: Un segundo
L_551E:
	call reloj_letrero		;551e   ; reloj_letrero: Redibuja el reloj si ha cambiado
L_5521:
	call L_4470		;5521
L_5524:
	ld a,(0bd65h)		;5524   ; 0xBD65 F1: rendirse (pulsado ahora)
L_5527:
	and a			;5527
L_5528:
	jr z,L_5531		;5528
	ld a,001h		;552a
	ld (0bd6bh),a		;552c   ; 0xBD6B vida perdida o tiempo acabado
	jr L_553B		;552f
L_5531:
	ld a,(0bd60h)		;5531   ; 0xBD60 F2 (pulsado ahora)
L_5534:
	and a			;5534
L_5535:
	jr z,L_553B		;5535
	xor a			;5537
	ld (0bd60h),a		;5538   ; 0xBD60 F2 (pulsado ahora)
L_553B:
	ld a,(0bd6bh)		;553b   ; 0xBD6B vida perdida o tiempo acabado
L_553E:
	and a			;553e
L_553F:
	jr z,L_5545		;553f
L_5541:
	xor a			;5541
L_5542:
	ld (0bc17h),a		;5542   ; 0xBC17 la interrupcion mueve la partida
L_5545:
	ld a,(0bd6ch)		;5545   ; 0xBD6C fase superada
L_5548:
	and a			;5548
L_5549:
	jr z,L_554F		;5549
	xor a			;554b
	ld (0bc17h),a		;554c   ; 0xBC17 la interrupcion mueve la partida
L_554F:
	ld a,(0bc00h)		;554f   ; 0xBC00 partida de verdad (1) o demo (0)
L_5552:
	and a			;5552
L_5553:
	jr nz,L_555F		;5553
	ld a,(0bd5ah)		;5555   ; 0xBD5A demo: corta (boton A)
	and a			;5558
	jr z,L_555F		;5559
	xor a			;555b
	ld (0bc17h),a		;555c   ; 0xBC17 la interrupcion mueve la partida
L_555F:
	ret			;555f
L_5560:
	ld a,(0bc00h)		;5560   ; 0xBC00 partida de verdad (1) o demo (0)
L_5563:
	and a			;5563
L_5564:
	jp z,L_56BF		;5564
mandos_de_verdad:		; Fila 6: F1 (bit 5) y F2 (bit 6); fila 7: STOP (bit 4); botones de los dos jugadores; palancas [b00:5611]
	ld a,006h		;5567   ; fila 6
L_5569:
	call 00141h		;5569   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
L_556C:
	ld b,a			;556c
L_556D:
	bit 5,a		;556d   ; F1: rendirse (0xBD65), solo al pulsar (0xBD66 la tecla de antes)
L_556F:
	jr z,L_5577		;556f
L_5571:
	xor a			;5571
L_5572:
	ld (0bd66h),a		;5572   ; 0xBD66 F1 (anterior)
L_5575:
	jr L_5584		;5575
L_5577:
	ld a,(0bd66h)		;5577   ; 0xBD66 F1 (anterior)
	and a			;557a
	jr nz,L_5584		;557b
	inc a			;557d
	ld (0bd65h),a		;557e   ; 0xBD65 F1: rendirse (pulsado ahora)
	ld (0bd66h),a		;5581   ; 0xBD66 F1 (anterior)
L_5584:
	bit 6,b		;5584   ; F2 (0xBD60, 0xBD61)
L_5586:
	jr z,L_558E		;5586
L_5588:
	xor a			;5588
L_5589:
	ld (0bd61h),a		;5589   ; 0xBD61 F2 (anterior)
L_558C:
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
L_559D:
	call 00141h		;559d   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
L_55A0:
	bit 4,a		;55a0
L_55A2:
	jr z,L_55AA		;55a2
L_55A4:
	xor a			;55a4
L_55A5:
	ld (0bd63h),a		;55a5   ; 0xBD63 STOP (anterior)
L_55A8:
	jr L_55B7		;55a8
L_55AA:
	ld a,(0bd63h)		;55aa   ; 0xBD63 STOP (anterior)
	and a			;55ad
	jr nz,L_55B7		;55ae
	inc a			;55b0
	ld (0bd62h),a		;55b1   ; 0xBD62 STOP, la pausa (pulsado ahora)
	ld (0bd63h),a		;55b4   ; 0xBD63 STOP (anterior)
L_55B7:
	ld a,001h		;55b7   ; jugador 1, boton A: el disparador 1 del mando 1 o ESPACIO (fila 8 bit 0) -> 0xBD50 (0xBD51 la de antes)
L_55B9:
	call 000d8h		;55b9   ; BIOS GTTRIG - Returns current trigger status
L_55BC:
	push af			;55bc
L_55BD:
	ld a,008h		;55bd
L_55BF:
	call 00141h		;55bf   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
L_55C2:
	bit 0,a		;55c2
L_55C4:
	jr z,L_55C9		;55c4
L_55C6:
	xor a			;55c6
L_55C7:
	jr L_55CB		;55c7
L_55C9:
	ld a,0ffh		;55c9
L_55CB:
	pop bc			;55cb
L_55CC:
	or b			;55cc
L_55CD:
	jr z,L_55D9		;55cd
L_55CF:
	ld a,(0bd51h)		;55cf   ; 0xBD51 J1 boton A (cuadro anterior)
L_55D2:
	and a			;55d2
L_55D3:
	jr nz,L_55DC		;55d3
L_55D5:
	dec a			;55d5
L_55D6:
	ld (0bd50h),a		;55d6   ; 0xBD50 botones del jugador que se mueve (A)
L_55D9:
	ld (0bd51h),a		;55d9   ; 0xBD51 J1 boton A (cuadro anterior)
L_55DC:
	ld a,003h		;55dc   ; jugador 1, boton B: el disparador 2 del mando 1 o GRAPH (fila 6 bit 2) -> 0xBD52
L_55DE:
	call 000d8h		;55de   ; BIOS GTTRIG - Returns current trigger status
L_55E1:
	push af			;55e1
L_55E2:
	ld a,006h		;55e2
L_55E4:
	call 00141h		;55e4   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
L_55E7:
	bit 2,a		;55e7
L_55E9:
	jr z,L_55EE		;55e9
L_55EB:
	xor a			;55eb
L_55EC:
	jr L_55F0		;55ec
L_55EE:
	ld a,0ffh		;55ee
L_55F0:
	pop bc			;55f0
L_55F1:
	or b			;55f1
L_55F2:
	jr z,L_55FE		;55f2
L_55F4:
	ld a,(0bd53h)		;55f4   ; 0xBD53 J1 boton B (cuadro anterior)
L_55F7:
	and a			;55f7
L_55F8:
	jr nz,rodador_6		;55f8
L_55FA:
	dec a			;55fa
L_55FB:
	ld (0bd52h),a		;55fb   ; 0xBD52 botones del jugador que se mueve (B)
L_55FE:
	ld (0bd53h),a		;55fe   ; 0xBD53 J1 boton B (cuadro anterior)
rodador_6:		; El 6: sin curva [b03:A7C2]
	ld a,000h		;5601   ; la palanca del jugador 1: cursores o mando 1 (0xBD68)
L_5603:
	call 000d5h		;5603   ; BIOS GTSTCK - Returns the joystick status
L_5606:
	push af			;5606
L_5607:
	ld a,001h		;5607
L_5609:
	call 000d5h		;5609   ; BIOS GTSTCK - Returns the joystick status
L_560C:
	pop bc			;560c
L_560D:
	or b			;560d
L_560E:
	ld (0bd68h),a		;560e   ; 0xBD68 palanca del jugador 1
L_5611:
	ld a,002h		;5611   ; la del jugador 2: mando 2 (0xBD6D)
L_5613:
	call 000d5h		;5613   ; BIOS GTSTCK - Returns the joystick status
L_5616:
	ld (0bd6dh),a		;5616   ; 0xBD6D palanca del jugador 2
L_5619:
	ld a,002h		;5619   ; jugador 2, boton A: disparador 1 del mando 2 o CTRL (fila 6 bit 1) -> 0xBD54
L_561B:
	call 000d8h		;561b   ; BIOS GTTRIG - Returns current trigger status
L_561E:
	push af			;561e
L_561F:
	ld a,006h		;561f
L_5621:
	call 00141h		;5621   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
L_5624:
	cpl			;5624
L_5625:
	and 002h		;5625
L_5627:
	ld b,a			;5627
L_5628:
	pop af			;5628
L_5629:
	or b			;5629
L_562A:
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
L_563B:
	call 000d8h		;563b   ; BIOS GTTRIG - Returns current trigger status
L_563E:
	push af			;563e
L_563F:
	ld a,007h		;563f
L_5641:
	call 00141h		;5641   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
L_5644:
	cpl			;5644
L_5645:
	and 008h		;5645
L_5647:
	ld b,a			;5647
L_5648:
	pop af			;5648
L_5649:
	or b			;5649
L_564A:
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
L_565B:
	call 000d5h		;565b   ; BIOS GTSTCK - Returns the joystick status
L_565E:
	ld (0bc6fh),a		;565e
L_5661:
	ld b,000h		;5661   ; el jugador 2 tambien con teclas: A (fila 2 bit 6) izquierda
L_5663:
	push bc			;5663
L_5664:
	ld a,002h		;5664
L_5666:
	call 00141h		;5666   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
L_5669:
	pop bc			;5669
L_566A:
	cpl			;566a
L_566B:
	and 040h		;566b
L_566D:
	jr z,L_5671		;566d
	set 3,b		;566f
L_5671:
	push bc			;5671
L_5672:
	ld a,005h		;5672   ; W (fila 5 bit 4) arriba y X (bit 5) abajo
L_5674:
	call 00141h		;5674   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
L_5677:
	pop bc			;5677
L_5678:
	cpl			;5678
L_5679:
	ld c,a			;5679
L_567A:
	and 010h		;567a
L_567C:
	jr z,L_5680		;567c
	set 0,b		;567e
L_5680:
	ld a,c			;5680
L_5681:
	and 020h		;5681
L_5683:
	jr z,L_5687		;5683
	set 2,b		;5685
L_5687:
	push bc			;5687
L_5688:
	ld a,003h		;5688   ; D (fila 3 bit 1) derecha
L_568A:
	call 00141h		;568a   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
L_568D:
	pop bc			;568d
L_568E:
	cpl			;568e
L_568F:
	and 002h		;568f
L_5691:
	jr z,L_5695		;5691
	set 1,b		;5693
L_5695:
	ld hl,056b0h		;5695   ; las cuatro teclas (bits 0-3) a direccion de palanca (0x56B0) y se suman a 0xBD6D
L_5698:
	ld a,b			;5698
L_5699:
	add a,l			;5699
L_569A:
	jr nc,L_569D		;569a
	inc h			;569c
L_569D:
	ld l,a			;569d
L_569E:
	ld b,(hl)			;569e
L_569F:
	ld a,(0bd6dh)		;569f   ; 0xBD6D palanca del jugador 2
L_56A2:
	or b			;56a2
L_56A3:
	ld (0bd6dh),a		;56a3   ; 0xBD6D palanca del jugador 2
cuenta_cuadros:		; Los ocho contadores de cuadros de 0xBD90-0xE647 + 1 [b00:5750]
	ld hl,0bd90h		;56a6   ; 0xBD90 contador de cuadros 0
L_56A9:
	ld b,008h		;56a9
L_56AB:
	inc (hl)			;56ab
L_56AC:
	inc hl			;56ac
L_56AD:
	djnz L_56AB		;56ad
L_56AF:
	ret			;56af

; ----------------------------------------------------------------------
; DATOS sin identificar  0x56b0..0x56bf  (15 bytes)
DATA_56B0:
	defb 000h,001h,003h,002h,005h,001h,004h,001h,007h,008h,003h,001h,006h,007h,000h	; 56b0  ...............

; ======================================================================
; CODIGO 0x56bf..0x5705  (70 bytes)
; ======================================================================


L_56BF:
	ld a,(0bc05h)		;56bf   ; 0xBC05 la demo esta en marcha
L_56C2:
	and a			;56c2
L_56C3:
	jp z,mandos_de_verdad		;56c3   ; mandos_de_verdad: Fila 6
	ld a,(0bc06h)		;56c6   ; 0xBC06 la demo ya lee sus pulsaciones
	and a			;56c9
	jr z,$-36		;56ca
	ld a,(0bd94h)		;56cc
	cp 010h		;56cf
	jr c,$+58		;56d1
	xor a			;56d3
	ld (0bd94h),a		;56d4
	ld hl,(0bc07h)		;56d7
	ld b,(hl)			;56da
	inc hl			;56db
	ld (0bc07h),hl		;56dc
	ld a,b			;56df
	and 00fh		;56e0
	ld (0bd68h),a		;56e2   ; 0xBD68 palanca del jugador 1
	ld a,b			;56e5
	and 0f0h		;56e6
	and a			;56e8
	jr z,$+34		;56e9
	cp 010h		;56eb
	jr nz,L_56F4		;56ed
	ld (0bd50h),a		;56ef   ; 0xBD50 botones del jugador que se mueve (A)
	jr $+25		;56f2
L_56F4:
	cp 020h		;56f4
	jr nz,L_56FD		;56f6
	ld (0bd52h),a		;56f8   ; 0xBD52 botones del jugador que se mueve (B)
	jr $+16		;56fb
L_56FD:
	ld (0bd50h),a		;56fd   ; 0xBD50 botones del jugador que se mueve (A)
	ld (0bd52h),a		;5700   ; 0xBD52 botones del jugador que se mueve (B)
	jr $+8		;5703

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5705..0x570b  (6 bytes)
DATA_5705:
	defb 0cdh,00bh,057h,0c3h,001h,056h	; 5705

; ======================================================================
; CODIGO 0x570b..0x5768  (93 bytes)
; ======================================================================


L_570B:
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
	ld a,(0bd59h)		;572b
	and a			;572e
	jr nz,L_5738		;572f
	dec a			;5731
L_5732:
	ld (0bd5ah),a		;5732   ; 0xBD5A demo: corta (boton A)
	ld (0bd59h),a		;5735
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
	ld a,(0bd58h)		;5758
	and a			;575b
	jr nz,L_5765		;575c
	dec a			;575e
L_575F:
	ld (0bd58h),a		;575f
	ld (0bd5bh),a		;5762
L_5765:
	jp cuenta_cuadros		;5765   ; cuenta_cuadros: Los ocho contadores de cuadros de 0xBD90-0xE647 + 1

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5768..0x57b4  (76 bytes)
DATA_5768:
	defb 023h,013h,01fh,022h,015h,00ah,015h,01eh,014h,010h,010h,010h,010h,010h,010h,024h	; 5768  #.."...........$
	defb 022h,017h,00dh,011h,0ffh,013h,01fh,01eh,024h,019h,01eh,025h,015h,010h,024h,022h	; 5778  ".......$..%..$"
	defb 017h,00dh,012h,0ffh,010h,010h,07bh,010h,045h,010h,07bh,010h,045h,010h,07bh,0ffh	; 5788  ......{.E.{.E.{.
	defb 017h,011h,01dh,015h,010h,01fh,026h,015h,022h,0ffh,0ffh,032h,032h,032h,032h,032h	; 5798  ......&."..22222
	defb 032h,032h,032h,032h,032h,032h,032h,032h,032h,032h,032h,0ffh	; 57a8  22222222222.

; ======================================================================
; CODIGO 0x57b4..0x57d7  (35 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== Sonido: lo que se pide al motor del banco 0x14 =====
; ----------------------------------------------------------------------
pide_sonido:		; Efecto A (0xBDD0) si es mas importante que el que suena; en la demo, ninguno [b00:5868]
	ld b,a			;57b4
L_57B5:
	ld a,(0bc05h)		;57b5   ; 0xBC05 la demo esta en marcha
L_57B8:
	and a			;57b8
L_57B9:
	jr nz,L_57C6		;57b9
L_57BB:
	ld a,(0bdd0h)		;57bb   ; 0xBDD0 efecto pedido
L_57BE:
	cp b			;57be
L_57BF:
	ret z			;57bf
L_57C0:
	ret nc			;57c0
L_57C1:
	ld a,b			;57c1
L_57C2:
	ld (0bdd0h),a		;57c2   ; 0xBDD0 efecto pedido
L_57C5:
	ret			;57c5
L_57C6:
	xor a			;57c6
	ld (0bdd0h),a		;57c7   ; 0xBDD0 efecto pedido
	ret			;57ca
pide_musica:		; Musica A (0xBDD2) si es mas importante que la que suena [b00:587F]
	ld b,a			;57cb
L_57CC:
	ld a,(0bdd2h)		;57cc   ; 0xBDD2 musica pedida
L_57CF:
	cp b			;57cf
L_57D0:
	ret z			;57d0
L_57D1:
	ret nc			;57d1
L_57D2:
	ld a,b			;57d2
L_57D3:
	ld (0bdd2h),a		;57d3   ; 0xBDD2 musica pedida
L_57D6:
	ret			;57d6

; ----------------------------------------------------------------------
; DATOS sin identificar  0x57d7..0x57e7  (16 bytes)
psg_ruido_viejo:		; Codigo saltado: R#7 del PSG con A [b00:588B]
	defb 0e6h,03fh,0c6h,080h,05fh,03eh,007h	; 57d7
psg_wrtpsg:		; WRTPSG (registro A, valor E) [b14:7001]
	defb 0c3h,093h,000h	; 57de
psg_r6_viejo:		; Codigo saltado: R#6 del PSG (frecuencia del ruido) [b00:5895]
	defb 05fh,03eh,006h,0c3h,093h,000h	; 57e1

; ======================================================================
; CODIGO 0x57e7..0x58b6  (207 bytes)
; ======================================================================


opll:		; Registro C del OPLL (MSX-MUSIC, puertos 0x7C/0x7D) = A [b00:589B]
	ld b,a			;57e7
	ld a,c			;57e8
	out (07ch),a		;57e9
	call L_57F3		;57eb
	ld a,b			;57ee
	out (07dh),a		;57ef
	ld a,b			;57f1
	ret			;57f2
L_57F3:
	ret			;57f3
silencio:		; Calla todo: con MSX-MUSIC (0xBC0C), los nueve canales FM a cero y sus instrumentos; si no, el PSG [b00:58A8]
	push iy		;57f4
L_57F6:
	push hl			;57f6
L_57F7:
	push de			;57f7
L_57F8:
	push bc			;57f8
L_57F9:
	ld a,(0bc0ch)		;57f9   ; 0xBC0C slot de MSX-MUSIC (0: no hay)
L_57FC:
	and a			;57fc
L_57FD:
	jr z,silencio_psg		;57fd
	di			;57ff
fm_silencio_total:		; Todo callado: estado (0xBE00-0xEFFF) a cero, los nueve canales FM sin tecla y nada pedido ni sonando [b14:6599]
	ld hl,0be00h		;5800   ; el estado del motor (0xBE00-0xEFFF) a cero
	ld de,0be01h		;5803
	ld (hl),000h		;5806
	ld bc,001ffh		;5808
	ldir		;580b
	ld c,020h		;580d   ; R#0x20-0x28 del OPLL (tecla y octava) a 0
	ld d,009h		;580f
fm_teclas_fuera:		; R#0x20-0x28 a 0 [b14:65AA]
	xor a			;5811
	call opll		;5812   ; opll_escribe: Registro C del OPLL = A
	inc c			;5815
	dec d			;5816
	jr nz,fm_teclas_fuera		;5817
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
L_5853:
	xor a			;5853
L_5854:
	ld (0bdd2h),a		;5854   ; 0xBDD2 musica pedida
L_5857:
	ld (0bdd3h),a		;5857   ; 0xBDD3 musica sonando
L_585A:
	ld (0bdd0h),a		;585a   ; 0xBDD0 efecto pedido
L_585D:
	ld (0bdd1h),a		;585d   ; 0xBDD1 efecto sonando
L_5860:
	ld hl,0be00h		;5860   ; 0xBE00 estado del motor de sonido
L_5863:
	ld de,0be01h		;5863
L_5866:
	ld bc,001ffh		;5866
L_5869:
	ld (hl),000h		;5869
L_586B:
	ldir		;586b
L_586D:
	ld a,0ffh		;586d
L_586F:
	ld (0bc01h),a		;586f
L_5872:
	and 03fh		;5872
L_5874:
	add a,080h		;5874
L_5876:
	ld e,a			;5876
L_5877:
	ld a,007h		;5877
L_5879:
	call 00093h		;5879   ; BIOS WRTPSG - Writes data to PSG-register
L_587C:
	pop bc			;587c
L_587D:
	pop de			;587d
L_587E:
	pop hl			;587e
L_587F:
	pop iy		;587f
L_5881:
	ret			;5881
orden_vdp:		; Manda al VDP la orden de 0xBDA0 desde el registro B (R#17 = B, con auto-incremento) hasta R#46, y espera [b00:5936]
	ld hl,0bda0h		;5882   ; 0xBDA0 orden del VDP (R#32-R#46)
L_5885:
	ld a,(00007h)		;5885
L_5888:
	ld c,a			;5888
L_5889:
	inc c			;5889
L_588A:
	di			;588a
L_588B:
	out (c),b		;588b
L_588D:
	ld a,091h		;588d
L_588F:
	out (c),a		;588f
L_5891:
	ld a,02fh		;5891   ; 0x2F - B registros (hasta R#46)
L_5893:
	sub b			;5893
L_5894:
	ld b,a			;5894
L_5895:
	inc c			;5895
L_5896:
	inc c			;5896
L_5897:
	otir		;5897
L_5899:
	dec c			;5899
L_589A:
	dec c			;589a
L_589B:
	di			;589b
L_589C:
	ld a,002h		;589c
L_589E:
	out (c),a		;589e
L_58A0:
	ld a,08fh		;58a0
L_58A2:
	out (c),a		;58a2
L_58A4:
	in a,(c)		;58a4
L_58A6:
	push af			;58a6
L_58A7:
	xor a			;58a7
L_58A8:
	out (c),a		;58a8
L_58AA:
	ld a,08fh		;58aa
L_58AC:
	out (c),a		;58ac
L_58AE:
	ei			;58ae
L_58AF:
	pop af			;58af
L_58B0:
	bit 0,a		;58b0
L_58B2:
	jr nz,L_589B		;58b2
L_58B4:
	ei			;58b4
L_58B5:
	ret			;58b5

; ----------------------------------------------------------------------
; DATOS sin identificar  0x58b6..0x58fc  (70 bytes)
DATA_58B6:
	defb 017h,015h,01bh,019h,023h,01fh,010h,01eh,029h,011h,01eh,013h,01ch,015h,0ffh,06dh	; 58b6  ....#...)......m
	defb 001h,009h,008h,008h,010h,012h,019h,024h,02bh,0ffh,06dh,001h,009h,008h,008h,010h	; 58c6  .......$+.m.....
	defb 01dh,011h,024h,023h,025h,023h,018h,019h,024h,011h,0ffh,001h,020h,010h,01dh,01fh	; 58d6  ..$#%#..$... ...
	defb 014h,015h,0ffh,002h,020h,010h,01dh,01fh,014h,015h,0ffh,014h,019h,023h,01bh,010h	; 58e6  .... ........#..
	defb 01ch,01fh,011h,014h,0ffh,0c9h	; 58f6

; ======================================================================
; CODIGO 0x58fc..0x59c7  (203 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== El marcador =====
; ----------------------------------------------------------------------
marcador:		; La parte de arriba (pagina 1): los cinco objetos con su numero, STAGE n, las vidas y lo que lleva el jugador [b00:59AF]
	ld a,000h		;58fc   ; pagina 0
L_58FE:
	ld (0bd7ch),a		;58fe
L_5901:
	ld hl,08000h		;5901   ; la pagina 1 (0x8000-0x9FFF) a 0xFF
L_5904:
	ld bc,02000h		;5904   ; 8 KB de la pagina 1 a 0xFF
L_5907:
	ld a,0ffh		;5907
L_5909:
	call 0016bh		;5909   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
L_590C:
	call orden_letras_98		;590c   ; orden_letras_98: La misma con la Y de origen 0x98
L_590F:
	ld a,0c0h		;590f   ; letras de 0xC0
L_5911:
	ld (0bc32h),a		;5911   ; 0xBC32 Y de las letras en la pagina 3
L_5914:
	ld hl,00423h		;5914   ; 0x59C7: la fila de "x0" de los objetos
L_5917:
	ld de,059c7h		;5917
L_591A:
	call L_4FBC		;591a
L_591D:
	ld hl,00401h		;591d   ; los cinco iconos de los objetos (0x7103): 0x59DA, 0x59E1, 0x59E8, 0x59EF, 0x59F6, y el reloj (0x59FD)
L_5920:
	ld de,059dah		;5920
L_5923:
	call dibujo_letras		;5923   ; dibujo_letras: Un dibujo de letras en la casilla HL
L_5926:
	ld hl,00405h		;5926
L_5929:
	ld de,059e1h		;5929
L_592C:
	call dibujo_letras		;592c   ; dibujo_letras: Un dibujo de letras en la casilla HL
L_592F:
	ld hl,00409h		;592f
L_5932:
	ld de,059e8h		;5932
L_5935:
	call dibujo_letras		;5935   ; dibujo_letras: Un dibujo de letras en la casilla HL
L_5938:
	ld hl,0040dh		;5938
L_593B:
	ld de,059efh		;593b
L_593E:
	call dibujo_letras		;593e   ; dibujo_letras: Un dibujo de letras en la casilla HL
L_5941:
	ld hl,00411h		;5941
L_5944:
	ld de,059f6h		;5944
L_5947:
	call dibujo_letras		;5947   ; dibujo_letras: Un dibujo de letras en la casilla HL
L_594A:
	ld hl,0041ah		;594a
L_594D:
	ld de,059fdh		;594d
L_5950:
	call dibujo_letras		;5950   ; dibujo_letras: Un dibujo de letras en la casilla HL
L_5953:
	ld a,0c0h		;5953   ; letras de 0xC0
L_5955:
	ld (0bc32h),a		;5955   ; 0xBC32 Y de las letras en la pagina 3
L_5958:
	call orden_letras_98		;5958   ; orden_letras_98: La misma con la Y de origen 0x98
L_595B:
	ld a,(0bc19h)		;595b   ; "STAGE" o, en contrarreloj, el otro letrero (0x5A29)
L_595E:
	and a			;595e
L_595F:
	jr z,L_5966		;595f
caja_andador:		; Caja de 12 puntos [b03:B805]
	ld de,05a29h		;5961
	jr L_5969		;5964
L_5966:
	ld de,05a10h		;5966
L_5969:
	ld hl,00461h		;5969
L_596C:
	call L_4FBC		;596c
L_596F:
	ld a,(0bc19h)		;596f   ; el numero de fase (0xBC10 + 1) en dos cifras
L_5972:
	and a			;5972
L_5973:
	jr nz,L_5979		;5973
L_5975:
	ld a,(0bc10h)		;5975   ; 0xBC10 fase (0-0x33)
L_5978:
	inc a			;5978
L_5979:
	ld b,000h		;5979
L_597B:
	ld c,00ah		;597b
L_597D:
	sub c			;597d
L_597E:
	jr c,L_5983		;597e
L_5980:
	inc b			;5980
L_5981:
	jr L_597D		;5981
L_5983:
	add a,c			;5983
L_5984:
	ld c,a			;5984
L_5985:
	ld a,b			;5985
L_5986:
	and a			;5986
L_5987:
	jr z,L_598F		;5987
L_5989:
	ld hl,00467h		;5989
L_598C:
	call letra		;598c   ; letra: La letra A en la casilla HL
L_598F:
	ld a,c			;598f
L_5990:
	ld hl,00468h		;5990
L_5993:
	call letra		;5993   ; letra: La letra A en la casilla HL
L_5996:
	xor a			;5996
L_5997:
	ld (0bc32h),a		;5997   ; 0xBC32 Y de las letras en la pagina 3
L_599A:
	ld a,(0bc11h)		;599a   ; 0xBC11 vidas de reserva: tantas caras (letra 0x7B)
L_599D:
	ld b,a			;599d
L_599E:
	and a			;599e
L_599F:
	jr z,L_59AC		;599f
L_59A1:
	ld hl,00473h		;59a1
L_59A4:
	ld a,07bh		;59a4
L_59A6:
	call letra		;59a6   ; letra: La letra A en la casilla HL
L_59A9:
	inc hl			;59a9
L_59AA:
	djnz L_59A4		;59aa
L_59AC:
	ld a,0c0h		;59ac
L_59AE:
	ld (0bc32h),a		;59ae   ; 0xBC32 Y de las letras en la pagina 3
L_59B1:
	ld de,0bc20h		;59b1   ; lo que lleva (0xBC20-0xE024): una cifra por objeto, cada 4 casillas
L_59B4:
	ld hl,00424h		;59b4
L_59B7:
	ld b,005h		;59b7
L_59B9:
	ld a,(de)			;59b9
L_59BA:
	and 00fh		;59ba
L_59BC:
	call letra		;59bc   ; letra: La letra A en la casilla HL
L_59BF:
	inc de			;59bf
L_59C0:
	inc hl			;59c0
L_59C1:
	inc hl			;59c1
L_59C2:
	inc hl			;59c2
L_59C3:
	inc hl			;59c3
L_59C4:
	djnz L_59B9		;59c4
L_59C6:
	ret			;59c6

; ----------------------------------------------------------------------
; DATOS sin identificar  0x59c7..0x5a56  (143 bytes)
DATA_59C7:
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
L_5A59:
	and a			;5a59
L_5A5A:
	jr nz,reloj_paso		;5a5a
L_5A5C:
	ld a,(0bc13h)		;5a5c   ; 0xBC13 segunda vuelta
L_5A5F:
	and a			;5a5f
L_5A60:
	ret nz			;5a60
reloj_paso:		; Un paso del dibujo del reloj (casilla 0x043B): cuatro pasos por cada cifra que cambia [b00:5B14]
	ld hl,0043bh		;5a61
L_5A64:
	ld (0bd70h),hl		;5a64   ; 0xBD70 casilla del reloj
L_5A67:
	ld a,(0bd31h)		;5a67   ; 0xBD33: lo que hay dibujado; 0xBD31 lo que vale
L_5A6A:
	ld b,a			;5a6a
L_5A6B:
	ld a,(0bd33h)		;5a6b   ; 0xBD33 reloj dibujado (BCD)
L_5A6E:
	cp b			;5a6e
L_5A6F:
	ret z			;5a6f
L_5A70:
	call orden_letras		;5a70   ; orden_letras: Copia en 0xBDA0 la orden de 0x4FA5
L_5A73:
	ld a,(0bd32h)		;5a73   ; 0xBD32: el cuarto que toca (arriba/abajo de cada cifra)
L_5A76:
	and a			;5a76
L_5A77:
	jr z,reloj_cuarto_0		;5a77
L_5A79:
	cp 001h		;5a79
L_5A7B:
	jr z,reloj_cuarto_1		;5a7b
L_5A7D:
	cp 002h		;5a7d
L_5A7F:
	jr z,reloj_cuarto_2		;5a7f
L_5A81:
	jr reloj_cuarto_3		;5a81
reloj_cuarto_0:		; Unidades, mitad de abajo (0x5A4C) [b00:5B36]
	ld hl,(0bd70h)		;5a83   ; 0xBD70 casilla del reloj
L_5A86:
	ld de,00021h		;5a86
L_5A89:
	add hl,de			;5a89
L_5A8A:
	ld de,05a4ch		;5a8a
L_5A8D:
	ld a,(0bd31h)		;5a8d   ; 0xBD31 reloj (BCD)
L_5A90:
	and 00fh		;5a90
L_5A92:
	add a,e			;5a92
L_5A93:
	jr nc,L_5A96		;5a93
	inc d			;5a95
L_5A96:
	ld e,a			;5a96
L_5A97:
	xor a			;5a97
L_5A98:
	ld (0bc32h),a		;5a98   ; 0xBC32 Y de las letras en la pagina 3
L_5A9B:
	ld a,(de)			;5a9b
L_5A9C:
	call letra		;5a9c   ; letra: La letra A en la casilla HL
L_5A9F:
	ld a,(0bd32h)		;5a9f   ; al cuarto paso, lo dibujado se pone al dia (BCD - 1)
L_5AA2:
	inc a			;5aa2
L_5AA3:
	ld (0bd32h),a		;5aa3   ; 0xBD32 cuarto del dibujo del reloj
L_5AA6:
	cp 004h		;5aa6
L_5AA8:
	ret c			;5aa8
L_5AA9:
	xor a			;5aa9
L_5AAA:
	ld (0bd32h),a		;5aaa   ; 0xBD32 cuarto del dibujo del reloj
L_5AAD:
	ld a,(0bd33h)		;5aad   ; 0xBD33 reloj dibujado (BCD)
L_5AB0:
	sub 001h		;5ab0
L_5AB2:
	daa			;5ab2
L_5AB3:
	ld (0bd33h),a		;5ab3   ; 0xBD33 reloj dibujado (BCD)
L_5AB6:
	and a			;5ab6
L_5AB7:
	ret nz			;5ab7
	ld a,(0bc13h)		;5ab8   ; a 0: se acaba el tiempo (0xBD6B = 1); en la segunda vuelta solo en fase especial o contrarreloj
	and a			;5abb
	jr z,jefe_mata_jugador		;5abc
	ld a,(0bd34h)		;5abe   ; 0xBD34 fase especial
	and a			;5ac1
	jr nz,jefe_mata_jugador		;5ac2
	ld a,(0bc19h)		;5ac4   ; 0xBC19 fase de bonificacion (contrarreloj)
	and a			;5ac7
	ret z			;5ac8
jefe_mata_jugador:		; El jugador muere (0xBD6B) [b15:78F3]
	ld a,001h		;5ac9
	ld (0bd6bh),a		;5acb   ; 0xBD6B vida perdida o tiempo acabado
	ret			;5ace
reloj_cuarto_1:		; Unidades, mitad de arriba (0x5A42) [b00:5B82]
	ld hl,(0bd70h)		;5acf   ; 0xBD70 casilla del reloj
L_5AD2:
	inc hl			;5ad2
L_5AD3:
	ld de,05a42h		;5ad3
L_5AD6:
	jr L_5A8D		;5ad6
reloj_cuarto_2:		; Decenas, mitad de abajo [b00:5B8B]
	ld hl,(0bd70h)		;5ad8   ; 0xBD70 casilla del reloj
L_5ADB:
	ld de,00020h		;5adb
L_5ADE:
	add hl,de			;5ade
L_5ADF:
	ld de,05a4ch		;5adf
reloj_decenas:		; La cifra de las decenas de 0xBD31 [b00:5B95]
	ld a,(0bd31h)		;5ae2   ; 0xBD31 reloj (BCD)
L_5AE5:
	and 0f0h		;5ae5
L_5AE7:
	rrca			;5ae7
L_5AE8:
	rrca			;5ae8
L_5AE9:
	rrca			;5ae9
L_5AEA:
	rrca			;5aea
L_5AEB:
	jr L_5A92		;5aeb
reloj_cuarto_3:		; Decenas, mitad de arriba [b00:5BA0]
	ld hl,(0bd70h)		;5aed   ; 0xBD70 casilla del reloj
L_5AF0:
	ld de,05a42h		;5af0
L_5AF3:
	jr reloj_decenas		;5af3
reloj:		; Un segundo (0x60 cuadros... 96) menos en 0xBD31 (BCD); no en la segunda vuelta salvo contrarreloj [b00:5BA8]
	ld a,(0bc19h)		;5af5   ; 0xBC19 fase de bonificacion (contrarreloj)
L_5AF8:
	and a			;5af8
L_5AF9:
	jr nz,L_5B00		;5af9
L_5AFB:
	ld a,(0bc13h)		;5afb   ; 0xBC13 segunda vuelta
L_5AFE:
	and a			;5afe
L_5AFF:
	ret nz			;5aff
L_5B00:
	ld a,(0bd30h)		;5b00   ; 0xBD30 cuadros del segundo
L_5B03:
	inc a			;5b03
L_5B04:
	ld (0bd30h),a		;5b04   ; 0xBD30 cuadros del segundo
L_5B07:
	cp 060h		;5b07
L_5B09:
	ret c			;5b09
L_5B0A:
	xor a			;5b0a
L_5B0B:
	ld (0bd30h),a		;5b0b   ; 0xBD30 cuadros del segundo
L_5B0E:
	ld a,(0bd31h)		;5b0e   ; 0xBD31 reloj (BCD)
L_5B11:
	sub 001h		;5b11
L_5B13:
	daa			;5b13
L_5B14:
	ld (0bd31h),a		;5b14   ; 0xBD31 reloj (BCD)
L_5B17:
	ret			;5b17

; ----------------------------------------------------------------------
; ===== La puntuacion =====
; ----------------------------------------------------------------------
suma_unidades:		; Suma A (BCD) a las dos ultimas cifras (0xBD0B); solo en partida de verdad [b00:5BCB]
	ld b,a			;5b18
L_5B19:
	ld c,002h		;5b19
L_5B1B:
	ld a,(0bc00h)		;5b1b   ; 0xBC00 partida de verdad (1) o demo (0)
L_5B1E:
	and a			;5b1e
L_5B1F:
	ret z			;5b1f
L_5B20:
	ld a,(0bd0bh)		;5b20   ; 0xBD0B puntuacion BCD (unidades)
L_5B23:
	add a,b			;5b23
L_5B24:
	daa			;5b24
L_5B25:
	ld (0bd0bh),a		;5b25   ; 0xBD0B puntuacion BCD (unidades)
L_5B28:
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
objeto_vida:		; Una vida mas (hasta 99) y su cara en el marcador [b03:BE19]
	ld a,(0bc11h)		;5b48   ; 0xBC11 vidas de reserva (BCD)
	add a,001h		;5b4b
	daa			;5b4d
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
L_5B80:
	ld de,0bd08h		;5b80   ; 0xBD08 puntuacion BCD (millones)
L_5B83:
	ld b,004h		;5b83
L_5B85:
	xor a			;5b85
L_5B86:
	ld (0bd71h),a		;5b86   ; 0xBD71 ya ha salido una cifra
L_5B89:
	ld a,(de)			;5b89
L_5B8A:
	ld c,a			;5b8a
L_5B8B:
	and 0f0h		;5b8b   ; 0xBD71: ya ha salido una cifra distinta de 0 (desde ahi los ceros se escriben)
L_5B8D:
	rrca			;5b8d
L_5B8E:
	rrca			;5b8e
L_5B8F:
	rrca			;5b8f
L_5B90:
	rrca			;5b90
L_5B91:
	and a			;5b91
L_5B92:
	jr nz,L_5B9E		;5b92
L_5B94:
	ld a,(0bd71h)		;5b94   ; 0xBD71 ya ha salido una cifra
L_5B97:
	and a			;5b97
L_5B98:
	jr nz,L_5BA3		;5b98
L_5B9A:
	ld a,010h		;5b9a
L_5B9C:
	jr L_5BA4		;5b9c
L_5B9E:
	ld (0bd71h),a		;5b9e   ; 0xBD71 ya ha salido una cifra
L_5BA1:
	jr L_5BA4		;5ba1
L_5BA3:
	xor a			;5ba3
L_5BA4:
	ld (hl),a			;5ba4   ; la cifra alta (o espacio)
L_5BA5:
	inc hl			;5ba5
L_5BA6:
	ld a,c			;5ba6   ; la baja
L_5BA7:
	and 00fh		;5ba7
L_5BA9:
	and a			;5ba9
L_5BAA:
	jr nz,L_5BB6		;5baa   ; distinta de 0: se escribe
L_5BAC:
	ld a,(0bd71h)		;5bac   ; 0xBD71 ya ha salido una cifra
L_5BAF:
	and a			;5baf
L_5BB0:
	jr nz,L_5BBB		;5bb0
L_5BB2:
	ld a,010h		;5bb2   ; 0 sin cifras antes: espacio
L_5BB4:
	jr L_5BBC		;5bb4
L_5BB6:
	ld (0bd71h),a		;5bb6   ; 0xBD71 ya ha salido una cifra
	jr L_5BBC		;5bb9
L_5BBB:
	xor a			;5bbb
L_5BBC:
	ld (hl),a			;5bbc
L_5BBD:
	inc hl			;5bbd
L_5BBE:
	inc de			;5bbe
L_5BBF:
	djnz L_5B89		;5bbf
L_5BC1:
	dec hl			;5bc1   ; la ultima cifra siempre se ve: 0 en vez de espacio
L_5BC2:
	ld a,(hl)			;5bc2
L_5BC3:
	cp 010h		;5bc3
L_5BC5:
	ret nz			;5bc5
L_5BC6:
	ld (hl),000h		;5bc6
L_5BC8:
	ret			;5bc8

; ----------------------------------------------------------------------
; ===== La paleta que se apaga o se enciende =====
; ----------------------------------------------------------------------
fundido:		; 0xBD39 = 1: la paleta baja un punto cada 8 cuadros, 8 veces (a negro); 2 o 3: sube hacia la de 0xBD3D [b00:5C7C]
	ld a,(0bd39h)		;5bc9   ; 0xBD39 fundido de la paleta (1 apaga, 2/3 enciende)
L_5BCC:
	cp 001h		;5bcc
L_5BCE:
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
	call L_4D50		;5c00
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
; DATOS sin identificar  0x5c15..0x5c18  (3 bytes)
huerfano_fundido:		; Codigo sin llamar: `inc hl` y vuelve al bucle del fundido [b00:5CC8]
	defb 023h	; 5c15
jefe_golpe_pierde_2:		; Se pierde [b15:7337]
	defb 018h,0e5h	; 5c16

; ======================================================================
; CODIGO 0x5c18..0x5cb0  (152 bytes)
; ======================================================================


encender:		; Sube la paleta un punto cada 8 cuadros hacia la de destino (0xBD3D) [b00:5CCB]
	ld a,(0bd39h)		;5c18   ; 0xBD39 fundido de la paleta (1 apaga, 2/3 enciende)
L_5C1B:
	cp 003h		;5c1b
L_5C1D:
	jr z,L_5C26		;5c1d
L_5C1F:
	cp 002h		;5c1f
L_5C21:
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
	add a,a			;5c4f
	add a,l			;5c50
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
	jr z,L_5CAA		;5c61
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
	call L_4D50		;5c92   ; al VDP; al octavo paso se acaba, tambien 0xBD3C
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
L_5CAA:
	pop de			;5caa
	pop hl			;5cab
	inc de			;5cac
	inc hl			;5cad
	jr L_5C8D		;5cae

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5cb0..0x5cc3  (19 bytes)
DATA_5CB0:
	defb 0b8h,05ch,0b8h,05ch,0c1h,05ch,0c1h,05ch,008h,001h,002h,005h,006h,007h,008h,00eh	; 5cb0  .\.\.\.\........
	defb 00fh,001h,001h	; 5cc0

; ======================================================================
; CODIGO 0x5cc3..0x5d33  (112 bytes)
; ======================================================================


borra_puntuacion:		; 0xBD00-0xBD0B a cero [b00:5D76]
	ld hl,0bd00h		;5cc3   ; 0xBD00 puntuacion en cifras (8)
L_5CC6:
	ld b,00ch		;5cc6
L_5CC8:
	ld (hl),000h		;5cc8
L_5CCA:
	inc hl			;5cca
L_5CCB:
	djnz L_5CC8		;5ccb
L_5CCD:
	ret			;5ccd
pon_r6:		; R#6 (patrones de sprites) = A [b00:5D81]
	di			;5cce
L_5CCF:
	ld b,a			;5ccf
L_5CD0:
	ld a,(00007h)		;5cd0
L_5CD3:
	ld c,a			;5cd3
L_5CD4:
	inc c			;5cd4
L_5CD5:
	out (c),b		;5cd5
L_5CD7:
	ld a,086h		;5cd7
L_5CD9:
	out (c),a		;5cd9
L_5CDB:
	ei			;5cdb
L_5CDC:
	ret			;5cdc
L_5CDD:
	di			;5cdd
L_5CDE:
	push bc			;5cde
L_5CDF:
	push af			;5cdf
L_5CE0:
	ld a,(00007h)		;5ce0
L_5CE3:
	inc a			;5ce3
L_5CE4:
	ld c,a			;5ce4
L_5CE5:
	ld a,h			;5ce5
L_5CE6:
	and 0c0h		;5ce6
L_5CE8:
	rlca			;5ce8
L_5CE9:
	rlca			;5ce9
L_5CEA:
	out (c),a		;5cea
L_5CEC:
	ld a,08eh		;5cec
L_5CEE:
	out (c),a		;5cee
L_5CF0:
	ld a,l			;5cf0
L_5CF1:
	out (c),a		;5cf1
L_5CF3:
	ld a,h			;5cf3
L_5CF4:
	and 03fh		;5cf4
L_5CF6:
	or 040h		;5cf6
L_5CF8:
	out (c),a		;5cf8
L_5CFA:
	dec c			;5cfa
L_5CFB:
	ld h,c			;5cfb
L_5CFC:
	pop af			;5cfc
L_5CFD:
	ld l,a			;5cfd
L_5CFE:
	pop bc			;5cfe
L_5CFF:
	push bc			;5cff
L_5D00:
	ld c,h			;5d00
L_5D01:
	out (c),l		;5d01
L_5D03:
	ld h,c			;5d03
L_5D04:
	pop bc			;5d04
L_5D05:
	dec bc			;5d05
L_5D06:
	ld a,c			;5d06
L_5D07:
	or b			;5d07
L_5D08:
	jr nz,L_5CFF		;5d08
L_5D0A:
	ei			;5d0a
L_5D0B:
	ret			;5d0b
L_5D0C:
	push bc			;5d0c
L_5D0D:
	ld a,(00007h)		;5d0d
L_5D10:
	inc a			;5d10
L_5D11:
	ld c,a			;5d11
L_5D12:
	ld a,d			;5d12
L_5D13:
	and 0c0h		;5d13
L_5D15:
	rlca			;5d15
L_5D16:
	rlca			;5d16
L_5D17:
	di			;5d17
L_5D18:
	out (c),a		;5d18
L_5D1A:
	ld a,08eh		;5d1a
L_5D1C:
	out (c),a		;5d1c
L_5D1E:
	ld a,e			;5d1e
L_5D1F:
	out (c),a		;5d1f
L_5D21:
	ld a,d			;5d21
L_5D22:
	and 03fh		;5d22
L_5D24:
	or 040h		;5d24
L_5D26:
	out (c),a		;5d26
L_5D28:
	dec c			;5d28
L_5D29:
	pop de			;5d29
L_5D2A:
	outi		;5d2a
L_5D2C:
	dec de			;5d2c
L_5D2D:
	ld a,d			;5d2d
L_5D2E:
	or e			;5d2e
L_5D2F:
	jr nz,L_5D2A		;5d2f
L_5D31:
	ei			;5d31
L_5D32:
	ret			;5d32

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5d33..0x5db3  (128 bytes)
DATA_5D33:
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


L_5DB3:
	ld a,(0bc00h)		;5db3   ; 0xBC00 partida de verdad (1) o demo (0)
	and a			;5db6
	ret nz			;5db7
	inc a			;5db8
	ld (0bc05h),a		;5db9   ; 0xBC05 la demo esta en marcha
	ld a,(0bc04h)		;5dbc
	ld b,a			;5dbf
	inc a			;5dc0
	and 003h		;5dc1
	ld (0bc04h),a		;5dc3
	ld a,b			;5dc6
	ld hl,04407h		;5dc7
	add a,l			;5dca
	jr nc,L_5DCE		;5dcb
	inc h			;5dcd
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
L_5DF4:
	xor a			;5df4
L_5DF5:
	ld (0bd34h),a		;5df5   ; 0xBD34 fase especial
L_5DF8:
	ld a,(0bc10h)		;5df8   ; 0xBC10 fase (0-0x33)
L_5DFB:
	ld hl,04b98h		;5dfb
L_5DFE:
	add a,l			;5dfe
L_5DFF:
	jr nc,L_5E02		;5dff
	inc h			;5e01
L_5E02:
	ld l,a			;5e02
L_5E03:
	ld a,(hl)			;5e03
L_5E04:
	ld (0bc12h),a		;5e04
L_5E07:
	cp 0ffh		;5e07
L_5E09:
	jr nz,L_5E14		;5e09
L_5E0B:
	dec hl			;5e0b
L_5E0C:
	ld a,(hl)			;5e0c
L_5E0D:
	ld (0bc12h),a		;5e0d
L_5E10:
	inc a			;5e10
L_5E11:
	ld (0bd34h),a		;5e11   ; 0xBD34 fase especial
L_5E14:
	ld a,(0bd34h)		;5e14   ; 0xBD34 fase especial
L_5E17:
	and a			;5e17
L_5E18:
	ret nz			;5e18
L_5E19:
	ld (0bd35h),a		;5e19   ; 0xBD35 turno en la fase especial
L_5E1C:
	ret			;5e1c
L_5E1D:
	ld a,(0bd50h)		;5e1d   ; 0xBD50 botones del jugador que se mueve (A)
L_5E20:
	and a			;5e20
L_5E21:
	ret			;5e21
L_5E22:
	call borra_vram		;5e22   ; borra_vram: Las paginas 0 y 1 de la VRAM
	call 00044h		;5e25   ; BIOS ENASCR - Displays the screen
	ld hl,00148h		;5e28
	ld de,05f2bh		;5e2b
	call L_4FB4		;5e2e
	inc de			;5e31
	ld hl,00188h		;5e32
	call L_4FB4		;5e35
	xor a			;5e38
	ld (0bd50h),a		;5e39   ; 0xBD50 botones del jugador que se mueve (A)
L_5E3C:
	ld a,(0bd50h)		;5e3c   ; 0xBD50 botones del jugador que se mueve (A)
	and a			;5e3f
	jr z,L_5E3C		;5e40
	call 08213h		;5e42
	jr nc,L_5E86		;5e45
	call borra_vram		;5e47   ; borra_vram: Las paginas 0 y 1 de la VRAM
	ld hl,00148h		;5e4a
	ld de,05f53h		;5e4d
	call L_4FB4		;5e50
	ld hl,0018ah		;5e53
	ld de,05f5ch		;5e56
	call L_4FB4		;5e59
	ld hl,001cah		;5e5c
	ld de,05f69h		;5e5f
	call L_4FB4		;5e62
	xor a			;5e65
	ld (0bd50h),a		;5e66   ; 0xBD50 botones del jugador que se mueve (A)
	ld (0bd52h),a		;5e69   ; 0xBD52 botones del jugador que se mueve (B)
L_5E6C:
	ld a,(0bd50h)		;5e6c   ; 0xBD50 botones del jugador que se mueve (A)
	and a			;5e6f
	jr nz,L_5E81		;5e70
	ld a,(0bd52h)		;5e72   ; 0xBD52 botones del jugador que se mueve (B)
	and a			;5e75
	jr z,L_5E6C		;5e76
	xor a			;5e78
	ld (0bd52h),a		;5e79   ; 0xBD52 botones del jugador que se mueve (B)
	call L_5E86		;5e7c
	scf			;5e7f
	ret			;5e80
L_5E81:
	call borra_vram		;5e81   ; borra_vram: Las paginas 0 y 1 de la VRAM
	jr L_5E22		;5e84
L_5E86:
	call borra_vram		;5e86   ; borra_vram: Las paginas 0 y 1 de la VRAM
	ld hl,00148h		;5e89
	ld de,05f73h		;5e8c
	call L_4FB4		;5e8f
	inc de			;5e92
	ld hl,00188h		;5e93
	call L_4FB4		;5e96
	xor a			;5e99
	ld (0bd50h),a		;5e9a   ; 0xBD50 botones del jugador que se mueve (A)
L_5E9D:
	ld a,(0bd50h)		;5e9d   ; 0xBD50 botones del jugador que se mueve (A)
	and a			;5ea0
	jr z,L_5E9D		;5ea1
	call borra_vram		;5ea3   ; borra_vram: Las paginas 0 y 1 de la VRAM
	call 0824bh		;5ea6
	ret nc			;5ea9
	jr L_5E86		;5eaa
L_5EAC:
	ld hl,00148h		;5eac
	ld de,05f2bh		;5eaf
	call L_4FB4		;5eb2
	inc de			;5eb5
	ld hl,00188h		;5eb6
	call L_4FB4		;5eb9
	xor a			;5ebc
	ld (0bd50h),a		;5ebd   ; 0xBD50 botones del jugador que se mueve (A)
L_5EC0:
	ld a,(0bd50h)		;5ec0   ; 0xBD50 botones del jugador que se mueve (A)
	and a			;5ec3
	jr z,L_5EC0		;5ec4
	call 081b2h		;5ec6
	jr nc,L_5E86		;5ec9
	call borra_vram		;5ecb   ; borra_vram: Las paginas 0 y 1 de la VRAM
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
	ld (0bd50h),a		;5eea   ; 0xBD50 botones del jugador que se mueve (A)
	ld (0bd52h),a		;5eed   ; 0xBD52 botones del jugador que se mueve (B)
L_5EF0:
	ld a,(0bd50h)		;5ef0   ; 0xBD50 botones del jugador que se mueve (A)
	and a			;5ef3
	jr nz,L_5F05		;5ef4
	ld a,(0bd52h)		;5ef6   ; 0xBD52 botones del jugador que se mueve (B)
	and a			;5ef9
	jr z,L_5EF0		;5efa
	xor a			;5efc
	ld (0bd52h),a		;5efd   ; 0xBD52 botones del jugador que se mueve (B)
	call L_5E86		;5f00
	scf			;5f03
	ret			;5f04
L_5F05:
	call borra_vram		;5f05   ; borra_vram: Las paginas 0 y 1 de la VRAM
	jr L_5EAC		;5f08
L_5F0A:
	ld a,(0bc1dh)		;5f0a
	and a			;5f0d
	ret z			;5f0e
	call silencio		;5f0f   ; silencio: Calla todo
	ld a,001h		;5f12
	ld (0bc02h),a		;5f14
	call borra_vram		;5f17   ; borra_vram: Las paginas 0 y 1 de la VRAM
	call 00044h		;5f1a   ; BIOS ENASCR - Displays the screen
	call L_5EAC		;5f1d
	call L_71E7		;5f20
	xor a			;5f23
	ld (0bc1dh),a		;5f24
	call 00041h		;5f27   ; BIOS DISSCR - Inhibits the screen display
	ret			;5f2a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5f2b..0x6048  (285 bytes)
DATA_5F2B:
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


L_6048:
	ld a,(0bc0ah)		;6048
	and a			;604b
	ret z			;604c
	ld (0bc1fh),a		;604d
	call 00041h		;6050   ; BIOS DISSCR - Inhibits the screen display
	call silencio		;6053   ; silencio: Calla todo
	ld de,003d0h		;6056
	ld a,(0bc13h)		;6059   ; 0xBC13 segunda vuelta
	and a			;605c
	jr z,L_6062		;605d
	ld de,00440h		;605f
L_6062:
	call L_60BF		;6062
	ld a,005h		;6065
	call pide_musica		;6067   ; pide_musica: Musica A
L_606A:
	ld a,(0bdd2h)		;606a   ; 0xBDD2 musica pedida
	ld b,a			;606d
	ld a,(0bdd3h)		;606e   ; 0xBDD3 musica sonando
	or b			;6071
	jr nz,L_606A		;6072
	call 082a2h		;6074
	call L_50A9		;6077
	ret			;607a
L_607B:
	ld a,(0bc0ah)		;607b
L_607E:
	and a			;607e
L_607F:
	ret z			;607f
L_6080:
	ld (0bc1fh),a		;6080
L_6083:
	call 00041h		;6083   ; BIOS DISSCR - Inhibits the screen display
L_6086:
	call silencio		;6086   ; silencio: Calla todo
L_6089:
	ld de,00210h		;6089
L_608C:
	call L_60BF		;608c
L_608F:
	ld a,001h		;608f
L_6091:
	call L_60C8		;6091
L_6094:
	jr c,L_60BB		;6094
L_6096:
	ld de,00280h		;6096
L_6099:
	call L_60BF		;6099
L_609C:
	ld a,002h		;609c
L_609E:
	call L_60C8		;609e
L_60A1:
	jr c,L_60BB		;60a1
L_60A3:
	ld de,002f0h		;60a3
L_60A6:
	call L_60BF		;60a6
L_60A9:
	ld a,003h		;60a9
L_60AB:
	call L_60C8		;60ab
L_60AE:
	jr c,L_60BB		;60ae
L_60B0:
	ld de,00360h		;60b0
L_60B3:
	call L_60BF		;60b3
L_60B6:
	ld a,004h		;60b6
L_60B8:
	call L_60C8		;60b8
L_60BB:
	call 082a2h		;60bb
L_60BE:
	ret			;60be
L_60BF:
	call 0809fh		;60bf
L_60C2:
	call L_71E7		;60c2
L_60C5:
	jp 00044h		;60c5   ; BIOS ENASCR - Displays the screen
L_60C8:
	ld c,a			;60c8
L_60C9:
	ld b,002h		;60c9
L_60CB:
	ld a,c			;60cb
L_60CC:
	push bc			;60cc
L_60CD:
	call pide_musica		;60cd   ; pide_musica: Musica A
L_60D0:
	ld a,(0bdd2h)		;60d0   ; 0xBDD2 musica pedida
L_60D3:
	ld b,a			;60d3
L_60D4:
	ld a,(0bdd3h)		;60d4   ; 0xBDD3 musica sonando
L_60D7:
	or b			;60d7
L_60D8:
	jr z,L_60E9		;60d8
L_60DA:
	ld a,(0bd50h)		;60da   ; 0xBD50 botones del jugador que se mueve (A)
L_60DD:
	and a			;60dd
L_60DE:
	jr z,L_60D0		;60de
L_60E0:
	pop bc			;60e0
L_60E1:
	call 00041h		;60e1   ; BIOS DISSCR - Inhibits the screen display
L_60E4:
	call silencio		;60e4   ; silencio: Calla todo
L_60E7:
	scf			;60e7
L_60E8:
	ret			;60e8
L_60E9:
	pop bc			;60e9
L_60EA:
	djnz L_60CB		;60ea
L_60EC:
	call 00041h		;60ec   ; BIOS DISSCR - Inhibits the screen display
L_60EF:
	call silencio		;60ef   ; silencio: Calla todo
L_60F2:
	and a			;60f2
L_60F3:
	ret			;60f3
L_60F4:
	xor a			;60f4
L_60F5:
	ld (0f3eah),a		;60f5   ; 0xF3EA BAKCLR
L_60F8:
	ld (0f3dbh),a		;60f8
L_60FB:
	ld a,00fh		;60fb
L_60FD:
	ld (0f3e9h),a		;60fd   ; 0xF3E9 FORCLR
L_6100:
	ld (0f3ebh),a		;6100   ; 0xF3EB BDRCLR
L_6103:
	call 00062h		;6103   ; BIOS CHGCLR - Changes the screen colors
L_6106:
	xor a			;6106
L_6107:
	call pon_paleta		;6107   ; pon_paleta: Paleta A de la tabla de 0x4D6D
L_610A:
	ld a,(0ffe7h)		;610a   ; 0xFFE7 RG8SAV
L_610D:
	set 5,a		;610d
L_610F:
	ld (0ffe7h),a		;610f   ; 0xFFE7 RG8SAV
L_6112:
	ld b,a			;6112
L_6113:
	ld c,008h		;6113
L_6115:
	call 00047h		;6115   ; BIOS WRTVDP - Writes data in the VDP-register
L_6118:
	call 00041h		;6118   ; BIOS DISSCR - Inhibits the screen display
L_611B:
	ld hl,00000h		;611b
L_611E:
	ld bc,08000h		;611e
L_6121:
	xor a			;6121
L_6122:
	call 0016bh		;6122   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
L_6125:
	ld hl,08000h		;6125
L_6128:
	ld bc,08000h		;6128
L_612B:
	ld a,0ffh		;612b
L_612D:
	call 0016bh		;612d   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
L_6130:
	call 00041h		;6130   ; BIOS DISSCR - Inhibits the screen display
L_6133:
	ld a,01eh		;6133
L_6135:
	call pon_r6		;6135   ; pon_r6: R#6
L_6138:
	di			;6138
L_6139:
	ld a,0f7h		;6139
L_613B:
	out (c),a		;613b
L_613D:
	ld a,085h		;613d
L_613F:
	out (c),a		;613f
L_6141:
	ld a,001h		;6141
L_6143:
	out (c),a		;6143
L_6145:
	ld a,08bh		;6145
L_6147:
	out (c),a		;6147
L_6149:
	ld a,(00007h)		;6149
L_614C:
	inc a			;614c
L_614D:
	ld c,a			;614d
L_614E:
	ld a,(0f3e0h)		;614e   ; 0xF3E0 RG1SAV
L_6151:
	set 1,a		;6151
L_6153:
	ld (0f3e0h),a		;6153   ; 0xF3E0 RG1SAV
L_6156:
	out (c),a		;6156
L_6158:
	ld a,081h		;6158
L_615A:
	out (c),a		;615a
L_615C:
	xor a			;615c
L_615D:
	ld (0bc1fh),a		;615d
L_6160:
	ret			;6160

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6161..0x6200  (159 bytes)
DATA_6161:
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
L_6203:
	and a			;6203
L_6204:
	ret nz			;6204
L_6205:
	ld a,(0bd34h)		;6205   ; fase especial (salvo la 6): solo se mueve el jugador del turno (0xBD35 = +0x1F)
L_6208:
	and a			;6208
L_6209:
	jr z,L_6217		;6209
L_620B:
	cp 006h		;620b
L_620D:
	jr z,L_6217		;620d
L_620F:
	ld a,(0bd35h)		;620f   ; 0xBD35 turno en la fase especial
L_6212:
	ld b,(ix+01fh)		;6212
L_6215:
	cp b			;6215
L_6216:
	ret nz			;6216
L_6217:
	call tiros		;6217   ; 0x680E y 0x67BF antes de mover
L_621A:
	call encima_del_otro		;621a   ; encima_del_otro: En 2P
L_621D:
	ld a,(ix+01ah)		;621d   ; ocupado con una accion (+0x1A): sin palanca
L_6220:
	and a			;6220
L_6221:
	jp nz,postura_0		;6221   ; postura_0: Postura 0
L_6224:
	ld (ix+00fh),000h		;6224
L_6228:
	ld a,(0bd68h)		;6228   ; la palanca: 1 arriba, 2-4 derecha, 5 abajo, 6-8 izquierda
L_622B:
	and a			;622b
L_622C:
	jr z,sin_palanca		;622c
L_622E:
	cp 001h		;622e
L_6230:
	jr z,quieto		;6230
L_6232:
	cp 002h		;6232
L_6234:
	jr z,derecha		;6234
L_6236:
	cp 003h		;6236
L_6238:
	jr z,derecha		;6238
L_623A:
	cp 004h		;623a
L_623C:
	jr z,derecha		;623c
L_623E:
	cp 005h		;623e
L_6240:
	jr z,abajo		;6240
L_6242:
	cp 006h		;6242
L_6244:
	jp z,izquierda		;6244   ; izquierda: A la izquierda
L_6247:
	cp 007h		;6247
L_6249:
	jp z,izquierda		;6249   ; izquierda: A la izquierda
	cp 008h		;624c
	jp z,izquierda		;624e   ; izquierda: A la izquierda
sin_palanca:		; Sin palanca: si iba saltando a un lado (+8 = 1 o 2) sigue hacia alli [b02:8491]
	ld a,(ix+008h)		;6251
L_6254:
	and a			;6254
L_6255:
	jr z,quieto		;6255
L_6257:
	cp 001h		;6257
L_6259:
	jr z,derecha		;6259
L_625B:
	cp 002h		;625b
L_625D:
	jp z,izquierda		;625d   ; izquierda: A la izquierda
quieto:		; Quieto: cuenta atras de +0x1E y postura 0 [b02:84A0]
	ld a,(ix+01eh)		;6260
L_6263:
	and a			;6263
L_6264:
	jr z,L_6269		;6264
L_6266:
	dec (ix+01eh)		;6266
L_6269:
	ld (ix+00ch),000h		;6269
L_626D:
	jp postura_0		;626d   ; postura_0: Postura 0
abajo:		; Abajo: agacharse (+0x0F = 1, postura 9) si esta en el suelo [b02:84B0]
	ld a,(ix+008h)		;6270
L_6273:
	cp 001h		;6273
L_6275:
	jr z,derecha		;6275
L_6277:
	cp 002h		;6277
L_6279:
	jp z,izquierda		;6279   ; izquierda: A la izquierda
L_627C:
	ld a,(ix+009h)		;627c
L_627F:
	and a			;627f
L_6280:
	jp nz,postura_0		;6280   ; postura_0: Postura 0
L_6283:
	ld (ix+01eh),000h		;6283
L_6287:
	ld (ix+00fh),001h		;6287
L_628B:
	ld (ix+00ch),009h		;628b
L_628F:
	jp postura_0		;628f   ; postura_0: Postura 0
derecha:		; A la derecha: si no choca (0x6423) X + 1 [b02:84D2]
	ld a,(ix+008h)		;6292
L_6295:
	cp 001h		;6295
L_6297:
	jr z,L_629D		;6297
L_6299:
	ld (ix+008h),000h		;6299
L_629D:
	ld (ix+01eh),000h		;629d
L_62A1:
	ld (ix+00ch),000h		;62a1
L_62A5:
	ld (ix+00dh),000h		;62a5
L_62A9:
	call choca_derecha_casillas		;62a9   ; choca_derecha_casillas: Choca a la derecha? casillas
L_62AC:
	jp c,choca_derecha		;62ac   ; choca_derecha: Choca
L_62AF:
	inc (ix+00bh)		;62af
L_62B2:
	ld a,(ix+008h)		;62b2   ; la postura sale de la X (andando) o de los cuadros (en el aire)
L_62B5:
	and a			;62b5
L_62B6:
	jr nz,L_62CA		;62b6
L_62B8:
	ld a,(ix+009h)		;62b8
L_62BB:
	and a			;62bb
L_62BC:
	jr z,L_62C4		;62bc
	ld a,(ix+00bh)		;62be
	jp postura_x_aire		;62c1   ; postura_x_aire: En el aire
L_62C4:
	ld a,(ix+00bh)		;62c4
L_62C7:
	jp postura_x		;62c7   ; postura_x: Andando
L_62CA:
	ld a,(ix+00dh)		;62ca
L_62CD:
	jp L_6301		;62cd
choca_derecha:		; Choca: se queda [b02:8510]
	ld (ix+008h),000h		;62d0
L_62D4:
	jp postura_cuadros		;62d4   ; postura_cuadros: Postura de los cuadros
izquierda:		; A la izquierda: si no choca (0x64D1) X - 1, mirando a la izquierda (+0x0D = 1) [b02:8517]
	ld a,(ix+008h)		;62d7
L_62DA:
	cp 002h		;62da
L_62DC:
	jr z,L_62E2		;62dc
L_62DE:
	ld (ix+008h),000h		;62de
L_62E2:
	ld (ix+01eh),000h		;62e2
L_62E6:
	ld (ix+00ch),000h		;62e6
L_62EA:
	ld (ix+00dh),001h		;62ea
L_62EE:
	call choca_izquierda_casillas		;62ee   ; choca_izquierda_casillas: Choca a la izquierda? casillas
L_62F1:
	jp c,L_62F9		;62f1
L_62F4:
	dec (ix+00bh)		;62f4
L_62F7:
	jr L_62B2		;62f7
L_62F9:
	ld (ix+008h),000h		;62f9
L_62FD:
	jp postura_cuadros		;62fd   ; postura_cuadros: Postura de los cuadros
postura_0:		; Postura 0 [b02:8540]
	xor a			;6300
L_6301:
	ld (ix+00eh),a		;6301
L_6304:
	jp postura_final		;6304   ; postura_final: Postura = base
postura_cuadros:		; Postura de los cuadros: (0xBD92 & 0x0C) / 4 [b02:8547]
	ld a,(0bd92h)		;6307   ; 0xBD92 contador de cuadros 2
L_630A:
	and 00ch		;630a
L_630C:
	jr L_6315		;630c
postura_x_aire:		; En el aire: (X & 0x0C) / 4 [b02:854E]
	and 00ch		;630e
	jr L_6315		;6310
postura_x:		; Andando: (X & 0x18) / 8 [b02:8552]
	and 018h		;6312
L_6314:
	rrca			;6314
L_6315:
	rrca			;6315
L_6316:
	rrca			;6316
postura_final:		; Postura = base (+0x0C) + paso; quieto mucho (+0x1E), la 4 [b02:8557]
	ld b,a			;6317
L_6318:
	ld a,(ix+01eh)		;6318
L_631B:
	and a			;631b
L_631C:
	jr z,L_6322		;631c
L_631E:
	ld a,004h		;631e
L_6320:
	jr L_6326		;6320
L_6322:
	ld a,(ix+00ch)		;6322
L_6325:
	add a,b			;6325
L_6326:
	ld (ix+00eh),a		;6326
L_6329:
	call salto		;6329   ; los cuatro pasos del cuadro: 0x655A, 0x668B, 0x66CE, 0x66CC
L_632C:
	call L_668B		;632c
L_632F:
	call lanza		;632f   ; lanza: El boton A
L_6332:
	call L_66CC		;6332
L_6335:
	ld hl,06378h		;6335   ; los dibujos: 0x6378 mirando a la derecha, 0x6384 a la izquierda
L_6338:
	ld a,(ix+00dh)		;6338
L_633B:
	and a			;633b
L_633C:
	jr z,L_6341		;633c
L_633E:
	ld hl,06384h		;633e
L_6341:
	ld a,(ix+00eh)		;6341
L_6344:
	add a,l			;6344
L_6345:
	jr nc,L_6348		;6345
	inc h			;6347
L_6348:
	ld l,a			;6348
L_6349:
	ld a,(hl)			;6349
L_634A:
	ld (ix+002h),a		;634a   ; dibujo de arriba y el de abajo (+4)
L_634D:
	add a,004h		;634d
L_634F:
	ld (ix+012h),a		;634f
L_6352:
	ld hl,06390h		;6352   ; 0x6390: el dibujo del arma y la altura de cada postura
L_6355:
	ld a,(ix+00eh)		;6355
L_6358:
	add a,a			;6358
L_6359:
	add a,l			;6359
L_635A:
	jr nc,L_635D		;635a
	inc h			;635c
L_635D:
	ld l,a			;635d
L_635E:
	ld a,(hl)			;635e
L_635F:
	ld (ix+014h),a		;635f
L_6362:
	inc hl			;6362
L_6363:
	ld b,(hl)			;6363
L_6364:
	ld a,(ix+00ah)		;6364   ; Y del sprite = Y de los pies - la altura
L_6367:
	sub b			;6367
L_6368:
	ld (ix+000h),a		;6368
L_636B:
	ld (ix+010h),a		;636b
L_636E:
	ld a,(ix+00bh)		;636e   ; X de los dos sprites
L_6371:
	ld (ix+001h),a		;6371
L_6374:
	ld (ix+011h),a		;6374
L_6377:
	ret			;6377

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6378..0x63ac  (52 bytes)
DATA_6378:
	defb 010h,018h,010h,018h,038h,028h,028h,030h,038h,038h,038h,030h,000h,008h,000h,008h	; 6378  ....8((08880....
	defb 038h,020h,020h,030h,038h,038h,038h,030h,0f4h,010h,0f4h,010h,0f4h,010h,0f4h,010h	; 6388  8  08880........
	defb 0f4h,010h,0f4h,010h,0f4h,010h,0f4h,010h,0f4h,010h,0f4h,010h,0f4h,010h,0f4h,010h	; 6398  ................
	defb 0f4h,010h,0f4h,010h	; 63a8

; ======================================================================
; CODIGO 0x63ac..0x651a  (366 bytes)
; ======================================================================


sube_un_punto:		; Sube el jugador un punto (salto): si choca arriba (0x6408) no; cerca de arriba, sube la pantalla [b02:85EC]
	call choca_arriba		;63ac   ; choca_arriba: Choca arriba? las casillas encima de la cabeza
L_63AF:
	ret c			;63af
L_63B0:
	ld a,(ix+00ah)		;63b0   ; por debajo de la Y 0x6F o arriba del todo del tablero (0xBC4F): el jugador sube, no la pantalla
L_63B3:
	cp 06fh		;63b3
L_63B5:
	jr nc,sube_jugador		;63b5
L_63B7:
	ld a,(0bc4fh)		;63b7   ; 0xBC4F fila de arriba del todo del tablero
L_63BA:
	ld b,a			;63ba
L_63BB:
	ld a,(0bc7bh)		;63bb   ; 0xBC7B scroll: fila de casillas de arriba
L_63BE:
	cp b			;63be
L_63BF:
	jr z,sube_jugador		;63bf
L_63C1:
	ld a,(0bc09h)		;63c1   ; en 2P la pantalla solo sube si este jugador es el de mas arriba; el otro baja con ella
L_63C4:
	and a			;63c4
L_63C5:
	jr z,sube_pantalla_por_jugador		;63c5
	ld a,(ix+01fh)		;63c7
	ld c,a			;63ca
	and a			;63cb
	jr z,L_63D4		;63cc
	ld iy,0dc00h		;63ce   ; 0xDC00 objetos-sprite (32 x 16 bytes)
	jr L_63D8		;63d2
L_63D4:
	ld iy,0dc20h		;63d4   ; 0xDC20 jugador 2
L_63D8:
	ld a,(ix+00ah)		;63d8
	ld b,(iy+00ah)		;63db
	sub b			;63de
	jr z,L_63E5		;63df
	jr nc,L_63F0		;63e1
	jr sube_jugador		;63e3
L_63E5:
	ld a,c			;63e5
	and a			;63e6
	jr z,L_63F0		;63e7
	ld a,(iy+006h)		;63e9
	and a			;63ec
	ret nz			;63ed
	jr sube_jugador		;63ee
L_63F0:
	inc (iy+00ah)		;63f0
sube_pantalla_por_jugador:		; La pantalla sube una linea (0x4C1A) con 0xBC41 = 0 [b02:8633]
	ld a,000h		;63f3
L_63F5:
	ld (0bc41h),a		;63f5   ; 0xBC41 la pantalla ha subido (0) o bajado (1)
L_63F8:
	call sube_pantalla		;63f8   ; sube_pantalla: Sube todo una linea
L_63FB:
	xor a			;63fb
L_63FC:
	ret			;63fc
sube_jugador:		; El jugador sube un punto (no por encima de la Y 0x20) [b02:863D]
	ld a,(ix+00ah)		;63fd
L_6400:
	cp 020h		;6400
L_6402:
	ret c			;6402
L_6403:
	dec (ix+00ah)		;6403
L_6406:
	xor a			;6406
L_6407:
	ret			;6407
choca_arriba:		; Choca arriba? las casillas encima de la cabeza (Y + altura - 1, X + 3 y X + 12); Cy si es pared [b02:8648]
	ld b,(ix+014h)		;6408
L_640B:
	dec b			;640b
L_640C:
	ld c,003h		;640c
L_640E:
	call casilla_en		;640e   ; casilla_en: Casilla del mapa en
L_6411:
	ld (ix+015h),a		;6411
L_6414:
	ld b,(ix+014h)		;6414
L_6417:
	dec b			;6417
L_6418:
	ld c,00ch		;6418
L_641A:
	call casilla_en		;641a   ; casilla_en: Casilla del mapa en
L_641D:
	ld (ix+016h),a		;641d
L_6420:
	jp pared_en_15_16		;6420   ; pared_en_15_16: Cy si +0x15 o +0x16 son casillas de pared
choca_derecha_casillas:		; Choca a la derecha? casillas (Y, X + 13) y (Y + altura, X + 13); Cy si es pared [b02:8663]
	ld bc,0000dh		;6423
L_6426:
	call casilla_en		;6426   ; casilla_en: Casilla del mapa en
L_6429:
	ld (ix+016h),a		;6429
L_642C:
	cp 050h		;642c
L_642E:
	jp nc,L_64F9		;642e
L_6431:
	ld b,(ix+014h)		;6431
L_6434:
	ld c,00dh		;6434
L_6436:
	call casilla_en		;6436   ; casilla_en: Casilla del mapa en
L_6439:
	ld (ix+015h),a		;6439
L_643C:
	jp pared_en_15_16		;643c   ; pared_en_15_16: Cy si +0x15 o +0x16 son casillas de pared
baja_un_punto:		; Baja el jugador un punto (caida): si hay suelo (0x64B6), deja de caer [b02:867F]
	call hay_suelo		;643f   ; hay_suelo: Hay suelo? las casillas bajo los pies
L_6442:
	jr nc,L_6449		;6442
L_6444:
	ld (ix+008h),000h		;6444
L_6448:
	ret			;6448
L_6449:
	ld a,(ix+00ah)		;6449   ; cerca de abajo (Y 0x9F) y con tablero por debajo, baja la pantalla
L_644C:
	cp 09fh		;644c
L_644E:
	jr c,baja_jugador		;644e
L_6450:
	ld a,(0bc7bh)		;6450   ; 0xBC7B scroll: fila de casillas de arriba
L_6453:
	and a			;6453
L_6454:
	jr z,abajo_del_todo		;6454
baja_pantalla_por_jugador:		; En 2P solo si es el de mas abajo; el otro sube con ella [b02:8696]
	ld a,(0bc09h)		;6456   ; 0xBC09 modo: 0 = 1P, 1 = 2P
L_6459:
	and a			;6459
L_645A:
	jr z,L_6486		;645a
	ld a,(ix+01fh)		;645c
	ld c,a			;645f
	and a			;6460
	jr z,L_6469		;6461
	ld iy,0dc00h		;6463   ; 0xDC00 objetos-sprite (32 x 16 bytes)
	jr L_646D		;6467
L_6469:
	ld iy,0dc20h		;6469   ; 0xDC20 jugador 2
L_646D:
	ld a,(ix+00ah)		;646d
	ld b,(iy+00ah)		;6470
	cp b			;6473
	jr c,L_6483		;6474
	jr z,L_647A		;6476
	jr baja_jugador		;6478
L_647A:
	ld a,c			;647a
	and a			;647b
	jr z,L_6483		;647c
	ld a,(iy+009h)		;647e
	and a			;6481
	ret nz			;6482
L_6483:
	dec (iy+00ah)		;6483
L_6486:
	ld a,001h		;6486   ; la pantalla baja una linea (0x4C94) con 0xBC41 = 1
L_6488:
	ld (0bc41h),a		;6488   ; 0xBC41 la pantalla ha subido (0) o bajado (1)
L_648B:
	call baja_pantalla		;648b   ; baja_pantalla: Lo contrario
L_648E:
	xor a			;648e
L_648F:
	ret			;648f
abajo_del_todo:		; Abajo del todo del tablero: baja el jugador [b02:86D0]
	ld a,(0bc43h)		;6490   ; 0xBC43 lineas de scroll dentro de la casilla
L_6493:
	and a			;6493
L_6494:
	jr nz,baja_pantalla_por_jugador		;6494
L_6496:
	ld a,(ix+00ah)		;6496
baja_jugador:		; El jugador baja un punto hasta la Y 0xDF; en 2P, pasada la 0xD8 se cae fuera (0xBD6B) [b02:86D9]
	cp 0dfh		;6499
L_649B:
	jr nc,L_64B4		;649b
L_649D:
	inc (ix+00ah)		;649d
L_64A0:
	ld a,(0bc09h)		;64a0   ; 0xBC09 modo: 0 = 1P, 1 = 2P
L_64A3:
	and a			;64a3
L_64A4:
	jr z,L_64B2		;64a4
	ld a,(ix+00ah)		;64a6
	cp 0d8h		;64a9
	jr c,L_64B2		;64ab
	ld a,001h		;64ad
	ld (0bd6bh),a		;64af   ; 0xBD6B vida perdida o tiempo acabado
L_64B2:
	xor a			;64b2
L_64B3:
	ret			;64b3
L_64B4:
	scf			;64b4
	ret			;64b5
hay_suelo:		; Hay suelo? las casillas bajo los pies (Y + 1, X + 3 y X + 12); Cy si es pared [b02:86F6]
	ld a,(ix+00ah)		;64b6
L_64B9:
	and 00fh		;64b9
L_64BB:
	cp 00fh		;64bb
L_64BD:
	ld bc,00103h		;64bd
L_64C0:
	call casilla_en		;64c0   ; casilla_en: Casilla del mapa en
L_64C3:
	ld (ix+015h),a		;64c3
L_64C6:
	ld bc,0010ch		;64c6
L_64C9:
	call casilla_en		;64c9   ; casilla_en: Casilla del mapa en
L_64CC:
	ld (ix+016h),a		;64cc
L_64CF:
	jr pared_en_15_16		;64cf
choca_izquierda_casillas:		; Choca a la izquierda? casillas (Y, X + 2) y (Y + altura, X + 2) [b02:8711]
	ld bc,00002h		;64d1
L_64D4:
	call casilla_en		;64d4   ; casilla_en: Casilla del mapa en
L_64D7:
	ld (ix+016h),a		;64d7
L_64DA:
	cp 050h		;64da
L_64DC:
	jr nc,L_64F9		;64dc
L_64DE:
	ld b,(ix+014h)		;64de
L_64E1:
	ld c,002h		;64e1
L_64E3:
	call casilla_en		;64e3   ; casilla_en: Casilla del mapa en
L_64E6:
	ld (ix+015h),a		;64e6
pared_en_15_16:		; Cy si +0x15 o +0x16 son casillas de pared (>= 0x50) [b02:8729]
	ld a,(ix+015h)		;64e9
L_64EC:
	cp 050h		;64ec
L_64EE:
	jr nc,L_64F9		;64ee
L_64F0:
	ld a,(ix+016h)		;64f0
L_64F3:
	cp 050h		;64f3
L_64F5:
	jr nc,L_64F9		;64f5
L_64F7:
	xor a			;64f7
L_64F8:
	ret			;64f8
L_64F9:
	scf			;64f9
L_64FA:
	ret			;64fa
mapa_de_pantalla:		; HL = la fila del mapa (0xC800 hacia atras) que esta arriba de la pantalla; E = lineas de scroll dentro de la casilla [b02:873B]
	push bc			;64fb
L_64FC:
	ld de,(0bc79h)		;64fc   ; las lineas de scroll x 4 y la parte de fila: 32 casillas por fila
L_6500:
	ld b,002h		;6500
L_6502:
	ld a,e			;6502
L_6503:
	rlca			;6503   ; x 4 con el acarreo en D
L_6504:
	rl d		;6504
L_6506:
	djnz L_6503		;6506
L_6508:
	and 0e0h		;6508   ; la parte de fila: x 32
L_650A:
	ld e,a			;650a
L_650B:
	ld hl,0c800h		;650b   ; 0xC800 - eso: la fila de arriba en el mapa
L_650E:
	sbc hl,de		;650e
L_6510:
	ld a,(0bc78h)		;6510   ; 0xBC78 R#23: scroll vertical
L_6513:
	neg		;6513   ; las lineas de scroll dentro de la casilla (0-7)
L_6515:
	and 007h		;6515
L_6517:
	ld e,a			;6517
L_6518:
	pop bc			;6518
L_6519:
	ret			;6519

; ----------------------------------------------------------------------
; DATOS sin identificar  0x651a..0x651b  (1 bytes)
DATA_651A:
	defb 0c9h	; 651a

; ======================================================================
; CODIGO 0x651b..0x665b  (320 bytes)
; ======================================================================


casilla_en:		; Casilla del mapa en (Y + B, X + C) del jugador IX: A = la casilla, HL su sitio [b02:875B]
	call mapa_de_pantalla		;651b   ; mapa_de_pantalla: HL = la fila del mapa
L_651E:
	ld a,(ix+00ah)		;651e
L_6521:
	add a,b			;6521
L_6522:
	sub e			;6522
L_6523:
	ld b,a			;6523
L_6524:
	ld a,(ix+00bh)		;6524
L_6527:
	add a,c			;6527
L_6528:
	ld c,a			;6528
L_6529:
	ld a,b			;6529   ; menos las 16 lineas del marcador
L_652A:
	sub 010h		;652a
L_652C:
	ld b,a			;652c
L_652D:
	ld a,b			;652d
L_652E:
	srl a		;652e   ; fila = Y / 8 (x 32 en DE)
L_6530:
	srl a		;6530
L_6532:
	srl a		;6532
L_6534:
	and a			;6534
L_6535:
	jr z,L_6544		;6535
L_6537:
	ld d,000h		;6537
L_6539:
	ld b,005h		;6539
L_653B:
	rlca			;653b   ; fila x 32 en DE
L_653C:
	rl d		;653c
L_653E:
	djnz L_653B		;653e
L_6540:
	and 0e0h		;6540
L_6542:
	ld e,a			;6542
L_6543:
	add hl,de			;6543   ; HL + fila
L_6544:
	ld a,c			;6544   ; columna = X / 8
L_6545:
	srl a		;6545
L_6547:
	srl a		;6547
L_6549:
	srl a		;6549
L_654B:
	add a,l			;654b
L_654C:
	jr nc,L_654F		;654c
	inc h			;654e
L_654F:
	ld l,a			;654f
L_6550:
	ld a,h			;6550   ; fuera del mapa (por debajo de 0xC000): casilla 0
L_6551:
	cp 0c0h		;6551
L_6553:
	jr nc,lee_casilla		;6553
	ld a,000h		;6555
	ret			;6557
lee_casilla:		; A = la casilla de HL [b02:8798]
	ld a,(hl)			;6558
L_6559:
	ret			;6559
salto:		; El boton B: saltar. Sube segun la curva de b02:8890; luego cae, o se agarra a lo de encima [b02:879A]
	ld a,(ix+006h)		;655a
L_655D:
	and a			;655d
L_655E:
	jr nz,L_65A2		;655e
L_6560:
	ld a,(0bd52h)		;6560   ; 0xBD52: boton B pulsado en este cuadro
L_6563:
	and a			;6563
L_6564:
	ret z			;6564
L_6565:
	xor a			;6565
L_6566:
	ld (0bd52h),a		;6566   ; 0xBD52 botones del jugador que se mueve (B)
L_6569:
	ld a,(0bd68h)		;6569   ; abajo + B: 0xBD62 = 5, la pausa (como STOP)
L_656C:
	cp 005h		;656c
L_656E:
	jr nz,L_6575		;656e
L_6570:
	ld a,005h		;6570
L_6572:
	ld (0bd62h),a		;6572   ; 0xBD62 STOP, la pausa (pulsado ahora)
L_6575:
	ld a,(ix+009h)		;6575   ; en el aire o agachado, no
L_6578:
	and a			;6578
L_6579:
	ret nz			;6579
L_657A:
	ld a,(ix+00fh)		;657a
L_657D:
	and a			;657d
L_657E:
	ret nz			;657e
L_657F:
	inc (ix+006h)		;657f   ; a saltar: sonido 2
L_6582:
	ld a,002h		;6582
L_6584:
	call pide_sonido		;6584   ; pide_sonido: Efecto A
L_6587:
	ld (ix+01bh),001h		;6587
L_658B:
	ld a,(0bd68h)		;658b   ; con la palanca a un lado salta hacia alli (+8 = 1 derecha, 2 izquierda)
L_658E:
	cp 002h		;658e
L_6590:
	jr c,L_65A2		;6590
L_6592:
	cp 005h		;6592
L_6594:
	jr c,L_659E		;6594
L_6596:
	jr z,L_65A2		;6596
L_6598:
	ld (ix+008h),002h		;6598
L_659C:
	jr L_65A2		;659c
L_659E:
	ld (ix+008h),001h		;659e
L_65A2:
	ld hl,0665bh		;65a2
L_65A5:
	ld a,(ix+006h)		;65a5
L_65A8:
	cp 001h		;65a8
L_65AA:
	jp nz,salto_baja		;65aa   ; salto_baja: Bajando
L_65AD:
	ld a,(ix+007h)		;65ad
L_65B0:
	cp 01eh		;65b0
L_65B2:
	jr nc,L_65E6		;65b2
L_65B4:
	cp 010h		;65b4
L_65B6:
	jr c,L_65CB		;65b6
L_65B8:
	ld b,a			;65b8
L_65B9:
	ld a,(ix+01fh)		;65b9
L_65BC:
	and a			;65bc
L_65BD:
	jr nz,L_65C4		;65bd
L_65BF:
	ld a,(0bd53h)		;65bf   ; 0xBD53 J1 boton B (cuadro anterior)
L_65C2:
	jr L_65C7		;65c2
L_65C4:
	ld a,(0bd57h)		;65c4   ; 0xBD57 J2 boton B (cuadro anterior)
L_65C7:
	and a			;65c7
L_65C8:
	jr z,L_65E6		;65c8
L_65CA:
	ld a,b			;65ca
L_65CB:
	inc (ix+007h)		;65cb
L_65CE:
	add a,l			;65ce
L_65CF:
	jr nc,L_65D2		;65cf
	inc h			;65d1
L_65D2:
	ld l,a			;65d2
L_65D3:
	ld a,(hl)			;65d3
L_65D4:
	and a			;65d4
L_65D5:
	jp z,postura_aire		;65d5   ; postura_aire: Postura del salto
L_65D8:
	ld b,a			;65d8
salto_sube:		; Sube punto a punto (0x63AC) hasta chocar [b02:880E]
	push bc			;65d9
L_65DA:
	call sube_un_punto		;65da   ; sube_un_punto: Sube el jugador un punto
L_65DD:
	jr c,L_65E5		;65dd
L_65DF:
	pop bc			;65df
L_65E0:
	djnz salto_sube		;65e0
L_65E2:
	jp postura_aire		;65e2   ; postura_aire: Postura del salto
L_65E5:
	pop bc			;65e5
L_65E6:
	inc (ix+006h)		;65e6
L_65E9:
	ret			;65e9
salto_baja:		; Bajando: la misma curva al reves (0x643F), hasta tocar suelo [b02:881F]
	ld a,(ix+01ch)		;65ea
L_65ED:
	and a			;65ed
L_65EE:
	jp nz,L_6622		;65ee
L_65F1:
	ld a,(ix+01dh)		;65f1
L_65F4:
	cp 001h		;65f4
L_65F6:
	jp z,aterriza		;65f6   ; aterriza: Fin del salto
L_65F9:
	ld a,(ix+007h)		;65f9
L_65FC:
	and a			;65fc
L_65FD:
	jr z,cae		;65fd
L_65FF:
	dec (ix+007h)		;65ff
L_6602:
	ld a,(ix+007h)		;6602
L_6605:
	add a,l			;6605
L_6606:
	jr nc,L_6609		;6606
	inc h			;6608
L_6609:
	ld l,a			;6609
L_660A:
	ld a,(hl)			;660a
L_660B:
	and a			;660b
L_660C:
	jp z,postura_aire		;660c   ; postura_aire: Postura del salto
L_660F:
	ld b,a			;660f
L_6610:
	push bc			;6610
L_6611:
	call baja_un_punto		;6611   ; baja_un_punto: Baja el jugador un punto
L_6614:
	jr c,L_661C		;6614
L_6616:
	pop bc			;6616
L_6617:
	djnz L_6610		;6617
L_6619:
	jp postura_aire		;6619   ; postura_aire: Postura del salto
L_661C:
	pop bc			;661c
cae:		; Sigue cayendo un punto; al llegar al suelo, mira si cae sobre un objeto que se puede pisar [b02:8852]
	call baja_un_punto		;661d   ; baja_un_punto: Baja el jugador un punto
L_6620:
	jr c,L_6642		;6620
L_6622:
	ld iy,0dc40h		;6622   ; 0xDC40 objetos del tablero
L_6626:
	ld b,006h		;6626
L_6628:
	ld a,(iy+00eh)		;6628
L_662B:
	and a			;662b
L_662C:
	jr nz,pisa_objeto		;662c
L_662E:
	ld de,00010h		;662e
L_6631:
	add iy,de		;6631
L_6633:
	djnz L_6628		;6633
L_6635:
	ret			;6635
pisa_objeto:		; Lo pisa (+0x0D del objeto = 1) [b02:886B]
	ld (iy+00dh),001h		;6636
aterriza:		; Fin del salto: 16 cuadros quieto [b02:886F]
	ld (ix+01eh),010h		;663a
L_663E:
	ld (ix+008h),000h		;663e
L_6642:
	xor a			;6642
L_6643:
	ld (ix+006h),a		;6643
L_6646:
	ld (ix+007h),a		;6646
L_6649:
	ld (0bd52h),a		;6649   ; 0xBD52 botones del jugador que se mueve (B)
postura_aire:		; Postura del salto: (0xBD92 & 0x18) / 8 [b02:8881]
	ld a,(0bd92h)		;664c   ; 0xBD92 contador de cuadros 2
L_664F:
	and 018h		;664f
L_6651:
	srl a		;6651
L_6653:
	srl a		;6653
L_6655:
	srl a		;6655
L_6657:
	ld (ix+00eh),a		;6657
L_665A:
	ret			;665a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x665b..0x668b  (48 bytes)
DATA_665B:
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 665b  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 666b  ................
	defb 000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 667b  ................

; ======================================================================
; CODIGO 0x668b..0x66aa  (31 bytes)
; ======================================================================


L_668B:
	ld a,(ix+01ch)		;668b
L_668E:
	and a			;668e
L_668F:
	ret nz			;668f
L_6690:
	ld a,(ix+006h)		;6690
L_6693:
	and a			;6693
L_6694:
	ret nz			;6694
L_6695:
	ld a,(ix+01dh)		;6695
L_6698:
	cp 001h		;6698
L_669A:
	ret z			;669a
L_669B:
	call baja_un_punto		;669b   ; baja_un_punto: Baja el jugador un punto
L_669E:
	jr nc,L_66A5		;669e
L_66A0:
	ld (ix+009h),000h		;66a0
L_66A4:
	ret			;66a4
L_66A5:
	ld (ix+009h),001h		;66a5
L_66A9:
	ret			;66a9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x66aa..0x66cc  (34 bytes)
DATA_66AA:
	defb 0cdh,03fh,064h,0d8h,0ddh,036h,009h,001h,03ah,092h,0bdh,0e6h,00ch,0cbh,03fh,0cbh	; 66aa  .?d..6..:.....?.
	defb 03fh,0ddh,077h,00eh,0c9h,0ddh,036h,009h,000h,0ddh,036h,008h,000h,0ddh,036h,01eh	; 66ba  ?.w...6...6...6.
	defb 008h,0c9h	; 66ca

; ======================================================================
; CODIGO 0x66cc..0x66cd  (1 bytes)
; ======================================================================


L_66CC:
	ret			;66cc

; ----------------------------------------------------------------------
; DATOS sin identificar  0x66cd..0x66ce  (1 bytes)
DATA_66CD:
	defb 0c9h	; 66cd

; ======================================================================
; CODIGO 0x66ce..0x6a89  (955 bytes)
; ======================================================================


lanza:		; El boton A: lanzar el objeto que lleva en la mano en la direccion de la palanca [b02:8903]
	ld a,(ix+01ah)		;66ce
L_66D1:
	and a			;66d1
L_66D2:
	jp nz,lanza_pose		;66d2   ; lanza_pose: Mantiene la postura de lanzar hasta que pasan los 8 cuadros
L_66D5:
	ld a,(0bd50h)		;66d5   ; 0xBD50: boton A en este cuadro
L_66D8:
	and a			;66d8
L_66D9:
	ret z			;66d9
L_66DA:
	xor a			;66da
L_66DB:
	ld (0bd50h),a		;66db   ; 0xBD50 botones del jugador que se mueve (A)
L_66DE:
	ld a,(ix+01fh)		;66de   ; sus tiros: 0xDC40 (jugador 1) o 0xDC70 (jugador 2), 2 a la vez (3 con traje)
L_66E1:
	and a			;66e1
L_66E2:
	jr z,L_66EA		;66e2
	ld iy,0dc70h		;66e4
	jr L_66EE		;66e8
L_66EA:
	ld iy,0dc40h		;66ea   ; 0xDC40 objetos del tablero
L_66EE:
	ld a,(ix+019h)		;66ee
L_66F1:
	and a			;66f1
L_66F2:
	jr z,L_66FC		;66f2
L_66F4:
	ld b,a			;66f4
L_66F5:
	ld de,00010h		;66f5
L_66F8:
	add iy,de		;66f8
L_66FA:
	djnz L_66F8		;66fa
L_66FC:
	inc (ix+019h)		;66fc
L_66FF:
	ld b,002h		;66ff
L_6701:
	ld a,(0bc25h)		;6701   ; 0xBC25 traje de los jugadores (0-2)
L_6704:
	and a			;6704
L_6705:
	ld a,(ix+019h)		;6705
L_6708:
	jr z,L_670B		;6708
	inc b			;670a
L_670B:
	cp b			;670b
L_670C:
	jr c,L_6712		;670c
L_670E:
	ld (ix+019h),000h		;670e
L_6712:
	ld a,(iy+004h)		;6712   ; ese hueco aun vuela (tipo 0x15 o 0x16): no
L_6715:
	cp 016h		;6715
L_6717:
	ret z			;6717
L_6718:
	cp 015h		;6718
L_671A:
	ret z			;671a
L_671B:
	call tiro_nuevo		;671b   ; tiro_nuevo: El tiro
L_671E:
	ret			;671e
tiro_nuevo:		; El tiro: tipo 0x10 + el objeto en la mano (0xBD98 o 0xBD9A); cada uso gasta uno y al acabar vuelve al 0 [b02:8954]
	ld a,(ix+01fh)		;671f
L_6722:
	and a			;6722
L_6723:
	jr nz,L_6737		;6723
L_6725:
	ld a,(0bd98h)		;6725   ; 0xBD98 J1: objeto en la mano
L_6728:
	ld b,a			;6728
L_6729:
	ld a,(0bd99h)		;6729   ; 0xBD99 J1: usos que le quedan
L_672C:
	dec a			;672c
L_672D:
	ld (0bd99h),a		;672d   ; 0xBD99 J1: usos que le quedan
L_6730:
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
L_6748:
	add a,010h		;6748
L_674A:
	ld (iy+004h),a		;674a
L_674D:
	ld (iy+005h),000h		;674d
L_6751:
	ld (iy+00dh),000h		;6751
L_6755:
	ld a,(0bd68h)		;6755   ; la direccion: la palanca (arriba 2, derecha 1, abajo 3, izquierda 0) o hacia donde mira
L_6758:
	and a			;6758
L_6759:
	jr nz,L_6769		;6759
L_675B:
	ld a,(ix+00dh)		;675b
L_675E:
	and a			;675e
L_675F:
	jr nz,L_6765		;675f
L_6761:
	ld b,001h		;6761
L_6763:
	jr L_677E		;6763
L_6765:
	ld b,000h		;6765
L_6767:
	jr L_677E		;6767
L_6769:
	ld a,(0bd68h)		;6769   ; 0xBD68 palanca del jugador 1
L_676C:
	ld b,002h		;676c
L_676E:
	cp 001h		;676e
L_6770:
	jr z,L_677E		;6770
L_6772:
	ld b,001h		;6772
L_6774:
	cp 005h		;6774
L_6776:
	jr c,L_677E		;6776
L_6778:
	ld b,003h		;6778
L_677A:
	jr z,L_677E		;677a
L_677C:
	ld b,000h		;677c
L_677E:
	ld (iy+007h),b		;677e
L_6781:
	ld a,005h		;6781   ; la postura de lanzar: 5 + direccion
L_6783:
	add a,b			;6783
L_6784:
	ld (ix+017h),a		;6784
L_6787:
	ld (iy+005h),000h		;6787
L_678B:
	ld a,(ix+00ah)		;678b   ; sale de la cabeza (Y - 15) y su X
L_678E:
	sub 00fh		;678e
L_6790:
	ld (iy+00ah),a		;6790
L_6793:
	ld a,(ix+00bh)		;6793
L_6796:
	ld (iy+00bh),a		;6796
L_6799:
	ld a,004h		;6799   ; sonido 4; ocupado 8 cuadros
L_679B:
	call pide_sonido		;679b   ; pide_sonido: Efecto A
L_679E:
	ld (ix+01ah),001h		;679e
L_67A2:
	ld (ix+01bh),008h		;67a2
lanza_pose:		; Mantiene la postura de lanzar hasta que pasan los 8 cuadros [b02:89DB]
	dec (ix+01bh)		;67a6
L_67A9:
	jr z,L_67B2		;67a9
L_67AB:
	ld a,(ix+017h)		;67ab
L_67AE:
	ld (ix+00eh),a		;67ae
L_67B1:
	ret			;67b1
L_67B2:
	ld (ix+01bh),000h		;67b2
L_67B6:
	ld (ix+01ah),000h		;67b6
L_67BA:
	xor a			;67ba
L_67BB:
	ld (0bd50h),a		;67bb   ; 0xBD50 botones del jugador que se mueve (A)
L_67BE:
	ret			;67be
encima_del_otro:		; En 2P: si los pies de uno tocan la cabeza del otro (a menos de 8 puntos), uno pisa (1) y el otro lleva (2) [b02:89F4]
	ld a,(0bc09h)		;67bf   ; 0xBC09 modo: 0 = 1P, 1 = 2P
L_67C2:
	and a			;67c2
L_67C3:
	ret z			;67c3
	ld a,(ix+01fh)		;67c4
	and a			;67c7
	jr z,L_67D0		;67c8
	ld iy,0dc00h		;67ca   ; 0xDC00 objetos-sprite (32 x 16 bytes)
	jr L_67D4		;67ce
L_67D0:
	ld iy,0dc20h		;67d0   ; 0xDC20 jugador 2
L_67D4:
	ld a,(iy+004h)		;67d4
	cp 015h		;67d7
	jr z,no_encima		;67d9
	cp 016h		;67db
	jr z,no_encima		;67dd
	ld a,(ix+00bh)		;67df
	ld b,(iy+00bh)		;67e2
	sub b			;67e5
	cp 0f8h		;67e6
	jr nc,L_67EE		;67e8
	cp 008h		;67ea
	jr nc,no_encima		;67ec
L_67EE:
	ld a,(ix+00ah)		;67ee
	ld b,(iy+00ah)		;67f1
	add a,00eh		;67f4
	cp b			;67f6
	jr nz,no_encima		;67f7
	ld (ix+01dh),001h		;67f9
	ld (iy+01dh),002h		;67fd
	ld (ix+009h),000h		;6801
	ret			;6805
no_encima:		; Nadie encima [b02:8A3B]
	xor a			;6806
	ld (ix+01dh),a		;6807
	ld (iy+01dh),a		;680a
	ret			;680d

; ----------------------------------------------------------------------
; ===== Los tiros =====
; ----------------------------------------------------------------------
tiros:		; Mueve los 6 tiros de 0xDC40 (16 bytes); suma los que se pueden pisar bajo el jugador (+0x1C) [b02:8A43]
	ld iy,0dc40h		;680e   ; 0xDC40 objetos del tablero
L_6812:
	ld b,006h		;6812
L_6814:
	ld c,000h		;6814
L_6816:
	push bc			;6816
L_6817:
	ld a,(iy+004h)		;6817
L_681A:
	and a			;681a
L_681B:
	jr nz,L_6832		;681b
L_681D:
	pop bc			;681d
L_681E:
	ld a,(iy+00eh)		;681e
L_6821:
	add a,c			;6821
L_6822:
	ld c,a			;6822
L_6823:
	ld de,00010h		;6823
L_6826:
	add iy,de		;6826
L_6828:
	djnz L_6816		;6828
L_682A:
	ld (ix+01ch),c		;682a
L_682D:
	ld (ix+009h),000h		;682d
L_6831:
	ret			;6831
L_6832:
	cp 015h		;6832   ; tipos 0x15/0x16 (0x6BB0) y 0x17 (0x6C7B) aparte
L_6834:
	jp z,explosion		;6834   ; explosion: Tipos 0x15
L_6837:
	cp 016h		;6837
L_6839:
	jp z,explosion		;6839   ; explosion: Tipos 0x15
L_683C:
	cp 017h		;683c
L_683E:
	jp z,tiro_rebota		;683e   ; tiro_rebota: Tipo 0x17
L_6841:
	ld a,(iy+005h)		;6841   ; tiro nuevo: su color del tipo (0x7BE1) en la tabla de colores de sprites
L_6844:
	and a			;6844
L_6845:
	jr nz,tiro_vuela		;6845
L_6847:
	ld (iy+00fh),000h		;6847
L_684B:
	inc (iy+005h)		;684b
L_684E:
	ld a,(iy+004h)		;684e
L_6851:
	sub 010h		;6851
L_6853:
	ld hl,07be1h		;6853
L_6856:
	add a,l			;6856
L_6857:
	jr nc,L_685A		;6857
	inc h			;6859
L_685A:
	ld l,a			;685a
L_685B:
	ld a,(hl)			;685b
L_685C:
	push iy		;685c
L_685E:
	pop hl			;685e
L_685F:
	ld bc,0dc00h		;685f   ; 0xDC00 objetos-sprite (32 x 16 bytes)
L_6862:
	and a			;6862
L_6863:
	sbc hl,bc		;6863
L_6865:
	ld bc,0f800h		;6865
L_6868:
	add hl,bc			;6868
L_6869:
	ld bc,00010h		;6869
L_686C:
	call L_5CDD		;686c
L_686F:
	ld a,(iy+004h)		;686f
L_6872:
	cp 015h		;6872
L_6874:
	jp z,L_681D		;6874
L_6877:
	cp 016h		;6877
L_6879:
	jp z,L_681D		;6879
L_687C:
	ld b,(iy+007h)		;687c   ; dibujo = 0x40 + direccion * 4
L_687F:
	inc b			;687f
L_6880:
	ld a,03ch		;6880
L_6882:
	add a,004h		;6882
L_6884:
	djnz L_6882		;6884
L_6886:
	ld (iy+002h),a		;6886
tiro_vuela:		; Paso 1: vuela; en la fase especial, solo los del jugador del turno [b02:8ABE]
	cp 001h		;6889
L_688B:
	jp nz,tiro_clavado_paso		;688b   ; tiro_clavado_paso: Clavado
L_688E:
	ld a,(0bd35h)		;688e   ; 0xBD35 turno en la fase especial
L_6891:
	and a			;6891
L_6892:
	jr nz,L_689B		;6892
L_6894:
	ld a,(ix+01fh)		;6894
L_6897:
	and a			;6897
L_6898:
	jp nz,L_681D		;6898
L_689B:
	ld a,(iy+007h)		;689b   ; direccion: 0 izquierda, 1 derecha, 2 arriba, 3 abajo
L_689E:
	and a			;689e
L_689F:
	jr z,tiro_izquierda		;689f
L_68A1:
	cp 001h		;68a1
L_68A3:
	jr z,tiro_derecha		;68a3
L_68A5:
	cp 002h		;68a5
L_68A7:
	jr z,tiro_arriba		;68a7
L_68A9:
	inc (iy+00ah)		;68a9   ; abajo: 2 puntos por cuadro
L_68AC:
	inc (iy+00ah)		;68ac
L_68AF:
	ld bc,00e08h		;68af
L_68B2:
	jp tiro_choca		;68b2   ; tiro_choca: Fuera de la pantalla, se acaba
tiro_arriba:		; Arriba: 2 puntos por cuadro [b02:8AEA]
	dec (iy+00ah)		;68b5
L_68B8:
	dec (iy+00ah)		;68b8
L_68BB:
	ld bc,00208h		;68bb
L_68BE:
	jp tiro_choca		;68be   ; tiro_choca: Fuera de la pantalla, se acaba
tiro_izquierda:		; A la izquierda: 2 puntos y la curva de caida de 0x6A89 (el tipo 0x11 va recto) [b02:8AF6]
	ld a,(iy+004h)		;68c1
L_68C4:
	cp 011h		;68c4
L_68C6:
	jr z,tiro_x_izq		;68c6
L_68C8:
	ld a,(iy+00fh)		;68c8
L_68CB:
	cp 015h		;68cb
L_68CD:
	jr nc,curva_fin		;68cd
L_68CF:
	ld hl,06a89h		;68cf
L_68D2:
	add a,l			;68d2
L_68D3:
	jr nc,L_68D6		;68d3
	inc h			;68d5
L_68D6:
	ld l,a			;68d6
L_68D7:
	ld a,(hl)			;68d7
tiro_cae:		; Y + lo que diga la curva [b02:8B0D]
	add a,(iy+00ah)		;68d8
L_68DB:
	ld (iy+00ah),a		;68db
L_68DE:
	inc (iy+00fh)		;68de
tiro_x_izq:		; X - 2 y mira la casilla de delante [b02:8B16]
	dec (iy+00bh)		;68e1
L_68E4:
	dec (iy+00bh)		;68e4
L_68E7:
	ld a,b			;68e7
L_68E8:
	cp 008h		;68e8
L_68EA:
	jr nc,L_68F1		;68ea
L_68EC:
	ld bc,0070ah		;68ec
L_68EF:
	jr L_68F4		;68ef
L_68F1:
	ld bc,0090ah		;68f1
L_68F4:
	call pared_delante		;68f4   ; pared_delante: La casilla B, C del tiro
L_68F7:
	jp nc,L_6B66		;68f7
L_68FA:
	ld bc,00802h		;68fa
L_68FD:
	jr tiro_choca		;68fd
curva_fin:		; Pasado el paso 0x15, cae 4 puntos por cuadro [b02:8B34]
	ld (iy+00fh),01ch		;68ff
L_6903:
	ld a,004h		;6903
L_6905:
	jr tiro_cae		;6905
L_6907:
	ld (iy+00fh),01ch		;6907
L_690B:
	ld a,004h		;690b
L_690D:
	jr L_6927		;690d
tiro_derecha:		; A la derecha, igual [b02:8B44]
	ld a,(iy+004h)		;690f
L_6912:
	cp 011h		;6912
L_6914:
	jr z,L_6930		;6914
L_6916:
	ld a,(iy+00fh)		;6916
L_6919:
	cp 01ch		;6919
L_691B:
	ld b,a			;691b
L_691C:
	jr nc,L_6907		;691c
L_691E:
	ld hl,06a89h		;691e
L_6921:
	add a,l			;6921
L_6922:
	jr nc,L_6925		;6922
	inc h			;6924
L_6925:
	ld l,a			;6925
L_6926:
	ld a,(hl)			;6926
L_6927:
	add a,(iy+00ah)		;6927
L_692A:
	ld (iy+00ah),a		;692a
L_692D:
	inc (iy+00fh)		;692d
L_6930:
	inc (iy+00bh)		;6930
L_6933:
	inc (iy+00bh)		;6933
L_6936:
	ld a,b			;6936
L_6937:
	cp 008h		;6937
L_6939:
	jr nc,L_6940		;6939
L_693B:
	ld bc,00706h		;693b
L_693E:
	jr L_6943		;693e
L_6940:
	ld bc,00906h		;6940
L_6943:
	call pared_delante		;6943   ; pared_delante: La casilla B, C del tiro
L_6946:
	jp nc,L_6B66		;6946
L_6949:
	ld bc,0080eh		;6949
tiro_choca:		; Fuera de la pantalla, se acaba (0x6B66); si no, sprite y la casilla donde esta [b02:8B81]
	ld a,(iy+00ah)		;694c
L_694F:
	cp 010h		;694f
L_6951:
	jp c,L_6B66		;6951
L_6954:
	cp 0d8h		;6954
L_6956:
	jp nc,L_6B66		;6956
L_6959:
	ld (iy+000h),a		;6959
L_695C:
	ld a,(iy+00bh)		;695c
L_695F:
	cp 0f0h		;695f
L_6961:
	jp nc,L_6B66		;6961
L_6964:
	ld (iy+001h),a		;6964
L_6967:
	push ix		;6967
L_6969:
	push iy		;6969
L_696B:
	pop ix		;696b
L_696D:
	call casilla_en		;696d   ; casilla_en: Casilla del mapa en
L_6970:
	pop ix		;6970
L_6972:
	cp 050h		;6972   ; casilla de pared (>= 0x50): se clava
L_6974:
	jp c,tiro_contra_tiro		;6974   ; tiro_contra_tiro: Con el traje 2, un tiro que alcanza a otro clavado en la mis
L_6977:
	and 0f0h		;6977   ; casillas 0xE0-0xEF: el tiro pasa a tipo 0x17
L_6979:
	cp 0e0h		;6979
L_697B:
	jr nz,tiro_clava		;697b
L_697D:
	ld (iy+004h),017h		;697d
L_6981:
	ld (iy+006h),000h		;6981
L_6985:
	jp L_681D		;6985
tiro_clava:		; Las paredes 0x50-0x6F se lo quedan: se guarda la casilla (+3, +0x0C); 0x60-0x6F cuentan dos pasos [b02:8BBD]
	cp 070h		;6988
L_698A:
	jr nc,tiro_clavado		;698a
L_698C:
	inc (iy+005h)		;698c
L_698F:
	cp 060h		;698f
L_6991:
	jr c,L_6996		;6991
L_6993:
	inc (iy+005h)		;6993
L_6996:
	ld (iy+003h),h		;6996
L_6999:
	ld a,l			;6999
L_699A:
	and 0deh		;699a
L_699C:
	ld (iy+00ch),a		;699c
tiro_clavado:		; Clavado: dibujo + 0x10, vida 60 cuadros; los tipos 0x13 y 0x14 duran otra cosa (+6 = 4, 0x14) [b02:8BD4]
	inc (iy+005h)		;699f
L_69A2:
	ld a,(iy+002h)		;69a2
L_69A5:
	add a,010h		;69a5
L_69A7:
	ld (iy+002h),a		;69a7
L_69AA:
	ld (iy+008h),03ch		;69aa
L_69AE:
	ld (iy+009h),03ch		;69ae
L_69B2:
	ld (iy+006h),00ah		;69b2
L_69B6:
	ld a,(iy+004h)		;69b6
L_69B9:
	cp 014h		;69b9
L_69BB:
	jr z,L_69C9		;69bb
L_69BD:
	cp 013h		;69bd
L_69BF:
	jp nz,L_681D		;69bf
	ld (iy+006h),004h		;69c2
	jp L_681D		;69c6
L_69C9:
	ld (iy+006h),014h		;69c9
	jp L_681D		;69cd
tiro_contra_tiro:		; Con el traje 2, un tiro que alcanza a otro clavado en la misma direccion se clava encima (paso 4) [b02:8C05]
	ld a,(0bc25h)		;69d0   ; 0xBC25 traje de los jugadores (0-2)
L_69D3:
	cp 002h		;69d3
L_69D5:
	jr nz,L_6A11		;69d5
jefe_a_golpes:		; Algun tiro le da? (0x890A) [b15:7273]
	push ix		;69d7
	ld ix,0dc40h		;69d9   ; 0xDC40 objetos del tablero
	ld b,006h		;69dd
L_69DF:
	ld a,(ix+004h)		;69df
	and a			;69e2
	jr z,L_6A08		;69e3
	ld a,(ix+005h)		;69e5
	cp 002h		;69e8
	jr c,L_6A08		;69ea
	ld a,(iy+007h)		;69ec
	ld c,(ix+007h)		;69ef
	cp c			;69f2
	jr nz,L_6A08		;69f3
	call cerca_segun_direccion		;69f5   ; cerca_segun_direccion: Cy = 0 si el tiro IY esta pegado al IX en su direccion
	jr c,L_6A08		;69f8
	ld (iy+005h),004h		;69fa
	push ix		;69fe
	pop hl			;6a00
	ld (iy+00ch),l		;6a01
	pop ix		;6a04
	jr tiro_clavado		;6a06
L_6A08:
	ld de,00010h		;6a08
	add ix,de		;6a0b
	djnz L_69DF		;6a0d
objeto_vista:		; Si sale de la vista, espera [b03:BCF0]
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
	ld a,(iy+00bh)		;6a23
	ld c,(ix+00bh)		;6a26
	sub c			;6a29
	cp 00ch		;6a2a
	jr nc,L_6A75		;6a2c
L_6A2E:
	ld a,(iy+00ah)		;6a2e
	ld c,(ix+00ah)		;6a31
	sub c			;6a34
	cp 0fch		;6a35
	jr nc,L_6A77		;6a37
	cp 004h		;6a39
	jr nc,L_6A75		;6a3b
	jr L_6A77		;6a3d
L_6A3F:
	ld a,(iy+00bh)		;6a3f
	ld c,(ix+00bh)		;6a42
	sub c			;6a45
	cp 0f4h		;6a46
	jr c,L_6A75		;6a48
	jr L_6A2E		;6a4a
L_6A4C:
	ld a,(iy+00ah)		;6a4c
	ld c,(ix+00ah)		;6a4f
	sub c			;6a52
	cp 00ch		;6a53
	jr nc,L_6A75		;6a55
L_6A57:
	ld a,(iy+00bh)		;6a57
	ld c,(ix+00bh)		;6a5a
	sub c			;6a5d
	cp 0fch		;6a5e
	jr nc,L_6A77		;6a60
	cp 004h		;6a62
	jr nc,L_6A75		;6a64
	jr L_6A77		;6a66
L_6A68:
	ld a,(iy+00ah)		;6a68
	ld c,(ix+00ah)		;6a6b
	sub c			;6a6e
	cp 0f4h		;6a6f
	jr c,L_6A75		;6a71
	jr L_6A57		;6a73
L_6A75:
	scf			;6a75
	ret			;6a76
L_6A77:
	and a			;6a77
	ret			;6a78
pared_delante:		; La casilla B, C del tiro: Cy = 0 si es pared (>= 0x50) [b02:8CAE]
	push ix		;6a79
L_6A7B:
	push iy		;6a7b
L_6A7D:
	pop ix		;6a7d
L_6A7F:
	call casilla_en		;6a7f   ; casilla_en: Casilla del mapa en
L_6A82:
	pop ix		;6a82
L_6A84:
	cp 050h		;6a84
L_6A86:
	ret c			;6a86
L_6A87:
	and a			;6a87
L_6A88:
	ret			;6a88

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6a89..0x6aa6  (29 bytes)
DATA_6A89:
	defb 0feh,0feh,0feh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,001h	; 6a89  ................
	defb 001h,001h,001h,002h,002h,002h,003h,003h,003h,003h,003h,003h,003h	; 6a99  .............

; ======================================================================
; CODIGO 0x6aa6..0x6f01  (1115 bytes)
; ======================================================================


tiro_clavado_paso:		; Clavado: se puede pisar (+0x0E) si el jugador IX tiene los pies justo encima (4 puntos) y cerca en X [b02:8CDB]
	ld a,(iy+007h)		;6aa6   ; los que apuntan arriba no se pisan
L_6AA9:
	cp 002h		;6aa9
L_6AAB:
	jr z,no_se_pisa		;6aab
L_6AAD:
	ld b,(iy+00ah)		;6aad
L_6AB0:
	ld a,(ix+00ah)		;6ab0
L_6AB3:
	sub b			;6ab3
L_6AB4:
	cp 004h		;6ab4
L_6AB6:
	jr nz,no_se_pisa		;6ab6
L_6AB8:
	ld a,(iy+007h)		;6ab8   ; los clavados hacia abajo, 8 puntos a cada lado; los de lado, 12
L_6ABB:
	cp 003h		;6abb
L_6ABD:
	jr z,L_6AD0		;6abd
L_6ABF:
	ld a,(iy+00bh)		;6abf
L_6AC2:
	ld b,(ix+00bh)		;6ac2
L_6AC5:
	sub b			;6ac5
L_6AC6:
	cp 00ch		;6ac6
L_6AC8:
	jr c,L_6ADF		;6ac8
L_6ACA:
	cp 0f4h		;6aca
L_6ACC:
	jr c,no_se_pisa		;6acc
L_6ACE:
	jr L_6ADF		;6ace
L_6AD0:
	ld a,(iy+00bh)		;6ad0
L_6AD3:
	ld b,(ix+00bh)		;6ad3
L_6AD6:
	sub b			;6ad6
L_6AD7:
	cp 008h		;6ad7
L_6AD9:
	jr c,L_6ADF		;6ad9
L_6ADB:
	cp 0fah		;6adb
L_6ADD:
	jr c,no_se_pisa		;6add
L_6ADF:
	ld (iy+00eh),001h		;6adf
L_6AE3:
	jr L_6AE9		;6ae3
no_se_pisa:		; No [b02:8D1A]
	ld (iy+00eh),000h		;6ae5
L_6AE9:
	ld a,(iy+005h)		;6ae9   ; paso 5: encima de otro tiro (b02:8DA1); si su pared ya no esta (< 0x50) cae
L_6AEC:
	cp 003h		;6aec
L_6AEE:
	jr c,tiro_dibuja		;6aee
L_6AF0:
	cp 005h		;6af0
L_6AF2:
	jr z,tiro_sobre_otro		;6af2
L_6AF4:
	ld l,(iy+00ch)		;6af4
L_6AF7:
	ld h,(iy+003h)		;6af7
L_6AFA:
	ld a,(hl)			;6afa
L_6AFB:
	cp 050h		;6afb
L_6AFD:
	jr c,L_6B66		;6afd
L_6AFF:
	cp 060h		;6aff   ; pared 0x60-0x6F: paso 4
L_6B01:
	jr c,L_6B07		;6b01
L_6B03:
	ld (iy+005h),004h		;6b03
L_6B07:
	call pared_pisada		;6b07   ; 0x6CC8: si toca, se acaba
L_6B0A:
	jr c,L_6B66		;6b0a
tiro_dibuja:		; Sprite en su sitio; en los 3 ultimos pasos de vida parpadea [b02:8D41]
	ld a,(0bd35h)		;6b0c   ; 0xBD35 turno en la fase especial
L_6B0F:
	and a			;6b0f
L_6B10:
	jr nz,L_6B19		;6b10
L_6B12:
	ld a,(ix+01fh)		;6b12
L_6B15:
	and a			;6b15
L_6B16:
	jp nz,L_681D		;6b16
L_6B19:
	ld a,(iy+00ah)		;6b19
L_6B1C:
	ld (iy+000h),a		;6b1c
L_6B1F:
	ld a,(iy+00bh)		;6b1f
L_6B22:
	ld (iy+001h),a		;6b22
L_6B25:
	ld a,(iy+00ah)		;6b25
L_6B28:
	cp 0e0h		;6b28
L_6B2A:
	jr nc,L_6B66		;6b2a
L_6B2C:
	cp 008h		;6b2c
L_6B2E:
	jr c,L_6B66		;6b2e
L_6B30:
	ld a,(iy+006h)		;6b30
L_6B33:
	cp 003h		;6b33
L_6B35:
	jr nc,L_6B42		;6b35
casilla_de_objeto:		; La casilla de pantalla del objeto: 0x340 - 32 * (fila mod 32) + columna [b03:BC39]
	ld a,(iy+008h)		;6b37
L_6B3A:
	and 001h		;6b3a
L_6B3C:
	jr nz,L_6B42		;6b3c
L_6B3E:
	ld (iy+000h),0ech		;6b3e
L_6B42:
	dec (iy+008h)		;6b42   ; la vida (+8, recargada con +9) baja +6 veces; al acabar, se va
L_6B45:
	jp nz,L_681D		;6b45
L_6B48:
	ld a,(iy+009h)		;6b48
L_6B4B:
	ld (iy+008h),a		;6b4b
L_6B4E:
	dec (iy+006h)		;6b4e
L_6B51:
	jp nz,L_681D		;6b51
	ld a,(iy+004h)		;6b54   ; la bomba (0x13) al acabarse no se va: explota (tipo 0x15)
	cp 013h		;6b57
	jr nz,L_6B66		;6b59
	ld (iy+006h),000h		;6b5b
	ld (iy+004h),015h		;6b5f
	jp L_681D		;6b63
L_6B66:
	call borra_cosa		;6b66   ; pieza_fuera: Borra la pieza IY
L_6B69:
	jp L_681D		;6b69
tiro_sobre_otro:		; Encima de otro tiro: vive lo que el de debajo + 4 y, si lo pisan, lo pisan a los dos [b02:8DA1]
	ld hl,0dc00h		;6b6c   ; 0xDC00 objetos-sprite (32 x 16 bytes)
	ld l,(iy+00ch)		;6b6f
	push ix		;6b72
	push hl			;6b74
	pop ix		;6b75
	ld a,(ix+004h)		;6b77
	and a			;6b7a
	jr z,tiro_sobre_nada		;6b7b
	ld a,(iy+007h)		;6b7d
	call cerca_segun_direccion		;6b80   ; cerca_segun_direccion: Cy = 0 si el tiro IY esta pegado al IX en su direccion
	jr c,tiro_sobre_nada		;6b83
	ld a,(ix+008h)		;6b85
	add a,004h		;6b88
	ld (iy+008h),a		;6b8a
	ld a,(ix+006h)		;6b8d
	ld (iy+006h),a		;6b90
	ld a,(ix+009h)		;6b93
	ld (iy+009h),a		;6b96
	ld a,(iy+00dh)		;6b99
	and a			;6b9c
	jr z,L_6BA3		;6b9d
	ld (ix+00dh),001h		;6b9f
L_6BA3:
	ld (iy+00dh),000h		;6ba3
	pop ix		;6ba7
	jp tiro_dibuja		;6ba9   ; tiro_dibuja: Sprite en su sitio
tiro_sobre_nada:		; El de debajo ya no esta: fuera [b02:8DE1]
	pop ix		;6bac
	jr L_6B66		;6bae

; ----------------------------------------------------------------------
; ===== Explosiones =====
; ----------------------------------------------------------------------
explosion:		; Tipos 0x15 (bomba, 32 cuadros) y 0x16 (6 cuadros): dibujo 0x74, se corre 6 puntos en su direccion [b02:8DE5]
	ld a,(iy+006h)		;6bb0
L_6BB3:
	and a			;6bb3
L_6BB4:
	jr nz,explosion_paso		;6bb4
L_6BB6:
	inc (iy+006h)		;6bb6
L_6BB9:
	ld a,(iy+004h)		;6bb9
L_6BBC:
	cp 016h		;6bbc
L_6BBE:
	jr nz,L_6BC6		;6bbe
L_6BC0:
	ld (iy+008h),006h		;6bc0
L_6BC4:
	jr L_6BCA		;6bc4
L_6BC6:
	ld (iy+008h),020h		;6bc6
L_6BCA:
	ld (iy+002h),074h		;6bca
L_6BCE:
	ld a,(iy+007h)		;6bce
L_6BD1:
	and a			;6bd1
L_6BD2:
	jr z,L_6BE9		;6bd2
L_6BD4:
	cp 001h		;6bd4
L_6BD6:
	jr z,L_6BF6		;6bd6
	cp 002h		;6bd8
	jr z,L_6C03		;6bda
	ld a,(iy+00ah)		;6bdc
	add a,006h		;6bdf
	ld (iy+00ah),a		;6be1
	ld (iy+000h),a		;6be4
	jr L_6C0E		;6be7
L_6BE9:
	ld a,(iy+00bh)		;6be9
	sub 006h		;6bec
	ld (iy+00bh),a		;6bee
	ld (iy+001h),a		;6bf1
	jr L_6C0E		;6bf4
L_6BF6:
	ld a,(iy+00bh)		;6bf6
L_6BF9:
	add a,006h		;6bf9
L_6BFB:
	ld (iy+00bh),a		;6bfb
L_6BFE:
	ld (iy+001h),a		;6bfe
L_6C01:
	jr L_6C0E		;6c01
L_6C03:
	ld a,(iy+00ah)		;6c03
	sub 006h		;6c06
	ld (iy+00ah),a		;6c08
	ld (iy+000h),a		;6c0b
L_6C0E:
	ld a,002h		;6c0e
L_6C10:
	jp L_6853		;6c10
explosion_paso:		; Al cuarto cuadro, si estaba clavada (paso >= 3), sonido 6 y rompe su casilla (0x6D53) [b02:8E48]
	cp 004h		;6c13
L_6C15:
	jr nz,L_6C2C		;6c15
L_6C17:
	ld a,(iy+005h)		;6c17
L_6C1A:
	cp 003h		;6c1a
L_6C1C:
	jr c,L_6C2C		;6c1c
	ld a,006h		;6c1e
	call pide_sonido		;6c20   ; pide_sonido: Efecto A
	ld l,(iy+00ch)		;6c23
	ld h,(iy+003h)		;6c26
	call rompe_casilla		;6c29   ; rompe_casilla: Quita la casilla HL y rehace los bordes de las de alrededor
L_6C2C:
	inc (iy+006h)		;6c2c   ; parpadeo de dibujo 0x74 / 0x78 cada 4 cuadros
L_6C2F:
	dec (iy+008h)		;6c2f
L_6C32:
	jp z,L_6B66		;6c32
L_6C35:
	ld a,(iy+008h)		;6c35
L_6C38:
	and 004h		;6c38
L_6C3A:
	add a,074h		;6c3a
L_6C3C:
	ld (iy+002h),a		;6c3c
L_6C3F:
	ld a,(iy+00ah)		;6c3f
L_6C42:
	ld (iy+000h),a		;6c42
L_6C45:
	ld a,(iy+00bh)		;6c45
L_6C48:
	ld (iy+001h),a		;6c48
L_6C4B:
	ld b,(ix+00bh)		;6c4b   ; si el jugador esta a menos de 14 puntos (en X y en Y, contando su altura), muere (0xBD6B = 1); la 0x16 no mata
L_6C4E:
	sub b			;6c4e
L_6C4F:
	cp 0f2h		;6c4f
L_6C51:
	jr nc,L_6C58		;6c51
L_6C53:
	cp 00eh		;6c53
L_6C55:
	jp nc,L_681D		;6c55
L_6C58:
	ld a,(ix+00ah)		;6c58
L_6C5B:
	sub 010h		;6c5b
L_6C5D:
	ld b,a			;6c5d
L_6C5E:
	ld a,(iy+00ah)		;6c5e
L_6C61:
	sub b			;6c61
L_6C62:
	cp 0f2h		;6c62
L_6C64:
	jr nc,L_6C6B		;6c64
L_6C66:
	cp 00eh		;6c66
L_6C68:
	jp nc,L_681D		;6c68
L_6C6B:
	ld a,(iy+004h)		;6c6b
L_6C6E:
	cp 016h		;6c6e
L_6C70:
	jp z,L_681D		;6c70
	ld a,001h		;6c73
	ld (0bd6bh),a		;6c75   ; 0xBD6B vida perdida o tiempo acabado
	jp L_681D		;6c78
tiro_rebota:		; Tipo 0x17 (choco con una casilla 0xE0-0xEF): cae en diagonal 8 cuadros y se va [b02:8EB0]
	ld a,(iy+007h)		;6c7b
L_6C7E:
	and a			;6c7e
L_6C7F:
	jr nz,L_6C89		;6c7f
L_6C81:
	inc (iy+00ah)		;6c81
L_6C84:
	inc (iy+00bh)		;6c84
L_6C87:
	jr L_6CA1		;6c87
L_6C89:
	cp 001h		;6c89
L_6C8B:
	jr nz,L_6C95		;6c8b
L_6C8D:
	inc (iy+00ah)		;6c8d
L_6C90:
	dec (iy+00bh)		;6c90
L_6C93:
	jr L_6CA1		;6c93
L_6C95:
	cp 002h		;6c95
L_6C97:
	jr nz,L_6C9E		;6c97
L_6C99:
	inc (iy+00ah)		;6c99
L_6C9C:
	jr L_6CA1		;6c9c
L_6C9E:
	dec (iy+00ah)		;6c9e
L_6CA1:
	ld a,(iy+00ah)		;6ca1
L_6CA4:
	cp 018h		;6ca4
L_6CA6:
	jp c,L_6B66		;6ca6
L_6CA9:
	cp 0d8h		;6ca9
L_6CAB:
	jp nc,L_6B66		;6cab
L_6CAE:
	inc (iy+006h)		;6cae
L_6CB1:
	ld a,(iy+006h)		;6cb1
L_6CB4:
	cp 008h		;6cb4
L_6CB6:
	jp nc,L_6B66		;6cb6
L_6CB9:
	ld a,(iy+00bh)		;6cb9
L_6CBC:
	ld (iy+001h),a		;6cbc
L_6CBF:
	ld a,(iy+00ah)		;6cbf
L_6CC2:
	ld (iy+000h),a		;6cc2
L_6CC5:
	jp L_681D		;6cc5

; ----------------------------------------------------------------------
; ===== Las paredes que se rompen =====
; ----------------------------------------------------------------------
pared_pisada:		; Tiro clavado y pisado (+0x0D): paso 3 -> la pared se agrieta (sus 2 x 2 casillas + 0x10); paso 4 -> se rompe [b02:8EFD]
	ld a,(iy+005h)		;6cc8
L_6CCB:
	cp 003h		;6ccb   ; paso 3: agrietar; 4: romper
L_6CCD:
	jr nz,pared_rompe		;6ccd
L_6CCF:
	ld a,(iy+00dh)		;6ccf
L_6CD2:
	and a			;6cd2   ; sin pisar, nada
L_6CD3:
	ret z			;6cd3
L_6CD4:
	ld a,(iy+004h)		;6cd4   ; el tipo 0x12 no agrieta
L_6CD7:
	cp 012h		;6cd7   ; el 0x12 no
L_6CD9:
	ret z			;6cd9
L_6CDA:
	ld (iy+00dh),000h		;6cda
L_6CDE:
	inc (iy+005h)		;6cde
L_6CE1:
	ld l,(iy+00ch)		;6ce1   ; la casilla (+3, +0x0C) y su juego de letras (el bit 7 de la de 0x1000 mas alla)
L_6CE4:
	ld h,(iy+003h)		;6ce4
L_6CE7:
	push hl			;6ce7   ; la casilla clavada
L_6CE8:
	ld a,(hl)			;6ce8
L_6CE9:
	sub 050h		;6ce9   ; el tipo de pared (casilla - 0x50)
L_6CEB:
	ld b,a			;6ceb
L_6CEC:
	ld de,01000h		;6cec   ; + 2 si el bit 7 de su Y de letras (otro juego)
L_6CEF:
	add hl,de			;6cef
L_6CF0:
	ld a,(hl)			;6cf0
L_6CF1:
	and 080h		;6cf1
L_6CF3:
	rlca			;6cf3
L_6CF4:
	rlca			;6cf4
L_6CF5:
	add a,b			;6cf5
L_6CF6:
	ld b,a			;6cf6
L_6CF7:
	pop hl			;6cf7
L_6CF8:
	push hl			;6cf8   ; las cuatro casillas del bloque + 0x10, + 0x11, + 0x12, + 0x13: el dibujo agrietado
L_6CF9:
	ld a,(hl)			;6cf9   ; las cuatro casillas del bloque, + 0x10: el dibujo agrietado
L_6CFA:
	add a,010h		;6cfa
L_6CFC:
	ld (hl),a			;6cfc
L_6CFD:
	inc hl			;6cfd   ; la de la derecha + 1
L_6CFE:
	inc a			;6cfe
L_6CFF:
	ld (hl),a			;6cff
L_6D00:
	ld de,0001fh		;6d00
L_6D03:
	add hl,de			;6d03
L_6D04:
	inc a			;6d04
L_6D05:
	ld (hl),a			;6d05
L_6D06:
	inc hl			;6d06
L_6D07:
	inc a			;6d07
L_6D08:
	ld (hl),a			;6d08
L_6D09:
	pop hl			;6d09
L_6D0A:
	ld de,06f07h		;6d0a   ; su dibujo de 0x6F07, en la pantalla (casilla = 0x340 - (0xCB00 - sitio))
L_6D0D:
	ld a,b			;6d0d
L_6D0E:
	add a,e			;6d0e
L_6D0F:
	jr nc,L_6D12		;6d0f
	inc d			;6d11
L_6D12:
	ld e,a			;6d12   ; el puntero al dibujo agrietado de este tipo
L_6D13:
	ld a,(de)			;6d13
L_6D14:
	ld c,a			;6d14
L_6D15:
	inc de			;6d15
L_6D16:
	ld a,(de)			;6d16
L_6D17:
	ld d,a			;6d17
L_6D18:
	ld e,c			;6d18
L_6D19:
	push de			;6d19   ; la casilla de la pantalla: 0x340 - (0xCB00 - sitio)
L_6D1A:
	ex de,hl			;6d1a
L_6D1B:
	ld hl,0cb00h		;6d1b
L_6D1E:
	and a			;6d1e
L_6D1F:
	sbc hl,de		;6d1f
L_6D21:
	ex de,hl			;6d21
L_6D22:
	ld hl,00340h		;6d22
L_6D25:
	and a			;6d25
L_6D26:
	sbc hl,de		;6d26
L_6D28:
	ld a,h			;6d28   ; sin salirse de los 0x400
L_6D29:
	and 003h		;6d29
L_6D2B:
	ld h,a			;6d2b
L_6D2C:
	pop de			;6d2c
L_6D2D:
	xor a			;6d2d   ; pagina 0
L_6D2E:
	ld (0bd7ch),a		;6d2e
L_6D31:
	call dibujo_letras		;6d31   ; dibujo_letras: Un dibujo de letras en la casilla HL
L_6D34:
	ld a,001h		;6d34   ; sonido 1; Cy = 0: el tiro sigue
L_6D36:
	call pide_sonido		;6d36   ; pide_sonido: Efecto A
L_6D39:
	and a			;6d39
L_6D3A:
	ret			;6d3a
pared_rompe:		; Paso 4 y pisado: la pared se rompe (0x6D53) [b02:8F70]
	cp 004h		;6d3b
L_6D3D:
	ret nz			;6d3d
L_6D3E:
	ld a,(iy+00dh)		;6d3e
L_6D41:
	and a			;6d41
L_6D42:
	ret z			;6d42
L_6D43:
	ld a,(iy+004h)		;6d43
L_6D46:
	cp 012h		;6d46
L_6D48:
	ret z			;6d48
L_6D49:
	ld (iy+00dh),000h		;6d49
L_6D4D:
	ld l,(iy+00ch)		;6d4d
L_6D50:
	ld h,(iy+003h)		;6d50
rompe_casilla:		; Quita la casilla HL y rehace los bordes de las de alrededor con el juego de la decena de fases (0x6F4F; contrarreloj 0x6F5B) [b02:8F88]
	push hl			;6d53
L_6D54:
	call orden_letras		;6d54   ; orden_letras: Copia en 0xBDA0 la orden de 0x4FA5
L_6D57:
	ld a,(0bc19h)		;6d57   ; 0xBC19 fase de bonificacion (contrarreloj)
L_6D5A:
	and a			;6d5a
L_6D5B:
	jr z,L_6D62		;6d5b
	ld de,06f5bh		;6d5d
	jr L_6D7C		;6d60
L_6D62:
	ld a,(0bc10h)		;6d62   ; 0xBC10 fase (0-0x33)
L_6D65:
	ld c,000h		;6d65
L_6D67:
	ld b,00ah		;6d67
L_6D69:
	sub b			;6d69
L_6D6A:
	jr c,L_6D6F		;6d6a
L_6D6C:
	inc c			;6d6c
L_6D6D:
	jr L_6D69		;6d6d
L_6D6F:
	ld a,c			;6d6f
L_6D70:
	add a,a			;6d70
L_6D71:
	ld hl,06f4fh		;6d71
L_6D74:
	add a,l			;6d74
L_6D75:
	jr nc,L_6D78		;6d75
	inc h			;6d77
L_6D78:
	ld l,a			;6d78
L_6D79:
	ld e,(hl)			;6d79
L_6D7A:
	inc hl			;6d7a
L_6D7B:
	ld d,(hl)			;6d7b
L_6D7C:
	ld a,(de)			;6d7c   ; el primer byte del juego: la Y de las letras
L_6D7D:
	ld (0bc32h),a		;6d7d   ; 0xBC32 Y de las letras en la pagina 3
L_6D80:
	pop hl			;6d80   ; la casilla de arriba a la izquierda
L_6D81:
	push hl			;6d81   ; guarda la casilla
L_6D82:
	inc de			;6d82
L_6D83:
	push de			;6d83   ; y el juego
L_6D84:
	call borde_arriba_izq		;6d84   ; las nueve casillas del 3 x 3, cada una con su regla (0x6DD2 ... 0x6E9D)
L_6D87:
	pop de			;6d87
L_6D88:
	pop hl			;6d88
L_6D89:
	inc hl			;6d89   ; la de arriba
L_6D8A:
	push hl			;6d8a
L_6D8B:
	push de			;6d8b
L_6D8C:
	call borde_arriba		;6d8c   ; borde_arriba: Casilla de arriba
L_6D8F:
	pop de			;6d8f
L_6D90:
	pop hl			;6d90
L_6D91:
	inc hl			;6d91   ; la de arriba a la derecha
L_6D92:
	push hl			;6d92
L_6D93:
	push de			;6d93
L_6D94:
	call borde_arriba_der		;6d94   ; borde_arriba_der: Casilla de arriba a la derecha
L_6D97:
	pop de			;6d97
L_6D98:
	pop hl			;6d98
L_6D99:
	ld bc,0001eh		;6d99   ; fila siguiente: 30 mas (la de la izquierda)
L_6D9C:
	add hl,bc			;6d9c   ; + 30: la fila de abajo, a la izquierda
L_6D9D:
	push hl			;6d9d
L_6D9E:
	push de			;6d9e
L_6D9F:
	call borde_izq		;6d9f   ; borde_izq: Casilla de la izquierda
L_6DA2:
	pop de			;6da2
L_6DA3:
	pop hl			;6da3
L_6DA4:
	inc hl			;6da4   ; la del centro
L_6DA5:
	push hl			;6da5
L_6DA6:
	push de			;6da6
L_6DA7:
	call borde_centro		;6da7   ; borde_centro: La del centro
L_6DAA:
	pop de			;6daa
L_6DAB:
	pop hl			;6dab
L_6DAC:
	inc hl			;6dac   ; la de la derecha
L_6DAD:
	push hl			;6dad
L_6DAE:
	push de			;6dae
L_6DAF:
	call borde_der		;6daf   ; borde_der: Casilla de la derecha
L_6DB2:
	pop de			;6db2
L_6DB3:
	pop hl			;6db3
L_6DB4:
	ld bc,0001eh		;6db4   ; fila siguiente: abajo a la izquierda
L_6DB7:
	add hl,bc			;6db7
L_6DB8:
	push hl			;6db8
L_6DB9:
	push de			;6db9
L_6DBA:
	call borde_abajo_izq		;6dba   ; borde_abajo_izq: Abajo a la izquierda
L_6DBD:
	pop de			;6dbd
L_6DBE:
	pop hl			;6dbe
L_6DBF:
	inc hl			;6dbf   ; abajo
L_6DC0:
	push hl			;6dc0
L_6DC1:
	push de			;6dc1
L_6DC2:
	call borde_abajo		;6dc2   ; borde_abajo: Abajo
L_6DC5:
	pop de			;6dc5
L_6DC6:
	pop hl			;6dc6
L_6DC7:
	inc hl			;6dc7   ; abajo a la derecha
L_6DC8:
	call borde_abajo_der		;6dc8   ; borde_abajo_der: Abajo a la derecha
L_6DCB:
	ld a,001h		;6dcb   ; sonido 1; Cy = 1: el tiro se acaba
L_6DCD:
	call pide_sonido		;6dcd   ; pide_sonido: Efecto A
L_6DD0:
	scf			;6dd0
L_6DD1:
	ret			;6dd1
borde_arriba_izq:		; Casilla de arriba a la izquierda: el dibujo segun las paredes de alrededor (0, +1, +2 o +3 en el juego) [b02:9007]
	push hl			;6dd2
L_6DD3:
	push de			;6dd3
L_6DD4:
	dec hl			;6dd4
L_6DD5:
	ld c,(hl)			;6dd5
L_6DD6:
	ld de,0ffe0h		;6dd6
L_6DD9:
	add hl,de			;6dd9
L_6DDA:
	ld e,(hl)			;6dda
L_6DDB:
	inc hl			;6ddb
L_6DDC:
	ld d,(hl)			;6ddc
L_6DDD:
	ld a,e			;6ddd
L_6DDE:
	cp 050h		;6dde
L_6DE0:
	jr nc,borde_1		;6de0
L_6DE2:
	ld a,d			;6de2
L_6DE3:
	cp 050h		;6de3
L_6DE5:
	jr nc,borde_2		;6de5
L_6DE7:
	ld a,c			;6de7
L_6DE8:
	cp 050h		;6de8
L_6DEA:
	jr nc,borde_3		;6dea
	pop de			;6dec
L_6DED:
	pop hl			;6ded
pon_borde_sin_pila:		; (sin la pila) [b02:9023]
	ld a,(de)			;6dee
L_6DEF:
	cp (hl)			;6def
L_6DF0:
	ret z			;6df0
L_6DF1:
	ld (hl),a			;6df1
L_6DF2:
	push hl			;6df2
L_6DF3:
	ld bc,01000h		;6df3
L_6DF6:
	add hl,bc			;6df6
L_6DF7:
	ld a,(0bc32h)		;6df7   ; 0xBC32 Y de las letras en la pagina 3
L_6DFA:
	ld (hl),a			;6dfa
L_6DFB:
	pop hl			;6dfb
L_6DFC:
	jp pinta_casilla		;6dfc   ; pinta_casilla: Pinta la casilla del mapa DE en la pantalla
borde_2:		; Dibujo +2 [b02:9034]
	ld a,c			;6dff
L_6E00:
	cp 050h		;6e00
L_6E02:
	jr nc,borde_1		;6e02
L_6E04:
	pop de			;6e04
L_6E05:
	inc de			;6e05
L_6E06:
	inc de			;6e06
L_6E07:
	jr L_6DED		;6e07
borde_3:		; Dibujo +3 [b02:903E]
	pop de			;6e09
L_6E0A:
	inc de			;6e0a
L_6E0B:
	inc de			;6e0b
L_6E0C:
	inc de			;6e0c
L_6E0D:
	jr L_6DED		;6e0d
borde_1:		; Dibujo +1 [b02:9044]
	pop de			;6e0f
L_6E10:
	inc de			;6e10
L_6E11:
	jr L_6DED		;6e11
borde_arriba:		; Casilla de arriba (juego + 4) [b02:9048]
	push hl			;6e13
L_6E14:
	ld bc,0ffe0h		;6e14   ; la casilla de encima (32 menos)
L_6E17:
	add hl,bc			;6e17
L_6E18:
	ld a,e			;6e18   ; el dibujo + 4: los del borde de arriba
L_6E19:
	add a,004h		;6e19
L_6E1B:
	jr nc,L_6E1E		;6e1b
	inc d			;6e1d
L_6E1E:
	ld e,a			;6e1e
L_6E1F:
	ld a,(hl)			;6e1f
L_6E20:
	cp 050h		;6e20
L_6E22:
	jr c,L_6DED		;6e22
L_6E24:
	inc de			;6e24
L_6E25:
	jr L_6DED		;6e25
borde_arriba_der:		; Casilla de arriba a la derecha (solo si no es pared ni de las que no se tocan, 0x6EE7) [b02:905C]
	ld a,(hl)			;6e27
L_6E28:
	cp 050h		;6e28
L_6E2A:
	ret nc			;6e2a
L_6E2B:
	call L_6EE7		;6e2b
L_6E2E:
	ret c			;6e2e
L_6E2F:
	push hl			;6e2f
L_6E30:
	ld bc,0ffe0h		;6e30
L_6E33:
	add hl,bc			;6e33
L_6E34:
	ld c,(hl)			;6e34
L_6E35:
	dec hl			;6e35
L_6E36:
	ld b,(hl)			;6e36
L_6E37:
	ld a,b			;6e37
L_6E38:
	cp 050h		;6e38
L_6E3A:
	jr nc,L_6E42		;6e3a
	ld a,c			;6e3c
	cp 050h		;6e3d
	jr c,L_6DED		;6e3f
	inc de			;6e41
L_6E42:
	inc de			;6e42
L_6E43:
	jr L_6DED		;6e43
borde_izq:		; Casilla de la izquierda [b02:907A]
	push hl			;6e45
L_6E46:
	ld a,e			;6e46
L_6E47:
	add a,004h		;6e47
L_6E49:
	jr nc,L_6E4C		;6e49
	inc d			;6e4b
L_6E4C:
	ld e,a			;6e4c
L_6E4D:
	dec hl			;6e4d
L_6E4E:
	ld a,(hl)			;6e4e
L_6E4F:
	cp 050h		;6e4f
L_6E51:
	jr c,L_6DED		;6e51
L_6E53:
	inc de			;6e53
L_6E54:
	jr L_6DED		;6e54
borde_centro:		; La del centro [b02:908B]
	jr pon_borde_sin_pila		;6e56
borde_der:		; Casilla de la derecha [b02:908D]
	ld a,(hl)			;6e58
L_6E59:
	cp 050h		;6e59
L_6E5B:
	ret nc			;6e5b
L_6E5C:
	call L_6EE7		;6e5c
L_6E5F:
	ret c			;6e5f
L_6E60:
	ld a,e			;6e60
L_6E61:
	add a,004h		;6e61
L_6E63:
	jr nc,L_6E66		;6e63
	inc d			;6e65
L_6E66:
	ld e,a			;6e66
L_6E67:
	jr pon_borde_sin_pila		;6e67
borde_abajo_izq:		; Abajo a la izquierda [b02:909E]
	ld a,(hl)			;6e69
L_6E6A:
	cp 050h		;6e6a
L_6E6C:
	ret nc			;6e6c
L_6E6D:
	call L_6EE7		;6e6d
L_6E70:
	ret c			;6e70
	push hl			;6e71
	dec hl			;6e72
	ld a,(hl)			;6e73
	ld bc,0ffe0h		;6e74
	add hl,bc			;6e77
	ld b,(hl)			;6e78
	ld c,a			;6e79
	ld a,b			;6e7a
	cp 050h		;6e7b
	jr nc,fm_orden_sigue		;6e7d
	ld a,c			;6e7f
	cp 050h		;6e80
	jp c,L_6DED		;6e82
	inc de			;6e85
	inc de			;6e86
fm_orden_sigue:		; Byte siguiente [b14:63E1]
	inc de			;6e87
	jp L_6DED		;6e88
borde_abajo:		; Abajo [b02:90C0]
	ld a,(hl)			;6e8b
L_6E8C:
	cp 050h		;6e8c
L_6E8E:
	ret nc			;6e8e
L_6E8F:
	call L_6EE7		;6e8f
L_6E92:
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
L_6E9E:
	cp 050h		;6e9e
L_6EA0:
	ret nc			;6ea0
L_6EA1:
	call L_6EE7		;6ea1
L_6EA4:
	ret c			;6ea4
L_6EA5:
	push hl			;6ea5
L_6EA6:
	dec hl			;6ea6
L_6EA7:
	ld a,(hl)			;6ea7
L_6EA8:
	ld bc,0ffe1h		;6ea8
L_6EAB:
	add hl,bc			;6eab
L_6EAC:
	ld c,(hl)			;6eac
L_6EAD:
	ld b,a			;6ead
L_6EAE:
	cp 050h		;6eae
L_6EB0:
	jr nc,L_6EBF		;6eb0
	ld a,c			;6eb2
	cp 050h		;6eb3
	jr nc,L_6EBA		;6eb5
	jp L_6DED		;6eb7
L_6EBA:
	inc de			;6eba
	inc de			;6ebb
	jp L_6DED		;6ebc
L_6EBF:
	ld a,c			;6ebf
L_6EC0:
	cp 050h		;6ec0
L_6EC2:
	jr nc,L_6ECA		;6ec2
L_6EC4:
	inc de			;6ec4
L_6EC5:
	inc de			;6ec5
L_6EC6:
	inc de			;6ec6
L_6EC7:
	jp L_6DED		;6ec7
L_6ECA:
	inc de			;6eca
	jp L_6DED		;6ecb
pinta_casilla:		; Pinta la casilla del mapa DE en la pantalla (0x4F68), con la Y de letras de 0xBC32 guardada 0x1000 mas alla [b02:9103]
	ld a,(de)			;6ece
L_6ECF:
	ld b,a			;6ecf
L_6ED0:
	ex de,hl			;6ed0
L_6ED1:
	ld hl,0cb00h		;6ed1
L_6ED4:
	and a			;6ed4
L_6ED5:
	sbc hl,de		;6ed5
L_6ED7:
	ex de,hl			;6ed7
L_6ED8:
	ld hl,00340h		;6ed8
L_6EDB:
	and a			;6edb
L_6EDC:
	sbc hl,de		;6edc
L_6EDE:
	ld a,h			;6ede
L_6EDF:
	and 003h		;6edf
L_6EE1:
	ld h,a			;6ee1
L_6EE2:
	ld a,b			;6ee2
L_6EE3:
	call letra		;6ee3   ; letra: La letra A en la casilla HL
L_6EE6:
	ret			;6ee6
L_6EE7:
	push hl			;6ee7
L_6EE8:
	push af			;6ee8
L_6EE9:
	ld a,(0bc12h)		;6ee9
L_6EEC:
	ld hl,06f01h		;6eec
L_6EEF:
	add a,l			;6eef
L_6EF0:
	jr nc,L_6EF3		;6ef0
	inc h			;6ef2
L_6EF3:
	ld l,a			;6ef3
L_6EF4:
	ld b,(hl)			;6ef4
L_6EF5:
	pop af			;6ef5
L_6EF6:
	and 0f0h		;6ef6
L_6EF8:
	cp b			;6ef8
L_6EF9:
	jr z,L_6EFE		;6ef9
L_6EFB:
	pop hl			;6efb
L_6EFC:
	and a			;6efc
L_6EFD:
	ret			;6efd
L_6EFE:
	pop hl			;6efe
L_6EFF:
	scf			;6eff
L_6F00:
	ret			;6f00

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6f01..0x6f85  (132 bytes)
DATA_6F01:
	defb 020h,030h,040h,020h,030h,040h,017h,06fh,01eh,06fh,025h,06fh,02ch,06fh,033h,06fh	; 6f01   0@ 0@.o.o%o,o3o
	defb 03ah,06fh,041h,06fh,048h,06fh,041h,002h,002h,060h,061h,062h,063h,081h,002h,002h	; 6f11  :oAoHoA..`abc...
	defb 060h,061h,062h,063h,041h,002h,002h,064h,065h,066h,067h,081h,002h,002h,064h,065h	; 6f21  `abcA..defg...de
	defb 066h,067h,041h,002h,002h,068h,069h,06ah,06bh,081h,002h,002h,068h,069h,06ah,06bh	; 6f31  fgA..hijk...hijk
	defb 041h,002h,002h,06ch,06dh,06eh,06fh,081h,002h,002h,06ch,06dh,06eh,06fh,062h,06fh	; 6f41  A..lmno...lmnobo
	defb 069h,06fh,070h,06fh,077h,06fh,07eh,06fh,05bh,06fh,080h,014h,018h,017h,01dh,015h	; 6f51  iopowo~o[o......
	defb 019h,040h,002h,006h,003h,007h,002h,006h,040h,00ah,00fh,00eh,00bh,00ah,00fh,080h	; 6f61  .@......@.......
	defb 007h,003h,002h,006h,007h,003h,080h,012h,01ah,01eh,01fh,013h,01bh,080h,00ah,00eh	; 6f71  ................
	defb 00bh,00fh,00ah,00eh	; 6f81

; ======================================================================
; CODIGO 0x6f85..0x7155  (464 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== Dibujos hechos de letras =====
; ----------------------------------------------------------------------
dibuja_guion:		; Dibuja un guion de piezas (DE) hasta 0xFF; 0xFE nn nn: llama a otro guion [b02:91BA]
	ld a,(de)			;6f85
L_6F86:
	inc de			;6f86
L_6F87:
	cp 0ffh		;6f87
L_6F89:
	ret z			;6f89
L_6F8A:
	cp 0feh		;6f8a
L_6F8C:
	jr z,guion_llamada		;6f8c
L_6F8E:
	call pieza		;6f8e   ; pieza: Una pieza
L_6F91:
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
L_6FAB:
	jr c,pieza_simple		;6fab
L_6FAD:
	sub 080h		;6fad   ; repetida: fila, sitio en el mapa (0x70C5), dibujo, veces en alto y en ancho
L_6FAF:
	call sitio_en_mapa		;6faf   ; sitio_en_mapa: HL = 0xC000 + fila A * 32 + columna
L_6FB2:
	ld (0bd81h),hl		;6fb2
L_6FB5:
	ld a,(de)			;6fb5
L_6FB6:
	inc de			;6fb6
L_6FB7:
	ld l,a			;6fb7
L_6FB8:
	ld a,(de)			;6fb8
L_6FB9:
	inc de			;6fb9
L_6FBA:
	ld h,a			;6fba
L_6FBB:
	ld (0bd73h),de		;6fbb   ; 0xBD73 bonificacion: decenas
L_6FBF:
	ex de,hl			;6fbf
L_6FC0:
	ld a,(de)			;6fc0   ; bit 0 del primer byte: letras normales (0x4F4D) o las de 0x98 (0x4F5F)
L_6FC1:
	push de			;6fc1
L_6FC2:
	and 001h		;6fc2
L_6FC4:
	and a			;6fc4
L_6FC5:
	jr nz,L_6FCC		;6fc5
	call orden_letras_98		;6fc7   ; orden_letras_98: La misma con la Y de origen 0x98
	jr L_6FCF		;6fca
L_6FCC:
	call orden_letras		;6fcc   ; orden_letras: Copia en 0xBDA0 la orden de 0x4FA5
L_6FCF:
	pop de			;6fcf
L_6FD0:
	ld a,(de)			;6fd0
L_6FD1:
	inc de			;6fd1
L_6FD2:
	and 0f0h		;6fd2
L_6FD4:
	ld (0bc32h),a		;6fd4   ; 0xBC32 Y de las letras en la pagina 3
L_6FD7:
	ld a,(de)			;6fd7
L_6FD8:
	inc de			;6fd8
L_6FD9:
	ld (0bd71h),a		;6fd9   ; 0xBD71 ya ha salido una cifra
L_6FDC:
	ld (0bd75h),a		;6fdc   ; 0xBD75 cifra que gira
L_6FDF:
	ld (0bd85h),a		;6fdf
L_6FE2:
	ld a,(de)			;6fe2
L_6FE3:
	inc de			;6fe3
L_6FE4:
	ld (0bd72h),a		;6fe4   ; 0xBD72 bonificacion: centenas
L_6FE7:
	ld (0bd76h),a		;6fe7
L_6FEA:
	ld (0bd77h),de		;6fea
L_6FEE:
	ld (0bd83h),de		;6fee
L_6FF2:
	jp pieza_filas		;6ff2   ; pieza_filas: Fila a fila
pieza_simple:		; Pieza de una vez: alto, ancho y el dibujo [b02:922A]
	call sitio_en_mapa		;6ff5   ; sitio_en_mapa: HL = 0xC000 + fila A * 32 + columna
L_6FF8:
	ld (0bd81h),hl		;6ff8
L_6FFB:
	ld a,(de)			;6ffb
L_6FFC:
	inc de			;6ffc
L_6FFD:
	ld (0bd71h),a		;6ffd   ; 0xBD71 ya ha salido una cifra
L_7000:
	ld a,(de)			;7000
L_7001:
	inc de			;7001
L_7002:
	ld (0bd72h),a		;7002   ; 0xBD72 bonificacion: centenas
L_7005:
	ld a,(de)			;7005
L_7006:
	inc de			;7006
L_7007:
	ld l,a			;7007
L_7008:
	ld a,(de)			;7008
L_7009:
	inc de			;7009
L_700A:
	ld (0bd73h),de		;700a   ; 0xBD73 bonificacion: decenas
L_700E:
	ld h,a			;700e
L_700F:
	ex de,hl			;700f
L_7010:
	ld a,(de)			;7010
L_7011:
	push de			;7011
L_7012:
	and 001h		;7012
L_7014:
	and a			;7014
L_7015:
	jr nz,L_701C		;7015
L_7017:
	call orden_letras_98		;7017   ; orden_letras_98: La misma con la Y de origen 0x98
L_701A:
	jr L_701F		;701a
L_701C:
	call orden_letras		;701c   ; orden_letras: Copia en 0xBDA0 la orden de 0x4FA5
L_701F:
	pop de			;701f
L_7020:
	ld a,(de)			;7020
L_7021:
	inc de			;7021
L_7022:
	and 0f0h		;7022
L_7024:
	ld (0bc32h),a		;7024   ; 0xBC32 Y de las letras en la pagina 3
L_7027:
	ld a,(de)			;7027
L_7028:
	inc de			;7028
L_7029:
	ld (0bd75h),a		;7029   ; 0xBD75 cifra que gira
L_702C:
	ld (0bd85h),a		;702c
L_702F:
	ld a,(de)			;702f
L_7030:
	inc de			;7030
L_7031:
	ld (0bd76h),a		;7031
L_7034:
	ld (0bd77h),de		;7034
L_7038:
	ld (0bd83h),de		;7038
pieza_filas:		; Fila a fila: las letras del dibujo (0 = hueco) en la pantalla y en el mapa [b02:9271]
	ld hl,(0bd81h)		;703c
L_703F:
	ld a,(0bd72h)		;703f   ; 0xBD72 bonificacion: centenas
L_7042:
	ld b,a			;7042
L_7043:
	ld de,(0bd83h)		;7043
L_7047:
	ld a,(0bd76h)		;7047
L_704A:
	ld c,a			;704a
L_704B:
	ld a,(de)			;704b   ; 0: hueco, no se pinta
L_704C:
	and a			;704c
L_704D:
	jr z,L_705C		;704d
L_704F:
	push hl			;704f
L_7050:
	push de			;7050
L_7051:
	push bc			;7051
L_7052:
	ld hl,(0bd87h)		;7052   ; la casilla de la pantalla
L_7055:
	ld a,(de)			;7055
L_7056:
	call letra		;7056   ; letra: La letra A en la casilla HL
L_7059:
	pop bc			;7059   ; vuelve
L_705A:
	pop de			;705a
L_705B:
	pop hl			;705b
L_705C:
	inc de			;705c   ; letra siguiente del dibujo y casilla siguiente
L_705D:
	inc hl			;705d
L_705E:
	push hl			;705e
L_705F:
	ld hl,(0bd87h)		;705f
L_7062:
	inc hl			;7062
L_7063:
	ld (0bd87h),hl		;7063
L_7066:
	pop hl			;7066
L_7067:
	dec b			;7067   ; quedan columnas?
L_7068:
	jr z,pieza_otra_vez		;7068
L_706A:
	dec c			;706a   ; mas del dibujo en esta fila?
L_706B:
	jr nz,L_704B		;706b
L_706D:
	ld de,(0bd77h)		;706d
L_7071:
	jr L_7043		;7071
pieza_otra_vez:		; Repite el mosaico en ancho o en alto [b02:92A8]
	ld a,(0bd71h)		;7073   ; 0xBD71 ya ha salido una cifra
L_7076:
	dec a			;7076
L_7077:
	ld (0bd71h),a		;7077   ; 0xBD71 ya ha salido una cifra
L_707A:
	and a			;707a
L_707B:
	jr nz,L_7082		;707b
L_707D:
	ld de,(0bd73h)		;707d   ; 0xBD73 bonificacion: decenas
L_7081:
	ret			;7081
L_7082:
	dec c			;7082
L_7083:
	jr z,L_7088		;7083
	inc de			;7085
	jr L_7082		;7086
L_7088:
	ld (0bd83h),de		;7088   ; donde sigue el dibujo
L_708C:
	ld a,(0bd85h)		;708c   ; filas de la repeticion
L_708F:
	dec a			;708f
L_7090:
	ld (0bd85h),a		;7090
L_7093:
	and a			;7093   ; acabadas: vuelve a empezar el dibujo
L_7094:
	jr z,L_70B4		;7094
L_7096:
	ld hl,(0bd81h)		;7096   ; fila siguiente: 32 casillas mas en el mapa...
L_7099:
	push de			;7099
L_709A:
	ld de,00020h		;709a
L_709D:
	add hl,de			;709d
L_709E:
	pop de			;709e
L_709F:
	ld (0bd81h),hl		;709f
L_70A2:
	ld hl,(0bd89h)		;70a2   ; ...y en la pantalla
L_70A5:
	push de			;70a5
L_70A6:
	ld de,00020h		;70a6
L_70A9:
	add hl,de			;70a9
L_70AA:
	pop de			;70aa
L_70AB:
	ld (0bd89h),hl		;70ab
L_70AE:
	ld (0bd87h),hl		;70ae
L_70B1:
	jp pieza_filas		;70b1   ; pieza_filas: Fila a fila
L_70B4:
	ld a,(0bd75h)		;70b4   ; 0xBD75 cifra que gira
L_70B7:
	ld (0bd85h),a		;70b7
L_70BA:
	ld de,(0bd77h)		;70ba
L_70BE:
	ld (0bd83h),de		;70be
L_70C2:
	jp L_7096		;70c2
sitio_en_mapa:		; HL = 0xC000 + fila A * 32 + columna (DE); y su casilla en pantalla en 0xBD87/0xBD89 (con la pagina 0xBD7C) [b02:92FA]
	ld hl,0c000h		;70c5   ; el mapa empieza en 0xC000
L_70C8:
	and a			;70c8
L_70C9:
	ld c,a			;70c9   ; A filas x 32
L_70CA:
	jr z,L_70D5		;70ca
L_70CC:
	ld b,a			;70cc
L_70CD:
	push de			;70cd
L_70CE:
	ld de,00020h		;70ce
fm_instrumento_ptr:		; Su puntero [b14:6423]
	add hl,de			;70d1
L_70D2:
	djnz fm_instrumento_ptr		;70d2
L_70D4:
	pop de			;70d4
L_70D5:
	ld a,(de)			;70d5
L_70D6:
	inc de			;70d6
L_70D7:
	ld b,a			;70d7
L_70D8:
	add a,l			;70d8
L_70D9:
	jr nc,L_70DC		;70d9
	inc h			;70db
L_70DC:
	ld l,a			;70dc   ; + la columna
L_70DD:
	push hl			;70dd
L_70DE:
	ld hl,00000h		;70de   ; la casilla de pantalla: la pagina (0xBD7C) en H
L_70E1:
	ld a,(0bd7ch)		;70e1
L_70E4:
	add a,h			;70e4
L_70E5:
	ld h,a			;70e5
L_70E6:
	ld a,c			;70e6   ; + filas x 32
L_70E7:
	and a			;70e7
L_70E8:
	jr z,L_70F5		;70e8
L_70EA:
	ld c,b			;70ea
L_70EB:
	ld b,a			;70eb
L_70EC:
	push de			;70ec
L_70ED:
	ld de,00020h		;70ed
L_70F0:
	add hl,de			;70f0
L_70F1:
	djnz L_70F0		;70f1
L_70F3:
	pop de			;70f3
L_70F4:
	ld b,c			;70f4
L_70F5:
	ld a,l			;70f5
L_70F6:
	add a,b			;70f6
L_70F7:
	jr nc,L_70FA		;70f7
	inc h			;70f9
L_70FA:
	ld l,a			;70fa
L_70FB:
	ld (0bd89h),hl		;70fb
L_70FE:
	ld (0bd87h),hl		;70fe
L_7101:
	pop hl			;7101
L_7102:
	ret			;7102
dibujo_letras:		; Un dibujo de letras en la casilla HL: byte de cabecera (Y de las letras y juego), alto, ancho y las letras (0 = hueco) [b02:9338]
	ld a,(0bd7ch)		;7103
L_7106:
	ld b,a			;7106
L_7107:
	ld a,h			;7107   ; la pagina (0xBD7C) en H; 0xBD7E sus bits
L_7108:
	add a,b			;7108
L_7109:
	and 00fh		;7109
L_710B:
	ld h,a			;710b
L_710C:
	and 00ch		;710c
L_710E:
	ld (0bd7eh),a		;710e
L_7111:
	ld a,(de)			;7111
L_7112:
	and 0f0h		;7112
L_7114:
	ld (0bc32h),a		;7114   ; 0xBC32 Y de las letras en la pagina 3
L_7117:
	ld a,(de)			;7117
L_7118:
	inc de			;7118
L_7119:
	and 00fh		;7119
L_711B:
	jr nz,L_7122		;711b
L_711D:
	call orden_letras_98		;711d   ; orden_letras_98: La misma con la Y de origen 0x98
L_7120:
	jr L_7125		;7120
L_7122:
	call orden_letras		;7122   ; orden_letras: Copia en 0xBDA0 la orden de 0x4FA5
L_7125:
	ld a,(de)			;7125
L_7126:
	inc de			;7126
L_7127:
	ld b,a			;7127
L_7128:
	ld a,(de)			;7128
L_7129:
	inc de			;7129
L_712A:
	ld (0bd71h),a		;712a   ; 0xBD71 ya ha salido una cifra
L_712D:
	ld a,(0bd71h)		;712d   ; una fila de letras
L_7130:
	ld c,a			;7130
L_7131:
	push hl			;7131
L_7132:
	ld a,(de)			;7132
L_7133:
	and a			;7133
L_7134:
	jr z,L_713D		;7134
L_7136:
	push hl			;7136
L_7137:
	push de			;7137
L_7138:
	call letra		;7138   ; letra: La letra A en la casilla HL
L_713B:
	pop de			;713b
L_713C:
	pop hl			;713c
L_713D:
	inc de			;713d   ; letra y casilla siguientes
L_713E:
	inc hl			;713e
L_713F:
	dec c			;713f   ; el ancho
L_7140:
	jr nz,L_7132		;7140
L_7142:
	pop hl			;7142
L_7143:
	push de			;7143   ; fila siguiente (32 casillas)
L_7144:
	ld de,00020h		;7144   ; fila siguiente (32 casillas)
L_7147:
	add hl,de			;7147
L_7148:
	ld a,h			;7148   ; sin salirse de los 0x400 de la pantalla
L_7149:
	and 003h		;7149
L_714B:
	ld h,a			;714b
L_714C:
	ld a,(0bd7eh)		;714c   ; con la pagina de 0xBD7E
L_714F:
	or h			;714f
L_7150:
	ld h,a			;7150
L_7151:
	pop de			;7151
L_7152:
	djnz L_712D		;7152
L_7154:
	ret			;7154

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7155..0x7158  (3 bytes)
DATA_7155:
	defb 03ah,012h,0bch	; 7155

; ======================================================================
; CODIGO 0x7158..0x715f  (7 bytes)
; ======================================================================


tabla_byte:		; A = (HL + A) [b02:938D]
	add a,l			;7158
L_7159:
	jr nc,tabla_b14_lee		;7159
	inc h			;715b
tabla_b14_lee:		; Lee [b14:658C]
	ld l,a			;715c
L_715D:
	ld a,(hl)			;715d
L_715E:
	ret			;715e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x715f..0x7162  (3 bytes)
DATA_715F:
	defb 03ah,015h,0bch	; 715f

; ======================================================================
; CODIGO 0x7162..0x723b  (217 bytes)
; ======================================================================


tabla_palabra:		; DE = palabra A de la tabla HL [b02:9397]
	add a,a			;7162
L_7163:
	add a,l			;7163
L_7164:
	jr nc,tabla_palabra_b14_lee		;7164
	inc h			;7166
tabla_palabra_b14_lee:		; Lee [b14:6594]
	ld l,a			;7167
L_7168:
	ld e,(hl)			;7168
L_7169:
	inc hl			;7169
L_716A:
	ld d,(hl)			;716a
L_716B:
	ret			;716b
L_716C:
	ld a,001h		;716c
L_716E:
	ld (0bc02h),a		;716e
L_7171:
	call silencio		;7171   ; silencio: Calla todo
L_7174:
	ld hl,0bc3eh		;7174
L_7177:
	ld b,024h		;7177
L_7179:
	ld (hl),000h		;7179
L_717B:
	inc hl			;717b
L_717C:
	djnz L_7179		;717c
L_717E:
	ld hl,0cb00h		;717e
L_7181:
	ld de,01000h		;7181
L_7184:
	ld b,020h		;7184
L_7186:
	ld (hl),032h		;7186
L_7188:
	push hl			;7188
L_7189:
	add hl,de			;7189
L_718A:
	ld (hl),000h		;718a
L_718C:
	pop hl			;718c
L_718D:
	inc hl			;718d
L_718E:
	djnz L_7186		;718e
L_7190:
	call L_725F		;7190
L_7193:
	ld hl,00340h		;7193
L_7196:
	ld (0bc45h),hl		;7196   ; 0xBC45 casilla de pantalla de arriba
L_7199:
	ld hl,0cb00h		;7199
L_719C:
	ld (0bc47h),hl		;719c   ; 0xBC47 sitio en el mapa de arriba
L_719F:
	xor a			;719f
L_71A0:
	ld (0bc41h),a		;71a0   ; 0xBC41 la pantalla ha subido (0) o bajado (1)
L_71A3:
	ld b,01dh		;71a3
L_71A5:
	ld c,008h		;71a5
L_71A7:
	push bc			;71a7
L_71A8:
	call pinta_fila		;71a8   ; pinta_fila: Cada cuadro de scroll pinta una de las 8 tiras de la fila de
L_71AB:
	pop bc			;71ab
L_71AC:
	dec c			;71ac
L_71AD:
	jr nz,L_71A7		;71ad
L_71AF:
	xor a			;71af
L_71B0:
	ld (0bc33h),a		;71b0   ; 0xBC33 tira de la fila que entra (0-8)
L_71B3:
	djnz L_71A5		;71b3
L_71B5:
	ld hl,00380h		;71b5
L_71B8:
	ld (0bc4bh),hl		;71b8   ; 0xBC4B casilla de pantalla de abajo
L_71BB:
	ld hl,0cb40h		;71bb
L_71BE:
	ld (0bc4dh),hl		;71be   ; 0xBC4D sitio en el mapa de abajo
L_71C1:
	xor a			;71c1
L_71C2:
	ld (0bc42h),a		;71c2   ; 0xBC42 filas de scroll
L_71C5:
	ld a,009h		;71c5
L_71C7:
	ld (0bc33h),a		;71c7   ; 0xBC33 tira de la fila que entra (0-8)
L_71CA:
	call L_71D1		;71ca
L_71CD:
	call L_71E7		;71cd
L_71D0:
	ret			;71d0
L_71D1:
	ld a,(0bd34h)		;71d1   ; 0xBD34 fase especial
L_71D4:
	and a			;71d4
L_71D5:
	jr nz,L_71DC		;71d5
L_71D7:
	ld de,00040h		;71d7
L_71DA:
	jr L_71DF		;71da
L_71DC:
	ld de,00050h		;71dc
L_71DF:
	ld hl,08500h		;71df
L_71E2:
	ld b,010h		;71e2
L_71E4:
	jp 08116h		;71e4
L_71E7:
	ld a,(0bc0ch)		;71e7   ; 0xBC0C slot de MSX-MUSIC (0: no hay)
L_71EA:
	and a			;71ea
L_71EB:
	jr z,L_71F2		;71eb
	ld hl,0724dh		;71ed
	jr L_71F5		;71f0
L_71F2:
	ld hl,0723bh		;71f2
L_71F5:
	ld a,(0bc00h)		;71f5   ; 0xBC00 partida de verdad (1) o demo (0)
L_71F8:
	ld b,a			;71f8
L_71F9:
	ld a,(0bc05h)		;71f9   ; 0xBC05 la demo esta en marcha
L_71FC:
	or b			;71fc
L_71FD:
	jr z,L_7228		;71fd
L_71FF:
	ld a,(0bc19h)		;71ff   ; 0xBC19 fase de bonificacion (contrarreloj)
L_7202:
	and a			;7202
L_7203:
	jr nz,L_722B		;7203
L_7205:
	ld a,(0bd34h)		;7205   ; 0xBD34 fase especial
L_7208:
	and a			;7208
L_7209:
	jr nz,L_722F		;7209
L_720B:
	ld a,(0bc12h)		;720b
L_720E:
	inc a			;720e
L_720F:
	add a,a			;720f
L_7210:
	add a,l			;7210
L_7211:
	jr nc,L_7214		;7211
	inc h			;7213
L_7214:
	ld l,a			;7214
L_7215:
	ld e,(hl)			;7215
L_7216:
	inc hl			;7216
L_7217:
	ld d,(hl)			;7217
L_7218:
	ld hl,0a400h		;7218
L_721B:
	ld b,00ch		;721b
L_721D:
	call 08116h		;721d
L_7220:
	call silencio		;7220   ; silencio: Calla todo
L_7223:
	xor a			;7223
L_7224:
	ld (0bc02h),a		;7224
L_7227:
	ret			;7227
L_7228:
	xor a			;7228
L_7229:
	jr L_720F		;7229
L_722B:
	ld a,006h		;722b
	jr L_720F		;722d
L_722F:
	cp 006h		;722f
L_7231:
	jr z,L_7237		;7231
L_7233:
	ld a,007h		;7233
L_7235:
	jr L_720F		;7235
L_7237:
	ld a,008h		;7237
L_7239:
	jr L_720F		;7239

; ----------------------------------------------------------------------
; DATOS sin identificar  0x723b..0x725f  (36 bytes)
DATA_723B:
	defb 030h,001h,03ch,001h,048h,001h,054h,001h,060h,001h,06ch,001h,078h,001h,084h,001h	; 723b  0.<.H.T.`.l.x...
	defb 090h,001h,09ch,001h,0a8h,001h,0b4h,001h,0c0h,001h,0cch,001h,0d8h,001h,0e4h,001h	; 724b  ................
	defb 0f0h,001h,0fch,001h	; 725b

; ======================================================================
; CODIGO 0x725f..0x74cc  (621 bytes)
; ======================================================================


L_725F:
	ld a,(0bc19h)		;725f   ; 0xBC19 fase de bonificacion (contrarreloj)
L_7262:
	and a			;7262
L_7263:
	jr nz,L_7283		;7263
L_7265:
	ld c,000h		;7265
L_7267:
	ld a,(0bc10h)		;7267   ; 0xBC10 fase (0-0x33)
L_726A:
	cp 033h		;726a
L_726C:
	jr z,fase_33		;726c
L_726E:
	cp 032h		;726e
L_7270:
	jr nz,decena		;7270
L_7272:
	ld b,00bh		;7272
L_7274:
	ld a,012h		;7274
L_7276:
	jr L_728D		;7276
fase_33:		; La 0x33 usa los datos de la 0x31 [b02:9411]
	ld a,031h		;7278
decena:		; Decena (C) y fase dentro de ella (B) [b02:9413]
	cp 00ah		;727a
L_727C:
	jr c,L_7289		;727c
L_727E:
	sub 00ah		;727e
L_7280:
	inc c			;7280
L_7281:
	jr decena		;7281
L_7283:
	dec a			;7283
	ld b,a			;7284
	ld a,012h		;7285
	jr L_728D		;7287
L_7289:
	ld b,a			;7289
L_728A:
	ld a,c			;728a
L_728B:
	add a,00dh		;728b
L_728D:
	push bc			;728d
L_728E:
	call 08051h		;728e
L_7291:
	pop bc			;7291
L_7292:
	ld a,b			;7292
L_7293:
	ld hl,09c80h		;7293
L_7296:
	add a,a			;7296
L_7297:
	add a,a			;7297
L_7298:
	call tabla_byte		;7298   ; tabla_byte: A =
L_729B:
	ld b,004h		;729b
L_729D:
	ld a,b			;729d
L_729E:
	dec a			;729e
L_729F:
	ld (0bc15h),a		;729f   ; 0xBC15 tramo del mapa (3 abajo ... 0 arriba)
L_72A2:
	ld a,(hl)			;72a2
L_72A3:
	push bc			;72a3
L_72A4:
	push hl			;72a4
L_72A5:
	call tramo		;72a5   ; tramo: Un tramo
L_72A8:
	pop hl			;72a8
L_72A9:
	pop bc			;72a9
L_72AA:
	inc hl			;72aa
L_72AB:
	ld a,(hl)			;72ab
L_72AC:
	and a			;72ac
L_72AD:
	jr z,mapa_alto		;72ad
L_72AF:
	djnz L_729D		;72af
mapa_alto:		; La fila mas alta: 0xBC4F = (3 - tramos de mas) * 22; encima, una fila de techo 0x32 [b02:9457]
	ld hl,0c000h		;72b1
L_72B4:
	ld a,(0bc15h)		;72b4   ; 0xBC15 tramo del mapa (3 abajo ... 0 arriba)
L_72B7:
	and a			;72b7
L_72B8:
	ld c,a			;72b8
L_72B9:
	jr z,L_72C2		;72b9
L_72BB:
	ld de,002c0h		;72bb
L_72BE:
	ld b,a			;72be
L_72BF:
	add hl,de			;72bf
L_72C0:
	djnz L_72BF		;72c0
L_72C2:
	ld a,003h		;72c2   ; 3 - tramos: las filas que sobran por arriba
L_72C4:
	sub c			;72c4
L_72C5:
	jr z,L_72CE		;72c5
L_72C7:
	ld b,a			;72c7
L_72C8:
	ld c,016h		;72c8   ; 22 filas cada tramo
L_72CA:
	xor a			;72ca
L_72CB:
	add a,c			;72cb
L_72CC:
	djnz L_72CB		;72cc
L_72CE:
	ld (0bc4fh),a		;72ce   ; 0xBC4F fila de arriba del todo del tablero
L_72D1:
	ld a,(0bc15h)		;72d1   ; 0xBC15 tramo del mapa (3 abajo ... 0 arriba)
L_72D4:
	and a			;72d4
L_72D5:
	ret z			;72d5
L_72D6:
	ld de,000c0h		;72d6
L_72D9:
	sbc hl,de		;72d9
L_72DB:
	ld b,0c0h		;72db
L_72DD:
	ld de,01000h		;72dd
L_72E0:
	ld (hl),032h		;72e0   ; casilla de techo
L_72E2:
	push hl			;72e2
L_72E3:
	add hl,de			;72e3   ; y su Y de letras a 0 (0x1000 mas alla)
L_72E4:
	ld (hl),000h		;72e4
L_72E6:
	pop hl			;72e6
L_72E7:
	inc hl			;72e7   ; las 0xC0
L_72E8:
	djnz L_72E0		;72e8
L_72EA:
	ret			;72ea
tramo:		; Un tramo: el guion de piezas de 0x43EB + 2 * A, en 0xC000 + 0x2C0 * tramo [b02:9491]
	ld hl,09c00h		;72eb
L_72EE:
	call tabla_palabra		;72ee   ; tabla_palabra: DE = palabra A de la tabla HL
L_72F1:
	push de			;72f1
L_72F2:
	ld hl,0c000h		;72f2
L_72F5:
	ld a,(0bc15h)		;72f5   ; 0xBC15 tramo del mapa (3 abajo ... 0 arriba)
L_72F8:
	ld de,002c0h		;72f8
L_72FB:
	and a			;72fb
L_72FC:
	jr z,L_7302		;72fc
L_72FE:
	ld b,a			;72fe
L_72FF:
	add hl,de			;72ff
L_7300:
	djnz L_72FF		;7300
L_7302:
	ld (0bc49h),hl		;7302   ; 0xBC49 sitio del tramo en el mapa
L_7305:
	pop de			;7305
tramo_guion:		; Piezas hasta 0xFF; 0xFE nn nn llama a otro guion [b02:94AC]
	ld a,(de)			;7306
L_7307:
	inc de			;7307
L_7308:
	cp 0ffh		;7308
L_730A:
	jp z,objetos_de_fase		;730a   ; objetos_de_fase: Tras el guion del tramo
L_730D:
	cp 0feh		;730d
L_730F:
	jr z,L_7316		;730f
L_7311:
	call tramo_pieza		;7311   ; tramo_pieza: Una pieza del tramo
L_7314:
	jr tramo_guion		;7314
L_7316:
	ld a,(de)			;7316   ; el puntero al guion llamado
L_7317:
	inc de			;7317
L_7318:
	ld l,a			;7318
L_7319:
	ld a,(de)			;7319
L_731A:
	inc de			;731a
L_731B:
	ld h,a			;731b
L_731C:
	push de			;731c   ; guarda donde sigue este
L_731D:
	ex de,hl			;731d
tramo_sub:		; El guion llamado [b02:94C4]
	ld a,(de)			;731e
L_731F:
	inc de			;731f
L_7320:
	cp 0ffh		;7320
L_7322:
	jr z,L_7329		;7322
L_7324:
	call tramo_pieza		;7324   ; tramo_pieza: Una pieza del tramo
L_7327:
	jr tramo_sub		;7327
L_7329:
	pop de			;7329
L_732A:
	jr tramo_guion		;732a
tramo_pieza:		; Una pieza del tramo (como 0x6FA9, pero solo en el mapa: casilla y Y de letras 0x1000 mas alla) [b02:94D2]
	cp 080h		;732c
L_732E:
	jr c,tramo_pieza_simple		;732e
L_7330:
	sub 080h		;7330
L_7332:
	call sitio_en_tramo		;7332   ; sitio_en_tramo: HL = 0xBC49 + fila * 32 + columna
L_7335:
	ld (0bd81h),hl		;7335
L_7338:
	ld a,(de)			;7338
L_7339:
	inc de			;7339
L_733A:
	ld l,a			;733a
L_733B:
	ld a,(de)			;733b
L_733C:
	inc de			;733c
L_733D:
	ld h,a			;733d
L_733E:
	ld (0bd73h),de		;733e   ; 0xBD73 bonificacion: decenas
L_7342:
	ex de,hl			;7342
L_7343:
	ld a,(de)			;7343
L_7344:
	ld (0bc32h),a		;7344   ; 0xBC32 Y de las letras en la pagina 3
L_7347:
	inc de			;7347
L_7348:
	ld a,(de)			;7348
L_7349:
	inc de			;7349
L_734A:
	ld (0bd71h),a		;734a   ; 0xBD71 ya ha salido una cifra
L_734D:
	ld (0bd75h),a		;734d   ; 0xBD75 cifra que gira
L_7350:
	ld (0bd85h),a		;7350
L_7353:
	ld a,(de)			;7353
L_7354:
	inc de			;7354
L_7355:
	ld (0bd72h),a		;7355   ; 0xBD72 bonificacion: centenas
L_7358:
	ld (0bd76h),a		;7358
L_735B:
	ld (0bd77h),de		;735b
L_735F:
	ld (0bd83h),de		;735f
L_7363:
	jp tramo_filas		;7363   ; tramo_filas: Fila a fila
tramo_pieza_simple:		; Pieza de una vez [b02:950C]
	call sitio_en_tramo		;7366   ; sitio_en_tramo: HL = 0xBC49 + fila * 32 + columna
L_7369:
	ld (0bd81h),hl		;7369
L_736C:
	ld a,(de)			;736c
L_736D:
	inc de			;736d
L_736E:
	ld (0bd71h),a		;736e   ; 0xBD71 ya ha salido una cifra
L_7371:
	ld a,(de)			;7371
L_7372:
	inc de			;7372
L_7373:
	ld (0bd72h),a		;7373   ; 0xBD72 bonificacion: centenas
L_7376:
	ld a,(de)			;7376
L_7377:
	inc de			;7377
L_7378:
	ld l,a			;7378
L_7379:
	ld a,(de)			;7379
L_737A:
	inc de			;737a
L_737B:
	ld (0bd73h),de		;737b   ; 0xBD73 bonificacion: decenas
L_737F:
	ld h,a			;737f
L_7380:
	ex de,hl			;7380
L_7381:
	ld a,(de)			;7381
L_7382:
	inc de			;7382
L_7383:
	ld (0bc32h),a		;7383   ; 0xBC32 Y de las letras en la pagina 3
L_7386:
	ld a,(de)			;7386
L_7387:
	inc de			;7387
L_7388:
	ld (0bd75h),a		;7388   ; 0xBD75 cifra que gira
L_738B:
	ld (0bd85h),a		;738b
L_738E:
	ld a,(de)			;738e
L_738F:
	inc de			;738f
L_7390:
	ld (0bd76h),a		;7390
L_7393:
	ld (0bd77h),de		;7393
L_7397:
	ld (0bd83h),de		;7397
tramo_filas:		; Fila a fila [b02:9541]
	ld hl,(0bd81h)		;739b
L_739E:
	ld a,(0bd72h)		;739e   ; 0xBD72 bonificacion: centenas
L_73A1:
	ld b,a			;73a1
L_73A2:
	ld de,(0bd83h)		;73a2
L_73A6:
	ld a,(0bd76h)		;73a6
L_73A9:
	ld c,a			;73a9
L_73AA:
	ld a,(de)			;73aa   ; 0: hueco
L_73AB:
	and a			;73ab
L_73AC:
	jr z,L_73BD		;73ac
L_73AE:
	ld hl,(0bd87h)		;73ae   ; la letra al mapa
L_73B1:
	ld a,(de)			;73b1
L_73B2:
	ld (hl),a			;73b2
L_73B3:
	push hl			;73b3
L_73B4:
	ld a,h			;73b4   ; y su Y de letras 0x1000 mas alla
L_73B5:
	add a,010h		;73b5
L_73B7:
	ld h,a			;73b7
L_73B8:
	ld a,(0bc32h)		;73b8   ; 0xBC32 Y de las letras en la pagina 3
L_73BB:
	ld (hl),a			;73bb
L_73BC:
	pop hl			;73bc
L_73BD:
	inc de			;73bd   ; siguiente
L_73BE:
	inc hl			;73be
L_73BF:
	push hl			;73bf
L_73C0:
	ld hl,(0bd87h)		;73c0
L_73C3:
	inc hl			;73c3
L_73C4:
	ld (0bd87h),hl		;73c4
L_73C7:
	pop hl			;73c7
L_73C8:
	dec b			;73c8   ; quedan columnas?
L_73C9:
	jr z,L_73D4		;73c9
L_73CB:
	dec c			;73cb   ; mas del dibujo en esta fila?
L_73CC:
	jr nz,L_73AA		;73cc
L_73CE:
	ld de,(0bd77h)		;73ce
L_73D2:
	jr L_73A2		;73d2
L_73D4:
	ld a,(0bd71h)		;73d4   ; 0xBD71 ya ha salido una cifra
L_73D7:
	dec a			;73d7
L_73D8:
	ld (0bd71h),a		;73d8   ; 0xBD71 ya ha salido una cifra
L_73DB:
	and a			;73db
L_73DC:
	jr nz,L_73E3		;73dc
L_73DE:
	ld de,(0bd73h)		;73de   ; 0xBD73 bonificacion: decenas
L_73E2:
	ret			;73e2
L_73E3:
	dec c			;73e3
L_73E4:
	jr z,L_73E9		;73e4
L_73E6:
	inc de			;73e6
L_73E7:
	jr L_73E3		;73e7
L_73E9:
	ld (0bd83h),de		;73e9
L_73ED:
	ld a,(0bd85h)		;73ed
L_73F0:
	dec a			;73f0
L_73F1:
	ld (0bd85h),a		;73f1
L_73F4:
	and a			;73f4
L_73F5:
	jr z,L_7415		;73f5
L_73F7:
	ld hl,(0bd81h)		;73f7
L_73FA:
	push de			;73fa
L_73FB:
	ld de,00020h		;73fb
L_73FE:
	add hl,de			;73fe
L_73FF:
	pop de			;73ff
L_7400:
	ld (0bd81h),hl		;7400
L_7403:
	ld hl,(0bd89h)		;7403
L_7406:
	push de			;7406
L_7407:
	ld de,00020h		;7407
L_740A:
	add hl,de			;740a
L_740B:
	pop de			;740b
L_740C:
	ld (0bd89h),hl		;740c
L_740F:
	ld (0bd87h),hl		;740f
L_7412:
	jp tramo_filas		;7412   ; tramo_filas: Fila a fila
L_7415:
	ld a,(0bd75h)		;7415   ; 0xBD75 cifra que gira
L_7418:
	ld (0bd85h),a		;7418
L_741B:
	ld de,(0bd77h)		;741b
L_741F:
	ld (0bd83h),de		;741f
L_7423:
	jp L_73F7		;7423
sitio_en_tramo:		; HL = 0xBC49 + fila * 32 + columna [b02:95CC]
	ld hl,(0bc49h)		;7426   ; 0xBC49 sitio del tramo en el mapa
L_7429:
	and a			;7429
L_742A:
	ld c,a			;742a
L_742B:
	jr z,L_7436		;742b
L_742D:
	ld b,a			;742d
L_742E:
	push de			;742e
L_742F:
	ld de,00020h		;742f
L_7432:
	add hl,de			;7432
L_7433:
	djnz L_7432		;7433
L_7435:
	pop de			;7435
L_7436:
	ld a,(de)			;7436
L_7437:
	inc de			;7437
L_7438:
	ld b,a			;7438
L_7439:
	add a,l			;7439
L_743A:
	jr nc,L_743D		;743a
	inc h			;743c
L_743D:
	ld l,a			;743d
L_743E:
	ld (0bd89h),hl		;743e
L_7441:
	ld (0bd87h),hl		;7441
L_7444:
	ret			;7444

; ----------------------------------------------------------------------
; ===== Pintar lo que entra con el scroll =====
; ----------------------------------------------------------------------
pinta_fila:		; Cada cuadro de scroll pinta una de las 8 tiras de la fila de casillas que entra (0xBC33 cuenta) [b02:95EB]
	ld a,(0bc33h)		;7445   ; 0xBC33 tira de la fila que entra (0-8)
L_7448:
	cp 008h		;7448
L_744A:
	ret nc			;744a
L_744B:
	inc a			;744b
L_744C:
	ld (0bc33h),a		;744c   ; 0xBC33 tira de la fila que entra (0-8)
L_744F:
	call orden_letras		;744f   ; orden_letras: Copia en 0xBDA0 la orden de 0x4FA5
L_7452:
	ld a,(0bc41h)		;7452   ; 0xBC41 la pantalla ha subido (0) o bajado (1)
L_7455:
	and a			;7455
L_7456:
	jr z,L_7471		;7456
pinta_fila_arriba:		; Bajando: la fila de arriba, de 0xBC45 y 0xBC47 [b02:9617]
	ld a,(0bc33h)		;7458   ; subiendo (0xBC41): la fila de abajo, de 0xBC4B (pantalla) y 0xBC4D (mapa)
L_745B:
	push ix		;745b
L_745D:
	ld hl,(0bc4bh)		;745d   ; 0xBC4B casilla de pantalla de abajo
L_7460:
	dec a			;7460
L_7461:
	and a			;7461
L_7462:
	jr z,L_746B		;7462
L_7464:
	ld de,00004h		;7464
L_7467:
	ld b,a			;7467
L_7468:
	add hl,de			;7468
L_7469:
	djnz L_7468		;7469
L_746B:
	push hl			;746b
L_746C:
	ld hl,(0bc4dh)		;746c   ; 0xBC4D sitio en el mapa de abajo
L_746F:
	jr pinta_tira		;746f
L_7471:
	ld a,(0bc33h)		;7471   ; 0xBC33 tira de la fila que entra (0-8)
L_7474:
	push ix		;7474
L_7476:
	ld hl,(0bc45h)		;7476   ; 0xBC45 casilla de pantalla de arriba
L_7479:
	dec a			;7479
L_747A:
	and a			;747a
L_747B:
	jr z,L_7484		;747b
L_747D:
	ld de,00004h		;747d
L_7480:
	ld b,a			;7480
L_7481:
	add hl,de			;7481
L_7482:
	djnz L_7481		;7482
L_7484:
	push hl			;7484
L_7485:
	ld hl,(0bc47h)		;7485   ; 0xBC47 sitio en el mapa de arriba
pinta_tira:		; Cuatro casillas de la tira (0xBC33) con su Y de letras (0x1000 mas alla, por IX) [b02:962E]
	ld de,00004h		;7488
L_748B:
	ld a,(0bc33h)		;748b   ; 0xBC33 tira de la fila que entra (0-8)
L_748E:
	dec a			;748e
L_748F:
	and a			;748f
L_7490:
	jr z,L_7496		;7490
L_7492:
	ld b,a			;7492
L_7493:
	add hl,de			;7493
L_7494:
	djnz L_7493		;7494
L_7496:
	ex de,hl			;7496   ; HL = casilla de la pantalla
L_7497:
	pop hl			;7497
L_7498:
	push de			;7498
L_7499:
	ld a,d			;7499   ; IX = su Y de letras (0x1000 mas alla)
L_749A:
	add a,010h		;749a
L_749C:
	ld d,a			;749c
L_749D:
	push de			;749d
L_749E:
	pop ix		;749e
L_74A0:
	pop de			;74a0
L_74A1:
	ld b,004h		;74a1   ; cuatro casillas
L_74A3:
	ld a,d			;74a3   ; fuera del mapa (por debajo de 0xC000): casillas de techo 0x32
L_74A4:
	cp 0c0h		;74a4   ; fuera del mapa?
L_74A6:
	jr c,pinta_techo		;74a6
L_74A8:
	ld a,(ix+000h)		;74a8
L_74AB:
	ld (0bc32h),a		;74ab   ; 0xBC32 Y de las letras en la pagina 3
L_74AE:
	ld a,(de)			;74ae
L_74AF:
	call letra		;74af   ; letra: La letra A en la casilla HL
L_74B2:
	inc hl			;74b2
L_74B3:
	inc de			;74b3
L_74B4:
	inc ix		;74b4
L_74B6:
	djnz L_74A8		;74b6
L_74B8:
	pop ix		;74b8
L_74BA:
	jr $+66		;74ba   ; salta la depuracion de b02:9672
pinta_techo:		; Cuatro casillas de techo [b02:9662]
	xor a			;74bc
L_74BD:
	ld (0bc32h),a		;74bd   ; 0xBC32 Y de las letras en la pagina 3
L_74C0:
	ld a,032h		;74c0
L_74C2:
	call letra		;74c2   ; letra: La letra A en la casilla HL
L_74C5:
	inc hl			;74c5
L_74C6:
	djnz L_74C0		;74c6
L_74C8:
	pop ix		;74c8
L_74CA:
	jr $+50		;74ca   ; salta la depuracion

; ----------------------------------------------------------------------
; DATOS sin identificar  0x74cc..0x74fc  (48 bytes)
DATA_74CC:
	defb 0cdh,05fh,04fh,0afh,032h,032h,0bch,02ah,045h,0bch,07ch,0d6h,0dbh,067h,03ah,048h	; 74cc  ._O.22.*E.|..g:H
	defb 0bch,0e6h,00fh,0cdh,068h,04fh,023h,03ah,047h,0bch,0e6h,0f0h,0cbh,03fh,0cbh,03fh	; 74dc  ....hO#:G....?.?
	defb 0cbh,03fh,0cbh,03fh,0cdh,068h,04fh,023h,03ah,047h,0bch,0e6h,00fh,0cdh,068h,04fh	; 74ec  .?.?.hO#:G....hO

; ======================================================================
; CODIGO 0x74fc..0x75d8  (220 bytes)
; ======================================================================


fila_hecha:		; Al acabar las 8 tiras: los punteros de arriba y abajo una fila (32 casillas) mas alla, dando la vuelta a los 0x400 de la pantalla [b02:96A2]
	ld a,(0bc33h)		;74fc   ; 0xBC33 tira de la fila que entra (0-8)
L_74FF:
	cp 008h		;74ff
L_7501:
	ret nz			;7501
L_7502:
	inc a			;7502
L_7503:
	ld (0bc33h),a		;7503   ; 0xBC33 tira de la fila que entra (0-8)
L_7506:
	ld a,(0bc41h)		;7506   ; 0xBC41 la pantalla ha subido (0) o bajado (1)
L_7509:
	and a			;7509
L_750A:
	jr z,fila_hecha_bajando		;750a
L_750C:
	ld a,(0bc42h)		;750c   ; 0xBC42 filas de scroll
L_750F:
	dec a			;750f
L_7510:
	ld (0bc42h),a		;7510   ; 0xBC42 filas de scroll
L_7513:
	ld hl,(0bc4bh)		;7513   ; 0xBC4B casilla de pantalla de abajo
L_7516:
	ld de,00020h		;7516
L_7519:
	add hl,de			;7519
L_751A:
	ld a,h			;751a
L_751B:
	cp 004h		;751b
L_751D:
	jr nz,L_7522		;751d
	ld hl,00000h		;751f
L_7522:
	ld (0bc4bh),hl		;7522   ; 0xBC4B casilla de pantalla de abajo
L_7525:
	ld hl,(0bc45h)		;7525   ; 0xBC45 casilla de pantalla de arriba
L_7528:
	ld de,00020h		;7528
L_752B:
	add hl,de			;752b
L_752C:
	ld a,h			;752c
L_752D:
	cp 004h		;752d
L_752F:
	jr nz,L_7534		;752f
	ld hl,00000h		;7531
L_7534:
	ld (0bc45h),hl		;7534   ; 0xBC45 casilla de pantalla de arriba
L_7537:
	jr punteros_mapa		;7537
fila_hecha_bajando:		; Bajando, una fila menos [b02:96DF]
	ld a,(0bc42h)		;7539   ; 0xBC42 filas de scroll
L_753C:
	inc a			;753c
L_753D:
	ld (0bc42h),a		;753d   ; 0xBC42 filas de scroll
L_7540:
	ld hl,(0bc45h)		;7540   ; 0xBC45 casilla de pantalla de arriba
L_7543:
	ld de,0ffe0h		;7543
L_7546:
	add hl,de			;7546
L_7547:
	ld a,h			;7547
L_7548:
	cp 0ffh		;7548
L_754A:
	jr nz,L_754F		;754a
L_754C:
	ld hl,003e0h		;754c
L_754F:
	ld (0bc45h),hl		;754f   ; 0xBC45 casilla de pantalla de arriba
L_7552:
	ld hl,(0bc4bh)		;7552   ; 0xBC4B casilla de pantalla de abajo
L_7555:
	ld de,0ffe0h		;7555
L_7558:
	add hl,de			;7558
L_7559:
	ld a,h			;7559
L_755A:
	cp 0ffh		;755a
L_755C:
	jr nz,L_7561		;755c
L_755E:
	ld hl,003e0h		;755e
L_7561:
	ld (0bc4bh),hl		;7561   ; 0xBC4B casilla de pantalla de abajo
punteros_mapa:		; Los punteros del mapa (0xBC4D, 0xBC47), una fila arriba o abajo [b02:970A]
	ld a,(0bc41h)		;7564   ; 0xBC41 la pantalla ha subido (0) o bajado (1)
L_7567:
	and a			;7567
L_7568:
	jr z,L_757F		;7568
L_756A:
	ld hl,(0bc4dh)		;756a   ; 0xBC4D sitio en el mapa de abajo
L_756D:
	ld de,00020h		;756d
L_7570:
	add hl,de			;7570
L_7571:
	ld (0bc4dh),hl		;7571   ; 0xBC4D sitio en el mapa de abajo
L_7574:
	ld hl,(0bc47h)		;7574   ; 0xBC47 sitio en el mapa de arriba
L_7577:
	ld de,00020h		;7577
L_757A:
	add hl,de			;757a
L_757B:
	ld (0bc47h),hl		;757b   ; 0xBC47 sitio en el mapa de arriba
L_757E:
	ret			;757e
L_757F:
	ld hl,(0bc47h)		;757f   ; 0xBC47 sitio en el mapa de arriba
L_7582:
	ld de,0ffe0h		;7582
L_7585:
	add hl,de			;7585
L_7586:
	ld (0bc47h),hl		;7586   ; 0xBC47 sitio en el mapa de arriba
L_7589:
	ld hl,(0bc4dh)		;7589   ; 0xBC4D sitio en el mapa de abajo
L_758C:
	ld de,0ffe0h		;758c
L_758F:
	add hl,de			;758f
L_7590:
	ld (0bc4dh),hl		;7590   ; 0xBC4D sitio en el mapa de abajo
L_7593:
	ret			;7593
objetos_de_fase:		; Tras el guion del tramo: los objetos de 0xCF00 (tipo, color, fila, columna) hasta 0xFF [b02:973A]
	ld iy,0cf00h		;7594   ; 0xCF00 objetos (16 x 16 bytes)
L_7598:
	ld a,(de)			;7598   ; 0xFF: no hay mas objetos
L_7599:
	inc de			;7599
L_759A:
	cp 0ffh		;759a
L_759C:
	jp z,enemigos_de_fase		;759c   ; enemigos_de_fase: Los enemigos de 0xCC00
L_759F:
	ld (iy+004h),a		;759f   ; tipo
L_75A2:
	ld a,(de)			;75a2
L_75A3:
	inc de			;75a3
L_75A4:
	ld (iy+003h),a		;75a4   ; color
L_75A7:
	ld a,(de)			;75a7
L_75A8:
	inc de			;75a8
L_75A9:
	ld (iy+008h),a		;75a9   ; fila
L_75AC:
	ld c,a			;75ac
L_75AD:
	ld a,(de)			;75ad   ; columna (5 bits) * 8 = X
L_75AE:
	and 01fh		;75ae
L_75B0:
	rlca			;75b0
L_75B1:
	rlca			;75b1
L_75B2:
	rlca			;75b2
L_75B3:
	ld (iy+001h),a		;75b3
L_75B6:
	push de			;75b6
L_75B7:
	ld hl,0cb00h		;75b7   ; el sitio en el mapa: 0xCB00 - fila * 32 + columna (+6, +7)
L_75BA:
	ld de,0ffe0h		;75ba   ; las filas hacia arriba desde la de abajo del todo
L_75BD:
	ld a,c			;75bd   ; fila
L_75BE:
	and a			;75be
L_75BF:
	jr z,L_75C5		;75bf
L_75C1:
	ld b,a			;75c1
L_75C2:
	add hl,de			;75c2
L_75C3:
	djnz L_75C2		;75c3
L_75C5:
	pop de			;75c5   ; + la columna (byte siguiente)
L_75C6:
	ld a,(de)			;75c6
L_75C7:
	inc de			;75c7
L_75C8:
	add a,l			;75c8
L_75C9:
	ld l,a			;75c9
L_75CA:
	ld (iy+006h),l		;75ca   ; el sitio en el mapa (+6, +7)
L_75CD:
	ld (iy+007h),h		;75cd
L_75D0:
	ld bc,00010h		;75d0   ; objeto siguiente (16 bytes)
L_75D3:
	add iy,bc		;75d3
L_75D5:
	jp L_7598		;75d5

; ----------------------------------------------------------------------
; DATOS sin identificar  0x75d8..0x75e0  (8 bytes)
DATA_75D8:
	defb 0c0h,0ffh,070h,001h,020h,002h,0d0h,002h	; 75d8  ..p. ...

; ======================================================================
; CODIGO 0x75e0..0x7905  (805 bytes)
; ======================================================================


enemigos_de_fase:		; Los enemigos de 0xCC00 (32 bytes): tipo, color, Y y X, hasta 0xFF; en la fase especial no [b02:9786]
	ld a,(0bd34h)		;75e0   ; 0xBD34 fase especial
L_75E3:
	and a			;75e3
L_75E4:
	jr nz,especial_objetos		;75e4
L_75E6:
	ld iy,0cc00h		;75e6   ; 0xCC00 objetos (16 x 32 bytes)
L_75EA:
	ld b,000h		;75ea
L_75EC:
	ld a,(de)			;75ec   ; 0xFF: no hay mas enemigos
L_75ED:
	cp 0ffh		;75ed
L_75EF:
	jr z,L_7611		;75ef
L_75F1:
	ld (iy+004h),a		;75f1   ; tipo
L_75F4:
	inc de			;75f4
L_75F5:
	ld a,(de)			;75f5   ; color
L_75F6:
	inc de			;75f6
L_75F7:
	ld (iy+003h),a		;75f7
L_75FA:
	ld a,(de)			;75fa   ; Y
L_75FB:
	inc de			;75fb
L_75FC:
	ld (iy+00ch),a		;75fc
L_75FF:
	ld a,(de)			;75ff   ; X
L_7600:
	inc de			;7600
L_7601:
	ld (iy+00bh),a		;7601
L_7604:
	ld (iy+00fh),b		;7604   ; su numero
L_7607:
	push de			;7607
L_7608:
	ld de,00020h		;7608
L_760B:
	add iy,de		;760b
L_760D:
	pop de			;760d
L_760E:
	inc b			;760e
L_760F:
	jr L_75EC		;760f
L_7611:
	ret			;7611
especial_objetos:		; Fase especial: el tipo en el objeto 0xDCE0 (y en la 6, el 7 en 0xE840) [b02:97B8]
	ld iy,0dce0h		;7612   ; la pieza del jefe: tipo A
L_7616:
	ld (iy+004h),a		;7616
L_7619:
	cp 006h		;7619   ; el 6 tiene otra pieza, la 7, 0x60 mas alla
L_761B:
	ret nz			;761b
L_761C:
	inc a			;761c
L_761D:
	ld de,00060h		;761d
L_7620:
	add iy,de		;7620
L_7622:
	ld (iy+004h),a		;7622
L_7625:
	ret			;7625
L_7626:
	push af			;7626
L_7627:
	ld hl,0dc00h		;7627   ; 0xDC00 objetos-sprite (32 x 16 bytes)
L_762A:
	ld de,0cf80h		;762a
L_762D:
	ld bc,00040h		;762d
L_7630:
	call 0005ch		;7630   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_7633:
	ld hl,0dc00h		;7633   ; 0xDC00 objetos-sprite (32 x 16 bytes)
L_7636:
	ld b,040h		;7636
L_7638:
	ld (hl),000h		;7638
L_763A:
	inc hl			;763a
L_763B:
	djnz L_7638		;763b
L_763D:
	xor a			;763d
L_763E:
	ld (0bd7ch),a		;763e
L_7641:
	ld a,(0bc78h)		;7641   ; 0xBC78 R#23: scroll vertical
L_7644:
	add a,0ech		;7644
L_7646:
	ld hl,0bc80h		;7646   ; 0xBC80 atributos de los sprites
L_7649:
	ld de,00004h		;7649
L_764C:
	ld b,020h		;764c
L_764E:
	ld (hl),a			;764e
L_764F:
	add hl,de			;764f
L_7650:
	djnz L_764E		;7650
L_7652:
	call L_532D		;7652
L_7655:
	ld hl,07931h		;7655
L_7658:
	ld de,0bda0h		;7658   ; 0xBDA0 orden del VDP (R#32-R#46)
L_765B:
	ld bc,0000fh		;765b
L_765E:
	ldir		;765e
L_7660:
	ld b,020h		;7660
L_7662:
	call orden_vdp		;7662   ; orden_vdp: Manda al VDP la orden de 0xBDA0 desde el registro B
L_7665:
	pop af			;7665
L_7666:
	and a			;7666
L_7667:
	ret z			;7667
L_7668:
	ld hl,(0bc45h)		;7668   ; 0xBC45 casilla de pantalla de arriba
L_766B:
	ld de,00104h		;766b
L_766E:
	add hl,de			;766e
L_766F:
	ld a,h			;766f
L_7670:
	and 003h		;7670
L_7672:
	ld h,a			;7672
L_7673:
	ld (0bd80h),hl		;7673
L_7676:
	call orden_letras_98		;7676   ; orden_letras_98: La misma con la Y de origen 0x98
L_7679:
	ld de,00162h		;7679
L_767C:
	call en_ventana		;767c   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
L_767F:
	ld a,h			;767f
L_7680:
	rrca			;7680
L_7681:
	rr l		;7681
L_7683:
	rrca			;7683
L_7684:
	rr l		;7684
L_7686:
	ld a,(0bc78h)		;7686   ; 0xBC78 R#23: scroll vertical
L_7689:
	ld b,a			;7689
L_768A:
	ld a,l			;768a
L_768B:
	sub b			;768b
L_768C:
	sub 008h		;768c
L_768E:
	ld (ix+000h),a		;768e
L_7691:
	ld (ix+001h),030h		;7691
L_7695:
	ld a,0c0h		;7695
L_7697:
	ld (0bc32h),a		;7697   ; 0xBC32 Y de las letras en la pagina 3
L_769A:
	ld hl,(0bd80h)		;769a
L_769D:
	ld (0bd82h),hl		;769d
L_76A0:
	ld c,013h		;76a0
L_76A2:
	ld b,012h		;76a2
L_76A4:
	ld a,032h		;76a4
L_76A6:
	call letra		;76a6   ; letra: La letra A en la casilla HL
L_76A9:
	inc hl			;76a9
L_76AA:
	djnz L_76A4		;76aa
L_76AC:
	ld hl,(0bd82h)		;76ac
L_76AF:
	ld de,00020h		;76af
L_76B2:
	add hl,de			;76b2
L_76B3:
	ld a,h			;76b3
L_76B4:
	and 003h		;76b4
L_76B6:
	ld h,a			;76b6
L_76B7:
	ld (0bd82h),hl		;76b7
L_76BA:
	dec c			;76ba
L_76BB:
	jr nz,L_76A2		;76bb
L_76BD:
	xor a			;76bd
L_76BE:
	ld (0bc32h),a		;76be   ; 0xBC32 Y de las letras en la pagina 3
L_76C1:
	ld hl,(0bd80h)		;76c1
L_76C4:
	ld b,011h		;76c4
L_76C6:
	ld a,042h		;76c6
L_76C8:
	call letra		;76c8   ; letra: La letra A en la casilla HL
L_76CB:
	inc hl			;76cb
L_76CC:
	djnz L_76C6		;76cc
L_76CE:
	ld b,012h		;76ce
L_76D0:
	ld de,00020h		;76d0
L_76D3:
	ld a,042h		;76d3
L_76D5:
	call letra		;76d5   ; letra: La letra A en la casilla HL
L_76D8:
	add hl,de			;76d8
L_76D9:
	ld a,h			;76d9
L_76DA:
	and 003h		;76da
L_76DC:
	ld h,a			;76dc
L_76DD:
	djnz L_76D3		;76dd
L_76DF:
	ld b,011h		;76df
L_76E1:
	ld a,042h		;76e1
L_76E3:
	call letra		;76e3   ; letra: La letra A en la casilla HL
L_76E6:
	dec hl			;76e6
L_76E7:
	djnz L_76E1		;76e7
L_76E9:
	ld b,012h		;76e9
L_76EB:
	ld de,0ffe0h		;76eb
L_76EE:
	ld a,042h		;76ee
L_76F0:
	call letra		;76f0   ; letra: La letra A en la casilla HL
L_76F3:
	and a			;76f3
L_76F4:
	add hl,de			;76f4
L_76F5:
	ld a,h			;76f5
L_76F6:
	and 003h		;76f6
L_76F8:
	ld h,a			;76f8
L_76F9:
	djnz L_76EE		;76f9
L_76FB:
	ld de,00069h		;76fb
L_76FE:
	call en_ventana		;76fe   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
L_7701:
	ld a,07bh		;7701
L_7703:
	call letra		;7703   ; letra: La letra A en la casilla HL
L_7706:
	ld a,(0bc09h)		;7706   ; 0xBC09 modo: 0 = 1P, 1 = 2P
L_7709:
	and a			;7709
L_770A:
	jr z,L_7712		;770a
	inc hl			;770c
	ld a,045h		;770d
	call letra		;770f   ; letra: La letra A en la casilla HL
L_7712:
	ld a,0c0h		;7712
L_7714:
	ld (0bc32h),a		;7714   ; 0xBC32 Y de las letras en la pagina 3
L_7717:
	ld de,00062h		;7717
L_771A:
	call en_ventana		;771a   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
L_771D:
	ld de,07925h		;771d
L_7720:
	call L_4FBC		;7720
L_7723:
	ld hl,(0bd80h)		;7723
L_7726:
	ld de,000a2h		;7726
L_7729:
	add hl,de			;7729
L_772A:
	ld a,h			;772a
L_772B:
	and 003h		;772b
L_772D:
	ld h,a			;772d
L_772E:
	ld de,0794fh		;772e
L_7731:
	call L_4FBC		;7731
L_7734:
	ld de,00146h		;7734
L_7737:
	call en_ventana		;7737   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
L_773A:
	ld de,07956h		;773a
L_773D:
	call L_4FBC		;773d
L_7740:
	ld a,(0bc19h)		;7740   ; 0xBC19 fase de bonificacion (contrarreloj)
L_7743:
	and a			;7743
L_7744:
	jr z,L_774B		;7744
	ld de,0796fh		;7746
	jr L_775A		;7749
L_774B:
	ld a,(0bc12h)		;774b
L_774E:
	ld hl,0795bh		;774e
L_7751:
	add a,a			;7751
L_7752:
	add a,l			;7752
L_7753:
	jr nz,L_7756		;7753
	inc h			;7755
L_7756:
	ld l,a			;7756
L_7757:
	ld e,(hl)			;7757
L_7758:
	inc hl			;7758
L_7759:
	ld d,(hl)			;7759
L_775A:
	ld hl,(0bd80h)		;775a
L_775D:
	ld bc,00022h		;775d
L_7760:
	add hl,bc			;7760
L_7761:
	ld a,h			;7761
L_7762:
	and 003h		;7762
L_7764:
	ld h,a			;7764
L_7765:
	call L_4FBC		;7765
L_7768:
	ld de,000a8h		;7768
L_776B:
	call en_ventana		;776b   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
L_776E:
	ld de,0bd00h		;776e   ; 0xBD00 puntuacion en cifras (8)
L_7771:
	ld b,008h		;7771
L_7773:
	ld a,(de)			;7773
L_7774:
	call letra		;7774   ; letra: La letra A en la casilla HL
L_7777:
	inc hl			;7777
L_7778:
	inc de			;7778
L_7779:
	djnz L_7773		;7779
L_777B:
	ld de,0006ch		;777b
L_777E:
	call en_ventana		;777e   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
L_7781:
	ld a,(0bc11h)		;7781   ; 0xBC11 vidas de reserva (BCD)
L_7784:
	push af			;7784
L_7785:
	and 0f0h		;7785
L_7787:
	rrca			;7787
L_7788:
	rrca			;7788
L_7789:
	rrca			;7789
L_778A:
	rrca			;778a
L_778B:
	call letra		;778b   ; letra: La letra A en la casilla HL
L_778E:
	pop af			;778e
L_778F:
	and 00fh		;778f
L_7791:
	inc hl			;7791
L_7792:
	call letra		;7792   ; letra: La letra A en la casilla HL
L_7795:
	ld de,000e2h		;7795
L_7798:
	call en_ventana		;7798   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
L_779B:
	ld de,0792ch		;779b
L_779E:
	call L_4FBC		;779e
L_77A1:
	push iy		;77a1
L_77A3:
	ld de,00182h		;77a3
L_77A6:
	call en_ventana		;77a6   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
L_77A9:
	ld (0bd82h),hl		;77a9
L_77AC:
	push hl			;77ac
L_77AD:
	pop iy		;77ad
L_77AF:
	ld a,000h		;77af
L_77B1:
	ld hl,0bc20h		;77b1   ; 0xBC20 objetos que lleva el jugador (5)
L_77B4:
	call icono_con_cuenta		;77b4   ; icono_con_cuenta: El icono A, la "x"
L_77B7:
	ld de,00187h		;77b7
L_77BA:
	call en_ventana		;77ba   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
L_77BD:
	push hl			;77bd
L_77BE:
	pop iy		;77be
L_77C0:
	ld a,001h		;77c0
L_77C2:
	ld hl,0bc21h		;77c2
L_77C5:
	call icono_con_cuenta		;77c5   ; icono_con_cuenta: El icono A, la "x"
L_77C8:
	ld de,0018ch		;77c8
L_77CB:
	call en_ventana		;77cb   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
L_77CE:
	push hl			;77ce
L_77CF:
	pop iy		;77cf
L_77D1:
	ld a,002h		;77d1
L_77D3:
	ld hl,0bc22h		;77d3
L_77D6:
	call icono_con_cuenta		;77d6   ; icono_con_cuenta: El icono A, la "x"
L_77D9:
	ld de,001e2h		;77d9
L_77DC:
	call en_ventana		;77dc   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
L_77DF:
	push hl			;77df
L_77E0:
	pop iy		;77e0
L_77E2:
	ld a,003h		;77e2
L_77E4:
	ld hl,0bc23h		;77e4
L_77E7:
	call icono_con_cuenta		;77e7   ; icono_con_cuenta: El icono A, la "x"
L_77EA:
	ld de,001e7h		;77ea
L_77ED:
	call en_ventana		;77ed   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
L_77F0:
	push hl			;77f0
L_77F1:
	pop iy		;77f1
L_77F3:
	ld a,004h		;77f3
L_77F5:
	ld hl,0bc24h		;77f5
L_77F8:
	call icono_con_cuenta		;77f8   ; icono_con_cuenta: El icono A, la "x"
L_77FB:
	ld a,(0bc26h)		;77fb   ; 0xBC26 marca 0 cogida
L_77FE:
	and a			;77fe
L_77FF:
	jr z,L_7812		;77ff
	ld de,00107h		;7801
	call en_ventana		;7804   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	push hl			;7807
	pop iy		;7808
	ld a,00ch		;780a
	ld hl,0bc24h		;780c
	call icono_sin_cuenta		;780f   ; icono_sin_cuenta: El icono A
L_7812:
	ld a,(0bc27h)		;7812   ; 0xBC27 marca 1 cogida
L_7815:
	and a			;7815
L_7816:
	jr z,L_7829		;7816
	ld de,00109h		;7818
	call en_ventana		;781b   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	push hl			;781e
	pop iy		;781f
	ld a,006h		;7821
	ld hl,0bc24h		;7823
	call icono_sin_cuenta		;7826   ; icono_sin_cuenta: El icono A
L_7829:
	ld a,(0bc28h)		;7829   ; 0xBC28 marca 2 cogida
L_782C:
	and a			;782c
L_782D:
	jr z,L_7840		;782d
	ld de,0010bh		;782f
	call en_ventana		;7832   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	push hl			;7835
	pop iy		;7836
	ld a,007h		;7838
	ld hl,0bc24h		;783a
	call icono_sin_cuenta		;783d   ; icono_sin_cuenta: El icono A
L_7840:
	ld a,(0bc29h)		;7840   ; 0xBC29 marca 3 cogida
L_7843:
	and a			;7843
L_7844:
	jr z,pausa_fin		;7844
	ld de,0010dh		;7846
	call en_ventana		;7849   ; en_ventana: HL = la casilla DE dentro de la ventana de pausa
	push hl			;784c
	pop iy		;784d
	ld a,008h		;784f
	ld hl,0bc24h		;7851
	call icono_sin_cuenta		;7854   ; icono_sin_cuenta: El icono A
pausa_fin:		; El cursor (0x7A42) [b02:9BF1]
	call L_7A42		;7857
L_785A:
	pop iy		;785a
L_785C:
	ret			;785c
icono_sin_cuenta:		; El icono A (0xBD84) sin numero [b02:9BF7]
	ld de,0bd84h		;785d
L_7860:
	ld (de),a			;7860
L_7861:
	jp L_79B1		;7861
icono_con_cuenta:		; El icono A, la "x" (0x0C) y la cifra de HL [b02:9BFE]
	push hl			;7864   ; icono A en IY
L_7865:
	ld de,0bd84h		;7865
L_7868:
	ld (de),a			;7868
L_7869:
	call L_79B1		;7869
L_786C:
	ld a,0c0h		;786c   ; letras de 0xC0
L_786E:
	ld (0bc32h),a		;786e   ; 0xBC32 Y de las letras en la pagina 3
L_7871:
	ld de,00022h		;7871   ; la "x" dos filas mas abajo y dos casillas a la derecha
L_7874:
	add iy,de		;7874
L_7876:
	push iy		;7876
L_7878:
	pop hl			;7878
L_7879:
	ld a,h			;7879
L_787A:
	and 003h		;787a
L_787C:
	ld h,a			;787c
L_787D:
	ld a,00ch		;787d   ; 0x0C: la "x"
L_787F:
	call letra		;787f   ; letra: La letra A en la casilla HL
L_7882:
	pop hl			;7882
L_7883:
	ld a,(hl)			;7883   ; la cifra (nibble bajo)
L_7884:
	and 00fh		;7884
L_7886:
	ld de,00001h		;7886   ; una casilla mas
L_7889:
	add iy,de		;7889
L_788B:
	push iy		;788b
L_788D:
	pop hl			;788d
L_788E:
	ld d,a			;788e
L_788F:
	ld a,h			;788f
L_7890:
	and 003h		;7890
L_7892:
	ld h,a			;7892
L_7893:
	ld a,d			;7893
L_7894:
	jp letra		;7894   ; letra: La letra A en la casilla HL
en_ventana:		; HL = la casilla DE dentro de la ventana de pausa (0xBD80), dando la vuelta a los 0x400 [b02:9C31]
	ld hl,(0bd80h)		;7897   ; la casilla de la ventana + DE
L_789A:
	add hl,de			;789a
L_789B:
	ld a,h			;789b   ; dando la vuelta a los 0x400
L_789C:
	and 003h		;789c
L_789E:
	ld h,a			;789e
L_789F:
	ret			;789f
L_78A0:
	ld a,(0bc78h)		;78a0   ; 0xBC78 R#23: scroll vertical
L_78A3:
	add a,0ech		;78a3
L_78A5:
	ld (0bc80h),a		;78a5   ; 0xBC80 atributos de los sprites
L_78A8:
	ld (0bc88h),a		;78a8
L_78AB:
	call L_532D		;78ab
L_78AE:
	ld hl,0f800h		;78ae
L_78B1:
	ld a,00bh		;78b1
L_78B3:
	ld bc,00010h		;78b3
L_78B6:
	call 0016bh		;78b6   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
L_78B9:
	ld hl,0f820h		;78b9
L_78BC:
	ld a,00bh		;78bc
L_78BE:
	ld bc,00010h		;78be
L_78C1:
	call 0016bh		;78c1   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
L_78C4:
	ld a,(0bc25h)		;78c4   ; 0xBC25 traje de los jugadores (0-2)
L_78C7:
	and a			;78c7
L_78C8:
	jr nz,L_78CE		;78c8
L_78CA:
	ld a,01eh		;78ca
L_78CC:
	jr L_78D8		;78cc
L_78CE:
	cp 001h		;78ce
	jr nz,L_78D6		;78d0
	ld a,01bh		;78d2
	jr L_78D8		;78d4
L_78D6:
	ld a,01ah		;78d6
L_78D8:
	call pon_r6		;78d8   ; pon_r6: R#6
L_78DB:
	ld de,0dc00h		;78db   ; 0xDC00 objetos-sprite (32 x 16 bytes)
L_78DE:
	ld hl,0cf80h		;78de
L_78E1:
	ld bc,00040h		;78e1
L_78E4:
	call 00059h		;78e4   ; BIOS LDIRMV - Block transfers to memory from VRAM
L_78E7:
	ld hl,07940h		;78e7
L_78EA:
	ld de,0bda0h		;78ea   ; 0xBDA0 orden del VDP (R#32-R#46)
L_78ED:
	ld bc,0000fh		;78ed
L_78F0:
	ldir		;78f0
L_78F2:
	ld b,020h		;78f2
L_78F4:
	call orden_vdp		;78f4   ; orden_vdp: Manda al VDP la orden de 0xBDA0 desde el registro B
L_78F7:
	xor a			;78f7
L_78F8:
	ld hl,0ffffh		;78f8
L_78FB:
	ld bc,07000h		;78fb
L_78FE:
	call 0016bh		;78fe   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
L_7901:
	call orden_letras		;7901   ; orden_letras: Copia en 0xBDA0 la orden de 0x4FA5
L_7904:
	ret			;7904

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7905..0x79b1  (172 bytes)
DATA_7905:
	defb 0feh,0feh,07ch,07ch,038h,038h,010h,010h,000h,000h,000h,000h,000h,000h,000h,000h	; 7905  ..||88..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7915  ................
	defb 020h,01ch,011h,029h,015h,022h,0ffh,01dh,011h,022h,01bh,0ffh,020h,000h,000h,000h	; 7925   ..)."...".. ...
	defb 000h,000h,000h,002h,090h,000h,000h,001h,000h,000h,0d0h,000h,000h,000h,002h,020h	; 7935  ...............
	defb 000h,000h,000h,090h,000h,000h,001h,000h,000h,0d0h,023h,013h,01fh,022h,015h,0ffh	; 7945  ..........#.."..
	defb 0ffh,040h,041h,052h,060h,0ffh,07bh,079h,085h,079h,090h,079h,09ch,079h,0a7h,079h	; 7955  .@AR`.{y.y.y.y.y
	defb 0a7h,079h,0a7h,079h,0a7h,079h,0a7h,079h,0a7h,079h,012h,01fh,01eh,025h,023h,010h	; 7965  .y.y.y.y.y...%#.
	defb 023h,024h,011h,017h,015h,0ffh,044h,045h,04bh,010h,06bh,079h,068h,053h,078h,0ffh	; 7975  #$....DEK.kyhSx.
	defb 048h,078h,079h,060h,010h,06bh,079h,068h,053h,078h,0ffh,044h,06dh,045h,078h,047h	; 7985  Hxy`.kyhSx.DmExG
	defb 010h,06bh,079h,068h,053h,078h,0ffh,044h,062h,050h,073h,010h,06bh,079h,068h,053h	; 7995  .kyhSx.DbPs.kyhS
	defb 078h,0ffh,063h,04ah,041h,010h,06bh,079h,068h,053h,078h,0ffh	; 79a5  x.cJA.kyhSx.

; ======================================================================
; CODIGO 0x79b1..0x79cd  (28 bytes)
; ======================================================================


L_79B1:
	push de			;79b1
L_79B2:
	ld hl,079cdh		;79b2
L_79B5:
	ld a,(de)			;79b5
L_79B6:
	add a,a			;79b6
L_79B7:
	add a,l			;79b7
L_79B8:
	jr nc,L_79BB		;79b8
	inc h			;79ba
L_79BB:
	ld l,a			;79bb
L_79BC:
	ld e,(hl)			;79bc
L_79BD:
	inc hl			;79bd
L_79BE:
	ld d,(hl)			;79be
L_79BF:
	xor a			;79bf
L_79C0:
	ld (0bd7ch),a		;79c0
L_79C3:
	push iy		;79c3
L_79C5:
	pop hl			;79c5
L_79C6:
	call dibujo_letras		;79c6   ; dibujo_letras: Un dibujo de letras en la casilla HL
L_79C9:
	pop de			;79c9
L_79CA:
	inc hl			;79ca
L_79CB:
	inc de			;79cb
L_79CC:
	ret			;79cc

; ----------------------------------------------------------------------
; DATOS sin identificar  0x79cd..0x7a42  (117 bytes)
DATA_79CD:
	defb 0e7h,079h,0eeh,079h,0f5h,079h,0fch,079h,003h,07ah,00ah,07ah,011h,07ah,018h,07ah	; 79cd  .y.y.y.y.z.z.z.z
	defb 01fh,07ah,02dh,07ah,034h,07ah,03bh,07ah,026h,07ah,000h,002h,002h,08ch,08dh,0bch	; 79dd  .z-z4z.z&z......
	defb 0bdh,000h,002h,002h,08eh,08fh,0beh,0bdh,000h,002h,002h,0ech,0edh,0eeh,0bdh,000h	; 79ed  ................
	defb 002h,002h,04fh,0bfh,0efh,0bdh,000h,002h,002h,048h,049h,04ch,04dh,000h,002h,002h	; 79fd  ..O......HILM...
	defb 04ah,04bh,04eh,0bdh,080h,002h,002h,0e0h,0e1h,0e2h,0e3h,080h,002h,002h,0e6h,0e7h	; 7a0d  JKN.............
	defb 0eah,0ebh,080h,002h,002h,0e4h,0e5h,0e2h,0e3h,080h,002h,002h,0e8h,0e9h,0eah,0ebh	; 7a1d  ................
	defb 040h,002h,002h,06ch,06dh,06eh,06fh,040h,002h,002h,0f8h,0f9h,0fah,0fbh,040h,002h	; 7a2d  @..lmno@......@.
	defb 002h,078h,079h,07ah,07bh	; 7a3d

; ======================================================================
; CODIGO 0x7a42..0x7be1  (415 bytes)
; ======================================================================


L_7A42:
	ld de,0c800h		;7a42
L_7A45:
	ld hl,07905h		;7a45
L_7A48:
	ld bc,00020h		;7a48
L_7A4B:
	call 0005ch		;7a4b   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_7A4E:
	ld hl,0f800h		;7a4e
L_7A51:
	ld a,00ch		;7a51
L_7A53:
	ld bc,00010h		;7a53
L_7A56:
	call 0016bh		;7a56   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
L_7A59:
	ld hl,0f820h		;7a59
L_7A5C:
	ld a,007h		;7a5c
L_7A5E:
	ld bc,00010h		;7a5e
L_7A61:
	call 0016bh		;7a61   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
L_7A64:
	ld iy,0bc80h		;7a64   ; 0xBC80 atributos de los sprites
L_7A68:
	push iy		;7a68
L_7A6A:
	ld a,(0bc78h)		;7a6a   ; 0xBC78 R#23: scroll vertical
L_7A6D:
	add a,0ech		;7a6d
L_7A6F:
	ld de,00004h		;7a6f
L_7A72:
	ld b,020h		;7a72
L_7A74:
	ld (iy+000h),a		;7a74
L_7A77:
	add iy,de		;7a77
L_7A79:
	djnz L_7A74		;7a79
L_7A7B:
	pop iy		;7a7b
L_7A7D:
	xor a			;7a7d
L_7A7E:
	ld (iy+003h),a		;7a7e
L_7A81:
	ld (iy+007h),a		;7a81
L_7A84:
	ld (iy+00bh),a		;7a84
L_7A87:
	ld (iy+00fh),a		;7a87
L_7A8A:
	ld (iy+002h),a		;7a8a
L_7A8D:
	ld (iy+00ah),a		;7a8d
L_7A90:
	ld hl,(0bc45h)		;7a90   ; 0xBC45 casilla de pantalla de arriba
L_7A93:
	ld de,00260h		;7a93
L_7A96:
	add hl,de			;7a96
L_7A97:
	ld a,h			;7a97
L_7A98:
	and 003h		;7a98
L_7A9A:
	rra			;7a9a
L_7A9B:
	rr l		;7a9b
L_7A9D:
	rra			;7a9d
L_7A9E:
	rr l		;7a9e
L_7AA0:
	ld a,l			;7aa0
L_7AA1:
	dec a			;7aa1
L_7AA2:
	ld (iy+000h),a		;7aa2
L_7AA5:
	ld b,a			;7aa5
L_7AA6:
	ld (iy+001h),030h		;7aa6
L_7AAA:
	ld a,(0bc09h)		;7aaa   ; 0xBC09 modo: 0 = 1P, 1 = 2P
L_7AAD:
	and a			;7aad
L_7AAE:
	jr z,L_7AB8		;7aae
	ld a,b			;7ab0
	ld (iy+008h),a		;7ab1
	ld (iy+009h),038h		;7ab4
L_7AB8:
	call L_532D		;7ab8
L_7ABB:
	ld a,019h		;7abb
L_7ABD:
	call pon_r6		;7abd   ; pon_r6: R#6
L_7AC0:
	ret			;7ac0
L_7AC1:
	ld a,(0bd91h)		;7ac1   ; 0xBD91 contador de cuadros 1
L_7AC4:
	cp 010h		;7ac4
L_7AC6:
	jr c,L_7AD8		;7ac6
L_7AC8:
	ld iy,0bc80h		;7ac8   ; 0xBC80 atributos de los sprites
L_7ACC:
	call pausa_flecha		;7acc   ; pausa_flecha: Mueve la flecha de la pausa con la palanca
L_7ACF:
	ld (0bd91h),a		;7acf   ; 0xBD91 contador de cuadros 1
L_7AD2:
	call L_532D		;7ad2
L_7AD5:
	call pausa_botones		;7ad5   ; pausa_botones: Boton B
L_7AD8:
	ld a,(0bc09h)		;7ad8   ; 0xBC09 modo: 0 = 1P, 1 = 2P
L_7ADB:
	and a			;7adb
L_7ADC:
	ret z			;7adc
	ld a,(0bd92h)		;7add   ; 0xBD92 contador de cuadros 2
	cp 010h		;7ae0
	ret c			;7ae2
	ld iy,0bc88h		;7ae3
	ld a,(0bd68h)		;7ae7   ; 0xBD68 palanca del jugador 1
	push af			;7aea
	ld a,(0bd6dh)		;7aeb   ; 0xBD6D palanca del jugador 2
	ld (0bd68h),a		;7aee   ; 0xBD68 palanca del jugador 1
	ld a,(0bd54h)		;7af1   ; 0xBD54 J2 boton A (pulsado ahora)
	ld (0bd50h),a		;7af4   ; 0xBD50 botones del jugador que se mueve (A)
	ld a,(0bd56h)		;7af7   ; 0xBD56 J2 boton B (pulsado ahora)
	ld (0bd52h),a		;7afa   ; 0xBD52 botones del jugador que se mueve (B)
	xor a			;7afd
	ld (0bd54h),a		;7afe   ; 0xBD54 J2 boton A (pulsado ahora)
	ld (0bd56h),a		;7b01   ; 0xBD56 J2 boton B (pulsado ahora)
	call pausa_flecha		;7b04   ; pausa_flecha: Mueve la flecha de la pausa con la palanca
	ld (0bd92h),a		;7b07   ; 0xBD92 contador de cuadros 2
	call L_532D		;7b0a
	call pausa_botones		;7b0d   ; pausa_botones: Boton B
	pop af			;7b10
	ld (0bd68h),a		;7b11   ; 0xBD68 palanca del jugador 1
	ret			;7b14
pausa_botones:		; Boton B: quita la pausa (0xBD62); boton A sin palanca: coge el objeto de la flecha [b02:9ED7]
	ld a,(0bd52h)		;7b15   ; 0xBD52 botones del jugador que se mueve (B)
L_7B18:
	and a			;7b18
L_7B19:
	jr z,L_7B25		;7b19
L_7B1B:
	xor a			;7b1b
L_7B1C:
	ld (0bd52h),a		;7b1c   ; 0xBD52 botones del jugador que se mueve (B)
L_7B1F:
	ld a,0ffh		;7b1f
L_7B21:
	ld (0bd62h),a		;7b21   ; 0xBD62 STOP, la pausa (pulsado ahora)
L_7B24:
	ret			;7b24
L_7B25:
	ld a,(0bd68h)		;7b25   ; 0xBD68 palanca del jugador 1
L_7B28:
	and a			;7b28
L_7B29:
	ret nz			;7b29
L_7B2A:
	ld a,(0bd50h)		;7b2a   ; 0xBD50 botones del jugador que se mueve (A)
L_7B2D:
	and a			;7b2d
L_7B2E:
	ret z			;7b2e
L_7B2F:
	xor a			;7b2f
L_7B30:
	ld (0bd50h),a		;7b30   ; 0xBD50 botones del jugador que se mueve (A)
L_7B33:
	ld a,(0bd34h)		;7b33   ; 0xBD34 fase especial
L_7B36:
	and a			;7b36
L_7B37:
	ret nz			;7b37
L_7B38:
	ld a,(iy+003h)		;7b38   ; el objeto: fila (+3) + columna (+7); si no le queda ninguno, nada
L_7B3B:
	ld b,(iy+007h)		;7b3b
L_7B3E:
	add a,b			;7b3e
L_7B3F:
	ld b,a			;7b3f
L_7B40:
	ld hl,0bc20h		;7b40   ; 0xBC20 objetos que lleva el jugador (5)
L_7B43:
	add a,l			;7b43
L_7B44:
	jr nc,L_7B47		;7b44
	inc h			;7b46
L_7B47:
	ld l,a			;7b47
L_7B48:
	ld a,(hl)			;7b48
L_7B49:
	and a			;7b49
L_7B4A:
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
	add a,l			;7bab
	jr nc,L_7BAF		;7bac
	inc h			;7bae
L_7BAF:
	ld l,a			;7baf
	push iy		;7bb0
	pop de			;7bb2
	ld a,e			;7bb3
	and 00fh		;7bb4
	jr nz,L_7BC7		;7bb6
coge_objeto_j2:		; Lo mismo para el jugador 2 [b02:9F89]
	ld a,b			;7bb8
	inc a			;7bb9
	ld (0bd98h),a		;7bba   ; 0xBD98 J1: objeto en la mano
	ld a,(hl)			;7bbd
	ld (0bd99h),a		;7bbe   ; 0xBD99 J1: usos que le quedan
	ld a,00bh		;7bc1
	call pide_sonido		;7bc3   ; pide_sonido: Efecto A
	ret			;7bc6
L_7BC7:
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
; DATOS sin identificar  0x7be1..0x7bea  (9 bytes)
DATA_7BE1:
	defb 00ah,00fh,00eh,007h,00ch,00ah,00ah,001h,00ah	; 7be1  .........

; ======================================================================
; CODIGO 0x7bea..0x7cb3  (201 bytes)
; ======================================================================


pausa_flecha:		; Mueve la flecha de la pausa con la palanca; A = 0x10 (los cuadros de espera) [b02:9FAC]
	ld a,(0bd34h)		;7bea   ; 0xBD34 fase especial
L_7BED:
	and a			;7bed   ; en fase de jefe no hay ventana
L_7BEE:
	ret nz			;7bee
L_7BEF:
	ld a,(0bd68h)		;7bef   ; 0xBD68 palanca del jugador 1
L_7BF2:
	and a			;7bf2   ; sin palanca: nada
L_7BF3:
	jr z,L_7C13		;7bf3
L_7BF5:
	cp 001h		;7bf5   ; 1 arriba; 2-4 derecha; 5 abajo; 6-8 izquierda
L_7BF7:
	jr z,flecha_arriba		;7bf7
L_7BF9:
	cp 002h		;7bf9
L_7BFB:
	jr z,flecha_derecha		;7bfb
L_7BFD:
	cp 003h		;7bfd
L_7BFF:
	jr z,flecha_derecha		;7bff
L_7C01:
	cp 004h		;7c01
L_7C03:
	jr z,flecha_derecha		;7c03
L_7C05:
	cp 005h		;7c05
L_7C07:
	jr z,flecha_abajo		;7c07
L_7C09:
	cp 006h		;7c09
L_7C0B:
	jr z,flecha_izquierda		;7c0b
L_7C0D:
	cp 007h		;7c0d
L_7C0F:
	jr z,flecha_izquierda		;7c0f
	jr flecha_izquierda		;7c11
L_7C13:
	ld a,010h		;7c13
L_7C15:
	ret			;7c15
flecha_arriba:		; Arriba: a la fila 0 (24 puntos mas arriba) [b02:9FD8]
	ld a,(iy+003h)		;7c16   ; la fila de la flecha: el byte de color del primer sprite (+3)
L_7C19:
	and a			;7c19   ; ya en la 0
L_7C1A:
	jr z,L_7C13		;7c1a
L_7C1C:
	ld (iy+003h),000h		;7c1c   ; fila 0
L_7C20:
	ld a,(iy+000h)		;7c20   ; 24 puntos mas arriba
L_7C23:
	sub 018h		;7c23
L_7C25:
	ld (iy+000h),a		;7c25
L_7C28:
	jr L_7CA2		;7c28
flecha_derecha:		; Derecha: columna + 1 (de la 2 de la fila 0 pasa a la fila 1) [b02:9FEC]
	ld a,(iy+007h)		;7c2a
L_7C2D:
	cp 002h		;7c2d
L_7C2F:
	jr nz,L_7C3C		;7c2f
L_7C31:
	call flecha_izquierda		;7c31   ; flecha_izquierda: Izquierda
L_7C34:
	call flecha_izquierda		;7c34   ; flecha_izquierda: Izquierda
L_7C37:
	call flecha_abajo		;7c37   ; flecha_abajo: Abajo
L_7C3A:
	jr L_7CA2		;7c3a
L_7C3C:
	ld b,a			;7c3c
L_7C3D:
	ld a,(iy+003h)		;7c3d
flecha_sigue:		; La flecha de la pausa (viene de b02:9FFE) [b03:A002]
	and a			;7c40   ; en la fila de abajo y moviendo a la izquierda desde la columna 1: sube (0x7C16) y va al final
L_7C41:
	jr z,flecha_der_mas		;7c41
L_7C43:
	ld a,b			;7c43
L_7C44:
	cp 001h		;7c44
L_7C46:
	jr nz,flecha_der_mas		;7c46
L_7C48:
	call flecha_arriba		;7c48   ; flecha_arriba: Arriba
L_7C4B:
	call flecha_izquierda		;7c4b   ; flecha_izquierda: Izquierda
L_7C4E:
	jr L_7CA2		;7c4e
flecha_der_mas:		; Columna + 1: 40 puntos a la derecha [b03:A012]
	inc (iy+007h)		;7c50
L_7C53:
	ld a,(iy+001h)		;7c53
L_7C56:
	add a,028h		;7c56
L_7C58:
	ld (iy+001h),a		;7c58
L_7C5B:
	jr L_7CA2		;7c5b
flecha_abajo:		; Abajo: de la fila 0 a la 1 (24 puntos mas abajo), salvo desde la columna 2 [b03:A01F]
	ld a,(iy+003h)		;7c5d   ; ya en la fila 1
L_7C60:
	and a			;7c60
L_7C61:
	jr nz,L_7C13		;7c61
L_7C63:
	ld a,(iy+007h)		;7c63   ; desde la columna 2 no se baja
L_7C66:
	cp 002h		;7c66
L_7C68:
	jr z,L_7C13		;7c68
L_7C6A:
	ld (iy+003h),003h		;7c6a   ; fila 1 (en +3 vale 3)
L_7C6E:
	ld a,(iy+000h)		;7c6e   ; 24 puntos mas abajo
L_7C71:
	add a,018h		;7c71
L_7C73:
	ld (iy+000h),a		;7c73
L_7C76:
	jr L_7CA2		;7c76
flecha_izquierda:		; Izquierda: columna - 1; desde la 0 de la fila 1 pasa al final de la 0 [b03:A03A]
	ld a,(iy+007h)		;7c78
L_7C7B:
	and a			;7c7b
L_7C7C:
	jr nz,flecha_izq_menos		;7c7c
L_7C7E:
	ld a,(iy+003h)		;7c7e
L_7C81:
	and a			;7c81
L_7C82:
	jr nz,L_7C8C		;7c82
L_7C84:
	call flecha_derecha		;7c84   ; flecha_derecha: Derecha
L_7C87:
	call flecha_abajo		;7c87   ; flecha_abajo: Abajo
L_7C8A:
	jr L_7CA2		;7c8a
L_7C8C:
	call flecha_arriba		;7c8c   ; flecha_arriba: Arriba
L_7C8F:
	call flecha_derecha		;7c8f   ; flecha_derecha: Derecha
L_7C92:
	call flecha_derecha		;7c92   ; flecha_derecha: Derecha
L_7C95:
	jr L_7CA2		;7c95
flecha_izq_menos:		; 40 puntos a la izquierda [b03:A059]
	dec (iy+007h)		;7c97
L_7C9A:
	ld a,(iy+001h)		;7c9a
L_7C9D:
	sub 028h		;7c9d
L_7C9F:
	ld (iy+001h),a		;7c9f
L_7CA2:
	xor a			;7ca2
L_7CA3:
	ret			;7ca3

; ----------------------------------------------------------------------
; ===== Los jefes =====
; ----------------------------------------------------------------------
borra_cosa:		; Borra la ficha de 16 bytes IY y quita su sprite [b03:A1E7]
	push iy		;7ca4
L_7CA6:
	pop hl			;7ca6
L_7CA7:
	ld b,010h		;7ca7
pieza_fuera_bucle:		; Bucle [b15:70E5]
	ld (hl),000h		;7ca9
L_7CAB:
	inc hl			;7cab
L_7CAC:
	djnz pieza_fuera_bucle		;7cac
L_7CAE:
	ld (iy+000h),0ech		;7cae
L_7CB2:
	ret			;7cb2

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7cb3..0x8000  (845 bytes)
DATA_7CB3:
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
	defb 028h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,080h,0a0h,0a0h,0a8h,02ch,000h	; 7df3  (.............,.
	defb 08ah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,052h,080h,0a0h,082h,02eh,00ah,086h	; 7e03  .........R......
	defb 08ah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,060h,0aah,090h,0a0h,02bh,04ah,08ch	; 7e13  .........`...+J.
	defb 082h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,080h,0e2h,0a2h,002h,008h,080h	; 7e23  ................
	defb 0c8h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,0c0h,083h,088h,09ah,088h,04ah	; 7e33  ...............J
	defb 0edh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,0e0h,0a0h,080h,005h,00bh,089h	; 7e43  ................
	defb 008h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a2h,0e0h,0a0h,0c0h,0a9h,0c8h,061h	; 7e53  ...............a
	defb 080h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,0c0h,0e0h,0a8h,088h,089h,048h	; 7e63  ...............H
	defb 0a8h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,082h,082h,0c0h,01dh,022h,0a3h	; 7e73  ..............".
	defb 082h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a2h,0c2h,0b0h,0c0h,008h,0e9h,020h	; 7e83  ...............
	defb 08eh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,020h,0e0h,0a0h,0c0h,002h,0aah	; 7e93  .......... .....
	defb 008h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,020h,080h,0f2h,06ah,032h,049h,008h	; 7ea3  ......... ..j2I.
	defb 0f8h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,0b0h,072h,0f2h,006h,0aah,008h	; 7eb3  ...........r....
	defb 088h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a0h,0c0h,082h,0c0h,08ah,02ah,028h	; 7ec3  ..............*(
	defb 021h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a2h,060h,0a2h,0a0h,044h,0a0h,089h	; 7ed3  !.........`..D..
	defb 00eh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0d2h,0c2h,0a0h,0c2h,0edh,084h,088h	; 7ee3  ................
	defb 009h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a0h,082h,0a0h,0a0h,048h,000h,084h	; 7ef3  .............H..
	defb 088h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a2h,0a0h,0f2h,0a0h,000h,0f8h,028h	; 7f03  ...............(
	defb 024h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0b4h,0a0h,0f0h,0e2h,02ah,063h,028h	; 7f13  $............*c(
	defb 042h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a2h,0c0h,0a2h,0f0h,0ceh,067h,00eh	; 7f23  B.............g.
	defb 008h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0b2h,0e2h,0a0h,0e0h,0aeh,088h,08bh	; 7f33  ................
	defb 080h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,024h,0f0h,080h,008h,0e8h,068h	; 7f43  ..........$....h
	defb 0a9h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e2h,0b2h,0a2h,0a2h,020h,00ah,06ch	; 7f53  ............. .l
	defb 02ch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a2h,0a0h,0c0h,0a0h,02ah,088h,008h	; 7f63  ,............*..
	defb 028h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,0b2h,080h,0e0h,029h,098h,088h	; 7f73  (............)..
	defb 0a0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,080h,0a0h,0e0h,088h,03bh,098h	; 7f83  ................
	defb 0a0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a0h,0b2h,0a0h,0b2h,023h,0a1h,020h	; 7f93  .............#.
	defb 0c8h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a2h,0a0h,0a0h,0fah,002h,002h,024h	; 7fa3  ...............$
	defb 08ah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,080h,080h,0e2h,008h,022h,008h	; 7fb3  ..............".
	defb 088h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,022h,022h,0a2h,0fah,002h,02ah,084h	; 7fc3  .........""...*.
	defb 008h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0b0h,0e0h,0a0h,0a2h,042h,04ah,08ah	; 7fd3  .............BJ.
	defb 0a0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a0h,080h,0b0h,0e0h,006h,086h,00bh	; 7fe3  ................
	defb 02ah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,002h,0d3h,020h,013h	; 7ff3  *.......... .
