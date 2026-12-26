; ==========================================================================
; WEST BANK - MSX (Dinamic) - la pantalla, el teclado y el mando del MSX
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x02f00


; ----------------------------------------------------------------------
; DATOS tabla_colores: La tabla de colores: el color del Spectrum (brillo,
;   papel y tinta, 0 a 127) pasado a un byte de color de la VRAM
;   0x2f00..0x2f80  (128 bytes)
DATA_tabla_colores:
	defb 011h,041h,061h,0d1h,021h,071h,0a1h,0e1h	; 2f00  .Aa.!q..
	defb 014h,044h,064h,0d4h,024h,074h,0a4h,0e4h	; 2f08  .Dd.$t..
	defb 016h,046h,066h,0d6h,026h,076h,0a6h,0e6h	; 2f10  .Ff.&v..
	defb 01dh,04dh,06dh,0ddh,02dh,07dh,0adh,0edh	; 2f18  .Mm.-}..
	defb 012h,042h,062h,0d2h,022h,072h,0a2h,0e2h	; 2f20  .Bb."r..
	defb 017h,047h,067h,0d7h,027h,077h,0a7h,0e7h	; 2f28  .Gg.'w..
	defb 01ah,04ah,06ah,0dah,02ah,07ah,0aah,0eah	; 2f30  .Jj.*z..
	defb 01eh,04eh,06eh,0deh,02eh,07eh,0aeh,0eeh	; 2f38  .Nn..~..
	defb 011h,051h,081h,0d1h,031h,071h,0b1h,0f1h	; 2f40  .Q..1q..
	defb 015h,055h,085h,0d5h,035h,075h,0b5h,0f5h	; 2f48  .U..5u..
	defb 018h,058h,088h,0d8h,038h,078h,0b8h,0f8h	; 2f50  .X..8x..
	defb 01dh,05dh,08dh,0ddh,03dh,07dh,0bdh,0fdh	; 2f58  .]..=}..
	defb 013h,053h,083h,0d3h,033h,073h,0b3h,0f3h	; 2f60  .S..3s..
	defb 017h,057h,087h,0d7h,037h,077h,0b7h,0f7h	; 2f68  .W..7w..
	defb 01bh,05bh,08bh,0dbh,03bh,07bh,0bbh,0fbh	; 2f70  .[..;{..
	defb 01fh,05fh,08fh,0dfh,03fh,07fh,0bfh,0ffh	; 2f78  ._..?...

; ----------------------------------------------------------------------
; DATOS relleno_1: Relleno: lo que queda detras de la tabla
;   0x2f80..0x3000  (128 bytes)
DATA_relleno_1:
	defb 05fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2f80  _...............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2f90  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2fa0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh	; 2fb0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2fc0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2fd0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0cah	; 2fe0  ................
	defb 075h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2ff0  u...............

; ======================================================================
; CODIGO 0x3000..0x32db  (731 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Todo este trozo es la parte propia del MSX. El juego sigue pensando en la pantalla del Spectrum (direcciones desde 0x4000, colores de casilla)
; y estas rutinas, puestas encima de las suyas con un jp o un call, lo pasan a la VRAM en SCREEN 2.
; ----------------------------------------------------------------------
borra_pantalla:		; Borra la pantalla, fondo negro y tinta blanca
	ld a,007h		;3000   ; papel 0, tinta 7
borra_con_color:		; Borra la pantalla con el color A del Spectrum
	ld de,02f00h		;3002   ; la tabla de colores
	ld e,a			;3005   ; cada uno esta en su numero
	ld a,(de)			;3006   ; el color del MSX
	ld (borra_colores+1),a		;3007   ; lo escribe en el ld a de 0x3051
	di			;300a
	ld hl,04000h		;300b   ; los patrones, desde 0x0000
	ld a,l			;300e
	out (099h),a		;300f   ; direccion de la VRAM, byte bajo
	ld a,h			;3011
	out (099h),a		;3012   ; y ya para escribir
	ld bc,00300h		;3014   ; 0x300 casillas de 8 bytes
borra_patrones:		; Pone a cero los patrones
	ld a,000h		;3017   ; una linea
	out (098h),a		;3019   ; a la VRAM
	nop			;301b   ; espera al VDP
	ld a,000h		;301c
	out (098h),a		;301e   ; a la VRAM
	nop			;3020
	ld a,000h		;3021
	out (098h),a		;3023   ; a la VRAM
	nop			;3025
	ld a,000h		;3026
	out (098h),a		;3028   ; a la VRAM
	nop			;302a
	ld a,000h		;302b
	out (098h),a		;302d   ; a la VRAM
	nop			;302f
	ld a,000h		;3030
	out (098h),a		;3032   ; a la VRAM
	nop			;3034
	ld a,000h		;3035
	out (098h),a		;3037   ; a la VRAM
	nop			;3039
	ld a,000h		;303a
	out (098h),a		;303c   ; a la VRAM
	nop			;303e
	dec bc			;303f   ; otra casilla
	ld a,b			;3040
	or c			;3041
	jp nz,borra_patrones		;3042   ; hasta que BC llegue a 0
	ld hl,06000h		;3045   ; la tabla de colores, desde 0x2000
	ld a,l			;3048
	out (099h),a		;3049   ; direccion de la VRAM, byte bajo
	ld a,h			;304b
	out (099h),a		;304c   ; y byte alto
	ld bc,00300h		;304e   ; 0x300 casillas
borra_colores:		; Llena los colores con el de la partida
	ld a,000h		;3051   ; el color; el numero lo escribe 0x3007
	nop			;3053
	nop			;3054
	out (098h),a		;3055   ; una linea
	nop			;3057
	nop			;3058
	nop			;3059
	out (098h),a		;305a   ; otra
	nop			;305c
	nop			;305d
	nop			;305e
	out (098h),a		;305f   ; otra
	nop			;3061
	nop			;3062
	nop			;3063
	out (098h),a		;3064   ; otra
	nop			;3066
	nop			;3067
	nop			;3068
	out (098h),a		;3069   ; otra
	nop			;306b
	nop			;306c
	nop			;306d
	out (098h),a		;306e   ; otra
	nop			;3070
	nop			;3071
	nop			;3072
	out (098h),a		;3073   ; otra
	nop			;3075
	nop			;3076
	nop			;3077
	out (098h),a		;3078   ; otra
	nop			;307a
	dec bc			;307b   ; otra casilla
	ld a,b			;307c
	or c			;307d
	jp nz,borra_colores		;307e   ; hasta que BC llegue a 0
	call prepara_nombres		;3081   ; los nombres, del 0 al 255 tres veces
	call vuelca_nombres		;3084   ; a la VRAM
	ei			;3087
	ret			;3088
pon_interrupcion:		; Pone la interrupcion en 0x0038; no la llama nadie, 0x3479 hace lo mismo
	di			;3089
	ld a,0c3h		;308a   ; jp
	ld (00038h),a		;308c   ; guarda el salto de la interrupcion
	ld hl,interrupcion		;308f   ; la rutina que mueve el azar y vuelve
	ld (00039h),hl		;3092   ; 0x3097
	ei			;3095
	ret			;3096

; ----------------------------------------------------------------------
; La interrupcion, en cada cuadro. Solo mueve el azar y le quita el aviso al VDP: no hay musica ni lee el teclado.
; ----------------------------------------------------------------------
interrupcion:		; Mueve el azar y vuelve
	di			;3097
	push af			;3098
	push hl			;3099
	ld hl,0d8ach		;309a   ; el azar
	inc (hl)			;309d   ; el azar cambia en cada cuadro
	in a,(099h)		;309e   ; leer el estado apaga el aviso
	pop hl			;30a0
	pop af			;30a1
	ei			;30a2
	reti		;30a3

; ----------------------------------------------------------------------
; HL = direccion de la pantalla del Spectrum; DE = dibujo, por filas de C bytes; B = lineas; C = columnas. La VRAM va casilla a casilla, asi que
; para cada casilla salta de C en C por el dibujo.
; ----------------------------------------------------------------------
copia_a_pantalla:		; Copia un dibujo a la pantalla
	di			;30a5
	push de			;30a6
	call dir_vram		;30a7   ; DE = la direccion en la VRAM
	pop hl			;30aa   ; HL = el dibujo
	srl b		;30ab   ; B / 8 = filas de casillas
	srl b		;30ad
	srl b		;30af
	ld a,b			;30b1
	ld (03105h),a		;30b2   ; las que quedan
	ld a,c			;30b5
	sla a		;30b6   ; C x 8 bytes
	sla a		;30b8
	sla a		;30ba
	ld (030fch),a		;30bc   ; lo que ocupa una fila del dibujo
	ld b,000h		;30bf
copia_fila:		; Una fila de casillas
	push hl			;30c1
	ld a,c			;30c2
	ld (030f0h),a		;30c3   ; casillas que quedan
	ld a,e			;30c6
	out (099h),a		;30c7   ; direccion de la VRAM, byte bajo
	ld a,d			;30c9
	out (099h),a		;30ca   ; y byte alto
copia_casilla:		; Las ocho lineas de una casilla
	push hl			;30cc
	ld a,(hl)			;30cd   ; primera linea
	out (098h),a		;30ce   ; a la VRAM
	add hl,bc			;30d0   ; la linea siguiente esta C bytes mas alla
	ld a,(hl)			;30d1   ; segunda
	out (098h),a		;30d2   ; a la VRAM
	add hl,bc			;30d4
	ld a,(hl)			;30d5   ; tercera
	out (098h),a		;30d6   ; a la VRAM
	add hl,bc			;30d8
	ld a,(hl)			;30d9   ; cuarta
	out (098h),a		;30da   ; a la VRAM
	add hl,bc			;30dc
	ld a,(hl)			;30dd   ; quinta
	out (098h),a		;30de   ; a la VRAM
	add hl,bc			;30e0
	ld a,(hl)			;30e1   ; sexta
	out (098h),a		;30e2   ; a la VRAM
	add hl,bc			;30e4
	ld a,(hl)			;30e5   ; septima
	out (098h),a		;30e6   ; a la VRAM
	add hl,bc			;30e8
	ld a,(hl)			;30e9   ; octava
	out (098h),a		;30ea   ; a la VRAM
	add hl,bc			;30ec
	pop hl			;30ed
	inc hl			;30ee   ; la casilla de al lado
	ld a,000h		;30ef   ; cuantas quedan; el numero lo escribe 0x30C3 o 0x30F2
	dec a			;30f1
	ld (030f0h),a		;30f2   ; escribe dentro de la instruccion de 0x30EF
	jp nz,copia_casilla		;30f5
	inc d			;30f8   ; la fila siguiente de la VRAM son 256 bytes mas
	pop hl			;30f9
	push bc			;30fa
	ld a,000h		;30fb   ; C x 8; 0 es 256; el numero lo escribe 0x30BC
	ld c,a			;30fd
	and a			;30fe
	jr nz,copia_otra_fila		;30ff   ; la fila siguiente del dibujo
	inc b			;3101
copia_otra_fila:		; La fila siguiente del dibujo
	add hl,bc			;3102   ; HL = la fila siguiente del dibujo
	pop bc			;3103
	ld a,000h		;3104   ; cuantas quedan; el numero lo escribe 0x30B2 o 0x3107
	dec a			;3106
	ld (03105h),a		;3107   ; escribe dentro de la instruccion de 0x3104
	jp nz,copia_fila		;310a
	ei			;310d
	ret			;310e

; ----------------------------------------------------------------------
; Como 0x30A5, pero con XOR sobre lo que hay: lee antes el trozo de la VRAM a 0x2800. Dos veces seguidas, y queda como estaba.
; ----------------------------------------------------------------------
copia_con_xor:		; Copia un dibujo con XOR
	di			;310f
	push bc			;3110
	push de			;3111
	push hl			;3112
	call lee_pantalla		;3113   ; trae de la VRAM a 0x2800 el trozo que se va a cambiar
	pop hl			;3116
	pop de			;3117
	pop bc			;3118
	push ix		;3119
	push de			;311b
	call dir_vram		;311c   ; pasa una direccion de la pantalla del Spectrum
	pop hl			;311f
	ld ix,02800h		;3120   ; donde ha quedado lo que habia
	srl b		;3124   ; B / 8 = filas de casillas
	srl b		;3126
	srl b		;3128
	ld a,b			;312a
	ld (031a1h),a		;312b   ; escribe dentro de la instruccion de 0x31A0
	ld a,c			;312e
	sla a		;312f   ; C x 8 bytes
	sla a		;3131
	sla a		;3133
	ld (0319dh),a		;3135   ; escribe dentro de la instruccion de 0x319C
	ld b,000h		;3138   ; C x 8
xor_fila:		; Una fila de casillas
	push hl			;313a
	ld a,c			;313b
	ld (03191h),a		;313c   ; escribe dentro de la instruccion de 0x3190
	ld a,e			;313f
	out (099h),a		;3140   ; direccion de la VRAM, byte bajo
	ld a,d			;3142
	out (099h),a		;3143   ; y byte alto
xor_casilla:		; Las ocho lineas de una casilla
	push hl			;3145
	ld a,(ix+000h)		;3146   ; lo que habia
	xor (hl)			;3149   ; con XOR el dibujo
	out (098h),a		;314a   ; a la VRAM
	add hl,bc			;314c
	inc ix		;314d
	ld a,(ix+000h)		;314f
	xor (hl)			;3152   ; XOR
	out (098h),a		;3153   ; a la VRAM
	add hl,bc			;3155
	inc ix		;3156
	ld a,(ix+000h)		;3158
	xor (hl)			;315b   ; XOR
	out (098h),a		;315c   ; a la VRAM
	add hl,bc			;315e
	inc ix		;315f
	ld a,(ix+000h)		;3161
	xor (hl)			;3164   ; XOR
	out (098h),a		;3165   ; a la VRAM
	add hl,bc			;3167
	inc ix		;3168
	ld a,(ix+000h)		;316a
	xor (hl)			;316d   ; XOR
	out (098h),a		;316e   ; a la VRAM
	add hl,bc			;3170
	inc ix		;3171
	ld a,(ix+000h)		;3173
	xor (hl)			;3176   ; XOR
	out (098h),a		;3177   ; a la VRAM
	add hl,bc			;3179
	inc ix		;317a
	ld a,(ix+000h)		;317c
	xor (hl)			;317f   ; XOR
	out (098h),a		;3180   ; a la VRAM
	add hl,bc			;3182
	inc ix		;3183
	ld a,(ix+000h)		;3185
	xor (hl)			;3188   ; XOR
	out (098h),a		;3189   ; a la VRAM
	add hl,bc			;318b
	inc ix		;318c
	pop hl			;318e
	inc hl			;318f   ; la casilla de al lado
	ld a,000h		;3190   ; cuantas quedan; el numero lo escribe 0x313C o 0x3193
	dec a			;3192
	ld (03191h),a		;3193   ; escribe dentro de la instruccion de 0x3190
	jp nz,xor_casilla		;3196
	inc d			;3199   ; la fila siguiente de la VRAM
	pop hl			;319a
	push bc			;319b
	ld c,000h		;319c   ; el numero lo escribe 0x3135
	add hl,bc			;319e   ; la fila siguiente del dibujo
	pop bc			;319f
	ld a,000h		;31a0   ; cuantas quedan; el numero lo escribe 0x312B o 0x31A3
	dec a			;31a2
	ld (031a1h),a		;31a3   ; escribe dentro de la instruccion de 0x31A0
	jp nz,xor_fila		;31a6
	pop ix		;31a9
	ei			;31ab
	ret			;31ac
lee_pantalla:		; Trae de la VRAM a 0x2800 el trozo que se va a cambiar
	call dir_vram		;31ad   ; pasa una direccion de la pantalla del Spectrum
	ld a,d			;31b0
	sub 040h		;31b1   ; sin el bit de escribir: para leer
	ld d,a			;31b3
	ld hl,02800h		;31b4   ; lo que habia en la pantalla
	srl b		;31b7   ; B / 8 = filas de casillas
	srl b		;31b9
	srl b		;31bb
	ld a,b			;31bd
	ld (0320fh),a		;31be   ; escribe dentro de la instruccion de 0x320E
	ld a,c			;31c1
	sla a		;31c2   ; C x 8 bytes
	sla a		;31c4
	sla a		;31c6
	ld (0320ch),a		;31c8   ; escribe dentro de la instruccion de 0x320B
	ld b,000h		;31cb
lee_fila:		; Una fila de casillas
	ld a,c			;31cd
	ld (03201h),a		;31ce   ; escribe dentro de la instruccion de 0x3200
	ld a,e			;31d1
	out (099h),a		;31d2   ; direccion de la VRAM, byte bajo
	ld a,d			;31d4
	out (099h),a		;31d5   ; y byte alto
	nop			;31d7
lee_casilla:		; Las ocho lineas de una casilla
	nop			;31d8
	in a,(098h)		;31d9   ; lee de la VRAM
	ld (hl),a			;31db   ; a 0x2800, seguidas
	inc hl			;31dc
	nop			;31dd
	in a,(098h)		;31de   ; lee de la VRAM
	ld (hl),a			;31e0
	inc hl			;31e1
	nop			;31e2
	in a,(098h)		;31e3   ; lee de la VRAM
	ld (hl),a			;31e5
	inc hl			;31e6
	nop			;31e7
	in a,(098h)		;31e8   ; lee de la VRAM
	ld (hl),a			;31ea
	inc hl			;31eb
	nop			;31ec
	in a,(098h)		;31ed   ; lee de la VRAM
	ld (hl),a			;31ef
	inc hl			;31f0
	nop			;31f1
	in a,(098h)		;31f2   ; lee de la VRAM
	ld (hl),a			;31f4
	inc hl			;31f5
	nop			;31f6
	in a,(098h)		;31f7   ; lee de la VRAM
	ld (hl),a			;31f9
	inc hl			;31fa
	nop			;31fb
	in a,(098h)		;31fc   ; lee de la VRAM
	ld (hl),a			;31fe
	inc hl			;31ff
	ld a,000h		;3200   ; cuantas quedan; el numero lo escribe 0x31CE o 0x3203
	dec a			;3202
	ld (03201h),a		;3203   ; escribe dentro de la instruccion de 0x3200
	jp nz,lee_casilla		;3206
	inc d			;3209   ; la fila siguiente
	push bc			;320a
	ld c,000h		;320b   ; el numero lo escribe 0x31C8
	pop bc			;320d
	ld a,000h		;320e   ; el numero lo escribe 0x31BE o 0x3211
	dec a			;3210
	ld (0320fh),a		;3211   ; escribe dentro de la instruccion de 0x320E
	jp nz,lee_fila		;3214
	ret			;3217

; ----------------------------------------------------------------------
; HL = siete colores del Spectrum; DE = direccion de la tabla de colores de la VRAM, con el bit de escribir.
; ----------------------------------------------------------------------
pinta_franja:		; Pinta los colores de siete casillas seguidas
	di			;3218
	ld c,007h		;3219   ; siete casillas
	ld a,e			;321b
	out (099h),a		;321c   ; direccion de la VRAM, byte bajo
	ld a,d			;321e
	out (099h),a		;321f   ; y byte alto
	ld de,02f00h		;3221   ; la tabla de colores
pinta_franja_casilla:		; Las ocho lineas de una casilla, del mismo color
	ld e,(hl)			;3224   ; el color del Spectrum
	ld a,(de)			;3225   ; el del MSX
	out (098h),a		;3226   ; a la VRAM
	ld e,(hl)			;3228
	ld a,(de)			;3229
	out (098h),a		;322a   ; a la VRAM
	ld e,(hl)			;322c
	ld a,(de)			;322d
	out (098h),a		;322e   ; a la VRAM
	ld e,(hl)			;3230
	ld a,(de)			;3231
	out (098h),a		;3232   ; a la VRAM
	ld e,(hl)			;3234
	ld a,(de)			;3235
	out (098h),a		;3236   ; a la VRAM
	ld e,(hl)			;3238
	ld a,(de)			;3239
	out (098h),a		;323a   ; a la VRAM
	ld e,(hl)			;323c
	ld a,(de)			;323d
	out (098h),a		;323e   ; a la VRAM
	ld e,(hl)			;3240
	ld a,(de)			;3241
	out (098h),a		;3242   ; a la VRAM
	inc hl			;3244   ; la casilla siguiente
	dec c			;3245
	jp nz,pinta_franja_casilla		;3246
	ei			;3249
	ret			;324a
nada:		; No hace nada: en el Spectrum aqui se llenaba una linea de colores
	ret			;324b

; ----------------------------------------------------------------------
; Los dos bandoleros del menu van con un color por linea, el mismo dibujo dos veces.
; ----------------------------------------------------------------------
color_bandoleros:		; Pinta los colores de los dos bandoleros del menu
	ld hl,01bf8h		;324c   ; los colores, en arranque.asm
	ld de,02608h		;324f   ; casilla 1 de la fila 6
	ld a,006h		;3252   ; 6 columnas
	ld (03672h),a		;3254   ; escribe dentro de la instruccion de 0x3671
	ld a,00bh		;3257   ; 11 filas
	ld (0366ah),a		;3259   ; escribe dentro de la instruccion de 0x3669
	call color_por_lineas		;325c   ; copia a la VRAM un trozo de colores que va por lineas
	ld hl,01bf8h		;325f   ; los colores de los dos bandoleros del menu
	ld de,026c8h		;3262   ; casilla 25 de la fila 6
	ld a,006h		;3265   ; 6 columnas
	ld (03672h),a		;3267   ; escribe dentro de la instruccion de 0x3671
	ld a,00bh		;326a   ; 11 filas
	ld (0366ah),a		;326c   ; escribe dentro de la instruccion de 0x3669
	jp color_por_lineas		;326f   ; copia a la VRAM un trozo de colores que va por lineas

; ----------------------------------------------------------------------
; HL = direccion de los colores del Spectrum; C = color del texto (0 a 7). Cada letra son dos casillas de alto, y el color va cambiando linea a linea.
; ----------------------------------------------------------------------
color_letra:		; Pinta los colores de una letra
	di			;3272
	call dir_color		;3273   ; pasa la direccion de un color del Spectrum a la de la pantalla
	call dir_vram		;3276   ; pasa una direccion de la pantalla del Spectrum
	ld a,d			;3279   ; la fila de casillas en 0x2000
	add a,020h		;327a   ; la tabla de colores
	ld d,a			;327c
	ld hl,032dbh		;327d   ; los ocho degradados de las letras, de 16 lineas cada uno
	ld a,c			;3280   ; cual de los ocho degradados
	and 007h		;3281   ; cual de los ocho degradados
	add a,a			;3283   ; x 16
	add a,a			;3284
	add a,a			;3285
	add a,a			;3286
	add a,l			;3287
	ld l,a			;3288
	adc a,h			;3289
	sub l			;328a
	ld h,a			;328b
color_letra_hl:		; Pinta una letra con el degradado HL
	ld a,002h		;328c   ; dos casillas
	ld (032d1h),a		;328e   ; escribe dentro de la instruccion de 0x32D0
color_letra_hl_1:
	ld a,e			;3291
	out (099h),a		;3292   ; direccion de la VRAM, byte bajo
	ld a,d			;3294
	out (099h),a		;3295   ; y byte alto
	ld a,(hl)			;3297   ; una linea del degradado
	inc hl			;3298
	out (098h),a		;3299   ; a la VRAM
	nop			;329b
	nop			;329c
	nop			;329d
	ld a,(hl)			;329e
	inc hl			;329f
	out (098h),a		;32a0   ; a la VRAM
	nop			;32a2
	nop			;32a3
	nop			;32a4
	ld a,(hl)			;32a5
	inc hl			;32a6
	out (098h),a		;32a7   ; a la VRAM
	nop			;32a9
	nop			;32aa
	nop			;32ab
	ld a,(hl)			;32ac
	inc hl			;32ad
	out (098h),a		;32ae   ; a la VRAM
	nop			;32b0
	nop			;32b1
	nop			;32b2
	ld a,(hl)			;32b3
	inc hl			;32b4
	out (098h),a		;32b5   ; a la VRAM
	nop			;32b7
	nop			;32b8
	nop			;32b9
	ld a,(hl)			;32ba
	inc hl			;32bb
	out (098h),a		;32bc   ; a la VRAM
	nop			;32be
	nop			;32bf
	nop			;32c0
	ld a,(hl)			;32c1
	inc hl			;32c2
	out (098h),a		;32c3   ; a la VRAM
	nop			;32c5
	nop			;32c6
	nop			;32c7
	ld a,(hl)			;32c8
	inc hl			;32c9
	out (098h),a		;32ca   ; a la VRAM
	nop			;32cc
	nop			;32cd
	nop			;32ce
	inc d			;32cf   ; la casilla de debajo
	ld a,000h		;32d0   ; cuantas quedan; el numero lo escribe 0x328E o 0x32D3
	dec a			;32d2
	ld (032d1h),a		;32d3   ; escribe dentro de la instruccion de 0x32D0
	jp nz,color_letra_hl_1		;32d6
	ei			;32d9
	ret			;32da

; ----------------------------------------------------------------------
; DATOS degradados: Los ocho degradados de las letras, de 16 lineas cada uno
;   0x32db..0x335b  (128 bytes)
DATA_degradados:
	defb 051h,051h,071h,071h,0e1h,0e1h,0f1h,0f1h,0e1h,0e1h,071h,071h,051h,051h,051h,051h	; 32db  QQqq......qqQQQQ
	defb 051h,051h,071h,071h,0e1h,0e1h,0f1h,0f1h,0e1h,0e1h,071h,071h,051h,051h,051h,051h	; 32eb  QQqq......qqQQQQ
	defb 061h,061h,081h,081h,091h,091h,0a1h,0a1h,091h,091h,081h,081h,061h,061h,061h,061h	; 32fb  aa..........aaaa
	defb 081h,081h,091h,091h,0a1h,0a1h,0f1h,0f1h,0a1h,0a1h,091h,091h,081h,081h,081h,081h	; 330b  ................
	defb 0c1h,0c1h,021h,021h,031h,031h,0a1h,0a1h,031h,031h,021h,021h,0c1h,0c1h,0c1h,0c1h	; 331b  ..!!11..11!!....
	defb 051h,051h,071h,071h,0e1h,0e1h,0f1h,0f1h,0e1h,0e1h,071h,071h,051h,051h,051h,051h	; 332b  QQqq......qqQQQQ
	defb 081h,081h,091h,091h,0a1h,0a1h,0f1h,0f1h,0a1h,0a1h,091h,091h,081h,081h,081h,081h	; 333b  ................
	defb 051h,051h,071h,071h,0e1h,0e1h,0f1h,0f1h,0e1h,0e1h,071h,071h,051h,051h,051h,051h	; 334b  QQqq......qqQQQQ

; ======================================================================
; CODIGO 0x335b..0x3419  (190 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Las dos lineas del menu que dicen con que se juega. D y E = 7 para lo elegido, que va en azules, y 2 para lo otro, que se queda en rojos.
; ----------------------------------------------------------------------
marca_opciones:		; Marca TECLADO o JOYSTICK en el menu
	di			;335b
	ld hl,06958h		;335c   ; fila 9, columna 11
	ld a,d			;335f
	push de			;3360
	push hl			;3361
	call marca_opcion		;3362   ; pinta los colores de diez letras
	pop hl			;3365
	pop de			;3366
	inc h			;3367   ; tres filas mas abajo
	inc h			;3368
	inc h			;3369
	ld a,e			;336a
	call marca_opcion		;336b   ; pinta los colores de diez letras
	ei			;336e
	ret			;336f
marca_opcion:		; Pinta los colores de diez letras
	ld b,00ah		;3370   ; diez letras
	ex de,hl			;3372
	ld hl,032fbh		;3373   ; el degradado 2
	and 007h		;3376
	cp 002h		;3378
	jr z,marca_letra		;337a   ; el 2: sin elegir
	ld hl,032ebh		;337c   ; elegida: el degradado 1
marca_letra:		; Una letra
	push hl			;337f
	push de			;3380
	call color_letra_hl		;3381   ; pinta una letra con el degradado HL
	pop de			;3384
	pop hl			;3385
	ld a,e			;3386
	add a,008h		;3387   ; la letra de al lado
	ld e,a			;3389
	djnz marca_letra		;338a
	ret			;338c
fondo_duelo:		; Pone los colores del duelo: la calle, el cielo y el suelo
	ld bc,00180h		;338d   ; 384 casillas de cielo
	call cielo		;3390   ; desde la fila 5
	ld de,03000h		;3393   ; la fila 16
	call horizonte		;3396   ; el horizonte
	ld hl,019f8h		;3399   ; los colores del suelo de la pantalla de juego
	ld de,03600h		;339c
	ld bc,00200h		;339f   ; las filas 22 y 23
	jp copia_vram		;33a2   ; copia BC bytes de HL a la VRAM DE
fondo_fases:		; Pone los colores de la pantalla de elegir la fase
	ld bc,00100h		;33a5   ; 256 casillas de cielo
	call cielo		;33a8   ; desde la fila 5
	ld de,02d00h		;33ab   ; la fila 13
	jp horizonte		;33ae   ; el horizonte
cielo:		; Llena BC casillas con el color del cielo
	ld (033c6h),bc		;33b1   ; el ld bc de 0x33C5
	ld de,06500h		;33b5   ; desde la fila 5
	di			;33b8
	ld a,e			;33b9
	out (099h),a		;33ba   ; direccion de la VRAM, byte bajo
	ld a,d			;33bc
	out (099h),a		;33bd   ; y byte alto
	ld hl,02f00h		;33bf   ; la tabla de colores
	ld l,028h		;33c2
	ld l,(hl)			;33c4   ; papel 5, tinta 0: cian
	ld bc,00100h		;33c5   ; el numero lo escribe 0x33B1
	call llena_casillas		;33c8   ; llena casillas con el color L
	ret			;33cb
llena_casillas:		; Llena casillas con el color L
	ld a,l			;33cc
	out (098h),a		;33cd   ; a la VRAM
	nop			;33cf
	nop			;33d0
	ld a,l			;33d1
	out (098h),a		;33d2   ; a la VRAM
	nop			;33d4
	nop			;33d5
	ld a,l			;33d6
	out (098h),a		;33d7   ; a la VRAM
	nop			;33d9
	nop			;33da
	ld a,l			;33db
	out (098h),a		;33dc   ; a la VRAM
	nop			;33de
	nop			;33df
	ld a,l			;33e0
	out (098h),a		;33e1   ; a la VRAM
	nop			;33e3
	nop			;33e4
	ld a,l			;33e5
	out (098h),a		;33e6   ; a la VRAM
	nop			;33e8
	nop			;33e9
	ld a,l			;33ea
	out (098h),a		;33eb   ; a la VRAM
	nop			;33ed
	nop			;33ee
	ld a,l			;33ef
	out (098h),a		;33f0   ; a la VRAM
	nop			;33f2
	nop			;33f3
	dec bc			;33f4
	ld a,b			;33f5
	or c			;33f6
	jp nz,llena_casillas		;33f7   ; hasta que BC llegue a 0
	ret			;33fa
horizonte:		; Pinta tres filas de casillas con el degradado del horizonte
	ld b,020h		;33fb   ; 32 columnas
horizonte_1:
	push bc			;33fd
	push de			;33fe
	ld hl,03419h		;33ff   ; el degradado del horizonte
	ld a,001h		;3402   ; una columna
	ld (03672h),a		;3404   ; escribe dentro de la instruccion de 0x3671
	ld a,003h		;3407   ; tres filas
	ld (0366ah),a		;3409   ; escribe dentro de la instruccion de 0x3669
	call color_por_lineas		;340c   ; copia a la VRAM un trozo de colores que va por lineas
	pop de			;340f
	ld hl,00008h		;3410   ; la columna de al lado
	add hl,de			;3413   ; la columna de al lado
	ex de,hl			;3414
	pop bc			;3415
	djnz horizonte_1		;3416
	ret			;3418

; ----------------------------------------------------------------------
; DATOS horizonte_colores: El degradado del horizonte: 24 lineas
;   0x3419..0x3431  (24 bytes)
DATA_horizonte_colores:
	defb 01ch,01ch,012h,01ch,012h,012h,012h,013h	; 3419  ........
	defb 012h,013h,013h,012h,013h,01ah,013h,013h	; 3421  ........
	defb 01ah,013h,01ah,01ah,01bh,01ah,01bh,01bh	; 3429  ........

; ======================================================================
; CODIGO 0x3431..0x3549  (280 bytes)
; ======================================================================


color_dos_casillas:		; Pinta dos casillas seguidas con el color C del Spectrum
	di			;3431
	call dir_color		;3432   ; pasa la direccion de un color del Spectrum a la de la pantalla
	call dir_vram		;3435   ; pasa una direccion de la pantalla del Spectrum
	ld a,e			;3438
	out (099h),a		;3439   ; direccion de la VRAM, byte bajo
	ld a,d			;343b
	add a,020h		;343c
	out (099h),a		;343e   ; y ya para escribir
	ld hl,02f00h		;3440   ; la tabla de colores
	ld l,c			;3443
	ld a,(hl)			;3444
	ld d,002h		;3445   ; dos casillas
	call color_casilla		;3447   ; llena casillas con el color A
	ei			;344a
	ret			;344b
color_casilla:		; Llena casillas con el color A
	out (098h),a		;344c   ; a la VRAM
	nop			;344e
	nop			;344f
	nop			;3450
	out (098h),a		;3451   ; a la VRAM
	nop			;3453
	nop			;3454
	nop			;3455
	out (098h),a		;3456   ; a la VRAM
	nop			;3458
	nop			;3459
	nop			;345a
	out (098h),a		;345b   ; a la VRAM
	nop			;345d
	nop			;345e
	nop			;345f
	out (098h),a		;3460   ; a la VRAM
	nop			;3462
	nop			;3463
	nop			;3464
	out (098h),a		;3465   ; a la VRAM
	nop			;3467
	nop			;3468
	nop			;3469
	out (098h),a		;346a   ; a la VRAM
	nop			;346c
	nop			;346d
	nop			;346e
	out (098h),a		;346f   ; a la VRAM
	nop			;3471
	nop			;3472
	nop			;3473
	dec d			;3474
	jp nz,color_casilla		;3475
	ret			;3478

; ----------------------------------------------------------------------
; Aqui empieza el juego.
; ----------------------------------------------------------------------
inicio:		; Pone la interrupcion y va del menu a la partida, para siempre
	di			;3479
	ld a,0c3h		;347a   ; un jp
	ld (00038h),a		;347c   ; en 0x0038
	ld hl,03097h		;347f   ; la rutina que mueve el azar y vuelve
	ld (00039h),hl		;3482   ; guarda la direccion de la interrupcion
	ei			;3485
	ld sp,05ff0h		;3486   ; en el Spectrum, debajo del BASIC
	call prepara_nombres		;3489   ; pone en orden los nombres de las casillas
	call baja_records		;348c   ; quita 200
	xor a			;348f   ; el borde, negro
	call borde		;3490   ; pone el borde del color A del Spectrum
al_menu:		; Vuelve al menu
	call borra_pantalla		;3493   ; borra la pantalla, fondo negro y tinta blanca
	ld hl,05000h		;3496   ; 0x5000: un dibujo en blanco
	ld de,05001h		;3499
	ld bc,000ffh		;349c
	ld (hl),000h		;349f
	ldir		;34a1   ; llena 256 bytes
	ld hl,00101h		;34a3   ; se juega con el teclado y desde la fase 1
	ld (05cb0h),hl		;34a6   ; guarda 1, teclado; 0, mando
	call 0c7c0h		;34a9   ; menu_y_partida - en juego.asm | el menu, la partida y las puntuaciones
	jr al_menu		;34ac

; ----------------------------------------------------------------------
; La tabla de puntuaciones viene del Spectrum con marcas mas altas. Aqui se le quitan 200.000 puntos a cada una, y las que no llegan se quedan en 100.
; ----------------------------------------------------------------------
baja_records:		; Quita 200.000 puntos a cada marca
	ld hl,06200h		;34ae   ; las 30 marcas, de seis cifras
	ld b,01eh		;34b1   ; 30 marcas
	ld de,00006h		;34b3   ; de seis cifras
baja_una_marca:		; Baja una marca
	ld a,(hl)			;34b6   ; la primera cifra
	cp 032h		;34b7   ; un 2?
	jr nc,baja_una_marca_1		;34b9
	ld (hl),030h		;34bb   ; no: 000100
	inc hl			;34bd
	ld (hl),030h		;34be
	inc hl			;34c0
	ld (hl),030h		;34c1
	inc hl			;34c3
	ld (hl),031h		;34c4   ; el 1
	inc hl			;34c6
	ld (hl),030h		;34c7
	inc hl			;34c9
	ld (hl),030h		;34ca
	inc hl			;34cc
	jr otra_marca		;34cd   ; la marca siguiente
baja_una_marca_1:
	dec a			;34cf   ; el 2 se queda en 0
	dec a			;34d0
	ld (hl),a			;34d1
	add hl,de			;34d2
otra_marca:		; La marca siguiente
	djnz baja_una_marca		;34d3
	ret			;34d5

; ----------------------------------------------------------------------
; El teclado se lee de los puertos 0xAA y 0xA9, sin la BIOS.
; ----------------------------------------------------------------------
lee_numeros:		; Lee las teclas de los numeros
	ld a,0f0h		;34d6   ; fila 0: del 0 al 7
	out (0aah),a		;34d8   ; la fila del teclado
	in a,(0a9h)		;34da   ; sus teclas: 0, pulsada
	rrca			;34dc   ; bit 0, el 1; bit 1, el 2; bit 2, el 3; y el 0, en el acarreo y en el bit 7
	ret			;34dd
espera_tecla:		; Espera a que se pulse una tecla
	ld c,0efh		;34de   ; una antes de la fila 0
espera_tecla_1:
	inc c			;34e0   ; la fila siguiente
	ld a,c			;34e1
	cp 0f9h		;34e2   ; pasada la 8
	jr nc,espera_tecla		;34e4   ; desde la fila 0 otra vez
	out (0aah),a		;34e6   ; la fila del teclado
	in a,(0a9h)		;34e8   ; sus teclas: 0, pulsada
	inc a			;34ea
	ret nz			;34eb   ; alguna pulsada
	jr espera_tecla_1		;34ec
espera_soltar:		; Espera a que no haya ninguna tecla pulsada
	ld c,0efh		;34ee   ; una antes de la fila 0
	ld b,000h		;34f0
espera_soltar_1:
	inc c			;34f2   ; la fila siguiente
	ld a,c			;34f3
	cp 0f9h		;34f4   ; pasada la 8
	jr nc,espera_soltar_2		;34f6
	out (0aah),a		;34f8   ; la fila del teclado
	in a,(0a9h)		;34fa   ; sus teclas: 0, pulsada
	xor b			;34fc   ; XOR de las nueve filas
	ld b,a			;34fd
	jr espera_soltar_1		;34fe
espera_soltar_2:
	ld a,b			;3500
	cp 0ffh		;3501   ; nueve filas sin tecla dan 0xFF
	jp nz,espera_soltar		;3503   ; queda alguna
	ret			;3506

; ----------------------------------------------------------------------
; Mover: O y P o las flechas. Devuelve 0xFF con los bits a cero de lo pulsado: el 0, derecha; el 1, izquierda.
; ----------------------------------------------------------------------
lee_mover:		; Lee las teclas de mover
	ld c,0ffh		;3507   ; nada pulsado
	ld a,0f4h		;3509   ; fila 4: K L M N O P Q R
	out (0aah),a		;350b   ; la fila del teclado
	in a,(0a9h)		;350d   ; sus teclas: 0, pulsada
	bit 5,a		;350f   ; la P
	jr nz,lee_mover_1		;3511
	res 0,c		;3513   ; derecha
lee_mover_1:
	bit 4,a		;3515   ; la O
	jr nz,lee_mover_2		;3517
	res 1,c		;3519   ; izquierda
lee_mover_2:
	ld a,0f8h		;351b   ; fila 8: espacio y flechas
	out (0aah),a		;351d   ; la fila del teclado
	in a,(0a9h)		;351f   ; sus teclas: 0, pulsada
	bit 7,a		;3521   ; la flecha derecha
	jr nz,lee_mover_3		;3523
	res 0,c		;3525   ; derecha
lee_mover_3:
	bit 4,a		;3527   ; la flecha izquierda
	jr nz,lee_mover_4		;3529
	res 1,c		;352b   ; izquierda
lee_mover_4:
	ld a,c			;352d
	push af			;352e
	ld a,(03549h)		;352f   ; lo que habia pulsado la vez anterior
	bit 0,c		;3532   ; derecha pulsada?
	jr z,lee_mover_5		;3534
	bit 0,a		;3536   ; y antes?
	call z,nombres_en_orden		;3538   ; se acaba de soltar: los nombres, en orden
lee_mover_5:
	bit 1,c		;353b   ; izquierda pulsada?
	jr z,lee_mover_6		;353d
	bit 1,a		;353f   ; y antes?
	call z,nombres_en_orden		;3541   ; se acaba de soltar
lee_mover_6:
	pop af			;3544
	ld (03549h),a		;3545
	ret			;3548

; ----------------------------------------------------------------------
; DATOS mover_antes: Lo que habia pulsado la vez anterior
;   0x3549..0x354a  (1 bytes)
DATA_mover_antes:
	defb 000h	; 3549

; ======================================================================
; CODIGO 0x354a..0x3598  (78 bytes)
; ======================================================================


nombres_en_orden:		; Deja las casillas de la pantalla en su sitio despues de correr las puertas
	xor a			;354a
	ld (036d0h),a		;354b
	call nombres_0_511		;354e   ; los dos tercios de arriba
	jp vuelca_nombres		;3551   ; a la VRAM
lee_letras_k_r:		; Lee la fila de la K a la R
	ld a,0f4h		;3554   ; fila 4
	out (0aah),a		;3556   ; la fila del teclado
	in a,(0a9h)		;3558   ; sus teclas: 0, pulsada
	ret			;355a
borde_negro:		; Pone el borde negro
	xor a			;355b
	call borde		;355c   ; pone el borde del color A del Spectrum
	ld a,001h		;355f   ; deja A = 1
	ret			;3561
borde_color:		; Pone el borde del color A del Spectrum
	and 007h		;3562
	call borde		;3564   ; pone el borde del color A del Spectrum
	ld b,003h		;3567   ; y deja B = 3
	ret			;3569

; ----------------------------------------------------------------------
; Recorre las filas 0 a 8 y devuelve en A el caracter de la primera tecla pulsada, o 0.
; ----------------------------------------------------------------------
lee_tecla:		; Lee una tecla para escribir el nombre
	ld de,03598h		;356a   ; sus caracteres
	ld l,0f0h		;356d   ; fila 0
	ld b,009h		;356f   ; nueve filas
lee_tecla_1:
	push bc			;3571
	ld b,008h		;3572   ; ocho teclas
	ld a,l			;3574
	out (0aah),a		;3575   ; la fila del teclado
	in a,(0a9h)		;3577   ; sus teclas: 0, pulsada
lee_tecla_2:
	sra a		;3579   ; el bit que sale, a 0
	jr nc,lee_tecla_3		;357b   ; pulsada
	inc de			;357d
	djnz lee_tecla_2		;357e
	inc l			;3580   ; la fila siguiente
	pop bc			;3581
	djnz lee_tecla_1		;3582
	ld a,000h		;3584   ; ninguna
	ret			;3586
lee_tecla_3:
	ld a,008h		;3587
	sub b			;3589
	pop bc			;358a
	ld b,a			;358b
	ld a,(de)			;358c
	cp 020h		;358d   ; el espacio vale
	ret z			;358f
	add a,020h		;3590   ; los numeros y las letras salen con 0x20 mas
	cp 030h		;3592
	ret nc			;3594
	sub 020h		;3595   ; RETURN y BS, como son
	ret			;3597

; ----------------------------------------------------------------------
; DATOS teclas: Que caracter da cada tecla de las filas 0 a 8; 0x0D, RETURN;
;   0x0C, la de borrar
;   0x3598..0x35e1  (73 bytes)
DATA_teclas:
	defb 030h,031h,032h,033h,034h,035h,036h,037h	; 3598  01234567
	defb 038h,039h,02dh,03dh,05ch,05bh,05dh,03bh	; 35a0  89-=\[];
	defb 02eh,027h,02ch,02eh,02fh,02eh,041h,042h	; 35a8  .',./.AB
	defb 043h,044h,045h,046h,047h,048h,049h,04ah	; 35b0  CDEFGHIJ
	defb 04bh,04ch,04dh,04eh,04fh,050h,051h,052h	; 35b8  KLMNOPQR
	defb 053h,054h,055h,056h,057h,058h,059h,05ah	; 35c0  STUVWXYZ
	defb 023h,020h,020h,024h,020h,031h,032h,033h	; 35c8  #  $ 123
	defb 034h,035h,020h,020h,020h,020h,020h,00dh	; 35d0  45     .
	defb 020h,020h,020h,00ch,020h,020h,020h,020h	; 35d8     .    
	defb 020h	; 35e0

; ======================================================================
; CODIGO 0x35e1..0x36d0  (239 bytes)
; ======================================================================


lee_joystick:		; Lee el mando del puerto 1
	ld b,000h		;35e1
	ld a,00fh		;35e3   ; registro 15 del PSG
	out (0a0h),a		;35e5
	in a,(0a2h)		;35e7
	and 0afh		;35e9   ; mando 1
	out (0a1h),a		;35eb
	ld a,00eh		;35ed   ; registro 14
	out (0a0h),a		;35ef
	in a,(0a2h)		;35f1
	rra			;35f3
	jr c,lee_joystick_1		;35f4   ; arriba
	set 3,b		;35f6
lee_joystick_1:
	rra			;35f8   ; abajo
	jr c,lee_joystick_2		;35f9
	set 2,b		;35fb   ; bit 2
lee_joystick_2:
	rra			;35fd   ; izquierda
	jr c,lee_joystick_3		;35fe
	set 1,b		;3600   ; bit 1
lee_joystick_3:
	rra			;3602   ; derecha
	jr c,lee_joystick_4		;3603
	set 0,b		;3605   ; bit 0
lee_joystick_4:
	rra			;3607   ; un boton
	jr c,lee_joystick_5		;3608
	set 4,b		;360a   ; bit 4: disparo
lee_joystick_5:
	rra			;360c   ; el otro
	jr c,lee_joystick_6		;360d
	set 4,b		;360f   ; tambien
lee_joystick_6:
	ld a,b			;3611
	ret			;3612

; ----------------------------------------------------------------------
; La pantalla del Spectrum: 0x4000-0x57FF, tres tercios, linea de la casilla en los tres bits bajos de H. En la VRAM: fila en D, columna y linea en E.
; ----------------------------------------------------------------------
dir_vram:		; Pasa una direccion de la pantalla del Spectrum (HL) a la de la VRAM, en DE
	ld a,h			;3613
	and 078h		;3614   ; el tercio, y el bit de escribir
	rrca			;3616
	rrca			;3617
	rrca			;3618
	rl l		;3619   ; la fila dentro del tercio, de los tres bits altos de L
	rla			;361b
	rl l		;361c
	rla			;361e
	rl l		;361f
	rla			;3621
	ld d,a			;3622   ; D = fila
	ld a,h			;3623
	and 007h		;3624   ; la linea de la casilla
	add a,l			;3626   ; y la columna x 8
	ld e,a			;3627
	ret			;3628
dir_color:		; Pasa la direccion de un color del Spectrum a la de la pantalla
	ld a,h			;3629
	and 003h		;362a   ; el tercio
	sla a		;362c
	sla a		;362e
	sla a		;3630
	add a,040h		;3632
	ld h,a			;3634
	ret			;3635
color_msx:		; Pasa el color A del Spectrum al del MSX
	push hl			;3636
	push de			;3637
	ld hl,02f00h		;3638   ; la tabla de colores
	and 07fh		;363b   ; sin el parpadeo
	ld e,a			;363d
	ld d,000h		;363e
	add hl,de			;3640
	ld a,(hl)			;3641
	pop de			;3642
	pop hl			;3643
	ret			;3644
borde:		; Pone el borde del color A del Spectrum
	di			;3645
	and 007h		;3646
	rlca			;3648   ; de tinta a papel
	rlca			;3649
	rlca			;364a
	call color_msx		;364b   ; pasa el color A del Spectrum al del MSX
	out (099h),a		;364e   ; solo cuenta el medio byte bajo
	ld a,087h		;3650
	out (099h),a		;3652   ; al registro 7 del VDP
	ei			;3654
	ret			;3655
lee_fila_6:		; Lee la fila de las mayusculas; no la llama nadie
	ld a,0f6h		;3656
	out (0aah),a		;3658   ; la fila del teclado
	in a,(0a9h)		;365a   ; sus teclas: 0, pulsada
	ret			;365c
color_partida:		; Pone los colores de la pantalla de juego
	ld hl,003f8h		;365d   ; los de arranque.asm
	ld de,02000h		;3660   ; la tabla de colores
	ld bc,01800h		;3663   ; 6.144 bytes
	jp copia_vram		;3666   ; copia BC bytes de HL a la VRAM DE

; ----------------------------------------------------------------------
; HL = colores por filas de pixeles; DE = VRAM. Las filas de casillas las escriben antes en 0x3669 y las columnas en 0x3672.
; ----------------------------------------------------------------------
color_por_lineas:		; Copia a la VRAM un trozo de colores que va por lineas
	ld b,000h		;3669   ; filas de casillas; el numero lo escribe 0x3259 o 0x326C
color_por_lineas_1:
	push bc			;366b
	push de			;366c
	ld b,008h		;366d   ; ocho lineas
color_por_lineas_2:
	push bc			;366f
	push de			;3670
	ld b,000h		;3671   ; el numero lo escribe 0x3254 o 0x3267
color_por_lineas_3:
	push bc			;3673
	push hl			;3674
	push de			;3675
	ld bc,00001h		;3676   ; de uno en uno
	call copia_vram		;3679   ; copia BC bytes de HL a la VRAM DE
	pop de			;367c
	ld hl,00008h		;367d
	add hl,de			;3680   ; la casilla de al lado
	ex de,hl			;3681
	pop hl			;3682
	inc hl			;3683
	pop bc			;3684
	djnz color_por_lineas_3		;3685
	pop de			;3687
	inc de			;3688   ; la linea siguiente
	pop bc			;3689
	djnz color_por_lineas_2		;368a
	pop de			;368c
	ex de,hl			;368d
	ld bc,00100h		;368e   ; la fila de debajo
	add hl,bc			;3691
	ex de,hl			;3692
	pop bc			;3693
	djnz color_por_lineas_1		;3694
	ret			;3696

; ----------------------------------------------------------------------
; Las puertas se corren moviendo los nombres de las casillas, no los dibujos: 22 pasos de una columna. De las 13 filas de las puertas se mueven
; una vez cada dos cuadros, y las cinco del suelo, en todos.
; ----------------------------------------------------------------------
corre_derecha:		; Corre las puertas hacia la derecha: se pasa a la de la izquierda
	ld b,00bh		;3697
	sla b		;3699   ; 22 pasos
corre_derecha_1:
	push bc			;369b
	bit 0,b		;369c   ; los pasos pares
	ld hl,037d3h		;369e   ; la fila 3, por el final
	ld b,00dh		;36a1   ; 13 filas
	call z,gira_filas_der		;36a3   ; gira B filas de 32 casillas una columna a la derecha
	ld hl,03973h		;36a6   ; la fila 16
	ld b,005h		;36a9   ; 5 filas
	call gira_filas_der		;36ab   ; gira B filas de 32 casillas una columna a la derecha
	call vuelca_nombres		;36ae   ; lleva los 768 nombres a la VRAM, justo despues del cuadro
	pop bc			;36b1
	djnz corre_derecha_1		;36b2
	ret			;36b4
gira_filas_der:		; Gira B filas de 32 casillas una columna a la derecha
	push bc			;36b5
	push hl			;36b6
	push hl			;36b7
	ld de,0fff6h		;36b8
	add hl,de			;36bb   ; diez casillas antes
	ld a,(hl)			;36bc   ; la que entra por la izquierda
	pop hl			;36bd
	push hl			;36be
	pop de			;36bf
	dec hl			;36c0
	ld bc,0001fh		;36c1
	lddr		;36c4   ; las otras 31, una a la derecha
	ld (de),a			;36c6   ; por el otro lado
	pop hl			;36c7
	ld bc,00020h		;36c8   ; la fila de debajo
	add hl,bc			;36cb
	pop bc			;36cc
	djnz gira_filas_der		;36cd
	ret			;36cf

; ----------------------------------------------------------------------
; DATOS sin_lector: A cero cada vez que se colocan los nombres; no lo lee
;   nadie
;   0x36d0..0x36d1  (1 bytes)
DATA_sin_lector:
	defb 000h	; 36d0

; ======================================================================
; CODIGO 0x36d1..0x3754  (131 bytes)
; ======================================================================


corre_izquierda:		; Corre las puertas hacia la izquierda: se pasa a la de la derecha
	ld b,00bh		;36d1
	sla b		;36d3   ; 22 pasos
corre_izquierda_1:
	push bc			;36d5
	bit 0,b		;36d6   ; los pasos pares
	ld hl,037b4h		;36d8   ; la fila 3, por el principio
	ld b,00dh		;36db   ; 13 filas
	call z,gira_filas_izq		;36dd   ; gira B filas de 32 casillas una columna a la izquierda
	ld hl,03954h		;36e0   ; la fila 16
	ld b,005h		;36e3   ; 5 filas
	call gira_filas_izq		;36e5   ; gira B filas de 32 casillas una columna a la izquierda
	call vuelca_nombres		;36e8   ; lleva los 768 nombres a la VRAM, justo despues del cuadro
	pop bc			;36eb
	djnz corre_izquierda_1		;36ec
	ret			;36ee
gira_filas_izq:		; Gira B filas de 32 casillas una columna a la izquierda
	push bc			;36ef
	push hl			;36f0
	push hl			;36f1
	ld de,0000ah		;36f2
	add hl,de			;36f5   ; diez casillas despues
	ld a,(hl)			;36f6   ; la que entra por la derecha
	pop hl			;36f7
	push hl			;36f8
	pop de			;36f9
	inc hl			;36fa
	ld bc,0001fh		;36fb
	ldir		;36fe   ; las otras 31, una a la izquierda
	ld (de),a			;3700   ; por el otro lado
	pop hl			;3701
	ld bc,00020h		;3702   ; la fila de debajo
	add hl,bc			;3705
	pop bc			;3706
	djnz gira_filas_izq		;3707
	ret			;3709
vuelca_nombres:		; Lleva los 768 nombres a la VRAM, justo despues del cuadro
	ei			;370a   ; para que no se vea a medias
	halt			;370b   ; espera al cuadro siguiente
	ld hl,03754h		;370c   ; la copia en la RAM de la tabla de nombres
	ld de,01800h		;370f
	ld bc,00300h		;3712
	call copia_vram		;3715   ; copia BC bytes de HL a la VRAM DE
	ret			;3718
copia_vram:		; Copia BC bytes de HL a la VRAM DE
	ex de,hl			;3719
	call dir_escribir		;371a   ; prepara la VRAM para escribir en HL
copia_vram_byte:		; Un byte
	ld a,(de)			;371d
	out (098h),a		;371e   ; a la VRAM
	inc de			;3720
	dec bc			;3721
	ld a,b			;3722
	or c			;3723
	jr nz,copia_vram_byte		;3724   ; hasta que BC llegue a 0
	ei			;3726
	ret			;3727
dir_escribir:		; Prepara la VRAM para escribir en HL
	ld a,l			;3728
	di			;3729
	out (099h),a		;372a   ; direccion de la VRAM, byte bajo
	ld a,h			;372c
	and 03fh		;372d   ; sin pasar de 16 KB
	or 040h		;372f   ; escribir
	out (099h),a		;3731   ; y byte alto
	ex (sp),hl			;3733   ; espera
	ex (sp),hl			;3734
	ret			;3735
prepara_nombres:		; Pone en orden los nombres de las casillas
	ld hl,03754h		;3736   ; la copia de los nombres
	ld bc,00000h		;3739
prepara_nombres_1:
	ld (hl),c			;373c
	inc hl			;373d
	inc bc			;373e
	ld a,b			;373f
	cp 003h		;3740   ; tres veces 256
	jr nz,prepara_nombres_1		;3742
	ret			;3744
nombres_0_511:		; Pone en orden los dos primeros tercios; el de abajo no se corre
	ld hl,03754h		;3745   ; la copia en la RAM de la tabla de nombres
	ld bc,00000h		;3748
nombres_0_511_1:
	ld (hl),c			;374b
	inc hl			;374c
	inc bc			;374d
	ld a,b			;374e
	cp 002h		;374f   ; dos veces 256
	jr nz,nombres_0_511_1		;3751
	ret			;3753

; ----------------------------------------------------------------------
; DATOS nombres: La copia en la RAM de la tabla de nombres: 768 casillas
;   0x3754..0x3a54  (768 bytes)
DATA_nombres:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3754  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3774  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3794  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 37b4  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 37d4  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 37f4  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3814  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3834  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3854  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3874  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3894  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 38b4  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 38d4  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 38f4  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3914  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3934  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3954  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3974  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3994  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 39b4  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 39d4  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 39f4  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3a14  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3a34  ................................
