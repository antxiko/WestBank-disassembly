; ==========================================================================
; WEST BANK - MSX (Dinamic) - el juego
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x05b00


; ----------------------------------------------------------------------
; Etiquetas que no caen en ninguna posicion emitida del listado
; (destinos fuera del binario o dentro de una instruccion).
; ----------------------------------------------------------------------
L_6602:	equ 0x06602
L_6702:	equ 0x06702
L_676D:	equ 0x0676d
L_D5FC:	equ 0x0d5fc

; ----------------------------------------------------------------------
; DATOS zona_borrar: Hueco de 256 bytes a cero; al jugar, los 64 de 0x5B80 son
;   la tabla de saltos y desde 0x5BC0 van los duelistas o el nombre
;   0x5b00..0x5c00  (256 bytes)
DATA_zona_borrar:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5b00  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5b10  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5b20  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5b30  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5b40  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5b50  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5b60  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5b70  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5b80  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5b90  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5ba0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5bb0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5bc0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5bd0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5be0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5bf0  ................

; ----------------------------------------------------------------------
; DATOS variables_spectrum: Las variables del sistema de un Spectrum, tal como
;   estaban al grabar la memoria. El juego usa 0x5C78, 0x5CB0 y 0x5CB1
;   0x5c00..0x5d03  (259 bytes)
DATA_variables_spectrum:
	defb 0ffh,000h,01ah,020h,00dh,005h,021h,00dh,00dh,023h,005h,000h,000h,000h,010h,000h	; 5c00  ... ..!..#......
	defb 001h,000h,006h,000h,00bh,000h,001h,000h,001h,000h,006h,000h,010h,000h,000h,000h	; 5c10  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5c20  ................
	defb 000h,000h,000h,000h,000h,000h,000h,03ch,040h,000h,0ffh,0cdh,000h,0fch,05fh,0fch	; 5c30  .......<@....._.
	defb 061h,000h,00ah,000h,0ffh,0feh,0ffh,003h,007h,000h,000h,005h,05dh,000h,05dh,0f0h	; 5c40  a...........].].
	defb 05ch,0f5h,05ch,005h,05dh,029h,05dh,004h,05dh,006h,05dh,022h,05dh,028h,05dh,012h	; 5c50  \.\.])].].]"](].
	defb 000h,02ah,05dh,02ah,05dh,02ah,05dh,02dh,092h,05ch,008h,002h,000h,000h,0feh,0ffh	; 5c60  .*]*]*]-.\......
	defb 001h,000h,005h,000h,0b6h,01ah,000h,000h,0f0h,01ch,000h,058h,0ffh,000h,000h,021h	; 5c70  ...........X...!
	defb 000h,05bh,021h,017h,080h,040h,0e0h,050h,021h,014h,021h,017h,003h,007h,000h,007h	; 5c80  .[!..@.P!.!.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,00ah,000h,000h,000h,000h,00ah,000h	; 5c90  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5ca0  ................
	defb 000h,000h,0ffh,05fh,0ffh,0ffh,000h,0f0h,001h,021h,053h,005h,0cdh,07bh,000h,022h	; 5cb0  ..._.....!S..{."
	defb 0bah,05ch,0c9h,00ch,000h,001h,000h,000h,000h,012h,016h,033h,05dh,0ffh,0ffh,0ffh	; 5cc0  .\.........3]...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,001h,000h,0ffh,04dh,006h,000h,0b4h,05fh,003h,000h	; 5cd0  .........M..._..
	defb 000h,080h,0fdh,0ffh,080h,0fdh,003h,000h,000h,080h,0fdh,0ffh,0ffh,0ffh,0ffh,001h	; 5ce0  ................
	defb 0f4h,009h,0a8h,010h,04bh,0f4h,009h,0c4h,015h,053h,081h,00fh,0c4h,015h,052h,0f4h	; 5cf0  ....K....S....R.
	defb 0c3h,079h,034h	; 5d00

; ======================================================================
; CODIGO 0x5d03..0x5d42  (63 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Lo que queda del arranque del Spectrum. Empezaba en 0x5D00 esperando una tecla y borrando la pantalla; un jp 0x3479 le tapa el principio.
; ----------------------------------------------------------------------
arranque_spectrum:		; El arranque del Spectrum; no se llega aqui
	nop			;5d03
	or 0e0h		;5d04
	inc a			;5d06
	jr z,$-7		;5d07   ; a 0x5D00, a esperar otra vez
	ld a,002h		;5d09
	call 01601h		;5d0b   ; CHAN_OPEN de su ROM
	ld a,000h		;5d0e
	call 0229bh		;5d10   ; BORDER de su ROM
	ld hl,04000h		;5d13
	ld de,04001h		;5d16
	ld bc,01affh		;5d19
	ld (hl),000h		;5d1c
	ldir		;5d1e   ; llena 6912 bytes
	ld hl,00101h		;5d20   ; con el teclado y desde la primera fase
	ld (05cb0h),hl		;5d23   ; guarda 1, teclado; 0, mando
	nop			;5d26
	nop			;5d27
	nop			;5d28
	nop			;5d29
	nop			;5d2a
	nop			;5d2b
	nop			;5d2c
	nop			;5d2d
	nop			;5d2e
	nop			;5d2f
	nop			;5d30
	nop			;5d31
	nop			;5d32
	nop			;5d33
	nop			;5d34
	nop			;5d35
	nop			;5d36
	nop			;5d37
	nop			;5d38
	nop			;5d39
	nop			;5d3a
	nop			;5d3b
	nop			;5d3c
	nop			;5d3d
	nop			;5d3e
fin_spectrum:		; Seguia con el menu
	jp 03493h		;5d3f   ; al_menu - en msx.asm | vuelve al menu

; ----------------------------------------------------------------------
; DATOS hueco_1: "jp 0xEA90", el regreso al ensamblador con que se escribio
;   (sale al final de trece trozos), y ceros
;   0x5d42..0x5f5f  (541 bytes)
DATA_hueco_1:
	defb 0c3h,090h,0eah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5d42  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5d52  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5d62  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5d72  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5d82  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5d92  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5da2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5db2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5dc2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5dd2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5de2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5df2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5e02  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5e12  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5e22  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5e32  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5e42  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5e52  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5e62  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5e72  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5e82  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5e92  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5ea2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5eb2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5ec2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5ed2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5ee2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5ef2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5f02  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5f12  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5f22  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5f32  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5f42  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5f52  .............

; ----------------------------------------------------------------------
; DATOS pila_spectrum: Restos de la pila y de la zona de trabajo del BASIC del
;   Spectrum
;   0x5f5f..0x6000  (161 bytes)
DATA_pila_spectrum:
	defb 0e0h,057h,0f3h,00dh,0ceh,00bh,0e3h,050h,0ceh,00bh,0e4h,050h,01dh,017h,0f3h,00dh	; 5f5f  .W.....P...P....
	defb 0ceh,00bh,0f7h,050h,0ceh,00bh,0f8h,050h,0b1h,033h,0b1h,033h,012h,016h,0ffh,0ffh	; 5f6f  ...P...P.3.3....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c9h,05fh,024h,05dh,03ah,0ach,0f3h,019h	; 5f7f  ........._$]:...
	defb 024h,05dh,0bfh,05ch,008h,000h,000h,000h,0d8h,010h,002h,001h,0f0h,05ch,0bdh,012h	; 5f8f  $].\.........\..
	defb 092h,009h,0cfh,000h,08fh,01ch,011h,006h,076h,01bh,003h,013h,000h,03eh,032h,037h	; 5f9f  ........v....>27
	defb 035h,034h,033h,0e0h,057h,071h,00eh,0dbh,002h,04dh,000h,0efh,056h,000h,000h,09eh	; 5faf  543.Wq...M..V...
	defb 03eh,004h,03ch,0ceh,00bh,0f0h,050h,0ceh,00bh,0f1h,050h,010h,016h,0dch,00ah,0ceh	; 5fbf  >.<...P...P.....
	defb 00bh,0f7h,050h,00ah,016h,0dch,00ah,0b1h,033h,02eh,05dh,005h,000h,0b1h,033h,0f3h	; 5fcf  ..P.....3.]...3.
	defb 00dh,0b7h,02dh,02ah,05dh,03fh,005h,02bh,0c0h,02bh,02dh,065h,033h,0f0h,05ch,0edh	; 5fdf  ..-*]?.+.+-e3.\.
	defb 010h,00dh,000h,009h,000h,085h,01ch,010h,01ch,052h,01bh,076h,01bh,003h,013h,000h	; 5fef  .........R.v....
	defb 03eh	; 5fff

; ----------------------------------------------------------------------
; DATOS nombres_records: Los nombres de la tabla de puntuaciones, 30 de 16
;   letras
;   0x6000..0x61e0  (480 bytes)
DATA_nombres_records:
	defb 04ch,055h,043h,04bh,059h,020h,04ch,055h,043h,04bh,045h,020h,020h,020h,020h,020h	; 6000  LUCKY LUCKE     
	defb 042h,049h,04ch,04ch,059h,020h,054h,048h,045h,020h,04bh,049h,044h,020h,020h,020h	; 6010  BILLY THE KID   
	defb 042h,055h,046h,041h,04ch,04fh,020h,042h,049h,04ch,04ch,020h,020h,020h,020h,020h	; 6020  BUFALO BILL     
	defb 043h,041h,04ch,041h,04dh,049h,054h,059h,020h,04ah,041h,04eh,045h,020h,020h,020h	; 6030  CALAMITY JANE   
	defb 04ah,045h,053h,053h,045h,020h,04ah,041h,04dh,045h,053h,020h,020h,020h,020h,020h	; 6040  JESSE JAMES     
	defb 04ah,04fh,045h,020h,044h,041h,04ch,054h,04fh,04eh,020h,020h,020h,020h,020h,020h	; 6050  JOE DALTON      
	defb 054h,048h,045h,020h,047h,04fh,04fh,044h,020h,020h,020h,020h,020h,020h,020h,020h	; 6060  THE GOOD        
	defb 04ah,041h,043h,04bh,020h,054h,048h,045h,020h,046h,041h,053h,054h,020h,020h,020h	; 6070  JACK THE FAST   
	defb 044h,041h,056h,059h,020h,043h,052h,04fh,043h,04bh,045h,054h,054h,020h,020h,020h	; 6080  DAVY CROCKETT   
	defb 050h,041h,04eh,043h,048h,04fh,020h,056h,049h,04ch,04ch,041h,020h,020h,020h,020h	; 6090  PANCHO VILLA    
	defb 041h,04ch,056h,041h,052h,04fh,020h,04dh,041h,054h,045h,04fh,053h,020h,048h,020h	; 60a0  ALVARO MATEOS H 
	defb 04ah,041h,043h,04bh,020h,044h,041h,04ch,054h,04fh,04eh,020h,020h,020h,020h,020h	; 60b0  JACK DALTON     
	defb 054h,048h,04fh,04dh,059h,020h,057h,049h,04ch,04ch,049h,041h,04eh,053h,020h,020h	; 60c0  THOMY WILLIANS  
	defb 04ch,049h,042h,045h,052h,054h,059h,020h,042h,020h,020h,020h,020h,020h,020h,020h	; 60d0  LIBERTY B       
	defb 054h,048h,045h,020h,055h,047h,04ch,059h,020h,020h,020h,020h,020h,020h,020h,020h	; 60e0  THE UGLY        
	defb 047h,052h,041h,04ch,020h,047h,052h,041h,04eh,054h,020h,020h,020h,020h,020h,020h	; 60f0  GRAL GRANT      
	defb 04ah,049h,04dh,04dh,059h,020h,054h,048h,045h,020h,042h,04ch,041h,043h,04bh,020h	; 6100  JIMMY THE BLACK 
	defb 057h,049h,04ch,04ch,049h,041h,04dh,020h,044h,041h,04ch,054h,04fh,04eh,020h,020h	; 6110  WILLIAM DALTON  
	defb 054h,048h,045h,020h,042h,041h,044h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 6120  THE BAD         
	defb 047h,052h,041h,04ch,020h,043h,041h,053h,054h,045h,052h,020h,020h,020h,020h,020h	; 6130  GRAL CASTER     
	defb 046h,052h,041h,04eh,04bh,020h,04dh,041h,054h,041h,020h,020h,020h,020h,020h,020h	; 6140  FRANK MATA      
	defb 04bh,049h,054h,020h,057h,049h,04ch,04ch,049h,041h,04eh,053h,020h,020h,020h,020h	; 6150  KIT WILLIANS    
	defb 041h,04ch,042h,045h,052h,054h,020h,054h,048h,045h,020h,048h,045h,041h,056h,059h	; 6160  ALBERT THE HEAVY
	defb 054h,048h,045h,020h,053h,043h,052h,045h,057h,020h,04dh,041h,04eh,020h,020h,020h	; 6170  THE SCREW MAN   
	defb 041h,056h,045h,052h,045h,04ch,04ch,020h,044h,041h,04ch,054h,04fh,04eh,020h,020h	; 6180  AVERELL DALTON  
	defb 041h,04eh,044h,052h,045h,057h,020h,054h,048h,045h,020h,042h,045h,04ch,04ch,020h	; 6190  ANDREW THE BELL 
	defb 047h,052h,041h,04ch,020h,04ch,045h,045h,020h,020h,020h,020h,020h,020h,020h,020h	; 61a0  GRAL LEE        
	defb 054h,048h,045h,020h,043h,048h,049h,043h,04bh,045h,04eh,020h,04dh,041h,04eh,020h	; 61b0  THE CHICKEN MAN 
	defb 054h,048h,045h,020h,042h,04ch,04fh,04eh,044h,045h,020h,047h,049h,052h,04ch,020h	; 61c0  THE BLONDE GIRL 
	defb 054h,04fh,04dh,020h,053h,04dh,049h,054h,048h,020h,020h,020h,020h,020h,020h,020h	; 61d0  TOM SMITH       

; ----------------------------------------------------------------------
; DATOS nombre_31: Sitio de dos nombres mas: al meter uno, el ultimo se cae
;   aqui
;   0x61e0..0x6200  (32 bytes)
DATA_nombre_31:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 61e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03eh	; 61f0  ...............>

; ----------------------------------------------------------------------
; DATOS marcas: Las 30 marcas de seis cifras, sin los 200.000 puntos que
;   0x34AE les quita al empezar
;   0x6200..0x62b4  (180 bytes)
DATA_marcas:
	defb 032h,037h,035h,034h,033h,030h	; 6200
	defb 032h,036h,035h,039h,038h,030h	; 6206
	defb 032h,036h,033h,032h,033h,030h	; 620c
	defb 032h,035h,038h,039h,038h,030h	; 6212
	defb 032h,035h,034h,030h,037h,030h	; 6218
	defb 032h,035h,035h,034h,033h,030h	; 621e
	defb 032h,035h,030h,039h,039h,030h	; 6224
	defb 032h,034h,035h,034h,033h,030h	; 622a
	defb 032h,034h,030h,035h,031h,030h	; 6230
	defb 032h,034h,031h,036h,031h,030h	; 6236
	defb 032h,033h,031h,039h,034h,030h	; 623c
	defb 032h,032h,036h,034h,035h,030h	; 6242
	defb 032h,032h,036h,035h,032h,030h	; 6248
	defb 032h,032h,033h,033h,032h,030h	; 624e
	defb 032h,031h,033h,032h,033h,030h	; 6254
	defb 032h,030h,034h,035h,031h,030h	; 625a
	defb 032h,030h,030h,036h,034h,030h	; 6260
	defb 031h,039h,035h,039h,031h,030h	; 6266
	defb 031h,039h,036h,039h,030h,030h	; 626c
	defb 031h,039h,033h,030h,033h,030h	; 6272
	defb 031h,038h,038h,033h,032h,030h	; 6278
	defb 031h,037h,036h,035h,031h,030h	; 627e
	defb 031h,036h,034h,037h,036h,030h	; 6284
	defb 031h,035h,037h,031h,031h,030h	; 628a
	defb 031h,034h,039h,030h,037h,030h	; 6290
	defb 031h,033h,039h,039h,037h,030h	; 6296
	defb 031h,033h,035h,031h,035h,030h	; 629c
	defb 031h,032h,039h,031h,031h,030h	; 62a2
	defb 031h,032h,039h,037h,033h,030h	; 62a8
	defb 031h,032h,035h,039h,036h,030h	; 62ae

; ----------------------------------------------------------------------
; DATOS marcas_2: Mas marcas, que no se ven, y el sitio de la que se cae
;   0x62b4..0x6300  (76 bytes)
DATA_marcas_2:
	defb 031h,031h,035h,032h,034h,030h	; 62b4
	defb 031h,031h,035h,030h,034h,030h	; 62ba
	defb 031h,030h,035h,035h,039h,030h	; 62c0
	defb 031h,030h,032h,036h,037h,030h	; 62c6
	defb 030h,039h,039h,032h,030h,030h	; 62cc
	defb 030h,039h,036h,039h,036h,030h	; 62d2
	defb 030h,038h,038h,036h,032h,030h	; 62d8
	defb 030h,038h,034h,037h,032h,030h	; 62de
	defb 030h,037h,038h,030h,030h,030h	; 62e4
	defb 030h,036h,039h,039h,039h,030h	; 62ea
	defb 030h,036h,033h,031h,033h,030h	; 62f0
	defb 030h,035h,038h,035h,033h,030h	; 62f6
	defb 030h,030h,030h,035h	; 62fc

; ----------------------------------------------------------------------
; DATOS hueco_2: El final de la ultima marca y ceros
;   0x6300..0x6380  (128 bytes)
DATA_hueco_2:
	defb 030h,030h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6300  00..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6310  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6320  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6330  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6340  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6350  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6360  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6370  ................

; ======================================================================
; CODIGO 0x6380..0x6492  (274 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; La pantalla de N NIVEL: las teclas 1, 2 y 3 empiezan por la fase 1, la 3 o la 6.
; ----------------------------------------------------------------------
elige_fase:		; Pinta la pantalla de elegir la fase y espera el 1, el 2 o el 3
	ld de,05b80h		;6380   ; la tabla de saltos
	ld bc,00040h		;6383
	ldir		;6386   ; copia 64 bytes
	ld hl,04000h		;6388   ; lo que usaba el Spectrum para borrar; en el MSX, sin efecto
	ld de,04001h		;638b
	ld bc,01affh		;638e
	call 03000h		;6391   ; borra_pantalla - en msx.asm | borra la pantalla, fondo negro y tinta blanca
	nop			;6394   ; el ldir, quitado
	ld hl,058a0h		;6395
	ld de,058a1h		;6398
	ld bc,00100h		;639b
	nop			;639e
	nop			;639f
	nop			;63a0
	nop			;63a1
	ld bc,0005fh		;63a2
	call 033a5h		;63a5   ; fondo_fases - en msx.asm | pone los colores de la pantalla de elegir la fase
	nop			;63a8
	ld hl,064ach		;63a9   ; "FASE 1"
	ld a,001h		;63ac
	call rotulo_elegible		;63ae   ; escribe un rotulo debajo de la figura A
	ld hl,064b3h		;63b1   ; "FASE 3"
	ld a,002h		;63b4
	call rotulo_elegible		;63b6   ; escribe un rotulo debajo de la figura A
	ld hl,064bah		;63b9   ; "FASE 6"
	ld a,003h		;63bc
	call rotulo_elegible		;63be   ; escribe un rotulo debajo de la figura A
	ld hl,06492h		;63c1   ; "ELIGE LA FASE QUE QUIERAS"
	ld de,04023h		;63c4   ; fila 1, columna 3
	ld bc,00706h		;63c7   ; colores 6
	call 05b80h		;63ca   ; escribe - por la tabla de saltos | escribe un texto
	ld a,025h		;63cd   ; figura 0x25: el del traje, con la pistola
	ld b,001h		;63cf   ; la puerta 1
	call pinta_elegible		;63d1   ; pinta la figura A en la puerta B de las tres
	ld a,008h		;63d4   ; figura 0x08: el bandolero grande
	ld b,002h		;63d6   ; la puerta 2
	call pinta_elegible		;63d8   ; pinta la figura A en la puerta B de las tres
	ld a,019h		;63db   ; figura 0x19: el alto, sacando
	ld b,003h		;63dd   ; la puerta 3
	call pinta_elegible		;63df   ; pinta la figura A en la puerta B de las tres
	ld hl,05cb1h		;63e2   ; por donde se empieza: 1, 2 o 3
elige_tecla:		; Espera la tecla
	call 034d6h		;63e5   ; lee_numeros - en msx.asm | lee las teclas de los numeros
	nop			;63e8
	rra			;63e9
	jr nc,elige_1		;63ea   ; el 1
	rra			;63ec
	jr nc,elige_2		;63ed   ; el 2
	rra			;63ef
	jr nc,elige_3		;63f0   ; el 3
	jr elige_tecla		;63f2
elige_1:		; Empieza en la fase 1
	ld (hl),001h		;63f4   ; por donde se empieza
	ld a,026h		;63f6   ; figura 0x26: el del traje, cayendo
	ld b,001h		;63f8
	call tumba		;63fa   ; tira a la figura elegida
	ld a,001h		;63fd
	ld hl,064ach		;63ff   ; "FASE 1"
	jp parpadea_fase		;6402   ; ocho parpadeos del rotulo elegido
elige_2:		; Empieza en la fase 3
	ld (hl),002h		;6405   ; por donde se empieza
	ld a,009h		;6407   ; figura 0x09: el bandolero grande, cayendo
	ld b,002h		;6409
	call tumba		;640b   ; tira a la figura elegida
	ld a,002h		;640e
	ld hl,064b3h		;6410   ; "FASE 3"
	jp parpadea_fase		;6413   ; ocho parpadeos del rotulo elegido
elige_3:		; Empieza en la fase 6
	ld (hl),003h		;6416   ; por donde se empieza
	ld a,01ah		;6418   ; figura 0x1A: el alto, cayendo
	ld b,003h		;641a
	call tumba		;641c   ; tira a la figura elegida
	ld a,003h		;641f
	ld hl,064bah		;6421   ; "FASE 6"
	jp parpadea_fase		;6424   ; ocho parpadeos del rotulo elegido
tumba:		; Tira a la figura elegida
	push bc			;6427
	call pinta_elegible		;6428   ; cayendo
	call disparo_centro		;642b   ; y suena
	ld b,010h		;642e   ; 16 cuadros
tumba_1:
	halt			;6430   ; espera al cuadro siguiente
	djnz tumba_1		;6431   ; la espera
	pop bc			;6433
	ld a,027h		;6434   ; figura 0x27: el del traje, caido
	call pinta_elegible		;6436   ; en el suelo
	ret			;6439
pinta_elegible:		; Pinta la figura A en la puerta B de las tres
	push bc			;643a
	call 05b8fh		;643b   ; dir_figura - por la tabla de saltos | DE = donde esta la figura A
	ex de,hl			;643e
	pop af			;643f
	ld hl,040a2h		;6440
	dec a			;6443
	jr z,pinta_elegible_1		;6444
	ld hl,040adh		;6446   ; fila 5, columna 13
	dec a			;6449
	jr z,pinta_elegible_1		;644a
	ld hl,040b8h		;644c   ; fila 5, columna 24
pinta_elegible_1:
	ld b,058h		;644f   ; 88 lineas
	ld c,006h		;6451   ; 6 columnas
	call 05b92h		;6453   ; copia - por la tabla de saltos | copia un dibujo a la pantalla
	ret			;6456
parpadea_fase:		; Ocho parpadeos del rotulo elegido
	ld b,008h		;6457   ; ocho veces
	ld c,a			;6459
parpadea_fase_1:
	push hl			;645a
	push bc			;645b
	ld a,c			;645c
	call rotulo_elegible		;645d   ; escribe un rotulo debajo de la figura A
	ld b,010h		;6460   ; 16 cuadros
parpadea_fase_2:
	halt			;6462   ; espera al cuadro siguiente
	djnz parpadea_fase_2		;6463   ; la espera
	ld hl,064c1h		;6465   ; "seis espacios"
	pop bc			;6468
	push bc			;6469
	ld a,c			;646a
	call rotulo_elegible		;646b   ; escribe un rotulo debajo de la figura A
	ld b,010h		;646e   ; 16 cuadros
parpadea_fase_3:
	halt			;6470   ; espera al cuadro siguiente
	djnz parpadea_fase_3		;6471   ; la espera
	pop bc			;6473
	pop hl			;6474
	djnz parpadea_fase_1		;6475
	ld a,c			;6477
	call rotulo_elegible		;6478   ; escribe un rotulo debajo de la figura A
	ret			;647b
rotulo_elegible:		; Escribe un rotulo debajo de la figura A
	ld de,05022h		;647c
	dec a			;647f
	jr z,rotulo_elegible_1		;6480
	ld de,0502dh		;6482   ; fila 17, columna 13
	dec a			;6485
	jr z,rotulo_elegible_1		;6486
	ld de,05038h		;6488   ; fila 17, columna 24
rotulo_elegible_1:
	ld bc,00702h		;648b   ; colores 2
	call 05b80h		;648e   ; escribe - por la tabla de saltos | escribe un texto
	ret			;6491

; ----------------------------------------------------------------------
; DATOS t_elige: Texto: ELIGE LA FASE QUE QUIERAS
;   0x6492..0x64ac  (26 bytes)
DATA_t_elige:
	defb 045h,04ch,049h,047h,045h,020h,04ch,041h,020h,046h,041h,053h,045h,020h,051h,055h	; 6492  ELIGE LA FASE QU
	defb 045h,020h,051h,055h,049h,045h,052h,041h,053h,0ffh	; 64a2  E QUIERAS.

; ----------------------------------------------------------------------
; DATOS t_fase_1: Texto: FASE 1
;   0x64ac..0x64b3  (7 bytes)
DATA_t_fase_1:
	defb 046h,041h,053h,045h,020h,031h,0ffh	; 64ac

; ----------------------------------------------------------------------
; DATOS t_fase_3: Texto: FASE 3
;   0x64b3..0x64ba  (7 bytes)
DATA_t_fase_3:
	defb 046h,041h,053h,045h,020h,033h,0ffh	; 64b3

; ----------------------------------------------------------------------
; DATOS t_fase_6: Texto: FASE 6
;   0x64ba..0x64c1  (7 bytes)
DATA_t_fase_6:
	defb 046h,041h,053h,045h,020h,036h,0ffh	; 64ba

; ----------------------------------------------------------------------
; DATOS t_seis_blancos: Texto: seis espacios
;   0x64c1..0x64c8  (7 bytes)
DATA_t_seis_blancos:
	defb 020h,020h,020h,020h,020h,020h,0ffh	; 64c1

; ----------------------------------------------------------------------
; DATOS hueco_3: "jp 0xEA90" y ceros
;   0x64c8..0x6500  (56 bytes)
DATA_hueco_3:
	defb 0c3h,090h,0eah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64c8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64d8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64e8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 64f8  ........

; ======================================================================
; CODIGO 0x6500..0x6506  (6 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Los tres disparos: el mismo ruido, con numeros distintos segun la puerta.
; ----------------------------------------------------------------------
disparo_centro:		; El disparo a la puerta del centro
	jr $+55		;6500   ; toca el del centro
disparo_derecha:		; El disparo a la puerta de la derecha
	jr $+61		;6502   ; toca el de la derecha
disparo_izquierda:		; El disparo a la puerta de la izquierda
	jr $+67		;6504

; ----------------------------------------------------------------------
; DATOS hueco_4: Espacios y ceros
;   0x6506..0x651f  (25 bytes)
DATA_hueco_4:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 6506                  
	defb 020h,020h,020h,020h,020h,000h,000h,000h,000h	; 6516       ....

; ----------------------------------------------------------------------
; DATOS disparos: Los tres disparos, dos partes cada uno: vueltas, pulsos por
;   vuelta, largo del pulso y silencio
;   0x651f..0x6537  (24 bytes)
DATA_disparos:
	defb 002h,00ah,060h,040h	; 651f
	defb 003h,008h,0c0h,000h	; 6523
	defb 002h,00ah,040h,020h	; 6527
	defb 003h,008h,0f0h,080h	; 652b
	defb 002h,00ah,050h,040h	; 652f
	defb 003h,008h,000h,080h	; 6533

; ======================================================================
; CODIGO 0x6537..0x65aa  (115 bytes)
; ======================================================================


toca_centro:		; Toca el del centro
	ld ix,0651fh		;6537   ; los tres disparos, dos partes cada uno
	call toca_disparo		;653b   ; toca las dos partes de un disparo
	ret			;653e
toca_derecha:		; Toca el de la derecha
	ld ix,06527h		;653f
	call toca_disparo		;6543   ; toca las dos partes de un disparo
	ret			;6546
toca_izquierda:		; Toca el de la izquierda
	ld ix,0652fh		;6547
	call toca_disparo		;654b   ; toca las dos partes de un disparo
	ret			;654e
toca_disparo:		; Toca las dos partes de un disparo
	call ruido		;654f   ; hace una parte
	inc ix		;6552   ; la segunda parte del sonido
	inc ix		;6554
	inc ix		;6556
	inc ix		;6558
	call ruido		;655a   ; la segunda parte
	ret			;655d

; ----------------------------------------------------------------------
; El altavoz es el bit 7 del puerto 0xAA. En el Spectrum era el bit 4 de 0xFE.
; ----------------------------------------------------------------------
ruido:		; Hace una parte: C pulsos de largo B y un silencio D, E veces
	ld e,(ix+000h)		;655e   ; vueltas
	ld a,0f0h		;6561   ; fila 0 y altavoz apagado
ruido_1:
	xor 080h		;6563
	out (0aah),a		;6565   ; la fila del teclado
	ld c,(ix+001h)		;6567   ; pulsos por vuelta
ruido_2:
	xor 080h		;656a   ; cambia el altavoz
	out (0aah),a		;656c   ; la fila del teclado
	ld b,(ix+002h)		;656e   ; largo del pulso
ruido_3:
	djnz ruido_3		;6571   ; la espera
	dec c			;6573   ; pulsos
	jr nz,ruido_2		;6574
	ld d,(ix+003h)		;6576   ; silencio
ruido_4:
	dec d			;6579   ; el silencio
	jr nz,ruido_4		;657a
	dec e			;657c   ; vueltas
	jr nz,ruido_1		;657d   ; otra vuelta
	ret			;657f

; ----------------------------------------------------------------------
; Cinco disparos seguidos, con pausas de 3, 5, 2 y 2 cuadros. No los llama nadie.
; ----------------------------------------------------------------------
rafaga:		; Cinco disparos seguidos; no la llama nadie
	nop			;6580
	nop			;6581
	nop			;6582
	nop			;6583
	call toca_rafaga		;6584   ; el disparo de la rafaga
	ld b,003h		;6587   ; 3 cuadros
rafaga_1:
	halt			;6589   ; espera al cuadro siguiente
	djnz rafaga_1		;658a   ; la espera
	call toca_rafaga		;658c   ; el disparo de la rafaga
	ld b,005h		;658f   ; 5 cuadros
rafaga_2:
	halt			;6591   ; espera al cuadro siguiente
	djnz rafaga_2		;6592   ; la espera
	call toca_rafaga		;6594   ; el disparo de la rafaga
	halt			;6597   ; espera al cuadro siguiente
	halt			;6598   ; espera al cuadro siguiente
	call toca_rafaga		;6599   ; el disparo de la rafaga
	halt			;659c   ; espera al cuadro siguiente
	halt			;659d   ; espera al cuadro siguiente
	call toca_rafaga		;659e   ; el disparo de la rafaga
	ret			;65a1
toca_rafaga:		; El disparo de la rafaga
	ld ix,0652fh		;65a2
	call toca_disparo		;65a6   ; toca las dos partes de un disparo
	ret			;65a9

; ----------------------------------------------------------------------
; DATOS hueco_5: Dos "jp 0xEA90" y ceros
;   0x65aa..0x6600  (86 bytes)
DATA_hueco_5:
	defb 0c3h,090h,0eah,0c9h,0c3h,090h,0eah,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65aa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65ba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65ca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65da  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65ea  ................
	defb 000h,000h,000h,000h,000h,000h	; 65fa

; ======================================================================
; CODIGO 0x6600..0x6663  (99 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Correr las puertas. En el MSX es un jp a msx.asm; detras queda la rutina del Spectrum, que movia la pantalla byte a byte y ya no se usa.
; ----------------------------------------------------------------------
a_la_derecha:		; Corre las puertas para ver la de la derecha
	jp 036d1h		;6600   ; corre_izquierda - en msx.asm | corre las puertas hacia la izquierda
zx_izq:		; Un paso de correr la pantalla del Spectrum; no se usa
	call zx_izq_puertas		;6603   ; corre las 13 filas de las puertas y sus colores
	call zx_izq_suelo		;6606   ; corre las cuatro filas del suelo
	call zx_izq_suelo		;6609   ; corre las cuatro filas del suelo
	pop bc			;660c
	djnz $-11		;660d
	ret			;660f
zx_izq_puertas:		; Corre las 13 filas de las puertas y sus colores
	ld ix,05b00h		;6610   ; el hueco para borrar letras
	ld hl,0406ah		;6614
	ld b,00dh		;6617
	call zx_guarda_col		;6619   ; guarda la columna que se va a perder
	ld hl,0407eh		;661c
	ld de,0407fh		;661f
	ld ix,05b00h		;6622   ; el hueco para borrar letras
	ld b,00dh		;6626
	call zx_corre_fila		;6628   ; corre las lineas de una fila de casillas
	ld hl,059eah		;662b
	ld ix,05b00h		;662e   ; el hueco para borrar letras
	ld b,00dh		;6632
	call zx_guarda_color		;6634   ; guarda sus colores
	ld hl,059feh		;6637
	ld de,059ffh		;663a
	ld ix,05b00h		;663d   ; el hueco para borrar letras
	ld b,00dh		;6641
	call zx_corre_color		;6643   ; corre los colores
	ret			;6646
zx_izq_suelo:		; Corre las cuatro filas del suelo
	ld ix,05b00h		;6647   ; el hueco para borrar letras
	ld hl,0502ah		;664b
	ld b,004h		;664e
	call zx_guarda_col		;6650   ; guarda la columna que se va a perder
	ld hl,0503eh		;6653
	ld de,0503fh		;6656
	ld ix,05b00h		;6659   ; el hueco para borrar letras
	ld b,004h		;665d
	call zx_corre_fila		;665f   ; corre las lineas de una fila de casillas
	ret			;6662

; ----------------------------------------------------------------------
; DATOS ret_suelto: Un ret de sobra
;   0x6663..0x6664  (1 bytes)
DATA_ret_suelto:
	defb 0c9h	; 6663

; ======================================================================
; CODIGO 0x6664..0x66d7  (115 bytes)
; ======================================================================


zx_guarda_col:		; Guarda la columna que se va a perder
	ld c,008h		;6664
zx_guarda_col_1:
	ld a,(hl)			;6666
	ld (ix+000h),a		;6667
	inc ix		;666a
zx_guarda_col_2:
	inc h			;666c
	dec c			;666d
	jr nz,zx_guarda_col_1		;666e
	ld a,h			;6670
	sub 008h		;6671
	ld h,a			;6673
	ld de,00020h		;6674
	add hl,de			;6677
	ld a,h			;6678
	and 007h		;6679
	call nz,zx_tercio		;667b   ; pasa al tercio siguiente
	djnz zx_guarda_col		;667e
	ret			;6680
zx_guarda_color:		; Guarda sus colores
	ld a,(hl)			;6681
	ld (ix+000h),a		;6682
	ld de,0ffe0h		;6685
	add hl,de			;6688
	inc ix		;6689
	djnz zx_guarda_color		;668b
	ret			;668d
zx_corre_color:		; Corre los colores
	push bc			;668e
	ld bc,0001fh		;668f
	ld a,(ix+000h)		;6692
	lddr		;6695
	ld (de),a			;6697
	inc ix		;6698
	dec hl			;669a
	dec de			;669b
	pop bc			;669c
	djnz zx_corre_color		;669d
	ret			;669f
zx_corre_fila:		; Corre las lineas de una fila de casillas
	push bc			;66a0
	push hl			;66a1
	call zx_corre_linea		;66a2   ; corre las ocho lineas
	pop hl			;66a5
	ld bc,00020h		;66a6
	add hl,bc			;66a9
	ld a,h			;66aa
	and 007h		;66ab
	jr z,zx_corre_fila_1		;66ad
	ld a,h			;66af
	add a,007h		;66b0
	ld h,a			;66b2
zx_corre_fila_1:
	push hl			;66b3
	pop de			;66b4
	inc de			;66b5
	pop bc			;66b6
	djnz zx_corre_fila		;66b7
	ret			;66b9
zx_corre_linea:		; Corre las ocho lineas
	push hl			;66ba
	push hl			;66bb
	ld bc,0001fh		;66bc
	ld a,(ix+000h)		;66bf
	inc ix		;66c2
	lddr		;66c4
	ld (de),a			;66c6
	pop de			;66c7
	pop hl			;66c8
	inc h			;66c9
	inc d			;66ca
	inc de			;66cb
	ld a,h			;66cc
	and 007h		;66cd
	ret z			;66cf
	jr zx_corre_linea		;66d0
zx_tercio:		; Pasa al tercio siguiente
	ld a,h			;66d2
	add a,007h		;66d3
	ld h,a			;66d5
	ret			;66d6

; ----------------------------------------------------------------------
; DATOS hueco_6: "jp 0xEA90" y ceros
;   0x66d7..0x6700  (41 bytes)
DATA_hueco_6:
	defb 0c3h,090h,0eah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66d7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66e7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66f7  .........

; ======================================================================
; CODIGO 0x6700..0x67f1  (241 bytes)
; ======================================================================


a_la_izquierda:		; Corre las puertas para ver la de la izquierda
	jp 03697h		;6700   ; corre_derecha - en msx.asm | corre las puertas hacia la derecha
zx_der:		; Lo mismo que 0x6603 al otro lado; no se usa
	call zx_der_puertas		;6703   ; corre las 13 filas de las puertas y sus colores
	call zx_der_suelo		;6706   ; corre las cuatro filas del suelo y sus colores
	call zx_der_suelo		;6709   ; corre las cuatro filas del suelo y sus colores
	pop bc			;670c
	djnz $-11		;670d
	ret			;670f
zx_der_puertas:		; Corre las 13 filas de las puertas y sus colores
	ld ix,05b00h		;6710   ; el hueco para borrar letras
	ld hl,0406ah		;6714
	ld b,00dh		;6717
	call zx_guarda_col_d		;6719   ; guarda la columna que se va a perder
	ld hl,04061h		;671c
	ld de,04060h		;671f
	ld ix,05b00h		;6722   ; el hueco para borrar letras
	ld b,00dh		;6726
	call zx_corre_fila_d		;6728   ; corre las lineas de una fila de casillas
	ld hl,0586ah		;672b
	ld ix,05b00h		;672e   ; el hueco para borrar letras
	ld b,00dh		;6732
	call zx_guarda_color_d		;6734   ; guarda sus colores
	ld hl,05861h		;6737
	ld de,05860h		;673a
	ld ix,05b00h		;673d   ; el hueco para borrar letras
	ld b,00dh		;6741
	call zx_corre_color_d		;6743   ; corre los colores
	ret			;6746
zx_der_suelo:		; Corre las cuatro filas del suelo y sus colores
	ld ix,05b00h		;6747   ; el hueco para borrar letras
	ld hl,0502ah		;674b
	ld b,004h		;674e
	call zx_guarda_col_d		;6750   ; guarda la columna que se va a perder
	ld hl,05021h		;6753
	ld de,05020h		;6756
	ld ix,05b00h		;6759   ; el hueco para borrar letras
	ld b,004h		;675d
	call zx_corre_fila_d		;675f   ; corre las lineas de una fila de casillas
	ld hl,05a20h		;6762
	ld ix,05b00h		;6765   ; el hueco para borrar letras
	ld b,004h		;6769
	call zx_guarda_color_d		;676b   ; guarda sus colores
	ld hl,05a21h		;676e
	ld de,05a20h		;6771
	ld ix,05b00h		;6774   ; el hueco para borrar letras
	ld b,004h		;6778
	call zx_corre_color_d		;677a   ; corre los colores
	ret			;677d
zx_guarda_col_d:		; Guarda la columna que se va a perder
	ld c,008h		;677e
zx_guarda_col_d_1:
	ld a,(hl)			;6780
	ld (ix+000h),a		;6781
	inc ix		;6784
	inc h			;6786
	dec c			;6787
	jr nz,zx_guarda_col_d_1		;6788
	ld a,h			;678a
	sub 008h		;678b
	ld h,a			;678d
	ld de,00020h		;678e
	add hl,de			;6791
	ld a,h			;6792
	and 007h		;6793
	call nz,zx_tercio_d		;6795   ; pasa al tercio siguiente
	djnz zx_guarda_col_d		;6798
	ret			;679a
zx_guarda_color_d:		; Guarda sus colores
	ld a,(hl)			;679b
	ld (ix+000h),a		;679c
	ld de,00020h		;679f
	add hl,de			;67a2
	inc ix		;67a3
	djnz zx_guarda_color_d		;67a5
	ret			;67a7
zx_corre_color_d:		; Corre los colores
	push bc			;67a8
	ld bc,0001fh		;67a9
	ld a,(ix+000h)		;67ac
	ldir		;67af   ; copia 31 bytes
	ld (de),a			;67b1
	inc ix		;67b2
	inc hl			;67b4
	inc de			;67b5
	pop bc			;67b6
	djnz zx_corre_color_d		;67b7
	ret			;67b9
zx_corre_fila_d:		; Corre las lineas de una fila de casillas
	push bc			;67ba
	push de			;67bb
	call zx_corre_linea_d		;67bc   ; corre las ocho lineas
	pop hl			;67bf
	ld bc,00020h		;67c0
	add hl,bc			;67c3
	ld a,h			;67c4
	and 007h		;67c5
	jr z,zx_corre_fila_d_1		;67c7
	ld a,h			;67c9
	add a,007h		;67ca
	ld h,a			;67cc
zx_corre_fila_d_1:
	push hl			;67cd
	pop de			;67ce
	inc hl			;67cf
	pop bc			;67d0
	djnz zx_corre_fila_d		;67d1
	ret			;67d3
zx_corre_linea_d:		; Corre las ocho lineas
	push de			;67d4
	push de			;67d5
	ld bc,0001fh		;67d6
	ld a,(ix+000h)		;67d9
	inc ix		;67dc
	ldir		;67de   ; copia 31 bytes
	ld (de),a			;67e0
	pop de			;67e1
	pop hl			;67e2
	inc h			;67e3
	inc d			;67e4
	inc hl			;67e5
	ld a,h			;67e6
	and 007h		;67e7
	ret z			;67e9
	jr zx_corre_linea_d		;67ea
zx_tercio_d:		; Pasa al tercio siguiente
	ld a,h			;67ec
	add a,007h		;67ed
	ld h,a			;67ef
	ret			;67f0

; ----------------------------------------------------------------------
; DATOS hueco_7: "jp 0xEA90" y ceros
;   0x67f1..0x6800  (15 bytes)
DATA_hueco_7:
	defb 0c3h,090h,0eah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 67f1  ...............

; ----------------------------------------------------------------------
; DATOS figuras: Las 40 figuras, de 48 x 88 puntos: 88 lineas de 6 bytes (528
;   cada una)
;   0x6800..0xba80  (21120 bytes)
DATA_figuras:
	defb 000h,000h,000h,000h,000h,000h	; 6800
	defb 000h,000h,002h,000h,000h,000h	; 6806
	defb 000h,000h,00dh,080h,000h,000h	; 680c
	defb 000h,000h,010h,040h,000h,000h	; 6812
	defb 000h,001h,09fh,0c6h,000h,000h	; 6818
	defb 000h,003h,07fh,0f9h,000h,000h	; 681e
	defb 000h,002h,08fh,0c1h,000h,000h	; 6824
	defb 000h,005h,000h,000h,080h,000h	; 682a
	defb 000h,006h,0aah,0a0h,080h,000h	; 6830
	defb 000h,00dh,040h,018h,040h,000h	; 6836
	defb 000h,00ah,090h,044h,040h,000h	; 683c
	defb 000h,00dh,098h,0c4h,040h,000h	; 6842
	defb 000h,006h,085h,044h,080h,000h	; 6848
	defb 000h,003h,00fh,084h,000h,000h	; 684e
	defb 000h,000h,0dfh,0e8h,000h,000h	; 6854
	defb 000h,000h,0ffh,0f0h,000h,000h	; 685a
	defb 000h,000h,07fh,0e0h,000h,000h	; 6860
	defb 000h,000h,07fh,0f0h,000h,000h	; 6866
	defb 000h,001h,0bfh,0ech,000h,000h	; 686c
	defb 000h,007h,0dfh,0dfh,080h,000h	; 6872
	defb 000h,01bh,0efh,0dfh,0e0h,000h	; 6878
	defb 000h,023h,0ffh,09fh,098h,000h	; 687e
	defb 000h,063h,0e7h,09fh,0c4h,000h	; 6884
	defb 000h,073h,0e7h,08fh,0c4h,000h	; 688a
	defb 000h,073h,0e3h,00fh,0cch,000h	; 6890
	defb 000h,057h,0e2h,00fh,0cch,000h	; 6896
	defb 000h,047h,0e1h,01fh,0d4h,000h	; 689c
	defb 000h,027h,0e0h,09fh,0c4h,000h	; 68a2
	defb 000h,047h,0e1h,01fh,0c8h,000h	; 68a8
	defb 000h,047h,0e1h,01fh,0c8h,000h	; 68ae
	defb 000h,047h,0e0h,09fh,0c4h,000h	; 68b4
	defb 000h,047h,0e1h,01fh,0c4h,000h	; 68ba
	defb 000h,043h,0e1h,00fh,0c8h,000h	; 68c0
	defb 001h,0e1h,0c0h,08fh,0c8h,000h	; 68c6
	defb 002h,0d1h,081h,003h,0d0h,080h	; 68cc
	defb 005h,029h,001h,001h,015h,040h	; 68d2
	defb 005h,0e9h,001h,002h,0abh,040h	; 68d8
	defb 004h,0c9h,000h,082h,09ah,080h	; 68de
	defb 004h,0cbh,010h,082h,08dh,0c0h	; 68e4
	defb 002h,012h,08bh,042h,08fh,0e0h	; 68ea
	defb 005h,0edh,0ffh,026h,091h,0e0h	; 68f0
	defb 00eh,0ddh,044h,03ah,07fh,0e0h	; 68f6
	defb 00eh,0cdh,0ffh,0feh,011h,0e0h	; 68fc
	defb 00fh,0f8h,00fh,0feh,01fh,0e0h	; 6902
	defb 00fh,008h,07eh,0feh,019h,0c0h	; 6908
	defb 00fh,0f9h,0f8h,0fch,00fh,0a0h	; 690e
	defb 007h,01fh,0f3h,0fch,012h,010h	; 6914
	defb 003h,0efh,0ffh,0fch,027h,090h	; 691a
	defb 000h,047h,08fh,0fch,026h,010h	; 6920
	defb 000h,076h,07eh,07eh,027h,090h	; 6926
	defb 000h,075h,0fch,07eh,012h,0a0h	; 692c
	defb 000h,077h,0f0h,03eh,00bh,0c0h	; 6932
	defb 000h,037h,0f0h,03eh,004h,080h	; 6938
	defb 000h,037h,0f0h,01eh,003h,000h	; 693e
	defb 000h,027h,0e0h,01fh,000h,000h	; 6944
	defb 000h,037h,0e0h,01fh,000h,000h	; 694a
	defb 000h,037h,0c0h,01fh,000h,000h	; 6950
	defb 000h,017h,0c0h,01fh,000h,000h	; 6956
	defb 000h,01fh,0c0h,01fh,000h,000h	; 695c
	defb 000h,01fh,0c0h,00fh,080h,000h	; 6962
	defb 000h,01fh,0c0h,00fh,080h,000h	; 6968
	defb 000h,00fh,0c0h,00fh,080h,000h	; 696e
	defb 000h,00fh,0c0h,01dh,080h,000h	; 6974
	defb 000h,00eh,0c0h,00ah,040h,000h	; 697a
	defb 000h,00dh,000h,01fh,0c0h,000h	; 6980
	defb 000h,01bh,0c0h,01fh,080h,000h	; 6986
	defb 000h,01fh,0c0h,00fh,080h,000h	; 698c
	defb 000h,00fh,0c0h,01fh,080h,000h	; 6992
	defb 000h,007h,0c0h,00fh,080h,000h	; 6998
	defb 000h,007h,0c0h,00fh,080h,000h	; 699e
	defb 000h,007h,0c0h,00fh,080h,000h	; 69a4
	defb 000h,007h,0c0h,00fh,080h,000h	; 69aa
	defb 000h,007h,0c0h,00fh,080h,000h	; 69b0
	defb 000h,007h,0c0h,00fh,080h,000h	; 69b6
	defb 000h,007h,0c0h,00fh,080h,000h	; 69bc
	defb 000h,007h,0f5h,05fh,080h,000h	; 69c2
	defb 000h,007h,0eah,0bfh,080h,000h	; 69c8
	defb 000h,03fh,0f5h,05fh,0c0h,000h	; 69ce
	defb 001h,0ffh,0fah,0bfh,0e0h,000h	; 69d4
	defb 007h,0ffh,0f5h,05fh,0f8h,000h	; 69da
	defb 007h,0feh,06ah,0a9h,0feh,000h	; 69e0
	defb 005h,055h,055h,055h,07eh,000h	; 69e6
	defb 00ah,0aah,0aah,0aah,0aah,000h	; 69ec
	defb 005h,055h,055h,055h,054h,000h	; 69f2
	defb 000h,02ah,0aah,0aah,0a0h,000h	; 69f8
	defb 000h,005h,055h,054h,000h,000h	; 69fe
	defb 000h,000h,000h,000h,000h,000h	; 6a04
	defb 000h,000h,000h,000h,000h,000h	; 6a0a
	defb 000h,000h,000h,000h,000h,000h	; 6a10
	defb 000h,000h,000h,000h,000h,000h	; 6a16
	defb 000h,000h,000h,000h,000h,000h	; 6a1c
	defb 000h,000h,000h,000h,000h,000h	; 6a22
	defb 000h,000h,000h,000h,000h,000h	; 6a28
	defb 000h,000h,000h,000h,000h,000h	; 6a2e
	defb 000h,000h,000h,000h,000h,000h	; 6a34
	defb 000h,000h,000h,000h,000h,000h	; 6a3a
	defb 000h,000h,000h,000h,000h,000h	; 6a40
	defb 000h,000h,000h,000h,000h,000h	; 6a46
	defb 000h,000h,000h,000h,000h,000h	; 6a4c
	defb 000h,000h,000h,000h,000h,000h	; 6a52
	defb 000h,000h,000h,000h,000h,000h	; 6a58
	defb 000h,000h,000h,000h,000h,000h	; 6a5e
	defb 000h,000h,000h,000h,000h,000h	; 6a64
	defb 000h,000h,000h,000h,000h,000h	; 6a6a
	defb 000h,000h,000h,000h,000h,000h	; 6a70
	defb 000h,000h,000h,000h,000h,000h	; 6a76
	defb 000h,000h,000h,000h,000h,000h	; 6a7c
	defb 000h,000h,000h,000h,000h,000h	; 6a82
	defb 000h,000h,000h,000h,000h,000h	; 6a88
	defb 000h,000h,000h,000h,000h,000h	; 6a8e
	defb 000h,000h,000h,000h,000h,000h	; 6a94
	defb 000h,000h,000h,000h,000h,000h	; 6a9a
	defb 000h,000h,000h,000h,000h,000h	; 6aa0
	defb 000h,000h,000h,000h,000h,000h	; 6aa6
	defb 000h,000h,000h,000h,000h,000h	; 6aac
	defb 000h,000h,000h,000h,000h,000h	; 6ab2
	defb 000h,000h,000h,000h,000h,000h	; 6ab8
	defb 000h,000h,000h,000h,000h,000h	; 6abe
	defb 000h,000h,000h,000h,000h,000h	; 6ac4
	defb 000h,000h,000h,07fh,0c0h,000h	; 6aca
	defb 000h,000h,001h,080h,030h,000h	; 6ad0
	defb 000h,000h,002h,01eh,008h,000h	; 6ad6
	defb 000h,000h,004h,021h,004h,000h	; 6adc
	defb 000h,000h,004h,022h,084h,000h	; 6ae2
	defb 000h,000h,004h,02ch,084h,000h	; 6ae8
	defb 000h,02eh,004h,021h,084h,000h	; 6aee
	defb 000h,057h,0bch,03fh,084h,000h	; 6af4
	defb 000h,08fh,0c4h,01fh,007h,080h	; 6afa
	defb 001h,017h,0e2h,000h,008h,0e0h	; 6b00
	defb 002h,0b1h,0edh,000h,010h,0f8h	; 6b06
	defb 005h,061h,0ceh,0c0h,07ch,084h	; 6b0c
	defb 00ah,020h,08fh,0bfh,0ffh,002h	; 6b12
	defb 014h,041h,00fh,0ech,0fch,082h	; 6b18
	defb 028h,042h,00fh,0e4h,0fch,060h	; 6b1e
	defb 050h,084h,00fh,0e4h,0fch,011h	; 6b24
	defb 0a0h,084h,00fh,0e4h,0fch,001h	; 6b2a
	defb 040h,084h,00fh,0e8h,0fch,009h	; 6b30
	defb 001h,008h,00fh,0e4h,0fch,0c5h	; 6b36
	defb 001h,088h,00fh,0e0h,0fch,035h	; 6b3c
	defb 01ch,048h,00fh,0e4h,0fch,00bh	; 6b42
	defb 003h,048h,003h,0e4h,0f8h,077h	; 6b48
	defb 07dh,056h,003h,0c2h,078h,00dh	; 6b4e
	defb 002h,0b8h,002h,004h,008h,000h	; 6b54
	defb 001h,0f8h,002h,004h,008h,000h	; 6b5a
	defb 000h,0b0h,061h,008h,008h,000h	; 6b60
	defb 000h,000h,0f3h,0bfh,0b8h,000h	; 6b66
	defb 000h,001h,0fbh,0b1h,0b8h,000h	; 6b6c
	defb 000h,01bh,0f7h,0ffh,0ffh,080h	; 6b72
	defb 000h,03bh,0b0h,07bh,0ffh,0ceh	; 6b78
	defb 007h,0ffh,0ffh,0fbh,0ffh,0f1h	; 6b7e
	defb 008h,019h,0ffh,0fbh,0ffh,0e1h	; 6b84
	defb 008h,009h,0ffh,080h,007h,0c1h	; 6b8a
	defb 008h,007h,0f8h,000h,007h,083h	; 6b90
	defb 006h,003h,0f8h,000h,00fh,0c4h	; 6b96
	defb 001h,086h,0f8h,000h,00fh,068h	; 6b9c
	defb 000h,06dh,038h,000h,00ch,0b0h	; 6ba2
	defb 000h,002h,010h,000h,008h,040h	; 6ba8
	defb 000h,001h,020h,000h,008h,080h	; 6bae
	defb 000h,000h,0c0h,000h,005h,000h	; 6bb4
	defb 000h,000h,000h,000h,002h,000h	; 6bba
	defb 000h,000h,000h,000h,000h,000h	; 6bc0
	defb 000h,000h,000h,000h,000h,000h	; 6bc6
	defb 000h,000h,000h,000h,000h,000h	; 6bcc
	defb 000h,000h,005h,055h,000h,000h	; 6bd2
	defb 000h,000h,0aah,0aah,0a0h,000h	; 6bd8
	defb 000h,001h,055h,055h,050h,000h	; 6bde
	defb 000h,002h,0aah,0aah,0a8h,000h	; 6be4
	defb 000h,001h,055h,055h,054h,000h	; 6bea
	defb 000h,002h,0aah,0aah,0a8h,000h	; 6bf0
	defb 000h,005h,055h,055h,054h,000h	; 6bf6
	defb 000h,002h,0aah,0aah,0a8h,000h	; 6bfc
	defb 000h,000h,000h,000h,000h,000h	; 6c02
	defb 000h,000h,000h,000h,000h,000h	; 6c08
	defb 000h,000h,000h,000h,000h,000h	; 6c0e
	defb 000h,000h,000h,000h,000h,000h	; 6c14
	defb 000h,000h,000h,000h,000h,000h	; 6c1a
	defb 000h,000h,000h,000h,000h,000h	; 6c20
	defb 000h,000h,000h,000h,000h,000h	; 6c26
	defb 000h,000h,000h,000h,000h,000h	; 6c2c
	defb 000h,000h,000h,000h,000h,000h	; 6c32
	defb 000h,000h,000h,000h,000h,000h	; 6c38
	defb 000h,000h,000h,000h,000h,000h	; 6c3e
	defb 000h,000h,000h,000h,000h,000h	; 6c44
	defb 000h,000h,000h,000h,000h,000h	; 6c4a
	defb 000h,000h,000h,000h,000h,000h	; 6c50
	defb 000h,000h,000h,000h,000h,000h	; 6c56
	defb 000h,000h,000h,000h,000h,000h	; 6c5c
	defb 000h,000h,000h,000h,000h,000h	; 6c62
	defb 000h,000h,000h,000h,000h,000h	; 6c68
	defb 000h,000h,000h,000h,000h,000h	; 6c6e
	defb 000h,000h,000h,000h,000h,000h	; 6c74
	defb 000h,000h,000h,000h,000h,000h	; 6c7a
	defb 000h,000h,000h,000h,000h,000h	; 6c80
	defb 000h,000h,000h,000h,000h,000h	; 6c86
	defb 000h,000h,000h,000h,000h,000h	; 6c8c
	defb 000h,000h,000h,000h,000h,000h	; 6c92
	defb 000h,000h,000h,000h,000h,000h	; 6c98
	defb 000h,000h,000h,000h,000h,000h	; 6c9e
	defb 000h,000h,000h,000h,000h,000h	; 6ca4
	defb 000h,000h,000h,000h,000h,000h	; 6caa
	defb 000h,000h,000h,000h,000h,000h	; 6cb0
	defb 000h,000h,000h,000h,000h,000h	; 6cb6
	defb 000h,000h,000h,000h,000h,000h	; 6cbc
	defb 000h,000h,000h,000h,000h,000h	; 6cc2
	defb 000h,000h,000h,000h,000h,000h	; 6cc8
	defb 000h,000h,000h,000h,000h,000h	; 6cce
	defb 000h,000h,000h,000h,000h,000h	; 6cd4
	defb 000h,000h,000h,000h,000h,000h	; 6cda
	defb 000h,000h,000h,000h,000h,000h	; 6ce0
	defb 000h,000h,000h,000h,000h,000h	; 6ce6
	defb 000h,000h,000h,000h,000h,000h	; 6cec
	defb 000h,000h,000h,000h,000h,000h	; 6cf2
	defb 000h,000h,000h,000h,000h,000h	; 6cf8
	defb 000h,000h,000h,000h,000h,000h	; 6cfe
	defb 000h,000h,000h,000h,000h,000h	; 6d04
	defb 000h,000h,000h,000h,000h,000h	; 6d0a
	defb 000h,000h,000h,000h,000h,000h	; 6d10
	defb 000h,000h,000h,000h,000h,000h	; 6d16
	defb 000h,000h,000h,000h,000h,000h	; 6d1c
	defb 000h,000h,000h,000h,000h,000h	; 6d22
	defb 000h,000h,000h,000h,000h,000h	; 6d28
	defb 000h,000h,000h,000h,000h,000h	; 6d2e
	defb 000h,000h,000h,000h,000h,000h	; 6d34
	defb 000h,000h,000h,000h,000h,000h	; 6d3a
	defb 000h,000h,000h,000h,000h,000h	; 6d40
	defb 000h,000h,000h,000h,000h,000h	; 6d46
	defb 000h,000h,000h,000h,000h,000h	; 6d4c
	defb 000h,000h,000h,000h,000h,000h	; 6d52
	defb 000h,000h,000h,000h,000h,000h	; 6d58
	defb 000h,000h,000h,000h,000h,000h	; 6d5e
	defb 000h,000h,000h,000h,000h,000h	; 6d64
	defb 000h,000h,000h,000h,000h,000h	; 6d6a
	defb 000h,000h,000h,000h,000h,000h	; 6d70
	defb 000h,000h,000h,000h,000h,000h	; 6d76
	defb 000h,000h,000h,000h,000h,000h	; 6d7c
	defb 000h,000h,000h,000h,000h,000h	; 6d82
	defb 000h,000h,000h,000h,000h,000h	; 6d88
	defb 000h,000h,000h,000h,000h,000h	; 6d8e
	defb 000h,000h,000h,000h,000h,000h	; 6d94
	defb 000h,000h,000h,000h,000h,000h	; 6d9a
	defb 000h,000h,000h,000h,000h,000h	; 6da0
	defb 000h,000h,000h,038h,000h,000h	; 6da6
	defb 000h,000h,001h,0c7h,000h,000h	; 6dac
	defb 000h,000h,002h,010h,080h,000h	; 6db2
	defb 000h,000h,004h,0eeh,040h,000h	; 6db8
	defb 000h,000h,007h,0ffh,0e0h,000h	; 6dbe
	defb 000h,000h,00fh,013h,0e0h,000h	; 6dc4
	defb 000h,000h,007h,0d7h,0e0h,007h	; 6dca
	defb 000h,000h,00fh,0ffh,0e0h,019h	; 6dd0
	defb 007h,0e0h,01ch,0cch,030h,031h	; 6dd6
	defb 008h,018h,07fh,0ffh,0fch,061h	; 6ddc
	defb 008h,00fh,0ffh,0efh,0ffh,0c1h	; 6de2
	defb 008h,007h,0ffh,0efh,0ffh,081h	; 6de8
	defb 006h,003h,0ffh,0ffh,0feh,0c2h	; 6dee
	defb 001h,086h,0ffh,055h,0fdh,06ch	; 6df4
	defb 00ah,0edh,03eh,0aah,0b8h,0b8h	; 6dfa
	defb 015h,052h,015h,055h,078h,050h	; 6e00
	defb 00ah,0ach,02ah,0aah,0b8h,0a8h	; 6e06
	defb 001h,056h,075h,055h,05dh,050h	; 6e0c
	defb 000h,0abh,0eah,002h,0aeh,0a0h	; 6e12
	defb 000h,015h,050h,000h,055h,040h	; 6e18
	defb 000h,00ah,0a0h,000h,00ah,080h	; 6e1e
	defb 000h,000h,000h,000h,000h,000h	; 6e24
	defb 000h,000h,000h,000h,000h,000h	; 6e2a
	defb 000h,000h,000h,000h,000h,000h	; 6e30
	defb 000h,000h,000h,000h,000h,000h	; 6e36
	defb 000h,000h,000h,000h,000h,000h	; 6e3c
	defb 000h,000h,000h,000h,000h,000h	; 6e42
	defb 000h,000h,000h,000h,000h,000h	; 6e48
	defb 000h,000h,000h,000h,000h,000h	; 6e4e
	defb 000h,000h,001h,0f0h,000h,000h	; 6e54
	defb 000h,000h,003h,0f8h,000h,000h	; 6e5a
	defb 000h,000h,003h,0f8h,000h,000h	; 6e60
	defb 000h,000h,003h,0f8h,000h,000h	; 6e66
	defb 000h,000h,073h,0f8h,0e0h,000h	; 6e6c
	defb 000h,000h,0feh,00fh,0f0h,000h	; 6e72
	defb 000h,001h,0ffh,0ffh,0f8h,000h	; 6e78
	defb 000h,001h,0fah,00fh,0f8h,000h	; 6e7e
	defb 000h,000h,0f0h,001h,0f0h,000h	; 6e84
	defb 000h,000h,060h,090h,0e0h,000h	; 6e8a
	defb 000h,000h,030h,001h,080h,000h	; 6e90
	defb 000h,000h,028h,062h,080h,000h	; 6e96
	defb 000h,000h,034h,005h,000h,000h	; 6e9c
	defb 000h,000h,01ah,0abh,000h,000h	; 6ea2
	defb 000h,000h,014h,006h,000h,000h	; 6ea8
	defb 000h,000h,00ah,0aah,000h,000h	; 6eae
	defb 000h,000h,035h,055h,080h,000h	; 6eb4
	defb 000h,000h,0ceh,0ach,060h,000h	; 6eba
	defb 000h,003h,00dh,0fch,018h,000h	; 6ec0
	defb 000h,004h,00ch,04ch,004h,000h	; 6ec6
	defb 000h,008h,00ch,04ch,002h,000h	; 6ecc
	defb 000h,008h,00ch,04ch,002h,000h	; 6ed2
	defb 000h,008h,00ch,08ch,042h,000h	; 6ed8
	defb 000h,010h,02ch,08ch,041h,000h	; 6ede
	defb 000h,010h,02ch,08ch,021h,000h	; 6ee4
	defb 000h,010h,0ech,04ch,021h,000h	; 6eea
	defb 000h,011h,04ch,046h,021h,000h	; 6ef0
	defb 000h,0fah,058h,046h,021h,0e0h	; 6ef6
	defb 000h,076h,098h,087h,0f2h,040h	; 6efc
	defb 000h,00bh,018h,047h,095h,080h	; 6f02
	defb 000h,03fh,098h,086h,06eh,000h	; 6f08
	defb 000h,030h,018h,086h,03eh,000h	; 6f0e
	defb 000h,03fh,098h,046h,003h,000h	; 6f14
	defb 000h,030h,038h,086h,07fh,000h	; 6f1a
	defb 000h,03fh,038h,086h,003h,000h	; 6f20
	defb 000h,020h,0b8h,046h,0ffh,000h	; 6f26
	defb 000h,044h,078h,046h,082h,000h	; 6f2c
	defb 000h,05fh,030h,086h,0bdh,000h	; 6f32
	defb 000h,054h,030h,04dh,001h,000h	; 6f38
	defb 000h,05fh,030h,0feh,07ch,080h	; 6f3e
	defb 000h,045h,07fh,0feh,050h,080h	; 6f44
	defb 000h,05fh,07fh,0feh,07ch,080h	; 6f4a
	defb 000h,024h,0ffh,0feh,015h,000h	; 6f50
	defb 000h,01fh,0fbh,0ffh,07dh,000h	; 6f56
	defb 000h,001h,0fbh,0ffh,082h,000h	; 6f5c
	defb 000h,001h,0fdh,0ffh,0fch,000h	; 6f62
	defb 000h,001h,0f5h,0ffh,0c0h,000h	; 6f68
	defb 000h,001h,0f5h,0ffh,0c0h,000h	; 6f6e
	defb 000h,000h,0fah,0ffh,0c0h,000h	; 6f74
	defb 000h,000h,0eeh,0ffh,080h,000h	; 6f7a
	defb 000h,000h,0f3h,07fh,080h,000h	; 6f80
	defb 000h,000h,0ffh,07fh,080h,000h	; 6f86
	defb 000h,000h,0ffh,07fh,080h,000h	; 6f8c
	defb 000h,000h,0ffh,07fh,080h,000h	; 6f92
	defb 000h,000h,0ffh,07fh,000h,000h	; 6f98
	defb 000h,000h,0ffh,07fh,000h,000h	; 6f9e
	defb 000h,000h,06fh,06fh,000h,000h	; 6fa4
	defb 000h,000h,01eh,073h,000h,000h	; 6faa
	defb 000h,000h,07eh,03fh,000h,000h	; 6fb0
	defb 000h,000h,03eh,03eh,000h,000h	; 6fb6
	defb 000h,000h,03eh,03eh,000h,000h	; 6fbc
	defb 000h,000h,03eh,03eh,000h,000h	; 6fc2
	defb 000h,000h,03ch,038h,000h,000h	; 6fc8
	defb 000h,000h,076h,03fh,000h,000h	; 6fce
	defb 000h,000h,05eh,02fh,000h,000h	; 6fd4
	defb 000h,000h,05eh,02fh,000h,000h	; 6fda
	defb 000h,000h,05eh,02fh,000h,000h	; 6fe0
	defb 000h,000h,05eh,02fh,000h,000h	; 6fe6
	defb 000h,000h,05eh,02fh,000h,000h	; 6fec
	defb 000h,000h,05eh,02fh,000h,000h	; 6ff2
	defb 000h,000h,05eh,02fh,000h,000h	; 6ff8
	defb 000h,000h,0dfh,06fh,000h,000h	; 6ffe
	defb 000h,00bh,07eh,0ach,080h,000h	; 7004
	defb 000h,01ch,0ffh,064h,0d0h,000h	; 700a
	defb 000h,0b1h,0feh,0b8h,068h,000h	; 7010
	defb 001h,043h,0ddh,078h,034h,000h	; 7016
	defb 002h,0bfh,0aah,0ach,02ah,000h	; 701c
	defb 001h,055h,055h,057h,0f4h,000h	; 7022
	defb 000h,0aah,0aah,0aah,0a8h,000h	; 7028
	defb 000h,005h,055h,055h,000h,000h	; 702e
	defb 000h,000h,000h,000h,000h,000h	; 7034
	defb 000h,000h,000h,000h,000h,000h	; 703a
	defb 000h,000h,000h,000h,000h,000h	; 7040
	defb 000h,000h,000h,000h,000h,000h	; 7046
	defb 000h,000h,000h,000h,000h,000h	; 704c
	defb 000h,000h,000h,000h,000h,000h	; 7052
	defb 000h,080h,000h,000h,000h,000h	; 7058
	defb 002h,080h,000h,000h,000h,008h	; 705e
	defb 002h,0a0h,001h,0f0h,000h,008h	; 7064
	defb 002h,0a0h,003h,0f8h,000h,02ah	; 706a
	defb 00ah,0a0h,003h,0f8h,000h,02bh	; 7070
	defb 00bh,0a0h,003h,0f8h,000h,02bh	; 7076
	defb 008h,004h,073h,0f8h,0e0h,03bh	; 707c
	defb 008h,0c8h,0feh,00fh,0f1h,083h	; 7082
	defb 007h,091h,0ffh,0ffh,0f8h,04eh	; 7088
	defb 003h,001h,0fah,00fh,0f8h,01ch	; 708e
	defb 001h,000h,0f0h,001h,0f0h,018h	; 7094
	defb 003h,0c0h,060h,090h,0e0h,018h	; 709a
	defb 004h,020h,030h,001h,080h,03eh	; 70a0
	defb 004h,020h,028h,062h,080h,042h	; 70a6
	defb 004h,020h,034h,005h,000h,042h	; 70ac
	defb 004h,020h,01ah,0abh,000h,042h	; 70b2
	defb 004h,020h,015h,0f6h,000h,042h	; 70b8
	defb 004h,020h,00bh,01ah,000h,042h	; 70be
	defb 002h,010h,075h,057h,000h,044h	; 70c4
	defb 002h,011h,08eh,0ach,0c0h,084h	; 70ca
	defb 002h,01eh,00dh,0fch,030h,084h	; 70d0
	defb 002h,010h,00ch,04ch,00fh,084h	; 70d6
	defb 001h,010h,00ch,04ch,000h,084h	; 70dc
	defb 001h,000h,08ch,04ch,000h,088h	; 70e2
	defb 001h,003h,00ch,08ch,010h,008h	; 70e8
	defb 000h,09dh,00ch,08ch,02ch,008h	; 70ee
	defb 000h,061h,00ch,08ch,023h,0f0h	; 70f4
	defb 000h,001h,00ch,04ch,020h,000h	; 70fa
	defb 000h,001h,00ch,046h,020h,000h	; 7100
	defb 002h,001h,018h,046h,041h,000h	; 7106
	defb 007h,009h,018h,086h,041h,09eh	; 710c
	defb 009h,019h,018h,046h,040h,0a4h	; 7112
	defb 002h,0b0h,098h,086h,040h,048h	; 7118
	defb 000h,050h,098h,086h,040h,050h	; 711e
	defb 001h,060h,098h,046h,080h,0a8h	; 7124
	defb 002h,0a0h,0b8h,086h,082h,044h	; 712a
	defb 005h,010h,0b8h,086h,082h,004h	; 7130
	defb 007h,0d0h,0b8h,046h,084h,0f2h	; 7136
	defb 00bh,008h,0b8h,046h,084h,0c2h	; 713c
	defb 00bh,0c8h,0b0h,086h,084h,0f2h	; 7142
	defb 009h,048h,0b0h,04eh,082h,054h	; 7148
	defb 007h,0d0h,0b0h,0ffh,0c2h,0f4h	; 714e
	defb 004h,011h,0ffh,0ffh,0c1h,008h	; 7154
	defb 003h,061h,0feh,09fh,080h,0f0h	; 715a
	defb 000h,081h,0ffh,0ffh,080h,000h	; 7160
	defb 000h,000h,0ffh,0ffh,0c0h,000h	; 7166
	defb 000h,000h,0fbh,0ffh,0c0h,000h	; 716c
	defb 000h,000h,0fdh,0ffh,0c0h,000h	; 7172
	defb 000h,000h,0f5h,0ffh,0c0h,000h	; 7178
	defb 000h,000h,0f5h,0ffh,0c0h,000h	; 717e
	defb 000h,000h,0fah,0ffh,0c0h,000h	; 7184
	defb 000h,000h,0eeh,0ffh,080h,000h	; 718a
	defb 000h,000h,0f3h,07fh,080h,000h	; 7190
	defb 000h,000h,0ffh,07fh,080h,000h	; 7196
	defb 000h,000h,0ffh,07fh,080h,000h	; 719c
	defb 000h,000h,0ffh,07fh,080h,000h	; 71a2
	defb 000h,000h,0ffh,07fh,000h,000h	; 71a8
	defb 000h,000h,0ffh,07fh,000h,000h	; 71ae
	defb 000h,000h,06fh,06fh,000h,000h	; 71b4
	defb 000h,000h,01eh,073h,000h,000h	; 71ba
	defb 000h,000h,07eh,03fh,000h,000h	; 71c0
	defb 000h,000h,03eh,03eh,000h,000h	; 71c6
	defb 000h,000h,03eh,03eh,000h,000h	; 71cc
	defb 000h,000h,03eh,03eh,000h,000h	; 71d2
	defb 000h,000h,03ch,038h,000h,000h	; 71d8
	defb 000h,000h,076h,03fh,000h,000h	; 71de
	defb 000h,000h,05eh,02fh,000h,000h	; 71e4
	defb 000h,000h,05eh,02fh,000h,000h	; 71ea
	defb 000h,000h,05eh,02fh,000h,000h	; 71f0
	defb 000h,000h,05eh,02fh,000h,000h	; 71f6
	defb 000h,000h,05eh,02fh,000h,000h	; 71fc
	defb 000h,000h,05eh,02fh,000h,000h	; 7202
	defb 000h,000h,05eh,0afh,000h,000h	; 7208
	defb 000h,000h,0dfh,06fh,040h,000h	; 720e
	defb 000h,00bh,07eh,0ach,0a0h,000h	; 7214
	defb 000h,01ch,0ffh,064h,0d4h,000h	; 721a
	defb 000h,0b1h,0feh,0b8h,06ah,000h	; 7220
	defb 001h,043h,0ddh,078h,035h,000h	; 7226
	defb 002h,0bfh,0aah,0ach,02ah,080h	; 722c
	defb 005h,055h,055h,057h,0f5h,000h	; 7232
	defb 002h,0aah,0aah,0aah,0aah,000h	; 7238
	defb 001h,055h,055h,055h,050h,000h	; 723e
	defb 000h,000h,000h,000h,000h,000h	; 7244
	defb 000h,000h,000h,000h,000h,000h	; 724a
	defb 000h,000h,000h,000h,000h,000h	; 7250
	defb 000h,000h,002h,000h,000h,000h	; 7256
	defb 000h,000h,00dh,080h,000h,000h	; 725c
	defb 000h,002h,010h,040h,000h,000h	; 7262
	defb 000h,00ah,09fh,0c6h,000h,000h	; 7268
	defb 00fh,00ah,0ffh,0f9h,000h,000h	; 726e
	defb 01fh,08ah,08fh,0c1h,000h,000h	; 7274
	defb 01fh,08ah,080h,000h,080h,000h	; 727a
	defb 03fh,06ah,0aah,0a0h,080h,000h	; 7280
	defb 07fh,0b0h,0c0h,018h,040h,000h	; 7286
	defb 0ffh,0d9h,090h,044h,040h,000h	; 728c
	defb 0ffh,0f9h,098h,0c4h,040h,000h	; 7292
	defb 0e0h,0feh,085h,044h,080h,000h	; 7298
	defb 040h,07eh,00fh,084h,000h,000h	; 729e
	defb 040h,0ffh,0dfh,0e8h,000h,000h	; 72a4
	defb 048h,010h,0ffh,0f0h,000h,000h	; 72aa
	defb 040h,090h,0ffh,0e0h,000h,000h	; 72b0
	defb 040h,070h,0ffh,0f0h,000h,000h	; 72b6
	defb 060h,0b0h,0bfh,0ech,000h,000h	; 72bc
	defb 041h,060h,0dfh,0dfh,080h,000h	; 72c2
	defb 05eh,0a0h,0efh,0dfh,0e0h,000h	; 72c8
	defb 043h,040h,0ffh,09fh,098h,000h	; 72ce
	defb 029h,0a0h,0c7h,09fh,0c4h,000h	; 72d4
	defb 015h,061h,087h,08fh,0c4h,000h	; 72da
	defb 01fh,0e1h,003h,00fh,0cch,000h	; 72e0
	defb 019h,0c1h,082h,00fh,0cch,000h	; 72e6
	defb 019h,0c1h,081h,01fh,0d4h,000h	; 72ec
	defb 019h,081h,080h,09fh,0c4h,000h	; 72f2
	defb 019h,091h,081h,01fh,0c8h,000h	; 72f8
	defb 019h,093h,081h,01fh,0c8h,000h	; 72fe
	defb 019h,08ch,040h,09fh,0c4h,000h	; 7304
	defb 019h,080h,041h,01fh,0c4h,000h	; 730a
	defb 019h,080h,041h,00fh,0c8h,000h	; 7310
	defb 039h,080h,040h,08fh,0c8h,000h	; 7316
	defb 031h,080h,041h,003h,0d0h,080h	; 731c
	defb 0b0h,060h,041h,001h,015h,040h	; 7322
	defb 0b2h,060h,041h,002h,0abh,040h	; 7328
	defb 0b4h,060h,040h,082h,09ah,080h	; 732e
	defb 0b2h,060h,040h,082h,08dh,0c0h	; 7334
	defb 072h,060h,043h,042h,08fh,0e0h	; 733a
	defb 072h,060h,047h,026h,091h,0e0h	; 7340
	defb 074h,060h,084h,03ah,07fh,0e0h	; 7346
	defb 072h,060h,08fh,0feh,011h,0e0h	; 734c
	defb 072h,060h,08fh,0feh,01fh,0e0h	; 7352
	defb 031h,060h,0feh,0feh,019h,0c0h	; 7358
	defb 033h,0ffh,0f8h,0fch,00fh,0a0h	; 735e
	defb 03fh,0ffh,0f3h,0fch,012h,010h	; 7364
	defb 07fh,0ffh,0ffh,0fch,027h,090h	; 736a
	defb 07fh,0ffh,08fh,0fch,026h,010h	; 7370
	defb 07bh,0ffh,0feh,07eh,027h,090h	; 7376
	defb 07bh,0ffh,0fch,07eh,012h,0a0h	; 737c
	defb 03bh,0ffh,0f0h,03eh,00bh,0c0h	; 7382
	defb 03fh,0ffh,0f0h,03eh,004h,080h	; 7388
	defb 03fh,0ffh,0f0h,01eh,003h,000h	; 738e
	defb 01fh,0ffh,0e0h,01fh,000h,000h	; 7394
	defb 00fh,0fdh,0e0h,01fh,000h,000h	; 739a
	defb 01fh,0fbh,0c0h,01fh,000h,000h	; 73a0
	defb 03fh,0f7h,0c0h,01fh,000h,000h	; 73a6
	defb 07fh,0e7h,0c0h,01fh,000h,000h	; 73ac
	defb 06fh,0f7h,0c0h,00fh,080h,000h	; 73b2
	defb 09fh,037h,0c0h,00fh,080h,000h	; 73b8
	defb 0feh,0fbh,0c0h,00fh,080h,000h	; 73be
	defb 0ffh,0fbh,0c0h,01dh,080h,000h	; 73c4
	defb 0f9h,0fdh,0c0h,00ah,040h,000h	; 73ca
	defb 0f1h,0fch,000h,01fh,0c0h,000h	; 73d0
	defb 0e0h,0fdh,0c0h,01fh,080h,000h	; 73d6
	defb 0c0h,07fh,0c0h,00fh,080h,000h	; 73dc
	defb 080h,077h,0c0h,01fh,080h,000h	; 73e2
	defb 000h,03fh,0c0h,00fh,080h,000h	; 73e8
	defb 000h,03bh,0c0h,00fh,080h,000h	; 73ee
	defb 000h,01dh,0c0h,00fh,080h,000h	; 73f4
	defb 000h,01dh,0c0h,00fh,080h,000h	; 73fa
	defb 000h,01eh,0c0h,00fh,080h,000h	; 7400
	defb 000h,00eh,0c0h,00fh,080h,000h	; 7406
	defb 000h,00fh,0c0h,00fh,080h,000h	; 740c
	defb 000h,007h,0f5h,05fh,080h,000h	; 7412
	defb 000h,007h,0eah,0bfh,080h,000h	; 7418
	defb 000h,007h,0f5h,05fh,0c0h,000h	; 741e
	defb 000h,005h,0fah,0bfh,0e0h,000h	; 7424
	defb 000h,005h,0f5h,05fh,0f8h,000h	; 742a
	defb 0a0h,079h,06ah,0a9h,0feh,000h	; 7430
	defb 054h,0c3h,055h,055h,07eh,000h	; 7436
	defb 0aah,086h,0aah,0aah,0aah,000h	; 743c
	defb 055h,0fdh,055h,055h,050h,000h	; 7442
	defb 0aah,0aah,0aah,0aah,000h,000h	; 7448
	defb 055h,055h,055h,050h,000h,000h	; 744e
	defb 000h,000h,000h,000h,000h,000h	; 7454
	defb 000h,000h,000h,000h,000h,000h	; 745a
	defb 000h,000h,000h,000h,000h,000h	; 7460
	defb 000h,000h,000h,000h,000h,000h	; 7466
	defb 000h,000h,000h,000h,000h,000h	; 746c
	defb 000h,000h,000h,000h,000h,000h	; 7472
	defb 000h,000h,000h,000h,000h,000h	; 7478
	defb 000h,000h,000h,000h,000h,000h	; 747e
	defb 000h,000h,000h,000h,000h,000h	; 7484
	defb 000h,000h,000h,000h,000h,000h	; 748a
	defb 000h,000h,000h,000h,000h,000h	; 7490
	defb 000h,000h,000h,000h,000h,000h	; 7496
	defb 000h,000h,000h,000h,000h,000h	; 749c
	defb 000h,000h,000h,000h,000h,000h	; 74a2
	defb 000h,000h,000h,000h,000h,000h	; 74a8
	defb 000h,000h,000h,000h,000h,000h	; 74ae
	defb 000h,000h,000h,000h,000h,000h	; 74b4
	defb 000h,000h,000h,000h,000h,000h	; 74ba
	defb 000h,000h,000h,000h,000h,000h	; 74c0
	defb 000h,000h,000h,000h,000h,000h	; 74c6
	defb 000h,000h,000h,000h,000h,000h	; 74cc
	defb 000h,000h,000h,000h,000h,000h	; 74d2
	defb 000h,000h,000h,000h,000h,000h	; 74d8
	defb 000h,000h,000h,000h,000h,000h	; 74de
	defb 000h,000h,000h,000h,000h,002h	; 74e4
	defb 000h,000h,000h,000h,002h,085h	; 74ea
	defb 000h,000h,000h,000h,001h,0c6h	; 74f0
	defb 000h,000h,000h,000h,000h,0c4h	; 74f6
	defb 000h,000h,000h,000h,000h,064h	; 74fc
	defb 000h,000h,020h,008h,000h,03ch	; 7502
	defb 000h,010h,018h,008h,001h,024h	; 7508
	defb 01ch,030h,004h,000h,006h,04ah	; 750e
	defb 00ah,050h,000h,000h,000h,0bdh	; 7514
	defb 005h,0a1h,0c0h,07fh,0c0h,0a9h	; 751a
	defb 003h,042h,0e1h,0ffh,0f1h,03eh	; 7520
	defb 007h,083h,003h,0ffh,0f9h,00ah	; 7526
	defb 008h,080h,007h,0ffh,0fch,0bfh	; 752c
	defb 014h,040h,007h,0feh,0fch,089h	; 7532
	defb 02fh,040h,007h,0fch,0fch,042h	; 7538
	defb 02ch,040h,007h,0e1h,0fch,03ch	; 753e
	defb 04fh,021h,0ffh,0ffh,0fch,000h	; 7544
	defb 045h,026h,007h,0ffh,0ffh,080h	; 754a
	defb 04fh,028h,003h,0ffh,0f8h,0e0h	; 7550
	defb 024h,050h,001h,0ffh,0f0h,0f8h	; 7556
	defb 020h,050h,07ch,0ffh,0e4h,084h	; 755c
	defb 01fh,0a0h,08ah,03fh,0c3h,002h	; 7562
	defb 000h,041h,008h,06ch,0c2h,082h	; 7568
	defb 000h,042h,008h,064h,0c2h,060h	; 756e
	defb 000h,084h,008h,064h,0c2h,011h	; 7574
	defb 000h,084h,0c8h,064h,0c2h,001h	; 757a
	defb 000h,085h,090h,068h,0c2h,009h	; 7580
	defb 001h,009h,010h,064h,0c1h,0c5h	; 7586
	defb 001h,088h,010h,060h,0c1h,035h	; 758c
	defb 01ch,048h,010h,064h,0c1h,00bh	; 7592
	defb 003h,048h,010h,0e4h,0e1h,077h	; 7598
	defb 07dh,056h,010h,0c2h,061h,00dh	; 759e
	defb 002h,0b8h,008h,0c4h,061h,000h	; 75a4
	defb 001h,0f8h,008h,0c4h,062h,000h	; 75aa
	defb 000h,0b0h,068h,0c8h,062h,000h	; 75b0
	defb 000h,000h,0fbh,0bfh,0e2h,000h	; 75b6
	defb 000h,001h,0fbh,0ffh,0fah,000h	; 75bc
	defb 000h,01bh,0f7h,0ffh,0ffh,080h	; 75c2
	defb 000h,03bh,0b3h,0fbh,0ffh,0ceh	; 75c8
	defb 007h,0ffh,0ffh,0fbh,0ffh,0f1h	; 75ce
	defb 008h,019h,0ffh,09bh,0ffh,0e1h	; 75d4
	defb 008h,009h,0ffh,0fah,0ffh,0c1h	; 75da
	defb 008h,007h,0ffh,0f7h,0ffh,083h	; 75e0
	defb 006h,003h,0f9h,0ffh,0cfh,0c4h	; 75e6
	defb 001h,086h,0f8h,000h,00fh,068h	; 75ec
	defb 000h,06dh,038h,000h,00ch,0b0h	; 75f2
	defb 000h,002h,010h,000h,008h,040h	; 75f8
	defb 000h,001h,020h,000h,008h,080h	; 75fe
	defb 000h,000h,0c0h,000h,005h,000h	; 7604
	defb 000h,000h,000h,000h,002h,000h	; 760a
	defb 000h,000h,000h,000h,000h,000h	; 7610
	defb 000h,000h,000h,000h,000h,000h	; 7616
	defb 000h,000h,000h,000h,000h,000h	; 761c
	defb 000h,000h,015h,055h,000h,000h	; 7622
	defb 000h,000h,0aah,0aah,0a0h,000h	; 7628
	defb 000h,001h,055h,055h,050h,000h	; 762e
	defb 000h,002h,0aah,0aah,0a8h,000h	; 7634
	defb 000h,005h,055h,055h,054h,000h	; 763a
	defb 000h,002h,0aah,0aah,0a8h,000h	; 7640
	defb 000h,001h,055h,055h,050h,000h	; 7646
	defb 000h,000h,0aah,0aah,0a0h,000h	; 764c
	defb 000h,000h,000h,000h,000h,000h	; 7652
	defb 000h,000h,000h,000h,000h,000h	; 7658
	defb 000h,000h,000h,000h,000h,000h	; 765e
	defb 000h,000h,000h,000h,000h,000h	; 7664
	defb 000h,000h,000h,000h,000h,000h	; 766a
	defb 000h,000h,000h,000h,000h,000h	; 7670
	defb 000h,000h,000h,000h,000h,000h	; 7676
	defb 000h,000h,000h,000h,000h,000h	; 767c
	defb 000h,000h,000h,000h,000h,000h	; 7682
	defb 000h,000h,000h,000h,000h,000h	; 7688
	defb 000h,000h,000h,000h,000h,000h	; 768e
	defb 000h,000h,000h,000h,000h,000h	; 7694
	defb 000h,000h,000h,000h,000h,000h	; 769a
	defb 000h,000h,000h,000h,000h,000h	; 76a0
	defb 000h,000h,000h,000h,000h,000h	; 76a6
	defb 000h,000h,000h,000h,000h,000h	; 76ac
	defb 000h,000h,000h,000h,000h,000h	; 76b2
	defb 000h,000h,000h,000h,000h,000h	; 76b8
	defb 000h,000h,000h,000h,000h,000h	; 76be
	defb 000h,000h,000h,000h,000h,000h	; 76c4
	defb 000h,000h,000h,000h,000h,000h	; 76ca
	defb 000h,000h,000h,000h,000h,000h	; 76d0
	defb 000h,000h,000h,000h,000h,000h	; 76d6
	defb 000h,000h,000h,000h,000h,000h	; 76dc
	defb 000h,000h,000h,000h,000h,000h	; 76e2
	defb 000h,000h,000h,000h,000h,000h	; 76e8
	defb 000h,000h,000h,000h,000h,000h	; 76ee
	defb 000h,000h,000h,000h,000h,000h	; 76f4
	defb 000h,000h,000h,000h,000h,000h	; 76fa
	defb 000h,000h,000h,000h,000h,000h	; 7700
	defb 000h,000h,000h,000h,000h,000h	; 7706
	defb 000h,000h,000h,000h,000h,000h	; 770c
	defb 000h,000h,000h,000h,000h,000h	; 7712
	defb 000h,000h,000h,000h,000h,000h	; 7718
	defb 000h,000h,000h,000h,000h,000h	; 771e
	defb 000h,000h,000h,000h,000h,000h	; 7724
	defb 000h,000h,000h,000h,000h,000h	; 772a
	defb 000h,000h,000h,000h,000h,000h	; 7730
	defb 000h,000h,000h,000h,000h,000h	; 7736
	defb 000h,000h,000h,000h,000h,000h	; 773c
	defb 000h,000h,000h,000h,000h,000h	; 7742
	defb 000h,000h,000h,000h,000h,000h	; 7748
	defb 000h,000h,000h,000h,000h,000h	; 774e
	defb 000h,000h,000h,000h,000h,000h	; 7754
	defb 000h,000h,000h,000h,000h,000h	; 775a
	defb 000h,000h,000h,000h,000h,000h	; 7760
	defb 000h,000h,000h,000h,000h,000h	; 7766
	defb 000h,000h,000h,000h,000h,000h	; 776c
	defb 000h,000h,000h,000h,000h,000h	; 7772
	defb 000h,000h,000h,000h,000h,000h	; 7778
	defb 000h,000h,000h,000h,000h,000h	; 777e
	defb 000h,000h,000h,000h,000h,000h	; 7784
	defb 000h,000h,000h,000h,000h,000h	; 778a
	defb 000h,000h,000h,000h,000h,000h	; 7790
	defb 000h,000h,000h,000h,000h,000h	; 7796
	defb 000h,000h,000h,000h,000h,000h	; 779c
	defb 000h,000h,000h,000h,000h,000h	; 77a2
	defb 000h,000h,000h,000h,000h,000h	; 77a8
	defb 000h,000h,000h,000h,000h,000h	; 77ae
	defb 000h,000h,000h,000h,000h,000h	; 77b4
	defb 000h,000h,000h,000h,000h,000h	; 77ba
	defb 000h,000h,000h,000h,000h,000h	; 77c0
	defb 000h,000h,000h,000h,000h,000h	; 77c6
	defb 000h,000h,000h,000h,000h,000h	; 77cc
	defb 000h,000h,000h,000h,000h,000h	; 77d2
	defb 000h,000h,000h,000h,000h,000h	; 77d8
	defb 000h,000h,000h,000h,000h,000h	; 77de
	defb 000h,000h,000h,000h,000h,000h	; 77e4
	defb 000h,000h,000h,000h,000h,000h	; 77ea
	defb 000h,000h,000h,07ch,000h,000h	; 77f0
	defb 000h,000h,001h,0ffh,000h,000h	; 77f6
	defb 000h,000h,003h,0ffh,080h,000h	; 77fc
	defb 000h,000h,007h,0ffh,0c0h,000h	; 7802
	defb 000h,000h,00fh,0efh,0e0h,000h	; 7808
	defb 000h,000h,00fh,0ffh,0f0h,000h	; 780e
	defb 000h,000h,01fh,013h,0f0h,000h	; 7814
	defb 000h,000h,03fh,0d7h,0f8h,007h	; 781a
	defb 000h,000h,07fh,0ffh,0fch,019h	; 7820
	defb 007h,0e0h,0bch,0cch,032h,031h	; 7826
	defb 008h,019h,03fh,0ffh,0fdh,061h	; 782c
	defb 008h,00eh,0ffh,0efh,0ffh,0c1h	; 7832
	defb 008h,007h,0ffh,0efh,0ffh,081h	; 7838
	defb 006h,003h,0ffh,0ffh,0feh,0c2h	; 783e
	defb 001h,086h,0ffh,0ffh,0fdh,06ch	; 7844
	defb 002h,0edh,03eh,0aah,0b8h,0b8h	; 784a
	defb 001h,052h,015h,055h,078h,050h	; 7850
	defb 000h,0ach,02ah,0aah,0b8h,0a8h	; 7856
	defb 000h,056h,075h,055h,05dh,050h	; 785c
	defb 000h,02bh,0eah,002h,0aeh,0a0h	; 7862
	defb 000h,015h,050h,000h,055h,040h	; 7868
	defb 000h,000h,000h,000h,000h,000h	; 786e
	defb 000h,000h,000h,000h,000h,000h	; 7874
	defb 000h,000h,000h,000h,000h,000h	; 787a
	defb 000h,000h,000h,000h,000h,000h	; 7880
	defb 000h,000h,000h,000h,000h,000h	; 7886
	defb 000h,000h,000h,000h,000h,000h	; 788c
	defb 000h,000h,000h,000h,000h,000h	; 7892
	defb 000h,000h,000h,000h,000h,000h	; 7898
	defb 000h,000h,000h,000h,000h,000h	; 789e
	defb 000h,000h,003h,0f0h,000h,000h	; 78a4
	defb 000h,000h,007h,0f8h,000h,000h	; 78aa
	defb 000h,000h,00fh,0fch,000h,000h	; 78b0
	defb 000h,000h,010h,0fch,000h,000h	; 78b6
	defb 000h,000h,07fh,0feh,000h,000h	; 78bc
	defb 000h,003h,0ffh,0ffh,080h,000h	; 78c2
	defb 000h,00fh,0ffh,0ffh,0e0h,000h	; 78c8
	defb 000h,01fh,0ffh,0ffh,0f0h,000h	; 78ce
	defb 000h,01fh,0f8h,01fh,0f8h,000h	; 78d4
	defb 000h,01fh,0e0h,003h,0f8h,000h	; 78da
	defb 000h,01fh,0c0h,003h,0f8h,000h	; 78e0
	defb 000h,00fh,0c4h,013h,0f8h,000h	; 78e6
	defb 000h,00fh,0c2h,023h,0f0h,000h	; 78ec
	defb 000h,007h,0c3h,0c3h,0e0h,000h	; 78f2
	defb 000h,003h,0cfh,0e7h,0c0h,000h	; 78f8
	defb 000h,001h,0ffh,0ffh,000h,000h	; 78fe
	defb 000h,000h,03fh,0fch,000h,000h	; 7904
	defb 000h,000h,03fh,0fch,000h,000h	; 790a
	defb 000h,000h,01fh,0f8h,000h,000h	; 7910
	defb 000h,000h,07fh,0ffh,080h,000h	; 7916
	defb 000h,007h,0ffh,0ffh,0f0h,000h	; 791c
	defb 000h,019h,0f7h,0efh,08ch,000h	; 7922
	defb 000h,061h,0f3h,0cfh,0c2h,000h	; 7928
	defb 001h,083h,0f8h,08fh,0c2h,000h	; 792e
	defb 002h,003h,0f8h,08fh,0c1h,000h	; 7934
	defb 002h,007h,0f8h,09fh,0e0h,080h	; 793a
	defb 004h,00fh,0f8h,0dfh,0f0h,040h	; 7940
	defb 004h,01fh,0f8h,05fh,0f0h,040h	; 7946
	defb 004h,01fh,0f8h,05fh,0f8h,020h	; 794c
	defb 008h,02fh,0f8h,09fh,0f4h,020h	; 7952
	defb 008h,02fh,0f8h,09fh,0f4h,020h	; 7958
	defb 008h,02fh,0f8h,09fh,0f4h,010h	; 795e
	defb 010h,04fh,0f8h,08fh,0f4h,010h	; 7964
	defb 010h,04fh,0f8h,08fh,0f2h,010h	; 796a
	defb 010h,04fh,0f1h,00fh,0f2h,010h	; 7970
	defb 010h,05fh,0f1h,08fh,0fah,030h	; 7976
	defb 016h,05fh,0f0h,0cfh,0fah,048h	; 797c
	defb 019h,05fh,0f0h,041h,0fah,0cch	; 7982
	defb 019h,09eh,000h,040h,019h,07ah	; 7988
	defb 02fh,050h,000h,040h,011h,032h	; 798e
	defb 026h,050h,000h,080h,010h,086h	; 7994
	defb 020h,048h,000h,080h,010h,07eh	; 799a
	defb 030h,088h,001h,080h,010h,0feh	; 79a0
	defb 03fh,008h,001h,080h,020h,00eh	; 79a6
	defb 03fh,084h,003h,0c0h,020h,0fch	; 79ac
	defb 030h,007h,00fh,0f3h,0f0h,00ch	; 79b2
	defb 03fh,004h,0f8h,03eh,038h,078h	; 79b8
	defb 030h,00fh,047h,0c9h,0dch,000h	; 79be
	defb 01fh,01fh,0feh,0ffh,0fch,000h	; 79c4
	defb 000h,03fh,0feh,0ffh,0fch,000h	; 79ca
	defb 000h,03fh,0feh,0ffh,0fch,000h	; 79d0
	defb 000h,03bh,0feh,0ffh,0b8h,000h	; 79d6
	defb 000h,03bh,0feh,0ffh,0b8h,000h	; 79dc
	defb 000h,003h,0feh,0ffh,080h,000h	; 79e2
	defb 000h,033h,0ffh,0ffh,098h,000h	; 79e8
	defb 000h,033h,0feh,03fh,098h,000h	; 79ee
	defb 000h,030h,0feh,03fh,098h,000h	; 79f4
	defb 000h,030h,0fch,01fh,088h,000h	; 79fa
	defb 000h,020h,0fch,01fh,000h,000h	; 7a00
	defb 000h,000h,0f8h,00eh,000h,000h	; 7a06
	defb 000h,000h,078h,00eh,000h,000h	; 7a0c
	defb 000h,000h,07ch,03eh,000h,000h	; 7a12
	defb 000h,000h,0f8h,01fh,000h,000h	; 7a18
	defb 000h,000h,0f8h,01fh,000h,000h	; 7a1e
	defb 000h,000h,0f8h,017h,000h,000h	; 7a24
	defb 000h,000h,0d8h,017h,000h,000h	; 7a2a
	defb 000h,000h,0d8h,017h,000h,000h	; 7a30
	defb 000h,000h,0d8h,017h,000h,000h	; 7a36
	defb 000h,000h,0d8h,017h,000h,000h	; 7a3c
	defb 000h,000h,0d8h,017h,000h,000h	; 7a42
	defb 000h,000h,0d8h,017h,000h,000h	; 7a48
	defb 000h,003h,0dah,0b7h,080h,000h	; 7a4e
	defb 000h,00eh,0fdh,076h,040h,000h	; 7a54
	defb 000h,031h,0feh,0beh,020h,000h	; 7a5a
	defb 000h,0c3h,0fdh,07fh,018h,000h	; 7a60
	defb 000h,0ffh,0bah,0bbh,084h,000h	; 7a66
	defb 001h,055h,055h,055h,0fch,000h	; 7a6c
	defb 002h,0aah,0aah,0aah,0aah,000h	; 7a72
	defb 001h,055h,055h,055h,054h,000h	; 7a78
	defb 000h,0aah,0aah,0aah,0a8h,000h	; 7a7e
	defb 000h,001h,055h,050h,000h,000h	; 7a84
	defb 000h,000h,000h,000h,000h,000h	; 7a8a
	defb 000h,000h,000h,000h,000h,000h	; 7a90
	defb 000h,000h,000h,000h,000h,000h	; 7a96
	defb 000h,000h,000h,000h,000h,000h	; 7a9c
	defb 000h,000h,000h,000h,000h,000h	; 7aa2
	defb 000h,000h,000h,000h,000h,000h	; 7aa8
	defb 000h,000h,000h,000h,000h,000h	; 7aae
	defb 000h,000h,000h,000h,000h,000h	; 7ab4
	defb 000h,000h,000h,000h,000h,000h	; 7aba
	defb 000h,000h,000h,000h,000h,000h	; 7ac0
	defb 000h,000h,000h,000h,000h,000h	; 7ac6
	defb 000h,000h,000h,000h,000h,000h	; 7acc
	defb 000h,000h,000h,000h,000h,000h	; 7ad2
	defb 000h,000h,000h,000h,000h,000h	; 7ad8
	defb 000h,000h,000h,000h,000h,000h	; 7ade
	defb 000h,000h,000h,000h,000h,000h	; 7ae4
	defb 000h,000h,000h,000h,000h,000h	; 7aea
	defb 000h,000h,000h,000h,000h,000h	; 7af0
	defb 000h,000h,000h,000h,000h,000h	; 7af6
	defb 000h,000h,000h,000h,000h,000h	; 7afc
	defb 000h,000h,000h,000h,000h,000h	; 7b02
	defb 038h,000h,000h,000h,000h,000h	; 7b08
	defb 028h,000h,000h,000h,000h,000h	; 7b0e
	defb 028h,000h,000h,000h,000h,000h	; 7b14
	defb 028h,000h,000h,000h,004h,000h	; 7b1a
	defb 028h,000h,010h,000h,00ah,000h	; 7b20
	defb 028h,000h,008h,000h,005h,000h	; 7b26
	defb 028h,000h,008h,000h,002h,080h	; 7b2c
	defb 028h,000h,004h,000h,001h,040h	; 7b32
	defb 028h,001h,0c0h,000h,000h,0a0h	; 7b38
	defb 028h,002h,0e0h,000h,000h,050h	; 7b3e
	defb 028h,003h,010h,03fh,080h,038h	; 7b44
	defb 03eh,000h,000h,0ffh,0f0h,034h	; 7b4a
	defb 02ah,010h,003h,0ffh,0f8h,04ah	; 7b50
	defb 02ah,070h,007h,0ffh,0fch,025h	; 7b56
	defb 02bh,0f0h,00fh,0ffh,0feh,013h	; 7b5c
	defb 023h,0f0h,00fh,0feh,0feh,03ah	; 7b62
	defb 01fh,0f0h,00fh,0feh,0feh,0fch	; 7b68
	defb 000h,0f0h,00fh,0f1h,0feh,0fch	; 7b6e
	defb 000h,000h,03fh,0ffh,0feh,078h	; 7b74
	defb 000h,00fh,0cfh,0ffh,0ffh,0b8h	; 7b7a
	defb 000h,010h,007h,0ffh,0fch,0f0h	; 7b80
	defb 000h,010h,01fh,0ffh,0f8h,0b8h	; 7b86
	defb 000h,020h,05fh,0ffh,0fch,004h	; 7b8c
	defb 000h,020h,0bfh,0ffh,0ffh,002h	; 7b92
	defb 000h,041h,03fh,0cch,07fh,082h	; 7b98
	defb 000h,042h,03fh,0c4h,0ffh,0e0h	; 7b9e
	defb 000h,082h,03fh,0c4h,0ffh,0a1h	; 7ba4
	defb 000h,084h,03fh,0c4h,0ffh,0a1h	; 7baa
	defb 000h,084h,03fh,0c8h,0ffh,0a9h	; 7bb0
	defb 001h,004h,03fh,0c4h,07fh,0c5h	; 7bb6
	defb 001h,084h,03fh,080h,07fh,0b5h	; 7bbc
	defb 01ch,044h,03fh,084h,07fh,08bh	; 7bc2
	defb 003h,04ch,030h,004h,002h,0f7h	; 7bc8
	defb 07dh,056h,030h,002h,002h,00dh	; 7bce
	defb 002h,0b8h,010h,004h,001h,000h	; 7bd4
	defb 001h,0f8h,010h,00ch,001h,000h	; 7bda
	defb 000h,0b0h,068h,01eh,001h,000h	; 7be0
	defb 000h,000h,0ffh,0bfh,0b9h,000h	; 7be6
	defb 000h,001h,0ffh,0b1h,0bfh,080h	; 7bec
	defb 000h,01bh,0f7h,0ffh,0ffh,0c0h	; 7bf2
	defb 000h,03bh,0b0h,07bh,0ffh,0ceh	; 7bf8
	defb 007h,0ffh,0ffh,0fbh,0ffh,0d1h	; 7bfe
	defb 008h,019h,0ffh,0fbh,0ffh,0e1h	; 7c04
	defb 008h,009h,0ffh,0ffh,0e7h,0c1h	; 7c0a
	defb 008h,007h,0f9h,0ffh,007h,083h	; 7c10
	defb 006h,003h,0f8h,000h,00fh,0c4h	; 7c16
	defb 001h,086h,0f8h,000h,00fh,068h	; 7c1c
	defb 000h,06dh,038h,000h,00ch,0b0h	; 7c22
	defb 000h,002h,010h,000h,008h,040h	; 7c28
	defb 000h,001h,020h,000h,008h,080h	; 7c2e
	defb 000h,000h,0c0h,000h,005h,000h	; 7c34
	defb 000h,000h,000h,000h,002h,000h	; 7c3a
	defb 000h,000h,000h,000h,000h,000h	; 7c40
	defb 000h,000h,000h,000h,000h,000h	; 7c46
	defb 000h,000h,000h,000h,000h,000h	; 7c4c
	defb 000h,000h,015h,050h,000h,000h	; 7c52
	defb 000h,000h,0aah,0aah,000h,000h	; 7c58
	defb 000h,001h,055h,055h,040h,000h	; 7c5e
	defb 000h,002h,0aah,0aah,0a0h,000h	; 7c64
	defb 000h,005h,055h,055h,050h,000h	; 7c6a
	defb 000h,002h,0aah,0aah,0a0h,000h	; 7c70
	defb 000h,001h,055h,055h,040h,000h	; 7c76
	defb 000h,000h,0aah,0aah,000h,000h	; 7c7c
	defb 000h,000h,000h,000h,000h,000h	; 7c82
	defb 000h,000h,000h,000h,000h,000h	; 7c88
	defb 000h,000h,000h,000h,000h,000h	; 7c8e
	defb 000h,000h,000h,000h,000h,000h	; 7c94
	defb 000h,000h,000h,000h,000h,000h	; 7c9a
	defb 000h,006h,00ch,038h,01ch,000h	; 7ca0
	defb 000h,009h,092h,044h,062h,000h	; 7ca6
	defb 000h,008h,069h,044h,081h,000h	; 7cac
	defb 000h,006h,018h,0c5h,011h,000h	; 7cb2
	defb 000h,001h,08ch,066h,02dh,000h	; 7cb8
	defb 000h,000h,064h,06ah,046h,000h	; 7cbe
	defb 000h,000h,01ah,02ah,080h,000h	; 7cc4
	defb 000h,000h,005h,034h,080h,000h	; 7cca
	defb 000h,000h,00fh,0feh,000h,000h	; 7cd0
	defb 000h,000h,01fh,0ffh,000h,000h	; 7cd6
	defb 000h,000h,01fh,0ffh,080h,000h	; 7cdc
	defb 000h,000h,01fh,00fh,080h,000h	; 7ce2
	defb 000h,000h,03dh,0ffh,0c0h,000h	; 7ce8
	defb 000h,000h,03ch,001h,0c0h,000h	; 7cee
	defb 000h,000h,038h,089h,0c0h,000h	; 7cf4
	defb 000h,000h,038h,001h,0c0h,000h	; 7cfa
	defb 000h,000h,038h,001h,080h,000h	; 7d00
	defb 000h,000h,018h,021h,080h,000h	; 7d06
	defb 000h,000h,004h,002h,000h,000h	; 7d0c
	defb 000h,000h,002h,062h,000h,000h	; 7d12
	defb 000h,000h,002h,004h,000h,000h	; 7d18
	defb 000h,000h,001h,008h,000h,000h	; 7d1e
	defb 000h,000h,006h,0e6h,000h,000h	; 7d24
	defb 000h,000h,018h,001h,080h,000h	; 7d2a
	defb 000h,000h,060h,000h,0e0h,000h	; 7d30
	defb 000h,000h,090h,000h,090h,000h	; 7d36
	defb 000h,000h,090h,001h,008h,000h	; 7d3c
	defb 000h,000h,088h,0a2h,008h,000h	; 7d42
	defb 000h,001h,004h,042h,004h,000h	; 7d48
	defb 000h,001h,004h,044h,002h,000h	; 7d4e
	defb 000h,001h,002h,048h,002h,000h	; 7d54
	defb 000h,001h,001h,0f0h,041h,000h	; 7d5a
	defb 000h,071h,000h,040h,041h,000h	; 7d60
	defb 000h,029h,0d0h,040h,0a1h,000h	; 7d66
	defb 000h,02ah,050h,040h,090h,080h	; 7d6c
	defb 000h,036h,04ah,0a9h,010h,080h	; 7d72
	defb 000h,00fh,088h,002h,011h,000h	; 7d78
	defb 000h,010h,084h,002h,011h,000h	; 7d7e
	defb 000h,01fh,0c4h,002h,022h,000h	; 7d84
	defb 000h,011h,044h,062h,044h,000h	; 7d8a
	defb 000h,01fh,045h,0fah,098h,000h	; 7d90
	defb 000h,009h,0a7h,0feh,024h,000h	; 7d96
	defb 000h,00fh,027h,0fdh,014h,000h	; 7d9c
	defb 000h,010h,08eh,0fbh,00ah,000h	; 7da2
	defb 000h,024h,057h,00eh,084h,000h	; 7da8
	defb 000h,02fh,07bh,0fdh,0f8h,000h	; 7dae
	defb 000h,04ch,03bh,0fdh,0a0h,000h	; 7db4
	defb 000h,04fh,03dh,0fbh,0a0h,000h	; 7dba
	defb 000h,025h,05eh,0fbh,0b0h,000h	; 7dc0
	defb 000h,02fh,06eh,0f7h,078h,000h	; 7dc6
	defb 000h,014h,0efh,00fh,078h,000h	; 7dcc
	defb 000h,00fh,0f7h,0ffh,074h,000h	; 7dd2
	defb 000h,000h,0fbh,0feh,0f4h,000h	; 7dd8
	defb 000h,003h,07bh,0feh,0eeh,000h	; 7dde
	defb 000h,003h,07dh,0fdh,0eeh,000h	; 7de4
	defb 000h,007h,07eh,0fbh,0efh,000h	; 7dea
	defb 000h,007h,0beh,0fbh,0dfh,000h	; 7df0
	defb 000h,00fh,0bfh,077h,0dfh,000h	; 7df6
	defb 000h,00fh,0bfh,08fh,0dfh,080h	; 7dfc
	defb 000h,00fh,0dfh,0ffh,0dfh,080h	; 7e02
	defb 000h,00fh,0dfh,0ffh,0bfh,080h	; 7e08
	defb 000h,013h,0efh,0ffh,0bfh,040h	; 7e0e
	defb 000h,013h,0efh,0ffh,07fh,040h	; 7e14
	defb 000h,011h,0f7h,0feh,0feh,040h	; 7e1a
	defb 000h,011h,0f7h,0feh,0feh,040h	; 7e20
	defb 000h,011h,0fbh,0fdh,0feh,020h	; 7e26
	defb 000h,012h,0fdh,0fbh,0feh,020h	; 7e2c
	defb 000h,022h,0fdh,0fbh,0fdh,020h	; 7e32
	defb 000h,022h,0feh,007h,0fdh,020h	; 7e38
	defb 000h,024h,07fh,0ffh,0fdh,010h	; 7e3e
	defb 000h,024h,07fh,0ffh,0fch,090h	; 7e44
	defb 000h,024h,07fh,0ffh,0f4h,050h	; 7e4a
	defb 000h,024h,05fh,0ffh,0e4h,050h	; 7e50
	defb 000h,044h,05fh,0ffh,0e2h,050h	; 7e56
	defb 000h,044h,08fh,0ffh,0c2h,050h	; 7e5c
	defb 000h,048h,08fh,0ffh,0c2h,020h	; 7e62
	defb 000h,048h,08fh,0ffh,0c2h,020h	; 7e68
	defb 000h,048h,087h,0ffh,0c2h,020h	; 7e6e
	defb 000h,048h,087h,0ffh,041h,020h	; 7e74
	defb 000h,090h,087h,0ffh,041h,020h	; 7e7a
	defb 000h,090h,0c5h,0e0h,041h,070h	; 7e80
	defb 001h,077h,0f4h,01fh,0c7h,0d0h	; 7e86
	defb 002h,0bah,0edh,0efh,0feh,0a0h	; 7e8c
	defb 001h,055h,057h,055h,055h,050h	; 7e92
	defb 000h,0aah,0aah,0aah,0aah,0a0h	; 7e98
	defb 000h,015h,055h,055h,055h,040h	; 7e9e
	defb 000h,000h,000h,000h,000h,000h	; 7ea4
	defb 000h,000h,000h,000h,000h,000h	; 7eaa
	defb 000h,006h,00ch,038h,01ch,000h	; 7eb0
	defb 000h,009h,092h,044h,062h,000h	; 7eb6
	defb 000h,008h,069h,044h,081h,000h	; 7ebc
	defb 000h,006h,018h,0c5h,011h,000h	; 7ec2
	defb 000h,001h,08ch,066h,02dh,000h	; 7ec8
	defb 000h,000h,064h,06ah,046h,000h	; 7ece
	defb 000h,080h,01ah,02ah,080h,010h	; 7ed4
	defb 002h,0a0h,005h,034h,080h,054h	; 7eda
	defb 002h,0a0h,00fh,0feh,000h,054h	; 7ee0
	defb 00ah,0a0h,01fh,0ffh,000h,055h	; 7ee6
	defb 00ah,0a0h,01fh,0ffh,080h,055h	; 7eec
	defb 00bh,0a4h,01fh,00fh,080h,075h	; 7ef2
	defb 00eh,008h,03dh,0ffh,0c2h,02dh	; 7ef8
	defb 006h,030h,03ch,001h,0c1h,002h	; 7efe
	defb 002h,040h,038h,089h,0c0h,0e6h	; 7f04
	defb 003h,0c0h,038h,001h,0c0h,02ch	; 7f0a
	defb 004h,060h,038h,021h,080h,030h	; 7f10
	defb 004h,020h,018h,001h,080h,07ch	; 7f16
	defb 004h,040h,004h,0f2h,000h,042h	; 7f1c
	defb 004h,040h,002h,092h,000h,044h	; 7f22
	defb 004h,040h,002h,0f4h,000h,044h	; 7f28
	defb 004h,040h,001h,008h,000h,084h	; 7f2e
	defb 004h,040h,006h,0e6h,000h,088h	; 7f34
	defb 004h,060h,018h,001h,081h,008h	; 7f3a
	defb 002h,030h,060h,000h,0e1h,010h	; 7f40
	defb 002h,00fh,090h,000h,09eh,010h	; 7f46
	defb 001h,000h,010h,001h,000h,020h	; 7f4c
	defb 000h,080h,008h,0a2h,000h,020h	; 7f52
	defb 000h,060h,004h,042h,000h,040h	; 7f58
	defb 000h,01fh,004h,044h,02fh,080h	; 7f5e
	defb 000h,000h,082h,048h,040h,000h	; 7f64
	defb 000h,000h,041h,0f0h,040h,000h	; 7f6a
	defb 000h,000h,040h,040h,040h,000h	; 7f70
	defb 000h,000h,020h,040h,080h,000h	; 7f76
	defb 000h,000h,010h,040h,080h,000h	; 7f7c
	defb 000h,000h,00ah,0a9h,000h,000h	; 7f82
	defb 003h,000h,008h,002h,000h,000h	; 7f88
	defb 001h,09ch,004h,002h,000h,000h	; 7f8e
	defb 001h,064h,004h,002h,000h,000h	; 7f94
	defb 000h,0c0h,004h,062h,000h,000h	; 7f9a
	defb 001h,0a0h,005h,0fah,000h,000h	; 7fa0
	defb 002h,010h,007h,0feh,000h,000h	; 7fa6
	defb 005h,0c8h,007h,0fdh,000h,000h	; 7fac
	defb 005h,088h,00eh,0fbh,000h,000h	; 7fb2
	defb 009h,0e4h,017h,00eh,080h,000h	; 7fb8
	defb 008h,0a4h,03bh,0fdh,0c0h,000h	; 7fbe
	defb 005h,0e8h,03bh,0fdh,0a0h,000h	; 7fc4
	defb 004h,088h,03dh,0fbh,0a0h,000h	; 7fca
	defb 002h,010h,05eh,0fbh,0b0h,000h	; 7fd0
	defb 001h,0e0h,06eh,0f7h,078h,000h	; 7fd6
	defb 000h,000h,0efh,00fh,078h,000h	; 7fdc
	defb 000h,001h,0f7h,0ffh,074h,000h	; 7fe2
	defb 000h,000h,0fbh,0feh,0f4h,000h	; 7fe8
	defb 000h,003h,07bh,0feh,0eeh,000h	; 7fee
	defb 000h,003h,07dh,0fdh,0eeh,000h	; 7ff4
	defb 000h,007h,07eh,0fbh,0efh,000h	; 7ffa
	defb 000h,007h,0beh,0fbh,0dfh,000h	; 8000
	defb 000h,00fh,0bfh,077h,0dfh,000h	; 8006
	defb 000h,00fh,0bfh,08fh,0dfh,080h	; 800c
	defb 000h,00fh,0dfh,0ffh,0dfh,080h	; 8012
	defb 000h,00fh,0dfh,0ffh,0bfh,080h	; 8018
	defb 000h,013h,0efh,0ffh,0bfh,040h	; 801e
	defb 000h,013h,0efh,0ffh,07fh,040h	; 8024
	defb 000h,011h,0f7h,0feh,0feh,040h	; 802a
	defb 000h,011h,0f7h,0feh,0feh,040h	; 8030
	defb 000h,011h,0fbh,0fdh,0feh,020h	; 8036
	defb 000h,012h,0fdh,0fbh,0feh,020h	; 803c
	defb 000h,022h,0fdh,0fbh,0fdh,020h	; 8042
	defb 000h,022h,0feh,007h,0fdh,020h	; 8048
	defb 000h,024h,07fh,0ffh,0fdh,010h	; 804e
	defb 000h,024h,07fh,0ffh,0fch,090h	; 8054
	defb 000h,024h,07fh,0ffh,0f4h,050h	; 805a
	defb 000h,024h,05fh,0ffh,0e4h,050h	; 8060
	defb 000h,044h,05fh,0ffh,0e2h,050h	; 8066
	defb 000h,044h,08fh,0ffh,0c2h,050h	; 806c
	defb 000h,048h,08fh,0ffh,0c2h,020h	; 8072
	defb 000h,048h,08fh,0ffh,0c2h,020h	; 8078
	defb 000h,048h,087h,0ffh,0c2h,020h	; 807e
	defb 000h,048h,087h,0ffh,041h,020h	; 8084
	defb 000h,090h,087h,0ffh,041h,020h	; 808a
	defb 000h,090h,0c5h,0e0h,041h,070h	; 8090
	defb 001h,077h,0f4h,01fh,0c7h,0d0h	; 8096
	defb 002h,0bah,0adh,0efh,0fah,0a0h	; 809c
	defb 001h,055h,057h,055h,055h,050h	; 80a2
	defb 000h,0aah,0aah,0aah,0aah,0a0h	; 80a8
	defb 000h,015h,055h,055h,055h,040h	; 80ae
	defb 000h,000h,000h,000h,000h,000h	; 80b4
	defb 000h,000h,000h,000h,000h,000h	; 80ba
	defb 000h,000h,000h,000h,001h,080h	; 80c0
	defb 000h,000h,002h,000h,00eh,070h	; 80c6
	defb 000h,000h,00dh,080h,031h,088h	; 80cc
	defb 000h,000h,010h,040h,0c0h,088h	; 80d2
	defb 000h,001h,09fh,0c6h,070h,044h	; 80d8
	defb 000h,003h,07fh,0f9h,0cch,064h	; 80de
	defb 000h,002h,08fh,0c1h,0b2h,012h	; 80e4
	defb 000h,005h,000h,001h,08dh,093h	; 80ea
	defb 000h,006h,0aah,0a2h,082h,05fh	; 80f0
	defb 000h,00dh,040h,018h,071h,03fh	; 80f6
	defb 000h,00ah,090h,044h,04eh,0ffh	; 80fc
	defb 000h,00dh,098h,0c4h,041h,0ffh	; 8102
	defb 000h,006h,085h,044h,081h,0fch	; 8108
	defb 000h,003h,00fh,084h,001h,0f4h	; 810e
	defb 000h,000h,0dfh,0e8h,001h,0f4h	; 8114
	defb 000h,000h,0ffh,0f0h,001h,0e4h	; 811a
	defb 000h,000h,07fh,0e0h,000h,0e0h	; 8120
	defb 000h,000h,07fh,0f0h,000h,0e6h	; 8126
	defb 000h,001h,0bfh,0ech,000h,0c6h	; 812c
	defb 000h,007h,0dfh,0dfh,080h,045h	; 8132
	defb 000h,01bh,0efh,0dfh,0e0h,044h	; 8138
	defb 000h,023h,0ffh,09fh,098h,084h	; 813e
	defb 000h,063h,0e7h,09fh,0c4h,082h	; 8144
	defb 000h,073h,0e7h,08fh,0c4h,082h	; 814a
	defb 000h,073h,0e3h,00fh,0cdh,001h	; 8150
	defb 000h,057h,0e2h,00fh,0cdh,000h	; 8156
	defb 000h,047h,0e1h,01fh,0d5h,000h	; 815c
	defb 000h,027h,0e0h,09fh,0c5h,008h	; 8162
	defb 000h,047h,0e1h,01fh,0c9h,004h	; 8168
	defb 000h,047h,0e1h,01fh,0c9h,002h	; 816e
	defb 000h,047h,0e0h,09fh,0c5h,002h	; 8174
	defb 000h,047h,0e1h,01fh,0c4h,081h	; 817a
	defb 000h,043h,0e1h,00fh,0c8h,081h	; 8180
	defb 001h,0e1h,0c0h,08fh,0c8h,040h	; 8186
	defb 002h,0d1h,081h,003h,0d0h,040h	; 818c
	defb 005h,029h,001h,001h,015h,040h	; 8192
	defb 005h,0e9h,001h,002h,0abh,080h	; 8198
	defb 004h,0c9h,000h,082h,09ah,000h	; 819e
	defb 004h,0cbh,010h,082h,08dh,000h	; 81a4
	defb 002h,012h,08bh,042h,08fh,081h	; 81aa
	defb 005h,0edh,0ffh,026h,011h,041h	; 81b0
	defb 00eh,0ddh,044h,03ah,022h,066h	; 81b6
	defb 00eh,0cdh,0ffh,0feh,024h,06fh	; 81bc
	defb 00fh,0f8h,00fh,0feh,044h,057h	; 81c2
	defb 00fh,008h,07eh,0feh,048h,057h	; 81c8
	defb 00fh,0f9h,0f8h,0fch,090h,09bh	; 81ce
	defb 007h,01fh,0f3h,0fch,091h,03bh	; 81d4
	defb 003h,0efh,0ffh,0fch,091h,02dh	; 81da
	defb 000h,047h,08fh,0fdh,022h,02dh	; 81e0
	defb 000h,076h,07eh,07eh,024h,06dh	; 81e6
	defb 000h,075h,0fch,07eh,044h,06eh	; 81ec
	defb 000h,077h,0f0h,03ch,088h,0eeh	; 81f2
	defb 000h,037h,0f0h,03ch,088h,077h	; 81f8
	defb 000h,037h,0f0h,01ch,091h,077h	; 81fe
	defb 000h,027h,0e0h,018h,091h,077h	; 8204
	defb 000h,037h,0e0h,019h,023h,07bh	; 820a
	defb 000h,037h,0c0h,009h,022h,07bh	; 8210
	defb 000h,017h,0c0h,00ah,022h,07bh	; 8216
	defb 000h,01fh,0c0h,00ah,042h,07dh	; 821c
	defb 000h,01fh,0c0h,014h,044h,07eh	; 8222
	defb 000h,01fh,0c0h,014h,088h,07eh	; 8228
	defb 000h,00fh,0c0h,018h,088h,07eh	; 822e
	defb 000h,00fh,0c0h,010h,090h,09fh	; 8234
	defb 000h,00eh,0c0h,020h,090h,0dfh	; 823a
	defb 000h,00dh,000h,021h,010h,0dfh	; 8240
	defb 000h,01bh,0c0h,021h,021h,0efh	; 8246
	defb 000h,01fh,0c0h,042h,021h,0efh	; 824c
	defb 000h,00fh,0c0h,042h,021h,0efh	; 8252
	defb 000h,007h,0c0h,042h,023h,0efh	; 8258
	defb 000h,007h,0c0h,084h,043h,0efh	; 825e
	defb 000h,007h,0c0h,084h,043h,0e7h	; 8264
	defb 000h,007h,0c0h,084h,043h,0f7h	; 826a
	defb 000h,007h,0c0h,004h,047h,0f7h	; 8270
	defb 000h,007h,0c5h,004h,087h,0f7h	; 8276
	defb 000h,007h,0cah,008h,087h,0f3h	; 827c
	defb 000h,007h,0f5h,008h,087h,0fbh	; 8282
	defb 000h,007h,0eah,008h,087h,0fbh	; 8288
	defb 000h,03fh,0f5h,011h,00fh,0fbh	; 828e
	defb 001h,0ffh,0fah,011h,01fh,0fdh	; 8294
	defb 007h,0ffh,0f5h,011h,06bh,0fdh	; 829a
	defb 007h,0feh,06ah,0a1h,0d5h,07dh	; 82a0
	defb 005h,055h,055h,063h,0aah,0afh	; 82a6
	defb 00ah,0aah,0aah,01dh,055h,055h	; 82ac
	defb 015h,055h,055h,054h,0aah,0aah	; 82b2
	defb 000h,02ah,0aah,0aah,050h,050h	; 82b8
	defb 000h,005h,055h,050h,000h,000h	; 82be
	defb 000h,000h,000h,000h,000h,000h	; 82c4
	defb 000h,000h,000h,000h,000h,000h	; 82ca
	defb 000h,000h,000h,000h,000h,000h	; 82d0
	defb 000h,000h,000h,000h,000h,000h	; 82d6
	defb 000h,000h,000h,000h,000h,000h	; 82dc
	defb 000h,000h,000h,000h,000h,000h	; 82e2
	defb 000h,000h,000h,000h,000h,000h	; 82e8
	defb 000h,000h,000h,000h,000h,000h	; 82ee
	defb 000h,000h,000h,000h,000h,000h	; 82f4
	defb 000h,000h,000h,000h,000h,000h	; 82fa
	defb 000h,000h,000h,000h,000h,000h	; 8300
	defb 000h,000h,000h,000h,000h,000h	; 8306
	defb 000h,000h,000h,000h,000h,000h	; 830c
	defb 000h,000h,000h,000h,000h,000h	; 8312
	defb 000h,000h,000h,01ch,000h,000h	; 8318
	defb 000h,000h,000h,022h,000h,000h	; 831e
	defb 000h,000h,007h,021h,000h,000h	; 8324
	defb 000h,000h,008h,0a1h,000h,000h	; 832a
	defb 000h,000h,008h,0a1h,038h,000h	; 8330
	defb 000h,000h,004h,052h,024h,000h	; 8336
	defb 000h,000h,0f2h,052h,044h,000h	; 833c
	defb 000h,001h,00eh,052h,084h,000h	; 8342
	defb 000h,001h,002h,032h,088h,000h	; 8348
	defb 000h,000h,0e1h,035h,010h,000h	; 834e
	defb 000h,000h,018h,0a5h,070h,000h	; 8354
	defb 000h,000h,004h,0a6h,08ch,000h	; 835a
	defb 000h,000h,003h,0fdh,002h,000h	; 8360
	defb 000h,000h,00fh,0ffh,0f2h,000h	; 8366
	defb 000h,000h,01fh,0ffh,00ch,000h	; 836c
	defb 000h,000h,01fh,0ffh,080h,000h	; 8372
	defb 000h,000h,01fh,0ffh,080h,000h	; 8378
	defb 000h,000h,01fh,0ffh,080h,000h	; 837e
	defb 000h,000h,01fh,0ffh,080h,000h	; 8384
	defb 000h,000h,01fh,0ffh,000h,000h	; 838a
	defb 000h,000h,06ah,006h,0e0h,000h	; 8390
	defb 000h,003h,097h,0f8h,09ch,000h	; 8396
	defb 000h,01ch,010h,001h,003h,080h	; 839c
	defb 000h,060h,008h,0a2h,000h,040h	; 83a2
	defb 000h,080h,0c4h,042h,0f8h,020h	; 83a8
	defb 000h,087h,024h,004h,046h,010h	; 83ae
	defb 001h,008h,022h,009h,041h,010h	; 83b4
	defb 000h,048h,021h,0f0h,041h,010h	; 83ba
	defb 001h,050h,020h,040h,041h,010h	; 83c0
	defb 009h,050h,010h,040h,081h,010h	; 83c6
	defb 005h,050h,010h,040h,081h,050h	; 83cc
	defb 003h,0f0h,00ah,0a9h,005h,050h	; 83d2
	defb 001h,0f2h,008h,002h,003h,05eh	; 83d8
	defb 00eh,0cch,004h,002h,001h,060h	; 83de
	defb 00ch,010h,004h,002h,00eh,0ceh	; 83e4
	defb 013h,030h,004h,062h,001h,0f0h	; 83ea
	defb 01fh,0b8h,005h,0fah,000h,000h	; 83f0
	defb 001h,0c4h,007h,0feh,000h,000h	; 83f6
	defb 002h,022h,007h,0fch,000h,000h	; 83fc
	defb 005h,010h,00eh,0fbh,000h,000h	; 8402
	defb 00bh,0c8h,017h,00eh,080h,000h	; 8408
	defb 013h,004h,01bh,0fdh,0c0h,000h	; 840e
	defb 013h,0c4h,03bh,0fdh,0a0h,000h	; 8414
	defb 009h,048h,03dh,0fbh,0a0h,000h	; 841a
	defb 00bh,0c8h,07ch,0f3h,0e0h,000h	; 8420
	defb 004h,011h,0afh,00fh,0f8h,000h	; 8426
	defb 003h,0e7h,02fh,0ffh,0e6h,000h	; 842c
	defb 000h,00eh,037h,0fch,0e9h,000h	; 8432
	defb 000h,03ch,017h,0fbh,054h,080h	; 8438
	defb 000h,07fh,0ffh,0ffh,0b2h,080h	; 843e
	defb 001h,0bfh,0f2h,0abh,0dah,040h	; 8444
	defb 002h,044h,009h,09bh,0ceh,040h	; 844a
	defb 004h,0beh,0a5h,073h,0c6h,060h	; 8450
	defb 005h,01fh,0d6h,057h,0cbh,020h	; 8456
	defb 004h,06fh,0eah,0cbh,0d1h,0a0h	; 845c
	defb 004h,04fh,0fdh,084h,009h,090h	; 8462
	defb 004h,044h,0eeh,0fbh,0c5h,090h	; 8468
	defb 002h,033h,0eeh,08bh,0cbh,090h	; 846e
	defb 002h,02ah,0deh,08bh,0d2h,020h	; 8474
	defb 002h,014h,078h,0ddh,0a6h,020h	; 847a
	defb 001h,08eh,027h,077h,03ch,0c0h	; 8480
	defb 000h,061h,0c2h,023h,0c3h,000h	; 8486
	defb 000h,018h,03fh,0ffh,00ch,000h	; 848c
	defb 000h,007h,000h,000h,070h,000h	; 8492
	defb 000h,000h,0ffh,0ffh,080h,000h	; 8498
	defb 000h,000h,000h,000h,000h,000h	; 849e
	defb 000h,000h,02ah,0aah,000h,000h	; 84a4
	defb 000h,000h,055h,055h,000h,000h	; 84aa
	defb 000h,000h,0aah,0aah,080h,000h	; 84b0
	defb 000h,001h,055h,055h,040h,000h	; 84b6
	defb 000h,002h,0aah,0aah,080h,000h	; 84bc
	defb 000h,001h,055h,055h,040h,000h	; 84c2
	defb 000h,000h,0aah,0aah,080h,000h	; 84c8
	defb 000h,000h,000h,000h,000h,000h	; 84ce
	defb 000h,000h,000h,000h,000h,000h	; 84d4
	defb 000h,000h,000h,000h,000h,000h	; 84da
	defb 000h,000h,000h,000h,000h,000h	; 84e0
	defb 000h,000h,000h,000h,000h,000h	; 84e6
	defb 000h,000h,000h,000h,000h,000h	; 84ec
	defb 000h,000h,000h,000h,000h,000h	; 84f2
	defb 000h,000h,000h,000h,000h,000h	; 84f8
	defb 000h,000h,000h,000h,000h,000h	; 84fe
	defb 000h,000h,000h,000h,000h,000h	; 8504
	defb 000h,000h,000h,000h,000h,000h	; 850a
	defb 000h,000h,000h,000h,000h,000h	; 8510
	defb 000h,000h,000h,000h,000h,000h	; 8516
	defb 000h,000h,000h,000h,000h,000h	; 851c
	defb 000h,000h,000h,000h,000h,000h	; 8522
	defb 000h,000h,000h,000h,000h,000h	; 8528
	defb 000h,000h,000h,000h,000h,000h	; 852e
	defb 000h,000h,000h,000h,000h,000h	; 8534
	defb 000h,000h,000h,000h,000h,000h	; 853a
	defb 000h,000h,000h,000h,000h,000h	; 8540
	defb 000h,000h,000h,000h,000h,000h	; 8546
	defb 000h,000h,000h,000h,000h,000h	; 854c
	defb 000h,000h,000h,000h,000h,000h	; 8552
	defb 000h,000h,000h,000h,000h,000h	; 8558
	defb 000h,000h,000h,000h,000h,000h	; 855e
	defb 000h,000h,000h,000h,000h,000h	; 8564
	defb 000h,000h,000h,000h,000h,000h	; 856a
	defb 000h,000h,000h,000h,000h,000h	; 8570
	defb 000h,000h,000h,000h,000h,000h	; 8576
	defb 000h,000h,000h,000h,000h,000h	; 857c
	defb 000h,000h,000h,000h,000h,000h	; 8582
	defb 000h,000h,000h,000h,000h,000h	; 8588
	defb 000h,000h,000h,000h,000h,000h	; 858e
	defb 000h,000h,000h,000h,000h,000h	; 8594
	defb 000h,000h,000h,000h,000h,000h	; 859a
	defb 000h,000h,000h,000h,000h,000h	; 85a0
	defb 000h,000h,000h,000h,000h,000h	; 85a6
	defb 000h,000h,000h,000h,000h,000h	; 85ac
	defb 000h,000h,000h,000h,000h,000h	; 85b2
	defb 000h,000h,000h,000h,000h,000h	; 85b8
	defb 000h,000h,000h,000h,000h,000h	; 85be
	defb 000h,000h,000h,000h,000h,000h	; 85c4
	defb 000h,000h,000h,000h,000h,000h	; 85ca
	defb 000h,000h,000h,000h,000h,000h	; 85d0
	defb 000h,000h,000h,000h,000h,000h	; 85d6
	defb 000h,000h,000h,000h,000h,000h	; 85dc
	defb 000h,000h,000h,000h,000h,000h	; 85e2
	defb 000h,000h,000h,000h,000h,000h	; 85e8
	defb 000h,000h,000h,000h,000h,000h	; 85ee
	defb 000h,000h,000h,000h,000h,000h	; 85f4
	defb 000h,000h,000h,000h,000h,000h	; 85fa
	defb 000h,000h,000h,000h,000h,000h	; 8600
	defb 000h,000h,000h,000h,000h,000h	; 8606
	defb 000h,000h,000h,000h,000h,000h	; 860c
	defb 000h,000h,000h,000h,000h,000h	; 8612
	defb 000h,000h,000h,000h,000h,000h	; 8618
	defb 000h,000h,000h,000h,000h,000h	; 861e
	defb 000h,000h,000h,000h,000h,000h	; 8624
	defb 000h,000h,000h,000h,000h,000h	; 862a
	defb 000h,000h,000h,000h,000h,000h	; 8630
	defb 000h,000h,000h,000h,000h,000h	; 8636
	defb 000h,000h,000h,000h,000h,000h	; 863c
	defb 000h,000h,030h,038h,000h,000h	; 8642
	defb 000h,000h,04ch,044h,000h,000h	; 8648
	defb 000h,000h,042h,084h,000h,000h	; 864e
	defb 000h,000h,021h,008h,000h,000h	; 8654
	defb 000h,000h,039h,008h,0e0h,000h	; 865a
	defb 000h,000h,0c6h,093h,010h,000h	; 8660
	defb 000h,001h,001h,094h,008h,000h	; 8666
	defb 000h,001h,041h,010h,0c8h,000h	; 866c
	defb 000h,000h,09fh,0f9h,030h,000h	; 8672
	defb 000h,000h,0e0h,007h,000h,000h	; 8678
	defb 000h,003h,000h,000h,0c0h,000h	; 867e
	defb 000h,005h,08fh,0f8h,000h,000h	; 8684
	defb 000h,019h,0b1h,00fh,07ch,000h	; 868a
	defb 000h,023h,0a3h,018h,0feh,000h	; 8690
	defb 000h,0dbh,094h,0a5h,0f1h,000h	; 8696
	defb 001h,023h,08dh,047h,0e9h,000h	; 869c
	defb 002h,043h,09ah,0dfh,0ech,080h	; 86a2
	defb 002h,063h,098h,0d3h,094h,080h	; 86a8
	defb 002h,057h,0a5h,039h,08ah,040h	; 86ae
	defb 002h,048h,00ah,0bch,05ah,040h	; 86b4
	defb 002h,04bh,091h,078h,026h,040h	; 86ba
	defb 002h,033h,0aah,042h,01eh,040h	; 86c0
	defb 002h,013h,087h,0ffh,0e0h,080h	; 86c6
	defb 005h,01fh,0fch,000h,00dh,040h	; 86cc
	defb 002h,0ffh,0ffh,0ffh,0feh,080h	; 86d2
	defb 005h,055h,055h,055h,055h,000h	; 86d8
	defb 002h,0aah,0aah,0aah,0aah,000h	; 86de
	defb 000h,000h,000h,000h,000h,000h	; 86e4
	defb 000h,000h,000h,000h,000h,000h	; 86ea
	defb 000h,000h,000h,000h,000h,000h	; 86f0
	defb 000h,000h,000h,000h,000h,000h	; 86f6
	defb 000h,000h,000h,000h,000h,000h	; 86fc
	defb 000h,000h,000h,000h,000h,000h	; 8702
	defb 000h,000h,002h,000h,000h,000h	; 8708
	defb 000h,000h,00fh,080h,000h,000h	; 870e
	defb 000h,000h,01fh,0c0h,000h,000h	; 8714
	defb 000h,001h,090h,046h,000h,000h	; 871a
	defb 000h,003h,0ffh,0feh,000h,000h	; 8720
	defb 000h,00fh,0ffh,0ffh,000h,000h	; 8726
	defb 000h,00fh,0ffh,0ffh,000h,000h	; 872c
	defb 000h,00fh,0ffh,0ffh,080h,000h	; 8732
	defb 000h,01fh,0c7h,03fh,080h,000h	; 8738
	defb 000h,01fh,0d0h,0bfh,080h,000h	; 873e
	defb 000h,01fh,0c9h,03fh,080h,000h	; 8744
	defb 000h,00fh,0d6h,0bfh,000h,000h	; 874a
	defb 000h,003h,0c6h,03eh,000h,000h	; 8750
	defb 000h,000h,040h,038h,000h,000h	; 8756
	defb 000h,000h,07fh,0f0h,000h,000h	; 875c
	defb 000h,000h,0f9h,0f8h,000h,000h	; 8762
	defb 000h,000h,040h,020h,000h,000h	; 8768
	defb 000h,07fh,0cfh,03fh,000h,000h	; 876e
	defb 001h,0fch,0c0h,031h,080h,000h	; 8774
	defb 007h,0fbh,0e0h,05eh,0c0h,000h	; 877a
	defb 00fh,0f7h,0b0h,09eh,0e0h,000h	; 8780
	defb 01fh,0f7h,0ddh,09dh,0e0h,000h	; 8786
	defb 03fh,0f1h,0aah,01bh,0f0h,000h	; 878c
	defb 03fh,0fbh,0d6h,01bh,0f0h,000h	; 8792
	defb 03fh,087h,0aah,01fh,0f8h,000h	; 8798
	defb 07fh,00fh,0d6h,01fh,0f8h,000h	; 879e
	defb 07eh,00fh,0aah,01fh,0f8h,000h	; 87a4
	defb 07ch,00fh,0d6h,01fh,0f8h,000h	; 87aa
	defb 07ch,00fh,0a8h,027h,078h,000h	; 87b0
	defb 0fch,00fh,0d6h,05bh,078h,000h	; 87b6
	defb 0fch,00fh,0a9h,042h,0f8h,000h	; 87bc
	defb 0f8h,00fh,0d6h,042h,0f8h,000h	; 87c2
	defb 0f8h,00fh,0aah,03dh,0f8h,000h	; 87c8
	defb 0f8h,00fh,0d6h,041h,0f8h,000h	; 87ce
	defb 0f8h,00fh,0aah,07dh,0f8h,000h	; 87d4
	defb 030h,00fh,0d6h,043h,0f8h,000h	; 87da
	defb 038h,00fh,0aah,03eh,0f0h,000h	; 87e0
	defb 0feh,013h,07fh,0bfh,030h,000h	; 87e6
	defb 079h,01fh,0ffh,0ffh,080h,000h	; 87ec
	defb 064h,09fh,0ffh,0ffh,0c0h,000h	; 87f2
	defb 052h,01fh,0ffh,0ffh,0c0h,000h	; 87f8
	defb 048h,007h,0fdh,0ffh,0c0h,000h	; 87fe
	defb 040h,00fh,0fdh,0feh,0c0h,000h	; 8804
	defb 000h,00fh,0fdh,0feh,080h,000h	; 880a
	defb 000h,007h,0fbh,03eh,000h,000h	; 8810
	defb 000h,007h,0eeh,0feh,080h,000h	; 8816
	defb 000h,007h,0f0h,07eh,080h,000h	; 881c
	defb 000h,007h,0f0h,07eh,080h,000h	; 8822
	defb 000h,007h,0e0h,03eh,000h,000h	; 8828
	defb 000h,007h,0e0h,03eh,080h,000h	; 882e
	defb 000h,007h,0e0h,03eh,000h,000h	; 8834
	defb 000h,007h,0e0h,01fh,000h,000h	; 883a
	defb 000h,00fh,0c0h,01fh,000h,000h	; 8840
	defb 000h,00fh,0c0h,01fh,000h,000h	; 8846
	defb 000h,00fh,0c0h,01fh,000h,000h	; 884c
	defb 000h,00fh,0c0h,00fh,080h,000h	; 8852
	defb 000h,00fh,0c0h,00fh,080h,000h	; 8858
	defb 000h,00fh,0c0h,00fh,080h,000h	; 885e
	defb 000h,00fh,080h,00fh,080h,000h	; 8864
	defb 000h,007h,080h,00fh,0c0h,000h	; 886a
	defb 000h,01fh,0c0h,01fh,0c0h,000h	; 8870
	defb 000h,01eh,040h,01dh,080h,000h	; 8876
	defb 000h,00fh,040h,01dh,080h,000h	; 887c
	defb 000h,00fh,040h,01dh,080h,000h	; 8882
	defb 000h,00fh,040h,01dh,080h,000h	; 8888
	defb 000h,00fh,040h,01dh,080h,000h	; 888e
	defb 000h,00fh,040h,01dh,080h,000h	; 8894
	defb 000h,00fh,040h,01dh,080h,000h	; 889a
	defb 000h,00fh,040h,01dh,080h,000h	; 88a0
	defb 000h,00fh,040h,01dh,080h,000h	; 88a6
	defb 000h,00fh,040h,01dh,080h,000h	; 88ac
	defb 000h,00fh,075h,05dh,080h,000h	; 88b2
	defb 000h,00fh,06ah,0bdh,080h,000h	; 88b8
	defb 000h,07fh,075h,07dh,0c0h,000h	; 88be
	defb 001h,0ffh,06ah,0bch,030h,000h	; 88c4
	defb 003h,0ffh,0d5h,05eh,008h,000h	; 88ca
	defb 007h,0fah,0aah,0a9h,004h,000h	; 88d0
	defb 007h,0d5h,055h,055h,0fch,000h	; 88d6
	defb 00ah,0aah,0aah,0aah,0a8h,000h	; 88dc
	defb 005h,055h,055h,055h,050h,000h	; 88e2
	defb 000h,02ah,0aah,0aah,000h,000h	; 88e8
	defb 000h,005h,055h,050h,000h,000h	; 88ee
	defb 000h,000h,000h,000h,000h,000h	; 88f4
	defb 000h,000h,000h,000h,000h,000h	; 88fa
	defb 000h,000h,000h,000h,000h,000h	; 8900
	defb 000h,000h,002h,000h,000h,000h	; 8906
	defb 000h,000h,00fh,080h,000h,000h	; 890c
	defb 000h,000h,01fh,0c0h,000h,000h	; 8912
	defb 000h,001h,090h,046h,000h,000h	; 8918
	defb 000h,003h,0ffh,0ffh,000h,000h	; 891e
	defb 000h,00fh,0ffh,0ffh,000h,000h	; 8924
	defb 000h,00fh,0ffh,0ffh,080h,000h	; 892a
	defb 000h,00fh,0ffh,0ffh,080h,000h	; 8930
	defb 000h,01fh,0c7h,03fh,0c0h,000h	; 8936
	defb 000h,01fh,0d0h,0bfh,0c0h,000h	; 893c
	defb 000h,01fh,0c9h,03fh,0c0h,000h	; 8942
	defb 000h,00fh,0d6h,0bfh,080h,000h	; 8948
	defb 000h,003h,0c6h,03eh,000h,000h	; 894e
	defb 000h,000h,040h,038h,000h,000h	; 8954
	defb 000h,000h,07fh,0f0h,000h,000h	; 895a
	defb 000h,000h,0f9h,0f8h,000h,000h	; 8960
	defb 000h,000h,040h,020h,000h,000h	; 8966
	defb 000h,007h,0cfh,038h,000h,000h	; 896c
	defb 000h,01ch,040h,03fh,000h,000h	; 8972
	defb 000h,03bh,0e0h,051h,0c0h,000h	; 8978
	defb 000h,0f7h,0f0h,09eh,0f0h,000h	; 897e
	defb 001h,0f7h,0d5h,09eh,0f8h,000h	; 8984
	defb 007h,0f3h,0ebh,01dh,0feh,000h	; 898a
	defb 00fh,0fbh,0d6h,01bh,0ffh,000h	; 8990
	defb 01fh,0f7h,0ebh,01bh,0ffh,080h	; 8996
	defb 01fh,0cfh,0d6h,01fh,0bfh,080h	; 899c
	defb 03fh,08fh,0eah,01fh,09fh,0c0h	; 89a2
	defb 03fh,00fh,0d6h,01fh,08fh,0c0h	; 89a8
	defb 03fh,00fh,0ebh,01fh,08fh,0c0h	; 89ae
	defb 03fh,00fh,0d4h,01fh,08fh,0c0h	; 89b4
	defb 03fh,00fh,0ebh,01fh,087h,0e0h	; 89ba
	defb 03eh,00fh,0d4h,01fh,087h,0e0h	; 89c0
	defb 03eh,00fh,0eah,01fh,087h,0e0h	; 89c6
	defb 03eh,00fh,0d5h,01fh,087h,0e0h	; 89cc
	defb 03eh,00fh,0eah,01fh,007h,0e0h	; 89d2
	defb 03eh,00fh,0d6h,01fh,003h,0e0h	; 89d8
	defb 03eh,00fh,0eah,01fh,001h,080h	; 89de
	defb 018h,00fh,0d6h,01bh,00fh,0c0h	; 89e4
	defb 03eh,00fh,0eah,01bh,001h,0f0h	; 89ea
	defb 039h,08fh,0d4h,01fh,039h,048h	; 89f0
	defb 074h,011h,07fh,0b9h,07ch,0a4h	; 89f6
	defb 02ah,01fh,0ffh,0feh,07ch,0a0h	; 89fc
	defb 029h,01fh,0ffh,0ffh,0bch,090h	; 8a02
	defb 024h,01fh,0ffh,0ffh,0c4h,000h	; 8a08
	defb 020h,007h,0fdh,0ffh,0c0h,000h	; 8a0e
	defb 000h,00fh,0fdh,0feh,0c0h,000h	; 8a14
	defb 000h,00fh,0fdh,0feh,0c0h,000h	; 8a1a
	defb 000h,007h,0fbh,0feh,000h,000h	; 8a20
	defb 000h,007h,0eeh,0feh,080h,000h	; 8a26
	defb 000h,007h,0f0h,07eh,080h,000h	; 8a2c
	defb 000h,007h,0f0h,07eh,080h,000h	; 8a32
	defb 000h,007h,0e0h,03eh,000h,000h	; 8a38
	defb 000h,007h,0e0h,03eh,080h,000h	; 8a3e
	defb 000h,007h,0e0h,03eh,000h,000h	; 8a44
	defb 000h,007h,0e0h,01fh,000h,000h	; 8a4a
	defb 000h,00fh,0c0h,01fh,000h,000h	; 8a50
	defb 000h,00fh,0c0h,01fh,000h,000h	; 8a56
	defb 000h,00fh,0c0h,01fh,000h,000h	; 8a5c
	defb 000h,00fh,0c0h,00fh,080h,000h	; 8a62
	defb 000h,00fh,0c0h,00fh,080h,000h	; 8a68
	defb 000h,00fh,0c0h,00fh,080h,000h	; 8a6e
	defb 000h,00fh,080h,00fh,080h,000h	; 8a74
	defb 000h,007h,080h,00fh,0c0h,000h	; 8a7a
	defb 000h,01fh,0c0h,01fh,0c0h,000h	; 8a80
	defb 000h,01eh,040h,01dh,080h,000h	; 8a86
	defb 000h,00fh,040h,01dh,080h,000h	; 8a8c
	defb 000h,00fh,040h,01dh,080h,000h	; 8a92
	defb 000h,00fh,040h,01dh,080h,000h	; 8a98
	defb 000h,00fh,040h,01dh,080h,000h	; 8a9e
	defb 000h,00fh,040h,01dh,080h,000h	; 8aa4
	defb 000h,00fh,040h,01dh,080h,000h	; 8aaa
	defb 000h,00fh,040h,01dh,080h,000h	; 8ab0
	defb 000h,00fh,040h,01dh,080h,000h	; 8ab6
	defb 000h,00fh,04ah,09dh,080h,000h	; 8abc
	defb 000h,00fh,075h,05dh,080h,000h	; 8ac2
	defb 000h,00fh,06ah,0bdh,080h,000h	; 8ac8
	defb 000h,07fh,075h,07dh,0c0h,000h	; 8ace
	defb 001h,0ffh,06ah,0bch,030h,000h	; 8ad4
	defb 003h,0ffh,0d5h,05eh,008h,000h	; 8ada
	defb 007h,0fah,0aah,0a9h,004h,000h	; 8ae0
	defb 007h,0d5h,055h,055h,0fch,000h	; 8ae6
	defb 00ah,0aah,0aah,0aah,0a8h,000h	; 8aec
	defb 015h,055h,055h,055h,050h,000h	; 8af2
	defb 000h,02ah,0aah,0aah,000h,000h	; 8af8
	defb 000h,005h,055h,050h,000h,000h	; 8afe
	defb 000h,000h,000h,000h,000h,000h	; 8b04
	defb 000h,000h,000h,000h,000h,000h	; 8b0a
	defb 000h,000h,000h,000h,000h,000h	; 8b10
	defb 000h,000h,000h,000h,000h,000h	; 8b16
	defb 000h,000h,000h,000h,000h,000h	; 8b1c
	defb 000h,000h,000h,000h,000h,000h	; 8b22
	defb 000h,000h,000h,000h,000h,000h	; 8b28
	defb 000h,000h,000h,000h,000h,000h	; 8b2e
	defb 000h,000h,000h,000h,000h,000h	; 8b34
	defb 000h,000h,000h,000h,000h,000h	; 8b3a
	defb 000h,000h,000h,000h,000h,000h	; 8b40
	defb 000h,000h,000h,000h,000h,000h	; 8b46
	defb 000h,000h,000h,000h,000h,000h	; 8b4c
	defb 000h,000h,000h,000h,000h,000h	; 8b52
	defb 000h,000h,000h,000h,000h,000h	; 8b58
	defb 000h,000h,000h,000h,000h,000h	; 8b5e
	defb 000h,000h,000h,000h,000h,000h	; 8b64
	defb 000h,000h,000h,000h,000h,000h	; 8b6a
	defb 000h,000h,000h,000h,000h,000h	; 8b70
	defb 000h,000h,000h,000h,000h,000h	; 8b76
	defb 000h,000h,000h,000h,000h,000h	; 8b7c
	defb 000h,000h,000h,000h,000h,000h	; 8b82
	defb 000h,000h,000h,000h,000h,000h	; 8b88
	defb 000h,000h,000h,000h,000h,000h	; 8b8e
	defb 000h,000h,000h,000h,000h,000h	; 8b94
	defb 000h,000h,000h,000h,000h,000h	; 8b9a
	defb 000h,000h,000h,000h,000h,000h	; 8ba0
	defb 000h,000h,000h,000h,000h,000h	; 8ba6
	defb 000h,000h,000h,000h,000h,000h	; 8bac
	defb 000h,000h,010h,000h,000h,000h	; 8bb2
	defb 000h,000h,00ch,000h,038h,000h	; 8bb8
	defb 000h,000h,002h,000h,048h,000h	; 8bbe
	defb 000h,000h,000h,000h,000h,000h	; 8bc4
	defb 000h,000h,000h,000h,000h,000h	; 8bca
	defb 000h,000h,0e0h,07fh,000h,000h	; 8bd0
	defb 000h,001h,031h,0ffh,0c0h,000h	; 8bd6
	defb 000h,001h,0c1h,0ffh,0e0h,000h	; 8bdc
	defb 000h,000h,003h,0ffh,0e0h,000h	; 8be2
	defb 000h,000h,003h,0ffh,0e0h,000h	; 8be8
	defb 000h,000h,07fh,0bfh,0fch,000h	; 8bee
	defb 000h,001h,0fbh,0dfh,0ffh,000h	; 8bf4
	defb 000h,003h,0ffh,0e1h,0ffh,0c0h	; 8bfa
	defb 000h,007h,0fbh,0ffh,0ffh,0e0h	; 8c00
	defb 000h,00fh,0edh,0ffh,0ffh,0f8h	; 8c06
	defb 000h,01fh,0cdh,0ffh,0dfh,0fch	; 8c0c
	defb 000h,03fh,08bh,0eeh,0bfh,0feh	; 8c12
	defb 000h,07fh,00fh,0a0h,0bch,0feh	; 8c18
	defb 000h,07eh,00fh,0dfh,03ch,07ch	; 8c1e
	defb 000h,0fch,00fh,0abh,03ch,019h	; 8c24
	defb 000h,0fch,00fh,0d6h,03ch,001h	; 8c2a
	defb 000h,0fch,00fh,0aah,03ch,009h	; 8c30
	defb 001h,0f8h,00fh,0d6h,03ch,0c5h	; 8c36
	defb 001h,0f8h,00fh,0aah,03ch,035h	; 8c3c
	defb 01ch,058h,00fh,0d6h,03ch,00bh	; 8c42
	defb 003h,048h,00fh,0aah,03ch,077h	; 8c48
	defb 07dh,056h,007h,0d6h,03ch,00dh	; 8c4e
	defb 002h,0b8h,007h,0ach,03ch,000h	; 8c54
	defb 001h,0f8h,007h,0d4h,03ch,000h	; 8c5a
	defb 000h,0b0h,06fh,0ech,07ch,000h	; 8c60
	defb 000h,000h,0ffh,0ffh,0fch,000h	; 8c66
	defb 000h,001h,0ffh,0b1h,0feh,000h	; 8c6c
	defb 000h,01bh,0f7h,0ffh,0ffh,080h	; 8c72
	defb 000h,03bh,0b0h,07fh,0ffh,0ceh	; 8c78
	defb 007h,0ffh,0ffh,0ffh,0ffh,0f1h	; 8c7e
	defb 008h,019h,0ffh,0ffh,0ffh,0e1h	; 8c84
	defb 008h,009h,0ffh,080h,07fh,0c1h	; 8c8a
	defb 008h,007h,0ffh,0f1h,0ffh,083h	; 8c90
	defb 006h,003h,0ffh,0e0h,0ffh,0c4h	; 8c96
	defb 001h,086h,0fbh,080h,03fh,068h	; 8c9c
	defb 000h,06dh,038h,000h,00ch,0b0h	; 8ca2
	defb 000h,002h,010h,000h,008h,040h	; 8ca8
	defb 000h,001h,020h,000h,008h,080h	; 8cae
	defb 000h,000h,0c0h,000h,005h,000h	; 8cb4
	defb 000h,000h,000h,000h,002h,000h	; 8cba
	defb 000h,000h,000h,000h,000h,000h	; 8cc0
	defb 000h,000h,000h,000h,000h,000h	; 8cc6
	defb 000h,000h,000h,000h,000h,000h	; 8ccc
	defb 000h,000h,015h,050h,000h,000h	; 8cd2
	defb 000h,000h,0aah,0aah,000h,000h	; 8cd8
	defb 000h,001h,055h,055h,040h,000h	; 8cde
	defb 000h,002h,0aah,0aah,0a0h,000h	; 8ce4
	defb 000h,005h,055h,055h,050h,000h	; 8cea
	defb 000h,002h,0aah,0aah,0a0h,000h	; 8cf0
	defb 000h,001h,055h,055h,040h,000h	; 8cf6
	defb 000h,000h,0aah,0aah,000h,000h	; 8cfc
	defb 000h,000h,000h,000h,000h,000h	; 8d02
	defb 000h,000h,000h,000h,000h,000h	; 8d08
	defb 000h,000h,000h,000h,000h,000h	; 8d0e
	defb 000h,000h,000h,000h,000h,000h	; 8d14
	defb 000h,000h,000h,000h,000h,000h	; 8d1a
	defb 000h,000h,000h,000h,000h,000h	; 8d20
	defb 000h,000h,002h,000h,000h,000h	; 8d26
	defb 000h,000h,00fh,080h,000h,000h	; 8d2c
	defb 000h,000h,01fh,0c0h,000h,000h	; 8d32
	defb 000h,001h,090h,046h,000h,000h	; 8d38
	defb 000h,003h,0ffh,0ffh,000h,000h	; 8d3e
	defb 000h,00fh,0ffh,0ffh,000h,000h	; 8d44
	defb 000h,00fh,0ffh,0ffh,080h,000h	; 8d4a
	defb 000h,00fh,0ffh,0ffh,080h,000h	; 8d50
	defb 000h,01fh,080h,01fh,0c0h,000h	; 8d56
	defb 000h,01fh,010h,08fh,0c0h,000h	; 8d5c
	defb 000h,01fh,009h,00fh,0c0h,000h	; 8d62
	defb 000h,00fh,016h,08fh,080h,000h	; 8d68
	defb 000h,003h,086h,01eh,000h,000h	; 8d6e
	defb 000h,000h,0c0h,028h,000h,000h	; 8d74
	defb 000h,000h,0a0h,070h,000h,000h	; 8d7a
	defb 000h,000h,0dfh,0d0h,000h,000h	; 8d80
	defb 000h,000h,0aah,0b0h,000h,000h	; 8d86
	defb 000h,007h,0d5h,058h,000h,000h	; 8d8c
	defb 000h,01fh,0eah,0bfh,000h,000h	; 8d92
	defb 000h,03fh,0f5h,07fh,0c0h,000h	; 8d98
	defb 000h,0ffh,0eah,0ffh,0f0h,000h	; 8d9e
	defb 001h,0fbh,0fdh,0ffh,0f8h,000h	; 8da4
	defb 007h,0fbh,0ffh,0ffh,0feh,000h	; 8daa
	defb 00fh,0f7h,0fdh,0ffh,0ffh,000h	; 8db0
	defb 01fh,0edh,0ffh,0ffh,0ffh,080h	; 8db6
	defb 01fh,0c3h,0fdh,0ffh,0bfh,080h	; 8dbc
	defb 03fh,09fh,0fdh,0c3h,09fh,0c0h	; 8dc2
	defb 03fh,01fh,0fdh,0ffh,08fh,0c0h	; 8dc8
	defb 03fh,01fh,0fdh,0ffh,08fh,0c0h	; 8dce
	defb 03fh,01fh,0ffh,0ffh,08fh,0c0h	; 8dd4
	defb 03fh,01fh,0ffh,0ffh,087h,0e0h	; 8dda
	defb 03eh,01fh,0fdh,0ffh,087h,0e0h	; 8de0
	defb 03eh,00fh,0fdh,0ffh,087h,0e0h	; 8de6
	defb 03eh,007h,0fdh,0ffh,087h,0e0h	; 8dec
	defb 03eh,00fh,0feh,0ffh,007h,0e0h	; 8df2
	defb 03eh,00fh,0fdh,0feh,003h,0e0h	; 8df8
	defb 03eh,00fh,0ffh,0feh,001h,080h	; 8dfe
	defb 018h,00fh,0ffh,0feh,00fh,0c0h	; 8e04
	defb 03eh,007h,0fdh,0feh,001h,0f0h	; 8e0a
	defb 039h,08fh,0ffh,0feh,039h,048h	; 8e10
	defb 074h,011h,044h,039h,07ch,0a4h	; 8e16
	defb 02ah,01fh,0ffh,0feh,07ch,0a0h	; 8e1c
	defb 029h,01fh,092h,07eh,0bch,090h	; 8e22
	defb 024h,019h,07fh,09eh,0c4h,000h	; 8e28
	defb 020h,007h,0ffh,0e0h,0c0h,000h	; 8e2e
	defb 000h,00fh,0fdh,0feh,0c0h,000h	; 8e34
	defb 000h,00fh,0fdh,0feh,0c0h,000h	; 8e3a
	defb 000h,007h,0f1h,07eh,000h,000h	; 8e40
	defb 000h,007h,0cch,09eh,080h,000h	; 8e46
	defb 000h,007h,0f0h,066h,080h,000h	; 8e4c
	defb 000h,007h,0f0h,07eh,080h,000h	; 8e52
	defb 000h,007h,0e0h,03eh,000h,000h	; 8e58
	defb 000h,007h,0e0h,03eh,080h,000h	; 8e5e
	defb 000h,007h,0e0h,03eh,000h,000h	; 8e64
	defb 000h,007h,0e0h,01fh,000h,000h	; 8e6a
	defb 000h,00fh,0c0h,01fh,000h,000h	; 8e70
	defb 000h,00fh,0c0h,01fh,000h,000h	; 8e76
	defb 000h,00fh,0c0h,01fh,000h,000h	; 8e7c
	defb 000h,00fh,0c0h,00fh,080h,000h	; 8e82
	defb 000h,00fh,0c0h,00fh,080h,000h	; 8e88
	defb 000h,00fh,0c0h,00fh,080h,000h	; 8e8e
	defb 000h,00fh,080h,01dh,080h,000h	; 8e94
	defb 000h,006h,080h,00ah,040h,000h	; 8e9a
	defb 000h,01fh,0c0h,01fh,0c0h,000h	; 8ea0
	defb 000h,01fh,0c0h,01bh,080h,000h	; 8ea6
	defb 000h,00eh,040h,00bh,080h,000h	; 8eac
	defb 000h,006h,040h,01bh,080h,000h	; 8eb2
	defb 000h,006h,040h,00bh,080h,000h	; 8eb8
	defb 000h,006h,040h,00bh,080h,000h	; 8ebe
	defb 000h,006h,0c0h,00bh,080h,000h	; 8ec4
	defb 000h,006h,0c0h,00bh,080h,000h	; 8eca
	defb 000h,006h,0c0h,00bh,080h,000h	; 8ed0
	defb 000h,006h,0c0h,00bh,080h,000h	; 8ed6
	defb 000h,006h,0cah,0abh,080h,000h	; 8edc
	defb 000h,006h,0f5h,05bh,080h,000h	; 8ee2
	defb 000h,00eh,0eah,0bbh,080h,000h	; 8ee8
	defb 000h,03eh,0f5h,05bh,0c0h,000h	; 8eee
	defb 001h,0feh,0fah,0bbh,0e0h,000h	; 8ef4
	defb 007h,0ffh,0f5h,05fh,0f8h,000h	; 8efa
	defb 007h,0feh,06ah,0a9h,0feh,000h	; 8f00
	defb 007h,0d5h,055h,055h,07eh,000h	; 8f06
	defb 00ah,0aah,0aah,0aah,0aah,000h	; 8f0c
	defb 015h,055h,055h,055h,050h,000h	; 8f12
	defb 000h,02ah,0aah,0aah,000h,000h	; 8f18
	defb 000h,005h,055h,050h,000h,000h	; 8f1e
	defb 000h,000h,000h,000h,000h,000h	; 8f24
	defb 000h,000h,000h,000h,000h,000h	; 8f2a
	defb 000h,000h,000h,000h,000h,000h	; 8f30
	defb 000h,000h,000h,000h,000h,000h	; 8f36
	defb 000h,000h,000h,000h,000h,000h	; 8f3c
	defb 000h,000h,000h,000h,000h,000h	; 8f42
	defb 000h,000h,002h,000h,000h,000h	; 8f48
	defb 000h,000h,00fh,080h,000h,000h	; 8f4e
	defb 000h,000h,01fh,0c0h,000h,000h	; 8f54
	defb 000h,001h,090h,046h,000h,000h	; 8f5a
	defb 000h,003h,0ffh,0ffh,000h,000h	; 8f60
	defb 000h,00fh,0ffh,0ffh,080h,000h	; 8f66
	defb 000h,00fh,0ffh,0ffh,0c0h,000h	; 8f6c
	defb 000h,00fh,0ffh,0ffh,0c0h,000h	; 8f72
	defb 000h,01fh,080h,01fh,0c0h,000h	; 8f78
	defb 000h,01fh,010h,08fh,0c0h,000h	; 8f7e
	defb 000h,01fh,009h,00fh,080h,000h	; 8f84
	defb 000h,00fh,016h,08fh,000h,000h	; 8f8a
	defb 000h,003h,086h,01eh,000h,000h	; 8f90
	defb 000h,000h,0c0h,028h,000h,000h	; 8f96
	defb 000h,000h,0bfh,0f0h,000h,000h	; 8f9c
	defb 000h,03fh,0d5h,05ch,000h,000h	; 8fa2
	defb 001h,0ffh,0aah,0bfh,080h,000h	; 8fa8
	defb 007h,0ffh,0d5h,05fh,0e0h,000h	; 8fae
	defb 00fh,0ffh,0eah,0bfh,0f8h,000h	; 8fb4
	defb 01fh,0ffh,0f5h,07fh,0f8h,000h	; 8fba
	defb 01fh,0f7h,0ffh,0ffh,0feh,000h	; 8fc0
	defb 01fh,0adh,0ffh,0ffh,0feh,000h	; 8fc6
	defb 01fh,003h,0fdh,0ffh,07eh,000h	; 8fcc
	defb 03fh,01fh,0fdh,0c3h,07eh,000h	; 8fd2
	defb 03fh,01fh,0fdh,0ffh,07eh,000h	; 8fd8
	defb 03eh,01fh,0fdh,0ffh,07eh,000h	; 8fde
	defb 03eh,01fh,0ffh,0ffh,07eh,000h	; 8fe4
	defb 03eh,01fh,0ffh,0ffh,07eh,000h	; 8fea
	defb 03eh,01fh,0fdh,0ffh,0beh,000h	; 8ff0
	defb 03eh,00fh,0fdh,0ffh,0bch,000h	; 8ff6
	defb 01eh,007h,0fdh,0ffh,01ch,000h	; 8ffc
	defb 00ch,00fh,0feh,0feh,0ach,000h	; 9002
	defb 00ch,00fh,0fdh,0feh,044h,000h	; 9008
	defb 01eh,00fh,0ffh,0feh,004h,000h	; 900e
	defb 03fh,00fh,0ffh,0ffh,00ch,000h	; 9014
	defb 05ah,087h,0fdh,0feh,09ch,000h	; 901a
	defb 01ah,04fh,0ffh,0feh,0fch,000h	; 9020
	defb 02ah,011h,044h,039h,08ch,000h	; 9026
	defb 029h,01fh,0ffh,0feh,0f8h,000h	; 902c
	defb 028h,01fh,092h,07eh,078h,000h	; 9032
	defb 008h,019h,07fh,09eh,0e0h,000h	; 9038
	defb 000h,007h,0ffh,0e0h,0c0h,000h	; 903e
	defb 000h,00fh,0fdh,0feh,0c0h,000h	; 9044
	defb 000h,00fh,0fdh,0feh,000h,000h	; 904a
	defb 000h,007h,0f1h,07eh,0c0h,000h	; 9050
	defb 000h,007h,0cch,09eh,0c0h,000h	; 9056
	defb 000h,007h,0f0h,066h,0c0h,000h	; 905c
	defb 000h,007h,0f0h,07eh,0c0h,000h	; 9062
	defb 000h,007h,0e0h,03eh,000h,000h	; 9068
	defb 000h,007h,0e0h,03eh,000h,000h	; 906e
	defb 000h,007h,0e0h,03eh,000h,000h	; 9074
	defb 000h,007h,0e0h,01fh,000h,000h	; 907a
	defb 000h,00fh,0c0h,01fh,000h,000h	; 9080
	defb 000h,00fh,0c0h,01fh,000h,000h	; 9086
	defb 000h,00fh,0c0h,01fh,000h,000h	; 908c
	defb 000h,00fh,0c0h,00fh,080h,000h	; 9092
	defb 000h,00fh,0c0h,00fh,080h,000h	; 9098
	defb 000h,00fh,0c0h,00fh,080h,000h	; 909e
	defb 000h,00fh,080h,01dh,080h,000h	; 90a4
	defb 000h,006h,080h,00ah,040h,000h	; 90aa
	defb 000h,01fh,0c0h,01fh,0c0h,000h	; 90b0
	defb 000h,01fh,0c0h,01bh,080h,000h	; 90b6
	defb 000h,00eh,040h,00bh,080h,000h	; 90bc
	defb 000h,006h,040h,01bh,080h,000h	; 90c2
	defb 000h,006h,040h,00bh,080h,000h	; 90c8
	defb 000h,006h,040h,00bh,080h,000h	; 90ce
	defb 000h,006h,0c0h,00bh,080h,000h	; 90d4
	defb 000h,006h,0c0h,00bh,080h,000h	; 90da
	defb 000h,006h,0c0h,00bh,080h,000h	; 90e0
	defb 000h,006h,0c0h,00bh,080h,000h	; 90e6
	defb 000h,006h,0cah,0abh,080h,000h	; 90ec
	defb 000h,006h,0f5h,05bh,080h,000h	; 90f2
	defb 000h,00eh,0eah,0bbh,080h,000h	; 90f8
	defb 000h,03eh,0f5h,05bh,0c0h,000h	; 90fe
	defb 001h,0feh,0fah,0bbh,0e0h,000h	; 9104
	defb 007h,0ffh,0f5h,05fh,0f8h,000h	; 910a
	defb 007h,0feh,06ah,0a9h,0feh,000h	; 9110
	defb 007h,0d5h,055h,055h,07eh,000h	; 9116
	defb 00ah,0aah,0aah,0aah,0aah,000h	; 911c
	defb 015h,055h,055h,055h,050h,000h	; 9122
	defb 000h,02ah,0aah,0aah,000h,000h	; 9128
	defb 000h,005h,055h,050h,000h,000h	; 912e
	defb 000h,000h,000h,000h,000h,000h	; 9134
	defb 000h,000h,000h,000h,000h,000h	; 913a
	defb 000h,000h,000h,000h,000h,000h	; 9140
	defb 000h,000h,000h,000h,000h,000h	; 9146
	defb 000h,000h,000h,000h,000h,000h	; 914c
	defb 000h,000h,000h,000h,000h,000h	; 9152
	defb 000h,000h,000h,000h,000h,000h	; 9158
	defb 000h,000h,000h,000h,000h,000h	; 915e
	defb 000h,000h,000h,000h,000h,000h	; 9164
	defb 000h,000h,000h,000h,000h,000h	; 916a
	defb 000h,000h,000h,000h,000h,000h	; 9170
	defb 000h,000h,000h,000h,000h,000h	; 9176
	defb 000h,000h,000h,000h,000h,000h	; 917c
	defb 000h,000h,000h,000h,000h,000h	; 9182
	defb 000h,000h,000h,000h,000h,000h	; 9188
	defb 000h,000h,000h,000h,000h,000h	; 918e
	defb 000h,000h,000h,000h,000h,000h	; 9194
	defb 000h,000h,000h,000h,000h,000h	; 919a
	defb 000h,000h,000h,000h,000h,000h	; 91a0
	defb 000h,000h,000h,000h,000h,000h	; 91a6
	defb 000h,000h,000h,000h,000h,000h	; 91ac
	defb 000h,000h,000h,000h,000h,000h	; 91b2
	defb 000h,000h,000h,000h,000h,000h	; 91b8
	defb 000h,000h,000h,000h,000h,000h	; 91be
	defb 000h,000h,000h,000h,000h,000h	; 91c4
	defb 000h,000h,000h,000h,000h,000h	; 91ca
	defb 000h,000h,000h,000h,000h,000h	; 91d0
	defb 000h,000h,000h,082h,000h,000h	; 91d6
	defb 000h,000h,000h,042h,00ch,000h	; 91dc
	defb 000h,000h,000h,040h,013h,000h	; 91e2
	defb 000h,003h,0c0h,020h,024h,000h	; 91e8
	defb 000h,004h,0a0h,000h,000h,000h	; 91ee
	defb 000h,007h,000h,000h,000h,000h	; 91f4
	defb 000h,000h,000h,07fh,0c0h,000h	; 91fa
	defb 000h,000h,001h,0ffh,0f0h,000h	; 9200
	defb 000h,000h,003h,0ffh,0f8h,000h	; 9206
	defb 000h,000h,007h,0ffh,0fch,000h	; 920c
	defb 000h,000h,007h,0feh,0fch,000h	; 9212
	defb 000h,000h,007h,0ech,0fch,000h	; 9218
	defb 000h,000h,007h,0e1h,0fch,000h	; 921e
	defb 000h,000h,07fh,0ffh,0fch,000h	; 9224
	defb 000h,001h,0ffh,0ffh,0ffh,080h	; 922a
	defb 000h,007h,0fdh,0ffh,0ffh,0e0h	; 9230
	defb 000h,00fh,0fdh,0ffh,0ffh,0f8h	; 9236
	defb 000h,01fh,0feh,0ffh,0ffh,0fch	; 923c
	defb 000h,03fh,0c7h,07fh,0bbh,0feh	; 9242
	defb 000h,07fh,00fh,09eh,07ch,0feh	; 9248
	defb 000h,07eh,00fh,0f7h,0fch,07eh	; 924e
	defb 000h,0fch,00fh,0ffh,0fch,01dh	; 9254
	defb 000h,0fch,00fh,0ffh,0fch,009h	; 925a
	defb 000h,0fch,00fh,0f7h,0fch,009h	; 9260
	defb 001h,0f8h,00fh,0f7h,0fch,0c5h	; 9266
	defb 001h,0f8h,00fh,0ffh,0fch,035h	; 926c
	defb 01ch,078h,00fh,0f7h,0fch,00bh	; 9272
	defb 003h,078h,003h,0ffh,0f8h,077h	; 9278
	defb 07dh,076h,003h,0ffh,0f8h,00dh	; 927e
	defb 002h,0b8h,003h,0f7h,0f8h,000h	; 9284
	defb 001h,0f8h,003h,0f7h,0f8h,000h	; 928a
	defb 000h,0b0h,001h,0ffh,0f8h,000h	; 9290
	defb 000h,000h,003h,0ffh,0f9h,0c0h	; 9296
	defb 000h,000h,00fh,0f1h,0ffh,0e0h	; 929c
	defb 000h,000h,03fh,0ffh,0ffh,0e0h	; 92a2
	defb 000h,000h,0ffh,0fbh,0ffh,0eeh	; 92a8
	defb 007h,0ffh,0ffh,0fbh,0ffh,0f1h	; 92ae
	defb 008h,019h,0ffh,0fbh,0ffh,0e1h	; 92b4
	defb 008h,009h,0ffh,080h,007h,0c1h	; 92ba
	defb 008h,007h,0f8h,000h,007h,083h	; 92c0
	defb 006h,003h,0f8h,000h,00fh,0c4h	; 92c6
	defb 001h,086h,0f8h,000h,00fh,068h	; 92cc
	defb 000h,06dh,038h,000h,00ch,0b0h	; 92d2
	defb 000h,002h,010h,000h,008h,040h	; 92d8
	defb 000h,001h,020h,000h,008h,080h	; 92de
	defb 000h,000h,0c0h,000h,005h,000h	; 92e4
	defb 000h,000h,000h,000h,002h,000h	; 92ea
	defb 000h,000h,000h,000h,000h,000h	; 92f0
	defb 000h,000h,000h,000h,000h,000h	; 92f6
	defb 000h,000h,000h,000h,000h,000h	; 92fc
	defb 000h,000h,015h,050h,000h,000h	; 9302
	defb 000h,000h,0aah,0aah,000h,000h	; 9308
	defb 000h,001h,055h,055h,040h,000h	; 930e
	defb 000h,002h,0aah,0aah,0a0h,000h	; 9314
	defb 000h,005h,055h,055h,050h,000h	; 931a
	defb 000h,002h,0aah,0aah,0a0h,000h	; 9320
	defb 000h,001h,055h,055h,040h,000h	; 9326
	defb 000h,000h,0aah,0aah,000h,000h	; 932c
	defb 000h,000h,000h,000h,000h,000h	; 9332
	defb 000h,000h,000h,000h,000h,000h	; 9338
	defb 000h,000h,000h,000h,000h,000h	; 933e
	defb 000h,000h,000h,000h,000h,000h	; 9344
	defb 000h,000h,000h,000h,000h,000h	; 934a
	defb 000h,000h,000h,000h,000h,000h	; 9350
	defb 000h,000h,007h,0e0h,000h,000h	; 9356
	defb 000h,000h,00fh,0f0h,000h,000h	; 935c
	defb 000h,000h,00fh,0f0h,000h,000h	; 9362
	defb 000h,000h,00fh,0f0h,000h,000h	; 9368
	defb 000h,000h,00fh,0f0h,000h,000h	; 936e
	defb 000h,007h,0d8h,017h,0c0h,000h	; 9374
	defb 000h,00fh,0ffh,0ffh,0e0h,000h	; 937a
	defb 000h,00fh,0ffh,0ffh,0f0h,000h	; 9380
	defb 000h,006h,03fh,0fch,000h,000h	; 9386
	defb 000h,000h,00bh,0e8h,000h,000h	; 938c
	defb 000h,000h,01fh,07ch,000h,000h	; 9392
	defb 000h,000h,01ch,09ch,000h,000h	; 9398
	defb 000h,000h,008h,008h,000h,000h	; 939e
	defb 000h,000h,008h,008h,000h,000h	; 93a4
	defb 000h,000h,038h,00eh,000h,000h	; 93aa
	defb 000h,000h,0f8h,00fh,060h,000h	; 93b0
	defb 000h,003h,0f9h,0cfh,0b8h,000h	; 93b6
	defb 000h,005h,0f8h,00fh,084h,000h	; 93bc
	defb 000h,009h,0fch,01fh,082h,000h	; 93c2
	defb 000h,011h,0fbh,0efh,0c1h,000h	; 93c8
	defb 000h,021h,0fch,00fh,0e0h,080h	; 93ce
	defb 000h,023h,0fch,09fh,0e0h,080h	; 93d4
	defb 000h,043h,0feh,01fh,0d0h,080h	; 93da
	defb 000h,085h,0fch,00fh,0c8h,040h	; 93e0
	defb 000h,085h,0fch,01fh,0c8h,040h	; 93e6
	defb 000h,089h,0fch,09fh,0c8h,040h	; 93ec
	defb 001h,009h,0fch,01fh,0c8h,040h	; 93f2
	defb 001h,009h,0fch,01fh,0c4h,040h	; 93f8
	defb 001h,011h,0fch,09fh,0c4h,040h	; 93fe
	defb 001h,011h,0fdh,01fh,0c4h,020h	; 9404
	defb 002h,011h,0fch,09fh,0c4h,020h	; 940a
	defb 002h,011h,0fch,09fh,0c4h,020h	; 9410
	defb 002h,011h,0fch,09fh,0c4h,060h	; 9416
	defb 002h,011h,0f1h,007h,0c4h,080h	; 941c
	defb 001h,0f1h,0f0h,083h,089h,0f0h	; 9422
	defb 018h,070h,0e0h,041h,007h,0f8h	; 9428
	defb 007h,0e0h,040h,041h,009h,0e8h	; 942e
	defb 007h,0f0h,040h,081h,014h,054h	; 9434
	defb 019h,048h,040h,081h,026h,04ah	; 943a
	defb 002h,040h,040h,081h,04eh,028h	; 9440
	defb 004h,080h,0f8h,00fh,09ch,024h	; 9446
	defb 008h,080h,0a3h,0e5h,0f0h,014h	; 944c
	defb 000h,000h,0fch,01fh,0e0h,000h	; 9452
	defb 000h,000h,0ffh,0fch,0e0h,000h	; 9458
	defb 000h,000h,0ffh,0feh,0c0h,000h	; 945e
	defb 000h,000h,0ffh,07eh,0c0h,000h	; 9464
	defb 000h,000h,0ffh,07eh,000h,000h	; 946a
	defb 000h,000h,0ffh,07eh,0c0h,000h	; 9470
	defb 000h,000h,0ffh,07eh,0c0h,000h	; 9476
	defb 000h,000h,0ffh,07eh,0c0h,000h	; 947c
	defb 000h,000h,0ffh,07eh,0c0h,000h	; 9482
	defb 000h,000h,0ffh,07eh,000h,000h	; 9488
	defb 000h,000h,0ffh,07fh,000h,000h	; 948e
	defb 000h,000h,07fh,07fh,000h,000h	; 9494
	defb 000h,000h,07fh,07fh,000h,000h	; 949a
	defb 000h,000h,07fh,03fh,000h,000h	; 94a0
	defb 000h,000h,07eh,03fh,000h,000h	; 94a6
	defb 000h,000h,07eh,03fh,000h,000h	; 94ac
	defb 000h,000h,03eh,03fh,000h,000h	; 94b2
	defb 000h,000h,03eh,03eh,000h,000h	; 94b8
	defb 000h,000h,03eh,03eh,000h,000h	; 94be
	defb 000h,000h,07eh,03eh,000h,000h	; 94c4
	defb 000h,000h,07eh,03eh,000h,000h	; 94ca
	defb 000h,000h,0feh,03eh,000h,000h	; 94d0
	defb 000h,000h,07eh,03fh,000h,000h	; 94d6
	defb 000h,000h,03eh,07fh,000h,000h	; 94dc
	defb 000h,000h,03ah,02eh,000h,000h	; 94e2
	defb 000h,000h,03ah,02eh,000h,000h	; 94e8
	defb 000h,000h,03ah,02eh,000h,000h	; 94ee
	defb 000h,000h,03ah,02eh,000h,000h	; 94f4
	defb 000h,000h,03ah,02eh,000h,000h	; 94fa
	defb 000h,000h,03ah,02eh,000h,000h	; 9500
	defb 000h,000h,03ah,02eh,000h,000h	; 9506
	defb 000h,000h,03ah,02eh,000h,000h	; 950c
	defb 000h,000h,03ah,02eh,000h,000h	; 9512
	defb 000h,000h,03ah,0aeh,000h,000h	; 9518
	defb 000h,000h,0fbh,06eh,040h,000h	; 951e
	defb 000h,00bh,07ah,0ach,0a0h,000h	; 9524
	defb 000h,01ch,0ffh,074h,0d4h,000h	; 952a
	defb 000h,0b1h,0feh,0b8h,06ah,000h	; 9530
	defb 001h,043h,0ddh,078h,035h,000h	; 9536
	defb 002h,0bfh,0aah,0ach,02ah,000h	; 953c
	defb 001h,055h,055h,057h,0f5h,000h	; 9542
	defb 002h,0aah,0aah,0aah,0aah,000h	; 9548
	defb 001h,055h,055h,055h,050h,000h	; 954e
	defb 000h,000h,000h,000h,000h,000h	; 9554
	defb 000h,000h,000h,000h,000h,000h	; 955a
	defb 000h,000h,000h,000h,000h,000h	; 9560
	defb 000h,000h,000h,000h,000h,000h	; 9566
	defb 000h,000h,000h,000h,000h,000h	; 956c
	defb 000h,000h,000h,000h,000h,000h	; 9572
	defb 000h,000h,007h,0e0h,000h,000h	; 9578
	defb 000h,000h,00fh,0f0h,000h,000h	; 957e
	defb 000h,000h,00fh,0f0h,000h,000h	; 9584
	defb 000h,000h,00fh,0f0h,000h,000h	; 958a
	defb 000h,000h,00fh,0f0h,000h,000h	; 9590
	defb 000h,007h,0d8h,017h,0c0h,000h	; 9596
	defb 000h,00fh,0ffh,0ffh,0e0h,000h	; 959c
	defb 000h,00fh,0ffh,0ffh,0f0h,000h	; 95a2
	defb 000h,006h,03fh,0fch,000h,000h	; 95a8
	defb 000h,000h,00bh,0e8h,000h,000h	; 95ae
	defb 000h,000h,01fh,07ch,000h,000h	; 95b4
	defb 000h,000h,01ch,09ch,000h,000h	; 95ba
	defb 000h,000h,008h,008h,000h,000h	; 95c0
	defb 000h,000h,008h,008h,000h,000h	; 95c6
	defb 000h,003h,0f8h,00eh,000h,000h	; 95cc
	defb 000h,00ch,0f8h,00fh,060h,000h	; 95d2
	defb 000h,030h,0f9h,0cfh,0b0h,000h	; 95d8
	defb 000h,041h,0f8h,00fh,088h,000h	; 95de
	defb 000h,081h,0fch,01fh,084h,000h	; 95e4
	defb 001h,00fh,0fbh,0efh,0c4h,000h	; 95ea
	defb 001h,009h,0fch,01fh,0e2h,000h	; 95f0
	defb 002h,011h,0fch,09fh,0e2h,000h	; 95f6
	defb 002h,011h,0fch,09fh,0e2h,000h	; 95fc
	defb 002h,021h,0fch,09fh,0e1h,000h	; 9602
	defb 002h,021h,0fdh,01fh,0e1h,000h	; 9608
	defb 004h,021h,0fch,09fh,0e1h,000h	; 960e
	defb 004h,041h,0fch,09fh,0e1h,000h	; 9614
	defb 004h,041h,0fch,01fh,0a2h,000h	; 961a
	defb 004h,041h,0fch,09fh,0a2h,000h	; 9620
	defb 004h,041h,0f8h,00fh,052h,000h	; 9626
	defb 004h,041h,0f0h,08eh,012h,000h	; 962c
	defb 003h,0c0h,0f0h,08eh,01ah,000h	; 9632
	defb 001h,080h,060h,082h,01ah,000h	; 9638
	defb 07fh,080h,040h,041h,0fch,000h	; 963e
	defb 00fh,0c0h,040h,041h,01ch,000h	; 9644
	defb 015h,020h,040h,081h,0fch,000h	; 964a
	defb 069h,000h,040h,081h,018h,000h	; 9650
	defb 012h,000h,0feh,03fh,0f0h,000h	; 9656
	defb 022h,000h,0a3h,0e5h,0e0h,000h	; 965c
	defb 000h,000h,0feh,01fh,0e0h,000h	; 9662
	defb 000h,000h,0ffh,0fch,0e0h,000h	; 9668
	defb 000h,000h,0ffh,0feh,0c0h,000h	; 966e
	defb 000h,000h,0ffh,07eh,0c0h,000h	; 9674
	defb 000h,000h,0ffh,07eh,000h,000h	; 967a
	defb 000h,000h,0ffh,07eh,0c0h,000h	; 9680
	defb 000h,000h,0ffh,07eh,0c0h,000h	; 9686
	defb 000h,000h,0ffh,07eh,0c0h,000h	; 968c
	defb 000h,000h,0ffh,07eh,0c0h,000h	; 9692
	defb 000h,000h,0ffh,07eh,000h,000h	; 9698
	defb 000h,000h,0ffh,07fh,000h,000h	; 969e
	defb 000h,000h,07fh,07fh,000h,000h	; 96a4
	defb 000h,000h,07fh,07fh,000h,000h	; 96aa
	defb 000h,000h,07fh,03fh,000h,000h	; 96b0
	defb 000h,000h,07eh,03fh,000h,000h	; 96b6
	defb 000h,000h,07eh,03fh,000h,000h	; 96bc
	defb 000h,000h,03eh,03fh,000h,000h	; 96c2
	defb 000h,000h,03eh,03eh,000h,000h	; 96c8
	defb 000h,000h,03eh,03eh,000h,000h	; 96ce
	defb 000h,000h,07eh,03eh,000h,000h	; 96d4
	defb 000h,000h,07eh,03eh,000h,000h	; 96da
	defb 000h,000h,0feh,03eh,000h,000h	; 96e0
	defb 000h,000h,07eh,03fh,000h,000h	; 96e6
	defb 000h,000h,03eh,07fh,000h,000h	; 96ec
	defb 000h,000h,03ah,02eh,000h,000h	; 96f2
	defb 000h,000h,03ah,02eh,000h,000h	; 96f8
	defb 000h,000h,03ah,02eh,000h,000h	; 96fe
	defb 000h,000h,03ah,02eh,000h,000h	; 9704
	defb 000h,000h,03ah,02eh,000h,000h	; 970a
	defb 000h,000h,03ah,02eh,000h,000h	; 9710
	defb 000h,000h,03ah,02eh,000h,000h	; 9716
	defb 000h,000h,03ah,02eh,000h,000h	; 971c
	defb 000h,000h,03ah,02eh,000h,000h	; 9722
	defb 000h,000h,03ah,0aeh,000h,000h	; 9728
	defb 000h,000h,0fbh,06eh,040h,000h	; 972e
	defb 000h,00bh,07ah,0ach,0a0h,000h	; 9734
	defb 000h,01ch,0ffh,074h,0d4h,000h	; 973a
	defb 000h,0b1h,0feh,0b8h,06ah,000h	; 9740
	defb 001h,043h,0ddh,078h,035h,000h	; 9746
	defb 002h,0bfh,0aah,0ach,02ah,080h	; 974c
	defb 005h,055h,055h,057h,0f5h,000h	; 9752
	defb 002h,0aah,0aah,0aah,0aah,000h	; 9758
	defb 001h,055h,055h,055h,050h,000h	; 975e
	defb 000h,000h,000h,000h,000h,000h	; 9764
	defb 000h,000h,000h,000h,000h,000h	; 976a
	defb 000h,000h,000h,000h,000h,000h	; 9770
	defb 000h,000h,000h,000h,000h,000h	; 9776
	defb 000h,000h,000h,000h,000h,000h	; 977c
	defb 000h,000h,000h,000h,000h,000h	; 9782
	defb 000h,000h,000h,000h,000h,000h	; 9788
	defb 000h,000h,000h,000h,000h,000h	; 978e
	defb 000h,000h,000h,000h,000h,000h	; 9794
	defb 000h,000h,000h,000h,000h,000h	; 979a
	defb 000h,000h,000h,000h,000h,000h	; 97a0
	defb 000h,000h,000h,000h,000h,000h	; 97a6
	defb 000h,000h,000h,000h,000h,000h	; 97ac
	defb 000h,000h,000h,000h,000h,000h	; 97b2
	defb 000h,000h,000h,000h,000h,000h	; 97b8
	defb 000h,000h,000h,000h,000h,000h	; 97be
	defb 000h,000h,000h,000h,000h,000h	; 97c4
	defb 000h,000h,000h,000h,000h,000h	; 97ca
	defb 000h,000h,000h,000h,000h,000h	; 97d0
	defb 000h,000h,000h,000h,000h,000h	; 97d6
	defb 000h,000h,000h,000h,000h,000h	; 97dc
	defb 000h,000h,000h,000h,000h,000h	; 97e2
	defb 000h,000h,000h,000h,000h,000h	; 97e8
	defb 000h,000h,000h,000h,000h,000h	; 97ee
	defb 000h,000h,000h,000h,000h,000h	; 97f4
	defb 000h,000h,000h,07ch,000h,000h	; 97fa
	defb 000h,000h,000h,0feh,000h,000h	; 9800
	defb 000h,000h,000h,0feh,000h,000h	; 9806
	defb 000h,000h,01ch,0feh,0e0h,000h	; 980c
	defb 000h,000h,07fh,087h,0fch,000h	; 9812
	defb 000h,000h,0ffh,0ffh,0feh,000h	; 9818
	defb 000h,000h,000h,0ffh,080h,000h	; 981e
	defb 000h,000h,000h,000h,000h,000h	; 9824
	defb 000h,000h,000h,000h,000h,080h	; 982a
	defb 000h,003h,080h,000h,001h,000h	; 9830
	defb 000h,004h,040h,03fh,003h,000h	; 9836
	defb 000h,007h,000h,07fh,080h,000h	; 983c
	defb 000h,000h,000h,0ffh,0c0h,060h	; 9842
	defb 000h,000h,000h,0ffh,0c0h,000h	; 9848
	defb 000h,000h,07eh,0ffh,0dch,000h	; 984e
	defb 000h,001h,086h,0ffh,0c3h,000h	; 9854
	defb 000h,002h,006h,0ffh,0c0h,0c0h	; 985a
	defb 000h,004h,01fh,0ffh,0c0h,020h	; 9860
	defb 000h,008h,02fh,07bh,0a0h,018h	; 9866
	defb 000h,010h,04fh,0b5h,0b8h,004h	; 986c
	defb 000h,020h,08fh,0aeh,0feh,002h	; 9872
	defb 000h,041h,00fh,0e0h,0fch,082h	; 9878
	defb 000h,042h,00fh,0dfh,07ch,064h	; 987e
	defb 000h,084h,00fh,0d3h,07ch,019h	; 9884
	defb 000h,084h,00fh,0cah,07ch,001h	; 988a
	defb 000h,084h,00fh,0c6h,07ch,009h	; 9890
	defb 001h,008h,00fh,0c2h,07ch,0c5h	; 9896
	defb 001h,0e8h,00fh,0c2h,07ch,035h	; 989c
	defb 01ch,058h,00fh,082h,03ch,00bh	; 98a2
	defb 003h,048h,00ch,002h,00ch,077h	; 98a8
	defb 07dh,056h,004h,006h,004h,00dh	; 98ae
	defb 002h,0b8h,004h,004h,004h,000h	; 98b4
	defb 001h,0f8h,004h,004h,004h,000h	; 98ba
	defb 000h,0b0h,00fh,0ech,07ch,000h	; 98c0
	defb 000h,000h,007h,0ffh,0fch,000h	; 98c6
	defb 000h,000h,00fh,0f1h,0ffh,080h	; 98cc
	defb 000h,000h,07fh,0ffh,0ffh,0c0h	; 98d2
	defb 000h,000h,0ffh,0ffh,0ffh,0ceh	; 98d8
	defb 007h,0f9h,0ffh,0ffh,0ffh,0f1h	; 98de
	defb 008h,01dh,0ffh,0ffh,0ffh,0e1h	; 98e4
	defb 008h,00fh,0ffh,080h,07fh,0c1h	; 98ea
	defb 008h,007h,0ffh,0f1h,0ffh,083h	; 98f0
	defb 006h,003h,0ffh,0e0h,0ffh,0c4h	; 98f6
	defb 001h,086h,0fbh,080h,03fh,068h	; 98fc
	defb 000h,06dh,038h,000h,00ch,0b0h	; 9902
	defb 000h,002h,010h,000h,008h,040h	; 9908
	defb 000h,001h,020h,000h,008h,080h	; 990e
	defb 000h,000h,0c0h,000h,005h,000h	; 9914
	defb 000h,000h,000h,000h,002h,000h	; 991a
	defb 000h,000h,000h,000h,000h,000h	; 9920
	defb 000h,000h,000h,000h,000h,000h	; 9926
	defb 000h,000h,000h,000h,000h,000h	; 992c
	defb 000h,000h,015h,050h,000h,000h	; 9932
	defb 000h,000h,0aah,0aah,000h,000h	; 9938
	defb 000h,001h,055h,055h,040h,000h	; 993e
	defb 000h,002h,0aah,0aah,0a0h,000h	; 9944
	defb 000h,005h,055h,055h,050h,000h	; 994a
	defb 000h,002h,0aah,0aah,0a0h,000h	; 9950
	defb 000h,001h,055h,055h,040h,000h	; 9956
	defb 000h,000h,0aah,0aah,000h,000h	; 995c
	defb 000h,000h,000h,000h,000h,000h	; 9962
	defb 000h,000h,000h,000h,000h,000h	; 9968
	defb 000h,000h,000h,000h,000h,000h	; 996e
	defb 000h,000h,000h,000h,000h,000h	; 9974
	defb 000h,000h,000h,000h,000h,000h	; 997a
	defb 000h,000h,000h,000h,000h,000h	; 9980
	defb 000h,000h,007h,0e0h,000h,000h	; 9986
	defb 000h,000h,00fh,0f0h,000h,000h	; 998c
	defb 000h,001h,0efh,0f3h,0c0h,000h	; 9992
	defb 000h,00fh,0f8h,01fh,0e0h,000h	; 9998
	defb 000h,01fh,0ffh,0ffh,0f8h,000h	; 999e
	defb 000h,00fh,0ffh,0ffh,0f0h,000h	; 99a4
	defb 000h,003h,0f8h,01fh,0c0h,000h	; 99aa
	defb 000h,000h,0f0h,01eh,000h,000h	; 99b0
	defb 000h,000h,01eh,06eh,000h,000h	; 99b6
	defb 000h,000h,011h,00dh,000h,000h	; 99bc
	defb 000h,000h,015h,025h,000h,000h	; 99c2
	defb 000h,000h,011h,006h,000h,000h	; 99c8
	defb 000h,000h,012h,004h,000h,000h	; 99ce
	defb 000h,000h,07fh,0fch,000h,000h	; 99d4
	defb 000h,001h,0ffh,0fch,000h,000h	; 99da
	defb 000h,00fh,0f0h,00bh,000h,000h	; 99e0
	defb 000h,01fh,0f0h,00bh,080h,000h	; 99e6
	defb 000h,01fh,0f8h,017h,0e0h,000h	; 99ec
	defb 000h,03fh,0fch,017h,0f8h,000h	; 99f2
	defb 000h,03fh,0fah,02fh,0f8h,000h	; 99f8
	defb 000h,07dh,0f9h,0cfh,0feh,000h	; 99fe
	defb 000h,07dh,0f8h,08fh,0feh,000h	; 9a04
	defb 000h,07dh,0f8h,08fh,0feh,000h	; 9a0a
	defb 000h,07dh,0f8h,08fh,0cfh,000h	; 9a10
	defb 000h,0fdh,0f8h,08fh,0cfh,000h	; 9a16
	defb 000h,0f9h,0f8h,08fh,0cfh,080h	; 9a1c
	defb 000h,0f9h,0f8h,08fh,0cfh,0c0h	; 9a22
	defb 000h,0f9h,0f8h,08fh,0c7h,0c0h	; 9a28
	defb 001h,0f9h,0f8h,08fh,0c7h,0c0h	; 9a2e
	defb 001h,0f9h,0f8h,08fh,0c7h,0c0h	; 9a34
	defb 001h,0f1h,0f8h,08fh,0c7h,0c0h	; 9a3a
	defb 003h,0f1h,0f8h,08fh,0c7h,0c0h	; 9a40
	defb 003h,0f1h,0f8h,04fh,0c7h,0e0h	; 9a46
	defb 003h,0f1h,0f8h,04fh,0c7h,080h	; 9a4c
	defb 003h,0f0h,080h,040h,0c9h,0f0h	; 9a52
	defb 003h,0e0h,080h,040h,0c7h,0f8h	; 9a58
	defb 000h,0c0h,040h,040h,049h,0e8h	; 9a5e
	defb 003h,0e0h,040h,0c0h,094h,054h	; 9a64
	defb 007h,0d0h,040h,081h,0a6h,04ah	; 9a6a
	defb 01fh,0c8h,020h,081h,04eh,028h	; 9a70
	defb 022h,080h,0ffh,0ffh,09ch,024h	; 9a76
	defb 004h,080h,0a2h,025h,0f0h,014h	; 9a7c
	defb 009h,000h,0ffh,0ffh,0e0h,000h	; 9a82
	defb 009h,000h,0ffh,0fch,0e0h,000h	; 9a88
	defb 000h,000h,0feh,0feh,0c0h,000h	; 9a8e
	defb 000h,000h,0feh,0fah,0c0h,000h	; 9a94
	defb 000h,000h,07eh,0fah,000h,000h	; 9a9a
	defb 000h,000h,07fh,0fah,0c0h,000h	; 9aa0
	defb 000h,000h,07fh,0fah,0c0h,000h	; 9aa6
	defb 000h,000h,03ch,07ah,0c0h,000h	; 9aac
	defb 000h,000h,03eh,03ch,0c0h,000h	; 9ab2
	defb 000h,000h,03eh,03eh,000h,000h	; 9ab8
	defb 000h,000h,03eh,03fh,000h,000h	; 9abe
	defb 000h,000h,03eh,03fh,000h,000h	; 9ac4
	defb 000h,000h,03eh,03fh,000h,000h	; 9aca
	defb 000h,000h,03eh,03fh,000h,000h	; 9ad0
	defb 000h,000h,03eh,03fh,000h,000h	; 9ad6
	defb 000h,000h,03eh,03fh,000h,000h	; 9adc
	defb 000h,000h,03eh,03fh,000h,000h	; 9ae2
	defb 000h,000h,038h,02eh,000h,000h	; 9ae8
	defb 000h,000h,03eh,03eh,000h,000h	; 9aee
	defb 000h,000h,03eh,03eh,000h,000h	; 9af4
	defb 000h,000h,03eh,03eh,000h,000h	; 9afa
	defb 000h,000h,03eh,01eh,000h,000h	; 9b00
	defb 000h,000h,038h,03eh,000h,000h	; 9b06
	defb 000h,000h,07eh,03fh,000h,000h	; 9b0c
	defb 000h,000h,07ah,03fh,000h,000h	; 9b12
	defb 000h,000h,07ah,03fh,000h,000h	; 9b18
	defb 000h,000h,07ah,03fh,000h,000h	; 9b1e
	defb 000h,000h,07ah,01fh,000h,000h	; 9b24
	defb 000h,000h,03ah,02fh,000h,000h	; 9b2a
	defb 000h,000h,03ah,03eh,000h,000h	; 9b30
	defb 000h,000h,03ah,02eh,000h,000h	; 9b36
	defb 000h,000h,03ah,02eh,000h,000h	; 9b3c
	defb 000h,000h,03ah,02eh,000h,000h	; 9b42
	defb 000h,000h,03ah,0aeh,000h,000h	; 9b48
	defb 000h,000h,0fbh,06eh,040h,000h	; 9b4e
	defb 000h,00bh,07ah,0afh,0a0h,000h	; 9b54
	defb 000h,01dh,0ffh,077h,0d4h,000h	; 9b5a
	defb 000h,0b3h,0feh,0bfh,0eah,000h	; 9b60
	defb 001h,04fh,0ddh,07fh,0f5h,000h	; 9b66
	defb 002h,0bfh,0aah,0afh,0eah,080h	; 9b6c
	defb 005h,055h,055h,057h,0f5h,000h	; 9b72
	defb 002h,0aah,0aah,0aah,0aah,000h	; 9b78
	defb 001h,055h,055h,055h,050h,000h	; 9b7e
	defb 000h,000h,000h,000h,000h,000h	; 9b84
	defb 000h,000h,000h,000h,000h,000h	; 9b8a
	defb 000h,000h,000h,000h,000h,000h	; 9b90
	defb 000h,000h,000h,000h,000h,000h	; 9b96
	defb 000h,000h,000h,000h,000h,000h	; 9b9c
	defb 000h,000h,007h,0e0h,000h,000h	; 9ba2
	defb 000h,000h,00fh,0f0h,000h,000h	; 9ba8
	defb 000h,000h,00fh,0f0h,000h,000h	; 9bae
	defb 000h,007h,08fh,0f1h,0c0h,000h	; 9bb4
	defb 000h,00fh,0f8h,01fh,0e0h,000h	; 9bba
	defb 000h,01fh,0ffh,0ffh,0f0h,000h	; 9bc0
	defb 000h,00fh,0ffh,0ffh,0e0h,000h	; 9bc6
	defb 000h,001h,0f8h,01fh,080h,000h	; 9bcc
	defb 000h,000h,010h,01eh,000h,000h	; 9bd2
	defb 000h,000h,018h,02eh,000h,000h	; 9bd8
	defb 000h,000h,015h,04dh,000h,000h	; 9bde
	defb 000h,000h,015h,025h,000h,000h	; 9be4
	defb 000h,000h,011h,006h,000h,000h	; 9bea
	defb 000h,000h,012h,004h,000h,000h	; 9bf0
	defb 000h,000h,01fh,0fch,000h,000h	; 9bf6
	defb 000h,01fh,0ffh,0fch,000h,000h	; 9bfc
	defb 000h,07fh,0f0h,00bh,000h,000h	; 9c02
	defb 001h,0ffh,0f0h,00bh,080h,000h	; 9c08
	defb 003h,0ffh,0f8h,017h,0e0h,000h	; 9c0e
	defb 007h,0ffh,0fch,017h,0f8h,000h	; 9c14
	defb 00fh,0ffh,0fah,02fh,0f8h,000h	; 9c1a
	defb 00fh,0e1h,0f9h,0cfh,0feh,000h	; 9c20
	defb 00fh,0c1h,0f8h,08fh,0feh,000h	; 9c26
	defb 00fh,081h,0f8h,08fh,07eh,000h	; 9c2c
	defb 00fh,081h,0f8h,08fh,07eh,000h	; 9c32
	defb 00fh,081h,0f8h,08fh,07eh,000h	; 9c38
	defb 00fh,081h,0f8h,08fh,07eh,000h	; 9c3e
	defb 00fh,081h,0f8h,08fh,07eh,000h	; 9c44
	defb 01fh,091h,0f8h,08fh,07eh,000h	; 9c4a
	defb 08fh,0a1h,0f8h,08fh,0beh,000h	; 9c50
	defb 047h,0c1h,0f8h,04fh,0bch,000h	; 9c56
	defb 032h,041h,0f8h,047h,01ch,000h	; 9c5c
	defb 00fh,0c0h,080h,042h,0ach,000h	; 9c62
	defb 07fh,0c0h,080h,042h,044h,000h	; 9c68
	defb 003h,080h,040h,042h,004h,000h	; 9c6e
	defb 000h,000h,040h,0c1h,00ch,000h	; 9c74
	defb 000h,000h,040h,081h,09ch,000h	; 9c7a
	defb 000h,000h,020h,081h,0fch,000h	; 9c80
	defb 000h,000h,0ffh,0f9h,08ch,000h	; 9c86
	defb 000h,000h,0a2h,024h,0f8h,000h	; 9c8c
	defb 000h,000h,0ffh,0fdh,078h,000h	; 9c92
	defb 000h,000h,0ffh,0fdh,0e0h,000h	; 9c98
	defb 000h,000h,0ffh,0feh,0c0h,000h	; 9c9e
	defb 000h,000h,0ffh,07ah,0c0h,000h	; 9ca4
	defb 000h,000h,07fh,07ah,000h,000h	; 9caa
	defb 000h,000h,07fh,0fah,0c0h,000h	; 9cb0
	defb 000h,000h,07fh,0fah,0c0h,000h	; 9cb6
	defb 000h,000h,03ch,07ah,0c0h,000h	; 9cbc
	defb 000h,000h,03eh,03eh,0c0h,000h	; 9cc2
	defb 000h,000h,03eh,03eh,000h,000h	; 9cc8
	defb 000h,000h,03eh,03fh,000h,000h	; 9cce
	defb 000h,000h,03eh,03fh,000h,000h	; 9cd4
	defb 000h,000h,03eh,03fh,000h,000h	; 9cda
	defb 000h,000h,03eh,03fh,000h,000h	; 9ce0
	defb 000h,000h,03eh,03fh,000h,000h	; 9ce6
	defb 000h,000h,03eh,03fh,000h,000h	; 9cec
	defb 000h,000h,03eh,03fh,000h,000h	; 9cf2
	defb 000h,000h,038h,02eh,000h,000h	; 9cf8
	defb 000h,000h,03eh,03eh,000h,000h	; 9cfe
	defb 000h,000h,03eh,03eh,000h,000h	; 9d04
	defb 000h,000h,03eh,03eh,000h,000h	; 9d0a
	defb 000h,000h,03eh,01eh,000h,000h	; 9d10
	defb 000h,000h,038h,03eh,000h,000h	; 9d16
	defb 000h,000h,07eh,03fh,000h,000h	; 9d1c
	defb 000h,000h,07ah,03fh,000h,000h	; 9d22
	defb 000h,000h,07ah,03fh,000h,000h	; 9d28
	defb 000h,000h,07ah,03fh,000h,000h	; 9d2e
	defb 000h,000h,07ah,01fh,000h,000h	; 9d34
	defb 000h,000h,03ah,02fh,000h,000h	; 9d3a
	defb 000h,000h,03ah,03eh,000h,000h	; 9d40
	defb 000h,000h,03ah,02eh,000h,000h	; 9d46
	defb 000h,000h,03ah,02eh,000h,000h	; 9d4c
	defb 000h,000h,03ah,02eh,000h,000h	; 9d52
	defb 000h,000h,03ah,0aeh,000h,000h	; 9d58
	defb 000h,000h,0fbh,06eh,040h,000h	; 9d5e
	defb 000h,00bh,07ah,0afh,0a0h,000h	; 9d64
	defb 000h,01dh,0ffh,077h,0d4h,000h	; 9d6a
	defb 000h,0b3h,0feh,0bfh,0eah,000h	; 9d70
	defb 001h,04fh,0ddh,07fh,0f5h,000h	; 9d76
	defb 002h,0bfh,0aah,0afh,0eah,080h	; 9d7c
	defb 005h,055h,055h,057h,0f5h,000h	; 9d82
	defb 002h,0aah,0aah,0aah,0aah,000h	; 9d88
	defb 001h,055h,055h,055h,050h,000h	; 9d8e
	defb 000h,000h,000h,000h,000h,000h	; 9d94
	defb 000h,000h,000h,000h,000h,000h	; 9d9a
	defb 000h,000h,000h,000h,000h,000h	; 9da0
	defb 000h,000h,000h,000h,000h,000h	; 9da6
	defb 000h,000h,000h,000h,000h,000h	; 9dac
	defb 000h,000h,000h,000h,000h,000h	; 9db2
	defb 000h,000h,000h,000h,000h,000h	; 9db8
	defb 000h,000h,000h,000h,000h,000h	; 9dbe
	defb 000h,000h,000h,000h,000h,000h	; 9dc4
	defb 000h,000h,000h,000h,000h,000h	; 9dca
	defb 000h,000h,000h,000h,000h,000h	; 9dd0
	defb 000h,000h,000h,000h,000h,000h	; 9dd6
	defb 000h,000h,000h,000h,000h,000h	; 9ddc
	defb 000h,000h,000h,000h,000h,000h	; 9de2
	defb 000h,000h,000h,000h,000h,000h	; 9de8
	defb 000h,000h,000h,000h,000h,000h	; 9dee
	defb 000h,000h,000h,000h,000h,000h	; 9df4
	defb 000h,000h,000h,000h,000h,000h	; 9dfa
	defb 000h,000h,000h,000h,000h,000h	; 9e00
	defb 000h,000h,000h,000h,000h,000h	; 9e06
	defb 000h,000h,000h,000h,000h,000h	; 9e0c
	defb 000h,000h,000h,000h,000h,000h	; 9e12
	defb 000h,000h,000h,000h,000h,000h	; 9e18
	defb 000h,000h,000h,000h,000h,000h	; 9e1e
	defb 000h,000h,000h,000h,000h,000h	; 9e24
	defb 000h,000h,000h,07ch,000h,000h	; 9e2a
	defb 000h,000h,000h,0feh,000h,000h	; 9e30
	defb 000h,000h,000h,0feh,000h,000h	; 9e36
	defb 000h,000h,01ch,0feh,0e0h,000h	; 9e3c
	defb 000h,000h,07fh,087h,0fch,000h	; 9e42
	defb 000h,000h,0ffh,0ffh,0feh,000h	; 9e48
	defb 000h,002h,000h,0ffh,080h,000h	; 9e4e
	defb 000h,001h,080h,000h,000h,000h	; 9e54
	defb 000h,000h,000h,000h,000h,080h	; 9e5a
	defb 000h,000h,000h,000h,001h,000h	; 9e60
	defb 000h,000h,000h,03fh,003h,000h	; 9e66
	defb 000h,00dh,080h,07fh,080h,000h	; 9e6c
	defb 000h,006h,000h,0ffh,0c0h,060h	; 9e72
	defb 000h,000h,000h,0ffh,0c0h,000h	; 9e78
	defb 000h,000h,07eh,0ffh,0feh,000h	; 9e7e
	defb 000h,001h,0feh,0ffh,0ffh,000h	; 9e84
	defb 000h,003h,0feh,0ffh,0ffh,0c0h	; 9e8a
	defb 000h,007h,0ffh,0ffh,0ffh,0e0h	; 9e90
	defb 000h,00fh,0efh,07bh,0bfh,0f8h	; 9e96
	defb 000h,01fh,0cfh,0b5h,0bfh,0fch	; 9e9c
	defb 000h,03fh,08fh,0aeh,0ffh,0feh	; 9ea2
	defb 000h,07fh,00fh,0e0h,0fdh,0feh	; 9ea8
	defb 000h,07eh,00fh,0dfh,07ch,07ch	; 9eae
	defb 000h,0fch,00fh,0d3h,07ch,019h	; 9eb4
	defb 000h,0fch,00fh,0cah,07ch,001h	; 9eba
	defb 000h,0fch,00fh,0c6h,07ch,009h	; 9ec0
	defb 001h,0f8h,00fh,0c2h,07ch,0c5h	; 9ec6
	defb 001h,0f8h,00fh,0c2h,07ch,035h	; 9ecc
	defb 01ch,058h,00fh,082h,03ch,00bh	; 9ed2
	defb 003h,048h,00ch,002h,00ch,077h	; 9ed8
	defb 07dh,056h,004h,006h,004h,00dh	; 9ede
	defb 002h,0b8h,004h,004h,004h,000h	; 9ee4
	defb 001h,0f8h,004h,004h,004h,000h	; 9eea
	defb 000h,0b0h,00fh,0ech,07ch,000h	; 9ef0
	defb 000h,000h,007h,0ffh,0fch,000h	; 9ef6
	defb 000h,000h,00fh,0f1h,0ffh,080h	; 9efc
	defb 000h,000h,07fh,0ffh,0ffh,0c0h	; 9f02
	defb 000h,000h,0ffh,0ffh,0ffh,0ceh	; 9f08
	defb 007h,0f9h,0ffh,0ffh,0ffh,0f1h	; 9f0e
	defb 008h,01dh,0ffh,0ffh,0ffh,0e1h	; 9f14
	defb 008h,00fh,0ffh,080h,07fh,0c1h	; 9f1a
	defb 008h,007h,0ffh,0f1h,0ffh,083h	; 9f20
	defb 006h,003h,0ffh,0e0h,0ffh,0c4h	; 9f26
	defb 001h,086h,0fbh,080h,03fh,068h	; 9f2c
	defb 000h,06dh,038h,000h,00ch,0b0h	; 9f32
	defb 000h,002h,010h,000h,008h,040h	; 9f38
	defb 000h,001h,020h,000h,008h,080h	; 9f3e
	defb 000h,000h,0c0h,000h,005h,000h	; 9f44
	defb 000h,000h,000h,000h,002h,000h	; 9f4a
	defb 000h,000h,000h,000h,000h,000h	; 9f50
	defb 000h,000h,000h,000h,000h,000h	; 9f56
	defb 000h,000h,000h,000h,000h,000h	; 9f5c
	defb 000h,000h,015h,050h,000h,000h	; 9f62
	defb 000h,000h,0aah,0aah,000h,000h	; 9f68
	defb 000h,001h,055h,055h,040h,000h	; 9f6e
	defb 000h,002h,0aah,0aah,0a0h,000h	; 9f74
	defb 000h,005h,055h,055h,050h,000h	; 9f7a
	defb 000h,002h,0aah,0aah,0a0h,000h	; 9f80
	defb 000h,001h,055h,055h,040h,000h	; 9f86
	defb 000h,000h,0aah,0aah,000h,000h	; 9f8c
	defb 000h,000h,000h,000h,000h,000h	; 9f92
	defb 000h,000h,000h,000h,000h,000h	; 9f98
	defb 000h,000h,000h,000h,000h,000h	; 9f9e
	defb 000h,000h,000h,000h,000h,000h	; 9fa4
	defb 000h,000h,000h,000h,000h,000h	; 9faa
	defb 000h,000h,000h,000h,000h,000h	; 9fb0
	defb 000h,000h,000h,000h,000h,000h	; 9fb6
	defb 000h,000h,000h,000h,000h,000h	; 9fbc
	defb 000h,000h,000h,000h,000h,000h	; 9fc2
	defb 000h,000h,000h,000h,000h,000h	; 9fc8
	defb 000h,000h,000h,000h,000h,000h	; 9fce
	defb 000h,000h,003h,0c0h,000h,000h	; 9fd4
	defb 000h,000h,007h,0e0h,000h,000h	; 9fda
	defb 000h,000h,00fh,0f0h,000h,000h	; 9fe0
	defb 000h,000h,00fh,0f0h,000h,000h	; 9fe6
	defb 000h,000h,00fh,0f0h,000h,000h	; 9fec
	defb 000h,000h,03fh,0fch,000h,000h	; 9ff2
	defb 000h,000h,003h,0c0h,000h,000h	; 9ff8
	defb 000h,000h,007h,0e0h,000h,000h	; 9ffe
	defb 000h,000h,00fh,0f0h,000h,000h	; a004
	defb 000h,000h,00fh,0f0h,000h,000h	; a00a
	defb 000h,000h,00fh,0f0h,000h,000h	; a010
	defb 000h,000h,03fh,0fch,000h,000h	; a016
	defb 000h,000h,003h,0c0h,000h,000h	; a01c
	defb 000h,000h,007h,0e0h,000h,000h	; a022
	defb 000h,000h,00fh,0f0h,000h,000h	; a028
	defb 000h,000h,00fh,0f0h,000h,000h	; a02e
	defb 000h,000h,00fh,0f0h,000h,000h	; a034
	defb 000h,000h,03fh,0fch,000h,000h	; a03a
	defb 000h,000h,003h,0c0h,000h,000h	; a040
	defb 000h,000h,007h,0e0h,000h,000h	; a046
	defb 000h,000h,00fh,0f0h,000h,000h	; a04c
	defb 000h,000h,00fh,0f0h,000h,000h	; a052
	defb 000h,000h,00fh,0f0h,000h,000h	; a058
	defb 000h,000h,03fh,0fch,000h,000h	; a05e
	defb 000h,000h,003h,0c0h,000h,000h	; a064
	defb 000h,000h,007h,0e0h,000h,000h	; a06a
	defb 000h,000h,00fh,0f0h,000h,000h	; a070
	defb 000h,000h,00fh,0f0h,000h,000h	; a076
	defb 000h,000h,00fh,0f0h,000h,000h	; a07c
	defb 000h,000h,03fh,0fch,000h,000h	; a082
	defb 000h,000h,003h,0c0h,000h,000h	; a088
	defb 000h,000h,007h,0e0h,000h,000h	; a08e
	defb 000h,000h,00fh,0f0h,000h,000h	; a094
	defb 000h,000h,00fh,0f0h,000h,000h	; a09a
	defb 000h,000h,00fh,0f0h,000h,000h	; a0a0
	defb 000h,000h,03fh,0fch,000h,000h	; a0a6
	defb 000h,000h,003h,0c0h,000h,000h	; a0ac
	defb 000h,000h,007h,0e0h,000h,000h	; a0b2
	defb 000h,000h,00fh,0f0h,000h,000h	; a0b8
	defb 000h,000h,00fh,0f0h,000h,000h	; a0be
	defb 000h,000h,00fh,0f0h,000h,000h	; a0c4
	defb 000h,000h,03fh,0fch,000h,000h	; a0ca
	defb 000h,000h,030h,00ch,000h,000h	; a0d0
	defb 000h,000h,032h,02ch,000h,000h	; a0d6
	defb 000h,000h,030h,08ch,000h,000h	; a0dc
	defb 000h,000h,010h,008h,000h,000h	; a0e2
	defb 000h,000h,032h,04ch,000h,000h	; a0e8
	defb 000h,000h,0f9h,09fh,000h,000h	; a0ee
	defb 000h,001h,0fch,03fh,080h,000h	; a0f4
	defb 000h,002h,0feh,07fh,040h,000h	; a0fa
	defb 000h,003h,07fh,0feh,0c0h,000h	; a100
	defb 000h,002h,0ffh,07fh,040h,000h	; a106
	defb 000h,003h,07fh,0feh,0a0h,000h	; a10c
	defb 000h,006h,0ffh,07fh,060h,000h	; a112
	defb 000h,005h,07fh,07eh,0a0h,000h	; a118
	defb 000h,002h,0ffh,07fh,040h,000h	; a11e
	defb 000h,003h,07fh,0feh,0c0h,000h	; a124
	defb 000h,002h,0ffh,07fh,080h,000h	; a12a
	defb 000h,001h,07fh,0feh,080h,000h	; a130
	defb 000h,000h,0bfh,07dh,000h,000h	; a136
	defb 000h,000h,01fh,0f8h,000h,000h	; a13c
	defb 000h,000h,01fh,0f8h,000h,000h	; a142
	defb 000h,000h,01fh,0f0h,000h,000h	; a148
	defb 000h,000h,01bh,0d8h,000h,000h	; a14e
	defb 000h,000h,01fh,0f8h,000h,000h	; a154
	defb 000h,000h,01fh,0f8h,000h,000h	; a15a
	defb 000h,000h,01fh,0fch,000h,000h	; a160
	defb 000h,000h,03eh,07ch,000h,000h	; a166
	defb 000h,000h,03ch,03ch,000h,000h	; a16c
	defb 000h,000h,03ch,03ch,000h,000h	; a172
	defb 000h,000h,038h,01ch,000h,000h	; a178
	defb 000h,000h,068h,01ah,000h,000h	; a17e
	defb 000h,000h,078h,01eh,000h,000h	; a184
	defb 000h,000h,078h,01eh,000h,000h	; a18a
	defb 000h,000h,078h,01eh,000h,000h	; a190
	defb 000h,001h,0fah,0bfh,080h,000h	; a196
	defb 000h,007h,0fdh,05fh,0f0h,000h	; a19c
	defb 000h,007h,0fah,0bfh,0f0h,000h	; a1a2
	defb 000h,005h,055h,055h,050h,000h	; a1a8
	defb 000h,000h,0aah,0aah,080h,000h	; a1ae
	defb 000h,000h,000h,000h,000h,000h	; a1b4
	defb 000h,000h,000h,000h,000h,000h	; a1ba
	defb 000h,000h,000h,000h,000h,000h	; a1c0
	defb 000h,000h,000h,000h,000h,000h	; a1c6
	defb 000h,000h,000h,000h,000h,000h	; a1cc
	defb 000h,000h,000h,000h,000h,000h	; a1d2
	defb 000h,000h,000h,000h,000h,000h	; a1d8
	defb 000h,000h,000h,000h,000h,000h	; a1de
	defb 000h,000h,000h,000h,000h,000h	; a1e4
	defb 000h,000h,000h,000h,000h,000h	; a1ea
	defb 000h,000h,000h,000h,000h,000h	; a1f0
	defb 000h,000h,000h,000h,000h,000h	; a1f6
	defb 000h,000h,000h,000h,000h,000h	; a1fc
	defb 000h,000h,000h,000h,000h,000h	; a202
	defb 000h,000h,003h,0c0h,000h,000h	; a208
	defb 000h,000h,007h,0e0h,000h,000h	; a20e
	defb 000h,000h,00fh,0f0h,000h,000h	; a214
	defb 000h,000h,00fh,0f0h,000h,000h	; a21a
	defb 000h,000h,00fh,0f0h,000h,000h	; a220
	defb 000h,000h,03fh,0fch,000h,000h	; a226
	defb 000h,000h,003h,0c0h,000h,000h	; a22c
	defb 000h,000h,007h,0e0h,000h,000h	; a232
	defb 000h,000h,00fh,0f0h,000h,000h	; a238
	defb 000h,000h,00fh,0f0h,000h,000h	; a23e
	defb 000h,000h,00fh,0f0h,000h,000h	; a244
	defb 000h,000h,03fh,0fch,000h,000h	; a24a
	defb 000h,000h,003h,0c0h,000h,000h	; a250
	defb 000h,000h,007h,0e0h,000h,000h	; a256
	defb 000h,000h,00fh,0f0h,000h,000h	; a25c
	defb 000h,000h,00fh,0f0h,000h,000h	; a262
	defb 000h,000h,00fh,0f0h,000h,000h	; a268
	defb 000h,000h,03fh,0fch,000h,000h	; a26e
	defb 000h,000h,003h,0c0h,000h,000h	; a274
	defb 000h,000h,007h,0e0h,000h,000h	; a27a
	defb 000h,000h,00fh,0f0h,000h,000h	; a280
	defb 000h,000h,00fh,0f0h,000h,000h	; a286
	defb 000h,000h,00fh,0f0h,000h,000h	; a28c
	defb 000h,000h,03fh,0fch,000h,000h	; a292
	defb 000h,000h,003h,0c0h,000h,000h	; a298
	defb 000h,000h,007h,0e0h,000h,000h	; a29e
	defb 000h,000h,00fh,0f0h,000h,000h	; a2a4
	defb 000h,000h,00fh,0f0h,000h,000h	; a2aa
	defb 000h,000h,00fh,0f0h,000h,000h	; a2b0
	defb 000h,000h,03fh,0fch,000h,000h	; a2b6
	defb 000h,000h,003h,0c0h,000h,000h	; a2bc
	defb 000h,000h,007h,0e0h,000h,000h	; a2c2
	defb 000h,000h,00fh,0f0h,000h,000h	; a2c8
	defb 000h,000h,00fh,0f0h,000h,000h	; a2ce
	defb 000h,000h,00fh,0f0h,000h,000h	; a2d4
	defb 000h,000h,03fh,0fch,000h,000h	; a2da
	defb 000h,000h,030h,00ch,000h,000h	; a2e0
	defb 000h,000h,032h,02ch,000h,000h	; a2e6
	defb 000h,000h,030h,08ch,000h,000h	; a2ec
	defb 000h,000h,010h,008h,000h,000h	; a2f2
	defb 000h,000h,032h,04ch,000h,000h	; a2f8
	defb 000h,000h,0f9h,09fh,000h,000h	; a2fe
	defb 000h,001h,0fch,03fh,080h,000h	; a304
	defb 000h,002h,0feh,07fh,040h,000h	; a30a
	defb 000h,003h,07fh,0feh,0c0h,000h	; a310
	defb 000h,002h,0ffh,07fh,040h,000h	; a316
	defb 000h,003h,07fh,0feh,0a0h,000h	; a31c
	defb 000h,006h,0ffh,07fh,060h,000h	; a322
	defb 000h,005h,07fh,07eh,0a0h,000h	; a328
	defb 000h,002h,0ffh,07fh,040h,000h	; a32e
	defb 000h,003h,07fh,0feh,0c0h,000h	; a334
	defb 000h,002h,0ffh,07fh,080h,000h	; a33a
	defb 000h,001h,07fh,0feh,080h,000h	; a340
	defb 000h,000h,0bfh,07dh,000h,000h	; a346
	defb 000h,000h,01fh,0f8h,000h,000h	; a34c
	defb 000h,000h,01fh,0f8h,000h,000h	; a352
	defb 000h,000h,01fh,0f0h,000h,000h	; a358
	defb 000h,000h,01bh,0d8h,000h,000h	; a35e
	defb 000h,000h,01fh,0f8h,000h,000h	; a364
	defb 000h,000h,01fh,0f8h,000h,000h	; a36a
	defb 000h,000h,01fh,0fch,000h,000h	; a370
	defb 000h,000h,03eh,07ch,000h,000h	; a376
	defb 000h,000h,03ch,03ch,000h,000h	; a37c
	defb 000h,000h,03ch,03ch,000h,000h	; a382
	defb 000h,000h,038h,01ch,000h,000h	; a388
	defb 000h,000h,068h,01ah,000h,000h	; a38e
	defb 000h,000h,078h,01eh,000h,000h	; a394
	defb 000h,000h,078h,01eh,000h,000h	; a39a
	defb 000h,000h,078h,01eh,000h,000h	; a3a0
	defb 000h,001h,0fah,0bfh,080h,000h	; a3a6
	defb 000h,007h,0fdh,05fh,0f0h,000h	; a3ac
	defb 000h,007h,0fah,0bfh,0f0h,000h	; a3b2
	defb 000h,005h,055h,055h,050h,000h	; a3b8
	defb 000h,000h,0aah,0aah,080h,000h	; a3be
	defb 000h,000h,000h,000h,000h,000h	; a3c4
	defb 000h,000h,000h,000h,000h,000h	; a3ca
	defb 000h,000h,000h,000h,000h,000h	; a3d0
	defb 000h,000h,000h,000h,000h,000h	; a3d6
	defb 000h,000h,000h,000h,000h,000h	; a3dc
	defb 000h,000h,000h,000h,000h,000h	; a3e2
	defb 000h,000h,000h,000h,000h,000h	; a3e8
	defb 000h,000h,000h,000h,000h,000h	; a3ee
	defb 000h,000h,000h,000h,000h,000h	; a3f4
	defb 000h,000h,000h,000h,000h,000h	; a3fa
	defb 000h,000h,000h,000h,000h,000h	; a400
	defb 000h,000h,000h,000h,000h,000h	; a406
	defb 000h,000h,000h,000h,000h,000h	; a40c
	defb 000h,000h,000h,000h,000h,000h	; a412
	defb 000h,000h,000h,000h,000h,000h	; a418
	defb 000h,000h,000h,000h,000h,000h	; a41e
	defb 000h,000h,000h,000h,000h,000h	; a424
	defb 000h,000h,000h,000h,000h,000h	; a42a
	defb 000h,000h,000h,000h,000h,000h	; a430
	defb 000h,000h,000h,000h,000h,000h	; a436
	defb 000h,000h,003h,0c0h,000h,000h	; a43c
	defb 000h,000h,007h,0e0h,000h,000h	; a442
	defb 000h,000h,00fh,0f0h,000h,000h	; a448
	defb 000h,000h,00fh,0f0h,000h,000h	; a44e
	defb 000h,000h,00fh,0f0h,000h,000h	; a454
	defb 000h,000h,03fh,0fch,000h,000h	; a45a
	defb 000h,000h,003h,0c0h,000h,000h	; a460
	defb 000h,000h,007h,0e0h,000h,000h	; a466
	defb 000h,000h,00fh,0f0h,000h,000h	; a46c
	defb 000h,000h,00fh,0f0h,000h,000h	; a472
	defb 000h,000h,00fh,0f0h,000h,000h	; a478
	defb 000h,000h,03fh,0fch,000h,000h	; a47e
	defb 000h,000h,003h,0c0h,000h,000h	; a484
	defb 000h,000h,007h,0e0h,000h,000h	; a48a
	defb 000h,000h,00fh,0f0h,000h,000h	; a490
	defb 000h,000h,00fh,0f0h,000h,000h	; a496
	defb 000h,000h,00fh,0f0h,000h,000h	; a49c
	defb 000h,000h,03fh,0fch,000h,000h	; a4a2
	defb 000h,000h,003h,0c0h,000h,000h	; a4a8
	defb 000h,000h,007h,0e0h,000h,000h	; a4ae
	defb 000h,000h,00fh,0f0h,000h,000h	; a4b4
	defb 000h,000h,00fh,0f0h,000h,000h	; a4ba
	defb 000h,000h,00fh,0f0h,000h,000h	; a4c0
	defb 000h,000h,03fh,0fch,000h,000h	; a4c6
	defb 000h,000h,003h,0c0h,000h,000h	; a4cc
	defb 000h,000h,007h,0e0h,000h,000h	; a4d2
	defb 000h,000h,00fh,0f0h,000h,000h	; a4d8
	defb 000h,000h,00fh,0f0h,000h,000h	; a4de
	defb 000h,000h,00fh,0f0h,000h,000h	; a4e4
	defb 000h,000h,03fh,0fch,000h,000h	; a4ea
	defb 000h,000h,030h,00ch,000h,000h	; a4f0
	defb 000h,000h,032h,02ch,000h,000h	; a4f6
	defb 000h,000h,030h,08ch,000h,000h	; a4fc
	defb 000h,000h,010h,008h,000h,000h	; a502
	defb 000h,000h,032h,04ch,000h,000h	; a508
	defb 000h,000h,0f9h,09fh,000h,000h	; a50e
	defb 000h,001h,0fch,03fh,080h,000h	; a514
	defb 000h,002h,0feh,07fh,040h,000h	; a51a
	defb 000h,003h,07fh,0feh,0c0h,000h	; a520
	defb 000h,002h,0ffh,07fh,040h,000h	; a526
	defb 000h,003h,07fh,0feh,0a0h,000h	; a52c
	defb 000h,006h,0ffh,07fh,060h,000h	; a532
	defb 000h,005h,07fh,07eh,0a0h,000h	; a538
	defb 000h,002h,0ffh,07fh,040h,000h	; a53e
	defb 000h,003h,07fh,0feh,0c0h,000h	; a544
	defb 000h,002h,0ffh,07fh,080h,000h	; a54a
	defb 000h,001h,07fh,0feh,080h,000h	; a550
	defb 000h,000h,0bfh,07dh,000h,000h	; a556
	defb 000h,000h,01fh,0f8h,000h,000h	; a55c
	defb 000h,000h,01fh,0f8h,000h,000h	; a562
	defb 000h,000h,01fh,0f0h,000h,000h	; a568
	defb 000h,000h,01bh,0d8h,000h,000h	; a56e
	defb 000h,000h,01fh,0f8h,000h,000h	; a574
	defb 000h,000h,01fh,0f8h,000h,000h	; a57a
	defb 000h,000h,01fh,0fch,000h,000h	; a580
	defb 000h,000h,03eh,07ch,000h,000h	; a586
	defb 000h,000h,03ch,03ch,000h,000h	; a58c
	defb 000h,000h,03ch,03ch,000h,000h	; a592
	defb 000h,000h,038h,01ch,000h,000h	; a598
	defb 000h,000h,068h,01ah,000h,000h	; a59e
	defb 000h,000h,078h,01eh,000h,000h	; a5a4
	defb 000h,000h,078h,01eh,000h,000h	; a5aa
	defb 000h,000h,078h,01eh,000h,000h	; a5b0
	defb 000h,001h,0fah,0bfh,080h,000h	; a5b6
	defb 000h,007h,0fdh,05fh,0f0h,000h	; a5bc
	defb 000h,007h,0fah,0bfh,0f0h,000h	; a5c2
	defb 000h,005h,055h,055h,050h,000h	; a5c8
	defb 000h,000h,0aah,0aah,080h,000h	; a5ce
	defb 000h,000h,000h,000h,000h,000h	; a5d4
	defb 000h,000h,000h,000h,000h,000h	; a5da
	defb 000h,000h,000h,000h,000h,000h	; a5e0
	defb 000h,000h,000h,000h,000h,000h	; a5e6
	defb 000h,000h,000h,000h,000h,000h	; a5ec
	defb 000h,000h,000h,000h,000h,000h	; a5f2
	defb 000h,000h,000h,000h,000h,000h	; a5f8
	defb 000h,000h,000h,000h,000h,000h	; a5fe
	defb 000h,000h,000h,000h,000h,000h	; a604
	defb 000h,000h,000h,000h,000h,000h	; a60a
	defb 000h,000h,000h,000h,000h,000h	; a610
	defb 000h,000h,000h,000h,000h,000h	; a616
	defb 000h,000h,000h,000h,000h,000h	; a61c
	defb 000h,000h,000h,000h,000h,000h	; a622
	defb 000h,000h,000h,000h,000h,000h	; a628
	defb 000h,000h,000h,000h,000h,000h	; a62e
	defb 000h,000h,000h,000h,000h,000h	; a634
	defb 000h,000h,000h,000h,000h,000h	; a63a
	defb 000h,000h,000h,000h,000h,000h	; a640
	defb 000h,000h,000h,000h,000h,000h	; a646
	defb 000h,000h,000h,000h,000h,000h	; a64c
	defb 000h,000h,000h,000h,000h,000h	; a652
	defb 000h,000h,000h,000h,000h,000h	; a658
	defb 000h,000h,000h,000h,000h,000h	; a65e
	defb 000h,000h,000h,000h,000h,000h	; a664
	defb 000h,000h,000h,000h,000h,000h	; a66a
	defb 000h,000h,003h,0c0h,000h,000h	; a670
	defb 000h,000h,007h,0e0h,000h,000h	; a676
	defb 000h,000h,00fh,0f0h,000h,000h	; a67c
	defb 000h,000h,00fh,0f0h,000h,000h	; a682
	defb 000h,000h,00fh,0f0h,000h,000h	; a688
	defb 000h,000h,03fh,0fch,000h,000h	; a68e
	defb 000h,000h,003h,0c0h,000h,000h	; a694
	defb 000h,000h,007h,0e0h,000h,000h	; a69a
	defb 000h,000h,00fh,0f0h,000h,000h	; a6a0
	defb 000h,000h,00fh,0f0h,000h,000h	; a6a6
	defb 000h,000h,00fh,0f0h,000h,000h	; a6ac
	defb 000h,000h,03fh,0fch,000h,000h	; a6b2
	defb 000h,000h,003h,0c0h,000h,000h	; a6b8
	defb 000h,000h,007h,0e0h,000h,000h	; a6be
	defb 000h,000h,00fh,0f0h,000h,000h	; a6c4
	defb 000h,000h,00fh,0f0h,000h,000h	; a6ca
	defb 000h,000h,00fh,0f0h,000h,000h	; a6d0
	defb 000h,000h,03fh,0fch,000h,000h	; a6d6
	defb 000h,000h,003h,0c0h,000h,000h	; a6dc
	defb 000h,000h,007h,0e0h,000h,000h	; a6e2
	defb 000h,000h,00fh,0f0h,000h,000h	; a6e8
	defb 000h,000h,00fh,0f0h,000h,000h	; a6ee
	defb 000h,000h,00fh,0f0h,000h,000h	; a6f4
	defb 000h,000h,03fh,0fch,000h,000h	; a6fa
	defb 000h,000h,030h,00ch,000h,000h	; a700
	defb 000h,000h,032h,02ch,000h,000h	; a706
	defb 000h,000h,030h,08ch,000h,000h	; a70c
	defb 000h,000h,010h,008h,000h,000h	; a712
	defb 000h,000h,032h,04ch,000h,000h	; a718
	defb 000h,000h,0f9h,09fh,000h,000h	; a71e
	defb 000h,001h,0fch,03fh,080h,000h	; a724
	defb 000h,002h,0feh,07fh,040h,000h	; a72a
	defb 000h,003h,07fh,0feh,0c0h,000h	; a730
	defb 000h,002h,0ffh,07fh,040h,000h	; a736
	defb 000h,003h,07fh,0feh,0a0h,000h	; a73c
	defb 000h,006h,0ffh,07fh,060h,000h	; a742
	defb 000h,005h,07fh,07eh,0a0h,000h	; a748
	defb 000h,002h,0ffh,07fh,040h,000h	; a74e
	defb 000h,003h,07fh,0feh,0c0h,000h	; a754
	defb 000h,002h,0ffh,07fh,080h,000h	; a75a
	defb 000h,001h,07fh,0feh,080h,000h	; a760
	defb 000h,000h,0bfh,07dh,000h,000h	; a766
	defb 000h,000h,01fh,0f8h,000h,000h	; a76c
	defb 000h,000h,01fh,0f8h,000h,000h	; a772
	defb 000h,000h,01fh,0f0h,000h,000h	; a778
	defb 000h,000h,01bh,0d8h,000h,000h	; a77e
	defb 000h,000h,01fh,0f8h,000h,000h	; a784
	defb 000h,000h,01fh,0f8h,000h,000h	; a78a
	defb 000h,000h,01fh,0fch,000h,000h	; a790
	defb 000h,000h,03eh,07ch,000h,000h	; a796
	defb 000h,000h,03ch,03ch,000h,000h	; a79c
	defb 000h,000h,03ch,03ch,000h,000h	; a7a2
	defb 000h,000h,038h,01ch,000h,000h	; a7a8
	defb 000h,000h,068h,01ah,000h,000h	; a7ae
	defb 000h,000h,078h,01eh,000h,000h	; a7b4
	defb 000h,000h,078h,01eh,000h,000h	; a7ba
	defb 000h,000h,078h,01eh,000h,000h	; a7c0
	defb 000h,001h,0fah,0bfh,080h,000h	; a7c6
	defb 000h,007h,0fdh,05fh,0f0h,000h	; a7cc
	defb 000h,007h,0fah,0bfh,0f0h,000h	; a7d2
	defb 000h,005h,055h,055h,050h,000h	; a7d8
	defb 000h,000h,0aah,0aah,080h,000h	; a7de
	defb 000h,000h,000h,000h,000h,000h	; a7e4
	defb 000h,000h,000h,000h,000h,000h	; a7ea
	defb 000h,000h,000h,000h,000h,000h	; a7f0
	defb 000h,000h,000h,000h,000h,000h	; a7f6
	defb 000h,000h,000h,000h,000h,000h	; a7fc
	defb 000h,000h,000h,000h,000h,000h	; a802
	defb 000h,000h,000h,000h,000h,000h	; a808
	defb 000h,000h,000h,000h,000h,000h	; a80e
	defb 000h,000h,000h,000h,000h,000h	; a814
	defb 000h,000h,000h,000h,000h,000h	; a81a
	defb 000h,000h,000h,000h,000h,000h	; a820
	defb 000h,000h,000h,000h,000h,000h	; a826
	defb 000h,000h,000h,000h,000h,000h	; a82c
	defb 000h,000h,000h,000h,000h,000h	; a832
	defb 000h,000h,000h,000h,000h,000h	; a838
	defb 000h,000h,000h,000h,000h,000h	; a83e
	defb 000h,000h,000h,000h,000h,000h	; a844
	defb 000h,000h,000h,000h,000h,000h	; a84a
	defb 000h,000h,000h,000h,000h,000h	; a850
	defb 000h,000h,000h,000h,000h,000h	; a856
	defb 000h,000h,000h,000h,000h,000h	; a85c
	defb 000h,000h,000h,000h,000h,000h	; a862
	defb 000h,000h,000h,000h,000h,000h	; a868
	defb 000h,000h,000h,000h,000h,000h	; a86e
	defb 000h,000h,000h,000h,000h,000h	; a874
	defb 000h,000h,000h,000h,000h,000h	; a87a
	defb 000h,000h,000h,000h,000h,000h	; a880
	defb 000h,000h,000h,000h,000h,000h	; a886
	defb 000h,000h,000h,000h,000h,000h	; a88c
	defb 000h,000h,000h,000h,000h,000h	; a892
	defb 000h,000h,000h,000h,000h,000h	; a898
	defb 000h,000h,000h,000h,000h,000h	; a89e
	defb 000h,000h,003h,0c0h,000h,000h	; a8a4
	defb 000h,000h,007h,0e0h,000h,000h	; a8aa
	defb 000h,000h,00fh,0f0h,000h,000h	; a8b0
	defb 000h,000h,00fh,0f0h,000h,000h	; a8b6
	defb 000h,000h,00fh,0f0h,000h,000h	; a8bc
	defb 000h,000h,03fh,0fch,000h,000h	; a8c2
	defb 000h,000h,003h,0c0h,000h,000h	; a8c8
	defb 000h,000h,007h,0e0h,000h,000h	; a8ce
	defb 000h,000h,00fh,0f0h,000h,000h	; a8d4
	defb 000h,000h,00fh,0f0h,000h,000h	; a8da
	defb 000h,000h,00fh,0f0h,000h,000h	; a8e0
	defb 000h,000h,03fh,0fch,000h,000h	; a8e6
	defb 000h,000h,003h,0c0h,000h,000h	; a8ec
	defb 000h,000h,007h,0e0h,000h,000h	; a8f2
	defb 000h,000h,00fh,0f0h,000h,000h	; a8f8
	defb 000h,000h,00fh,0f0h,000h,000h	; a8fe
	defb 000h,000h,00fh,0f0h,000h,000h	; a904
	defb 000h,000h,03fh,0fch,000h,000h	; a90a
	defb 000h,000h,030h,00ch,000h,000h	; a910
	defb 000h,000h,032h,02ch,000h,000h	; a916
	defb 000h,000h,030h,08ch,000h,000h	; a91c
	defb 000h,000h,010h,008h,000h,000h	; a922
	defb 000h,000h,032h,04ch,000h,000h	; a928
	defb 000h,000h,0f9h,09fh,000h,000h	; a92e
	defb 000h,001h,0fch,03fh,080h,000h	; a934
	defb 000h,002h,0feh,07fh,040h,000h	; a93a
	defb 000h,003h,07fh,0feh,0c0h,000h	; a940
	defb 000h,002h,0ffh,07fh,040h,000h	; a946
	defb 000h,003h,07fh,0feh,0a0h,000h	; a94c
	defb 000h,006h,0ffh,07fh,060h,000h	; a952
	defb 000h,005h,07fh,07eh,0a0h,000h	; a958
	defb 000h,002h,0ffh,07fh,040h,000h	; a95e
	defb 000h,003h,07fh,0feh,0c0h,000h	; a964
	defb 000h,002h,0ffh,07fh,080h,000h	; a96a
	defb 000h,001h,07fh,0feh,080h,000h	; a970
	defb 000h,000h,0bfh,07dh,000h,000h	; a976
	defb 000h,000h,01fh,0f8h,000h,000h	; a97c
	defb 000h,000h,01fh,0f8h,000h,000h	; a982
	defb 000h,000h,01fh,0f0h,000h,000h	; a988
	defb 000h,000h,01bh,0d8h,000h,000h	; a98e
	defb 000h,000h,01fh,0f8h,000h,000h	; a994
	defb 000h,000h,01fh,0f8h,000h,000h	; a99a
	defb 000h,000h,01fh,0fch,000h,000h	; a9a0
	defb 000h,000h,03eh,07ch,000h,000h	; a9a6
	defb 000h,000h,03ch,03ch,000h,000h	; a9ac
	defb 000h,000h,03ch,03ch,000h,000h	; a9b2
	defb 000h,000h,038h,01ch,000h,000h	; a9b8
	defb 000h,000h,068h,01ah,000h,000h	; a9be
	defb 000h,000h,078h,01eh,000h,000h	; a9c4
	defb 000h,000h,078h,01eh,000h,000h	; a9ca
	defb 000h,000h,078h,01eh,000h,000h	; a9d0
	defb 000h,001h,0fah,0bfh,080h,000h	; a9d6
	defb 000h,007h,0fdh,05fh,0f0h,000h	; a9dc
	defb 000h,007h,0fah,0bfh,0f0h,000h	; a9e2
	defb 000h,005h,055h,055h,050h,000h	; a9e8
	defb 000h,000h,0aah,0aah,080h,000h	; a9ee
	defb 000h,000h,000h,000h,000h,000h	; a9f4
	defb 000h,000h,000h,000h,000h,000h	; a9fa
	defb 000h,000h,000h,000h,000h,000h	; aa00
	defb 000h,000h,000h,000h,000h,000h	; aa06
	defb 000h,000h,000h,000h,000h,000h	; aa0c
	defb 000h,000h,000h,000h,000h,000h	; aa12
	defb 000h,000h,000h,000h,000h,000h	; aa18
	defb 000h,000h,000h,000h,000h,000h	; aa1e
	defb 000h,000h,000h,000h,000h,000h	; aa24
	defb 000h,000h,000h,000h,000h,000h	; aa2a
	defb 000h,000h,000h,000h,000h,000h	; aa30
	defb 000h,000h,000h,000h,000h,000h	; aa36
	defb 000h,000h,000h,000h,000h,000h	; aa3c
	defb 000h,000h,000h,000h,000h,000h	; aa42
	defb 000h,000h,000h,000h,000h,000h	; aa48
	defb 000h,000h,000h,000h,000h,000h	; aa4e
	defb 000h,000h,000h,000h,000h,000h	; aa54
	defb 000h,000h,000h,000h,000h,000h	; aa5a
	defb 000h,000h,000h,000h,000h,000h	; aa60
	defb 000h,000h,000h,000h,000h,000h	; aa66
	defb 000h,000h,000h,000h,000h,000h	; aa6c
	defb 000h,000h,000h,000h,000h,000h	; aa72
	defb 000h,000h,000h,000h,000h,000h	; aa78
	defb 000h,000h,000h,000h,000h,000h	; aa7e
	defb 000h,000h,000h,000h,000h,000h	; aa84
	defb 000h,000h,000h,000h,000h,000h	; aa8a
	defb 000h,000h,000h,000h,000h,000h	; aa90
	defb 000h,000h,000h,000h,000h,000h	; aa96
	defb 000h,000h,000h,000h,000h,000h	; aa9c
	defb 000h,000h,000h,000h,000h,000h	; aaa2
	defb 000h,000h,000h,000h,000h,000h	; aaa8
	defb 000h,000h,000h,000h,000h,000h	; aaae
	defb 000h,000h,000h,000h,000h,000h	; aab4
	defb 000h,000h,000h,000h,000h,000h	; aaba
	defb 000h,000h,000h,000h,000h,000h	; aac0
	defb 000h,000h,000h,000h,000h,000h	; aac6
	defb 000h,000h,000h,000h,000h,000h	; aacc
	defb 000h,000h,000h,000h,000h,000h	; aad2
	defb 000h,000h,003h,0c0h,000h,000h	; aad8
	defb 000h,000h,007h,0e0h,000h,000h	; aade
	defb 000h,000h,00fh,0f0h,000h,000h	; aae4
	defb 000h,000h,00fh,0f0h,000h,000h	; aaea
	defb 000h,000h,00fh,0f0h,000h,000h	; aaf0
	defb 000h,000h,03fh,0fch,000h,000h	; aaf6
	defb 000h,000h,003h,0c0h,000h,000h	; aafc
	defb 000h,000h,007h,0e0h,000h,000h	; ab02
	defb 000h,000h,00fh,0f0h,000h,000h	; ab08
	defb 000h,000h,00fh,0f0h,000h,000h	; ab0e
	defb 000h,000h,00fh,0f0h,000h,000h	; ab14
	defb 000h,000h,03fh,0fch,000h,000h	; ab1a
	defb 000h,000h,030h,00ch,000h,000h	; ab20
	defb 000h,000h,032h,02ch,000h,000h	; ab26
	defb 000h,000h,030h,08ch,000h,000h	; ab2c
	defb 000h,000h,010h,008h,000h,000h	; ab32
	defb 000h,000h,032h,04ch,000h,000h	; ab38
	defb 000h,000h,0f9h,09fh,000h,000h	; ab3e
	defb 000h,001h,0fch,03fh,080h,000h	; ab44
	defb 000h,002h,0feh,07fh,040h,000h	; ab4a
	defb 000h,003h,07fh,0feh,0c0h,000h	; ab50
	defb 000h,002h,0ffh,07fh,040h,000h	; ab56
	defb 000h,003h,07fh,0feh,0a0h,000h	; ab5c
	defb 000h,006h,0ffh,07fh,060h,000h	; ab62
	defb 000h,005h,07fh,07eh,0a0h,000h	; ab68
	defb 000h,002h,0ffh,07fh,040h,000h	; ab6e
	defb 000h,003h,07fh,0feh,0c0h,000h	; ab74
	defb 000h,002h,0ffh,07fh,080h,000h	; ab7a
	defb 000h,001h,07fh,0feh,080h,000h	; ab80
	defb 000h,000h,0bfh,07dh,000h,000h	; ab86
	defb 000h,000h,01fh,0f8h,000h,000h	; ab8c
	defb 000h,000h,01fh,0f8h,000h,000h	; ab92
	defb 000h,000h,01fh,0f0h,000h,000h	; ab98
	defb 000h,000h,01bh,0d8h,000h,000h	; ab9e
	defb 000h,000h,01fh,0f8h,000h,000h	; aba4
	defb 000h,000h,01fh,0f8h,000h,000h	; abaa
	defb 000h,000h,01fh,0fch,000h,000h	; abb0
	defb 000h,000h,03eh,07ch,000h,000h	; abb6
	defb 000h,000h,03ch,03ch,000h,000h	; abbc
	defb 000h,000h,03ch,03ch,000h,000h	; abc2
	defb 000h,000h,038h,01ch,000h,000h	; abc8
	defb 000h,000h,068h,01ah,000h,000h	; abce
	defb 000h,000h,078h,01eh,000h,000h	; abd4
	defb 000h,000h,078h,01eh,000h,000h	; abda
	defb 000h,000h,078h,01eh,000h,000h	; abe0
	defb 000h,001h,0fah,0bfh,080h,000h	; abe6
	defb 000h,007h,0fdh,05fh,0f0h,000h	; abec
	defb 000h,007h,0fah,0bfh,0f0h,000h	; abf2
	defb 000h,005h,055h,055h,050h,000h	; abf8
	defb 000h,000h,0aah,0aah,080h,000h	; abfe
	defb 000h,000h,000h,000h,000h,000h	; ac04
	defb 000h,000h,000h,000h,000h,000h	; ac0a
	defb 000h,000h,000h,000h,000h,000h	; ac10
	defb 000h,000h,000h,000h,000h,000h	; ac16
	defb 000h,000h,000h,000h,000h,000h	; ac1c
	defb 000h,000h,000h,000h,000h,000h	; ac22
	defb 000h,000h,000h,000h,000h,000h	; ac28
	defb 000h,000h,000h,000h,000h,000h	; ac2e
	defb 000h,000h,000h,000h,000h,000h	; ac34
	defb 000h,000h,000h,000h,000h,000h	; ac3a
	defb 000h,000h,000h,000h,000h,000h	; ac40
	defb 000h,000h,000h,000h,000h,000h	; ac46
	defb 000h,000h,000h,000h,000h,000h	; ac4c
	defb 000h,000h,000h,000h,000h,000h	; ac52
	defb 000h,000h,000h,000h,000h,000h	; ac58
	defb 000h,000h,000h,000h,000h,000h	; ac5e
	defb 000h,000h,000h,000h,000h,000h	; ac64
	defb 000h,000h,000h,000h,000h,000h	; ac6a
	defb 000h,000h,000h,000h,000h,000h	; ac70
	defb 000h,000h,000h,000h,000h,000h	; ac76
	defb 000h,000h,000h,000h,000h,000h	; ac7c
	defb 000h,000h,000h,000h,000h,000h	; ac82
	defb 000h,000h,000h,000h,000h,000h	; ac88
	defb 000h,000h,000h,000h,000h,000h	; ac8e
	defb 000h,000h,000h,000h,000h,000h	; ac94
	defb 000h,000h,000h,000h,000h,000h	; ac9a
	defb 000h,000h,000h,000h,000h,000h	; aca0
	defb 000h,000h,000h,000h,000h,000h	; aca6
	defb 000h,000h,000h,000h,000h,000h	; acac
	defb 000h,000h,000h,000h,000h,000h	; acb2
	defb 000h,000h,000h,000h,000h,000h	; acb8
	defb 000h,000h,000h,000h,000h,000h	; acbe
	defb 000h,000h,000h,000h,000h,000h	; acc4
	defb 000h,000h,000h,000h,000h,000h	; acca
	defb 000h,000h,000h,000h,000h,000h	; acd0
	defb 000h,000h,000h,000h,000h,000h	; acd6
	defb 000h,000h,000h,000h,000h,000h	; acdc
	defb 000h,000h,000h,000h,000h,000h	; ace2
	defb 000h,000h,000h,000h,000h,000h	; ace8
	defb 000h,000h,000h,000h,000h,000h	; acee
	defb 000h,000h,000h,000h,000h,000h	; acf4
	defb 000h,000h,000h,000h,000h,000h	; acfa
	defb 000h,000h,000h,000h,000h,000h	; ad00
	defb 000h,000h,000h,000h,000h,000h	; ad06
	defb 000h,000h,003h,0c0h,000h,000h	; ad0c
	defb 000h,000h,007h,0e0h,000h,000h	; ad12
	defb 000h,000h,00fh,0f0h,000h,000h	; ad18
	defb 000h,000h,00fh,0f0h,000h,000h	; ad1e
	defb 000h,000h,00fh,0f0h,000h,000h	; ad24
	defb 000h,000h,03fh,0fch,000h,000h	; ad2a
	defb 000h,000h,030h,00ch,000h,000h	; ad30
	defb 000h,000h,032h,02ch,000h,000h	; ad36
	defb 000h,000h,030h,08ch,000h,000h	; ad3c
	defb 000h,000h,010h,008h,000h,000h	; ad42
	defb 000h,000h,032h,04ch,000h,000h	; ad48
	defb 000h,000h,0f9h,09fh,000h,000h	; ad4e
	defb 000h,001h,0fch,03fh,080h,000h	; ad54
	defb 000h,002h,0feh,07fh,040h,000h	; ad5a
	defb 000h,003h,07fh,0feh,0c0h,000h	; ad60
	defb 000h,002h,0ffh,07fh,040h,000h	; ad66
	defb 000h,003h,07fh,0feh,0a0h,000h	; ad6c
	defb 000h,006h,0ffh,07fh,060h,000h	; ad72
	defb 000h,005h,07fh,07eh,0a0h,000h	; ad78
	defb 000h,002h,0ffh,07fh,040h,000h	; ad7e
	defb 000h,003h,07fh,0feh,0c0h,000h	; ad84
	defb 000h,002h,0ffh,07fh,080h,000h	; ad8a
	defb 000h,001h,07fh,0feh,080h,000h	; ad90
	defb 000h,000h,0bfh,07dh,000h,000h	; ad96
	defb 000h,000h,01fh,0f8h,000h,000h	; ad9c
	defb 000h,000h,01fh,0f8h,000h,000h	; ada2
	defb 000h,000h,01fh,0f0h,000h,000h	; ada8
	defb 000h,000h,01bh,0d8h,000h,000h	; adae
	defb 000h,000h,01fh,0f8h,000h,000h	; adb4
	defb 000h,000h,01fh,0f8h,000h,000h	; adba
	defb 000h,000h,01fh,0fch,000h,000h	; adc0
	defb 000h,000h,03eh,07ch,000h,000h	; adc6
	defb 000h,000h,03ch,03ch,000h,000h	; adcc
	defb 000h,000h,03ch,03ch,000h,000h	; add2
	defb 000h,000h,038h,01ch,000h,000h	; add8
	defb 000h,000h,068h,01ah,000h,000h	; adde
	defb 000h,000h,078h,01eh,000h,000h	; ade4
	defb 000h,000h,078h,01eh,000h,000h	; adea
	defb 000h,000h,078h,01eh,000h,000h	; adf0
	defb 000h,001h,0fah,0bfh,080h,000h	; adf6
	defb 000h,007h,0fdh,05fh,0f0h,000h	; adfc
	defb 000h,007h,0fah,0bfh,0f0h,000h	; ae02
	defb 000h,005h,055h,055h,050h,000h	; ae08
	defb 000h,000h,0aah,0aah,080h,000h	; ae0e
	defb 000h,000h,000h,000h,000h,000h	; ae14
	defb 000h,000h,000h,000h,000h,000h	; ae1a
	defb 000h,000h,000h,000h,000h,000h	; ae20
	defb 000h,000h,000h,000h,000h,000h	; ae26
	defb 000h,000h,000h,000h,000h,000h	; ae2c
	defb 000h,000h,000h,000h,000h,000h	; ae32
	defb 000h,000h,000h,000h,000h,000h	; ae38
	defb 000h,000h,000h,000h,000h,000h	; ae3e
	defb 000h,000h,000h,000h,000h,000h	; ae44
	defb 000h,000h,000h,000h,000h,000h	; ae4a
	defb 000h,000h,000h,000h,000h,000h	; ae50
	defb 000h,000h,000h,000h,000h,000h	; ae56
	defb 000h,000h,000h,000h,000h,000h	; ae5c
	defb 000h,000h,000h,000h,000h,000h	; ae62
	defb 000h,000h,000h,000h,000h,000h	; ae68
	defb 000h,000h,000h,000h,000h,000h	; ae6e
	defb 000h,000h,000h,000h,000h,000h	; ae74
	defb 000h,000h,000h,000h,000h,000h	; ae7a
	defb 000h,000h,000h,000h,000h,000h	; ae80
	defb 000h,000h,000h,000h,000h,000h	; ae86
	defb 000h,000h,000h,000h,000h,000h	; ae8c
	defb 000h,000h,000h,000h,000h,000h	; ae92
	defb 000h,000h,000h,000h,000h,000h	; ae98
	defb 000h,000h,000h,000h,000h,000h	; ae9e
	defb 000h,000h,000h,000h,000h,000h	; aea4
	defb 000h,000h,000h,000h,000h,000h	; aeaa
	defb 000h,000h,000h,000h,000h,000h	; aeb0
	defb 000h,000h,000h,000h,000h,000h	; aeb6
	defb 000h,000h,000h,000h,000h,000h	; aebc
	defb 000h,000h,000h,000h,000h,000h	; aec2
	defb 000h,000h,000h,000h,000h,000h	; aec8
	defb 000h,000h,000h,000h,000h,000h	; aece
	defb 000h,000h,000h,000h,000h,000h	; aed4
	defb 000h,000h,000h,000h,000h,000h	; aeda
	defb 000h,000h,000h,000h,000h,000h	; aee0
	defb 000h,000h,000h,000h,000h,000h	; aee6
	defb 000h,000h,000h,000h,000h,000h	; aeec
	defb 000h,000h,000h,040h,000h,000h	; aef2
	defb 000h,000h,000h,080h,000h,000h	; aef8
	defb 000h,000h,000h,080h,000h,000h	; aefe
	defb 000h,000h,000h,080h,000h,000h	; af04
	defb 000h,000h,001h,080h,000h,000h	; af0a
	defb 000h,000h,003h,0c0h,000h,000h	; af10
	defb 000h,000h,007h,060h,000h,000h	; af16
	defb 000h,000h,00fh,0b0h,000h,000h	; af1c
	defb 000h,000h,00fh,0f0h,000h,000h	; af22
	defb 000h,000h,00fh,0f0h,000h,000h	; af28
	defb 000h,000h,00fh,0f0h,000h,000h	; af2e
	defb 000h,000h,01dh,0f8h,000h,000h	; af34
	defb 000h,000h,03fh,0fch,000h,000h	; af3a
	defb 000h,000h,030h,00ch,000h,000h	; af40
	defb 000h,000h,032h,02ch,000h,000h	; af46
	defb 000h,000h,030h,08ch,000h,000h	; af4c
	defb 000h,000h,010h,008h,000h,000h	; af52
	defb 000h,000h,032h,04ch,000h,000h	; af58
	defb 000h,000h,0f9h,09fh,000h,000h	; af5e
	defb 000h,001h,0fch,03fh,080h,000h	; af64
	defb 000h,002h,0feh,07fh,040h,000h	; af6a
	defb 000h,003h,07fh,0feh,0c0h,000h	; af70
	defb 000h,002h,0ffh,07fh,040h,000h	; af76
	defb 000h,003h,07fh,0feh,0a0h,000h	; af7c
	defb 000h,006h,0ffh,07fh,060h,000h	; af82
	defb 000h,005h,07fh,07eh,0a0h,000h	; af88
	defb 000h,002h,0ffh,07fh,040h,000h	; af8e
	defb 000h,003h,07fh,0feh,0c0h,000h	; af94
	defb 000h,002h,0ffh,07fh,080h,000h	; af9a
	defb 000h,001h,07fh,0feh,080h,000h	; afa0
	defb 000h,000h,0bfh,07dh,000h,000h	; afa6
	defb 000h,000h,01fh,0f8h,000h,000h	; afac
	defb 000h,000h,01fh,0f8h,000h,000h	; afb2
	defb 000h,000h,01fh,0f0h,000h,000h	; afb8
	defb 000h,000h,01bh,0d8h,000h,000h	; afbe
	defb 000h,000h,01fh,0f8h,000h,000h	; afc4
	defb 000h,000h,01fh,0f8h,000h,000h	; afca
	defb 000h,000h,01fh,0fch,000h,000h	; afd0
	defb 000h,000h,03eh,07ch,000h,000h	; afd6
	defb 000h,000h,03ch,03ch,000h,000h	; afdc
	defb 000h,000h,03ch,03ch,000h,000h	; afe2
	defb 000h,000h,038h,01ch,000h,000h	; afe8
	defb 000h,000h,068h,01ah,000h,000h	; afee
	defb 000h,000h,078h,01eh,000h,000h	; aff4
	defb 000h,000h,078h,01eh,000h,000h	; affa
	defb 000h,000h,078h,01eh,000h,000h	; b000
	defb 000h,001h,0fah,0bfh,080h,000h	; b006
	defb 000h,007h,0fdh,05fh,0f0h,000h	; b00c
	defb 000h,007h,0fah,0bfh,0f0h,000h	; b012
	defb 000h,005h,055h,055h,050h,000h	; b018
	defb 000h,000h,0aah,0aah,080h,000h	; b01e
	defb 000h,000h,000h,000h,000h,000h	; b024
	defb 000h,000h,000h,000h,000h,000h	; b02a
	defb 000h,000h,000h,000h,000h,000h	; b030
	defb 000h,000h,000h,000h,000h,000h	; b036
	defb 000h,000h,000h,000h,000h,000h	; b03c
	defb 000h,000h,000h,000h,000h,000h	; b042
	defb 000h,000h,000h,000h,000h,000h	; b048
	defb 000h,000h,000h,000h,000h,000h	; b04e
	defb 000h,000h,000h,000h,000h,000h	; b054
	defb 000h,000h,000h,000h,000h,000h	; b05a
	defb 000h,000h,000h,000h,000h,000h	; b060
	defb 000h,000h,000h,000h,000h,000h	; b066
	defb 000h,000h,000h,000h,000h,000h	; b06c
	defb 000h,000h,000h,000h,000h,000h	; b072
	defb 000h,000h,000h,000h,000h,000h	; b078
	defb 000h,000h,000h,000h,000h,000h	; b07e
	defb 000h,000h,000h,000h,000h,000h	; b084
	defb 000h,000h,000h,000h,000h,000h	; b08a
	defb 000h,000h,000h,000h,000h,000h	; b090
	defb 000h,000h,000h,000h,000h,000h	; b096
	defb 000h,000h,000h,000h,000h,000h	; b09c
	defb 000h,000h,000h,000h,000h,000h	; b0a2
	defb 000h,000h,000h,000h,000h,000h	; b0a8
	defb 000h,000h,000h,000h,000h,000h	; b0ae
	defb 000h,000h,000h,000h,000h,000h	; b0b4
	defb 000h,000h,000h,000h,000h,000h	; b0ba
	defb 000h,000h,000h,000h,000h,000h	; b0c0
	defb 000h,000h,000h,000h,000h,000h	; b0c6
	defb 000h,000h,000h,000h,000h,000h	; b0cc
	defb 000h,000h,000h,000h,000h,000h	; b0d2
	defb 000h,000h,000h,000h,000h,000h	; b0d8
	defb 000h,000h,000h,000h,000h,000h	; b0de
	defb 000h,000h,000h,000h,000h,000h	; b0e4
	defb 000h,000h,000h,000h,000h,000h	; b0ea
	defb 000h,000h,000h,000h,000h,000h	; b0f0
	defb 000h,000h,000h,000h,000h,000h	; b0f6
	defb 000h,000h,000h,000h,000h,000h	; b0fc
	defb 000h,000h,000h,060h,000h,000h	; b102
	defb 000h,000h,008h,0a0h,000h,000h	; b108
	defb 000h,000h,014h,0a0h,000h,000h	; b10e
	defb 000h,000h,03fh,0c0h,000h,000h	; b114
	defb 000h,000h,002h,040h,000h,000h	; b11a
	defb 000h,000h,007h,0e0h,000h,000h	; b120
	defb 000h,000h,00ah,010h,000h,000h	; b126
	defb 000h,000h,00bh,0d0h,000h,000h	; b12c
	defb 000h,000h,008h,050h,000h,000h	; b132
	defb 000h,000h,00bh,0d0h,000h,000h	; b138
	defb 000h,000h,004h,020h,000h,000h	; b13e
	defb 000h,000h,01fh,0f8h,000h,000h	; b144
	defb 000h,000h,03fh,0fch,000h,000h	; b14a
	defb 000h,000h,030h,00ch,000h,000h	; b150
	defb 000h,000h,032h,02ch,000h,000h	; b156
	defb 000h,000h,030h,08ch,000h,000h	; b15c
	defb 000h,000h,010h,008h,000h,000h	; b162
	defb 000h,000h,032h,04ch,000h,000h	; b168
	defb 000h,000h,0f9h,09fh,000h,000h	; b16e
	defb 000h,001h,0fch,03fh,080h,000h	; b174
	defb 000h,002h,0feh,07fh,040h,000h	; b17a
	defb 000h,003h,07fh,0feh,0c0h,000h	; b180
	defb 000h,002h,0ffh,07fh,040h,000h	; b186
	defb 000h,003h,07fh,0feh,0a0h,000h	; b18c
	defb 000h,006h,0ffh,07fh,060h,000h	; b192
	defb 000h,005h,07fh,07eh,0a0h,000h	; b198
	defb 000h,002h,0ffh,07fh,040h,000h	; b19e
	defb 000h,003h,07fh,0feh,0c0h,000h	; b1a4
	defb 000h,002h,0ffh,07fh,080h,000h	; b1aa
	defb 000h,001h,07fh,0feh,080h,000h	; b1b0
	defb 000h,000h,0bfh,07dh,000h,000h	; b1b6
	defb 000h,000h,01fh,0f8h,000h,000h	; b1bc
	defb 000h,000h,01fh,0f8h,000h,000h	; b1c2
	defb 000h,000h,01fh,0f0h,000h,000h	; b1c8
	defb 000h,000h,01bh,0d8h,000h,000h	; b1ce
	defb 000h,000h,01fh,0f8h,000h,000h	; b1d4
	defb 000h,000h,01fh,0f8h,000h,000h	; b1da
	defb 000h,000h,01fh,0fch,000h,000h	; b1e0
	defb 000h,000h,03eh,07ch,000h,000h	; b1e6
	defb 000h,000h,03ch,03ch,000h,000h	; b1ec
	defb 000h,000h,03ch,03ch,000h,000h	; b1f2
	defb 000h,000h,038h,01ch,000h,000h	; b1f8
	defb 000h,000h,068h,01ah,000h,000h	; b1fe
	defb 000h,000h,078h,01eh,000h,000h	; b204
	defb 000h,000h,078h,01eh,000h,000h	; b20a
	defb 000h,000h,078h,01eh,000h,000h	; b210
	defb 000h,001h,0fah,0bfh,080h,000h	; b216
	defb 000h,007h,0fdh,05fh,0f0h,000h	; b21c
	defb 000h,007h,0fah,0bfh,0f0h,000h	; b222
	defb 000h,005h,055h,055h,050h,000h	; b228
	defb 000h,000h,0aah,0aah,080h,000h	; b22e
	defb 000h,000h,000h,000h,000h,000h	; b234
	defb 000h,000h,000h,000h,000h,000h	; b23a
	defb 000h,000h,000h,000h,000h,000h	; b240
	defb 000h,000h,003h,0e0h,000h,000h	; b246
	defb 000h,000h,00fh,0ech,000h,000h	; b24c
	defb 000h,000h,00fh,0ech,000h,000h	; b252
	defb 000h,000h,01fh,0ech,000h,000h	; b258
	defb 000h,000h,018h,00ch,000h,000h	; b25e
	defb 000h,000h,01ah,014h,000h,000h	; b264
	defb 000h,000h,019h,024h,000h,000h	; b26a
	defb 000h,000h,018h,004h,000h,000h	; b270
	defb 000h,000h,008h,004h,000h,000h	; b276
	defb 000h,000h,004h,0c8h,000h,000h	; b27c
	defb 000h,000h,007h,0f8h,000h,000h	; b282
	defb 000h,000h,004h,008h,000h,000h	; b288
	defb 000h,000h,004h,008h,000h,000h	; b28e
	defb 000h,000h,012h,00ah,000h,000h	; b294
	defb 000h,000h,025h,0d1h,080h,000h	; b29a
	defb 000h,000h,064h,0c9h,0e0h,000h	; b2a0
	defb 000h,000h,0e4h,0c9h,0f0h,000h	; b2a6
	defb 000h,001h,0e4h,0c9h,0fch,000h	; b2ac
	defb 000h,003h,0f8h,0a7h,0feh,000h	; b2b2
	defb 000h,007h,0fch,0afh,0ffh,000h	; b2b8
	defb 000h,00fh,0edh,00bh,0ffh,080h	; b2be
	defb 000h,00fh,0cah,019h,0ffh,080h	; b2c4
	defb 000h,01fh,0cah,019h,0dfh,080h	; b2ca
	defb 000h,01fh,0cbh,029h,0cfh,0c0h	; b2d0
	defb 000h,01fh,0cdh,0c9h,0cfh,0c0h	; b2d6
	defb 000h,01fh,0cah,089h,0cfh,0c0h	; b2dc
	defb 000h,01fh,0cdh,089h,0cfh,0c0h	; b2e2
	defb 000h,01fh,0eah,08bh,0c7h,0c0h	; b2e8
	defb 000h,01fh,0edh,08bh,0c7h,0c0h	; b2ee
	defb 000h,0ffh,0eah,08bh,0c7h,0e0h	; b2f4
	defb 000h,05fh,0edh,08bh,0c7h,0e0h	; b2fa
	defb 000h,033h,07ah,08fh,0c7h,0e0h	; b300
	defb 000h,01ch,0fdh,04fh,0c7h,0e0h	; b306
	defb 000h,009h,0fah,0cfh,0c7h,080h	; b30c
	defb 000h,01fh,0fdh,04fh,0c9h,0f0h	; b312
	defb 000h,020h,0fah,0cfh,0c7h,0f8h	; b318
	defb 000h,03fh,0fdh,04fh,0c9h,0e8h	; b31e
	defb 000h,020h,0fah,0cfh,094h,054h	; b324
	defb 000h,03eh,0fdh,08fh,0a6h,04ah	; b32a
	defb 000h,031h,0fah,089h,04eh,028h	; b330
	defb 000h,043h,0ffh,0f1h,09ch,024h	; b336
	defb 000h,088h,0fah,035h,0f0h,014h	; b33c
	defb 000h,09eh,0fbh,0fdh,0e0h,000h	; b342
	defb 001h,018h,07bh,0fch,0e0h,000h	; b348
	defb 001h,01eh,07bh,0feh,0c0h,000h	; b34e
	defb 000h,08ah,077h,07eh,0c0h,000h	; b354
	defb 000h,09eh,0f7h,07eh,000h,000h	; b35a
	defb 000h,041h,0f7h,07eh,0c0h,000h	; b360
	defb 000h,03fh,0f7h,07eh,0c0h,000h	; b366
	defb 000h,001h,0efh,07eh,0c0h,000h	; b36c
	defb 000h,001h,0efh,07eh,0c0h,000h	; b372
	defb 000h,001h,0efh,07eh,000h,000h	; b378
	defb 000h,000h,0dfh,07fh,000h,000h	; b37e
	defb 000h,000h,07fh,07fh,000h,000h	; b384
	defb 000h,000h,07fh,07fh,000h,000h	; b38a
	defb 000h,000h,07fh,03fh,000h,000h	; b390
	defb 000h,000h,07eh,03fh,000h,000h	; b396
	defb 000h,000h,07eh,03fh,000h,000h	; b39c
	defb 000h,000h,03eh,03fh,000h,000h	; b3a2
	defb 000h,000h,03eh,03eh,000h,000h	; b3a8
	defb 000h,000h,03eh,03eh,000h,000h	; b3ae
	defb 000h,000h,03eh,03eh,000h,000h	; b3b4
	defb 000h,000h,03eh,03eh,000h,000h	; b3ba
	defb 000h,000h,03eh,03eh,000h,000h	; b3c0
	defb 000h,000h,03eh,03eh,000h,000h	; b3c6
	defb 000h,000h,03eh,03eh,000h,000h	; b3cc
	defb 000h,000h,03eh,03eh,000h,000h	; b3d2
	defb 000h,000h,03eh,03eh,000h,000h	; b3d8
	defb 000h,000h,03eh,03eh,000h,000h	; b3de
	defb 000h,000h,03ch,01eh,000h,000h	; b3e4
	defb 000h,000h,036h,02ah,000h,000h	; b3ea
	defb 000h,000h,03eh,03eh,000h,000h	; b3f0
	defb 000h,000h,03ah,02eh,000h,000h	; b3f6
	defb 000h,000h,03ah,02eh,000h,000h	; b3fc
	defb 000h,000h,03ah,02eh,000h,000h	; b402
	defb 000h,000h,03ah,0aeh,000h,000h	; b408
	defb 000h,000h,0fbh,06eh,040h,000h	; b40e
	defb 000h,00bh,07ah,0ach,0a0h,000h	; b414
	defb 000h,01ch,0ffh,074h,0d4h,000h	; b41a
	defb 000h,0b1h,0feh,0b8h,06ah,000h	; b420
	defb 001h,043h,0ddh,078h,035h,000h	; b426
	defb 002h,0bfh,0aah,0ach,02ah,080h	; b42c
	defb 005h,055h,055h,057h,0f5h,000h	; b432
	defb 002h,0aah,0aah,0aah,0aah,000h	; b438
	defb 001h,055h,055h,055h,050h,000h	; b43e
	defb 000h,000h,000h,000h,000h,000h	; b444
	defb 000h,000h,000h,000h,000h,000h	; b44a
	defb 000h,000h,000h,000h,000h,000h	; b450
	defb 000h,000h,003h,0e0h,000h,000h	; b456
	defb 000h,000h,00fh,0ech,000h,000h	; b45c
	defb 000h,000h,00fh,0ech,000h,000h	; b462
	defb 000h,000h,01fh,0ech,000h,000h	; b468
	defb 000h,000h,018h,00ch,000h,000h	; b46e
	defb 000h,000h,01ah,014h,000h,000h	; b474
	defb 000h,000h,019h,024h,000h,000h	; b47a
	defb 000h,000h,018h,004h,000h,000h	; b480
	defb 000h,000h,008h,004h,000h,000h	; b486
	defb 000h,000h,004h,0c8h,000h,000h	; b48c
	defb 000h,000h,007h,0f8h,000h,000h	; b492
	defb 000h,000h,004h,008h,000h,000h	; b498
	defb 000h,000h,004h,008h,000h,000h	; b49e
	defb 000h,000h,012h,00ah,000h,000h	; b4a4
	defb 000h,000h,025h,0d1h,000h,000h	; b4aa
	defb 000h,000h,064h,0c9h,080h,000h	; b4b0
	defb 000h,001h,0e4h,0c9h,0c0h,000h	; b4b6
	defb 000h,003h,0e4h,0c9h,0e0h,000h	; b4bc
	defb 000h,007h,0f8h,0a7h,0f0h,000h	; b4c2
	defb 000h,00fh,0fch,0afh,0f8h,000h	; b4c8
	defb 000h,01fh,0edh,00bh,0f8h,000h	; b4ce
	defb 000h,01fh,0cah,019h,0fch,000h	; b4d4
	defb 000h,01fh,0cah,019h,0fch,000h	; b4da
	defb 000h,01fh,0cbh,029h,0feh,000h	; b4e0
	defb 000h,01fh,0cdh,0c9h,0feh,000h	; b4e6
	defb 000h,01fh,0cah,089h,07eh,000h	; b4ec
	defb 000h,01fh,0cdh,089h,07eh,000h	; b4f2
	defb 000h,01dh,0eah,08bh,07eh,000h	; b4f8
	defb 000h,01dh,0edh,08bh,07eh,000h	; b4fe
	defb 000h,01dh,0eah,08bh,07eh,000h	; b504
	defb 000h,01dh,0edh,08bh,07eh,000h	; b50a
	defb 000h,01dh,0fah,08fh,0beh,000h	; b510
	defb 000h,01dh,0fdh,04fh,0bch,000h	; b516
	defb 000h,01dh,0fah,0cfh,01ch,000h	; b51c
	defb 000h,01fh,0fdh,04eh,0ach,000h	; b522
	defb 000h,00fh,0fah,0ceh,044h,000h	; b528
	defb 000h,00fh,0fdh,04eh,004h,000h	; b52e
	defb 000h,00fh,0fah,0cdh,00ch,000h	; b534
	defb 000h,00fh,0fdh,08dh,09ch,000h	; b53a
	defb 000h,007h,0fah,089h,0fch,000h	; b540
	defb 000h,007h,0ffh,0f1h,08ch,000h	; b546
	defb 000h,007h,0fah,034h,0f8h,000h	; b54c
	defb 000h,001h,0fbh,0fdh,078h,000h	; b552
	defb 000h,001h,0fbh,0fdh,0e0h,000h	; b558
	defb 000h,001h,0fbh,0feh,0c0h,000h	; b55e
	defb 000h,001h,0f7h,07eh,0c0h,000h	; b564
	defb 000h,001h,0f7h,07eh,000h,000h	; b56a
	defb 000h,001h,0f7h,07eh,0c0h,000h	; b570
	defb 000h,001h,0f7h,07eh,0c0h,000h	; b576
	defb 000h,001h,0efh,07eh,0c0h,000h	; b57c
	defb 000h,001h,0efh,07eh,0c0h,000h	; b582
	defb 000h,001h,0efh,07eh,000h,000h	; b588
	defb 000h,000h,0dfh,07fh,000h,000h	; b58e
	defb 000h,000h,07fh,07fh,000h,000h	; b594
	defb 000h,000h,07fh,07fh,000h,000h	; b59a
	defb 000h,000h,07fh,03fh,000h,000h	; b5a0
	defb 000h,000h,07eh,03fh,000h,000h	; b5a6
	defb 000h,000h,07eh,03fh,000h,000h	; b5ac
	defb 000h,000h,03eh,03fh,000h,000h	; b5b2
	defb 000h,000h,03eh,03eh,000h,000h	; b5b8
	defb 000h,000h,03eh,03eh,000h,000h	; b5be
	defb 000h,000h,03eh,03eh,000h,000h	; b5c4
	defb 000h,000h,03eh,03eh,000h,000h	; b5ca
	defb 000h,000h,03eh,03eh,000h,000h	; b5d0
	defb 000h,000h,03eh,03eh,000h,000h	; b5d6
	defb 000h,000h,03eh,03eh,000h,000h	; b5dc
	defb 000h,000h,03eh,03eh,000h,000h	; b5e2
	defb 000h,000h,03eh,03eh,000h,000h	; b5e8
	defb 000h,000h,03eh,03eh,000h,000h	; b5ee
	defb 000h,000h,03ch,01eh,000h,000h	; b5f4
	defb 000h,000h,036h,02ah,000h,000h	; b5fa
	defb 000h,000h,03eh,03eh,000h,000h	; b600
	defb 000h,000h,03ah,02eh,000h,000h	; b606
	defb 000h,000h,03ah,02eh,000h,000h	; b60c
	defb 000h,000h,03ah,02eh,000h,000h	; b612
	defb 000h,000h,03ah,0aeh,000h,000h	; b618
	defb 000h,000h,0fbh,06eh,040h,000h	; b61e
	defb 000h,00bh,07ah,0ach,0a0h,000h	; b624
	defb 000h,01ch,0ffh,074h,0d4h,000h	; b62a
	defb 000h,0b1h,0feh,0b8h,06ah,000h	; b630
	defb 001h,043h,0ddh,078h,035h,000h	; b636
	defb 002h,0bfh,0aah,0ach,02ah,080h	; b63c
	defb 005h,055h,055h,057h,0f5h,000h	; b642
	defb 002h,0aah,0aah,0aah,0aah,000h	; b648
	defb 001h,055h,055h,055h,050h,000h	; b64e
	defb 000h,000h,000h,000h,000h,000h	; b654
	defb 000h,000h,000h,000h,000h,000h	; b65a
	defb 000h,000h,000h,000h,000h,000h	; b660
	defb 000h,000h,000h,000h,000h,000h	; b666
	defb 000h,000h,000h,000h,000h,000h	; b66c
	defb 000h,000h,000h,000h,000h,000h	; b672
	defb 000h,000h,000h,000h,000h,000h	; b678
	defb 000h,000h,000h,000h,000h,000h	; b67e
	defb 000h,000h,000h,000h,000h,000h	; b684
	defb 000h,000h,000h,000h,000h,000h	; b68a
	defb 000h,000h,000h,000h,000h,000h	; b690
	defb 000h,000h,000h,000h,000h,000h	; b696
	defb 000h,000h,000h,000h,000h,000h	; b69c
	defb 000h,000h,000h,000h,000h,000h	; b6a2
	defb 000h,000h,000h,000h,000h,000h	; b6a8
	defb 000h,000h,000h,000h,000h,000h	; b6ae
	defb 000h,000h,000h,000h,000h,000h	; b6b4
	defb 000h,000h,000h,000h,000h,000h	; b6ba
	defb 000h,000h,000h,000h,000h,000h	; b6c0
	defb 000h,000h,000h,000h,000h,000h	; b6c6
	defb 000h,000h,000h,000h,000h,000h	; b6cc
	defb 000h,000h,000h,000h,000h,000h	; b6d2
	defb 000h,000h,000h,000h,000h,000h	; b6d8
	defb 000h,000h,000h,000h,000h,000h	; b6de
	defb 000h,000h,000h,000h,000h,000h	; b6e4
	defb 000h,000h,000h,000h,000h,000h	; b6ea
	defb 000h,000h,000h,000h,000h,000h	; b6f0
	defb 000h,000h,000h,000h,000h,000h	; b6f6
	defb 000h,000h,000h,002h,000h,000h	; b6fc
	defb 000h,000h,002h,000h,000h,000h	; b702
	defb 000h,000h,000h,044h,000h,000h	; b708
	defb 000h,000h,020h,020h,030h,000h	; b70e
	defb 000h,000h,058h,000h,040h,000h	; b714
	defb 000h,000h,020h,000h,000h,000h	; b71a
	defb 000h,000h,000h,000h,000h,000h	; b720
	defb 000h,000h,000h,000h,000h,000h	; b726
	defb 000h,000h,000h,03fh,000h,000h	; b72c
	defb 000h,000h,000h,07fh,040h,000h	; b732
	defb 000h,000h,000h,0ffh,040h,000h	; b738
	defb 000h,000h,07eh,0ffh,05ch,000h	; b73e
	defb 000h,001h,0feh,0ffh,05fh,000h	; b744
	defb 000h,003h,0feh,0ffh,05fh,0c0h	; b74a
	defb 000h,007h,0feh,0ffh,0dfh,0e0h	; b750
	defb 000h,00fh,0efh,07fh,0bfh,0f8h	; b756
	defb 000h,01fh,0cfh,0a4h,0bfh,0fch	; b75c
	defb 000h,03fh,08fh,0aeh,0ffh,0feh	; b762
	defb 000h,07fh,00fh,0e0h,0fch,0feh	; b768
	defb 000h,07eh,00fh,0dfh,07ch,07ch	; b76e
	defb 000h,0fch,00fh,0e4h,07ch,019h	; b774
	defb 000h,0fch,00fh,0d4h,07ch,001h	; b77a
	defb 000h,0fch,00fh,0eah,07ch,009h	; b780
	defb 001h,0f8h,00fh,0d6h,07ch,0c5h	; b786
	defb 001h,0f8h,00fh,0eah,07ch,035h	; b78c
	defb 01ch,058h,00fh,0d6h,07ch,00bh	; b792
	defb 003h,048h,00fh,0eah,07ch,077h	; b798
	defb 07dh,056h,00fh,0d6h,07ch,00dh	; b79e
	defb 002h,0b8h,00fh,0ech,07ch,000h	; b7a4
	defb 001h,0f8h,00fh,0d4h,07ch,000h	; b7aa
	defb 000h,0b0h,06fh,0ech,07ch,000h	; b7b0
	defb 000h,000h,0ffh,0bfh,0fch,000h	; b7b6
	defb 000h,001h,0ffh,0b1h,0feh,000h	; b7bc
	defb 000h,01bh,0f7h,0ffh,0ffh,080h	; b7c2
	defb 000h,03bh,0b0h,07fh,0ffh,0ceh	; b7c8
	defb 007h,0ffh,0ffh,0ffh,0ffh,0f1h	; b7ce
	defb 008h,019h,0ffh,0ffh,0ffh,0e1h	; b7d4
	defb 008h,009h,0ffh,080h,07fh,0c1h	; b7da
	defb 008h,007h,0ffh,0f1h,0ffh,083h	; b7e0
	defb 006h,003h,0ffh,0e0h,0ffh,0c4h	; b7e6
	defb 001h,086h,0fbh,080h,03fh,068h	; b7ec
	defb 000h,06dh,038h,000h,00ch,0b0h	; b7f2
	defb 000h,002h,010h,000h,008h,040h	; b7f8
	defb 000h,001h,020h,000h,008h,080h	; b7fe
	defb 000h,000h,0c0h,000h,005h,000h	; b804
	defb 000h,000h,000h,000h,002h,000h	; b80a
	defb 000h,000h,000h,000h,000h,000h	; b810
	defb 000h,000h,000h,000h,000h,000h	; b816
	defb 000h,000h,000h,000h,000h,000h	; b81c
	defb 000h,000h,015h,050h,000h,000h	; b822
	defb 000h,000h,0aah,0aah,000h,000h	; b828
	defb 000h,001h,055h,055h,040h,000h	; b82e
	defb 000h,002h,0aah,0aah,0a0h,000h	; b834
	defb 000h,005h,055h,055h,050h,000h	; b83a
	defb 000h,002h,0aah,0aah,0a0h,000h	; b840
	defb 000h,001h,055h,055h,040h,000h	; b846
	defb 000h,000h,0aah,0aah,000h,000h	; b84c
	defb 000h,000h,000h,000h,000h,000h	; b852
	defb 000h,000h,000h,000h,000h,000h	; b858
	defb 000h,000h,000h,000h,000h,000h	; b85e
	defb 000h,000h,000h,000h,000h,000h	; b864
	defb 000h,000h,000h,000h,000h,000h	; b86a
	defb 000h,000h,000h,000h,000h,000h	; b870
	defb 000h,000h,000h,000h,000h,000h	; b876
	defb 000h,000h,000h,000h,000h,000h	; b87c
	defb 000h,000h,000h,000h,000h,000h	; b882
	defb 000h,000h,000h,000h,000h,000h	; b888
	defb 000h,000h,000h,000h,000h,000h	; b88e
	defb 000h,000h,000h,000h,000h,000h	; b894
	defb 000h,000h,000h,000h,000h,000h	; b89a
	defb 000h,000h,000h,000h,000h,000h	; b8a0
	defb 000h,000h,000h,000h,000h,000h	; b8a6
	defb 000h,000h,000h,000h,000h,000h	; b8ac
	defb 000h,000h,000h,000h,000h,000h	; b8b2
	defb 000h,000h,000h,000h,000h,000h	; b8b8
	defb 000h,000h,000h,000h,000h,000h	; b8be
	defb 000h,000h,000h,000h,000h,000h	; b8c4
	defb 000h,000h,000h,000h,000h,000h	; b8ca
	defb 000h,000h,000h,000h,000h,000h	; b8d0
	defb 000h,000h,000h,000h,000h,000h	; b8d6
	defb 000h,000h,000h,000h,000h,000h	; b8dc
	defb 000h,000h,000h,000h,000h,000h	; b8e2
	defb 000h,000h,000h,000h,000h,000h	; b8e8
	defb 000h,000h,000h,000h,000h,000h	; b8ee
	defb 000h,000h,000h,000h,000h,000h	; b8f4
	defb 000h,000h,000h,000h,000h,000h	; b8fa
	defb 000h,000h,000h,000h,000h,000h	; b900
	defb 000h,000h,000h,000h,000h,000h	; b906
	defb 000h,000h,000h,000h,000h,000h	; b90c
	defb 000h,000h,000h,000h,000h,000h	; b912
	defb 000h,000h,000h,000h,000h,000h	; b918
	defb 000h,000h,000h,000h,000h,000h	; b91e
	defb 000h,000h,000h,000h,000h,000h	; b924
	defb 000h,000h,000h,000h,000h,000h	; b92a
	defb 000h,000h,000h,000h,000h,000h	; b930
	defb 000h,000h,000h,000h,000h,000h	; b936
	defb 000h,000h,000h,000h,000h,000h	; b93c
	defb 000h,000h,000h,000h,000h,000h	; b942
	defb 000h,000h,000h,000h,000h,000h	; b948
	defb 000h,000h,000h,000h,000h,000h	; b94e
	defb 000h,000h,000h,000h,000h,000h	; b954
	defb 000h,000h,000h,000h,000h,000h	; b95a
	defb 000h,000h,000h,000h,000h,000h	; b960
	defb 000h,000h,000h,000h,000h,000h	; b966
	defb 000h,000h,000h,000h,000h,000h	; b96c
	defb 000h,000h,000h,000h,000h,000h	; b972
	defb 000h,000h,000h,000h,000h,000h	; b978
	defb 000h,000h,000h,000h,000h,000h	; b97e
	defb 000h,000h,000h,000h,000h,000h	; b984
	defb 000h,000h,000h,000h,000h,000h	; b98a
	defb 000h,000h,000h,000h,000h,000h	; b990
	defb 000h,000h,000h,000h,000h,000h	; b996
	defb 000h,000h,000h,000h,000h,000h	; b99c
	defb 000h,000h,000h,000h,000h,000h	; b9a2
	defb 000h,000h,000h,000h,000h,000h	; b9a8
	defb 000h,000h,000h,000h,000h,000h	; b9ae
	defb 000h,000h,000h,000h,000h,000h	; b9b4
	defb 000h,000h,000h,000h,000h,000h	; b9ba
	defb 000h,000h,000h,000h,000h,000h	; b9c0
	defb 000h,000h,000h,000h,000h,000h	; b9c6
	defb 000h,000h,000h,000h,000h,000h	; b9cc
	defb 000h,000h,000h,000h,000h,000h	; b9d2
	defb 000h,000h,000h,000h,000h,000h	; b9d8
	defb 000h,000h,000h,000h,000h,000h	; b9de
	defb 000h,000h,000h,000h,000h,000h	; b9e4
	defb 000h,000h,000h,000h,000h,000h	; b9ea
	defb 000h,000h,000h,000h,000h,000h	; b9f0
	defb 000h,000h,000h,000h,000h,000h	; b9f6
	defb 000h,000h,000h,000h,000h,000h	; b9fc
	defb 000h,000h,000h,0feh,000h,000h	; ba02
	defb 000h,000h,001h,0fbh,000h,000h	; ba08
	defb 000h,000h,007h,0fbh,0e0h,000h	; ba0e
	defb 000h,000h,00fh,013h,0f0h,000h	; ba14
	defb 000h,000h,03fh,0d7h,0f8h,006h	; ba1a
	defb 000h,000h,07fh,0ffh,0fch,019h	; ba20
	defb 007h,0e0h,0fch,0cch,03eh,031h	; ba26
	defb 008h,019h,0ffh,0ffh,0ffh,061h	; ba2c
	defb 008h,00fh,0ffh,0efh,0ffh,0c1h	; ba32
	defb 008h,007h,0ffh,0efh,0ffh,081h	; ba38
	defb 006h,003h,0ffh,0ffh,0feh,0c2h	; ba3e
	defb 001h,086h,0feh,000h,0fdh,06ch	; ba44
	defb 002h,0edh,03fh,0ffh,0f8h,0b8h	; ba4a
	defb 001h,052h,015h,0ffh,078h,050h	; ba50
	defb 000h,0ach,02ah,0feh,0b8h,0a8h	; ba56
	defb 000h,056h,075h,055h,05dh,050h	; ba5c
	defb 000h,02bh,0eah,002h,0aeh,0a0h	; ba62
	defb 000h,015h,050h,000h,055h,040h	; ba68
	defb 000h,000h,000h,000h,000h,000h	; ba6e
	defb 000h,000h,000h,000h,000h,000h	; ba74
	defb 000h,000h,000h,000h,000h,000h	; ba7a

; ----------------------------------------------------------------------
; DATOS puerta_cerrada: La puerta cerrada: 88 lineas de 7 bytes
;   0xba80..0xbce8  (616 bytes)
DATA_puerta_cerrada:
	defb 000h,000h,000h,000h,000h,000h,000h	; ba80
	defb 000h,000h,000h,000h,000h,000h,000h	; ba87
	defb 000h,000h,000h,000h,000h,000h,000h	; ba8e
	defb 000h,000h,000h,000h,000h,000h,000h	; ba95
	defb 000h,000h,000h,000h,000h,000h,000h	; ba9c
	defb 000h,000h,000h,000h,000h,000h,000h	; baa3
	defb 000h,03fh,0ffh,0ffh,0ffh,0fch,000h	; baaa
	defb 000h,020h,000h,000h,000h,00ch,000h	; bab1
	defb 000h,010h,000h,000h,000h,014h,000h	; bab8
	defb 000h,028h,000h,000h,000h,024h,000h	; babf
	defb 000h,014h,000h,000h,000h,044h,000h	; bac6
	defb 000h,02ah,007h,0ffh,0ffh,084h,000h	; bacd
	defb 000h,015h,000h,000h,000h,084h,000h	; bad4
	defb 000h,02ah,000h,000h,000h,084h,000h	; badb
	defb 000h,015h,000h,000h,000h,084h,000h	; bae2
	defb 000h,02ah,000h,000h,000h,084h,00fh	; bae9
	defb 000h,015h,000h,000h,000h,084h,008h	; baf0
	defb 000h,02ah,000h,000h,000h,084h,00ah	; baf7
	defb 000h,015h,000h,000h,000h,084h,00ah	; bafe
	defb 000h,02ah,000h,000h,000h,084h,008h	; bb05
	defb 000h,015h,000h,000h,000h,004h,008h	; bb0c
	defb 000h,02ah,000h,000h,000h,004h,008h	; bb13
	defb 000h,015h,0ffh,0ffh,0ffh,0c4h,008h	; bb1a
	defb 000h,02bh,0ffh,0ffh,0ffh,0e4h,00ah	; bb21
	defb 000h,017h,0ffh,0ffh,0ffh,0f4h,00ah	; bb28
	defb 000h,02fh,0ffh,0ffh,0ffh,0fch,008h	; bb2f
	defb 000h,03fh,0ffh,0ffh,0ffh,0fch,00fh	; bb36
	defb 000h,000h,000h,000h,000h,000h,000h	; bb3d
	defb 000h,000h,000h,000h,000h,000h,000h	; bb44
	defb 000h,03fh,0ffh,0ffh,0ffh,0f8h,000h	; bb4b
	defb 000h,010h,000h,000h,000h,018h,000h	; bb52
	defb 000h,028h,000h,000h,000h,028h,000h	; bb59
	defb 000h,014h,000h,000h,000h,048h,000h	; bb60
	defb 000h,02ah,000h,000h,000h,088h,000h	; bb67
	defb 000h,015h,01fh,0ffh,0ffh,008h,000h	; bb6e
	defb 000h,02ah,000h,000h,001h,008h,000h	; bb75
	defb 000h,015h,000h,000h,001h,008h,000h	; bb7c
	defb 000h,02ah,000h,000h,001h,008h,000h	; bb83
	defb 000h,015h,000h,000h,001h,008h,000h	; bb8a
	defb 000h,02ah,000h,000h,001h,008h,000h	; bb91
	defb 07fh,095h,000h,000h,001h,008h,000h	; bb98
	defb 040h,0aah,000h,000h,001h,008h,000h	; bb9f
	defb 040h,095h,000h,000h,001h,008h,000h	; bba6
	defb 04ch,0aah,000h,000h,001h,008h,000h	; bbad
	defb 052h,095h,000h,000h,000h,008h,000h	; bbb4
	defb 052h,0abh,0ffh,0ffh,0ffh,008h,000h	; bbbb
	defb 052h,097h,0ffh,0ffh,0ffh,088h,000h	; bbc2
	defb 04ch,0afh,0ffh,0ffh,0ffh,0c8h,000h	; bbc9
	defb 040h,09fh,0ffh,0ffh,0ffh,0e8h,000h	; bbd0
	defb 04ch,0bfh,0ffh,0ffh,0ffh,0f8h,000h	; bbd7
	defb 04ch,080h,000h,000h,000h,000h,000h	; bbde
	defb 044h,080h,000h,000h,000h,000h,000h	; bbe5
	defb 044h,080h,000h,000h,000h,000h,000h	; bbec
	defb 040h,080h,000h,000h,000h,000h,000h	; bbf3
	defb 040h,080h,000h,000h,000h,000h,000h	; bbfa
	defb 07fh,080h,000h,000h,000h,000h,000h	; bc01
	defb 000h,000h,000h,000h,000h,000h,000h	; bc08
	defb 005h,0ffh,0ffh,0ffh,0ffh,0ffh,080h	; bc0f
	defb 002h,000h,000h,000h,000h,001h,080h	; bc16
	defb 005h,000h,000h,000h,000h,002h,080h	; bc1d
	defb 002h,080h,000h,000h,000h,004h,080h	; bc24
	defb 005h,043h,0ffh,0ffh,0ffh,0f8h,080h	; bc2b
	defb 002h,080h,000h,000h,000h,010h,080h	; bc32
	defb 005h,040h,000h,000h,000h,010h,080h	; bc39
	defb 002h,080h,000h,000h,000h,010h,08fh	; bc40
	defb 005h,040h,000h,000h,000h,010h,088h	; bc47
	defb 002h,080h,000h,000h,000h,010h,08ah	; bc4e
	defb 005h,040h,000h,000h,000h,010h,08ah	; bc55
	defb 002h,080h,000h,000h,000h,010h,088h	; bc5c
	defb 005h,040h,000h,000h,000h,010h,088h	; bc63
	defb 002h,080h,000h,000h,000h,010h,088h	; bc6a
	defb 005h,040h,000h,000h,000h,010h,088h	; bc71
	defb 002h,080h,000h,000h,000h,010h,08ah	; bc78
	defb 005h,040h,000h,000h,000h,010h,08ah	; bc7f
	defb 002h,080h,000h,000h,000h,010h,088h	; bc86
	defb 005h,040h,000h,000h,000h,010h,08fh	; bc8d
	defb 002h,080h,000h,000h,000h,000h,080h	; bc94
	defb 005h,040h,000h,000h,000h,000h,080h	; bc9b
	defb 002h,080h,000h,000h,000h,000h,080h	; bca2
	defb 005h,07fh,0ffh,0ffh,0ffh,0f0h,080h	; bca9
	defb 002h,0ffh,0ffh,0ffh,0ffh,0f8h,080h	; bcb0
	defb 005h,0ffh,0ffh,0ffh,0ffh,0fch,080h	; bcb7
	defb 003h,0ffh,0ffh,0ffh,0ffh,0feh,080h	; bcbe
	defb 005h,0ffh,0ffh,0ffh,0ffh,0ffh,080h	; bcc5
	defb 000h,000h,000h,000h,000h,000h,000h	; bccc
	defb 000h,000h,000h,000h,000h,000h,000h	; bcd3
	defb 000h,000h,000h,000h,000h,000h,000h	; bcda
	defb 000h,000h,000h,000h,000h,000h,000h	; bce1

; ----------------------------------------------------------------------
; DATOS puerta_poco_abierta: La puerta un poco abierta: 88 lineas de 5 bytes,
;   encima de la figura
;   0xbce8..0xbea0  (440 bytes)
DATA_puerta_poco_abierta:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh	; bce8
	defb 088h,00fh,0ffh,0ffh,0ffh	; bced
	defb 088h,000h,00fh,0ffh,0ffh	; bcf2
	defb 088h,000h,000h,007h,0ffh	; bcf7
	defb 088h,000h,000h,000h,007h	; bcfc
	defb 088h,000h,000h,000h,000h	; bd01
	defb 088h,000h,000h,000h,000h	; bd06
	defb 088h,001h,0f8h,000h,000h	; bd0b
	defb 088h,002h,087h,0f8h,000h	; bd10
	defb 088h,001h,040h,006h,000h	; bd15
	defb 088h,002h,0a0h,00ah,000h	; bd1a
	defb 088h,001h,051h,0fah,000h	; bd1f
	defb 088h,002h,0a0h,00ah,000h	; bd24
	defb 088h,001h,050h,00ah,000h	; bd29
	defb 088h,002h,0a0h,00ah,000h	; bd2e
	defb 088h,001h,050h,00ah,000h	; bd33
	defb 088h,002h,0a0h,00ah,007h	; bd38
	defb 088h,001h,050h,00ah,004h	; bd3d
	defb 088h,002h,0a0h,00ah,005h	; bd42
	defb 088h,001h,050h,00ah,005h	; bd47
	defb 088h,002h,0a0h,00ah,004h	; bd4c
	defb 088h,001h,050h,00ah,004h	; bd51
	defb 088h,002h,0afh,0e2h,004h	; bd56
	defb 088h,001h,07fh,0f2h,005h	; bd5b
	defb 088h,002h,0ffh,0fah,005h	; bd60
	defb 088h,001h,0ffh,0feh,005h	; bd65
	defb 088h,000h,000h,000h,006h	; bd6a
	defb 088h,000h,000h,000h,000h	; bd6f
	defb 088h,000h,000h,000h,000h	; bd74
	defb 088h,003h,0ffh,0feh,000h	; bd79
	defb 088h,001h,000h,006h,000h	; bd7e
	defb 088h,002h,080h,00ah,000h	; bd83
	defb 088h,001h,053h,0e2h,000h	; bd88
	defb 088h,002h,0a0h,00ah,000h	; bd8d
	defb 088h,001h,050h,00ah,000h	; bd92
	defb 088h,002h,0a0h,00ah,000h	; bd97
	defb 088h,001h,050h,00ah,000h	; bd9c
	defb 088h,002h,0a0h,00ah,000h	; bda1
	defb 088h,001h,050h,00ah,000h	; bda6
	defb 088h,002h,0a0h,00ah,000h	; bdab
	defb 08bh,0f1h,050h,00ah,000h	; bdb0
	defb 08ah,012h,0a0h,00ah,000h	; bdb5
	defb 08ah,071h,050h,00ah,000h	; bdba
	defb 08ah,092h,0a0h,00ah,000h	; bdbf
	defb 08ah,091h,050h,00ah,000h	; bdc4
	defb 08ah,092h,0a1h,0e2h,000h	; bdc9
	defb 08ah,091h,07fh,0f2h,000h	; bdce
	defb 08ah,072h,0bfh,0fah,000h	; bdd3
	defb 08ah,011h,07fh,0feh,000h	; bdd8
	defb 08ah,0d2h,0feh,000h,000h	; bddd
	defb 08ah,0d0h,000h,000h,000h	; bde2
	defb 08ah,050h,000h,000h,000h	; bde7
	defb 08ah,050h,000h,000h,000h	; bdec
	defb 08ah,010h,000h,000h,000h	; bdf1
	defb 08ah,070h,000h,000h,000h	; bdf6
	defb 08bh,080h,000h,000h,000h	; bdfb
	defb 088h,000h,000h,000h,000h	; be00
	defb 088h,000h,000h,000h,000h	; be05
	defb 088h,000h,003h,0ffh,0c0h	; be0a
	defb 088h,001h,0feh,000h,040h	; be0f
	defb 088h,03fh,000h,001h,040h	; be14
	defb 088h,040h,000h,002h,040h	; be19
	defb 088h,020h,000h,0fdh,040h	; be1e
	defb 088h,050h,01fh,001h,041h	; be23
	defb 088h,02ah,0e0h,001h,044h	; be28
	defb 088h,055h,000h,001h,045h	; be2d
	defb 088h,02ah,000h,001h,045h	; be32
	defb 088h,055h,000h,001h,044h	; be37
	defb 088h,02ah,000h,001h,044h	; be3c
	defb 088h,055h,000h,001h,044h	; be41
	defb 088h,02ah,000h,001h,044h	; be46
	defb 088h,055h,000h,001h,045h	; be4b
	defb 088h,02ah,000h,001h,045h	; be50
	defb 088h,055h,000h,001h,046h	; be55
	defb 088h,02ah,000h,001h,044h	; be5a
	defb 088h,055h,000h,000h,040h	; be5f
	defb 088h,02ah,000h,000h,040h	; be64
	defb 088h,055h,000h,00fh,040h	; be69
	defb 088h,02ah,001h,0ffh,0c0h	; be6e
	defb 088h,055h,03fh,0ffh,0c0h	; be73
	defb 088h,02fh,0ffh,0e0h,000h	; be78
	defb 088h,05fh,0fch,000h,000h	; be7d
	defb 088h,03fh,000h,000h,000h	; be82
	defb 088h,05ch,000h,000h,007h	; be87
	defb 088h,000h,000h,000h,0ffh	; be8c
	defb 088h,000h,000h,03fh,0ffh	; be91
	defb 088h,000h,03fh,0ffh,0ffh	; be96
	defb 0ffh,0ffh,0ffh,0ffh,0ffh	; be9b

; ----------------------------------------------------------------------
; DATOS puerta_medio_abierta: La puerta medio abierta: 88 lineas de 3 bytes
;   0xbea0..0xbfa8  (264 bytes)
DATA_puerta_medio_abierta:
	defb 0ffh,0ffh,0ffh	; bea0
	defb 084h,07fh,0ffh	; bea3
	defb 084h,003h,0ffh	; bea6
	defb 084h,000h,07fh	; bea9
	defb 084h,000h,00fh	; beac
	defb 084h,008h,001h	; beaf
	defb 084h,00eh,000h	; beb2
	defb 084h,015h,080h	; beb5
	defb 084h,00ah,060h	; beb8
	defb 084h,015h,010h	; bebb
	defb 084h,00ah,050h	; bebe
	defb 084h,015h,030h	; bec1
	defb 084h,00ah,010h	; bec4
	defb 084h,015h,010h	; bec7
	defb 084h,00ah,010h	; beca
	defb 084h,015h,010h	; becd
	defb 084h,00ah,011h	; bed0
	defb 084h,015h,011h	; bed3
	defb 084h,00ah,011h	; bed6
	defb 084h,015h,011h	; bed9
	defb 084h,00ah,011h	; bedc
	defb 084h,015h,011h	; bedf
	defb 084h,00ah,011h	; bee2
	defb 084h,015h,0f1h	; bee5
	defb 084h,00bh,0f1h	; bee8
	defb 084h,017h,0f1h	; beeb
	defb 084h,000h,000h	; beee
	defb 084h,000h,000h	; bef1
	defb 084h,000h,000h	; bef4
	defb 084h,00bh,0f0h	; bef7
	defb 084h,014h,010h	; befa
	defb 084h,00ah,010h	; befd
	defb 084h,015h,070h	; bf00
	defb 084h,00ah,010h	; bf03
	defb 084h,015h,010h	; bf06
	defb 084h,00ah,010h	; bf09
	defb 084h,015h,010h	; bf0c
	defb 084h,00ah,010h	; bf0f
	defb 084h,015h,010h	; bf12
	defb 084h,00ah,010h	; bf15
	defb 085h,0d5h,010h	; bf18
	defb 085h,04ah,010h	; bf1b
	defb 085h,0d5h,010h	; bf1e
	defb 085h,02ah,010h	; bf21
	defb 085h,035h,010h	; bf24
	defb 085h,02ah,0f0h	; bf27
	defb 085h,035h,0f0h	; bf2a
	defb 085h,02bh,0f0h	; bf2d
	defb 085h,057h,0f0h	; bf30
	defb 085h,0cfh,080h	; bf33
	defb 085h,040h,000h	; bf36
	defb 085h,040h,000h	; bf39
	defb 085h,040h,000h	; bf3c
	defb 085h,040h,000h	; bf3f
	defb 085h,040h,000h	; bf42
	defb 085h,040h,000h	; bf45
	defb 085h,080h,000h	; bf48
	defb 084h,000h,000h	; bf4b
	defb 084h,000h,000h	; bf4e
	defb 084h,001h,0e0h	; bf51
	defb 084h,05eh,010h	; bf54
	defb 084h,020h,010h	; bf57
	defb 084h,050h,008h	; bf5a
	defb 084h,028h,01ch	; bf5d
	defb 084h,054h,065h	; bf60
	defb 084h,02ah,085h	; bf63
	defb 084h,055h,005h	; bf66
	defb 084h,02ah,005h	; bf69
	defb 084h,055h,005h	; bf6c
	defb 084h,02ah,005h	; bf6f
	defb 084h,055h,005h	; bf72
	defb 084h,02ah,005h	; bf75
	defb 084h,055h,005h	; bf78
	defb 084h,02ah,005h	; bf7b
	defb 084h,055h,004h	; bf7e
	defb 084h,02ah,004h	; bf81
	defb 084h,055h,004h	; bf84
	defb 084h,02ah,004h	; bf87
	defb 084h,055h,01ch	; bf8a
	defb 084h,02ah,0fch	; bf8d
	defb 084h,057h,0e0h	; bf90
	defb 084h,02fh,000h	; bf93
	defb 084h,078h,000h	; bf96
	defb 084h,000h,00fh	; bf99
	defb 084h,000h,07fh	; bf9c
	defb 084h,003h,0ffh	; bf9f
	defb 084h,03fh,0ffh	; bfa2
	defb 0ffh,0ffh,0ffh	; bfa5

; ----------------------------------------------------------------------
; DATOS puerta_abierta: La puerta abierta, de canto: 88 lineas de 1 byte
;   0xbfa8..0xc000  (88 bytes)
DATA_puerta_abierta:
	defb 07eh,040h,040h,040h,040h,040h,040h,040h	; bfa8  ~@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h	; bfb0  @@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h	; bfb8  @@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h	; bfc0  @@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h	; bfc8  @@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h	; bfd0  @@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h	; bfd8  @@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h	; bfe0  @@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h	; bfe8  @@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h	; bff0  @@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,07fh	; bff8  @@@@@@@.

; ======================================================================
; CODIGO 0xc000..0xc093  (147 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Le han dado al jugador: pantalla negra, un BANG rojo que crece y se deshace, y dos disparos.
; ----------------------------------------------------------------------
le_han_dado:		; El BANG
	call borra_en_rojo		;c000   ; borra la pantalla, para escribir en rojo
	ld b,003h		;c003   ; 3 cuadros
	ld hl,0f000h		;c005   ; BANG pequeno
	call dibujo_bang		;c008   ; pinta un BANG y espera B cuadros
	ld b,003h		;c00b   ; 3 cuadros
	ld hl,0f100h		;c00d   ; mediano
	call dibujo_bang		;c010   ; pinta un BANG y espera B cuadros
	ld b,003h		;c013   ; 3 cuadros
	ld hl,0f200h		;c015   ; grande
	call dibujo_bang		;c018   ; pinta un BANG y espera B cuadros
	call disparo_derecha		;c01b   ; el disparo a la puerta de la derecha
	call disparo_derecha		;c01e   ; el disparo a la puerta de la derecha
	ld b,006h		;c021   ; 6 cuadros
	ld hl,0f300h		;c023   ; se deshace
	call dibujo_bang		;c026   ; pinta un BANG y espera B cuadros
	ld b,005h		;c029   ; 5 cuadros
	ld hl,0f400h		;c02b
	call dibujo_bang		;c02e   ; pinta un BANG y espera B cuadros
	ld b,005h		;c031   ; 5 cuadros
	ld hl,0f500h		;c033
	call dibujo_bang		;c036   ; pinta un BANG y espera B cuadros
	ld b,008h		;c039   ; 8 cuadros
	ld hl,05000h		;c03b   ; en blanco
	call dibujo_bang		;c03e   ; pinta un BANG y espera B cuadros
	ld b,040h		;c041   ; 64 cuadros
	jp pausa_b		;c043   ; espera B cuadros
borra_en_rojo:		; Borra la pantalla, para escribir en rojo
	ld hl,04000h		;c046
	ld de,04001h		;c049
	ld a,002h		;c04c   ; tinta 2: rojo
	jp 03002h		;c04e   ; borra_con_color - en msx.asm | borra la pantalla con el color A del Spectrum
zx_borra:		; Resto del Spectrum: borraba la pantalla; no se usa
	ldir		;c051
	ld hl,05800h		;c053
	ld de,05801h		;c056
	ld bc,002ffh		;c059
	ld (hl),002h		;c05c
	ldir		;c05e   ; llena 768 bytes
	ret			;c060
dibujo_bang:		; Pinta un BANG y espera B cuadros
	push bc			;c061
	ld bc,02008h		;c062   ; 32 lineas y 8 columnas
	ld de,0480ch		;c065   ; fila 8, columna 12
	ex de,hl			;c068
	call copia_bang		;c069   ; copia a la pantalla
	pop bc			;c06c
pausa_b:		; Espera B cuadros
	halt			;c06d   ; espera al cuadro siguiente
	djnz pausa_b		;c06e   ; la espera
	ret			;c070
copia_bang:		; Copia a la pantalla
	jp 030a5h		;c071   ; copia_a_pantalla - en msx.asm | copia un dibujo a la pantalla
zx_copia:		; Resto del Spectrum: copiaba a la pantalla; no se usa
	nop			;c074
	ex de,hl			;c075
	ldir		;c076
	ex de,hl			;c078
	pop hl			;c079
	inc h			;c07a
	ld a,h			;c07b
	and 007h		;c07c
	call z,zx_fila_abajo		;c07e   ; resto del Spectrum
	pop bc			;c081
	djnz copia_bang		;c082
	ret			;c084
zx_fila_abajo:		; Resto del Spectrum: la fila de casillas de debajo
	ld a,h			;c085
	sub 008h		;c086
	ld h,a			;c088
	ld a,l			;c089
	add a,020h		;c08a
	ld l,a			;c08c
	ret nc			;c08d
	ld a,h			;c08e
	add a,008h		;c08f
	ld h,a			;c091
	ret			;c092

; ----------------------------------------------------------------------
; DATOS hueco_8: "jp 0xEA90" y restos
;   0xc093..0xc0a0  (13 bytes)
DATA_hueco_8:
	defb 0c3h,090h,0eah,004h,033h,049h,044h,046h,047h,0b1h,0d2h,004h,032h	; c093  ....3IDFG...2

; ----------------------------------------------------------------------
; DATOS letras: Las letras de 8 x 16: de la A a la Z, del 1 al 9 y el 0
;   0xc0a0..0xc2e0  (576 bytes)
DATA_letras:
	defb 000h,000h,028h,06ch,0aah,0c6h,082h,044h,0feh,0feh,0c6h,0eeh,0aah,0eeh,000h,000h	; c0a0  ..(l...D........
	defb 000h,000h,0e8h,0ach,0eah,0e6h,062h,06ch,06ch,062h,0e6h,0eah,0ach,0e8h,000h,000h	; c0b0  ......bllb......
	defb 000h,000h,028h,06ch,0aah,0e6h,0e2h,0e0h,0e0h,0e2h,0e6h,0aah,06ch,028h,000h,000h	; c0c0  ..(l........l(..
	defb 000h,000h,0e8h,0ach,0eah,0e6h,066h,066h,066h,066h,0e6h,0eah,0ach,0e8h,000h,000h	; c0d0  ......ffff......
	defb 000h,000h,0ech,0aah,0e6h,0e2h,060h,06ch,06ch,060h,0e2h,0e6h,0aah,0ech,000h,000h	; c0e0  ......`ll`......
	defb 000h,000h,0ech,0aah,0e6h,0e2h,060h,060h,06ch,06ch,0e0h,0e0h,0a0h,0e0h,000h,000h	; c0f0  ......``ll......
	defb 000h,000h,028h,06ch,0aah,0e6h,0e2h,0e0h,0eeh,0e6h,0e6h,0aah,06ch,028h,000h,000h	; c100  ..(l........l(..
	defb 000h,000h,0eeh,0aah,0eeh,0eeh,06ch,07ch,07ch,06ch,0eeh,0eeh,0aah,0eeh,000h,000h	; c110  ......l||l......
	defb 000h,000h,038h,028h,038h,038h,010h,010h,010h,010h,038h,038h,028h,038h,000h,000h	; c120  ..8(88....88(8..
	defb 000h,000h,00eh,00ah,00eh,00eh,004h,004h,004h,08eh,0ceh,0aah,06ch,028h,000h,000h	; c130  ............l(..
	defb 000h,000h,0e2h,0a6h,0eah,0ech,068h,060h,060h,068h,0ech,0eah,0a6h,0e2h,000h,000h	; c140  ......h``h......
	defb 000h,000h,0e0h,0a0h,0e0h,0e0h,040h,040h,040h,040h,0e6h,0e6h,0beh,0feh,000h,000h	; c150  ......@@@@......
	defb 000h,000h,0c6h,0eeh,0bah,0feh,054h,054h,044h,044h,0eeh,0eeh,0aah,0eeh,000h,000h	; c160  ......TTDD......
	defb 000h,000h,0eeh,0aah,0eeh,0eeh,064h,074h,05ch,04ch,0eeh,0eeh,0aah,0eeh,000h,000h	; c170  ......dt\L......
	defb 000h,000h,028h,06ch,0aah,0c6h,0c6h,0c6h,0c6h,0c6h,0c6h,0aah,06ch,028h,000h,000h	; c180  ..(l........l(..
	defb 000h,000h,0e8h,0ach,0eah,0e6h,046h,04eh,054h,058h,0e0h,0e0h,0a0h,0e0h,000h,000h	; c190  ......FNTX......
	defb 000h,000h,028h,06ch,0aah,0c6h,0c6h,0c6h,0d6h,0dah,0cah,0ach,066h,02ah,000h,000h	; c1a0  ..(l........f*..
	defb 000h,000h,0e8h,0ach,0eah,0e6h,046h,04eh,054h,058h,0e4h,0eah,0a6h,0e2h,000h,000h	; c1b0  ......FNTX......
	defb 000h,000h,02eh,06eh,0aah,0ceh,0c0h,0fch,07ah,006h,0e6h,0a6h,0ech,0e8h,000h,000h	; c1c0  ...n....z.......
	defb 000h,000h,0feh,0bah,0feh,0d6h,010h,010h,010h,010h,038h,038h,028h,038h,000h,000h	; c1d0  ..........88(8..
	defb 000h,000h,0eeh,0aah,0eeh,0c6h,0c6h,0c6h,044h,082h,0c6h,0aah,06ch,028h,000h,000h	; c1e0  ........D...l(..
	defb 000h,000h,0eeh,0aah,0eeh,0c6h,0c6h,044h,082h,0c6h,06ch,06ch,038h,010h,000h,000h	; c1f0  .......D..ll8...
	defb 000h,000h,0eeh,0aah,0eeh,0eeh,044h,044h,044h,054h,0d6h,0feh,0eeh,0c6h,000h,000h	; c200  ......DDDT......
	defb 000h,000h,082h,0c6h,0aah,06ch,038h,010h,010h,038h,06ch,0aah,0c6h,082h,000h,000h	; c210  .....l8..8l.....
	defb 000h,000h,00eh,08ah,0ceh,0aeh,074h,034h,004h,00ch,094h,0f8h,050h,020h,000h,000h	; c220  ......t4....P ..
	defb 000h,000h,0eeh,0bah,0feh,000h,00eh,01ch,028h,070h,000h,0eeh,0bah,0eeh,000h,000h	; c230  ........(p......
	defb 000h,000h,00eh,00ah,01eh,02eh,034h,024h,004h,004h,00eh,00eh,00ah,00eh,000h,000h	; c240  ......4$........
	defb 000h,000h,03ch,05ah,0e6h,00eh,01ch,038h,070h,0a0h,0ceh,0cah,0feh,0feh,000h,000h	; c250  ..<Z...8p.......
	defb 000h,000h,0feh,0beh,0e6h,00ah,01ch,038h,03ch,00ah,0e6h,0a6h,0fch,078h,000h,000h	; c260  .......8<....x..
	defb 000h,000h,00eh,01ah,03eh,05eh,0eeh,0ceh,0beh,0feh,004h,00eh,00ah,00eh,000h,000h	; c270  ....>^..........
	defb 000h,000h,0feh,0fah,0ceh,0c0h,0c0h,0b8h,07ch,006h,0c6h,0eeh,074h,038h,000h,000h	; c280  ........|...t8..
	defb 000h,000h,07ch,0feh,0eah,0c6h,0c0h,0f8h,0f4h,0ceh,0c6h,0aah,07ch,038h,000h,000h	; c290  ..|.........|8..
	defb 000h,000h,0feh,0feh,0a6h,0e6h,00eh,014h,018h,030h,030h,030h,030h,030h,000h,000h	; c2a0  .........00000..
	defb 000h,000h,038h,07ch,0aah,0c6h,06ch,038h,038h,06ch,0c6h,0aah,07ch,038h,000h,000h	; c2b0  ..8|..l88l..|8..
	defb 000h,000h,038h,074h,0aeh,0c6h,0e6h,05eh,03eh,006h,0c6h,0eeh,0beh,07ch,000h,000h	; c2c0  ..8t...^>....|..
	defb 000h,000h,038h,07ch,0aah,0c6h,0c6h,0c6h,0c6h,0c6h,0c6h,0aah,07ch,038h,000h,000h	; c2d0  ..8|........|8..

; ----------------------------------------------------------------------
; DATOS hueco_9: Ceros
;   0xc2e0..0xc2ee  (14 bytes)
DATA_hueco_9:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c2e0  ..............

; ----------------------------------------------------------------------
; DATOS resto_codigo: Un trozo de una version anterior de otra rutina: ld
;   a,(0xC8FD) / ld l,a / ld h,0 / ld de,0xC2DF... No se llega
;   0xc2ee..0xc300  (18 bytes)
DATA_resto_codigo:
	defb 03ah,0fdh,0c8h,06fh,026h,000h,011h,0dfh,0c2h,019h,0ddh,021h,0a8h,0c6h,0ddh,07eh	; c2ee  :..o&......!...~
	defb 008h,0b6h	; c2fe

; ======================================================================
; CODIGO 0xc300..0xc3bb  (187 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; La pantalla de juego se monta con catorce dibujos.
; ----------------------------------------------------------------------
monta_pantalla:		; Pinta la pantalla de juego, sin las puertas
	ld l,(ix+000h)		;c300   ; la rutina de copiar
	ld h,(ix+001h)		;c303
	ld (copia_pieza+1),hl		;c306   ; escribe dentro de la instruccion de 0xC3B7
	ld hl,04000h		;c309
	ld de,04001h		;c30c
	ld bc,01affh		;c30f
	call 0365dh		;c312   ; color_partida - en msx.asm | pone los colores de la pantalla de juego
	nop			;c315
	ld hl,04001h		;c316   ; fila 0, columna 1
	ld de,0dfa0h		;c319   ; arriba a la izquierda
	ld bc,0080ch		;c31c   ; 8 lineas y 12 columnas
	call copia_pieza		;c31f   ; copia una pieza
	ld hl,04013h		;c322   ; fila 0, columna 19
	ld de,0e000h		;c325   ; lo de arriba a la derecha, 8 lineas de 12 bytes
	ld bc,0080ch		;c328   ; 8 lineas y 12 columnas
	call copia_pieza		;c32b   ; copia una pieza
	ld hl,0400eh		;c32e   ; fila 0, columna 14
	ld de,0e060h		;c331   ; lo de arriba en el centro, 24 lineas de 4 bytes
	ld b,018h		;c334
	ld c,004h		;c336
	call copia_pieza		;c338   ; copia una pieza
	ld hl,04060h		;c33b   ; fila 3, columna 0
	ld de,0e0c0h		;c33e   ; el dintel, 8 lineas de 32 bytes
	ld bc,00820h		;c341   ; 8 lineas y 32 columnas
	call copia_pieza		;c344   ; copia una pieza
	ld hl,04080h		;c347   ; fila 4, columna 0
	ld de,0e1c0h		;c34a   ; la pared de la izquierda, 88 lineas de 2 bytes
	ld b,058h		;c34d
	ld c,002h		;c34f
	call copia_pieza		;c351   ; copia una pieza
	ld hl,04089h		;c354   ; fila 4, columna 9
	ld de,0e270h		;c357   ; la pared entre puerta y puerta, 88 lineas de 4 bytes
	ld b,058h		;c35a
	ld c,004h		;c35c
	call copia_pieza		;c35e   ; copia una pieza
	ld hl,04094h		;c361   ; fila 4, columna 20
	ld de,0e270h		;c364   ; la pared entre puerta y puerta, 88 lineas de 4 bytes
	ld b,058h		;c367
	ld c,004h		;c369
	call copia_pieza		;c36b   ; copia una pieza
	ld hl,0409fh		;c36e   ; fila 4, columna 31
	ld de,0e3d0h		;c371   ; la pared de la derecha, 88 lineas de 1 byte
	ld b,058h		;c374
	ld c,001h		;c376
	call copia_pieza		;c378   ; copia una pieza
	ld hl,048e0h		;c37b   ; fila 15, columna 0
	ld de,0e428h		;c37e   ; el zocalo, 8 lineas de 32 bytes
	ld bc,00820h		;c381   ; 8 lineas y 32 columnas
	call copia_pieza		;c384   ; copia una pieza
	ld hl,05020h		;c387   ; fila 17, columna 0
	ld de,0e528h		;c38a   ; el suelo, 32 lineas de 32 bytes
	ld bc,02020h		;c38d   ; 32 lineas y 32 columnas
	call copia_pieza		;c390   ; copia una pieza
	ld hl,050c1h		;c393   ; fila 22, columna 1
	ld de,0e928h		;c396   ; lo de debajo a la izquierda, 16 lineas de 6 bytes
	ld bc,01006h		;c399   ; 16 lineas y 6 columnas
	call copia_pieza		;c39c   ; copia una pieza
	ld hl,050d0h		;c39f   ; fila 22, columna 16
	ld de,0e9b2h		;c3a2   ; lo de debajo a la derecha, 16 lineas de 6 bytes
	ld bc,01606h		;c3a5   ; 22 lineas y 6 columnas
	call copia_pieza		;c3a8   ; copia una pieza
	ld hl,0ed00h		;c3ab   ; los colores de la pantalla de juego en el Spectrum
	ld de,05800h		;c3ae
	ld bc,00300h		;c3b1   ; los 768 colores
	ldir		;c3b4   ; copia 768 bytes
	ret			;c3b6
copia_pieza:		; Copia una pieza; la rutina la escribe 0xC306
	call copia		;c3b7   ; copia un dibujo a la pantalla; el numero lo escribe 0xC306
	ret			;c3ba

; ----------------------------------------------------------------------
; DATOS hueco_10: "jp 0xEA90" y ceros
;   0xc3bb..0xc3c0  (5 bytes)
DATA_hueco_10:
	defb 0c3h,090h,0eah,000h,000h	; c3bb

; ======================================================================
; CODIGO 0xc3c0..0xc3ea  (42 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El duelo entre fase y fase. Recibe en A los duelos ganados, y en B, C y D el tiempo que tarda en sacar cada uno de los tres. Vuelve con acarreo si
; no quedan vidas.
; FALLO: 0xC421 es el numero que tendria que hacer el duelo mas rapido, pero nadie lo escribe: A llega hasta 0xC422 y ahi falta guardarlo. Los duelos
; van siempre a la velocidad del primero.
; ----------------------------------------------------------------------
duelo:		; Hace el duelo y devuelve los duelos ganados
	call prepara_duelo		;c3c0   ; copia la tabla de saltos y va a la pantalla del duelo
	ld a,(0c421h)		;c3c3   ; siempre 0
	jr nc,duelo_1		;c3c6   ; acarreo: no le han dado
	inc a			;c3c8   ; uno mas, que se pierde
duelo_1:
	ld b,020h		;c3c9   ; 32 cuadros
duelo_2:
	halt			;c3cb   ; espera al cuadro siguiente
	djnz duelo_2		;c3cc   ; la espera
	ld e,a			;c3ce
	ld hl,(05b86h)		;c3cf   ; donde estan las vidas
	ld a,(hl)			;c3d2
	cp 006h		;c3d3   ; resto de un tope de vidas: con 6 o mas, un nop
	jr c,duelo_3		;c3d5
	nop			;c3d7
duelo_3:
	and a			;c3d8   ; quedan vidas?
	ld a,e			;c3d9   ; los duelos ganados, sin cambiar los indicadores
	ret nz			;c3da   ; quedan
	scf			;c3db   ; con acarreo: no quedan
	ret			;c3dc
prepara_duelo:		; Copia la tabla de saltos y va a la pantalla del duelo
	push bc			;c3dd
	push de			;c3de
	ld de,05b80h		;c3df   ; la tabla de saltos
	ld bc,0001bh		;c3e2
	ldir		;c3e5   ; copia 27 bytes
	jp empieza_duelo		;c3e7   ; pinta el duelo y hace la cuenta atras

; ----------------------------------------------------------------------
; DATOS fichas_duelo: Las fichas de los tres duelistas, de 17 bytes:
;   disparado, tarda en sacar, tarda en disparar, numero, donde van sus
;   puntos, puntos, en pie, en que esta, las tres figuras y pausas
;   0xc3ea..0xc41d  (51 bytes)
DATA_fichas_duelo:
	defb 000h,080h,012h,001h,0c5h,040h,000h,000h,001h,001h,012h,013h,014h,000h,008h,008h,00ah	; c3ea  .....@...........
	defb 000h,080h,012h,002h,0cdh,040h,000h,000h,001h,001h,015h,016h,017h,000h,008h,008h,00ah	; c3fb  .....@...........
	defb 000h,080h,012h,003h,0d5h,040h,000h,000h,001h,001h,018h,019h,01ah,000h,008h,008h,00ah	; c40c  .....@...........

; ----------------------------------------------------------------------
; DATOS t_puntos_duelo: Texto: 700; la primera cifra se cambia
;   0xc41d..0xc421  (4 bytes)
DATA_t_puntos_duelo:
	defb 037h,030h,030h,0ffh	; c41d

; ----------------------------------------------------------------------
; DATOS duelos_ganados: Los duelos ganados: siempre 0
;   0xc421..0xc422  (1 bytes)
DATA_duelos_ganados:
	defb 000h	; c421

; ======================================================================
; CODIGO 0xc422..0xc52e  (268 bytes)
; ======================================================================


empieza_duelo:		; Pinta el duelo y hace la cuenta atras
	ld hl,0c3eah		;c422   ; A trae los duelos ganados, y aqui se pierden
	ld de,05bc0h		;c425   ; las fichas de trabajo
	ld bc,00033h		;c428   ; tres de 17 bytes
	ldir		;c42b   ; copia 51 bytes
	pop de			;c42d
	pop bc			;c42e
	ld a,b			;c42f   ; el azar de la izquierda
	ld ix,05bc0h		;c430   ; la ficha del primer duelista, o el nombre que se escribe
	call tiempo_de_sacar		;c434   ; pone el tiempo que tarda en sacar, de 64 a 127
	ld a,c			;c437   ; el del centro
	ld ix,05bd1h		;c438   ; la ficha del segundo duelista
	call tiempo_de_sacar		;c43c   ; pone el tiempo que tarda en sacar, de 64 a 127
	ld a,d			;c43f   ; el de la derecha
	ld ix,05be2h		;c440   ; la ficha del tercer duelista
	call tiempo_de_sacar		;c444   ; pone el tiempo que tarda en sacar, de 64 a 127
	xor a			;c447   ; nadie herido, ni disparo malo, ni vida extra
	ld hl,0c6e2h		;c448   ; las tres marcas del duelo
	ld (hl),a			;c44b
	inc hl			;c44c
	ld (hl),a			;c44d
	inc hl			;c44e
	ld (hl),a			;c44f
	ld a,(0c421h)		;c450   ; los duelos ganados: se lee, pero nadie lo escribe
	or 001h		;c453   ; nunca pasa de 1
	cp 020h		;c455   ; con 32 duelos, el minimo
	ld de,00001h		;c457
	jr nc,pantalla_duelo		;c45a   ; borra la pantalla y pone el fondo
	ld b,a			;c45c
	ld de,00020h		;c45d   ; 32 menos los duelos
resta_duelos:		; Quita una lectura por duelo ganado
	dec de			;c460
	djnz resta_duelos		;c461   ; la espera
pantalla_duelo:		; Borra la pantalla y pone el fondo
	ld (0c52eh),de		;c463   ; guarda lecturas del teclado en cada paso del duelo
	ld hl,04000h		;c467
	call 03000h		;c46a   ; borra_pantalla - en msx.asm | borra la pantalla, fondo negro y tinta blanca
	call 0338dh		;c46d   ; fondo_duelo - en msx.asm | pone los colores del duelo
	nop			;c470
	nop			;c471
	jr cuenta_atras		;c472   ; se salta los colores del Spectrum
zx_colores_duelo:		; Resto del Spectrum: los colores del duelo; no se usa
	ld hl,05880h		;c474
	ld de,05881h		;c477
	ld bc,00180h		;c47a
	ld (hl),028h		;c47d
	ldir		;c47f   ; llena 385 bytes
	ld (hl),020h		;c481
	ld bc,00080h		;c483   ; colores 0
	ldir		;c486   ; llena 129 bytes
	ld (hl),007h		;c488
	ld bc,0007fh		;c48a   ; colores 7
	ldir		;c48d   ; llena 128 bytes
cuenta_atras:		; Pinta a los tres y cuenta de 5 a 1
	ld hl,0c655h		;c48f   ; "VIDAS"
	call escribe_vidas		;c492   ; escribe el rotulo de las vidas
	call 05b83h		;c495   ; pinta_vidas - por la tabla de saltos | pinta las vidas
	ld hl,0c64dh		;c498   ; "PUNTOS"
	ld de,050c0h		;c49b   ; fila 22, columna 0
	ld bc,00703h		;c49e   ; colores 3
	call 05b80h		;c4a1   ; escribe - por la tabla de saltos | escribe un texto
	call 05b98h		;c4a4   ; pinta_puntos - por la tabla de saltos | escribe los puntos
	ld ix,05bc0h		;c4a7   ; la ficha del primer duelista, o el nombre que se escribe
	ld a,(ix+00ah)		;c4ab   ; su figura quieto
	call pinta_duelista		;c4ae   ; pinta la figura A donde esta el duelista
	ld ix,05bd1h		;c4b1   ; la ficha del segundo duelista
	ld a,(ix+00ah)		;c4b5   ; su figura quieto
	call pinta_duelista		;c4b8   ; pinta la figura A donde esta el duelista
	ld ix,05be2h		;c4bb   ; la ficha del tercer duelista
	ld a,(ix+00ah)		;c4bf   ; su figura quieto
	call pinta_duelista		;c4c2   ; pinta la figura A donde esta el duelista
	ld a,035h		;c4c5   ; el "5"
una_cifra:		; Una cifra, 49 cuadros
	push af			;c4c7
	ld (0c6e0h),a		;c4c8   ; guarda la cifra de la cuenta atras
	call escribe_cifra		;c4cb   ; escribe la cifra de la cuenta atras
	ld b,031h		;c4ce   ; 49 cuadros
una_cifra_1:
	halt			;c4d0   ; espera al cuadro siguiente
	djnz una_cifra_1		;c4d1   ; la espera
	pop af			;c4d3
	dec a			;c4d4   ; la cifra anterior
	cp 030h		;c4d5   ; hasta el "1"
	jr nz,una_cifra		;c4d7
	ld a,020h		;c4d9   ; un espacio, para borrarla
	ld (0c6e0h),a		;c4db   ; guarda la cifra de la cuenta atras
	call escribe_cifra		;c4de   ; escribe la cifra de la cuenta atras
	jr paso_duelo		;c4e1   ; un paso del duelo
mira_disparos:		; Mira si se ha disparado a alguno de los tres
	ld ix,05bc0h		;c4e3   ; la ficha del primer duelista, o el nombre que se escribe
	call mira_un_duelista		;c4e7   ; mira si se dispara al duelista de IX
	ld ix,05bd1h		;c4ea   ; la ficha del segundo duelista
	call mira_un_duelista		;c4ee   ; mira si se dispara al duelista de IX
	ld ix,05be2h		;c4f1   ; la ficha del tercer duelista
	call mira_un_duelista		;c4f5   ; mira si se dispara al duelista de IX
	ret			;c4f8
paso_duelo:		; Un paso del duelo
	ld de,(0c52eh)		;c4f9   ; 31 lecturas del mando
paso_duelo_1:
	push de			;c4fd
	call mira_disparos		;c4fe   ; mira si se ha disparado a alguno de los tres
	pop de			;c501
	dec de			;c502
	ld a,d			;c503
	or e			;c504
	jr nz,paso_duelo_1		;c505   ; lecturas que quedan
	ld ix,05bc0h		;c507   ; la ficha del primer duelista, o el nombre que se escribe
	call mueve_duelista		;c50b   ; un paso de un duelista
	ld ix,05bd1h		;c50e   ; la ficha del segundo duelista
	call mueve_duelista		;c512   ; un paso de un duelista
	ld ix,05be2h		;c515   ; la ficha del tercer duelista
	call mueve_duelista		;c519   ; un paso de un duelista
	ld ix,05bc0h		;c51c   ; la ficha del primer duelista, o el nombre que se escribe
	ld a,(ix+008h)		;c520   ; 1: en pie
	or (ix+019h)		;c523   ; en pie el segundo
	or (ix+02ah)		;c526   ; en pie el tercero
	jp z,fin_duelo		;c529   ; los tres han acabado
	jr paso_duelo		;c52c

; ----------------------------------------------------------------------
; DATOS lecturas: Lecturas del mando en cada paso; la escribe 0xC463
;   0xc52e..0xc530  (2 bytes)
DATA_lecturas:
	defb 01fh,000h	; c52e

; ======================================================================
; CODIGO 0xc530..0xc622  (242 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El disparo vale una vez: hay que soltar, o tirar a otro, para volver a tirar al mismo.
; ----------------------------------------------------------------------
mira_un_duelista:		; Mira si se dispara al duelista de IX
	call tira_derecha		;c530   ; A = 3 si se tira a la derecha
	call apunta_disparo		;c533   ; apunta el disparo si es para este duelista
	call tira_izquierda		;c536   ; A = 1 si se tira a la izquierda
	call apunta_disparo		;c539   ; apunta el disparo si es para este duelista
	call tira_centro		;c53c   ; A = 2 si se tira al centro
	call apunta_disparo		;c53f   ; apunta el disparo si es para este duelista
	ret			;c542
tira_derecha:		; A = 3 si se tira a la derecha
	call 05b88h		;c543   ; lee_mando - por la tabla de saltos | lee el teclado o el mando
	bit 4,a		;c546
	ret z			;c548
	bit 0,a		;c549   ; a la derecha
	ld a,003h		;c54b
	ret nz			;c54d
	xor a			;c54e   ; no
	ret			;c54f
tira_izquierda:		; A = 1 si se tira a la izquierda
	call 05b88h		;c550   ; lee_mando - por la tabla de saltos | lee el teclado o el mando
	bit 4,a		;c553
	ret z			;c555
	bit 1,a		;c556   ; a la izquierda
	ld a,001h		;c558
	ret nz			;c55a
	xor a			;c55b   ; no
	ret			;c55c
tira_centro:		; A = 2 si se tira al centro
	call 05b88h		;c55d   ; lee_mando - por la tabla de saltos | lee el teclado o el mando
	bit 4,a		;c560
	ret z			;c562
	and 003h		;c563   ; ni a un lado ni al otro
	ld a,000h		;c565
	ret nz			;c567
	ld a,002h		;c568   ; al centro
	ret			;c56a
apunta_disparo:		; Apunta el disparo si es para este duelista
	cp (ix+003h)		;c56b   ; que duelista es: 1, 2 o 3
	jr z,apunta_disparo_1		;c56e
	ld (ix+00dh),000h		;c570   ; no es este: ya puede volver a contar
	ret			;c574
apunta_disparo_1:
	ld a,(ix+00dh)		;c575   ; 1: el disparo ya se ha contado
	and a			;c578   ; el mismo disparo sigue pulsado
	ret nz			;c579   ; no cuenta otra vez
	ld a,001h		;c57a
	ld (ix+00dh),a		;c57c   ; 1: el disparo ya se ha contado
	ld (ix+000h),a		;c57f   ; 1: acaban de dispararle
	ret			;c582
y_suena:		; El disparo del centro, sin perder IX
	push ix		;c583
	call disparo_centro		;c585   ; el disparo a la puerta del centro
	pop ix		;c588
	ret			;c58a

; ----------------------------------------------------------------------
; En que esta un duelista (IX+9): 1, quieto; 2, sacando; 3, se le puede dar; 4, por el aire; 5, en el suelo.
; ----------------------------------------------------------------------
mueve_duelista:		; Un paso de un duelista
	ld a,(ix+008h)		;c58b   ; 1: en pie
	and a			;c58e
	ret z			;c58f
	ld a,(ix+009h)		;c590   ; en que esta
	dec a			;c593
	jr z,quieto		;c594   ; quieto
	dec a			;c596
	jr z,sacando		;c597   ; sacando
	dec a			;c599
	jr z,puede_darle		;c59a   ; con la pistola en la mano
	dec a			;c59c
	jr z,volando		;c59d   ; por el aire
	jr cayendo		;c59f   ; en el suelo
quieto:		; Quieto: si se le tira ahora, el disparo es malo
	ld hl,0c6e5h		;c5a1   ; disparo antes de tiempo
	call si_disparan		;c5a4   ; si le han disparado, no vuelve
	dec (ix+001h)		;c5a7   ; pasos que tarda en sacar
	ret nz			;c5aa
	inc (ix+009h)		;c5ab   ; en que esta
	ld a,(ix+00bh)		;c5ae   ; su figura sacando
	call pinta_duelista		;c5b1   ; pinta la figura A donde esta el duelista
	ret			;c5b4

; ----------------------------------------------------------------------
; Aqui no se mira el disparo, pero queda apuntado en la ficha y 0xC5BD lo encuentra en su primer paso: tirar mientras saca da siempre lo maximo,
; la vida extra o 900 puntos.
; ----------------------------------------------------------------------
sacando:		; Sacando: diez pasos
	dec (ix+010h)		;c5b5   ; pasos antes de poder darle
	ret nz			;c5b8
	inc (ix+009h)		;c5b9   ; en que esta
	ret			;c5bc
puede_darle:		; Con la pistola en la mano: 18 pasos para darle
	ld hl,le_da		;c5bd   ; si le disparan
	call si_disparan		;c5c0   ; si le han disparado, no vuelve
	dec (ix+002h)		;c5c3   ; pasos que tarda en disparar
	ret nz			;c5c6
	ld (ix+008h),a		;c5c7   ; A = 0: este ha acabado
	inc a			;c5ca   ; A = 1
	ld (0c6e2h),a		;c5cb   ; le ha dado al jugador
	ret			;c5ce
volando:		; Por el aire
	dec (ix+00eh)		;c5cf   ; pasos en el aire
	ret nz			;c5d2
	inc (ix+009h)		;c5d3   ; en que esta
	ld a,(ix+00ch)		;c5d6   ; su figura al caer
	call pinta_duelista		;c5d9   ; pinta la figura A donde esta el duelista
	ret			;c5dc
cayendo:		; En el suelo
	dec (ix+00fh)		;c5dd   ; pasos en el suelo
	ret nz			;c5e0
	ld a,002h		;c5e1   ; figura 0x02: caido, el sombrero encima
	call pinta_duelista		;c5e3   ; pinta la figura A donde esta el duelista
	ld (ix+008h),000h		;c5e6   ; y no cuenta mas
	ret			;c5ea
si_disparan:		; Si le han disparado, no vuelve: sigue en HL
	ld a,(ix+000h)		;c5eb   ; 1: acaban de dispararle
	and a			;c5ee
	ret z			;c5ef
	xor a			;c5f0
	ld (ix+000h),a		;c5f1   ; 1: acaban de dispararle
	pop af			;c5f4   ; quita la vuelta
	jp (hl)			;c5f5

; ----------------------------------------------------------------------
; Los puntos son 100 por cada dos pasos que le quedaran para disparar, sin pasar de 900 y siempre en centenas impares. Si no habia gastado ni uno de los
; 18 y quedan menos de cinco vidas, en vez de puntos da una vida; una por duelo.
; ----------------------------------------------------------------------
le_da:		; Le ha dado: puntos o vida extra
	ld a,(ix+002h)		;c5f6   ; los pasos que le quedaban
	srl a		;c5f9   ; entre dos
	cp 009h		;c5fb   ; 9: no habia gastado ni uno
	ld e,(ix+004h)		;c5fd   ; donde se escriben sus puntos
	ld d,(ix+005h)		;c600   ; y byte alto
	jr nc,$+37		;c603   ; da la vida, si no la ha dado ya
	or 001h		;c605   ; siempre impar
da_puntos:		; Suma los puntos y los escribe
	ld (ix+007h),a		;c607   ; centenas de puntos por sumar
	ld hl,0c41dh		;c60a   ; la cifra de los puntos
	add a,030h		;c60d   ; en letra
	ld (hl),a			;c60f
	ld bc,02928h		;c610   ; colores 0
	call 05b80h		;c613   ; escribe - por la tabla de saltos | escribe un texto
	call 05b8ch		;c616   ; suma_puntos - por la tabla de saltos | suma las decenas y las centenas de la ficha IX
	call 05b98h		;c619   ; pinta_puntos - por la tabla de saltos | escribe los puntos
	inc (ix+009h)		;c61c   ; en que esta
	jp y_suena		;c61f

; ----------------------------------------------------------------------
; DATOS t_extra: Texto: EXTRA
;   0xc622..0xc628  (6 bytes)
DATA_t_extra:
	defb 045h,058h,054h,052h,041h,0ffh	; c622

; ======================================================================
; CODIGO 0xc628..0xc64d  (37 bytes)
; ======================================================================


vida_extra:		; Da la vida, si no la ha dado ya
	ld a,(0c6e4h)		;c628   ; 1: vida extra
	and a			;c62b
	ld a,009h		;c62c   ; 900 puntos
	jr nz,$-39		;c62e
	ld hl,(05b86h)		;c630   ; donde estan las vidas
	ld a,(hl)			;c633
	cp 005h		;c634   ; cinco vidas?
	ld a,009h		;c636   ; 900 puntos
	jr nc,$-49		;c638
	ld hl,0c622h		;c63a   ; "EXTRA"
	dec de			;c63d   ; una columna antes
	ld bc,02a29h		;c63e   ; colores 1
	call 05b80h		;c641   ; escribe - por la tabla de saltos | escribe un texto
	ld a,001h		;c644
	ld (0c6e4h),a		;c646   ; guarda 1: vida extra
	inc (ix+009h)		;c649   ; en que esta
	ret			;c64c

; ----------------------------------------------------------------------
; DATOS t_puntos: Texto: PUNTOS
;   0xc64d..0xc655  (8 bytes)
DATA_t_puntos:
	defb 020h,050h,055h,04eh,054h,04fh,053h,0ffh	; c64d   PUNTOS.

; ----------------------------------------------------------------------
; DATOS t_vidas: Texto: VIDAS
;   0xc655..0xc65b  (6 bytes)
DATA_t_vidas:
	defb 056h,049h,044h,041h,053h,0ffh	; c655

; ----------------------------------------------------------------------
; DATOS t_cinco_blancos: Texto: cinco espacios
;   0xc65b..0xc661  (6 bytes)
DATA_t_cinco_blancos:
	defb 020h,020h,020h,020h,020h,0ffh	; c65b

; ======================================================================
; CODIGO 0xc661..0xc6e0  (127 bytes)
; ======================================================================


pinta_duelista:		; Pinta la figura A donde esta el duelista
	call 05b8fh		;c661   ; dir_figura - por la tabla de saltos | DE = donde esta la figura A
	ex de,hl			;c664
	ld a,(ix+003h)		;c665   ; que duelista es: 1, 2 o 3
	ld hl,04804h		;c668
	dec a			;c66b   ; el de la izquierda
	jr z,pinta_duelista_1		;c66c
	ld hl,0480ch		;c66e   ; fila 8, columna 12
	dec a			;c671   ; el del centro
	jr z,pinta_duelista_1		;c672
	ld hl,04814h		;c674   ; el de la derecha
pinta_duelista_1:
	ld b,058h		;c677
	ld c,006h		;c679
	call 05b92h		;c67b   ; copia - por la tabla de saltos | copia un dibujo a la pantalla
	ret			;c67e
tiempo_de_sacar:		; Pone el tiempo que tarda en sacar, de 64 a 127
	and 03fh		;c67f   ; de 0 a 63
	or 040h		;c681   ; y 64 mas
	ld (ix+001h),a		;c683   ; pasos que tarda en sacar
	ret			;c686
pierde_vida:		; El BANG, y una vida menos
	call le_han_dado		;c687   ; el BANG
	ld hl,(05b86h)		;c68a   ; donde estan las vidas
	dec (hl)			;c68d
	and a			;c68e
	ret			;c68f

; ----------------------------------------------------------------------
; El final: primero cuenta el disparo antes de tiempo, luego si le han dado, luego la vida extra.
; ----------------------------------------------------------------------
fin_duelo:		; Quita o da vidas
	ld a,(0c6e3h)		;c690   ; distinto de 0: ha tirado antes de tiempo
	and a			;c693
	jp nz,quita_vida		;c694   ; ocho parpadeos de las vidas y una menos
	ld a,(0c6e2h)		;c697   ; 1: le han dado a uno
	and a			;c69a
	jp nz,pierde_vida		;c69b
	ld a,(0c6e4h)		;c69e   ; 1: vida extra
	and a			;c6a1
	jp nz,parpadea_vidas		;c6a2   ; ocho parpadeos de VIDAS y una vida mas
	scf			;c6a5
	ret			;c6a6
escribe_vidas:		; Escribe el rotulo de las vidas
	ld de,050d0h		;c6a7   ; fila 22, columna 16
	ld bc,00702h		;c6aa   ; colores 2
	call 05b80h		;c6ad   ; escribe - por la tabla de saltos | escribe un texto
	ret			;c6b0
parpadea_vidas:		; Ocho parpadeos de VIDAS y una vida mas
	ld b,008h		;c6b1   ; ocho veces
parpadea_vidas_1:
	push bc			;c6b3
	ld hl,0c65bh		;c6b4   ; "cinco espacios"
	call escribe_vidas		;c6b7   ; escribe el rotulo de las vidas
	ld b,010h		;c6ba   ; 16 cuadros
parpadea_vidas_2:
	halt			;c6bc   ; espera al cuadro siguiente
	djnz parpadea_vidas_2		;c6bd   ; la espera
	ld hl,0c655h		;c6bf   ; "VIDAS"
	call escribe_vidas		;c6c2   ; escribe el rotulo de las vidas
	ld b,010h		;c6c5   ; 16 cuadros
parpadea_vidas_3:
	halt			;c6c7   ; espera al cuadro siguiente
	djnz parpadea_vidas_3		;c6c8   ; la espera
	pop bc			;c6ca
	djnz parpadea_vidas_1		;c6cb
	ld hl,(05b86h)		;c6cd   ; donde estan las vidas
	inc (hl)			;c6d0   ; una mas
	scf			;c6d1
	ret			;c6d2
escribe_cifra:		; Escribe la cifra de la cuenta atras
	ld hl,0c6e0h		;c6d3   ; la cifra de la cuenta atras
	ld de,0404fh		;c6d6   ; fila 2, columna 15
	ld bc,00703h		;c6d9   ; colores 3
	call 05b80h		;c6dc   ; escribe - por la tabla de saltos | escribe un texto
	ret			;c6df

; ----------------------------------------------------------------------
; DATOS t_cifra: Texto: la cifra de la cuenta atras
;   0xc6e0..0xc6e2  (2 bytes)
DATA_t_cifra:
	defb 020h,0ffh	; c6e0

; ----------------------------------------------------------------------
; DATOS marcas_duelo: Le han dado, disparo antes de tiempo y vida extra
;   0xc6e2..0xc6e5  (3 bytes)
DATA_marcas_duelo:
	defb 001h,000h,000h	; c6e2

; ======================================================================
; CODIGO 0xc6e5..0xc712  (45 bytes)
; ======================================================================


disparo_malo:		; Ha tirado antes de tiempo: el duelista cae, pero costara una vida
	ld a,004h		;c6e5   ; 4: por el aire
	ld (0c6e3h),a		;c6e7   ; guarda distinto de 0: ha tirado antes de tiempo
	ld (ix+009h),a		;c6ea   ; en que esta
	jp y_suena		;c6ed   ; el disparo del centro, sin perder IX
quita_vida:		; Ocho parpadeos de las vidas y una menos
	ld hl,(05b86h)		;c6f0   ; donde estan las vidas
	dec (hl)			;c6f3
	ld b,008h		;c6f4   ; ocho veces
quita_vida_1:
	push bc			;c6f6
	push hl			;c6f7
	inc (hl)			;c6f8
	call 05b83h		;c6f9   ; pinta_vidas - por la tabla de saltos | pinta las vidas
	ld b,010h		;c6fc   ; 16 cuadros
quita_vida_2:
	halt			;c6fe   ; espera al cuadro siguiente
	djnz quita_vida_2		;c6ff   ; la espera
	pop hl			;c701
	push hl			;c702
	dec (hl)			;c703
	call 05b83h		;c704   ; pinta_vidas - por la tabla de saltos | pinta las vidas
	pop hl			;c707
	ld b,010h		;c708   ; 16 cuadros
quita_vida_3:
	halt			;c70a   ; espera al cuadro siguiente
	djnz quita_vida_3		;c70b   ; la espera
	pop bc			;c70d
	djnz quita_vida_1		;c70e
	scf			;c710
	ret			;c711

; ----------------------------------------------------------------------
; DATOS hueco_11: "jp 0xEA90" y ceros
;   0xc712..0xc720  (14 bytes)
DATA_hueco_11:
	defb 0c3h,090h,0eah,000h,000h,000h,000h,000h,000h,000h,000h,000h,022h,0fbh	; c712  ............".

; ======================================================================
; CODIGO 0xc720..0xc765  (69 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Al acabar la fase 18 sale la estrella, una sola vez por partida.
; ----------------------------------------------------------------------
estrella:		; Pinta la estrella de sheriff
	ld hl,04000h		;c720
	ld de,04001h		;c723
	ld a,006h		;c726   ; tinta 6: amarillo
	call 03002h		;c728   ; borra_con_color - en msx.asm | borra la pantalla con el color A del Spectrum
	jr zx_colores_1		;c72b
zx_colores:		; Resto del Spectrum; no se usa
	ld bc,002ffh		;c72d   ; 2 lineas y 255 columnas
	ld (hl),006h		;c730
	ldir		;c732   ; llena 768 bytes
zx_colores_1:
	ld hl,0408bh		;c734   ; fila 4, columna 11
	ld de,0f600h		;c737   ; la estrella de sheriff
	ld bc,05008h		;c73a   ; 80 lineas y 8 columnas
	call 05b92h		;c73d   ; copia - por la tabla de saltos | copia un dibujo a la pantalla
	ld hl,0c765h		;c740   ; "ESTA ESTRELLA TE ACREDITA COMO"
	ld de,05001h		;c743   ; fila 16, columna 1
	ld bc,00702h		;c746   ; colores 2
	call 05b80h		;c749   ; escribe - por la tabla de saltos | escribe un texto
	ld hl,0c784h		;c74c   ; "SHERIFF HONORARIO DE SOFT CITY"
	ld de,05041h		;c74f   ; fila 18, columna 1
	ld bc,00702h		;c752   ; colores 2
	call 05b80h		;c755   ; escribe - por la tabla de saltos | escribe un texto
	ld hl,0c7a3h		;c758   ; "AHORA CUMPLE CON TU DEBER"
	ld de,05083h		;c75b   ; fila 20, columna 3
	ld bc,00702h		;c75e   ; colores 2
	call 05b80h		;c761   ; escribe - por la tabla de saltos | escribe un texto
	ret			;c764

; ----------------------------------------------------------------------
; DATOS t_estrella_1: Texto: ESTA ESTRELLA TE ACREDITA COMO
;   0xc765..0xc784  (31 bytes)
DATA_t_estrella_1:
	defb 045h,053h,054h,041h,020h,045h,053h,054h,052h,045h,04ch,04ch,041h,020h,054h,045h	; c765  ESTA ESTRELLA TE
	defb 020h,041h,043h,052h,045h,044h,049h,054h,041h,020h,043h,04fh,04dh,04fh,0ffh	; c775   ACREDITA COMO.

; ----------------------------------------------------------------------
; DATOS t_estrella_2: Texto: SHERIFF HONORARIO DE SOFT CITY
;   0xc784..0xc7a3  (31 bytes)
DATA_t_estrella_2:
	defb 053h,048h,045h,052h,049h,046h,046h,020h,048h,04fh,04eh,04fh,052h,041h,052h,049h	; c784  SHERIFF HONORARI
	defb 04fh,020h,044h,045h,020h,053h,04fh,046h,054h,020h,043h,049h,054h,059h,0ffh	; c794  O DE SOFT CITY.

; ----------------------------------------------------------------------
; DATOS t_estrella_3: Texto: AHORA CUMPLE CON TU DEBER, con tres espacios
;   detras
;   0xc7a3..0xc7c0  (29 bytes)
DATA_t_estrella_3:
	defb 041h,048h,04fh,052h,041h,020h,043h,055h,04dh,050h,04ch,045h,020h,043h,04fh,04eh	; c7a3  AHORA CUMPLE CON
	defb 020h,054h,055h,020h,044h,045h,042h,045h,052h,0ffh,0c3h,090h,000h	; c7b3   TU DEBER....

; ======================================================================
; CODIGO 0xc7c0..0xc96f  (431 bytes)
; ======================================================================


menu_y_partida:		; El menu, la partida y la tabla de puntuaciones
	ld hl,(05c78h)		;c7c0   ; en el Spectrum, los cuadros desde que se encendio; aqui es fijo
	ld (0d8ach),hl		;c7c3   ; el azar
	call juega		;c7c6   ; una partida
	ld hl,05c6ah		;c7c9   ; borraba la pantalla: le han quitado el ldir
	ld de,04001h		;c7cc
	ld bc,01affh		;c7cf
	ld (hl),000h		;c7d2
	nop			;c7d4
	nop			;c7d5
	ld b,080h		;c7d6   ; 128 cuadros
	call espera_b		;c7d8   ; espera B cuadros
	ld hl,0cbb4h		;c7db   ; jp escribe
	ld ix,0cd86h		;c7de   ; los puntos, al reves
	jp puntuaciones		;c7e2   ; ensenia la tabla, y pide el nombre si la marca entra
juega:		; Una partida; vuelve cuando no quedan vidas
	ld hl,0cbb4h		;c7e5   ; jp escribe
	call menu		;c7e8   ; pinta el menu y espera
	ld b,000h		;c7eb
	ld a,(05cb0h)		;c7ed   ; 1, teclado; 0, mando
	ld hl,0d39bh		;c7f0   ; el teclado
	dec a			;c7f3   ; 1: el teclado
	jr z,juega_1		;c7f4
	ld hl,0d392h		;c7f6   ; el mando
juega_1:
	ld (0ce12h),hl		;c7f9   ; guarda la rutina que lee el teclado o el mando
	ld hl,0cd86h		;c7fc   ; los puntos, unidades
	ld de,0cd87h		;c7ff   ; los puntos, decenas
	ld (hl),000h		;c802
	ld bc,00006h		;c804
	ldir		;c807   ; llena 7 bytes
	ld a,003h		;c809   ; tres vidas
	ld (0cc59h),a		;c80b   ; guarda las vidas
	ld hl,00101h		;c80e
	ld (0d45ch),hl		;c811   ; guarda la primera de las tres puertas que se ven
	ld hl,00000h		;c814   ; ninguna puerta abierta
	ld (0ce14h),hl		;c817   ; guarda la rutina de la puerta izquierda
	ld (0ce16h),hl		;c81a   ; guarda la rutina de la puerta del centro
	ld (0ce18h),hl		;c81d   ; guarda la rutina de la puerta derecha
	ld hl,02020h		;c820   ; dos espacios
	ld (0ca58h),hl		;c823   ; guarda el dia, en letras
	ld (0ca5ah),hl		;c826   ; guarda la fase, en letras
	ld hl,0cc8dh		;c829   ; las doce casillas del dinero
	ld de,0cc8eh		;c82c
	ld bc,0000dh		;c82f
	ld (hl),000h		;c832   ; ninguna puerta con dinero
	ldir		;c834   ; llena 14 bytes
	call 0355bh		;c836   ; borde_negro - en msx.asm | borde negro; deja A = 1
	inc a			;c839
	ld (0cbcfh),a		;c83a   ; 2; se pierde en 0xC422
	call cuentas_a_cero		;c83d   ; pone a cero la fase y el dia
	call colores_1		;c840   ; el hueco cian, los de las fases normales
	call ensenia_dia		;c843   ; borra y escribe DIA y su numero
	ld a,003h		;c846   ; una cuenta de cada tres
	ld (0ce1bh),a		;c848   ; guarda de cuantas en cuantas vueltas baja la espera de las puertas
	ld hl,00500h		;c84b   ; 1.280 al empezar
	ld (0ce1ch),hl		;c84e   ; guarda la espera de cada vuelta
	ld a,001h		;c851   ; la estrella, por ensenar
	ld (0d191h),a		;c853   ; guarda 1: aun no se ha ensenado la estrella
	ld a,(05cb1h)		;c856   ; por donde se empieza: 1, 2 o 3
	ld hl,0ca4ah		;c859   ; la fase, unidades
	dec a			;c85c
	jr z,fase_1		;c85d   ; fase 1
	call mas_rapido		;c85f   ; quita 64 a la espera de cada vuelta, sin bajar de 64
	inc (hl)			;c862   ; fase 2, sin jugarlo
	call mas_rapido		;c863   ; quita 64 a la espera de cada vuelta, sin bajar de 64
	inc (hl)			;c866   ; el siguiente que se ensenia es el 3
	dec a			;c867
	jr z,fase_3		;c868   ; fase 3 y las siguientes
	call mas_rapido		;c86a   ; quita 64 a la espera de cada vuelta, sin bajar de 64
	inc (hl)			;c86d
	call mas_rapido		;c86e   ; quita 64 a la espera de cada vuelta, sin bajar de 64
	inc (hl)			;c871
	call mas_rapido		;c872   ; quita 64 a la espera de cada vuelta, sin bajar de 64
	inc (hl)			;c875   ; el siguiente es el 6
	jr fase_6		;c876   ; fase 6 y las siguientes

; ----------------------------------------------------------------------
; Las nueve fases del dia 1. Cada una pone quien puede salir, quita 64 a la espera de cada vuelta y se juega.
; ----------------------------------------------------------------------
fase_1:		; Fase 1
	ld hl,0ce42h		;c878   ; los dos clientes, el bandolero y el de los sombreros
	ld (0ce1fh),hl		;c87b   ; guarda quien sale: la rutina de la fase
	call una_fase		;c87e   ; juega una fase y su duelo
	ret c			;c881
	ld hl,0ce6fh		;c882   ; fase 2: tambien el pistolero del bigote
	ld (0ce1fh),hl		;c885   ; guarda quien sale: la rutina de la fase
	call mas_rapido		;c888   ; quita 64 a la espera de cada vuelta, sin bajar de 64
	call una_fase		;c88b   ; juega una fase y su duelo
	ret c			;c88e
fase_3:		; Fase 3 y las siguientes
	ld hl,0ce5fh		;c88f   ; tambien el bandolero grande
	ld (0ce1fh),hl		;c892   ; guarda quien sale: la rutina de la fase
	call mas_rapido		;c895   ; quita 64 a la espera de cada vuelta, sin bajar de 64
	call una_fase		;c898   ; juega una fase y su duelo
	ret c			;c89b
	ld hl,0ce55h		;c89c   ; fase 4: tambien el del traje
	ld (0ce1fh),hl		;c89f   ; guarda quien sale: la rutina de la fase
	call mas_rapido		;c8a2   ; quita 64 a la espera de cada vuelta, sin bajar de 64
	call una_fase		;c8a5   ; juega una fase y su duelo
	ret c			;c8a8
	ld hl,0ce7eh		;c8a9   ; fase 5: el pistolero de negro
	ld (0ce1fh),hl		;c8ac   ; guarda quien sale: la rutina de la fase
	call mas_rapido		;c8af   ; quita 64 a la espera de cada vuelta, sin bajar de 64
	call una_fase		;c8b2   ; juega una fase y su duelo
	ret c			;c8b5
fase_6:		; Fase 6 y las siguientes
	ld hl,0ce8dh		;c8b6   ; el pistolero flaco
	ld (0ce1fh),hl		;c8b9   ; guarda quien sale: la rutina de la fase
	call mas_rapido		;c8bc   ; quita 64 a la espera de cada vuelta, sin bajar de 64
	call una_fase		;c8bf   ; juega una fase y su duelo
	ret c			;c8c2
	ld hl,0ce9ch		;c8c3   ; fase 7: el pistolero alto
	ld (0ce1fh),hl		;c8c6   ; guarda quien sale: la rutina de la fase
	call mas_rapido		;c8c9   ; quita 64 a la espera de cada vuelta, sin bajar de 64
	call una_fase		;c8cc   ; juega una fase y su duelo
	ret c			;c8cf
	ld hl,0ce9ch		;c8d0   ; fase 8
	ld (0ce1fh),hl		;c8d3   ; guarda quien sale: la rutina de la fase
	call mas_rapido		;c8d6   ; quita 64 a la espera de cada vuelta, sin bajar de 64
	call colores_2		;c8d9   ; otros colores en las puertas
	call una_fase		;c8dc   ; juega una fase y su duelo
	ret c			;c8df
	ld hl,0ce9ch		;c8e0   ; fase 9
	ld (0ce1fh),hl		;c8e3   ; guarda quien sale: la rutina de la fase
	call mas_rapido		;c8e6   ; quita 64 a la espera de cada vuelta, sin bajar de 64
	call colores_3		;c8e9   ; y otros
	call una_fase		;c8ec   ; juega una fase y su duelo
	ret c			;c8ef

; ----------------------------------------------------------------------
; De aqui en adelante cada vuelta es un dia de nueve fases, todas con el reparto de la fase 7: siete con los colores normales y dos con los otros.
; ----------------------------------------------------------------------
dia_siguiente:		; Otro dia de nueve fases
	call colores_1		;c8f0   ; el hueco cian, los de las fases normales
	call ensenia_dia		;c8f3   ; DIA + 1
	ld b,007h		;c8f6   ; siete fases
dia_siguiente_1:
	push bc			;c8f8   ; los que quedan
	call una_fase		;c8f9   ; juega una fase y su duelo
	pop bc			;c8fc
	ret c			;c8fd   ; no quedan vidas
	push bc			;c8fe
	call mas_rapido		;c8ff   ; quita 64 a la espera de cada vuelta, sin bajar de 64
	pop bc			;c902
	djnz dia_siguiente_1		;c903
	call colores_2		;c905   ; el hueco azul, los de la fase 8
	call una_fase		;c908   ; juega una fase y su duelo
	ret c			;c90b   ; no quedan vidas
	call colores_3		;c90c   ; el hueco negro, los de la fase 9
	call una_fase		;c90f   ; juega una fase y su duelo
	ret c			;c912   ; no quedan vidas
	ld hl,0d191h		;c913   ; 1: aun no se ha ensenado la estrella
	ld a,(hl)			;c916
	ld (hl),000h		;c917
	and a			;c919   ; la primera vez?
	jr z,dia_siguiente		;c91a   ; no: otro dia
	ld hl,0cbb4h		;c91c   ; jp escribe
	ld de,05b80h		;c91f   ; la tabla de saltos
	ld bc,00040h		;c922
	ldir		;c925   ; copia 64 bytes
	call estrella		;c927   ; pinta la estrella de sheriff
	call espera_b		;c92a   ; espera B cuadros
	call espera_b		;c92d   ; espera B cuadros
	call espera_b		;c930   ; espera B cuadros
	call espera_b		;c933   ; espera B cuadros
	call 034deh		;c936   ; espera_tecla - en msx.asm | hasta que se pulse una tecla
	nop			;c939   ; lo que leia el teclado del Spectrum, quitado
	nop			;c93a
	nop			;c93b
	nop			;c93c
	nop			;c93d
	nop			;c93e
	jr dia_siguiente		;c93f
mas_rapido:		; Quita 64 a la espera de cada vuelta, sin bajar de 64
	push af			;c941
	push hl			;c942
	ld hl,(0ce1ch)		;c943   ; la espera de cada vuelta
	ld bc,00040h		;c946
	and a			;c949
	sbc hl,bc		;c94a   ; 64 menos
	ld a,h			;c94c
	or l			;c94d
	jr nz,mas_rapido_1		;c94e   ; no ha llegado a 0
	ld hl,00040h		;c950   ; no baja de 64
mas_rapido_1:
	ld (0ce1ch),hl		;c953   ; guarda la espera de cada vuelta
	pop hl			;c956
	pop af			;c957
	ret			;c958

; ----------------------------------------------------------------------
; Los colores de la puerta segun esta abierta, de siete casillas: un poco, medio y del todo.
; ----------------------------------------------------------------------
colores_1:		; El hueco cian, los de las fases normales
	ld hl,0c96fh		;c959   ; colores de las puertas de las fases normales
	jr pon_colores		;c95c   ; copia los 24 colores
colores_2:		; El hueco azul, los de la fase 8
	ld hl,0c987h		;c95e   ; colores de la fase 8
	jr pon_colores		;c961   ; copia los 24 colores
colores_3:		; El hueco negro, los de la fase 9
	ld hl,0c99fh		;c963   ; colores de la fase 9
pon_colores:		; Copia los 24 colores
	ld de,0d6b9h		;c966   ; los colores de la puerta poco abierta, medio abierta y abierta
	ld bc,00018h		;c969
	ldir		;c96c   ; copia 24 bytes
	ret			;c96e

; ----------------------------------------------------------------------
; DATOS puertas_1: Colores de las puertas de las fases normales: poco, medio y
;   del todo abierta
;   0xc96f..0xc987  (24 bytes)
DATA_puertas_1:
	defb 028h,028h,030h,030h,030h,030h,030h,030h	; c96f  ((000000
	defb 028h,028h,028h,028h,030h,030h,030h,030h	; c977  ((((0000
	defb 028h,028h,028h,028h,028h,028h,030h,028h	; c97f  ((((((0(

; ----------------------------------------------------------------------
; DATOS puertas_2: Colores de la fase 8
;   0xc987..0xc99f  (24 bytes)
DATA_puertas_2:
	defb 00dh,00dh,030h,030h,030h,030h,030h,030h	; c987  ..000000
	defb 00dh,00dh,00dh,00dh,030h,030h,030h,030h	; c98f  ....0000
	defb 00dh,00dh,00dh,00dh,00dh,00dh,030h,00dh	; c997  ......0.

; ----------------------------------------------------------------------
; DATOS puertas_3: Colores de la fase 9
;   0xc99f..0xc9b7  (24 bytes)
DATA_puertas_3:
	defb 005h,005h,030h,030h,030h,030h,030h,030h	; c99f  ..000000
	defb 005h,005h,005h,005h,030h,030h,030h,030h	; c9a7  ....0000
	defb 005h,005h,005h,005h,005h,005h,030h,005h	; c9af  ......0.

; ======================================================================
; CODIGO 0xc9b7..0xca4a  (147 bytes)
; ======================================================================


prepara_fase:		; Vacia las casillas del dinero, pasa de fase y la ensenia
	ld hl,00101h		;c9b7   ; las puertas 1, 2 y 3
	ld (0d45ch),hl		;c9ba   ; guarda la primera de las tres puertas que se ven
	ld hl,0cc8dh		;c9bd   ; las doce casillas del dinero
	ld de,0cc8eh		;c9c0
	ld bc,0000dh		;c9c3
	ld (hl),000h		;c9c6
	ldir		;c9c8   ; llena 14 bytes
	xor a			;c9ca
	call borra		;c9cb   ; borra la pantalla
	jr rotulo_fase		;c9ce   ; suma uno a la fase y la escribe
borra:		; Borra la pantalla
	jp 03000h		;c9d0   ; borra_pantalla - en msx.asm | borra la pantalla, fondo negro y tinta blanca
zx_borra_2:		; Resto del Spectrum; no se usa
	ld de,04001h		;c9d3
	ld bc,01affh		;c9d6
	ld (hl),a			;c9d9
	ldir		;c9da   ; llena 6912 bytes
	ret			;c9dc
rotulo_fase:		; Suma uno a la fase y la escribe
	ld hl,0ca4eh		;c9dd   ; "FASE"
	ld de,0ca5ch		;c9e0   ; el rotulo que toca
	ld bc,00005h		;c9e3
	ldir		;c9e6   ; copia 5 bytes
	ld hl,(0ca5ah)		;c9e8   ; la fase, en letras
	ld (0ca61h),hl		;c9eb   ; guarda el numero del rotulo
	ld hl,0ca4ah		;c9ee   ; la fase, unidades
	call cuenta_y_escribe		;c9f1   ; suma uno a la cuenta de HL y escribe el rotulo
	ld hl,(0ca61h)		;c9f4   ; el numero del rotulo
	ld (0ca5ah),hl		;c9f7   ; guarda la fase, en letras
	ret			;c9fa
rotulo_dia_n:		; Suma uno al dia y lo escribe
	ld hl,0ca53h		;c9fb   ; "DIA"
	ld de,0ca5ch		;c9fe   ; el rotulo que toca
	ld bc,00005h		;ca01
	ldir		;ca04   ; copia 5 bytes
	ld hl,(0ca58h)		;ca06   ; el dia, en letras
	ld (0ca61h),hl		;ca09   ; guarda el numero del rotulo
	ld hl,0ca4ch		;ca0c   ; el dia, unidades
	call cuenta_y_escribe		;ca0f   ; suma uno a la cuenta de HL y escribe el rotulo
	ld hl,(0ca61h)		;ca12   ; el numero del rotulo
	ld (0ca58h),hl		;ca15   ; guarda el dia, en letras
	ret			;ca18
cuenta_y_escribe:		; Suma uno a la cuenta de HL y escribe el rotulo
	ld a,(hl)			;ca19
	inc a			;ca1a
	cp 00ah		;ca1b   ; pasa de 9?
	jr nc,cuenta_y_escribe_1		;ca1d
	ld (hl),a			;ca1f
	add a,030h		;ca20   ; en letra
	ld (0ca62h),a		;ca22   ; guarda las unidades del rotulo
	jr cuenta_y_escribe_2		;ca25
cuenta_y_escribe_1:
	ld (hl),000h		;ca27   ; a cero
	inc hl			;ca29
	inc (hl)			;ca2a   ; y una decena mas
	ld a,(hl)			;ca2b
	add a,030h		;ca2c
	ld (0ca61h),a		;ca2e   ; guarda el numero del rotulo
	dec hl			;ca31
	ld a,(hl)			;ca32
	add a,030h		;ca33
	ld (0ca62h),a		;ca35   ; guarda las unidades del rotulo
cuenta_y_escribe_2:
	ld hl,0ca5ch		;ca38   ; el rotulo que toca
	ld de,0486ch		;ca3b   ; fila 11, columna 12
	ld bc,00703h		;ca3e   ; colores 3
	call escribe		;ca41   ; escribe un texto
	ld b,050h		;ca44   ; 80 cuadros
cuenta_y_escribe_3:
	halt			;ca46   ; espera al cuadro siguiente
	djnz cuenta_y_escribe_3		;ca47   ; la espera
	ret			;ca49

; ----------------------------------------------------------------------
; DATOS cuentas: La fase y el dia: unidades y decenas de cada uno
;   0xca4a..0xca4e  (4 bytes)
DATA_cuentas:
	defb 020h,020h,020h,020h	; ca4a

; ----------------------------------------------------------------------
; DATOS t_fase: Texto: FASE
;   0xca4e..0xca53  (5 bytes)
DATA_t_fase:
	defb 046h,041h,053h,045h,020h	; ca4e

; ----------------------------------------------------------------------
; DATOS t_dia: Texto: DIA
;   0xca53..0xca58  (5 bytes)
DATA_t_dia:
	defb 020h,044h,049h,041h,020h	; ca53

; ----------------------------------------------------------------------
; DATOS numeros: El dia y la fase, en letras
;   0xca58..0xca5c  (4 bytes)
DATA_numeros:
	defb 020h,020h,020h,020h	; ca58

; ----------------------------------------------------------------------
; DATOS t_rotulo: El rotulo que se escribe: DIA o FASE y su numero
;   0xca5c..0xca64  (8 bytes)
DATA_t_rotulo:
	defb 046h,041h,053h,045h,020h,030h,030h,0ffh	; ca5c  FASE 00.

; ======================================================================
; CODIGO 0xca64..0xca80  (28 bytes)
; ======================================================================


ensenia_dia:		; Borra y escribe DIA y su numero
	xor a			;ca64
	call borra		;ca65   ; borra la pantalla
	call rotulo_dia_n		;ca68   ; suma uno al dia y lo escribe
	ret			;ca6b
cuentas_a_cero:		; Pone a cero la fase y el dia
	ld hl,00000h		;ca6c
	ld (0ca4ah),hl		;ca6f   ; guarda la fase, unidades
	ld (0ca4ch),hl		;ca72   ; guarda el dia, unidades
	ld a,020h		;ca75
	ld hl,0ca61h		;ca77   ; el numero del rotulo
	ld (hl),a			;ca7a
	inc hl			;ca7b
	ld a,030h		;ca7c
	ld (hl),a			;ca7e
	ret			;ca7f

; ----------------------------------------------------------------------
; DATOS fase_acabada: Distinto de 0 cuando las doce puertas tienen dinero
;   0xca80..0xca81  (1 bytes)
DATA_fase_acabada:
	defb 000h	; ca80

; ======================================================================
; CODIGO 0xca81..0xcbb4  (307 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Una fase: las doce puertas, el parpadeo de las bolsas y el duelo.
; ----------------------------------------------------------------------
una_fase:		; Juega una fase y su duelo; con acarreo, no quedan vidas
	call juega_fase		;ca81   ; ensenia la fase y abre el banco
	ret c			;ca84   ; no quedan vidas
	ld b,010h		;ca85   ; 16 parpadeos
una_fase_1:
	push bc			;ca87
	ld a,b			;ca88
	and 001h		;ca89   ; vacias o con bolsa, por turnos
	call llena_dinero		;ca8b   ; pone las doce casillas del dinero a A y las pinta
	ld b,010h		;ca8e   ; 16 cuadros
	call espera_b		;ca90   ; espera B cuadros
	pop bc			;ca93
	djnz una_fase_1		;ca94
	ld b,030h		;ca96   ; 48 cuadros
	call espera_b		;ca98   ; espera B cuadros
	ld a,b			;ca9b   ; B = 0: vacias
	call llena_dinero		;ca9c   ; pone las doce casillas del dinero a A y las pinta
	call numero_al_azar		;ca9f   ; A = un numero al azar
	ld b,a			;caa2   ; el de la izquierda
	ld a,r		;caa3   ; el registro R
	ld c,a			;caa5   ; el del centro
	add a,b			;caa6   ; la suma de los dos
	ld d,a			;caa7   ; el de la derecha
	ld a,(0cbcfh)		;caa8   ; los duelos ganados mas uno
	ld hl,0cbb4h		;caab   ; jp escribe
	call duelo		;caae   ; hace el duelo y devuelve los duelos ganados
	ld (0cbcfh),a		;cab1   ; guarda los duelos ganados mas uno
	ld b,000h		;cab4
	jp espera_b		;cab6   ; espera B cuadros
llena_dinero:		; Pone las doce casillas del dinero a A y las pinta
	ld hl,0cc8dh		;cab9   ; las doce casillas del dinero
	ld de,0cc8eh		;cabc
	ld bc,0000dh		;cabf
	ld (hl),a			;cac2
	ldir		;cac3   ; llena 14 bytes
	jp marca_dinero		;cac5   ; apunta el dinero y pinta las doce casillas
juega_fase:		; Ensenia la fase y abre el banco
	call prepara_fase		;cac8   ; vacia las casillas del dinero, pasa de fase y la ensenia
sigue_fase:		; Sigue la fase: aqui se vuelve tras perder una vida, con el dinero que ya habia
	xor a			;cacb
	ld (0d2feh),a		;cacc   ; guarda como acaba el paso: 1, le han dado; 2, ha matado a un inocente; 5, la bomba
	call pinta_fase		;cacf   ; pinta la pantalla de juego entera
	jr vuelta		;cad2   ; una vuelta de la partida
pinta_fase:		; Pinta la pantalla de juego entera
	call cierra_puertas		;cad4   ; deja las tres puertas sin rutina
	call pinta_banco		;cad7   ; pinta la pantalla y las tres puertas cerradas
	call pinta_vidas		;cada   ; pinta las vidas
	call marca_dinero		;cadd   ; apunta el dinero y pinta las doce casillas
	call pinta_puntos		;cae0   ; escribe los puntos
	call marca_vistas		;cae3   ; enciende las casillas de las tres puertas que se ven
	ret			;cae6

; ----------------------------------------------------------------------
; La vuelta de la partida. Al empezar hay tres cosas que en el MSX no pasan nunca: donde cabia un in a,(0xFE), que lee el teclado del Spectrum
; (0xDB, 0xFE), hay un ld a,0xFF (0x3E, 0xFF), o sea, ninguna tecla pulsada. Son el abandono, un truco (0xFD80) y la pausa.
; ----------------------------------------------------------------------
vuelta:		; Una vuelta de la partida
	ld a,07fh		;cae7   ; la fila de SPACE en el Spectrum
	ld a,0ffh		;cae9   ; siempre 0xFF
	rra			;caeb   ; SPACE
	jr c,pausa		;caec   ; la pausa del Spectrum
	ld a,0feh		;caee   ; la fila de CAPS SHIFT
	ld a,0ffh		;caf0   ; siempre 0xFF
	rra			;caf2   ; CAPS SHIFT
	jr c,pausa		;caf3   ; la pausa del Spectrum
	ld hl,0cbb4h		;caf5   ; las dos
	call truco		;caf8   ; 255 vidas o vuelta al menu
pausa:		; La pausa del Spectrum; no entra nunca
	ld a,0feh		;cafb   ; la fila de CAPS SHIFT a V
	ld a,0ffh		;cafd   ; siempre 0xFF
	bit 1,a		;caff   ; Z
	jr nz,vuelta_mando		;cb01   ; lee el mando y espera
pausa_1:
	ld a,0feh		;cb03
	ld a,0ffh		;cb05
	bit 2,a		;cb07   ; hasta que se pulse X
	jr nz,pausa_1		;cb09
vuelta_mando:		; Lee el mando y espera
	call lee_y_dispara		;cb0b   ; lee el mando y hace el disparo
	ld bc,(0ce1ch)		;cb0e   ; la espera: 1.280 menos 64 por fase
vuelta_mando_1:
	dec bc			;cb12   ; 28 ciclos por cuenta, mas o menos
	ld a,b			;cb13
	or c			;cb14
	jr nz,vuelta_mando_1		;cb15   ; hasta que BC llegue a 0
	call corre_puertas		;cb17   ; mover, si las tres estan cerradas
	call limpia_hueco		;cb1a   ; para borrar letras
	ld ix,0d165h		;cb1d   ; la puerta izquierda
	ld (ix+008h),000h		;cb21   ; 1: por esta puerta ha entrado dinero
	ld hl,0ce14h		;cb25   ; la rutina de la puerta izquierda
	ld a,(hl)			;cb28   ; con rutina, tiene la puerta abierta
	inc hl			;cb29
	or (hl)			;cb2a
	push af			;cb2b
	call z,toca_abrir		;cb2c   ; si no, a ver si le toca abrirse
	pop af			;cb2f
	jr z,puerta_2		;cb30   ; la puerta del centro
	ld hl,(0ce14h)		;cb32   ; la rutina de la puerta izquierda
	ld de,puerta_2		;cb35   ; donde vuelve la rutina
	push de			;cb38
	ld a,001h		;cb39   ; la puerta 1
	ld (0ce1ah),a		;cb3b   ; guarda la puerta que se mira: 1, 2 o 3
	jp (hl)			;cb3e
puerta_2:		; La puerta del centro
	ld ix,0d173h		;cb3f   ; la ficha de la puerta del centro
	ld (ix+008h),000h		;cb43   ; 1: por esta puerta ha entrado dinero
	ld hl,0ce16h		;cb47   ; la rutina de la puerta del centro
	ld a,(hl)			;cb4a
	inc hl			;cb4b
	or (hl)			;cb4c
	push af			;cb4d
	call z,toca_abrir		;cb4e   ; cuenta la espera y, si acaba, elige quien sale
	pop af			;cb51
	jr z,puerta_3		;cb52   ; la puerta de la derecha
	ld hl,(0ce16h)		;cb54   ; la rutina de la puerta del centro
	ld de,puerta_3		;cb57   ; donde vuelve la rutina
	push de			;cb5a
	ld a,002h		;cb5b   ; la puerta 2
	ld (0ce1ah),a		;cb5d   ; guarda la puerta que se mira: 1, 2 o 3
	jp (hl)			;cb60
puerta_3:		; La puerta de la derecha
	ld ix,0d181h		;cb61   ; la ficha de la puerta derecha
	ld (ix+008h),000h		;cb65   ; 1: por esta puerta ha entrado dinero
	ld hl,0ce18h		;cb69   ; la rutina de la puerta derecha
	ld a,(hl)			;cb6c
	inc hl			;cb6d
	or (hl)			;cb6e
	push af			;cb6f
	call z,toca_abrir		;cb70   ; cuenta la espera y, si acaba, elige quien sale
	pop af			;cb73
	jr z,fin_vuelta		;cb74   ; mira como ha acabado la vuelta
	ld hl,(0ce18h)		;cb76   ; la rutina de la puerta derecha
	ld de,fin_vuelta		;cb79   ; donde vuelve la rutina
	push de			;cb7c
	ld a,003h		;cb7d   ; la puerta 3
	ld (0ce1ah),a		;cb7f   ; guarda la puerta que se mira: 1, 2 o 3
	jp (hl)			;cb82
fin_vuelta:		; Mira como ha acabado la vuelta
	ld a,(0d2feh)		;cb83   ; como acaba el paso: 1, le han dado; 2, ha matado a un inocente; 5, la bomba
	bit 0,a		;cb86   ; le han dado
	jp nz,muere		;cb88   ; le han dado, o le ha estallado la bomba
	bit 1,a		;cb8b   ; ha disparado a un inocente
	jp nz,mata_inocente		;cb8d   ; ha disparado a un inocente
	call suma_todo		;cb90   ; suma los puntos de las tres puertas
	ld hl,0d190h		;cb93   ; 1: ha entrado dinero
	ld a,(hl)			;cb96   ; ha entrado dinero?
	and a			;cb97
	ld (hl),000h		;cb98
	call nz,llega_dinero		;cb9a   ; si
	jp vuelta		;cb9d
llega_dinero:		; La musiquilla del dinero y su casilla
	call musiquilla		;cba0   ; el dolar y sus cuatro notas
	jp marca_dinero		;cba3   ; apunta el dinero y pinta las doce casillas
limpia_hueco:		; Pone a cero 0x5B00-0x5BFF
	ld hl,05b00h		;cba6   ; el hueco para borrar letras
	ld de,05b01h		;cba9
	ld bc,000ffh		;cbac
	ld (hl),000h		;cbaf
	ldir		;cbb1   ; llena 256 bytes
	ret			;cbb3

; ----------------------------------------------------------------------
; DATOS tabla_saltos: jp escribe; jp pinta_vidas; direccion de las vidas; ld
;   hl,(0xCE12) y jp (hl), leer el mando; jp suma_puntos; jp dir_figura; jp
;   copia
;   0xcbb4..0xcbc6  (18 bytes)

; ----------------------------------------------------------------------
; La tabla de saltos que las demas piezas se copian a 0x5B80.
; ----------------------------------------------------------------------
DATA_tabla_saltos:
	defb 0c3h,0d2h,0cbh,0c3h,05ah,0cch,059h,0cch,02ah,012h,0ceh,0e9h,0c3h,0dch,0cdh,0c3h	; cbb4  ....Z.Y.*.......
	defb 0b0h,0d5h	; cbc4

; ======================================================================
; CODIGO 0xcbc6..0xcbc9  (3 bytes)
; ======================================================================


salto_copia:		; Salto a la copia a la pantalla
	jp copia		;cbc6   ; copia un dibujo a la pantalla

; ----------------------------------------------------------------------
; DATOS tabla_saltos_2: jp copia_xor; jp pinta_puntos
;   0xcbc9..0xcbcf  (6 bytes)
DATA_tabla_saltos_2:
	defb 0c3h,0fah,0d5h,0c3h,090h,0cdh	; cbc9

; ----------------------------------------------------------------------
; DATOS duelos_y_color: Los duelos ganados, y el color del texto que se
;   escribe
;   0xcbcf..0xcbd2  (3 bytes)
DATA_duelos_y_color:
	defb 000h,000h,000h	; cbcf

; ======================================================================
; CODIGO 0xcbd2..0xcc38  (102 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; HL = texto acabado en 0xFF; DE = direccion de la pantalla del Spectrum; C = color. Solo hay letras, numeros y espacio.
; ----------------------------------------------------------------------
escribe:		; Escribe un texto
	ld (0cbd0h),bc		;cbd2   ; guarda el color del texto
escribe_1:
	ld a,(hl)			;cbd6
	cp 0ffh		;cbd7   ; fin del texto
	ret z			;cbd9
	cp 030h		;cbda   ; el 0
	jr nz,escribe_2		;cbdc
	ld a,03ah		;cbde   ; va detras del 9
escribe_2:
	push hl			;cbe0
	push de			;cbe1
	call una_letra		;cbe2   ; escribe una letra
	pop de			;cbe5
	pop hl			;cbe6
	inc hl			;cbe7   ; la letra siguiente
	inc e			;cbe8   ; la columna siguiente
	ld a,e			;cbe9
	and 01fh		;cbea
	jr nz,escribe_1		;cbec   ; sin acabar la fila
	ld a,e			;cbee
	add a,020h		;cbef   ; dos filas mas abajo
	ld e,a			;cbf1
	and 0e0h		;cbf2
	jr nz,escribe_1		;cbf4
	ld a,d			;cbf6
	add a,008h		;cbf7   ; el tercio siguiente
	ld d,a			;cbf9
	jr escribe_1		;cbfa
una_letra:		; Escribe una letra
	cp 020h		;cbfc   ; el espacio
	jr nz,una_letra_1		;cbfe
	ld hl,05b00h		;cc00   ; el hueco para borrar letras
	ld bc,01001h		;cc03   ; 16 lineas y 1 columnas
	ex de,hl			;cc06
	push hl			;cc07
	call copia		;cc08   ; copia un dibujo a la pantalla
	pop hl			;cc0b
	jr una_letra_3		;cc0c
una_letra_1:
	cp 041h		;cc0e   ; una letra
	jr nc,una_letra_2		;cc10
	add a,02ah		;cc12   ; los numeros van detras de la Z
una_letra_2:
	sub 041h		;cc14
	add a,00ah		;cc16   ; la A es la letra 10
	push de			;cc18
	call dibujo_letra		;cc19   ; pinta la letra numero A
	pop hl			;cc1c
una_letra_3:
	call dir_zx_color		;cc1d   ; pasa HL de la pantalla del Spectrum a sus colores
	ld bc,(0cbd0h)		;cc20   ; el color del texto
	jp 03272h		;cc24   ; color_letra - en msx.asm | pinta los colores de una letra
zx_pone_color:		; Resto del Spectrum; no se usa
	nop			;cc27
	add hl,de			;cc28
	ld (hl),c			;cc29
	ret			;cc2a
dir_zx_color:		; Pasa HL de la pantalla del Spectrum a sus colores
	ld a,h			;cc2b
	and 018h		;cc2c   ; el tercio
	sra a		;cc2e
	sra a		;cc30
	sra a		;cc32
	add a,058h		;cc34
	ld h,a			;cc36
	ret			;cc37

; ----------------------------------------------------------------------
; DATOS rutina_de_copia: La direccion de 0xD5E6, para 0xC300
;   0xcc38..0xcc3a  (2 bytes)
DATA_rutina_de_copia:
	defb 0e6h,0d5h	; cc38

; ======================================================================
; CODIGO 0xcc3a..0xcc59  (31 bytes)
; ======================================================================


pinta_banco:		; Pinta la pantalla y las tres puertas cerradas
	ld ix,0cc38h		;cc3a   ; la direccion de 0xD5E6, para 0xC300
	call monta_pantalla		;cc3e   ; pinta la pantalla de juego, sin las puertas
	ld a,001h		;cc41
	ld (0ce1ah),a		;cc43   ; guarda la puerta que se mira: 1, 2 o 3
	call pinta_cerrada		;cc46   ; pinta la puerta cerrada
	ld a,002h		;cc49
	ld (0ce1ah),a		;cc4b   ; guarda la puerta que se mira: 1, 2 o 3
	call pinta_cerrada		;cc4e   ; pinta la puerta cerrada
	ld a,003h		;cc51
	ld (0ce1ah),a		;cc53   ; guarda la puerta que se mira: 1, 2 o 3
	jp pinta_cerrada		;cc56   ; pinta la puerta cerrada

; ----------------------------------------------------------------------
; DATOS vidas: Las vidas
;   0xcc59..0xcc5a  (1 bytes)
DATA_vidas:
	defb 003h	; cc59

; ======================================================================
; CODIGO 0xcc5a..0xcc8d  (51 bytes)
; ======================================================================


pinta_vidas:		; Pinta las vidas
	ld b,005h		;cc5a   ; cinco sitios
	ld hl,050b6h		;cc5c
pinta_vidas_1:
	push bc			;cc5f
	ld de,05b00h		;cc60   ; en blanco
	call trozo_vida		;cc63   ; pinta 24 x 16 puntos
	inc hl			;cc66
	inc hl			;cc67
	pop bc			;cc68
	djnz pinta_vidas_1		;cc69
	ld a,(0cc59h)		;cc6b   ; las vidas
	and a			;cc6e
	ret z			;cc6f
	cp 006h		;cc70
	ret nc			;cc72   ; mas de cinco no caben
	ld b,a			;cc73
	ld hl,050b6h		;cc74
otra_vida:		; Un muneco
	push bc			;cc77
	call muneco		;cc78   ; pinta el muneco de una vida
	inc hl			;cc7b
	inc hl			;cc7c
	pop bc			;cc7d
	djnz otra_vida		;cc7e
	ret			;cc80
muneco:		; Pinta el muneco de una vida
	ld de,0ffb8h		;cc81   ; el muneco de una vida, 24 lineas de 2 bytes
trozo_vida:		; Pinta 24 x 16 puntos
	push hl			;cc84
	ld bc,01802h		;cc85   ; 24 lineas y 2 columnas
	call copia		;cc88   ; copia un dibujo a la pantalla
	pop hl			;cc8b
	ret			;cc8c

; ----------------------------------------------------------------------
; DATOS dinero: Las doce puertas: 1, ya ha entrado dinero
;   0xcc8d..0xcc99  (12 bytes)
DATA_dinero:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cc8d  ............

; ----------------------------------------------------------------------
; DATOS dinero_pasado: Dos mas: la 13 y la 14 son la 1 y la 2
;   0xcc99..0xcc9b  (2 bytes)
DATA_dinero_pasado:
	defb 000h,000h	; cc99

; ======================================================================
; CODIGO 0xcc9b..0xcd86  (235 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Suma el dinero de las tres puertas que se ven a las doce casillas de arriba, y mira si estan todas.
; ----------------------------------------------------------------------
marca_dinero:		; Apunta el dinero y pinta las doce casillas
	ld a,(0d45ch)		;cc9b   ; la primera puerta que se ve
	ld l,a			;cc9e
	ld h,000h		;cc9f
	ld de,0cc8ch		;cca1
	add hl,de			;cca4
	ld ix,0d165h		;cca5   ; la izquierda
	ld a,(ix+008h)		;cca9   ; 1: por esta puerta ha entrado dinero
	or (hl)			;ccac
	ld (hl),a			;ccad
	inc hl			;ccae
	ld ix,0d173h		;ccaf   ; la ficha de la puerta del centro
	ld a,(ix+008h)		;ccb3   ; 1: por esta puerta ha entrado dinero
	or (hl)			;ccb6
	ld (hl),a			;ccb7
	inc hl			;ccb8
	ld ix,0d181h		;ccb9   ; la ficha de la puerta derecha
	ld a,(ix+008h)		;ccbd   ; 1: por esta puerta ha entrado dinero
	or (hl)			;ccc0
	ld (hl),a			;ccc1
	ld de,0cc99h		;ccc2   ; la 13 es la 1
	ld hl,0cc8dh		;ccc5   ; las doce casillas del dinero
	ld a,(de)			;ccc8
	or (hl)			;ccc9   ; la 14 es la 2
	ld (hl),a			;ccca
	inc hl			;cccb
	inc de			;cccc
	ld a,(de)			;cccd
	or (hl)			;ccce
	ld (hl),a			;cccf
	call doce_casillas		;ccd0   ; pinta las doce casillas, seis a cada lado
	ld de,0cc8dh		;ccd3   ; las doce casillas del dinero
	ld hl,0ca80h		;ccd6   ; distinto de 0: las doce puertas tienen dinero
	ld (hl),000h		;ccd9
	ld b,00ch		;ccdb   ; doce puertas
marca_dinero_1:
	ld a,(de)			;ccdd
	and a			;ccde   ; vacia
	ret z			;ccdf   ; falta una
	inc de			;cce0
	djnz marca_dinero_1		;cce1
	ld (hl),a			;cce3   ; A = 1: estan todas
	ret			;cce4
una_casilla:		; Pinta la casilla del dinero A
	add a,a			;cce5   ; cada casilla son dos columnas
	add a,l			;cce6
	ld l,a			;cce7
	ld de,0ff78h		;cce8   ; la casilla del dinero, vacia y con el dolar, de 16 lineas de 2 bytes
	ld a,(ix+000h)		;cceb   ; su hueco en la lista de rutinas
	and a			;ccee   ; vacia o con el dolar?
	jr z,una_casilla_1		;ccef
	ld de,0ff98h		;ccf1   ; con el dolar
una_casilla_1:
	ld bc,01002h		;ccf4   ; 16 lineas y 2 columnas
	call copia		;ccf7   ; copia un dibujo a la pantalla
	ret			;ccfa
doce_casillas:		; Pinta las doce casillas, seis a cada lado
	ld ix,0cc8dh		;ccfb   ; las doce casillas del dinero
	ld hl,0401fh		;ccff
	ld a,001h		;cd02   ; la primera
	call doce_casillas_1		;cd04
	ld hl,04025h		;cd07
doce_casillas_1:
	ld b,006h		;cd0a   ; seis casillas
doce_casillas_2:
	push bc			;cd0c
	push hl			;cd0d
	push af			;cd0e
	call una_casilla		;cd0f   ; pinta la casilla del dinero A
	pop af			;cd12
	pop hl			;cd13
	pop bc			;cd14
	inc ix		;cd15
	inc a			;cd17
	djnz doce_casillas_2		;cd18
	ret			;cd1a
mata_inocente:		; Ha disparado a un inocente: parpadea una vida y la pierde
	ld b,00ah		;cd1b   ; 10 cuadros
	call espera_b		;cd1d   ; espera B cuadros
	ld hl,0cc59h		;cd20   ; parpadea la ultima
	ld b,005h		;cd23   ; cinco veces
mata_inocente_1:
	push bc			;cd25
	dec (hl)			;cd26
	push hl			;cd27
	call pinta_vidas		;cd28   ; pinta las vidas
	ld b,010h		;cd2b   ; 16 cuadros
	call espera_b		;cd2d   ; espera B cuadros
	pop hl			;cd30
	inc (hl)			;cd31
	push hl			;cd32
	call pinta_vidas		;cd33   ; pinta las vidas
	ld b,010h		;cd36   ; 16 cuadros
	call espera_b		;cd38   ; espera B cuadros
	pop hl			;cd3b
	pop bc			;cd3c
	djnz mata_inocente_1		;cd3d
	ld a,(hl)			;cd3f
	dec a			;cd40
	ld (hl),a			;cd41
	jp nz,sigue_fase		;cd42   ; quedan
	scf			;cd45   ; no quedan
	ret			;cd46
muere:		; Le han dado, o le ha estallado la bomba
	ld a,(0d2feh)		;cd47   ; como acaba el paso: 1, le han dado; 2, ha matado a un inocente; 5, la bomba
	bit 2,a		;cd4a
	jr z,muere_1		;cd4c   ; la bomba
	call explosion		;cd4e   ; la bomba
	jr muere_2		;cd51
muere_1:
	call le_han_dado		;cd53   ; el BANG
muere_2:
	call cierra_puertas		;cd56   ; las tres puertas, sin rutina
	ld hl,0cc59h		;cd59   ; las vidas
	ld a,(hl)			;cd5c
	dec a			;cd5d
	ld (hl),a			;cd5e
	jp nz,sigue_fase		;cd5f   ; quedan
	scf			;cd62   ; no quedan
	ret			;cd63
espera_b:		; Espera B cuadros
	halt			;cd64   ; espera al cuadro siguiente
	djnz espera_b		;cd65   ; la espera
	ret			;cd67
cierra_puertas:		; Deja las tres puertas sin rutina
	ld ix,0d165h		;cd68   ; la ficha de la puerta izquierda
	call suelta_puerta		;cd6c   ; deja la puerta sin rutina
	ld ix,0d173h		;cd6f   ; la ficha de la puerta del centro
	call suelta_puerta		;cd73   ; deja la puerta sin rutina
	ld ix,0d181h		;cd76   ; la ficha de la puerta derecha
	call suelta_puerta		;cd7a   ; deja la puerta sin rutina
	ret			;cd7d
zx_escribe:		; Resto del Spectrum: escribia con la ROM; no se usa
	ld a,(hl)			;cd7e
	cp 0ffh		;cd7f
	ret z			;cd81
	rst 10h			;cd82
	inc hl			;cd83
	jr zx_escribe		;cd84

; ----------------------------------------------------------------------
; DATOS puntos: Los puntos, seis cifras, la primera la de las unidades
;   0xcd86..0xcd8c  (6 bytes)
DATA_puntos:
	defb 000h,000h,000h,000h,000h,000h	; cd86

; ----------------------------------------------------------------------
; DATOS t_amor: La palabra AMOR, en letras. No la escribe nadie; al empezar la
;   partida la A se pone a cero
;   0xcd8c..0xcd90  (4 bytes)
DATA_t_amor:
	defb 041h,04dh,04fh,052h	; cd8c

; ======================================================================
; CODIGO 0xcd90..0xce12  (130 bytes)
; ======================================================================


pinta_puntos:		; Escribe los puntos
	ld hl,0cd8bh		;cd90   ; los puntos, la cifra mas alta
	ld de,050c8h		;cd93
	ld b,006h		;cd96
pinta_puntos_1:
	push bc			;cd98
	push de			;cd99
	push hl			;cd9a
	ld a,(hl)			;cd9b
	and a			;cd9c
	jr nz,pinta_puntos_2		;cd9d
	add a,00ah		;cd9f   ; el 0 va detras del 9
pinta_puntos_2:
	add a,023h		;cda1   ; las cifras empiezan en la letra 0x24
	call dibujo_letra		;cda3   ; pinta la letra numero A
	pop hl			;cda6
	pop de			;cda7
	pop bc			;cda8
	inc de			;cda9
	dec hl			;cdaa
	djnz pinta_puntos_1		;cdab
	ret			;cdad
dibujo_letra:		; Pinta la letra numero A
	push de			;cdae
	ld h,000h		;cdaf
	ld l,a			;cdb1
	add hl,hl			;cdb2   ; x 16
	add hl,hl			;cdb3
	add hl,hl			;cdb4
	add hl,hl			;cdb5
	ld de,0c000h		;cdb6   ; la rutina que el BANG
	add hl,de			;cdb9
	ex de,hl			;cdba
	pop hl			;cdbb
	ld bc,01001h		;cdbc   ; 16 lineas y 1 columnas
	call copia		;cdbf   ; copia un dibujo a la pantalla
	ret			;cdc2

; ----------------------------------------------------------------------
; Los puntos no se suman donde se ganan: cada puerta los deja en su ficha y aqui se recogen, una vez por vuelta.
; ----------------------------------------------------------------------
suma_todo:		; Suma los puntos de las tres puertas
	ld ix,0d165h		;cdc3   ; la ficha de la puerta izquierda
	call suma_puntos		;cdc7   ; suma las decenas y las centenas de la ficha IX
	ld ix,0d173h		;cdca   ; la ficha de la puerta del centro
	call suma_puntos		;cdce   ; suma las decenas y las centenas de la ficha IX
	ld ix,0d181h		;cdd1   ; la ficha de la puerta derecha
	call suma_puntos		;cdd5   ; suma las decenas y las centenas de la ficha IX
	call pinta_puntos		;cdd8   ; escribe los puntos
	ret			;cddb
suma_puntos:		; Suma las decenas y las centenas de la ficha IX
	ld hl,0cd87h		;cddc   ; los puntos, decenas
	ld b,(ix+006h)		;cddf   ; decenas de puntos por sumar
	ld (ix+006h),000h		;cde2   ; decenas de puntos por sumar
	call suma_cifra		;cde6   ; suma B a una cifra y lleva a las siguientes
	ld hl,0cd88h		;cde9   ; los puntos, centenas
	ld b,(ix+007h)		;cdec   ; centenas de puntos por sumar
	ld (ix+007h),000h		;cdef   ; centenas de puntos por sumar
	call suma_cifra		;cdf3   ; suma B a una cifra y lleva a las siguientes
	ret			;cdf6
suma_cifra:		; Suma B a una cifra y lleva a las siguientes
	ld a,(hl)			;cdf7
	call con_llevada		;cdf8   ; una cifra
	ld (hl),a			;cdfb
	ld e,005h		;cdfc   ; cinco cifras mas; desde las centenas se sale una, y cae en la palabra AMOR
suma_cifra_1:
	inc hl			;cdfe
	ld a,(hl)			;cdff
	call con_llevada		;ce00   ; una cifra
	ld (hl),a			;ce03
	dec e			;ce04
	jr nz,suma_cifra_1		;ce05
	ret			;ce07
con_llevada:		; Una cifra; B = lo que se lleva
	add a,b			;ce08
	ld b,000h		;ce09
	cp 00ah		;ce0b   ; pasa de 9?
	ret c			;ce0d
	sub 00ah		;ce0e
	inc b			;ce10   ; se lleva una
	ret			;ce11

; ----------------------------------------------------------------------
; DATOS rutina_mando: Que lee: 0xD39B, el teclado, o 0xD392, el mando
;   0xce12..0xce14  (2 bytes)
DATA_rutina_mando:
	defb 09bh,0d3h	; ce12

; ----------------------------------------------------------------------
; DATOS rutinas_puertas: Lo que esta haciendo cada una de las tres puertas; 0,
;   cerrada
;   0xce14..0xce1a  (6 bytes)
DATA_rutinas_puertas:
	defw 00000h	; ce14
	defw 00000h	; ce16
	defw 00000h	; ce18

; ----------------------------------------------------------------------
; DATOS marcas_puertas: La puerta que se mira, cada cuanto se cuenta la
;   espera, la espera de cada vuelta, la cuenta y quien puede salir
;   0xce1a..0xce21  (7 bytes)
DATA_marcas_puertas:
	defb 000h,00ah,000h,005h,001h,042h,0ceh	; ce1a

; ======================================================================
; CODIGO 0xce21..0xd076  (597 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Puerta cerrada: de 8 a 15 o de 24 a 31 cuentas para abrirse, al azar, y una cuenta cada tres veces que se mira una puerta cerrada, sea la que sea.
; ----------------------------------------------------------------------
toca_abrir:		; Cuenta la espera y, si acaba, elige quien sale
	ld hl,0ce1eh		;ce21   ; la cuenta de vueltas
	ld a,(hl)			;ce24
	dec a			;ce25
	ld (hl),a			;ce26
	ret nz			;ce27
	ld a,(0ce1bh)		;ce28   ; de cuantas en cuantas vueltas baja la espera de las puertas
	ld (hl),a			;ce2b
	ld a,(ix+009h)		;ce2c   ; pasos que faltan para que se abra
	dec a			;ce2f
	ld (ix+009h),a		;ce30   ; una cuenta menos
	ret nz			;ce33
	call numero_al_azar		;ce34   ; al azar
	and 01fh		;ce37
	or 008h		;ce39   ; bit 3 siempre a 1: de 8 a 15 o de 24 a 31
	ld (ix+009h),a		;ce3b   ; pasos que faltan para que se abra
	ld hl,(0ce1fh)		;ce3e   ; la rutina de la fase
	jp (hl)			;ce41

; ----------------------------------------------------------------------
; Quien sale. Cada fase prueba con el suyo y, si no le toca, pasa la eleccion a la fase anterior.
; ----------------------------------------------------------------------
elige_fase_1:		; Fase 1, a partes iguales: bandolero, sombreros, mujer u hombre
	call numero_al_azar		;ce42   ; A = un numero al azar
	and 003h		;ce45
	jr z,sale_bandolero		;ce47   ; bandolero
	dec a			;ce49
	jp z,sale_sombreros		;ce4a   ; el de los sombreros
	dec a			;ce4d
	jp z,sale_mujer		;ce4e   ; la mujer
	dec a			;ce51
	jp sale_hombre		;ce52   ; el hombre
elige_fase_4:		; Fase 4: uno de cada cuatro, el del traje
	call numero_al_azar		;ce55   ; A = un numero al azar
	and 00ch		;ce58
	jr nz,elige_fase_3		;ce5a   ; fase 3
	jp sale_traje		;ce5c   ; sale el del traje
elige_fase_3:		; Fase 3: uno de cada ocho, el bandolero grande
	call numero_al_azar		;ce5f   ; A = un numero al azar
	and 098h		;ce62
	jr nz,elige_fase_2		;ce64   ; fase 2
	ld hl,0d119h		;ce66   ; el bandolero grande
	ld de,0d124h		;ce69
	jp sale_pistolero		;ce6c   ; apunta sus dos juegos de tiempos
elige_fase_2:		; Fase 2: uno de cada ocho, el pistolero del bigote
	call numero_al_azar		;ce6f   ; A = un numero al azar
	and 031h		;ce72
	jr nz,elige_fase_1		;ce74
	ld hl,0d0c1h		;ce76   ; el del bigote
	ld de,0d0cch		;ce79
	jr sale_pistolero		;ce7c   ; apunta sus dos juegos de tiempos
elige_fase_5:		; Fase 5: uno de cada ocho, el pistolero de negro
	call numero_al_azar		;ce7e   ; A = un numero al azar
	and 083h		;ce81
	jr nz,elige_fase_4		;ce83
	ld hl,0d0d7h		;ce85   ; el de negro
	ld de,0d0e2h		;ce88
	jr sale_pistolero		;ce8b   ; apunta sus dos juegos de tiempos
elige_fase_6:		; Fase 6: uno de cada ocho, el pistolero flaco
	call numero_al_azar		;ce8d   ; A = un numero al azar
	and 058h		;ce90
	jr nz,elige_fase_5		;ce92
	ld hl,0d0edh		;ce94   ; el flaco
	ld de,0d0f8h		;ce97
	jr sale_pistolero		;ce9a   ; apunta sus dos juegos de tiempos
elige_fase_7:		; Fase 7 y siguientes: uno de cada dieciseis, el pistolero alto
	call numero_al_azar		;ce9c   ; A = un numero al azar
	and 071h		;ce9f
	jr nz,elige_fase_6		;cea1
	ld hl,0d103h		;cea3   ; el alto
	ld de,0d10eh		;cea6
sale_pistolero:		; Apunta sus dos juegos de tiempos
	ld (ix+00ch),l		;cea9   ; los tiempos del pistolero al salir
	ld (ix+00dh),h		;ceac   ; y byte alto
	ld (ix+00ah),e		;ceaf   ; los tiempos del pistolero cuando le den
	ld (ix+00bh),d		;ceb2   ; y byte alto
	jp pon_pistolero		;ceb5   ; pone al pistolero en la puerta

; ----------------------------------------------------------------------
; Poner a alguien en una puerta: su rutina en el hueco de la puerta y sus tiempos en la ficha.
; ----------------------------------------------------------------------
sale_bandolero:		; Sale el bandolero
	ld de,0d192h		;ceb8   ; su rutina
	ld l,(ix+000h)		;cebb   ; su hueco en la lista de rutinas
	ld h,(ix+001h)		;cebe   ; y byte alto
	ld (hl),e			;cec1
	inc hl			;cec2
	ld (hl),d			;cec3
	ld hl,0d076h		;cec4   ; sus tiempos
	ld e,(ix+002h)		;cec7   ; su ficha de tiempos
	ld d,(ix+003h)		;ceca   ; y byte alto
	ld bc,00007h		;cecd
	ldir		;ced0   ; copia 7 bytes
	ld a,001h		;ced2   ; la ficha es nueva: que no la pise la de antes
	ld (0d18fh),a		;ced4   ; guarda 1: la puerta ha cambiado de rutina en este paso
	ret			;ced7
dan_bandolero:		; Le han dado al bandolero: 100 puntos
	ld de,0d1b7h		;ced8   ; su rutina al caer
	ld l,(ix+000h)		;cedb   ; su hueco en la lista de rutinas
	ld h,(ix+001h)		;cede   ; y byte alto
	ld (hl),e			;cee1
	inc hl			;cee2
	ld (hl),d			;cee3
	ld hl,0d07dh		;cee4   ; al caer
	ld e,(ix+002h)		;cee7   ; su ficha de tiempos
	ld d,(ix+003h)		;ceea   ; y byte alto
	ld bc,00007h		;ceed
	ldir		;cef0   ; copia 7 bytes
	ld a,001h		;cef2
	ld (0d18fh),a		;cef4   ; guarda 1: la puerta ha cambiado de rutina en este paso
	ld (ix+007h),001h		;cef7   ; 100 puntos
	ret			;cefb
sale_sombreros:		; Sale el de los sombreros
	ld de,0d1dch		;cefc   ; la rutina que un paso del de los sombreros
	ld l,(ix+000h)		;ceff   ; su hueco en la lista de rutinas
	ld h,(ix+001h)		;cf02   ; y byte alto
	ld (hl),e			;cf05   ; al azar
	inc hl			;cf06   ; mitad y mitad
	ld (hl),d			;cf07
	call numero_al_azar		;cf08   ; la bolsa
	and 008h		;cf0b
	ld hl,0d084h		;cf0d   ; la bomba
	ld (hl),000h		;cf10
	jr z,sale_sombreros_1		;cf12
	ld (hl),001h		;cf14
sale_sombreros_1:
	ld e,(ix+002h)		;cf16   ; su ficha de tiempos
	ld d,(ix+003h)		;cf19   ; y byte alto
	ld bc,00009h		;cf1c   ; a los disparos
	ldir		;cf1f   ; llena 10 bytes
	ld de,0d863h		;cf21   ; la rutina que le quita un sombrero
	ld (ix+004h),e		;cf24   ; que pasa si le disparan
	ld (ix+005h),d		;cf27   ; y byte alto
	ret			;cf2a
sale_hombre:		; Sale el hombre
	ld l,(ix+000h)		;cf2b   ; su hueco en la lista de rutinas
	ld h,(ix+001h)		;cf2e   ; y byte alto
	ld de,0d201h		;cf31   ; la rutina que un paso de un cliente
	ld (hl),e			;cf34
	inc hl			;cf35
	ld (hl),d			;cf36
	call numero_al_azar		;cf37   ; al azar
	and 082h		;cf3a   ; parece uno de cada cuatro, y es uno de cada dos: ver 0xD8B0
	ld hl,0d0a1h		;cf3c
	ld (hl),000h		;cf3f   ; nadie detras
	jr nz,sale_hombre_1		;cf41
	ld (hl),001h		;cf43   ; un bandolero detras
sale_hombre_1:
	ld hl,0d09ch		;cf45   ; el hombre
	ld e,(ix+002h)		;cf48   ; su ficha de tiempos
	ld d,(ix+003h)		;cf4b   ; y byte alto
	ld bc,0000fh		;cf4e
	ld a,(0d18fh)		;cf51   ; 1: la puerta ha cambiado de rutina en este paso
	and a			;cf54
	ld a,000h		;cf55
	ld (0d18fh),a		;cf57   ; guarda 1: la puerta ha cambiado de rutina en este paso
	ret nz			;cf5a
	ldir		;cf5b
	ret			;cf5d
sale_mujer:		; Sale la mujer
	ld l,(ix+000h)		;cf5e   ; su hueco en la lista de rutinas
	ld h,(ix+001h)		;cf61   ; y byte alto
	ld de,0d201h		;cf64   ; la rutina que un paso de un cliente
	ld (hl),e			;cf67
	inc hl			;cf68
	ld (hl),d			;cf69
	call numero_al_azar		;cf6a   ; al azar
	and 041h		;cf6d   ; parece uno de cada cuatro, y no sale nunca: ver 0xD8B0
	ld hl,0d092h		;cf6f
	ld (hl),000h		;cf72   ; nadie detras
	jr nz,sale_mujer_1		;cf74
	ld (hl),001h		;cf76   ; un bandolero detras
sale_mujer_1:
	ld hl,0d08dh		;cf78   ; la mujer
	ld e,(ix+002h)		;cf7b   ; su ficha de tiempos
	ld d,(ix+003h)		;cf7e   ; y byte alto
	ld bc,0000fh		;cf81
	ld a,(0d18fh)		;cf84   ; 1: la puerta ha cambiado de rutina en este paso
	and a			;cf87
	ld a,000h		;cf88
	ld (0d18fh),a		;cf8a   ; guarda 1: la puerta ha cambiado de rutina en este paso
	ret nz			;cf8d
	ldir		;cf8e
	ret			;cf90
dan_cliente:		; Le han dado a un cliente
	ld de,0d226h		;cf91   ; la rutina que un paso de un cliente al caer
	ld l,(ix+000h)		;cf94   ; su hueco en la lista de rutinas
	ld h,(ix+001h)		;cf97   ; y byte alto
	ld (hl),e			;cf9a
	inc hl			;cf9b
	ld (hl),d			;cf9c
	ld e,(ix+002h)		;cf9d   ; su ficha de tiempos
	ld d,(ix+003h)		;cfa0   ; y byte alto
	ld hl,0d0abh		;cfa3   ; desde el septimo byte de la ficha
	inc de			;cfa6
	inc de			;cfa7
	inc de			;cfa8
	inc de			;cfa9
	inc de			;cfaa
	inc de			;cfab
	ld bc,00003h		;cfac
	ldir		;cfaf   ; copia 3 bytes
	ld hl,0d18fh		;cfb1   ; 1: la puerta ha cambiado de rutina en este paso
	ld (hl),001h		;cfb4
	ret			;cfb6
sale_traje:		; Sale el del traje
	ld de,0d241h		;cfb7   ; la rutina que un paso del del traje
	ld l,(ix+000h)		;cfba   ; su hueco en la lista de rutinas
	ld h,(ix+001h)		;cfbd   ; y byte alto
	ld (hl),e			;cfc0
	inc hl			;cfc1
	ld (hl),d			;cfc2
	ld hl,0d0aeh		;cfc3   ; nadie: trae dinero
	ld (hl),000h		;cfc6   ; al azar
	call numero_al_azar		;cfc8   ; mitad y mitad
	and 020h		;cfcb
	jr nz,sale_traje_1		;cfcd   ; saca la pistola
	ld (hl),001h		;cfcf
sale_traje_1:
	ld e,(ix+002h)		;cfd1   ; su ficha de tiempos
	ld d,(ix+003h)		;cfd4   ; y byte alto
	ld bc,0000ah		;cfd7
	ldir		;cfda   ; llena 11 bytes
	ret			;cfdc
dan_traje_quieto:		; Le han dado al del traje sin pistola: costara una vida
	ld a,001h		;cfdd   ; era inocente
	ld (0d0b8h),a		;cfdf
dan_traje:		; Le han dado al del traje: 250 puntos si habia sacado
	ld de,0d265h		;cfe2   ; la rutina que un paso del del traje al caer
	ld l,(ix+000h)		;cfe5   ; su hueco en la lista de rutinas
	ld h,(ix+001h)		;cfe8   ; y byte alto
	ld (hl),e			;cfeb
	inc hl			;cfec
	ld (hl),d			;cfed
	ld hl,0d0b8h		;cfee   ; el del traje al caer
	ld e,(ix+002h)		;cff1   ; su ficha de tiempos
	ld d,(ix+003h)		;cff4   ; y byte alto
	inc de			;cff7   ; desde el segundo byte
	ld bc,00009h		;cff8
	ldir		;cffb   ; copia 9 bytes
	ld a,001h		;cffd
	ld (0d18fh),a		;cfff   ; guarda 1: la puerta ha cambiado de rutina en este paso
	ld hl,0d0b8h		;d002   ; el del traje al caer
	ld a,(hl)			;d005
	ld (ix+007h),002h		;d006   ; 200
	ld (ix+006h),005h		;d00a   ; y 50
	and a			;d00e
	ret z			;d00f   ; si habia sacado
	xor a			;d010   ; era inocente: nada
	ld (ix+007h),a		;d011   ; centenas de puntos por sumar
	ld (ix+006h),a		;d014   ; decenas de puntos por sumar
	ld (hl),a			;d017
	ret			;d018
pon_pistolero:		; Pone al pistolero en la puerta
	ld de,0d289h		;d019   ; la rutina que un paso de un pistolero
	ld l,(ix+000h)		;d01c   ; su hueco en la lista de rutinas
	ld h,(ix+001h)		;d01f   ; y byte alto
	ld (hl),e			;d022
	inc hl			;d023
	ld (hl),d			;d024
	ld l,(ix+00ch)		;d025   ; los tiempos del pistolero al salir
	ld h,(ix+00dh)		;d028   ; y byte alto
	ld e,(ix+002h)		;d02b   ; su ficha de tiempos
	ld d,(ix+003h)		;d02e   ; y byte alto
	ld bc,0000bh		;d031
	ldir		;d034   ; copia 11 bytes
	ret			;d036
dan_pistolero_quieto:		; Le han dado al pistolero antes de sacar: costara una vida
	ld a,001h		;d037
	ld l,(ix+00ah)		;d039   ; los tiempos del pistolero cuando le den
	ld h,(ix+00bh)		;d03c   ; y byte alto
	ld (hl),a			;d03f   ; antes de tiempo
dan_pistolero:		; Le han dado al pistolero: 200 puntos si habia sacado
	ld de,0d2adh		;d040   ; la rutina que un paso de un pistolero al caer
	ld l,(ix+000h)		;d043   ; su hueco en la lista de rutinas
	ld h,(ix+001h)		;d046   ; y byte alto
	ld (hl),e			;d049
	inc hl			;d04a
	ld (hl),d			;d04b
	ld l,(ix+00ah)		;d04c   ; los tiempos del pistolero cuando le den
	ld h,(ix+00bh)		;d04f   ; y byte alto
	ld e,(ix+002h)		;d052   ; su ficha de tiempos
	ld d,(ix+003h)		;d055   ; y byte alto
	ld bc,0000bh		;d058
	ldir		;d05b   ; copia 11 bytes
	ld a,001h		;d05d
	ld (0d18fh),a		;d05f   ; guarda 1: la puerta ha cambiado de rutina en este paso
	ld l,(ix+00ah)		;d062   ; los tiempos del pistolero cuando le den
	ld h,(ix+00bh)		;d065   ; y byte alto
	ld a,(hl)			;d068
	ld (ix+007h),002h		;d069   ; 200
	and a			;d06d
	ret z			;d06e   ; si habia sacado
	ld (ix+007h),000h		;d06f   ; antes de tiempo: nada
	ld (hl),000h		;d073
	ret			;d075

; ----------------------------------------------------------------------
; DATOS tiempos_bandolero: El bandolero: estado; 8, 8 y 8 pasos para abrirse;
;   96 hasta que dispara
;   0xd076..0xd07d  (7 bytes)
DATA_tiempos_bandolero:
	defb 001h,008h,008h,008h,060h,008h,008h	; d076

; ----------------------------------------------------------------------
; DATOS tiempos_bandolero_cae: Al caer: cinco pausas de 11
;   0xd07d..0xd084  (7 bytes)
DATA_tiempos_bandolero_cae:
	defb 001h,00bh,00bh,00bh,00bh,00bh,00bh	; d07d

; ----------------------------------------------------------------------
; DATOS tiempos_sombreros: El de los sombreros: bomba o no; figura; estado; 8,
;   8 y 8; se queda 128; 8 y 8 para cerrarse
;   0xd084..0xd08d  (9 bytes)
DATA_tiempos_sombreros:
	defb 000h,01bh,001h,008h,008h,008h,080h,008h,008h	; d084  .........

; ----------------------------------------------------------------------
; DATOS tiempos_mujer: La mujer: cinco figuras; si le sale un bandolero;
;   estado; 8, 8 y 8; 64 quieta; 16 asustada; 8, 8 y 8
;   0xd08d..0xd09c  (15 bytes)
DATA_tiempos_mujer:
	defb 00ah,00bh,00ch,00dh,00eh,000h,001h,008h,008h,008h,040h,010h,008h,008h,008h	; d08d  ..........@....

; ----------------------------------------------------------------------
; DATOS tiempos_hombre: El hombre: cinco figuras; si le sale un bandolero;
;   estado; 8, 8 y 8; 56 quieto; 12 asustado; 6, 8 y 8
;   0xd09c..0xd0ab  (15 bytes)
DATA_tiempos_hombre:
	defb 003h,004h,005h,006h,007h,001h,001h,008h,008h,008h,038h,00ch,006h,008h,008h	; d09c  ..........8....

; ----------------------------------------------------------------------
; DATOS tiempos_cliente_cae: Un cliente al caer: estado y dos pausas de 11
;   0xd0ab..0xd0ae  (3 bytes)
DATA_tiempos_cliente_cae:
	defb 001h,00bh,00bh	; d0ab

; ----------------------------------------------------------------------
; DATOS tiempos_traje: El del traje: si saca; 0; estado; 8, 8 y 8; 80 quieto;
;   8 y 8; 128 con la pistola
;   0xd0ae..0xd0b8  (10 bytes)
DATA_tiempos_traje:
	defb 001h,000h,001h,008h,008h,008h,050h,008h,008h,080h	; d0ae  ......P...

; ----------------------------------------------------------------------
; DATOS tiempos_traje_cae: El del traje al caer: si era inocente; estado;
;   pausas de 11
;   0xd0b8..0xd0c1  (9 bytes)
DATA_tiempos_traje_cae:
	defb 000h,001h,00bh,00bh,00bh,00bh,00bh,00bh,00bh	; d0b8  .........

; ----------------------------------------------------------------------
; DATOS pistolero_bigote: El del bigote: saca a los 64 pasos y dispara a los
;   64
;   0xd0c1..0xd0d7  (22 bytes)

; ----------------------------------------------------------------------
; Los pistoleros, de dos en dos: al salir y al caer. Antes de tiempo; figuras quieto, sacando, cayendo y en el suelo; estado; 8, 8 y 8; pasos que tarda en
; sacar; pasos que tarda en disparar.
; ----------------------------------------------------------------------
DATA_pistolero_bigote:
	defb 000h,010h,00fh,011h,002h,001h,008h,008h,008h,040h,040h	; d0c1  .........@@
	defb 000h,010h,00fh,011h,002h,001h,00bh,00bh,00bh,00bh,00bh	; d0cc  ...........

; ----------------------------------------------------------------------
; DATOS pistolero_negro: El de negro: 48 y 64
;   0xd0d7..0xd0ed  (22 bytes)
DATA_pistolero_negro:
	defb 000h,012h,013h,014h,002h,001h,008h,008h,008h,030h,040h	; d0d7  .........0@
	defb 000h,012h,013h,014h,002h,001h,00bh,00bh,00bh,00bh,00bh	; d0e2  ...........

; ----------------------------------------------------------------------
; DATOS pistolero_flaco: El flaco: 32 y 56
;   0xd0ed..0xd103  (22 bytes)
DATA_pistolero_flaco:
	defb 000h,015h,016h,017h,002h,001h,008h,008h,008h,020h,038h	; d0ed  ......... 8
	defb 000h,015h,016h,017h,002h,001h,00bh,00bh,00bh,00bh,00bh	; d0f8  ...........

; ----------------------------------------------------------------------
; DATOS pistolero_alto: El alto: 16 y 56
;   0xd103..0xd119  (22 bytes)
DATA_pistolero_alto:
	defb 000h,018h,019h,01ah,002h,001h,008h,008h,008h,010h,038h	; d103  ..........8
	defb 000h,018h,019h,01ah,002h,001h,00bh,00bh,00bh,00bh,00bh	; d10e  ...........

; ----------------------------------------------------------------------
; DATOS bandolero_grande: El bandolero grande: 1 y 48; sale ya con las manos
;   en las pistolas
;   0xd119..0xd12f  (22 bytes)
DATA_bandolero_grande:
	defb 000h,008h,008h,009h,007h,001h,008h,008h,008h,001h,030h	; d119  ..........0
	defb 000h,008h,008h,009h,007h,001h,00bh,00bh,00bh,00bh,00bh	; d124  ...........

; ----------------------------------------------------------------------
; DATOS fichas_tiempos: Las fichas de tiempos de las tres puertas, de 18 bytes
;   0xd12f..0xd165  (54 bytes)
DATA_fichas_tiempos:
	defb 000h,015h,016h,017h,002h,005h,000h,000h,000h,000h,01fh,00ch,006h,008h,008h,020h,020h,020h	; d12f  ...............   
	defb 000h,010h,00fh,011h,002h,004h,000h,000h,000h,009h,040h,010h,008h,008h,008h,020h,020h,020h	; d141  ..........@....   
	defb 000h,010h,00fh,011h,002h,005h,000h,000h,000h,000h,000h,020h,020h,020h,020h,020h,020h,020h	; d153  ...........       

; ----------------------------------------------------------------------
; DATOS fichas_puertas: Las fichas de las tres puertas, de 14 bytes: rutina,
;   tiempos, disparo, puntos, dinero, espera y pistolero
;   0xd165..0xd18f  (42 bytes)
DATA_fichas_puertas:
	defb 014h,0ceh,02fh,0d1h,000h,000h,000h,000h,000h,009h,0f8h,0d0h,0edh,0d0h	; d165  ../...........
	defb 016h,0ceh,041h,0d1h,000h,000h,000h,000h,000h,00bh,0cch,0d0h,0c1h,0d0h	; d173  ..A...........
	defb 018h,0ceh,053h,0d1h,000h,000h,000h,000h,000h,01bh,0cch,0d0h,0c1h,0d0h	; d181  ..S...........

; ----------------------------------------------------------------------
; DATOS marcas_vuelta: La puerta ha cambiado de rutina; ha entrado dinero;
;   falta por ensenar la estrella
;   0xd18f..0xd192  (3 bytes)
DATA_marcas_vuelta:
	defb 000h,000h,001h	; d18f

; ======================================================================
; CODIGO 0xd192..0xd2fe  (364 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Las nueve rutinas de una puerta. Todas igual: copian la ficha de la puerta a su zona de trabajo, dan un paso y la devuelven, menos si en ese paso la
; puerta ha cambiado de rutina.
; ----------------------------------------------------------------------
r_bandolero:		; Un paso del bandolero
	ld l,(ix+002h)		;d192   ; su ficha de tiempos
	ld h,(ix+003h)		;d195   ; y byte alto
	ld de,0d71eh		;d198   ; en que esta el bandolero
	ld bc,00007h		;d19b
	push hl			;d19e
	push de			;d19f
	push bc			;d1a0
	ldir		;d1a1   ; copia 7 bytes
	call mueve_bandolero		;d1a3   ; un paso del bandolero
	pop bc			;d1a6
	pop de			;d1a7
	pop hl			;d1a8
	ex de,hl			;d1a9
	ld a,(0d18fh)		;d1aa   ; ha cambiado?
	and a			;d1ad
	ld a,000h		;d1ae
	ld (0d18fh),a		;d1b0   ; guarda 1: la puerta ha cambiado de rutina en este paso
	ret nz			;d1b3
	ldir		;d1b4
	ret			;d1b6
r_bandolero_cae:		; Un paso del bandolero al caer
	ld l,(ix+002h)		;d1b7   ; su ficha de tiempos
	ld h,(ix+003h)		;d1ba   ; y byte alto
	ld de,0d71eh		;d1bd   ; en que esta el bandolero
	ld bc,00007h		;d1c0
	push hl			;d1c3
	push de			;d1c4
	push bc			;d1c5
	ldir		;d1c6   ; copia 7 bytes
	call mueve_bandolero_cae		;d1c8   ; un paso del bandolero al caer
	pop bc			;d1cb
	pop de			;d1cc
	pop hl			;d1cd
	ex de,hl			;d1ce
	ld a,(0d18fh)		;d1cf   ; ha cambiado?
	and a			;d1d2
	ld a,000h		;d1d3
	ld (0d18fh),a		;d1d5   ; guarda 1: la puerta ha cambiado de rutina en este paso
	ret nz			;d1d8
	ldir		;d1d9
	ret			;d1db
r_sombreros:		; Un paso del de los sombreros
	ld l,(ix+002h)		;d1dc   ; su ficha de tiempos
	ld h,(ix+003h)		;d1df   ; y byte alto
	ld de,0d7c5h		;d1e2   ; 1: lleva una bomba; 0, una bolsa
	ld bc,00009h		;d1e5
	push hl			;d1e8
	push de			;d1e9
	push bc			;d1ea
	ldir		;d1eb   ; copia 9 bytes
	call mueve_sombreros		;d1ed   ; un paso del de los sombreros
	pop bc			;d1f0
	pop de			;d1f1
	pop hl			;d1f2
	ex de,hl			;d1f3
	ld a,(0d18fh)		;d1f4   ; ha cambiado?
	and a			;d1f7
	ld a,000h		;d1f8
	ld (0d18fh),a		;d1fa   ; guarda 1: la puerta ha cambiado de rutina en este paso
	ret nz			;d1fd
	ldir		;d1fe
	ret			;d200
r_cliente:		; Un paso de un cliente
	ld l,(ix+002h)		;d201   ; su ficha de tiempos
	ld h,(ix+003h)		;d204   ; y byte alto
	ld de,0d48fh		;d207   ; la figura
	ld bc,0000fh		;d20a
	push hl			;d20d
	push de			;d20e
	push bc			;d20f
	ldir		;d210   ; copia 15 bytes
	call mueve_cliente		;d212   ; un paso de un cliente
	pop bc			;d215
	pop de			;d216
	pop hl			;d217
	ex de,hl			;d218
	ld a,(0d18fh)		;d219   ; ha cambiado?
	and a			;d21c
	ld a,000h		;d21d
	ld (0d18fh),a		;d21f   ; guarda 1: la puerta ha cambiado de rutina en este paso
	ret nz			;d222
	ldir		;d223
	ret			;d225
r_cliente_cae:		; Un paso de un cliente al caer
	ld l,(ix+002h)		;d226   ; su ficha de tiempos
	ld h,(ix+003h)		;d229   ; y byte alto
	ld de,0d48fh		;d22c   ; la figura
	ld bc,0000fh		;d22f
	push hl			;d232
	push de			;d233
	push bc			;d234
	ldir		;d235   ; copia 15 bytes
	call mueve_cliente_cae		;d237   ; un paso de un cliente al caer
	pop bc			;d23a
	pop de			;d23b
	pop hl			;d23c
	ex de,hl			;d23d
	ldir		;d23e
	ret			;d240
r_traje:		; Un paso del del traje
	ld l,(ix+002h)		;d241   ; su ficha de tiempos
	ld h,(ix+003h)		;d244   ; y byte alto
	ld de,0d8e5h		;d247   ; 1: saca la pistola; o, al caer, 1: era inocente
	ld bc,0000ah		;d24a
	push hl			;d24d
	push de			;d24e
	push bc			;d24f
	ldir		;d250   ; copia 10 bytes
	call mueve_traje		;d252   ; un paso del del traje
	pop bc			;d255
	pop hl			;d256
	pop de			;d257
	ld a,(0d18fh)		;d258   ; ha cambiado?
	and a			;d25b
	ld a,000h		;d25c
	ld (0d18fh),a		;d25e   ; guarda 1: la puerta ha cambiado de rutina en este paso
	ret nz			;d261
	ldir		;d262
	ret			;d264
r_traje_cae:		; Un paso del del traje al caer
	ld l,(ix+002h)		;d265   ; su ficha de tiempos
	ld h,(ix+003h)		;d268   ; y byte alto
	ld de,0d8e5h		;d26b   ; 1: saca la pistola; o, al caer, 1: era inocente
	ld bc,0000ah		;d26e
	push hl			;d271
	push de			;d272
	push bc			;d273
	ldir		;d274   ; copia 10 bytes
	call mueve_traje_cae		;d276   ; un paso del del traje al caer
	pop bc			;d279
	pop hl			;d27a
	pop de			;d27b
	ld a,(0d18fh)		;d27c   ; ha cambiado?
	and a			;d27f
	ld a,000h		;d280
	ld (0d18fh),a		;d282   ; guarda 1: la puerta ha cambiado de rutina en este paso
	ret nz			;d285
	ldir		;d286
	ret			;d288
r_pistolero:		; Un paso de un pistolero
	ld l,(ix+002h)		;d289   ; su ficha de tiempos
	ld h,(ix+003h)		;d28c   ; y byte alto
	ld de,0da0ch		;d28f   ; 1: le han dado antes de sacar
	ld bc,0000bh		;d292
	push hl			;d295
	push de			;d296
	push bc			;d297
	ldir		;d298   ; copia 11 bytes
	call mueve_pistolero		;d29a   ; un paso de un pistolero
	pop bc			;d29d
	pop hl			;d29e
	pop de			;d29f
	ld a,(0d18fh)		;d2a0   ; ha cambiado?
	and a			;d2a3
	ld a,000h		;d2a4
	ld (0d18fh),a		;d2a6   ; guarda 1: la puerta ha cambiado de rutina en este paso
	ret nz			;d2a9
	ldir		;d2aa
	ret			;d2ac
r_pistolero_cae:		; Un paso de un pistolero al caer
	ld l,(ix+002h)		;d2ad   ; su ficha de tiempos
	ld h,(ix+003h)		;d2b0   ; y byte alto
	ld de,0da0ch		;d2b3   ; 1: le han dado antes de sacar
	ld bc,0000bh		;d2b6
	push hl			;d2b9
	push de			;d2ba
	push bc			;d2bb
	ldir		;d2bc   ; copia 11 bytes
	call mueve_pistolero_cae		;d2be   ; un paso de un pistolero al caer
	pop bc			;d2c1
	pop hl			;d2c2
	pop de			;d2c3
	ld a,(0d18fh)		;d2c4   ; ha cambiado?
	and a			;d2c7
	ld (0d18fh),a		;d2c8   ; guarda 1: la puerta ha cambiado de rutina en este paso
	ret nz			;d2cb
	ldir		;d2cc
	ret			;d2ce

; ----------------------------------------------------------------------
; Lo leido, en A: bit 4, disparo; bit 0, derecha; bit 1, izquierda. Disparo solo es al centro; sin disparo, los lados corren las puertas. Una puerta no
; repite disparo hasta que se suelta o se tira a otra.
; ----------------------------------------------------------------------
lee_y_dispara:		; Lee el mando y hace el disparo
	ld hl,(0ce12h)		;d2cf   ; la rutina que lee el teclado o el mando
	ld de,que_se_pulsa		;d2d2   ; a la vuelta
	push de			;d2d5
	jp (hl)			;d2d6
que_se_pulsa:		; Mira si dispara o se mueve
	ld c,a			;d2d7
	xor a			;d2d8
	ld hl,0d2ffh		;d2d9   ; a que puerta y hacia donde
	ld (hl),a			;d2dc
	inc hl			;d2dd
	ld (hl),a			;d2de
	inc hl			;d2df
	ld (hl),a			;d2e0
	inc hl			;d2e1
	ld (hl),a			;d2e2
	ld a,c			;d2e3
	bit 4,a		;d2e4   ; disparo
	jr nz,$+33		;d2e6   ; un disparo
	ld hl,0d303h		;d2e8   ; se ha soltado
	ld (hl),000h		;d2eb
	inc hl			;d2ed
	ld (hl),000h		;d2ee
	inc hl			;d2f0
	ld (hl),000h		;d2f1
	bit 0,a		;d2f3   ; a la derecha
	jp nz,mueve_derecha		;d2f5   ; pide correr las puertas a la derecha
	bit 1,a		;d2f8   ; a la izquierda
	jp nz,mueve_izquierda		;d2fa   ; pide correr las puertas a la izquierda
	ret			;d2fd

; ----------------------------------------------------------------------
; DATOS marcas_mando: Como acaba el paso, a que puerta se ha tirado, hacia
;   donde se mueve y que disparos siguen pulsados
;   0xd2fe..0xd307  (9 bytes)
DATA_marcas_mando:
	defb 001h,000h,000h,000h,000h,000h,000h,000h,010h	; d2fe  .........

; ======================================================================
; CODIGO 0xd307..0xd45c  (341 bytes)
; ======================================================================


dispara:		; Un disparo
	ld hl,0d306h		;d307   ; lo ultimo leido con disparo
	ld (hl),a			;d30a
	ld hl,0d300h		;d30b   ; a que puerta
	ld a,c			;d30e   ; lo leido
	bit 0,a		;d30f
	jr nz,dispara_derecha		;d311   ; a la derecha
	bit 1,a		;d313
	jr nz,dispara_izquierda		;d315   ; a la izquierda
	ld a,(0d303h)		;d317   ; al centro
	and a			;d31a
	ret nz			;d31b   ; sigue pulsado
	ld (0d304h),a		;d31c   ; los otros dos ya se pueden repetir
	ld (0d305h),a		;d31f   ; guarda 1: el de la izquierda sigue pulsado
	inc a			;d322
	ld (0d303h),a		;d323   ; la puerta 2
	ld a,002h		;d326
	ld (hl),a			;d328
	ld hl,0d8ach		;d329   ; el azar
	inc (hl)			;d32c   ; cada disparo mueve el azar
	ld hl,0482fh		;d32d
	push hl			;d330
	call fogonazo		;d331   ; el fogonazo
	pop hl			;d334
	call fogonazo_2		;d335   ; y se deshace
	jp disparo_centro		;d338   ; el disparo a la puerta del centro
dispara_derecha:		; Un disparo a la derecha
	ld a,(0d304h)		;d33b   ; 1: el de la derecha sigue pulsado
	and a			;d33e
	ret nz			;d33f   ; sigue pulsado
	ld (0d303h),a		;d340   ; guarda 1: el disparo al centro sigue pulsado
	ld (0d305h),a		;d343   ; guarda 1: el de la izquierda sigue pulsado
	inc a			;d346
	ld (0d304h),a		;d347   ; la puerta 3
	ld a,003h		;d34a
	ld (hl),a			;d34c
	ld hl,0d8ach		;d34d   ; el azar
	sla (hl)		;d350   ; el azar, al doble
	ld hl,0483ah		;d352
	push hl			;d355
	call fogonazo		;d356   ; pinta y borra el fogonazo
	pop hl			;d359
	call fogonazo_2		;d35a   ; pinta y borra el fogonazo deshecho
	jp disparo_derecha		;d35d   ; el disparo a la puerta de la derecha
dispara_izquierda:		; Un disparo a la izquierda
	ld a,(0d305h)		;d360   ; 1: el de la izquierda sigue pulsado
	and a			;d363
	ret nz			;d364   ; sigue pulsado
	ld (0d303h),a		;d365   ; guarda 1: el disparo al centro sigue pulsado
	ld (0d304h),a		;d368   ; guarda 1: el de la derecha sigue pulsado
	inc a			;d36b
	ld (0d305h),a		;d36c   ; la puerta 1
	ld a,001h		;d36f
	ld (hl),a			;d371
	ld hl,0d8ach		;d372   ; el azar
	sla (hl)		;d375   ; el azar, al doble
	ld hl,04824h		;d377
	push hl			;d37a
	call fogonazo		;d37b   ; pinta y borra el fogonazo
	pop hl			;d37e
	call fogonazo_2		;d37f   ; pinta y borra el fogonazo deshecho
	call disparo_izquierda		;d382   ; el disparo a la puerta de la izquierda
	ret			;d385
mueve_derecha:		; Pide correr las puertas a la derecha
	ld hl,0d301h		;d386   ; 1: pasar a la puerta de la derecha
	ld (hl),001h		;d389
	ret			;d38b
mueve_izquierda:		; Pide correr las puertas a la izquierda
	ld hl,0d302h		;d38c   ; 1: pasar a la puerta de la izquierda
	ld (hl),001h		;d38f
	ret			;d391
mando:		; Lee el mando
	jp 035e1h		;d392   ; lee_joystick - en msx.asm | lee el mando del puerto 1
zx_mando:		; Resto del Spectrum: leia su mando; no se usa
	in a,(00ch)		;d395
	and a			;d397
	jr z,teclado		;d398   ; lee las teclas
	ret			;d39a

; ----------------------------------------------------------------------
; Con el teclado no hay que apuntar: 1, 2 y 3 tiran a cada puerta.
; ----------------------------------------------------------------------
teclado:		; Lee las teclas
	call 034d6h		;d39b   ; lee_numeros - en msx.asm | lee las teclas de los numeros
	nop			;d39e
	bit 0,a		;d39f   ; el 1
	jr nz,teclado_1		;d3a1
	ld a,012h		;d3a3   ; disparo a la izquierda
	ret			;d3a5
teclado_1:
	bit 1,a		;d3a6   ; el 2
	jr nz,teclado_2		;d3a8
	ld a,010h		;d3aa   ; disparo al centro
	ret			;d3ac
teclado_2:
	bit 2,a		;d3ad   ; el 3
	jr nz,mover		;d3af   ; mira O y P o las flechas
	ld a,011h		;d3b1   ; disparo a la derecha
	ret			;d3b3
fogonazo:		; Pinta y borra el fogonazo
	ld de,0ff58h		;d3b4   ; el fogonazo y el fogonazo deshecho, de 8 lineas de 2 bytes
	ld bc,00802h		;d3b7   ; 8 lineas y 2 columnas
	push hl			;d3ba
	call copia_xor		;d3bb   ; copia un dibujo con XOR
	halt			;d3be   ; espera al cuadro siguiente
	halt			;d3bf   ; espera al cuadro siguiente
	pop hl			;d3c0
	ld de,0ff58h		;d3c1   ; el fogonazo y el fogonazo deshecho, de 8 lineas de 2 bytes
	ld bc,00802h		;d3c4   ; 8 lineas y 2 columnas
	call copia_xor		;d3c7   ; copia un dibujo con XOR
	ret			;d3ca
fogonazo_2:		; Pinta y borra el fogonazo deshecho
	ld de,0ff68h		;d3cb
	ld bc,00802h		;d3ce   ; 8 lineas y 2 columnas
	push hl			;d3d1
	call copia_xor		;d3d2   ; copia un dibujo con XOR
	halt			;d3d5   ; espera al cuadro siguiente
	halt			;d3d6   ; espera al cuadro siguiente
	pop hl			;d3d7
	ld de,0ff68h		;d3d8
	ld bc,00802h		;d3db   ; 8 lineas y 2 columnas
	call copia_xor		;d3de   ; copia un dibujo con XOR
	ret			;d3e1
mover:		; Mira O y P o las flechas
	call 03507h		;d3e2   ; lee_mover - en msx.asm | lee las teclas de mover
	nop			;d3e5
	cpl			;d3e6
	and 003h		;d3e7   ; bit 0, derecha; bit 1, izquierda
	ret			;d3e9

; ----------------------------------------------------------------------
; Solo se puede correr si las tres puertas estan cerradas. Entonces la vuelta se queda aqui 1.024 lecturas del mando.
; ----------------------------------------------------------------------
si_todas_cerradas:		; Vuelve solo si las tres puertas estan cerradas
	ld hl,0ce14h		;d3ea   ; las tres rutinas
	xor a			;d3ed
	ld b,006h		;d3ee   ; seis bytes
si_todas_cerradas_1:
	or (hl)			;d3f0
	inc hl			;d3f1
	djnz si_todas_cerradas_1		;d3f2
	and a			;d3f4
	pop bc			;d3f5   ; quita la vuelta
	ret nz			;d3f6   ; hay alguna abierta: vuelve a la partida
	push bc			;d3f7   ; estan cerradas
	ld hl,0d8ach		;d3f8   ; el azar
	inc (hl)			;d3fb   ; el azar
	ld de,00400h		;d3fc   ; 1.024 lecturas del mando
	call fase_completa		;d3ff   ; las doce con dinero?
	ret nc			;d402   ; no: a correr puertas
	pop af			;d403   ; si: quita dos vueltas
	pop af			;d404
	and a			;d405   ; sin acarreo: la fase esta acabada
	ret			;d406
fase_completa:		; Con acarreo, las doce puertas tienen dinero
	ld hl,0ca80h		;d407   ; distinto de 0: las doce puertas tienen dinero
	ld a,(hl)			;d40a
	and a			;d40b
	ret z			;d40c
	ld (hl),000h		;d40d
	scf			;d40f
	ret			;d410
corre_puertas:		; Deja correr las puertas
	call si_todas_cerradas		;d411   ; vuelve solo si las tres puertas estan cerradas
corre_puertas_1:
	push de			;d414
	call lee_y_dispara		;d415   ; lee el mando y hace el disparo
	ld a,(0d301h)		;d418   ; 1: pasar a la puerta de la derecha
	and a			;d41b   ; a la derecha
	call nz,una_a_la_derecha		;d41c   ; corre una puerta a la derecha
	ld a,(0d302h)		;d41f   ; 1: pasar a la puerta de la izquierda
	and a			;d422   ; a la izquierda
	call nz,una_a_la_izquierda		;d423   ; corre una puerta a la izquierda
	pop de			;d426
	dec de			;d427   ; lecturas que quedan
	ld a,d			;d428
	or e			;d429
	ret z			;d42a
	jr corre_puertas_1		;d42b
una_a_la_derecha:		; Corre una puerta a la derecha
	call a_la_derecha		;d42d   ; corre las puertas para ver la de la derecha
	ld de,00400h		;d430   ; y vuelve a contar
	ld hl,0d45dh		;d433   ; la puerta a la que se va
	ld a,(hl)			;d436
	inc a			;d437
	ld (hl),a			;d438
	cp 00dh		;d439
	jr c,apunta_puerta		;d43b   ; pinta los numeros y apunta la puerta
	ld (hl),001h		;d43d   ; la 13 es la 1
apunta_puerta:		; Pinta los numeros y apunta la puerta
	call marca_vistas		;d43f   ; enciende las casillas de las tres puertas que se ven
	ld a,(0d45dh)		;d442   ; la puerta a la que se va
	ld (0d45ch),a		;d445   ; guarda la primera de las tres puertas que se ven
	ret			;d448
una_a_la_izquierda:		; Corre una puerta a la izquierda
	call a_la_izquierda		;d449   ; corre las puertas para ver la de la izquierda
	ld de,00400h		;d44c   ; y vuelve a contar
	ld hl,0d45dh		;d44f   ; la puerta a la que se va
	ld a,(hl)			;d452
	dec a			;d453
	ld (hl),a			;d454
	and a			;d455
	jr nz,apunta_puerta		;d456
	ld (hl),00ch		;d458   ; la 0 es la 12
	jr apunta_puerta		;d45a

; ----------------------------------------------------------------------
; DATOS puerta_vista: La primera de las tres que se ven, y la siguiente
;   0xd45c..0xd45e  (2 bytes)
DATA_puerta_vista:
	defb 001h,001h	; d45c

; ======================================================================
; CODIGO 0xd45e..0xd48e  (48 bytes)
; ======================================================================


marca_vistas:		; Enciende las casillas de las tres puertas que se ven
	ld a,(0d45ch)		;d45e   ; la primera de las tres puertas que se ven
	ld c,038h		;d461   ; papel 7: apagadas
	call tres_casillas		;d463   ; cambia el color de tres casillas seguidas
	ld a,(0d45dh)		;d466   ; la puerta a la que se va
	ld c,03ah		;d469   ; papel 7 y tinta 2: encendidas
tres_casillas:		; Cambia el color de tres casillas seguidas
	ld b,003h		;d46b
tres_casillas_1:
	push af			;d46d
	call color_del_numero		;d46e   ; cambia el color de una casilla
	pop af			;d471
	inc a			;d472
	cp 00dh		;d473
	call nc,a_la_1		;d475   ; detras de la 12 va la 1
	djnz tres_casillas_1		;d478
	ret			;d47a
a_la_1:		; Detras de la 12 va la 1
	ld a,001h		;d47b
	ret			;d47d
color_del_numero:		; Cambia el color de una casilla
	cp 007h		;d47e   ; las seis primeras
	ld hl,05805h		;d480
	jr nc,color_del_numero_1		;d483
	ld hl,058ffh		;d485   ; las otras seis
color_del_numero_1:
	add a,a			;d488   ; dos columnas por puerta
	add a,l			;d489
	ld l,a			;d48a
	jp 03431h		;d48b   ; color_dos_casillas - en msx.asm | pinta dos casillas seguidas con el color C del Spectrum

; ----------------------------------------------------------------------
; DATOS ficha_cliente: La zona de trabajo de un cliente
;   0xd48e..0xd49e  (16 bytes)
DATA_ficha_cliente:
	defb 0c9h,00ah,00bh,00ch,00dh,00eh,000h,004h,000h,000h,000h,009h,010h,008h,008h,008h	; d48e  ................

; ======================================================================
; CODIGO 0xd49e..0xd6b1  (531 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Un cliente: se abre en tres pasos (1 a 3), espera quieto (4) y, si viene solo, deja el dinero y la puerta se cierra (7 y 8). Si le sale un bandolero,
; levanta las manos (5), asoma el bandolero detras (6) y ocupa su sitio.
; ----------------------------------------------------------------------
mueve_cliente:		; Un paso de un cliente
	ld hl,0d495h		;d49e   ; en que esta
	ld a,(hl)			;d4a1
	dec a			;d4a2
	jr z,cliente_1		;d4a3   ; se abre un poco
	dec a			;d4a5
	jr z,cliente_2		;d4a6   ; se abre mas
	dec a			;d4a8
	jr z,cliente_3		;d4a9   ; se abre del todo
	dec a			;d4ab
	jr z,cliente_4		;d4ac   ; quieto
	dec a			;d4ae
	jp z,cliente_5		;d4af   ; con las manos en alto
	dec a			;d4b2
	jp z,cliente_6		;d4b3   ; el bandolero ocupa su sitio
	dec a			;d4b6
	jp z,cliente_7		;d4b7   ; se va cerrando
	jp cliente_8		;d4ba   ; se cierra
cliente_1:		; Se abre un poco
	ld a,(0d496h)		;d4bd   ; pasos: se abre un poco
	dec a			;d4c0
	ld (0d496h),a		;d4c1   ; guarda pasos: se abre un poco
	ret nz			;d4c4   ; aun faltan pasos
	inc (hl)			;d4c5   ; a lo siguiente
	ld a,(0d48fh)		;d4c6   ; la figura
	call pinta_poco		;d4c9   ; pinta la puerta poco abierta con la figura A
	ret			;d4cc
cliente_2:		; Se abre mas
	ld a,(0d497h)		;d4cd   ; pasos: se abre mas
	dec a			;d4d0
	ld (0d497h),a		;d4d1   ; guarda pasos: se abre mas
	ret nz			;d4d4   ; aun faltan pasos
	inc (hl)			;d4d5   ; a lo siguiente
	ld a,(0d48fh)		;d4d6   ; la figura
	call pinta_medio		;d4d9   ; pinta la puerta medio abierta con la figura A
	ret			;d4dc
cliente_3:		; Se abre del todo
	ld a,(0d498h)		;d4dd   ; pasos: abierta
	dec a			;d4e0
	ld (0d498h),a		;d4e1   ; guarda pasos: abierta
	ret nz			;d4e4   ; aun faltan pasos
	inc (hl)			;d4e5   ; a lo siguiente
	ld a,(0d48fh)		;d4e6   ; la figura
	call pinta_abierta		;d4e9   ; pinta la puerta abierta con la figura A
	ret			;d4ec
cliente_4:		; Quieto
	ld de,0cf91h		;d4ed   ; si le disparan
	call si_le_tiran		;d4f0   ; salta a DE si han disparado a esta puerta
	ld a,(0d499h)		;d4f3   ; pasos quieto
	dec a			;d4f6
	ld (0d499h),a		;d4f7   ; guarda pasos quieto
	ret nz			;d4fa   ; aun faltan pasos
	ld a,(0d494h)		;d4fb   ; 1: le sale un bandolero
	and a			;d4fe   ; viene solo
	jr nz,cliente_asustado		;d4ff   ; levanta las manos
	ld (hl),007h		;d501
	ld a,(0d48fh)		;d503   ; la figura
	call pinta_medio		;d506   ; 50 puntos
	ld (ix+006h),005h		;d509   ; decenas de puntos por sumar
	ld a,001h		;d50d
	ld (ix+008h),a		;d50f   ; ha entrado dinero
	ld (0d190h),a		;d512   ; guarda 1: ha entrado dinero
	ret			;d515
cliente_asustado:		; Levanta las manos
	ld a,(0d495h)		;d516   ; en que esta
	inc a			;d519
	ld (0d495h),a		;d51a   ; guarda en que esta
	ld a,(0d490h)		;d51d   ; la figura asustada
	call pinta_abierta		;d520   ; pinta la puerta abierta con la figura A
	ret			;d523
cliente_5:		; Con las manos en alto
	ld de,0cf91h		;d524   ; si le disparan
	call si_le_tiran		;d527   ; salta a DE si han disparado a esta puerta
	ld a,(0d49ah)		;d52a   ; pasos asustado
	dec a			;d52d
	ld (0d49ah),a		;d52e   ; guarda pasos asustado
	ret nz			;d531   ; aun faltan pasos
	ld a,(0d495h)		;d532   ; en que esta
	inc a			;d535
	ld (0d495h),a		;d536   ; guarda en que esta
	ld a,(0d491h)		;d539   ; la figura con el bandolero detras
	call pinta_abierta		;d53c   ; pinta la puerta abierta con la figura A
	ret			;d53f
cliente_6:		; El bandolero ocupa su sitio
	ld a,(0d49bh)		;d540   ; pasos con el bandolero detras
	dec a			;d543
	ld (0d49bh),a		;d544   ; guarda pasos con el bandolero detras
	ret nz			;d547   ; aun faltan pasos
	call sale_bandolero		;d548   ; sale el bandolero
	ld l,(ix+002h)		;d54b   ; su ficha de tiempos
	ld h,(ix+003h)		;d54e   ; ya con la puerta abierta
	ld (hl),003h		;d551
	inc hl			;d553   ; 4 pasos y abierta del todo
	inc hl			;d554
	inc hl			;d555
	ld (hl),004h		;d556
	ret			;d558
cliente_7:		; Se va cerrando
	ld a,(0d49ch)		;d559   ; pasos: se va cerrando
	dec a			;d55c
	ld (0d49ch),a		;d55d   ; guarda pasos: se va cerrando
	ret nz			;d560   ; aun faltan pasos
	ld hl,0d495h		;d561   ; en que esta
	inc (hl)			;d564   ; a lo siguiente
	ld a,(0d48fh)		;d565   ; la figura
	call pinta_poco		;d568   ; pinta la puerta poco abierta con la figura A
	ret			;d56b
cliente_8:		; Se cierra
	ld a,(0d49dh)		;d56c   ; pasos: cerrandose
	dec a			;d56f
	ld (0d49dh),a		;d570   ; guarda pasos: cerrandose
	ret nz			;d573   ; aun faltan pasos
	call pinta_cerrada		;d574   ; pinta la puerta cerrada
	call suelta_puerta		;d577   ; deja la puerta sin rutina
	ret			;d57a

; ----------------------------------------------------------------------
; Un cliente muerto: 11 pasos y se pierde una vida.
; ----------------------------------------------------------------------
mueve_cliente_cae:		; Un paso de un cliente al caer
	ld hl,0d495h		;d57b   ; en que esta
	ld a,(hl)			;d57e
	dec a			;d57f
	jr z,mueve_cliente_cae_1		;d580
	jr mueve_cliente_cae_2		;d582
mueve_cliente_cae_1:
	inc (hl)			;d584   ; a lo siguiente
	ld a,(0d492h)		;d585   ; la figura al caer
	call pinta_abierta		;d588   ; pinta la puerta abierta con la figura A
	ret			;d58b
mueve_cliente_cae_2:
	ld a,(0d497h)		;d58c   ; pasos: se abre mas
	dec a			;d58f
	ld (0d497h),a		;d590   ; guarda pasos: se abre mas
	ret nz			;d593   ; aun faltan pasos
	ld a,(0d493h)		;d594   ; la figura en el suelo
	call pinta_abierta		;d597   ; pinta la puerta abierta con la figura A
	ld a,002h		;d59a   ; una vida menos
	ld (0d2feh),a		;d59c   ; guarda como acaba el paso: 1, le han dado; 2, ha matado a un inocente; 5, la bomba
	call suelta_puerta		;d59f   ; la puerta, cerrada
	ret			;d5a2

; ----------------------------------------------------------------------
; Mira si el disparo de este paso es para la puerta que se esta moviendo. Si lo es, no vuelve: salta a DE.
; ----------------------------------------------------------------------
si_le_tiran:		; Salta a DE si han disparado a esta puerta
	push hl			;d5a3
	ld a,(0d300h)		;d5a4   ; a que puerta se ha tirado en este paso: 1, 2, 3 o ninguna
	ld hl,0ce1ah		;d5a7   ; la que se esta moviendo
	cp (hl)			;d5aa   ; es esta?
	pop hl			;d5ab
	ret nz			;d5ac   ; no
	pop af			;d5ad   ; quita la vuelta
	ex de,hl			;d5ae
	jp (hl)			;d5af
dir_figura:		; DE = donde esta la figura A
	ld h,000h		;d5b0   ; A x 528
	ld l,a			;d5b2
	add hl,hl			;d5b3
	add hl,hl			;d5b4
	add hl,hl			;d5b5
	add hl,hl			;d5b6
	add hl,hl			;d5b7
	add hl,hl			;d5b8
	add hl,hl			;d5b9
	add hl,hl			;d5ba
	add hl,hl			;d5bb
	ex de,hl			;d5bc
	ld h,000h		;d5bd
	ld l,a			;d5bf
	add hl,hl			;d5c0
	add hl,hl			;d5c1
	add hl,hl			;d5c2
	add hl,hl			;d5c3
	add hl,de			;d5c4
	ld de,06800h		;d5c5   ; las 40 figuras, de 48 x 88 puntos
	add hl,de			;d5c8
	ret			;d5c9
pinta_figura:		; Pinta la figura A en su puerta
	call dir_figura		;d5ca   ; DE = donde esta la figura A
	ex de,hl			;d5cd
	ld b,058h		;d5ce
	ld c,006h		;d5d0
	ld a,(0ce1ah)		;d5d2   ; la puerta que se mira: 1, 2 o 3
	ld hl,04082h		;d5d5
	dec a			;d5d8
	jr z,copia		;d5d9   ; copia un dibujo a la pantalla
	dec a			;d5db
	ld hl,0408dh		;d5dc
	jr z,copia		;d5df   ; copia un dibujo a la pantalla
	ld hl,04098h		;d5e1
	jr copia		;d5e4   ; copia un dibujo a la pantalla
copia:		; Copia un dibujo a la pantalla
	jp 030a5h		;d5e6   ; copia_a_pantalla - en msx.asm | copia un dibujo a la pantalla
zx_copia_2:		; Resto del Spectrum: copiaba a la pantalla; no se usa
	nop			;d5e9
	ex de,hl			;d5ea
	ldir		;d5eb
	ex de,hl			;d5ed
	pop hl			;d5ee
	inc h			;d5ef
	ld a,h			;d5f0
	and 007h		;d5f1
	call z,zx_fila_abajo_2		;d5f3   ; resto del Spectrum
	pop bc			;d5f6
	djnz copia		;d5f7
	ret			;d5f9
copia_xor:		; Copia un dibujo con XOR
	jp 0310fh		;d5fa   ; copia_con_xor - en msx.asm | copia un dibujo con XOR
zx_copia_xor:		; Resto del Spectrum: lo mismo con XOR; no se usa
	xor (hl)			;d5fd
	ld (hl),a			;d5fe
	inc hl			;d5ff
	inc de			;d600
	dec c			;d601
	jr nz,$-6		;d602
	pop hl			;d604
	inc h			;d605
	ld a,h			;d606
	and 007h		;d607
	call z,zx_fila_abajo_2		;d609   ; resto del Spectrum
	pop bc			;d60c
	djnz copia_xor		;d60d
	ret			;d60f
zx_fila_abajo_2:		; Resto del Spectrum: la fila de casillas de debajo
	ld a,h			;d610
	sub 008h		;d611
	ld h,a			;d613
	ld a,l			;d614
	add a,020h		;d615
	ld l,a			;d617
	ret nc			;d618
	ld a,h			;d619
	add a,008h		;d61a
	ld h,a			;d61c
	ret			;d61d

; ----------------------------------------------------------------------
; La puerta se pinta en tres fases: poco abierta tapa cinco de las siete columnas; medio abierta, tres; abierta, una.
; ----------------------------------------------------------------------
monta_poco:		; Pone la puerta poco abierta encima de la figura A
	call dir_figura		;d61e   ; DE = donde esta la figura A
	call figura_al_hueco		;d621   ; copia la figura a la zona de montar
	ld hl,0bce8h		;d624   ; la puerta un poco abierta
	ld de,0ea92h		;d627   ; a partir de la tercera columna
	ld b,058h		;d62a   ; 88 lineas
monta_poco_1:
	push bc			;d62c
	ld bc,00005h		;d62d   ; cinco columnas
	ldir		;d630   ; copia 5 bytes
	inc de			;d632
	inc de			;d633
	pop bc			;d634
	djnz monta_poco_1		;d635
	ret			;d637
monta_medio:		; Pone la puerta medio abierta encima de la figura A
	call dir_figura		;d638   ; DE = donde esta la figura A
	call figura_al_hueco		;d63b   ; copia la figura a la zona de montar
	ld hl,0bea0h		;d63e   ; la puerta medio abierta
	ld de,0ea94h		;d641   ; a partir de la quinta columna
	ld b,058h		;d644   ; 88 lineas
monta_medio_1:
	push bc			;d646
	ld bc,00003h		;d647   ; tres columnas
	ldir		;d64a   ; copia 3 bytes
	inc de			;d64c
	inc de			;d64d
	inc de			;d64e
	inc de			;d64f
	pop bc			;d650
	djnz monta_medio_1		;d651
	ret			;d653
figura_al_hueco:		; Copia la figura a la zona de montar
	ld de,0ea90h		;d654   ; el hueco de la puerta que se monta
	ld b,058h		;d657   ; 88 lineas
figura_al_hueco_1:
	push bc			;d659
	ld bc,00006h		;d65a   ; seis columnas
	ldir		;d65d   ; copia 6 bytes
	inc de			;d65f   ; la septima, la de la puerta
	pop bc			;d660
	djnz figura_al_hueco_1		;d661
	ret			;d663
pinta_cerrada:		; Pinta la puerta cerrada
	ld hl,0d6b1h		;d664   ; los colores de la puerta cerrada
	call color_puerta		;d667   ; pone los colores de la puerta que toca
	ld de,0ba80h		;d66a   ; la puerta cerrada
pinta_puerta:		; Pinta lo de DE en la puerta que toca
	ld a,(0ce1ah)		;d66d   ; la puerta que se mira: 1, 2 o 3
	ld hl,04082h		;d670   ; fila 4, columna 2
	dec a			;d673
	jp z,pinta_7		;d674   ; pinta 88 lineas de 7 columnas
	ld hl,0408dh		;d677   ; columna 13
	dec a			;d67a
	jp z,pinta_7		;d67b   ; pinta 88 lineas de 7 columnas
	ld hl,04098h		;d67e   ; columna 24
	jp pinta_7		;d681   ; pinta 88 lineas de 7 columnas
color_puerta:		; Pone los colores de la puerta que toca
	push af			;d684
	ld a,(0ce1ah)		;d685   ; la puerta que se mira: 1, 2 o 3
	ld de,06410h		;d688   ; izquierda
	dec a			;d68b
	jr z,color_puerta_1		;d68c
	ld de,06468h		;d68e   ; centro
	dec a			;d691
	jr z,color_puerta_1		;d692
	ld de,064c0h		;d694   ; derecha
color_puerta_1:
	ld b,00bh		;d697   ; 11 filas de casillas
color_puerta_2:
	push bc			;d699
	push hl			;d69a
	push de			;d69b
	call 03218h		;d69c   ; pinta_franja - en msx.asm | pinta los colores de siete casillas seguidas
	pop de			;d69f
	ld hl,00100h		;d6a0
	add hl,de			;d6a3
	ex de,hl			;d6a4
	pop hl			;d6a5
	pop bc			;d6a6
	djnz color_puerta_2		;d6a7
	pop af			;d6a9
	ret			;d6aa
zx_colores_puerta:		; Resto del Spectrum; no se usa
	ld bc,00007h		;d6ab
	ldir		;d6ae   ; copia 7 bytes
	ret			;d6b0

; ----------------------------------------------------------------------
; DATOS colores_cerrada: Los colores de la puerta cerrada
;   0xd6b1..0xd6b9  (8 bytes)
DATA_colores_cerrada:
	defb 030h,030h,030h,030h,030h,030h,030h,030h	; d6b1  00000000

; ----------------------------------------------------------------------
; DATOS colores_puertas: Los colores de la puerta poco abierta, medio abierta
;   y abierta; los cambia 0xC966
;   0xd6b9..0xd6d1  (24 bytes)
DATA_colores_puertas:
	defb 028h,028h,030h,030h,030h,030h,030h,030h	; d6b9  ((000000
	defb 028h,028h,028h,028h,030h,030h,030h,030h	; d6c1  ((((0000
	defb 028h,028h,028h,028h,028h,028h,030h,028h	; d6c9  ((((((0(

; ======================================================================
; CODIGO 0xd6d1..0xd71e  (77 bytes)
; ======================================================================


pinta_poco:		; Pinta la puerta poco abierta con la figura A
	ld hl,0d6b9h		;d6d1   ; los colores de la puerta poco abierta, medio abierta y abierta
	call color_puerta		;d6d4   ; pone los colores de la puerta que toca
	call monta_poco		;d6d7   ; pone la puerta poco abierta encima de la figura A
	ld de,0ea90h		;d6da   ; el hueco de la puerta que se monta
	jr $-112		;d6dd
pinta_medio:		; Pinta la puerta medio abierta con la figura A
	ld hl,0d6c1h		;d6df
	call color_puerta		;d6e2   ; pone los colores de la puerta que toca
	call monta_medio		;d6e5   ; pone la puerta medio abierta encima de la figura A
	ld de,0ea90h		;d6e8   ; el hueco de la puerta que se monta
	jr $-126		;d6eb
pinta_abierta:		; Pinta la puerta abierta con la figura A
	ld hl,0d6c9h		;d6ed
	call color_puerta		;d6f0   ; pone los colores de la puerta que toca
	call pinta_figura		;d6f3   ; pinta la figura A en su puerta
	ld b,058h		;d6f6
	ld c,001h		;d6f8
	ld de,0bfa8h		;d6fa   ; la puerta abierta, de canto
	ld a,(0ce1ah)		;d6fd   ; la puerta que se mira: 1, 2 o 3
	ld hl,04088h		;d700
	dec a			;d703
	jp z,copia		;d704   ; copia un dibujo a la pantalla
	ld hl,04093h		;d707   ; fila 4, columna 19
	dec a			;d70a
	jp z,copia		;d70b   ; copia un dibujo a la pantalla
	ld hl,0409eh		;d70e   ; fila 4, columna 30
	jp copia		;d711   ; copia un dibujo a la pantalla
zx_resto:		; Resto: no se llega
	ld de,0ea90h		;d714   ; el hueco de la puerta que se monta
pinta_7:		; Pinta 88 lineas de 7 columnas
	ld b,058h		;d717
	ld c,007h		;d719
	jp copia		;d71b   ; copia un dibujo a la pantalla

; ----------------------------------------------------------------------
; DATOS ficha_bandolero: La zona de trabajo del bandolero
;   0xd71e..0xd725  (7 bytes)
DATA_ficha_bandolero:
	defb 005h,000h,000h,000h,000h,00bh,00bh	; d71e

; ======================================================================
; CODIGO 0xd725..0xd7c5  (160 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El bandolero: hay que darle antes de 96 pasos. Vale en cuanto la puerta esta abierta del todo.
; ----------------------------------------------------------------------
mueve_bandolero:		; Un paso del bandolero
	ld hl,0d71eh		;d725   ; en que esta el bandolero
	ld a,(hl)			;d728
	dec a			;d729
	jr z,bandolero_1		;d72a   ; se abre un poco
	dec a			;d72c
	jr z,bandolero_2		;d72d   ; se abre mas
	dec a			;d72f
	jr z,bandolero_3		;d730   ; se abre del todo
	jr bandolero_4		;d732   ; espera y dispara
bandolero_1:		; Se abre un poco
	ld a,(0d71fh)		;d734   ; pasos de la primera espera
	dec a			;d737
	ld (0d71fh),a		;d738   ; guarda pasos de la primera espera
	ret nz			;d73b   ; aun faltan pasos
	inc (hl)			;d73c   ; a lo siguiente
	call pinta_poco		;d73d   ; A = 0, la figura 0
	ret			;d740
bandolero_2:		; Se abre mas
	ld a,(0d720h)		;d741   ; pasos de la segunda
	dec a			;d744
	ld (0d720h),a		;d745   ; guarda pasos de la segunda
	ret nz			;d748   ; aun faltan pasos
	inc (hl)			;d749   ; a lo siguiente
	call pinta_medio		;d74a   ; pinta la puerta medio abierta con la figura A
	ret			;d74d
bandolero_3:		; Se abre del todo
	ld a,(0d721h)		;d74e   ; pasos de la tercera
	dec a			;d751
	ld (0d721h),a		;d752   ; guarda pasos de la tercera
	ret nz			;d755   ; aun faltan pasos
	inc (hl)			;d756   ; a lo siguiente
	call pinta_abierta		;d757   ; pinta la puerta abierta con la figura A
	ret			;d75a
bandolero_4:		; Espera y dispara
	ld de,0ced8h		;d75b   ; si le disparan
	call si_le_tiran		;d75e   ; salta a DE si han disparado a esta puerta
	ld a,(0d722h)		;d761   ; pasos hasta que dispara
	dec a			;d764
	ld (0d722h),a		;d765   ; guarda pasos hasta que dispara
	ret nz			;d768   ; aun faltan pasos
	inc a			;d769
	ld (0d2feh),a		;d76a   ; le da al jugador
	call suelta_puerta		;d76d   ; deja la puerta sin rutina
	ret			;d770
mueve_bandolero_cae:		; Un paso del bandolero al caer
	ld hl,0d71eh		;d771   ; en que esta el bandolero
	ld a,(hl)			;d774
	dec a			;d775
	jr z,cae_1		;d776   ; por el aire
	dec a			;d778
	jr z,cae_2		;d779   ; en el suelo
	dec a			;d77b
	jr z,cae_3		;d77c   ; se va cerrando
	dec a			;d77e
	jr z,cae_4		;d77f   ; se cierra mas
	jr cae_5		;d781   ; cerrada
cae_1:		; Por el aire
	inc (hl)			;d783   ; a lo siguiente
	inc a			;d784
	call pinta_abierta		;d785   ; figura 1
	ret			;d788
cae_2:		; En el suelo
	ld a,(0d71fh)		;d789   ; pasos de la primera espera
	dec a			;d78c
	ld (0d71fh),a		;d78d   ; guarda pasos de la primera espera
	ret nz			;d790   ; aun faltan pasos
	inc (hl)			;d791   ; a lo siguiente
	ld a,002h		;d792   ; figura 0x02: caido, el sombrero encima
	call pinta_abierta		;d794   ; pinta la puerta abierta con la figura A
	ret			;d797
cae_3:		; Se va cerrando
	ld a,(0d720h)		;d798   ; pasos de la segunda
	dec a			;d79b
	ld (0d720h),a		;d79c   ; guarda pasos de la segunda
	ret nz			;d79f   ; aun faltan pasos
	inc (hl)			;d7a0   ; a lo siguiente
	ld a,002h		;d7a1   ; figura 0x02: caido, el sombrero encima
	call pinta_medio		;d7a3   ; pinta la puerta medio abierta con la figura A
	ret			;d7a6
cae_4:		; Se cierra mas
	ld a,(0d721h)		;d7a7   ; pasos de la tercera
	dec a			;d7aa
	ld (0d721h),a		;d7ab   ; guarda pasos de la tercera
	ret nz			;d7ae   ; aun faltan pasos
	inc (hl)			;d7af   ; a lo siguiente
	ld a,002h		;d7b0   ; figura 0x02: caido, el sombrero encima
	call pinta_poco		;d7b2   ; pinta la puerta poco abierta con la figura A
	ret			;d7b5
cae_5:		; Cerrada
	ld a,(0d722h)		;d7b6   ; pasos hasta que dispara
	dec a			;d7b9
	ld (0d722h),a		;d7ba   ; guarda pasos hasta que dispara
	ret nz			;d7bd   ; aun faltan pasos
	call pinta_cerrada		;d7be   ; pinta la puerta cerrada
	call suelta_puerta		;d7c1   ; deja la puerta sin rutina
	ret			;d7c4

; ----------------------------------------------------------------------
; DATOS ficha_sombreros: La zona de trabajo del de los sombreros
;   0xd7c5..0xd7ce  (9 bytes)
DATA_ficha_sombreros:
	defb 001h,01bh,001h,040h,040h,040h,040h,040h,040h	; d7c5  ...@@@@@@

; ======================================================================
; CODIGO 0xd7ce..0xd8ac  (222 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El de los sombreros no dispara. Se queda 128 pasos y se va; a base de tiros se le quitan los sombreros.
; ----------------------------------------------------------------------
mueve_sombreros:		; Un paso del de los sombreros
	ld hl,0d7c7h		;d7ce   ; en que esta el de los sombreros
	ld a,(hl)			;d7d1
	dec a			;d7d2
	jr z,sombreros_1		;d7d3   ; se abre un poco
	dec a			;d7d5
	jr z,sombreros_2		;d7d6   ; se abre mas
	dec a			;d7d8
	jr z,sombreros_3		;d7d9   ; se abre del todo
	dec a			;d7db
	jr z,sombreros_4		;d7dc   ; espera los tiros
	dec a			;d7de
	jr z,sombreros_5		;d7df   ; se va cerrando
	jr sombreros_6		;d7e1   ; se cierra
sombreros_1:		; Se abre un poco
	ld a,(0d7c8h)		;d7e3   ; pasos: se abre un poco
	dec a			;d7e6
	ld (0d7c8h),a		;d7e7   ; guarda pasos: se abre un poco
	ret nz			;d7ea   ; aun faltan pasos
	inc (hl)			;d7eb   ; a lo siguiente
	ld a,01bh		;d7ec   ; figura 0x1B: siete sombreros
	call pinta_poco		;d7ee   ; pinta la puerta poco abierta con la figura A
	ret			;d7f1
sombreros_2:		; Se abre mas
	ld a,(0d7c9h)		;d7f2   ; pasos: se abre mas
	dec a			;d7f5
	ld (0d7c9h),a		;d7f6   ; guarda pasos: se abre mas
	ret nz			;d7f9   ; aun faltan pasos
	inc (hl)			;d7fa   ; a lo siguiente
	ld a,01bh		;d7fb   ; figura 0x1B: siete sombreros
	call pinta_medio		;d7fd   ; pinta la puerta medio abierta con la figura A
	ret			;d800
sombreros_3:		; Se abre del todo
	ld a,(0d7cah)		;d801   ; pasos: abierta
	dec a			;d804
	ld (0d7cah),a		;d805   ; guarda pasos: abierta
	ret nz			;d808   ; aun faltan pasos
	inc (hl)			;d809   ; a lo siguiente
	ld a,01bh		;d80a   ; figura 0x1B: siete sombreros
	call pinta_abierta		;d80c   ; pinta la puerta abierta con la figura A
	ret			;d80f
sombreros_4:		; Espera los tiros
	ld e,(ix+004h)		;d810   ; lo que toca si le disparan
	ld d,(ix+005h)		;d813   ; y byte alto
	call si_le_tiran		;d816   ; salta a DE si han disparado a esta puerta
	ld a,(0d7cbh)		;d819   ; pasos que se queda
	dec a			;d81c
	ld (0d7cbh),a		;d81d   ; guarda pasos que se queda
	ret nz			;d820   ; aun faltan pasos
sombreros_4_1:
	ld hl,0d7c7h		;d821   ; en que esta el de los sombreros
	inc (hl)			;d824   ; a lo siguiente
	ld a,(0d7c6h)		;d825   ; la figura, segun los sombreros
	call pinta_medio		;d828   ; pinta la puerta medio abierta con la figura A
	ret			;d82b
sombreros_5:		; Se va cerrando
	ld a,(0d7cch)		;d82c   ; pasos: se va cerrando
	dec a			;d82f
	ld (0d7cch),a		;d830   ; guarda pasos: se va cerrando
	ret nz			;d833   ; aun faltan pasos
	inc (hl)			;d834   ; a lo siguiente
	ld a,(0d7c6h)		;d835   ; la figura, segun los sombreros
	call pinta_poco		;d838   ; pinta la puerta poco abierta con la figura A
	ret			;d83b
sombreros_6:		; Se cierra
	ld a,(0d7cdh)		;d83c   ; pasos: cerrandose
	dec a			;d83f
	ld (0d7cdh),a		;d840   ; guarda pasos: cerrandose
	ret nz			;d843   ; aun faltan pasos
	call pinta_cerrada		;d844   ; pinta la puerta cerrada
	call suelta_puerta		;d847   ; deja la puerta sin rutina
	ret			;d84a
tiro_bolsa:		; Le quitan la bolsa: 150 puntos y el dinero
	ld (ix+006h),005h		;d84b   ; 50
	ld (ix+007h),001h		;d84f   ; 100
	ld a,001h		;d853
	ld (ix+008h),a		;d855   ; ha entrado dinero
	ld (0d190h),a		;d858   ; guarda 1: ha entrado dinero
	jr sombreros_4_1		;d85b   ; cierra la puerta
tiro_bomba:		; Le da a la bomba: estalla
	ld a,005h		;d85d
	ld (0d2feh),a		;d85f   ; guarda como acaba el paso: 1, le han dado; 2, ha matado a un inocente; 5, la bomba
	ret			;d862
tiro_sombrero:		; Le quita un sombrero: 10 puntos
	ld hl,0d7c6h		;d863   ; la figura, segun los sombreros
	ld a,(hl)			;d866
	cp 021h		;d867
	ld (ix+006h),001h		;d869   ; 10 puntos
	jr nc,tiro_sombrero_1		;d86d   ; solo queda uno
	inc a			;d86f
	ld (hl),a			;d870
	call pinta_abierta		;d871   ; pinta la puerta abierta con la figura A
	ret			;d874
tiro_sombrero_1:
	ld a,(0d7c5h)		;d875   ; 1: lleva una bomba; 0, una bolsa
	and a			;d878
	jr z,tiro_sombrero_2		;d879
	jr tiro_sombrero_3		;d87b
tiro_sombrero_2:
	ld a,023h		;d87d   ; la bolsa, en la cabeza
	ld (0d7c6h),a		;d87f   ; guarda la figura, segun los sombreros
	call pinta_abierta		;d882   ; pinta la puerta abierta con la figura A
	ld hl,tiro_bolsa		;d885   ; el tiro siguiente
	ld (ix+004h),l		;d888   ; que pasa si le disparan
	ld (ix+005h),h		;d88b   ; y byte alto
	ret			;d88e
tiro_sombrero_3:
	ld a,022h		;d88f   ; la bomba, en la cabeza
	ld (0d7c6h),a		;d891   ; guarda la figura, segun los sombreros
	call pinta_abierta		;d894   ; pinta la puerta abierta con la figura A
	ld hl,tiro_bomba		;d897   ; el tiro siguiente
	ld (ix+004h),l		;d89a   ; que pasa si le disparan
	ld (ix+005h),h		;d89d   ; y byte alto
	ret			;d8a0
suelta_puerta:		; Deja la puerta sin rutina
	ld l,(ix+000h)		;d8a1   ; su hueco en la lista de rutinas
	ld h,(ix+001h)		;d8a4   ; y byte alto
	xor a			;d8a7
	ld (hl),a			;d8a8
	inc hl			;d8a9
	ld (hl),a			;d8aa
	ret			;d8ab

; ----------------------------------------------------------------------
; DATOS semilla: La semilla de 16 bits, la cuenta de numeros y lo que se suma
;   0xd8ac..0xd8b0  (4 bytes)
DATA_semilla:
	defb 087h,079h,0bfh,041h	; d8ac

; ======================================================================
; CODIGO 0xd8b0..0xd8e5  (53 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El azar: semilla = (semilla + 1) x 21 - 1; una vez de cada 256, x 7. Devuelve el byte bajo mas un contador.
; Los dos bits bajos no son azar: 21 y 7 dejan la cuenta en su sitio y el contador suma uno, asi que cada numero vale uno mas que el anterior (de 0 a 3).
; La mujer sale con un 2 y la pregunta siguiente (0xCF6D) mira el bit 0 de un 3: nunca es 0 y nunca la asaltan, salvo que una interrupcion cambie la
; semilla entre las dos llamadas. El hombre sale con un 3, la suya (0xCF3A) mira el bit 1 de un 0, y solo decide el bit 7: la mitad de las veces.
; ----------------------------------------------------------------------
numero_al_azar:		; A = un numero al azar
	push bc			;d8b0
	push hl			;d8b1
	ld a,(0d8aeh)		;d8b2   ; cada 256 numeros, otra cuenta
	dec a			;d8b5
	ld (0d8aeh),a		;d8b6   ; una vez de cada 256
	jr nz,numero_al_azar_1		;d8b9   ; la semilla
	ld hl,(0d8ach)		;d8bb   ; el azar
	inc hl			;d8be
	push hl			;d8bf   ; + 1
	pop bc			;d8c0
	add hl,hl			;d8c1
	add hl,bc			;d8c2
	add hl,bc			;d8c3
	add hl,bc			;d8c4
	add hl,bc			;d8c5   ; x 6
	jr numero_al_azar_2		;d8c6
numero_al_azar_1:
	ld hl,(0d8ach)		;d8c8   ; el azar
	inc hl			;d8cb
	push hl			;d8cc   ; + 1
	pop bc			;d8cd
	add hl,hl			;d8ce
	add hl,bc			;d8cf
	add hl,bc			;d8d0
	add hl,bc			;d8d1
	add hl,bc			;d8d2
	add hl,bc			;d8d3
	push hl			;d8d4
	pop bc			;d8d5   ; x 7
	add hl,hl			;d8d6   ; x 14
numero_al_azar_2:
	add hl,bc			;d8d7   ; x 7 o x 21
	dec hl			;d8d8   ; menos 1
	ld (0d8ach),hl		;d8d9   ; guarda el azar
	ld a,l			;d8dc
	ld hl,0d8afh		;d8dd   ; el contador
	inc (hl)			;d8e0   ; uno mas
	add a,(hl)			;d8e1   ; el numero
	pop hl			;d8e2
	pop bc			;d8e3
	ret			;d8e4

; ----------------------------------------------------------------------
; DATOS ficha_traje: La zona de trabajo del del traje
;   0xd8e5..0xd8ef  (10 bytes)
DATA_ficha_traje:
	defb 001h,000h,004h,000h,000h,000h,01fh,008h,008h,080h	; d8e5  ..........

; ======================================================================
; CODIGO 0xd8ef..0xda0c  (285 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El del traje: trae dinero, o a los 80 pasos saca una pistola y dispara a los 128. Matarlo antes de que la saque cuesta una vida.
; ----------------------------------------------------------------------
mueve_traje:		; Un paso del del traje
	ld hl,0d8e7h		;d8ef   ; en que esta el del traje
	ld a,(hl)			;d8f2
	dec a			;d8f3
	jr z,traje_1		;d8f4   ; se abre un poco
	dec a			;d8f6
	jr z,traje_2		;d8f7   ; se abre mas
	dec a			;d8f9
	jr z,traje_3		;d8fa   ; se abre del todo
	dec a			;d8fc
	jr z,traje_4		;d8fd   ; quieto, con la bolsa
	dec a			;d8ff
	jr z,traje_5		;d900   ; se va cerrando
	dec a			;d902
	jr z,traje_6		;d903   ; se cierra
	jr traje_7		;d905   ; con la pistola en la mano
traje_1:		; Se abre un poco
	ld a,(0d8e8h)		;d907   ; pasos: primera espera
	dec a			;d90a
	ld (0d8e8h),a		;d90b   ; guarda pasos: primera espera
	ret nz			;d90e   ; aun faltan pasos
	inc (hl)			;d90f   ; a lo siguiente
	ld a,024h		;d910   ; figura 0x24: el del traje, con la bolsa
	call pinta_poco		;d912   ; pinta la puerta poco abierta con la figura A
	ret			;d915
traje_2:		; Se abre mas
	ld a,(0d8e9h)		;d916   ; pasos: segunda
	dec a			;d919
	ld (0d8e9h),a		;d91a   ; guarda pasos: segunda
	ret nz			;d91d   ; aun faltan pasos
	inc (hl)			;d91e   ; a lo siguiente
	ld a,024h		;d91f   ; figura 0x24: el del traje, con la bolsa
	call pinta_medio		;d921   ; pinta la puerta medio abierta con la figura A
	ret			;d924
traje_3:		; Se abre del todo
	ld a,(0d8eah)		;d925   ; pasos: tercera
	dec a			;d928
	ld (0d8eah),a		;d929   ; guarda pasos: tercera
	ret nz			;d92c   ; aun faltan pasos
	inc (hl)			;d92d   ; a lo siguiente
	ld a,024h		;d92e   ; figura 0x24: el del traje, con la bolsa
	call pinta_abierta		;d930   ; pinta la puerta abierta con la figura A
	ret			;d933
traje_4:		; Quieto, con la bolsa
	ld de,0cfddh		;d934   ; si le disparan
	call si_le_tiran		;d937   ; salta a DE si han disparado a esta puerta
	ld a,(0d8ebh)		;d93a   ; pasos quieto
	dec a			;d93d
	ld (0d8ebh),a		;d93e   ; guarda pasos quieto
	ret nz			;d941   ; aun faltan pasos
	inc (hl)			;d942   ; a lo siguiente
	ld a,(0d8e5h)		;d943   ; deja el dinero
	and a			;d946
	jr z,traje_paga		;d947   ; deja el dinero
	ld (hl),007h		;d949
	ld a,025h		;d94b   ; saca la pistola
	call pinta_abierta		;d94d   ; pinta la puerta abierta con la figura A
	ret			;d950
traje_paga:		; Deja el dinero: 50 puntos
	ld a,024h		;d951   ; figura 0x24: el del traje, con la bolsa
	call pinta_medio		;d953   ; pinta la puerta medio abierta con la figura A
	ld a,001h		;d956
	ld (0d190h),a		;d958   ; guarda 1: ha entrado dinero
	ld (ix+008h),a		;d95b   ; 1: por esta puerta ha entrado dinero
	ld (ix+006h),005h		;d95e   ; decenas de puntos por sumar
	ret			;d962
traje_5:		; Se va cerrando
	ld a,(0d8ech)		;d963   ; pasos: se va cerrando
	dec a			;d966
	ld (0d8ech),a		;d967   ; guarda pasos: se va cerrando
	ret nz			;d96a   ; aun faltan pasos
	inc (hl)			;d96b   ; a lo siguiente
	ld a,024h		;d96c   ; figura 0x24: el del traje, con la bolsa
	call pinta_poco		;d96e   ; pinta la puerta poco abierta con la figura A
	ret			;d971
traje_6:		; Se cierra
	ld a,(0d8edh)		;d972   ; pasos: cerrandose
	dec a			;d975
	ld (0d8edh),a		;d976   ; guarda pasos: cerrandose
	ret nz			;d979   ; aun faltan pasos
	call pinta_cerrada		;d97a   ; pinta la puerta cerrada
	call suelta_puerta		;d97d   ; deja la puerta sin rutina
	ret			;d980
traje_7:		; Con la pistola en la mano
	ld de,0cfe2h		;d981   ; si le disparan
	call si_le_tiran		;d984   ; salta a DE si han disparado a esta puerta
	ld a,(0d8eeh)		;d987   ; pasos con la pistola en la mano
	dec a			;d98a
	ld (0d8eeh),a		;d98b   ; guarda pasos con la pistola en la mano
	ret nz			;d98e   ; aun faltan pasos
	inc a			;d98f
	ld (0d2feh),a		;d990   ; le da al jugador
	call suelta_puerta		;d993   ; deja la puerta sin rutina
	ret			;d996
mueve_traje_cae:		; Un paso del del traje al caer
	ld hl,0d8e7h		;d997   ; en que esta el del traje
	ld a,(hl)			;d99a
	dec a			;d99b
	jr z,traje_cae_1		;d99c   ; por el aire
	dec a			;d99e
	jr z,traje_cae_2		;d99f   ; en el suelo
	dec a			;d9a1
	jr z,traje_cae_3		;d9a2   ; se va cerrando
	dec a			;d9a4
	jr z,traje_cae_4		;d9a5   ; se cierra mas
	jr traje_cae_5		;d9a7   ; cerrada, y el dinero se queda
traje_cae_1:		; Por el aire
	ld a,(0d8e8h)		;d9a9   ; pasos: primera espera
	dec a			;d9ac
	ld (0d8e8h),a		;d9ad   ; guarda pasos: primera espera
	ret nz			;d9b0   ; aun faltan pasos
	inc (hl)			;d9b1   ; a lo siguiente
	ld a,026h		;d9b2   ; figura 0x26: el del traje, cayendo
	call pinta_abierta		;d9b4   ; pinta la puerta abierta con la figura A
	ret			;d9b7
traje_cae_2:		; En el suelo
	ld a,(0d8e9h)		;d9b8   ; pasos: segunda
	dec a			;d9bb
	ld (0d8e9h),a		;d9bc   ; guarda pasos: segunda
	ret nz			;d9bf   ; aun faltan pasos
	inc (hl)			;d9c0   ; a lo siguiente
	ld a,027h		;d9c1   ; figura 0x27: el del traje, caido
	call pinta_abierta		;d9c3   ; pinta la puerta abierta con la figura A
	ld a,(0d8e6h)		;d9c6   ; 1: era inocente
	and a			;d9c9
	ret z			;d9ca
	inc a			;d9cb
	ld (0d2feh),a		;d9cc   ; una vida menos
	call suelta_puerta		;d9cf   ; deja la puerta sin rutina
	ret			;d9d2
traje_cae_3:		; Se va cerrando
	ld a,(0d8eah)		;d9d3   ; pasos: tercera
	dec a			;d9d6
	ld (0d8eah),a		;d9d7   ; guarda pasos: tercera
	ret nz			;d9da   ; aun faltan pasos
	inc (hl)			;d9db   ; a lo siguiente
	ld a,027h		;d9dc   ; figura 0x27: el del traje, caido
	call pinta_medio		;d9de   ; pinta la puerta medio abierta con la figura A
	ret			;d9e1
traje_cae_4:		; Se cierra mas
	ld a,(0d8ebh)		;d9e2   ; pasos quieto
	dec a			;d9e5
	ld (0d8ebh),a		;d9e6   ; guarda pasos quieto
	ret nz			;d9e9   ; aun faltan pasos
	inc (hl)			;d9ea   ; a lo siguiente
	ld a,027h		;d9eb   ; figura 0x27: el del traje, caido
	call pinta_poco		;d9ed   ; pinta la puerta poco abierta con la figura A
	ret			;d9f0
traje_cae_5:		; Cerrada, y el dinero se queda: 50 puntos
	ld a,(0d8ech)		;d9f1   ; pasos: se va cerrando
	dec a			;d9f4
	ld (0d8ech),a		;d9f5   ; guarda pasos: se va cerrando
	ret nz			;d9f8   ; aun faltan pasos
	call pinta_cerrada		;d9f9   ; pinta la puerta cerrada
	call suelta_puerta		;d9fc   ; deja la puerta sin rutina
	ld a,001h		;d9ff
	ld (0d190h),a		;da01   ; guarda 1: ha entrado dinero
	ld (ix+008h),a		;da04   ; 1: por esta puerta ha entrado dinero
	ld (ix+006h),005h		;da07   ; decenas de puntos por sumar
	ret			;da0b

; ----------------------------------------------------------------------
; DATOS ficha_pistolero: La zona de trabajo de un pistolero
;   0xda0c..0xda17  (11 bytes)
DATA_ficha_pistolero:
	defb 000h,010h,00fh,011h,002h,005h,000h,000h,000h,000h,000h	; da0c  ...........

; ======================================================================
; CODIGO 0xda17..0xdaef  (216 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Un pistolero: hay que esperar a que saque. Darle antes cuesta una vida; tarde, dispara el.
; ----------------------------------------------------------------------
mueve_pistolero:		; Un paso de un pistolero
	ld hl,0da11h		;da17   ; en que esta el pistolero
	ld a,(hl)			;da1a
	dec a			;da1b
	jr z,pistolero_1		;da1c   ; se abre un poco
	dec a			;da1e
	jr z,pistolero_2		;da1f   ; se abre mas
	dec a			;da21
	jr z,pistolero_3		;da22   ; se abre del todo
	dec a			;da24
	jr z,pistolero_4		;da25   ; quieto
	jr pistolero_5		;da27   ; con la pistola en la mano
pistolero_1:		; Se abre un poco
	ld a,(0da12h)		;da29   ; pasos: primera espera
	dec a			;da2c
	ld (0da12h),a		;da2d   ; guarda pasos: primera espera
	ret nz			;da30   ; aun faltan pasos
	inc (hl)			;da31   ; a lo siguiente
	ld a,(0da0dh)		;da32   ; la figura quieto
	call pinta_poco		;da35   ; pinta la puerta poco abierta con la figura A
	ret			;da38
pistolero_2:		; Se abre mas
	ld a,(0da13h)		;da39   ; pasos: segunda
	dec a			;da3c
	ld (0da13h),a		;da3d   ; guarda pasos: segunda
	ret nz			;da40   ; aun faltan pasos
	inc (hl)			;da41   ; a lo siguiente
	ld a,(0da0dh)		;da42   ; la figura quieto
	call pinta_medio		;da45   ; pinta la puerta medio abierta con la figura A
	ret			;da48
pistolero_3:		; Se abre del todo
	ld a,(0da14h)		;da49   ; pasos: tercera
	dec a			;da4c
	ld (0da14h),a		;da4d   ; guarda pasos: tercera
	ret nz			;da50   ; aun faltan pasos
	inc (hl)			;da51   ; a lo siguiente
	ld a,(0da0dh)		;da52   ; la figura quieto
	call pinta_abierta		;da55   ; pinta la puerta abierta con la figura A
	ret			;da58
pistolero_4:		; Quieto
	ld de,0d037h		;da59   ; si le disparan ahora
	call si_le_tiran		;da5c   ; salta a DE si han disparado a esta puerta
	ld a,(0da15h)		;da5f   ; pasos que tarda en sacar
	dec a			;da62
	ld (0da15h),a		;da63   ; guarda pasos que tarda en sacar
	ret nz			;da66   ; aun faltan pasos
	inc (hl)			;da67   ; a lo siguiente
	ld a,(0da0eh)		;da68   ; la figura sacando
	call pinta_abierta		;da6b   ; pinta la puerta abierta con la figura A
	ret			;da6e
pistolero_5:		; Con la pistola en la mano
	ld de,0d040h		;da6f   ; si le disparan
	call si_le_tiran		;da72   ; salta a DE si han disparado a esta puerta
	ld a,(0da16h)		;da75   ; pasos que tarda en disparar
	dec a			;da78
	ld (0da16h),a		;da79   ; guarda pasos que tarda en disparar
	ret nz			;da7c   ; aun faltan pasos
	inc a			;da7d
	ld (0d2feh),a		;da7e   ; le da al jugador
	call suelta_puerta		;da81   ; deja la puerta sin rutina
	ret			;da84
mueve_pistolero_cae:		; Un paso de un pistolero al caer
	ld hl,0da11h		;da85   ; en que esta el pistolero
	ld a,(hl)			;da88
	dec a			;da89
	jr z,pistolero_cae_1		;da8a   ; por el aire
	dec a			;da8c
	jr z,pistolero_cae_2		;da8d   ; en el suelo
	dec a			;da8f
	jr z,pistolero_cae_3		;da90   ; se va cerrando
	dec a			;da92
	jr z,pistolero_cae_4		;da93   ; se cierra mas
	jr pistolero_cae_5		;da95   ; cerrada
pistolero_cae_1:		; Por el aire
	ld a,(0da12h)		;da97   ; pasos: primera espera
	dec a			;da9a
	ld (0da12h),a		;da9b   ; guarda pasos: primera espera
	ret nz			;da9e   ; aun faltan pasos
	inc (hl)			;da9f   ; a lo siguiente
	ld a,(0da0fh)		;daa0   ; la figura al caer
	call pinta_abierta		;daa3   ; pinta la puerta abierta con la figura A
	ret			;daa6
pistolero_cae_2:		; En el suelo
	ld a,(0da13h)		;daa7   ; pasos: segunda
	dec a			;daaa
	ld (0da13h),a		;daab   ; guarda pasos: segunda
	ret nz			;daae   ; aun faltan pasos
	inc (hl)			;daaf   ; a lo siguiente
	ld a,(0da10h)		;dab0   ; la figura en el suelo
	call pinta_abierta		;dab3   ; pinta la puerta abierta con la figura A
	ld a,(0da0ch)		;dab6   ; 1: le han dado antes de sacar
	and a			;dab9
	ret z			;daba
	inc a			;dabb
	ld (0d2feh),a		;dabc   ; una vida menos
	ret			;dabf
pistolero_cae_3:		; Se va cerrando
	ld a,(0da14h)		;dac0   ; pasos: tercera
	dec a			;dac3
	ld (0da14h),a		;dac4   ; guarda pasos: tercera
	ret nz			;dac7   ; aun faltan pasos
	inc (hl)			;dac8   ; a lo siguiente
	ld a,(0da10h)		;dac9   ; la figura en el suelo
	call pinta_medio		;dacc   ; pinta la puerta medio abierta con la figura A
	ret			;dacf
pistolero_cae_4:		; Se cierra mas
	ld a,(0da15h)		;dad0   ; pasos que tarda en sacar
	dec a			;dad3
	ld (0da15h),a		;dad4   ; guarda pasos que tarda en sacar
	ret nz			;dad7   ; aun faltan pasos
	inc (hl)			;dad8   ; a lo siguiente
	ld a,(0da10h)		;dad9   ; la figura en el suelo
	call pinta_poco		;dadc   ; pinta la puerta poco abierta con la figura A
	ret			;dadf
pistolero_cae_5:		; Cerrada
	ld a,(0da16h)		;dae0   ; pasos que tarda en disparar
	dec a			;dae3
	ld (0da16h),a		;dae4   ; guarda pasos que tarda en disparar
	ret nz			;dae7   ; aun faltan pasos
	call pinta_cerrada		;dae8   ; pinta la puerta cerrada
	call suelta_puerta		;daeb   ; deja la puerta sin rutina
	ret			;daee

; ----------------------------------------------------------------------
; DATOS hueco_12: "jp 0xEA90", restos de la pila del Spectrum y ceros
;   0xdaef..0xdfa0  (1201 bytes)
DATA_hueco_12:
	defb 0c3h,090h,0eah,0f3h,00dh,021h,017h,0c6h,01eh,07fh,0d9h,076h,01bh,003h,013h,000h	; daef  .....!.....v....
	defb 03eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; daff  >...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db0f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db1f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db2f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db3f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db4f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db5f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db6f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db7f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db8f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db9f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dbaf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dbbf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dbcf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dbdf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dbef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dbff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc0f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc1f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc2f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc3f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc4f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc5f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc6f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc7f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc8f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc9f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dcaf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dcbf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dccf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dcdf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dcef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dcff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dd0f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dd1f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dd2f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dd3f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dd4f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dd5f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dd6f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dd7f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dd8f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dd9f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ddaf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ddbf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ddcf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dddf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ddef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ddff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; de0f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; de1f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; de2f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; de3f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; de4f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; de5f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; de6f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; de7f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; de8f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; de9f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; deaf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; debf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; decf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dedf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; deef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; deff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; df0f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; df1f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; df2f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; df3f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; df4f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; df5f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; df6f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; df7f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; df8f  ................
	defb 000h	; df9f

; ----------------------------------------------------------------------
; DATOS p_caja_izq: La pantalla de juego: lo de arriba a la izquierda, 8
;   lineas de 12 bytes
;   0xdfa0..0xe000  (96 bytes)
DATA_p_caja_izq:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; dfa0  ............
	defb 0ffh,03fh,0fch,03fh,0f8h,07fh,0feh,07fh,0f8h,01fh,0fch,03fh	; dfac  .?.?.......?
	defb 0feh,03fh,0fbh,09fh,0ffh,0bfh,0fdh,07fh,0fbh,0ffh,0fbh,0ffh	; dfb8  .?..........
	defb 0ffh,03fh,0ffh,03fh,0feh,03fh,0fbh,07fh,0fch,03fh,0f8h,03fh	; dfc4  .?.?.?...?.?
	defb 0ffh,03fh,0feh,07fh,0ffh,0bfh,0f8h,01fh,0ffh,09fh,0f9h,0dfh	; dfd0  .?..........
	defb 0ffh,03fh,0fch,0ffh,0fbh,0bfh,0feh,07fh,0fbh,09fh,0f9h,0dfh	; dfdc  .?..........
	defb 0fch,01fh,0f8h,01fh,0fch,07fh,0feh,07fh,0fch,03fh,0fch,03fh	; dfe8  .........?.?
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; dff4  ............

; ----------------------------------------------------------------------
; DATOS p_caja_der: Lo de arriba a la derecha, 8 lineas de 12 bytes
;   0xe000..0xe060  (96 bytes)
DATA_p_caja_der:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; e000  ............
	defb 0f8h,03fh,0fch,03fh,0fch,03fh,0fbh,08fh,0fbh,0efh,0fbh,0c7h	; e00c  .?.?.?......
	defb 0ffh,0bfh,0fbh,0dfh,0fbh,0dfh,0f3h,077h,0f3h,0cfh,0f3h,0bbh	; e018  .......w....
	defb 0ffh,0bfh,0fch,03fh,0fch,01fh,0fbh,077h,0fbh,0efh,0fbh,0f7h	; e024  ...?...w....
	defb 0feh,07fh,0fbh,0dfh,0ffh,0dfh,0fbh,077h,0fbh,0efh,0fbh,0cfh	; e030  .......w....
	defb 0ffh,07fh,0fbh,0dfh,0ffh,0dfh,0fbh,077h,0fbh,0efh,0fbh,0bfh	; e03c  .......w....
	defb 0ffh,07fh,0fch,03fh,0fch,03fh,0f1h,08fh,0f1h,0c7h,0f1h,083h	; e048  ...?.?......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; e054  ............

; ----------------------------------------------------------------------
; DATOS p_centro: Lo de arriba en el centro, 24 lineas de 4 bytes
;   0xe060..0xe0c0  (96 bytes)
DATA_p_centro:
	defb 0e1h,000h,000h,007h	; e060
	defb 0e1h,003h,0c0h,007h	; e064
	defb 0e0h,007h,0e1h,007h	; e068
	defb 0e0h,08fh,0f3h,007h	; e06c
	defb 0e0h,0ffh,0ffh,007h	; e070
	defb 0e0h,0ffh,0ffh,007h	; e074
	defb 0e0h,0ffh,0ffh,007h	; e078
	defb 0e1h,000h,000h,087h	; e07c
	defb 0e1h,000h,000h,087h	; e080
	defb 0e1h,000h,000h,087h	; e084
	defb 0e1h,000h,000h,087h	; e088
	defb 0e1h,000h,000h,087h	; e08c
	defb 0e1h,000h,000h,087h	; e090
	defb 0e1h,000h,000h,087h	; e094
	defb 0e1h,000h,000h,087h	; e098
	defb 0e1h,000h,000h,087h	; e09c
	defb 0e1h,000h,000h,087h	; e0a0
	defb 0e1h,000h,000h,087h	; e0a4
	defb 0e1h,000h,000h,087h	; e0a8
	defb 0e1h,000h,000h,087h	; e0ac
	defb 0e1h,000h,000h,087h	; e0b0
	defb 0e1h,000h,000h,087h	; e0b4
	defb 0e1h,000h,000h,087h	; e0b8
	defb 0e1h,000h,000h,087h	; e0bc

; ----------------------------------------------------------------------
; DATOS p_dintel: El dintel, 8 lineas de 32 bytes
;   0xe0c0..0xe1c0  (256 bytes)
DATA_p_dintel:
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; e0c0  ................................
	defb 063h,0f0h,000h,000h,000h,000h,000h,000h,000h,007h,063h,0c3h,0f0h,000h,000h,000h,000h,000h,000h,000h,007h,063h,0c3h,0f0h,000h,000h,000h,000h,000h,000h,000h,007h	; e0e0  c.........c..........c..........
	defb 036h,0f8h,000h,000h,000h,000h,000h,000h,000h,00fh,036h,066h,0f8h,000h,000h,000h,000h,000h,000h,000h,00fh,036h,066h,0f8h,000h,000h,000h,000h,000h,000h,000h,00fh	; e100  6.........6f.........6f.........
	defb 01ch,0dch,000h,000h,000h,000h,000h,000h,000h,01fh,01ch,03ch,0dch,000h,000h,000h,000h,000h,000h,000h,01fh,01ch,03ch,0dch,000h,000h,000h,000h,000h,000h,000h,01fh	; e120  ...........<..........<.........
	defb 01ch,0ceh,000h,000h,000h,000h,000h,000h,000h,03bh,01ch,018h,0ceh,000h,000h,000h,000h,000h,000h,000h,03bh,01ch,018h,0ceh,000h,000h,000h,000h,000h,000h,000h,03bh	; e140  .........;..........;..........;
	defb 036h,0c7h,000h,000h,000h,000h,000h,000h,000h,073h,036h,03ch,0c7h,000h,000h,000h,000h,000h,000h,000h,073h,036h,03ch,0c7h,000h,000h,000h,000h,000h,000h,000h,073h	; e160  6........s6<........s6<........s
	defb 063h,0c3h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e3h,063h,066h,0c3h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e3h,063h,066h,0c3h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e3h	; e180  c.........cf.........cf.........
	defb 0c1h,0c3h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c3h,0c1h,0c3h,0c3h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c3h,0c1h,0c3h,0c3h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c3h	; e1a0  ................................

; ----------------------------------------------------------------------
; DATOS p_borde_izq: La pared de la izquierda, 88 lineas de 2 bytes
;   0xe1c0..0xe270  (176 bytes)
DATA_p_borde_izq:
	defb 0c1h,0c3h	; e1c0
	defb 063h,0c3h	; e1c2
	defb 036h,0c3h	; e1c4
	defb 01ch,0c3h	; e1c6
	defb 01ch,0c3h	; e1c8
	defb 036h,0c3h	; e1ca
	defb 063h,0c3h	; e1cc
	defb 0c1h,0c3h	; e1ce
	defb 0c1h,0c3h	; e1d0
	defb 063h,0c3h	; e1d2
	defb 036h,0c3h	; e1d4
	defb 01ch,0c3h	; e1d6
	defb 01ch,0c3h	; e1d8
	defb 036h,0c3h	; e1da
	defb 063h,0c3h	; e1dc
	defb 0c1h,0c3h	; e1de
	defb 0c1h,0c3h	; e1e0
	defb 063h,0c3h	; e1e2
	defb 036h,0c3h	; e1e4
	defb 01ch,0c3h	; e1e6
	defb 01ch,0c3h	; e1e8
	defb 036h,0c3h	; e1ea
	defb 063h,0c3h	; e1ec
	defb 0c1h,0c3h	; e1ee
	defb 0c1h,0c3h	; e1f0
	defb 063h,0c3h	; e1f2
	defb 036h,0c3h	; e1f4
	defb 01ch,0c3h	; e1f6
	defb 01ch,0c3h	; e1f8
	defb 036h,0c3h	; e1fa
	defb 063h,0c3h	; e1fc
	defb 0c1h,0c3h	; e1fe
	defb 0c1h,0c3h	; e200
	defb 063h,0c3h	; e202
	defb 036h,0c3h	; e204
	defb 01ch,0c3h	; e206
	defb 01ch,0c3h	; e208
	defb 036h,0c3h	; e20a
	defb 063h,0c3h	; e20c
	defb 0c1h,0c3h	; e20e
	defb 0c1h,0c3h	; e210
	defb 063h,0c3h	; e212
	defb 036h,0c3h	; e214
	defb 01ch,0c3h	; e216
	defb 01ch,0c3h	; e218
	defb 036h,0c3h	; e21a
	defb 063h,0c3h	; e21c
	defb 0c1h,0c3h	; e21e
	defb 0c1h,0c3h	; e220
	defb 063h,0c3h	; e222
	defb 036h,0c3h	; e224
	defb 01ch,0c3h	; e226
	defb 01ch,0c3h	; e228
	defb 036h,0c3h	; e22a
	defb 063h,0c3h	; e22c
	defb 0c1h,0c3h	; e22e
	defb 0ffh,0c3h	; e230
	defb 0ffh,0c3h	; e232
	defb 018h,0c3h	; e234
	defb 018h,0c3h	; e236
	defb 018h,0c3h	; e238
	defb 018h,0c3h	; e23a
	defb 018h,0c3h	; e23c
	defb 018h,0c3h	; e23e
	defb 018h,0c3h	; e240
	defb 018h,0c3h	; e242
	defb 018h,0c3h	; e244
	defb 018h,0c3h	; e246
	defb 018h,0c3h	; e248
	defb 018h,0c3h	; e24a
	defb 018h,0c3h	; e24c
	defb 018h,0c3h	; e24e
	defb 018h,0c3h	; e250
	defb 018h,0c3h	; e252
	defb 018h,0c3h	; e254
	defb 018h,0c3h	; e256
	defb 018h,0c3h	; e258
	defb 018h,0c3h	; e25a
	defb 018h,0c3h	; e25c
	defb 018h,0c3h	; e25e
	defb 018h,0c3h	; e260
	defb 018h,0c3h	; e262
	defb 018h,0c3h	; e264
	defb 018h,0c3h	; e266
	defb 018h,0c3h	; e268
	defb 018h,0c3h	; e26a
	defb 018h,0c3h	; e26c
	defb 018h,0c3h	; e26e

; ----------------------------------------------------------------------
; DATOS p_entre_puertas: La pared entre puerta y puerta, 88 lineas de 4 bytes;
;   sale dos veces
;   0xe270..0xe3d0  (352 bytes)
DATA_p_entre_puertas:
	defb 0c3h,0c1h,0c3h,0c3h	; e270
	defb 0c3h,063h,066h,0c3h	; e274
	defb 0c3h,036h,03ch,0c3h	; e278
	defb 0c3h,01ch,018h,0c3h	; e27c
	defb 0c3h,01ch,03ch,0c3h	; e280
	defb 0c3h,036h,066h,0c3h	; e284
	defb 0c3h,063h,0c3h,0c3h	; e288
	defb 0c3h,0c1h,081h,0c3h	; e28c
	defb 0c3h,0c1h,0c3h,0c3h	; e290
	defb 0c3h,063h,066h,0c3h	; e294
	defb 0c3h,036h,03ch,0c3h	; e298
	defb 0c3h,01ch,018h,0c3h	; e29c
	defb 0c3h,01ch,03ch,0c3h	; e2a0
	defb 0c3h,036h,066h,0c3h	; e2a4
	defb 0c3h,063h,0c3h,0c3h	; e2a8
	defb 0c3h,0c1h,081h,0c3h	; e2ac
	defb 0c3h,0c1h,0c3h,0c3h	; e2b0
	defb 0c3h,063h,066h,0c3h	; e2b4
	defb 0c3h,036h,03ch,0c3h	; e2b8
	defb 0c3h,01ch,018h,0c3h	; e2bc
	defb 0c3h,01ch,03ch,0c3h	; e2c0
	defb 0c3h,036h,066h,0c3h	; e2c4
	defb 0c3h,063h,0c3h,0c3h	; e2c8
	defb 0c3h,0c1h,081h,0c3h	; e2cc
	defb 0c3h,0c1h,0c3h,0c3h	; e2d0
	defb 0c3h,063h,066h,0c3h	; e2d4
	defb 0c3h,036h,03ch,0c3h	; e2d8
	defb 0c3h,01ch,018h,0c3h	; e2dc
	defb 0c3h,01ch,03ch,0c3h	; e2e0
	defb 0c3h,036h,066h,0c3h	; e2e4
	defb 0c3h,063h,0c3h,0c3h	; e2e8
	defb 0c3h,0c1h,081h,0c3h	; e2ec
	defb 0c3h,0c1h,0c3h,0c3h	; e2f0
	defb 0c3h,063h,066h,0c3h	; e2f4
	defb 0c3h,036h,03ch,0c3h	; e2f8
	defb 0c3h,01ch,018h,0c3h	; e2fc
	defb 0c3h,01ch,03ch,0c3h	; e300
	defb 0c3h,036h,066h,0c3h	; e304
	defb 0c3h,063h,0c3h,0c3h	; e308
	defb 0c3h,0c1h,081h,0c3h	; e30c
	defb 0c3h,0c1h,0c3h,0c3h	; e310
	defb 0c3h,063h,066h,0c3h	; e314
	defb 0c3h,036h,03ch,0c3h	; e318
	defb 0c3h,01ch,018h,0c3h	; e31c
	defb 0c3h,01ch,03ch,0c3h	; e320
	defb 0c3h,036h,066h,0c3h	; e324
	defb 0c3h,063h,0c3h,0c3h	; e328
	defb 0c3h,0c1h,081h,0c3h	; e32c
	defb 0c3h,0c1h,0c3h,0c3h	; e330
	defb 0c3h,063h,066h,0c3h	; e334
	defb 0c3h,036h,03ch,0c3h	; e338
	defb 0c3h,01ch,018h,0c3h	; e33c
	defb 0c3h,01ch,03ch,0c3h	; e340
	defb 0c3h,036h,066h,0c3h	; e344
	defb 0c3h,063h,0c3h,0c3h	; e348
	defb 0c3h,0c1h,081h,0c3h	; e34c
	defb 0c3h,0ffh,0ffh,0c3h	; e350
	defb 0c3h,0ffh,0ffh,0c3h	; e354
	defb 0c3h,018h,018h,0c3h	; e358
	defb 0c3h,018h,018h,0c3h	; e35c
	defb 0c3h,018h,018h,0c3h	; e360
	defb 0c3h,018h,018h,0c3h	; e364
	defb 0c3h,018h,018h,0c3h	; e368
	defb 0c3h,018h,018h,0c3h	; e36c
	defb 0c3h,018h,018h,0c3h	; e370
	defb 0c3h,018h,018h,0c3h	; e374
	defb 0c3h,018h,018h,0c3h	; e378
	defb 0c3h,018h,018h,0c3h	; e37c
	defb 0c3h,018h,018h,0c3h	; e380
	defb 0c3h,018h,018h,0c3h	; e384
	defb 0c3h,018h,018h,0c3h	; e388
	defb 0c3h,018h,018h,0c3h	; e38c
	defb 0c3h,018h,018h,0c3h	; e390
	defb 0c3h,018h,018h,0c3h	; e394
	defb 0c3h,018h,018h,0c3h	; e398
	defb 0c3h,018h,018h,0c3h	; e39c
	defb 0c3h,018h,018h,0c3h	; e3a0
	defb 0c3h,018h,018h,0c3h	; e3a4
	defb 0c3h,018h,018h,0c3h	; e3a8
	defb 0c3h,018h,018h,0c3h	; e3ac
	defb 0c3h,018h,018h,0c3h	; e3b0
	defb 0c3h,018h,018h,0c3h	; e3b4
	defb 0c3h,018h,018h,0c3h	; e3b8
	defb 0c3h,018h,018h,0c3h	; e3bc
	defb 0c3h,018h,018h,0c3h	; e3c0
	defb 0c3h,018h,018h,0c3h	; e3c4
	defb 0c3h,018h,018h,0c3h	; e3c8
	defb 0c3h,018h,018h,0c3h	; e3cc

; ----------------------------------------------------------------------
; DATOS p_borde_der: La pared de la derecha, 88 lineas de 1 byte
;   0xe3d0..0xe428  (88 bytes)
DATA_p_borde_der:
	defb 0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h	; e3d0  ........
	defb 0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h	; e3d8  ........
	defb 0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h	; e3e0  ........
	defb 0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h	; e3e8  ........
	defb 0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h	; e3f0  ........
	defb 0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h	; e3f8  ........
	defb 0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h	; e400  ........
	defb 0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h	; e408  ........
	defb 0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h	; e410  ........
	defb 0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h	; e418  ........
	defb 0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h	; e420  ........

; ----------------------------------------------------------------------
; DATOS p_zocalo: El zocalo, 8 lineas de 32 bytes
;   0xe428..0xe528  (256 bytes)
DATA_p_zocalo:
	defb 018h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,018h,018h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,018h,018h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; e428  ................................
	defb 018h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,018h,018h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,018h,018h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; e448  ................................
	defb 018h,0fch,000h,000h,000h,000h,000h,000h,000h,03fh,018h,018h,0fch,000h,000h,000h,000h,000h,000h,000h,03fh,018h,018h,0fch,000h,000h,000h,000h,000h,000h,000h,03fh	; e468  .........?..........?..........?
	defb 018h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,018h,018h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,018h,018h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; e488  ................................
	defb 018h,0f0h,000h,000h,000h,000h,000h,000h,000h,00fh,018h,018h,0f0h,000h,000h,000h,000h,000h,000h,000h,00fh,018h,018h,0f0h,000h,000h,000h,000h,000h,000h,000h,00fh	; e4a8  ................................
	defb 018h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,018h,018h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,018h,018h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; e4c8  ................................
	defb 0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,003h,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,003h,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,003h	; e4e8  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; e508  ................................

; ----------------------------------------------------------------------
; DATOS p_suelo: El suelo, 32 lineas de 32 bytes
;   0xe528..0xe928  (1024 bytes)
DATA_p_suelo:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e528  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e548  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e568  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e588  ................................
	defb 0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e5a8  ................................
	defb 0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e5c8  ................................
	defb 0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e5e8  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; e608  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; e628  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; e648  ................................
	defb 0fdh,0efh,07bh,0deh,0f7h,0bfh,0feh,0f7h,0bdh,0efh,07bh,0fdh,0efh,07bh,0deh,0f7h,0bfh,0feh,0f7h,0bdh,0efh,07bh,0fdh,0efh,07bh,0deh,0f7h,0bfh,0feh,0f7h,0bdh,0efh	; e668  ..{.......{..{.......{..{.......
	defb 0fdh,0efh,07bh,0deh,0f7h,0feh,03fh,0f7h,0bdh,0efh,07bh,0fdh,0efh,07bh,0deh,0f7h,0feh,03fh,0f7h,0bdh,0efh,07bh,0fdh,0efh,07bh,0deh,0f7h,0feh,03fh,0f7h,0bdh,0efh	; e688  ..{...?...{..{...?...{..{...?...
	defb 0fdh,0efh,07bh,0deh,0f7h,0f8h,00fh,0f7h,0bdh,0efh,07bh,0fdh,0efh,07bh,0deh,0f7h,0f8h,00fh,0f7h,0bdh,0efh,07bh,0fdh,0efh,07bh,0deh,0f7h,0f8h,00fh,0f7h,0bdh,0efh	; e6a8  ..{.......{..{.......{..{.......
	defb 0fdh,0efh,07bh,0deh,0f7h,0c0h,001h,0f7h,0bdh,0efh,07bh,0fdh,0efh,07bh,0deh,0f7h,0c0h,001h,0f7h,0bdh,0efh,07bh,0fdh,0efh,07bh,0deh,0f7h,0c0h,001h,0f7h,0bdh,0efh	; e6c8  ..{.......{..{.......{..{.......
	defb 0fdh,0efh,07bh,0deh,0ffh,000h,000h,07fh,0bdh,0efh,07bh,0fdh,0efh,07bh,0deh,0ffh,000h,000h,07fh,0bdh,0efh,07bh,0fdh,0efh,07bh,0deh,0ffh,000h,000h,07fh,0bdh,0efh	; e6e8  ..{.......{..{.......{..{.......
	defb 0fdh,0efh,07bh,0deh,0feh,000h,000h,03fh,0bdh,0efh,07bh,0fdh,0efh,07bh,0deh,0feh,000h,000h,03fh,0bdh,0efh,07bh,0fdh,0efh,07bh,0deh,0feh,000h,01fh,0bfh,0bdh,0efh	; e708  ..{....?..{..{....?..{..{.......
	defb 0fdh,0efh,063h,0d3h,010h,000h,000h,01fh,0c9h,0efh,07bh,0fdh,0efh,07bh,0d3h,010h,000h,000h,01fh,0c9h,0efh,07bh,0fdh,0efh,063h,0deh,0fch,000h,02fh,01fh,0c9h,0efh	; e728  ..c.......{..{.......{..c.../...
	defb 0fdh,0f3h,06bh,0d4h,0c4h,000h,000h,01fh,0a5h,0f7h,07bh,0fdh,0efh,07bh,0d4h,0c4h,000h,000h,01fh,0a5h,0f7h,07bh,0fdh,0f3h,06bh,0deh,0fch,000h,056h,01fh,0a5h,0f7h	; e748  ..k.......{..{.......{..k...V...
	defb 0fdh,0eeh,04bh,0d9h,02ah,000h,000h,00fh,0b5h,0bbh,07bh,0fdh,0efh,07bh,0d9h,02ah,000h,000h,00fh,0b5h,0bbh,07bh,0fdh,0eeh,04bh,0deh,0f8h,000h,0a4h,00fh,0b5h,0bbh	; e768  ..K.*.....{..{.*.....{..K.......
	defb 0fdh,0c1h,09bh,0deh,05fh,000h,000h,007h,0bdh,021h,07bh,0fdh,0efh,07bh,0deh,05fh,000h,000h,007h,0bdh,021h,07bh,0fdh,0c1h,09bh,0deh,0f0h,000h,0a8h,007h,0bdh,021h	; e788  ...._....!{..{._....!{.........!
	defb 0fdh,0feh,0dbh,0ddh,0b0h,000h,000h,007h,0b2h,04fh,07bh,0fdh,0c0h,00bh,0ddh,0b0h,000h,000h,007h,0b2h,04fh,07bh,0fdh,0feh,0dbh,0deh,0f0h,001h,068h,007h,0b2h,04fh	; e7a8  .........O{.........O{......h..O
	defb 0fdh,0fdh,03bh,0dah,008h,000h,000h,007h,0a0h,02fh,07bh,0fdh,080h,003h,0dah,008h,000h,000h,007h,0a0h,02fh,07bh,0fdh,0fdh,03bh,0deh,0f0h,001h,050h,007h,0a0h,02fh	; e7c8  ..;....../{........./{..;...P../
	defb 0fdh,0feh,01bh,0dch,044h,000h,000h,007h,0afh,0afh,07bh,0fdh,000h,001h,0dch,044h,000h,000h,007h,0afh,0afh,07bh,0fdh,0feh,01bh,0deh,0f0h,000h,0a0h,007h,0afh,0afh	; e7e8  ....D.....{....D.....{..........
	defb 0ffh,0e8h,08fh,0fdh,0e7h,0ffh,0ffh,0ffh,0cah,01fh,0ffh,0ffh,0ffh,0ffh,0fdh,0e7h,0ffh,0ffh,0ffh,0cah,01fh,0ffh,0ffh,0e8h,08fh,0ffh,0ffh,0fdh,0dfh,0ffh,0cah,01fh	; e808  ................................
	defb 0ffh,0f3h,0efh,0f9h,043h,0ffh,0ffh,0ffh,0cfh,09fh,0ffh,0feh,000h,001h,0f9h,043h,0ffh,0ffh,0ffh,0cfh,09fh,0ffh,0ffh,0f3h,0efh,0ffh,0ffh,0fah,02fh,0ffh,0cfh,09fh	; e828  ....C..........C............/...
	defb 0ffh,0f2h,08fh,0f9h,0f3h,0ffh,0ffh,0ffh,0c2h,09fh,0ffh,0ffh,0ffh,0ffh,0f9h,0f3h,0ffh,0ffh,0ffh,0c2h,09fh,0ffh,0ffh,0f2h,08fh,0ffh,0ffh,0fbh,0efh,0ffh,0c2h,09fh	; e848  ................................
	defb 0f8h,013h,0ech,004h,054h,000h,000h,03ch,04fh,090h,000h,0f8h,000h,000h,008h,054h,000h,000h,03ch,04fh,090h,000h,0f8h,013h,0ech,000h,000h,004h,010h,03ch,04fh,090h	; e868  ....T..<O......T..<O.........<O.
	defb 0f8h,010h,0adh,0f5h,0f4h,0a0h,078h,042h,022h,028h,0f0h,0f9h,0ffh,0ffh,009h,0f4h,0a0h,078h,042h,022h,028h,0f0h,0f8h,010h,0adh,0f0h,000h,007h,0f0h,042h,022h,028h	; e888  ......xB"(.......xB"(........B"(
	defb 0f8h,00bh,0fah,01ah,049h,050h,084h,03ch,010h,055h,008h,0f8h,000h,000h,008h,049h,050h,084h,03ch,010h,055h,008h,0f8h,00bh,0fah,018h,000h,007h,0f4h,03ch,010h,055h	; e8a8  ....IP.<.U.....IP.<.U........<.U
	defb 0f8h,004h,0b5h,0f6h,00ah,0a8h,0fch,000h,00fh,0a8h,0f0h,0f8h,0ffh,0feh,004h,00ah,0a8h,0fch,000h,00fh,0a8h,0f0h,0f8h,004h,0b5h,0f4h,000h,003h,0eah,000h,00fh,0a8h	; e8c8  ................................
	defb 0f8h,003h,0eah,0ebh,0f5h,050h,078h,000h,005h,054h,000h,0f8h,000h,000h,003h,0f5h,050h,078h,000h,005h,054h,000h,0f8h,003h,0eah,0e8h,000h,000h,054h,000h,005h,054h	; e8e8  .....Px..T......Px..T.......T..T
	defb 0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e908  ................................

; ----------------------------------------------------------------------
; DATOS p_abajo_izq: Lo de debajo a la izquierda, 16 lineas de 6 bytes
;   0xe928..0xe988  (96 bytes)
DATA_p_abajo_izq:
	defb 000h,000h,000h,000h,000h,000h	; e928
	defb 000h,000h,000h,000h,000h,000h	; e92e
	defb 0e8h,0eeh,0eeh,0feh,028h,02eh	; e934
	defb 0ach,0aah,0aah,0bah,06ch,06eh	; e93a
	defb 0eah,0eeh,0eeh,0feh,0aah,0aah	; e940
	defb 0e6h,0c6h,0eeh,0d6h,0c6h,0ceh	; e946
	defb 046h,0c6h,064h,010h,0c6h,0c0h	; e94c
	defb 04eh,0c6h,074h,010h,0c6h,0fch	; e952
	defb 054h,044h,05ch,010h,0c6h,07ah	; e958
	defb 058h,082h,04ch,010h,0c6h,006h	; e95e
	defb 0e0h,0c6h,0eeh,038h,0c6h,0e6h	; e964
	defb 0e0h,0aah,0eeh,038h,0aah,0a6h	; e96a
	defb 0a0h,06ch,0aah,028h,06ch,0ech	; e970
	defb 0e0h,028h,0eeh,038h,028h,0e8h	; e976
	defb 000h,000h,000h,000h,000h,000h	; e97c
	defb 000h,000h,000h,000h,000h,000h	; e982

; ----------------------------------------------------------------------
; DATOS p_sin_uso: Siete lineas de 6 bytes que no se copian
;   0xe988..0xe9b2  (42 bytes)
DATA_p_sin_uso:
	defb 000h,000h,000h,000h,000h,000h	; e988
	defb 000h,000h,000h,000h,000h,000h	; e98e
	defb 000h,000h,000h,000h,000h,000h	; e994
	defb 000h,000h,000h,000h,000h,000h	; e99a
	defb 000h,000h,000h,000h,000h,000h	; e9a0
	defb 000h,000h,000h,000h,000h,000h	; e9a6
	defb 000h,000h,000h,000h,000h,000h	; e9ac

; ----------------------------------------------------------------------
; DATOS p_abajo_der: Lo de debajo a la derecha, 16 lineas de 6 bytes (la
;   rutina pide 22, y las casillas son de 8)
;   0xe9b2..0xea12  (96 bytes)
DATA_p_abajo_der:
	defb 000h,000h,000h,000h,000h,000h	; e9b2
	defb 000h,000h,000h,000h,000h,000h	; e9b8
	defb 000h,000h,000h,000h,000h,000h	; e9be
	defb 0eeh,038h,0e8h,028h,02eh,000h	; e9c4
	defb 0aah,028h,0ach,06ch,06eh,000h	; e9ca
	defb 0eeh,038h,0eah,0aah,0aah,000h	; e9d0
	defb 0c6h,038h,0e6h,0c6h,0ceh,000h	; e9d6
	defb 0c6h,010h,066h,082h,0c0h,000h	; e9dc
	defb 044h,010h,066h,044h,0fch,000h	; e9e2
	defb 082h,010h,066h,0feh,07ah,000h	; e9e8
	defb 0c6h,010h,066h,0feh,006h,000h	; e9ee
	defb 06ch,038h,0e6h,0c6h,0e6h,000h	; e9f4
	defb 06ch,038h,0eah,0eeh,0a6h,000h	; e9fa
	defb 038h,028h,0ach,0aah,0ech,000h	; ea00
	defb 010h,038h,0e8h,0eeh,0e8h,000h	; ea06
	defb 000h,000h,000h,000h,000h,000h	; ea0c

; ----------------------------------------------------------------------
; DATOS p_resto: Lo que falta de esas 22 lineas, y ceros
;   0xea12..0xea90  (126 bytes)
DATA_p_resto:
	defb 012h,040h,000h,000h,000h,000h	; ea12
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ea18
	defb 0ffh,0ffh,000h,000h,000h,000h	; ea1e
	defb 000h,000h,000h,000h,000h,000h	; ea24
	defb 000h,000h,000h,000h,000h,000h	; ea2a
	defb 000h,000h,000h,000h,000h,000h	; ea30
	defb 000h,000h,000h,000h,000h,000h	; ea36
	defb 000h,000h,000h,000h,000h,000h	; ea3c
	defb 000h,000h,000h,000h,000h,000h	; ea42
	defb 000h,000h,000h,000h,000h,000h	; ea48
	defb 000h,000h,000h,000h,000h,000h	; ea4e
	defb 000h,000h,000h,000h,000h,000h	; ea54
	defb 000h,000h,000h,000h,000h,000h	; ea5a
	defb 000h,000h,000h,000h,000h,000h	; ea60
	defb 000h,000h,000h,000h,000h,000h	; ea66
	defb 000h,000h,000h,000h,000h,000h	; ea6c
	defb 000h,000h,000h,000h,000h,000h	; ea72
	defb 000h,000h,000h,000h,000h,000h	; ea78
	defb 000h,000h,000h,000h,000h,000h	; ea7e
	defb 000h,000h,000h,000h,000h,000h	; ea84
	defb 000h,000h,000h,000h,000h,000h	; ea8a

; ----------------------------------------------------------------------
; DATOS zona_montar: Donde se monta la puerta medio abierta con quien asoma:
;   88 lineas de 7 bytes. En la cinta trae la ultima que se monto
;   0xea90..0xecf8  (616 bytes)
DATA_zona_montar:
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh	; ea90
	defb 000h,000h,002h,000h,084h,07fh,0ffh	; ea97
	defb 000h,000h,00fh,080h,084h,003h,0ffh	; ea9e
	defb 000h,000h,01fh,0c0h,084h,000h,07fh	; eaa5
	defb 000h,001h,090h,046h,084h,000h,00fh	; eaac
	defb 000h,003h,0ffh,0ffh,084h,008h,001h	; eab3
	defb 000h,00fh,0ffh,0ffh,084h,00eh,000h	; eaba
	defb 000h,00fh,0ffh,0ffh,084h,015h,080h	; eac1
	defb 000h,00fh,0ffh,0ffh,084h,00ah,060h	; eac8
	defb 000h,01fh,0c7h,03fh,084h,015h,010h	; eacf
	defb 000h,01fh,0d0h,0bfh,084h,00ah,050h	; ead6
	defb 000h,01fh,0c9h,03fh,084h,015h,030h	; eadd
	defb 000h,00fh,0d6h,0bfh,084h,00ah,010h	; eae4
	defb 000h,003h,0c6h,03eh,084h,015h,010h	; eaeb
	defb 000h,000h,040h,038h,084h,00ah,010h	; eaf2
	defb 000h,000h,07fh,0f0h,084h,015h,010h	; eaf9
	defb 000h,000h,0f9h,0f8h,084h,00ah,011h	; eb00
	defb 000h,000h,040h,020h,084h,015h,011h	; eb07
	defb 000h,007h,0cfh,038h,084h,00ah,011h	; eb0e
	defb 000h,01ch,040h,03fh,084h,015h,011h	; eb15
	defb 000h,03bh,0e0h,051h,084h,00ah,011h	; eb1c
	defb 000h,0f7h,0f0h,09eh,084h,015h,011h	; eb23
	defb 001h,0f7h,0d5h,09eh,084h,00ah,011h	; eb2a
	defb 007h,0f3h,0ebh,01dh,084h,015h,0f1h	; eb31
	defb 00fh,0fbh,0d6h,01bh,084h,00bh,0f1h	; eb38
	defb 01fh,0f7h,0ebh,01bh,084h,017h,0f1h	; eb3f
	defb 01fh,0cfh,0d6h,01fh,084h,000h,000h	; eb46
	defb 03fh,08fh,0eah,01fh,084h,000h,000h	; eb4d
	defb 03fh,00fh,0d6h,01fh,084h,000h,000h	; eb54
	defb 03fh,00fh,0ebh,01fh,084h,00bh,0f0h	; eb5b
	defb 03fh,00fh,0d4h,01fh,084h,014h,010h	; eb62
	defb 03fh,00fh,0ebh,01fh,084h,00ah,010h	; eb69
	defb 03eh,00fh,0d4h,01fh,084h,015h,070h	; eb70
	defb 03eh,00fh,0eah,01fh,084h,00ah,010h	; eb77
	defb 03eh,00fh,0d5h,01fh,084h,015h,010h	; eb7e
	defb 03eh,00fh,0eah,01fh,084h,00ah,010h	; eb85
	defb 03eh,00fh,0d6h,01fh,084h,015h,010h	; eb8c
	defb 03eh,00fh,0eah,01fh,084h,00ah,010h	; eb93
	defb 018h,00fh,0d6h,01bh,084h,015h,010h	; eb9a
	defb 03eh,00fh,0eah,01bh,084h,00ah,010h	; eba1
	defb 039h,08fh,0d4h,01fh,085h,0d5h,010h	; eba8
	defb 074h,011h,07fh,0b9h,085h,04ah,010h	; ebaf
	defb 02ah,01fh,0ffh,0feh,085h,0d5h,010h	; ebb6
	defb 029h,01fh,0ffh,0ffh,085h,02ah,010h	; ebbd
	defb 024h,01fh,0ffh,0ffh,085h,035h,010h	; ebc4
	defb 020h,007h,0fdh,0ffh,085h,02ah,0f0h	; ebcb
	defb 000h,00fh,0fdh,0feh,085h,035h,0f0h	; ebd2
	defb 000h,00fh,0fdh,0feh,085h,02bh,0f0h	; ebd9
	defb 000h,007h,0fbh,0feh,085h,057h,0f0h	; ebe0
	defb 000h,007h,0eeh,0feh,085h,0cfh,080h	; ebe7
	defb 000h,007h,0f0h,07eh,085h,040h,000h	; ebee
	defb 000h,007h,0f0h,07eh,085h,040h,000h	; ebf5
	defb 000h,007h,0e0h,03eh,085h,040h,000h	; ebfc
	defb 000h,007h,0e0h,03eh,085h,040h,000h	; ec03
	defb 000h,007h,0e0h,03eh,085h,040h,000h	; ec0a
	defb 000h,007h,0e0h,01fh,085h,040h,000h	; ec11
	defb 000h,00fh,0c0h,01fh,085h,080h,000h	; ec18
	defb 000h,00fh,0c0h,01fh,084h,000h,000h	; ec1f
	defb 000h,00fh,0c0h,01fh,084h,000h,000h	; ec26
	defb 000h,00fh,0c0h,00fh,084h,001h,0e0h	; ec2d
	defb 000h,00fh,0c0h,00fh,084h,05eh,010h	; ec34
	defb 000h,00fh,0c0h,00fh,084h,020h,010h	; ec3b
	defb 000h,00fh,080h,00fh,084h,050h,008h	; ec42
	defb 000h,007h,080h,00fh,084h,028h,01ch	; ec49
	defb 000h,01fh,0c0h,01fh,084h,054h,065h	; ec50
	defb 000h,01eh,040h,01dh,084h,02ah,085h	; ec57
	defb 000h,00fh,040h,01dh,084h,055h,005h	; ec5e
	defb 000h,00fh,040h,01dh,084h,02ah,005h	; ec65
	defb 000h,00fh,040h,01dh,084h,055h,005h	; ec6c
	defb 000h,00fh,040h,01dh,084h,02ah,005h	; ec73
	defb 000h,00fh,040h,01dh,084h,055h,005h	; ec7a
	defb 000h,00fh,040h,01dh,084h,02ah,005h	; ec81
	defb 000h,00fh,040h,01dh,084h,055h,005h	; ec88
	defb 000h,00fh,040h,01dh,084h,02ah,005h	; ec8f
	defb 000h,00fh,04ah,09dh,084h,055h,004h	; ec96
	defb 000h,00fh,075h,05dh,084h,02ah,004h	; ec9d
	defb 000h,00fh,06ah,0bdh,084h,055h,004h	; eca4
	defb 000h,07fh,075h,07dh,084h,02ah,004h	; ecab
	defb 001h,0ffh,06ah,0bch,084h,055h,01ch	; ecb2
	defb 003h,0ffh,0d5h,05eh,084h,02ah,0fch	; ecb9
	defb 007h,0fah,0aah,0a9h,084h,057h,0e0h	; ecc0
	defb 007h,0d5h,055h,055h,084h,02fh,000h	; ecc7
	defb 00ah,0aah,0aah,0aah,084h,078h,000h	; ecce
	defb 015h,055h,055h,055h,084h,000h,00fh	; ecd5
	defb 000h,02ah,0aah,0aah,084h,000h,07fh	; ecdc
	defb 000h,005h,055h,050h,084h,003h,0ffh	; ece3
	defb 000h,000h,000h,000h,084h,03fh,0ffh	; ecea
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh	; ecf1

; ----------------------------------------------------------------------
; DATOS hueco_13: Ceros
;   0xecf8..0xed00  (8 bytes)
DATA_hueco_13:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ecf8  ........

; ----------------------------------------------------------------------
; DATOS colores_zx: Los colores de la pantalla de juego en el Spectrum: 24
;   filas de 32. Se copian a 0x5800 y en el MSX no se ven
;   0xed00..0xf000  (768 bytes)
DATA_colores_zx:
	defb 000h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,000h,018h,003h,003h,018h,000h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,000h	; ed00  .888888888888......888888888888.
	defb 000h,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,000h,018h,030h,030h,018h,000h,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,000h	; ed20  ...............00...............
	defb 000h,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,000h,018h,030h,030h,018h,000h,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,000h	; ed40  ...............00...............
	defb 004h,018h,018h,018h,018h,018h,018h,018h,018h,018h,004h,004h,018h,018h,018h,018h,018h,018h,018h,018h,018h,004h,004h,018h,018h,018h,018h,018h,018h,018h,018h,018h	; ed60  ................................
	defb 004h,018h,030h,030h,030h,030h,030h,030h,030h,018h,004h,004h,018h,030h,030h,030h,030h,030h,030h,030h,018h,004h,004h,018h,030h,030h,030h,030h,030h,030h,030h,018h	; ed80  ..0000000....0000000....0000000.
	defb 004h,018h,030h,030h,030h,030h,030h,030h,030h,018h,004h,004h,018h,030h,030h,030h,030h,030h,030h,030h,018h,004h,004h,018h,030h,030h,030h,030h,030h,030h,030h,018h	; eda0  ..0000000....0000000....0000000.
	defb 004h,018h,030h,030h,030h,030h,030h,030h,030h,018h,004h,004h,018h,030h,030h,030h,030h,030h,030h,030h,018h,004h,004h,018h,030h,030h,030h,030h,030h,030h,030h,018h	; edc0  ..0000000....0000000....0000000.
	defb 004h,018h,030h,030h,030h,030h,030h,030h,030h,018h,004h,004h,018h,030h,030h,030h,030h,030h,030h,030h,018h,004h,004h,018h,030h,030h,030h,030h,030h,030h,030h,018h	; ede0  ..0000000....0000000....0000000.
	defb 004h,018h,030h,030h,030h,030h,030h,030h,030h,018h,004h,004h,018h,030h,030h,030h,030h,030h,030h,030h,018h,004h,004h,018h,030h,030h,030h,030h,030h,030h,030h,018h	; ee00  ..0000000....0000000....0000000.
	defb 004h,018h,030h,030h,030h,030h,030h,030h,030h,018h,004h,004h,018h,030h,030h,030h,030h,030h,030h,030h,018h,004h,004h,018h,030h,030h,030h,030h,030h,030h,030h,018h	; ee20  ..0000000....0000000....0000000.
	defb 004h,018h,030h,030h,030h,030h,030h,030h,030h,018h,004h,004h,018h,030h,030h,030h,030h,030h,030h,030h,018h,004h,004h,018h,030h,030h,030h,030h,030h,030h,030h,018h	; ee40  ..0000000....0000000....0000000.
	defb 010h,018h,030h,030h,030h,030h,030h,030h,030h,018h,010h,010h,018h,030h,030h,030h,030h,030h,030h,030h,018h,010h,010h,018h,030h,030h,030h,030h,030h,030h,030h,018h	; ee60  ..0000000....0000000....0000000.
	defb 010h,018h,030h,030h,030h,030h,030h,030h,030h,018h,010h,010h,018h,030h,030h,030h,030h,030h,030h,030h,018h,010h,010h,018h,030h,030h,030h,030h,030h,030h,030h,018h	; ee80  ..0000000....0000000....0000000.
	defb 010h,018h,030h,030h,030h,030h,030h,030h,030h,018h,010h,010h,018h,030h,030h,030h,030h,030h,030h,030h,018h,010h,010h,018h,030h,030h,030h,030h,030h,030h,030h,018h	; eea0  ..0000000....0000000....0000000.
	defb 010h,018h,030h,030h,030h,030h,030h,030h,030h,018h,010h,010h,018h,030h,030h,030h,030h,030h,030h,030h,018h,010h,010h,018h,030h,030h,030h,030h,030h,030h,030h,018h	; eec0  ..0000000....0000000....0000000.
	defb 010h,038h,038h,038h,038h,038h,038h,038h,038h,038h,010h,010h,038h,038h,038h,038h,038h,038h,038h,038h,038h,010h,010h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; eee0  .888888888..888888888..888888888
	defb 006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; ef00  ................................
	defb 006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; ef20  ................................
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h	; ef40  00000000000000000000000000000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h	; ef60  00000000000000000000000000000000
	defb 028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h	; ef80  ((((((((((((((((((((((((((((((((
	defb 003h,003h,003h,003h,003h,003h,005h,005h,005h,005h,005h,005h,005h,005h,005h,003h,003h,003h,003h,003h,003h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; efa0  ................................
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h	; efc0  ................................
	defb 005h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,003h,003h,003h,003h,003h,003h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; efe0  ................................

; ----------------------------------------------------------------------
; DATOS bang: Seis dibujos del BANG, de 32 lineas de 8 bytes
;   0xf000..0xf600  (1536 bytes)
DATA_bang:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f000  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f008  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f010  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f018  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f020  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f028  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f030  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f038  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f040  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f048  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f050  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f058  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f060  ........
	defb 000h,000h,000h,062h,052h,000h,000h,000h	; f068  ...bR...
	defb 000h,000h,000h,055h,055h,000h,000h,000h	; f070  ...UU...
	defb 000h,000h,000h,022h,024h,000h,000h,000h	; f078  ..."$...
	defb 000h,000h,000h,055h,055h,000h,000h,000h	; f080  ...UU...
	defb 000h,000h,000h,065h,052h,000h,000h,000h	; f088  ...eR...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f090  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f098  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f0a0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f0a8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f0b0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f0b8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f0c0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f0c8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f0d0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f0d8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f0e0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f0e8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f0f0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f0f8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f100  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f108  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f110  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f118  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f120  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f128  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f130  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f138  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f140  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f148  ........
	defb 000h,000h,0e8h,028h,0eeh,028h,000h,000h	; f150  ...(.(..
	defb 000h,000h,0ach,06ch,0aah,06ch,000h,000h	; f158  ...l.l..
	defb 000h,000h,0eah,0aah,0eeh,0aah,000h,000h	; f160  ........
	defb 000h,000h,0e6h,0c6h,0eeh,0e6h,000h,000h	; f168  ........
	defb 000h,000h,062h,082h,064h,0e2h,000h,000h	; f170  ..b.d...
	defb 000h,000h,06ch,044h,074h,0e0h,000h,000h	; f178  ..lDt...
	defb 000h,000h,06ch,0feh,05ch,0eeh,000h,000h	; f180  ..l.\...
	defb 000h,000h,062h,0feh,04ch,0e6h,000h,000h	; f188  ..b.L...
	defb 000h,000h,0e6h,0c6h,0eeh,0e6h,000h,000h	; f190  ........
	defb 000h,000h,0eah,0eeh,0eeh,0aah,000h,000h	; f198  ........
	defb 000h,000h,0ach,0aah,0aah,06ch,000h,000h	; f1a0  .....l..
	defb 000h,000h,0e8h,0eeh,0eeh,028h,000h,000h	; f1a8  .....(..
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f1b0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f1b8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f1c0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f1c8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f1d0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f1d8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f1e0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f1e8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f1f0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f1f8  ........
	defb 0fch,0c0h,00ch,0c0h,0fch,0fch,00ch,0c0h	; f200  ........
	defb 0fch,0e0h,01ch,0e0h,0fch,0fch,01ch,0e0h	; f208  ........
	defb 0dch,0f0h,03ch,0f0h,0dch,0ech,03ch,0f0h	; f210  ..<...<.
	defb 0ech,0f8h,07ch,0f8h,0ech,0dch,07ch,0f8h	; f218  ..|...|.
	defb 0fch,0dch,0ech,0ech,0fch,0fch,0ech,0ech	; f220  ........
	defb 0fch,0ech,0dch,0dch,0fch,0fch,0dch,0dch	; f228  ........
	defb 0fch,07ch,0f8h,07ch,0fch,0fch,0fch,07ch	; f230  .|.|...|
	defb 0fch,03ch,0f0h,03ch,0fch,0fch,0fch,03ch	; f238  .<.<...<
	defb 03ch,01ch,0e0h,01ch,03ch,030h,0fch,01ch	; f240  <...<0..
	defb 03ch,00ch,0e0h,01ch,03eh,030h,0fch,00ch	; f248  <...>0..
	defb 03ch,0f8h,070h,038h,03fh,030h,0fch,000h	; f250  <.p8?0..
	defb 03ch,0f0h,030h,030h,03fh,0b0h,0fch,000h	; f258  <.00?...
	defb 03ch,0f0h,0ffh,0fch,037h,0f0h,0fch,0fch	; f260  <...7...
	defb 03ch,0f8h,0ffh,0fch,033h,0f0h,0fch,0fch	; f268  <...3...
	defb 03ch,00ch,0ffh,0fch,031h,0f0h,0fch,07ch	; f270  <...1..|
	defb 03ch,01ch,0ffh,0fch,030h,0f0h,0fch,03ch	; f278  <...0..<
	defb 0fch,03ch,0f8h,07ch,0fch,0fch,0fch,03ch	; f280  .<.|...<
	defb 0fch,07ch,0f0h,03ch,0fch,0fch,0fch,07ch	; f288  .|.<...|
	defb 0fch,0ech,0fch,0fch,0fch,0fch,0dch,0ech	; f290  ........
	defb 0fch,0dch,0fch,0fch,0fch,0fch,0ech,0dch	; f298  ........
	defb 0dch,0f8h,0ech,0dch,0dch,0ech,07ch,0f8h	; f2a0  ......|.
	defb 0ech,0f0h,0dch,0ech,0ech,0dch,03ch,0f0h	; f2a8  ......<.
	defb 0fch,0e0h,0fch,0fch,0fch,0fch,01ch,0e0h	; f2b0  ........
	defb 0fch,0c0h,0fch,0fch,0fch,0fch,00ch,0c0h	; f2b8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f2c0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f2c8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f2d0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f2d8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f2e0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f2e8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f2f0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f2f8  ........
	defb 040h,040h,004h,0c0h,050h,068h,008h,080h	; f300  @@..Ph..
	defb 058h,060h,004h,0e0h,058h,068h,008h,0c0h	; f308  X`..Xh..
	defb 058h,060h,02ch,0e0h,058h,0e8h,028h,040h	; f310  X`,.X.(@
	defb 068h,070h,06ch,070h,0c8h,0dch,07ch,058h	; f318  hplp..|X
	defb 0fch,0d8h,0ech,068h,0ech,0fch,06ch,04ch	; f320  ...h..lL
	defb 0fch,0c8h,0cch,04ch,0ech,0fch,04ch,0dch	; f328  ...L..L.
	defb 0fch,068h,0ech,058h,0fch,078h,05ch,0f8h	; f330  .h.X.x\.
	defb 0f8h,07ch,0fch,078h,0fch,078h,0d8h,0f8h	; f338  .|.x.x..
	defb 038h,05ch,0e8h,058h,0bch,038h,0f8h,09ch	; f340  8\.X.8..
	defb 03ch,00ch,0e0h,018h,0bch,038h,078h,09ch	; f348  <....8x.
	defb 03ch,05ch,070h,03ch,0bch,030h,078h,010h	; f350  <\p<.0x.
	defb 034h,074h,030h,03ch,01eh,0b0h,078h,000h	; f358  4t0<..x.
	defb 034h,0f0h,07ch,0f8h,017h,0f0h,030h,0a4h	; f360  4.|...0.
	defb 034h,0f8h,07eh,0f8h,033h,0f0h,078h,0ech	; f368  4.~.3.x.
	defb 03ch,00ch,07eh,0fch,033h,0f0h,078h,0e8h	; f370  <.~.3.x.
	defb 03ch,01ch,0ffh,0fch,032h,0f0h,0f8h,0b8h	; f378  <...2...
	defb 07ch,038h,0fbh,078h,0f8h,0f8h,0f8h,038h	; f380  |8.x...8
	defb 07ch,078h,0f1h,038h,0f8h,078h,0f8h,078h	; f388  |x.8.x.x
	defb 07ch,07ch,079h,078h,0fch,078h,05ch,0ech	; f390  ||yx.x\.
	defb 0fch,04ch,07ch,07ch,07ch,0fch,06ch,0dch	; f398  .L|||.l.
	defb 0dch,068h,068h,0dch,058h,0ech,06ch,0fch	; f3a0  .hh.X.l.
	defb 0ech,0f8h,0d8h,06ch,0c8h,05ch,038h,0f8h	; f3a8  ...l.\8.
	defb 07ch,0e8h,0fch,0f8h,0d8h,078h,03ch,0f8h	; f3b0  |....x<.
	defb 07ch,0e8h,0fch,078h,0f8h,078h,01ch,0c8h	; f3b8  |..x.x..
	defb 018h,040h,048h,028h,018h,030h,018h,008h	; f3c0  .@H(.0..
	defb 008h,040h,060h,020h,000h,010h,008h,000h	; f3c8  .@` ....
	defb 000h,000h,020h,000h,000h,000h,008h,000h	; f3d0  .. .....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f3d8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f3e0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f3e8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f3f0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f3f8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f400  ........
	defb 018h,020h,000h,0c0h,000h,040h,000h,000h	; f408  . ...@..
	defb 000h,020h,000h,0e0h,010h,060h,008h,000h	; f410  . ...`..
	defb 028h,070h,004h,020h,040h,054h,008h,040h	; f418  (p. @T.@
	defb 028h,050h,044h,028h,024h,0f0h,040h,040h	; f420  (PD($.@@
	defb 068h,048h,048h,00ch,064h,074h,004h,084h	; f428  hHH.dt..
	defb 07ch,0e8h,04ch,058h,068h,038h,014h,0c8h	; f430  |.LXh8..
	defb 038h,0f8h,07ch,078h,048h,070h,010h,068h	; f438  8.|xHp.h
	defb 038h,058h,068h,058h,018h,038h,0b0h,008h	; f440  8XhX.8..
	defb 018h,008h,060h,010h,01ch,010h,030h,084h	; f448  ..`...0.
	defb 038h,05ch,060h,030h,03ch,010h,038h,084h	; f450  8\`0<.8.
	defb 014h,074h,020h,020h,09ch,010h,078h,080h	; f458  .t  ..x.
	defb 014h,070h,030h,074h,095h,008h,030h,004h	; f460  .p0t..0.
	defb 014h,0b8h,034h,030h,035h,098h,020h,00ch	; f468  ..405. .
	defb 01ch,08ch,036h,078h,033h,090h,028h,088h	; f470  ..6x3.(.
	defb 03ch,09ch,035h,0f4h,012h,0d0h,028h,088h	; f478  <.5...(.
	defb 018h,008h,039h,060h,010h,0d8h,0b0h,0b8h	; f480  ..9`....
	defb 030h,048h,030h,028h,030h,078h,030h,038h	; f488  0H0(0x08
	defb 038h,06ch,0f9h,070h,078h,030h,050h,068h	; f490  8l.px0Ph
	defb 038h,04ch,0bdh,078h,070h,038h,068h,048h	; f498  8L.xp8hH
	defb 05ch,000h,068h,0d8h,058h,068h,0e8h,048h	; f4a0  \.h.Xh.H
	defb 02ch,0c8h,058h,068h,048h,048h,0b0h,0dch	; f4a8  ,.XhHH..
	defb 038h,000h,070h,030h,050h,050h,0a8h,05ch	; f4b0  8.p0PP.\
	defb 07ch,040h,0f4h,068h,0f8h,070h,00ch,0c8h	; f4b8  |@.h.p..
	defb 03ch,008h,048h,068h,098h,020h,000h,0a8h	; f4c0  <.Hh. ..
	defb 024h,008h,008h,008h,080h,020h,008h,0a8h	; f4c8  $.... ..
	defb 008h,040h,020h,020h,010h,010h,008h,008h	; f4d0  .@  ....
	defb 008h,040h,020h,020h,010h,010h,008h,000h	; f4d8  .@  ....
	defb 000h,000h,020h,000h,000h,010h,000h,000h	; f4e0  .. .....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f4e8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f4f0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f4f8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f500  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f508  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f510  ........
	defb 000h,040h,000h,080h,000h,000h,000h,000h	; f518  .@......
	defb 000h,040h,000h,0a0h,000h,080h,048h,000h	; f520  .@....H.
	defb 020h,000h,004h,020h,004h,024h,000h,040h	; f528   .. .$.@
	defb 024h,000h,000h,040h,040h,004h,004h,080h	; f530  $..@@...
	defb 000h,020h,014h,068h,040h,040h,004h,008h	; f538  . .h@@..
	defb 010h,060h,044h,048h,040h,028h,080h,028h	; f540  .`DH@(.(
	defb 000h,020h,048h,000h,000h,010h,010h,000h	; f548  . H.....
	defb 008h,000h,008h,020h,028h,000h,000h,004h	; f550  ... (...
	defb 010h,044h,028h,020h,088h,010h,048h,080h	; f558  .D( ..H.
	defb 000h,044h,020h,044h,080h,000h,028h,080h	; f560  .D D..(.
	defb 004h,000h,004h,020h,024h,010h,000h,004h	; f568  ... $...
	defb 004h,000h,006h,008h,035h,010h,000h,084h	; f570  ....5...
	defb 020h,094h,015h,0a4h,001h,000h,008h,080h	; f578   .......
	defb 008h,084h,019h,020h,000h,008h,080h,080h	; f580  ... ....
	defb 028h,004h,000h,008h,000h,048h,020h,018h	; f588  (....H .
	defb 028h,008h,0a1h,000h,002h,048h,010h,008h	; f590  (....H..
	defb 000h,048h,0a9h,020h,002h,000h,000h,000h	; f598  .H. ....
	defb 004h,000h,028h,080h,040h,020h,040h,040h	; f5a0  ..(.@ @@
	defb 004h,04ch,008h,008h,048h,000h,010h,0c0h	; f5a8  .L..H...
	defb 000h,044h,020h,018h,000h,040h,080h,018h	; f5b0  .D ..@..
	defb 014h,004h,0a0h,040h,000h,050h,080h,088h	; f5b8  ...@.P..
	defb 050h,040h,000h,040h,090h,010h,028h,000h	; f5c0  P@.@..(.
	defb 000h,000h,008h,000h,088h,020h,020h,0a0h	; f5c8  .....  .
	defb 000h,000h,000h,000h,080h,020h,000h,020h	; f5d0  ..... . 
	defb 008h,048h,020h,020h,010h,000h,008h,008h	; f5d8  .H  ....
	defb 008h,048h,020h,028h,000h,010h,008h,008h	; f5e0  .H (....
	defb 000h,000h,020h,008h,000h,010h,000h,000h	; f5e8  .. .....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f5f0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f5f8  ........

; ----------------------------------------------------------------------
; DATOS dibujo_estrella: La estrella de sheriff: 80 lineas de 8 bytes
;   0xf600..0xf880  (640 bytes)
DATA_dibujo_estrella:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f600  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f608  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f610  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f618  ........
	defb 000h,000h,000h,003h,0c0h,000h,000h,000h	; f620  ........
	defb 000h,000h,000h,007h,0e0h,000h,000h,000h	; f628  ........
	defb 000h,000h,000h,007h,0e0h,000h,000h,000h	; f630  ........
	defb 000h,000h,000h,005h,0a0h,000h,000h,000h	; f638  ........
	defb 000h,000h,000h,002h,040h,000h,000h,000h	; f640  ....@...
	defb 000h,000h,000h,003h,0c0h,000h,000h,000h	; f648  ........
	defb 000h,000h,000h,007h,0e0h,000h,000h,000h	; f650  ........
	defb 000h,000h,000h,007h,0e0h,000h,000h,000h	; f658  ........
	defb 000h,000h,000h,00fh,0f0h,000h,000h,000h	; f660  ........
	defb 000h,000h,000h,00fh,0f0h,000h,000h,000h	; f668  ........
	defb 000h,000h,000h,01fh,0f8h,000h,000h,000h	; f670  ........
	defb 000h,000h,000h,00fh,0f8h,000h,000h,000h	; f678  ........
	defb 000h,000h,000h,015h,0f0h,000h,000h,000h	; f680  ........
	defb 000h,000h,000h,02ah,0e8h,000h,000h,000h	; f688  ...*....
	defb 000h,000h,000h,015h,054h,000h,000h,000h	; f690  ....T...
	defb 000h,000h,000h,020h,004h,000h,000h,000h	; f698  ... ....
	defb 01ch,000h,000h,01fh,0f8h,000h,000h,038h	; f6a0  .......8
	defb 03eh,000h,000h,07fh,0feh,000h,000h,07ch	; f6a8  >......|
	defb 03eh,000h,001h,0ffh,0ffh,080h,000h,07ch	; f6b0  >......|
	defb 02ah,0f8h,007h,0ffh,0ffh,0e0h,01fh,054h	; f6b8  *......T
	defb 015h,0ffh,0efh,0ffh,0ffh,0f7h,0ffh,0a8h	; f6c0  ........
	defb 003h,07fh,0dfh,0ffh,0ffh,0fbh,0feh,0c0h	; f6c8  ........
	defb 000h,0ffh,0bfh,0ffh,0ffh,0fdh,0ffh,000h	; f6d0  ........
	defb 000h,07fh,07fh,0ffh,0ffh,0feh,0feh,000h	; f6d8  ........
	defb 000h,0beh,0ffh,0ffh,0ffh,0ffh,07dh,000h	; f6e0  ......}.
	defb 000h,056h,0ffh,0ffh,0ffh,0ffh,06ah,000h	; f6e8  .V....j.
	defb 000h,029h,0ffh,0ffh,0ffh,0ffh,094h,000h	; f6f0  .)......
	defb 000h,015h,0ffh,0ffh,0ffh,0ffh,0a8h,000h	; f6f8  ........
	defb 000h,00bh,0ffh,0ffh,0ffh,0ffh,0d0h,000h	; f700  ........
	defb 000h,00bh,0ffh,0ffh,0ffh,0ffh,0d0h,000h	; f708  ........
	defb 000h,007h,0aah,0aah,0aah,0aah,0e0h,000h	; f710  ........
	defb 000h,007h,0ffh,0ffh,0ffh,0ffh,0e0h,000h	; f718  ........
	defb 000h,007h,0e6h,0d1h,08dh,011h,0e0h,000h	; f720  ........
	defb 000h,007h,0dah,0d7h,0b5h,077h,0e0h,000h	; f728  .....w..
	defb 000h,007h,05eh,0d7h,0b5h,076h,0e0h,000h	; f730  ..^..v..
	defb 000h,007h,0eeh,013h,0b5h,033h,0e0h,000h	; f738  .....3..
	defb 000h,007h,076h,0d7h,08dh,076h,0e0h,000h	; f740  ..v..v..
	defb 000h,016h,0fah,0d7h,0adh,077h,068h,000h	; f748  .....wh.
	defb 000h,017h,05ah,0d7h,0b5h,076h,0e8h,000h	; f750  ..Z..v..
	defb 000h,036h,0e6h,0d0h,0b5h,077h,06ch,000h	; f758  .6...wl.
	defb 000h,033h,07fh,0ffh,0ffh,0feh,0ech,000h	; f760  .3......
	defb 000h,07bh,000h,000h,000h,000h,0deh,000h	; f768  .{......
	defb 000h,07bh,0aah,0aah,0aah,0abh,09eh,000h	; f770  .{......
	defb 000h,0fdh,0ffh,055h,055h,0ffh,0bfh,000h	; f778  ...UU...
	defb 001h,0fdh,0ffh,0ffh,0ffh,0ffh,0bfh,080h	; f780  ........
	defb 001h,0feh,0ffh,0ffh,0ffh,0ffh,07fh,080h	; f788  ........
	defb 003h,0feh,0ffh,0ffh,0ffh,0ffh,07fh,0c0h	; f790  ........
	defb 007h,0ffh,07fh,0ffh,0ffh,0feh,0ffh,0e0h	; f798  ........
	defb 007h,0feh,0bfh,0ffh,0ffh,0fdh,07fh,0e0h	; f7a0  ........
	defb 03fh,0d5h,05fh,0ffh,0ffh,0fah,0abh,0fch	; f7a8  ?._.....
	defb 07eh,0aah,00fh,0ffh,0ffh,0f0h,055h,07eh	; f7b0  ~.....U~
	defb 07dh,040h,007h,0ffh,0ffh,0e0h,002h,0beh	; f7b8  }@......
	defb 028h,000h,001h,0ffh,0ffh,0c0h,000h,01eh	; f7c0  (.......
	defb 054h,000h,000h,07fh,0ffh,000h,000h,02ah	; f7c8  T......*
	defb 028h,000h,000h,00fh,0fdh,080h,000h,014h	; f7d0  (.......
	defb 000h,000h,000h,060h,002h,000h,000h,000h	; f7d8  ...`....
	defb 000h,000h,000h,05fh,0fch,000h,000h,000h	; f7e0  ..._....
	defb 000h,000h,000h,02fh,0f8h,000h,000h,000h	; f7e8  .../....
	defb 000h,000h,000h,01fh,0f4h,000h,000h,000h	; f7f0  ........
	defb 000h,000h,000h,00fh,0e8h,000h,000h,000h	; f7f8  ........
	defb 000h,000h,000h,017h,0f0h,000h,000h,000h	; f800  ........
	defb 000h,000h,000h,00fh,0e0h,000h,000h,000h	; f808  ........
	defb 000h,000h,000h,007h,0d0h,000h,000h,000h	; f810  ........
	defb 000h,000h,000h,00bh,0e0h,000h,000h,000h	; f818  ........
	defb 000h,000h,000h,007h,0c0h,000h,000h,000h	; f820  ........
	defb 000h,000h,000h,002h,0a0h,000h,000h,000h	; f828  ........
	defb 000h,000h,000h,001h,040h,000h,000h,000h	; f830  ....@...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f838  ........
	defb 000h,000h,000h,003h,0c0h,000h,000h,000h	; f840  ........
	defb 000h,000h,000h,007h,0e0h,000h,000h,000h	; f848  ........
	defb 000h,000h,000h,003h,0a0h,000h,000h,000h	; f850  ........
	defb 000h,000h,000h,005h,040h,000h,000h,000h	; f858  ....@...
	defb 000h,000h,000h,002h,080h,000h,000h,000h	; f860  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f868  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f870  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f878  ........

; ======================================================================
; CODIGO 0xf880..0xf8bf  (63 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; La bomba: 12 parpadeos. En el Spectrum llenaba de colores las puertas; en el MSX eso cae en la RAM y solo se ve cambiar el borde.
; ----------------------------------------------------------------------
explosion:		; La bomba: parpadea el borde
	ld b,00ch		;f880   ; 12 parpadeos
explosion_1:
	push bc			;f882
	nop			;f883
	nop			;f884
	call parpadeo		;f885   ; un parpadeo
	pop bc			;f888
	djnz explosion_1		;f889
	call 0355bh		;f88b   ; borde_negro - en msx.asm | pone el borde negro
	ld b,040h		;f88e   ; 64 cuadros
explosion_2:
	halt			;f890   ; espera al cuadro siguiente
	djnz explosion_2		;f891   ; la espera
	ret			;f893
parpadeo:		; Un parpadeo: negro cuatro cuadros, blanco tres
	ld a,038h		;f894
	nop			;f896
	nop			;f897
	call llena_colores_zx		;f898   ; llena 480 colores del Spectrum
	call 0355bh		;f89b   ; borde_negro - en msx.asm | pone el borde negro
	ld b,004h		;f89e   ; 4 cuadros
parpadeo_1:
	halt			;f8a0   ; espera al cuadro siguiente
	djnz parpadeo_1		;f8a1   ; la espera
	ld a,007h		;f8a3   ; tinta 7: blanco
	nop			;f8a5
	nop			;f8a6
	call llena_colores_zx		;f8a7   ; llena 480 colores del Spectrum
	call 03562h		;f8aa   ; borde_color - en msx.asm | pone el borde del color A del Spectrum
	nop			;f8ad   ; deja B = 3
parpadeo_2:
	halt			;f8ae   ; espera al cuadro siguiente
	djnz parpadeo_2		;f8af   ; la espera
	ret			;f8b1
llena_colores_zx:		; Llena 480 colores del Spectrum; no se ven
	ld hl,05860h		;f8b2
	ld de,05861h		;f8b5
	ld bc,001dfh		;f8b8
	ld (hl),a			;f8bb
	ldir		;f8bc   ; llena 480 bytes
	ret			;f8be

; ----------------------------------------------------------------------
; DATOS hueco_14: Ceros
;   0xf8bf..0xf900  (65 bytes)
DATA_hueco_14:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f8bf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f8cf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f8df  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f8ef  ................
	defb 000h	; f8ff

; ----------------------------------------------------------------------
; DATOS dolar: El dolar, en tres sitios, de 16 lineas de 2 bytes: entero,
;   saliendo por abajo y entrando por arriba
;   0xf900..0xf960  (96 bytes)
DATA_dolar:
	defb 000h,000h	; f900
	defb 002h,080h	; f902
	defb 00fh,0c0h	; f904
	defb 01fh,0f0h	; f906
	defb 01ah,0b0h	; f908
	defb 01ah,080h	; f90a
	defb 01ah,080h	; f90c
	defb 01fh,0e0h	; f90e
	defb 00fh,0f0h	; f910
	defb 002h,0b0h	; f912
	defb 002h,0b0h	; f914
	defb 01ah,0b0h	; f916
	defb 01fh,0f0h	; f918
	defb 00fh,0e0h	; f91a
	defb 002h,080h	; f91c
	defb 000h,000h	; f91e
	defb 000h,000h	; f920
	defb 000h,000h	; f922
	defb 000h,000h	; f924
	defb 000h,000h	; f926
	defb 000h,000h	; f928
	defb 000h,000h	; f92a
	defb 000h,000h	; f92c
	defb 000h,000h	; f92e
	defb 000h,000h	; f930
	defb 002h,080h	; f932
	defb 00fh,0c0h	; f934
	defb 01fh,0f0h	; f936
	defb 01ah,0b0h	; f938
	defb 01ah,080h	; f93a
	defb 01ah,080h	; f93c
	defb 01fh,0e0h	; f93e
	defb 00fh,0f0h	; f940
	defb 002h,0b0h	; f942
	defb 002h,0b0h	; f944
	defb 01ah,0b0h	; f946
	defb 01fh,0f0h	; f948
	defb 00fh,0e0h	; f94a
	defb 002h,080h	; f94c
	defb 000h,000h	; f94e
	defb 000h,000h	; f950
	defb 000h,000h	; f952
	defb 000h,000h	; f954
	defb 000h,000h	; f956
	defb 000h,000h	; f958
	defb 000h,000h	; f95a
	defb 000h,000h	; f95c
	defb 000h,000h	; f95e

; ======================================================================
; CODIGO 0xf960..0xf9e7  (135 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El dinero: el dolar cae por el hueco de arriba, en el centro,, con cuatro notas de zumbador.
; ----------------------------------------------------------------------
musiquilla:		; El dolar y sus cuatro notas
	ld hl,05b00h		;f960   ; el hueco para borrar letras
	ld de,05b01h		;f963
	ld bc,000feh		;f966   ; 0 lineas y 254 columnas
	ld (hl),000h		;f969   ; el dibujo en blanco
	ldir		;f96b   ; llena 255 bytes
	ld de,0f940h		;f96d   ; entrando por arriba
	nop			;f970
	nop			;f971
	call pinta_dolar		;f972   ; pinta 16 x 16 puntos en el centro del dintel
	ld de,00006h		;f975   ; 7 vueltas
	ld hl,00cf8h		;f978   ; medio periodo: 3.320 cuentas
	call 003b5h		;f97b   ; zumbador - en arranque.asm | hace sonar el altavoz
	ld de,0f900h		;f97e   ; entero
	nop			;f981
	nop			;f982
	call pinta_dolar		;f983   ; pinta 16 x 16 puntos en el centro del dintel
	ld de,00006h		;f986   ; 7 vueltas
	ld hl,0079eh		;f989   ; 1.950
	call 003b5h		;f98c   ; zumbador - en arranque.asm | hace sonar el altavoz
	ld de,0f920h		;f98f   ; saliendo por abajo
	nop			;f992
	nop			;f993
	call pinta_dolar		;f994   ; pinta 16 x 16 puntos en el centro del dintel
	ld de,00006h		;f997   ; 7 vueltas
	ld hl,0029eh		;f99a   ; 670
	call 003b5h		;f99d   ; zumbador - en arranque.asm | hace sonar el altavoz
	ld de,0f900h		;f9a0   ; entero
	nop			;f9a3
	nop			;f9a4
	call pinta_dolar		;f9a5   ; pinta 16 x 16 puntos en el centro del dintel
	ld de,00020h		;f9a8   ; 33 vueltas
	ld hl,00209h		;f9ab   ; 521
	call 003b5h		;f9ae   ; zumbador - en arranque.asm | hace sonar el altavoz
	ld de,0f920h		;f9b1   ; saliendo por abajo
	nop			;f9b4
	nop			;f9b5
	call pinta_dolar		;f9b6   ; pinta 16 x 16 puntos en el centro del dintel
	halt			;f9b9   ; espera al cuadro siguiente
	ld de,05b00h		;f9ba   ; y en blanco
	nop			;f9bd
	nop			;f9be
	call pinta_dolar		;f9bf   ; pinta 16 x 16 puntos en el centro del dintel
	ret			;f9c2
pinta_dolar:		; Pinta 16 x 16 puntos en el centro del dintel
	ld hl,0402fh		;f9c3   ; fila 1, columna 15
	ld bc,01002h		;f9c6   ; 16 lineas y 2 columnas
pinta_dolar_1:
	call 030a5h		;f9c9   ; copia_a_pantalla - en msx.asm | copia un dibujo a la pantalla
	jr espera_1		;f9cc   ; espera un cuadro
zx_copia_3:		; Resto del Spectrum: copiaba a la pantalla; no se usa
	ldir		;f9ce   ; copia 4098 bytes
	ex de,hl			;f9d0
	pop hl			;f9d1
	inc h			;f9d2
	ld a,h			;f9d3
	and 007h		;f9d4
	jr nz,zx_copia_3_1		;f9d6
	ld h,040h		;f9d8
	ld a,l			;f9da
	add a,020h		;f9db
	ld l,a			;f9dd
zx_copia_3_1:
	pop bc			;f9de
	djnz pinta_dolar_1		;f9df
espera_1:		; Espera un cuadro
	ld b,001h		;f9e1   ; 1 cuadros
espera_1_1:
	halt			;f9e3   ; espera al cuadro siguiente
	djnz espera_1_1		;f9e4   ; la espera
	ret			;f9e6

; ----------------------------------------------------------------------
; DATOS hueco_15: "jp 0xEA90" y ceros
;   0xf9e7..0xfa00  (25 bytes)
DATA_hueco_15:
	defb 0c3h,090h,0eah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f9e7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; f9f7  .........

; ======================================================================
; CODIGO 0xfa00..0xfb55  (341 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; La tabla de puntuaciones. IX = los puntos, seis cifras del reves.
; ----------------------------------------------------------------------
puntuaciones:		; Ensenia la tabla, y pide el nombre si la marca entra
	call tabla		;fa00   ; busca el puesto y ensenia diez marcas
	jp espera_letra		;fa03   ; espera una tecla, y pita
tabla:		; Busca el puesto y ensenia diez marcas
	ld de,05b80h		;fa06   ; la tabla de saltos
	ld bc,00040h		;fa09
	ldir		;fa0c   ; copia 64 bytes
	ld a,030h		;fa0e
	ld (0fb94h),a		;fa10   ; guarda el puesto, en letras
	call borra_todo		;fa13   ; borra la pantalla
	ld hl,04040h		;fa16
	ld (0fbf0h),hl		;fa19   ; guarda la linea de la pantalla
	push ix		;fa1c
	call busca_puesto		;fa1e   ; en que puesto queda
	ld (0fb57h),a		;fa21   ; guarda el puesto en la tabla
	pop ix		;fa24
	cp 01fh		;fa26   ; 31: no entra
	ld a,001h		;fa28
	jp z,no_entra		;fa2a   ; la marca no entra
	ld hl,04000h		;fa2d
	ld (0fbf0h),hl		;fa30   ; guarda la linea de la pantalla
	ld a,(0fb57h)		;fa33   ; el puesto en la tabla
	call dir_nombre		;fa36   ; HL = donde esta el nombre del puesto A
	ld de,061efh		;fa39   ; los nombres, un sitio abajo
	push de			;fa3c
	ex de,hl			;fa3d
	and a			;fa3e
	sbc hl,de		;fa3f   ; lo que hay de ahi al final
	push hl			;fa41
	pop bc			;fa42
	pop hl			;fa43
	ld de,061ffh		;fa44
	inc bc			;fa47
	lddr		;fa48   ; un sitio abajo
	ld a,(0fb57h)		;fa4a   ; el puesto en la tabla
	dec a			;fa4d
	call dir_marca		;fa4e   ; HL = donde esta la marca de detras del puesto A
	ld de,062f9h		;fa51
	push de			;fa54
	ex de,hl			;fa55
	and a			;fa56
	sbc hl,de		;fa57
	push hl			;fa59
	pop bc			;fa5a
	pop hl			;fa5b   ; las marcas, un sitio abajo
	ld de,062ffh		;fa5c
	inc bc			;fa5f
	lddr		;fa60   ; un sitio abajo
	ld a,(0fb57h)		;fa62   ; y la nueva en su sitio
	call dir_marca		;fa65   ; HL = donde esta la marca de detras del puesto A
	dec hl			;fa68
	ex de,hl			;fa69
	push ix		;fa6a
	pop hl			;fa6c
	ld b,006h		;fa6d   ; seis cifras
tabla_1:
	ld a,(hl)			;fa6f
	add a,030h		;fa70   ; en letras
	ld (de),a			;fa72
	dec de			;fa73
	inc hl			;fa74
	djnz tabla_1		;fa75
	ld hl,05bc0h		;fa77   ; la ficha del primer duelista, o el nombre que se escribe
	ld de,05bc1h		;fa7a
	ld bc,00011h		;fa7d
	ld (hl),020h		;fa80   ; 16 espacios
	ldir		;fa82   ; llena 18 bytes
	ld (hl),0ffh		;fa84   ; acabado en 0xFF
	call borra_todo		;fa86   ; borra la pantalla
	ld hl,0fb78h		;fa89   ; "ESCRIBE TU NOMBRE FORASTERO"
	ld de,04802h		;fa8c   ; fila 8, columna 2
	ld bc,00703h		;fa8f   ; colores 3
	call 05b80h		;fa92   ; escribe - por la tabla de saltos | escribe un texto
	call escribe_nombre		;fa95   ; deja escribir el nombre
	call borra_todo		;fa98   ; borra la pantalla
	ld a,(0fb57h)		;fa9b   ; el puesto en la tabla
	call dir_nombre		;fa9e   ; HL = donde esta el nombre del puesto A
	ex de,hl			;faa1
	ld hl,05bc0h		;faa2   ; la ficha del primer duelista, o el nombre que se escribe
	ld bc,00010h		;faa5
	ldir		;faa8   ; copia 16 bytes
	sub 005h		;faaa   ; cinco puestos mas arriba
	jr nc,diez_marcas		;faac   ; o desde el primero
	jr desde_la_1		;faae   ; desde el primer puesto
no_entra:		; La marca no entra: "ESTOS SON MUCHO MEJORES QUE TU"
	ld hl,0fbb5h		;fab0   ; "ESTOS SON MUCHO MEJORES QUE TU"
	ld de,04000h		;fab3   ; fila 0, columna 0
	ld bc,00706h		;fab6   ; colores 6
	call 05b80h		;fab9   ; escribe - por la tabla de saltos | y las diez primeras
desde_la_1:		; Desde el primer puesto
	xor a			;fabc
diez_marcas:		; Escribe diez marcas seguidas
	inc a			;fabd
	ld b,00ah		;fabe   ; diez
diez_marcas_1:
	push bc			;fac0
	push af			;fac1
	call monta_linea		;fac2   ; monta la linea del puesto A
	ld de,0fb94h		;fac5   ; el puesto, en letras
	call escribe_linea		;fac8   ; escribe una linea de la tabla dos filas mas abajo
	pop af			;facb
	pop bc			;facc
	inc a			;facd
	cp 01fh		;face
	ret z			;fad0   ; no hay mas de 30
	djnz diez_marcas_1		;fad1
	ret			;fad3
borra_todo:		; Borra la pantalla
	jp 03000h		;fad4   ; borra_pantalla - en msx.asm | borra la pantalla, fondo negro y tinta blanca
zx_borra_3:		; Resto del Spectrum; no se usa
	ld de,04001h		;fad7
	ld bc,01affh		;fada
	ld (hl),000h		;fadd
	ldir		;fadf   ; llena 6912 bytes
	ret			;fae1
monta_linea:		; Monta la linea del puesto A: numero, nombre y marca
	ld c,a			;fae2
	ld hl,0fb94h		;fae3   ; el puesto, en letras
	sub 00ah		;fae6
	jr c,monta_linea_1		;fae8
	ld (hl),031h		;faea   ; un 1 delante
	sub 00ah		;faec
	jr c,monta_linea_1		;faee
	ld (hl),032h		;faf0   ; un 2
	sub 00ah		;faf2
	jr c,monta_linea_1		;faf4
	ld (hl),033h		;faf6   ; un 3
	sub 00ah		;faf8
monta_linea_1:
	add a,00ah		;fafa
	inc hl			;fafc
	add a,030h		;fafd
	ld (hl),a			;faff
	ld a,c			;fb00
	call dir_nombre		;fb01   ; HL = donde esta el nombre del puesto A
	ld de,0fb9ah		;fb04
	ld bc,00010h		;fb07
	ldir		;fb0a   ; copia 16 bytes
	inc de			;fb0c
	inc de			;fb0d
	inc de			;fb0e
	inc de			;fb0f
	call dir_marca		;fb10   ; HL = donde esta la marca de detras del puesto A
	ld bc,00006h		;fb13
	ldir		;fb16   ; copia 6 bytes
	ret			;fb18
dir_nombre:		; HL = donde esta el nombre del puesto A
	dec a			;fb19
	ld l,a			;fb1a
	ld h,000h		;fb1b
	add hl,hl			;fb1d
	add hl,hl			;fb1e
	add hl,hl			;fb1f
	add hl,hl			;fb20
	ld de,06000h		;fb21   ; los nombres de la tabla de puntuaciones, 30 de 16 letras
	add hl,de			;fb24
	ret			;fb25

; ----------------------------------------------------------------------
; Solo valen las letras y el espacio. RETURN acaba; BS borra. Llegado a 16 letras no pone mas.
; ----------------------------------------------------------------------
escribe_nombre:		; Deja escribir el nombre
	ld hl,05bc0h		;fb26   ; donde se guarda
escribe_nombre_1:
	ld (0fb55h),hl		;fb29   ; guarda por donde va el nombre
	call escribe_nombre_medio		;fb2c   ; escribe el nombre a medias en el centro
	call espera_letra		;fb2f   ; espera una tecla, y pita
	ld hl,(0fb55h)		;fb32   ; por donde va el nombre
	cp 00dh		;fb35   ; RETURN
	ret z			;fb37
	cp 00ch		;fb38   ; BS
	jr z,$+30		;fb3a   ; borra la ultima letra
	ld c,a			;fb3c
	ld a,l			;fb3d
	cp 0d1h		;fb3e   ; 16 letras
	jr nc,escribe_nombre_1		;fb40
	ld a,c			;fb42
	cp 020h		;fb43   ; el espacio
	jr z,escribe_nombre_2		;fb45
	cp 061h		;fb47   ; una letra?
	jr c,escribe_nombre_1		;fb49
	cp 07bh		;fb4b
	jr nc,escribe_nombre_1		;fb4d
	sub 020h		;fb4f   ; a mayusculas
escribe_nombre_2:
	ld (hl),a			;fb51
	inc hl			;fb52
	jr escribe_nombre_1		;fb53

; ----------------------------------------------------------------------
; DATOS estado_nombre: Por donde va el nombre, y el puesto
;   0xfb55..0xfb58  (3 bytes)
DATA_estado_nombre:
	defb 000h,000h,01fh	; fb55

; ======================================================================
; CODIGO 0xfb58..0xfb78  (32 bytes)
; ======================================================================


borra_letra:		; Borra la ultima letra
	ld a,l			;fb58
	cp 0c1h		;fb59   ; la primera?
	jr c,$-50		;fb5b
	dec hl			;fb5d
	ld (hl),020h		;fb5e
	jr $-55		;fb60
espera_letra:		; Espera una tecla, y pita
	call 034eeh		;fb62   ; espera_soltar - en msx.asm | espera a que no haya ninguna tecla pulsada
	halt			;fb65   ; espera al cuadro siguiente
	call 0356ah		;fb66   ; lee_tecla - en msx.asm | lee una tecla para escribir el nombre
	and a			;fb69
	jr z,espera_letra		;fb6a   ; ninguna
	push af			;fb6c
	ld de,00010h		;fb6d   ; 17 vueltas
	ld hl,000c0h		;fb70   ; medio periodo: 192 cuentas
	call 003b5h		;fb73   ; zumbador - en arranque.asm | hace sonar el altavoz
	pop af			;fb76
	ret			;fb77

; ----------------------------------------------------------------------
; DATOS t_escribe: Texto: ESCRIBE TU NOMBRE FORASTERO
;   0xfb78..0xfb94  (28 bytes)
DATA_t_escribe:
	defb 045h,053h,043h,052h,049h,042h,045h,020h,054h,055h,020h,04eh,04fh,04dh,042h,052h	; fb78  ESCRIBE TU NOMBR
	defb 045h,020h,046h,04fh,052h,041h,053h,054h,045h,052h,04fh,0ffh	; fb88  E FORASTERO.

; ----------------------------------------------------------------------
; DATOS linea_marca: La linea que se escribe: puesto, nombre y marca
;   0xfb94..0xfbb5  (33 bytes)
DATA_linea_marca:
	defb 031h,030h,020h,020h,020h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; fb94  10    ..........
	defb 000h,000h,000h,000h,000h,000h,020h,020h,020h,020h,032h,034h,031h,036h,031h,030h	; fba4  ......    241610
	defb 0ffh	; fbb4

; ----------------------------------------------------------------------
; DATOS t_mejores: Texto: ESTOS SON MUCHO MEJORES QUE TU
;   0xfbb5..0xfbd5  (32 bytes)
DATA_t_mejores:
	defb 020h,045h,053h,054h,04fh,053h,020h,053h,04fh,04eh,020h,04dh,055h,043h,048h,04fh	; fbb5   ESTOS SON MUCHO
	defb 020h,04dh,045h,04ah,04fh,052h,045h,053h,020h,051h,055h,045h,020h,054h,055h,0ffh	; fbc5   MEJORES QUE TU.

; ======================================================================
; CODIGO 0xfbd5..0xfbf0  (27 bytes)
; ======================================================================


escribe_linea:		; Escribe una linea de la tabla dos filas mas abajo
	ld hl,(0fbf0h)		;fbd5   ; la linea de la pantalla
	ld a,l			;fbd8
	add a,040h		;fbd9
	call c,tercio_abajo		;fbdb   ; el tercio siguiente
	ld l,a			;fbde
	ld (0fbf0h),hl		;fbdf   ; guarda la linea de la pantalla
	ld bc,00705h		;fbe2   ; colores 5
	ex de,hl			;fbe5
	call 05b80h		;fbe6   ; escribe - por la tabla de saltos | escribe un texto
	ret			;fbe9
tercio_abajo:		; El tercio siguiente
	ld a,h			;fbea
	add a,008h		;fbeb
	ld h,a			;fbed
	xor a			;fbee
	ret			;fbef

; ----------------------------------------------------------------------
; DATOS linea_pantalla: La linea de la pantalla por la que va
;   0xfbf0..0xfbf2  (2 bytes)
DATA_linea_pantalla:
	defb 0c0h,050h	; fbf0

; ======================================================================
; CODIGO 0xfbf2..0xfc67  (117 bytes)
; ======================================================================


escribe_nombre_medio:		; Escribe el nombre a medias en el centro
	ld hl,05bc0h		;fbf2   ; la ficha del primer duelista, o el nombre que se escribe
	ld de,04887h		;fbf5   ; fila 12, columna 7
	ld bc,00705h		;fbf8   ; colores 5
	call 05b80h		;fbfb   ; escribe - por la tabla de saltos | escribe un texto
	ret			;fbfe
dir_marca:		; HL = donde esta la marca de detras del puesto A
	ld c,a			;fbff   ; A x 6
	xor a			;fc00
	add a,c			;fc01
	add a,c			;fc02
	add a,c			;fc03
	add a,a			;fc04
	ld l,a			;fc05
	ld h,062h		;fc06
	ret			;fc08

; ----------------------------------------------------------------------
; Compara cifra a cifra, de la mas alta a la mas baja, desde el primer puesto.
; ----------------------------------------------------------------------
busca_puesto:		; A = el puesto que le toca, o 31
	ld hl,061fah		;fc09   ; una marca antes de la primera
	ld bc,00006h		;fc0c
	ld e,000h		;fc0f
busca_puesto_1:
	inc e			;fc11
	ld a,e			;fc12
	cp 01fh		;fc13   ; despues de la 30
	ret nc			;fc15   ; no cabe
	add hl,bc			;fc16
	ld a,(ix+005h)		;fc17   ; la cifra 6 de los puntos
	add a,030h		;fc1a
	cp (hl)			;fc1c
	jr c,busca_puesto_1		;fc1d   ; menos que esta marca: la siguiente
	jr z,busca_puesto_2		;fc1f   ; igual: mira la otra cifra
	ld a,e			;fc21   ; mas: es su puesto
	ret			;fc22
busca_puesto_2:
	ld a,(ix+004h)		;fc23   ; la cifra 5 de los puntos
	add a,030h		;fc26
	inc hl			;fc28
	cp (hl)			;fc29
	dec hl			;fc2a
	jr c,busca_puesto_1		;fc2b   ; menos
	jr z,busca_puesto_3		;fc2d   ; igual
	ld a,e			;fc2f
	ret			;fc30
busca_puesto_3:
	ld a,(ix+003h)		;fc31   ; la cifra 4 de los puntos
	add a,030h		;fc34
	inc hl			;fc36
	inc hl			;fc37
	cp (hl)			;fc38
	dec hl			;fc39
	dec hl			;fc3a
	jr c,busca_puesto_1		;fc3b   ; menos
	jr z,busca_puesto_4		;fc3d   ; igual
	ld a,e			;fc3f
	ret			;fc40
busca_puesto_4:
	ld a,(ix+002h)		;fc41   ; la cifra 3 de los puntos
	add a,030h		;fc44
	inc hl			;fc46
	inc hl			;fc47
	inc hl			;fc48
	cp (hl)			;fc49
	dec hl			;fc4a
	dec hl			;fc4b
	dec hl			;fc4c
	jr c,busca_puesto_1		;fc4d   ; menos
	jr z,busca_puesto_5		;fc4f   ; igual
	ld a,e			;fc51
	ret			;fc52
busca_puesto_5:
	ld a,(ix+001h)		;fc53   ; la cifra 2 de los puntos
	add a,030h		;fc56
	inc hl			;fc58
	inc hl			;fc59
	inc hl			;fc5a
	inc hl			;fc5b
	cp (hl)			;fc5c
	dec hl			;fc5d
	dec hl			;fc5e
	dec hl			;fc5f
	dec hl			;fc60
	jr nc,busca_puesto_6		;fc61   ; mas o igual
	jr busca_puesto_1		;fc63
busca_puesto_6:
	ld a,e			;fc65
	ret			;fc66

; ----------------------------------------------------------------------
; DATOS hueco_16: "jp 0xEA90", ceros y restos
;   0xfc67..0xfd80  (281 bytes)
DATA_hueco_16:
	defb 0c3h,090h,0eah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; fc67  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; fc77  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; fc87  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; fc97  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; fca7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; fcb7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; fcc7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; fcd7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; fce7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0a7h,0c2h,00fh,0fch,03ah,00ah,0fch	; fcf7  .............:..
	defb 0f6h,001h,0d3h,07fh,03ah,00ch,0fch,0cbh,07fh,020h,006h,0cdh,054h,01fh,0d2h,030h	; fd07  ....:.... ..T..0
	defb 0fdh,0dbh,0fbh,0e6h,001h,020h,0edh,079h,0d3h,0fbh,03ah,00ah,0fch,0e6h,0feh,0d3h	; fd17  ..... .y..:.....
	defb 07fh,0f6h,001h,0d3h,07fh,032h,00ah,0fch,0c9h,03ah,00ch,0fch,0e6h,040h,028h,013h	; fd27  .....2...:...@(.
	defb 03ah,00ch,0fch,0f6h,080h,032h,00ch,0fch,0cdh,0f5h,0feh,0cdh,0b8h,0feh,03eh,006h	; fd37  :....2........>.
	defb 0cdh,003h,0ffh,0cdh,050h,0fdh,0c3h,00ah,00fh,03eh,0ffh,032h,00ah,0fch,0d3h,07fh	; fd47  ....P....>.2....
	defb 03ah,00ch,0fch,0e6h,03eh,032h,00ch,0fch,03ah,007h,0fch,0a7h,03ah,00ch,0fch,0cbh	; fd57  :...>2..:...:...
	defb 0efh,020h,002h,0cbh,0afh,032h,00ch,0fch,0fbh,0c9h,04fh,03ah,00ch,0fch,0e6h,001h	; fd67  . ...2....O:....
	defb 028h,01ch,03ah,00ch,0fch,0cbh,087h,032h,00ch	; fd77  (.:....2.

; ======================================================================
; CODIGO 0xfd80..0xfda5  (37 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Un truco del Spectrum. Con SPACE y CAPS SHIFT pulsadas, 0xCAF8 llama aqui: si ademas estan A y ENTER, pone 255 vidas; si no esta la A, vuelve al menu.
; En el MSX no se llega: ver 0xCAE7. Y aqui tambien hay un ld a,0xFF donde se leia el teclado.
; ----------------------------------------------------------------------
truco:		; 255 vidas o vuelta al menu
	ld a,0fdh		;fd80   ; la fila de la A
	ld a,0ffh		;fd82   ; siempre 0xFF
	rra			;fd84   ; la A
	jr nc,truco_1		;fd85
	jr abandona		;fd87   ; vuelve al menu
truco_1:
	ld a,0bfh		;fd89   ; la fila de ENTER
	ld a,0ffh		;fd8b   ; siempre 0xFF
	rra			;fd8d   ; ENTER
	jr nc,truco_2		;fd8e
	ret			;fd90
truco_2:
	ld de,05b80h		;fd91   ; la tabla de saltos
	ld bc,00040h		;fd94
	ldir		;fd97   ; copia 64 bytes
	ld hl,(05b86h)		;fd99   ; donde estan las vidas
	ld (hl),0ffh		;fd9c   ; 255 vidas
	ret			;fd9e
abandona:		; Vuelve al menu
	ld sp,05ff0h		;fd9f
	jp 03493h		;fda2   ; al_menu - en msx.asm | vuelve al menu

; ----------------------------------------------------------------------
; DATOS hueco_17: "jp 0xEA90" y ceros
;   0xfda5..0xfe00  (91 bytes)
DATA_hueco_17:
	defb 0c3h,090h,0eah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; fda5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; fdb5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; fdc5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; fdd5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; fde5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; fdf5  ...........

; ======================================================================
; CODIGO 0xfe00..0xfeea  (234 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El menu. 1 y 2 eligen con que se juega, N lleva a elegir la fase y 0 empieza.
; ----------------------------------------------------------------------
menu:		; Pinta el menu y espera
	ld de,05b80h		;fe00   ; la tabla de saltos
	ld bc,00040h		;fe03
	ldir		;fe06   ; copia 64 bytes
	ld a,001h		;fe08
	nop			;fe0a
	nop			;fe0b
	nop			;fe0c
	call bandoleros_menu		;fe0d   ; pinta los dos bandoleros del menu
	ld hl,0feeah		;fe10   ; "WEST BANK"
	ld de,0402bh		;fe13   ; fila 1, columna 11
	ld bc,00703h		;fe16   ; colores 3
	call 05b80h		;fe19   ; escribe - por la tabla de saltos | escribe un texto
	ld hl,0fef4h		;fe1c   ; "0 JUGAR"
	ld de,040cbh		;fe1f   ; fila 6, columna 11
	call texto_menu		;fe22   ; escribe un rotulo del menu
	ld hl,0fefch		;fe25   ; "1 TECLADO"
	ld de,0482bh		;fe28   ; fila 9, columna 11
	call texto_menu		;fe2b   ; escribe un rotulo del menu
	ld hl,0ff06h		;fe2e   ; "2 JOYSTICK"
	ld de,0488bh		;fe31   ; fila 12, columna 11
	call texto_menu		;fe34   ; escribe un rotulo del menu
	ld hl,0ff11h		;fe37   ; "N NIVEL"
	ld de,048ebh		;fe3a   ; fila 15, columna 11
	call texto_menu		;fe3d   ; escribe un rotulo del menu
	ld hl,0ff19h		;fe40   ; "CONVERSION POR ANIMAGIC"
	ld de,05083h		;fe43   ; fila 20, columna 3
	ld bc,00705h		;fe46   ; colores 5
	call 05b80h		;fe49   ; escribe - por la tabla de saltos | escribe un texto
	ld hl,0ff34h		;fe4c   ; "COPYRIGHT DINAMIC SOFTWARE 1989"
	ld de,050c0h		;fe4f   ; fila 22, columna 0
	ld bc,00704h		;fe52   ; colores 4
	call 05b80h		;fe55   ; escribe - por la tabla de saltos | escribe un texto
menu_vuelta:		; Marca lo elegido y mira las teclas
	ld a,(05cb0h)		;fe58   ; 1, teclado; 0, mando
	and a			;fe5b
	jr z,menu_vuelta_1		;fe5c
	ld de,00702h		;fe5e   ; teclado encendido
	jr menu_vuelta_2		;fe61
menu_vuelta_1:
	ld de,00207h		;fe63   ; mando encendido
menu_vuelta_2:
	call marca_menu		;fe66   ; marca TECLADO o JOYSTICK
	ld hl,05cb0h		;fe69   ; 1, teclado; 0, mando
	call 034d6h		;fe6c   ; lee_numeros - en msx.asm | lee las teclas de los numeros
	nop			;fe6f
	rra			;fe70
	jr nc,menu_vuelta_3		;fe71   ; el 1
	rra			;fe73
	jr nc,menu_vuelta_4		;fe74   ; el 2
	call 03554h		;fe76   ; lee_letras_k_r - en msx.asm | lee la fila de la K a la R
	nop			;fe79
	bit 3,a		;fe7a   ; la N
	jr z,menu_vuelta_5		;fe7c
	call 034d6h		;fe7e   ; lee_numeros - en msx.asm | lee las teclas de los numeros
	nop			;fe81
	rla			;fe82
	ret nc			;fe83   ; el 0: a jugar
	jr menu_vuelta		;fe84
menu_vuelta_3:
	ld a,001h		;fe86
	ld (hl),a			;fe88
	jr menu_vuelta		;fe89
menu_vuelta_4:
	xor a			;fe8b
	ld (hl),a			;fe8c
	jr menu_vuelta		;fe8d
menu_vuelta_5:
	ld hl,05b80h		;fe8f   ; la tabla de saltos
	jp elige_fase		;fe92   ; pinta la pantalla de elegir la fase y espera el 1, el 2 o el 3
marca_menu:		; Marca TECLADO o JOYSTICK
	ld bc,00020h		;fe95
	jp 0335bh		;fe98   ; marca_opciones - en msx.asm | marca TECLADO o JOYSTICK en el menu
zx_colores_menu:		; Resto del Spectrum; no se usa
	ld (hl),d			;fe9b
	add hl,bc			;fe9c
	ld (hl),d			;fe9d
	add hl,bc			;fe9e
	add hl,bc			;fe9f
	ld (hl),e			;fea0
	add hl,bc			;fea1
	ld (hl),e			;fea2
	ret			;fea3
bandoleros_menu:		; Pinta los dos bandoleros del menu
	ld hl,058c1h		;fea4
	call zx_colores_figura		;fea7   ; llenaba los colores de una figura
	ld hl,058d9h		;feaa
	call 0324ch		;fead   ; color_bandoleros - en msx.asm | pinta los colores de los dos bandoleros del menu
	ld hl,040c1h		;feb0
	call bandoleros_menu_1		;feb3
	ld hl,040d9h		;feb6   ; fila 6, columna 25
bandoleros_menu_1:
	ld de,06800h		;feb9   ; la figura 0
	ld b,058h		;febc
	ld c,006h		;febe
	jp 05b92h		;fec0   ; copia - por la tabla de saltos | copia un dibujo a la pantalla
zx_colores_figura:		; Llenaba los colores de una figura; en el MSX no hace nada
	ld b,008h		;fec3
	ld a,028h		;fec5
	call zx_colores_filas		;fec7   ; varias filas
	ld b,003h		;feca
	ld a,020h		;fecc
zx_colores_filas:		; Varias filas
	push bc			;fece
	call zx_colores_fila		;fecf   ; una fila
	ld bc,00020h		;fed2
	add hl,bc			;fed5
	pop bc			;fed6
	djnz zx_colores_filas		;fed7
	ret			;fed9
zx_colores_fila:		; Una fila; el jp va a un ret
	push hl			;feda
	pop de			;fedb
	inc de			;fedc
	jp 0324bh		;fedd   ; nada - en msx.asm | no hace nada
zx_resto_2:		; Resto: no se llega
	ld (hl),a			;fee0
	ldir		;fee1
	ret			;fee3
texto_menu:		; Escribe un rotulo del menu
	ld bc,00702h		;fee4   ; colores 2
	jp 05b80h		;fee7   ; escribe - por la tabla de saltos | escribe un texto

; ----------------------------------------------------------------------
; DATOS t_west_bank: Texto: WEST BANK
;   0xfeea..0xfef4  (10 bytes)
DATA_t_west_bank:
	defb 057h,045h,053h,054h,020h,042h,041h,04eh,04bh,0ffh	; feea  WEST BANK.

; ----------------------------------------------------------------------
; DATOS t_jugar: Texto: 0 JUGAR
;   0xfef4..0xfefc  (8 bytes)
DATA_t_jugar:
	defb 030h,020h,04ah,055h,047h,041h,052h,0ffh	; fef4  0 JUGAR.

; ----------------------------------------------------------------------
; DATOS t_teclado: Texto: 1 TECLADO
;   0xfefc..0xff06  (10 bytes)
DATA_t_teclado:
	defb 031h,020h,054h,045h,043h,04ch,041h,044h,04fh,0ffh	; fefc  1 TECLADO.

; ----------------------------------------------------------------------
; DATOS t_joystick: Texto: 2 JOYSTICK
;   0xff06..0xff11  (11 bytes)
DATA_t_joystick:
	defb 032h,020h,04ah,04fh,059h,053h,054h,049h,043h,04bh,0ffh	; ff06  2 JOYSTICK.

; ----------------------------------------------------------------------
; DATOS t_nivel: Texto: N NIVEL
;   0xff11..0xff19  (8 bytes)
DATA_t_nivel:
	defb 04eh,020h,04eh,049h,056h,045h,04ch,0ffh	; ff11  N NIVEL.

; ----------------------------------------------------------------------
; DATOS t_animagic: Texto: CONVERSION POR ANIMAGIC
;   0xff19..0xff34  (27 bytes)
DATA_t_animagic:
	defb 020h,020h,043h,04fh,04eh,056h,045h,052h,053h,049h,04fh,04eh,020h,050h,04fh,052h	; ff19    CONVERSION POR
	defb 020h,041h,04eh,049h,04dh,041h,047h,049h,043h,020h,0ffh	; ff29   ANIMAGIC .

; ----------------------------------------------------------------------
; DATOS t_copyright: Texto: COPYRIGHT DINAMIC SOFTWARE 1989
;   0xff34..0xff55  (33 bytes)
DATA_t_copyright:
	defb 020h,043h,04fh,050h,059h,052h,049h,047h,048h,054h,020h,044h,049h,04eh,041h,04dh	; ff34   COPYRIGHT DINAM
	defb 049h,043h,020h,053h,04fh,046h,054h,057h,041h,052h,045h,020h,031h,039h,038h,039h	; ff44  IC SOFTWARE 1989
	defb 0ffh	; ff54

; ----------------------------------------------------------------------
; DATOS hueco_18: Relleno
;   0xff55..0xff58  (3 bytes)
DATA_hueco_18:
	defb 000h,000h,0ffh	; ff55

; ----------------------------------------------------------------------
; DATOS dibujos_fogonazo: El fogonazo y el fogonazo deshecho, de 8 lineas de 2
;   bytes
;   0xff58..0xff78  (32 bytes)
DATA_dibujos_fogonazo:
	defb 000h,000h	; ff58
	defb 000h,000h	; ff5a
	defb 000h,000h	; ff5c
	defb 005h,0d0h	; ff5e
	defb 004h,010h	; ff60
	defb 005h,0d0h	; ff62
	defb 000h,000h	; ff64
	defb 000h,000h	; ff66
	defb 000h,000h	; ff68
	defb 004h,090h	; ff6a
	defb 002h,0a0h	; ff6c
	defb 030h,00ch	; ff6e
	defb 004h,020h	; ff70
	defb 008h,090h	; ff72
	defb 000h,080h	; ff74
	defb 000h,000h	; ff76

; ----------------------------------------------------------------------
; DATOS dibujos_casillas: La casilla del dinero, vacia y con el dolar, de 16
;   lineas de 2 bytes
;   0xff78..0xffb8  (64 bytes)
DATA_dibujos_casillas:
	defb 0ffh,0ffh	; ff78
	defb 080h,001h	; ff7a
	defb 080h,001h	; ff7c
	defb 080h,001h	; ff7e
	defb 080h,001h	; ff80
	defb 080h,001h	; ff82
	defb 080h,001h	; ff84
	defb 080h,001h	; ff86
	defb 080h,001h	; ff88
	defb 080h,001h	; ff8a
	defb 080h,001h	; ff8c
	defb 080h,001h	; ff8e
	defb 080h,001h	; ff90
	defb 080h,001h	; ff92
	defb 080h,001h	; ff94
	defb 0ffh,0ffh	; ff96
	defb 0ffh,0ffh	; ff98
	defb 080h,001h	; ff9a
	defb 081h,001h	; ff9c
	defb 081h,041h	; ff9e
	defb 083h,0e1h	; ffa0
	defb 085h,041h	; ffa2
	defb 085h,041h	; ffa4
	defb 083h,0e1h	; ffa6
	defb 081h,051h	; ffa8
	defb 081h,051h	; ffaa
	defb 083h,0e1h	; ffac
	defb 081h,041h	; ffae
	defb 080h,041h	; ffb0
	defb 080h,001h	; ffb2
	defb 080h,001h	; ffb4
	defb 0ffh,0ffh	; ffb6

; ----------------------------------------------------------------------
; DATOS dibujo_vida: El muneco de una vida, 24 lineas de 2 bytes
;   0xffb8..0xffe8  (48 bytes)
DATA_dibujo_vida:
	defb 000h,000h	; ffb8
	defb 003h,040h	; ffba
	defb 003h,0c0h	; ffbc
	defb 00ch,070h	; ffbe
	defb 004h,0e0h	; ffc0
	defb 005h,0c0h	; ffc2
	defb 003h,0c0h	; ffc4
	defb 005h,0a0h	; ffc6
	defb 00ch,030h	; ffc8
	defb 00fh,078h	; ffca
	defb 00bh,068h	; ffcc
	defb 00bh,0e8h	; ffce
	defb 00bh,0e8h	; ffd0
	defb 00bh,0e8h	; ffd2
	defb 008h,008h	; ffd4
	defb 00bh,0e8h	; ffd6
	defb 005h,0d0h	; ffd8
	defb 001h,040h	; ffda
	defb 001h,040h	; ffdc
	defb 001h,040h	; ffde
	defb 003h,060h	; ffe0
	defb 003h,060h	; ffe2
	defb 003h,060h	; ffe4
	defb 007h,078h	; ffe6

; ----------------------------------------------------------------------
; DATOS resto_final: Ocho bytes sueltos, detras del ultimo dibujo
;   0xffe8..0xfff0  (8 bytes)
DATA_resto_final:
	defb 056h,001h,0e5h,0cdh,033h,003h,0e1h,077h	; ffe8  V...3..w
