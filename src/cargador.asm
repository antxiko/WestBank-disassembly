; ==========================================================================
; WEST BANK - MSX (Dinamic) - el cargador
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0d73c


; ======================================================================
; CODIGO 0xd73c..0xd7a8  (108 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El cargador. BLOAD"cas:",R lo trae a 0xD73C y salta aqui. Pone RAM en las cuatro paginas, lee los cuatro bloques que siguen (sin
; cabecera, con la forma de los del Spectrum: una marca, los datos y el XOR de todos) y salta al juego. No mira si la lectura ha ido bien.
; ----------------------------------------------------------------------
inicio:		; Carga la pantalla y el juego y lo arranca
	di			;d73c
	ld sp,0fde8h		;d73d   ; pila libre por encima de lo que va a cargar
	call busca_ram		;d740   ; busca la RAM de las paginas 0, 1 y 2
	call ram_0		;d743   ; RAM en la pagina 0: desde aqui no hay BIOS a la vista
	call ram_1		;d746   ; RAM en la pagina 1
	call ram_2		;d749   ; RAM en la pagina 2
	ld hl,0dac0h		;d74c   ; esta cinta no trae nada en 0xDAC0
	ld de,002bch		;d74f   ; 0x02BC: donde el juego busca su lista de cambios (0x033A)
	ld bc,00064h		;d752   ; 100 bytes
	ldir		;d755   ; lo que haya en la RAM en ese momento
	call apaga_pantalla		;d757   ; imagen apagada mientras se lee la pantalla de carga
	ld ix,088b8h		;d75a   ; a 0x88B8
	ld de,03064h		;d75e   ; 12.388 bytes
	xor a			;d761   ; marca 0
	scf			;d762   ; con acarreo, leer
	call lee_bloque		;d763   ; lee de la cinta DE bytes a IX
	ld hl,0891ch		;d766   ; los 100 primeros bytes no son dibujo
	ld de,00000h		;d769   ; patrones
	ld bc,01800h		;d76c   ; 6.144 bytes
	call a_la_vram		;d76f   ; copia BC bytes de HL a la VRAM DE
	ld hl,0a11ch		;d772   ; los colores
	ld de,02000h		;d775   ; a la tabla de colores
	ld bc,01800h		;d778   ; 6.144 bytes
	call a_la_vram		;d77b   ; copia BC bytes de HL a la VRAM DE
	call enciende_pantalla		;d77e   ; imagen encendida
	ld ix,00320h		;d781   ; el primer trozo del juego, a 0x0320
	ld de,03ce0h		;d785   ; 15.584 bytes
	xor a			;d788
	scf			;d789
	call lee_bloque		;d78a   ; lee de la cinta DE bytes a IX
	ld ix,04000h		;d78d   ; el segundo, a 0x4000
	ld de,04000h		;d791   ; 16.384 bytes
	xor a			;d794
	scf			;d795
	call lee_bloque		;d796   ; lee de la cinta DE bytes a IX
	ld ix,08000h		;d799   ; el tercero, a 0x8000
	ld de,04e4ch		;d79d   ; 20.044 bytes
	xor a			;d7a0
	scf			;d7a1
	call lee_bloque		;d7a2   ; lee de la cinta DE bytes a IX
	jp 00320h		;d7a5   ; al arranque del juego

; ----------------------------------------------------------------------
; DATOS ranuras: Las ranuras de antes (0xA8 y 0xFFFF) y las que ponen la RAM
;   en todas las paginas; las llena 0xD828
;   0xd7a8..0xd7ac  (4 bytes)
DATA_ranuras:
	defb 000h,000h,000h,000h	; d7a8

; ======================================================================
; CODIGO 0xd7ac..0xd922  (374 bytes)
; ======================================================================


a_la_vram:		; Copia BC bytes de HL a la VRAM DE
	di			;d7ac
	ex de,hl			;d7ad   ; VRAM en HL
	call pon_direccion		;d7ae   ; prepara la VRAM para escribir en HL
	ex de,hl			;d7b1   ; VRAM en DE otra vez
a_la_vram_1:
	ld a,(hl)			;d7b2   ; un byte
	out (098h),a		;d7b3   ; a la VRAM
	inc hl			;d7b5
	dec bc			;d7b6
	ld a,b			;d7b7
	or c			;d7b8
	jp nz,a_la_vram_1		;d7b9   ; hasta que BC llegue a 0
	ret			;d7bc
pon_direccion:		; Prepara la VRAM para escribir en HL
	ld a,l			;d7bd   ; byte bajo
	out (099h),a		;d7be   ; direccion de la VRAM, byte bajo
	ld a,h			;d7c0   ; byte alto
	and 03fh		;d7c1
	or 040h		;d7c3   ; escribir
	out (099h),a		;d7c5   ; y byte alto
	ex (sp),hl			;d7c7   ; espera
	ex (sp),hl			;d7c8
	ret			;d7c9
apaga_pantalla:		; Apaga la imagen
	di			;d7ca
	in a,(099h)		;d7cb   ; deja libre el puerto
	ld a,0a0h		;d7cd   ; 0xA0: sin imagen y con interrupciones
	out (099h),a		;d7cf   ; al registro 0 del VDP
	ld a,081h		;d7d1   ; registro 1
	out (099h),a		;d7d3   ; al registro 1 del VDP
	ret			;d7d5
enciende_pantalla:		; Enciende la imagen
	di			;d7d6
	in a,(099h)		;d7d7   ; deja libre el puerto
	ld a,0e0h		;d7d9   ; 0xE0: con imagen y con interrupciones
	out (099h),a		;d7db   ; al registro 0 del VDP
	ld a,081h		;d7dd   ; registro 1
	out (099h),a		;d7df   ; al registro 1 del VDP
	ret			;d7e1

; ----------------------------------------------------------------------
; Seis entradas para poner en cada pagina lo de antes (0xD7E2, 0xD7E7 y 0xD7EC) o la RAM (0xD7F1, 0xD7F6 y 0xD7FB). El cargador usa las tres ultimas.
; ----------------------------------------------------------------------
antes_0:		; Lo de antes en la pagina 0; no la llama nadie
	ld hl,0d7a9h		;d7e2   ; las ranuras de antes
	jr pagina_0		;d7e5   ; cambia la pagina 0
antes_1:		; Lo de antes en la pagina 1; no la llama nadie
	ld hl,0d7a9h		;d7e7   ; las ranuras de antes
	jr pagina_1		;d7ea   ; cambia la pagina 1
antes_2:		; Lo de antes en la pagina 2; no la llama nadie
	ld hl,0d7a9h		;d7ec   ; las ranuras de antes
	jr pagina_2		;d7ef   ; cambia la pagina 2
ram_0:		; RAM en la pagina 0
	ld hl,0d7abh		;d7f1   ; las ranuras con la RAM
	jr pagina_0		;d7f4   ; cambia la pagina 0
ram_1:		; RAM en la pagina 1
	ld hl,0d7abh		;d7f6   ; las ranuras con la RAM
	jr pagina_1		;d7f9   ; cambia la pagina 1
ram_2:		; RAM en la pagina 2
	ld hl,0d7abh		;d7fb   ; las ranuras con la RAM
	jr pagina_2		;d7fe   ; cambia la pagina 2
pagina_0:		; Cambia la pagina 0
	ld d,003h		;d800   ; los dos bits de la pagina
	ld e,0fch		;d802   ; y los demas
	jr pon_ranura		;d804   ; pone en 0xFFFF y en 0xA8 los bits de una pagina
pagina_1:		; Cambia la pagina 1
	ld d,00ch		;d806   ; los dos bits de la pagina
	ld e,0f3h		;d808   ; y los demas
	jr pon_ranura		;d80a   ; pone en 0xFFFF y en 0xA8 los bits de una pagina
pagina_2:		; Cambia la pagina 2
	ld d,030h		;d80c   ; los dos bits de la pagina
	ld e,0cfh		;d80e   ; y los demas
pon_ranura:		; Pone en 0xFFFF y en 0xA8 los bits de una pagina
	di			;d810
	ld a,(hl)			;d811   ; la secundaria que se quiere
	and d			;d812   ; sus dos bits
	ld b,a			;d813
	ld a,(0ffffh)		;d814   ; la que hay
	cpl			;d817   ; se lee del reves
	and e			;d818   ; lo de las otras paginas
	or b			;d819
	ld (0ffffh),a		;d81a
	dec hl			;d81d   ; la primaria, un byte antes
	ld a,(hl)			;d81e   ; la que se quiere
	and d			;d81f
	ld b,a			;d820
	in a,(0a8h)		;d821
	and e			;d823
	or b			;d824
	out (0a8h),a		;d825
	ret			;d827
busca_ram:		; Busca en que ranura hay RAM para las paginas 0, 1 y 2
	di			;d828
	ld a,(08000h)		;d829   ; se guarda lo que hay en 0x8000, para dejarlo como estaba
	push af			;d82c
	call apunta_antes		;d82d   ; apunta las ranuras de ahora
	ld hl,00024h		;d830   ; 0x0024: ENASLT de la BIOS
	ld (0d88bh),hl		;d833   ; la llamada de 0xD88A
	ld hl,04000h		;d836   ; pagina 1
	call prueba_ranuras		;d839   ; prueba las 16 ranuras hasta que en HL se puede escribir
	ld hl,08000h		;d83c   ; pagina 2
	call prueba_ranuras		;d83f   ; prueba las 16 ranuras hasta que en HL se puede escribir
	ld hl,enaslt		;d842   ; para la pagina 0 no vale la BIOS, que esta en ella
	ld de,0afc8h		;d845
	ld bc,0007ah		;d848   ; 122 bytes
	ldir		;d84b   ; se lleva una copia de ENASLT a 0xAFC8
	ld hl,0afc8h		;d84d
	ld (0d88bh),hl		;d850   ; y es la que se llama
	ld hl,00000h		;d853   ; pagina 0
	call prueba_ranuras		;d856   ; prueba las 16 ranuras hasta que en HL se puede escribir
	call apunta_ram		;d859   ; apunta las ranuras con RAM
	ld a,(0d7a8h)		;d85c
	out (0a8h),a		;d85f   ; vuelve a las ranuras de antes
	ld a,(0d7a9h)		;d861
	ld (0ffffh),a		;d864
	pop af			;d867
	ld (08000h),a		;d868   ; y 0x8000, como estaba
	ei			;d86b
	ret			;d86c
apunta_antes:		; Apunta las ranuras de ahora
	ld hl,0d7a8h		;d86d
	jr apunta_ram_1		;d870
apunta_ram:		; Apunta las ranuras con RAM
	ld hl,0d7aah		;d872
apunta_ram_1:
	in a,(0a8h)		;d875   ; la primaria
	ld (hl),a			;d877
	inc hl			;d878
	ld a,(0ffffh)		;d879   ; la secundaria
	cpl			;d87c   ; se lee del reves
	ld (hl),a			;d87d
	ret			;d87e
prueba_ranuras:		; Prueba las 16 ranuras hasta que en HL se puede escribir
	ld a,080h		;d87f   ; ranura 0, con secundarias
	ld c,004h		;d881   ; cuatro primarias
prueba_ranuras_1:
	and 083h		;d883   ; quita la secundaria
	ld b,004h		;d885   ; cuatro secundarias
prueba_ranuras_2:
	push af			;d887
	push bc			;d888
	push hl			;d889
	call 00024h		;d88a   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT, el de la BIOS o la copia; el numero lo escribe 0xD833 o 0xD850
	pop hl			;d88d
	ld (hl),020h		;d88e   ; escribe un 0x20
	ld a,(hl)			;d890   ; y lo lee
	cp 020h		;d891
	jr nz,prueba_ranuras_3		;d893   ; no es RAM
	ld (hl),0fah		;d895   ; y un 0xFA
	ld a,(hl)			;d897
	cp 0fah		;d898
	jr z,hay_ram		;d89a   ; es RAM
prueba_ranuras_3:
	pop bc			;d89c
	pop af			;d89d
	add a,004h		;d89e   ; la secundaria siguiente
	djnz prueba_ranuras_2		;d8a0
	inc a			;d8a2   ; la primaria siguiente
	dec c			;d8a3
	jr nz,prueba_ranuras_1		;d8a4
	ret			;d8a6
hay_ram:		; Hay RAM y se queda puesta
	pop bc			;d8a7
	pop af			;d8a8
	ret			;d8a9

; ----------------------------------------------------------------------
; Copia del ENASLT de la BIOS, escrita para 0xAFC8: sus saltos y llamadas van a esa direccion. 0xD842 la lleva alli.
; ----------------------------------------------------------------------
enaslt:		; Pone en la pagina de HL la ranura A, sin la BIOS
	call 0afe8h		;d8aa   ; mascaras y bits: es 0xD8CA
	jp m,0afd5h		;d8ad   ; si hay secundaria: es 0xD8B7
	in a,(0a8h)		;d8b0
	and c			;d8b2   ; las otras paginas
	or b			;d8b3   ; la nueva
	out (0a8h),a		;d8b4
	ret			;d8b6
enaslt_sec:		; Lo mismo con ranura secundaria
	push hl			;d8b7
	call 0b00ch		;d8b8   ; cambia la secundaria: es 0xD8EE
	ld c,a			;d8bb   ; la primaria
	ld b,000h		;d8bc
	ld a,l			;d8be   ; el valor nuevo de 0xFFFF
	and h			;d8bf
	or d			;d8c0
	ld hl,0fcc5h		;d8c1   ; SLTTBL: la BIOS apunta ahi las secundarias
	add hl,bc			;d8c4
	ld (hl),a			;d8c5
	pop hl			;d8c6
	ld a,c			;d8c7
	jr enaslt		;d8c8
mascaras:		; Saca las mascaras de la ranura A y la pagina de HL
	push af			;d8ca
	ld a,h			;d8cb   ; la pagina, de los dos bits altos
	rlca			;d8cc
	rlca			;d8cd
	and 003h		;d8ce
	ld e,a			;d8d0
	ld a,0c0h		;d8d1   ; los dos bits de una pagina
	rlca			;d8d3
	rlca			;d8d4
	dec e			;d8d5
	jp p,0aff1h		;d8d6   ; es 0xD8D3
	ld e,a			;d8d9   ; E = los de la que se cambia
	cpl			;d8da
	ld c,a			;d8db   ; C = los de las demas
	pop af			;d8dc
	push af			;d8dd
	and 003h		;d8de   ; la ranura primaria
	inc a			;d8e0
	ld b,a			;d8e1
	ld a,0abh		;d8e2
mascaras_1:
	add a,055h		;d8e4   ; la repite en las cuatro paginas
	djnz mascaras_1		;d8e6
	ld d,a			;d8e8
	and e			;d8e9
	ld b,a			;d8ea   ; B = la de esa pagina
	pop af			;d8eb
	and a			;d8ec   ; bit 7: hay secundaria
	ret			;d8ed
secundaria:		; Cambia la secundaria de la pagina
	push af			;d8ee
	ld a,d			;d8ef
	and 0c0h		;d8f0   ; la pagina 3
	ld c,a			;d8f2
	pop af			;d8f3
	push af			;d8f4
	ld d,a			;d8f5
	in a,(0a8h)		;d8f6
	ld b,a			;d8f8
	and 03fh		;d8f9
	or c			;d8fb   ; la primaria en la pagina 3, para llegar a su 0xFFFF
	out (0a8h),a		;d8fc
	ld a,d			;d8fe
	rrca			;d8ff
	rrca			;d900
	and 003h		;d901   ; la secundaria
	ld d,a			;d903
	ld a,0abh		;d904
	add a,055h		;d906   ; la repite en las cuatro paginas
	dec d			;d908
	jp p,0b024h		;d909   ; es 0xD906
	and e			;d90c   ; la de esa pagina
	ld d,a			;d90d
	ld a,e			;d90e
	cpl			;d90f
	ld h,a			;d910
	ld a,(0ffffh)		;d911   ; lo que hay, del reves
	cpl			;d914
	ld l,a			;d915
	and h			;d916
	or d			;d917
	ld (0ffffh),a		;d918
	ld a,b			;d91b
	out (0a8h),a		;d91c   ; la pagina 3, como estaba
	pop af			;d91e
	and 003h		;d91f   ; deja la primaria
	ret			;d921

; ----------------------------------------------------------------------
; DATOS hueco_ff: Dos bytes sin uso
;   0xd922..0xd924  (2 bytes)
DATA_hueco_ff:
	defb 0ffh,0ffh	; d922

; ======================================================================
; CODIGO 0xd924..0xd9e8  (196 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Lee de la cinta un bloque como los del Spectrum: marca A, DE bytes a IX. Las rutinas de la BIOS TAPION, TAPIN y STMOTR estan en la pagina 0,
; tapada por la RAM: monta en 0xFC9A una rutina que cambia la ranura, llama a la BIOS y vuelve a cambiarla. Aprovecha las 24 posiciones
; de variables del casete (0xFC8E-0xFCA5), que guarda en la pila y devuelve al final.
; ----------------------------------------------------------------------
lee_bloque:		; Lee de la cinta DE bytes a IX
	di			;d924
	di			;d925
	ex af,af'			;d926   ; la marca, para luego
	exx			;d927
	push bc			;d928
	push de			;d929
	push hl			;d92a
	ld hl,0fca6h		;d92b   ; detras de la ultima variable
	ld b,00ch		;d92e   ; 12 palabras
lee_bloque_1:
	dec hl			;d930
	ld d,(hl)			;d931
	dec hl			;d932
	ld e,(hl)			;d933
	push de			;d934   ; a la pila
	djnz lee_bloque_1		;d935
	ld a,h			;d937   ; A = 0xFC
	ld h,b			;d938
	ld l,b			;d939
	add hl,sp			;d93a   ; HL = la pila de ahora
	ld sp,0fca4h		;d93b   ; la pila, al final de las variables del casete
	ld de,0c961h		;d93e   ; en 0xFC9A queda esta rutina: out (c),l / exx / call 0x00E1 / exx / out (c),h / ret
	push de			;d941
	ld de,0edd9h		;d942
	push de			;d945
	ld de,000e1h		;d946
	push de			;d949
	ld de,0cdd9h		;d94a
	push de			;d94d
	ld de,069edh		;d94e
	push de			;d951
	push hl			;d952   ; y debajo, la pila de verdad
	exx			;d953
	ld c,0a8h		;d954   ; puerto de las ranuras
	in h,(c)		;d956   ; H = las de ahora, con RAM
	and h			;d958   ; A valia 0xFC
	ld l,a			;d959   ; L = lo mismo con la BIOS en la pagina 0
	call 0fc9ah		;d95a   ; BIOS RTYCNT - Interrupt control. | TAPION: espera el tono
	jr c,otro_byte_1		;d95d   ; ha fallado
	ld a,0e4h		;d95f   ; 0x00E4 en la llamada: TAPIN
	ld (0fc9eh),a		;d961
	call 0fc9ah		;d964   ; BIOS RTYCNT - Interrupt control. | la marca
	jr c,otro_byte_1		;d967   ; ha fallado
	ld b,a			;d969   ; el XOR empieza por ella
	ex af,af'			;d96a
	cp b			;d96b   ; es la que se pedia?
	scf			;d96c
	jr nz,otro_byte_1		;d96d   ; no
	jr otro_byte		;d96f   ; empieza por mirar si quedan bytes
un_byte:		; Guarda el byte leido
	pop af			;d971   ; el byte
	push ix		;d972
	exx			;d974
	pop bc			;d975   ; IX en BC
	ld hl,00372h		;d976   ; cae en 0xFC8E o mas arriba?
	add hl,bc			;d979
	jr nc,un_byte_1		;d97a   ; no
	ex de,hl			;d97c
	ld hl,0ffe8h		;d97d
	add hl,de			;d980   ; pasa de las variables del casete?
	jr c,un_byte_1		;d981   ; si
	pop hl			;d983   ; cae en ellas: el byte, a la copia de la pila
	push hl			;d984
	add hl,de			;d985
	ld (hl),a			;d986
	ld a,(bc)			;d987   ; y en su sitio, lo que habia
un_byte_1:
	ld (bc),a			;d988
	exx			;d989
	inc ix		;d98a   ; el siguiente
	dec de			;d98c
otro_byte:		; TAPIN: un byte de la cinta
	call 0fc9ah		;d98d   ; BIOS RTYCNT - Interrupt control. | la rutina montada en 0xFC9A
	jr c,otro_byte_1		;d990   ; ha fallado
	push af			;d992
	xor b			;d993   ; el XOR de todos
	ld b,a			;d994
	ld a,e			;d995   ; el color del borde, con el contador
	out (099h),a		;d996   ; para el registro 7 del VDP
	or d			;d998   ; quedan?
	ld a,087h		;d999
	out (099h),a		;d99b   ; al registro 7 del VDP
	jr nz,un_byte		;d99d   ; quedan
	pop af			;d99f   ; el acarreo de TAPIN
otro_byte_1:
	sbc a,a			;d9a0   ; 0 si ha ido bien
	or b			;d9a1   ; y el XOR de todo, que tiene que dar 0
	ex af,af'			;d9a2
fin_lectura:		; Para el motor y deja las variables del casete como estaban
	ld a,0f3h		;d9a3   ; 0x00F3 en la llamada: STMOTR
	ld (0fc9eh),a		;d9a5
	xor a			;d9a8   ; A = 0: para el motor
	call 0fc9ah		;d9a9   ; BIOS RTYCNT - Interrupt control.
	exx			;d9ac
	pop hl			;d9ad   ; la pila de antes
	ld sp,hl			;d9ae
	ld hl,0fc8eh		;d9af   ; las variables del casete
	ld b,00ch		;d9b2   ; 12 palabras
fin_lectura_1:
	pop de			;d9b4
	ld (hl),e			;d9b5
	inc hl			;d9b6
	ld (hl),d			;d9b7
	inc hl			;d9b8
fin_lectura_2:
	djnz fin_lectura_1		;d9b9
	pop hl			;d9bb
	pop de			;d9bc
	pop bc			;d9bd
	exx			;d9be
	ex af,af'			;d9bf
	cp 001h		;d9c0   ; con acarreo, el XOR ha dado 0: ha ido bien. El cargador no lo mira
	ret			;d9c2

; ----------------------------------------------------------------------
; Lo que queda de la rutina de lectura original, que leia la cinta por su cuenta sin la BIOS: la cinta del recopilatorio 5 Aniversario la trae
; entera en 0xD924-0xD9E7. En esta, 0xD924-0xD9C2 es otra rutina, que llama a la BIOS, y aqui sigue el final de la vieja. Nadie llega.
; ----------------------------------------------------------------------
resto_1:		; El final de la que esperaba un cambio en la cinta; no se llega
	add a,b			;d9c3
	jp z,fin_lectura_2		;d9c4
	ld a,c			;d9c7
	cpl			;d9c8
	ld c,a			;d9c9
	ld a,r		;d9ca
	and 00fh		;d9cc
	out (099h),a		;d9ce   ; para el registro 7 del VDP
	ld a,087h		;d9d0
	out (099h),a		;d9d2   ; al registro 7 del VDP
	scf			;d9d4
	ret			;d9d5
resto_2:		; Para el motor del casete y pone el borde negro; nadie lo llama
	ld e,013h		;d9d6
	ld a,009h		;d9d8   ; bit 4 del puerto C a 1: motor parado
	out (0abh),a		;d9da
	ld a,001h		;d9dc   ; color 1, negro
	out (099h),a		;d9de   ; para el registro 7 del VDP
	ld a,087h		;d9e0
	out (099h),a		;d9e2   ; al registro 7 del VDP
	ret			;d9e4
resto_3:		; El final de la rutina original; no se llega
	pop hl			;d9e5
	ei			;d9e6
	ret			;d9e7
