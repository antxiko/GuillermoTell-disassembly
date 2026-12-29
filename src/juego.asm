; ==========================================================================
; GUILLERMO TELL - MSX (Opera Soft) - el juego
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00100


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l80ceh:	equ 0x080ce

; ----------------------------------------------------------------------
; DATOS jp_viejo: Tres bytes que se cargan y no se usan: el juego entra en
;   0x0103
;   0x0100..0x0103  (3 bytes)
DATA_jp_viejo:
	defb 0c3h,000h,0c0h	; 0100

; ======================================================================
; CODIGO 0x0103..0x0119  (22 bytes)
; ======================================================================


arranque:		; Pone la pila, prepara la pantalla y entra en la partida
	di			;0103   ; sin interrupciones mientras: los dibujos del marcador
	ld sp,09b91h		;0104   ; los dibujos del marcador
	call prepara		;0107   ; variables, pantalla y marcador
otra_partida:		; Aqui se vuelve al acabar
	ld sp,09b91h		;010a   ; los dibujos del marcador
	call empieza		;010d   ; todo a cero, el nivel o el titulo, y el primer cuadro
vuelta:		; Llama una y otra vez al estado del juego
	call salta_al_estado		;0110   ; salta a la rutina que diga 0x0119
	jr vuelta		;0113   ; llama una y otra vez al estado del juego
salta_al_estado:		; Salta a la rutina que diga 0x0119
	ld hl,(00119h)		;0115   ; la rutina de cada vuelta
	jp (hl)			;0118   ; salta a la rutina de cada vuelta

; ----------------------------------------------------------------------
; DATOS estado: La rutina que se llama en cada vuelta
;   0x0119..0x011b  (2 bytes)
DATA_estado:
	defb 03ah,031h	; 0119

; ----------------------------------------------------------------------
; DATOS dibujos: Los dibujos de los personajes y las partes de las figuras
;   compuestas
;   0x011b..0x3119  (12286 bytes)
DATA_dibujos:
	defb 008h,027h,000h,000h,003h,0e1h,04bh,008h,000h,000h,000h,000h,016h,0c3h,0a5h,008h	; 011b  .'....K.........
	defb 000h,000h,000h,000h,03ch,03ch,0e1h,008h,000h,000h,000h,000h,03ch,04bh,087h,008h	; 012b  ....<<......<K..
	defb 000h,000h,000h,000h,03ch,0a5h,069h,008h,000h,000h,000h,000h,01eh,0d2h,00fh,008h	; 013b  ....<.i.........
	defb 000h,000h,000h,003h,00fh,01eh,0e1h,008h,000h,000h,000h,016h,0f0h,069h,0e1h,008h	; 014b  .............i..
	defb 000h,000h,000h,03ch,0e1h,0c3h,00fh,000h,000h,000h,000h,02dh,069h,0f0h,00eh,000h	; 015b  ...<.......-i...
	defb 000h,000h,001h,05ah,0d2h,0f0h,084h,000h,000h,000h,003h,0d2h,03ch,0f0h,0c2h,000h	; 016b  ...Z........<...
	defb 000h,000h,016h,0e1h,0e1h,078h,0c3h,000h,000h,000h,02dh,0c3h,0f0h,0b4h,0a5h,00fh	; 017b  .....x....-.....
	defb 00fh,000h,078h,04bh,0f0h,0c3h,0b4h,00fh,087h,00ch,02dh,087h,078h,0f0h,078h,087h	; 018b  ..xK......-.x.x.
	defb 0f0h,00ch,02dh,0c3h,03ch,069h,03ch,078h,078h,00ch,016h,0c3h,00fh,087h,00fh,0e1h	; 019b  ..-.<i<xx.......
	defb 0e1h,008h,003h,0e1h,0e1h,078h,00fh,00fh,00fh,008h,001h,078h,078h,00fh,087h,00fh	; 01ab  .....x.....xx...
	defb 000h,000h,000h,02dh,0f0h,078h,0c2h,000h,000h,000h,000h,007h,087h,03ch,00fh,000h	; 01bb  ...-.x.......<..
	defb 000h,000h,000h,003h,02dh,0c3h,0e1h,008h,000h,000h,000h,003h,02dh,0d2h,078h,00ch	; 01cb  ....-.......-.x.
	defb 000h,000h,000h,000h,02dh,0c3h,0b4h,084h,000h,000h,000h,000h,02dh,0c3h,05ah,0c2h	; 01db  ....-.......-.Z.
	defb 000h,000h,000h,000h,016h,0c3h,02dh,00eh,000h,000h,000h,000h,003h,0c3h,00fh,0c3h	; 01eb  ......-.........
	defb 000h,000h,000h,000h,003h,0c3h,016h,0a5h,000h,000h,000h,000h,007h,00fh,003h,0c3h	; 01fb  ................
	defb 000h,000h,000h,003h,03ch,0c2h,016h,00fh,000h,000h,000h,007h,01eh,00eh,03ch,0c3h	; 020b  ....<.........<.
	defb 000h,000h,000h,03ch,096h,04ah,03ch,0c3h,000h,000h,000h,078h,0c3h,00ch,01eh,0c3h	; 021b  ...<.J<....x....
	defb 000h,000h,001h,078h,086h,000h,003h,0c3h,000h,000h,003h,0e1h,00ch,000h,003h,0c3h	; 022b  ...x............
	defb 000h,000h,003h,087h,008h,000h,016h,0c3h,008h,000h,025h,078h,00eh,000h,034h,03ch	; 023b  ..........%x..4<
	defb 00eh,000h,034h,0f0h,0c2h,000h,034h,0f0h,0c2h,000h,008h,028h,000h,000h,016h,0c3h	; 024b  ..4...4....(....
	defb 086h,000h,000h,000h,000h,000h,03ch,096h,04ah,000h,000h,000h,000h,001h,069h,078h	; 025b  ......<.J.....ix
	defb 0c2h,000h,000h,000h,000h,001h,069h,096h,00eh,000h,000h,000h,000h,001h,078h,04bh	; 026b  ......i.......xK
	defb 0c3h,000h,000h,000h,000h,001h,03ch,0a5h,00fh,000h,000h,000h,000h,000h,00fh,03ch	; 027b  ......<........<
	defb 0c3h,000h,000h,000h,000h,001h,01eh,0d2h,0c3h,000h,000h,000h,000h,000h,03ch,04bh	; 028b  ..............<K
	defb 00fh,000h,000h,000h,000h,000h,069h,0a5h,00eh,000h,000h,000h,000h,000h,078h,03ch	; 029b  ......i.......x<
	defb 00ch,000h,000h,000h,000h,000h,03ch,0b4h,084h,000h,000h,000h,000h,000h,05ah,01eh	; 02ab  ......<.......Z.
	defb 086h,000h,000h,000h,000h,000h,02dh,0a5h,086h,000h,000h,000h,000h,000h,078h,0b4h	; 02bb  ......-.......x.
	defb 00ch,000h,000h,000h,000h,000h,069h,0a5h,00ch,000h,000h,000h,000h,000h,02dh,096h	; 02cb  ......i.......-.
	defb 00eh,000h,000h,000h,000h,000h,03ch,0a5h,00fh,000h,000h,000h,000h,000h,01eh,0c3h	; 02db  ......<.........
	defb 087h,008h,000h,000h,000h,001h,02dh,0e1h,0f0h,008h,000h,000h,000h,001h,03ch,0b4h	; 02eb  ......-.......<.
	defb 078h,008h,000h,000h,000h,001h,078h,087h,0e1h,008h,000h,000h,000h,001h,0e1h,078h	; 02fb  x.....x........x
	defb 00fh,008h,000h,000h,000h,001h,0c3h,0b4h,087h,000h,000h,000h,000h,001h,02dh,087h	; 030b  ..............-.
	defb 0c3h,000h,000h,000h,000h,001h,02dh,0d2h,0e1h,000h,000h,000h,000h,000h,02dh,0c3h	; 031b  ......-.......-.
	defb 0c3h,008h,000h,000h,000h,000h,02dh,0c3h,0b4h,00ch,000h,000h,000h,000h,03ch,02dh	; 032b  ......-.......<-
	defb 0b4h,084h,000h,000h,000h,000h,02dh,0c3h,05ah,008h,000h,000h,000h,000h,02dh,0e1h	; 033b  ......-.Z.....-.
	defb 0e1h,008h,000h,000h,000h,001h,03ch,04bh,0c3h,000h,000h,000h,000h,001h,078h,096h	; 034b  ......<K......x.
	defb 0c2h,000h,000h,000h,000h,001h,078h,03ch,084h,000h,000h,000h,000h,001h,078h,03ch	; 035b  ......x<......x<
	defb 008h,000h,000h,000h,000h,001h,03ch,078h,084h,000h,000h,000h,000h,001h,03ch,04bh	; 036b  ......<x......<K
	defb 0c2h,000h,000h,000h,000h,001h,078h,03ch,0e1h,000h,000h,000h,000h,001h,0c3h,0c3h	; 037b  ......x<........
	defb 00eh,000h,000h,000h,000h,000h,078h,0e0h,000h,000h,000h,000h,008h,027h,000h,000h	; 038b  ......x......'..
	defb 016h,0c3h,086h,000h,000h,000h,000h,000h,03ch,096h,04ah,000h,000h,000h,000h,001h	; 039b  ........<.J.....
	defb 069h,078h,0c2h,000h,000h,000h,000h,001h,069h,096h,00eh,000h,000h,000h,000h,001h	; 03ab  ix......i.......
	defb 078h,04bh,0c2h,000h,000h,000h,000h,001h,03ch,0a5h,00eh,000h,000h,000h,000h,000h	; 03bb  xK......<.......
	defb 007h,03ch,0c2h,000h,000h,000h,000h,001h,01eh,0d2h,0c2h,000h,000h,000h,000h,003h	; 03cb  .<..............
	defb 078h,078h,00ch,000h,000h,000h,000h,007h,0e1h,0f0h,086h,000h,000h,000h,000h,02dh	; 03db  xx.............-
	defb 0e1h,0f0h,0c3h,000h,000h,000h,001h,069h,0d2h,078h,00fh,008h,001h,008h,007h,0e1h	; 03eb  .......i.x......
	defb 0d2h,0a5h,0f0h,00ch,003h,00eh,034h,04bh,0d2h,0c3h,0f0h,087h,01eh,00eh,034h,00fh	; 03fb  ......4K......4.
	defb 0e1h,0f0h,078h,0c3h,03ch,0c3h,003h,04bh,069h,0f0h,03ch,01eh,0d2h,0c3h,001h,0c3h	; 040b  ..x.<..Ki.<.....
	defb 03ch,069h,00fh,0d2h,0b4h,086h,001h,03ch,00fh,087h,00fh,0e1h,00fh,00ch,000h,007h	; 041b  <i.....<........
	defb 03ch,078h,00fh,00fh,00fh,008h,000h,003h,078h,087h,087h,00fh,000h,000h,000h,003h	; 042b  <x......x.......
	defb 0e1h,078h,0c2h,000h,000h,000h,000h,003h,0c3h,0b4h,00fh,000h,000h,000h,000h,001h	; 043b  .x..............
	defb 02dh,0c3h,0e1h,008h,000h,000h,000h,001h,02dh,0d2h,078h,00ch,000h,000h,000h,000h	; 044b  -.......-.x.....
	defb 02dh,0c3h,0b4h,084h,000h,000h,000h,000h,02dh,0c3h,05ah,0c2h,000h,000h,000h,000h	; 045b  -.......-.Z.....
	defb 016h,0c3h,02dh,00eh,000h,000h,000h,000h,003h,0c3h,00fh,0c3h,000h,000h,000h,000h	; 046b  ..-.............
	defb 003h,0c3h,016h,0a5h,000h,000h,000h,000h,007h,00fh,003h,0c3h,000h,000h,000h,003h	; 047b  ................
	defb 03ch,0c2h,016h,00fh,000h,000h,000h,007h,01eh,00eh,03ch,0c3h,000h,000h,000h,03ch	; 048b  <.........<....<
	defb 096h,04ah,03ch,0c3h,000h,000h,000h,078h,0c3h,00ch,01eh,0c3h,000h,000h,001h,078h	; 049b  .J<....x.......x
	defb 086h,000h,003h,0c3h,000h,000h,003h,0e1h,00ch,000h,003h,0c3h,000h,000h,003h,087h	; 04ab  ................
	defb 008h,000h,016h,0c3h,008h,000h,025h,078h,00eh,000h,034h,03ch,00eh,000h,034h,0f0h	; 04bb  ......%x..4<..4.
	defb 0c2h,000h,034h,0f0h,0c2h,000h,007h,025h,000h,001h,078h,02dh,008h,000h,000h,000h	; 04cb  ..4....%..x-....
	defb 003h,0e1h,05ah,008h,000h,000h,000h,016h,096h,0f0h,008h,000h,000h,000h,016h,0a5h	; 04db  ..Z.............
	defb 04bh,008h,000h,000h,000h,016h,0d2h,03ch,008h,000h,000h,000h,007h,0e1h,087h,008h	; 04eb  K......<........
	defb 000h,000h,000h,001h,00fh,0f0h,008h,000h,000h,000h,007h,078h,078h,008h,000h,000h	; 04fb  ...........xx...
	defb 000h,01eh,0d2h,0c3h,000h,000h,000h,001h,03ch,0b4h,0e1h,008h,000h,000h,003h,0b4h	; 050b  ........<.......
	defb 0b4h,0f0h,00ch,000h,000h,016h,0b4h,05ah,0c3h,00eh,000h,006h,03ch,0b4h,069h,0b4h	; 051b  .......Z....<.i.
	defb 0c3h,000h,00fh,0d2h,03ch,078h,03ch,0e1h,00fh,04bh,0c3h,03ch,0b4h,0d2h,0f0h,00fh	; 052b  ....<x<..K.<....
	defb 0f0h,01eh,01eh,0b4h,0c3h,0c3h,078h,078h,034h,00fh,0d2h,087h,03ch,069h,0e1h,007h	; 053b  ......xx4...<i..
	defb 0c3h,02dh,00fh,03ch,087h,00fh,007h,00fh,0d2h,0e1h,00fh,00fh,008h,000h,016h,0e1h	; 054b  .-.<............
	defb 01eh,096h,0f0h,00eh,000h,03ch,0f0h,069h,03ch,0f0h,0c3h,000h,03ch,087h,0d2h,0c3h	; 055b  .....<.i<...<...
	defb 078h,0a5h,000h,03ch,03ch,0f0h,0f0h,01eh,0b4h,000h,016h,0c3h,0e1h,01eh,0e1h,0c3h	; 056b  x..<<...........
	defb 000h,003h,03ch,03ch,0f0h,0d2h,0c2h,000h,000h,003h,00fh,00fh,03ch,086h,000h,000h	; 057b  ..<<........<...
	defb 000h,000h,000h,078h,00ch,000h,000h,000h,000h,000h,04bh,084h,000h,000h,000h,000h	; 058b  ...x......K.....
	defb 000h,03ch,0c3h,000h,000h,000h,000h,001h,04bh,0f0h,000h,000h,000h,000h,001h,0b4h	; 059b  .<......K.......
	defb 00fh,000h,000h,000h,000h,001h,0f0h,00fh,000h,000h,000h,000h,001h,078h,00ch,000h	; 05ab  .............x..
	defb 000h,000h,000h,001h,03ch,00fh,000h,000h,000h,000h,001h,078h,00fh,000h,000h,000h	; 05bb  ....<......x....
	defb 000h,001h,0c3h,0c3h,000h,000h,000h,000h,001h,0f0h,0f0h,007h,020h,000h,000h,016h	; 05cb  ............ ...
	defb 00fh,01eh,00ch,000h,000h,000h,016h,0b4h,0b4h,00ch,000h,000h,000h,016h,078h,0d2h	; 05db  ..............x.
	defb 00ch,000h,000h,000h,007h,0f0h,0e1h,00ch,000h,000h,000h,016h,00fh,01eh,00ch,000h	; 05eb  ................
	defb 000h,000h,007h,078h,0a5h,00ch,000h,000h,000h,007h,0b4h,05ah,00ch,000h,000h,00eh	; 05fb  ...x.......Z....
	defb 016h,078h,096h,084h,000h,001h,04ah,016h,03ch,03ch,087h,000h,003h,086h,003h,0c3h	; 060b  .x....J.<<......
	defb 0f0h,069h,008h,016h,00ch,007h,078h,0c3h,0f0h,00ch,016h,00ch,03ch,03ch,01eh,0d2h	; 061b  .i....x.....<<..
	defb 086h,025h,008h,04bh,087h,069h,0e1h,0c3h,025h,008h,02dh,00fh,0b4h,069h,0c3h,025h	; 062b  .%.K.i..%.-..i.%
	defb 009h,04bh,00fh,0f0h,078h,087h,025h,009h,04bh,03ch,0e1h,0f0h,00fh,025h,00bh,087h	; 063b  .K..x.%.K<...%..
	defb 069h,0c3h,00fh,00fh,016h,00fh,087h,0c3h,087h,00fh,00eh,016h,01eh,00fh,0f0h,00ch	; 064b  i...............
	defb 000h,000h,016h,01eh,01eh,0e1h,008h,000h,000h,003h,0a5h,03ch,0c3h,000h,000h,000h	; 065b  ...........<....
	defb 003h,0a5h,0c3h,086h,000h,000h,000h,001h,05ah,0d2h,00ch,000h,003h,000h,003h,05ah	; 066b  ........Z......Z
	defb 0f0h,00ch,003h,00fh,008h,007h,087h,0e1h,00fh,00fh,03ch,00ch,025h,00fh,00fh,087h	; 067b  ..........<.%...
	defb 03ch,0c3h,008h,034h,084h,00fh,078h,0c3h,00fh,000h,070h,00ch,000h,00fh,00fh,00ch	; 068b  <..4..x...p.....
	defb 000h,061h,008h,000h,007h,00ch,000h,000h,007h,000h,000h,000h,000h,000h,000h,006h	; 069b  .a..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,020h,000h	; 06ab  .............. .
	defb 000h,016h,00fh,01eh,00ch,000h,000h,000h,016h,0b4h,0b4h,00ch,000h,000h,000h,016h	; 06bb  ................
	defb 078h,0d2h,00ch,000h,000h,000h,007h,0f0h,0e1h,008h,000h,000h,000h,012h,00fh,01eh	; 06cb  x...............
	defb 00ch,000h,000h,000h,003h,078h,0a5h,008h,000h,000h,000h,003h,0b4h,05ah,00ch,000h	; 06db  .....x.......Z..
	defb 001h,00ch,016h,078h,096h,086h,000h,003h,084h,016h,03ch,03ch,087h,000h,016h,00ch	; 06eb  ...x......<<....
	defb 007h,0c3h,0f0h,069h,008h,02dh,008h,03ch,078h,0c3h,0f0h,00ch,02dh,008h,04bh,0b4h	; 06fb  ...i.-.<x...-.K.
	defb 01eh,0d2h,086h,02dh,008h,00fh,00fh,069h,0e1h,0c3h,02dh,008h,000h,003h,0b4h,069h	; 070b  ...-...i..-....i
	defb 0c3h,02dh,008h,000h,007h,0f0h,078h,087h,02dh,008h,000h,03ch,0e1h,0f0h,00fh,02dh	; 071b  .-....x.-..<...-
	defb 00ch,001h,069h,0c3h,00fh,00fh,016h,00ch,003h,0c3h,087h,00fh,00eh,016h,00ch,003h	; 072b  ..i.............
	defb 0f0h,00ch,000h,000h,016h,00eh,01eh,0e1h,008h,000h,000h,003h,087h,03ch,0c3h,000h	; 073b  .............<..
	defb 000h,000h,003h,087h,0c3h,086h,000h,000h,000h,001h,05ah,0d2h,00ch,000h,000h,000h	; 074b  ..........Z.....
	defb 000h,01eh,0f0h,00ch,001h,00fh,000h,000h,003h,0e1h,00fh,00fh,00fh,008h,000h,001h	; 075b  ................
	defb 01eh,00fh,01eh,0f0h,00ch,000h,000h,00fh,0f0h,0e1h,00fh,008h,000h,000h,001h,00fh	; 076b  ................
	defb 00fh,00fh,000h,000h,000h,000h,007h,00eh,000h,000h,000h,000h,000h,000h,000h,000h	; 077b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h	; 078b  ................
	defb 005h,003h,000h,000h,000h,000h,00fh,00eh,03ch,00fh,00fh,00fh,00fh,0f0h,0e1h,0f0h	; 079b  ........<.......
	defb 0b4h,0f0h,0f0h,0f0h,096h,086h,00fh,00fh,00fh,00fh,00fh,0f0h,0e1h,000h,000h,000h	; 07ab  ................
	defb 000h,000h,00fh,00eh,004h,014h,000h,000h,000h,000h,000h,000h,000h,00eh,000h,000h	; 07bb  ................
	defb 001h,04bh,000h,000h,003h,0e1h,000h,000h,003h,0c2h,000h,000h,016h,00eh,000h,000h	; 07cb  .K..............
	defb 016h,00ch,000h,000h,02dh,008h,000h,001h,04bh,000h,000h,003h,086h,000h,000h,003h	; 07db  ....-...K.......
	defb 086h,000h,000h,016h,00ch,000h,000h,02dh,008h,000h,001h,04bh,000h,000h,007h,04bh	; 07eb  .......-...K...K
	defb 000h,000h,02dh,086h,000h,000h,03ch,00ch,000h,000h,078h,084h,000h,000h,069h,00ch	; 07fb  ..-...<...x...i.
	defb 000h,000h,00fh,000h,000h,000h,008h,041h,001h,03ch,0c3h,00fh,00ch,000h,016h,0c0h	; 080b  .......A.<......
	defb 00fh,0f0h,0f0h,03ch,0c3h,000h,03ch,084h,0f0h,0f0h,078h,0f0h,0f0h,00dh,078h,00ch	; 081b  ...<..<...x...x.
	defb 078h,0b4h,0f0h,0f0h,0b4h,0c3h,05ah,008h,0d2h,0f0h,0d2h,0b4h,0f0h,00dh,0a5h,008h	; 082b  x.....Z.........
	defb 03ch,0f0h,0a5h,0f0h,0c3h,01eh,04bh,000h,00fh,03ch,03ch,01eh,00fh,02dh,0c2h,000h	; 083b  <.....K..<<..-..
	defb 003h,00fh,01eh,0e1h,00fh,03ch,086h,000h,000h,000h,007h,0f0h,087h,078h,00ch,000h	; 084b  .....<.......x..
	defb 000h,000h,003h,03ch,0c3h,0d2h,00eh,000h,000h,000h,000h,00fh,0f0h,0f0h,00fh,008h	; 085b  ...<............
	defb 000h,000h,000h,003h,0f0h,069h,078h,008h,000h,000h,000h,001h,069h,0d2h,0c3h,008h	; 086b  .....ix.....i...
	defb 000h,000h,000h,001h,03ch,069h,00eh,000h,000h,000h,000h,000h,03ch,087h,008h,000h	; 087b  ....<i......<...
	defb 000h,000h,000h,000h,01eh,096h,000h,000h,000h,000h,000h,000h,016h,087h,000h,000h	; 088b  ................
	defb 000h,000h,000h,000h,016h,0c3h,008h,000h,000h,000h,00fh,008h,012h,0d2h,00ch,000h	; 089b  ................
	defb 000h,001h,00fh,00fh,003h,0f0h,00ch,000h,000h,003h,078h,0c3h,00bh,0f0h,00dh,00ch	; 08ab  ..........x.....
	defb 000h,003h,0c3h,0f0h,00dh,0f0h,00fh,084h,000h,001h,01eh,05ah,087h,0e1h,016h,084h	; 08bb  ...........Z....
	defb 000h,001h,03ch,0b4h,0c3h,0e1h,078h,084h,000h,003h,0d2h,0a5h,0c3h,0d2h,0f0h,00ch	; 08cb  ..<...x.........
	defb 000h,003h,0f0h,069h,0d2h,0e1h,0c3h,008h,000h,001h,069h,0b4h,05ah,0f0h,00fh,000h	; 08db  ...i......i.Z...
	defb 000h,003h,0e1h,0d2h,0e1h,0e1h,00ch,000h,000h,001h,03ch,03ch,0a5h,0d2h,008h,000h	; 08eb  ..........<<....
	defb 000h,000h,03ch,01eh,0a5h,0e1h,008h,000h,000h,001h,00fh,0c3h,0c3h,0d2h,008h,000h	; 08fb  ..<.............
	defb 000h,003h,069h,069h,0d2h,0e1h,008h,000h,000h,016h,0f0h,069h,0d2h,0b4h,00ch,000h	; 090b  ..ii.......i....
	defb 000h,03ch,0f0h,0e1h,05ah,03ch,00ch,000h,000h,03ch,03ch,0d2h,01eh,069h,00eh,000h	; 091b  .<..Z<...<<..i..
	defb 000h,016h,0c3h,0b4h,01eh,05ah,0c3h,000h,000h,003h,0f0h,01eh,096h,0e1h,0a5h,008h	; 092b  .....Z..........
	defb 000h,003h,0b4h,096h,096h,0f0h,03ch,008h,000h,003h,096h,087h,0d2h,00fh,0e1h,008h	; 093b  ......<.........
	defb 000h,003h,0d2h,00fh,0c3h,078h,0c3h,008h,000h,003h,0d2h,087h,0b4h,0e1h,00fh,000h	; 094b  .....x..........
	defb 000h,003h,0a5h,087h,069h,00fh,086h,000h,000h,016h,0a5h,0c3h,0c3h,0f0h,086h,000h	; 095b  ....i...........
	defb 000h,016h,0a5h,0e1h,02dh,0e1h,086h,000h,000h,016h,0a5h,0e1h,069h,0a5h,086h,000h	; 096b  ....-.......i...
	defb 000h,016h,0a5h,0e1h,04bh,0a5h,086h,000h,000h,016h,0a5h,0e1h,00fh,0b4h,086h,000h	; 097b  ....K...........
	defb 000h,016h,0a5h,0c3h,00fh,096h,00ch,000h,000h,016h,0a5h,0c3h,00fh,0d2h,00ch,000h	; 098b  ................
	defb 000h,016h,0b4h,0c3h,00fh,0d2h,00ch,000h,000h,016h,0b4h,0e1h,00fh,0d2h,00ch,000h	; 099b  ................
	defb 000h,016h,0b4h,0e1h,01eh,0f0h,00eh,000h,000h,016h,0b4h,0e1h,01eh,0f0h,00eh,000h	; 09ab  ................
	defb 000h,016h,0b4h,069h,01eh,0f0h,087h,000h,000h,016h,0b4h,069h,01eh,0b4h,0c3h,000h	; 09bb  ...i.......i....
	defb 000h,01eh,0b4h,0a5h,01eh,0a5h,0c2h,000h,000h,03ch,0b4h,0a5h,01eh,0a5h,04ah,000h	; 09cb  .........<....J.
	defb 001h,069h,0f0h,0f0h,01eh,0a5h,04ah,000h,003h,0c3h,0e1h,0f0h,01eh,087h,04bh,000h	; 09db  .i....J.......K.
	defb 016h,0f0h,0e1h,0f0h,096h,00fh,069h,000h,016h,0b4h,096h,0e1h,096h,00fh,0e1h,000h	; 09eb  ......i.........
	defb 016h,05ah,0f0h,0d2h,01eh,087h,0e1h,000h,003h,0d2h,0f0h,03ch,01eh,0e1h,0e1h,000h	; 09fb  .Z.........<....
	defb 012h,087h,0e1h,069h,01eh,0e1h,0e1h,000h,001h,00fh,00fh,00fh,00fh,0f0h,0c2h,000h	; 0a0b  ...i............
	defb 011h,01bh,000h,000h,000h,000h,000h,007h,00ch,000h,000h,000h,000h,000h,000h,000h	; 0a1b  ................
	defb 000h,000h,000h,000h,000h,000h,007h,00bh,04bh,04bh,00fh,000h,000h,000h,000h,000h	; 0a2b  ........KK......
	defb 000h,000h,000h,000h,000h,000h,007h,00fh,02dh,0a5h,0a5h,05ah,00fh,00fh,00bh,00eh	; 0a3b  ........-..Z....
	defb 000h,000h,000h,000h,000h,000h,001h,00fh,05ah,05ah,05ah,04bh,0a5h,0a5h,087h,00fh	; 0a4b  ........ZZZK....
	defb 00fh,008h,000h,000h,000h,000h,000h,003h,03ch,02dh,0a5h,0b4h,0f0h,05ah,05ah,05ah	; 0a5b  ........<-...ZZZ
	defb 03ch,0f0h,00fh,008h,000h,000h,000h,000h,007h,0f0h,0c3h,0f0h,0f0h,0f0h,0f0h,0e1h	; 0a6b  <...............
	defb 0a5h,0f0h,0f0h,0c3h,00eh,000h,000h,000h,000h,01eh,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 0a7b  ................
	defb 0f0h,0f0h,03ch,03ch,0f0h,00fh,008h,000h,000h,00dh,02dh,0f0h,0f0h,0f0h,0f0h,0f0h	; 0a8b  ..<<......-.....
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0c3h,00fh,000h,000h,00fh,0d2h,078h,0f0h,0d2h,0e1h	; 0a9b  ............x...
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,00fh,00bh,00fh,0c3h,0b4h,078h,0c3h,0e1h	; 0aab  .............x..
	defb 0f0h,03ch,0f0h,0f0h,0d2h,0f0h,0f0h,0e1h,00fh,069h,00bh,0e1h,03ch,0b4h,069h,0f0h	; 0abb  .<.......i..<.i.
	defb 0e1h,0f0h,0f0h,0f0h,0f0h,0e1h,078h,0f0h,0c3h,001h,03ch,01ah,0d2h,00fh,03ch,04bh	; 0acb  ......x...<...<K
	defb 0f0h,0d2h,0f0h,0f0h,0f0h,0f0h,0b4h,078h,0f0h,0c2h,000h,012h,03ch,02dh,0c3h,069h	; 0adb  .......x....<-.i
	defb 0d2h,0f0h,0b4h,0f0h,0e1h,0f0h,0f0h,0d2h,078h,0f0h,0c3h,000h,003h,0c3h,00bh,03ch	; 0aeb  ........x......<
	defb 0d2h,0f0h,0e1h,03ch,0f0h,0d2h,0f0h,0f0h,0a5h,0b4h,0f0h,0e1h,008h,001h,00eh,000h	; 0afb  ...<............
	defb 00fh,03ch,0f0h,0c3h,03ch,0f0h,0b4h,0f0h,0f0h,0d2h,03ch,0f0h,0f0h,00ch,000h,000h	; 0b0b  .<..<.....<.....
	defb 000h,007h,03ch,0f0h,087h,078h,0e1h,0b4h,0e1h,0b4h,0a5h,078h,0f0h,0f0h,084h,000h	; 0b1b  ..<..x.....x....
	defb 000h,000h,000h,03ch,0f0h,087h,078h,05ah,01eh,05ah,05ah,04bh,0f0h,0f0h,0f0h,086h	; 0b2b  ...<..xZ.ZZK....
	defb 000h,000h,000h,000h,03ch,03ch,00fh,0f0h,0a5h,087h,0a5h,0a5h,087h,0a5h,0f0h,0f0h	; 0b3b  ....<<..........
	defb 0c2h,000h,000h,000h,000h,016h,0e1h,03ch,0f0h,0b4h,00fh,00fh,00fh,03ch,03ch,05ah	; 0b4b  .......<.....<<Z
	defb 05ah,0c3h,000h,000h,000h,000h,003h,0c3h,078h,0d2h,04bh,00ch,00fh,00fh,00fh,0c3h	; 0b5b  Z.......x.K.....
	defb 0a5h,02dh,0e1h,008h,000h,000h,000h,001h,00fh,0f0h,0e1h,00fh,000h,000h,000h,007h	; 0b6b  .-..............
	defb 03ch,00fh,0e1h,0b4h,00ch,000h,000h,003h,01ah,0c3h,0f0h,00fh,000h,000h,000h,000h	; 0b7b  <...............
	defb 000h,00fh,0f0h,03ch,03ch,087h,008h,000h,016h,0b4h,01eh,0e1h,008h,000h,000h,000h	; 0b8b  ...<<...........
	defb 000h,000h,001h,00fh,01eh,01eh,0f0h,00eh,000h,034h,0c3h,069h,0c3h,000h,000h,000h	; 0b9b  .........4.i....
	defb 000h,000h,000h,000h,000h,003h,0c3h,0f0h,0c2h,000h,034h,00dh,0f0h,00ch,000h,000h	; 0bab  ..........4.....
	defb 000h,000h,000h,000h,000h,000h,000h,00fh,069h,0c2h,000h,003h,00dh,0f0h,00ch,000h	; 0bbb  ........i.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,00fh,0c2h,000h,000h,001h,00fh,008h	; 0bcb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,00eh,000h,011h,01bh,000h	; 0bdb  ................
	defb 000h,000h,000h,000h,00eh,006h,00eh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0beb  ................
	defb 000h,000h,001h,008h,00fh,04bh,04bh,04bh,00ch,000h,000h,000h,000h,000h,000h,000h	; 0bfb  .....KKK........
	defb 000h,000h,000h,007h,00fh,02dh,0a5h,0a5h,0a5h,086h,007h,000h,000h,000h,000h,000h	; 0c0b  .....-..........
	defb 000h,000h,000h,000h,00fh,0c3h,0d2h,05ah,05ah,05ah,04bh,04bh,00fh,00fh,00ch,000h	; 0c1b  .......ZZZKK....
	defb 000h,000h,000h,000h,007h,03ch,0f0h,0f0h,03ch,0f0h,0f0h,0a5h,0a5h,0b4h,04bh,00fh	; 0c2b  .....<..<.....K.
	defb 000h,000h,000h,000h,000h,00fh,078h,0f0h,078h,0f0h,0f0h,0f0h,0d2h,05ah,04bh,096h	; 0c3b  ......x.x....ZK.
	defb 0c3h,00ch,000h,000h,000h,001h,069h,0f0h,0f0h,0b4h,0f0h,0f0h,0f0h,0f0h,0b4h,0f0h	; 0c4b  ......i.........
	defb 078h,0f0h,00fh,008h,000h,000h,00dh,0c3h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 0c5b  x...............
	defb 0f0h,0f0h,0f0h,0c3h,008h,000h,000h,00fh,096h,078h,0f0h,0d2h,0c3h,0f0h,0f0h,0f0h	; 0c6b  .........x......
	defb 0f0h,0f0h,0f0h,0c3h,0f0h,00ch,000h,000h,0c3h,0b4h,078h,0c3h,0e1h,0f0h,078h,0f0h	; 0c7b  ..........x...x.
	defb 0f0h,0f0h,0d2h,0f0h,00fh,03ch,086h,000h,00ch,03ch,0b4h,078h,078h,0e1h,0e1h,0b4h	; 0c8b  .....<...<.xx...
	defb 0f0h,0f0h,0d2h,03ch,0f0h,0c3h,01eh,086h,003h,00eh,00fh,02dh,0e1h,078h,0d2h,0d2h	; 0c9b  ...<.......-.x..
	defb 01eh,0f0h,0f0h,0e1h,0f0h,0f0h,0c3h,003h,087h,00fh,0c3h,0c3h,0d2h,0e1h,0f0h,0b4h	; 0cab  ................
	defb 0e1h,0b4h,0f0h,0f0h,0c3h,0f0h,0f0h,0e1h,00bh,0c3h,03ch,0e1h,03ch,096h,0f0h,0f0h	; 0cbb  ..........<.<...
	defb 01eh,0d2h,03ch,0f0h,0f0h,096h,0f0h,0f0h,0e1h,009h,03ch,0c3h,0f0h,00fh,03ch,0f0h	; 0ccb  ..<.......<...<.
	defb 0c3h,01eh,0e1h,03ch,0f0h,0f0h,05ah,0f0h,0f0h,0e1h,008h,00fh,00fh,03ch,003h,03ch	; 0cdb  ...<..Z......<.<
	defb 0f0h,087h,05ah,0d2h,03ch,0f0h,0e1h,0b4h,05ah,0f0h,0c3h,000h,003h,008h,00fh,000h	; 0ceb  ..Z.<...Z.......
	defb 03ch,0f0h,087h,096h,0e1h,01eh,0d2h,05ah,02dh,0a5h,0a5h,0c3h,008h,000h,000h,000h	; 0cfb  <......Z-.......
	defb 000h,03ch,0f0h,00fh,0b4h,0d2h,00fh,0a5h,0a5h,05ah,05ah,01eh,069h,008h,000h,000h	; 0d0b  .<.......ZZ.i...
	defb 000h,000h,03ch,03ch,00dh,0b4h,0e1h,087h,00fh,00fh,00dh,087h,0c3h,0a5h,008h,000h	; 0d1b  ..<<............
	defb 000h,000h,000h,016h,0e1h,01ah,0b4h,0f0h,00fh,00fh,00eh,001h,03ch,096h,0e1h,008h	; 0d2b  ............<...
	defb 000h,000h,000h,000h,003h,0c3h,016h,0b4h,0f0h,03ch,00eh,000h,00fh,0f0h,03ch,0e1h	; 0d3b  .........<....<.
	defb 008h,000h,000h,000h,000h,001h,00eh,016h,0b4h,0e1h,078h,0c3h,001h,03ch,0c3h,0f0h	; 0d4b  ..........x..<..
	defb 0c3h,000h,000h,000h,000h,000h,000h,000h,016h,096h,0c3h,0b4h,0c3h,003h,0e1h,03ch	; 0d5b  ...............<
	defb 0c3h,00eh,000h,000h,000h,000h,000h,000h,000h,007h,0c3h,0f0h,0d2h,00eh,003h,04bh	; 0d6b  ...............K
	defb 0d2h,087h,00ch,000h,000h,000h,000h,000h,000h,000h,003h,0e1h,0f0h,0c3h,00ch,016h	; 0d7b  ................
	defb 096h,0e1h,00ch,000h,000h,000h,000h,000h,000h,000h,000h,001h,03ch,078h,00eh,000h	; 0d8b  ............<x..
	defb 034h,0b4h,0e1h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,00fh,00ch	; 0d9b  4...............
	defb 000h,007h,00fh,00eh,000h,000h,000h,000h,000h,000h,007h,033h,000h,000h,000h,000h	; 0dab  ...........3....
	defb 000h,00fh,00eh,000h,000h,000h,000h,001h,078h,0c3h,000h,000h,000h,000h,003h,0e1h	; 0dbb  ........x.......
	defb 0e1h,000h,000h,000h,000h,003h,0f0h,069h,000h,000h,000h,000h,003h,0f0h,069h,000h	; 0dcb  .......i......i.
	defb 000h,000h,003h,01eh,02dh,0e1h,000h,000h,006h,007h,0c3h,0b4h,0c3h,000h,000h,02dh	; 0ddb  ....-..........-
	defb 034h,0d2h,04bh,00fh,000h,003h,078h,01eh,0e1h,00fh,00ch,000h,007h,0e1h,04bh,0a5h	; 0deb  4.K...x.......K.
	defb 00eh,000h,000h,02dh,096h,00eh,01eh,087h,000h,001h,069h,00fh,00ch,03ch,0e1h,00ch	; 0dfb  ...-......i..<..
	defb 003h,02dh,008h,000h,007h,0d2h,086h,016h,087h,001h,00ch,001h,03ch,0c3h,016h,086h	; 0e0b  .-..........<...
	defb 007h,00eh,001h,078h,0a5h,016h,0c3h,03ch,0c3h,000h,03ch,0c3h,003h,0e1h,078h,0e1h	; 0e1b  ...x...<..<...x.
	defb 00bh,03ch,086h,003h,0e1h,0b4h,069h,00fh,0f0h,086h,003h,0a5h,0f0h,0e1h,03ch,0f0h	; 0e2b  .<....i.......<.
	defb 00ch,003h,0c3h,087h,0e1h,04bh,0f0h,00ch,001h,05ah,0f0h,0d2h,05ah,0e1h,008h,000h	; 0e3b  .....K...Z..Z...
	defb 016h,00fh,0d2h,078h,0e1h,000h,000h,007h,0f0h,03ch,03ch,0c3h,000h,000h,016h,0f0h	; 0e4b  ...x.....<<.....
	defb 0e1h,01eh,086h,000h,000h,016h,0f0h,0e1h,00fh,00ch,000h,000h,016h,0e1h,0e1h,069h	; 0e5b  ...............i
	defb 00ch,000h,000h,016h,096h,0c3h,0f0h,00ch,000h,000h,003h,0f0h,096h,0f0h,00ch,000h	; 0e6b  ................
	defb 000h,003h,00fh,03ch,0e1h,00ch,000h,000h,003h,0b4h,0a5h,0c3h,086h,000h,000h,016h	; 0e7b  ...<............
	defb 078h,0b4h,01eh,00eh,000h,000h,016h,05ah,00fh,069h,04bh,000h,000h,016h,02dh,03ch	; 0e8b  x......Z.iK...-<
	defb 087h,0c3h,000h,000h,007h,087h,0c3h,03ch,0e1h,008h,000h,016h,0f0h,01eh,0f0h,0e1h	; 0e9b  .......<........
	defb 008h,000h,007h,00fh,078h,0f0h,0e1h,008h,000h,016h,0f0h,0f0h,0b4h,0e1h,008h,000h	; 0eab  ....x...........
	defb 016h,0f0h,0f0h,078h,087h,000h,001h,01eh,0f0h,0c3h,0f0h,069h,008h,007h,04bh,0f0h	; 0ebb  ...x.......i..K.
	defb 0f0h,0c3h,0e1h,008h,01eh,0f0h,03ch,0f0h,03ch,0e1h,008h,03ch,0f0h,01eh,0c3h,03ch	; 0ecb  ......<.<..<...<
	defb 087h,000h,05ah,0c3h,00bh,00fh,069h,00eh,000h,03ch,00fh,001h,00dh,069h,008h,000h	; 0edb  ..Z...i..<...i..
	defb 007h,04bh,000h,003h,0b4h,00ch,000h,003h,04bh,000h,001h,03ch,00eh,000h,000h,00fh	; 0eeb  .K......K..<....
	defb 008h,000h,007h,0c3h,000h,007h,078h,084h,000h,003h,069h,008h,01eh,069h,00ch,000h	; 0efb  ......x...i..i..
	defb 01eh,0a5h,008h,078h,087h,008h,001h,078h,087h,000h,069h,00eh,000h,001h,069h,00ch	; 0f0b  ...x...x..i...i.
	defb 000h,00ah,023h,000h,000h,000h,000h,000h,007h,00ch,000h,000h,000h,000h,000h,000h	; 0f1b  ..#.............
	defb 000h,000h,03ch,087h,000h,000h,000h,000h,000h,000h,000h,001h,078h,0e1h,008h,000h	; 0f2b  ..<.........x...
	defb 000h,000h,000h,000h,000h,003h,0b4h,078h,00ch,000h,000h,000h,000h,000h,000h,003h	; 0f3b  .......x........
	defb 0f0h,0f0h,086h,000h,000h,000h,000h,000h,000h,003h,0c3h,0f0h,086h,000h,000h,000h	; 0f4b  ................
	defb 000h,000h,000h,012h,0f0h,0d2h,087h,00ch,000h,000h,000h,000h,000h,012h,00fh,0d2h	; 0f5b  ................
	defb 087h,00eh,000h,000h,000h,000h,000h,003h,0f0h,03ch,096h,0c3h,000h,000h,000h,000h	; 0f6b  .........<......
	defb 000h,01eh,0f0h,0f0h,03ch,0e1h,008h,000h,000h,000h,001h,05ah,0e1h,0e1h,03ch,0e1h	; 0f7b  ....<......Z..<.
	defb 008h,000h,000h,000h,001h,0d2h,096h,0c3h,078h,069h,008h,000h,000h,000h,003h,0d2h	; 0f8b  ........xi......
	defb 0f0h,087h,0c3h,0e1h,008h,000h,000h,000h,016h,087h,0f0h,03ch,0e1h,087h,000h,000h	; 0f9b  ...........<....
	defb 000h,000h,034h,087h,00fh,05ah,0f0h,00eh,000h,000h,000h,000h,03ch,00fh,0c3h,0d2h	; 0fab  ..4..Z......<...
	defb 0e1h,00ch,000h,000h,000h,001h,03ch,096h,096h,0f0h,096h,00ch,000h,003h,00ch,003h	; 0fbb  ......<.........
	defb 0f0h,01eh,03ch,0e1h,03ch,084h,000h,007h,00eh,003h,0c3h,00fh,0d2h,087h,096h,0c2h	; 0fcb  ..<.<...........
	defb 000h,03ch,0c3h,001h,00fh,0b4h,0c3h,069h,00fh,0c3h,000h,078h,0e1h,00fh,078h,0b4h	; 0fdb  .<.....i...x..x.
	defb 0b4h,096h,0e1h,04bh,000h,069h,0c3h,03ch,03ch,0c3h,069h,03ch,0f0h,04bh,000h,05ah	; 0feb  ...K.i.<<.i<.K.Z
	defb 0b4h,0c3h,007h,02dh,0c3h,078h,0e1h,00eh,000h,05ah,0c3h,00fh,03ch,0c3h,087h,0a5h	; 0ffb  ...-.x...Z..<...
	defb 04bh,000h,000h,069h,0e1h,00dh,05ah,0e1h,00bh,0b4h,086h,000h,000h,03ch,0c3h,001h	; 100b  K..i..Z......<..
	defb 078h,087h,001h,0f0h,0c3h,000h,000h,007h,00eh,000h,01eh,069h,009h,03ch,0c3h,008h	; 101b  x..........i.<..
	defb 000h,003h,00ch,000h,007h,0f0h,008h,007h,096h,008h,000h,000h,000h,000h,000h,03ch	; 102b  ...............<
	defb 00ch,001h,03ch,00ch,000h,000h,000h,000h,001h,069h,084h,000h,034h,086h,000h,000h	; 103b  ..<......i..4...
	defb 000h,000h,003h,0f0h,084h,000h,03ch,04ah,000h,000h,000h,000h,016h,0e1h,00ch,001h	; 104b  ......<J........
	defb 078h,0c2h,000h,000h,000h,000h,03ch,0c3h,008h,003h,0f0h,086h,000h,000h,000h,000h	; 105b  x.....<.........
	defb 007h,00eh,000h,016h,0e1h,00ch,000h,000h,000h,000h,000h,000h,000h,007h,00fh,008h	; 106b  ................
	defb 000h,006h,028h,000h,000h,003h,0e1h,008h,000h,000h,000h,016h,0f0h,00ch,000h,000h	; 107b  ..(.............
	defb 000h,02dh,0c3h,087h,00ch,000h,003h,078h,0f0h,087h,00eh,000h,012h,03ch,0f0h,03ch	; 108b  .-.....x.....<.<
	defb 0c3h,000h,016h,0f0h,0e1h,078h,0e1h,000h,007h,0c3h,0e1h,078h,069h,000h,03ch,03ch	; 109b  .....x.....xi.<<
	defb 0c3h,03ch,0a5h,000h,078h,0f0h,0c3h,0d2h,0a5h,000h,02dh,0f0h,00fh,03ch,069h,000h	; 10ab  .<..x.....-..<i.
	defb 016h,0c3h,03ch,03ch,0c3h,007h,00bh,03ch,078h,087h,00eh,03ch,00fh,0c3h,0c3h,087h	; 10bb  ..<<...<x..<....
	defb 00ch,069h,0b4h,01eh,0d2h,086h,000h,078h,087h,03ch,0f0h,086h,000h,03ch,04bh,02dh	; 10cb  .i.....x.<...<K-
	defb 0f0h,00eh,000h,0c3h,0e1h,087h,0e1h,087h,000h,00fh,05ah,0f0h,0c3h,0c3h,000h,003h	; 10db  ..........Z.....
	defb 0b4h,0f0h,096h,0c3h,000h,016h,096h,0e1h,03ch,04bh,000h,016h,0c3h,00fh,03ch,04bh	; 10eb  ........<K....<K
	defb 000h,016h,0f0h,00fh,0e1h,0c3h,008h,016h,0f0h,0f0h,096h,0c3h,008h,007h,0f0h,0f0h	; 10fb  ................
	defb 0e1h,05ah,00ch,003h,01eh,0f0h,01eh,01eh,086h,000h,00fh,0c3h,0f0h,00fh,086h,000h	; 110b  .Z..............
	defb 016h,02dh,0d2h,00dh,04ah,000h,01eh,0e1h,0d2h,00ch,00eh,000h,03ch,04bh,0f0h,00ch	; 111b  .-..J.......<K..
	defb 000h,001h,02dh,0c3h,069h,008h,000h,001h,069h,087h,0b4h,086h,000h,000h,03ch,00dh	; 112b  ..-.i...i.....<.
	defb 078h,087h,000h,000h,03ch,008h,01eh,0d2h,00ch,00ch,00fh,00ch,007h,03ch,086h,00fh	; 113b  x...<........<..
	defb 03ch,00ch,000h,00fh,0c2h,0c3h,069h,008h,000h,003h,0c3h,0f0h,0a5h,008h,000h,016h	; 114b  <.....i.........
	defb 0a5h,03ch,0e1h,008h,000h,03ch,0e1h,007h,0c3h,000h,001h,078h,0c3h,001h,00eh,000h	; 115b  .<...<.....x....
	defb 001h,0f0h,00eh,006h,028h,000h,000h,003h,0e1h,008h,000h,000h,000h,016h,0f0h,00ch	; 116b  ....(...........
	defb 000h,000h,000h,02dh,0c3h,087h,00ch,000h,003h,078h,0f0h,087h,00eh,000h,012h,03ch	; 117b  ...-.....x.....<
	defb 0f0h,03ch,0c3h,000h,016h,0f0h,0e1h,078h,0e1h,000h,007h,0c3h,0e1h,078h,069h,000h	; 118b  .<.....x.....xi.
	defb 03ch,03ch,0c3h,03ch,0a5h,000h,078h,0f0h,0c3h,0d2h,0a5h,000h,02dh,0f0h,00fh,03ch	; 119b  <<.<..x.....-..<
	defb 069h,000h,016h,0c3h,03ch,03ch,0c3h,007h,00bh,03ch,078h,087h,00eh,03ch,00fh,0c3h	; 11ab  i...<<...<x..<..
	defb 0c3h,087h,00ch,069h,0b4h,01eh,0d2h,086h,000h,078h,087h,03ch,0f0h,086h,000h,03ch	; 11bb  ...i.....x.<...<
	defb 04bh,02dh,0f0h,00eh,000h,0c3h,0e1h,087h,0e1h,087h,000h,00fh,05ah,0f0h,0c3h,0c3h	; 11cb  K-..........Z...
	defb 000h,003h,0b4h,0f0h,096h,0c3h,000h,016h,096h,0e1h,03ch,04bh,000h,016h,0c3h,00fh	; 11db  ..........<K....
	defb 03ch,04bh,000h,012h,0f0h,0f0h,0e1h,0c3h,000h,003h,0f0h,0f0h,096h,0c3h,000h,001h	; 11eb  <K..............
	defb 078h,0f0h,0f0h,087h,000h,000h,007h,0f0h,087h,00eh,000h,000h,016h,069h,04bh,008h	; 11fb  x............iK.
	defb 000h,000h,016h,096h,087h,084h,000h,000h,03ch,0f0h,03ch,084h,000h,000h,02dh,0c3h	; 120b  ........<.<...-.
	defb 078h,00ch,000h,000h,02dh,087h,0a5h,00ch,000h,001h,05ah,00dh,078h,00fh,000h,000h	; 121b  x...-.....Z.x...
	defb 03ch,00ch,03ch,0c3h,008h,000h,03ch,00eh,007h,0f0h,00ch,000h,007h,00eh,003h,05ah	; 122b  <.<...<........Z
	defb 086h,00fh,034h,086h,000h,01eh,00fh,0c3h,078h,00ch,000h,003h,0c3h,0f0h,0d2h,00ch	; 123b  ..4.....x.......
	defb 000h,007h,0a5h,03ch,0e1h,008h,000h,03ch,0e1h,003h,0c3h,000h,001h,078h,086h,000h	; 124b  ...<...<.....x..
	defb 00eh,000h,001h,0f0h,008h,006h,028h,000h,000h,003h,0e1h,008h,000h,000h,000h,016h	; 125b  ......(.........
	defb 0f0h,00ch,000h,000h,000h,02dh,0c3h,087h,00ch,000h,003h,078h,0f0h,087h,00eh,000h	; 126b  .....-.....x....
	defb 012h,03ch,0f0h,03ch,0c3h,000h,016h,0f0h,0e1h,078h,0e1h,000h,007h,0c3h,0e1h,078h	; 127b  .<.<.....x.....x
	defb 069h,000h,03ch,03ch,0c3h,03ch,0a5h,000h,078h,0f0h,0c3h,0d2h,0a5h,000h,02dh,0f0h	; 128b  i.<<.<..x.....-.
	defb 00fh,03ch,069h,007h,01eh,0c3h,03ch,03ch,0c3h,00fh,00fh,03ch,078h,087h,00eh,03ch	; 129b  .<i...<<...<x..<
	defb 00fh,0c3h,0c3h,087h,00ch,069h,0b4h,01eh,0d2h,086h,000h,078h,087h,03ch,0f0h,086h	; 12ab  .....i.....x.<..
	defb 000h,03ch,04bh,02dh,0f0h,00eh,000h,0c3h,0e1h,087h,0e1h,087h,000h,00fh,05ah,0f0h	; 12bb  .<K-..........Z.
	defb 0c3h,0c3h,000h,007h,0b4h,0f0h,096h,0c3h,000h,016h,096h,0e1h,03ch,04bh,000h,016h	; 12cb  ............<K..
	defb 0c3h,00fh,03ch,04bh,000h,012h,0f0h,00fh,0e1h,0c3h,000h,003h,0f0h,0f0h,096h,0c3h	; 12db  ..<K............
	defb 000h,001h,078h,0f0h,0f0h,086h,000h,000h,00fh,078h,0c3h,00ch,000h,000h,003h,0b4h	; 12eb  ..x......x......
	defb 02dh,00ch,000h,000h,001h,04bh,0e1h,008h,000h,000h,001h,078h,0c3h,008h,000h,000h	; 12fb  -....K.....x....
	defb 001h,05ah,0a5h,008h,000h,000h,003h,0b4h,069h,008h,000h,000h,003h,0a5h,0a5h,008h	; 130b  .Z......i.......
	defb 000h,000h,003h,0e1h,0c3h,000h,000h,000h,003h,0e1h,0c3h,000h,000h,000h,003h,0c3h	; 131b  ................
	defb 087h,000h,000h,000h,003h,00fh,00fh,000h,000h,000h,016h,0a5h,0c3h,008h,000h,000h	; 132b  ................
	defb 03ch,0c3h,0e1h,008h,000h,001h,078h,01eh,0a5h,008h,000h,000h,00fh,078h,0c3h,000h	; 133b  <.....x......x..
	defb 000h,000h,007h,0f0h,00fh,000h,000h,00ah,018h,000h,000h,000h,000h,000h,007h,00eh	; 134b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,01eh,087h,000h,000h,000h,000h,000h,000h	; 135b  ................
	defb 000h,001h,078h,069h,008h,000h,000h,000h,000h,000h,000h,003h,0b4h,0b4h,00ch,000h	; 136b  ..xi............
	defb 000h,000h,000h,000h,000h,003h,05ah,078h,00ch,000h,000h,000h,000h,000h,000h,001h	; 137b  ......Zx........
	defb 00fh,00fh,008h,000h,000h,000h,000h,000h,000h,001h,03ch,096h,00ch,000h,000h,000h	; 138b  ..........<.....
	defb 000h,000h,000h,001h,0e1h,0e1h,086h,000h,000h,000h,000h,000h,000h,000h,078h,0d2h	; 139b  ..............x.
	defb 00eh,000h,000h,000h,000h,000h,000h,000h,016h,069h,00eh,000h,000h,000h,000h,000h	; 13ab  .........i......
	defb 000h,000h,034h,0b4h,00fh,000h,000h,000h,000h,000h,000h,000h,078h,03ch,0e1h,008h	; 13bb  ..4.........x<..
	defb 000h,000h,000h,000h,000h,000h,069h,003h,0f0h,00ch,000h,000h,000h,000h,000h,000h	; 13cb  ......i.........
	defb 006h,001h,03ch,087h,008h,000h,000h,000h,000h,000h,000h,003h,0c3h,0d2h,00ch,000h	; 13db  ..<.............
	defb 000h,000h,000h,000h,000h,012h,0f0h,0b4h,086h,000h,000h,000h,000h,000h,000h,016h	; 13eb  ................
	defb 0f0h,0b4h,0c3h,000h,000h,000h,000h,000h,000h,03ch,0b4h,0d2h,069h,000h,000h,000h	; 13fb  .........<..i...
	defb 000h,000h,000h,05ah,078h,0c3h,0e1h,000h,000h,000h,000h,000h,001h,03ch,03ch,03ch	; 140b  ...Zx........<<<
	defb 04bh,000h,000h,000h,000h,000h,001h,00fh,04bh,0f0h,086h,000h,000h,000h,000h,000h	; 141b  K.......K.......
	defb 003h,078h,03ch,0c3h,00ch,000h,000h,000h,000h,000h,003h,0e1h,0f0h,03ch,008h,000h	; 142b  .x<..........<..
	defb 000h,000h,000h,000h,003h,0c3h,0c3h,0e1h,000h,00ah,018h,000h,000h,000h,000h,000h	; 143b  ................
	defb 003h,00fh,000h,000h,000h,000h,000h,000h,000h,000h,007h,0c3h,008h,000h,000h,000h	; 144b  ................
	defb 000h,000h,000h,000h,03ch,0b4h,00ch,000h,000h,000h,000h,000h,000h,001h,05ah,0d2h	; 145b  ....<.........Z.
	defb 086h,000h,000h,000h,000h,000h,000h,001h,02dh,0b4h,086h,000h,000h,000h,000h,000h	; 146b  ........-.......
	defb 000h,000h,00fh,00fh,00ch,000h,000h,000h,000h,000h,000h,000h,01eh,0c3h,086h,000h	; 147b  ................
	defb 000h,000h,000h,000h,000h,000h,078h,078h,04bh,000h,000h,000h,000h,000h,000h,000h	; 148b  ......xxK.......
	defb 034h,0e1h,087h,000h,000h,000h,000h,000h,003h,00ch,003h,0b4h,00fh,000h,000h,000h	; 149b  4...............
	defb 000h,000h,00fh,084h,012h,0d2h,087h,008h,000h,000h,000h,003h,03ch,00ch,034h,096h	; 14ab  ............<.4.
	defb 0f0h,00ch,000h,000h,000h,00fh,0c3h,008h,034h,009h,078h,086h,000h,002h,003h,03ch	; 14bb  ........4.x....<
	defb 00fh,000h,003h,000h,03ch,0c3h,008h,025h,012h,0c3h,00fh,00fh,008h,001h,0c3h,0e1h	; 14cb  ....<..%........
	defb 00ch,04bh,02dh,00fh,00fh,00fh,00eh,001h,0f0h,0d2h,00eh,0f0h,0d2h,0f0h,0f0h,0f0h	; 14db  .K-.............
	defb 0e1h,00fh,078h,01eh,0c3h,04bh,02dh,00fh,00fh,00fh,00fh,0e1h,00fh,03ch,0c3h,025h	; 14eb  ..x..K-......<.%
	defb 01eh,0c3h,078h,0f0h,0d2h,0d2h,0e1h,0d2h,04bh,002h,003h,03ch,00fh,04bh,087h,0e1h	; 14fb  ..x.....K..<.K..
	defb 096h,0f0h,086h,000h,000h,00fh,0c3h,03ch,00fh,00fh,00fh,00fh,00ch,000h,000h,003h	; 150b  .......<........
	defb 03ch,00fh,008h,007h,03ch,0b4h,00ch,000h,000h,000h,00fh,084h,000h,000h,03ch,078h	; 151b  <...<.........<x
	defb 00ch,000h,000h,000h,003h,00ch,000h,000h,01eh,069h,00ch,007h,01eh,000h,000h,000h	; 152b  .........i......
	defb 000h,001h,00fh,008h,000h,000h,000h,000h,003h,0f0h,00ch,000h,000h,000h,000h,016h	; 153b  ................
	defb 0d2h,084h,000h,000h,000h,000h,016h,0e1h,084h,000h,000h,000h,000h,016h,0e1h,084h	; 154b  ................
	defb 000h,000h,000h,003h,016h,0d2h,084h,000h,001h,00ch,007h,04bh,0f0h,00ch,000h,003h	; 155b  ...........K....
	defb 04ah,078h,086h,00fh,008h,000h,016h,0c3h,03ch,086h,007h,000h,001h,01eh,03ch,01eh	; 156b  Jx......<.....<.
	defb 04bh,000h,000h,003h,069h,04bh,00fh,01eh,00ch,000h,016h,0f0h,03ch,0f0h,03ch,086h	; 157b  K...iK......<.<.
	defb 000h,03ch,0c3h,069h,05ah,096h,0c3h,000h,05ah,084h,034h,0b4h,009h,0e1h,000h,0b4h	; 158b  .<.iZ...Z.4.....
	defb 008h,00fh,00fh,085h,069h,008h,078h,008h,04bh,0e1h,0c0h,03ch,008h,069h,00ch,05ah	; 159b  ....i.x.K..<.i.Z
	defb 0c3h,048h,05ah,080h,03ch,086h,04bh,03ch,049h,078h,008h,016h,0c2h,069h,0c3h,085h	; 15ab  .HZ.<.K<Ix...i..
	defb 0e1h,008h,003h,0a5h,03ch,03ch,029h,0c3h,000h,001h,069h,0c3h,0c3h,069h,086h,000h	; 15bb  ....<<)...i..i..
	defb 000h,02dh,0e1h,00fh,0e1h,00eh,000h,000h,00fh,078h,01eh,0e1h,086h,000h,000h,02dh	; 15cb  .-.......x.....-
	defb 05ah,0b4h,05ah,084h,000h,000h,034h,03ch,0b4h,096h,00ch,000h,000h,016h,087h,0a5h	; 15db  Z.Z...4<........
	defb 04bh,008h,000h,000h,003h,02dh,00fh,0a5h,008h,000h,000h,010h,05ah,0b4h,04bh,000h	; 15eb  K....-......Z.K.
	defb 000h,000h,000h,00fh,00fh,086h,000h,000h,000h,000h,052h,0b4h,00ch,000h,000h,009h	; 15fb  ..........R.....
	defb 019h,000h,000h,000h,000h,000h,02dh,00fh,01eh,00ch,000h,000h,000h,000h,001h,04bh	; 160b  ......-........K
	defb 078h,00fh,086h,000h,000h,000h,000h,001h,04bh,0f0h,087h,086h,000h,000h,000h,000h	; 161b  x.......K.......
	defb 001h,05ah,02dh,05ah,00ch,000h,000h,000h,000h,001h,01eh,0f0h,0c3h,008h,000h,000h	; 162b  .Z-Z............
	defb 000h,000h,001h,00fh,00fh,02dh,008h,000h,000h,000h,000h,001h,04bh,078h,02dh,008h	; 163b  .....-......Kx-.
	defb 000h,000h,000h,000h,000h,05ah,0c3h,04bh,000h,000h,000h,000h,000h,006h,025h,03ch	; 164b  .....Z.K......%<
	defb 04bh,000h,000h,000h,000h,001h,00fh,025h,0c3h,087h,00ch,000h,000h,000h,007h,069h	; 165b  K......%.......i
	defb 01eh,03ch,01eh,086h,000h,000h,000h,01eh,0a5h,00fh,0c3h,03ch,0c2h,000h,000h,001h	; 166b  .<.........<....
	defb 04bh,0d2h,0c3h,03ch,0a5h,0c3h,000h,000h,003h,078h,00fh,0e1h,069h,078h,086h,000h	; 167b  K..<.....x..ix..
	defb 000h,003h,0f0h,04bh,0b4h,01eh,0f0h,00ch,003h,00ch,007h,0a5h,069h,069h,078h,0e1h	; 168b  ...K........iix.
	defb 008h,007h,00eh,016h,04ah,03ch,01eh,0f0h,087h,008h,03ch,0c3h,03ch,084h,007h,078h	; 169b  ....J<....<.<..x
	defb 0d2h,04bh,000h,078h,0e1h,03ch,009h,01eh,0f0h,0e1h,086h,000h,069h,0e1h,00fh,01eh	; 16ab  .K.x.<......i...
	defb 0b4h,0e1h,01eh,084h,000h,05ah,0e1h,03ch,078h,096h,096h,05ah,008h,000h,05ah,0e1h	; 16bb  .....Z.<x..Z..Z.
	defb 0b4h,069h,00fh,00fh,00fh,000h,000h,069h,0e1h,01eh,086h,000h,000h,000h,000h,000h	; 16cb  .i.....i........
	defb 03ch,0c3h,00bh,00ch,000h,000h,000h,000h,000h,007h,00eh,000h,000h,000h,000h,000h	; 16db  <...............
	defb 000h,000h,002h,004h,007h,008h,03ch,00ch,03ch,00ch,007h,008h,003h,008h,000h,00fh	; 16eb  ......<.<.......
	defb 000h,003h,069h,00ch,007h,0f0h,00eh,016h,0b4h,086h,016h,0d2h,086h,007h,0b4h,00eh	; 16fb  ..i.............
	defb 003h,069h,00ch,000h,00fh,000h,004h,00fh,016h,01eh,00fh,000h,016h,01eh,02dh,00ch	; 170b  .i............-.
	defb 02dh,02dh,02dh,086h,02dh,01eh,04bh,086h,016h,01eh,05ah,00ch,003h,087h,096h,00ch	; 171b  ---.-.K...Z.....
	defb 001h,078h,0e1h,008h,003h,069h,078h,00ch,007h,0b4h,0b4h,086h,016h,078h,0b4h,086h	; 172b  .x...ix......x..
	defb 007h,0b4h,0b4h,086h,016h,05ah,078h,086h,003h,0b4h,0f0h,00ch,001h,05ah,0e1h,008h	; 173b  .....Zx......Z..
	defb 000h,00fh,00fh,000h,005h,018h,001h,084h,000h,002h,000h,001h,084h,008h,025h,000h	; 174b  ..............%.
	defb 003h,04bh,086h,025h,000h,025h,04ah,02dh,025h,008h,003h,0c2h,00ah,02dh,080h,001h	; 175b  .K.%.%J-%....-..
	defb 087h,085h,087h,080h,003h,0c3h,087h,086h,008h,025h,04bh,0a5h,02dh,000h,025h,00dh	; 176b  .........%K.-.%.
	defb 0a5h,02dh,000h,003h,085h,0a5h,0a5h,000h,001h,085h,0a5h,0a5h,000h,001h,0c3h,0a5h	; 177b  .-..............
	defb 087h,000h,001h,069h,0e1h,086h,000h,003h,0e1h,0c3h,0c3h,000h,016h,0f0h,0d2h,0e1h	; 178b  ...i............
	defb 008h,03ch,069h,0e1h,0f0h,008h,01eh,0d2h,0f0h,078h,008h,02dh,0f0h,0f0h,078h,008h	; 179b  .<i......x.-..x.
	defb 01eh,05ah,0f0h,078h,008h,02dh,0a5h,0f0h,078h,008h,016h,05ah,0e1h,0e1h,008h,003h	; 17ab  .Z.x.-..x..Z....
	defb 0a5h,0b4h,0c3h,000h,001h,05ah,05ah,086h,000h,000h,00fh,00fh,00ch,000h,004h,009h	; 17bb  .....ZZ.........
	defb 007h,02dh,00fh,008h,034h,02dh,03ch,008h,007h,05ah,087h,00ch,00fh,0f0h,0c3h,00ch	; 17cb  .-..4-<..Z......
	defb 0d2h,0f0h,0e1h,0c2h,00fh,0f0h,0c3h,00ch,007h,069h,087h,008h,034h,01eh,03ch,008h	; 17db  .........i..4.<.
	defb 003h,01eh,00fh,000h,006h,014h,000h,001h,00eh,000h,000h,000h,000h,003h,0c3h,000h	; 17eb  ................
	defb 008h,000h,000h,001h,02dh,00fh,00ch,000h,003h,008h,02dh,00fh,086h,000h,007h,00fh	; 17fb  ....-.....-.....
	defb 078h,0e1h,00fh,008h,03ch,087h,0e1h,0f0h,03ch,00ch,007h,0f0h,0d2h,078h,0c3h,008h	; 180b  x...<...<....x..
	defb 003h,03ch,0b4h,078h,0c3h,000h,003h,03ch,03ch,03ch,00fh,003h,00fh,0c3h,0f0h,0c3h	; 181b  .<.x...<<<......
	defb 0c3h,00fh,03ch,0b4h,0f0h,0f0h,078h,03ch,0f0h,0c3h,0f0h,0c3h,0f0h,0c3h,00fh,0e1h	; 182b  ..<...x<........
	defb 0f0h,0f0h,069h,00fh,00fh,02dh,0c3h,00fh,0c3h,00ch,003h,02dh,0b4h,0f0h,0c3h,00ch	; 183b  ..i..-.....-....
	defb 007h,0f0h,078h,0f0h,0e1h,00eh,03ch,00fh,0f0h,0c3h,01eh,0c3h,007h,00fh,0d2h,00fh	; 184b  ..x...<.........
	defb 00fh,00eh,003h,00fh,096h,00fh,001h,00ch,000h,001h,00fh,0c3h,000h,000h,006h,014h	; 185b  ................
	defb 000h,000h,03ch,00fh,008h,000h,003h,008h,00fh,096h,00fh,00ch,007h,00fh,00fh,0b4h	; 186b  ..<.............
	defb 00fh,00eh,03ch,087h,03ch,0f0h,00fh,0c3h,007h,078h,0e1h,0e1h,0f0h,00eh,003h,03ch	; 187b  ..<.<....x.....<
	defb 0d2h,05ah,04bh,00ch,003h,03ch,03ch,03ch,04bh,00fh,00fh,069h,0f0h,0f0h,078h,00fh	; 188b  .ZK..<<<K..i..x.
	defb 03ch,0f0h,03ch,0f0h,03ch,0f0h,0c3h,0e1h,0f0h,0f0h,0d2h,0c3h,00fh,03ch,03ch,0f0h	; 189b  <.<.<........<<.
	defb 03ch,00fh,00ch,00fh,0c3h,0c3h,0c3h,00ch,000h,03ch,0e1h,096h,0c3h,00ch,001h,03ch	; 18ab  <........<.....<
	defb 0e1h,078h,0f0h,00eh,003h,0c3h,0f0h,0f0h,01eh,0c3h,001h,00fh,078h,0e1h,00fh,00eh	; 18bb  .x..........x...
	defb 000h,016h,00fh,04bh,001h,00ch,000h,003h,00fh,04bh,008h,000h,000h,001h,000h,03ch	; 18cb  ...K.....K.....<
	defb 00ch,000h,000h,000h,000h,007h,008h,000h,008h,020h,000h,000h,03ch,00fh,0c3h,03ch	; 18db  ......... ..<..<
	defb 0c3h,000h,000h,003h,00fh,078h,0f0h,03ch,00ch,000h,000h,01eh,087h,0f0h,0f0h,087h	; 18eb  .....x.<........
	defb 0c3h,000h,000h,01eh,0c3h,0b4h,0b4h,0b4h,0b4h,00ch,000h,00fh,0c3h,0b4h,0d2h,087h	; 18fb  ................
	defb 0d2h,00ch,003h,0c3h,01eh,0d2h,0d2h,00fh,03ch,00ch,01eh,0e1h,01eh,0f0h,0d2h,00fh	; 190b  ........<.......
	defb 00fh,000h,01eh,0c3h,01eh,0f0h,0a5h,00fh,00fh,00ch,00fh,087h,00fh,0f0h,04bh,00fh	; 191b  ..............K.
	defb 00fh,0c3h,0c3h,00fh,00fh,03ch,0c3h,00fh,01eh,0c3h,0f0h,00fh,00fh,00fh,00fh,00fh	; 192b  .....<..........
	defb 02dh,087h,0b4h,00fh,02dh,00fh,03ch,00fh,05ah,00ch,00fh,00fh,078h,0f0h,0e1h,00fh	; 193b  -...-.<.Z...x...
	defb 069h,00ch,03ch,087h,0c3h,0c3h,0c3h,00fh,00fh,000h,03ch,04bh,04bh,03ch,04bh,00fh	; 194b  i.<.......<KK<K.
	defb 00fh,000h,003h,0c3h,00fh,00fh,01eh,00fh,04bh,00ch,000h,00fh,01eh,0c3h,03ch,087h	; 195b  ........K.....<.
	defb 0b4h,00fh,003h,00fh,03ch,0e1h,02dh,0c3h,0d2h,0c3h,01eh,0c3h,00fh,0b4h,03ch,04bh	; 196b  ....<.-.......<K
	defb 03ch,00fh,03ch,087h,007h,05ah,0a5h,0c3h,00fh,00eh,007h,00eh,003h,03ch,01eh,087h	; 197b  <.<..Z.......<..
	defb 00bh,000h,003h,00ch,000h,007h,00fh,00fh,000h,000h,000h,000h,000h,00fh,00fh,00fh	; 198b  ................
	defb 00ch,000h,000h,000h,001h,03ch,00fh,01eh,087h,000h,000h,000h,003h,0d2h,087h,03ch	; 199b  .....<.........<
	defb 0c3h,000h,000h,000h,001h,0b4h,00fh,00fh,0b4h,00ch,000h,000h,003h,0b4h,00fh,007h	; 19ab  ................
	defb 05ah,00ch,000h,000h,003h,0c3h,00ch,003h,00fh,00ch,000h,000h,003h,00fh,00ch,000h	; 19bb  Z...............
	defb 00fh,0c3h,000h,000h,007h,0f0h,00eh,000h,03ch,0c3h,000h,000h,016h,096h,0c3h,001h	; 19cb  ........<.......
	defb 04bh,087h,000h,000h,003h,0e1h,0c2h,001h,0d2h,00ch,081h,000h,000h,0eah,019h,00ch	; 19db  K...............
	defb 000h,000h,0efh,019h,008h,018h,04bh,00ch,030h,0f0h,0c0h,003h,003h,0c3h,0f0h,087h	; 19eb  ......K.0.......
	defb 0f0h,00fh,03ch,01eh,01eh,069h,0c3h,0c3h,0d2h,0c3h,03ch,02dh,0c3h,0c3h,03ch,04bh	; 19fb  ..<..i....<-..<K
	defb 0d2h,0f0h,0f0h,03ch,069h,03ch,00fh,0c3h,069h,0e1h,0e1h,01eh,087h,078h,04bh,00fh	; 1a0b  ...<i<..i....xK.
	defb 03ch,0e1h,0c3h,00fh,00fh,03ch,0f0h,00fh,03ch,0d2h,0c3h,00fh,02dh,087h,0e1h,00fh	; 1a1b  <....<..<...-...
	defb 00fh,0f0h,00fh,00fh,05ah,0c3h,00fh,00fh,03ch,00fh,02dh,00fh,0f0h,00eh,03ch,087h	; 1a2b  ....Z...<.-...<.
	defb 0c3h,0f0h,0f0h,00fh,00fh,008h,03ch,0c3h,00fh,03ch,0c3h,00fh,00fh,008h,007h,0c3h	; 1a3b  ......<..<......
	defb 03ch,0c3h,03ch,00fh,0c3h,00ch,007h,00fh,03ch,078h,03ch,087h,0f0h,00ch,01eh,087h	; 1a4b  <.<.....<x<.....
	defb 01eh,0b4h,096h,0c3h,078h,086h,03ch,0c3h,007h,0c3h,0c3h,0c3h,03ch,00ch,007h,00eh	; 1a5b  ....x.<.....<...
	defb 003h,03ch,0c3h,0e1h,00fh,008h,003h,00ch,000h,00fh,00fh,04bh,087h,008h,000h,000h	; 1a6b  .<.........K....
	defb 000h,03ch,0e1h,00fh,0c3h,00ch,000h,000h,003h,0c3h,0f0h,03ch,0f0h,00eh,000h,000h	; 1a7b  .<.........<....
	defb 003h,0f0h,00fh,00fh,0f0h,00eh,000h,000h,003h,00fh,00fh,00fh,00fh,0c3h,000h,000h	; 1a8b  ................
	defb 00fh,0f0h,00fh,00fh,03ch,0c3h,000h,000h,01eh,0b4h,087h,00fh,069h,087h,000h,000h	; 1a9b  ....<.......i...
	defb 003h,0f0h,0c3h,00fh,0f0h,00ch,081h,000h,000h,0b6h,01ah,018h,000h,000h,0bbh,01ah	; 1aab  ................
	defb 008h,010h,000h,000h,003h,078h,0f0h,086h,00fh,000h,000h,001h,01eh,0c3h,00fh,0e1h	; 1abb  .....x..........
	defb 03ch,00ch,000h,003h,01eh,078h,00fh,0e1h,02dh,086h,000h,01eh,0d2h,078h,0f0h,0e1h	; 1acb  <....x..-....x..
	defb 03ch,086h,003h,03ch,0c3h,0b4h,0d2h,0c3h,03ch,00fh,00fh,0f0h,087h,078h,0d2h,087h	; 1adb  <..<....<....x..
	defb 087h,04bh,03ch,02dh,00fh,078h,03ch,01eh,0c3h,0e1h,069h,0c3h,0c3h,03ch,0e1h,03ch	; 1aeb  .K<-.x<...i..<.<
	defb 0c3h,0a5h,078h,01eh,0f0h,00fh,00fh,0d2h,0c3h,0a5h,00fh,01eh,096h,0c3h,01eh,0d2h	; 1afb  ..x.............
	defb 096h,04bh,078h,00fh,069h,0c3h,01eh,0b4h,03ch,00fh,03ch,02dh,01eh,0c3h,0c3h,0c3h	; 1b0b  .Kx.i...<.<-....
	defb 00fh,00fh,007h,078h,087h,03ch,02dh,00fh,0c3h,00fh,003h,00fh,00fh,069h,0e1h,03ch	; 1b1b  ...x.<-......i.<
	defb 0e1h,00fh,000h,003h,0e1h,03ch,00fh,03ch,00fh,00fh,000h,012h,0f0h,00fh,00fh,00fh	; 1b2b  .....<.<........
	defb 00bh,00fh,002h,008h,087h,00eh,04bh,0e1h,03ch,0f0h,078h,03ch,034h,0b4h,043h,0c3h	; 1b3b  ......K.<.x<4.C.
	defb 016h,03ch,021h,007h,007h,021h,000h,000h,000h,00fh,000h,000h,000h,000h,003h,003h	; 1b4b  .<!..!..........
	defb 0f0h,00ch,000h,000h,000h,00fh,01eh,0f0h,0c3h,000h,000h,003h,0f0h,087h,078h,069h	; 1b5b  ..............xi
	defb 008h,000h,01eh,0c3h,0c3h,00fh,0a5h,008h,000h,003h,03ch,069h,01eh,04bh,000h,000h	; 1b6b  ..........<i.K..
	defb 003h,05ah,02dh,00fh,03ch,00ch,000h,003h,02dh,0a5h,01eh,0f0h,0c3h,000h,003h,00fh	; 1b7b  .Z-.<...-.......
	defb 0c3h,02dh,0b4h,03ch,008h,03ch,0c3h,00ch,01eh,05ah,0f0h,008h,078h,03ch,00ch,0c3h	; 1b8b  .-.<.<...Z..x<..
	defb 0a5h,0e1h,008h,04bh,0f0h,00ch,00ch,05ah,04bh,000h,03ch,02dh,087h,000h,003h,00ch	; 1b9b  ...K...ZK.<-....
	defb 000h,00fh,05ah,00fh,000h,00fh,000h,000h,003h,0a5h,00fh,003h,0f0h,00ch,000h,003h	; 1bab  ..Z.............
	defb 00fh,03ch,03ch,0f0h,0c3h,000h,003h,00fh,069h,03ch,0f0h,0f0h,008h,03ch,0c3h,00fh	; 1bbb  .<<.....i<...<..
	defb 0c3h,0c3h,078h,008h,069h,0f0h,00ch,03ch,03ch,03ch,008h,078h,078h,087h,003h,03ch	; 1bcb  ..x.i..<<<.xx..<
	defb 0c3h,000h,069h,0a5h,0c3h,00ch,00fh,00ch,000h,03ch,0f0h,0c3h,00fh,003h,000h,000h	; 1bdb  ..i......<......
	defb 003h,03ch,087h,078h,00fh,00ch,000h,000h,003h,0c3h,0f0h,0f0h,00eh,000h,000h,000h	; 1beb  .<.x............
	defb 00fh,05ah,078h,0c3h,000h,000h,00fh,087h,02dh,0a5h,0e1h,008h,003h,0f0h,05ah,05ah	; 1bfb  .Zx.....-.....ZZ
	defb 05ah,0f0h,008h,016h,069h,0a5h,02dh,0a5h,0f0h,008h,003h,0f0h,04bh,01eh,05ah,03ch	; 1c0b  Z...i.-.....K.Z<
	defb 008h,000h,0c3h,0b4h,00fh,02dh,0c3h,000h,000h,03ch,0c3h,096h,087h,00ch,000h,000h	; 1c1b  .....-...<......
	defb 003h,00ch,00fh,0c3h,0c3h,000h,000h,000h,000h,000h,00ch,00ch,000h,006h,01ah,000h	; 1c2b  ................
	defb 000h,000h,003h,00ch,000h,000h,000h,00ch,03ch,0c3h,000h,000h,003h,0c3h,01eh,0e1h	; 1c3b  ........<.......
	defb 00ch,000h,02dh,069h,00fh,0c3h,00ch,003h,003h,00fh,003h,00fh,000h,03ch,00ch,00fh	; 1c4b  ..-i.........<..
	defb 003h,00ch,000h,003h,00fh,0b4h,03ch,003h,000h,003h,0c0h,00fh,0c3h,03ch,00ch,01eh	; 1c5b  ......<......<..
	defb 0e1h,00ch,00fh,078h,087h,03ch,04bh,00ch,00ch,01eh,0c2h,003h,0a5h,003h,0c3h,007h	; 1c6b  ...x.<K.........
	defb 00ch,003h,04bh,00fh,00fh,003h,008h,03ch,00fh,02dh,03ch,01eh,00ch,003h,00fh,0c3h	; 1c7b  ..K....<.-<.....
	defb 003h,034h,000h,003h,0c3h,04ah,000h,078h,00ch,01eh,0e1h,00fh,003h,0e1h,00fh,03ch	; 1c8b  .4...J.x.......<
	defb 078h,00fh,000h,00fh,00ch,003h,0c3h,00eh,000h,003h,000h,000h,00fh,00eh,00ch,000h	; 1c9b  x...............
	defb 000h,000h,003h,00fh,0c3h,003h,000h,000h,003h,00ch,03ch,03ch,00ch,000h,02dh,087h	; 1cab  ..........<<..-.
	defb 003h,00fh,0c3h,003h,05ah,069h,01eh,0c3h,00ch,000h,02dh,0c3h,01eh,069h,00ch,000h	; 1cbb  ....Zi....-..i..
	defb 003h,00fh,003h,087h,00ch,000h,000h,00ch,000h,00fh,000h,006h,01ah,000h,000h,000h	; 1ccb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,006h,000h,000h,000h,000h,001h	; 1cdb  ................
	defb 04bh,008h,000h,000h,000h,000h,006h,000h,000h,000h,000h,001h,008h,000h,000h,006h	; 1ceb  K...............
	defb 000h,007h,086h,000h,001h,02dh,008h,001h,00eh,000h,007h,0d2h,008h,001h,04bh,00eh	; 1cfb  .....-........K.
	defb 001h,069h,008h,000h,007h,02dh,008h,006h,000h,000h,001h,04bh,009h,02dh,008h,000h	; 1d0b  .i...-.....K.-..
	defb 006h,006h,000h,006h,000h,001h,069h,008h,000h,000h,000h,000h,006h,001h,008h,000h	; 1d1b  ......i.........
	defb 000h,001h,008h,007h,086h,006h,000h,016h,00eh,001h,04bh,02dh,008h,001h,008h,000h	; 1d2b  ..........K-....
	defb 006h,006h,000h,000h,001h,008h,000h,006h,000h,000h,007h,086h,001h,04bh,008h,000h	; 1d3b  .............K..
	defb 007h,00eh,001h,00eh,000h,001h,04bh,02dh,01eh,086h,000h,000h,006h,007h,03ch,0c3h	; 1d4b  ......K-......<.
	defb 008h,000h,000h,001h,078h,00eh,000h,000h,006h,000h,007h,008h,000h,001h,04bh,008h	; 1d5b  ....x.........K.
	defb 007h,086h,000h,000h,006h,000h,001h,008h,000h,00bh,00ch,000h,000h,000h,000h,000h	; 1d6b  ................
	defb 000h,007h,00fh,00fh,00ch,000h,000h,000h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,0c2h	; 1d7b  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,0f0h,0d2h,03ch,04bh,00fh,00fh,00fh,03ch,0f0h	; 1d8b  .........<K...<.
	defb 0f0h,0f0h,0e1h,03ch,0c3h,04bh,0f0h,01eh,0d2h,0f0h,01eh,03ch,0f0h,087h,078h,00fh	; 1d9b  ...<.K.....<..x.
	defb 05ah,00fh,03ch,03ch,0c3h,03ch,0c3h,02dh,00fh,03ch,00fh,0c3h,0f0h,01eh,0f0h,0f0h	; 1dab  Z.<<.<.-.<......
	defb 0c3h,0f0h,0c3h,00fh,01eh,0c3h,04bh,00fh,04bh,00fh,03ch,0f0h,087h,0f0h,087h,0c3h	; 1dbb  ......K.K.<.....
	defb 0f0h,00fh,0f0h,04bh,00fh,00fh,00fh,00fh,00fh,0f0h,0f0h,03ch,0d2h,00fh,03ch,0c3h	; 1dcb  ...K.......<..<.
	defb 00fh,0f0h,00fh,00fh,00fh,00fh,00fh,0c3h,0f0h,00fh,03ch,0f0h,00fh,0f0h,0c3h,00fh	; 1ddb  ..........<.....
	defb 0f0h,0f0h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,03ch,0f0h,00fh,00fh,001h,00fh,008h	; 1deb  .........<......
	defb 00fh,000h,000h,000h,000h,000h,001h,01eh,0a5h,000h,000h,000h,000h,000h,003h,069h	; 1dfb  ...............i
	defb 0d2h,000h,000h,000h,000h,000h,01eh,0e1h,0a5h,000h,000h,000h,000h,001h,069h,0d2h	; 1e0b  ..............i.
	defb 0c3h,000h,000h,000h,000h,007h,0d2h,0b4h,086h,000h,003h,008h,000h,03ch,0a5h,0f0h	; 1e1b  .............<..
	defb 00fh,00ch,03ch,084h,001h,078h,0b4h,0c3h,0f0h,086h,05ah,0c3h,001h,0f0h,0f0h,0b4h	; 1e2b  ..<..x....Z.....
	defb 0c3h,04bh,0f0h,0e1h,01eh,0d2h,0f0h,078h,086h,02dh,03ch,0f0h,0c3h,0c3h,0e1h,0f0h	; 1e3b  .K.....x.-<.....
	defb 00ch,0c2h,003h,0f0h,0e1h,0f0h,096h,0c3h,008h,02dh,001h,03ch,0f0h,078h,078h,087h	; 1e4b  .........-.<.xx.
	defb 000h,002h,000h,007h,078h,087h,0f0h,00eh,000h,000h,000h,001h,01eh,0f0h,0c3h,00ch	; 1e5b  ....x...........
	defb 000h,000h,000h,000h,007h,00fh,00fh,000h,000h,008h,00fh,000h,000h,000h,000h,000h	; 1e6b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h	; 1e7b  ................
	defb 008h,00fh,00fh,003h,00bh,00eh,001h,00fh,00dh,00fh,0c3h,034h,01eh,0c3h,00fh,0f0h	; 1e8b  ...........4....
	defb 0c3h,0f0h,0f0h,04bh,02dh,0e1h,03ch,0f0h,0b4h,0f0h,0c3h,02dh,078h,0f0h,0e1h,01eh	; 1e9b  ...K-.<....-x...
	defb 0c3h,0f0h,00ch,01eh,01eh,0f0h,0c3h,0c3h,0f0h,0c3h,00eh,069h,00fh,078h,096h,0f0h	; 1eab  ...........i.x..
	defb 00fh,087h,00fh,01eh,009h,00fh,0b4h,078h,0e1h,078h,0f0h,003h,008h,001h,03ch,03ch	; 1ebb  .......x.x....<<
	defb 0f0h,096h,087h,000h,000h,000h,016h,0d2h,0b4h,0e1h,00eh,000h,000h,000h,007h,0f0h	; 1ecb  ................
	defb 0c3h,0c3h,008h,000h,000h,000h,003h,03ch,0f0h,00eh,000h,000h,000h,000h,001h,00fh	; 1edb  .......<........
	defb 00fh,00ch,000h,008h,010h,000h,00ch,003h,000h,000h,000h,00ch,000h,003h,0c3h,03ch	; 1eeb  ...............<
	defb 00ch,000h,003h,0c3h,000h,016h,087h,04bh,0c3h,000h,00fh,02dh,008h,016h,00fh,0f0h	; 1efb  .......K...-....
	defb 00fh,00fh,00fh,04bh,000h,00fh,0f0h,087h,03ch,0f0h,0f0h,086h,000h,01eh,0f0h,04bh	; 1f0b  ...K....<......K
	defb 0f0h,0f0h,0f0h,0c3h,000h,0d2h,078h,096h,087h,0f0h,069h,0e1h,008h,0f0h,0f0h,0d2h	; 1f1b  ......x...i.....
	defb 078h,069h,0b4h,078h,00ch,078h,0f0h,0d2h,0f0h,0d2h,03ch,078h,00ch,03ch,078h,0b4h	; 1f2b  xi.x.x....<x.<x.
	defb 0f0h,069h,0b4h,0f0h,084h,007h,0f0h,078h,0e1h,0d2h,078h,0c3h,086h,007h,00fh,078h	; 1f3b  .i.....x..x....x
	defb 05ah,02dh,00fh,0f0h,04ah,03ch,00fh,0e1h,0a5h,087h,025h,01eh,0c3h,0e1h,01eh,0e1h	; 1f4b  Z-..J<....%.....
	defb 00fh,00ch,016h,087h,0c3h,0c3h,078h,087h,000h,000h,001h,0c3h,0f0h,00fh,078h,00ch	; 1f5b  ......x.......x.
	defb 000h,000h,000h,00ch,03ch,008h,010h,003h,0c3h,02dh,000h,000h,000h,003h,000h,016h	; 1f6b  ....<....-......
	defb 087h,05ah,00ch,000h,00fh,003h,008h,01eh,00fh,0f0h,00fh,00fh,0f0h,03ch,00ch,00fh	; 1f7b  .Z...........<..
	defb 0f0h,087h,078h,0f0h,0f0h,087h,086h,01eh,0f0h,04bh,0e1h,078h,0d2h,0c3h,00ch,0d2h	; 1f8b  ..x......K.x....
	defb 078h,087h,0d2h,0b4h,0e1h,0e1h,000h,0f0h,0f0h,0d2h,078h,0e1h,0e1h,0e1h,000h,078h	; 1f9b  x.........x....x
	defb 0f0h,0d2h,078h,0b4h,069h,0e1h,000h,03ch,078h,0a5h,0f0h,0d2h,078h,0e1h,000h,007h	; 1fab  ..x.i..<x...x...
	defb 0f0h,03ch,0e1h,0a5h,03ch,0e1h,000h,000h,00fh,03ch,05ah,04bh,01ah,0e1h,000h,000h	; 1fbb  .<..<....<ZK....
	defb 03ch,02dh,0c3h,00eh,003h,0c3h,000h,003h,04bh,078h,087h,008h,03ch,086h,000h,003h	; 1fcb  <-......Kx..<...
	defb 069h,078h,00fh,001h,078h,00ch,000h,000h,03ch,03ch,0b4h,009h,069h,008h,000h,000h	; 1fdb  ix..x...<<..i...
	defb 003h,012h,0f0h,008h,00fh,000h,000h,009h,016h,000h,000h,000h,003h,00fh,00fh,000h	; 1feb  ................
	defb 000h,000h,000h,000h,000h,03ch,0f0h,0f0h,00ch,000h,000h,000h,000h,003h,0c3h,0e1h	; 1ffb  .....<..........
	defb 078h,0c3h,00ch,000h,000h,000h,01eh,0b4h,0f0h,00fh,0f0h,0c3h,00ch,000h,000h,03ch	; 200b  x..............<
	defb 0f0h,0f0h,01eh,0f0h,0f0h,0c3h,000h,003h,078h,0c3h,0f0h,0d2h,0f0h,0c3h,0f0h,000h	; 201b  ........x.......
	defb 003h,0f0h,087h,03ch,0f0h,0f0h,0e1h,0f0h,000h,01eh,0f0h,087h,00fh,01eh,0f0h,0f0h	; 202b  ...<............
	defb 0f0h,000h,03ch,078h,087h,00fh,00fh,00fh,03ch,00fh,000h,02dh,0f0h,0c3h,00fh,00fh	; 203b  ..<x....<..-....
	defb 02dh,04bh,02dh,003h,069h,0f0h,0e1h,01eh,087h,04bh,04bh,04ah,003h,0d2h,0f0h,0b4h	; 204b  -K-.i....KKJ....
	defb 00fh,0e1h,00fh,00fh,00ch,01eh,0d2h,0b4h,0b4h,0c3h,03ch,087h,000h,000h,03ch,0f0h	; 205b  ..........<...<.
	defb 0b4h,0b4h,0f0h,00fh,0c3h,008h,000h,05ah,078h,0b4h,0c3h,0f0h,0e1h,00fh,00ch,000h	; 206b  .......Zx.......
	defb 03ch,0f0h,0a5h,0f0h,00fh,0f0h,0f0h,00ch,000h,05ah,078h,0a5h,0f0h,0f0h,00fh,00fh	; 207b  <........Zx.....
	defb 008h,000h,02dh,0f0h,0b4h,078h,0e1h,00ch,000h,000h,000h,05ah,078h,0d2h,0b4h,0c3h	; 208b  ..-..x.....Zx...
	defb 000h,000h,000h,000h,02dh,0b4h,0d2h,0d2h,00ch,000h,000h,000h,000h,05ah,05ah,0d2h	; 209b  ....-........ZZ.
	defb 0d2h,00ch,000h,000h,000h,000h,02dh,0a5h,0d2h,0e1h,00ch,000h,000h,000h,000h,008h	; 20ab  ......-.........
	defb 019h,000h,000h,000h,000h,000h,001h,00fh,008h,000h,000h,000h,000h,000h,00fh,0f0h	; 20bb  ................
	defb 00eh,000h,000h,000h,000h,007h,03ch,0f0h,0c3h,000h,000h,000h,001h,03ch,0f0h,0c3h	; 20cb  ......<......<..
	defb 0c3h,000h,000h,000h,007h,0f0h,0f0h,0e1h,0c3h,000h,000h,001h,03ch,0c3h,0f0h,0f0h	; 20db  ............<...
	defb 0c3h,000h,000h,007h,0f0h,087h,0f0h,0f0h,02dh,000h,000h,01eh,0f0h,0c3h,078h,0c3h	; 20eb  ........-.....x.
	defb 02dh,000h,001h,03ch,0f0h,0f0h,078h,02dh,00fh,000h,001h,078h,0f0h,0f0h,0e1h,02dh	; 20fb  -..<..x-...x...-
	defb 00fh,000h,003h,0f0h,0f0h,0f0h,096h,00fh,078h,000h,016h,0c3h,0f0h,087h,00fh,01eh	; 210b  ........x.......
	defb 0c3h,000h,03ch,0b4h,0e1h,00fh,078h,0f0h,00eh,000h,078h,078h,0c3h,01eh,0d2h,0c3h	; 211b  ..<...x...xx....
	defb 00ch,001h,069h,0f0h,0f0h,0f0h,087h,00fh,000h,003h,0e1h,0f0h,0f0h,00fh,00fh,00fh	; 212b  ..i.............
	defb 000h,01eh,0f0h,0d2h,0b4h,04bh,0d2h,01eh,084h,02dh,0f0h,0d2h,0b4h,0f0h,02dh,078h	; 213b  .....K...-....-x
	defb 084h,078h,0f0h,0f0h,0c3h,0f0h,0f0h,0f0h,00ch,03ch,078h,0a5h,0e1h,03ch,0f0h,0c3h	; 214b  .x.......<x..<..
	defb 000h,05ah,0f0h,0a5h,0f0h,087h,0f0h,00ch,000h,02dh,0b4h,0b4h,078h,0e1h,00fh,008h	; 215b  .Z.......-..x...
	defb 000h,05ah,078h,0d2h,0b4h,0c3h,00ch,000h,000h,02dh,0b4h,0d2h,0d2h,086h,000h,000h	; 216b  .Zx......-......
	defb 000h,01eh,05ah,0d2h,0d2h,086h,000h,000h,000h,009h,014h,00ch,003h,00ch,00fh,00fh	; 217b  ..Z.............
	defb 000h,00ch,00ch,000h,00fh,03ch,00fh,087h,04bh,00fh,02dh,00fh,000h,04bh,03ch,0c3h	; 218b  .....<..K.-..K<.
	defb 0c3h,0c3h,00fh,078h,00fh,00ch,00fh,069h,0e1h,078h,0f0h,0c3h,03ch,0c3h,00ch,00fh	; 219b  ...x...i.x..<...
	defb 0e1h,078h,0f0h,0f0h,0f0h,0e1h,0e1h,00ch,03ch,0f0h,0f0h,0f0h,0f0h,0f0h,0c3h,0c3h	; 21ab  .x......<.......
	defb 00ch,078h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0c3h,00ch,03ch,0d2h,0b4h,0b4h,087h,0f0h	; 21bb  .x........<.....
	defb 078h,087h,00ch,01eh,0f0h,096h,0b4h,078h,078h,078h,00fh,000h,01eh,0d2h,0a5h,0b4h	; 21cb  x......xxx......
	defb 078h,078h,078h,0c3h,00ch,087h,0d2h,0b4h,03ch,078h,078h,0f0h,0e1h,00ch,00fh,0d2h	; 21db  xxx.....<xx.....
	defb 0b4h,0b4h,087h,0f0h,078h,0c3h,00ch,03ch,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,087h,000h	; 21eb  ....x..<........
	defb 078h,078h,0f0h,0f0h,0f0h,0f0h,0f0h,00fh,00ch,0f0h,03ch,0f0h,078h,078h,0f0h,0b4h	; 21fb  xx........<.xx..
	defb 0d2h,00ch,03ch,0f0h,0f0h,087h,0f0h,0f0h,03ch,0c3h,00ch,01eh,0e1h,03ch,0f0h,0d2h	; 220b  ..<.....<....<..
	defb 0f0h,0f0h,0c3h,00ch,04bh,087h,01eh,0f0h,01eh,0e1h,03ch,02dh,00ch,00fh,00fh,0c3h	; 221b  ....K.....<-....
	defb 0c3h,00fh,087h,02dh,00fh,000h,00fh,00fh,00fh,00fh,003h,00fh,003h,00ch,000h,006h	; 222b  ...-............
	defb 020h,000h,04bh,078h,02dh,008h,000h,000h,03ch,087h,0c3h,00ch,000h,001h,0e1h,02dh	; 223b   .Kx-...<......-
	defb 078h,00eh,000h,012h,04bh,0c3h,096h,086h,000h,001h,03ch,0f0h,02dh,086h,000h,001h	; 224b  x...K.....<.-...
	defb 02dh,0d2h,0c3h,00eh,000h,001h,04bh,0c3h,0e1h,086h,000h,001h,078h,03ch,0f0h,00eh	; 225b  -.....K.....x<..
	defb 000h,001h,05ah,0f0h,04bh,00ch,000h,000h,03ch,03ch,087h,008h,000h,000h,007h,0e1h	; 226b  ..Z.K...<<......
	defb 00ch,000h,000h,000h,007h,078h,00fh,008h,000h,001h,00fh,03ch,03ch,00eh,000h,003h	; 227b  .....x.....<<...
	defb 0c3h,0b4h,078h,0c3h,000h,016h,0f0h,0c3h,0f0h,0e1h,00ch,03ch,0b4h,069h,096h,078h	; 228b  ..x........<.i.x
	defb 00ch,05ah,01eh,0f0h,05ah,02dh,0c0h,069h,00fh,0b4h,078h,00fh,0c0h,03ch,087h,0d2h	; 229b  .Z..Z-.i..x..<..
	defb 078h,01eh,084h,016h,02dh,05ah,069h,03ch,084h,003h,0e1h,03ch,04bh,03ch,008h,001h	; 22ab  x...-Zi<...<K<..
	defb 0c3h,0c3h,0f0h,00fh,008h,000h,01eh,0f0h,0b4h,087h,000h,000h,016h,03ch,03ch,086h	; 22bb  .............<<.
	defb 000h,000h,016h,0c3h,0c3h,086h,000h,000h,016h,0f0h,0f0h,00eh,000h,000h,003h,0f0h	; 22cb  ................
	defb 0e1h,00ch,000h,000h,003h,0e1h,078h,00ch,000h,000h,003h,0c3h,03ch,00ch,000h,000h	; 22db  ......x.....<...
	defb 003h,0c3h,03ch,00ch,000h,000h,003h,0e1h,078h,00ch,000h,000h,003h,0e1h,078h,00ch	; 22eb  ..<.....x.....x.
	defb 000h,003h,00dh,007h,00fh,00ch,007h,0e1h,086h,016h,05ah,00ch,012h,096h,00ch,007h	; 22fb  ..........Z.....
	defb 01eh,00eh,007h,069h,0c3h,007h,0f0h,0e1h,016h,0e1h,0f0h,016h,0f0h,078h,016h,0f0h	; 230b  ...i.........x..
	defb 078h,007h,0f0h,069h,003h,0e1h,0c3h,001h,078h,086h,004h,00dh,003h,00fh,00fh,00ch	; 231b  x..i....x.......
	defb 01eh,0f0h,0f0h,087h,03ch,0d2h,0f0h,04bh,069h,0f0h,0c3h,0c3h,078h,0f0h,087h,00fh	; 232b  ....<..Ki...x...
	defb 0e1h,0e1h,00fh,00fh,0f0h,0c3h,03ch,087h,0f0h,087h,01eh,0c3h,078h,00fh,078h,0c3h	; 233b  ......<.....x.x.
	defb 0f0h,00fh,0b4h,0c3h,0d2h,0f0h,0f0h,04bh,078h,0b4h,0f0h,087h,00fh,00fh,00fh,00ch	; 234b  .......Kx.......
	defb 004h,00dh,00fh,00fh,00ch,00ch,078h,078h,00fh,087h,03ch,0f0h,00fh,0c3h,03ch,0c3h	; 235b  ......xx..<...<.
	defb 003h,0c3h,078h,086h,007h,0c3h,0b4h,00ch,01eh,04bh,0f0h,00ch,03ch,0c3h,0f0h,00ch	; 236b  ..x......K..<...
	defb 03ch,0c3h,0f0h,00eh,03ch,0c3h,0d2h,087h,069h,0c3h,0f0h,0f0h,0f0h,0c3h,078h,0d2h	; 237b  <...<...i.....x.
	defb 0c3h,087h,00fh,00fh,00ch,00ch,004h,010h,000h,01eh,087h,000h,000h,02dh,0c3h,000h	; 238b  .............-..
	defb 000h,01eh,00ch,000h,000h,003h,087h,000h,000h,03ch,04bh,000h,003h,078h,0c3h,000h	; 239b  .........<K..x..
	defb 03ch,0f0h,087h,000h,01eh,0b4h,0c3h,000h,003h,02dh,0c3h,000h,000h,03ch,0c3h,000h	; 23ab  <........-...<..
	defb 000h,03ch,0c3h,000h,000h,03ch,0c3h,000h,003h,078h,069h,00ch,01eh,0f0h,0f0h,00ch	; 23bb  .<...<...xi.....
	defb 003h,0b4h,0e1h,00ch,000h,00fh,00fh,000h,004h,00eh,003h,00ch,000h,000h,03ch,087h	; 23cb  ..............<.
	defb 000h,000h,078h,04bh,000h,000h,0f0h,0c3h,000h,000h,0d2h,0c3h,000h,000h,0f0h,0c3h	; 23db  ..xK............
	defb 000h,000h,0f0h,04bh,000h,000h,0f0h,087h,000h,000h,0b4h,00eh,003h,00ch,0f0h,00ch	; 23eb  ...K............
	defb 03ch,087h,0f0h,00fh,0e1h,0c3h,0e1h,0f0h,0b4h,087h,078h,0f0h,0f0h,00ch,00fh,00fh	; 23fb  <.........x.....
	defb 00fh,000h,004h,00dh,000h,00fh,00fh,000h,003h,078h,0e1h,00ch,01eh,0f0h,078h,087h	; 240b  .........x....x.
	defb 03ch,0f0h,0f0h,0c3h,069h,0c3h,0f0h,0c3h,0f0h,0c3h,0e1h,0c3h,0f0h,0f0h,0f0h,0c3h	; 241b  <...i...........
	defb 0b4h,0b4h,078h,087h,0f0h,0f0h,0c3h,00ch,0f0h,0c3h,03ch,0c3h,0f0h,078h,0f0h,04bh	; 242b  ..x.......<..x.K
	defb 078h,0f0h,0f0h,087h,00fh,00fh,00fh,00ch,004h,00dh,000h,00fh,00fh,000h,00fh,078h	; 243b  x..............x
	defb 0a5h,00ch,078h,0f0h,0f0h,087h,0d2h,0f0h,02dh,0c3h,0f0h,0c3h,03ch,087h,078h,00fh	; 244b  ..x.....-...<.x.
	defb 0f0h,00ch,0f0h,0f0h,0e1h,00ch,0f0h,078h,04bh,000h,0b4h,0f0h,0c3h,000h,0f0h,02dh	; 245b  .......xK......-
	defb 0e1h,00ch,0f0h,01eh,0f0h,0c3h,069h,00fh,069h,087h,00fh,000h,00fh,00ch,004h,00dh	; 246b  ......i.i.......
	defb 000h,00ch,00fh,000h,00fh,087h,069h,00ch,078h,0f0h,0f0h,087h,0b4h,0d2h,0f0h,0c3h	; 247b  ......i.x.......
	defb 0f0h,078h,0a5h,0c3h,0f0h,03ch,03ch,0c3h,0f0h,03ch,03ch,0c3h,0d2h,01eh,03ch,04bh	; 248b  .x...<<..<<...<K
	defb 0f0h,00fh,078h,0c3h,078h,00fh,0b4h,087h,0f0h,00fh,0f0h,00ch,069h,00fh,069h,087h	; 249b  ..x.x.......i.i.
	defb 00fh,000h,00fh,00ch,004h,00ch,003h,00fh,00fh,00ch,01eh,0e1h,0f0h,087h,078h,0f0h	; 24ab  ..............x.
	defb 0f0h,0c3h,0b4h,0f0h,078h,0c3h,0f0h,0c3h,02dh,0c3h,0f0h,087h,03ch,0c3h,0d2h,00ch	; 24bb  ....x...-...<...
	defb 03ch,0c3h,0f0h,00dh,03ch,0c3h,0f0h,00fh,078h,04bh,078h,0f0h,0f0h,087h,01eh,0e1h	; 24cb  <...<...xKx.....
	defb 0f0h,00ch,003h,00fh,00fh,000h,004h,00fh,000h,003h,00ch,000h,000h,012h,087h,000h	; 24db  ................
	defb 003h,03ch,0c3h,00ch,03ch,0f0h,078h,0c3h,069h,0f0h,0f0h,069h,03ch,0d2h,0b4h,0c3h	; 24eb  .<..<.x.i..i<...
	defb 003h,03ch,0c3h,00ch,000h,02dh,0c3h,000h,000h,03ch,0c3h,000h,000h,03ch,087h,000h	; 24fb  .<...-...<...<..
	defb 000h,03ch,0c3h,000h,003h,078h,069h,00ch,003h,0d2h,0d2h,00ch,003h,078h,0e1h,00ch	; 250b  .<...xi......x..
	defb 000h,00fh,00fh,000h,00ah,028h,000h,000h,000h,000h,04bh,000h,00fh,0f0h,008h,000h	; 251b  .....(....K.....
	defb 000h,000h,000h,000h,025h,001h,0f0h,0f0h,084h,000h,000h,000h,000h,000h,025h,012h	; 252b  ....%.........%.
	defb 0e1h,02dh,0c2h,000h,000h,000h,000h,000h,016h,02dh,01eh,0d2h,0e1h,000h,000h,000h	; 253b  .-.......-......
	defb 000h,000h,012h,04ah,003h,0e1h,0e1h,000h,000h,000h,000h,000h,003h,086h,001h,05ah	; 254b  ...J...........Z
	defb 069h,000h,000h,000h,000h,000h,001h,0c2h,000h,03ch,069h,000h,000h,000h,000h,000h	; 255b  i........<i.....
	defb 001h,04ah,000h,016h,0c3h,000h,000h,000h,003h,00fh,00fh,04bh,00ch,003h,0c2h,000h	; 256b  .J.........K....
	defb 000h,001h,00fh,00fh,0a5h,05ah,0c3h,001h,04ah,000h,000h,003h,04bh,0a5h,0d2h,069h	; 257b  .....Z..J...K..i
	defb 0f0h,00eh,00eh,000h,000h,007h,078h,03ch,0e1h,069h,0f0h,0e1h,008h,000h,000h,02dh	; 258b  ......x<.i.....-
	defb 0d2h,0f0h,0f0h,02dh,078h,0d2h,086h,000h,001h,00fh,078h,078h,0f0h,096h,03ch,0f0h	; 259b  ...-x.....xx..<.
	defb 0e1h,000h,003h,0a5h,0f0h,0f0h,0f0h,096h,03ch,0f0h,0f0h,008h,012h,01eh,0f0h,0f0h	; 25ab  ........<.......
	defb 0b4h,0c3h,078h,0f0h,0f0h,084h,007h,04bh,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0b4h,0c2h	; 25bb  ..x....K........
	defb 016h,01eh,078h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0c2h,04bh,04bh,0f0h,0f0h,0f0h,0f0h	; 25cb  ..x.......KK....
	defb 0c3h,03ch,0f0h,069h,00fh,0b4h,0f0h,0f0h,0d2h,0f0h,0b4h,0c3h,0f0h,0e1h,02dh,05ah	; 25db  .<.i..........-Z
	defb 078h,0f0h,0f0h,0f0h,0b4h,0f0h,078h,0e1h,03ch,078h,0f0h,078h,0f0h,0f0h,05ah,0f0h	; 25eb  x.....x.<x.x..Z.
	defb 078h,0e1h,05ah,0e1h,0f0h,0f0h,0f0h,0f0h,03ch,0f0h,0b4h,0e1h,00fh,078h,0d2h,0f0h	; 25fb  x.Z.....<....x..
	defb 0b4h,0f0h,05ah,0d2h,0b4h,0c3h,02dh,0a5h,0f0h,0f0h,0f0h,0f0h,0a5h,0b4h,0b4h,0e1h	; 260b  ..Z...-.........
	defb 04bh,0f0h,0b4h,0b4h,0f0h,0f0h,0d2h,05ah,0b4h,0e1h,01eh,069h,0e1h,0f0h,0f0h,0f0h	; 261b  K......Z...i....
	defb 0c3h,0b4h,0b4h,0e1h,02dh,0f0h,0f0h,0f0h,0f0h,0f0h,0e1h,05ah,078h,0c3h,01eh,05ah	; 262b  ....-......Zx..Z
	defb 0b4h,0d2h,0f0h,0b4h,0e1h,0b4h,078h,0c2h,007h,078h,0f0h,0f0h,0b4h,0f0h,0f0h,00fh	; 263b  ......x..x......
	defb 0f0h,0c2h,007h,0a5h,0d2h,078h,0f0h,0f0h,0f0h,0f0h,0f0h,086h,003h,078h,069h,0e1h	; 264b  .....x.......xi.
	defb 0f0h,0f0h,0f0h,0f0h,0b4h,086h,001h,03ch,0d2h,0b4h,0d2h,0b4h,078h,0f0h,0f0h,084h	; 265b  .......<....x...
	defb 000h,02dh,0a5h,0f0h,078h,0f0h,0f0h,0e1h,0f0h,00ch,000h,016h,069h,0b4h,0f0h,0e1h	; 266b  .-..x.......i...
	defb 0d2h,0f0h,0e1h,008h,000h,003h,03ch,069h,0d2h,0b4h,0f0h,0b4h,0e1h,000h,000h,001h	; 267b  ......<i........
	defb 04bh,0f0h,0f0h,0f0h,0b4h,0e1h,0c3h,000h,000h,000h,01eh,03ch,0c3h,0a5h,0f0h,078h	; 268b  K..........<...x
	defb 00eh,000h,000h,000h,003h,05ah,03ch,0f0h,0d2h,0c3h,00ch,000h,000h,000h,001h,00fh	; 269b  .....Z<.........
	defb 096h,03ch,04bh,00fh,000h,000h,005h,013h,000h,000h,00dh,078h,00ch,000h,000h,05ah	; 26ab  .<K........x...Z
	defb 0d2h,086h,000h,000h,025h,069h,0c2h,000h,000h,025h,01eh,0c2h,000h,007h,01eh,00fh	; 26bb  ....%i...%......
	defb 086h,001h,01eh,0d2h,061h,00eh,003h,078h,05ah,078h,086h,007h,0d2h,0e1h,03ch,0c2h	; 26cb  ....a..xZx....<.
	defb 016h,0f0h,0b4h,0f0h,0e1h,01eh,05ah,0e1h,0f0h,0e1h,03ch,0f0h,0f0h,0b4h,069h,02dh	; 26db  ......Z...<...i-
	defb 0a5h,0b4h,0d2h,0e1h,01eh,078h,0f0h,0d2h,0e1h,03ch,0a5h,0f0h,0d2h,0a5h,025h,0f0h	; 26eb  .....x...<....%.
	defb 05ah,0b4h,0e1h,016h,0b4h,0f0h,0f0h,0e1h,003h,0e1h,0f0h,0b4h,0c2h,001h,078h,0d2h	; 26fb  Z.............x.
	defb 0f0h,086h,000h,016h,087h,0e1h,00ch,010h,007h,003h,000h,010h,010h,020h,000h,0c0h	; 270b  ............. ..
	defb 000h,0c0h,000h,0c0h,000h,003h,069h,0f0h,000h,007h,00fh,000h,010h,020h,010h,020h	; 271b  ......i...... . 
	defb 010h,020h,010h,021h,00fh,03ch,0f0h,0c3h,000h,078h,0f0h,0d2h,05ah,02dh,0d2h,00fh	; 272b  . .!.<...x..Z-..
	defb 0d2h,02dh,0d2h,02dh,0f0h,0c3h,0b4h,00ch,000h,007h,00fh,010h,010h,020h,010h,000h	; 273b  .-.-......... ..
	defb 010h,0e0h,010h,0c3h,00fh,03ch,0e1h,0c3h,000h,003h,000h,090h,010h,020h,010h,060h	; 274b  .....<....... .`
	defb 010h,020h,010h,020h,000h,003h,078h,0f0h,000h,000h,000h,090h,010h,020h,010h,020h	; 275b  . . ..x...... . 
	defb 010h,020h,010h,020h,000h,000h,007h,00fh,000h,000h,000h,060h,000h,0c0h,000h,0c0h	; 276b  . . .......`....
	defb 010h,020h,010h,020h,000h,000h,000h,000h,000h,003h,006h,010h,0f0h,000h,030h,0a4h	; 277b  . . ..........0.
	defb 000h,0e1h,0d0h,0f0h,070h,0e0h,000h,010h,0b4h,0c0h,000h,000h,000h,007h,02ah,000h	; 278b  ....p.........*.
	defb 00fh,00fh,00fh,00eh,000h,000h,000h,02dh,03ch,087h,086h,000h,000h,000h,02dh,0f0h	; 279b  .......-<.....-.
	defb 0c3h,086h,000h,000h,000h,01eh,0f0h,0b4h,00fh,000h,000h,000h,003h,00fh,00fh,00fh	; 27ab  ................
	defb 008h,000h,000h,007h,087h,0a5h,0b4h,00ch,000h,000h,016h,078h,0a5h,078h,086h,000h	; 27bb  ...........x.x..
	defb 000h,007h,0e1h,069h,069h,0c3h,000h,000h,003h,01eh,0c3h,078h,04bh,000h,000h,003h	; 27cb  ...ii......xK...
	defb 0d2h,096h,03ch,0c3h,008h,000h,012h,069h,05ah,096h,0a5h,008h,000h,034h,00fh,0e1h	; 27db  ..<....iZ....4..
	defb 096h,078h,00ch,008h,034h,05ah,0e1h,096h,0d2h,086h,086h,034h,05ah,0d2h,01eh,0d2h	; 27eb  .x..4Z.....4Z...
	defb 086h,04bh,00fh,05ah,069h,04bh,0b4h,00fh,02dh,01eh,02dh,087h,069h,00fh,0c3h,016h	; 27fb  .K.ZiK..-.-.i...
	defb 096h,00fh,03ch,02dh,078h,0a5h,003h,069h,01eh,05ah,04bh,0d2h,0c3h,001h,01eh,0c3h	; 280b  ..<-x..i.ZK.....
	defb 00fh,00fh,03ch,086h,000h,007h,03ch,03ch,0b4h,02dh,00ch,000h,012h,087h,05ah,0b4h	; 281b  ..<...<<.-....Z.
	defb 087h,008h,000h,034h,00fh,078h,00fh,00eh,000h,001h,00fh,00fh,00fh,01eh,086h,000h	; 282b  ...4.x..........
	defb 003h,0f0h,01eh,087h,078h,04bh,000h,012h,0c3h,0b4h,0f0h,0a5h,0a5h,008h,012h,04bh	; 283b  ....xK.........K
	defb 03ch,078h,05ah,04bh,008h,001h,00fh,02dh,0a5h,0a5h,02dh,008h,000h,000h,00fh,05ah	; 284b  <xZK...-..-....Z
	defb 05ah,04bh,008h,000h,001h,078h,02dh,03ch,00fh,000h,000h,003h,0f0h,0c3h,05ah,00eh	; 285b  ZK...x-<......Z.
	defb 000h,000h,016h,078h,00dh,078h,00ch,000h,000h,007h,0e1h,00dh,069h,00ch,000h,000h	; 286b  ...x.x......i...
	defb 003h,0c3h,009h,03ch,00ch,000h,000h,01eh,0c3h,000h,01eh,086h,000h,001h,04bh,0c3h	; 287b  ...<..........K.
	defb 000h,02dh,02dh,000h,001h,069h,00fh,000h,01eh,0c3h,008h,000h,03ch,04ah,000h,00fh	; 288b  .--..i......<J..
	defb 0d2h,00ch,001h,02dh,086h,000h,003h,05ah,00ch,007h,0e1h,086h,000h,00fh,0d2h,00ch	; 289b  ...-...Z........
	defb 03ch,0d2h,086h,001h,03ch,0b4h,00ch,078h,0b4h,00ch,001h,078h,069h,008h,00fh,00fh	; 28ab  <...<..x...xi...
	defb 008h,001h,00fh,00fh,000h,006h,02bh,000h,016h,03ch,04bh,00ch,000h,000h,007h,0e1h	; 28bb  ......+..<K.....
	defb 0a5h,00eh,000h,000h,016h,0b4h,05ah,00fh,000h,000h,016h,05ah,0a5h,087h,000h,000h	; 28cb  ......Z....Z....
	defb 025h,02dh,0f0h,04bh,000h,000h,00fh,0f0h,069h,087h,000h,001h,02dh,0e1h,0f0h,04bh	; 28db  %-.K....i...-..K
	defb 008h,001h,069h,069h,069h,0a5h,008h,001h,02dh,0f0h,078h,04bh,008h,001h,069h,03ch	; 28eb  ..iii...-.xK..i<
	defb 03ch,0a5h,00eh,010h,04bh,00fh,03ch,0e1h,04ah,001h,087h,0f0h,00fh,0b4h,086h,001h	; 28fb  <...K.<.J.......
	defb 05ah,0b4h,087h,05ah,00ch,001h,05ah,078h,03ch,02dh,00ch,001h,069h,0c3h,078h,086h	; 290b  Z..Z..Zx<-..i.x.
	defb 000h,001h,03ch,03ch,0b4h,087h,000h,001h,01eh,0f0h,03ch,069h,008h,001h,04bh,0f0h	; 291b  ..<<......<i..K.
	defb 087h,0f0h,00ch,003h,0c3h,069h,00fh,03ch,00ch,016h,0e1h,00fh,087h,03ch,086h,00fh	; 292b  .....i.<.....<..
	defb 0c3h,01eh,0c3h,01eh,087h,02dh,0c3h,03ch,0e1h,01eh,0c3h,0c3h,0c3h,03ch,0f0h,00fh	; 293b  .....-.<.....<..
	defb 0e1h,0c3h,0c3h,02dh,0d2h,087h,0e1h,01eh,0c3h,02dh,0d2h,087h,0c3h,01eh,0c3h,02dh	; 294b  ...-.....-.....-
	defb 0b4h,087h,0b4h,016h,0c3h,02dh,03ch,087h,0b4h,003h,0c3h,069h,078h,087h,0c3h,003h	; 295b  .....-<....ix...
	defb 087h,069h,0f0h,00fh,087h,001h,00dh,069h,0f0h,00fh,086h,000h,001h,069h,0f0h,00dh	; 296b  .i.....i.....i..
	defb 00ch,000h,001h,078h,078h,00ch,000h,000h,001h,078h,078h,00ch,000h,000h,001h,078h	; 297b  ...xx....xx....x
	defb 078h,086h,000h,000h,001h,078h,0b4h,0c3h,000h,000h,001h,03ch,0b4h,0c3h,000h,000h	; 298b  x....x.....<....
	defb 000h,03ch,0b4h,0e1h,008h,000h,000h,03ch,0f0h,0f0h,00ch,000h,000h,03ch,0f0h,03ch	; 299b  .<.....<.....<.<
	defb 086h,000h,000h,00fh,0c3h,0c3h,086h,000h,001h,00fh,03ch,00fh,00eh,000h,003h,0e1h	; 29ab  ..........<.....
	defb 078h,0b4h,086h,000h,034h,0c3h,00fh,03ch,00eh,006h,010h,007h,03ch,0f0h,0f0h,0c3h	; 29bb  x...4..<....<...
	defb 00ch,00fh,0f0h,00fh,0c3h,03ch,00fh,03ch,0c3h,0f0h,03ch,0d2h,0c3h,078h,0d2h,0f0h	; 29cb  .....<.<..<..x..
	defb 02dh,0e1h,0e1h,078h,096h,0f0h,0b4h,069h,069h,078h,096h,0f0h,0f0h,069h,069h,078h	; 29db  -..x...iix...iix
	defb 0c3h,0f0h,0f0h,069h,0e1h,03ch,0e1h,0f0h,0e1h,0d2h,0e1h,01eh,0f0h,03ch,0f0h,03ch	; 29eb  ...i.<.......<.<
	defb 069h,00fh,0f0h,0c3h,0c3h,0e1h,0c3h,007h,078h,0f0h,03ch,096h,087h,003h,03ch,0f0h	; 29fb  i.......x.<...<.
	defb 0f0h,0e1h,00eh,001h,00fh,0f0h,0f0h,087h,00ch,000h,00fh,01eh,0f0h,00fh,000h,000h	; 2a0b  ................
	defb 003h,00fh,03ch,00ch,000h,000h,000h,007h,00fh,086h,000h,008h,018h,030h,0f0h,000h	; 2a1b  ..<..........0..
	defb 000h,000h,000h,0f0h,000h,040h,000h,0f0h,0c0h,030h,0f0h,000h,080h,0c0h,000h,000h	; 2a2b  .....@...0......
	defb 030h,0c0h,000h,000h,0c0h,0c0h,0f0h,0c0h,000h,000h,070h,080h,0c0h,0c0h,030h,000h	; 2a3b  0.........p...0.
	defb 040h,080h,0c0h,000h,0c0h,0c0h,030h,000h,0c0h,0c0h,0c0h,000h,0c0h,0c0h,030h,000h	; 2a4b  @.....0.......0.
	defb 0c0h,0c0h,0c0h,000h,0c0h,0c0h,030h,000h,0f0h,0c0h,0f0h,000h,0c0h,0c0h,030h,000h	; 2a5b  ......0.......0.
	defb 0c0h,0c0h,0c0h,000h,0c0h,0c0h,030h,000h,0c0h,0c0h,0c0h,000h,0c0h,0c0h,020h,000h	; 2a6b  ......0....... .
	defb 040h,080h,070h,080h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,0c0h,0c0h,000h,000h	; 2a7b  @.p.............
	defb 000h,000h,000h,000h,0c0h,0c0h,070h,080h,040h,080h,070h,000h,0c0h,0c0h,0c0h,000h	; 2a8b  ......p.@.p.....
	defb 0c0h,0c0h,0c0h,080h,0c0h,0c0h,0c0h,000h,0e0h,0c0h,0c0h,0c0h,0c0h,0c0h,0f0h,000h	; 2a9b  ................
	defb 0f0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,000h,0d0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,000h	; 2aab  ................
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,000h,040h,080h,0c0h,080h,0c0h,0c0h,070h,080h	; 2abb  ........@.....p.
	defb 000h,000h,070h,000h,0c0h,0c0h,000h,000h,030h,0c0h,000h,000h,0c0h,040h,000h,0f0h	; 2acb  ..p.....0....@..
	defb 0c0h,030h,0f0h,000h,080h,030h,0f0h,000h,000h,000h,000h,0f0h,000h,00bh,00dh,03ch	; 2adb  .0...0.........<
	defb 00fh,03ch,00fh,00fh,00fh,078h,086h,000h,000h,000h,04bh,087h,04bh,087h,0c3h,0c3h	; 2aeb  .<...x....K.K...
	defb 0c3h,00eh,000h,000h,000h,0c3h,00fh,0c3h,0c3h,0b4h,04bh,0c3h,00eh,000h,000h,000h	; 2afb  ..........K.....
	defb 0d2h,087h,0f0h,0c3h,0f0h,0c3h,0f0h,00eh,003h,00fh,00ch,04bh,087h,0c3h,0c3h,0c3h	; 2b0b  ...........K....
	defb 0c3h,0c3h,00eh,00fh,00fh,00ch,03ch,00fh,04bh,087h,04bh,087h,078h,087h,03ch,0d2h	; 2b1b  ......<.K.K.x.<.
	defb 0c0h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,0d2h,0f0h,00ch,03ch,00fh,04bh,087h	; 2b2b  ............<.K.
	defb 078h,087h,078h,00fh,0f0h,069h,00ch,04bh,087h,0c3h,0c3h,0c3h,00fh,0c3h,0c3h,03ch	; 2b3b  x.x..i.K.......<
	defb 0f0h,0c0h,0c3h,0c3h,0c3h,0c3h,0c3h,00fh,0c3h,086h,00fh,00fh,00ch,0c3h,0c3h,0c3h	; 2b4b  ................
	defb 0c3h,0f0h,00fh,0f0h,00eh,003h,00fh,00ch,04bh,087h,04bh,087h,0c3h,00fh,0c3h,0c2h	; 2b5b  ........K.K.....
	defb 000h,000h,000h,03ch,00fh,03ch,00fh,078h,087h,04bh,086h,000h,000h,000h,008h,016h	; 2b6b  ...<.<.x.K......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,00fh,000h,000h,000h,000h,000h	; 2b7b  ................
	defb 000h,00fh,00fh,00ch,000h,007h,00ch,000h,003h,03ch,0f0h,00fh,00fh,00fh,00fh,000h	; 2b8b  .........<......
	defb 007h,0f0h,0f0h,0c3h,00fh,0f0h,0c3h,00ch,03ch,0f0h,00fh,03ch,0b4h,0f0h,0f0h,00fh	; 2b9b  ........<..<....
	defb 078h,0e1h,00fh,0f0h,069h,0f0h,0f0h,0c3h,0e1h,0c3h,01eh,0f0h,096h,03ch,0f0h,0f0h	; 2bab  x...i........<..
	defb 0d2h,00fh,02dh,0f0h,0f0h,0c3h,0f0h,0f0h,0c3h,00fh,03ch,03ch,0f0h,0d2h,03ch,0f0h	; 2bbb  ..-.......<<..<.
	defb 087h,0e1h,0f0h,0c3h,0e1h,00fh,096h,0e1h,01eh,0f0h,0c3h,03ch,00fh,0f0h,00fh,0c3h	; 2bcb  ...........<....
	defb 016h,0b4h,00fh,00fh,0d2h,087h,009h,00eh,016h,01eh,00ch,01eh,01eh,04bh,008h,00ch	; 2bdb  .............K..
	defb 003h,04bh,009h,02dh,01eh,03ch,008h,000h,001h,0c3h,003h,0c3h,00bh,087h,008h,000h	; 2beb  .K.-.<..........
	defb 001h,04bh,016h,03ch,009h,00fh,000h,000h,000h,02dh,016h,00fh,008h,000h,000h,000h	; 2bfb  .K.<.....-......
	defb 000h,007h,003h,00bh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2c0b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2c1b  ................
	defb 008h,016h,00fh,0f0h,00fh,000h,000h,03ch,0f0h,00eh,03ch,0f0h,0c3h,00ch,001h,078h	; 2c2b  .......<..<....x
	defb 0f0h,0c3h,0f0h,00fh,0f0h,00ch,003h,0e1h,01eh,0e1h,0c3h,0f0h,03ch,00eh,016h,087h	; 2c3b  ............<...
	defb 0f0h,03ch,00fh,00fh,04bh,0c2h,02dh,03ch,04bh,00fh,00ch,00fh,01eh,04bh,01eh,05ah	; 2c4b  .<..K.-<K....K.Z
	defb 00eh,000h,000h,000h,016h,0c3h,0f0h,04bh,008h,000h,000h,000h,003h,069h,04bh,00eh	; 2c5b  .......K.....iK.
	defb 000h,000h,000h,000h,007h,0a5h,0b4h,00ch,000h,000h,000h,000h,03ch,0d2h,078h,0c3h	; 2c6b  ............<.x.
	defb 000h,000h,000h,000h,069h,078h,0f0h,0c3h,008h,000h,000h,000h,03ch,096h,0f0h,0b4h	; 2c7b  ....ix......<...
	defb 00ch,000h,000h,00fh,078h,0e1h,0c3h,00fh,084h,000h,001h,00fh,0f0h,03ch,00fh,03ch	; 2c8b  ....x........<.<
	defb 00ch,000h,003h,0e1h,0c3h,0c3h,087h,0c3h,008h,000h,016h,0f0h,00fh,01eh,01eh,04ah	; 2c9b  ...............J
	defb 000h,000h,034h,0b4h,00dh,02dh,01eh,04bh,000h,000h,016h,01eh,00dh,04bh,01ah,03ch	; 2cab  ..4..-.K.....K.<
	defb 008h,000h,003h,04bh,009h,04bh,001h,087h,000h,000h,003h,0c3h,003h,0a5h,008h,008h	; 2cbb  ...K.K..........
	defb 000h,000h,001h,04bh,012h,01eh,008h,000h,000h,000h,000h,02dh,001h,02dh,008h,000h	; 2ccb  ...K.......-.-..
	defb 000h,000h,00dh,023h,000h,000h,000h,000h,000h,000h,000h,003h,04bh,0c3h,03ch,0f0h	; 2cdb  ...#........K.<.
	defb 00ch,000h,000h,000h,000h,000h,000h,000h,007h,096h,0f0h,0f0h,0f0h,00eh,000h,000h	; 2ceb  ................
	defb 000h,000h,000h,000h,000h,016h,03ch,0f0h,0f0h,0c3h,00eh,000h,000h,000h,000h,000h	; 2cfb  ......<.........
	defb 000h,001h,02dh,078h,0f0h,0f0h,0c3h,00eh,000h,000h,000h,000h,000h,000h,003h,04bh	; 2d0b  ..-x...........K
	defb 0f0h,0f0h,0f0h,0e1h,00eh,000h,000h,000h,000h,000h,000h,007h,096h,0f0h,0f0h,0f0h	; 2d1b  ................
	defb 0f0h,00eh,000h,000h,000h,000h,000h,000h,01eh,03ch,0f0h,0f0h,0f0h,0f0h,00fh,000h	; 2d2b  .........<......
	defb 000h,000h,000h,000h,000h,02dh,078h,0f0h,0f0h,0f0h,0f0h,087h,000h,000h,000h,000h	; 2d3b  .....-x.........
	defb 000h,000h,05ah,078h,0f0h,0f0h,0f0h,0b4h,0e1h,000h,000h,000h,000h,000h,001h,0a5h	; 2d4b  ..Zx............
	defb 0f0h,0f0h,0f0h,0f0h,0d2h,0f0h,000h,000h,000h,000h,000h,012h,05ah,0f0h,0f0h,0f0h	; 2d5b  ............Z...
	defb 0f0h,0e1h,0f0h,000h,000h,000h,000h,000h,025h,096h,0f0h,0f0h,0f0h,0f0h,0e1h,078h	; 2d6b  ........%......x
	defb 000h,000h,000h,000h,000h,01eh,03ch,0f0h,0f0h,0f0h,0f0h,0e1h,078h,000h,000h,000h	; 2d7b  ......<.....x...
	defb 000h,000h,02dh,03ch,0f0h,0f0h,0b4h,0f0h,0e1h,078h,000h,000h,000h,000h,000h,05ah	; 2d8b  ..-<.....x.....Z
	defb 078h,0f0h,0f0h,0b4h,0f0h,0e1h,0f0h,000h,000h,000h,000h,003h,0a5h,078h,0f0h,0f0h	; 2d9b  x............x..
	defb 078h,0f0h,0d2h,0f0h,000h,000h,000h,000h,012h,05ah,078h,0f0h,0e1h,0c3h,03ch,0b4h	; 2dab  x........Zx...<.
	defb 0f0h,000h,000h,000h,000h,00fh,0a5h,0e1h,0f0h,069h,0c3h,0f0h,0f0h,0c3h,000h,000h	; 2dbb  .........i......
	defb 000h,003h,0c3h,04bh,0e1h,0f0h,078h,0f0h,00fh,0f0h,01eh,000h,000h,000h,01eh,0c3h	; 2dcb  ...K..x.........
	defb 0a5h,0f0h,078h,03ch,0e1h,0f0h,00fh,0f0h,000h,000h,000h,03ch,096h,04bh,0f0h,078h	; 2ddb  ..x<.......<.K.x
	defb 0b4h,0f0h,03ch,0e1h,0c3h,000h,000h,003h,078h,00fh,0a5h,078h,078h,0c3h,078h,0d2h	; 2deb  ..<.....x..xx.x.
	defb 0f0h,05ah,000h,000h,003h,0e1h,01eh,05ah,078h,0b4h,0f0h,00fh,0f0h,0f0h,02dh,003h	; 2dfb  .Z.....Zx.....-.
	defb 00eh,01eh,0c3h,00fh,0a5h,078h,0f0h,0e1h,0a5h,03ch,0b4h,05ah,00fh,00fh,03ch,087h	; 2e0b  .....x...<.Z..<.
	defb 01eh,05ah,078h,0f0h,0e1h,05ah,04bh,03ch,02dh,03ch,087h,05ah,087h,00fh,0a5h,0b4h	; 2e1b  .Zx..ZK<-<.Z....
	defb 0f0h,0c3h,0a5h,0a5h,03ch,05ah,096h,0f0h,0d2h,00fh,01eh,05ah,03ch,0c3h,01eh,05ah	; 2e2b  ....<Z.....Z<..Z
	defb 04bh,0f0h,02dh,0c3h,0c3h,0b4h,00fh,00fh,0a5h,096h,0a5h,0a5h,0a5h,03ch,0e1h,05ah	; 2e3b  K.-..........<.Z
	defb 03ch,0f0h,0d2h,087h,00fh,05ah,05ah,01eh,05ah,00fh,0f0h,0c3h,0a5h,0f0h,03ch,0f0h	; 2e4b  <....ZZ.Z.....<.
	defb 0c3h,00fh,0a5h,0a5h,0a5h,00fh,0f0h,03ch,01eh,05ah,0c3h,078h,00fh,0e1h,00fh,05ah	; 2e5b  .......<.Z.x...Z
	defb 05ah,04bh,03ch,0e1h,0c3h,0a5h,0b4h,0c3h,0e1h,00fh,078h,00fh,02dh,0a5h,00fh,078h	; 2e6b  ZK<.......x.-..x
	defb 03ch,096h,05ah,078h,04bh,0c3h,00fh,01eh,087h,00fh,00fh,0d2h,0c3h,0f0h,0e1h,00fh	; 2e7b  <.ZxK...........
	defb 0f0h,00fh,0c3h,00ch,00fh,0c3h,00fh,01eh,03ch,0b4h,0c3h,078h,00fh,0f0h,00fh,069h	; 2e8b  ........<..x...i
	defb 008h,003h,00fh,00fh,01eh,01eh,02dh,00fh,03ch,087h,00fh,009h,019h,000h,000h,000h	; 2e9b  ......-.<.......
	defb 00fh,00fh,00ch,000h,000h,000h,000h,000h,003h,00fh,03ch,00fh,000h,000h,000h,000h	; 2eab  ..........<.....
	defb 000h,012h,0e1h,069h,00fh,00ch,000h,000h,000h,000h,03ch,0c3h,0c3h,03ch,087h,000h	; 2ebb  ...i......<..<..
	defb 000h,000h,000h,078h,087h,087h,078h,00fh,008h,000h,000h,000h,078h,01eh,04bh,0c3h	; 2ecb  ...x..x.....x.K.
	defb 00fh,00ch,000h,000h,003h,02dh,03ch,0e1h,00fh,03ch,0c3h,000h,000h,016h,0c3h,0f0h	; 2edb  .....-<..<......
	defb 0f0h,0c3h,0c3h,00fh,000h,000h,02dh,0f0h,01eh,0d2h,078h,00fh,078h,00ch,000h,04bh	; 2eeb  ......-...x.x..K
	defb 03ch,00fh,069h,0b4h,0c3h,0c3h,00ch,000h,04bh,0f0h,0c3h,0e1h,05ah,0f0h,00fh,0c0h	; 2efb  <.i.....K...Z...
	defb 001h,03ch,03ch,0f0h,0f0h,03ch,0e1h,03ch,00ch,007h,0f0h,0f0h,0c3h,0f0h,05ah,0f0h	; 2f0b  .<<..<.<......Z.
	defb 00fh,048h,078h,0f0h,0b4h,087h,078h,0a5h,0f0h,0c3h,084h,0b4h,0e1h,03ch,00fh,03ch	; 2f1b  .Hx...x......<.<
	defb 096h,0f0h,0f0h,00ch,096h,0f0h,0e1h,00fh,078h,0a5h,0f0h,0e1h,084h,078h,0f0h,0c3h	; 2f2b  ........x....x..
	defb 00fh,0f0h,05ah,0c3h,0e1h,048h,03ch,0c3h,03ch,01eh,0e1h,087h,03ch,0c3h,00ch,04bh	; 2f3b  ..Z..H<.<...<..K
	defb 02dh,00fh,078h,087h,0a5h,0f0h,0e1h,00ch,04bh,02dh,0c3h,0e1h,00fh,01eh,0c3h,0f0h	; 2f4b  -.x.....K-......
	defb 00ch,00fh,00fh,03ch,0c3h,00fh,087h,03ch,0c3h,0c0h,03ch,00fh,0f0h,00fh,016h,078h	; 2f5b  ...<...<..<....x
	defb 0f0h,0e1h,00ch,007h,0f0h,0c3h,00ch,03ch,0f0h,0f0h,0f0h,00ch,001h,00fh,00fh,001h	; 2f6b  .......<........
	defb 078h,0f0h,0f0h,0f0h,0c0h,000h,00fh,00ch,003h,0f0h,0f0h,0f0h,0f0h,0c0h,00ch,019h	; 2f7b  x...............
	defb 000h,000h,001h,000h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,00ch	; 2f8b  ................
	defb 03ch,00fh,00fh,000h,000h,000h,000h,000h,000h,000h,003h,0c3h,003h,087h,096h,00ch	; 2f9b  <...............
	defb 000h,000h,000h,000h,000h,000h,016h,0c3h,003h,0c3h,0d2h,087h,000h,000h,000h,000h	; 2fab  ................
	defb 000h,000h,007h,0f0h,00fh,02dh,04bh,0c3h,00ch,000h,000h,000h,000h,000h,00fh,069h	; 2fbb  .....-K........i
	defb 069h,0c3h,00fh,069h,00fh,000h,000h,000h,000h,001h,03ch,00fh,0f0h,0f0h,0f0h,00fh	; 2fcb  i..i......<.....
	defb 03ch,00ch,000h,000h,000h,003h,078h,0f0h,0e1h,078h,0f0h,0f0h,01eh,086h,000h,000h	; 2fdb  <.....x..x......
	defb 000h,007h,0f0h,087h,0d2h,0f0h,05ah,078h,0c3h,086h,003h,000h,000h,01eh,0f0h,00fh	; 2feb  ......Zx........
	defb 0f0h,0f0h,0a5h,0f0h,0f0h,00eh,01eh,008h,001h,03ch,0f0h,0d2h,0f0h,0b4h,0d2h,05ah	; 2ffb  .........<.....Z
	defb 0f0h,087h,03ch,008h,003h,0f0h,0b4h,0f0h,0f0h,0d2h,0c3h,0b4h,0f0h,0c3h,0e1h,008h	; 300b  ..<.............
	defb 016h,0f0h,03ch,0c3h,01eh,0d2h,0e1h,05ah,0f0h,0f0h,086h,000h,02dh,0e1h,0f0h,00fh	; 301b  ..<....Z....-...
	defb 00fh,0d2h,0e1h,0a5h,0f0h,0f0h,00ch,00ch,02dh,078h,0c3h,00fh,00fh,0d2h,0c3h,05ah	; 302b  ........-x.....Z
	defb 0f0h,0f0h,01eh,084h,016h,0f0h,02dh,00fh,01eh,0b4h,00fh,03ch,0f0h,0f0h,0f0h,00ch	; 303b  ......-....<....
	defb 007h,0c3h,02dh,01eh,03ch,0e1h,00eh,016h,03ch,0c3h,0e1h,00ch,016h,02dh,00fh,01eh	; 304b  ..-.<...<....-..
	defb 078h,087h,008h,007h,0c3h,03ch,0c3h,00ch,012h,02dh,00fh,02dh,0e1h,00eh,000h,007h	; 305b  x....<...-.-....
	defb 0f0h,0f0h,0c3h,0c0h,003h,00fh,03ch,078h,087h,008h,000h,01eh,03ch,0c3h,0d2h,084h	; 306b  ......<x....<...
	defb 003h,00fh,00fh,0e1h,00eh,000h,001h,03ch,0c3h,03ch,0e1h,008h,001h,03ch,078h,0c3h	; 307b  .......<.<...<x.
	defb 008h,000h,001h,03ch,0f0h,0f0h,0c3h,00ch,000h,00fh,0f0h,087h,000h,000h,003h,078h	; 308b  ...<...........x
	defb 0f0h,0f0h,0f0h,00ch,000h,003h,00fh,00eh,000h,000h,003h,0f0h,0f0h,0f0h,0f0h,0c0h	; 309b  ................
	defb 000h,001h,00fh,008h,000h,000h,003h,0f0h,0f0h,0f0h,0f0h,0c0h,006h,010h,000h,000h	; 30ab  ................
	defb 000h,000h,003h,008h,000h,000h,000h,001h,00fh,000h,000h,000h,000h,007h,0c2h,000h	; 30bb  ................
	defb 000h,000h,001h,03ch,00ch,000h,000h,000h,007h,0d2h,008h,000h,000h,001h,03ch,0e1h	; 30cb  ...<..........<.
	defb 008h,000h,000h,007h,0e1h,0c3h,000h,000h,001h,03ch,0d2h,0c2h,000h,000h,003h,078h	; 30db  .........<.....x
	defb 0b4h,086h,000h,000h,007h,0e1h,078h,00ch,000h,000h,03ch,096h,069h,008h,000h,000h	; 30eb  ......x...<.i...
	defb 078h,069h,0c3h,000h,000h,000h,069h,0d2h,0c3h,000h,000h,000h,04bh,03ch,086h,000h	; 30fb  xi....i.....K<..
	defb 000h,000h,03ch,078h,00ch,000h,000h,000h,016h,0c3h,000h,000h,000h,000h	; 310b  ..<x..........

; ======================================================================
; CODIGO 0x3119..0x3f08  (3567 bytes)
; ======================================================================


empieza:		; Todo a cero, el nivel o el titulo, y el primer cuadro
	call variables_a_cero		;3119   ; las variables de la partida
	call calla		;311c   ; los tres canales, en silencio
	call elige_nivel		;311f   ; el nivel, o el titulo si aun no se juega
	call borra_fichas		;3122   ; las fichas de los personajes, a cero
	call prepara_cuadro		;3125   ; las direcciones del cuadro y las rutinas de borrar
	xor a			;3128   ; A a cero, para mira que cosas del nivel caen en la ventana
	call pon_en_juego		;3129   ; mira que cosas del nivel caen en la ventana y crea sus fichas
	ld iy,03f33h		;312c   ; hacia donde no corre la ventana
	call monta_ventana		;3130   ; monta la ventana entera
	call pinta_y_vuelca		;3133   ; pinta las losetas y vuelca el cuadro
	call escribe_marcador		;3136   ; los puntos, las vidas y las flechas
	ret			;3139   ; fin de empieza
un_cuadro:		; Una vuelta: la pistola, las teclas, los dos trucos, la municion y el juego
	ld a,(08a5ch)		;313a   ; las pistolas ahora
	ld (08a5dh),a		;313d   ; guarda las pistolas antes
	ld a,(08a5ah)		;3140   ; las teclas de ahora
	ld (08a5bh),a		;3143   ; guarda las teclas de antes
	call lee_mando		;3146   ; teclas y mandos, en 0x8A5A
	call lee_pistolas		;3149   ; las dos pistolas
	call mira_pausa		;314c   ; BS abandona y STOP para
	call truco_carles		;314f   ; C, A, R, L, E y S a la vez
	call truco_roman		;3152   ; R, O, M, A y N a la vez
	ld a,(09a87h)		;3155   ; las flechas
	or a			;3158   ; las flechas: es cero?
	jr z,un_cuadro_1		;3159   ; si: adelante, a 0x315E: mira el disparo
	call gasta_flecha		;315b   ; una flecha menos por cada disparo, si se esta jugando
un_cuadro_1:
	call un_paso_del_juego		;315e   ; mira el disparo, si quedan flechas, y mueve y pinta
	ld e,000h		;3161   ; cuantos cuadros: 0
	jr espera_cuadros		;3163   ; espera a que pasen los cuadros de E
espera_cuadros:		; Espera a que pasen los cuadros de E
	ld a,(08a72h)		;3165   ; cuadros que han pasado
	cp e			;3168   ; cuadros que han pasado, contra cuantos cuadros: 0
	jr c,espera_cuadros		;3169   ; si: espera a que pasen los cuadros de E
	xor a			;316b   ; A a cero, para cuadros que han pasado
	ld (08a72h),a		;316c   ; guarda cuadros que han pasado
	ret			;316f   ; fin de espera_cuadros
variables_a_cero:		; Las variables de la partida: tres vidas y treinta flechas
	ld a,032h		;3170   ; 0x32, para cuenta atras que nadie mira
	ld (09a74h),a		;3172   ; guarda cuenta atras que nadie mira
	ld a,01eh		;3175   ; 0x1E, para las flechas
	ld (09a87h),a		;3177   ; guarda las flechas
	ld a,050h		;317a   ; 0x50, para hacia donde no corre la ventana
	ld (03f33h),a		;317c   ; guarda hacia donde no corre la ventana
	ld hl,00000h		;317f
	ld (03f38h),hl		;3182   ; guarda columna de la ventana
	ld hl,00000h		;3185
	ld (03f3ah),hl		;3188   ; guarda fila de la ventana
	ld (09a81h),hl		;318b   ; guarda los puntos
	ld hl,00003h		;318e
	ld (09a83h),hl		;3191   ; guarda las vidas
	xor a			;3194   ; A a cero, para variable que nadie mira
	ld (09a8ah),a		;3195   ; guarda variable que nadie mira
	ld (09a89h),a		;3198   ; guarda las manzanas acertadas
	ld (09a8ch),a		;319b   ; guarda manzanitas que ya tienen numero
	ld (09a8dh),a		;319e   ; guarda letras que han salido
	ld (09a8eh),a		;31a1   ; guarda ya no viene el pajaro de las flechas
	ld (09a8fh),a		;31a4   ; guarda las flechas no se gastan
	ld (09a90h),a		;31a7   ; guarda las vidas no se acaban
	ret			;31aa   ; fin de variables_a_cero
borra_fichas:		; Las fichas de los personajes, a cero
	ld hl,08b5ch		;31ab   ; las fichas, desde antes de la primera
	ld de,08b5dh		;31ae   ; las fichas a cero
	ld (hl),000h		;31b1   ; 0, en las fichas, desde antes de la primera
	ld bc,00276h		;31b3   ; 630 bytes
	ldir		;31b6   ; copia las fichas, desde antes de la primera en: las fichas a cero
	ld a,0ffh		;31b8   ; 0xFF, para las fichas, desde antes de la primera
	ld (08b5ch),a		;31ba   ; guarda las fichas, desde antes de la primera
	ld (08dd2h),a		;31bd   ; guarda fin de las fichas
	ret			;31c0   ; fin de borra_fichas
mira_pausa:		; BS abandona y STOP para
	ld a,(08a5ah)		;31c1   ; las teclas de ahora
	bit 7,a		;31c4   ; abandonar?
	jr z,al_titulo_1		;31c6   ; no: adelante, a 0x31CF: espera a que suelten la pausa
al_titulo:		; Deja la partida y vuelve al titulo
	xor a			;31c8   ; A a cero, para si se juega, o el titulo
	ld (09a8bh),a		;31c9   ; guarda si se juega, o el titulo
	jp otra_partida		;31cc   ; aqui se vuelve al acabar
al_titulo_1:
	bit 6,a		;31cf   ; parar?
	ret z			;31d1   ; sale de al_titulo si es cero
	call espera_soltar		;31d2   ; espera a que suelten la pausa
	call espera_pulsar		;31d5   ; espera a que la pulsen
espera_soltar:		; Espera a que suelten la pausa
	call lee_mando		;31d8   ; teclas y mandos, en 0x8A5A
	bit 6,a		;31db   ; bit 6 de A?
	jr nz,espera_soltar		;31dd   ; si: espera a que suelten la pausa
	ret			;31df   ; fin de espera_soltar
espera_pulsar:		; Espera a que la pulsen
	call lee_mando		;31e0   ; teclas y mandos, en 0x8A5A
	bit 6,a		;31e3   ; bit 6 de A?
	jr z,espera_pulsar		;31e5   ; no: espera a que la pulsen
	ret			;31e7   ; fin de espera_pulsar
calla:		; Los tres canales, en silencio
	ld hl,085d6h		;31e8   ; una partitura callada
	ld de,085d6h		;31eb   ; una partitura callada
	ld bc,085d6h		;31ee
	jp pon_musica		;31f1   ; HL, DE y BC, las tres partituras
musica_del_titulo:		; La musica del titulo, en tres canales
	ld hl,08417h		;31f4   ; la musica, canal A
	ld de,08563h		;31f7   ; la del canal B
	ld bc,08518h		;31fa
	jp pon_musica		;31fd   ; HL, DE y BC, las tres partituras
escribe_marcador:		; Los puntos, las vidas y las flechas
	ld de,00000h		;3200   ; los puntos: 0
	call suma_puntos		;3203   ; suma DE a los puntos y los escribe
	call escribe_vidas		;3206   ; las vidas
	call escribe_flechas		;3209   ; las flechas
	ret			;320c   ; fin de escribe_marcador
gasta_flecha:		; Una flecha menos por cada disparo, si se esta jugando
	ld a,(09a8bh)		;320d   ; si se juega, o el titulo
	or a			;3210   ; si se juega, o el titulo: es cero?
	ret z			;3211   ; sale de gasta_flecha si es cero: si se juega, o el titulo
	ld a,(08a5ch)		;3212   ; las pistolas ahora
	or a			;3215   ; las pistolas ahora: es cero?
	ret z			;3216   ; sale de gasta_flecha si es cero: las pistolas ahora
	ld a,(08a5dh)		;3217   ; las pistolas antes
	or a			;321a   ; las pistolas antes: es cero?
	ret nz			;321b   ; sale de gasta_flecha si no es cero: las pistolas antes
	ld a,(09a8fh)		;321c   ; las flechas no se gastan
	or a			;321f   ; las flechas no se gastan: es cero?
	ret nz			;3220   ; sale de gasta_flecha si no es cero: las flechas no se gastan
	ld a,(09a87h)		;3221   ; las flechas
	dec a			;3224   ; las flechas - 1
	ld (09a87h),a		;3225   ; guarda las flechas
	call escribe_flechas		;3228   ; las flechas
	ld hl,085f1h		;322b   ; el sonido: 0x85F1
	call pon_efecto_libre		;322e   ; en el primer canal callado
	ret			;3231   ; fin de gasta_flecha
truco_carles:		; C, A, R, L, E y S a la vez: flechas que no se gastan
	ld hl,05fabh		;3232   ; el primer truco
	call lee_teclas		;3235   ; C, las teclas de la lista HL
	cp 03fh		;3238   ; las seis teclas a la vez
	ret nz			;323a   ; sale de truco_carles si no es igual (las seis teclas a la vez)
	ld a,0ffh		;323b   ; las flechas ya no se gastan
	ld (09a8fh),a		;323d   ; guarda las flechas no se gastan
	ret			;3240   ; fin de truco_carles
truco_roman:		; R, O, M, A y N a la vez: las vidas no se acaban
	ld hl,05fb8h		;3241   ; el segundo
	call lee_teclas		;3244   ; C, las teclas de la lista HL
	cp 01fh		;3247   ; las cinco teclas a la vez
	ret nz			;3249   ; sale de truco_roman si no es igual (las cinco teclas a la vez)
	ld a,0ffh		;324a   ; las vidas no se acaban
	ld (09a90h),a		;324c   ; guarda las vidas no se acaban
	ret			;324f   ; fin de truco_roman
elige_nivel:		; El nivel, o el titulo si aun no se juega
	ld e,0c0h		;3250
	ld hl,05e2eh		;3252   ; lo mismo, para el titulo
	ld a,(09a8bh)		;3255   ; si se juega, o el titulo
	or a			;3258   ; si se juega, o el titulo: es cero?
	jr z,elige_nivel_1		;3259   ; si: adelante, a 0x3263: hacia donde no corre la ventana
	call calla		;325b   ; los tres canales, en silencio
	ld hl,05d1fh		;325e   ; lo que hay en el nivel
	ld e,050h		;3261
elige_nivel_1:
	ld a,e			;3263
	ld (03f33h),a		;3264   ; guarda hacia donde no corre la ventana
	ld (03f24h),hl		;3267   ; guarda la lista de cosas del nivel
	ret			;326a   ; fin de elige_nivel
h_anda:		; Guillermo anda solo; en cinco sitios se para
	set 7,(ix+002h)		;326b   ; pone la marca: no se le puede dar
	res 2,(ix+001h)		;326f   ; quita la marca: mira a la izquierda
	ld a,(09a7ah)		;3273   ; esta agachado, o ya ha pasado
	cp 001h		;3276   ; esta agachado, o ya ha pasado: 1?
	jr z,h_anda_1		;3278   ; si: los dos ultimos
	ld hl,(08b7ch)		;327a   ; la X de Guillermo
	ld de,0fd10h		;327d   ; 752 menos, al sumarlo
	add hl,de			;3280   ; la X de Guillermo + 752 menos, al sumarlo
	ld a,h			;3281   ; HL es cero? (la X de Guillermo)
	or l			;3282   ; cero si los dos bytes de HL lo son
	jp z,h_se_agacha		;3283   ; si: se agacha en la orilla
	ld hl,(08b7ch)		;3286   ; la X de Guillermo
	ld de,0fa50h		;3289   ; 1456 menos, al sumarlo
	add hl,de			;328c   ; la X de Guillermo + 1456 menos, al sumarlo
	ld a,h			;328d   ; HL es cero? (la X de Guillermo)
	or l			;328e   ; cero si los dos bytes de HL lo son
	jp z,h_se_agacha		;328f   ; si: se agacha en la orilla
h_anda_1:		; Los dos ultimos: ante el dragon y al final del pueblo
	ld hl,(08b7ch)		;3292   ; la X de Guillermo
	ld de,0f1c8h		;3295   ; 3640 menos, al sumarlo
	add hl,de			;3298   ; la X de Guillermo + 3640 menos, al sumarlo
	ld a,h			;3299   ; HL es cero? (la X de Guillermo)
	or l			;329a   ; cero si los dos bytes de HL lo son
	jr z,h_se_planta		;329b   ; si: se queda plantado hasta que acabes con lo que hay
	ld hl,(08b7ch)		;329d   ; la X de Guillermo
	ld de,0f0f8h		;32a0   ; 3848 menos, al sumarlo
	add hl,de			;32a3   ; la X de Guillermo + 3848 menos, al sumarlo
	ld a,h			;32a4   ; HL es cero? (la X de Guillermo)
	or l			;32a5   ; cero si los dos bytes de HL lo son
	jr z,h_se_planta		;32a6   ; si: se queda plantado hasta que acabes con lo que hay
	ld iy,05e84h		;32a8   ; las posturas de andar de Guillermo, el jabali y el cuervo
	call anda_o_sube		;32ac   ; un paso, o el que sigue si no hay suelo
	ret nc			;32af   ; sale de h_anda_1 si anda_o_sube vuelve con NC
	call sube_escalon		;32b0   ; si el obstaculo acaba menos de 10 puntos por encima, lo sube
	ret			;32b3   ; fin de h_anda_1
h_se_planta:		; Se queda plantado hasta que acabes con lo que hay
	ld (ix+003h),003h		;32b4   ; estado: 3
	ret			;32b8   ; fin de h_se_planta
h_vuelve:		; Anda hacia atras
	set 2,(ix+001h)		;32b9   ; pone la marca: mira a la izquierda
	ld iy,05e84h		;32bd   ; las posturas de andar de Guillermo, el jabali y el cuervo
	call anda_o_sube		;32c1   ; un paso, o el que sigue si no hay suelo
	ret nc			;32c4   ; sale de h_vuelve si anda_o_sube vuelve con NC
	call sube_escalon		;32c5   ; si el obstaculo acaba menos de 10 puntos por encima, lo sube
	ret			;32c8   ; fin de h_vuelve
h_plantado:		; Quieto, esperando a que caiga lo que cierra el paso
	ld (ix+00ah),001h		;32c9   ; postura: 1
	ld (ix+008h),000h		;32cd   ; velocidad en X, a cero
	call suma_velocidad		;32d1   ; suma la velocidad a la posicion
	ld a,(09a86h)		;32d4   ; ya se puede seguir
	cp 0ffh		;32d7   ; es 0xFF? (ya se puede seguir)
	ret nz			;32d9   ; sale de h_plantado si no es igual (ya se puede seguir)
	ld b,014h		;32da   ; 20 vueltas
	ld iy,08bdah		;32dc   ; las fichas de los que nacen
	ld de,00012h		;32e0   ; 18: para sumarlo
h_plantado_1:
	res 7,(iy+000h)		;32e3   ; quita la marca: viva
	add iy,de		;32e7   ; IY, 18 mas: a lo que sigue
	djnz h_plantado_1		;32e9   ; repite desde 0x32E3, 20 vueltas: quita la marca: viva
	ld (ix+003h),000h		;32eb   ; estado, a cero
	ld (ix+008h),008h		;32ef   ; velocidad en X: 8
	xor a			;32f3   ; A a cero, para ya se puede seguir
	ld (09a86h),a		;32f4   ; guarda ya se puede seguir
	call suma_velocidad		;32f7   ; suma la velocidad a la posicion
	ret			;32fa   ; fin de h_plantado
h_cae_herido:		; Le han dado: cae, y una vida menos
	ld iy,05e94h		;32fb
	call anima_a		;32ff   ; la animacion que no mira hacia donde va
	ret nc			;3302   ; sale de h_cae_herido si anima_a vuelve con NC
	ld a,00ah		;3303   ; 0x0A, para postura
	ld (ix+00ah),a		;3305   ; guarda postura
	ld (ix+003h),005h		;3308   ; estado: 5
	ld a,019h		;330c   ; 0x19, para cuadros que pasa en el suelo
	ld (09a79h),a		;330e   ; guarda cuadros que pasa en el suelo
	ld a,(09a83h)		;3311   ; las vidas
	dec a			;3314   ; las vidas - 1
	ld (09a83h),a		;3315   ; guarda las vidas
	or a			;3318   ; las vidas: es cero?
	call z,suelto_3		;3319   ; un ret
	call escribe_vidas		;331c   ; las vidas
	ret			;331f   ; fin de h_cae_herido
suelto_3:		; Un ret: con cero vidas ya se ha escrito el final
	ret			;3320   ; nada que hacer aqui
suelto:		; Un jp al titulo al que no llega nadie
	jp otra_partida		;3321   ; aqui se vuelve al acabar
h_se_levanta:		; Espera en el suelo y se levanta
	ld a,(09a79h)		;3324   ; cuadros que pasa en el suelo
	dec a			;3327   ; cuadros que pasa en el suelo - 1
	ld (09a79h),a		;3328   ; guarda cuadros que pasa en el suelo
	or a			;332b   ; cuadros que pasa en el suelo: es cero?
	ret nz			;332c   ; sale de h_se_levanta si no es cero: cuadros que pasa en el suelo
	ld (ix+003h),000h		;332d   ; estado, a cero
	ld hl,(08b7ch)		;3331   ; la X de Guillermo
	ld de,00640h		;3334   ; 1600: para restarlo
	or a			;3337   ; sin acarreo, para restar bien
	sbc hl,de		;3338   ; la X de Guillermo - 1600: para restarlo
	ret p			;333a   ; sale de h_se_levanta si positivo
	ld (ix+00ch),055h		;333b   ; Y: 0x55
	ret			;333f   ; fin de h_se_levanta
h_se_agacha:		; Se agacha en la orilla
	ld (ix+003h),002h		;3340   ; estado: 2
	ld (ix+008h),000h		;3344   ; velocidad en X, a cero
	ld (ix+00ah),00fh		;3348   ; postura: 0x0F
	ld a,(ix+00ch)		;334c   ; Y
	add a,003h		;334f   ; Y + 3
	ld (ix+00ch),a		;3351   ; guarda Y
	call suma_velocidad		;3354   ; suma la velocidad a la posicion
	ret			;3357   ; fin de h_se_agacha
h_agachado:		; Agachado cincuenta vueltas mientras caen piedras, y luego sigue
	call crea_piedra		;3358   ; cae una piedra del cielo, si no hay ya una
	inc (ix+007h)		;335b   ; cuenta propia, uno mas
	ld a,(ix+007h)		;335e   ; cuenta propia
	cp 032h		;3361   ; cuenta propia: 0x32?
	ret c			;3363   ; sale de h_agachado si es menor (cuenta propia)
	ld a,001h		;3364   ; 1, para esta agachado, o ya ha pasado
	ld (09a7ah),a		;3366   ; guarda esta agachado, o ya ha pasado
	ld (ix+003h),000h		;3369   ; estado, a cero
	ld a,(ix+00ch)		;336d   ; Y
	sub 003h		;3370   ; Y - 3
	ld (ix+00ch),a		;3372   ; guarda Y
	ld (ix+007h),000h		;3375   ; cuenta propia, a cero
	ret			;3379   ; fin de h_agachado
crea_piedra:		; Cae una piedra del cielo, si no hay ya una
	ld iy,08b6eh		;337a   ; la ficha de Guillermo
	ld b,014h		;337e   ; cuantas se miran: 0x14
	ld a,00ah		;3380   ; tipo: piedra que cae
	call hay_uno_asi		;3382   ; acarreo si no hay ninguno de ese tipo
	ret nc			;3385   ; sale de crea_piedra si hay_uno_asi vuelve con NC
	ld iy,08bdah		;3386   ; las fichas de los que nacen
	ld b,014h		;338a   ; 20 vueltas
	ld hl,05eb7h		;338c   ; lo que nace: 0x5EB7
	call suelta_algo		;338f   ; crea una ficha en un hueco de los que hay desde IY
	ret c			;3392   ; sale de crea_piedra si suelta_algo vuelve con C
	set 1,(iy+000h)		;3393   ; pone la marca: no se guarda al salir
	ret			;3397   ; fin de crea_piedra
sube_escalon:		; Si el obstaculo acaba menos de 10 puntos por encima, lo sube
	ld iy,(08a6dh)		;3398   ; el suelo o la cuerda con que ha topado
	ld l,(iy+004h)		;339c   ; Y de arriba
	ld h,(iy+005h)		;339f   ; Y de arriba, byte alto
	ld iy,(08a6fh)		;33a2   ; la pared con que ha topado
	ld e,(iy+004h)		;33a6   ; Y de arriba
	ld d,(iy+005h)		;33a9   ; Y de arriba, byte alto
	or a			;33ac   ; sin acarreo, para restar bien
	sbc hl,de		;33ad   ; HL - DE
	ld a,l			;33af   ; Y de arriba, a A
	cp 00ah		;33b0   ; Y de arriba: 0x0A?
	ret nc			;33b2   ; sale de sube_escalon si es mayor o igual
	ld (ix+008h),008h		;33b3   ; velocidad en X: 8
	bit 2,(ix+001h)		;33b7   ; mira a la izquierda?
	jr z,sube_escalon_1		;33bb   ; no: adelante, a 0x33C1: velocidad en Y:
	ld (ix+008h),0f8h		;33bd   ; velocidad en X: 0xF8
sube_escalon_1:
	ld (ix+009h),0f8h		;33c1   ; velocidad en Y: 0xF8
	call suma_velocidad		;33c5   ; suma la velocidad a la posicion
	ret			;33c8   ; fin de sube_escalon
suelta_oleada:		; Crea de una vez a los de la oleada A
	call lista_de_oleada		;33c9   ; IY, los datos de la oleada A
	call hay_sitio		;33cc   ; acarreo si no hay hueco para todos
	ret c			;33cf   ; sale de suelta_oleada si hay_sitio vuelve con C
	ld de,00004h		;33d0   ; 4: para sumarlo
	add iy,de		;33d3   ; IY, 4 mas: a lo que sigue
	push iy		;33d5   ; guarda IY, que saldra en HL
	push hl			;33d7   ; HL pasa a IY
	pop iy		;33d8   ; y ya esta en IY
	pop hl			;33da   ; HL, con lo que habia en IY
	ld d,a			;33db
	ld e,000h		;33dc
suelta_oleada_1:		; Uno a uno, cada uno un poco mas tarde
	push bc			;33de   ; guarda BC mientras llama a crea_ficha y lado_del_heroe
	push hl			;33df   ; guarda HL mientras llama a crea_ficha y lado_del_heroe
	push de			;33e0   ; guarda DE mientras llama a crea_ficha y lado_del_heroe
	call crea_ficha		;33e1   ; llena la ficha IY con los datos de HL
	set 5,(iy+000h)		;33e4   ; pone la marca: no se pinta
	set 2,(iy+001h)		;33e8   ; pone la marca: mira a la izquierda
	call lado_del_heroe		;33ec   ; acarreo segun a que lado esta el heroe
	jr c,suelta_oleada_1_1		;33ef   ; si: adelante, a 0x33F5: cuenta
	res 2,(iy+001h)		;33f1   ; quita la marca: mira a la izquierda
suelta_oleada_1_1:
	pop de			;33f5   ; DE otra vez: cuenta
	ld (iy+005h),e		;33f6   ; guarda cuenta
	ld a,d			;33f9
	add a,e			;33fa
	ld e,a			;33fb
	ld bc,00012h		;33fc   ; 18: para sumarlo
	add iy,bc		;33ff   ; IY, 18 mas: a lo que sigue
	pop hl			;3401   ; HL otra vez: 0 vueltas
	pop bc			;3402   ; BC otra vez: 0 vueltas
	ld a,b			;3403
	ld b,000h		;3404   ; 0 vueltas
	add hl,bc			;3406   ; HL + BC
	ld b,a			;3407
	djnz suelta_oleada_1		;3408   ; repite desde 0x33DE, B vueltas: llena la ficha IY con los datos de HL
	or a			;340a   ; sin acarreo; Z si A es cero
	ret			;340b   ; fin de suelta_oleada_1
hay_sitio:		; Acarreo si no hay hueco para todos
	ld l,(iy+002h)		;340c   ; en que fichas
	ld h,(iy+003h)		;340f   ; en que fichas, byte alto
	ld b,(iy+000h)		;3412   ; cuantos son
	res 7,b		;3415   ; quita el bit 7 de cuantos son
	ld de,00012h		;3417   ; 18: para sumarlo
hay_sitio_1:
	bit 7,(hl)		;341a   ; bit 7 de lo que hay en HL?
	jr nz,hay_sitio_3		;341c   ; si: adelante, a 0x3439
	add hl,de			;341e   ; HL + 18: para sumarlo
	djnz hay_sitio_1		;341f   ; repite desde 0x341A, B vueltas
	ld c,000h		;3421
	ld b,(iy+000h)		;3423   ; cuantos son
	bit 7,b		;3426   ; bit 7 de cuantos son?
	jr z,hay_sitio_2		;3428   ; no: adelante, a 0x342E: en que fichas
	res 7,b		;342a   ; quita el bit 7 de cuantos son
	ld c,006h		;342c
hay_sitio_2:
	ld l,(iy+002h)		;342e   ; en que fichas
	ld h,(iy+003h)		;3431   ; en que fichas, byte alto
	ld a,(iy+001h)		;3434   ; cuanto se espera entre uno y otro
	or a			;3437   ; sin acarreo; Z si A es cero
	ret			;3438   ; fin de hay_sitio
hay_sitio_3:
	scf			;3439   ; acarreo: hay_sitio dice que no
	ret			;343a   ; sale con acarreo de hay_sitio
lista_de_oleada:		; IY, los datos de la oleada A
	add a,a			;343b   ; dos o tres bytes por cada uno
	ld e,a			;343c
	ld d,000h		;343d   ; D a cero: solo cuenta E
	ld iy,05fc3h		;343f   ; las dos oleadas
	add iy,de		;3443   ; IY + DE
	ld e,(iy+000h)		;3445   ; cuantos son
	ld d,(iy+001h)		;3448   ; cuanto se espera entre uno y otro
	ld iy,00000h		;344b
	add iy,de		;344f   ; IY + DE
	ret			;3451   ; fin de lista_de_oleada
espera_su_turno:		; Escondido hasta que le toca
	ld a,(ix+005h)		;3452   ; cuenta
	or a			;3455   ; cuenta: es cero?
	jr z,espera_su_turno_1		;3456   ; si: adelante, a 0x345D: quita la marca: no se pinta
	dec a			;3458   ; cuenta - 1
	ld (ix+005h),a		;3459   ; guarda cuenta
	ret			;345c   ; fin de espera_su_turno
espera_su_turno_1:
	res 5,(ix+000h)		;345d   ; quita la marca: no se pinta
	set 1,(ix+000h)		;3461   ; pone la marca: no se guarda al salir
	ld (ix+003h),001h		;3465   ; estado: 1
	ret			;3469   ; fin de espera_su_turno
jabali_sale:		; El jabali, por la derecha
	ld a,001h		;346a   ; 1, para quien lleva las marcas
	ld (09a7ch),a		;346c   ; guarda quien lleva las marcas
	ld hl,05f9bh		;346f   ; donde se clava cada flecha en el jabali y en el dragon
	ld (09a7dh),hl		;3472   ; guarda donde van las marcas
	ld hl,05ec8h		;3475
	ld (09a7fh),hl		;3478   ; guarda como nace la marca
	ld (ix+007h),000h		;347b   ; cuenta propia, a cero
	set 2,(ix+001h)		;347f   ; pone la marca: mira a la izquierda
	ld iy,05e8fh		;3483
	call cae_y_choca		;3487   ; anima, cae y mira las losetas
	ld a,001h		;348a   ; 1, para estado de Guillermo
	ld (08b71h),a		;348c   ; guarda estado de Guillermo
	ld (ix+003h),001h		;348f   ; estado: 1
	set 1,(ix+000h)		;3493   ; pone la marca: no se guarda al salir
	ret			;3497   ; fin de jabali_sale
jabali_corre:		; Corre hacia Guillermo
	ld iy,05e8fh		;3498
	call cae_y_choca		;349c   ; anima, cae y mira las losetas
	call le_da_el_jabali		;349f   ; si lo toca, Guillermo cae
	ret			;34a2   ; fin de jabali_corre
jabali_embiste:		; Mientras lo toca, sigue embistiendo
	ld iy,05e8fh		;34a3
	call cae_y_choca		;34a7   ; anima, cae y mira las losetas
	call ya_no_lo_toca		;34aa   ; Y cuando deja de tocarlo, vuelve a correr
	ret			;34ad   ; fin de jabali_embiste
t_jabali:		; Aguanta cuatro flechas; cada una deja una marca
	bit 6,(ix+002h)		;34ae   ; le han dado?
	ret z			;34b2   ; no: sale de t_jabali
	ld a,(ix+007h)		;34b3   ; cuenta propia
	inc a			;34b6   ; cuenta propia + 1
	cp 004h		;34b7   ; cuenta propia: 4?
	jr nc,jabali_muere		;34b9   ; no: revienta
	push af			;34bb   ; guarda A y banderas mientras llama a suelta_algo
	ld (ix+007h),a		;34bc   ; guarda cuenta propia
	ld iy,08b80h		;34bf   ; las fichas de los del nivel
	ld b,004h		;34c3   ; cuantas se miran: 4
	ld hl,(09a7fh)		;34c5   ; como nace la marca
	call suelta_algo		;34c8   ; crea una ficha en un hueco de los que hay desde IY
	ret c			;34cb   ; sale de t_jabali si suelta_algo vuelve con C
	set 1,(iy+000h)		;34cc   ; pone la marca: no se guarda al salir
	pop af			;34d0   ; A y banderas otra vez: cuenta propia
	ld (iy+007h),a		;34d1   ; guarda cuenta propia
	res 6,(ix+002h)		;34d4   ; quita la marca: le han dado
	ret			;34d8   ; fin de t_jabali
jabali_muere:		; Revienta: 1.000 puntos
	xor a			;34d9   ; A a cero, para estado de Guillermo
	ld (08b71h),a		;34da   ; guarda estado de Guillermo
	ld (ix+00bh),008h		;34dd   ; tipo: 8
	ld (ix+003h),000h		;34e1   ; estado, a cero
	ld (ix+00ah),000h		;34e5   ; postura, a cero
	ld de,00064h		;34e9   ; los puntos: 0x0064
	call suma_puntos		;34ec   ; suma DE a los puntos y los escribe
	ret			;34ef   ; fin de jabali_muere
le_da_el_jabali:		; Si lo toca, Guillermo cae
	ld iy,08b6eh		;34f0   ; la ficha de Guillermo
	call toca_a_guillermo		;34f4   ; acarreo si lo toca
	ret nc			;34f7   ; sale de le_da_el_jabali si toca_a_guillermo vuelve con NC
	ld a,004h		;34f8   ; 4, para estado de Guillermo
	ld (08b71h),a		;34fa   ; guarda estado de Guillermo
	ld (ix+003h),002h		;34fd   ; estado: 2
	ret			;3501   ; fin de le_da_el_jabali
ya_no_lo_toca:		; Y cuando deja de tocarlo, vuelve a correr
	ld iy,08b6eh		;3502   ; la ficha de Guillermo
	call toca_a_guillermo		;3506   ; acarreo si lo toca
	ret c			;3509   ; sale de ya_no_lo_toca si toca_a_guillermo vuelve con C
	ld (ix+003h),001h		;350a   ; estado: 1
	ret			;350e   ; fin de ya_no_lo_toca
suelta_oleada_0:		; El sitio de donde sale la primera oleada
	set 5,(ix+000h)		;350f   ; pone la marca: no se pinta
	xor a			;3513   ; A a cero, para crea de una vez a los de la oleada A
	call suelta_oleada		;3514   ; crea de una vez a los de la oleada A
	ret c			;3517   ; sale de suelta_oleada_0 si suelta_oleada vuelve con C
	set 2,(ix+000h)		;3518   ; pone la marca: hay que quitarla
	ret			;351c   ; fin de suelta_oleada_0
suelta_mas:		; Mas oleadas al azar mientras Guillermo esta agachado
	set 5,(ix+000h)		;351d   ; pone la marca: no se pinta
	ld a,(08b71h)		;3521   ; estado de Guillermo
	cp 002h		;3524   ; estado de Guillermo: agachado?
	ret nz			;3526   ; sale de suelta_mas si no es igual (estado de Guillermo)
	call azar		;3527   ; un numero al azar en A
	and 001h		;352a   ; numero al azar: solo los bits de 1
	call suelta_oleada		;352c   ; crea de una vez a los de la oleada A
	ret c			;352f   ; sale de suelta_mas si suelta_oleada vuelve con C
	ld a,(08b71h)		;3530   ; estado de Guillermo
	cp 002h		;3533   ; estado de Guillermo: agachado?
	ret z			;3535   ; sale de suelta_mas si es igual (estado de Guillermo)
	set 2,(ix+000h)		;3536   ; pone la marca: hay que quitarla
	ret			;353a   ; fin de suelta_mas
cuervo:		; Vuela hacia Guillermo; de vez en cuando suelta algo
	bit 6,(ix+002h)		;353b   ; le han dado?
	jr nz,cuervo_muere		;353f   ; si: revienta
	call azar		;3541   ; un numero al azar en A
	cp 00ah		;3544   ; numero al azar: 0x0A?
	jp c,cuervo_cambia		;3546   ; si: pasa a ser un dragon pequenio
	ld iy,05e97h		;3549
	call sigue_recorrido		;354d   ; un paso de su recorrido
	ld iy,08b6eh		;3550   ; la ficha de Guillermo
	call toca_a_guillermo		;3554   ; acarreo si lo toca
	ret nc			;3557   ; sale de cuervo si toca_a_guillermo vuelve con NC
	ld a,004h		;3558   ; 4, para estado de Guillermo
	ld (08b71h),a		;355a   ; guarda estado de Guillermo
	set 1,(ix+000h)		;355d   ; pone la marca: no se guarda al salir
	ret			;3561   ; fin de cuervo
cuervo_muere:		; Revienta: 250 puntos
	ld (ix+00bh),008h		;3562   ; tipo: 8
	ld (ix+003h),000h		;3566   ; estado, a cero
	ld (ix+00ah),000h		;356a   ; postura, a cero
	ld de,00019h		;356e   ; los puntos: 0x0019
	call suma_puntos		;3571   ; suma DE a los puntos y los escribe
	ret			;3574   ; fin de cuervo_muere
cuervo_cambia:		; Pasa a ser un dragon pequenio
	ld (ix+00bh),018h		;3575   ; tipo: 0x18
	ld (ix+003h),000h		;3579   ; estado, a cero
	ld (ix+00ah),000h		;357d   ; postura, a cero
	ret			;3581   ; fin de cuervo_cambia
arquero_asoma:		; El arquero asoma por detras de la roca
	set 7,(ix+002h)		;3582   ; pone la marca: no se le puede dar
	ld (ix+00ah),000h		;3586   ; postura, a cero
	ld (ix+009h),0fdh		;358a   ; velocidad en Y: 0xFD
	call suma_velocidad		;358e   ; suma la velocidad a la posicion
	ld a,(ix+005h)		;3591   ; cuenta
	inc a			;3594   ; cuenta + 1
	cp 006h		;3595   ; cuenta: 6?
	ld (ix+005h),a		;3597   ; guarda cuenta
	ret c			;359a   ; sale de arquero_asoma si hay acarreo: cuenta
	ld (ix+003h),001h		;359b   ; estado: 1
	ld (ix+009h),000h		;359f   ; velocidad en Y, a cero
	ld (ix+00ah),001h		;35a3   ; postura: 1
	xor a			;35a7   ; A a cero, para esta agachado, o ya ha pasado
	ld (09a7ah),a		;35a8   ; guarda esta agachado, o ya ha pasado
	ret			;35ab   ; fin de arquero_asoma
arquero_dispara:		; Dispara una flecha
	ld iy,08bdah		;35ac   ; las fichas de los que nacen
	ld b,014h		;35b0   ; cuantas se miran: 0x14
	ld hl,05eabh		;35b2   ; lo que nace
	call suelta_algo		;35b5   ; crea una ficha en un hueco de los que hay desde IY
	ret c			;35b8   ; sale de arquero_dispara si suelta_algo vuelve con C
	ld hl,0863dh		;35b9   ; el sonido: 0x863D
	call pon_efecto_libre		;35bc   ; en el primer canal callado
	set 1,(iy+000h)		;35bf   ; pone la marca: no se guarda al salir
	ld (ix+003h),002h		;35c3   ; estado: 2
	ret			;35c7   ; fin de arquero_dispara
arquero_se_esconde:		; Y se vuelve a esconder
	ld iy,08b6eh		;35c8   ; la ficha de Guillermo
	ld a,(iy+003h)		;35cc   ; estado
	cp 005h		;35cf   ; estado: en el suelo?
	ret z			;35d1   ; sale de arquero_se_esconde si es igual (estado)
	ld (ix+00ah),000h		;35d2   ; postura, a cero
	ld (ix+009h),003h		;35d6   ; velocidad en Y: 3
	call suma_velocidad		;35da   ; suma la velocidad a la posicion
	ld a,(ix+005h)		;35dd   ; cuenta
	dec a			;35e0   ; cuenta - 1
	ld (ix+005h),a		;35e1   ; guarda cuenta
	or a			;35e4   ; cuenta: es cero?
	ret nz			;35e5   ; sale de arquero_se_esconde si no es cero: cuenta
	set 2,(ix+000h)		;35e6   ; pone la marca: hay que quitarla
	ret			;35ea   ; fin de arquero_se_esconde
flecha_vuela:		; La flecha del enemigo; se le puede dar
	bit 6,(ix+002h)		;35eb   ; le han dado?
	jr nz,flecha_rota		;35ef   ; si: 1
	call suma_velocidad		;35f1   ; suma la velocidad a la posicion
	ld iy,08b6eh		;35f4   ; la ficha de Guillermo
	call toca_a_guillermo		;35f8   ; acarreo si lo toca
	ret nc			;35fb   ; sale de flecha_vuela si toca_a_guillermo vuelve con NC
	ld a,004h		;35fc   ; 4, para estado de Guillermo
	ld (08b71h),a		;35fe   ; guarda estado de Guillermo
	set 2,(ix+000h)		;3601   ; pone la marca: hay que quitarla
	ret			;3605   ; fin de flecha_vuela
flecha_rota:		; 1.500 puntos
	ld (ix+00bh),008h		;3606   ; tipo: 8
	ld (ix+003h),000h		;360a   ; estado, a cero
	ld (ix+00ah),000h		;360e   ; postura, a cero
	ld de,00096h		;3612   ; los puntos: 0x0096
	call suma_puntos		;3615   ; suma DE a los puntos y los escribe
	ret			;3618   ; fin de flecha_rota
bruto_anda:		; El de la porra se acerca
	bit 6,(ix+002h)		;3619   ; le han dado?
	jr nz,bruto_muere		;361d   ; si: revienta
	set 2,(ix+001h)		;361f   ; pone la marca: mira a la izquierda
	ld iy,05efeh		;3623   ; las animaciones de los demas
	call anda_o_sube		;3627   ; un paso, o el que sigue si no hay suelo
	ld a,(08b71h)		;362a   ; estado de Guillermo
	cp 004h		;362d   ; estado de Guillermo: cae herido?
	ret nc			;362f   ; sale de bruto_anda si es mayor o igual (estado de Guillermo)
	call lado_del_heroe		;3630   ; acarreo segun a que lado esta el heroe
	ld a,l			;3633
	cp 032h		;3634   ; 0x32?
	ret nc			;3636   ; sale de bruto_anda si es mayor o igual
	ld (ix+003h),002h		;3637   ; estado: 2
	set 1,(ix+000h)		;363b   ; pone la marca: no se guarda al salir
	ret			;363f   ; fin de bruto_anda
bruto_levanta:		; Levanta la porra
	ld (ix+00ah),00ah		;3640   ; postura: 0x0A
	ld (ix+009h),0f0h		;3644   ; velocidad en Y: 0xF0
	call suma_velocidad		;3648   ; suma la velocidad a la posicion
	ld (ix+003h),003h		;364b   ; estado: 3
	ret			;364f   ; fin de bruto_levanta
bruto_golpea:		; Y le da
	ld (ix+00ah),00bh		;3650   ; postura: 0x0B
	ld (ix+003h),001h		;3654   ; estado: 1
	ld a,004h		;3658   ; 4, para estado de Guillermo
	ld (08b71h),a		;365a   ; guarda estado de Guillermo
	ld (ix+009h),000h		;365d   ; velocidad en Y, a cero
	call suma_velocidad		;3661   ; suma la velocidad a la posicion
	ret			;3664   ; fin de bruto_golpea
bruto_muere:		; Revienta: 150 puntos
	ld (ix+00bh),008h		;3665   ; tipo: 8
	ld (ix+003h),000h		;3669   ; estado, a cero
	ld (ix+00ah),000h		;366d   ; postura, a cero
	ld de,0000fh		;3671   ; los puntos: 0x000F
	call suma_puntos		;3674   ; suma DE a los puntos y los escribe
	ret			;3677   ; fin de bruto_muere
explosion:		; La explosion; con las cinco manzanas, el pueblo sigue
	set 7,(ix+002h)		;3678   ; pone la marca: no se le puede dar
	ld iy,05f09h		;367c
	call anima_a		;3680   ; la animacion que no mira hacia donde va
	ret nc			;3683   ; sale de explosion si anima_a vuelve con NC
	set 2,(ix+000h)		;3684   ; pone la marca: hay que quitarla
	ld a,(09a89h)		;3688   ; las manzanas acertadas
	cp 005h		;368b   ; las manzanas acertadas: 5?
	ret nz			;368d   ; sale de explosion si no es igual (las manzanas acertadas)
	ld a,0ffh		;368e   ; 0xFF, para ya se puede seguir
	ld (09a86h),a		;3690   ; guarda ya se puede seguir
	ret			;3693   ; fin de explosion
chispa:		; Una explosion mas pequenia
	set 7,(ix+002h)		;3694   ; pone la marca: no se le puede dar
	ld iy,05f0eh		;3698
	call anima_a		;369c   ; la animacion que no mira hacia donde va
	ret nc			;369f   ; sale de chispa si anima_a vuelve con NC
	set 2,(ix+000h)		;36a0   ; pone la marca: hay que quitarla
	ret			;36a4   ; fin de chispa
asomado:		; El que se asoma a la ventana con la maza; a veces golpea hacia abajo
	bit 6,(ix+002h)		;36a5   ; le han dado?
	jr nz,asomado_muere		;36a9   ; si: revienta
	call azar		;36ab   ; un numero al azar en A
	cp 019h		;36ae   ; numero al azar: 0x19?
	ret nc			;36b0   ; sale de asomado si es mayor o igual (un numero al azar en A)
	call lado_del_heroe		;36b1   ; acarreo segun a que lado esta el heroe
	ret nc			;36b4   ; sale de asomado si lado_del_heroe vuelve con NC
	ld (ix+003h),001h		;36b5   ; estado: 1
	ld (ix+009h),000h		;36b9   ; velocidad en Y, a cero
	ld (ix+00ah),001h		;36bd   ; postura: 1
	ld (ix+005h),000h		;36c1   ; cuenta, a cero
	ld l,(ix+00eh)		;36c5   ; X
	ld h,(ix+00fh)		;36c8   ; X, byte alto
	ld de,0fff4h		;36cb   ; 12 menos, al sumarlo
	add hl,de			;36ce   ; HL + 12 menos, al sumarlo
	ld (ix+00eh),l		;36cf   ; guarda X
	ld (ix+00fh),h		;36d2   ; guarda X, byte alto
	ld l,(ix+00ch)		;36d5   ; Y
	ld h,(ix+00dh)		;36d8   ; Y, byte alto
	ld de,00009h		;36db   ; 9: para sumarlo
	add hl,de			;36de   ; HL + 9: para sumarlo
	ld (ix+00ch),l		;36df   ; guarda Y
	ld (ix+00dh),h		;36e2   ; guarda Y, byte alto
	call suma_velocidad		;36e5   ; suma la velocidad a la posicion
	set 1,(ix+000h)		;36e8   ; pone la marca: no se guarda al salir
	ret			;36ec   ; fin de asomado
asomado_sube:		; Y se vuelve a incorporar
	ld (ix+003h),000h		;36ed   ; estado, a cero
	call le_da_el_asomado		;36f1   ; si toca a Guillermo, cae
	ld l,(ix+00eh)		;36f4   ; X
	ld h,(ix+00fh)		;36f7   ; X, byte alto
	ld de,0000ch		;36fa   ; 12: para sumarlo
	add hl,de			;36fd   ; HL + 12: para sumarlo
	ld (ix+00eh),l		;36fe   ; guarda X
	ld (ix+00fh),h		;3701   ; guarda X, byte alto
	ld l,(ix+00ch)		;3704   ; Y
	ld h,(ix+00dh)		;3707   ; Y, byte alto
	ld de,0fff7h		;370a   ; 9 menos, al sumarlo
	add hl,de			;370d   ; HL + 9 menos, al sumarlo
	ld (ix+00ch),l		;370e   ; guarda Y
	ld (ix+00dh),h		;3711   ; guarda Y, byte alto
	ld (ix+00ah),000h		;3714   ; postura, a cero
	call suma_velocidad		;3718   ; suma la velocidad a la posicion
	ret			;371b   ; fin de asomado_sube
le_da_el_asomado:		; Si toca a Guillermo, cae
	ld iy,08b6eh		;371c   ; la ficha de Guillermo
	call toca_a_guillermo		;3720   ; acarreo si lo toca
	ret nc			;3723   ; sale de le_da_el_asomado si toca_a_guillermo vuelve con NC
	ld (iy+003h),004h		;3724   ; estado: 4
	ret			;3728   ; fin de le_da_el_asomado
asomado_muere:		; Revienta: 100 puntos
	ld (ix+00bh),008h		;3729   ; tipo: 8
	ld (ix+003h),000h		;372d   ; estado, a cero
	ld (ix+00ah),000h		;3731   ; postura, a cero
	ld de,0000ah		;3735   ; los puntos: 0x000A
	call suma_puntos		;3738   ; suma DE a los puntos y los escribe
	ret			;373b   ; fin de asomado_muere
toca_a_guillermo:		; Acarreo si lo toca
	ld a,(iy+003h)		;373c   ; estado
	cp 004h		;373f   ; estado: cae herido?
	ret nc			;3741   ; sale de toca_a_guillermo si es mayor o igual (estado)
	or a			;3742   ; estado: es cero?
	bit 7,(iy+000h)		;3743   ; viva?
	ret z			;3747   ; no: sale de toca_a_guillermo
	ld a,(ix+00bh)		;3748   ; tipo
	call medidas		;374b   ; BC, las medidas para chocar del tipo A
	ld (09a75h),bc		;374e   ; guarda alto del primero
	ld a,(iy+00bh)		;3752   ; tipo
	call medidas		;3755   ; BC, las medidas para chocar del tipo A
	ld (09a77h),bc		;3758   ; guarda alto del segundo
	ld a,(09a76h)		;375c   ; ancho del primero
	ld c,b			;375f   ; alto y ancho, byte alto, a C
	call toca_por_x		;3760   ; acarreo si se tocan a lo ancho
	ret nc			;3763   ; sale de toca_a_guillermo si toca_por_x vuelve con NC
	ld a,(09a75h)		;3764   ; alto del primero
	ld bc,(09a77h)		;3767   ; alto del segundo
	call se_solapan		;376b   ; acarreo si se cortan dos tramos de un byte
	ret			;376e   ; fin de toca_a_guillermo
medidas:		; BC, las medidas para chocar del tipo A
	ld l,a			;376f
	ld h,000h		;3770   ; H a cero, para multiplicar solo L
	add hl,hl			;3772   ; HL x 2, y ya esta
	ld bc,05cd1h		;3773
	add hl,bc			;3776   ; HL + alto y ancho para chocar de cada tipo
	ld c,(hl)			;3777   ; C, byte bajo de la direccion leida
	inc hl			;3778   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;3779   ; B, byte alto de la direccion leida
	ret			;377a   ; fin de medidas
marca_del_golpe:		; La marca de cada flecha clavada, pegada al jabali o al dragon
	ld iy,08b6eh		;377b   ; la ficha de Guillermo
	ld b,014h		;377f   ; cuantas se miran: 0x14
	ld a,(09a7ch)		;3781   ; quien lleva las marcas
	call hay_uno_asi		;3784   ; acarreo si no hay ninguno de ese tipo
	jr c,marca_del_golpe_1		;3787   ; si: adelante, a 0x37B9: pone la marca: hay que quitarla
	set 7,(ix+002h)		;3789   ; pone la marca: no se le puede dar
	ld l,(ix+007h)		;378d   ; cuenta propia
	ld h,000h		;3790   ; H a cero, para multiplicar solo L
	add hl,hl			;3792   ; x 2: cuenta propia
	ld de,(09a7dh)		;3793   ; donde van las marcas
	add hl,de			;3797   ; HL + donde van las marcas
	ld e,(hl)			;3798   ; E, de donde van las marcas
	inc hl			;3799   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;379a   ; lee el byte que toca
	ld d,000h		;379b   ; D a cero: solo cuenta E
	ld l,(iy+00ch)		;379d   ; Y
	ld h,(iy+00dh)		;37a0   ; Y, byte alto
	add hl,de			;37a3   ; HL + DE
	ld (ix+00ch),l		;37a4   ; guarda Y
	ld (ix+00dh),h		;37a7   ; guarda Y, byte alto
	ld e,a			;37aa   ; donde van las marcas, a E
	ld l,(iy+00eh)		;37ab   ; X
	ld h,(iy+00fh)		;37ae   ; X, byte alto
	add hl,de			;37b1   ; HL + DE
	ld (ix+00eh),l		;37b2   ; guarda X
	ld (ix+00fh),h		;37b5   ; guarda X, byte alto
	ret			;37b8   ; fin de marca_del_golpe
marca_del_golpe_1:
	set 2,(ix+000h)		;37b9   ; pone la marca: hay que quitarla
piedra_1:		; La piedra que cae del cielo, pequenia
	set 7,(ix+002h)		;37bd   ; pone la marca: no se le puede dar
	ld iy,05f13h		;37c1
	call sigue_recorrido		;37c5   ; un paso de su recorrido
	ret nc			;37c8   ; sale de piedra_1 si sigue_recorrido vuelve con NC
	ld (ix+003h),002h		;37c9   ; estado: 2
	set 1,(ix+000h)		;37cd   ; pone la marca: no se guarda al salir
	ret			;37d1   ; fin de piedra_1
piedra_2:		; Un poco mas cerca
	ld iy,05f21h		;37d2
	call sigue_recorrido		;37d6   ; un paso de su recorrido
	ret nc			;37d9   ; sale de piedra_2 si sigue_recorrido vuelve con NC
	ld (ix+003h),003h		;37da   ; estado: 3
	ret			;37de   ; fin de piedra_2
piedra_3:		; Mas cerca; ya se le puede dar
	res 7,(ix+002h)		;37df   ; quita la marca: no se le puede dar
	bit 6,(ix+002h)		;37e3   ; le han dado?
	jr nz,revienta_500		;37e7   ; si: revienta
	ld iy,05f2ch		;37e9
	call sigue_recorrido		;37ed   ; un paso de su recorrido
	ret nc			;37f0   ; sale de piedra_3 si sigue_recorrido vuelve con NC
	ld (ix+003h),004h		;37f1   ; estado: 4
	ret			;37f5   ; fin de piedra_3
piedra_4:		; Encima: si da en el suelo o en Guillermo, revienta
	ld iy,08b6eh		;37f6   ; la ficha de Guillermo
	call toca_a_guillermo		;37fa   ; acarreo si lo toca
	call c,cae_guillermo		;37fd   ; guillermo, herido
	bit 6,(ix+002h)		;3800   ; le han dado?
	jr nz,revienta_500		;3804   ; si: revienta
	ld iy,05f37h		;3806
	call sigue_recorrido		;380a   ; un paso de su recorrido
	bit 6,(ix+001h)		;380d   ; pisa suelo?
	jp nz,pasa_a_chispa		;3811   ; si: pasa a ser una chispa
	ret nc			;3814   ; sale de piedra_4 si no hay acarreo: un paso de su recorrido
	ld (ix+003h),004h		;3815   ; estado: 4
	ret			;3819   ; fin de piedra_4
cae_guillermo:		; Guillermo, herido
	ld a,004h		;381a   ; 4, para estado de Guillermo
	ld (08b71h),a		;381c   ; guarda estado de Guillermo
	ret			;381f   ; fin de cae_guillermo
revienta_1000:		; Revienta: 1.000 puntos
	ld (ix+00bh),008h		;3820   ; tipo: 8
	ld (ix+003h),000h		;3824   ; estado, a cero
	ld (ix+00ah),000h		;3828   ; postura, a cero
	ld de,00064h		;382c   ; los puntos: 0x0064
	call suma_puntos		;382f   ; suma DE a los puntos y los escribe
	ret			;3832   ; fin de revienta_1000
revienta_500:		; Revienta: 500 puntos
	ld (ix+00bh),00bh		;3833   ; tipo: 0x0B
	ld (ix+003h),000h		;3837   ; estado, a cero
	ld (ix+00ah),000h		;383b   ; postura, a cero
	ld de,00032h		;383f   ; los puntos: 0x0032
	call suma_puntos		;3842   ; suma DE a los puntos y los escribe
	ret			;3845   ; fin de revienta_500
t_guillermo:		; Si quedan menos de diez flechas, manda al pajaro que las trae
	ld a,(09a8eh)		;3846   ; ya no viene el pajaro de las flechas
	or a			;3849   ; ya no viene el pajaro de las flechas: es cero?
	ret nz			;384a   ; sale de t_guillermo si no es cero: ya no viene el pajaro de las flechas
	ld a,(09a87h)		;384b   ; las flechas
	cp 00ah		;384e   ; las flechas: 0x0A?
	ret nc			;3850   ; sale de t_guillermo si es mayor o igual (las flechas)
	cp 001h		;3851   ; las flechas: 1?
	ret c			;3853   ; sale de t_guillermo si es menor
	ld iy,08b6eh		;3854   ; la ficha de Guillermo
	ld b,014h		;3858   ; cuantas se miran: 0x14
	ld a,00dh		;385a   ; tipo: el manojo de flechas
	call hay_uno_asi		;385c   ; acarreo si no hay ninguno de ese tipo
	ret nc			;385f   ; sale de t_guillermo si hay_uno_asi vuelve con NC
	ld iy,08bdah		;3860   ; las fichas de los que nacen
	ld b,014h		;3864   ; cuantas se miran: 0x14
	ld hl,05edah		;3866   ; lo que nace: 0x5EDA
	call suelta_algo		;3869   ; crea una ficha en un hueco de los que hay desde IY
	ret c			;386c   ; sale de t_guillermo si suelta_algo vuelve con C
	ld hl,(03f38h)		;386d   ; columna de la ventana
	add hl,hl			;3870   ; x 8: columna de la ventana
	add hl,hl			;3871   ; x 8: columna de la ventana
	add hl,hl			;3872   ; x 8: columna de la ventana
	ld de,000e8h		;3873   ; 232: para sumarlo
	add hl,de			;3876   ; columna de la ventana + 232: para sumarlo
	ld (iy+00eh),l		;3877   ; guarda X
	ld (iy+00fh),h		;387a   ; guarda X, byte alto
	push hl			;387d   ; guarda HL mientras llama a suelta_algo
	ld iy,08bdah		;387e   ; las fichas de los que nacen
	ld b,014h		;3882   ; cuantas se miran: 0x14
	ld hl,05ed4h		;3884   ; lo que nace: 0x5ED4
	call suelta_algo		;3887   ; crea una ficha en un hueco de los que hay desde IY
	pop hl			;388a   ; HL otra vez: X
	ld (iy+00eh),l		;388b   ; guarda X
	ld (iy+00fh),h		;388e   ; guarda X, byte alto
	ret			;3891   ; fin de t_guillermo
pajaro_flechas:		; El pajaro que trae flechas
	bit 6,(ix+002h)		;3892   ; le han dado?
	jp nz,revienta_1000		;3896   ; si: revienta
	ld iy,05f42h		;3899
	call cae_y_choca		;389d   ; anima, cae y mira las losetas
	set 1,(ix+000h)		;38a0   ; pone la marca: no se guarda al salir
	ret			;38a4   ; fin de pajaro_flechas
manojo:		; El manojo de flechas que lleva el pajaro; si cae el pajaro, cae el
	set 7,(ix+002h)		;38a5   ; pone la marca: no se le puede dar
	ld iy,08b6eh		;38a9   ; la ficha de Guillermo
	ld b,014h		;38ad   ; cuantas se miran: 0x14
	ld a,00ch		;38af   ; tipo: el pajaro de las flechas
	call hay_uno_asi		;38b1   ; acarreo si no hay ninguno de ese tipo
	jr c,manojo_1		;38b4   ; si: adelante, a 0x38C2: quita la marca: no se le puede dar
	ld iy,05f47h		;38b6
	call cae_y_choca		;38ba   ; anima, cae y mira las losetas
	set 1,(ix+000h)		;38bd   ; pone la marca: no se guarda al salir
	ret			;38c1   ; fin de manojo
manojo_1:
	res 7,(ix+002h)		;38c2   ; quita la marca: no se le puede dar
	bit 6,(ix+002h)		;38c6   ; le han dado?
	jr nz,mas_flechas		;38ca   ; si: le has dado al manojo
	ld iy,05f4ch		;38cc
	call cae_y_choca		;38d0   ; anima, cae y mira las losetas
	bit 6,(ix+001h)		;38d3   ; pisa suelo?
	jp nz,revienta_500		;38d7   ; si: revienta
	ret			;38da   ; fin de manojo
mas_flechas:		; Le has dado al manojo: veinte flechas mas
	ld (ix+00bh),008h		;38db   ; tipo: 8
	ld (ix+003h),000h		;38df   ; estado, a cero
	ld (ix+00ah),000h		;38e3   ; postura, a cero
	ld a,(09a87h)		;38e7   ; las flechas
	add a,014h		;38ea   ; veinte flechas mas
	ld (09a87h),a		;38ec   ; guarda las flechas
	call escribe_flechas		;38ef   ; las flechas
	ret			;38f2   ; fin de mas_flechas
ballestero:		; El de la ballesta apunta
	bit 6,(ix+002h)		;38f3   ; le han dado?
	jp nz,revienta_1000		;38f7   ; si: revienta
	ld a,(08b71h)		;38fa   ; estado de Guillermo
	cp 004h		;38fd   ; estado de Guillermo: cae herido?
	ret nc			;38ff   ; sale de ballestero si es mayor o igual (estado de Guillermo)
	ld iy,05f54h		;3900
	call anima_a		;3904   ; la animacion que no mira hacia donde va
	inc (ix+007h)		;3907   ; cuenta propia, uno mas
	ld a,(ix+007h)		;390a   ; cuenta propia
	cp 00ah		;390d   ; cuenta propia: 0x0A?
	ret c			;390f   ; sale de ballestero si es menor (cuenta propia)
	call lado_del_heroe		;3910   ; acarreo segun a que lado esta el heroe
	ret nc			;3913   ; sale de ballestero si lado_del_heroe vuelve con NC
	ld iy,08bdah		;3914   ; las fichas de los que nacen
	ld b,014h		;3918   ; cuantas se miran: 0x14
	ld hl,05eb1h		;391a   ; lo que nace: 0x5EB1
	call suelta_algo		;391d   ; crea una ficha en un hueco de los que hay desde IY
	ret c			;3920   ; sale de ballestero si suelta_algo vuelve con C
	ld hl,0863dh		;3921   ; el sonido: 0x863D
	call pon_efecto_libre		;3924   ; en el primer canal callado
	set 1,(iy+000h)		;3927   ; pone la marca: no se guarda al salir
	ld (ix+00ah),001h		;392b   ; postura: 1
	ld (ix+003h),001h		;392f   ; estado: 1
	ret			;3933   ; fin de ballestero
ballestero_espera:		; Espera a que su flecha acabe
	bit 6,(ix+002h)		;3934   ; le han dado?
	jp nz,revienta_1000		;3938   ; si: revienta
	ld iy,08b6eh		;393b   ; la ficha de Guillermo
	ld b,014h		;393f   ; cuantas se miran: 0x14
	ld a,010h		;3941   ; tipo: virote
	call hay_uno_asi		;3943   ; acarreo si no hay ninguno de ese tipo
	ret nc			;3946   ; sale de ballestero_espera si hay_uno_asi vuelve con NC
	ld (ix+003h),000h		;3947   ; estado, a cero
	ld (ix+007h),000h		;394b   ; cuenta propia, a cero
	ret			;394f   ; fin de ballestero_espera
virote:		; La flecha de la ballesta
	bit 6,(ix+002h)		;3950   ; le han dado?
	jp nz,revienta_1000		;3954   ; si: revienta
	ld (ix+00ah),002h		;3957   ; postura: 2
	ld (ix+008h),0f0h		;395b   ; velocidad en X: 0xF0
	ld (ix+009h),010h		;395f   ; velocidad en Y: 0x10
	call suma_velocidad		;3963   ; suma la velocidad a la posicion
	ld iy,08b6eh		;3966   ; la ficha de Guillermo
	call toca_a_guillermo		;396a   ; acarreo si lo toca
	ret nc			;396d   ; sale de virote si toca_a_guillermo vuelve con NC
	ld a,004h		;396e   ; 4, para estado de Guillermo
	ld (08b71h),a		;3970   ; guarda estado de Guillermo
	set 2,(ix+000h)		;3973   ; pone la marca: hay que quitarla
	ret			;3977   ; fin de virote
dragon:		; El cuerpo del dragon
	ld a,011h		;3978   ; 0x11, para quien lleva las marcas
	ld (09a7ch),a		;397a   ; guarda quien lleva las marcas
	ld (09a86h),a		;397d   ; guarda ya se puede seguir
	ld hl,05fa3h		;3980
	ld (09a7dh),hl		;3983   ; guarda donde van las marcas
	ld hl,05eceh		;3986
	ld (09a7fh),hl		;3989   ; guarda como nace la marca
	ld iy,05f57h		;398c
	call anima_a		;3990   ; la animacion que no mira hacia donde va
	ret			;3993   ; fin de dragon
dragon_cabeza:		; La cabeza, que echa fuego
	ld iy,08b6eh		;3994   ; la ficha de Guillermo
	ld b,014h		;3998   ; cuantas se miran: 0x14
	ld a,011h		;399a   ; tipo: el dragon
	call hay_uno_asi		;399c   ; acarreo si no hay ninguno de ese tipo
	jp c,dragon_muere		;399f   ; si: el dragon cae y Guillermo sigue
	set 7,(ix+002h)		;39a2   ; pone la marca: no se le puede dar
	ld iy,05f5ah		;39a6
	call anima_a		;39aa   ; la animacion que no mira hacia donde va
	ld a,(ix+007h)		;39ad   ; cuenta propia
	inc a			;39b0   ; cuenta propia + 1
	ld (ix+007h),a		;39b1   ; guarda cuenta propia
	cp 005h		;39b4   ; cuenta propia: 5?
	ret nz			;39b6   ; sale de dragon_cabeza si no es igual
	ld (ix+007h),000h		;39b7   ; cuenta propia, a cero
	ld iy,08d42h		;39bb   ; las tres ultimas fichas
	ld b,003h		;39bf   ; cuantas se miran: 3
	ld hl,05ebdh		;39c1   ; lo que nace: 0x5EBD
	call suelta_algo		;39c4   ; crea una ficha en un hueco de los que hay desde IY
	ret c			;39c7   ; sale de dragon_cabeza si suelta_algo vuelve con C
	set 1,(iy+000h)		;39c8   ; pone la marca: no se guarda al salir
	ld (ix+003h),001h		;39cc   ; estado: 1
	ld l,(ix+00eh)		;39d0   ; X
	ld h,(ix+00fh)		;39d3   ; X, byte alto
	ld de,0fff4h		;39d6   ; 12 menos, al sumarlo
	add hl,de			;39d9   ; HL + 12 menos, al sumarlo
	ld (ix+00eh),l		;39da   ; guarda X
	ld (ix+00fh),h		;39dd   ; guarda X, byte alto
	ld (ix+00ah),001h		;39e0   ; postura: 1
	call suma_velocidad		;39e4   ; suma la velocidad a la posicion
	ret			;39e7   ; fin de dragon_cabeza
dragon_cierra:		; Cierra la boca
	ld iy,08b6eh		;39e8   ; la ficha de Guillermo
	ld b,014h		;39ec   ; cuantas se miran: 0x14
	ld a,011h		;39ee   ; tipo: el dragon
	call hay_uno_asi		;39f0   ; acarreo si no hay ninguno de ese tipo
	jp c,dragon_muere		;39f3   ; si: el dragon cae y Guillermo sigue
	ld a,(ix+007h)		;39f6   ; cuenta propia
	inc a			;39f9   ; cuenta propia + 1
	ld (ix+007h),a		;39fa   ; guarda cuenta propia
	cp 005h		;39fd   ; cuenta propia: 5?
	ret nz			;39ff   ; sale de dragon_cierra si no es igual
	ld (ix+003h),000h		;3a00   ; estado, a cero
	ld l,(ix+00eh)		;3a04   ; X
	ld h,(ix+00fh)		;3a07   ; X, byte alto
	ld de,0000ch		;3a0a   ; 12: para sumarlo
	add hl,de			;3a0d   ; HL + 12: para sumarlo
	ld (ix+00eh),l		;3a0e   ; guarda X
	ld (ix+00fh),h		;3a11   ; guarda X, byte alto
	ld (ix+007h),000h		;3a14   ; cuenta propia, a cero
	ld (ix+00ah),000h		;3a18   ; postura, a cero
	call suma_velocidad		;3a1c   ; suma la velocidad a la posicion
	ret			;3a1f   ; fin de dragon_cierra
dragon_muere:		; El dragon cae y Guillermo sigue; ya no viene el pajaro, y quedan 12 flechas
	ld a,0ffh		;3a20   ; 0xFF, para ya se puede seguir
	ld (09a86h),a		;3a22   ; guarda ya se puede seguir
	ld (09a8eh),a		;3a25   ; guarda ya no viene el pajaro de las flechas
	ld a,00ch		;3a28   ; 0x0C, para las flechas
	ld (09a87h),a		;3a2a   ; guarda las flechas
	call escribe_flechas		;3a2d   ; las flechas
	jp revienta_1000		;3a30   ; revienta
fuego:		; El fuego que echa; se le puede dar
	bit 6,(ix+002h)		;3a33   ; le han dado?
	jp nz,revienta_500		;3a37   ; si: revienta
	ld iy,05ec3h		;3a3a
	call cae_y_choca		;3a3e   ; anima, cae y mira las losetas
	bit 6,(ix+001h)		;3a41   ; pisa suelo?
	jp nz,pasa_a_chispa		;3a45   ; si: pasa a ser una chispa
	ld iy,08b6eh		;3a48   ; la ficha de Guillermo
	call toca_a_guillermo		;3a4c   ; acarreo si lo toca
	ret nc			;3a4f   ; sale de fuego si toca_a_guillermo vuelve con NC
	ld a,004h		;3a50   ; 4, para estado de Guillermo
	ld (08b71h),a		;3a52   ; guarda estado de Guillermo
	ret			;3a55   ; fin de fuego
pasa_a_chispa:		; Pasa a ser una chispa
	ld (ix+00bh),00bh		;3a56   ; tipo: 0x0B
	ld (ix+003h),000h		;3a5a   ; estado, a cero
	ld (ix+00ah),000h		;3a5e   ; postura, a cero
	ret			;3a62   ; fin de pasa_a_chispa
pasa_a_chispa_1:
	ret			;3a63   ; fin de pasa_a_chispa
paloma_vuela:		; La paloma vuela; darle es un error
	ld iy,05f5dh		;3a64
	call cae_y_choca		;3a68   ; anima, cae y mira las losetas
	bit 6,(ix+002h)		;3a6b   ; le han dado?
	ret z			;3a6f   ; no: sale de paloma_vuela
	ld (ix+00bh),016h		;3a70   ; tipo: 0x16
	ld (ix+003h),000h		;3a74   ; estado, a cero
	ld (ix+00ah),000h		;3a78   ; postura, a cero
	ret			;3a7c   ; fin de paloma_vuela
paloma_vuela_1:
	ret			;3a7d   ; fin de paloma_vuela
letrero_no:		; El letrero NO!: 500 puntos y cinco flechas menos
	set 7,(ix+002h)		;3a7e   ; pone la marca: no se le puede dar
	ld (ix+008h),000h		;3a82   ; velocidad en X, a cero
	call suma_velocidad		;3a86   ; suma la velocidad a la posicion
	ld a,(ix+007h)		;3a89   ; cuenta propia
	inc a			;3a8c   ; cuenta propia + 1
	ld (ix+007h),a		;3a8d   ; guarda cuenta propia
	cp 003h		;3a90   ; cuenta propia: 3?
	ret c			;3a92   ; sale de letrero_no si es menor
	ld (ix+00bh),00bh		;3a93   ; tipo: 0x0B
	ld (ix+003h),000h		;3a97   ; estado, a cero
	ld (ix+00ah),000h		;3a9b   ; postura, a cero
	ld hl,(09a81h)		;3a9f   ; los puntos
	ld de,0ffceh		;3aa2   ; los puntos: 0xFFCE
	adc hl,de		;3aa5   ; los puntos + los puntos: 0xFFCE
	ret m			;3aa7   ; sale de letrero_no si negativo
	call suma_puntos		;3aa8   ; suma DE a los puntos y los escribe
	ld a,(09a87h)		;3aab   ; las flechas
	sub 005h		;3aae   ; cinco flechas menos
	jp nc,letrero_no_1		;3ab0   ; no: adelante, a 0x3AB4: las flechas
	xor a			;3ab3   ; A a cero, para las flechas
letrero_no_1:
	ld (09a87h),a		;3ab4   ; guarda las flechas
	jp escribe_flechas		;3ab7   ; las flechas
conejo_espera:		; El conejo sale por un lado o por el otro
	set 1,(ix+000h)		;3aba   ; pone la marca: no se guarda al salir
	call azar		;3abe   ; un numero al azar en A
	cp 07dh		;3ac1   ; numero al azar: 0x7D?
	jr c,conejo_espera_1		;3ac3   ; si: adelante, a 0x3AE5: estado: 1
	ld l,(ix+00eh)		;3ac5   ; X
	ld h,(ix+00fh)		;3ac8   ; X, byte alto
	ld de,0fed8h		;3acb   ; 296 menos, al sumarlo
	add hl,de			;3ace   ; HL + 296 menos, al sumarlo
	ld (ix+00eh),l		;3acf   ; guarda X
	ld (ix+00fh),h		;3ad2   ; guarda X, byte alto
	ld (ix+008h),00ch		;3ad5   ; velocidad en X: 0x0C
	ld (ix+00ah),002h		;3ad9   ; postura: 2
	ld (ix+003h),002h		;3add   ; estado: 2
	call suma_velocidad		;3ae1   ; suma la velocidad a la posicion
	ret			;3ae4   ; fin de conejo_espera
conejo_espera_1:
	ld (ix+003h),001h		;3ae5   ; estado: 1
	ret			;3ae9   ; fin de conejo_espera
conejo_der:		; Corre hacia la derecha
	call vida_extra		;3aea   ; darle al conejo da una vida
	ld iy,05f5dh		;3aed
	call cae_y_choca		;3af1   ; anima, cae y mira las losetas
	ret			;3af4   ; fin de conejo_der
conejo_izq:		; Corre hacia la izquierda
	call vida_extra		;3af5   ; darle al conejo da una vida
	ld iy,05f62h		;3af8
	call cae_y_choca		;3afc   ; anima, cae y mira las losetas
	ret			;3aff   ; fin de conejo_izq
vida_extra:		; Darle al conejo da una vida
	bit 6,(ix+002h)		;3b00   ; le han dado?
	ret z			;3b04   ; no: sale de vida_extra
	ld (ix+00bh),00bh		;3b05   ; tipo: 0x0B
	ld (ix+003h),000h		;3b09   ; estado, a cero
	ld (ix+00ah),000h		;3b0d   ; postura, a cero
	ld a,(09a83h)		;3b11   ; las vidas
	inc a			;3b14   ; las vidas + 1
	ld (09a83h),a		;3b15   ; guarda las vidas
	call escribe_vidas		;3b18   ; las vidas
	ret			;3b1b   ; fin de vida_extra
serpiente_espera:		; La serpiente del puente sale por un lado o por el otro
	set 1,(ix+000h)		;3b1c   ; pone la marca: no se guarda al salir
	call azar		;3b20   ; un numero al azar en A
	cp 07dh		;3b23   ; numero al azar: 0x7D?
	jr nc,serpiente_espera_1		;3b25   ; no: adelante, a 0x3B47: estado: 1
	ld l,(ix+00eh)		;3b27   ; X
	ld h,(ix+00fh)		;3b2a   ; X, byte alto
	ld de,0fed8h		;3b2d   ; 296 menos, al sumarlo
	add hl,de			;3b30   ; HL + 296 menos, al sumarlo
	ld (ix+00eh),l		;3b31   ; guarda X
	ld (ix+00fh),h		;3b34   ; guarda X, byte alto
	ld (ix+008h),018h		;3b37   ; velocidad en X: 0x18
	ld (ix+00ah),000h		;3b3b   ; postura, a cero
	ld (ix+003h),002h		;3b3f   ; estado: 2
	call suma_velocidad		;3b43   ; suma la velocidad a la posicion
	ret			;3b46   ; fin de serpiente_espera
serpiente_espera_1:
	ld (ix+003h),001h		;3b47   ; estado: 1
	ret			;3b4b   ; fin de serpiente_espera
serpiente_asoma:		; Asoma: 5.000 puntos
	ld iy,05f67h		;3b4c
	call cae_y_choca		;3b50   ; anima, cae y mira las losetas
	ld a,(ix+007h)		;3b53   ; cuenta propia
	inc a			;3b56   ; cuenta propia + 1
	ld (ix+007h),a		;3b57   ; guarda cuenta propia
	cp 00ch		;3b5a   ; cuenta propia: 0x0C?
	jr nc,serpiente_asoma_1		;3b5c   ; no: adelante, a 0x3B76: estado: 3
	bit 6,(ix+002h)		;3b5e   ; le han dado?
	ret z			;3b62   ; no: sale de serpiente_asoma
	ld de,001f4h		;3b63   ; los puntos: 0x01F4
	call suma_puntos		;3b66   ; suma DE a los puntos y los escribe
	ld (ix+00bh),008h		;3b69   ; tipo: 8
	ld (ix+003h),000h		;3b6d   ; estado, a cero
	ld (ix+00ah),000h		;3b71   ; postura, a cero
	ret			;3b75   ; fin de serpiente_asoma
serpiente_asoma_1:
	ld (ix+003h),003h		;3b76   ; estado: 3
	ret			;3b7a   ; fin de serpiente_asoma
serpiente_cerca:		; Mas cerca: 3.000 puntos
	ld iy,05f6ch		;3b7b
	call cae_y_choca		;3b7f   ; anima, cae y mira las losetas
	bit 6,(ix+002h)		;3b82   ; le han dado?
	ret z			;3b86   ; no: sale de serpiente_cerca
	ld de,0012ch		;3b87   ; los puntos: 0x012C
	call suma_puntos		;3b8a   ; suma DE a los puntos y los escribe
	ld (ix+00bh),008h		;3b8d   ; tipo: 8
	ld (ix+003h),000h		;3b91   ; estado, a cero
	ld (ix+00ah),000h		;3b95   ; postura, a cero
	ret			;3b99   ; fin de serpiente_cerca
serpiente_muerde:		; Si llega, muerde
	call suma_velocidad		;3b9a   ; suma la velocidad a la posicion
	ld iy,08b6eh		;3b9d   ; la ficha de Guillermo
	call toca_a_guillermo		;3ba1   ; acarreo si lo toca
	jr nc,serpiente_muerde_1		;3ba4   ; no: adelante, a 0x3BAB: cuenta propia
	ld a,004h		;3ba6   ; 4, para estado
	ld (iy+003h),a		;3ba8   ; guarda estado
serpiente_muerde_1:
	ld a,(ix+007h)		;3bab   ; cuenta propia
	inc a			;3bae   ; cuenta propia + 1
	ld (ix+007h),a		;3baf   ; guarda cuenta propia
	cp 008h		;3bb2   ; cuenta propia: 8?
	jp nc,serpiente_muerde_2		;3bb4   ; no: adelante, a 0x3BD0: estado: 4
	ld iy,05f71h		;3bb7
	call cae_y_choca		;3bbb   ; anima, cae y mira las losetas
	bit 6,(ix+002h)		;3bbe   ; le han dado?
	ret z			;3bc2   ; no: sale de serpiente_muerde
	ld (ix+00bh),016h		;3bc3   ; tipo: 0x16
	ld (ix+003h),000h		;3bc7   ; estado, a cero
	ld (ix+00ah),000h		;3bcb   ; postura, a cero
	ret			;3bcf   ; fin de serpiente_muerde
serpiente_muerde_2:
	ld (ix+003h),004h		;3bd0   ; estado: 4
	ret			;3bd4   ; fin de serpiente_muerde
serpiente_se_va:		; Y se va
	ld iy,05f76h		;3bd5
	call cae_y_choca		;3bd9   ; anima, cae y mira las losetas
	ret			;3bdc   ; fin de serpiente_se_va
ninio_espera:		; El ninio con la manzana en la cabeza, quieto
	ld a,(08b71h)		;3bdd   ; estado de Guillermo
	cp 003h		;3be0   ; estado de Guillermo: plantado?
	ret nz			;3be2   ; sale de ninio_espera si no es igual (estado de Guillermo)
	ld a,(ix+006h)		;3be3   ; cuenta de caer
	cp 0ffh		;3be6   ; es 0xFF? (cuenta de caer)
	ret z			;3be8   ; sale de ninio_espera si es igual (cuenta de caer)
	set 7,(ix+002h)		;3be9   ; pone la marca: no se le puede dar
	xor a			;3bed   ; A a cero, para los ninios suben o bajan
	ld (09a85h),a		;3bee   ; guarda los ninios suben o bajan
	call azar		;3bf1   ; un numero al azar en A
	cp 032h		;3bf4   ; numero al azar: 0x32?
	ret nc			;3bf6   ; sale de ninio_espera si es mayor o igual (un numero al azar en A)
	ld (ix+003h),001h		;3bf7   ; estado: 1
	ld hl,0863dh		;3bfb   ; el sonido: 0x863D
	call pon_efecto_libre		;3bfe   ; en el primer canal callado
	ret			;3c01   ; fin de ninio_espera
ninio_salta:		; Salta, y la manzana con el
	ld a,001h		;3c02   ; 1, para los ninios suben o bajan
	ld (09a85h),a		;3c04   ; guarda los ninios suben o bajan
	ld a,(ix+00ch)		;3c07   ; Y
	sub 004h		;3c0a   ; Y - 4
	ld (ix+00ch),a		;3c0c   ; guarda Y
	call suma_velocidad		;3c0f   ; suma la velocidad a la posicion
	ld a,(ix+007h)		;3c12   ; cuenta propia
	inc a			;3c15   ; cuenta propia + 1
	ld (ix+007h),a		;3c16   ; guarda cuenta propia
	cp 00ch		;3c19   ; cuenta propia: 0x0C?
	ret c			;3c1b   ; sale de ninio_salta si es menor
	ld a,(ix+006h)		;3c1c   ; cuenta de caer
	cp 0ffh		;3c1f   ; es 0xFF? (cuenta de caer)
	jp z,ninio_sin_manzana		;3c21   ; si: uno menos
	ld (ix+007h),000h		;3c24   ; cuenta propia, a cero
	ld (ix+003h),002h		;3c28   ; estado: 2
	ret			;3c2c   ; fin de ninio_salta
ninio_sin_manzana:		; Uno menos
	ld (ix+003h),000h		;3c2d   ; estado, a cero
	ld (ix+007h),000h		;3c31   ; cuenta propia, a cero
	ld a,(09a89h)		;3c35   ; las manzanas acertadas
	inc a			;3c38   ; las manzanas acertadas + 1
	ld (09a89h),a		;3c39   ; guarda las manzanas acertadas
	ret			;3c3c   ; fin de ninio_sin_manzana
ninio_baja:		; Vuelve a bajar
	ld a,002h		;3c3d   ; 2, para los ninios suben o bajan
	ld (09a85h),a		;3c3f   ; guarda los ninios suben o bajan
	ld a,(ix+00ch)		;3c42   ; Y
	add a,008h		;3c45   ; Y + 8
	ld (ix+00ch),a		;3c47   ; guarda Y
	call suma_velocidad		;3c4a   ; suma la velocidad a la posicion
	ld a,(ix+007h)		;3c4d   ; cuenta propia
	inc a			;3c50   ; cuenta propia + 1
	ld (ix+007h),a		;3c51   ; guarda cuenta propia
	cp 006h		;3c54   ; cuenta propia: 6?
	ret c			;3c56   ; sale de ninio_baja si es menor
	ld (ix+007h),000h		;3c57   ; cuenta propia, a cero
	ld (ix+003h),000h		;3c5b   ; estado, a cero
	ld a,(ix+006h)		;3c5f   ; cuenta de caer
	cp 0ffh		;3c62   ; es 0xFF? (cuenta de caer)
	ret nz			;3c64   ; sale de ninio_baja si no es igual (cuenta de caer)
	ld (ix+003h),001h		;3c65   ; estado: 1
	ret			;3c69   ; fin de ninio_baja
manzana:		; La manzana, en la cabeza del ninio
	ld a,(08b71h)		;3c6a   ; estado de Guillermo
	cp 003h		;3c6d   ; estado de Guillermo: plantado?
	ret nz			;3c6f   ; sale de manzana si no es igual (estado de Guillermo)
	ld a,(ix+006h)		;3c70   ; cuenta de caer
	cp 0ffh		;3c73   ; es 0xFF? (cuenta de caer)
	ret z			;3c75   ; sale de manzana si es igual (cuenta de caer)
	bit 6,(ix+002h)		;3c76   ; le han dado?
	call nz,manzana_partida		;3c7a   ; le has dado
	ld a,(09a85h)		;3c7d   ; los ninios suben o bajan
	or a			;3c80   ; los ninios suben o bajan: es cero?
	ret z			;3c81   ; sale de manzana si es cero: los ninios suben o bajan
	cp 002h		;3c82   ; los ninios suben o bajan: 2?
	jr c,manzana_1		;3c84   ; si: adelante, a 0x3C92: Y
	ld a,(ix+00ch)		;3c86   ; Y
	add a,008h		;3c89   ; Y + 8
	ld (ix+00ch),a		;3c8b   ; guarda Y
	call suma_velocidad		;3c8e   ; suma la velocidad a la posicion
	ret			;3c91   ; fin de manzana
manzana_1:
	ld a,(ix+00ch)		;3c92   ; Y
	sub 004h		;3c95   ; Y - 4
	ld (ix+00ch),a		;3c97   ; guarda Y
	call suma_velocidad		;3c9a   ; suma la velocidad a la posicion
	ret			;3c9d   ; fin de manzana
manzana_partida:		; Le has dado: ese ninio ya esta
	push ix		;3c9e   ; IX pasa a IY
	pop iy		;3ca0   ; y ya esta en IY
	ld de,0ffeeh		;3ca2   ; 18 menos, al sumarlo
	add iy,de		;3ca5   ; IY, 18 menos: a lo que sigue
	ld (iy+006h),0ffh		;3ca7   ; cuenta de caer: 0xFF
	ld (ix+006h),0ffh		;3cab   ; cuenta de caer: 0xFF
	set 7,(ix+002h)		;3caf   ; pone la marca: no se le puede dar
	set 2,(ix+000h)		;3cb3   ; pone la marca: hay que quitarla
	ret			;3cb7   ; fin de manzana_partida
t_ninio:		; Con las cinco, los ninios desaparecen
	ld a,(09a89h)		;3cb8   ; las manzanas acertadas
	cp 005h		;3cbb   ; las manzanas acertadas: 5?
	ret nz			;3cbd   ; sale de t_ninio si no es igual (las manzanas acertadas)
	ld (ix+00bh),008h		;3cbe   ; tipo: 8
	ld (ix+003h),000h		;3cc2   ; estado, a cero
	ld (ix+00ah),000h		;3cc6   ; postura, a cero
	ret			;3cca   ; fin de t_ninio
suma_puntos:		; Suma DE a los puntos y los escribe
	push ix		;3ccb   ; guarda IX mientras llama a escribe_numero
	ld hl,(09a81h)		;3ccd   ; los puntos
	add hl,de			;3cd0   ; los puntos + DE
	ld (09a81h),hl		;3cd1   ; guarda los puntos
	ld de,00000h		;3cd4   ; desde que cifra: 0
	ld b,0b0h		;3cd7   ; linea: 0xB0
	ld c,032h		;3cd9   ; columna: 0x32
	call escribe_numero		;3cdb   ; HL, con las cifras que siguen a la E
	pop ix		;3cde   ; IX otra vez, como en 0x3CCB
	ret			;3ce0   ; fin de suma_puntos
escribe_vidas:		; Las vidas; sin vidas, el final
	ld a,(09a90h)		;3ce1   ; las vidas no se acaban
	or a			;3ce4   ; las vidas no se acaban: es cero?
	ret nz			;3ce5   ; sale de escribe_vidas si no es cero: las vidas no se acaban
	push ix		;3ce6   ; guarda IX mientras llama a escribe_numero
	ld hl,(09a83h)		;3ce8   ; las vidas
	ld de,00004h		;3ceb   ; desde que cifra: 4
	ld b,0b8h		;3cee   ; linea: 0xB8
	ld c,00ch		;3cf0   ; columna: 0x0C
	call escribe_numero		;3cf2   ; HL, con las cifras que siguen a la E
	pop ix		;3cf5   ; IX otra vez: las vidas
	ld a,(09a83h)		;3cf7   ; las vidas
	or a			;3cfa   ; las vidas: es cero?
	ret nz			;3cfb   ; sale de escribe_vidas si no es cero: las vidas
game_over:		; El letrero GAME OVER y su manzana
	push ix		;3cfc   ; guarda IX mientras llama a suelta_algo
	ld ix,08b6eh		;3cfe   ; la ficha de Guillermo
	ld iy,08bdah		;3d02   ; las fichas de los que nacen
	ld b,014h		;3d06   ; cuantas se miran: 0x14
	ld hl,05ef8h		;3d08   ; lo que nace: 0x5EF8
	call suelta_algo		;3d0b   ; crea una ficha en un hueco de los que hay desde IY
	ld iy,08bdah		;3d0e   ; las fichas de los que nacen
	ld b,014h		;3d12   ; cuantas se miran: 0x14
	ld hl,05ef2h		;3d14   ; lo que nace: 0x5EF2
	call suelta_algo		;3d17   ; crea una ficha en un hueco de los que hay desde IY
	pop ix		;3d1a   ; IX otra vez, como en 0x3CFC
	ret			;3d1c   ; fin de game_over
escribe_flechas:		; Las flechas; sin flechas, el final
	push ix		;3d1d   ; guarda IX mientras llama a escribe_numero
	ld hl,(09a87h)		;3d1f   ; las flechas
	ld de,00003h		;3d22   ; desde que cifra: 3
	ld b,0b8h		;3d25   ; linea: 0xB8
	ld c,01ch		;3d27   ; columna: 0x1C
	call escribe_numero		;3d29   ; HL, con las cifras que siguen a la E
	pop ix		;3d2c   ; IX otra vez: las flechas
	ld a,(09a87h)		;3d2e   ; las flechas
	or a			;3d31   ; las flechas: es cero?
	ret nz			;3d32   ; sale de escribe_flechas si no es cero: las flechas
	jp game_over		;3d33   ; el letrero GAME OVER y su manzana
final:		; El final: Guillermo llega hasta su hijo
	ld a,(ix+007h)		;3d36   ; cuenta propia
	or a			;3d39   ; cuenta propia: es cero?
	ret nz			;3d3a   ; sale de final si no es cero: cuenta propia
	set 7,(ix+002h)		;3d3b   ; pone la marca: no se le puede dar
	ld iy,08b6eh		;3d3f   ; la ficha de Guillermo
	call toca_a_guillermo		;3d43   ; acarreo si lo toca
	ret nc			;3d46   ; sale de final si toca_a_guillermo vuelve con NC
	ld a,003h		;3d47   ; 3, para estado de Guillermo
	ld (08b71h),a		;3d49   ; guarda estado de Guillermo
	ld iy,08bdah		;3d4c   ; las fichas de los que nacen
	ld b,014h		;3d50   ; cuantas se miran: 0x14
	ld hl,05ee6h		;3d52   ; lo que nace: 0x5EE6
	call suelta_algo		;3d55   ; crea una ficha en un hueco de los que hay desde IY
	ld (iy+007h),0ffh		;3d58   ; cuenta propia: 0xFF
	ld (ix+007h),0ffh		;3d5c   ; cuenta propia: 0xFF
	ld iy,08bdah		;3d60   ; las fichas de los que nacen
	ld b,014h		;3d64   ; cuantas se miran: 0x14
	ld hl,05eech		;3d66   ; lo que nace: 0x5EEC
	call suelta_algo		;3d69   ; crea una ficha en un hueco de los que hay desde IY
	ld a,0ffh		;3d6c   ; 0xFF, para ya no viene el pajaro de las flechas
	ld (09a8eh),a		;3d6e   ; guarda ya no viene el pajaro de las flechas
	ld (09a8fh),a		;3d71   ; guarda las flechas no se gastan
	ret			;3d74   ; fin de final
manzana_del_titulo:		; La manzana del titulo: al darle, empieza la partida
	set 0,(ix+001h)		;3d75   ; pone la marca: no se le puede dar con la pistola
	bit 6,(ix+002h)		;3d79   ; le han dado?
	ret z			;3d7d   ; no: sale de manzana_del_titulo
	ld a,0ffh		;3d7e   ; 0xFF, para si se juega, o el titulo
	ld (09a8bh),a		;3d80   ; guarda si se juega, o el titulo
	jp otra_partida		;3d83   ; aqui se vuelve al acabar
manzanita:		; Cada manzanita del titulo sabe que letra es
	set 7,(ix+002h)		;3d86   ; pone la marca: no se le puede dar
	ld a,(09a8ch)		;3d8a   ; manzanitas que ya tienen numero
	ld (ix+007h),a		;3d8d   ; guarda cuenta propia
	inc a			;3d90   ; manzanitas que ya tienen numero + 1
	ld (09a8ch),a		;3d91   ; guarda manzanitas que ya tienen numero
	ld (ix+003h),001h		;3d94   ; estado: 1
	ret			;3d98   ; fin de manzanita
manzanita_1:		; Cada una revienta cuando le toca
	ld a,(ix+007h)		;3d99   ; cuenta propia
	cp 008h		;3d9c   ; cuenta propia: 8?
	ret z			;3d9e   ; sale de manzanita_1 si es igual (cuenta propia)
	call azar		;3d9f   ; un numero al azar en A
	cp 019h		;3da2   ; numero al azar: 0x19?
	ret nc			;3da4   ; sale de manzanita_1 si es mayor o igual (un numero al azar en A)
	ld (ix+003h),000h		;3da5   ; estado, a cero
	ld (ix+00bh),022h		;3da9   ; tipo: 0x22
	ld (ix+00ah),000h		;3dad   ; postura, a cero
	ret			;3db1   ; fin de manzanita_1
letra_sale:		; Donde habia una manzana sale una letra
	set 7,(ix+002h)		;3db2   ; pone la marca: no se le puede dar
	ld iy,05f09h		;3db6
	call anima_a		;3dba   ; la animacion que no mira hacia donde va
	ret nc			;3dbd   ; sale de letra_sale si anima_a vuelve con NC
	ld a,(ix+007h)		;3dbe   ; cuenta propia
	add a,a			;3dc1   ; x 2: cuenta propia
	ld hl,05f80h		;3dc2   ; de que altura y con que dibujo sale cada letra
	ld e,a			;3dc5   ; cuenta propia + cuenta propia, a E
	ld d,000h		;3dc6   ; D a cero: solo cuenta E
	add hl,de			;3dc8   ; de que altura y con que dibujo sale + DE
	ld a,(hl)			;3dc9   ; lee de que altura y con que dibujo sale cada letra
	ld (ix+00ch),a		;3dca   ; guarda Y
	inc hl			;3dcd   ; HL al byte siguiente de de que altura y con que dibujo sale cada
	ld a,(hl)			;3dce   ; lee de que altura y con que dibujo sale cada letra
	ld (ix+00ah),a		;3dcf   ; guarda postura
	ld (ix+003h),000h		;3dd2   ; estado, a cero
	ld (ix+00bh),020h		;3dd6   ; tipo: 0x20
	ld a,(ix+007h)		;3dda   ; cuenta propia
	cp 008h		;3ddd   ; cuenta propia: 8?
	ret z			;3ddf   ; sale de letra_sale si es igual (cuenta propia)
	ld a,(09a8dh)		;3de0   ; letras que han salido
	inc a			;3de3   ; letras que han salido + 1
	ld (09a8dh),a		;3de4   ; guarda letras que han salido
	ld hl,085f1h		;3de7   ; el sonido: 0x85F1
	call pon_efecto_libre		;3dea   ; en el primer canal callado
	ret			;3ded   ; fin de letra_sale
quieto_en_pantalla:		; Quieto, y no se le puede dar
	set 0,(ix+001h)		;3dee   ; pone la marca: no se le puede dar con la pistola
	set 7,(ix+002h)		;3df2   ; pone la marca: no se le puede dar
	ret			;3df6   ; fin de quieto_en_pantalla
bruto_del_titulo:		; El de la porra cruza el titulo
	set 1,(ix+001h)		;3df7   ; pone la marca: no mira los obstaculos
	ld a,(09a8dh)		;3dfb   ; letras que han salido
	cp 00ch		;3dfe   ; letras que han salido: 0x0C?
	ret nz			;3e00   ; sale de bruto_del_titulo si no es igual (letras que han salido)
	set 7,(ix+002h)		;3e01   ; pone la marca: no se le puede dar
	ld iy,05f7bh		;3e05
	call cae_y_choca		;3e09   ; anima, cae y mira las losetas
	ld a,(ix+00eh)		;3e0c   ; X
	cp 0b0h		;3e0f   ; X: 0xB0?
	ret nz			;3e11   ; sale de bruto_del_titulo si no es igual (X)
	ld (ix+003h),001h		;3e12   ; estado: 1
	ret			;3e16   ; fin de bruto_del_titulo
bruto_titulo_1:		; Levanta la porra
	ld (ix+00ah),004h		;3e17   ; postura: 4
	ld (ix+009h),0f0h		;3e1b   ; velocidad en Y: 0xF0
	call suma_velocidad		;3e1f   ; suma la velocidad a la posicion
	ld (ix+003h),002h		;3e22   ; estado: 2
	ret			;3e26   ; fin de bruto_titulo_1
bruto_titulo_2:		; Golpea, y empieza la musica
	ld (ix+00ah),005h		;3e27   ; postura: 5
	ld (ix+003h),000h		;3e2b   ; estado, a cero
	ld (ix+009h),000h		;3e2f   ; velocidad en Y, a cero
	call suma_velocidad		;3e33   ; suma la velocidad a la posicion
	ld iy,08b6eh		;3e36   ; la ficha de Guillermo
	ld b,014h		;3e3a   ; cuantas se miran: 0x14
	ld a,01dh		;3e3c   ; tipo: manzanita del titulo
	call hay_uno_asi		;3e3e   ; acarreo si no hay ninguno de ese tipo
	ret c			;3e41   ; sale de bruto_titulo_2 si hay_uno_asi vuelve con C
	ld (iy+003h),000h		;3e42   ; estado, a cero
	ld (iy+00bh),022h		;3e46   ; tipo: 0x22
	ld (iy+00ah),000h		;3e4a   ; postura, a cero
	ld (ix+009h),010h		;3e4e   ; velocidad en Y: 0x10
	call suma_velocidad		;3e52   ; suma la velocidad a la posicion
	call musica_del_titulo		;3e55   ; la musica del titulo, en tres canales
	ret			;3e58   ; fin de bruto_titulo_2
rehen:		; La mujer: darle quita 1.000 puntos y una vida
	bit 6,(ix+002h)		;3e59   ; le han dado?
	ret z			;3e5d   ; no: sale de rehen
	ld (ix+00bh),016h		;3e5e   ; tipo: 0x16
	ld (ix+003h),000h		;3e62   ; estado, a cero
	ld (ix+00ah),000h		;3e66   ; postura, a cero
	ld de,0ff9ch		;3e6a   ; cien menos
	call suma_puntos		;3e6d   ; suma DE a los puntos y los escribe
	ld a,(09a83h)		;3e70   ; las vidas
	dec a			;3e73   ; las vidas - 1
	ld (09a83h),a		;3e74   ; guarda las vidas
	call escribe_vidas		;3e77   ; las vidas
	ret			;3e7a   ; fin de rehen
secuestrador:		; El que la retiene: 1.000 puntos, y otros 2.000 si ella vive
	bit 6,(ix+002h)		;3e7b   ; le han dado?
	ret z			;3e7f   ; no: sale de secuestrador
	ld (ix+00bh),008h		;3e80   ; tipo: 8
	ld (ix+003h),000h		;3e84   ; estado, a cero
	ld (ix+00ah),000h		;3e88   ; postura, a cero
	ld de,00064h		;3e8c   ; los puntos: 0x0064
	call suma_puntos		;3e8f   ; suma DE a los puntos y los escribe
	ld iy,08b6eh		;3e92   ; la ficha de Guillermo
	ld b,014h		;3e96   ; 20 vueltas
	ld a,023h		;3e98   ; tipo: la mujer
	call hay_uno_asi		;3e9a   ; acarreo si no hay ninguno de ese tipo
	ret c			;3e9d   ; sale de secuestrador si hay_uno_asi vuelve con C
	ld iy,08bdah		;3e9e   ; las fichas de los que nacen
	ld b,014h		;3ea2   ; 20 vueltas
	ld hl,05ee0h		;3ea4   ; lo que nace: 0x5EE0
	call suelta_algo		;3ea7   ; crea una ficha en un hueco de los que hay desde IY
	ret c			;3eaa   ; sale de secuestrador si suelta_algo vuelve con C
	ld de,000c8h		;3eab   ; los puntos: 0x00C8
	call suma_puntos		;3eae   ; suma DE a los puntos y los escribe
	ret			;3eb1   ; fin de secuestrador
corazon:		; El corazon de la mujer
	set 7,(ix+002h)		;3eb2   ; pone la marca: no se le puede dar
	ld a,(ix+007h)		;3eb6   ; cuenta propia
	or a			;3eb9   ; cuenta propia: es cero?
	ret nz			;3eba   ; sale de corazon si no es cero: cuenta propia
	ld iy,08b6eh		;3ebb   ; la ficha de Guillermo
	ld b,014h		;3ebf   ; 20 vueltas
	ld a,023h		;3ec1   ; tipo: la mujer
	call hay_uno_asi		;3ec3   ; acarreo si no hay ninguno de ese tipo
	ret nc			;3ec6   ; sale de corazon si hay_uno_asi vuelve con NC
	ld (ix+00bh),008h		;3ec7   ; tipo: 8
	ld (ix+003h),000h		;3ecb   ; estado, a cero
	ld (ix+00ah),000h		;3ecf   ; postura, a cero
	ret			;3ed3   ; fin de corazon
the_end:		; El letrero THE END
	set 7,(ix+002h)		;3ed4   ; pone la marca: no se le puede dar
	ld (ix+003h),001h		;3ed8   ; estado: 1
	ret			;3edc   ; fin de the_end
the_end_1:		; Espera, y al titulo
	jp acaba		;3edd   ; la musica, una espera larga y al titulo
manzana_final:		; Quieta, y no se le puede dar
	set 7,(ix+002h)		;3ee0   ; pone la marca: no se le puede dar
	ret			;3ee4   ; fin de manzana_final
letrero_game_over:		; El letrero
	set 0,(ix+001h)		;3ee5   ; pone la marca: no se le puede dar con la pistola
	set 7,(ix+002h)		;3ee9   ; pone la marca: no se le puede dar
	ld (ix+003h),001h		;3eed   ; estado: 1
	ret			;3ef1   ; fin de letrero_game_over
acaba:		; La musica, una espera larga y al titulo
	call pinta_cuadro		;3ef2   ; la ventana, los personajes y la pantalla
	call musica_del_titulo		;3ef5   ; la musica del titulo, en tres canales
	ld b,005h		;3ef8   ; 5 vueltas
acaba_1:
	ld hl,0ffffh		;3efa
acaba_2:
	dec hl			;3efd   ; HL, al byte de antes
	ld a,l			;3efe
	or h			;3eff
	jp nz,acaba_2		;3f00   ; no: atras, a 0x3EFD
	djnz acaba_1		;3f03   ; repite desde 0x3EFA, 5 vueltas
	jp al_titulo		;3f05   ; deja la partida y vuelve al titulo

; ----------------------------------------------------------------------
; DATOS nivel: El nivel: tamano y tablas
;   0x3f08..0x3f32  (42 bytes)
DATA_nivel:
	defb 000h,000h,000h,000h,032h,03fh,000h,002h,014h,000h,011h,000h,001h,000h,037h,069h	; 3f08  ....2?........7i
	defb 0e7h,05fh,0e7h,067h,090h,05ch,065h,077h,000h,000h,041h,078h,01fh,05dh,053h,097h	; 3f18  ._.g.\ew..Ax.]S.
	defb 001h,000h,014h,01eh,002h,000h,090h,000h,03ch,000h	; 3f28  ........<.

; ----------------------------------------------------------------------
; DATOS ventana: La ventana: donde se quiere a Guillermo, donde esta y cuanto
;   mide
;   0x3f32..0x3f46  (20 bytes)
DATA_ventana:
	defb 001h,000h,008h,008h,009h,009h,000h,000h,000h,000h,06eh,08bh,0d3h,08dh,01eh,014h	; 3f32  ..........n.....
	defb 002h,000h,03ch,090h	; 3f42

; ======================================================================
; CODIGO 0x3f46..0x4a35  (2799 bytes)
; ======================================================================


un_paso_del_juego:		; Mira el disparo, si quedan flechas, y mueve y pinta
	ld a,(09a87h)		;3f46   ; las flechas
	or a			;3f49   ; las flechas: es cero?
	jr z,mueve_y_pinta		;3f4a   ; si: los personajes y el cuadro
dibuja_todo:		; Un cuadro entero: mover, desplazar, pintar y volcar
	call mira_el_disparo		;3f4c   ; si se acaba de apretar un gatillo, prepara la comprobacion
	call marca_al_herido		;3f4f   ; al que le han dado le pone la marca, y con que pistola
mueve_y_pinta:		; Los personajes y el cuadro
	call mueve_a_todos		;3f52   ; recorre las fichas y llama a la rutina de cada una
pinta_cuadro:		; La ventana, los personajes y la pantalla
	call desplaza_ventanas		;3f55   ; mueve cada ventana detras del heroe
	call pinta_personajes		;3f58   ; los personajes de cada ventana
	call vuelve_a_poner		;3f5b   ; vuelve a crear los que se quedaron fuera y entran otra vez
	jp vuelca_cuadro		;3f5e   ; lleva a la VRAM los dibujos y los colores
desplaza_ventanas:		; Mueve cada ventana detras del heroe
	ld iy,(03f0ch)		;3f61   ; las ventanas del nivel
	ld b,(iy+000h)		;3f65   ; cuantas ventanas, o hacia donde no corre
	res 7,b		;3f68   ; quita el bit 7 de cuantas ventanas, o hacia donde no corre
	inc iy		;3f6a   ; IY al byte siguiente
desplaza_ventanas_1:
	push bc			;3f6c   ; guarda BC mientras llama a desplaza_x y desplaza_y
	xor a			;3f6d   ; A a cero, para losetas que ha corrido a lo ancho
	ld (08a96h),a		;3f6e   ; guarda losetas que ha corrido a lo ancho
	ld (08a97h),a		;3f71   ; guarda losetas que ha corrido a lo alto
	call desplaza_x		;3f74   ; cuanto tiene que correr a lo ancho
	call desplaza_y		;3f77   ; cuanto tiene que correr a lo alto
	ld a,(08a96h)		;3f7a   ; losetas que ha corrido a lo ancho
	ld de,(08a97h)		;3f7d   ; losetas que ha corrido a lo alto
	or e			;3f81   ; losetas que ha corrido a lo ancho, junto con losetas que ha corrido a lo alto
	jr z,desplaza_ventanas_2		;3f82   ; si: adelante, a 0x3F87
	call monta_ventana		;3f84   ; monta la ventana entera
desplaza_ventanas_2:
	ld bc,00013h		;3f87   ; 19: para sumarlo
	add iy,bc		;3f8a   ; IY, 19 mas: a lo que sigue
	pop bc			;3f8c   ; BC otra vez, como en 0x3F6C
	djnz desplaza_ventanas_1		;3f8d   ; repite desde 0x3F6C, B vueltas: losetas que ha corrido a lo ancho
	jp pinta_losetas		;3f8f   ; las losetas de la ventana, al cuadro
desplaza_x:		; Cuanto tiene que correr a lo ancho
	ld de,0000eh		;3f92
	call donde_esta_el_que_sigue		;3f95   ; la posicion del que sigue la ventana, en losetas
	ld e,(iy+005h)		;3f98   ; columna de la ventana
	ld d,(iy+006h)		;3f9b   ; columna, byte alto
	or a			;3f9e   ; sin acarreo, para restar bien
	sbc hl,de		;3f9f   ; HL - DE
	ld a,l			;3fa1
	sub (iy+001h)		;3fa2   ; columna donde se quiere a quien sigue
	ret z			;3fa5   ; sale de desplaza_x si es cero: columna donde se quiere a quien sigue
	jp m,desplaza_x_2		;3fa6   ; si es negativo, por el otro lado
	jr c,desplaza_x_2		;3fa9   ; si: adelante, a 0x3FC4: cuantas ventanas, o hacia donde no corre
	ld a,l			;3fab
	sub (iy+002h)		;3fac   ; la columna, yendo a la izquierda
	ret z			;3faf   ; sale de desplaza_x si es cero: la columna, yendo a la izquierda
	jp nc,desplaza_x_1		;3fb0   ; no: adelante, a 0x3FB4: cuantas ventanas, o hacia donde no corre
	ret			;3fb3   ; fin de desplaza_x
desplaza_x_1:
	ld e,a			;3fb4
	ld a,(iy+000h)		;3fb5   ; cuantas ventanas, o hacia donde no corre
	and 0a0h		;3fb8   ; cuantas ventanas, o hacia donde no corre: solo los bits de 0xA0
	ret nz			;3fba   ; sale de desplaza_x si no es cero: cuantas ventanas, o hacia donde no corre
	res 4,(iy+000h)		;3fbb   ; quita el bit 4: cuantas ventanas, o hacia donde no corre
	call tope_de_la_derecha		;3fbf   ; no pasa del final del nivel
	jr desplaza_x_3		;3fc2   ; adelante, a 0x3FD2: losetas que ha corrido a lo ancho
desplaza_x_2:
	ld e,a			;3fc4
	ld a,(iy+000h)		;3fc5   ; cuantas ventanas, o hacia donde no corre
	and 090h		;3fc8   ; cuantas ventanas, o hacia donde no corre: solo los bits de 0x90
	ret nz			;3fca   ; sale de desplaza_x si no es cero: cuantas ventanas, o hacia donde no corre
	res 5,(iy+000h)		;3fcb   ; quita el bit 5: cuantas ventanas, o hacia donde no corre
	call tope_de_la_izquierda		;3fcf   ; ni del principio por la izquierda
desplaza_x_3:
	ld a,e			;3fd2
	ld (08a96h),a		;3fd3   ; guarda losetas que ha corrido a lo ancho
	ld d,000h		;3fd6   ; D a cero: solo cuenta E
	bit 7,a		;3fd8   ; bit 7 de A?
	jr z,desplaza_x_4		;3fda   ; no: adelante, a 0x3FDD: columna de la ventana
	dec d			;3fdc   ; D a cero: solo cuenta E - 1
desplaza_x_4:
	ld l,(iy+005h)		;3fdd   ; columna de la ventana
	ld h,(iy+006h)		;3fe0   ; columna, byte alto
	add hl,de			;3fe3   ; HL + DE
	ld (iy+005h),l		;3fe4   ; guarda columna de la ventana
	ld (iy+006h),h		;3fe7   ; guarda columna, byte alto
	ret			;3fea   ; fin de desplaza_x
desplaza_y:		; Cuanto tiene que correr a lo alto
	ld de,0000ch		;3feb
	call donde_esta_el_que_sigue		;3fee   ; la posicion del que sigue la ventana, en losetas
	ld e,(iy+007h)		;3ff1   ; fila de la ventana
	ld d,(iy+008h)		;3ff4   ; fila, byte alto
	or a			;3ff7   ; sin acarreo, para restar bien
	sbc hl,de		;3ff8   ; HL - DE
	ld a,l			;3ffa
	sub (iy+003h)		;3ffb   ; fila donde se quiere a quien sigue
	ret z			;3ffe   ; sale de desplaza_y si es cero: fila donde se quiere a quien sigue
	jp m,desplaza_y_2		;3fff   ; si es negativo, por el otro lado
	jr c,desplaza_y_2		;4002   ; si: adelante, a 0x401D: cuantas ventanas, o hacia donde no corre
	ld a,l			;4004
	sub (iy+004h)		;4005   ; la fila, yendo hacia arriba
	ret z			;4008   ; sale de desplaza_y si es cero: la fila, yendo hacia arriba
	jp nc,desplaza_y_1		;4009   ; no: adelante, a 0x400D: cuantas ventanas, o hacia donde no corre
	ret			;400c   ; fin de desplaza_y
desplaza_y_1:
	ld e,a			;400d
	ld a,(iy+000h)		;400e   ; cuantas ventanas, o hacia donde no corre
	and 044h		;4011   ; cuantas ventanas, o hacia donde no corre: solo los bits de 0x44
	ret nz			;4013   ; sale de desplaza_y si no es cero: cuantas ventanas, o hacia donde no corre
	res 3,(iy+000h)		;4014   ; quita el bit 3: cuantas ventanas, o hacia donde no corre
	call tope_de_abajo		;4018   ; no pasa por abajo
	jr desplaza_y_3		;401b   ; adelante, a 0x402B: losetas que ha corrido a lo alto
desplaza_y_2:
	ld e,a			;401d
	ld a,(iy+000h)		;401e   ; cuantas ventanas, o hacia donde no corre
	and 048h		;4021   ; cuantas ventanas, o hacia donde no corre: solo los bits de 0x48
	ret nz			;4023   ; sale de desplaza_y si no es cero: cuantas ventanas, o hacia donde no corre
	res 2,(iy+000h)		;4024   ; quita el bit 2: cuantas ventanas, o hacia donde no corre
	call tope_de_arriba		;4028   ; ni del principio por arriba
desplaza_y_3:
	ld a,e			;402b
	ld (08a97h),a		;402c   ; guarda losetas que ha corrido a lo alto
	ld d,000h		;402f   ; D a cero: solo cuenta E
	bit 7,a		;4031   ; bit 7 de A?
	jr z,desplaza_y_4		;4033   ; no: adelante, a 0x4036: fila de la ventana
	dec d			;4035   ; D a cero: solo cuenta E - 1
desplaza_y_4:
	ld l,(iy+007h)		;4036   ; fila de la ventana
	ld h,(iy+008h)		;4039   ; fila, byte alto
	add hl,de			;403c   ; HL + DE
	ld (iy+007h),l		;403d   ; guarda fila de la ventana
	ld (iy+008h),h		;4040   ; guarda fila, byte alto
	ret			;4043   ; fin de desplaza_y
donde_esta_el_que_sigue:		; La posicion del que sigue la ventana, en losetas
	ld l,(iy+009h)		;4044   ; a quien sigue
	ld h,(iy+00ah)		;4047   ; a quien sigue, byte alto
	add hl,de			;404a   ; HL + DE
	ld a,(hl)			;404b   ; lee el byte que toca
	inc hl			;404c   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;404d
	ld l,a			;404e
	srl h		;404f   ; entre 2: a quien sigue, byte alto
	rr l		;4051   ; L: a la derecha, con el acarreo
	srl h		;4053   ; H: entre 2
	rr l		;4055   ; L: a la derecha, con el acarreo
	srl h		;4057   ; H: entre 2
	rr l		;4059   ; L: a la derecha, con el acarreo
	ret			;405b   ; fin de donde_esta_el_que_sigue
tope_de_abajo:		; No pasa por abajo
	ld l,(iy+007h)		;405c   ; fila de la ventana
	ld h,(iy+008h)		;405f   ; fila, byte alto
	ld d,000h		;4062   ; D a cero: solo cuenta E
	add hl,de			;4064   ; HL + DE
	ld bc,(04da7h)		;4065
	sbc hl,bc		;4069   ; HL - BC
	ret c			;406b   ; sale de tope_de_abajo si hay acarreo
	ld a,e			;406c
	sub l			;406d
	ld e,a			;406e
	set 2,(iy+000h)		;406f   ; pone el bit 2: cuantas ventanas, o hacia donde no corre
	ret			;4073   ; fin de tope_de_abajo
tope_de_arriba:		; Ni del principio por arriba
	ld l,(iy+007h)		;4074   ; fila de la ventana
	ld h,(iy+008h)		;4077   ; fila, byte alto
	ld bc,(03f0ah)		;407a   ; fila donde empieza el nivel
	or a			;407e   ; sin acarreo, para restar bien
	sbc hl,bc		;407f   ; HL - fila donde empieza el nivel
	ld d,0ffh		;4081
	adc hl,de		;4083   ; HL + DE
	jr z,tope_de_arriba_1		;4085   ; si: adelante, a 0x408B: pone el bit 3
	ret p			;4087   ; sale de tope_de_arriba si positivo
	ld a,e			;4088
	sub l			;4089   ; A - fila de la ventana
	ld e,a			;408a
tope_de_arriba_1:
	set 3,(iy+000h)		;408b   ; pone el bit 3: cuantas ventanas, o hacia donde no corre
	ret			;408f   ; fin de tope_de_arriba
tope_de_la_derecha:		; No pasa del final del nivel
	ld l,(iy+005h)		;4090   ; columna de la ventana
	ld h,(iy+006h)		;4093   ; columna, byte alto
	ld d,000h		;4096   ; D a cero: solo cuenta E
	add hl,de			;4098   ; HL + DE
	ld bc,(04da5h)		;4099
	sbc hl,bc		;409d   ; HL - BC
	ret c			;409f   ; sale de tope_de_la_derecha si hay acarreo
	ld a,e			;40a0
	sub l			;40a1
	ld e,a			;40a2
	set 5,(iy+000h)		;40a3   ; pone el bit 5: cuantas ventanas, o hacia donde no corre
	ret			;40a7   ; fin de tope_de_la_derecha
tope_de_la_izquierda:		; Ni del principio por la izquierda
	ld l,(iy+005h)		;40a8   ; columna de la ventana
	ld h,(iy+006h)		;40ab   ; columna, byte alto
	ld bc,(03f08h)		;40ae   ; el nivel: donde se paran las ventanas
	or a			;40b2   ; sin acarreo, para restar bien
	sbc hl,bc		;40b3   ; HL - el nivel: donde se paran las ventanas
	ld d,0ffh		;40b5
	adc hl,de		;40b7   ; HL + DE
	jr z,tope_de_la_izquierda_1		;40b9   ; si: adelante, a 0x40BF: pone el bit 4
	ret p			;40bb   ; sale de tope_de_la_izquierda si positivo
	ld a,e			;40bc
	sub l			;40bd   ; A - columna de la ventana
	ld e,a			;40be
tope_de_la_izquierda_1:
	set 4,(iy+000h)		;40bf   ; pone el bit 4: cuantas ventanas, o hacia donde no corre
	ret			;40c3   ; fin de tope_de_la_izquierda
monta_ventana:		; Monta la ventana entera
	push iy		;40c4   ; guarda IY mientras llama a monta_fondo
	xor a			;40c6   ; A a cero, para columna del trozo que se monta
	ld (08a92h),a		;40c7   ; guarda columna del trozo que se monta
	ld (08a94h),a		;40ca   ; guarda fila del trozo que se monta
	ld l,(iy+005h)		;40cd   ; columna de la ventana
	ld h,(iy+006h)		;40d0   ; columna, byte alto
	ld (08a8eh),hl		;40d3   ; guarda X de la ventana, en losetas
	ld l,(iy+007h)		;40d6   ; fila de la ventana
	ld h,(iy+008h)		;40d9   ; fila, byte alto
	ld (08a90h),hl		;40dc   ; guarda Y de la ventana, en losetas
	ld l,(iy+00bh)		;40df   ; el mapa de losetas
	ld h,(iy+00ch)		;40e2   ; el mapa, byte alto
	ld b,(iy+00dh)		;40e5   ; el final del mapa
	ld c,(iy+00eh)		;40e8   ; el final del mapa, byte alto
	call monta_fondo		;40eb   ; monta en el mapa las losetas de un trozo del nivel
	pop iy		;40ee   ; IY otra vez, como en 0x40C4
	ret			;40f0   ; fin de monta_ventana
pinta_y_vuelca:		; Pinta las losetas y vuelca el cuadro
	call pinta_losetas		;40f1   ; las losetas de la ventana, al cuadro
	jp vuelca_cuadro		;40f4   ; lleva a la VRAM los dibujos y los colores
borra_colores:		; Los colores del cuadro, a cero
	ld hl,09053h		;40f7   ; los colores del cuadro
	ld de,09054h		;40fa   ; los colores del cuadro, a cero
	ld bc,00280h		;40fd   ; 640 bytes
	ld (hl),010h		;4100   ; 0x10, en los colores del cuadro
	ldir		;4102   ; copia los colores del cuadro en: los colores del cuadro, a cero
	ret			;4104   ; fin de borra_colores
pinta_losetas:		; Las losetas de la ventana, al cuadro
	exx			;4105   ; cambia al otro juego de registros: los dibujos de las losetas
	ld de,(03f18h)		;4106   ; los dibujos de las losetas
	ld bc,(03f1ah)		;410a   ; los colores de las losetas
	exx			;410e   ; vuelve a los de antes: el cuadro montado, todo con la loseta 0
	call borra_cuadro		;410f   ; el cuadro montado, todo con la loseta 0
	ld a,(09a8bh)		;4112   ; si se juega, o el titulo
	or a			;4115   ; si se juega, o el titulo: es cero?
	jp z,borra_colores		;4116   ; si: los colores del cuadro, a cero
	ld hl,(04da3h)		;4119   ; donde se monta el cuadro
	ld de,08dd3h		;411c   ; el mapa de losetas de la ventana
	ld iy,09053h		;411f   ; los colores del cuadro
	ld bc,(03f2ah)		;4123   ; alto del cuadro, en losetas
pinta_losetas_1:
	push hl			;4127   ; guarda HL mientras llama a pinta_loseta
	push iy		;4128   ; guarda IY mientras llama a pinta_loseta
	push de			;412a   ; guarda DE, que saldra en HL
	ld a,(03f2bh)		;412b   ; ancho del cuadro, en losetas
	ld b,a			;412e   ; ancho del cuadro, en losetas, a B
pinta_losetas_2:
	ld a,(de)			;412f   ; lee el mapa de losetas de la ventana
	exx			;4130   ; cambia al otro juego de registros
	ld l,a			;4131   ; ancho del cuadro, en losetas, a L
	ld h,000h		;4132
	add hl,bc			;4134   ; HL + BC
	ld l,(hl)			;4135
	ld (iy+000h),l		;4136   ; guarda cuantas ventanas, o hacia donde no corre
	exx			;4139   ; vuelve a los de antes
	or a			;413a   ; ancho del cuadro, en losetas: es cero?
	jr z,pinta_losetas_3		;413b   ; si: adelante, a 0x4149
	exx			;413d   ; cambia al otro juego de registros
	ld l,a			;413e   ; ancho del cuadro, en losetas, a L
	ld h,000h		;413f   ; H a cero, para multiplicar solo L
	add hl,hl			;4141   ; HL x 2, y quedan 2
	add hl,hl			;4142   ; HL x 2, y quedan 1
	add hl,hl			;4143   ; HL x 2, y ya esta
	add hl,de			;4144   ; HL + el mapa de losetas de la ventana
	exx			;4145   ; vuelve a los de antes: ocho bytes, sacados con la pila
	call pinta_loseta		;4146   ; ocho bytes, sacados con la pila
pinta_losetas_3:
	inc hl			;4149   ; HL al byte siguiente, para la proxima
	inc de			;414a   ; DE al byte siguiente, para la proxima
	inc iy		;414b   ; IY al byte siguiente
	djnz pinta_losetas_2		;414d   ; repite desde 0x412F, B vueltas
	pop hl			;414f   ; HL, con lo que habia en DE
	ld de,00020h		;4150   ; 32: una fila del mapa mas abajo
	add hl,de			;4153   ; HL + 32: una fila del mapa mas abajo
	pop iy		;4154   ; IY otra vez, como en 0x4128
	add iy,de		;4156   ; IY, 32 mas: a lo que sigue
	ex de,hl			;4158   ; HL pasa a DE, y al reves
	pop hl			;4159   ; HL otra vez, como en 0x4127
	ld a,c			;415a
	ld bc,00100h		;415b   ; 256: para sumarlo
	add hl,bc			;415e   ; HL + 256: para sumarlo
	ld c,a			;415f
	dec c			;4160
	jr nz,pinta_losetas_1		;4161   ; no: atras, a 0x4127: ancho del cuadro, en losetas
	ret			;4163   ; fin de pinta_losetas
pinta_loseta:		; Ocho bytes, sacados con la pila
	di			;4164   ; sin interrupciones mientras: la pila, para volver a ponerla
	push bc			;4165   ; guarda BC, que saldra en DE
	push de			;4166   ; guarda DE: hace falta para otra cosa (la pila, para volver a ponerla)
	push hl			;4167   ; guarda HL, que saldra en DE
	ld bc,00020h		;4168
	ld (08aa7h),sp		;416b   ; guarda la pila, para volver a ponerla
	exx			;416f   ; cambia al otro juego de registros
	ld sp,hl			;4170
	exx			;4171   ; vuelve a los de antes
	pop de			;4172   ; DE, con lo que habia en HL
	ld (hl),e			;4173
	add hl,bc			;4174   ; HL + BC
	ld (hl),d			;4175
	add hl,bc			;4176   ; HL + BC
	pop de			;4177   ; DE otra vez, como en 0x4166
	ld (hl),e			;4178
	add hl,bc			;4179   ; HL + BC
	ld (hl),d			;417a
	add hl,bc			;417b   ; HL + BC
	pop de			;417c   ; DE, con lo que habia en BC
	ld (hl),e			;417d
	add hl,bc			;417e   ; HL + BC
	ld (hl),d			;417f
	add hl,bc			;4180   ; HL + BC
	pop de			;4181   ; saca DE, que se guardo antes de llegar aqui
	ld (hl),e			;4182
	add hl,bc			;4183   ; HL + BC
	ld (hl),d			;4184
	ld sp,(08aa7h)		;4185   ; la pila, para volver a ponerla
	pop hl			;4189   ; saca HL, que se guardo antes de llegar aqui
	pop de			;418a   ; saca DE, que se guardo antes de llegar aqui
	pop bc			;418b   ; saca BC, que se guardo antes de llegar aqui
	ei			;418c   ; vuelven las interrupciones, y con ellas la musica
	ret			;418d   ; fin de pinta_loseta
borra_cuadro:		; El cuadro montado, todo con la loseta 0
	ld hl,(04da3h)		;418e   ; donde se monta el cuadro
	ld a,(03f2bh)		;4191   ; ancho del cuadro, en losetas
	add a,l			;4194   ; ancho del cuadro, en losetas + donde se monta el cuadro, byte bajo
	ld l,a			;4195   ; ancho del cuadro, a L
	jr nc,borra_cuadro_1		;4196   ; no: adelante, a 0x4199: alto del cuadro, en losetas
	inc h			;4198
borra_cuadro_1:
	ld a,(03f2ah)		;4199   ; alto del cuadro, en losetas
	ld bc,00020h		;419c
borra_cuadro_2:
	ex af,af'			;419f   ; guarda A en el otro juego: la loseta vacia, linea 0
	ld de,(04da9h)		;41a0   ; la loseta vacia, linea 0
	ld d,e			;41a4   ; la loseta vacia, linea 0, byte bajo, a D
	call borra_linea		;41a5   ; una linea del cuadro, de dos en dos bytes, con la pila
	add hl,bc			;41a8   ; HL + BC
	ld de,(04daah)		;41a9   ; la loseta vacia, linea 1
	ld d,e			;41ad   ; la loseta vacia, linea 1, byte bajo, a D
	call borra_linea		;41ae   ; una linea del cuadro, de dos en dos bytes, con la pila
	add hl,bc			;41b1   ; HL + BC
	ld de,(04dabh)		;41b2   ; la loseta vacia, linea 2
	ld d,e			;41b6   ; la loseta vacia, linea 2, byte bajo, a D
	call borra_linea		;41b7   ; una linea del cuadro, de dos en dos bytes, con la pila
	add hl,bc			;41ba   ; HL + BC
	ld de,(04dach)		;41bb   ; la loseta vacia, linea 3
	ld d,e			;41bf   ; la loseta vacia, linea 3, byte bajo, a D
	call borra_linea		;41c0   ; una linea del cuadro, de dos en dos bytes, con la pila
	add hl,bc			;41c3   ; HL + BC
	ld de,(04dadh)		;41c4   ; la loseta vacia, linea 4
	ld d,e			;41c8   ; la loseta vacia, linea 4, byte bajo, a D
	call borra_linea		;41c9   ; una linea del cuadro, de dos en dos bytes, con la pila
	add hl,bc			;41cc   ; HL + BC
	ld de,(04daeh)		;41cd   ; la loseta vacia, linea 5
	ld d,e			;41d1   ; la loseta vacia, linea 5, byte bajo, a D
	call borra_linea		;41d2   ; una linea del cuadro, de dos en dos bytes, con la pila
	add hl,bc			;41d5   ; HL + BC
	ld de,(04dafh)		;41d6   ; la loseta vacia, linea 6
	ld d,e			;41da   ; la loseta vacia, linea 6, byte bajo, a D
	call borra_linea		;41db   ; una linea del cuadro, de dos en dos bytes, con la pila
	add hl,bc			;41de   ; HL + BC
	ld de,(04db0h)		;41df   ; la loseta vacia, linea 7
	ld d,e			;41e3   ; la loseta vacia, linea 7, byte bajo, a D
	call borra_linea		;41e4   ; una linea del cuadro, de dos en dos bytes, con la pila
	add hl,bc			;41e7   ; HL + BC
	ex af,af'			;41e8   ; recupera el A guardado
	dec a			;41e9   ; alto del cuadro, en losetas - 1
	jr nz,borra_cuadro_2		;41ea   ; no: atras, a 0x419F: la loseta vacia, linea 0
	ret			;41ec   ; fin de borra_cuadro
pinta_personajes:		; Los personajes de cada ventana
	ld iy,(03f0ch)		;41ed   ; las ventanas del nivel
	ld b,(iy+000h)		;41f1   ; cuantas ventanas, o hacia donde no corre
	res 7,b		;41f4   ; quita el bit 7 de cuantas ventanas, o hacia donde no corre
	inc iy		;41f6   ; IY al byte siguiente: columna de la ventana
pinta_personajes_2:
	push bc			;41f8   ; guarda BC mientras llama a pinta_personajes_1
	push iy		;41f9   ; guarda IY mientras llama a pinta_personajes_1
	ld l,(iy+005h)		;41fb   ; columna de la ventana
	ld h,(iy+006h)		;41fe   ; columna, byte alto
	ld (08a8eh),hl		;4201   ; guarda X de la ventana, en losetas
	ld l,(iy+007h)		;4204   ; fila de la ventana
	ld h,(iy+008h)		;4207   ; fila, byte alto
	ld (08a90h),hl		;420a   ; guarda Y de la ventana, en losetas
	ld a,(iy+00fh)		;420d   ; ancho de la ventana
	ld (03f2ch),a		;4210   ; guarda columna de la esquina
	ld a,(iy+010h)		;4213   ; alto de la ventana
	ld (03f2dh),a		;4216   ; guarda fila de la esquina
	ld h,000h		;4219
	ld l,(iy+011h)		;421b   ; columna en la pantalla
	ld (03f30h),hl		;421e   ; guarda ancho de la ventana, en medias losetas
	ld l,(iy+012h)		;4221   ; fila en la pantalla
	ld (03f2eh),hl		;4224   ; guarda alto de la ventana, en puntos
	call pinta_personajes_1		;4227   ; uno a uno, de la ultima ficha a la primera
	ld bc,00013h		;422a   ; 19: para sumarlo
	pop iy		;422d   ; IY otra vez, como en 0x41F9
	add iy,bc		;422f   ; IY, 19 mas: a lo que sigue
	pop bc			;4231   ; BC otra vez, como en 0x41F8
	djnz pinta_personajes_2		;4232   ; repite desde 0x41F8, B vueltas: columna de la ventana
	ret			;4234   ; fin de pinta_personajes
pinta_personajes_1:		; Uno a uno, de la ultima ficha a la primera
	ld ix,08dc0h		;4235   ; la ultima ficha
	ld a,(08b6eh)		;4239   ; la ficha de Guillermo
	bit 4,a		;423c   ; bit 4 de la ficha de Guillermo?
	jr z,pinta_personajes_1_1		;423e   ; no: adelante, a 0x4244: marcas
	ld ix,08b6eh		;4240   ; la ficha de Guillermo
pinta_personajes_1_1:
	ld a,(ix+000h)		;4244   ; marcas
	cp 0ffh		;4247   ; es 0xFF? (marcas)
	ret z			;4249   ; sale de pinta_personajes_1 si es igual (marcas)
	bit 2,a		;424a   ; hay que quitarla?
	jr z,pinta_personajes_1_2		;424c   ; no: adelante, a 0x4254: se pinta sin mascara
	ld (ix+000h),000h		;424e   ; marcas, a cero
	jr pinta_personajes_1_3		;4252   ; adelante, a 0x426E: la ficha de Guillermo
pinta_personajes_1_2:
	bit 7,a		;4254   ; viva?
	jr z,pinta_personajes_1_3		;4256   ; no: adelante, a 0x426E: la ficha de Guillermo
	bit 4,(ix+000h)		;4258   ; se pinta sin mascara?
	push af			;425c   ; guarda A y banderas mientras llama a lo_de_delante y pinta_personaje
	push ix		;425d   ; guarda IX mientras llama a lo_de_delante y pinta_personaje
	call lo_de_delante		;425f   ; si hay decorado delante, que lo tape
	call pinta_personaje		;4262   ; una figura
	pop ix		;4265   ; IX otra vez: quita la marca: se pinta sin mascara
	pop af			;4267   ; A y banderas otra vez: quita la marca: se pinta sin mascara
	jr nz,pinta_personajes_1_3		;4268   ; no: adelante, a 0x426E: la ficha de Guillermo
	res 4,(ix+000h)		;426a   ; quita la marca: se pinta sin mascara
pinta_personajes_1_3:
	ld de,0ffeeh		;426e   ; 18 menos, al sumarlo
	ld a,(08b6eh)		;4271   ; la ficha de Guillermo
	bit 4,a		;4274   ; bit 4 de la ficha de Guillermo?
	jr z,pinta_personajes_1_4		;4276   ; no: adelante, a 0x427B
	ld de,00012h		;4278   ; 18: para sumarlo
pinta_personajes_1_4:
	add ix,de		;427b   ; IX, 18 mas: a lo que sigue
	jr pinta_personajes_1_1		;427d   ; atras, a 0x4244: marcas
lo_de_delante:		; Si hay decorado delante, que lo tape
	ret nz			;427f   ; sale de lo_de_delante si no es cero
	bit 0,(ix+001h)		;4280   ; no se le puede dar con la pistola?
	ret nz			;4284   ; si: sale de lo_de_delante
	ld bc,(03f22h)		;4285
	call lista_de_la_pantalla		;4289   ; IY, los obstaculos de la pantalla en que esta
	ret z			;428c   ; sale de lo_de_delante si lista_de_la_pantalla vuelve con Z
	call tamano_del_tipo		;428d   ; ancho y alto del tipo
	ld e,(ix+00eh)		;4290   ; X
	ld d,(ix+00fh)		;4293   ; X, byte alto
lo_de_delante_1:
	push bc			;4296   ; guarda BC mientras llama a se_cortan
	push iy		;4297   ; guarda IY mientras llama a se_cortan
	ld c,(iy+000h)		;4299   ; X de la izquierda
	ld b,(iy+001h)		;429c   ; X de la izquierda, byte alto
	ld iy,00000h		;429f
	add iy,bc		;42a3   ; IY + BC
	bit 7,(iy+008h)		;42a5   ; mira el bit 7: por que lados no estorba
	jr nz,lo_de_delante_2		;42a9   ; no: adelante, a 0x42DF
	ld l,(iy+002h)		;42ab   ; X de la derecha
	ld h,(iy+003h)		;42ae   ; X de la derecha, byte alto
	ld e,(ix+00eh)		;42b1   ; X
	ld d,(ix+00fh)		;42b4   ; X, byte alto
	ld c,(iy+000h)		;42b7   ; X de la izquierda
	ld b,(iy+001h)		;42ba   ; X de la izquierda, byte alto
	ld a,(08a6bh)		;42bd   ; ancho del que se mira
	call se_cortan		;42c0   ; acarreo si no se cortan dos tramos
	jr c,lo_de_delante_2		;42c3   ; si: adelante, a 0x42DF
	ld l,(iy+006h)		;42c5   ; Y de abajo
	ld h,(iy+007h)		;42c8   ; Y de abajo, byte alto
	ld e,(ix+00ch)		;42cb   ; Y
	ld d,(ix+00dh)		;42ce   ; Y, byte alto
	ld c,(iy+004h)		;42d1   ; Y de arriba
	ld b,(iy+005h)		;42d4   ; Y de arriba, byte alto
	ld a,(08a6ah)		;42d7   ; alto del que se mira
	call se_cortan		;42da   ; acarreo si no se cortan dos tramos
	jr nc,tapado		;42dd   ; no: lo pinta con lo de delante
lo_de_delante_2:
	pop iy		;42df   ; IY otra vez, como en 0x4297
	inc iy		;42e1   ; IY al byte siguiente
	inc iy		;42e3   ; IY al byte siguiente
	pop bc			;42e5   ; BC otra vez, como en 0x4296
	djnz lo_de_delante_1		;42e6   ; repite desde 0x4296, B vueltas: X de la izquierda
	ret			;42e8   ; fin de lo_de_delante
tapado:		; Lo pinta con lo de delante
	pop iy		;42e9   ; saca IY, que se guardo antes de llegar aqui
	pop bc			;42eb   ; saca BC, que se guardo antes de llegar aqui
	set 4,(ix+000h)		;42ec   ; pone la marca: se pinta sin mascara
	ret			;42f0   ; fin de tapado
pinta_personaje:		; Una figura: simple, de varias partes o con sprites
	set 6,(ix+000h)		;42f1   ; pone la marca: nacida aqui, sin mirar la ventana
	call sitio_de_la_figura		;42f5   ; su X y su Y en el cuadro
	ld l,(ix+00bh)		;42f8   ; tipo
	ld c,(ix+00ah)		;42fb   ; postura
	call busca_dibujo		;42fe   ; HL, el dibujo del tipo L y la postura C
	bit 7,b		;4301   ; bit 7 de B?
	jp z,pinta_parte		;4303   ; no: una parte de la figura, recortada
	res 7,b		;4306   ; quita el bit 7 de B
	ld a,b			;4308
	or a			;4309   ; A es cero?
	jp z,pinta_personaje_3		;430a   ; si: adelante, a 0x433A: marcas
	bit 6,a		;430d   ; bit 6 de A?
	jp nz,pinta_con_sprites		;430f   ; si: la figura son sprites, dos por trozo
	push af			;4312   ; guarda A y banderas mientras llama a medidas_del_dibujo y recorta
	dec hl			;4313   ; HL, al byte de antes del dibujo
	call medidas_del_dibujo		;4314   ; ancho, alto y si va sin mascara
	push hl			;4317   ; guarda HL, que saldra en IY
	ld a,b			;4318
	or a			;4319   ; A es cero?
	jr z,pinta_personaje_1		;431a   ; si: adelante, a 0x4321: marcas
	call recorta		;431c   ; que trozo de la figura se ve
	jr c,pinta_personaje_2		;431f   ; si: adelante, a 0x4337
pinta_personaje_1:
	pop iy		;4321   ; IY, con lo que habia en HL
	pop af			;4323   ; A y banderas otra vez: marcas
	ld l,(iy+000h)		;4324   ; marcas
	ld h,(iy+001h)		;4327   ; marcas de lado y suelo
	ld b,a			;432a
	call ultima_parte		;432b   ; si va del reves, empieza por la ultima
	push hl			;432e   ; HL pasa a IY
	pop iy		;432f   ; y ya esta en IY
	ld a,(08a9eh)		;4331   ; la figura va del reves
	jp pinta_personaje_4		;4334   ; adelante, a 0x4367: marcas de lado y suelo
pinta_personaje_2:
	pop hl			;4337   ; saca HL, que se guardo antes de llegar aqui
	pop hl			;4338   ; saca HL, que se guardo antes de llegar aqui
	ret			;4339   ; fin de pinta_personaje
pinta_personaje_3:
	push ix		;433a   ; guarda IX mientras llama a medidas_del_dibujo y pinta_parte
	dec hl			;433c   ; HL, al byte de antes del dibujo
	push hl			;433d   ; HL pasa a IY
	pop iy		;433e   ; y ya esta en IY
	ld l,(iy+000h)		;4340   ; marcas
	ld h,(iy+001h)		;4343   ; marcas de lado y suelo
	push iy		;4346   ; guarda IY mientras llama a medidas_del_dibujo y pinta_parte
	call medidas_del_dibujo		;4348   ; ancho, alto y si va sin mascara
	call pinta_parte		;434b   ; una parte de la figura, recortada
	pop iy		;434e   ; IY otra vez: marcas de orden
	pop ix		;4350   ; IX otra vez: marcas de orden
	ld l,(iy+002h)		;4352   ; marcas de orden
	ld h,(iy+003h)		;4355   ; estado
	ld a,(ix+007h)		;4358   ; cuenta propia
	or a			;435b   ; cuenta propia: es cero?
	ret z			;435c   ; sale de pinta_personaje si es cero: cuenta propia
	ld b,a			;435d   ; cuenta propia, a B
	call ultima_parte		;435e   ; si va del reves, empieza por la ultima
	push hl			;4361   ; HL pasa a IY
	pop iy		;4362   ; y ya esta en IY
	ld a,(08a9eh)		;4364   ; la figura va del reves
pinta_personaje_4:
	push bc			;4367   ; guarda BC mientras llama a x_en_cuartos y pinta_parte
	push iy		;4368   ; guarda IY mientras llama a x_en_cuartos y pinta_parte
	push ix		;436a   ; guarda IX mientras llama a x_en_cuartos y pinta_parte
	push af			;436c   ; guarda A y banderas mientras llama a x_en_cuartos y pinta_parte
	ld c,(iy+001h)		;436d   ; marcas de lado y suelo
	ld e,a			;4370   ; la figura va del reves, a E
	or a			;4371   ; la figura va del reves: es cero?
	jr z,pinta_personaje_5		;4372   ; si: adelante, a 0x4377: marcas
	ld c,(iy+002h)		;4374   ; marcas de orden
pinta_personaje_5:
	ld a,(iy+000h)		;4377   ; marcas
	add a,(ix+00ch)		;437a   ; Y
	ld (08aa3h),a		;437d   ; guarda Y de la figura, o fila del mapa donde se monta
	ld b,000h		;4380
	bit 7,c		;4382   ; no se le puede dar?
	jr z,pinta_personaje_6		;4384   ; no: adelante, a 0x4387: la X, de cuatro en cuatro puntos
	dec b			;4386
pinta_personaje_6:
	call x_en_cuartos		;4387   ; la X, de cuatro en cuatro puntos
	add hl,bc			;438a   ; HL + BC
	ld (08aa1h),hl		;438b   ; guarda X de la figura, o columna del mapa donde se monta
	ld l,(iy+003h)		;438e   ; estado
	ld h,(iy+004h)		;4391   ; cuadros de esta postura
	ld a,e			;4394
	xor h			;4395   ; A, comparado, bit a bit, con cuadros de esta postura
	and 080h		;4396   ; A: solo los bits de 0x80
	ld (08a9eh),a		;4398   ; guarda la figura va del reves
	res 7,h		;439b   ; quita el bit 7 de cuadros de esta postura
	ld b,(hl)			;439d
	inc hl			;439e   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;439f
	inc hl			;43a0   ; HL al byte siguiente, para la proxima
	call pinta_parte		;43a1   ; una parte de la figura, recortada
	pop af			;43a4   ; A y banderas otra vez: se pinta sin mascara
	pop ix		;43a5   ; IX otra vez: se pinta sin mascara
	pop iy		;43a7   ; IY otra vez: se pinta sin mascara
	ld de,00005h		;43a9   ; 5: para sumarlo
	bit 4,(ix+000h)		;43ac   ; se pinta sin mascara?
	jr z,pinta_personaje_7		;43b0   ; no: adelante, a 0x43B5
	ld de,0fffbh		;43b2   ; 5 menos, al sumarlo
pinta_personaje_7:
	add iy,de		;43b5   ; IY, 5 menos: a lo que sigue
	pop bc			;43b7   ; BC otra vez, como en 0x4367
	djnz pinta_personaje_4		;43b8   ; repite desde 0x4367, B vueltas: marcas de lado y suelo
	ret			;43ba   ; fin de pinta_personaje
ultima_parte:		; Si va del reves, empieza por la ultima
	bit 4,(ix+000h)		;43bb   ; se pinta sin mascara?
	ret z			;43bf   ; no: sale de ultima_parte
	ld a,b			;43c0
	dec a			;43c1
	ld e,a			;43c2
	add a,a			;43c3   ; por cuatro, y con el uno de antes, por cinco: cada parte son cinco bytes
	add a,a			;43c4   ; por cuatro, y con el uno de antes, por cinco: cada parte son cinco bytes
	add a,e			;43c5
	ld e,a			;43c6
	ld d,000h		;43c7   ; D a cero: solo cuenta E
	add hl,de			;43c9   ; HL + DE
	ret			;43ca   ; fin de ultima_parte
sitio_del_cuadro:		; DE, donde se monta el cuadro
	ld de,0b000h		;43cb   ; el cuadro que se monta
	ret			;43ce   ; fin de sitio_del_cuadro
sitio_en_vram:		; DE, donde va en la VRAM
	ld bc,(03f28h)		;43cf   ; columna de la ventana en la pantalla
	sla c		;43d3   ; columna de la ventana en la pantalla, byte bajo: x 2
	ld a,(03f29h)		;43d5   ; fila de la ventana en la pantalla
	add a,a			;43d8   ; x 8: fila de la ventana en la pantalla
	add a,a			;43d9   ; x 8: fila de la ventana en la pantalla
	add a,a			;43da   ; x 8: fila de la ventana en la pantalla
	ld b,a			;43db   ; fila de la ventana en la + + + fila de la ventana, a B
	jp dir_vram		;43dc   ; DE, la direccion de B y C en la pantalla
pinta_parte:		; Una parte de la figura, recortada
	call recorta		;43df   ; que trozo de la figura se ve
	ret c			;43e2   ; sale de pinta_parte si recorta vuelve con C
	push hl			;43e3   ; guarda HL, que saldra en BC
	push de			;43e4   ; guarda DE mientras llama a multiplica
	xor a			;43e5   ; A a cero, para la figura va corrida media loseta
	ld (08aach),a		;43e6   ; guarda la figura va corrida media loseta
	ld hl,00000h		;43e9
	ld de,(08a9dh)		;43ec   ; filas que se ven
	ld a,(08a98h)		;43f0   ; alto de la pieza o la figura
	sub e			;43f3   ; alto de la pieza o la figura - filas que se ven, byte bajo
	jr z,pinta_parte_2		;43f4   ; si: adelante, a 0x4410: columnas que se ven
	ex af,af'			;43f6   ; guarda A en el otro juego: fila donde empieza lo que se ve
	ld a,(08a9bh)		;43f7   ; fila donde empieza lo que se ve
	or a			;43fa   ; fila donde empieza lo que se ve: es cero?
	jr nz,pinta_parte_2		;43fb   ; no: adelante, a 0x4410: columnas que se ven
	ld de,(08a99h)		;43fd   ; ancho de la pieza o la figura
	ld d,000h		;4401
	ld a,(08aaeh)		;4403   ; encima o con mascara
	bit 7,a		;4406   ; bit 7 de encima o con mascara?
	jr z,pinta_parte_1		;4408   ; no: adelante, a 0x440C: HL = A x DE
	srl e		;440a   ; E: entre 2
pinta_parte_1:
	ex af,af'			;440c   ; recupera el A guardado: HL = A x DE
	call multiplica		;440d   ; HL = A x DE
pinta_parte_2:
	ld de,(08a9ch)		;4410   ; columnas que se ven
	ld a,(08a99h)		;4414   ; ancho de la pieza o la figura
	ld d,a			;4417   ; ancho de la pieza o la figura, a D
	dec d			;4418   ; ancho de la pieza o la figura - 1
	ld bc,(08a9eh)		;4419   ; la figura va del reves
	bit 7,c		;441d   ; bit 7 de la figura va del reves, byte bajo?
	jr z,pinta_parte_4		;441f   ; no: adelante, a 0x4431: columna donde empieza lo que se ve
	sub e			;4421   ; ancho de la pieza o la figura - E
	jr z,pinta_parte_3		;4422   ; si: adelante, a 0x442E
	ld e,a			;4424
	ld a,(08a9ah)		;4425   ; columna donde empieza lo que se ve
	or a			;4428   ; columna donde empieza lo que se ve: es cero?
	jr nz,pinta_parte_3		;4429   ; no: adelante, a 0x442E
	ld a,d			;442b   ; ancho de la pieza o la figura, a A
	sub e			;442c   ; ancho de la pieza o la figura - E
	ld d,a			;442d
pinta_parte_3:
	ld e,d			;442e
	jr pinta_parte_5		;442f   ; adelante, a 0x443B: encima o con mascara
pinta_parte_4:
	sub e			;4431   ; ancho de la pieza o la figura - E
	jr z,pinta_parte_7		;4432   ; si: adelante, a 0x444E: alto de la pieza o la figura
	ld e,a			;4434
	ld a,(08a9ah)		;4435   ; columna donde empieza lo que se ve
	or a			;4438   ; columna donde empieza lo que se ve: es cero?
	jr nz,pinta_parte_7		;4439   ; no: adelante, a 0x444E: alto de la pieza o la figura
pinta_parte_5:
	ld a,(08aaeh)		;443b   ; encima o con mascara
	bit 7,a		;443e   ; bit 7 de encima o con mascara?
	jr z,pinta_parte_6		;4440   ; no: adelante, a 0x444B
	srl e		;4442   ; E: entre 2
	ld a,(08aach)		;4444   ; la figura va corrida media loseta
	sbc a,a			;4447   ; la figura va corrida media loseta - la figura va corrida media loseta
	ld (08aach),a		;4448   ; guarda la figura va corrida media loseta
pinta_parte_6:
	ld d,000h		;444b   ; D a cero: solo cuenta E
	add hl,de			;444d   ; el producto + DE
pinta_parte_7:
	pop de			;444e   ; DE otra vez: alto de la pieza o la figura
	pop bc			;444f   ; BC, con lo que habia en HL
	add hl,bc			;4450   ; el producto + BC
	ld bc,(08a98h)		;4451   ; alto de la pieza o la figura
	ld a,(08aaeh)		;4455   ; encima o con mascara
	bit 7,a		;4458   ; bit 7 de encima o con mascara?
	jp z,elige_pintor		;445a   ; no: que rutina pinta
	srl b		;445d   ; alto de la pieza o la figura, byte alto: entre 2
	jp elige_pintor		;445f   ; que rutina pinta
recorta:		; Que trozo de la figura se ve; acarreo si nada
	ld (08a98h),bc		;4462   ; guarda alto de la pieza o la figura
	push hl			;4466   ; guarda HL mientras llama a se_ve y dir_cuadro
	call se_ve		;4467   ; acarreo si no se ve
	jr c,recorta_1		;446a   ; si: adelante, a 0x4484
	res 6,(ix+000h)		;446c   ; quita la marca: nacida aqui, sin mirar la ventana
	bit 5,(ix+000h)		;4470   ; no se pinta?
	jr nz,recorta_1		;4474   ; si: adelante, a 0x4484
	ld a,(08a9bh)		;4476   ; fila donde empieza lo que se ve
	ld b,a			;4479   ; fila donde empieza lo que se ve, a B
	ld a,(08a9ah)		;447a   ; columna donde empieza lo que se ve
	ld c,a			;447d   ; columna donde empieza lo que se ve, a C
	call dir_cuadro		;447e   ; DE, la direccion de B y C en el cuadro
	pop hl			;4481   ; HL otra vez, como en 0x4466
	or a			;4482   ; sin acarreo; Z si A es cero
	ret			;4483   ; fin de recorta
recorta_1:
	pop hl			;4484   ; saca HL, que se guardo antes de llegar aqui
	scf			;4485   ; acarreo: recorta dice que no
	ret			;4486   ; sale con acarreo de recorta
busca_dibujo:		; HL, el dibujo del tipo L y la postura C
	xor a			;4487   ; A a cero, para la figura va del reves
	ld (08a9eh),a		;4488   ; guarda la figura va del reves
	ld h,a			;448b
	add hl,hl			;448c   ; x 8: la figura va del reves
	add hl,hl			;448d   ; x 8: la figura va del reves
	add hl,hl			;448e   ; x 8: la figura va del reves
	ld de,059f5h		;448f   ; 23029: para sumarlo
	add hl,de			;4492   ; HL + 23029: para sumarlo
	ld e,(hl)			;4493   ; E, byte bajo de la direccion leida
	inc hl			;4494   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;4495   ; D, byte alto de la direccion leida
	ld l,c			;4496
	ld h,a			;4497
	add hl,hl			;4498   ; x 2: D, byte alto de la direccion leida
	add hl,de			;4499   ; HL + DE
	ld a,(hl)			;449a   ; lee el byte que toca
	inc hl			;449b   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;449c
	ld l,a			;449d
	bit 7,h		;449e   ; bit 7 de H?
	jr z,medidas_del_dibujo		;44a0   ; no: ancho, alto y si va sin mascara
	ld a,080h		;44a2   ; 0x80, para la figura va del reves
	ld (08a9eh),a		;44a4   ; guarda la figura va del reves
	res 7,h		;44a7   ; quita el bit 7 de H
medidas_del_dibujo:		; Ancho, alto y si va sin mascara
	ld b,(hl)			;44a9
	inc hl			;44aa   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;44ab   ; lee el byte que toca: encima o con mascara
	ld (08aaeh),a		;44ac   ; guarda encima o con mascara
	res 7,a		;44af   ; quita el bit 7 de A
	ld c,a			;44b1
	inc hl			;44b2   ; HL al byte siguiente, para la proxima
	ret			;44b3   ; fin de medidas_del_dibujo
pinta_con_sprites:		; La figura son sprites, dos por trozo: uno por color
	res 6,a		;44b4   ; quita el bit 6 de A
	srl a		;44b6   ; A: entre 2
	ld b,a			;44b8
	push bc			;44b9   ; guarda BC mientras llama a medidas_del_dibujo y recorta
	dec hl			;44ba   ; HL, al byte de antes del dibujo
	call medidas_del_dibujo		;44bb   ; ancho, alto y si va sin mascara
	push hl			;44be   ; guarda HL, que saldra en IY
	call recorta		;44bf   ; que trozo de la figura se ve
	pop iy		;44c2   ; IY, con lo que habia en HL
	pop bc			;44c4   ; BC otra vez: alto de la pieza o la figura
	ret c			;44c5   ; sale de pinta_con_sprites si hay acarreo: que trozo de la figura se ve
	ld de,(08a98h)		;44c6   ; alto de la pieza o la figura
	ld a,(08a9ch)		;44ca   ; columnas que se ven
	cp d			;44cd   ; columnas que se ven, contra alto de la pieza o la figura, byte alto
	ret nz			;44ce   ; sale de pinta_con_sprites si no es igual (columnas que se ven)
	ld a,(08a9dh)		;44cf   ; filas que se ven
	cp e			;44d2   ; filas que se ven, contra alto de la pieza o la figura, byte bajo
	ret nz			;44d3   ; sale de pinta_con_sprites si no es igual (filas que se ven)
	ld l,(iy+000h)		;44d4   ; Y de la parte
	ld h,(iy+001h)		;44d7   ; X de la parte
	push hl			;44da   ; HL pasa a IY
	pop iy		;44db   ; y ya esta en IY
	push bc			;44dd   ; guarda BC mientras llama a color_de_la_zona
	call color_de_la_zona		;44de   ; que color toca, segun la zona del nivel
	pop bc			;44e1   ; BC otra vez, como en 0x44DD
	rlca			;44e2   ; los bits altos, abajo: que color toca, segun la zona del nivel
	rlca			;44e3   ; los bits altos, abajo: que color toca, segun la zona del nivel
	rlca			;44e4   ; los bits altos, abajo: que color toca, segun la zona del nivel
	rlca			;44e5   ; los bits altos, abajo: que color toca, segun la zona del nivel
	and 00fh		;44e6   ; A: solo los bits de 0x0F
	ld (08aadh),a		;44e8   ; guarda el color de la figura
	ld a,(iy+000h)		;44eb   ; Y de la parte
	ld (08aaeh),a		;44ee   ; guarda encima o con mascara
	inc iy		;44f1   ; IY al byte siguiente
	ld de,(03f2dh)		;44f3   ; fila de la esquina
	ld a,(08a9bh)		;44f7   ; fila donde empieza lo que se ve
	add a,e			;44fa   ; fila donde empieza lo que se ve + fila de la esquina, byte bajo
	ld (08a9bh),a		;44fb   ; guarda fila donde empieza lo que se ve
	ld de,(03f28h)		;44fe   ; columna de la ventana en la pantalla
	sla e		;4502   ; x 2: columna de la ventana en la pantalla
	ld a,(08a9ah)		;4504   ; columna donde empieza lo que se ve
	add a,e			;4507   ; columna donde empieza lo que se ve + columna de la ventana en la pantalla
	ld (08a9ah),a		;4508   ; guarda columna donde empieza lo que se ve
pinta_con_sprites_1:
	push bc			;450b   ; guarda BC mientras llama a mete_sprite
	ld a,(iy+004h)		;450c   ; su dibujo, byte alto
	or a			;450f   ; su dibujo, byte alto: es cero?
	jr z,pinta_con_sprites_2		;4510   ; si: adelante, a 0x451C: el dibujo del otro color
	ld l,(iy+003h)		;4512   ; su dibujo
	ld h,a			;4515   ; su dibujo, byte alto, a H
	ld a,(08aadh)		;4516   ; el color de la figura
	call mete_sprite		;4519   ; un sprite mas a la lista
pinta_con_sprites_2:
	ld a,(iy+006h)		;451c
	or a			;451f   ; A es cero?
	jr z,pinta_con_sprites_3		;4520   ; si: adelante, a 0x452C
	ld l,(iy+005h)		;4522   ; el dibujo del otro color
	ld h,a			;4525
	ld a,(08aaeh)		;4526   ; encima o con mascara
	call mete_sprite		;4529   ; un sprite mas a la lista
pinta_con_sprites_3:
	ld bc,00007h		;452c   ; 7: para sumarlo
	add iy,bc		;452f   ; IY, 7 mas: a lo que sigue
	pop bc			;4531   ; BC otra vez, como en 0x450B
	djnz pinta_con_sprites_1		;4532   ; repite desde 0x450B, B vueltas: su dibujo, byte alto
	ret			;4534   ; fin de pinta_con_sprites
mete_sprite:		; Un sprite mas a la lista: Y, X, dibujo y color
	ex af,af'			;4535   ; guarda A en el otro juego: sprites que lleva
	ld a,(08a7ch)		;4536   ; sprites que lleva
	cp 020h		;4539   ; sprites que lleva: 0x20?
	ret z			;453b   ; sale de mete_sprite si es igual (sprites que lleva)
	call copia_dibujo		;453c   ; los 32 bytes del sprite, del derecho o del reves
	ld a,(08a9bh)		;453f   ; fila donde empieza lo que se ve
	add a,(iy+000h)		;4542   ; Y de la parte
	ld (hl),a			;4545   ; lo guarda donde apunta HL: Y de la parte
	inc hl			;4546   ; HL al byte siguiente, para la proxima
	ld a,(08a9ah)		;4547   ; columna donde empieza lo que se ve
	add a,a			;454a   ; x 4: columna donde empieza lo que se ve
	add a,a			;454b   ; x 4: columna donde empieza lo que se ve
	ld de,(08a9eh)		;454c   ; la figura va del reves
	ld d,(iy+001h)		;4550   ; X de la parte
	bit 7,e		;4553   ; bit 7 de E?
	jr z,mete_sprite_1		;4555   ; no: adelante, a 0x455A
	ld d,(iy+002h)		;4557   ; X de la parte, del reves
mete_sprite_1:
	add a,d			;455a   ; columna donde empieza lo que + columna + X de la parte, del reves
	ld (hl),a			;455b   ; lo guarda donde apunta HL
	inc hl			;455c   ; HL al byte siguiente, que es el que toca
	ld (hl),c			;455d
	inc hl			;455e   ; HL al byte siguiente, que es el que toca
	ex af,af'			;455f   ; recupera el A guardado: sprites que lleva
	ld (hl),a			;4560   ; lo guarda donde apunta HL
	ld a,(08a7ch)		;4561   ; sprites que lleva
	inc a			;4564   ; sprites que lleva + 1
	ld (08a7ch),a		;4565   ; guarda sprites que lleva
	ret			;4568   ; fin de mete_sprite
copia_dibujo:		; Los 32 bytes del sprite, del derecho o del reves
	push hl			;4569   ; guarda HL mientras llama a multiplica
	ld de,00020h		;456a   ; lo que se multiplica: 0x0020
	call multiplica		;456d   ; HL = A x DE
	ld de,092d3h		;4570   ; los dibujos de los sprites
	add hl,de			;4573   ; el producto + los dibujos de los sprites
	ex de,hl			;4574   ; HL pasa a DE: los dibujos de los sprites
	pop hl			;4575   ; HL otra vez: la figura va del reves
	ld a,(08a9eh)		;4576   ; la figura va del reves
	bit 7,a		;4579   ; bit 7 de la figura va del reves?
	jr nz,copia_dibujo_1		;457b   ; si: adelante, a 0x4581: la tabla del reves, por la mitad
	ldir		;457d   ; copia BC bytes de HL a DE
	jr copia_dibujo_4		;457f   ; adelante, a 0x45AA: sprites que lleva
copia_dibujo_1:
	push ix		;4581   ; guarda IX: el bucle lo gasta
	ld ix,04d21h		;4583   ; la tabla del reves, por la mitad
	ld bc,00010h		;4587   ; 16: para sumarlo
	add hl,bc			;458a   ; HL + 16: para sumarlo
	ld b,c			;458b   ; 16: para sumarlo, byte bajo, a B
	ld c,002h		;458c
copia_dibujo_2:
	push bc			;458e   ; guarda BC: el bucle lo gasta
copia_dibujo_3:
	ld a,(hl)			;458f   ; lee el byte que toca
	ld (04595h),a		;4590   ; lo escribe dentro de la instruccion de 0x4593
	ld a,(ix+000h)		;4593   ; el byte, ya del reves
	rlca			;4596   ; los bits altos, abajo: el byte, ya del reves
	rlca			;4597   ; los bits altos, abajo: el byte, ya del reves
	rlca			;4598   ; los bits altos, abajo: el byte, ya del reves
	rlca			;4599   ; los bits altos, abajo: el byte, ya del reves
	ld (de),a			;459a   ; lo guarda donde apunta DE
	inc de			;459b   ; DE al byte siguiente, para la proxima
	inc hl			;459c   ; HL al byte siguiente, para la proxima
	djnz copia_dibujo_3		;459d   ; repite desde 0x458F, B vueltas: el byte, ya del reves
	or a			;459f   ; el byte, ya del reves: es cero?
	ld c,020h		;45a0
	sbc hl,bc		;45a2   ; 16: para sumarlo - BC
	pop bc			;45a4   ; BC otra vez: sprites que lleva
	dec c			;45a5
	jr nz,copia_dibujo_2		;45a6   ; no: atras, a 0x458E: el byte, ya del reves
	pop ix		;45a8   ; IX otra vez: sprites que lleva
copia_dibujo_4:
	ld a,(08a7ch)		;45aa   ; sprites que lleva
	add a,a			;45ad   ; x 4: sprites que lleva
	add a,a			;45ae   ; x 4: sprites que lleva
	ld l,a			;45af   ; sprites que lleva + sprites + sprites que lleva +, a L
	ld c,a			;45b0   ; sprites que lleva + sprites + sprites que lleva +, a C
	ld h,000h		;45b1
	ld de,096d3h		;45b3   ; la tabla de sprites
	add hl,de			;45b6   ; HL + la tabla de sprites
	ret			;45b7   ; fin de copia_dibujo
vuelca_sprites:		; Los dibujos de los sprites, a la VRAM; nadie la llama
	ld a,(08a7ch)		;45b8   ; sprites que lleva
	or a			;45bb   ; sprites que lleva: es cero?
	ret z			;45bc   ; sale de vuelca_sprites si es cero: sprites que lleva
	ld de,00020h		;45bd   ; lo que se multiplica: 0x0020
	call multiplica		;45c0   ; HL = A x DE
	ld b,h			;45c3   ; el producto, byte alto, a B
	ld c,l			;45c4   ; el producto, byte bajo, a C
	ld hl,092d3h		;45c5   ; los dibujos de los sprites
	ld de,03800h		;45c8   ; direccion de la VRAM: 0x3800
	call copia_a_vram		;45cb   ; BC bytes de HL a la VRAM
vuelca_tabla:		; La tabla de sprites a la VRAM
	ld bc,00080h		;45ce   ; cuantos bytes: 0x0080
	ld hl,096d3h		;45d1   ; la tabla de sprites
	ld de,01b00h		;45d4   ; direccion de la VRAM: 0x1B00
	jp copia_a_vram		;45d7   ; BC bytes de HL a la VRAM
pon_colores:		; Pone el color de la figura en las celdas que toca
	exx			;45da   ; cambia al otro juego de registros: que color toca, segun la zona del nivel
	call color_de_la_zona		;45db   ; que color toca, segun la zona del nivel
	ld (08aadh),a		;45de   ; guarda el color de la figura
	ld bc,(08a9ah)		;45e1   ; columna donde empieza lo que se ve
	ld a,(08a9bh)		;45e5   ; fila donde empieza lo que se ve
	ld e,a			;45e8   ; fila donde empieza lo que se ve, a E
	ld b,a			;45e9   ; fila donde empieza lo que se ve, a B
	call dir_color		;45ea   ; HL, el color de esa celda en el cuadro
	ld a,(08a9ah)		;45ed   ; columna donde empieza lo que se ve
	rra			;45f0   ; columna donde empieza lo que se ve: a la derecha: el bit 0 sale al acarreo
	ld a,(08a9ch)		;45f1   ; columnas que se ven
	adc a,000h		;45f4   ; columnas que se ven + 0, con el acarreo
	rra			;45f6   ; columnas que se ven: a la derecha: el bit 0 sale al acarreo
	adc a,000h		;45f7   ; columnas que se ven + 0, con el acarreo
	ld b,a			;45f9   ; columnas que se ven, a B
	ld a,e			;45fa
	and 007h		;45fb   ; A: solo los bits de 7
	ld de,(08a9dh)		;45fd   ; filas que se ven
	add a,e			;4601   ; A + filas que se ven, byte bajo
	ld c,a			;4602
	and 007h		;4603   ; A: solo los bits de 7
	jr z,pon_colores_1		;4605   ; si: adelante, a 0x4609
	ld a,001h		;4607
pon_colores_1:
	srl c		;4609   ; C: entre 2
	srl c		;460b   ; C: entre 2
	srl c		;460d   ; C: entre 2
	add a,c			;460f
	ld c,a			;4610
	ld de,(08aadh)		;4611   ; el color de la figura
	ld d,e			;4615   ; el color de la figura, byte bajo, a D
	res 0,d		;4616   ; quita el bit 0 del color de la figura, byte bajo
pon_colores_2:
	push bc			;4618   ; guarda BC: el bucle lo gasta
	push hl			;4619   ; guarda HL: el bucle lo gasta
pon_colores_3:
	bit 0,e		;461a   ; bit 0 de E?
	jr z,pon_colores_4		;461c   ; no: adelante, a 0x4623
	ld a,(hl)			;461e   ; lee el byte que toca
	and 0f0h		;461f   ; A: solo los bits de 0xF0
	jr nz,pon_colores_5		;4621   ; no: adelante, a 0x4628
pon_colores_4:
	ld a,(hl)			;4623   ; lee el byte que toca
	and 00fh		;4624   ; A: solo los bits de 0x0F
	or d			;4626   ; A, junto con el color de la figura, byte bajo
	ld (hl),a			;4627   ; lo guarda donde apunta HL
pon_colores_5:
	inc hl			;4628   ; HL al byte siguiente, para la proxima
	djnz pon_colores_3		;4629   ; repite desde 0x461A, B vueltas
	pop hl			;462b   ; HL otra vez, como en 0x4619
	ld c,020h		;462c
	add hl,bc			;462e   ; HL + BC
	pop bc			;462f   ; BC otra vez, como en 0x4618
	dec c			;4630
	jr nz,pon_colores_2		;4631   ; no: atras, a 0x4618
	exx			;4633   ; vuelve a los de antes
	ret			;4634   ; fin de pon_colores
color_de_la_zona:		; Que color toca, segun la zona del nivel
	ld l,(ix+00bh)		;4635   ; tipo
	ld h,000h		;4638
	ld de,05c95h		;463a   ; el color de cada tipo
	add hl,de			;463d   ; HL + el color de cada tipo
	ld a,(hl)			;463e   ; lee el byte que toca
	bit 1,a		;463f   ; bit 1 del color de cada tipo?
	ret z			;4641   ; sale de color_de_la_zona si es cero
	push iy		;4642   ; guarda IY: hace falta para otra cosa (X)
	ld e,(ix+00eh)		;4644   ; X
	ld d,(ix+00fh)		;4647   ; X, byte alto
	ld bc,00003h		;464a
	ld iy,(03f1ch)		;464d   ; las zonas de color
color_de_la_zona_1:
	ld l,(iy+000h)		;4651   ; hasta que X llega la zona
	ld a,(iy+001h)		;4654   ; hasta que X, byte alto
	or a			;4657   ; hasta que X, byte alto: es cero?
	jr z,color_de_la_zona_3		;4658   ; si: adelante, a 0x4666
	ld h,a			;465a   ; hasta que X, byte alto, a H
	sbc hl,de		;465b   ; HL - DE
	jr nc,color_de_la_zona_2		;465d   ; no: adelante, a 0x4663: su color
	add iy,bc		;465f   ; IY + BC
	jr color_de_la_zona_1		;4661   ; atras, a 0x4651: hasta que X llega la zona
color_de_la_zona_2:
	ld a,(iy+002h)		;4663   ; su color
color_de_la_zona_3:
	pop iy		;4666   ; IY otra vez, como en 0x4642
	ret			;4668   ; fin de color_de_la_zona
elige_pintor:		; Que rutina pinta: del derecho o del reves, corrida o no
	call pon_colores		;4669   ; pone el color de la figura en las celdas que toca
	xor a			;466c   ; A a cero, para la figura va encima de lo que haya
	bit 4,(ix+000h)		;466d   ; se pinta sin mascara?
	jr z,elige_pintor_1		;4671   ; no: adelante, a 0x4674: la figura va encima de lo que haya
	inc a			;4673
elige_pintor_1:
	ld (08aa0h),a		;4674   ; guarda la figura va encima de lo que haya
	ld a,(08a9dh)		;4677   ; filas que se ven
elige_pintor_2:
	ex af,af'			;467a   ; guarda A en el otro juego
	push bc			;467b   ; guarda BC mientras llama a elige_forma
	push hl			;467c   ; guarda HL mientras llama a elige_forma
	push de			;467d   ; guarda DE, que saldra en HL
	ld a,(08a9ch)		;467e   ; columnas que se ven
	ld b,a			;4681   ; columnas que se ven, a B
	ex de,hl			;4682   ; HL pasa a DE: columnas que se ven
	call elige_forma		;4683   ; que rutina pinta
	pop hl			;4686   ; HL, con lo que habia en DE
	ld de,00020h		;4687   ; 32: una fila del mapa mas abajo
	add hl,de			;468a   ; HL + 32: una fila del mapa mas abajo
	ex de,hl			;468b   ; HL pasa a DE, y al reves
	pop hl			;468c   ; HL otra vez, como en 0x467C
	pop bc			;468d   ; BC otra vez, como en 0x467B
	ld a,b			;468e
	add a,l			;468f
	ld l,a			;4690
	jr nc,elige_pintor_3		;4691   ; no: adelante, a 0x4694
	inc h			;4693
elige_pintor_3:
	ex af,af'			;4694   ; recupera el A guardado
	dec a			;4695   ; filas que se ven - 1
	jr nz,elige_pintor_2		;4696   ; no: atras, a 0x467A: columnas que se ven
	ret			;4698   ; fin de elige_pintor
elige_forma:		; Que rutina pinta: del derecho o del reves, corrida o encima
	ld a,(08a9eh)		;4699   ; la figura va del reves
	or a			;469c   ; la figura va del reves: es cero?
	jp nz,pinta_a2_1		;469d   ; no: adelante, a 0x46DC: la tabla del reves, por la mitad
	ld a,(08aaeh)		;46a0   ; encima o con mascara
	bit 7,a		;46a3   ; bit 7 de encima o con mascara?
	jp nz,pinta_b2_1		;46a5   ; si: adelante, a 0x4732: la figura va corrida media loseta
	ld a,(08aa0h)		;46a8   ; la figura va encima de lo que haya
	or a			;46ab   ; la figura va encima de lo que haya: es cero?
	jp nz,pinta_d2_5		;46ac   ; no: adelante, a 0x47C8: el resto de la X, en medias losetas
	ld a,(08aabh)		;46af   ; el resto de la X, en medias losetas
	or a			;46b2   ; el resto de la X, en medias losetas: es cero?
	jr nz,pinta_a2		;46b3   ; no: la otra media
pinta_a:		; Media celda con mascara, del derecho
	ld a,(de)			;46b5   ; lee el byte que toca
	and 00fh		;46b6   ; A: solo los bits de 0x0F
	cpl			;46b8
	rlca			;46b9   ; A: gira a la izquierda
	rlca			;46ba   ; A: gira a la izquierda
	rlca			;46bb   ; A: gira a la izquierda
	rlca			;46bc   ; A: gira a la izquierda
	and (hl)			;46bd
	ld c,a			;46be
	ld a,(de)			;46bf   ; lee el byte que toca
	and 0f0h		;46c0   ; A: solo los bits de 0xF0
	or c			;46c2
	ld (hl),a			;46c3   ; lo guarda donde apunta HL
	inc de			;46c4   ; DE al byte siguiente, para la proxima
	djnz pinta_a2		;46c5   ; repite desde 0x45C8, B vueltas: BC bytes de HL a la VRAM
	ret			;46c7   ; fin de pinta_a
pinta_a2:		; La otra media
	ld a,(de)			;46c8   ; lee el byte que toca
	and 00fh		;46c9   ; el resto de la X, en medias losetas: solo los bits de 0x0F
	cpl			;46cb
	and (hl)			;46cc   ; el resto de la X, en medias losetas, solo lo comun con .
	ld c,a			;46cd   ; el resto de la X, en medias losetas, a C
	ld a,(de)			;46ce   ; lee el byte que toca
	rlca			;46cf   ; el resto de la X, en medias losetas: gira a la izquierda
	rlca			;46d0   ; el resto de la X, en medias losetas: gira a la izquierda
	rlca			;46d1   ; el resto de la X, en medias losetas: gira a la izquierda
	rlca			;46d2   ; el resto de la X, en medias losetas: gira a la izquierda
	and 00fh		;46d3   ; el resto de la X, en medias losetas: solo los bits de 0x0F
	or c			;46d5   ; el resto de la X, en medias losetas, junto con el resto de la X, en medias losetas
	ld (hl),a			;46d6   ; lo guarda donde apunta HL
	inc de			;46d7   ; DE al byte siguiente, para la proxima
	inc hl			;46d8   ; HL al byte siguiente, para la proxima
	djnz pinta_a		;46d9   ; repite desde 0x46B5, B vueltas
	ret			;46db   ; fin de pinta_a2
pinta_a2_1:
	ld ix,04d21h		;46dc   ; la tabla del reves, por la mitad
	ld a,(08aaeh)		;46e0   ; encima o con mascara
	bit 7,a		;46e3   ; bit 7 de encima o con mascara?
	jp nz,pinta_b2_7		;46e5   ; si: adelante, a 0x4777: la figura va corrida media loseta
	ld a,(08aa0h)		;46e8   ; la figura va encima de lo que haya
	or a			;46eb   ; la figura va encima de lo que haya: es cero?
	jp nz,pinta_c2_1		;46ec   ; no: adelante, a 0x4805: el resto de la X, en medias losetas
	ld a,(08aabh)		;46ef   ; el resto de la X, en medias losetas
	or a			;46f2   ; el resto de la X, en medias losetas: es cero?
	jr nz,pinta_b2		;46f3   ; no: la otra media
pinta_b:		; Media celda con mascara, del reves
	ld a,(de)			;46f5   ; lee el byte que toca
	ld (046feh),a		;46f6   ; lo escribe dentro de la instruccion de 0x46FC
	ld (0470ah),a		;46f9   ; lo escribe dentro de la instruccion de 0x4708
	ld a,(ix+000h)		;46fc   ; el byte, ya del reves
	and 00fh		;46ff   ; el byte, ya del reves: solo los bits de 0x0F
	cpl			;4701
	rlca			;4702   ; el byte, ya del reves: gira a la izquierda
	rlca			;4703   ; el byte, ya del reves: gira a la izquierda
	rlca			;4704   ; el byte, ya del reves: gira a la izquierda
	rlca			;4705   ; el byte, ya del reves: gira a la izquierda
	and (hl)			;4706   ; el byte, ya del reves, solo lo comun con .
	ld c,a			;4707   ; el byte, ya del reves, a C
	ld a,(ix+000h)		;4708   ; el byte, ya del reves
	and 0f0h		;470b   ; el byte, ya del reves: solo los bits de 0xF0
	or c			;470d   ; el byte, ya del reves, junto con el byte, ya del reves
	ld (hl),a			;470e   ; lo guarda donde apunta HL: el byte, ya del reves
	dec de			;470f   ; DE, al byte de antes
	djnz pinta_b2		;4710   ; y otra vez, con el otro lado
	ret			;4712   ; fin de pinta_b
pinta_b2:		; La otra media
	ld a,(de)			;4713   ; lee el byte que toca
	ld (0471ch),a		;4714   ; lo escribe dentro de la instruccion de 0x471A
	ld (04724h),a		;4717   ; lo escribe dentro de la instruccion de 0x4722
	ld a,(ix+000h)		;471a   ; el byte, ya del reves
	and 00fh		;471d   ; el byte, ya del reves: solo los bits de 0x0F
	cpl			;471f
	and (hl)			;4720   ; el byte, ya del reves, solo lo comun con .
	ld c,a			;4721   ; el byte, ya del reves, a C
	ld a,(ix+000h)		;4722   ; el byte, ya del reves
	rlca			;4725   ; los bits altos, abajo: el byte, ya del reves
	rlca			;4726   ; los bits altos, abajo: el byte, ya del reves
	rlca			;4727   ; los bits altos, abajo: el byte, ya del reves
	rlca			;4728   ; los bits altos, abajo: el byte, ya del reves
	and 00fh		;4729   ; el byte, ya del reves: solo los bits de 0x0F
	or c			;472b   ; el byte, ya del reves, junto con el byte, ya del reves
	ld (hl),a			;472c   ; lo guarda donde apunta HL
	dec de			;472d   ; DE, al byte de antes
	inc hl			;472e   ; HL al byte siguiente, para la proxima
	djnz pinta_b		;472f   ; repite desde 0x46F5, B vueltas: el byte, ya del reves
	ret			;4731   ; fin de pinta_b2
pinta_b2_1:
	ld a,(08aach)		;4732   ; la figura va corrida media loseta
	ld c,a			;4735   ; la figura va corrida media loseta, a C
	ld a,(08aabh)		;4736   ; el resto de la X, en medias losetas
	xor c			;4739   ; el resto de la X, en medias losetas, comparado, bit a bit, con la figura va corrida media loseta
	jr z,pinta_b2_4		;473a   ; si: adelante, a 0x475D: el resto de la X, en medias losetas
	ld c,0f0h		;473c
	ld a,(08aabh)		;473e   ; el resto de la X, en medias losetas
	or a			;4741   ; el resto de la X, en medias losetas: es cero?
	jr z,pinta_b2_2		;4742   ; si: adelante, a 0x4746
	ld c,00fh		;4744
pinta_b2_2:
	ld a,(de)			;4746   ; lee el byte que toca
	rlca			;4747   ; el resto de la X, en medias losetas: gira a la izquierda
	rlca			;4748   ; el resto de la X, en medias losetas: gira a la izquierda
	rlca			;4749   ; el resto de la X, en medias losetas: gira a la izquierda
	rlca			;474a   ; el resto de la X, en medias losetas: gira a la izquierda
	and c			;474b   ; el resto de la X, en medias losetas, solo lo comun con C
	or (hl)			;474c   ; el resto de la X, en medias losetas, junto con .
	ld (hl),a			;474d   ; lo guarda donde apunta HL
	ld a,c			;474e
	cpl			;474f
	ld c,a			;4750
	cp 0f0h		;4751   ; 0xF0?
	jr z,pinta_b2_3		;4753   ; si: adelante, a 0x4759
	inc de			;4755   ; DE al byte siguiente, para la proxima
	djnz pinta_b2_2		;4756   ; repite desde 0x4746, B vueltas
	ret			;4758   ; fin de pinta_b2
pinta_b2_3:
	inc hl			;4759   ; HL al byte siguiente, para la proxima
	djnz pinta_b2_2		;475a   ; repite desde 0x4746, B vueltas
	ret			;475c   ; fin de pinta_b2
pinta_b2_4:
	ld c,0f0h		;475d
	ld a,(08aabh)		;475f   ; el resto de la X, en medias losetas
	or a			;4762   ; el resto de la X, en medias losetas: es cero?
	jr z,pinta_b2_5		;4763   ; si: adelante, a 0x4767
	ld c,00fh		;4765
pinta_b2_5:
	ld a,(de)			;4767   ; lee el byte que toca
	and c			;4768   ; el resto de la X, en medias losetas, solo lo comun con C
	or (hl)			;4769   ; el resto de la X, en medias losetas, junto con .
	ld (hl),a			;476a   ; lo guarda donde apunta HL
	ld a,c			;476b
	cpl			;476c
	ld c,a			;476d
	cp 0f0h		;476e   ; 0xF0?
	jr nz,pinta_b2_6		;4770   ; no: adelante, a 0x4774
	inc hl			;4772   ; HL al byte siguiente, para la proxima
	inc de			;4773   ; DE al byte siguiente, para la proxima
pinta_b2_6:
	djnz pinta_b2_5		;4774   ; repite desde 0x4767, B vueltas
	ret			;4776   ; fin de pinta_b2
pinta_b2_7:
	ld a,(08aach)		;4777   ; la figura va corrida media loseta
	ld c,a			;477a   ; la figura va corrida media loseta, a C
	ld a,(08aabh)		;477b   ; el resto de la X, en medias losetas
	xor c			;477e   ; el resto de la X, en medias losetas, comparado, bit a bit, con la figura va corrida media loseta
	jr z,pinta_d2_2		;477f   ; si: adelante, a 0x47A5: el resto de la X, en medias losetas
	ld c,0f0h		;4781
	ld a,(08aabh)		;4783   ; el resto de la X, en medias losetas
	or a			;4786   ; el resto de la X, en medias losetas: es cero?
	jr z,pinta_d2		;4787   ; si: la otra media
	ld c,00fh		;4789
pinta_d2:		; La otra media
	ld a,(de)			;478b   ; lee el byte que toca
	ld (04791h),a		;478c   ; lo escribe dentro de la instruccion de 0x478F
	ld a,(ix+000h)		;478f   ; el byte, ya del reves
	rlca			;4792   ; los bits altos, abajo: el byte, ya del reves
	rlca			;4793   ; los bits altos, abajo: el byte, ya del reves
	rlca			;4794   ; los bits altos, abajo: el byte, ya del reves
	rlca			;4795   ; los bits altos, abajo: el byte, ya del reves
	and c			;4796   ; el byte, ya del reves, solo lo comun con C
	or (hl)			;4797   ; el byte, ya del reves, junto con .
	ld (hl),a			;4798   ; lo guarda donde apunta HL
	ld a,c			;4799
	cpl			;479a
	ld c,a			;479b
	cp 0f0h		;479c   ; 0xF0?
	jr nz,pinta_d2_1		;479e   ; no: adelante, a 0x47A2
	inc hl			;47a0   ; HL al byte siguiente, para la proxima
	dec de			;47a1   ; DE, al byte de antes
pinta_d2_1:
	djnz pinta_d2		;47a2   ; repite desde 0x478B, B vueltas: el byte, ya del reves
	ret			;47a4   ; fin de pinta_d2
pinta_d2_2:
	ld c,0f0h		;47a5
	ld a,(08aabh)		;47a7   ; el resto de la X, en medias losetas
	or a			;47aa   ; el resto de la X, en medias losetas: es cero?
	jr z,pinta_d2_3		;47ab   ; si: adelante, a 0x47AF: el byte, ya del reves
	ld c,00fh		;47ad
pinta_d2_3:
	ld a,(de)			;47af   ; lee el byte que toca
	ld (047b5h),a		;47b0   ; lo escribe dentro de la instruccion de 0x47B3
	ld a,(ix+000h)		;47b3   ; el byte, ya del reves
	and c			;47b6   ; el byte, ya del reves, solo lo comun con C
	or (hl)			;47b7   ; el byte, ya del reves, junto con .
	ld (hl),a			;47b8   ; lo guarda donde apunta HL: el byte, ya del reves
	ld a,c			;47b9
	cpl			;47ba
	ld c,a			;47bb
	cp 0f0h		;47bc   ; 0xF0?
	jr nz,pinta_d2_4		;47be   ; no: adelante, a 0x47C4
	inc hl			;47c0   ; HL al byte siguiente, para la proxima
	djnz pinta_d2_3		;47c1   ; repite desde 0x47AF, B vueltas: el byte, ya del reves
	ret			;47c3   ; fin de pinta_d2
pinta_d2_4:
	dec de			;47c4   ; DE, al byte de antes
	djnz pinta_d2_3		;47c5   ; repite desde 0x47AF, B vueltas: el byte, ya del reves
	ret			;47c7   ; fin de pinta_d2
pinta_d2_5:
	ld a,(08aabh)		;47c8   ; el resto de la X, en medias losetas
	or a			;47cb   ; el resto de la X, en medias losetas: es cero?
	jr z,pinta_c		;47cc   ; si: media celda sin mascara, con un borde vacio alrededor
pinta_c0:		; Empieza por la segunda media
	ld a,(hl)			;47ce   ; lee el byte que toca
	push hl			;47cf   ; guarda HL mientras llama a linea_mas_abajo
	call linea_mas_abajo		;47d0   ; HL, la fila de losetas siguiente
	or (hl)			;47d3
	pop hl			;47d4   ; HL otra vez, como en 0x47CF
	ld c,a			;47d5
	rra			;47d6   ; A: a la derecha: el bit 0 sale al acarreo
	or c			;47d7
	rla			;47d8   ; A: a la izquierda, con el acarreo
	or c			;47d9
	cpl			;47da
	ld c,a			;47db
	jr pinta_c2		;47dc   ; la otra media
pinta_c:		; Media celda sin mascara, con un borde vacio alrededor
	ld a,(hl)			;47de   ; lee el byte que toca
	push hl			;47df   ; guarda HL mientras llama a linea_mas_abajo
	call linea_mas_abajo		;47e0   ; HL, la fila de losetas siguiente
	or (hl)			;47e3
	pop hl			;47e4   ; HL otra vez, como en 0x47DF
	ld c,a			;47e5
	rra			;47e6   ; A: a la derecha: el bit 0 sale al acarreo
	or c			;47e7
	rla			;47e8   ; A: a la izquierda, con el acarreo
	or c			;47e9
	cpl			;47ea
	ld c,a			;47eb
	ld a,(de)			;47ec   ; lee el byte que toca
	and 0f0h		;47ed   ; A: solo los bits de 0xF0
	and c			;47ef
	or (hl)			;47f0
	ld (hl),a			;47f1   ; lo guarda donde apunta HL
	inc de			;47f2   ; DE al byte siguiente, para la proxima
	djnz pinta_c2		;47f3   ; repite desde 0x46F6, B vueltas: el byte, ya del reves
	ret			;47f5   ; fin de pinta_c
pinta_c2:		; La otra media
	ld a,(de)			;47f6   ; lee el byte que toca
	rlca			;47f7   ; A: gira a la izquierda
	rlca			;47f8   ; A: gira a la izquierda
	rlca			;47f9   ; A: gira a la izquierda
	rlca			;47fa   ; A: gira a la izquierda
	and 00fh		;47fb   ; A: solo los bits de 0x0F
	and c			;47fd
	or (hl)			;47fe
	ld (hl),a			;47ff   ; lo guarda donde apunta HL
	inc de			;4800   ; DE al byte siguiente, para la proxima
	inc hl			;4801   ; HL al byte siguiente, para la proxima
	djnz pinta_c		;4802   ; repite desde 0x47DE, B vueltas: HL, la fila de losetas siguiente
	ret			;4804   ; fin de pinta_c2
pinta_c2_1:
	ld a,(08aabh)		;4805   ; el resto de la X, en medias losetas
	or a			;4808   ; el resto de la X, en medias losetas: es cero?
	jr z,pinta_d		;4809   ; si: lo mismo, del reves
pinta_d0:		; Empieza por la segunda media
	ld a,(hl)			;480b   ; lee el byte que toca
	push hl			;480c   ; guarda HL mientras llama a linea_mas_abajo
	call linea_mas_abajo		;480d   ; HL, la fila de losetas siguiente
	or (hl)			;4810
	pop hl			;4811   ; HL otra vez, como en 0x480C
	ld c,a			;4812
	rra			;4813   ; A: a la derecha: el bit 0 sale al acarreo
	or c			;4814
	rla			;4815   ; A: a la izquierda, con el acarreo
	or c			;4816
	cpl			;4817
	ld c,a			;4818
	jr pinta_d_1		;4819   ; adelante, a 0x4839: el byte, ya del reves
pinta_d:		; Lo mismo, del reves
	ld a,(de)			;481b   ; lee el byte que toca
	ld (0482fh),a		;481c   ; lo escribe dentro de la instruccion de 0x482D
	ld a,(hl)			;481f   ; lee el byte que toca
	push hl			;4820   ; guarda HL mientras llama a linea_mas_abajo
	call linea_mas_abajo		;4821   ; HL, la fila de losetas siguiente
	or (hl)			;4824
	pop hl			;4825   ; HL otra vez, como en 0x4820
	ld c,a			;4826
	rra			;4827   ; A: a la derecha: el bit 0 sale al acarreo
	or c			;4828
	rla			;4829   ; A: a la izquierda, con el acarreo
	or c			;482a
	cpl			;482b
	ld c,a			;482c
	ld a,(ix+000h)		;482d   ; el byte, ya del reves
	and 0f0h		;4830   ; el byte, ya del reves: solo los bits de 0xF0
	and c			;4832   ; el byte, ya del reves, solo lo comun con C
	or (hl)			;4833   ; el byte, ya del reves, junto con .
	ld (hl),a			;4834   ; lo guarda donde apunta HL
	dec de			;4835   ; DE, al byte de antes
	djnz pinta_d_1		;4836   ; repite desde 0x4739, B vueltas: el resto de la X, en medias losetas
	ret			;4838   ; fin de pinta_d
pinta_d_1:
	ld a,(de)			;4839   ; lee el byte que toca
	ld (0483fh),a		;483a   ; lo escribe dentro de la instruccion de 0x483D
	ld a,(ix+000h)		;483d   ; el byte, ya del reves
	rlca			;4840   ; los bits altos, abajo: el byte, ya del reves
	rlca			;4841   ; los bits altos, abajo: el byte, ya del reves
	rlca			;4842   ; los bits altos, abajo: el byte, ya del reves
	rlca			;4843   ; los bits altos, abajo: el byte, ya del reves
	and 00fh		;4844   ; el byte, ya del reves: solo los bits de 0x0F
	and c			;4846   ; el byte, ya del reves, solo lo comun con C
	or (hl)			;4847   ; el byte, ya del reves, junto con .
	ld (hl),a			;4848   ; lo guarda donde apunta HL
	dec de			;4849   ; DE, al byte de antes
	inc hl			;484a   ; HL al byte siguiente, para la proxima
	djnz pinta_d		;484b   ; repite desde 0x481B, B vueltas: HL, la fila de losetas siguiente
	ret			;484d   ; fin de pinta_d
linea_mas_abajo:		; HL, la fila de losetas siguiente
	push af			;484e   ; guarda A y banderas: hace falta para otra cosa
	ld a,l			;484f
	add a,020h		;4850   ; A + 0x20
	ld l,a			;4852
	jr nc,linea_mas_abajo_1		;4853   ; no: adelante, a 0x4856
	inc h			;4855
linea_mas_abajo_1:
	pop af			;4856   ; A y banderas otra vez, como en 0x484E
	ret			;4857   ; fin de linea_mas_abajo
sitio_de_la_figura:		; Su X y su Y en el cuadro
	ld l,(ix+00ch)		;4858   ; Y
	ld h,(ix+00dh)		;485b   ; Y, byte alto
	ld (08aa3h),hl		;485e   ; guarda Y de la figura, o fila del mapa donde se monta
x_en_cuartos:		; La X, de cuatro en cuatro puntos
	ld l,(ix+00eh)		;4861   ; X
	ld h,(ix+00fh)		;4864   ; X, byte alto
	bit 7,h		;4867   ; bit 7 de X, byte alto?
	jr z,x_en_cuartos_1		;4869   ; no: adelante, a 0x486E: X de la figura
	inc hl			;486b   ; HL al byte siguiente, para la proxima
	inc hl			;486c   ; HL al byte siguiente, para la proxima
	inc hl			;486d   ; HL al byte siguiente, para la proxima
x_en_cuartos_1:
	sra h		;486e   ; X, byte alto: entre 2, con signo
	rr l		;4870   ; X: a la derecha, con el acarreo
	sra h		;4872   ; X, byte alto: entre 2, con signo
	rr l		;4874   ; X: a la derecha, con el acarreo
	ld (08aa1h),hl		;4876   ; guarda X de la figura, o columna del mapa donde se monta
	ret			;4879   ; fin de x_en_cuartos
vuelca_cuadro:		; Lleva a la VRAM los dibujos y los colores
	exx			;487a   ; cambia al otro juego de registros: donde van los colores en la VRAM
	ld de,(08a7ah)		;487b   ; donde van los colores en la VRAM
	ld hl,09053h		;487f   ; los colores del cuadro
	exx			;4882   ; vuelve a los de antes: donde se monta el cuadro
	ld hl,(04da3h)		;4883   ; donde se monta el cuadro
	ld de,(04da1h)		;4886   ; donde va el cuadro en la VRAM
	ld a,(03f2ah)		;488a   ; alto del cuadro, en losetas
	ld b,a			;488d   ; alto del cuadro, en losetas, a B
vuelca_cuadro_1:
	push bc			;488e   ; guarda BC: el bucle lo gasta
	push hl			;488f   ; guarda HL: el bucle lo gasta
	di			;4890   ; sin interrupciones mientras: al VDP
	ld a,e			;4891   ; la direccion de la VRAM, byte bajo
	out (099h),a		;4892   ; al VDP
	ld a,d			;4894   ; la direccion de la VRAM, byte alto
	and 03fh		;4895   ; solo 14 bits de direccion
	or 040h		;4897   ; bit 6: es para escribir
	out (099h),a		;4899   ; al VDP
	ld a,(03f2bh)		;489b   ; ancho del cuadro, en losetas
	ld bc,00020h		;489e   ; 32: una fila del mapa mas abajo
vuelca_cuadro_2:
	ex af,af'			;48a1   ; guarda A en el otro juego: a la VRAM
	ld a,(hl)			;48a2   ; lee donde se monta el cuadro
	out (098h),a		;48a3   ; a la VRAM
	add hl,bc			;48a5   ; donde se monta el cuadro + 32: una fila del mapa mas abajo
	ld a,(hl)			;48a6   ; lee donde se monta el cuadro
	out (098h),a		;48a7   ; a la VRAM
	add hl,bc			;48a9   ; donde se monta el cuadro + 32: una fila del mapa mas abajo
	ld a,(hl)			;48aa   ; lee donde se monta el cuadro
	out (098h),a		;48ab   ; a la VRAM
	add hl,bc			;48ad   ; donde se monta el cuadro + 32: una fila del mapa mas abajo
	ld a,(hl)			;48ae   ; lee donde se monta el cuadro
	out (098h),a		;48af   ; a la VRAM
	add hl,bc			;48b1   ; donde se monta el cuadro + 32: una fila del mapa mas abajo
	ld a,(hl)			;48b2   ; lee donde se monta el cuadro
	out (098h),a		;48b3   ; a la VRAM
	add hl,bc			;48b5   ; donde se monta el cuadro + 32: una fila del mapa mas abajo
	ld a,(hl)			;48b6   ; lee donde se monta el cuadro
	out (098h),a		;48b7   ; a la VRAM
	add hl,bc			;48b9   ; donde se monta el cuadro + 32: una fila del mapa mas abajo
	ld a,(hl)			;48ba   ; lee donde se monta el cuadro
	out (098h),a		;48bb   ; a la VRAM
	add hl,bc			;48bd   ; donde se monta el cuadro + 32: una fila del mapa mas abajo
	ld a,(hl)			;48be   ; lee donde se monta el cuadro
	out (098h),a		;48bf   ; a la VRAM
	add hl,bc			;48c1   ; donde se monta el cuadro + 32: una fila del mapa mas abajo
	dec h			;48c2   ; donde se monta el cuadro, byte alto - 1
	inc l			;48c3   ; donde se monta el cuadro, byte bajo + 1
	ex af,af'			;48c4   ; recupera el A guardado
	dec a			;48c5   ; ancho del cuadro, en losetas - 1
	jr nz,vuelca_cuadro_2		;48c6   ; no: atras, a 0x48A1: a la VRAM
	exx			;48c8   ; cambia al otro juego de registros: al VDP
	ld a,e			;48c9   ; la direccion de la VRAM, byte bajo
	out (099h),a		;48ca   ; al VDP
	ld a,d			;48cc   ; la direccion de la VRAM, byte alto
	and 03fh		;48cd   ; solo 14 bits de direccion
	or 040h		;48cf   ; bit 6: es para escribir
	out (099h),a		;48d1   ; al VDP
	ld bc,(03f2bh)		;48d3   ; ancho del cuadro, en losetas
	push hl			;48d7   ; guarda HL: el bucle lo gasta
vuelca_cuadro_3:
	ld b,008h		;48d8   ; 8 vueltas
	ld a,(hl)			;48da   ; lee el byte que toca: a la VRAM
vuelca_cuadro_4:
	out (098h),a		;48db   ; a la VRAM
	djnz vuelca_cuadro_4		;48dd   ; repite desde 0x48DB, 8 vueltas: a la VRAM
	inc hl			;48df   ; HL al byte siguiente, para la proxima
	dec c			;48e0
	jr nz,vuelca_cuadro_3		;48e1   ; no: atras, a 0x48D8: 8 vueltas
	pop hl			;48e3   ; HL otra vez, como en 0x48D7
	ld c,020h		;48e4
	add hl,bc			;48e6   ; HL + BC
	inc d			;48e7   ; donde va el cuadro en la VRAM, byte alto + 1
	exx			;48e8   ; vuelve a los de antes
	ei			;48e9   ; vuelven las interrupciones, y con ellas la musica
	pop hl			;48ea   ; HL otra vez, como en 0x488F
	inc h			;48eb
	inc d			;48ec   ; donde va el cuadro en la VRAM, byte alto + 1
	pop bc			;48ed   ; BC otra vez, como en 0x488E
	djnz vuelca_cuadro_1		;48ee   ; repite desde 0x488E, B vueltas: al VDP
	ret			;48f0   ; fin de vuelca_cuadro
dir_vram_ventana:		; DE, la direccion de B y C, contando la esquina de la ventana
	ld a,(03f2ch)		;48f1   ; columna de la esquina
	add a,c			;48f4   ; columna de la esquina + C
	ld c,a			;48f5
	ld a,(03f2dh)		;48f6   ; fila de la esquina
	add a,b			;48f9   ; fila de la esquina + B
	ld b,a			;48fa
dir_vram:		; DE, la direccion de B y C en la pantalla
	xor a			;48fb   ; A a cero, para el resto de la X, en medias losetas
	srl c		;48fc   ; C: entre 2
	sbc a,a			;48fe
	ld (08aabh),a		;48ff   ; guarda el resto de la X, en medias losetas
	ld a,b			;4902   ; fila de la ventana en la + + + fila de la ventana, a A
	and 007h		;4903   ; fila de la ventana en la + + + fila de la ventana: solo los bits de 7
	sla c		;4905   ; C: x 2
	sla c		;4907   ; C: x 2
	sla c		;4909   ; C: x 2
	add a,c			;490b   ; fila de la ventana en la + + + fila de + C
	ld e,a			;490c
	ld a,b			;490d   ; fila de la ventana en la + + + fila de la ventana, a A
	rra			;490e   ; fila de la ventana en la + + + fila de la ventana: a la derecha: el bit 0 sale al acarreo
	rra			;490f   ; fila de la ventana en la + + + fila de la ventana: a la derecha: el bit 0 sale al acarreo
	rra			;4910   ; fila de la ventana en la + + + fila de la ventana: a la derecha: el bit 0 sale al acarreo
	and 01fh		;4911   ; fila de la ventana en la + + + fila de la ventana: solo los bits de 0x1F
	ld d,a			;4913   ; fila de la ventana en la + + + fila de la ventana, a D
	ret			;4914   ; fin de dir_vram
dir_color:		; HL, el color de esa celda en el cuadro
	srl c		;4915   ; C: entre 2
	ld a,b			;4917
	ld h,000h		;4918   ; H a cero, para multiplicar solo L
	ld b,h			;491a   ; H a cero, para multiplicar solo L, a B
	and 0f8h		;491b   ; A: solo los bits de 0xF8
	ld l,a			;491d
	add hl,hl			;491e   ; HL x 2, y quedan 1
	add hl,hl			;491f   ; HL x 2, y ya esta
	add hl,bc			;4920   ; HL + BC
	ld bc,09053h		;4921   ; los colores del cuadro
	add hl,bc			;4924   ; HL + los colores del cuadro
	ret			;4925   ; fin de dir_color
dir_cuadro:		; DE, la direccion de B y C en el cuadro
	xor a			;4926   ; A a cero, para el resto de la X, en medias losetas
	ld e,a			;4927
	srl c		;4928   ; C: entre 2
	sbc a,a			;492a
	ld (08aabh),a		;492b   ; guarda el resto de la X, en medias losetas
	ld a,b			;492e
	srl a		;492f   ; A: entre 2
	rr e		;4931   ; E: a la derecha, con el acarreo
	srl a		;4933   ; A: entre 2
	rr e		;4935   ; E: a la derecha, con el acarreo
	srl a		;4937   ; A: entre 2
	rr e		;4939   ; E: a la derecha, con el acarreo
	add a,0b0h		;493b   ; A + 0xB0
	ld d,a			;493d
	ld a,c			;493e
	add a,e			;493f
	ld e,a			;4940
	ret			;4941   ; fin de dir_cuadro
se_ve:		; Acarreo si no se ve
	call se_ve_a_lo_ancho		;4942   ; acarreo si no se ve a lo ancho
	ret c			;4945   ; sale de se_ve si se_ve_a_lo_ancho vuelve con C
	jp se_ve_a_lo_alto		;4946   ; acarreo si no se ve a lo alto
se_ve_a_lo_ancho:		; Acarreo si no se ve a lo ancho
	ld hl,(08aa1h)		;4949   ; X de la figura, o columna del mapa donde se monta
	ld de,(08a8eh)		;494c   ; X de la ventana, en losetas
	sla e		;4950   ; x 2: X de la ventana, en losetas
	rl d		;4952   ; X de la ventana, en losetas, byte alto: a la izquierda, con el acarreo
	xor a			;4954   ; A a cero, y sin acarreo
	sbc hl,de		;4955   ; X de la figura - X de la ventana, en losetas
	jp p,se_ve_a_lo_ancho_1		;4957   ; si es positivo, por el otro lado
	ld de,(08a99h)		;495a   ; ancho de la pieza o la figura
	ld d,a			;495e
	add hl,de			;495f   ; X de la figura + DE
	ccf			;4960   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;4961   ; sale de se_ve_a_lo_ancho si hay acarreo
	ld a,l			;4962   ; X de la figura, a A
	or a			;4963   ; X de la figura: es cero?
	scf			;4964   ; acarreo: se_ve_a_lo_ancho dice que no
	ret z			;4965   ; sale de se_ve_a_lo_ancho si es cero
	ld e,000h		;4966
	jr se_ve_a_lo_ancho_2		;4968   ; adelante, a 0x497C: columnas que se ven
se_ve_a_lo_ancho_1:
	ex de,hl			;496a   ; HL pasa a DE: X de la figura
	ld hl,(03f30h)		;496b   ; ancho de la ventana, en medias losetas
	sbc hl,de		;496e   ; ancho de la ventana, en medias losetas - X de la figura
	ret c			;4970   ; sale de se_ve_a_lo_ancho si hay acarreo: ancho de la ventana, en medias losetas
	scf			;4971   ; acarreo: se_ve_a_lo_ancho dice que no
	ret z			;4972   ; sale de se_ve_a_lo_ancho si es cero
	ld a,l			;4973   ; ancho de la ventana, en medias losetas, byte bajo, a A
	ld bc,(08a99h)		;4974   ; ancho de la pieza o la figura
	cp c			;4978   ; ancho de la ventana, contra ancho de la pieza o la figura, byte bajo
	jr c,se_ve_a_lo_ancho_2		;4979   ; si: adelante, a 0x497C: columnas que se ven
	ld a,c			;497b   ; ancho de la pieza o la figura, byte bajo, a A
se_ve_a_lo_ancho_2:
	ld (08a9ch),a		;497c   ; guarda columnas que se ven
	ld a,e			;497f   ; X de la figura, a A
	ld (08a9ah),a		;4980   ; guarda columna donde empieza lo que se ve
	or a			;4983   ; sin acarreo; Z si A es cero
	ret			;4984   ; fin de se_ve_a_lo_ancho
se_ve_a_lo_alto:		; Acarreo si no se ve a lo alto
	ld hl,(08a90h)		;4985   ; Y de la ventana, en losetas
	add hl,hl			;4988   ; x 8: Y de la ventana, en losetas
	add hl,hl			;4989   ; x 8: Y de la ventana, en losetas
	add hl,hl			;498a   ; x 8: Y de la ventana, en losetas
	ld de,(08aa3h)		;498b   ; Y de la figura, o fila del mapa donde se monta
	ex de,hl			;498f   ; HL pasa a DE: Y de la ventana, en losetas
	xor a			;4990   ; A a cero, y sin acarreo
	sbc hl,de		;4991   ; Y de la figura - Y de la ventana, en losetas
	jp p,se_ve_a_lo_alto_1		;4993   ; si es positivo, por el otro lado
	ld de,(08a98h)		;4996   ; alto de la pieza o la figura
	ld d,a			;499a
	add hl,de			;499b   ; Y de la figura + DE
	ccf			;499c   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;499d   ; sale de se_ve_a_lo_alto si hay acarreo
	ld a,l			;499e   ; Y de la figura, a A
	or a			;499f   ; Y de la figura: es cero?
	scf			;49a0   ; acarreo: se_ve_a_lo_alto dice que no
	ret z			;49a1   ; sale de se_ve_a_lo_alto si es cero
	ld e,000h		;49a2
	jr se_ve_a_lo_alto_2		;49a4   ; adelante, a 0x49B8: filas que se ven
se_ve_a_lo_alto_1:
	ex de,hl			;49a6   ; HL pasa a DE, y al reves
	ld hl,(03f2eh)		;49a7   ; alto de la ventana, en puntos
	sbc hl,de		;49aa   ; alto de la ventana, en puntos - Y de la figura
	ret c			;49ac   ; sale de se_ve_a_lo_alto si hay acarreo: alto de la ventana, en puntos
	scf			;49ad   ; acarreo: se_ve_a_lo_alto dice que no
	ret z			;49ae   ; sale de se_ve_a_lo_alto si es cero
	ld a,l			;49af   ; alto de la ventana, en puntos, byte bajo, a A
	ld bc,(08a98h)		;49b0   ; alto de la pieza o la figura
	cp c			;49b4   ; alto de la ventana, en puntos, byte bajo, contra alto de la pieza o la figura, byte bajo
	jr c,se_ve_a_lo_alto_2		;49b5   ; si: adelante, a 0x49B8: filas que se ven
	ld a,c			;49b7   ; alto de la pieza o la figura, byte bajo, a A
se_ve_a_lo_alto_2:
	ld (08a9dh),a		;49b8   ; guarda filas que se ven
	ld a,e			;49bb   ; Y de la figura, a A
	ld (08a9bh),a		;49bc   ; guarda fila donde empieza lo que se ve
	or a			;49bf   ; sin acarreo; Z si A es cero
	ret			;49c0   ; fin de se_ve_a_lo_alto
prepara_cuadro:		; Las direcciones del cuadro y las rutinas de borrar
	call sitio_del_cuadro		;49c1   ; DE, donde se monta el cuadro
	ld (04da3h),de		;49c4   ; guarda donde se monta el cuadro
	call sitio_en_vram		;49c8   ; DE, donde va en la VRAM
	ld (04da1h),de		;49cb   ; guarda donde va el cuadro en la VRAM
	ld hl,02000h		;49cf   ; 0x2000: a lo que se suma
	add hl,de			;49d2   ; 0x2000: a lo que se suma + DE
	ld (08a7ah),hl		;49d3   ; guarda donde van los colores en la VRAM
	call sitio_del_cuadro		;49d6   ; DE, donde se monta el cuadro
	ld (04da3h),de		;49d9   ; guarda donde se monta el cuadro
	call sitio_en_vram		;49dd   ; DE, donde va en la VRAM
	ld (04da1h),de		;49e0   ; guarda donde va el cuadro en la VRAM
	ld hl,02000h		;49e4   ; 0x2000: a lo que se suma
	add hl,de			;49e7   ; 0x2000: a lo que se suma + DE
	ld (08a7ah),hl		;49e8   ; guarda donde van los colores en la VRAM
	ld hl,04db7h		;49eb
	ld de,04db8h		;49ee
	ld bc,(03f2bh)		;49f1   ; ancho del cuadro, en losetas
	ld b,000h		;49f5
	srl c		;49f7   ; entre 2: ancho del cuadro, en losetas
	dec c			;49f9
	ldir		;49fa   ; copia BC bytes de HL a DE
	ld hl,04dd2h		;49fc
	ld bc,00006h		;49ff   ; 6 bytes
	ldir		;4a02   ; copia BC bytes de HL a DE
trozo_que_se_repite:		; Copia ocho bytes de la loseta vacia
	ld bc,00008h		;4a04   ; 8 bytes
	ld hl,(03f18h)		;4a07   ; los dibujos de las losetas
	ld de,04da9h		;4a0a   ; la loseta vacia, linea 0
	ldir		;4a0d   ; copia los dibujos de las losetas en: la loseta vacia, linea 0
	xor a			;4a0f   ; A a cero, y sin acarreo
	ld hl,(03f0eh)		;4a10
	ld de,(03f08h)		;4a13   ; el nivel: donde se paran las ventanas
	add hl,de			;4a17   ; HL + el nivel: donde se paran las ventanas
	ld de,(03f2bh)		;4a18   ; ancho del cuadro, en losetas
	ld d,a			;4a1c
	sbc hl,de		;4a1d   ; el nivel: donde se paran las ventanas - DE
	ld (04da5h),hl		;4a1f
	ld hl,(03f10h)		;4a22
	ld de,(03f0ah)		;4a25   ; fila donde empieza el nivel
	add hl,de			;4a29   ; HL + fila donde empieza el nivel
	ld de,(03f2ah)		;4a2a   ; alto del cuadro, en losetas
	ld d,a			;4a2e
	sbc hl,de		;4a2f   ; fila donde empieza el nivel - DE
	ld (04da7h),hl		;4a31
	ret			;4a34   ; fin de trozo_que_se_repite

; ----------------------------------------------------------------------
; DATOS suelto_3_d: Un ret al que no llega nadie
;   0x4a35..0x4a36  (1 bytes)
DATA_suelto_3_d:
	defb 0c9h	; 4a35

; ======================================================================
; CODIGO 0x4a36..0x4ca1  (619 bytes)
; ======================================================================


mira_el_disparo:		; Si se acaba de apretar un gatillo, prepara la comprobacion
	ld iy,04dd9h		;4a36   ; los blancos
	ld (iy-001h),000h		;4a3a   ; cuantos blancos, a cero
	ld bc,(08a5ch)		;4a3e   ; las pistolas ahora
	ld a,(08a5dh)		;4a42   ; las pistolas antes
	xor c			;4a45   ; las pistolas antes, comparado, bit a bit, con las pistolas ahora, byte bajo
	ld b,000h		;4a46
	bit 4,a		;4a48   ; gatillo de la pistola 1?
	jr z,mira_el_disparo_1		;4a4a   ; no: adelante, a 0x4A52
	bit 4,c		;4a4c   ; bit 4 de C?
	jr z,mira_el_disparo_1		;4a4e   ; no: adelante, a 0x4A52
	ld b,002h		;4a50
mira_el_disparo_1:
	bit 3,a		;4a52   ; gatillo de la pistola 2?
	jr z,mira_el_disparo_2		;4a54   ; no: adelante, a 0x4A5E: que pistola ha disparado
	bit 3,c		;4a56   ; bit 3 de C?
	jr z,mira_el_disparo_2		;4a58   ; no: adelante, a 0x4A5E: que pistola ha disparado
	ld a,001h		;4a5a   ; 1, para que pistola ha disparado
	or b			;4a5c   ; 1, para que pistola ha disparado, junto con B
	ld b,a			;4a5d   ; 1, para que pistola ha disparado, a B
mira_el_disparo_2:
	ld a,b			;4a5e   ; 1, para que pistola ha disparado, a A
	or a			;4a5f   ; 1, para que pistola ha disparado: es cero?
	ret z			;4a60   ; sale de mira_el_disparo si es cero
	ld (08a5eh),a		;4a61   ; guarda que pistola ha disparado
	call vuelca_tabla		;4a64   ; la tabla de sprites a la VRAM
lista_de_blancos:		; Apunta donde esta pintado cada personaje al que se puede dar
	ld ix,08b6eh		;4a67   ; la ficha de Guillermo
lista_de_blancos_1:
	ld a,(ix+000h)		;4a6b   ; marcas
	cp 0ffh		;4a6e   ; es 0xFF? (marcas)
	ret z			;4a70   ; sale de lista_de_blancos si es igual (marcas)
	bit 7,a		;4a71   ; viva?
	jr z,lista_de_blancos_2		;4a73   ; no: adelante, a 0x4A82
	bit 5,a		;4a75   ; parada?
	jr nz,lista_de_blancos_2		;4a77   ; si: adelante, a 0x4A82
	bit 7,(ix+002h)		;4a79   ; no se le puede dar?
	jr nz,lista_de_blancos_2		;4a7d   ; si: adelante, a 0x4A82
	call apunta_blanco		;4a7f   ; uno, con sus partes
lista_de_blancos_2:
	ld de,00012h		;4a82   ; 18: para sumarlo
	add ix,de		;4a85   ; IX, 18 mas: a lo que sigue
	jr lista_de_blancos_1		;4a87   ; atras, a 0x4A6B: marcas
apunta_blanco:		; Uno, con sus partes
	res 6,(ix+002h)		;4a89   ; quita la marca: le han dado
	call sitio_de_la_figura		;4a8d   ; su X y su Y en el cuadro
	ld l,(ix+00bh)		;4a90   ; tipo
	ld c,(ix+00ah)		;4a93   ; postura
	call busca_dibujo		;4a96   ; HL, el dibujo del tipo L y la postura C
	bit 7,b		;4a99   ; bit 7 de B?
	res 7,b		;4a9b   ; quita el bit 7 de B
	jr z,apunta_entero		;4a9d   ; si: la figura entera
	ld a,b			;4a9f
	ex af,af'			;4aa0   ; guarda A en el otro juego: ancho, alto y si va sin mascara
	dec hl			;4aa1   ; HL, al byte de antes del dibujo
	call medidas_del_dibujo		;4aa2   ; ancho, alto y si va sin mascara
	ld a,b			;4aa5
	or a			;4aa6   ; A es cero?
	jr nz,apunta_entero		;4aa7   ; no: la figura entera
	ex af,af'			;4aa9   ; recupera el A guardado
	ld b,a			;4aaa
	ld a,001h		;4aab
	ld e,(hl)			;4aad   ; E, byte bajo de la direccion leida
	inc hl			;4aae   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;4aaf   ; D, byte alto de la direccion leida
	ld (08aa5h),de		;4ab0
apunta_parte:		; Una parte de la figura
	push bc			;4ab4   ; guarda BC mientras llama a mete_blanco
	push af			;4ab5   ; guarda A y banderas: hace falta para otra cosa (X de la parte)
	push iy		;4ab6   ; guarda IY: hace falta para otra cosa (X de la parte)
	ld iy,(08aa5h)		;4ab8
	ld c,(iy+001h)		;4abc   ; X de la parte
	ld a,(08a9eh)		;4abf   ; la figura va del reves
	or a			;4ac2   ; la figura va del reves: es cero?
	jr z,apunta_parte_1		;4ac3   ; si: adelante, a 0x4AC8: Y de la parte
	ld c,(iy+002h)		;4ac5   ; X de la parte, del reves
apunta_parte_1:
	ld a,(iy+000h)		;4ac8   ; Y de la parte
	add a,(ix+00ch)		;4acb   ; Y
	ld (08aa3h),a		;4ace   ; guarda Y de la figura, o fila del mapa donde se monta
	ld b,000h		;4ad1   ; B a cero: solo cuenta C
	bit 7,c		;4ad3   ; bit 7 de X de la parte, del reves?
	jr z,apunta_parte_2		;4ad5   ; no: adelante, a 0x4AD8: X
	dec b			;4ad7   ; B a cero: solo cuenta C - 1
apunta_parte_2:
	ld l,(ix+00eh)		;4ad8   ; X
	ld h,(ix+00fh)		;4adb   ; X, byte alto
	add hl,bc			;4ade   ; HL + BC
	ld (08aa1h),hl		;4adf   ; guarda X de la figura, o columna del mapa donde se monta
	ld l,(iy+003h)		;4ae2   ; su dibujo
	ld h,(iy+004h)		;4ae5   ; su dibujo, byte alto
	res 7,h		;4ae8   ; quita el bit 7 de su dibujo, byte alto
	ld b,(hl)			;4aea
	inc hl			;4aeb   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;4aec
	pop iy		;4aed   ; IY otra vez: lo mete en la lista
	pop af			;4aef   ; A y banderas otra vez: lo mete en la lista
	call mete_blanco		;4af0   ; lo mete en la lista
	inc a			;4af3
	ld hl,(08aa5h)		;4af4
	ld de,00005h		;4af7   ; 5: para sumarlo
	add hl,de			;4afa   ; HL + 5: para sumarlo
	ld (08aa5h),hl		;4afb
	pop bc			;4afe   ; BC otra vez, como en 0x4AB4
	djnz apunta_parte		;4aff   ; repite desde 0x4AB4, B vueltas: X de la parte
	ret			;4b01   ; fin de apunta_parte
apunta_entero:		; La figura entera
	xor a			;4b02   ; A a cero, para que parte de la figura
mete_blanco:		; Lo mete en la lista: que ficha, y sus celdas en la VRAM
	push af			;4b03   ; guarda A y banderas mientras llama a se_ve_el_blanco y celdas_del_centro
	push ix		;4b04   ; IX pasa a DE
	pop de			;4b06   ; y ya esta en DE
	ld (iy+000h),a		;4b07   ; guarda que parte de la figura
	ld (iy+001h),e		;4b0a   ; guarda que ficha
	ld (iy+002h),d		;4b0d   ; guarda que ficha, byte alto
	ld (08a98h),bc		;4b10   ; guarda alto de la pieza o la figura
	call se_ve_el_blanco		;4b14   ; acarreo si no se ve
	jr c,mete_blanco_3		;4b17   ; si: adelante, a 0x4B40
	ld a,(04dd8h)		;4b19   ; cuantos blancos hay
	cp 00fh		;4b1c   ; cuantos blancos hay: 0x0F?
	jr z,mete_blanco_3		;4b1e   ; si: adelante, a 0x4B40
	inc a			;4b20   ; cuantos blancos hay + 1
	ld (04dd8h),a		;4b21   ; guarda cuantos blancos hay
	call celdas_del_centro		;4b24   ; las celdas del centro, las que se encienden
	ld a,(08a9dh)		;4b27   ; filas que se ven
	cp 030h		;4b2a   ; filas que se ven: 0x30?
	jr nc,mete_blanco_1		;4b2c   ; no: adelante, a 0x4B33: columnas que se ven
	call encoge_blanco		;4b2e   ; si es muy grande, solo cuenta el centro
	jr mete_blanco_2		;4b31   ; adelante, a 0x4B3D: las celdas de toda la figura
mete_blanco_1:
	ld a,(08a9ch)		;4b33   ; columnas que se ven
	cp 00ah		;4b36   ; columnas que se ven: 0x0A?
	jr nc,mete_blanco_2		;4b38   ; no: adelante, a 0x4B3D: las celdas de toda la figura
	call encoge_blanco		;4b3a   ; si es muy grande, solo cuenta el centro
mete_blanco_2:
	call celdas_enteras		;4b3d   ; las celdas de toda la figura, las que se apagan
mete_blanco_3:
	pop af			;4b40   ; A y banderas otra vez, como en 0x4B03
	ret			;4b41   ; fin de mete_blanco
celdas_del_centro:		; Las celdas del centro, las que se encienden
	call celdas_en_vram		;4b42   ; HL, la primera celda en la tabla de colores
	ld (iy+003h),l		;4b45   ; guarda celdas del centro
	ld (iy+004h),h		;4b48   ; guarda celdas del centro, byte alto
	ld (iy+005h),b		;4b4b   ; guarda columnas del centro
	ld (iy+006h),c		;4b4e   ; guarda lineas del centro
	ret			;4b51   ; fin de celdas_del_centro
celdas_enteras:		; Las celdas de toda la figura, las que se apagan
	call celdas_en_vram		;4b52   ; HL, la primera celda en la tabla de colores
	ld (iy+007h),l		;4b55   ; guarda celdas enteras
	ld (iy+008h),h		;4b58   ; guarda celdas enteras, byte alto
	ld (iy+009h),b		;4b5b   ; guarda columnas enteras
	ld (iy+00ah),c		;4b5e   ; guarda lineas enteras
	ld de,0000bh		;4b61   ; 11: para sumarlo
	add iy,de		;4b64   ; IY, 11 mas: a lo que sigue
	ret			;4b66   ; fin de celdas_enteras
celdas_en_vram:		; HL, la primera celda en la tabla de colores; BC, cuantas
	ld bc,(08a9ah)		;4b67   ; columna donde empieza lo que se ve
	ld a,(08a9bh)		;4b6b   ; fila donde empieza lo que se ve
	ld b,a			;4b6e   ; fila donde empieza lo que se ve, a B
	call dir_vram_ventana		;4b6f   ; DE, la direccion de B y C, contando la esquina de la ventana
	ex de,hl			;4b72   ; HL pasa a DE: DE
	set 5,h		;4b73   ; pone el bit 5 de H
	ld bc,(08a9dh)		;4b75   ; filas que se ven
	ld a,(08a9ch)		;4b79   ; columnas que se ven
	rra			;4b7c   ; columnas que se ven: a la derecha: el bit 0 sale al acarreo
	adc a,000h		;4b7d   ; columnas que se ven + 0, con el acarreo
	ld b,a			;4b7f   ; columnas que se ven, a B
	ret			;4b80   ; fin de celdas_en_vram
se_ve_el_blanco:		; Acarreo si no se ve
	jp se_ve		;4b81   ; acarreo si no se ve
encoge_blanco:		; Si es muy grande, solo cuenta el centro
	ld bc,(08a98h)		;4b84   ; alto de la pieza o la figura
	ld a,030h		;4b88   ; 0x30 menos alto de la pieza o la figura, byte bajo
	sub c			;4b8a   ; 0x30 menos alto de la pieza o la figura - alto de la pieza o la figura, byte bajo
	jr c,encoge_blanco_1		;4b8b   ; si: adelante, a 0x4B9C
	srl a		;4b8d   ; 0x30 menos alto de la pieza o - alto de la pieza: entre 2
	ld e,a			;4b8f   ; 0x30 menos alto de la pieza o - alto de la pieza, a E
	ld a,(08aa3h)		;4b90   ; Y de la figura, o fila del mapa donde se monta
	sub e			;4b93   ; Y de la figura - 0x30 menos alto de la pieza o - alto de
	ld (08aa3h),a		;4b94   ; guarda Y de la figura, o fila del mapa donde se monta
	ld a,030h		;4b97   ; 0x30, para alto de la pieza o la figura
	ld (08a98h),a		;4b99   ; guarda alto de la pieza o la figura
encoge_blanco_1:
	ld a,00ah		;4b9c   ; 0x0A menos alto de la pieza o la figura, byte alto
	sub b			;4b9e   ; 0x0A menos alto de la pieza o la figura - alto de la pieza o la figura, byte alto
	jr c,encoge_blanco_2		;4b9f   ; si: adelante, a 0x4BB4: acarreo si no se ve
	srl a		;4ba1   ; 0x0A menos alto de la pieza o - alto de la pieza: entre 2
	ld e,a			;4ba3   ; 0x0A menos alto de la pieza o - alto de la pieza, a E
	ld d,000h		;4ba4
	ld hl,(08aa1h)		;4ba6   ; X de la figura, o columna del mapa donde se monta
	or a			;4ba9   ; sin acarreo, para restar bien
	sbc hl,de		;4baa   ; X de la figura - DE
	ld (08aa1h),hl		;4bac   ; guarda X de la figura, o columna del mapa donde se monta
	ld a,00ah		;4baf   ; 0x0A, para ancho de la pieza o la figura
	ld (08a99h),a		;4bb1   ; guarda ancho de la pieza o la figura
encoge_blanco_2:
	jp se_ve		;4bb4   ; acarreo si no se ve
marca_al_herido:		; Al que le han dado le pone la marca, y con que pistola
	call busca_la_luz		;4bb7   ; apaga a todos, y los enciende de uno en uno hasta que la pistola ve luz
	or a			;4bba   ; a cual le ha dado, o cero: es cero?
	ret z			;4bbb   ; sale de marca_al_herido si es cero: apaga a todos
	ld e,(iy+001h)		;4bbc   ; que ficha
	ld d,(iy+002h)		;4bbf   ; que ficha, byte alto
	ld ix,00000h		;4bc2
	add ix,de		;4bc6   ; IX + DE
	set 6,(ix+002h)		;4bc8   ; pone la marca: le han dado
	ld a,(08a5eh)		;4bcc   ; que pistola ha disparado
	add a,a			;4bcf   ; x 16: que pistola ha disparado
	add a,a			;4bd0   ; x 16: que pistola ha disparado
	add a,a			;4bd1   ; x 16: que pistola ha disparado
	add a,a			;4bd2   ; x 16: que pistola ha disparado
	ld c,a			;4bd3   ; que pistola ha disparado + + + que pistola ha, a C
	ld a,(ix+002h)		;4bd4   ; marcas de orden
	and 0f0h		;4bd7   ; marcas de orden: solo los bits de 0xF0
	or (iy+000h)		;4bd9   ; que parte de la figura
	or c			;4bdc   ; marcas de orden, junto con que pistola ha disparado + + + que
	ld (ix+002h),a		;4bdd   ; guarda marcas de orden
	ei			;4be0   ; vuelven las interrupciones, y con ellas la musica
	ret			;4be1   ; fin de marca_al_herido
busca_la_luz:		; Apaga a todos, y los enciende de uno en uno hasta que la pistola ve luz
	ld iy,04dd8h		;4be2   ; cuantos blancos hay
	ld a,(iy+000h)		;4be6   ; que parte de la figura
	or a			;4be9   ; que parte de la figura: es cero?
	ret z			;4bea   ; sale de busca_la_luz si es cero: que parte de la figura
	ld b,a			;4beb   ; que parte de la figura, a B
	inc iy		;4bec   ; IY al byte siguiente: celdas enteras
apaga_a_todos:		; Todos en negro
	push bc			;4bee   ; guarda BC mientras llama a pinta_celdas_de
	ld l,(iy+007h)		;4bef   ; celdas enteras
	ld h,(iy+008h)		;4bf2   ; celdas enteras, byte alto
	ld b,(iy+009h)		;4bf5   ; columnas enteras
	ld c,(iy+00ah)		;4bf8   ; lineas enteras
	ld e,000h		;4bfb   ; de que color: 0
	call pinta_celdas_de		;4bfd   ; un rectangulo de la tabla de colores, del color E
	ld de,0000bh		;4c00   ; 11: para sumarlo
	add iy,de		;4c03   ; IY, 11 mas: a lo que sigue
	pop bc			;4c05   ; BC otra vez: espera al cuadro siguiente
	djnz apaga_a_todos		;4c06   ; repite desde 0x4BEE, B vueltas: celdas enteras
	call espera_cuadro		;4c08   ; espera al cuadro siguiente
	call espera_cuadro		;4c0b   ; espera al cuadro siguiente
	xor a			;4c0e   ; A a cero, para cuadros que se han esperado
	ld (08a71h),a		;4c0f   ; guarda cuadros que se han esperado
sin_luz:		; Con todo apagado no puede haber luz: si la hay, no vale
	di			;4c12   ; sin interrupciones mientras: las dos pistolas
	call lee_pistolas		;4c13   ; las dos pistolas
	ei			;4c16   ; vuelven las interrupciones, y con ellas la musica
	ld a,(08a5ch)		;4c17   ; las pistolas ahora
	ld de,(08a5eh)		;4c1a   ; que pistola ha disparado
	and e			;4c1e   ; las pistolas ahora, solo lo comun con que pistola ha disparado, byte bajo
	cp e			;4c1f   ; las pistolas ahora, contra que pistola ha disparado, byte bajo
	jr nz,sin_luz_1		;4c20   ; no: adelante, a 0x4C24: que pistola ha disparado
	xor a			;4c22   ; A a cero y Z
	ret			;4c23   ; sale con A a cero y Z de sin_luz
sin_luz_1:
	xor e			;4c24   ; las pistolas ahora, comparado, bit a bit, con que pistola ha disparado, byte bajo
	and 003h		;4c25   ; las pistolas ahora: solo los bits de 3
	ld (08a5eh),a		;4c27   ; guarda que pistola ha disparado
	ld a,(08a71h)		;4c2a   ; cuadros que se han esperado
	cp 001h		;4c2d   ; cuadros que se han esperado: 1?
	jr c,sin_luz		;4c2f   ; si: con todo apagado no puede haber luz
	ld iy,04dd9h		;4c31   ; los blancos
	ld b,(iy-001h)		;4c35   ; cuantos blancos
enciende_uno:		; Enciende el siguiente, en blanco, y mira la pistola dos cuadros
	push bc			;4c38   ; guarda BC mientras llama a pinta_celdas_de y espera_cuadro
	ld l,(iy+003h)		;4c39   ; celdas del centro
	ld h,(iy+004h)		;4c3c   ; celdas del centro, byte alto
	ld b,(iy+005h)		;4c3f   ; columnas del centro
	ld c,(iy+006h)		;4c42   ; lineas del centro
	ld e,0f0h		;4c45   ; de que color: 0xF0
	call pinta_celdas_de		;4c47   ; un rectangulo de la tabla de colores, del color E
	xor a			;4c4a   ; A a cero, para cuadros que se han esperado
	ld (08a71h),a		;4c4b   ; guarda cuadros que se han esperado
	call espera_cuadro		;4c4e   ; espera al cuadro siguiente
	di			;4c51   ; sin interrupciones mientras: las dos pistolas
enciende_uno_1:
	call lee_pistolas		;4c52   ; las dos pistolas
	ld a,(08a5ch)		;4c55   ; las pistolas ahora
	ld de,(08a5eh)		;4c58   ; que pistola ha disparado
	and e			;4c5c   ; las pistolas ahora, solo lo comun con que pistola ha disparado, byte bajo
	jr nz,este_es		;4c5d   ; no: le ha dado a este
	ld a,(08a71h)		;4c5f   ; cuadros que se han esperado
	cp 002h		;4c62   ; cuadros que se han esperado: 2?
	jr c,enciende_uno_1		;4c64   ; si: atras, a 0x4C52: las dos pistolas
	ld de,0000bh		;4c66   ; 11: para sumarlo
	add iy,de		;4c69   ; IY, 11 mas: a lo que sigue
	pop bc			;4c6b   ; BC otra vez, como en 0x4C38
	djnz enciende_uno		;4c6c   ; repite desde 0x4C38, B vueltas: celdas del centro
	ld a,b			;4c6e
	ei			;4c6f   ; vuelven las interrupciones, y con ellas la musica
	ret			;4c70   ; fin de enciende_uno
este_es:		; Le ha dado a este
	ld (08a5eh),a		;4c71   ; guarda que pistola ha disparado
	pop bc			;4c74   ; saca BC, que se guardo antes de llegar aqui
	ld a,(04dd8h)		;4c75   ; cuantos blancos hay
	sub b			;4c78   ; cuantos blancos hay - B
	inc a			;4c79
	ret			;4c7a   ; fin de este_es
pinta_celdas_de:		; Un rectangulo de la tabla de colores, del color E
	ex af,af'			;4c7b   ; guarda A en el otro juego
	ld a,e			;4c7c
	ex af,af'			;4c7d   ; recupera el A guardado
	ld de,00008h		;4c7e
pinta_celdas_de_1:
	push bc			;4c81   ; guarda BC mientras llama a linea_de_abajo
	push hl			;4c82   ; guarda HL: el bucle lo gasta
pinta_celdas_de_2:
	di			;4c83   ; sin interrupciones mientras: al VDP
	ld a,l			;4c84
	out (099h),a		;4c85   ; al VDP
	ld a,h			;4c87
	and 03fh		;4c88   ; solo 14 bits de direccion
	or 040h		;4c8a   ; bit 6: es para escribir
	out (099h),a		;4c8c   ; al VDP
	ex (sp),hl			;4c8e   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;4c8f   ; tiempo muerto: el VDP no va mas deprisa
	ex af,af'			;4c90   ; guarda A en el otro juego: a la VRAM
	out (098h),a		;4c91   ; a la VRAM
	ex af,af'			;4c93   ; recupera el A guardado
	ei			;4c94   ; vuelven las interrupciones, y con ellas la musica
	add hl,de			;4c95   ; HL + DE
	djnz pinta_celdas_de_2		;4c96   ; repite desde 0x4C83, B vueltas: al VDP
	pop hl			;4c98   ; HL otra vez: HL, la linea siguiente de la pantalla
	call linea_de_abajo		;4c99   ; HL, la linea siguiente de la pantalla
	pop bc			;4c9c   ; BC otra vez, como en 0x4C81
	dec c			;4c9d
	jr nz,pinta_celdas_de_1		;4c9e   ; no: atras, a 0x4C81: al VDP
	ret			;4ca0   ; fin de pinta_celdas_de

; ----------------------------------------------------------------------
; DATOS tabla_del_reves: Cada byte de una figura, del reves
;   0x4ca1..0x4da1  (256 bytes)
DATA_tabla_del_reves:
	defb 010h,018h,014h,01ch,012h,01ah,016h,01eh,011h,019h,015h,01dh,013h,01bh,017h,01fh	; 4ca1  ................
	defb 090h,098h,094h,09ch,092h,09ah,096h,09eh,091h,099h,095h,09dh,093h,09bh,097h,09fh	; 4cb1  ................
	defb 050h,058h,054h,05ch,052h,05ah,056h,05eh,051h,059h,055h,05dh,053h,05bh,057h,05fh	; 4cc1  PXT\RZV^QYU]S[W_
	defb 0d0h,0d8h,0d4h,0dch,0d2h,0dah,0d6h,0deh,0d1h,0d9h,0d5h,0ddh,0d3h,0dbh,0d7h,0dfh	; 4cd1  ................
	defb 030h,038h,034h,03ch,032h,03ah,036h,03eh,031h,039h,035h,03dh,033h,03bh,037h,03fh	; 4ce1  084<2:6>195=3;7?
	defb 0b0h,0b8h,0b4h,0bch,0b2h,0bah,0b6h,0beh,0b1h,0b9h,0b5h,0bdh,0b3h,0bbh,0b7h,0bfh	; 4cf1  ................
	defb 070h,078h,074h,07ch,072h,07ah,076h,07eh,071h,079h,075h,07dh,073h,07bh,077h,07fh	; 4d01  pxt|rzv~qyu}s{w.
	defb 0f0h,0f8h,0f4h,0fch,0f2h,0fah,0f6h,0feh,0f1h,0f9h,0f5h,0fdh,0f3h,0fbh,0f7h,0ffh	; 4d11  ................
	defb 000h,008h,004h,00ch,002h,00ah,006h,00eh,001h,009h,005h,00dh,003h,00bh,007h,00fh	; 4d21  ................
	defb 080h,088h,084h,08ch,082h,08ah,086h,08eh,081h,089h,085h,08dh,083h,08bh,087h,08fh	; 4d31  ................
	defb 040h,048h,044h,04ch,042h,04ah,046h,04eh,041h,049h,045h,04dh,043h,04bh,047h,04fh	; 4d41  @HDLBJFNAIEMCKGO
	defb 0c0h,0c8h,0c4h,0cch,0c2h,0cah,0c6h,0ceh,0c1h,0c9h,0c5h,0cdh,0c3h,0cbh,0c7h,0cfh	; 4d51  ................
	defb 020h,028h,024h,02ch,022h,02ah,026h,02eh,021h,029h,025h,02dh,023h,02bh,027h,02fh	; 4d61   ($,"*&.!)%-#+'/
	defb 0a0h,0a8h,0a4h,0ach,0a2h,0aah,0a6h,0aeh,0a1h,0a9h,0a5h,0adh,0a3h,0abh,0a7h,0afh	; 4d71  ................
	defb 060h,068h,064h,06ch,062h,06ah,066h,06eh,061h,069h,065h,06dh,063h,06bh,067h,06fh	; 4d81  `hdlbjfnaiemckgo
	defb 0e0h,0e8h,0e4h,0ech,0e2h,0eah,0e6h,0eeh,0e1h,0e9h,0e5h,0edh,0e3h,0ebh,0e7h,0efh	; 4d91  ................

; ----------------------------------------------------------------------
; DATOS montaje: Donde se monta el cuadro y la loseta vacia
;   0x4da1..0x4db1  (16 bytes)
DATA_montaje:
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4da1  ................

; ======================================================================
; CODIGO 0x4db1..0x4dd8  (39 bytes)
; ======================================================================


borra_linea:		; Una linea del cuadro, de dos en dos bytes, con la pila
	di			;4db1   ; sin interrupciones mientras: la pila, para volver a ponerla
	ld (08aa7h),sp		;4db2   ; guarda la pila, para volver a ponerla
	ld sp,hl			;4db6
	push de			;4db7   ; guarda DE: se saca mas adelante, en otra parte
	rst 38h			;4db8
	rst 38h			;4db9
	rst 38h			;4dba
	rst 38h			;4dbb
	rst 38h			;4dbc
	rst 38h			;4dbd
	rst 38h			;4dbe
	rst 38h			;4dbf
	rst 38h			;4dc0
	rst 38h			;4dc1
	rst 38h			;4dc2
	rst 38h			;4dc3
	rst 38h			;4dc4
	rst 38h			;4dc5
	rst 38h			;4dc6
	rst 38h			;4dc7
	rst 38h			;4dc8
	rst 38h			;4dc9
	rst 38h			;4dca
	rst 38h			;4dcb
	rst 38h			;4dcc
	rst 38h			;4dcd
	rst 38h			;4dce
	rst 38h			;4dcf
	rst 38h			;4dd0
	rst 38h			;4dd1
	ld sp,(08aa7h)		;4dd2   ; la pila, para volver a ponerla
	ei			;4dd6   ; vuelven las interrupciones, y con ellas la musica
	ret			;4dd7   ; fin de borra_linea

; ----------------------------------------------------------------------
; DATOS blancos: Los que se ven, para la pistola: cual es, y sus celdas del
;   centro y enteras; hasta quince
;   0x4dd8..0x4e7e  (166 bytes)
DATA_blancos:
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4dd8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4de8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4df8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4e08  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4e18  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4e28  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4e38  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4e48  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4e58  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4e68  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4e78

; ======================================================================
; CODIGO 0x4e7e..0x59ef  (2929 bytes)
; ======================================================================


mueve_a_todos:		; Recorre las fichas y llama a la rutina de cada una
	ld ix,08b6eh		;4e7e   ; la ficha de Guillermo
mueve_a_todos_1:
	ld a,(ix+000h)		;4e82   ; marcas
	cp 0ffh		;4e85   ; es 0xFF? (marcas)
	ret z			;4e87   ; sale de mueve_a_todos si es igual (marcas)
	bit 7,a		;4e88   ; viva?
	jr z,mueve_a_todos_2		;4e8a   ; no: adelante, a 0x4E9D
	push ix		;4e8c   ; guarda IX mientras llama a mueve_a_uno
	call mueve_a_uno		;4e8e   ; su rutina, y despues la de su estado
	pop ix		;4e91   ; IX otra vez: se deja a medias la vuelta por las fichas
	ld hl,08a60h		;4e93   ; se deja a medias la vuelta por las fichas
	bit 7,(hl)		;4e96   ; bit 7 de se deja a medias la vuelta por las fichas?
	jr z,mueve_a_todos_2		;4e98   ; no: adelante, a 0x4E9D
	ld (hl),000h		;4e9a   ; 0, en se deja a medias la vuelta por las fichas
	ret			;4e9c   ; fin de mueve_a_todos
mueve_a_todos_2:
	ld de,00012h		;4e9d   ; 18: para sumarlo
	add ix,de		;4ea0   ; IX, 18 mas: a lo que sigue
	jr mueve_a_todos_1		;4ea2   ; atras, a 0x4E82: marcas
mueve_a_uno:		; Su rutina, y despues la de su estado
	call datos_del_tipo		;4ea4   ; IY, los ocho bytes de su tipo
	cp 0ffh		;4ea7   ; es 0xFF? (IY, los ocho bytes de su tipo)
	jr z,mueve_a_uno_2		;4ea9   ; si: adelante, a 0x4EBF: tipo
	or a			;4eab   ; A es cero?
	jr nz,mueve_a_uno_1		;4eac   ; no: adelante, a 0x4EB7: acarreo si la ficha cae en alguna ventana
	bit 6,(ix+000h)		;4eae   ; nacida aqui, sin mirar la ventana?
	jr z,mueve_a_uno_2		;4eb2   ; no: adelante, a 0x4EBF: tipo
	jp sale_de_la_ventana		;4eb4   ; quita la ficha y guarda donde se ha quedado
mueve_a_uno_1:
	call esta_en_ventana		;4eb7   ; acarreo si la ficha cae en alguna ventana
	jr nc,mueve_a_uno_2		;4eba   ; no: adelante, a 0x4EBF: tipo
	jp sale_de_la_ventana		;4ebc   ; quita la ficha y guarda donde se ha quedado
mueve_a_uno_2:
	inc iy		;4ebf   ; IY al byte siguiente: tipo
	inc iy		;4ec1   ; IY al byte siguiente: tipo
	ld a,(ix+00bh)		;4ec3   ; tipo
	push af			;4ec6   ; guarda A y banderas mientras llama a rutina_del_tipo
	call rutina_del_tipo		;4ec7   ; la rutina de siempre, si la ficha no esta parada
	pop af			;4eca   ; A y banderas otra vez: tipo
	cp (ix+00bh)		;4ecb   ; tipo
	ret nz			;4ece   ; sale de mueve_a_uno si no es igual (tipo)
	ld a,(ix+003h)		;4ecf   ; estado
	cp 0ffh		;4ed2   ; es 0xFF? (estado)
	ret z			;4ed4   ; sale de mueve_a_uno si es igual (estado)
a_su_estado:		; IY, la rutina de su estado, en la tabla del tipo
	push iy		;4ed5   ; guarda IY mientras llama a salta_hl
	ld e,(iy+002h)		;4ed7   ; las rutinas por estado
	ld d,(iy+003h)		;4eda   ; las rutinas por estado, byte alto
	ld l,a			;4edd
	ld h,000h		;4ede   ; H a cero, para multiplicar solo L
	add hl,hl			;4ee0   ; x 2: las rutinas por estado, byte alto
	add hl,de			;4ee1   ; HL + DE
	ld a,(hl)			;4ee2   ; lee el byte que toca
	inc hl			;4ee3   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;4ee4
	ld l,a			;4ee5
	call salta_hl		;4ee6   ; jp
	pop iy		;4ee9   ; IY otra vez, como en 0x4ED5
	ret			;4eeb   ; fin de a_su_estado
rutina_del_tipo:		; La rutina de siempre, si la ficha no esta parada
	bit 5,(ix+000h)		;4eec   ; no se pinta?
	ret nz			;4ef0   ; si: sale de rutina_del_tipo
llama_a_su_rutina:		; Salta a la de IY
	push iy		;4ef1   ; guarda IY mientras llama a salta_hl
	ld l,(iy+000h)		;4ef3   ; la rutina de siempre
	ld h,(iy+001h)		;4ef6   ; la rutina, byte alto
	call salta_hl		;4ef9   ; jp
	pop iy		;4efc   ; IY otra vez, como en 0x4EF1
	ret			;4efe   ; fin de llama_a_su_rutina
salta_hl:		; jp (hl)
	jp (hl)			;4eff   ; salta a donde diga HL
a_su_estado_2:		; Otra forma de lo mismo; nadie la llama
	call datos_del_tipo		;4f00   ; IY, los ocho bytes de su tipo
	inc iy		;4f03   ; IY al byte siguiente: estado
	inc iy		;4f05   ; IY al byte siguiente: estado
	ld a,(ix+003h)		;4f07   ; estado
	jp a_su_estado		;4f0a   ; IY, la rutina de su estado, en la tabla del tipo
anima_a:		; La animacion que no mira hacia donde va
	ld c,000h		;4f0d
	call anima_y_anda		;4f0f   ; la postura siguiente, con lo que dura cada una
	neg		;4f12   ; A, con el signo cambiado
	neg		;4f14   ; A, con el signo cambiado
	ret			;4f16   ; fin de anima_a
cae_y_choca:		; Anima, cae y mira las losetas
	ld c,000h		;4f17
	call anima_y_anda		;4f19   ; la postura siguiente, con lo que dura cada una
	ret nc			;4f1c   ; sale de cae_y_choca si anima_y_anda vuelve con NC
	push af			;4f1d   ; guarda A y banderas mientras llama a suma_velocidad y mira_losetas
	ld a,(iy+003h)		;4f1e   ; lo que baja
	ld (ix+009h),a		;4f21   ; guarda velocidad en Y
	ld a,(iy+004h)		;4f24   ; lo que avanza
	ld (ix+008h),a		;4f27   ; guarda velocidad en X
	call suma_velocidad		;4f2a   ; suma la velocidad a la posicion
	call mira_losetas		;4f2d   ; con que ha topado, en los bits altos de +1
	pop af			;4f30   ; A y banderas otra vez, como en 0x4F1D
	ret			;4f31   ; fin de cae_y_choca
salto:		; El salto de otros juegos; nadie la llama
	bit 3,(ix+001h)		;4f32   ; ya ha empezado?
	jr nz,salto_1		;4f36   ; si: adelante, a 0x4F43: cuenta de caer
	set 3,(ix+001h)		;4f38   ; pone la marca: ya ha empezado
	ld (ix+006h),c		;4f3c   ; guarda cuenta de caer
	ld (ix+005h),000h		;4f3f   ; cuenta, a cero
salto_1:
	ld a,(ix+006h)		;4f43   ; cuenta de caer
	or a			;4f46   ; cuenta de caer: es cero?
	jr z,salto_2		;4f47   ; si: adelante, a 0x4F52: dos posturas mas alla si mira a la izquierda
	cp (ix+005h)		;4f49   ; cuenta
	jr nz,sube_en_el_salto		;4f4c   ; no: la mitad de subida
	ld (ix+006h),000h		;4f4e   ; cuenta de caer, a cero
salto_2:
	ld c,004h		;4f52   ; desde que postura: 4
	call elige_lado		;4f54   ; dos posturas mas alla si mira a la izquierda
	ret nc			;4f57   ; sale de salto si elige_lado vuelve con NC
	ld a,(iy+009h)		;4f58   ; lo que baja en este paso
	ld (ix+009h),a		;4f5b   ; guarda velocidad en Y
	ld a,(iy+00ah)		;4f5e   ; lo que avanza en este paso
	call pon_vx		;4f61   ; la velocidad en X, segun hacia donde mira
	call mira_losetas		;4f64   ; con que ha topado, en los bits altos de +1
	bit 6,(ix+001h)		;4f67   ; pisa suelo?
	jr nz,acaba_el_salto		;4f6b   ; si: al suelo
	or a			;4f6d   ; sin acarreo; Z si A es cero
	ret			;4f6e   ; fin de salto
sube_en_el_salto:		; La mitad de subida
	ld c,000h		;4f6f   ; desde que postura: 0
	call elige_lado		;4f71   ; dos posturas mas alla si mira a la izquierda
	ret nc			;4f74   ; sale de sube_en_el_salto si elige_lado vuelve con NC
	ld a,(iy+009h)		;4f75   ; lo que baja en este paso
	neg		;4f78   ; lo que baja en este paso, con el signo cambiado
	ld (ix+009h),a		;4f7a   ; guarda velocidad en Y
	ld a,(iy+00ah)		;4f7d   ; lo que avanza en este paso
	call pon_vx		;4f80   ; la velocidad en X, segun hacia donde mira
	call mira_losetas		;4f83   ; con que ha topado, en los bits altos de +1
	ld a,0a0h		;4f86
	bit 2,(ix+001h)		;4f88   ; mira a la izquierda?
	jr z,sube_en_el_salto_1		;4f8c   ; no: adelante, a 0x4F90: marcas de lado y suelo
	ld a,090h		;4f8e
sube_en_el_salto_1:
	and (ix+001h)		;4f90   ; marcas de lado y suelo
	jr z,sube_en_el_salto_2		;4f93   ; si: adelante, a 0x4F99: cuenta, uno mas
	ld (ix+006h),000h		;4f95   ; cuenta de caer, a cero
sube_en_el_salto_2:
	inc (ix+005h)		;4f99   ; cuenta, uno mas
	or a			;4f9c   ; sin acarreo; Z si A es cero
	ret			;4f9d   ; fin de sube_en_el_salto
acaba_el_salto:		; Al suelo
	res 3,(ix+001h)		;4f9e   ; quita la marca: ya ha empezado
	scf			;4fa2   ; acarreo: acaba_el_salto dice que no
	ret			;4fa3   ; sale con acarreo de acaba_el_salto
anda_o_sube:		; Un paso, o el que sigue si no hay suelo
	bit 6,(ix+001h)		;4fa4   ; pisa suelo?
	jr nz,anda_o_sube_1		;4fa8   ; si: adelante, a 0x4FC2: dos posturas mas alla si mira a la izquierda
	ld c,004h		;4faa   ; desde que postura: 4
	call elige_lado		;4fac   ; dos posturas mas alla si mira a la izquierda
	ret nc			;4faf   ; sale de anda_o_sube si elige_lado vuelve con NC
	ld a,(iy+009h)		;4fb0   ; lo que baja en este paso
	ld (ix+009h),a		;4fb3   ; guarda velocidad en Y
	ld (ix+008h),000h		;4fb6   ; velocidad en X, a cero
	call suma_velocidad		;4fba   ; suma la velocidad a la posicion
	call mira_losetas		;4fbd   ; con que ha topado, en los bits altos de +1
	or a			;4fc0   ; sin acarreo; Z si A es cero
	ret			;4fc1   ; fin de anda_o_sube
anda_o_sube_1:
	ld c,000h		;4fc2   ; desde que postura: 0
	call elige_lado		;4fc4   ; dos posturas mas alla si mira a la izquierda
	ret nc			;4fc7   ; sale de anda_o_sube si elige_lado vuelve con NC
	dec (ix+005h)		;4fc8   ; cuenta, uno menos
	ld (ix+009h),000h		;4fcb   ; velocidad en Y, a cero
	ld a,(iy+00ah)		;4fcf   ; lo que avanza en este paso
	call pon_vx		;4fd2   ; la velocidad en X, segun hacia donde mira
	call mira_losetas		;4fd5   ; con que ha topado, en los bits altos de +1
	ld a,(ix+001h)		;4fd8   ; marcas de lado y suelo
	and 030h		;4fdb   ; marcas de lado y suelo: solo los bits de 0x30
	ret z			;4fdd   ; sale de anda_o_sube si es cero: marcas de lado y suelo
	scf			;4fde   ; acarreo: anda_o_sube dice que no
	ret			;4fdf   ; sale con acarreo de anda_o_sube
un_paso_en_el_aire:		; Un paso sin suelo; nadie la llama
	ld c,000h		;4fe0   ; desde que postura: 0
	call elige_lado		;4fe2   ; dos posturas mas alla si mira a la izquierda
	ret nc			;4fe5   ; sale de un_paso_en_el_aire si elige_lado vuelve con NC
	dec (ix+005h)		;4fe6   ; cuenta, uno menos
	jr z,un_paso_en_el_aire_1		;4fe9   ; si: adelante, a 0x5000
	ld a,(iy+005h)		;4feb
	ld (ix+009h),a		;4fee   ; guarda velocidad en Y
	ld a,(iy+006h)		;4ff1
	call pon_vx		;4ff4   ; la velocidad en X, segun hacia donde mira
	call mira_losetas		;4ff7   ; con que ha topado, en los bits altos de +1
	ld a,(ix+001h)		;4ffa   ; marcas de lado y suelo
	and 0f0h		;4ffd   ; marcas de lado y suelo: solo los bits de 0xF0
	ret z			;4fff   ; sale de un_paso_en_el_aire si es cero: marcas de lado y suelo
un_paso_en_el_aire_1:
	scf			;5000   ; acarreo: un_paso_en_el_aire dice que no
	ret			;5001   ; sale con acarreo de un_paso_en_el_aire
anima_del_derecho:		; La animacion, sin mirar el lado; nadie la llama
	ld c,000h		;5002   ; desde que postura: 0
	jp elige_lado		;5004   ; dos posturas mas alla si mira a la izquierda
sigue_recorrido:		; Un paso de su recorrido
	ld c,000h		;5007
	call elige_trozo		;5009   ; dos posturas mas alla si va hacia la izquierda
	ret nc			;500c   ; sale de sigue_recorrido si elige_trozo vuelve con NC
	ld a,(ix+006h)		;500d   ; cuenta de caer
	or a			;5010   ; cuenta de caer: es cero?
	jr nz,sigue_recorrido_1		;5011   ; no: adelante, a 0x501A: cuenta de caer, uno menos
	ld a,(ix+005h)		;5013   ; cuenta
	call lee_recorrido		;5016   ; el tramo siguiente
	ret c			;5019   ; sale de sigue_recorrido si lee_recorrido vuelve con C
sigue_recorrido_1:
	dec (ix+006h)		;501a   ; cuenta de caer, uno menos
	call suma_velocidad		;501d   ; suma la velocidad a la posicion
	call mira_losetas		;5020   ; con que ha topado, en los bits altos de +1
	or a			;5023   ; sin acarreo; Z si A es cero
	ret			;5024   ; fin de sigue_recorrido
pon_vx:		; La velocidad en X, segun hacia donde mira
	bit 2,(ix+001h)		;5025   ; mira a la izquierda?
	jr z,pon_vx_1		;5029   ; no: adelante, a 0x502D: velocidad en X
	neg		;502b   ; A, con el signo cambiado
pon_vx_1:
	ld (ix+008h),a		;502d   ; guarda velocidad en X
	jp suma_velocidad		;5030   ; suma la velocidad a la posicion
lee_recorrido:		; El tramo siguiente: cuanto dura y las dos velocidades
	push iy		;5033   ; guarda IY: hace falta para otra cosa (dos o tres bytes por cada uno)
	ld c,a			;5035
	add a,a			;5036   ; dos o tres bytes por cada uno
	add a,c			;5037
	add a,007h		;5038   ; A + 7
	ld c,a			;503a
	ld b,000h		;503b
	add iy,bc		;503d   ; IY + BC
	ld a,(iy+000h)		;503f   ; cuadros por postura
	cp 0ffh		;5042   ; es 0xFF? (cuadros por postura)
	jr z,lee_recorrido_2		;5044   ; si: adelante, a 0x5064: cuenta, a cero
	ld (ix+006h),a		;5046   ; guarda cuenta de caer
	ld a,(iy+001h)		;5049   ; primera postura
	ld (ix+009h),a		;504c   ; guarda velocidad en Y
	ld a,(iy+002h)		;504f   ; ultima postura
	bit 2,(ix+001h)		;5052   ; mira a la izquierda?
	jr z,lee_recorrido_1		;5056   ; no: adelante, a 0x505A: velocidad en X
	neg		;5058   ; ultima postura, con el signo cambiado
lee_recorrido_1:
	ld (ix+008h),a		;505a   ; guarda velocidad en X
	inc (ix+005h)		;505d   ; cuenta, uno mas
	pop iy		;5060   ; IY otra vez, como en 0x5033
	or a			;5062   ; sin acarreo; Z si A es cero
	ret			;5063   ; fin de lee_recorrido
lee_recorrido_2:
	pop iy		;5064   ; saca IY, que se guardo antes de llegar aqui
	ld (ix+005h),000h		;5066   ; cuenta, a cero
	scf			;506a   ; acarreo: lee_recorrido dice que no
	ret			;506b   ; sale con acarreo de lee_recorrido
elige_trozo:		; Dos posturas mas alla si va hacia la izquierda
	bit 7,(ix+008h)		;506c   ; mira el bit 7: velocidad en X
	jr z,anima_y_anda		;5070   ; si: la postura siguiente, con lo que dura cada una
	jr elige_lado_1		;5072   ; adelante, a 0x507A: cuadros por postura
elige_lado:		; Dos posturas mas alla si mira a la izquierda
	bit 2,(ix+001h)		;5074   ; mira a la izquierda?
	jr z,anima_y_anda		;5078   ; no: la postura siguiente, con lo que dura cada una
elige_lado_1:
	inc c			;507a   ; desde que postura: 0 + 1
	inc c			;507b   ; desde que postura: 0 + 1
anima_y_anda:		; La postura siguiente, con lo que dura cada una
	push iy		;507c   ; guarda IY mientras llama a paso_de_anima
	ld e,(iy+000h)		;507e   ; cuadros por postura
	inc iy		;5081   ; IY al byte siguiente: cuadros por postura
	ld b,000h		;5083
	add iy,bc		;5085   ; IY + BC
	ld c,(iy+000h)		;5087   ; cuadros por postura
	ld b,(iy+001h)		;508a   ; primera postura
	call paso_de_anima		;508d   ; la postura siguiente, de C a B
	pop iy		;5090   ; IY otra vez, como en 0x507C
	ret			;5092   ; fin de anima_y_anda
suma_velocidad:		; Suma la velocidad a la posicion
	ld l,(ix+00eh)		;5093   ; X
	ld h,(ix+00fh)		;5096   ; X, byte alto
	ld (08a66h),hl		;5099   ; guarda su X, antes de moverse
	ld l,(ix+00ch)		;509c   ; Y
	ld h,(ix+00dh)		;509f   ; Y, byte alto
	ld (08a68h),hl		;50a2   ; guarda su Y, antes de moverse
	ld c,(ix+009h)		;50a5   ; velocidad en Y
	call con_signo		;50a8   ; BC, C con su signo
	add hl,bc			;50ab   ; HL + el numero con signo
	ld (ix+00ch),l		;50ac   ; guarda Y
	ld (ix+00dh),h		;50af   ; guarda Y, byte alto
	ld hl,(08a66h)		;50b2   ; su X, antes de moverse
	ld c,(ix+008h)		;50b5   ; velocidad en X
	call con_signo		;50b8   ; BC, C con su signo
	add hl,bc			;50bb   ; HL + el numero con signo
	ld (ix+00eh),l		;50bc   ; guarda X
	ld (ix+00fh),h		;50bf   ; guarda X, byte alto
	ret			;50c2   ; fin de suma_velocidad
pon_en_juego:		; Mira que cosas del nivel caen en la ventana y crea sus fichas
	ld de,00012h		;50c3   ; lo que se multiplica: 0x0012
	call multiplica		;50c6   ; HL = A x DE
	ex de,hl			;50c9   ; HL pasa a DE: HL = A x DE
	ld ix,08b6eh		;50ca   ; la ficha de Guillermo
	add ix,de		;50ce   ; IX, 18 mas: a lo que sigue
	ld iy,(03f24h)		;50d0   ; la lista de cosas del nivel
	ld hl,(03f26h)		;50d4   ; la lista viva del nivel
pon_en_juego_1:
	ld a,(iy+000h)		;50d7   ; tipo de la cosa
	cp 0ffh		;50da   ; es 0xFF? (tipo de la cosa)
	jr z,pon_en_juego_6		;50dc   ; si: adelante, a 0x5141
	push hl			;50de   ; guarda HL mientras llama a datos_de_tipo_l y cae_en_ventana
	push iy		;50df   ; guarda IY mientras llama a datos_de_tipo_l
	ld l,a			;50e1   ; tipo de la cosa, a L
	call datos_de_tipo_l		;50e2   ; lo mismo, del tipo L
	cp 0ffh		;50e5   ; es 0xFF? (lo mismo, del tipo L)
	jr z,pon_en_juego_3		;50e7   ; si: adelante, a 0x5110: pone la marca: viva
	exx			;50e9   ; cambia al otro juego de registros: Y de la cosa
	ld b,a			;50ea
	ld c,(iy+001h)		;50eb   ; Y de la cosa
	exx			;50ee   ; vuelve a los de antes: Y de la cosa
	pop iy		;50ef   ; IY otra vez: Y de la cosa
	ld e,(iy+001h)		;50f1   ; Y de la cosa
	ld d,(iy+002h)		;50f4   ; Y de la cosa, byte alto
	ld l,(iy+003h)		;50f7   ; X de la cosa
	ld h,(iy+004h)		;50fa   ; X de la cosa, byte alto
	call cae_en_ventana		;50fd   ; acarreo si el rectangulo cae en alguna ventana
	pop hl			;5100   ; HL otra vez: pasa la cosa a la lista viva del nivel
	jr nc,pon_en_juego_2		;5101   ; no: adelante, a 0x510A: marca de donde ha salido
	ld a,040h		;5103
	call copia_al_nivel		;5105   ; pasa la cosa a la lista viva del nivel
	jr pon_en_juego_5		;5108   ; adelante, a 0x513A
pon_en_juego_2:
	xor a			;510a   ; A a cero, para marca de donde ha salido
	call apunta_ficha		;510b   ; marca de donde ha salido
	jr pon_en_juego_4		;510e   ; adelante, a 0x5113: pone la marca: viva
pon_en_juego_3:
	pop iy		;5110   ; saca IY, que se guardo antes de llegar aqui
	pop hl			;5112   ; saca HL, que se guardo antes de llegar aqui
pon_en_juego_4:
	set 7,(ix+000h)		;5113   ; pone la marca: viva
	ld a,(iy+000h)		;5117   ; tipo de la cosa
	ld (ix+00bh),a		;511a   ; guarda tipo
	ld a,(iy+001h)		;511d   ; Y de la cosa
	ld (ix+00ch),a		;5120   ; guarda Y
	ld a,(iy+002h)		;5123   ; Y de la cosa, byte alto
	ld (ix+00dh),a		;5126   ; guarda Y, byte alto
	ld a,(iy+003h)		;5129   ; X de la cosa
	ld (ix+00eh),a		;512c   ; guarda X
	ld a,(iy+004h)		;512f   ; X de la cosa, byte alto
	ld (ix+00fh),a		;5132   ; guarda X, byte alto
	ld de,00012h		;5135   ; 18: para sumarlo
	add ix,de		;5138   ; IX, 18 mas: a lo que sigue
pon_en_juego_5:
	ld de,00005h		;513a   ; 5: para sumarlo
	add iy,de		;513d   ; IY, 5 mas: a lo que sigue
	jr pon_en_juego_1		;513f   ; atras, a 0x50D7: tipo de la cosa
pon_en_juego_6:
	ld (hl),0ffh		;5141   ; 0xFF, en la lista viva del nivel
	ret			;5143   ; fin de pon_en_juego
apunta_ficha:		; Marca de donde ha salido
	set 0,(ix+000h)		;5144   ; pone la marca: sale de la lista del nivel
	ld (ix+010h),l		;5148   ; guarda su sitio en la lista del nivel
	ld (ix+011h),h		;514b   ; guarda su sitio en la lista, byte alto
copia_al_nivel:		; Pasa la cosa a la lista viva del nivel
	set 7,a		;514e   ; pone el bit 7 de A
	ld (hl),a			;5150   ; lo guarda donde apunta HL
	inc hl			;5151   ; HL al byte siguiente, para la proxima
	exx			;5152   ; cambia al otro juego de registros
	ld a,b			;5153
	exx			;5154   ; vuelve a los de antes
	ld (hl),a			;5155   ; lo guarda donde apunta HL
	inc hl			;5156   ; HL al byte siguiente, para la proxima
	exx			;5157   ; cambia al otro juego de registros
	ld a,c			;5158
	exx			;5159   ; vuelve a los de antes
	ld (hl),a			;515a   ; lo guarda donde apunta HL
	inc hl			;515b   ; HL al byte siguiente, para la proxima
	ex de,hl			;515c   ; HL pasa a DE, y al reves
	push iy		;515d   ; IY pasa a HL
	pop hl			;515f   ; y ya esta en HL
	ld bc,00005h		;5160   ; 5 bytes
	ldir		;5163   ; copia BC bytes de HL a DE
	ex de,hl			;5165   ; HL pasa a DE, y al reves
	ret			;5166   ; fin de copia_al_nivel
esta_en_ventana:		; Acarreo si la ficha cae en alguna ventana
	ld l,(ix+00eh)		;5167   ; el final del mapa, byte alto
	ld h,(ix+00fh)		;516a   ; ancho de la ventana
	ld e,(ix+00ch)		;516d   ; el mapa, byte alto
	ld d,(ix+00dh)		;5170   ; el final del mapa
	exx			;5173   ; cambia al otro juego de registros: marcas
	ld b,(iy+000h)		;5174   ; marcas
	ld c,(iy+001h)		;5177   ; marcas de lado y suelo
	exx			;517a   ; vuelve a los de antes: las ventanas del nivel
cae_en_ventana:		; Acarreo si el rectangulo cae en alguna ventana
	push ix		;517b   ; guarda IX mientras llama a se_cortan_en_x
	ld ix,(03f0ch)		;517d   ; las ventanas del nivel
	ld b,(ix+000h)		;5181   ; cuantas ventanas, o hacia donde no corre
	res 7,b		;5184   ; quita el bit 7 de cuantas ventanas, o hacia donde no corre
	inc ix		;5186   ; IX al byte siguiente: mira el bit 0
	bit 0,(ix+000h)		;5188   ; mira el bit 0: cuantas ventanas, o hacia donde no corre
	jr z,cae_en_ventana_1		;518c   ; si: adelante, a 0x518F
	inc b			;518e   ; cuantas ventanas, o hacia donde no corre + 1
cae_en_ventana_1:
	push bc			;518f   ; guarda BC mientras llama a se_cortan_en_x
	push hl			;5190   ; guarda HL mientras llama a se_cortan_en_x
	push de			;5191   ; guarda DE mientras llama a se_cortan_en_x
	push de			;5192   ; guarda DE, que saldra en HL
	exx			;5193   ; cambia al otro juego de registros: columna de la ventana
	ld a,b			;5194   ; cuantas ventanas, o hacia donde no corre, a A
	exx			;5195   ; vuelve a los de antes: columna de la ventana
	ld e,(ix+005h)		;5196   ; columna de la ventana
	ld d,(ix+006h)		;5199   ; columna, byte alto
	ld c,(ix+011h)		;519c   ; columna en la pantalla
	ld b,000h		;519f
	call se_cortan_en_x		;51a1   ; acarreo si se cortan dos tramos
	pop hl			;51a4   ; HL, con lo que habia en DE
	jr c,cae_en_ventana_2		;51a5   ; si: adelante, a 0x51BE
	exx			;51a7   ; cambia al otro juego de registros: fila de la ventana
	ld a,c			;51a8
	exx			;51a9   ; vuelve a los de antes: fila de la ventana
	ld e,(ix+007h)		;51aa   ; fila de la ventana
	ld d,(ix+008h)		;51ad   ; fila, byte alto
	ld c,(ix+012h)		;51b0   ; fila en la pantalla
	srl c		;51b3   ; entre 4: fila en la pantalla
	srl c		;51b5   ; entre 4: fila en la pantalla
	ld b,000h		;51b7
	call se_cortan_en_x		;51b9   ; acarreo si se cortan dos tramos
	jr nc,cae_en_ventana_3		;51bc   ; no: adelante, a 0x51CC
cae_en_ventana_2:
	ld de,00013h		;51be   ; 19: para sumarlo
	add ix,de		;51c1   ; IX, 19 mas: a lo que sigue
	pop de			;51c3   ; DE otra vez, como en 0x5191
	pop hl			;51c4   ; HL otra vez, como en 0x5190
	pop bc			;51c5   ; BC otra vez, como en 0x518F
	djnz cae_en_ventana_1		;51c6   ; repite desde 0x518F, B vueltas
	pop ix		;51c8   ; IX otra vez, como en 0x517B
	scf			;51ca   ; acarreo: cae_en_ventana dice que no
	ret			;51cb   ; sale con acarreo de cae_en_ventana
cae_en_ventana_3:
	pop de			;51cc   ; saca DE, que se guardo antes de llegar aqui
	pop hl			;51cd   ; saca HL, que se guardo antes de llegar aqui
	pop bc			;51ce   ; saca BC, que se guardo antes de llegar aqui
	pop ix		;51cf   ; saca IX, que se guardo antes de llegar aqui
	or a			;51d1   ; sin acarreo; Z si A es cero
	ret			;51d2   ; fin de cae_en_ventana
sale_de_la_ventana:		; Quita la ficha y guarda donde se ha quedado
	bit 1,(ix+000h)		;51d3   ; no se guarda al salir?
	jr z,guarda_ficha		;51d7   ; no: apunta en la lista donde se ha quedado
	set 2,(ix+000h)		;51d9   ; pone la marca: hay que quitarla
	call su_sitio_en_el_nivel		;51dd   ; HL, de donde ha salido en la lista
	ret z			;51e0   ; sale de sale_de_la_ventana si su_sitio_en_el_nivel vuelve con Z
	ld (hl),000h		;51e1
	ret			;51e3   ; fin de sale_de_la_ventana
guarda_ficha:		; Apunta en la lista donde se ha quedado
	call su_sitio_en_el_nivel		;51e4   ; HL, de donde ha salido en la lista
	ret z			;51e7   ; sale de guarda_ficha si su_sitio_en_el_nivel vuelve con Z
	push hl			;51e8   ; HL pasa a IY
	pop iy		;51e9   ; y ya esta en IY
	set 6,(iy+000h)		;51eb   ; pone el bit 6: marcas en la lista
	set 2,(ix+000h)		;51ef   ; pone la marca: hay que quitarla
	bit 3,(ix+000h)		;51f3   ; se queda donde estaba?
	ret nz			;51f7   ; si: sale de guarda_ficha
	ld a,(ix+00bh)		;51f8   ; tipo
	ld (iy+003h),a		;51fb   ; guarda tipo
	ld l,(ix+00ch)		;51fe   ; Y
	ld h,(ix+00dh)		;5201   ; Y, byte alto
	ld (iy+004h),l		;5204   ; guarda Y
	ld (iy+005h),h		;5207   ; guarda Y, byte alto
	ld l,(ix+00eh)		;520a   ; X
	ld h,(ix+00fh)		;520d   ; X, byte alto
	ld (iy+006h),l		;5210   ; guarda X
	ld (iy+007h),h		;5213   ; guarda X, byte alto
	ret			;5216   ; fin de guarda_ficha
su_sitio_en_el_nivel:		; HL, de donde ha salido en la lista; Z si de ningun sitio
	ld l,(ix+010h)		;5217   ; su sitio en la lista del nivel
	ld h,(ix+011h)		;521a   ; su sitio en la lista, byte alto
	ld a,l			;521d   ; su sitio en la lista del nivel, a A
	or h			;521e   ; su sitio en la lista del nivel, junto con su sitio en la lista, byte alto
	ret z			;521f   ; sale de su_sitio_en_el_nivel si es cero
	bit 0,(ix+000h)		;5220   ; sale de la lista del nivel?
	ret			;5224   ; fin de su_sitio_en_el_nivel
se_cortan_en_x:		; Acarreo si se cortan dos tramos
	ex de,hl			;5225   ; HL pasa a DE, y al reves
	srl d		;5226   ; D: entre 2
	rr e		;5228   ; E: a la derecha, con el acarreo
	srl d		;522a   ; D: entre 2
	rr e		;522c   ; E: a la derecha, con el acarreo
	add hl,hl			;522e   ; HL x 2, y ya esta
	push hl			;522f   ; guarda HL: hace falta para otra cosa
	push de			;5230   ; guarda DE, que saldra en BC
	ld e,a			;5231
	ld d,000h		;5232   ; D a cero: solo cuenta E
	add hl,de			;5234   ; HL + DE
	add hl,bc			;5235   ; HL + BC
	pop bc			;5236   ; BC, con lo que habia en DE
	sbc hl,bc		;5237   ; HL - BC
	pop hl			;5239   ; HL otra vez, como en 0x522F
	ret c			;523a   ; sale de se_cortan_en_x si hay acarreo
	jr z,se_cortan_en_x_1		;523b   ; si: adelante, a 0x5243
	sbc hl,de		;523d   ; HL - DE
	jr c,se_cortan_en_x_1		;523f   ; si: adelante, a 0x5243
	sbc hl,bc		;5241   ; HL - BC
se_cortan_en_x_1:
	ccf			;5243   ; el acarreo, del reves: ahora avisa de lo contrario
	ret			;5244   ; sale con el acarreo del reves de se_cortan_en_x
datos_del_tipo:		; IY, los ocho bytes de su tipo
	ld l,(ix+00bh)		;5245   ; tipo
datos_de_tipo_l:		; Lo mismo, del tipo L
	ld h,000h		;5248   ; H a cero, para multiplicar solo L
	add hl,hl			;524a   ; HL x 2, y quedan 2
	add hl,hl			;524b   ; HL x 2, y quedan 1
	add hl,hl			;524c   ; HL x 2, y ya esta
	ld iy,059efh		;524d   ; los 41 tipos, ocho bytes
	ex de,hl			;5251   ; HL pasa a DE: los 41 tipos, ocho bytes
	add iy,de		;5252   ; IY + DE
	ld a,(iy+000h)		;5254   ; marcas en la lista
	ret			;5257   ; fin de datos_de_tipo_l
vuelve_a_poner:		; Vuelve a crear los que se quedaron fuera y entran otra vez
	ld iy,(03f26h)		;5258   ; la lista viva del nivel
vuelve_a_poner_1:
	ld a,(iy+000h)		;525c   ; marcas en la lista
	or a			;525f   ; marcas en la lista: es cero?
	jr z,vuelve_a_poner_3		;5260   ; si: adelante, a 0x52B5
	cp 0ffh		;5262   ; es 0xFF?
	ret z			;5264   ; sale de vuelve_a_poner si es igual
	bit 5,a		;5265   ; bit 5 de marcas en la lista?
	jr z,vuelve_a_poner_2		;5267   ; no: adelante, a 0x5278: acarreo si la cosa de la lista cae
	call cosa_en_ventana		;5269   ; acarreo si la cosa de la lista cae en la ventana
	jr nc,vuelve_a_poner_3		;526c   ; no: adelante, a 0x52B5
	res 5,(iy+000h)		;526e   ; quita el bit 5: marcas en la lista
	set 6,(iy+000h)		;5272   ; pone el bit 6: marcas en la lista
	jr vuelve_a_poner_3		;5276   ; adelante, a 0x52B5
vuelve_a_poner_2:
	bit 6,a		;5278   ; bit 6 de marcas en la lista?
	jr z,vuelve_a_poner_3		;527a   ; no: adelante, a 0x52B5
	call cosa_en_ventana		;527c   ; acarreo si la cosa de la lista cae en la ventana
	jr c,vuelve_a_poner_3		;527f   ; si: adelante, a 0x52B5
	call busca_hueco		;5281   ; IX, una ficha libre de las del nivel
	jr c,vuelve_a_poner_3		;5284   ; si: adelante, a 0x52B5
	set 0,(ix+000h)		;5286   ; pone la marca: sale de la lista del nivel
	ld a,(iy+003h)		;528a   ; tipo
	ld (ix+00bh),a		;528d   ; guarda tipo
	ld l,(iy+004h)		;5290   ; Y
	ld h,(iy+005h)		;5293   ; Y, byte alto
	ld (ix+00ch),l		;5296   ; guarda Y
	ld (ix+00dh),h		;5299   ; guarda Y, byte alto
	ld l,(iy+006h)		;529c   ; X
	ld h,(iy+007h)		;529f   ; X, byte alto
	ld (ix+00eh),l		;52a2   ; guarda X
	ld (ix+00fh),h		;52a5   ; guarda X, byte alto
	push iy		;52a8   ; IY pasa a HL
	pop hl			;52aa   ; y ya esta en HL
	ld (ix+010h),l		;52ab   ; guarda su sitio en la lista del nivel
	ld (ix+011h),h		;52ae   ; guarda su sitio en la lista, byte alto
	res 6,(iy+000h)		;52b1   ; quita el bit 6: marcas en la lista
vuelve_a_poner_3:
	ld bc,00008h		;52b5   ; 8: para sumarlo
	add iy,bc		;52b8   ; IY, 8 mas: a lo que sigue
	jr vuelve_a_poner_1		;52ba   ; atras, a 0x525C: marcas en la lista
cosa_en_ventana:		; Acarreo si la cosa de la lista cae en la ventana
	exx			;52bc   ; cambia al otro juego de registros: alto
	ld b,(iy+001h)		;52bd   ; alto
	ld c,(iy+002h)		;52c0   ; ancho
	exx			;52c3   ; vuelve a los de antes: X
	ld l,(iy+006h)		;52c4   ; X
	ld h,(iy+007h)		;52c7   ; X, byte alto
	ld e,(iy+004h)		;52ca   ; Y
	ld d,(iy+005h)		;52cd   ; Y, byte alto
	jp cae_en_ventana		;52d0   ; acarreo si el rectangulo cae en alguna ventana
busca_hueco:		; IX, una ficha libre de las del nivel; acarreo si no hay
	ld ix,08bdah		;52d3   ; las fichas de los que nacen
	ld de,00012h		;52d7
	ld b,014h		;52da   ; 20 vueltas
busca_hueco_1:
	bit 7,(ix+000h)		;52dc   ; viva?
	jr nz,busca_hueco_3		;52e0   ; si: adelante, a 0x52F5
	push ix		;52e2   ; IX pasa a HL
	pop hl			;52e4   ; y ya esta en HL
	ld (hl),000h		;52e5
	ld d,h			;52e7
	ld e,l			;52e8
	inc de			;52e9   ; DE al byte siguiente, para la proxima
	ld bc,00011h		;52ea   ; 17 bytes
	ldir		;52ed   ; copia BC bytes de HL a DE
	set 7,(ix+000h)		;52ef   ; pone la marca: viva
	or a			;52f3   ; sin acarreo; Z si A es cero
	ret			;52f4   ; fin de busca_hueco
busca_hueco_3:
	add ix,de		;52f5   ; IX + DE
	djnz busca_hueco_1		;52f7   ; repite desde 0x52DC, 20 vueltas: viva
	scf			;52f9   ; acarreo: busca_hueco dice que no
	ret			;52fa   ; sale con acarreo de busca_hueco
multiplica:		; HL = A x DE
	push bc			;52fb   ; guarda BC: el bucle lo gasta
	ld hl,00000h		;52fc   ; 0: a lo que se suma
	ld b,008h		;52ff   ; 8 vueltas
multiplica_1:
	rra			;5301   ; A: a la derecha: el bit 0 sale al acarreo
	jr nc,multiplica_2		;5302   ; no: adelante, a 0x5305
	add hl,de			;5304   ; 0: a lo que se suma + DE
multiplica_2:
	rl e		;5305   ; E: a la izquierda, con el acarreo
	rl d		;5307   ; D: a la izquierda, con el acarreo
	djnz multiplica_1		;5309   ; repite desde 0x5301, 8 vueltas
	pop bc			;530b   ; BC otra vez, como en 0x52FB
	ret			;530c   ; fin de multiplica
azar:		; Un numero al azar en A
	push hl			;530d   ; guarda HL: hace falta para otra cosa (la semilla del azar)
	push de			;530e   ; guarda DE: hace falta para otra cosa (la semilla del azar)
	ld de,(08a61h)		;530f   ; la semilla del azar
	ld h,e			;5313   ; la semilla del azar, byte bajo, a H
	ld l,0fdh		;5314
	ld a,d			;5316   ; la semilla del azar, byte alto, a A
	sbc hl,de		;5317   ; HL - la semilla del azar
	sbc a,000h		;5319   ; la semilla del azar, byte alto - 0, con el acarreo
	sbc hl,de		;531b   ; HL - la semilla del azar
	sbc a,000h		;531d   ; la semilla del azar, byte alto - 0, con el acarreo
	ld e,a			;531f   ; la semilla del azar, byte alto, a E
	ld d,000h		;5320
	sbc hl,de		;5322   ; HL - DE
	jr nc,azar_1		;5324   ; no: adelante, a 0x5327: la semilla del azar
	inc hl			;5326   ; HL al byte siguiente, para la proxima
azar_1:
	ld (08a61h),hl		;5327   ; guarda la semilla del azar
	ld a,l			;532a
	pop de			;532b   ; DE otra vez, como en 0x530E
	pop hl			;532c   ; HL otra vez, como en 0x530D
	ret			;532d   ; fin de azar
paso_de_anima:		; La postura siguiente, de C a B
	inc b			;532e
	ld a,(ix+00ah)		;532f   ; postura
	cp c			;5332   ; postura, contra C
	jr c,empieza_postura		;5333   ; si: pone la primera postura
	cp b			;5335   ; postura, contra B
	jr c,anima_de_lado_3		;5336   ; si: adelante, a 0x5357: cuadros de esta postura
empieza_postura:		; Pone la primera postura
	ld (ix+00ah),c		;5338   ; guarda postura
	xor a			;533b   ; A a cero, para cuadros de esta postura
	ld (ix+004h),a		;533c   ; guarda cuadros de esta postura
	ret			;533f   ; fin de empieza_postura
anima_de_lado:		; La postura, y otras tantas mas alla; nadie la llama
	ld a,c			;5340
	or a			;5341   ; A es cero?
	jr z,anima_de_lado_1		;5342   ; si: adelante, a 0x534A: postura
	ld a,(ix+00ah)		;5344   ; postura
	add a,c			;5347   ; postura + C
	jr anima_de_lado_2		;5348   ; adelante, a 0x534E: postura
anima_de_lado_1:
	ld a,(ix+00ah)		;534a   ; postura
	sub b			;534d   ; postura - B
anima_de_lado_2:
	ld (ix+00ah),a		;534e   ; guarda postura
	ld (ix+004h),000h		;5351   ; cuadros de esta postura, a cero
	xor a			;5355   ; A a cero y Z
	ret			;5356   ; sale con A a cero y Z de anima_de_lado
anima_de_lado_3:
	ld a,(ix+004h)		;5357   ; cuadros de esta postura
	cp e			;535a   ; cuadros de esta postura, contra E
	jr nc,anima_de_lado_4		;535b   ; no: adelante, a 0x5362: postura
	inc (ix+004h)		;535d   ; cuadros de esta postura, uno mas
	xor a			;5360   ; A a cero y Z
	ret			;5361   ; sale con A a cero y Z de anima_de_lado
anima_de_lado_4:
	ld a,(ix+00ah)		;5362   ; postura
	inc a			;5365   ; postura + 1
	cp b			;5366   ; postura, contra B
	jr nc,anima_de_lado_5		;5367   ; no: adelante, a 0x5372: postura
	ld (ix+00ah),a		;5369   ; guarda postura
	xor a			;536c   ; A a cero, para cuadros de esta postura
	ld (ix+004h),a		;536d   ; guarda cuadros de esta postura
	scf			;5370   ; acarreo: anima_de_lado dice que no
	ret			;5371   ; sale con acarreo de anima_de_lado
anima_de_lado_5:
	dec b			;5372
	ld a,b			;5373
	ld (ix+00ah),c		;5374   ; guarda postura
	ld (ix+004h),000h		;5377   ; cuadros de esta postura, a cero
	scf			;537b   ; acarreo: anima_de_lado dice que no
	ret			;537c   ; sale con acarreo de anima_de_lado
lado_del_heroe:		; Acarreo segun a que lado esta el heroe
	ld hl,(08b7ch)		;537d   ; la X de Guillermo
	ld e,(ix+00eh)		;5380   ; X
	ld d,(ix+00fh)		;5383   ; X, byte alto
resta_x:		; Compara HL y DE
	or a			;5386   ; sin acarreo, para restar bien
	sbc hl,de		;5387   ; la X de Guillermo - DE
	ret nc			;5389   ; sale de resta_x si no hay acarreo
	ex de,hl			;538a   ; HL pasa a DE: la X de Guillermo
	ld hl,00000h		;538b
	or a			;538e   ; sin acarreo, para restar bien
	sbc hl,de		;538f   ; HL - la X de Guillermo
	ret			;5391   ; fin de resta_x
resta_y:		; Lo mismo con la Y de Guillermo; nadie la llama
	ld hl,(08b7ah)		;5392   ; la Y del heroe
	ld e,(ix+00ch)		;5395   ; Y
	ld d,(ix+00dh)		;5398   ; Y, byte alto
	or a			;539b   ; sin acarreo, para restar bien
	sbc hl,de		;539c   ; la Y del heroe - DE
	ret nc			;539e   ; sale de resta_y si no hay acarreo
	ex de,hl			;539f   ; HL pasa a DE: la Y del heroe
	ld hl,00000h		;53a0
	or a			;53a3   ; sin acarreo, para restar bien
	sbc hl,de		;53a4   ; HL - la Y del heroe
	ret			;53a6   ; fin de resta_y
rumbo_al_heroe:		; Las dos velocidades, hacia Guillermo; nadie la llama
	ld c,0feh		;53a7
	set 2,(ix+001h)		;53a9   ; pone la marca: mira a la izquierda
	call lado_del_heroe		;53ad   ; acarreo segun a que lado esta el heroe
	jr c,rumbo_al_heroe_1		;53b0   ; si: adelante, a 0x53B8: velocidad en X
	ld c,002h		;53b2   ; 2, para velocidad en X
	res 2,(ix+001h)		;53b4   ; quita la marca: mira a la izquierda
rumbo_al_heroe_1:
	ld (ix+008h),c		;53b8   ; guarda velocidad en X
	ld (ix+009h),000h		;53bb   ; velocidad en Y, a cero
	call resta_y		;53bf   ; lo mismo con la Y de Guillermo
	ret z			;53c2   ; sale de rumbo_al_heroe si resta_y vuelve con Z
	push af			;53c3   ; guarda A y banderas: hace falta para otra cosa
	srl a		;53c4   ; entre 16: lo mismo con la Y de Guillermo
	srl a		;53c6   ; entre 16: lo mismo con la Y de Guillermo
	srl a		;53c8   ; entre 16: lo mismo con la Y de Guillermo
	srl a		;53ca   ; entre 16: lo mismo con la Y de Guillermo
	or 001h		;53cc   ; A, con los bits de 1 puestos
	ld c,a			;53ce
	ld (ix+009h),a		;53cf   ; guarda velocidad en Y
	pop af			;53d2   ; A y banderas otra vez: velocidad en Y
	ret nc			;53d3   ; sale de rumbo_al_heroe si no hay acarreo: velocidad en Y
	ld a,c			;53d4
	neg		;53d5   ; A, con el signo cambiado
	ld (ix+009h),a		;53d7   ; guarda velocidad en Y
	ret			;53da   ; fin de rumbo_al_heroe
toca_por_x:		; Acarreo si se tocan a lo ancho; nadie la llama
	ld l,(ix+00eh)		;53db   ; X
	ld h,(ix+00fh)		;53de   ; X, byte alto
	ld e,a			;53e1
	ld d,000h		;53e2   ; D a cero: solo cuenta E
	add hl,de			;53e4   ; HL + DE
	ld e,(iy+00eh)		;53e5   ; X
	ld d,(iy+00fh)		;53e8   ; X, byte alto
	sbc hl,de		;53eb   ; HL - DE
	jr c,toca_por_x_1		;53ed   ; si: adelante, a 0x53FB
	ld l,c			;53ef
	ld h,000h		;53f0
	add hl,de			;53f2   ; HL + DE
	ld e,(ix+00eh)		;53f3   ; X
	ld d,(ix+00fh)		;53f6   ; X, byte alto
	sbc hl,de		;53f9   ; HL - DE
toca_por_x_1:
	ccf			;53fb   ; el acarreo, del reves: ahora avisa de lo contrario
	ret			;53fc   ; sale con el acarreo del reves de toca_por_x
se_solapan:		; Acarreo si se cortan dos tramos de un byte
	ld l,(ix+00ch)		;53fd   ; Y
	ld h,(ix+00dh)		;5400   ; Y, byte alto
	ld e,a			;5403
	ld d,000h		;5404   ; D a cero: solo cuenta E
	add hl,de			;5406   ; HL + DE
	ld e,(iy+00ch)		;5407   ; Y
	ld d,(iy+00dh)		;540a   ; Y, byte alto
	sbc hl,de		;540d   ; HL - DE
	jr c,se_solapan_1		;540f   ; si: adelante, a 0x541D
	ld l,c			;5411
	ld h,000h		;5412
	add hl,de			;5414   ; HL + DE
	ld e,(ix+00ch)		;5415   ; Y
	ld d,(ix+00dh)		;5418   ; Y, byte alto
	sbc hl,de		;541b   ; HL - DE
se_solapan_1:
	ccf			;541d   ; el acarreo, del reves: ahora avisa de lo contrario
	ret			;541e   ; sale con el acarreo del reves de se_solapan
tamano_del_tipo:		; Ancho y alto del tipo
	ld l,(ix+00bh)		;541f   ; tipo
	ld h,000h		;5422   ; H a cero, para multiplicar solo L
	add hl,hl			;5424   ; x 2: tipo
	ld de,05cd1h		;5425   ; alto y ancho para chocar de cada tipo
	add hl,de			;5428   ; HL + alto y ancho para chocar de cada tipo
	ld a,(hl)			;5429   ; lee el byte que toca: alto del que se mira
	ld (08a6ah),a		;542a   ; guarda alto del que se mira
	inc hl			;542d   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;542e   ; lee el byte que toca: ancho del que se mira
	ld (08a6bh),a		;542f   ; guarda ancho del que se mira
	ret			;5432   ; fin de tamano_del_tipo
cabe:		; Mira si cabe entre dos topes; nadie la llama
	ld a,c			;5433
	cp h			;5434
	jr c,cabe_1		;5435   ; si: adelante, a 0x5439
	ld a,l			;5437
	cp b			;5438
cabe_1:
	ccf			;5439   ; el acarreo, del reves: ahora avisa de lo contrario
	ret			;543a   ; sale con el acarreo del reves de cabe
tamano_a_bc:		; Lo mismo, en BC
	push iy		;543b   ; guarda IY, que saldra en HL
	exx			;543d   ; cambia al otro juego de registros
	pop hl			;543e   ; HL, con lo que habia en IY
	ld (hl),000h		;543f
	ld d,h			;5441
	ld e,l			;5442
	inc de			;5443   ; DE al byte siguiente, para la proxima
	ld bc,00011h		;5444   ; 17 bytes
	ldir		;5447   ; copia BC bytes de HL a DE
	exx			;5449   ; vuelve a los de antes: pone la marca: viva
	set 7,(iy+000h)		;544a   ; pone la marca: viva
	ret			;544e   ; fin de tamano_a_bc
crea_ficha:		; Llena la ficha IY con los datos de HL
	call tamano_a_bc		;544f   ; lo mismo, en BC
	ld c,(hl)			;5452
	call con_signo		;5453   ; BC, C con su signo
	ld e,(ix+00ch)		;5456   ; Y
	ld d,(ix+00dh)		;5459   ; Y, byte alto
	ex de,hl			;545c   ; HL pasa a DE: Y, byte alto
	add hl,bc			;545d   ; HL + el numero con signo
	ex de,hl			;545e   ; HL pasa a DE, y al reves
	ld (iy+00ch),e		;545f   ; guarda Y
	ld (iy+00dh),d		;5462   ; guarda Y, byte alto
	ld e,(ix+00eh)		;5465   ; X
	ld d,(ix+00fh)		;5468   ; X, byte alto
	inc hl			;546b   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;546c
	call con_signo		;546d   ; BC, C con su signo
	ex de,hl			;5470   ; HL pasa a DE: BC, C con su signo
	add hl,bc			;5471   ; HL + el numero con signo
	ex de,hl			;5472   ; HL pasa a DE, y al reves
	ld (iy+00eh),e		;5473   ; guarda X
	ld (iy+00fh),d		;5476   ; guarda X, byte alto
	inc hl			;5479   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;547a   ; lee el byte que toca: velocidad en Y
	ld (iy+009h),a		;547b   ; guarda velocidad en Y
	inc hl			;547e   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;547f   ; lee el byte que toca: velocidad en X
	ld (iy+008h),a		;5480   ; guarda velocidad en X
	set 2,(iy+001h)		;5483   ; pone la marca: mira a la izquierda
	bit 7,a		;5487   ; bit 7 de A?
	jr nz,crea_ficha_1		;5489   ; si: adelante, a 0x548F: tipo
	res 2,(iy+001h)		;548b   ; quita la marca: mira a la izquierda
crea_ficha_1:
	inc hl			;548f   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;5490   ; lee el byte que toca: tipo
	ld (iy+00bh),a		;5491   ; guarda tipo
	inc hl			;5494   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;5495   ; lee el byte que toca: postura
	ld (iy+00ah),a		;5496   ; guarda postura
	ret			;5499   ; fin de crea_ficha
busca_hueco_2:		; Un hueco entre las ultimas fichas; nadie la llama
	ld iy,08bdah		;549a   ; las fichas de los que nacen
	ld b,014h		;549e   ; 20 vueltas
donde_nace:		; El sitio donde sale, segun quien lo suelta
	ld de,00012h		;54a0   ; 18: para sumarlo
	or a			;54a3   ; sin acarreo
donde_nace_1:
	bit 7,(iy+000h)		;54a4   ; viva?
	ret z			;54a8   ; no: sale de donde_nace
	add iy,de		;54a9   ; IY, 18 mas: a lo que sigue
	djnz donde_nace_1		;54ab   ; repite desde 0x54A4, 20 vueltas: viva
	scf			;54ad   ; acarreo: donde_nace dice que no
	ret			;54ae   ; sale con acarreo de donde_nace
suelta_algo:		; Crea una ficha en un hueco de los que hay desde IY
	call donde_nace		;54af   ; el sitio donde sale, segun quien lo suelta
	ret c			;54b2   ; sale de suelta_algo si donde_nace vuelve con C
	call crea_ficha		;54b3   ; llena la ficha IY con los datos de HL
	set 2,(iy+001h)		;54b6   ; pone la marca: mira a la izquierda
	call lado_del_heroe		;54ba   ; acarreo segun a que lado esta el heroe
	jr c,suelta_algo_1		;54bd   ; si: adelante, a 0x54C3
	res 2,(iy+001h)		;54bf   ; quita la marca: mira a la izquierda
suelta_algo_1:
	or a			;54c3   ; sin acarreo; Z si A es cero
	ret			;54c4   ; fin de suelta_algo
hay_uno_asi:		; Acarreo si no hay ninguno de ese tipo
	ld de,00012h		;54c5   ; 18: para sumarlo
hay_uno_asi_1:
	bit 7,(iy+000h)		;54c8   ; viva?
	jr z,hay_uno_asi_2		;54cc   ; no: adelante, a 0x54D2
	cp (iy+00bh)		;54ce   ; tipo
	ret z			;54d1   ; sale de hay_uno_asi si es igual (tipo)
hay_uno_asi_2:
	add iy,de		;54d2   ; IY, 18 mas: a lo que sigue
	djnz hay_uno_asi_1		;54d4   ; repite desde 0x54C8, B vueltas: viva
	scf			;54d6   ; acarreo: hay_uno_asi dice que no
	ret			;54d7   ; sale con acarreo de hay_uno_asi
persigue:		; Va hacia Guillermo a su altura; nadie la llama
	ld (ix+008h),000h		;54d8   ; velocidad en X, a cero
	call lado_del_heroe		;54dc   ; acarreo segun a que lado esta el heroe
	ex af,af'			;54df   ; guarda A en el otro juego
	ld de,0000ah		;54e0   ; 10: para restarlo
	or a			;54e3   ; sin acarreo, para restar bien
	sbc hl,de		;54e4   ; HL - 10: para restarlo
	jr c,persigue_2		;54e6   ; si: adelante, a 0x54FD: velocidad en Y, a cero
	ex af,af'			;54e8   ; recupera el A guardado: velocidad en X:
	jr nc,persigue_1		;54e9   ; no: adelante, a 0x54F5: quita la marca: mira a la izquierda
	ld (ix+008h),0ffh		;54eb   ; velocidad en X: 0xFF
	set 2,(ix+001h)		;54ef   ; pone la marca: mira a la izquierda
	jr persigue_2		;54f3   ; adelante, a 0x54FD: velocidad en Y, a cero
persigue_1:
	res 2,(ix+001h)		;54f5   ; quita la marca: mira a la izquierda
	ld (ix+008h),001h		;54f9   ; velocidad en X: 1
persigue_2:
	ld (ix+009h),000h		;54fd   ; velocidad en Y, a cero
	call resta_y		;5501   ; lo mismo con la Y de Guillermo
	jr nc,persigue_4		;5504   ; no: adelante, a 0x550B
persigue_3:
	ld (ix+009h),0feh		;5506   ; velocidad en Y: 0xFE
	ret			;550a   ; fin de persigue
persigue_4:
	ld hl,08b77h		;550b
	bit 7,(hl)		;550e   ; bit 7 de lo que hay en HL?
	ret nz			;5510   ; sale de persigue si no es cero
	sub 02ah		;5511   ; A - 0x2A
	ret z			;5513   ; sale de persigue si es cero
	jr c,persigue_3		;5514   ; si: atras, a 0x5506: velocidad en Y:
	ld (ix+009h),002h		;5516   ; velocidad en Y: 2
	ret			;551a   ; fin de persigue
a_decimal:		; HL en cinco cifras, en 0x8A73
	or a			;551b   ; sin acarreo
	ld d,0ffh		;551c
	ld bc,02710h		;551e   ; 10000: para restarlo
a_decimal_1:
	inc d			;5521
	sbc hl,bc		;5522   ; HL - 10000: para restarlo
	jr nc,a_decimal_1		;5524   ; no: atras, a 0x5521
	add hl,bc			;5526   ; HL + 10000: para restarlo
	or a			;5527   ; sin acarreo
	ld bc,003e8h		;5528   ; 1000: para restarlo
	ld e,0ffh		;552b
a_decimal_2:
	inc e			;552d
	sbc hl,bc		;552e   ; 10000: para restarlo - 1000: para restarlo
	jr nc,a_decimal_2		;5530   ; no: atras, a 0x552D
	add hl,bc			;5532   ; 10000: para restarlo + 1000: para restarlo
	push de			;5533   ; guarda DE: hace falta para otra cosa
	or a			;5534   ; sin acarreo
	ld de,00064h		;5535   ; 100: para restarlo
	ld b,0ffh		;5538
a_decimal_3:
	inc b			;553a
	sbc hl,de		;553b   ; 10000: para restarlo - 100: para restarlo
	jr nc,a_decimal_3		;553d   ; no: atras, a 0x553A
	add hl,de			;553f   ; 10000: para restarlo + 100: para restarlo
	or a			;5540   ; sin acarreo
	ld de,0000ah		;5541   ; 10: para restarlo
	ld c,0ffh		;5544
a_decimal_4:
	inc c			;5546
	sbc hl,de		;5547   ; 10000: para restarlo - 10: para restarlo
	jr nc,a_decimal_4		;5549   ; no: atras, a 0x5546
	add hl,de			;554b   ; 10000: para restarlo + 10: para restarlo
	pop de			;554c   ; DE otra vez: el numero, en cinco cifras
	ld ix,08a73h		;554d   ; el numero, en cinco cifras
	ld (ix+000h),d		;5551   ; guarda marcas
	ld (ix+001h),e		;5554   ; guarda marcas de lado y suelo
	ld (ix+002h),b		;5557   ; guarda marcas de orden
	ld (ix+003h),c		;555a   ; guarda estado
	ld (ix+004h),l		;555d   ; guarda cuadros de esta postura
	ld (ix+005h),0ffh		;5560   ; cuenta: 0xFF
	ret			;5564   ; fin de a_decimal
escribe_numero:		; HL, con las cifras que siguen a la E
	push ix		;5565   ; guarda IX mientras llama a a_decimal y escribe_cifras
	push bc			;5567   ; guarda BC mientras llama a a_decimal
	push de			;5568   ; guarda DE mientras llama a a_decimal
	call a_decimal		;5569   ; HL en cinco cifras, en 0x8A73
	pop de			;556c   ; DE otra vez: las cifras, en su sitio
	pop bc			;556d   ; BC otra vez: las cifras, en su sitio
	add ix,de		;556e   ; IX + DE
	call escribe_cifras		;5570   ; las cifras, en su sitio
	pop ix		;5573   ; IX otra vez, como en 0x5565
	ret			;5575   ; fin de escribe_numero
escribe_cifras:		; Las cifras, en su sitio
	ld a,(ix+000h)		;5576   ; la cifra
	bit 7,a		;5579   ; bit 7 de la cifra?
	ret nz			;557b   ; sale de escribe_cifras si no es cero: la cifra
	add a,030h		;557c   ; la cifra + 0x30
	push bc			;557e   ; guarda BC mientras llama a letra_en_celda
	call letra_en_celda		;557f   ; la letra A, en la fila B y columna C del marcador
	pop bc			;5582   ; BC otra vez, como en 0x557E
	inc c			;5583
	inc c			;5584
	inc ix		;5585   ; IX al byte siguiente
	jr escribe_cifras		;5587   ; las cifras, en su sitio
con_signo:		; BC, C con su signo
	ld b,000h		;5589   ; 0 vueltas
	bit 7,c		;558b   ; bit 7 de C?
	ret z			;558d   ; sale de con_signo si es cero: 0 vueltas
	dec b			;558e   ; 0 vueltas - 1
	ret			;558f   ; fin de con_signo
monta_fondo:		; Monta en el mapa las losetas de un trozo del nivel
	ld (08aa9h),hl		;5590   ; guarda donde se monta el mapa de losetas
	call borra_trozo		;5593   ; deja a cero ese trozo
	call que_pantallas		;5596   ; que cuatro pantallas del nivel caen en el trozo
	ld b,004h		;5599   ; 4 vueltas
	ld ix,08aafh		;559b   ; donde esta la pantalla de arriba a la izquierda
monta_fondo_1:
	push bc			;559f   ; guarda BC mientras llama a pon_piezas
	push ix		;55a0   ; guarda IX mientras llama a pon_piezas
	ld l,(ix+000h)		;55a2   ; marcas
	ld a,(ix+001h)		;55a5   ; marcas de lado y suelo
	or a			;55a8   ; marcas de lado y suelo: es cero?
	jr z,monta_fondo_2		;55a9   ; si: adelante, a 0x55D0
	ld h,a			;55ab   ; marcas de lado y suelo, a H
	ld a,(ix+006h)		;55ac   ; cuenta de caer
	ld (08aa1h),a		;55af   ; guarda X de la figura, o columna del mapa donde se monta
	ld a,(ix+007h)		;55b2   ; cuenta propia
	ld (08aa3h),a		;55b5   ; guarda Y de la figura, o fila del mapa donde se monta
	ld a,(hl)			;55b8   ; lee el byte que toca
	inc hl			;55b9   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;55ba
	ld l,a			;55bb
	ld a,(hl)			;55bc   ; lee el byte que toca
	or a			;55bd   ; A es cero?
	jr z,monta_fondo_2		;55be   ; si: adelante, a 0x55D0
	ld c,(ix+002h)		;55c0   ; marcas de orden
	ld b,(ix+003h)		;55c3   ; estado
	ld e,(ix+004h)		;55c6   ; cuadros de esta postura
	ld d,(ix+005h)		;55c9   ; cuenta
	inc hl			;55cc   ; HL al byte siguiente, para la proxima
	call pon_piezas		;55cd   ; las piezas de una pantalla, una a una
monta_fondo_2:
	pop ix		;55d0   ; IX otra vez, como en 0x55A0
	ld bc,00008h		;55d2   ; 8: para sumarlo
	add ix,bc		;55d5   ; IX, 8 mas: a lo que sigue
	pop bc			;55d7   ; BC otra vez, como en 0x559F
	djnz monta_fondo_1		;55d8   ; repite desde 0x559F, 4 vueltas: marcas
	ret			;55da   ; fin de monta_fondo
borra_trozo:		; Deja a cero ese trozo
	push bc			;55db   ; guarda BC: el bucle lo gasta
	ld a,020h		;55dc   ; 0x20 menos B
	sub b			;55de   ; 0x20 menos B - B
	ld e,a			;55df
	ld d,000h		;55e0
	ld a,b			;55e2
borra_trozo_1:
	ld b,a			;55e3
borra_trozo_2:
	ld (hl),d			;55e4
	inc hl			;55e5   ; HL al byte siguiente, para la proxima
	djnz borra_trozo_2		;55e6   ; repite desde 0x55E4, B vueltas
	add hl,de			;55e8   ; HL + DE
	dec c			;55e9
	jr nz,borra_trozo_1		;55ea   ; no: atras, a 0x55E3
	pop bc			;55ec   ; BC otra vez, como en 0x55DB
	ret			;55ed   ; fin de borra_trozo
que_pantallas:		; Que cuatro pantallas del nivel caen en el trozo
	ld hl,(08a90h)		;55ee   ; Y de la ventana, en losetas
	ld de,(08a94h)		;55f1   ; fila del trozo que se monta
	add hl,de			;55f5   ; Y de la ventana, en losetas + fila del trozo que se monta
	ld a,l			;55f6   ; Y de la ventana, en losetas, byte bajo, a A
	and 01fh		;55f7   ; Y de la ventana, en losetas, byte bajo: solo los bits de 0x1F
	ld e,a			;55f9   ; Y de la ventana, en losetas, byte bajo, a E
	ld (08ab2h),a		;55fa   ; guarda primera fila de la pantalla de arriba a la izquierda
	ld (08abah),a		;55fd   ; guarda primera fila de la pantalla de arriba a la derecha
	add a,c			;5600   ; Y de la ventana, en losetas, byte bajo + C
	ld (08ab4h),a		;5601   ; guarda hasta que fila de la pantalla de arriba a la izquierda
	ld (08abch),a		;5604   ; guarda hasta que fila de la pantalla de arriba a la derecha
	ld a,020h		;5607   ; 0x20 menos Y de la ventana, en losetas, byte bajo
	sub e			;5609   ; 0x20 menos Y de la ventana - Y de la ventana, en losetas, byte bajo
	ld (08ac6h),a		;560a   ; guarda fila del mapa donde cae la pantalla de abajo a la izquierda
	ld (08aceh),a		;560d   ; guarda fila del mapa donde cae la pantalla de abajo a la derecha
	call entre_32		;5610   ; A, HL entre 32
	ld a,(03f12h)		;5613   ; pantallas a lo ancho
	ex de,hl			;5616   ; HL pasa a DE: pantallas a lo ancho
	call multiplica		;5617   ; HL = A x DE
	push hl			;561a   ; guarda HL, que saldra en DE
	ld hl,(08a8eh)		;561b   ; X de la ventana, en losetas
	ld de,(08a92h)		;561e   ; columna del trozo que se monta
	add hl,de			;5622   ; X de la ventana, en losetas + columna del trozo que se monta
	ld a,l			;5623   ; X de la ventana, en losetas, byte bajo, a A
	and 01fh		;5624   ; X de la ventana, en losetas, byte bajo: solo los bits de 0x1F
	ld e,a			;5626   ; X de la ventana, en losetas, byte bajo, a E
	ld (08ab1h),a		;5627   ; guarda primera columna de la pantalla de arriba a la izquierda
	ld (08ac1h),a		;562a   ; guarda primera columna de la pantalla de abajo a la izquierda
	add a,b			;562d   ; X de la ventana, en losetas, byte bajo + B
	ld (08ab3h),a		;562e   ; guarda hasta que columna de la pantalla de arriba a la izquierda
	ld (08ac3h),a		;5631   ; guarda hasta que columna de la pantalla de abajo a la izquierda
	ld a,020h		;5634   ; 0x20 menos X de la ventana, en losetas, byte bajo
	sub e			;5636   ; 0x20 menos X de la ventana - X de la ventana, en losetas, byte bajo
	ld (08abdh),a		;5637   ; guarda columna del mapa donde cae la pantalla de arriba a la derecha
	ld (08acdh),a		;563a   ; guarda columna del mapa donde cae la pantalla de abajo a la derecha
	call entre_32		;563d   ; A, HL entre 32
	pop de			;5640   ; DE, con lo que habia en HL
	add hl,de			;5641   ; HL + DE
	add hl,hl			;5642   ; x 2: A, HL entre 32
	ld de,(03f16h)		;5643   ; la tabla de pantallas
	add hl,de			;5647   ; HL + la tabla de pantallas
	ld (08aafh),hl		;5648   ; guarda donde esta la pantalla de arriba a la izquierda
	call pantallas_de_al_lado		;564b   ; las de la derecha
	ld a,(08ab4h)		;564e   ; hasta que fila de la pantalla de arriba a la izquierda
	sub 021h		;5651   ; hasta que fila de la pantalla de arriba a la - 0x21
	jr c,que_pantallas_1		;5653   ; si: adelante, a 0x5670: donde esta la pantalla de abajo a la derecha
	inc a			;5655   ; hasta que fila de la pantalla de arriba a la + 1
	ld (08ac4h),a		;5656   ; guarda hasta que fila de la pantalla de abajo a la izquierda
	ld (08acch),a		;5659   ; guarda hasta que fila de la pantalla de abajo a la derecha
	xor a			;565c   ; A a cero, para primera fila de la pantalla de abajo
	ld (08ac2h),a		;565d   ; guarda primera fila de la pantalla de abajo a la izquierda
	ld (08acah),a		;5660   ; guarda primera fila de la pantalla de abajo a la derecha
	ld de,(08aafh)		;5663   ; donde esta la pantalla de arriba a la izquierda
	ld hl,(03f12h)		;5667   ; pantallas a lo ancho
	add hl,hl			;566a   ; x 2: pantallas a lo ancho
	add hl,de			;566b   ; pantallas a lo ancho + donde esta la pantalla de arriba a la
	ld (08abfh),hl		;566c   ; guarda donde esta la pantalla de abajo a la izquierda
	ret			;566f   ; fin de que_pantallas
que_pantallas_1:
	xor a			;5670   ; A a cero, para donde esta la pantalla de abajo a la derecha
	ld (08ac8h),a		;5671   ; guarda donde esta la pantalla de abajo a la derecha, byte alto
	ld (08ac0h),a		;5674   ; guarda donde esta la pantalla de abajo a la izquierda, byte alto
	ret			;5677   ; fin de que_pantallas
pantallas_de_al_lado:		; Las de la derecha
	ld a,(08ab3h)		;5678   ; hasta que columna de la pantalla de arriba a la izquierda
	sub 021h		;567b   ; hasta que columna de la pantalla de arriba a la - 0x21
	jr c,pantallas_de_al_lado_1		;567d   ; si: adelante, a 0x56A0: donde esta la pantalla de arriba
	inc a			;567f   ; hasta que columna de la pantalla de arriba a la + 1
	ld (08abbh),a		;5680   ; guarda hasta que columna de la pantalla de arriba a la derecha
	ld (08acbh),a		;5683   ; guarda hasta que columna de la pantalla de abajo a la derecha
	xor a			;5686   ; A a cero, para primera columna de la pantalla de arriba
	ld (08ab9h),a		;5687   ; guarda primera columna de la pantalla de arriba a la derecha
	ld (08ac9h),a		;568a   ; guarda primera columna de la pantalla de abajo a la derecha
	ld de,(08aafh)		;568d   ; donde esta la pantalla de arriba a la izquierda
	inc de			;5691   ; DE al byte siguiente de donde esta la pantalla de arriba
	inc de			;5692   ; DE al byte siguiente de donde esta la pantalla de arriba
	ld (08ab7h),de		;5693   ; guarda donde esta la pantalla de arriba a la derecha
	ld hl,(03f12h)		;5697   ; pantallas a lo ancho
	add hl,hl			;569a   ; x 2: pantallas a lo ancho
	add hl,de			;569b   ; pantallas a lo ancho + donde esta la pantalla de arriba a la
	ld (08ac7h),hl		;569c   ; guarda donde esta la pantalla de abajo a la derecha
	ret			;569f   ; fin de pantallas_de_al_lado
pantallas_de_al_lado_1:
	xor a			;56a0   ; A a cero, para donde esta la pantalla de arriba a la derecha
	ld (08ab8h),a		;56a1   ; guarda donde esta la pantalla de arriba a la derecha, byte alto
	ld (08ac8h),a		;56a4   ; guarda donde esta la pantalla de abajo a la derecha, byte alto
	ret			;56a7   ; fin de pantallas_de_al_lado
pon_piezas:		; Las piezas de una pantalla, una a una
	push hl			;56a8   ; HL pasa a IX
	pop ix		;56a9   ; y ya esta en IX
pon_piezas_1:
	ex af,af'			;56ab   ; guarda A en el otro juego: que pieza
	push bc			;56ac   ; guarda BC mientras llama a corta_a_lo_ancho y corta_a_lo_alto
	push de			;56ad   ; guarda DE mientras llama a corta_a_lo_ancho y corta_a_lo_alto
	ld l,(ix+002h)		;56ae   ; que pieza
	ld h,(ix+003h)		;56b1   ; que pieza, byte alto
	ld a,(hl)			;56b4   ; lee el byte que toca: ancho de la pieza o la figura
	ld (08a99h),a		;56b5   ; guarda ancho de la pieza o la figura
	inc hl			;56b8   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;56b9   ; lee el byte que toca: alto de la pieza o la figura
	ld (08a98h),a		;56ba   ; guarda alto de la pieza o la figura
	inc hl			;56bd   ; HL al byte siguiente, para la proxima
	push hl			;56be   ; guarda HL mientras llama a corta_a_lo_ancho y corta_a_lo_alto
	call corta_a_lo_ancho		;56bf   ; cuanto se ve a lo ancho
	call nc,corta_a_lo_alto		;56c2   ; cuanto se ve a lo alto
	pop hl			;56c5   ; HL otra vez, como en 0x56BE
	call nc,pon_pieza		;56c6   ; copia la pieza al mapa, recortada
	ld de,00004h		;56c9   ; 4: para sumarlo
	add ix,de		;56cc   ; IX, 4 mas: a lo que sigue
	pop de			;56ce   ; DE otra vez, como en 0x56AD
	pop bc			;56cf   ; BC otra vez, como en 0x56AC
	ex af,af'			;56d0   ; recupera el A guardado
	dec a			;56d1
	jr nz,pon_piezas_1		;56d2   ; no: atras, a 0x56AB: que pieza
	ret			;56d4   ; fin de pon_piezas
pon_pieza:		; Copia la pieza al mapa, recortada
	push hl			;56d5   ; guarda HL, que saldra en DE
	ld hl,00000h		;56d6
	ld a,(ix+001h)		;56d9   ; fila de la pieza
	sub b			;56dc   ; fila de la pieza - B
	jp p,pon_pieza_1		;56dd   ; si es positivo, por el otro lado
	neg		;56e0   ; A, con el signo cambiado
	ld e,a			;56e2
	ld d,h			;56e3
	ld a,(08a99h)		;56e4   ; ancho de la pieza o la figura
	call multiplica		;56e7   ; HL = A x DE
pon_pieza_1:
	ld a,(ix+000h)		;56ea   ; columna de la pieza
	sub c			;56ed   ; columna de la pieza - C
	jp p,pon_pieza_2		;56ee   ; si es positivo, por el otro lado
	neg		;56f1   ; A, con el signo cambiado
	ld d,000h		;56f3   ; D a cero: solo cuenta E
	ld e,a			;56f5
	add hl,de			;56f6   ; el producto + DE
pon_pieza_2:
	pop de			;56f7   ; DE, con lo que habia en HL
	add hl,de			;56f8   ; el producto + DE
	push hl			;56f9   ; guarda HL mientras llama a multiplica
	ld hl,00000h		;56fa
	ld a,(08a9bh)		;56fd   ; fila donde empieza lo que se ve
	or a			;5700   ; fila donde empieza lo que se ve: es cero?
	jr z,pon_pieza_3		;5701   ; si: adelante, a 0x570A: columna donde empieza lo que se ve
	ld d,h			;5703
	ld e,a			;5704   ; fila donde empieza lo que se ve, a E
	ld a,020h		;5705   ; por cuanto: 0x20
	call multiplica		;5707   ; HL = A x DE
pon_pieza_3:
	ld de,(08a9ah)		;570a   ; columna donde empieza lo que se ve
	ld d,000h		;570e   ; D a cero: solo cuenta E
	add hl,de			;5710   ; el producto + DE
	ex de,hl			;5711   ; HL pasa a DE, y al reves
	ld iy,(08aa9h)		;5712   ; donde se monta el mapa de losetas
	add iy,de		;5716   ; IY + DE
	pop hl			;5718   ; HL otra vez: columnas que se ven
	ld a,(08a9ch)		;5719   ; columnas que se ven
	ld b,a			;571c   ; columnas que se ven, a B
	ld a,(08a9dh)		;571d   ; filas que se ven
	ld c,a			;5720   ; filas que se ven, a C
	jr pon_pieza_4		;5721   ; adelante, a 0x5723
pon_pieza_4:
	ld a,020h		;5723   ; 0x20 menos columnas que se ven
	sub b			;5725   ; 0x20 menos columnas que se ven - columnas que se ven
	ld e,a			;5726   ; 0x20 menos columnas que se ven - columnas que se, a E
	ld d,000h		;5727
pon_pieza_5:
	push bc			;5729   ; guarda BC: el bucle lo gasta
	push hl			;572a   ; guarda HL: el bucle lo gasta
pon_pieza_6:
	ld a,(hl)			;572b   ; lee el byte que toca
	or a			;572c   ; A es cero?
	jr z,pon_pieza_7		;572d   ; si: adelante, a 0x5732: ancho de la pieza o la figura
	ld (iy+000h),a		;572f   ; guarda marcas
pon_pieza_7:
	inc hl			;5732   ; HL al byte siguiente, para la proxima
	inc iy		;5733   ; IY al byte siguiente
	djnz pon_pieza_6		;5735   ; repite desde 0x572B, B vueltas: marcas
	add iy,de		;5737   ; IY + DE
	ld a,(08a99h)		;5739   ; ancho de la pieza o la figura
	ld c,a			;573c   ; ancho de la pieza o la figura, a C
	pop hl			;573d   ; HL otra vez, como en 0x572A
	add hl,bc			;573e   ; HL + BC
	pop bc			;573f   ; BC otra vez, como en 0x5729
	dec c			;5740
	jr nz,pon_pieza_5		;5741   ; no: atras, a 0x5729
	ret			;5743   ; fin de pon_pieza
corta_a_lo_ancho:		; Cuanto se ve a lo ancho; acarreo si nada
	ld hl,(08a98h)		;5744   ; alto de la pieza o la figura
	ld a,(ix+000h)		;5747   ; columna de la pieza
	sub c			;574a   ; columna de la pieza - C
	jp p,corta_a_lo_ancho_1		;574b   ; si es positivo, por el otro lado
	add a,h			;574e   ; A + alto de la pieza o la figura, byte alto
	scf			;574f   ; acarreo: corta_a_lo_ancho dice que no
	ret m			;5750   ; sale de corta_a_lo_ancho si negativo
	ret z			;5751   ; sale de corta_a_lo_ancho si es cero
	ld l,000h		;5752
	ld h,a			;5754
	jr corta_a_lo_ancho_2		;5755   ; adelante, a 0x575E
corta_a_lo_ancho_1:
	ld l,a			;5757
	ld a,(ix+000h)		;5758   ; columna de la pieza
	cp e			;575b   ; columna de la pieza, contra E
	ccf			;575c   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;575d   ; sale de corta_a_lo_ancho si hay acarreo: columna de la pieza
corta_a_lo_ancho_2:
	ld a,e			;575e
	sub l			;575f
	sub c			;5760
	cp h			;5761
	jr c,corta_a_lo_ancho_3		;5762   ; si: adelante, a 0x5765: columnas que se ven
	ld a,h			;5764
corta_a_lo_ancho_3:
	ld (08a9ch),a		;5765   ; guarda columnas que se ven
	ld a,(08aa1h)		;5768   ; X de la figura, o columna del mapa donde se monta
	add a,l			;576b   ; X de la figura + L
	ld (08a9ah),a		;576c   ; guarda columna donde empieza lo que se ve
	ret			;576f   ; fin de corta_a_lo_ancho
corta_a_lo_alto:		; Cuanto se ve a lo alto; acarreo si nada
	ld hl,(08a98h)		;5770   ; alto de la pieza o la figura
	ld a,(ix+001h)		;5773   ; fila de la pieza
	sub b			;5776   ; fila de la pieza - B
	jp p,corta_a_lo_alto_1		;5777   ; si es positivo, por el otro lado
	add a,l			;577a   ; A + alto de la pieza o la figura, byte bajo
	scf			;577b   ; acarreo: corta_a_lo_alto dice que no
	ret m			;577c   ; sale de corta_a_lo_alto si negativo
	ret z			;577d   ; sale de corta_a_lo_alto si es cero
	ld h,000h		;577e
	ld l,a			;5780
	jr corta_a_lo_alto_2		;5781   ; adelante, a 0x578A
corta_a_lo_alto_1:
	ld h,a			;5783
	ld a,(ix+001h)		;5784   ; fila de la pieza
	cp d			;5787   ; fila de la pieza, contra D
	ccf			;5788   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;5789   ; sale de corta_a_lo_alto si hay acarreo: fila de la pieza
corta_a_lo_alto_2:
	ld a,d			;578a
	sub b			;578b
	sub h			;578c
	cp l			;578d
	jr c,corta_a_lo_alto_3		;578e   ; si: adelante, a 0x5791: filas que se ven
	ld a,l			;5790
corta_a_lo_alto_3:
	ld (08a9dh),a		;5791   ; guarda filas que se ven
	ld a,(08aa3h)		;5794   ; Y de la figura, o fila del mapa donde se monta
	add a,h			;5797   ; Y de la figura + H
	ld (08a9bh),a		;5798   ; guarda fila donde empieza lo que se ve
	ret			;579b   ; fin de corta_a_lo_alto
entre_32:		; A, HL entre 32
	ld a,l			;579c
	srl h		;579d   ; H: entre 2
	rra			;579f   ; A: a la derecha: el bit 0 sale al acarreo
	srl h		;57a0   ; H: entre 2
	rra			;57a2   ; A: a la derecha: el bit 0 sale al acarreo
	srl h		;57a3   ; H: entre 2
	rra			;57a5   ; A: a la derecha: el bit 0 sale al acarreo
	srl h		;57a6   ; H: entre 2
	rra			;57a8   ; A: a la derecha: el bit 0 sale al acarreo
	srl h		;57a9   ; H: entre 2
	rra			;57ab   ; A: a la derecha: el bit 0 sale al acarreo
	ld l,a			;57ac
	ret			;57ad   ; fin de entre_32
mira_losetas:		; Con que ha topado, en los bits altos de +1
	xor a			;57ae   ; A a cero, para los obstaculos de esta pantalla
	bit 1,(ix+001h)		;57af   ; no mira los obstaculos?
	ret nz			;57b3   ; si: sale de mira_losetas
	call mira_obstaculos		;57b4   ; los obstaculos de esta pantalla
	ld a,(ix+001h)		;57b7   ; marcas de lado y suelo
	and 00fh		;57ba   ; marcas de lado y suelo: solo los bits de 0x0F
	or c			;57bc   ; marcas de lado y suelo, junto con C
	ld (ix+001h),a		;57bd   ; guarda marcas de lado y suelo
	ret			;57c0   ; fin de mira_losetas
mira_sin_mover:		; Mira sin corregir la posicion; nadie la llama
	ld a,001h		;57c1   ; 1, para que se busca: obstaculos o cuerdas
mira_obstaculos:		; Los obstaculos de esta pantalla
	ld (08a6ch),a		;57c3   ; guarda que se busca: obstaculos o cuerdas
	call tamano_del_tipo		;57c6   ; ancho y alto del tipo
	ld bc,(03f1eh)		;57c9   ; los suelos de cada pantalla
	call lista_de_la_pantalla		;57cd   ; IY, los obstaculos de la pantalla en que esta
	ld c,000h		;57d0
	ret z			;57d2   ; sale de mira_obstaculos si es cero: IY, los obstaculos de la pantalla en que esta
	jp recorre_obstaculos		;57d3   ; uno a uno
toca_algo_especial:		; Si toca algo con rutina propia, la llama; nadie la llama
	ld a,001h		;57d6
	call mira_objetos		;57d8   ; los objetos de esta pantalla
	ld a,c			;57db
	and 0c0h		;57dc   ; A: solo los bits de 0xC0
	jr z,toca_de_lado		;57de   ; si: lo mismo a los lados
	ld iy,(08a6dh)		;57e0   ; el suelo o la cuerda con que ha topado
	push bc			;57e4   ; guarda BC mientras llama a a_su_rutina
	call a_su_rutina		;57e5   ; salta a la rutina del objeto, con su dato en A
	pop bc			;57e8   ; BC otra vez: la pared con que ha topado
toca_de_lado:		; Lo mismo a los lados
	ld a,c			;57e9
	and 030h		;57ea   ; A: solo los bits de 0x30
	ret z			;57ec   ; sale de toca_de_lado si es cero
	ld iy,(08a6fh)		;57ed   ; la pared con que ha topado
a_su_rutina:		; Salta a la rutina del objeto, con su dato en A; nadie la llama
	ld a,(iy+009h)		;57f1   ; su dato
	ld l,(iy+00ah)		;57f4   ; su rutina
	ld h,(iy+00bh)		;57f7   ; su rutina, byte alto
	jp (hl)			;57fa   ; salta a donde diga HL
hay_algo:		; Que hay donde esta; nadie la llama
	ld a,002h		;57fb
	call mira_objetos		;57fd   ; los objetos de esta pantalla
	ld a,c			;5800
	or a			;5801   ; A es cero?
	ret z			;5802   ; sale de hay_algo si es cero
	ld a,(iy+009h)		;5803   ; su dato
	scf			;5806   ; acarreo: hay_algo dice que no
	ret			;5807   ; sale con acarreo de hay_algo
mira_objetos:		; Los objetos de esta pantalla
	ld (08a6ch),a		;5808   ; guarda que se busca: obstaculos o cuerdas
	call tamano_del_tipo		;580b   ; ancho y alto del tipo
	ld bc,(03f20h)		;580e   ; las cuerdas de cada pantalla
	call lista_de_la_pantalla		;5812   ; IY, los obstaculos de la pantalla en que esta
	ld c,000h		;5815
	ret z			;5817   ; sale de mira_objetos si es cero: IY, los obstaculos de la pantalla en que esta
	jp recorre_obstaculos		;5818   ; uno a uno
recorre_obstaculos:		; Uno a uno: acarreo si lo corta en X y en Y
	push iy		;581b   ; guarda IY mientras llama a se_cortan
	push bc			;581d   ; guarda BC mientras llama a se_cortan
	ld c,(iy+000h)		;581e   ; X de la izquierda
	ld b,(iy+001h)		;5821   ; X de la izquierda, byte alto
	ld iy,00000h		;5824
	add iy,bc		;5828   ; IY + BC
	ld a,(iy+008h)		;582a   ; por que lados no estorba
	and 00ch		;582d   ; por que lados no estorba: solo los bits de 0x0C
	jr nz,obstaculo_siguiente		;582f   ; no: pasa al siguiente, o acaba si ya ha topado por los dos lados
	ld l,(iy+002h)		;5831   ; X de la derecha
	ld h,(iy+003h)		;5834   ; X de la derecha, byte alto
	ld e,(ix+00eh)		;5837   ; X
	ld d,(ix+00fh)		;583a   ; X, byte alto
	ld c,(iy+000h)		;583d   ; X de la izquierda
	ld b,(iy+001h)		;5840   ; X de la izquierda, byte alto
	ld a,(08a6bh)		;5843   ; ancho del que se mira
	call se_cortan		;5846   ; acarreo si no se cortan dos tramos
	jr c,obstaculo_siguiente		;5849   ; si: pasa al siguiente, o acaba si ya ha topado por los dos lados
	ld l,(iy+006h)		;584b   ; Y de abajo
	ld h,(iy+007h)		;584e   ; Y de abajo, byte alto
	ld e,(ix+00ch)		;5851   ; Y
	ld d,(ix+00dh)		;5854   ; Y, byte alto
	ld c,(iy+004h)		;5857   ; Y de arriba
	ld b,(iy+005h)		;585a   ; Y de arriba, byte alto
	ld a,(08a6ah)		;585d   ; alto del que se mira
	call se_cortan		;5860   ; acarreo si no se cortan dos tramos
	jr nc,topa_con_este		;5863   ; no: lo corta
obstaculo_siguiente:		; Pasa al siguiente, o acaba si ya ha topado por los dos lados
	pop bc			;5865   ; BC otra vez, como en 0x581D
	pop iy		;5866   ; IY otra vez, como en 0x581B
	inc iy		;5868   ; IY al byte siguiente
	inc iy		;586a   ; IY al byte siguiente
	ld a,c			;586c
	and 0c0h		;586d   ; A: solo los bits de 0xC0
	jr z,obstaculo_siguiente_1		;586f   ; si: adelante, a 0x5875
	ld a,c			;5871
	and 030h		;5872   ; A: solo los bits de 0x30
	ret nz			;5874   ; sale de obstaculo_siguiente si no es cero
obstaculo_siguiente_1:
	djnz recorre_obstaculos		;5875   ; repite desde 0x581B, B vueltas: X de la izquierda
	ret			;5877   ; fin de obstaculo_siguiente
se_cortan:		; Acarreo si no se cortan dos tramos
	or a			;5878   ; sin acarreo, para restar bien
	sbc hl,de		;5879   ; HL - DE
	ret c			;587b   ; sale de se_cortan si hay acarreo
	add a,e			;587c
	ld e,a			;587d
	jr nc,se_cortan_1		;587e   ; no: adelante, a 0x5881
	inc d			;5880
se_cortan_1:
	ex de,hl			;5881   ; HL pasa a DE, y al reves
	or a			;5882   ; sin acarreo, para restar bien
	sbc hl,bc		;5883   ; HL - BC
	ret			;5885   ; fin de se_cortan
topa_con_este:		; Lo corta: por que lado ha entrado
	pop bc			;5886   ; saca BC, que se guardo antes de llegar aqui
	ld a,(08a6ch)		;5887   ; que se busca: obstaculos o cuerdas
	bit 1,a		;588a   ; bit 1 de que se busca: obstaculos o cuerdas?
	jr nz,hay_uno		;588c   ; si: solo queria saber si hay algo
	call por_arriba_o_abajo		;588e   ; lo coloca encima o debajo
	call nc,por_los_lados		;5891   ; lo coloca a un lado
	push bc			;5894   ; guarda BC: se saca mas adelante, en otra parte
	jr obstaculo_siguiente		;5895   ; pasa al siguiente, o acaba si ya ha topado por los dos lados
por_arriba_o_abajo:		; Lo coloca encima o debajo
	or a			;5897   ; sin acarreo
	bit 7,(ix+009h)		;5898   ; mira el bit 7: velocidad en Y
	jr z,por_arriba_o_abajo_1		;589c   ; si: adelante, a 0x58B5: mira el bit 6: por que lados no estorba
	bit 7,(iy+008h)		;589e   ; mira el bit 7: por que lados no estorba
	ret nz			;58a2   ; sale de por_arriba_o_abajo si no es cero: mira el bit 7: por que lados no estorba
	bit 7,c		;58a3   ; bit 7 de C?
	ret nz			;58a5   ; sale de por_arriba_o_abajo si no es cero
	ld l,(iy+006h)		;58a6   ; Y de abajo
	ld h,(iy+007h)		;58a9   ; Y de abajo, byte alto
	call debajo		;58ac   ; da con la cabeza
	bit 7,c		;58af   ; bit 7 de C?
	scf			;58b1   ; acarreo: por_arriba_o_abajo dice que no
	ret nz			;58b2   ; sale de por_arriba_o_abajo si no es cero: da con la cabeza
	or a			;58b3   ; sin acarreo; Z si A es cero
	ret			;58b4   ; fin de por_arriba_o_abajo
por_arriba_o_abajo_1:
	bit 6,(iy+008h)		;58b5   ; mira el bit 6: por que lados no estorba
	ret nz			;58b9   ; sale de por_arriba_o_abajo si no es cero: mira el bit 6: por que lados no estorba
	bit 6,c		;58ba   ; bit 6 de C?
	ret nz			;58bc   ; sale de por_arriba_o_abajo si no es cero
	ld l,(iy+004h)		;58bd   ; Y de arriba
	ld h,(iy+005h)		;58c0   ; Y de arriba, byte alto
	call encima		;58c3   ; se queda de pie encima
	bit 6,c		;58c6   ; bit 6 de C?
	scf			;58c8   ; acarreo: por_arriba_o_abajo dice que no
	ret nz			;58c9   ; sale de por_arriba_o_abajo si no es cero: se queda de pie encima
	or a			;58ca   ; sin acarreo; Z si A es cero
	ret			;58cb   ; fin de por_arriba_o_abajo
por_los_lados:		; Lo coloca a un lado
	bit 7,(ix+008h)		;58cc   ; mira el bit 7: velocidad en X
	jr nz,por_los_lados_1		;58d0   ; no: adelante, a 0x58E3: mira el bit 4: por que lados no estorba
	bit 5,(iy+008h)		;58d2   ; mira el bit 5: por que lados no estorba
	ret nz			;58d6   ; sale de por_los_lados si no es cero: mira el bit 5: por que lados no estorba
	bit 5,c		;58d7   ; bit 5 de C?
	ret nz			;58d9   ; sale de por_los_lados si no es cero
	ld l,(iy+000h)		;58da   ; X de la izquierda
	ld h,(iy+001h)		;58dd   ; X de la izquierda, byte alto
	jp por_la_izquierda		;58e0   ; se queda pegado a su izquierda
por_los_lados_1:
	bit 4,(iy+008h)		;58e3   ; mira el bit 4: por que lados no estorba
	ret nz			;58e7   ; sale de por_los_lados si no es cero: mira el bit 4: por que lados no estorba
	bit 4,c		;58e8   ; bit 4 de C?
	ret nz			;58ea   ; sale de por_los_lados si no es cero
	ld l,(iy+002h)		;58eb   ; X de la derecha
	ld h,(iy+003h)		;58ee   ; X de la derecha, byte alto
	jp por_la_derecha		;58f1   ; se queda pegado a su derecha
hay_uno:		; Solo queria saber si hay algo
	ld c,0f0h		;58f4
	pop hl			;58f6   ; saca HL, que se guardo antes de llegar aqui
	ret			;58f7   ; fin de hay_uno
encima:		; Se queda de pie encima
	push hl			;58f8   ; guarda HL: hace falta para otra cosa (alto del que se mira)
	ld a,(08a6ah)		;58f9   ; alto del que se mira
	add a,(ix+00ch)		;58fc   ; Y
	ld e,a			;58ff   ; alto del que se mira, a E
	ld a,000h		;5900
	adc a,(ix+00dh)		;5902   ; Y, byte alto
	ld d,a			;5905
	ex de,hl			;5906   ; HL pasa a DE: Y, byte alto
	sbc hl,de		;5907   ; HL - DE
	ld a,h			;5909
	or a			;590a   ; A es cero?
	jr nz,encima_1		;590b   ; no: adelante, a 0x5915
	ld a,l			;590d
	cp (ix+009h)		;590e   ; velocidad en Y
	jr z,encima_2		;5911   ; si: adelante, a 0x5918: el suelo o la cuerda con que ha topado
	jr c,encima_2		;5913   ; si: adelante, a 0x5918: el suelo o la cuerda con que ha topado
encima_1:
	pop hl			;5915   ; HL otra vez, como en 0x58F8
	scf			;5916   ; acarreo: encima dice que no
	ret			;5917   ; sale con acarreo de encima
encima_2:
	pop hl			;5918   ; saca HL, que se guardo antes de llegar aqui
	set 6,c		;5919   ; pone el bit 6 de C
	ld (08a6dh),iy		;591b   ; guarda el suelo o la cuerda con que ha topado
	ld a,(08a6ch)		;591f   ; que se busca: obstaculos o cuerdas
	bit 0,a		;5922   ; bit 0 de que se busca: obstaculos o cuerdas?
	ret nz			;5924   ; sale de encima si no es cero: que se busca: obstaculos o cuerdas
	ld de,(08a6ah)		;5925   ; alto del que se mira
	ld d,000h		;5929
	or a			;592b   ; sin acarreo, para restar bien
	sbc hl,de		;592c   ; HL - DE
	ld (ix+00ch),l		;592e   ; guarda Y
	ld (ix+00dh),h		;5931   ; guarda Y, byte alto
	ret			;5934   ; fin de encima
debajo:		; Da con la cabeza
	push hl			;5935   ; guarda HL: hace falta para otra cosa (Y)
	ld e,(ix+00ch)		;5936   ; Y
	ld d,(ix+00dh)		;5939   ; Y, byte alto
	or a			;593c   ; sin acarreo, para restar bien
	sbc hl,de		;593d   ; HL - DE
	ld a,h			;593f
	or a			;5940   ; A es cero?
	jr nz,debajo_1		;5941   ; no: adelante, a 0x594B
	ld a,l			;5943
	add a,(ix+009h)		;5944   ; velocidad en Y
	jr z,debajo_2		;5947   ; si: adelante, a 0x594E: el suelo o la cuerda con que ha topado
	jr debajo_2		;5949   ; adelante, a 0x594E: el suelo o la cuerda con que ha topado
debajo_1:
	pop hl			;594b   ; HL otra vez, como en 0x5935
	scf			;594c   ; acarreo: debajo dice que no
	ret			;594d   ; sale con acarreo de debajo
debajo_2:
	pop hl			;594e   ; saca HL, que se guardo antes de llegar aqui
	set 7,c		;594f   ; pone el bit 7 de C
	ld (08a6dh),iy		;5951   ; guarda el suelo o la cuerda con que ha topado
	ld a,(08a6ch)		;5955   ; que se busca: obstaculos o cuerdas
	bit 0,a		;5958   ; bit 0 de que se busca: obstaculos o cuerdas?
	ret nz			;595a   ; sale de debajo si no es cero: que se busca: obstaculos o cuerdas
	ld (ix+00ch),l		;595b   ; guarda Y
	ld (ix+00dh),h		;595e   ; guarda Y, byte alto
	ret			;5961   ; fin de debajo
por_la_derecha:		; Se queda pegado a su derecha
	push hl			;5962   ; guarda HL: hace falta para otra cosa (X)
	ld e,(ix+00eh)		;5963   ; X
	ld d,(ix+00fh)		;5966   ; X, byte alto
	or a			;5969   ; sin acarreo, para restar bien
	sbc hl,de		;596a   ; HL - DE
	ld a,h			;596c   ; X de la derecha, byte alto, a A
	or a			;596d   ; X de la derecha, byte alto: es cero?
	jr nz,por_la_derecha_1		;596e   ; no: adelante, a 0x5978
	ld a,l			;5970   ; X de la derecha, a A
	add a,(ix+008h)		;5971   ; velocidad en X
	jr z,por_la_derecha_2		;5974   ; si: adelante, a 0x597B: la pared con que ha topado
	jr por_la_derecha_2		;5976   ; adelante, a 0x597B: la pared con que ha topado
por_la_derecha_1:
	pop hl			;5978   ; HL otra vez, como en 0x5962
	scf			;5979   ; acarreo: por_la_derecha dice que no
	ret			;597a   ; sale con acarreo de por_la_derecha
por_la_derecha_2:
	pop hl			;597b   ; saca HL, que se guardo antes de llegar aqui
	set 4,c		;597c   ; pone el bit 4 de C
	ld (08a6fh),iy		;597e   ; guarda la pared con que ha topado
	ld a,(08a6ch)		;5982   ; que se busca: obstaculos o cuerdas
	bit 0,a		;5985   ; bit 0 de que se busca: obstaculos o cuerdas?
	ret nz			;5987   ; sale de por_la_derecha si no es cero: que se busca: obstaculos o cuerdas
	ld (ix+00eh),l		;5988   ; guarda X
	ld (ix+00fh),h		;598b   ; guarda X, byte alto
	ret			;598e   ; fin de por_la_derecha
por_la_izquierda:		; Se queda pegado a su izquierda
	push hl			;598f   ; guarda HL: hace falta para otra cosa (ancho del que se mira)
	ld a,(08a6bh)		;5990   ; ancho del que se mira
	add a,(ix+00eh)		;5993   ; X
	ld e,a			;5996   ; ancho del que se mira, a E
	ld a,000h		;5997
	adc a,(ix+00fh)		;5999   ; X, byte alto
	ld d,a			;599c
	ex de,hl			;599d   ; HL pasa a DE: X, byte alto
	sbc hl,de		;599e   ; HL - DE
	ld a,h			;59a0
	or a			;59a1   ; A es cero?
	jr nz,por_la_izquierda_1		;59a2   ; no: adelante, a 0x59AC
	ld a,l			;59a4
	cp (ix+008h)		;59a5   ; velocidad en X
	jr z,por_la_izquierda_2		;59a8   ; si: adelante, a 0x59AF: la pared con que ha topado
	jr c,por_la_izquierda_2		;59aa   ; si: adelante, a 0x59AF: la pared con que ha topado
por_la_izquierda_1:
	pop hl			;59ac   ; HL otra vez, como en 0x598F
	scf			;59ad   ; acarreo: por_la_izquierda dice que no
	ret			;59ae   ; sale con acarreo de por_la_izquierda
por_la_izquierda_2:
	pop hl			;59af   ; saca HL, que se guardo antes de llegar aqui
	set 5,c		;59b0   ; pone el bit 5 de C
	ld (08a6fh),iy		;59b2   ; guarda la pared con que ha topado
	ld a,(08a6ch)		;59b6   ; que se busca: obstaculos o cuerdas
	bit 0,a		;59b9   ; bit 0 de que se busca: obstaculos o cuerdas?
	ret nz			;59bb   ; sale de por_la_izquierda si no es cero: que se busca: obstaculos o cuerdas
	ld de,(08a6bh)		;59bc   ; ancho del que se mira
	ld d,000h		;59c0
	or a			;59c2   ; sin acarreo, para restar bien
	sbc hl,de		;59c3   ; HL - DE
	ld (ix+00eh),l		;59c5   ; guarda X
	ld (ix+00fh),h		;59c8   ; guarda X, byte alto
	ret			;59cb   ; fin de por_la_izquierda
lista_de_la_pantalla:		; IY, los obstaculos de la pantalla en que esta; Z si no hay
	ld a,c			;59cc   ; por cuanto para multiplica
	or b			;59cd   ; por cuanto, junto con B
	ret z			;59ce   ; sale de lista_de_la_pantalla si es cero
	ld a,(ix+00dh)		;59cf   ; Y, byte alto
	ld de,(03f12h)		;59d2   ; pantallas a lo ancho
	ld d,000h		;59d6
	call multiplica		;59d8   ; HL = A x DE
	ld e,(ix+00fh)		;59db   ; X, byte alto
	ld d,000h		;59de   ; D a cero: solo cuenta E
	add hl,de			;59e0   ; el producto + DE
	add hl,hl			;59e1   ; x 2: X, byte alto
	add hl,bc			;59e2   ; el producto + BC
	ld a,(hl)			;59e3   ; lee el byte que toca
	inc hl			;59e4   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;59e5   ; H, del producto
	ld l,a			;59e6   ; el producto, a L
	ld a,(hl)			;59e7   ; lee el byte que toca
	ld b,a			;59e8
	inc hl			;59e9   ; HL al byte siguiente, para la proxima
	push hl			;59ea   ; HL pasa a IY
	pop iy		;59eb   ; y ya esta en IY
	or a			;59ed   ; sin acarreo; Z si A es cero
	ret			;59ee   ; fin de lista_de_la_pantalla

; ----------------------------------------------------------------------
; DATOS tipos: Los 41 tipos, ocho bytes: marcas, la rutina de siempre, la
;   tabla de rutinas por estado y la de dibujos
;   0x59ef..0x5b37  (328 bytes)
DATA_tipos:
	defb 0ffh,0ffh,046h,038h,037h,05bh,0cbh,05bh,000h,000h,0aeh,034h,043h,05bh,0ebh,05bh	; 59ef  ..F87[.[...4C[.[
	defb 01eh,000h,08fh,05ch,049h,05bh,0cbh,05bh,01eh,000h,08fh,05ch,04bh,05bh,0f3h,05bh	; 59ff  ...\I[.[...\K[.[
	defb 000h,000h,08fh,05ch,04fh,05bh,0fbh,05bh,000h,000h,08fh,05ch,055h,05bh,003h,05ch	; 5a0f  ...\O[.[...\U[.\
	defb 003h,003h,08fh,05ch,059h,05bh,00bh,05ch,000h,000h,08fh,05ch,061h,05bh,029h,05ch	; 5a1f  ...\Y[.\...\a[)\
	defb 000h,000h,08fh,05ch,063h,05bh,023h,05ch,000h,000h,08fh,05ch,065h,05bh,02bh,05ch	; 5a2f  ...\c[#\...\e[+\
	defb 000h,000h,08fh,05ch,069h,05bh,02fh,05ch,000h,000h,08fh,05ch,073h,05bh,037h,05ch	; 5a3f  ...\i[/\...\s[7\
	defb 000h,000h,08fh,05ch,075h,05bh,0f3h,05bh,000h,000h,08fh,05ch,077h,05bh,03dh,05ch	; 5a4f  ...\u[.[...\w[=\
	defb 000h,000h,08fh,05ch,079h,05bh,03fh,05ch,000h,000h,08fh,05ch,07dh,05bh,0cbh,05bh	; 5a5f  ...\y[?\...\}[.[
	defb 000h,000h,08fh,05ch,057h,05bh,003h,05ch,000h,000h,0aeh,034h,07fh,05bh,043h,05ch	; 5a6f  ...\W[.\...4.[C\
	defb 000h,000h,08fh,05ch,081h,05bh,045h,05ch,000h,000h,08fh,05ch,085h,05bh,045h,05ch	; 5a7f  ...\.[E\...\.[E\
	defb 008h,008h,08fh,05ch,087h,05bh,04bh,05ch,008h,008h,08fh,05ch,08fh,05bh,053h,05ch	; 5a8f  ...\.[K\...\.[S\
	defb 000h,000h,08fh,05ch,095h,05bh,05bh,05ch,008h,008h,08fh,05ch,097h,05bh,05dh,05ch	; 5a9f  ...\.[[\...\.[]\
	defb 008h,008h,08fh,05ch,08dh,05bh,04bh,05ch,005h,005h,0b8h,03ch,0a1h,05bh,065h,05ch	; 5aaf  ...\.[K\...<.[e\
	defb 005h,005h,08fh,05ch,0a7h,05bh,067h,05ch,000h,000h,08fh,05ch,0a9h,05bh,069h,05ch	; 5abf  ...\.[g\...\.[i\
	defb 000h,000h,08fh,05ch,0abh,05bh,06bh,05ch,000h,000h,08fh,05ch,0adh,05bh,06dh,05ch	; 5acf  ...\.[k\...\.[m\
	defb 000h,000h,08fh,05ch,0b1h,05bh,06fh,05ch,000h,000h,08fh,05ch,0b1h,05bh,071h,05ch	; 5adf  ...\.[o\...\.[q\
	defb 000h,000h,08fh,05ch,0b1h,05bh,073h,05ch,0ffh,0ffh,08fh,05ch,0b3h,05bh,00bh,05ch	; 5aef  ...\.[s\...\.[.\
	defb 000h,000h,08fh,05ch,0b9h,05bh,023h,05ch,000h,000h,08fh,05ch,0bbh,05bh,085h,05ch	; 5aff  ...\.[#\...\.[.\
	defb 000h,000h,08fh,05ch,0bdh,05bh,087h,05ch,000h,000h,08fh,05ch,0bfh,05bh,089h,05ch	; 5b0f  ...\.[.\...\.[.\
	defb 000h,000h,08fh,05ch,0c1h,05bh,08bh,05ch,000h,000h,08fh,05ch,0c5h,05bh,06bh,05ch	; 5b1f  ...\.[.\...\.[k\
	defb 000h,000h,08fh,05ch,0c7h,05bh,08dh,05ch	; 5b2f  ...\.[.\

; ----------------------------------------------------------------------
; DATOS estados: Las rutinas de cada estado, tipo por tipo
;   0x5b37..0x5bcb  (148 bytes)
DATA_estados:
	defb 06bh,032h,0b9h,032h,058h,033h,0c9h,032h,0fbh,032h,024h,033h,06ah,034h,098h,034h	; 5b37  k2.2X3.2.2$3j4.4
	defb 0a3h,034h,00fh,035h,052h,034h,03bh,035h,082h,035h,0ach,035h,0c8h,035h,0ebh,035h	; 5b47  .4.5R4;5.5.5.5.5
	defb 050h,039h,052h,034h,019h,036h,040h,036h,050h,036h,07bh,037h,078h,036h,0a5h,036h	; 5b57  P9R4.6@6P6{7x6.6
	defb 0edh,036h,052h,034h,0bdh,037h,0d2h,037h,0dfh,037h,0f6h,037h,094h,036h,092h,038h	; 5b67  .6R4.7.7.7.7.6.8
	defb 0a5h,038h,0f3h,038h,034h,039h,01dh,035h,078h,039h,094h,039h,0e8h,039h,033h,03ah	; 5b77  .8.849.5x9.9.93:
	defb 063h,03ah,064h,03ah,07dh,03ah,064h,03ah,0bah,03ah,0eah,03ah,0f5h,03ah,07eh,03ah	; 5b87  c:d:}:d:.:.:.:~:
	defb 01ch,03bh,04ch,03bh,07bh,03bh,09ah,03bh,0d5h,03bh,0ddh,03bh,002h,03ch,03dh,03ch	; 5b97  .;L;{;.;.;.;.<=<
	defb 06ah,03ch,036h,03dh,075h,03dh,086h,03dh,099h,03dh,0eeh,03dh,0f7h,03dh,017h,03eh	; 5ba7  j<6=u=.=.=.=.=.>
	defb 027h,03eh,0b2h,03dh,059h,03eh,07bh,03eh,0b2h,03eh,0d4h,03eh,0ddh,03eh,0e0h,03eh	; 5bb7  '>.=Y>{>.>.>.>.>
	defb 0e5h,03eh,0f2h,03eh	; 5bc7

; ----------------------------------------------------------------------
; DATOS posturas: El dibujo de cada postura; el bit 15 le da la vuelta
;   0x5bcb..0x5c8f  (196 bytes)
DATA_posturas:
	defb 01bh,001h,055h,002h,097h,003h,055h,002h,01bh,081h,055h,082h,097h,083h,055h,082h	; 5bcb  ..U...U...U...U.
	defb 0e3h,018h,0e5h,019h,0b1h,01ah,0e3h,098h,0e5h,099h,0b1h,09ah,0d1h,004h,0d1h,084h	; 5bdb  ................
	defb 01bh,00ah,0e8h,00bh,01bh,08ah,0e8h,08bh,079h,0abh,02bh,0ach,079h,02bh,02bh,02ch	; 5beb  ........y.+.y++,
	defb 052h,013h,044h,014h,052h,093h,044h,094h,09ah,007h,09ah,087h,0bfh,007h,0bfh,087h	; 5bfb  R.D.R.D.........
	defb 07ch,090h,060h,092h,06eh,091h,060h,092h,0b5h,08dh,01ch,08fh,07ch,010h,060h,012h	; 5c0b  |.`.n.`.....|.`.
	defb 06eh,011h,060h,012h,0b5h,00dh,01ch,00fh,04fh,01bh,038h,01ch,0d6h,01ch,03dh,01bh	; 5c1b  n.`.....O.8...=.
	defb 036h,015h,00ah,016h,0edh,016h,0f7h,016h,011h,017h,04fh,017h,069h,018h,0efh,017h	; 5c2b  6.........O.i...
	defb 0c9h,017h,074h,01dh,0d6h,005h,0b8h,006h,0ddh,02ch,0a6h,02eh,089h,02fh,0b7h,030h	; 5c3b  ..t......,.../.0
	defb 0fah,01dh,074h,01eh,0fah,09dh,074h,09eh,0eeh,01eh,070h,01fh,0eeh,09eh,070h,09fh	; 5c4b  ..t...t...p...p.
	defb 084h,021h,0f2h,01fh,0bah,020h,0f2h,09fh,0bah,0a0h,03ah,022h,0fch,022h,011h,008h	; 5c5b  .!... ....:"."..
	defb 01fh,025h,0b1h,026h,012h,027h,084h,027h,025h,023h,05bh,023h,091h,023h,0d3h,023h	; 5c6b  .%.&.'.'%#[#.#.#
	defb 00dh,024h,043h,024h,079h,024h,0afh,024h,0e1h,024h,0c0h,028h,098h,027h,0c4h,029h	; 5c7b  .$C$y$.$.$.(.'.)
	defb 026h,02ah,0e8h,02ah	; 5c8b

; ======================================================================
; CODIGO 0x5c8f..0x5c90  (1 bytes)
; ======================================================================


nada_3:		; Un ret: no hace nada
	ret			;5c8f   ; nada que hacer aqui

; ----------------------------------------------------------------------
; DATOS zonas: Hasta que X llega cada zona, y de que color van alli
;   0x5c90..0x5c95  (5 bytes)
DATA_zonas:
	defb 000h,04ch,0f0h,000h,000h	; 5c90

; ----------------------------------------------------------------------
; DATOS color_del_tipo: El color de cada tipo; con el bit 1, el de la zona
;   0x5c95..0x5cbe  (41 bytes)
DATA_color_del_tipo:
	defb 021h,020h,002h,021h,061h,041h,0a1h,060h,0f0h,0a0h,061h,061h,071h,0f1h,0a1h,002h	; 5c95  ! .!aA.`..aaq...
	defb 041h,020h,020h,061h,0f1h,090h,070h,020h,0f1h,040h,061h,021h,060h,020h,060h,061h	; 5ca5  A  a..p .@a!` `a
	defb 060h,060h,0f0h,0d0h,020h,0a0h,091h,0f0h,061h	; 5cb5  ``.. ...a

; ----------------------------------------------------------------------
; DATOS teclas: Las ocho teclas: fila y bit de cada una; y dos bytes que nadie
;   lee
;   0x5cbe..0x5cd1  (19 bytes)
DATA_teclas:
	defb 008h,020h,007h,010h,007h,080h,007h,001h,008h,020h,004h,010h,004h,040h,002h,040h	; 5cbe  . ....... ...@.@
	defb 004h,0ffh,0ffh	; 5cce

; ----------------------------------------------------------------------
; DATOS medidas_del_tipo: Alto y ancho para chocar de cada tipo
;   0x5cd1..0x5d1f  (78 bytes)
DATA_medidas_del_tipo:
	defb 02bh,020h,01bh,044h,001h,004h,016h,020h,018h,028h,005h,01ch,028h,018h,000h,000h	; 5cd1  + .D... .(..(...
	defb 000h,000h,018h,018h,018h,014h,000h,000h,016h,020h,000h,000h,000h,000h,000h,000h	; 5ce1  ......... ......
	defb 005h,01ch,023h,034h,000h,000h,010h,018h,00dh,020h,00ch,01ch,009h,050h,019h,020h	; 5cf1  ..#4..... ...P. 
	defb 020h,018h,008h,008h,041h,020h,028h,028h,013h,014h,000h,000h,000h,000h,000h,000h	; 5d01   ...A ((........
	defb 000h,000h,000h,000h,02bh,018h,02ah,01ch,000h,000h,000h,000h,000h,000h	; 5d11  ....+.*.......

; ----------------------------------------------------------------------
; DATOS cosas_del_nivel: Lo que hay en el nivel: tipo, Y y X; 0xFF acaba
;   0x5d1f..0x5e2e  (271 bytes)
DATA_cosas_del_nivel:
	defb 000h,055h,000h,040h,000h,001h,060h,000h,000h,00bh,001h,060h,000h,050h,00bh,006h	; 5d1f  .U.@..`....`.P..
	defb 055h,000h,038h,00bh,006h,055h,000h,0ach,00dh,002h,008h,000h,060h,001h,002h,008h	; 5d2f  U.8..U......`...
	defb 000h,000h,002h,004h,05fh,000h,003h,002h,004h,05fh,000h,0a4h,004h,004h,04bh,000h	; 5d3f  ...._...._....K.
	defb 0f0h,007h,006h,055h,000h,000h,001h,006h,055h,000h,0ceh,003h,006h,055h,000h,060h	; 5d4f  ...U....U....U.`
	defb 009h,006h,055h,000h,0d8h,00ah,009h,036h,000h,070h,009h,009h,040h,000h,0f8h,006h	; 5d5f  ..U....6.p..@...
	defb 009h,036h,000h,0fch,008h,00ah,019h,000h,004h,001h,00ah,019h,000h,020h,003h,00ah	; 5d6f  .6........... ..
	defb 019h,000h,02ah,003h,00ah,019h,000h,07bh,002h,00fh,010h,000h,07ch,003h,00fh,010h	; 5d7f  ..*....{....|...
	defb 000h,03ch,006h,00eh,01dh,000h,0ach,002h,00eh,01dh,000h,0f8h,003h,00eh,016h,000h	; 5d8f  .<..............
	defb 018h,005h,00eh,01dh,000h,06ch,006h,00eh,018h,000h,008h,00ah,00eh,018h,000h,038h	; 5d9f  .....l.........8
	defb 00bh,00eh,00bh,000h,034h,00ch,00eh,00bh,000h,0d4h,00ch,015h,070h,000h,0f4h,00dh	; 5daf  ....4.......p...
	defb 011h,05fh,000h,0c4h,00eh,012h,046h,000h,0d6h,00eh,017h,08ah,000h,048h,007h,01ah	; 5dbf  ._....F......H..
	defb 093h,000h,024h,00fh,019h,0a0h,000h,020h,00fh,01ah,093h,000h,044h,00fh,019h,0a0h	; 5dcf  ..$.... ....D...
	defb 000h,040h,00fh,01ah,093h,000h,064h,00fh,019h,0a0h,000h,060h,00fh,01ah,093h,000h	; 5ddf  .@....d....`....
	defb 084h,00fh,019h,0a0h,000h,080h,00fh,01ah,093h,000h,0a4h,00fh,019h,0a0h,000h,0a0h	; 5def  ................
	defb 00fh,01bh,03eh,000h,0d8h,00fh,023h,03fh,000h,060h,007h,024h,03fh,000h,074h,007h	; 5dff  ..>...#?.`.$?.t.
	defb 023h,047h,000h,0b4h,009h,024h,047h,000h,0c8h,009h,023h,047h,000h,090h,00bh,024h	; 5e0f  #G...$G...#G...$
	defb 047h,000h,0a4h,00bh,023h,047h,000h,038h,00dh,024h,047h,000h,04ch,00dh,0ffh	; 5e1f  G...#G.8.$G.L..

; ----------------------------------------------------------------------
; DATOS cosas_del_titulo: Lo mismo, para el titulo
;   0x5e2e..0x5e84  (86 bytes)
DATA_cosas_del_titulo:
	defb 01eh,07ch,000h,078h,000h,021h,01ch,000h,0e0h,0ffh,01ch,068h,000h,058h,000h,01dh	; 5e2e  .|.x.!.....h.X..
	defb 029h,000h,018h,000h,01dh,029h,000h,030h,000h,01dh,029h,000h,048h,000h,01dh,029h	; 5e3e  )....).0..).H..)
	defb 000h,060h,000h,01dh,029h,000h,078h,000h,01dh,029h,000h,090h,000h,01dh,029h,000h	; 5e4e  .`..).x..)....).
	defb 0a8h,000h,01dh,029h,000h,0c0h,000h,01dh,029h,000h,0d8h,000h,01dh,044h,000h,058h	; 5e5e  ...)....)....D.X
	defb 000h,01dh,044h,000h,070h,000h,01dh,044h,000h,088h,000h,01dh,044h,000h,0a0h,000h	; 5e6e  ..D.p..D....D...
	defb 01fh,07ch,000h,051h,000h,0ffh	; 5e7e

; ----------------------------------------------------------------------
; DATOS andar: Las posturas de andar de Guillermo, el jabali y el cuervo
;   0x5e84..0x5eab  (39 bytes)
DATA_andar:
	defb 000h,000h,003h,004h,007h,000h,003h,004h,007h,008h,008h,000h,000h,001h,000h,0f4h	; 5e84  ................
	defb 000h,008h,00ah,000h,000h,001h,002h,003h,008h,008h,003h,008h,008h,005h,000h,008h	; 5e94  ................
	defb 004h,008h,008h,014h,000h,008h,0ffh	; 5ea4

; ----------------------------------------------------------------------
; DATOS nace: Lo que nace: cuanto se aparta en Y y X, velocidades, tipo y
;   postura
;   0x5eab..0x5efe  (83 bytes)
DATA_nace:
	defb 010h,000h,000h,0f4h,005h,000h,00fh,0ffh,0f1h,000h,010h,002h,0bfh,008h,000h,000h	; 5eab  ................
	defb 00ah,000h,002h,004h,000h,000h,013h,002h,000h,002h,002h,003h,0f4h,00ah,00ah,000h	; 5ebb  ................
	defb 000h,007h,000h,00fh,01eh,000h,000h,007h,000h,0ddh,07fh,000h,0f8h,00dh,000h,0ceh	; 5ecb  ................
	defb 07fh,000h,0f8h,00ch,000h,0f6h,0deh,000h,000h,025h,000h,008h,0f2h,000h,000h,025h	; 5edb  .........%.....%
	defb 000h,008h,0b6h,000h,000h,026h,000h,0eeh,03ch,000h,000h,01fh,000h,0eah,04ah,000h	; 5eeb  .....&..<.....J.
	defb 000h,028h,000h	; 5efb

; ----------------------------------------------------------------------
; DATOS animaciones: Las animaciones de los demas: cuadros por postura,
;   posturas y velocidades
;   0x5efe..0x5f80  (130 bytes)
DATA_animaciones:
	defb 000h,000h,003h,006h,009h,000h,003h,006h,009h,008h,008h,000h,000h,002h,008h,008h	; 5efe  ................
	defb 000h,000h,002h,008h,008h,000h,000h,000h,000h,000h,008h,008h,003h,0fdh,0ffh,003h	; 5f0e  ................
	defb 0fbh,0ffh,0ffh,000h,001h,001h,001h,001h,008h,008h,002h,008h,0feh,0ffh,000h,002h	; 5f1e  ................
	defb 002h,002h,002h,008h,008h,003h,008h,0feh,0ffh,000h,003h,003h,003h,003h,008h,008h	; 5f2e  ................
	defb 003h,00ah,0feh,0ffh,000h,002h,003h,000h,0f8h,000h,000h,000h,000h,0f8h,000h,000h	; 5f3e  ................
	defb 000h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5f4e  ................
	defb 000h,001h,000h,0f8h,000h,002h,003h,000h,00ch,000h,002h,002h,0ffh,0f8h,000h,000h	; 5f5e  ................
	defb 000h,000h,018h,000h,003h,003h,0ffh,0f8h,000h,003h,003h,002h,0f8h,000h,000h,003h	; 5f6e  ................
	defb 000h,008h	; 5f7e

; ----------------------------------------------------------------------
; DATOS letras_del_titulo: De que altura y con que dibujo sale cada letra
;   0x5f80..0x5f9b  (27 bytes)
DATA_letras_del_titulo:
	defb 029h,000h,029h,001h,026h,002h,028h,003h,028h,003h,029h,004h,029h,005h,029h,006h	; 5f80  ).).&.(.(.).).).
	defb 02ah,007h,042h,008h,044h,004h,043h,003h,043h,003h,0c9h	; 5f90  *.B.D.C.C..

; ----------------------------------------------------------------------
; DATOS sitio_de_las_marcas: Donde se clava cada flecha en el jabali y en el
;   dragon
;   0x5f9b..0x5fab  (16 bytes)
DATA_sitio_de_las_marcas:
	defb 005h,005h,00ah,00ah,00fh,00fh,00ah,014h,005h,015h,00ah,01ah,00fh,01fh,00ah,024h	; 5f9b  ...............$

; ----------------------------------------------------------------------
; DATOS teclas_carles: El primer truco: C, A, R, L, E y S
;   0x5fab..0x5fb8  (13 bytes)
DATA_teclas_carles:
	defb 006h,001h,003h,040h,002h,080h,004h,002h,004h,004h,003h,001h,005h	; 5fab  ...@.........

; ----------------------------------------------------------------------
; DATOS teclas_roman: El segundo: R, O, M, A y N
;   0x5fb8..0x5fc3  (11 bytes)
DATA_teclas_roman:
	defb 005h,080h,004h,010h,004h,004h,004h,040h,002h,008h,004h	; 5fb8  .......@...

; ----------------------------------------------------------------------
; DATOS oleadas: Las dos oleadas: cuantos, en que fichas, y por cada uno Y, X,
;   velocidades, tipo y postura
;   0x5fc3..0x5fe7  (36 bytes)
DATA_oleadas:
	defb 0c7h,05fh,0d1h,05fh,003h,00ah,078h,08dh,000h,008h,000h,0ffh,003h,000h,083h,007h	; 5fc3  ._._..x.........
	defb 078h,08dh,000h,038h,000h,0ffh,003h,000h,010h,018h,000h,0ffh,003h,000h,048h,028h	; 5fd3  x..8..........H(
	defb 000h,0ffh,006h,000h	; 5fe3

; ----------------------------------------------------------------------
; DATOS losetas: Las 256 losetas, ocho bytes cada una
;   0x5fe7..0x67e7  (2048 bytes)
DATA_losetas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00ch,03fh,043h,00ch,012h,000h,088h,011h	; 5fe7  .........?C.....
	defb 011h,026h,0fch,0ech,012h,081h,028h,092h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c3h,000h	; 5ff7  .&....(.........
	defb 000h,000h,000h,030h,0c0h,003h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; 6007  ...0............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,003h,007h,00fh,013h,025h	; 6017  ...............%
	defb 000h,000h,0fch,0ffh,0cfh,087h,003h,001h,003h,001h,003h,007h,0ffh,0ffh,0fch,030h	; 6027  ...............0
	defb 05ch,0b8h,0f1h,043h,087h,007h,00fh,00fh,07dh,0f8h,0f0h,0e0h,0c0h,080h,000h,000h	; 6037  \..C....}.......
	defb 0ffh,07fh,01fh,00bh,003h,001h,000h,000h,07fh,03fh,08fh,0c3h,0f0h,0f8h,07ch,01ch	; 6047  .........?....|.
	defb 000h,0e0h,0f8h,0feh,07bh,033h,011h,010h,00eh,00ch,01ch,03ch,066h,0c2h,080h,000h	; 6057  ....{3.....<f...
	defb 000h,0ffh,0ffh,0fch,0e0h,000h,000h,000h,00fh,01fh,01fh,00fh,013h,014h,00dh,012h	; 6067  ................
	defb 030h,0fch,03eh,0ffh,0ffh,07fh,0b2h,0cch,0f0h,0ffh,0fbh,0fch,0ffh,0ffh,03ch,0c3h	; 6077  0.>...........<.
	defb 0ffh,081h,081h,081h,081h,081h,081h,0ffh,0ffh,081h,081h,081h,081h,081h,081h,0ffh	; 6087  ................
	defb 080h,012h,038h,078h,060h,04ch,006h,022h,000h,026h,074h,030h,012h,007h,04eh,008h	; 6097  ..8x`L.".&t0..N.
	defb 000h,006h,03ch,07ch,030h,002h,00ch,000h,030h,078h,03ah,018h,090h,006h,00fh,010h	; 60a7  ..<|0...0x:.....
	defb 060h,0f0h,0bbh,00bh,003h,07dh,0f3h,0c7h,010h,030h,070h,060h,040h,08ch,0d8h,090h	; 60b7  `....}...0p`@...
	defb 003h,01bh,035h,070h,061h,04eh,01bh,011h,080h,086h,0dch,0f8h,0c1h,0cfh,0bah,0e0h	; 60c7  ..5paN..........
	defb 010h,000h,00eh,01fh,038h,030h,021h,003h,0cch,0deh,0e6h,082h,070h,088h,0c0h,000h	; 60d7  ....80!.....p...
	defb 000h,00ch,01eh,03fh,03fh,03fh,01fh,00eh,070h,0fbh,0ffh,07fh,0ffh,0ffh,07eh,01ch	; 60e7  ...???..p.....~.
	defb 01ch,07eh,0ffh,0ffh,07fh,07fh,0fbh,070h,000h,000h,000h,003h,00fh,00fh,00fh,03fh	; 60f7  .~.....p.......?
	defb 000h,000h,000h,000h,000h,000h,003h,00ch,000h,0c0h,0fch,0feh,0deh,0deh,0ech,0c0h	; 6107  ................
	defb 000h,003h,00fh,00ch,030h,0c0h,000h,000h,000h,000h,000h,000h,030h,000h,000h,000h	; 6117  ....0.......0...
	defb 000h,000h,000h,030h,0fch,030h,000h,000h,000h,000h,0c0h,0f0h,03ch,03ch,03fh,0ffh	; 6127  ...0.0......<<?.
	defb 000h,000h,003h,003h,00ch,030h,0c0h,0f0h,030h,0cch,00ch,00fh,003h,003h,000h,000h	; 6137  .....0..0.......
	defb 03ch,0f0h,000h,0c0h,0f0h,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,0c0h,0ffh	; 6147  <...............
	defb 000h,000h,000h,003h,00fh,00fh,000h,03fh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0ffh	; 6157  .......??.......
	defb 000h,001h,002h,005h,00bh,00dh,017h,02bh,02bh,017h,02fh,05fh,02fh,057h,08bh,05fh	; 6167  .......++./_/W._
	defb 0b0h,0cfh,0ffh,0f5h,0e8h,0c0h,0b0h,0e0h,0ffh,0ffh,0feh,0feh,0feh,0fch,0fch,0f8h	; 6177  ................
	defb 057h,08fh,01fh,02fh,013h,045h,00ah,001h,0ffh,081h,081h,081h,081h,081h,081h,0ffh	; 6187  W../.E..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,00fh,0f0h,0e0h,0f0h,0f0h,0f8h,0f8h,0fch,0feh,0feh	; 6197  ................
	defb 0afh,07fh,0bfh,05fh,0ffh,07fh,0ffh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 61a7  ..._............
	defb 000h,000h,000h,00fh,03fh,0ffh,0f0h,0c0h,00fh,03fh,03ch,0fch,0f0h,0c0h,000h,000h	; 61b7  ....?....?<.....
	defb 000h,000h,000h,000h,0f0h,0fch,0ffh,00fh,0c0h,0f0h,0f0h,0fch,03fh,00fh,003h,000h	; 61c7  ............?...
	defb 003h,007h,00fh,01fh,03fh,07fh,07fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03fh	; 61d7  ....?..........?
	defb 008h,0f0h,033h,000h,0fch,003h,00ch,00ch,003h,0cfh,03fh,0c3h,0fch,043h,00fh,03fh	; 61e7  ..3.......?..C.?
	defb 00ch,0f0h,0ffh,030h,003h,07ch,0c3h,0f0h,03fh,0f3h,000h,00ch,0ffh,0f3h,0c0h,000h	; 61f7  ...0.|..?.......
	defb 033h,0c0h,030h,00fh,0f3h,030h,0ffh,00ch,000h,00fh,0f0h,000h,00ch,03ch,0f3h,00fh	; 6207  3.0..0.......<..
	defb 00ch,0ffh,0cch,003h,0c0h,033h,0ffh,0ffh,03fh,03fh,0c3h,0fch,0f3h,00fh,0f3h,0ffh	; 6217  .....3..??......
	defb 000h,0cfh,00fh,003h,0c0h,03fh,0cch,0ffh,01ch,030h,0c7h,00fh,0feh,0f0h,000h,000h	; 6227  .....?...0......
	defb 000h,0c3h,0cch,0f0h,03dh,0cfh,030h,000h,000h,030h,03ch,0ffh,00fh,030h,0f1h,000h	; 6237  ....=.0..0<..0..
	defb 000h,00fh,01fh,02fh,073h,0fdh,0fdh,0feh,000h,000h,0c0h,0e0h,0f0h,0f8h,0fch,0feh	; 6247  .../s...........
	defb 000h,000h,000h,003h,006h,009h,006h,02bh,00ch,03eh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6257  .......+.>......
	defb 03fh,0cfh,0f7h,0fbh,0fdh,0fdh,0feh,0feh,080h,0c0h,090h,030h,0f8h,0fch,0fch,0feh	; 6267  ?..........0....
	defb 06ch,0eeh,0cfh,0bfh,0b3h,0c8h,0bdh,05ch,0d7h,02dh,0d2h,0ebh,0f1h,0f4h,0fbh,0fch	; 6277  l......\.-......
	defb 0ffh,0ffh,0ffh,0f8h,0e7h,09fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03fh,0cfh,0f3h,0f9h	; 6287  ............?...
	defb 0ffh,0ffh,0ffh,0f7h,0efh,0ffh,0ffh,0ffh,07fh,09fh,0efh,0efh,0f2h,0fdh,0f3h,0cfh	; 6297  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0f0h,003h,0afh,07fh,0c7h,0b8h,07fh,0ffh,0ffh,0ffh	; 62a7  ................
	defb 0fdh,0fdh,0fdh,0feh,03fh,0cfh,0ffh,0ffh,04fh,03dh,072h,0adh,075h,0abh,056h,0adh	; 62b7  ....?...O=r.u.V.
	defb 07fh,09fh,0e3h,0fdh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0f0h,0eah,0d1h,0e4h	; 62c7  ................
	defb 0bfh,03fh,057h,0aah,045h,0aah,0c5h,0f2h,0f4h,0eeh,0efh,0f7h,0f6h,0b0h,048h,080h	; 62d7  .?W.E.........H.
	defb 0ffh,06fh,095h,04ah,0a1h,000h,000h,000h,0fch,0eah,040h,020h,041h,008h,000h,000h	; 62e7  .o.J......@ A...
	defb 015h,048h,001h,022h,009h,000h,000h,000h,055h,0a8h,010h,000h,000h,000h,000h,000h	; 62f7  .H."....U.......
	defb 0f3h,0cfh,03fh,000h,0efh,0efh,0efh,000h,003h,00fh,03fh,0fch,0f3h,0cfh,033h,0cch	; 6307  ..?.......?...3.
	defb 000h,000h,000h,000h,000h,00eh,03eh,0feh,000h,07fh,07fh,000h,0efh,0efh,0efh,000h	; 6317  ......>.........
	defb 000h,0ffh,0ffh,000h,0dfh,0dfh,0dfh,000h,000h,00fh,03fh,0ffh,0f0h,0cfh,03fh,0f0h	; 6327  ..........?...?.
	defb 03bh,0f8h,0f8h,060h,080h,000h,000h,000h,0ffh,0fch,0f3h,0cch,03bh,0fch,0f8h,040h	; 6337  ;..`........;..@
	defb 0feh,0feh,0feh,000h,0efh,0efh,0efh,000h,0ffh,0ffh,0ffh,0ffh,0f0h,00fh,0ffh,0ffh	; 6347  ................
	defb 0f7h,0f7h,0f7h,000h,0bfh,0bch,0b3h,0cch,0ffh,0f0h,0cfh,03ch,0ffh,0fch,0fch,0f0h	; 6357  ...........<....
	defb 0aah,0ffh,03fh,0cch,000h,000h,000h,000h,000h,0c0h,0f0h,0fch,03eh,0ceh,0f2h,0cch	; 6367  ..?.........>...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,00fh,0ffh,0ffh,0ffh	; 6377  ................
	defb 000h,000h,000h,000h,0c0h,0f0h,0f8h,0fch,03fh,0cfh,0f3h,000h,0efh,0efh,0efh,000h	; 6387  ........?.......
	defb 03ch,0c3h,0f3h,03ch,0cfh,003h,00ch,000h,0feh,0feh,0feh,000h,03fh,0cfh,0f2h,03eh	; 6397  <..<........?..>
	defb 003h,007h,00fh,01fh,03fh,03fh,03fh,000h,05fh,02fh,05fh,02fh,05fh,02fh,05fh,02fh	; 63a7  ....???._/_/_/_/
	defb 0c0h,0e0h,0f0h,0f8h,0fch,0fch,0fch,000h,07eh,07eh,07eh,07eh,07eh,07eh,07eh,07eh	; 63b7  ........~~~~~~~~
	defb 003h,000h,000h,03fh,0ffh,0ffh,0ffh,0ffh,033h,0cch,03fh,073h,0ffh,08fh,07fh,0cfh	; 63c7  ...?....3.?s....
	defb 0cch,0f0h,033h,0fch,0f3h,0cch,0f3h,0ffh,0efh,000h,00eh,003h,000h,000h,000h,000h	; 63d7  ..3.............
	defb 0ffh,003h,000h,003h,0f0h,0ffh,0ffh,0ffh,0fch,0ffh,0ffh,0ffh,000h,0f0h,0ffh,0ffh	; 63e7  ................
	defb 000h,000h,000h,000h,055h,0ffh,0ffh,000h,0fdh,056h,0a9h,0fdh,0fdh,0cdh,0cdh,0fdh	; 63f7  ....U....V......
	defb 000h,0aah,0ddh,0ffh,0d7h,0cfh,0d7h,000h,000h,0c0h,0f0h,0ffh,03fh,000h,000h,0ffh	; 6407  ............?...
	defb 03fh,03fh,00ch,0fch,0f0h,00fh,00fh,0ffh,0f0h,003h,00fh,03fh,0ffh,0ffh,0ffh,0ffh	; 6417  ??.........?....
	defb 000h,0fch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,00fh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6427  .........?......
	defb 0feh,001h,03eh,0fdh,000h,000h,000h,000h,00fh,00fh,003h,000h,000h,000h,000h,03fh	; 6437  ..>............?
	defb 028h,040h,004h,028h,040h,004h,028h,040h,0ffh,0ffh,0ffh,0ffh,0ffh,00fh,0f0h,0ffh	; 6447  (@.(@.(@........
	defb 0c0h,0f0h,0f0h,0fch,03fh,00fh,003h,000h,0ffh,000h,03fh,0ffh,000h,03ch,018h,000h	; 6457  ....?.....?..<..
	defb 03ch,034h,030h,030h,034h,01ch,000h,03ch,000h,0bfh,0b3h,0bfh,000h,0bfh,07fh,000h	; 6467  <4004..<........
	defb 0fch,0fdh,056h,088h,0fch,0fch,000h,000h,02bh,017h,02fh,000h,052h,0b1h,072h,000h	; 6477  ..V.....+./.R.r.
	defb 03fh,0ffh,0ffh,0ffh,0ffh,000h,000h,0ffh,02fh,01bh,02dh,01fh,02fh,00eh,004h,000h	; 6487  ?......./.-./...
	defb 000h,00eh,032h,06ch,0ceh,06ch,032h,00eh,000h,0ffh,055h,000h,02eh,01fh,02fh,03fh	; 6497  ..2l.l2...U.../?
	defb 000h,0feh,082h,0bah,0bah,0bah,082h,0feh,000h,000h,000h,000h,000h,07ch,082h,0feh	; 64a7  .............|..
	defb 040h,088h,045h,088h,015h,048h,080h,021h,021h,012h,081h,042h,088h,044h,028h,001h	; 64b7  @.E..H.!!..B.D(.
	defb 031h,010h,004h,008h,0c5h,0c3h,0f3h,000h,052h,084h,050h,030h,0cah,003h,0cfh,000h	; 64c7  1.......R.P0....
	defb 000h,000h,000h,000h,002h,003h,001h,000h,060h,0b0h,050h,000h,080h,040h,0c0h,000h	; 64d7  ........`.P..@..
	defb 000h,0eeh,0ffh,0ffh,0fbh,0d5h,0aah,055h,018h,0a0h,040h,080h,000h,000h,000h,000h	; 64e7  .......U..@.....
	defb 03bh,0d5h,0abh,075h,0fbh,0b9h,060h,000h,0fch,0abh,057h,0adh,0dah,0bfh,007h,001h	; 64f7  ;..u..`...W.....
	defb 008h,004h,001h,001h,000h,000h,000h,000h,000h,00dh,03bh,07ch,0ffh,07ch,03ah,00ch	; 6507  ..........;|.|:.
	defb 0ffh,0ffh,0ffh,0ffh,0c0h,000h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,0ffh,0ffh	; 6517  ......?.........
	defb 078h,0bch,05ch,000h,0c7h,04bh,0c5h,000h,000h,0b0h,0dch,0beh,0ffh,0beh,0dch,0b0h	; 6527  x.\..K..........
	defb 003h,000h,002h,000h,00dh,000h,00ah,000h,035h,000h,02bh,000h,0d7h,000h,0afh,000h	; 6537  ........5.+.....
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,06eh,06eh,06eh,06eh,000h,06eh,06eh,06eh	; 6547  ........nnnn.nnn
	defb 070h,070h,0a0h,0b0h,070h,060h,0b0h,0b0h,078h,0bch,05ch,000h,0c7h,04bh,0c5h,000h	; 6557  pp..p`..x.\..K..
	defb 0ffh,0ffh,0ffh,0ffh,00fh,003h,0fch,0ffh,00ch,03ch,030h,0c0h,0c0h,0c0h,000h,000h	; 6567  .........<0.....
	defb 00fh,00fh,003h,003h,03fh,0ffh,0ffh,0ffh,0f0h,0fch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6577  ....?...........
	defb 000h,000h,000h,000h,000h,0c0h,0f0h,0fch,0a1h,073h,0b9h,06ch,0b4h,07eh,0aah,054h	; 6587  .........s.l.~.T
	defb 000h,000h,030h,0fch,0ffh,03fh,03fh,00fh,00ch,030h,030h,0cfh,0c0h,000h,000h,000h	; 6597  ..0..??..00.....
	defb 000h,000h,003h,003h,003h,003h,00fh,00ch,0ffh,081h,081h,081h,081h,081h,081h,0ffh	; 65a7  ................
	defb 0ffh,081h,081h,081h,081h,081h,081h,0ffh,0f0h,0cch,00ch,03fh,03fh,00fh,03fh,03fh	; 65b7  ...........??.??
	defb 03fh,03fh,0ffh,0ffh,0ffh,03fh,003h,000h,033h,003h,0cfh,00fh,03fh,0ffh,0ffh,0cfh	; 65c7  ??...?..3...?...
	defb 03fh,03fh,0ffh,0ffh,0ffh,0ffh,03fh,03fh,00eh,00eh,005h,00dh,00eh,006h,00dh,00dh	; 65d7  ??....??........
	defb 0e5h,0c3h,03ch,07bh,03dh,05fh,02bh,054h,003h,003h,003h,0ffh,033h,033h,03fh,0ffh	; 65e7  ..<{=_+T....33?.
	defb 0ech,0dch,098h,000h,09ch,07eh,0d6h,0eeh,000h,07eh,0fbh,077h,0bfh,057h,0afh,054h	; 65f7  .....~...~.w.W.T
	defb 0fbh,0fbh,001h,040h,01ch,02fh,017h,06fh,079h,0b9h,060h,00ch,046h,0d6h,01ch,0c1h	; 6607  ...@./.oy.`.F...
	defb 0bbh,017h,01ah,002h,000h,000h,000h,000h,081h,03ch,076h,0bbh,07fh,0afh,017h,08ch	; 6617  .........<v.....
	defb 0fah,070h,0e4h,010h,080h,008h,050h,080h,0c3h,003h,0f0h,0fch,0ffh,0ffh,0ffh,0ffh	; 6627  .p....P.........
	defb 0aah,000h,03eh,077h,03fh,057h,02ah,000h,002h,004h,010h,02ah,001h,024h,040h,02ah	; 6637  ..>w?W*....*.$@*
	defb 000h,000h,020h,048h,010h,080h,054h,088h,0cfh,0f3h,0fch,0ffh,03fh,03fh,00fh,003h	; 6647  .. H..T.....??..
	defb 0cfh,03fh,0ffh,0ffh,0fch,0fch,0f3h,0c0h,0f3h,0cfh,03fh,0ffh,0ffh,0fch,0f3h,0f7h	; 6657  .?........?.....
	defb 0cfh,0f3h,0fch,0fch,0ffh,0ffh,03fh,0cfh,000h,0eeh,0ffh,0c3h,081h,03ch,07eh,0e7h	; 6667  ......?......<~.
	defb 0ffh,07eh,03ch,081h,0e7h,0bah,055h,0aah,000h,0cch,033h,0d7h,0cfh,0d7h,000h,000h	; 6677  .~<...U...3.....
	defb 028h,0d7h,0efh,0efh,07fh,000h,000h,000h,066h,0ffh,055h,033h,055h,000h,000h,000h	; 6687  (.......f.U3U...
	defb 014h,0ebh,0f7h,0f7h,0feh,000h,000h,000h,0ffh,0ffh,03fh,003h,000h,0c0h,0ffh,0ffh	; 6697  ..........?.....
	defb 000h,000h,0c0h,0f0h,0ffh,0ffh,0ffh,0ffh,000h,000h,003h,00ch,030h,0fch,0ffh,0ffh	; 66a7  ............0...
	defb 000h,000h,000h,000h,000h,000h,03ch,0cfh,000h,000h,0c0h,0cch,0cch,0cch,0cch,0cch	; 66b7  ......<.........
	defb 0cch,0cch,000h,0ffh,055h,000h,0cch,0cch,0c4h,04ch,0c4h,04ch,0c4h,000h,000h,000h	; 66c7  ....U....L.L....
	defb 000h,0ffh,000h,0ffh,000h,0ffh,0ffh,000h,000h,03fh,000h,00fh,000h,00fh,00fh,000h	; 66d7  .........?......
	defb 03ch,034h,028h,034h,03ch,038h,024h,00ch,000h,0ffh,055h,0aah,000h,000h,022h,055h	; 66e7  <4(4<8$...U..."U
	defb 087h,00bh,007h,00fh,087h,003h,00dh,00fh,000h,0ffh,000h,0afh,09bh,0afh,000h,0ffh	; 66f7  ................
	defb 000h,0ffh,055h,0aah,000h,01ch,02ch,01ch,0ffh,081h,081h,081h,081h,081h,081h,0ffh	; 6707  ..U...,.........
	defb 000h,0ffh,055h,0aah,000h,005h,00bh,00fh,088h,055h,022h,055h,088h,055h,022h,055h	; 6717  ..U......U"U.U"U
	defb 0ffh,081h,081h,081h,081h,081h,081h,0ffh,0ffh,081h,081h,081h,081h,081h,081h,0ffh	; 6727  ................
	defb 000h,07ah,0fdh,077h,0afh,0dfh,0efh,0c6h,000h,01ch,03eh,03fh,00fh,027h,033h,01fh	; 6737  .z.w......>?.'3.
	defb 000h,07ch,0b8h,0f0h,0ech,07ch,0b4h,078h,038h,05ch,02ch,000h,073h,03bh,077h,07bh	; 6747  .|...|.x8\,.s;w{
	defb 0fch,0f0h,0fch,0f3h,0c0h,0f0h,0c0h,030h,03fh,00fh,00fh,033h,00ch,003h,003h,000h	; 6757  .......0?..3....
	defb 00fh,03fh,03ch,0fch,0f0h,0c0h,000h,000h,000h,0fch,000h,0f0h,000h,0f0h,0f0h,000h	; 6767  .?<.............
	defb 05fh,03fh,05fh,000h,0ebh,0e7h,0ebh,000h,065h,0d7h,063h,000h,077h,0d3h,077h,000h	; 6777  _?_.....e.c.w.w.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0cfh,0b7h,048h,030h,030h,030h	; 6787  ............H000
	defb 088h,0aah,0aah,0aah,0aah,0aah,055h,000h,07eh,06eh,076h,03ch,018h,024h,018h,0e7h	; 6797  ......U.~nv<.$..
	defb 000h,0ffh,0dfh,0afh,020h,020h,000h,000h,030h,030h,030h,048h,0b7h,0cfh,0ffh,000h	; 67a7  ....  ..000H....
	defb 048h,068h,058h,048h,068h,058h,048h,068h,000h,000h,010h,010h,0d7h,0efh,0ffh,000h	; 67b7  HhXHhXHh........
	defb 000h,0feh,082h,0bah,0bah,082h,07ch,000h,0ffh,081h,081h,081h,081h,081h,081h,0ffh	; 67c7  ......|.........
	defb 0ffh,0ffh,0ffh,0ffh,0cfh,0f3h,033h,0c0h,0cfh,0cfh,0cfh,003h,0cfh,000h,0c3h,000h	; 67d7  ......3.........

; ----------------------------------------------------------------------
; DATOS colores_losetas: El color de cada loseta
;   0x67e7..0x68e7  (256 bytes)
DATA_colores_losetas:
	defb 000h,021h,021h,0a1h,0a1h,0c1h,0c1h,021h,021h,021h,021h,021h,021h,021h,021h,021h	; 67e7  .!!....!!!!!!!!!
	defb 021h,021h,021h,021h,0f1h,0f1h,021h,0c1h,021h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h	; 67f7  !!!!..!.!.......
	defb 0f1h,0f1h,0f1h,0a1h,071h,0f1h,071h,031h,071h,071h,071h,071h,071h,071h,071h,071h	; 6807  ....q.q1qqqqqqqq
	defb 021h,021h,021h,021h,021h,0f1h,071h,021h,021h,021h,021h,021h,021h,021h,021h,071h	; 6817  !!!!!.q!!!!!!!!q
	defb 07fh,07fh,07fh,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,07fh,07fh,07fh,0a1h,0a1h,0a1h,0a1h	; 6827  ................
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,071h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 6837  ........q.......
	defb 0a1h,0a1h,0a1h,0a1h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h	; 6847  ....qqqqqqqqqqqq
	defb 071h,071h,071h,071h,071h,071h,071h,071h,0a1h,0a1h,0a1h,0a1h,071h,071h,071h,071h	; 6857  qqqqqqqq....qqqq
	defb 071h,071h,021h,071h,0a1h,071h,071h,071h,071h,071h,071h,071h,0a1h,071h,021h,071h	; 6867  qq!q.qqqqqqq.q!q
	defb 071h,071h,071h,021h,071h,071h,021h,071h,021h,021h,081h,081h,081h,081h,031h,031h	; 6877  qqq!qq!q!!....11
	defb 0a1h,071h,071h,071h,071h,0a1h,071h,071h,031h,0a1h,071h,071h,071h,071h,021h,021h	; 6887  .qqqq.qq1.qqqq!!
	defb 071h,071h,071h,071h,071h,071h,071h,071h,071h,0f1h,0f1h,071h,071h,071h,071h,021h	; 6897  qqqqqqqqq..qqqq!
	defb 0a1h,075h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,071h,0a1h,081h,081h,071h,071h,071h	; 68a7  .u.......q...qqq
	defb 071h,0a1h,0a1h,021h,021h,021h,021h,071h,071h,071h,071h,0c1h,0c1h,0c1h,0a1h,0a1h	; 68b7  q..!!!!qqqq.....
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0f1h,0a1h,0a1h,0f1h,0f1h,071h,071h,071h,071h,071h,071h	; 68c7  ..........qqqqqq
	defb 021h,0b1h,021h,021h,071h,0a1h,0a1h,021h,0a1h,0a1h,0a1h,0a1h,021h,0f1h,071h,071h	; 68d7  !.!!q..!....!.qq

; ----------------------------------------------------------------------
; DATOS cifras: Los dibujos de las diez cifras
;   0x68e7..0x6937  (80 bytes)
DATA_cifras:
	defb 000h,01eh,021h,021h,000h,042h,042h,03ch,000h,008h,008h,008h,000h,010h,010h,010h	; 68e7  ..!!.BB<........
	defb 000h,01eh,001h,001h,03eh,040h,040h,03ch,000h,01eh,001h,001h,03ch,002h,002h,07ch	; 68f7  ....>@@<....<..|
	defb 000h,021h,021h,021h,01ch,002h,002h,002h,000h,01eh,020h,020h,01ch,002h,002h,03ch	; 6907  .!!!......  ...<
	defb 000h,01eh,020h,020h,01ch,042h,042h,03ch,000h,01ch,022h,022h,000h,004h,004h,004h	; 6917  ..  .BB<..""....
	defb 000h,01eh,021h,021h,01ch,042h,042h,03ch,000h,01eh,021h,021h,01ch,002h,002h,03ch	; 6927  ..!!.BB<..!!...<

; ----------------------------------------------------------------------
; DATOS pantallas: Donde empieza cada una de las 17 pantallas del nivel
;   0x6937..0x6959  (34 bytes)
DATA_pantallas:
	defb 059h,069h,086h,069h,0c3h,069h,004h,06ah,03dh,06ah,07ah,06ah,0b3h,06ah,0e8h,06ah	; 6937  Yi.i.i.j=jzj.j.j
	defb 015h,06bh,04ah,06bh,07bh,06bh,090h,06bh,0b9h,06bh,0ceh,06bh,0ffh,06bh,02ch,06ch	; 6947  .kJk{k.k.k.k.k,l
	defb 04dh,06ch	; 6957

; ----------------------------------------------------------------------
; DATOS piezas: Las pantallas y las piezas: cuantas, y por cada una columna,
;   fila y la pieza con su ancho, su alto y sus losetas
;   0x6959..0x7765  (3596 bytes)
DATA_piezas:
	defb 00bh,000h,012h,011h,06fh,018h,012h,011h,06fh,000h,011h,01dh,06eh,01fh,011h,01dh	; 6959  ....o...o...n...
	defb 06eh,001h,00ch,09fh,072h,004h,009h,0b3h,072h,008h,000h,017h,06eh,00ch,000h,0d5h	; 6969  n...r...r...n...
	defb 06ch,000h,002h,02dh,071h,00eh,00ch,0c7h,06dh,014h,000h,017h,06eh,00fh,0f8h,012h	; 6979  l..-q...m...n...
	defb 011h,06fh,010h,012h,011h,06fh,0ffh,011h,01dh,06eh,01eh,011h,01dh,06eh,0ech,000h	; 6989  .o...o...n...n..
	defb 0d5h,06ch,005h,002h,086h,06dh,008h,000h,034h,072h,014h,000h,0d5h,06ch,009h,005h	; 6999  .l...m..4r...l..
	defb 01ch,072h,00dh,007h,084h,072h,00bh,00ch,09fh,072h,01eh,00fh,09fh,072h,005h,000h	; 69a9  .r...r...r...r..
	defb 017h,06eh,016h,002h,017h,06eh,012h,009h,0b9h,06dh,010h,0f0h,012h,011h,06fh,008h	; 69b9  .n...n...m....o.
	defb 012h,011h,06fh,0feh,011h,01dh,06eh,01dh,011h,01dh,06eh,0f4h,000h,0d5h,06ch,00dh	; 69c9  ..o...n...n...l.
	defb 002h,086h,06dh,01ch,000h,0d5h,06ch,010h,001h,02dh,071h,014h,008h,0b3h,072h,001h	; 69d9  ..m...l..-q...r.
	defb 00ch,0c1h,072h,0feh,00fh,09fh,072h,011h,00bh,09fh,072h,01fh,00ch,0c7h,06dh,00eh	; 69e9  ..r...r...r...m.
	defb 000h,017h,06eh,01eh,002h,017h,06eh,010h,008h,0b9h,06dh,00eh,000h,012h,011h,06fh	; 69f9  ..n...n...m....o
	defb 018h,012h,011h,06fh,0fdh,011h,01dh,06eh,01ch,011h,01dh,06eh,0fch,000h,0d5h,06ch	; 6a09  ...o...n...n...l
	defb 015h,002h,086h,06dh,018h,000h,034h,072h,019h,005h,01ch,072h,0ffh,00ch,0c7h,06dh	; 6a19  ...m..4r...r...m
	defb 01dh,007h,084h,072h,01bh,00ch,09fh,072h,0feh,002h,017h,06eh,015h,000h,017h,06eh	; 6a29  ...r...r...n...n
	defb 019h,008h,0b9h,06dh,00fh,0f8h,012h,011h,06fh,010h,012h,011h,06fh,0fch,011h,01dh	; 6a39  ...m....o...o...
	defb 06eh,01bh,011h,01dh,06eh,0f8h,000h,034h,072h,004h,000h,0d5h,06ch,01dh,002h,086h	; 6a49  n...n..4r...l...
	defb 06dh,0f9h,005h,01ch,072h,0fdh,007h,084h,072h,0fbh,00ch,09fh,072h,016h,00ch,0c1h	; 6a59  m...r...r...r...
	defb 072h,013h,00fh,09fh,072h,00dh,000h,017h,06eh,01dh,001h,017h,06eh,007h,009h,0b9h	; 6a69  r...r...n...n...
	defb 06dh,00eh,0f0h,012h,011h,06fh,008h,012h,011h,06fh,0fbh,011h,01dh,06eh,01ah,011h	; 6a79  m....o...o...n..
	defb 01dh,06eh,017h,00ch,0c7h,06dh,0fdh,002h,086h,06dh,000h,000h,034h,072h,00ch,000h	; 6a89  .n...m...m..4r..
	defb 0d5h,06ch,001h,005h,01ch,072h,005h,007h,084h,072h,003h,00ch,09fh,072h,0fdh,001h	; 6a99  .l...r...r...r..
	defb 017h,06eh,016h,000h,017h,06eh,00eh,003h,017h,06eh,00dh,000h,012h,011h,06fh,018h	; 6aa9  .n...n...n....o.
	defb 012h,011h,06fh,0fah,011h,01dh,06eh,019h,011h,01dh,06eh,01fh,00ah,0c7h,06dh,0ech	; 6ab9  ..o...n...n...m.
	defb 000h,0d5h,06ch,005h,002h,086h,06dh,008h,001h,02dh,071h,014h,000h,0d5h,06ch,00ch	; 6ac9  ..l...m..-q...l.
	defb 008h,0b3h,072h,009h,00bh,09fh,072h,009h,000h,017h,06eh,005h,009h,0b9h,06dh,00bh	; 6ad9  ..r...r...n...m.
	defb 017h,00ah,0cfh,072h,015h,00bh,069h,073h,0f8h,012h,011h,06fh,010h,012h,011h,06fh	; 6ae9  ...r..is...o...o
	defb 0f9h,011h,01dh,06eh,0ffh,00ah,0c7h,06dh,0f4h,000h,0d5h,06ch,00dh,002h,086h,06dh	; 6af9  ...n...m...l...m
	defb 011h,001h,056h,06ch,010h,001h,017h,06eh,006h,009h,0b9h,06dh,00dh,0f7h,00ah,0cfh	; 6b09  ..Vl...n...m....
	defb 072h,00ah,00bh,069h,073h,0f0h,012h,011h,06fh,008h,010h,0f1h,06dh,011h,005h,08ah	; 6b19  r..is...o...m...
	defb 071h,0f1h,001h,056h,06ch,00ah,001h,086h,06dh,00eh,000h,056h,06ch,01bh,001h,059h	; 6b29  q..Vl...m..Vl..Y
	defb 076h,01eh,001h,082h,076h,00eh,001h,017h,06eh,010h,013h,01dh,06eh,00ch,00fh,0b5h	; 6b39  v...v...n...n...
	defb 06dh,00ch,01fh,000h,055h,070h,01ah,004h,017h,071h,015h,008h,0edh,070h,0eeh,000h	; 6b49  m...Up...q...p..
	defb 056h,06ch,0feh,001h,082h,076h,007h,000h,086h,06dh,005h,001h,0dfh,076h,00ch,001h	; 6b59  Vl...v...m...v..
	defb 082h,076h,015h,005h,0a1h,06dh,013h,001h,03ch,077h,0f0h,013h,01dh,06eh,00fh,013h	; 6b69  .v...m..<w...n..
	defb 01dh,06eh,005h,0ffh,000h,055h,070h,009h,000h,08fh,06fh,017h,000h,08fh,06fh,0efh	; 6b79  .n...Up...o...o.
	defb 013h,01dh,06eh,00eh,013h,01dh,06eh,00ah,019h,003h,0e4h,071h,01fh,000h,06eh,074h	; 6b89  ..n...n....q..nt
	defb 0f7h,000h,08fh,06fh,005h,000h,055h,070h,019h,001h,017h,06eh,015h,005h,0a1h,06dh	; 6b99  ...o..Up...n...m
	defb 00fh,005h,0a1h,06dh,00fh,005h,075h,06fh,0eeh,013h,01dh,06eh,00dh,013h,01dh,06eh	; 6ba9  ...m..uo...n...n
	defb 005h,0ffh,000h,06eh,074h,00bh,000h,018h,075h,014h,000h,0a1h,075h,0edh,013h,01dh	; 6bb9  ...nt...u...u...
	defb 06eh,00ch,013h,01dh,06eh,00ch,0f4h,000h,0a1h,075h,012h,002h,054h,074h,013h,002h	; 6bc9  n...n....u..Tt..
	defb 075h,073h,01ch,002h,0dah,073h,012h,000h,0d3h,06eh,006h,004h,017h,06eh,00ch,003h	; 6bd9  us...s...n...n..
	defb 0e4h,071h,008h,005h,0a1h,06dh,002h,005h,0a1h,06dh,001h,003h,043h,06fh,0ech,013h	; 6be9  .q...m...m..Co..
	defb 01dh,06eh,00bh,013h,01dh,06eh,00bh,006h,002h,075h,073h,0fch,002h,0dah,073h,00fh	; 6bf9  .n...n...us...s.
	defb 002h,061h,074h,0f2h,000h,0d3h,06eh,018h,004h,017h,06eh,010h,003h,043h,06fh,014h	; 6c09  .at...n...n..Co.
	defb 005h,0a1h,06dh,01ah,005h,0a1h,06dh,01ch,004h,08ah,071h,0ebh,013h,01dh,06eh,00ah	; 6c19  ..m...m...q...n.
	defb 013h,01dh,06eh,008h,01eh,000h,03ch,077h,017h,000h,082h,076h,009h,000h,082h,076h	; 6c29  ..n...<w...v...v
	defb 0fch,004h,08ah,071h,006h,000h,059h,076h,0eah,013h,01dh,06eh,010h,000h,0dfh,076h	; 6c39  ...q..Yv...n...v
	defb 002h,013h,01dh,06eh,002h,0feh,000h,03ch,077h,0e2h,013h,01dh,06eh,019h,005h,000h	; 6c49  ...n...<w...n...
	defb 000h,000h,000h,000h,000h,000h,000h,024h,0b6h,0b4h,000h,024h,0b1h,000h,000h,0beh	; 6c59  .......$...$....
	defb 0b3h,0c9h,0d7h,072h,072h,072h,072h,0f4h,000h,000h,000h,000h,000h,000h,000h,024h	; 6c69  ...rrrr........$
	defb 0b1h,0b2h,072h,0b3h,02ch,0b4h,000h,000h,08bh,08dh,058h,094h,0a6h,0a7h,0b0h,094h	; 6c79  ..r.,.....X.....
	defb 094h,000h,024h,026h,029h,02ah,02bh,02ch,02dh,02eh,02fh,036h,03fh,058h,06dh,06fh	; 6c89  ..$&)*+,-./6?Xmo
	defb 0f4h,0f4h,072h,0f4h,0f4h,072h,072h,0f4h,0f4h,0f4h,000h,073h,07ch,080h,081h,085h	; 6c99  ..r..rr....s|...
	defb 086h,087h,0f4h,0f4h,072h,088h,089h,0ffh,0eeh,0efh,0eeh,0efh,072h,072h,072h,0eeh	; 6ca9  ....r.......rrr.
	defb 0efh,072h,072h,0eeh,0efh,0feh,0feh,0eeh,0efh,0feh,0ffh,0feh,0eeh,0efh,0feh,0eeh	; 6cb9  .rr.............
	defb 000h,000h,000h,000h,000h,0efh,0eeh,0efh,0eeh,000h,0efh,0eeh,019h,007h,000h,000h	; 6cc9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0b8h,0bbh,0b4h,0dah	; 6cd9  ................
	defb 000h,000h,000h,024h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ce9  ...$............
	defb 000h,000h,000h,000h,024h,0b7h,0bch,0b3h,0bdh,0b3h,0d8h,0d9h,0bdh,0b3h,0d8h,0b4h	; 6cf9  ....$...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,024h,0b6h,0b4h,000h,024h,0b1h,000h,000h	; 6d09  ........$...$...
	defb 0beh,0b3h,0c9h,0d7h,072h,072h,072h,072h,072h,000h,000h,000h,000h,000h,000h,000h	; 6d19  ....rrrrr.......
	defb 024h,0b1h,0b2h,072h,0b3h,02ch,0b4h,000h,000h,08bh,08dh,058h,094h,0a6h,0a7h,0b0h	; 6d29  $..r.,.....X....
	defb 094h,094h,000h,024h,026h,029h,02ah,02bh,02ch,02dh,02eh,02fh,036h,03fh,058h,06dh	; 6d39  ...$&)*+,-./6?Xm
	defb 06fh,0f4h,0f4h,072h,0f4h,0f4h,072h,072h,0f4h,0f4h,0f4h,000h,073h,07ch,080h,081h	; 6d49  o..r..rr....s|..
	defb 085h,086h,087h,0f4h,0f4h,072h,088h,089h,0ffh,0eeh,0efh,0eeh,0efh,072h,072h,072h	; 6d59  .....r.......rrr
	defb 0eeh,0efh,072h,072h,000h,0efh,0feh,0feh,0eeh,0efh,0feh,0ffh,0feh,0eeh,0efh,0feh	; 6d69  ..rr............
	defb 0eeh,000h,000h,000h,000h,000h,0efh,0eeh,0efh,0eeh,000h,0efh,0eeh,005h,005h,0d8h	; 6d79  ................
	defb 0b4h,000h,000h,000h,094h,0f4h,0d8h,0b4h,000h,0f4h,088h,0c9h,0d7h,0b3h,0ffh,0feh	; 6d89  ................
	defb 0ffh,072h,000h,000h,000h,000h,0efh,000h,006h,003h,026h,029h,02ah,02bh,0b4h,000h	; 6d99  .r........&)*+..
	defb 07ch,080h,081h,085h,086h,087h,0feh,0feh,0eeh,0efh,0feh,0ffh,002h,001h,001h,002h	; 6da9  |...............
	defb 004h,003h,000h,01ah,01bh,000h,01eh,01ch,01dh,01bh,017h,01ch,01fh,019h,008h,005h	; 6db9  ................
	defb 000h,000h,000h,000h,04ch,04dh,000h,000h,000h,000h,04eh,04fh,05ch,050h,051h,000h	; 6dc9  ....LM....NO\PQ.
	defb 04eh,052h,053h,054h,055h,056h,057h,051h,05bh,059h,05ah,05bh,05ch,05dh,05eh,05fh	; 6dd9  NRSTUVWQ[YZ[\]^_
	defb 062h,060h,061h,062h,063h,000h,000h,000h,009h,004h,000h,000h,000h,000h,04ch,04dh	; 6de9  b`abc.........LM
	defb 002h,000h,000h,000h,000h,04eh,04fh,05ch,050h,051h,001h,000h,047h,052h,053h,054h	; 6df9  .....NO\PQ..GRST
	defb 055h,056h,057h,051h,002h,049h,059h,05ah,05bh,05ch,05dh,05eh,05fh,000h,004h,001h	; 6e09  UVWQ.IYZ[\]^_...
	defb 020h,021h,022h,025h,01fh,001h,001h,002h,001h,002h,001h,002h,001h,002h,001h,002h	; 6e19   !"%............
	defb 001h,002h,001h,002h,001h,002h,001h,002h,001h,002h,001h,002h,001h,002h,001h,001h	; 6e29  ................
	defb 002h,001h,002h,001h,002h,005h,001h,006h,005h,003h,004h,004h,006h,006h,004h,000h	; 6e39  ................
	defb 000h,006h,005h,000h,000h,000h,000h,000h,000h,000h,000h,000h,006h,000h,000h,004h	; 6e49  ................
	defb 004h,000h,000h,000h,000h,000h,000h,000h,003h,000h,000h,000h,000h,000h,000h,000h	; 6e59  ................
	defb 004h,000h,008h,005h,000h,000h,006h,005h,000h,004h,000h,006h,004h,000h,000h,000h	; 6e69  ................
	defb 000h,000h,000h,000h,000h,000h,006h,004h,000h,000h,004h,006h,000h,000h,000h,000h	; 6e79  ................
	defb 000h,004h,000h,000h,000h,004h,000h,000h,000h,006h,000h,003h,00ah,006h,000h,000h	; 6e89  ................
	defb 006h,005h,000h,000h,000h,006h,005h,000h,004h,000h,000h,000h,000h,000h,000h,000h	; 6e99  ................
	defb 000h,000h,000h,000h,006h,004h,000h,000h,000h,006h,004h,000h,000h,000h,000h,000h	; 6ea9  ................
	defb 000h,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6eb9  ................
	defb 006h,004h,000h,000h,000h,006h,005h,003h,004h,004h,01eh,002h,09eh,0afh,0fah,000h	; 6ec9  ................
	defb 0fah,000h,0fah,000h,0fah,000h,0fah,000h,0fah,000h,0fah,000h,0fah,000h,0fah,000h	; 6ed9  ................
	defb 0fah,000h,0fah,000h,0fah,000h,0fah,000h,0afh,09fh,09eh,0afh,0f9h,0fbh,0f9h,0fbh	; 6ee9  ................
	defb 0f9h,0fbh,0f9h,0fbh,0f9h,0fbh,0f9h,0fbh,0f9h,0fbh,0f9h,0fbh,0f9h,0fbh,0f9h,0fbh	; 6ef9  ................
	defb 0f9h,0fbh,0f9h,0fbh,0f9h,0fbh,0afh,09fh,018h,002h,040h,041h,042h,043h,044h,045h	; 6f09  ..........@ABCDE
	defb 040h,041h,042h,043h,044h,045h,040h,041h,042h,043h,044h,045h,040h,041h,042h,043h	; 6f19  @ABCDE@ABCDE@ABC
	defb 044h,045h,046h,047h,048h,049h,04ah,04bh,046h,047h,048h,049h,04ah,04bh,046h,047h	; 6f29  DEFGHIJKFGHIJKFG
	defb 048h,049h,04ah,04bh,046h,047h,048h,049h,04ah,04bh,006h,008h,09bh,09bh,09bh,0cch	; 6f39  HIJKFGHIJK......
	defb 000h,000h,09ch,09dh,09ch,09ch,0cch,000h,0f2h,0f2h,0adh,0f2h,000h,000h,0f8h,0f8h	; 6f49  ................
	defb 0f2h,0f2h,000h,000h,000h,0bfh,0f2h,0f2h,000h,000h,0dbh,0dbh,0dbh,0dbh,0dbh,0dbh	; 6f59  ................
	defb 0dch,0dch,0dch,0dch,0dch,0dch,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,004h,006h,09bh,09bh	; 6f69  ................
	defb 0cch,000h,09dh,09ch,09dh,0cch,0ach,0ach,0ach,000h,000h,0bfh,0ach,000h,000h,0bfh	; 6f79  ................
	defb 0ach,000h,000h,0bfh,0ach,000h,00eh,00eh,097h,097h,097h,097h,097h,097h,097h,097h	; 6f89  ................
	defb 097h,097h,097h,097h,097h,097h,095h,095h,095h,095h,095h,095h,095h,095h,095h,095h	; 6f99  ................
	defb 095h,095h,095h,095h,000h,000h,000h,000h,000h,000h,083h,000h,000h,000h,000h,000h	; 6fa9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,083h,000h,000h,000h,000h,000h,000h,000h	; 6fb9  ................
	defb 08fh,08ah,08fh,08ah,08fh,08ah,083h,08ah,08fh,08ah,08fh,08ah,08fh,08ah,090h,000h	; 6fc9  ................
	defb 090h,000h,090h,000h,083h,000h,090h,000h,090h,000h,090h,000h,091h,091h,091h,091h	; 6fd9  ................
	defb 091h,091h,092h,091h,091h,091h,091h,091h,091h,091h,0a8h,0c5h,0c2h,0c5h,0a8h,0a8h	; 6fe9  ................
	defb 0a8h,0a8h,0c5h,0c2h,0c5h,0a8h,0a8h,0a8h,0c5h,0c2h,0c3h,0c4h,0c5h,0a8h,0a8h,0c5h	; 6ff9  ................
	defb 0c2h,0c3h,0c4h,0c5h,0a8h,0a8h,0c0h,0c8h,000h,0c6h,0c7h,0a8h,0a8h,0c0h,0c8h,000h	; 7009  ................
	defb 0c6h,0c7h,0a8h,0a8h,0c7h,08ch,000h,000h,0c7h,0a8h,0a8h,0c7h,08ch,000h,000h,0c7h	; 7019  ................
	defb 0a8h,0a8h,0c7h,08ch,000h,000h,0c7h,0a8h,0a8h,0c7h,08ch,000h,0abh,0c7h,0a8h,0a8h	; 7029  ................
	defb 0c7h,08ch,000h,000h,0c7h,0a8h,0a8h,0c7h,08ch,0aah,0ach,0c7h,0a8h,0a8h,0c7h,08ch	; 7039  ................
	defb 000h,000h,0c7h,0a8h,0a8h,0c7h,08ch,0abh,0ach,0c7h,0a8h,0a8h,00ah,00fh,095h,095h	; 7049  ................
	defb 095h,095h,095h,095h,095h,095h,095h,095h,09eh,0a8h,08ch,000h,000h,000h,000h,000h	; 7059  ................
	defb 0a8h,09fh,09eh,0a8h,08ch,000h,000h,000h,000h,000h,0a8h,09fh,09eh,0a8h,08ah,08fh	; 7069  ................
	defb 08ah,08fh,08ah,08fh,0a8h,09fh,09eh,0a8h,08ch,090h,000h,090h,000h,090h,0a8h,09fh	; 7079  ................
	defb 09eh,0a8h,091h,091h,091h,091h,091h,091h,0a8h,09fh,09eh,0a8h,0a8h,0a8h,0c5h,0c5h	; 7089  ................
	defb 0a8h,0a8h,0a8h,09fh,09eh,0a8h,0a8h,0c5h,0c4h,0c2h,0c5h,0a8h,0a8h,09fh,09eh,0a8h	; 7099  ................
	defb 0c5h,0c2h,0cah,0cah,0c4h,0c5h,0a8h,09fh,09eh,0a8h,0c0h,0c8h,000h,000h,0c6h,0c7h	; 70a9  ................
	defb 0a8h,09fh,09eh,0a8h,0c7h,08ch,000h,000h,000h,0c7h,0a8h,09fh,09eh,0a8h,0c7h,08ch	; 70b9  ................
	defb 000h,000h,000h,0c7h,0a8h,09fh,09eh,0a8h,0c7h,08ch,000h,000h,000h,0c7h,0a8h,09fh	; 70c9  ................
	defb 09eh,0a8h,0c7h,08ch,000h,000h,000h,0c7h,0a8h,09fh,09eh,0a8h,0c7h,08ch,000h,000h	; 70d9  ................
	defb 000h,0c7h,0a8h,09fh,00ah,004h,0dbh,0dbh,0dbh,0dbh,0dbh,000h,0dbh,0dbh,093h,0dbh	; 70e9  ................
	defb 0dch,0dch,0dch,0dch,0dch,0dch,0dch,0dch,0dch,0dch,0dch,0dch,0dch,0dch,0dch,0dch	; 70f9  ................
	defb 0dch,0dch,0dch,0dch,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,005h,004h	; 7109  ................
	defb 000h,0cbh,09ah,09ah,09ah,0cbh,09dh,09ch,09dh,09ch,000h,093h,000h,000h,093h,000h	; 7119  ................
	defb 093h,082h,082h,093h,00dh,007h,000h,000h,019h,000h,017h,016h,000h,016h,000h,017h	; 7129  ................
	defb 000h,000h,000h,000h,018h,016h,019h,018h,017h,016h,017h,018h,016h,017h,000h,000h	; 7139  ................
	defb 019h,016h,017h,018h,019h,018h,017h,017h,017h,016h,019h,017h,000h,017h,017h,03dh	; 7149  ...............=
	defb 03ch,03ah,03bh,016h,018h,016h,000h,017h,016h,016h,0f4h,088h,017h,016h,03dh,03ch	; 7159  <:;...........=<
	defb 03eh,00eh,03ah,03bh,016h,016h,017h,000h,018h,019h,03ah,03bh,030h,038h,032h,03dh	; 7169  >.:;......:;082=
	defb 03ch,03ah,03bh,016h,000h,018h,017h,017h,000h,034h,039h,037h,000h,017h,019h,016h	; 7179  <:;......497....
	defb 000h,00bh,008h,0cbh,09ah,09ah,09ah,09ah,09ah,09ah,09ah,09ah,09ah,09ah,0cbh,09bh	; 7189  ................
	defb 09bh,09bh,09bh,09bh,09bh,09bh,09bh,09bh,09bh,0cbh,09bh,09bh,09bh,09bh,09bh,09bh	; 7199  ................
	defb 09bh,09bh,09bh,09bh,000h,09dh,09ch,09dh,09ch,09dh,09ch,09dh,09ch,09dh,09ch,000h	; 71a9  ................
	defb 093h,000h,000h,093h,0d3h,0d3h,0d3h,093h,000h,000h,000h,093h,082h,082h,093h,0aeh	; 71b9  ................
	defb 000h,0bfh,093h,082h,082h,000h,093h,093h,093h,093h,0aeh,000h,0bfh,093h,093h,093h	; 71c9  ................
	defb 000h,093h,093h,093h,093h,0aeh,000h,0bfh,093h,093h,093h,006h,009h,000h,000h,000h	; 71d9  ................
	defb 000h,000h,000h,000h,000h,0cbh,09ah,09ah,09ah,000h,0cbh,09ch,09dh,09ch,09dh,000h	; 71e9  ................
	defb 000h,0f3h,000h,000h,0f2h,000h,000h,0f3h,082h,082h,0f2h,000h,000h,0f3h,0f2h,0f2h	; 71f9  ................
	defb 0f2h,0dbh,0dbh,0f3h,0f2h,0aeh,000h,0dch,0dch,0f3h,0f2h,0aeh,000h,0ddh,0ddh,0f3h	; 7209  ................
	defb 0f2h,0aeh,000h,00bh,002h,0f4h,019h,03ah,0f0h,030h,038h,032h,08eh,03ch,03ah,03bh	; 7219  .......:.082.<:;
	defb 0eeh,017h,017h,0eeh,034h,039h,037h,0efh,0eeh,000h,016h,00dh,006h,000h,000h,019h	; 7229  ....497.........
	defb 000h,017h,000h,000h,017h,000h,017h,000h,000h,000h,000h,019h,016h,019h,018h,017h	; 7239  ................
	defb 018h,017h,000h,016h,017h,000h,000h,019h,016h,017h,018h,019h,019h,017h,017h,017h	; 7249  ................
	defb 016h,019h,017h,017h,017h,017h,03dh,03ch,03ah,03bh,016h,000h,016h,000h,017h,016h	; 7259  ......=<:;......
	defb 016h,000h,000h,017h,000h,03dh,03ch,03eh,00eh,03ah,03bh,016h,016h,017h,000h,000h	; 7269  .....=<>.:;.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,03bh,016h,005h,005h,000h,034h,039h	; 7279  .........;....49
	defb 037h,000h,000h,030h,038h,032h,000h,000h,031h,039h,037h,000h,000h,038h,039h,039h	; 7289  7..082..197..899
	defb 032h,000h,034h,039h,039h,037h,009h,002h,007h,008h,009h,00ah,00bh,00ch,00dh,010h	; 7299  2.4997..........
	defb 00eh,000h,000h,000h,00fh,000h,000h,00fh,000h,000h,004h,003h,000h,030h,038h,033h	; 72a9  .............083
	defb 000h,031h,039h,032h,030h,038h,039h,037h,004h,003h,000h,011h,013h,012h,000h,031h	; 72b9  .1920897.......1
	defb 039h,032h,030h,038h,039h,037h,013h,008h,000h,000h,000h,066h,069h,067h,068h,067h	; 72c9  920897.....fighg
	defb 068h,067h,068h,067h,068h,067h,071h,074h,000h,000h,000h,000h,066h,065h,064h,06ch	; 72d9  hghghgqt....fedl
	defb 06ch,06ch,06ch,06ch,06ch,06ch,06ch,06ch,06ch,06ch,075h,071h,074h,000h,065h,064h	; 72e9  lllllllllluqt.ed
	defb 06ch,06ch,06ch,06ch,06ch,06ch,06ch,06ch,06ch,06ch,06ch,06ch,06ch,06ch,06ch,075h	; 72f9  lllllllllllllllu
	defb 071h,06ch,06ch,06ch,06eh,06bh,070h,070h,070h,070h,070h,070h,070h,070h,070h,076h	; 7309  qlllnkpppppppppv
	defb 077h,06ch,06ch,06ch,06ch,06eh,06bh,06ah,07dh,044h,045h,040h,041h,042h,043h,044h	; 7319  wllllnkj}DE@ABCD
	defb 045h,040h,07eh,07fh,076h,077h,06ch,06bh,06ah,000h,07dh,049h,04ah,04bh,046h,047h	; 7329  E@~.vwlkj.}IJKFG
	defb 048h,049h,04ah,04bh,046h,047h,07eh,000h,07fh,076h,000h,000h,07dh,042h,043h,044h	; 7339  HIJKFG~..v..}BCD
	defb 045h,040h,041h,042h,043h,044h,045h,040h,041h,042h,07eh,000h,000h,000h,07dh,047h	; 7349  E@ABCDE@AB~...}G
	defb 048h,049h,04ah,04bh,046h,047h,048h,049h,04ah,04bh,046h,047h,048h,049h,07eh,000h	; 7359  HIJKFGHIJKFGHI~.
	defb 002h,005h,078h,07ah,079h,07bh,079h,07bh,079h,07bh,079h,07bh,009h,00bh,084h,084h	; 7369  ..xzy{y{y{y{....
	defb 084h,084h,0f7h,084h,084h,084h,084h,0afh,0afh,0afh,0afh,0a8h,0afh,0afh,0afh,0afh	; 7379  ................
	defb 0a8h,0afh,0afh,0d3h,0d3h,0d3h,0afh,0afh,0a8h,0afh,098h,098h,000h,000h,000h,098h	; 7389  ................
	defb 098h,0afh,0a8h,098h,098h,000h,000h,000h,098h,098h,0afh,0afh,0fch,0fch,082h,082h	; 7399  ................
	defb 082h,0fch,0fch,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0a8h,0afh,0afh,0afh	; 73a9  ................
	defb 0afh,0afh,0afh,0afh,0afh,0afh,0a8h,0afh,0afh,0a8h,0afh,0afh,0afh,0a8h,0afh,0ebh	; 73b9  ................
	defb 0eah,0ech,0ebh,0eah,0ech,0ebh,0eah,0ech,0eah,0ech,0ebh,0eah,0ech,0ebh,0eah,0ech	; 73c9  ................
	defb 0ebh,00ah,00ch,084h,084h,084h,084h,084h,0f7h,084h,084h,084h,084h,0a8h,0afh,0a8h	; 73d9  ................
	defb 0a8h,0a8h,0a8h,0a8h,0a8h,0afh,0a8h,0a8h,0a8h,0a8h,0b5h,0a2h,0a3h,0b5h,0a8h,0a8h	; 73e9  ................
	defb 0a8h,0afh,0a8h,0ech,0a1h,000h,000h,0a4h,0b5h,0a8h,0a8h,0a8h,0a8h,0ebh,000h,000h	; 73f9  ................
	defb 000h,000h,0ech,0a8h,0afh,0a8h,0afh,0ech,099h,099h,099h,099h,0ebh,0afh,0a8h,0a8h	; 7409  ................
	defb 0a8h,0ebh,096h,098h,098h,098h,0ech,0a8h,0a8h,0a8h,0a8h,0ech,098h,098h,098h,098h	; 7419  ................
	defb 0ebh,0a8h,0a8h,0a8h,0afh,0ebh,096h,098h,098h,098h,0ech,0a8h,0afh,0edh,0ebh,0ech	; 7429  ................
	defb 0fch,0fch,0fch,0fch,0ebh,0ech,0edh,0eah,0dfh,0deh,0deh,0deh,0deh,0deh,0deh,0f1h	; 7439  ................
	defb 0ebh,0dfh,0deh,0deh,0deh,0deh,0deh,0deh,0deh,0deh,0f1h,001h,00bh,000h,09eh,09eh	; 7449  ................
	defb 09eh,09eh,09eh,09eh,09eh,09eh,0ebh,0ech,001h,00bh,084h,09fh,09fh,09fh,09fh,09fh	; 7459  ................
	defb 09fh,09fh,09fh,0ebh,0ech,00ch,00eh,0ebh,0ech,0ebh,0eah,0ech,0edh,0e7h,0e7h,0e7h	; 7469  ................
	defb 0e7h,0e7h,0ebh,0ech,0ebh,0f5h,0f8h,0f8h,0f5h,0f8h,0f8h,0f5h,0f8h,0f8h,0f5h,0eah	; 7479  ................
	defb 0ech,0fah,000h,000h,0fah,000h,000h,0fah,000h,000h,0fah,0ech,0edh,0f9h,0fbh,0fbh	; 7489  ................
	defb 0f9h,0fbh,0fbh,0f9h,0fbh,0fbh,0f9h,0f7h,084h,084h,084h,084h,0f7h,084h,084h,084h	; 7499  ................
	defb 084h,0f7h,084h,0ebh,0ech,0eah,0eah,0ech,0edh,0ebh,0eah,0eah,0ech,0ebh,0ech,0ebh	; 74a9  ................
	defb 0eah,0eah,0ech,0ebh,0ebh,0eah,0eah,0ech,0ebh,0eah,0ebh,0ech,0e4h,0e1h,0e1h,0e6h	; 74b9  ................
	defb 0e1h,0e1h,0e6h,0e1h,0e1h,0e6h,0edh,0ebh,0e0h,0e7h,0e7h,0e2h,0e7h,0e7h,0e2h,0e7h	; 74c9  ................
	defb 0e7h,0e2h,0ebh,0ech,0e0h,0e7h,0e7h,0e2h,0e7h,0e7h,0e2h,0e7h,0e7h,0e2h,0edh,0ech	; 74d9  ................
	defb 0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0ebh,0ebh,0eah,0ech,0ebh,0ebh	; 74e9  ................
	defb 0eah,0ebh,0eah,0ech,0ebh,0ech,0edh,0ebh,0ebh,0eah,0ech,0ebh,0eah,0ech,0ebh,0ech	; 74f9  ................
	defb 0ebh,0eah,0ebh,0eah,0ech,0ebh,0ebh,0eah,0ech,0edh,0ebh,0eah,0ech,0ebh,0eah,009h	; 7509  ................
	defb 00fh,0ebh,0eah,0ech,0edh,0ebh,0eah,0eah,0ech,0eah,0f8h,0f5h,0f8h,0f8h,0f5h,0f8h	; 7519  ................
	defb 0f8h,0f5h,0f8h,000h,0fah,000h,000h,0fah,000h,000h,0fah,000h,0fbh,0f9h,0fbh,0fbh	; 7529  ................
	defb 0f9h,0fbh,0fbh,0f9h,0fbh,084h,084h,0f7h,084h,084h,084h,084h,084h,0f7h,0eah,0ech	; 7539  ................
	defb 0ebh,0ebh,0ech,0edh,0edh,0ebh,0ech,0edh,0f6h,0f6h,0f6h,0f6h,0f6h,0f6h,0ebh,0eah	; 7549  ................
	defb 0ech,0e0h,0e7h,0e7h,0e7h,0e7h,0e2h,0ech,0ebh,0eah,0e0h,0e7h,0e7h,0e7h,0e7h,0e2h	; 7559  ................
	defb 0ebh,0ech,0ech,0e0h,0e7h,0e7h,0e7h,0e7h,0e2h,0ech,0ebh,0ebh,0e0h,0e7h,0e7h,0e7h	; 7569  ................
	defb 0e7h,0e2h,0ech,0ebh,0eah,0e0h,0e7h,0e7h,0e7h,0e7h,0e2h,0ebh,0eah,0ech,0e0h,0e7h	; 7579  ................
	defb 0e7h,0e7h,0e7h,0e2h,0ebh,0ebh,0dfh,0deh,0deh,0deh,0deh,0deh,0deh,0f1h,0ech,0deh	; 7589  ................
	defb 0deh,0deh,0deh,0deh,0deh,0deh,0deh,0f1h,00dh,00eh,0ech,0e7h,0e7h,0e7h,0e7h,0e7h	; 7599  ................
	defb 0ebh,0eah,0ech,0edh,0ebh,0eah,0ech,0f8h,0f5h,0f8h,0f8h,0f5h,0f8h,0f8h,0f5h,0f8h	; 75a9  ................
	defb 0f8h,0f5h,0ebh,0ech,000h,0fah,000h,000h,0fah,000h,000h,0fah,000h,000h,0fah,0edh	; 75b9  ................
	defb 0ebh,0fbh,0f9h,0fbh,0fbh,0f9h,0fbh,0fbh,0f9h,0fbh,0fbh,0f9h,0eah,0ech,084h,084h	; 75c9  ................
	defb 084h,084h,0f7h,084h,084h,084h,084h,0f7h,084h,084h,084h,0eah,0eah,0ech,0edh,0ebh	; 75d9  ................
	defb 0eah,0eah,0ech,0ebh,0ech,0eah,0eah,0ech,0eah,0ech,0ebh,0ebh,0eah,0eah,0ech,0ebh	; 75e9  ................
	defb 0eah,0ebh,0ech,0edh,0ebh,0ech,0e4h,0e1h,0e1h,0e6h,0e1h,0e1h,0e6h,0e1h,0e1h,0e6h	; 75f9  ................
	defb 0ech,0ebh,0edh,0e0h,0e7h,0e7h,0e2h,0e7h,0e7h,0e2h,0e7h,0e7h,0e2h,0eah,0ech,0eah	; 7609  ................
	defb 0e0h,0e7h,0e7h,0e2h,0e7h,0e7h,0e2h,0e7h,0e7h,0e2h,0ech,0ebh,0ech,0e3h,0e3h,0e3h	; 7619  ................
	defb 0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0ebh,0eah,0ech,0ebh,0ebh,0eah,0ebh,0eah,0ech	; 7629  ................
	defb 0ebh,0ech,0edh,0ebh,0eah,0ebh,0eah,0ech,0ebh,0eah,0ech,0ebh,0ech,0ebh,0eah,0ebh	; 7639  ................
	defb 0ech,0ech,0eah,0ebh,0ebh,0eah,0ech,0edh,0ebh,0eah,0ech,0ebh,0eah,0ebh,0eah,0ech	; 7649  ................
	defb 003h,00dh,000h,000h,0cbh,000h,0cbh,09bh,0cbh,09bh,09bh,0cbh,09bh,09bh,0cbh,09ch	; 7659  ................
	defb 09dh,000h,0a5h,0d2h,000h,0a5h,0d1h,000h,0a5h,0d2h,000h,0a5h,0d1h,000h,0a5h,0d2h	; 7669  ................
	defb 000h,0a5h,0d1h,000h,0a5h,0d2h,000h,0a5h,0a0h,007h,00dh,09ah,09ah,09ah,09ah,09ah	; 7679  ................
	defb 09ah,09ah,09bh,09bh,09bh,09bh,09bh,09bh,09bh,09bh,09bh,09bh,09bh,09bh,09bh,09bh	; 7689  ................
	defb 09bh,09bh,09bh,09bh,09bh,09bh,09bh,09ch,09dh,09ch,09dh,09ch,09dh,09ch,0a0h,0a0h	; 7699  ................
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0d4h,0d5h,0d6h,0a0h,0a0h,0a0h,0a0h,000h,000h	; 76a9  ................
	defb 000h,0a0h,0a0h,0a0h,0a0h,000h,000h,000h,0a0h,0a0h,0a0h,0a0h,082h,082h,082h,0a0h	; 76b9  ................
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; 76c9  ................
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,007h,00dh,09ah,09ah,09ah,09ah,09ah,09ah,09ah,09bh	; 76d9  ................
	defb 09bh,09bh,09bh,09bh,09bh,09bh,09bh,09bh,09bh,09bh,09bh,09bh,09bh,09bh,09bh,09bh	; 76e9  ................
	defb 09bh,09bh,09bh,09bh,09dh,09ch,09dh,09ch,09dh,09ch,09dh,0a0h,0a0h,0a0h,0a0h,0a0h	; 76f9  ................
	defb 0a0h,0a0h,0a0h,0d3h,0d3h,0d3h,0d3h,0d3h,0a0h,0a0h,0aeh,000h,000h,000h,0bfh,0a0h	; 7709  ................
	defb 0a0h,0aeh,000h,000h,000h,0bfh,0a0h,0a0h,0aeh,000h,000h,000h,0bfh,0a0h,0a0h,0aeh	; 7719  ................
	defb 000h,000h,000h,0bfh,0a0h,0a0h,0aeh,000h,000h,000h,0bfh,0a0h,0a0h,0aeh,000h,000h	; 7729  ................
	defb 000h,0bfh,0a0h,003h,00dh,0cch,000h,000h,09bh,0cch,000h,09bh,09bh,0cch,09bh,09bh	; 7739  ................
	defb 0cch,09dh,09ch,0cch,0d2h,0a9h,000h,0d1h,0a9h,000h,0d2h,0a9h,000h,0d1h,0a9h,000h	; 7749  ................
	defb 0d2h,0a9h,000h,0d1h,0a9h,000h,0d2h,0a9h,000h,0a0h,0a9h,000h	; 7759  ............

; ----------------------------------------------------------------------
; DATOS suelos: Por cada pantalla sus suelos y lo que va delante de los
;   personajes, y los datos de cada uno
;   0x7765..0x8000  (2203 bytes)
DATA_suelos:
	defb 087h,077h,08ch,077h,08fh,077h,092h,077h,095h,077h,098h,077h,09bh,077h,09eh,077h	; 7765  .w.w.w.w.w.w.w.w
	defb 0a7h,077h,0b0h,077h,0b3h,077h,0b6h,077h,0b9h,077h,0bch,077h,0bfh,077h,0c2h,077h	; 7775  .w.w.w.w.w.w.w.w
	defb 0c7h,077h,002h,0c8h,077h,0dah,077h,001h,0c8h,077h,001h,0c8h,077h,001h,0c8h,077h	; 7785  .w..w.w..w..w..w
	defb 001h,0c8h,077h,001h,0c8h,077h,001h,0c8h,077h,004h,0c8h,077h,0e3h,077h,0ech,077h	; 7795  ..w..w..w..w.w.w
	defb 0f5h,077h,004h,0c8h,077h,0e3h,077h,0ech,077h,0f5h,077h,001h,0c8h,077h,001h,0c8h	; 77a5  .w..w.w.w.w..w..
	defb 077h,001h,0c8h,077h,001h,0c8h,077h,001h,0c8h,077h,001h,0c8h,077h,002h,0c8h,077h	; 77b5  w..w..w..w..w..w
	defb 0d1h,077h,000h,000h,000h,0fch,00fh,080h,000h,08ch,000h,0b0h,0f8h,00fh,000h,010h	; 77c5  .w..............
	defb 000h,000h,087h,000h,000h,000h,000h,008h,000h,000h,000h,09dh,000h,000h,0a8h,007h	; 77d5  ................
	defb 04ch,008h,078h,000h,089h,000h,000h,0b8h,007h,038h,008h,070h,000h,07fh,000h,000h	; 77e5  L.x......8.p....
	defb 0c8h,007h,020h,008h,068h,000h,075h,000h,000h,020h,078h,021h,078h,022h,078h,025h	; 77f5  .. .h.u.. x!x"x%
	defb 078h,028h,078h,029h,078h,02ah,078h,02bh,078h,02ch,078h,02dh,078h,02eh,078h,02fh	; 7805  x(x)x*x+x,x-x.x/
	defb 078h,030h,078h,031h,078h,032h,078h,033h,078h,034h,078h,000h,000h,001h,035h,078h	; 7815  x0x1x2x3x4x...5x
	defb 001h,035h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7825  .5x.............
	defb 0ech,002h,004h,003h,066h,000h,086h,000h,010h,000h,000h,000h,063h,078h,066h,078h	; 7835  ....f.......cxfx
	defb 069h,078h,06eh,078h,071h,078h,074h,078h,077h,078h,078h,078h,07bh,078h,07eh,078h	; 7845  ixnxqxtxwxxx{x~x
	defb 07fh,078h,080h,078h,081h,078h,082h,078h,083h,078h,084h,078h,085h,078h,001h,086h	; 7855  .x.x.x.x.x.x.x..
	defb 078h,001h,08fh,078h,002h,08fh,078h,098h,078h,001h,098h,078h,001h,0a1h,078h,001h	; 7865  x..x..x.x..x..x.
	defb 0aah,078h,000h,001h,0b3h,078h,001h,0b3h,078h,000h,000h,000h,000h,000h,000h,000h	; 7875  .x...x..x.......
	defb 000h,06ch,000h,0b0h,000h,061h,000h,086h,000h,000h,0f0h,001h,038h,002h,060h,000h	; 7885  .l...a......8.`.
	defb 088h,000h,000h,0f4h,002h,038h,003h,060h,000h,086h,000h,000h,098h,004h,0e0h,004h	; 7895  .....8.`........
	defb 060h,000h,088h,000h,000h,0b4h,005h,0f8h,005h,05fh,000h,086h,000h,000h,0a4h,007h	; 78a5  `........_......
	defb 060h,008h,04eh,000h,089h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 78b5  `.N.............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 78c5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 78d5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 78e5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 78f5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7905  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7915  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7925  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7935  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7945  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7955  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7965  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7975  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7985  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7995  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 79a5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 79b5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 79c5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 79d5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 79e5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 79f5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a05  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a15  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a25  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a35  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a45  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a55  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a65  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a75  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a85  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a95  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7aa5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ab5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ac5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ad5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ae5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7af5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b05  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b15  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b25  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b35  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b45  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b55  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b65  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b75  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b85  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b95  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ba5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7bb5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7bc5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7bd5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7be5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7bf5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c05  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c15  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c25  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c35  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c45  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c55  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c65  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c75  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c85  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c95  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ca5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7cb5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7cc5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7cd5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ce5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7cf5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d05  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d15  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d25  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d35  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d45  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d55  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d65  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d75  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d85  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d95  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7da5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7db5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7dc5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7dd5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7de5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7df5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e05  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e15  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e25  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e35  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e45  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e55  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e65  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e75  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e85  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e95  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ea5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7eb5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ec5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ed5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ee5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ef5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f05  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f15  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f25  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f35  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f45  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f55  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f65  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f75  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f85  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f95  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fa5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fb5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fc5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fd5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fe5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ff5  ...........

; ======================================================================
; CODIGO 0x8000..0x80cf  (207 bytes)
; ======================================================================


pon_interrupcion:		; Pone los dos ganchos
	di			;8000   ; sin interrupciones mientras: H.TIMI: el gancho de la interrupcion
	ld hl,0fd9fh		;8001   ; H.TIMI: el gancho de la interrupcion
	ld de,08655h		;8004   ; H.TIMI: el gancho de la interrupcion
	ld bc,00005h		;8007   ; 5 bytes
	ldir		;800a   ; copia H.TIMI: el gancho de la interrupcion en: H.TIMI: el gancho de la interrupcion
	ld a,0c3h		;800c   ; 0xC3, para H.TIMI: el gancho de la interrupcion
	ld hl,en_cada_cuadro		;800e   ; la rutina: el gancho
	ld (0fd9fh),a		;8011   ; guarda H.TIMI: el gancho de la interrupcion
	ld (0fda0h),hl		;8014   ; guarda H.TIMI, la direccion
	ld hl,la_interrupcion		;8017   ; la rutina: guarda todo y llama a la rutina 0x0038 de la BIOS
	ld (00038h),a		;801a
	ld (00039h),hl		;801d
	ei			;8020   ; vuelven las interrupciones, y con ellas la musica
	ret			;8021   ; fin de pon_interrupcion
la_interrupcion:		; Guarda todo y llama a la rutina 0x0038 de la BIOS
	di			;8022   ; sin interrupciones: va a usar la pila o el VDP
	push ix		;8023   ; guarda IX mientras llama a llama_bios
	push iy		;8025   ; guarda IY mientras llama a llama_bios
	push hl			;8027   ; guarda HL mientras llama a llama_bios
	push bc			;8028   ; guarda BC mientras llama a llama_bios
	push de			;8029   ; guarda DE mientras llama a llama_bios
	push af			;802a   ; guarda A y banderas mientras llama a llama_bios
	exx			;802b   ; cambia al otro juego de registros
	push hl			;802c   ; guarda HL mientras llama a llama_bios
	push bc			;802d   ; guarda BC mientras llama a llama_bios
	push de			;802e   ; guarda DE mientras llama a llama_bios
	ex af,af'			;802f   ; guarda A en el otro juego: la rutina IX de la BIOS
	push af			;8030   ; guarda A y banderas mientras llama a llama_bios
	ld ix,00038h		;8031
	call llama_bios		;8035   ; la rutina IX de la BIOS
	pop af			;8038   ; A y banderas otra vez, como en 0x8030
	ex af,af'			;8039   ; recupera el A guardado
	pop de			;803a   ; DE otra vez, como en 0x802E
	pop bc			;803b   ; BC otra vez, como en 0x802D
	pop hl			;803c   ; HL otra vez, como en 0x802C
	exx			;803d   ; vuelve a los de antes
	pop af			;803e   ; A y banderas otra vez, como en 0x802A
	pop de			;803f   ; DE otra vez, como en 0x8029
	pop bc			;8040   ; BC otra vez, como en 0x8028
	pop hl			;8041   ; HL otra vez, como en 0x8027
	pop iy		;8042   ; IY otra vez, como en 0x8025
	pop ix		;8044   ; IX otra vez, como en 0x8023
	ret			;8046   ; fin de la_interrupcion
quita_gancho:		; Repone el gancho; nadie la llama
	di			;8047   ; sin interrupciones mientras: H.TIMI: el gancho de la interrupcion
	ld hl,08655h		;8048   ; H.TIMI: el gancho de la interrupcion
	ld de,0fd9fh		;804b   ; H.TIMI: el gancho de la interrupcion
	ld bc,00005h		;804e   ; 5 bytes
	ldir		;8051   ; copia H.TIMI: el gancho de la interrupcion en: H.TIMI: el gancho de la interrupcion
	ret			;8053   ; fin de quita_gancho
en_cada_cuadro:		; El gancho: cuenta el cuadro y toca la musica
	ld a,(08a71h)		;8054   ; cuadros que se han esperado
	inc a			;8057   ; cuadros que se han esperado + 1
	ld (08a71h),a		;8058   ; guarda cuadros que se han esperado
	ld a,(08a72h)		;805b   ; cuadros que han pasado
	inc a			;805e   ; cuadros que han pasado + 1
	ld (08a72h),a		;805f   ; guarda cuadros que han pasado
	call toca		;8062   ; un cuadro de musica
	jp pinta_marcador_1		;8065   ; adelante, a 0x864B: cuenta atras que nadie mira
espera_cuadro:		; Espera al cuadro siguiente
	ei			;8068   ; vuelven las interrupciones, y con ellas la musica
	xor a			;8069   ; A a cero, para cuadros que se han esperado
	ld (08a71h),a		;806a   ; guarda cuadros que se han esperado
espera_cuadro_1:
	ld a,(08a71h)		;806d   ; cuadros que se han esperado
	or a			;8070   ; cuadros que se han esperado: es cero?
	jr z,espera_cuadro_1		;8071   ; si: atras, a 0x806D: cuadros que se han esperado
	ret			;8073   ; fin de espera_cuadro
lee_mando:		; Teclas y mandos, en 0x8A5A
	ld hl,05cbeh		;8074   ; las ocho teclas
	call lee_teclas		;8077   ; C, las teclas de la lista HL
	push bc			;807a   ; guarda BC mientras llama a lee_palancas
	call lee_palancas		;807b   ; las dos palancas y el cursor
	pop bc			;807e   ; BC otra vez: las teclas de ahora
	or c			;807f   ; la palanca, junto con C
	ld (08a5ah),a		;8080   ; guarda las teclas de ahora
	ret			;8083   ; fin de lee_mando
lee_teclas:		; C, las teclas de la lista HL
	ld c,000h		;8084
	ld b,(hl)			;8086
lee_teclas_1:
	inc hl			;8087   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8088   ; bit de la tecla para mira_tecla
	inc hl			;8089   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;808a   ; lee el byte que toca
	rlc c		;808b   ; C: gira a la izquierda
	push bc			;808d   ; guarda BC mientras llama a mira_tecla
	push hl			;808e   ; guarda HL mientras llama a mira_tecla
	call mira_tecla		;808f   ; fila A del teclado, teclas E
	pop hl			;8092   ; HL otra vez, como en 0x808E
	pop bc			;8093   ; BC otra vez, como en 0x808D
	jr z,lee_teclas_2		;8094   ; si: adelante, a 0x8098
	set 0,c		;8096   ; pone el bit 0 de C
lee_teclas_2:
	djnz lee_teclas_1		;8098   ; repite desde 0x8087, B vueltas
	ld a,c			;809a
	ret			;809b   ; fin de lee_teclas
lee_palancas:		; Las dos palancas y el cursor
	ld b,003h		;809c   ; 3 vueltas
	ld c,000h		;809e
lee_palancas_1:
	ld a,b			;80a0   ; 3 vueltas, a A
	dec a			;80a1   ; 3 vueltas - 1
	push bc			;80a2   ; guarda BC mientras llama a llama_bios
	ld ix,000d5h		;80a3   ; GTSTCK: la palanca
	call llama_bios		;80a7   ; la rutina IX de la BIOS
	pop bc			;80aa   ; BC otra vez: los bits de una direccion de la palanca
	or a			;80ab   ; sin acarreo
	call nz,suma_direccion		;80ac   ; los bits de una direccion de la palanca
	ld a,b			;80af
	dec a			;80b0
	push bc			;80b1   ; guarda BC mientras llama a llama_bios
	ld ix,000d8h		;80b2   ; GTTRIG: el disparo
	call llama_bios		;80b6   ; la rutina IX de la BIOS
	pop bc			;80b9   ; BC otra vez, como en 0x80B1
	or a			;80ba   ; A es cero?
	jr z,lee_palancas_2		;80bb   ; si: adelante, a 0x80BF
	set 4,c		;80bd   ; pone el bit 4 de C
lee_palancas_2:
	djnz lee_palancas_1		;80bf   ; repite desde 0x80A0, 3 vueltas: la rutina IX de la BIOS
	ld a,c			;80c1
	ret			;80c2   ; fin de lee_palancas
suma_direccion:		; Los bits de una direccion de la palanca
	ld hl,l80ceh		;80c3
	add a,l			;80c6
	ld l,a			;80c7
	jr nc,suma_direccion_1		;80c8   ; no: adelante, a 0x80CB
	inc h			;80ca
suma_direccion_1:
	ld a,(hl)			;80cb   ; lee el byte que toca
	or c			;80cc
	ld c,a			;80cd
L_80CE:
	ret			;80ce   ; fin de suma_direccion

; ----------------------------------------------------------------------
; DATOS palancas: Los bits de cada direccion de la palanca
;   0x80cf..0x80d7  (8 bytes)
DATA_palancas:
	defb 001h,009h,008h,00ah,002h,006h,004h,005h	; 80cf  ........

; ======================================================================
; CODIGO 0x80d7..0x840a  (819 bytes)
; ======================================================================


lee_pistolas:		; Las dos pistolas: gatillo y luz, en 0x8A5C
	ld a,000h		;80d7   ; que puerto: 0
	call lee_puerto_mando		;80d9   ; el registro 14 del PSG, con el puerto A elegido
	xor a			;80dc   ; A a cero, y sin acarreo
	bit 1,e		;80dd   ; bit 1 de E?
	jr nz,lee_pistolas_1		;80df   ; si: adelante, a 0x80E3
	or 002h		;80e1   ; A, con los bits de 2 puestos
lee_pistolas_1:
	bit 4,e		;80e3   ; bit 4 de E?
	jr nz,lee_pistolas_2		;80e5   ; si: adelante, a 0x80E9: el registro 14 del PSG
	or 010h		;80e7   ; A, con los bits de 0x10 puestos
lee_pistolas_2:
	push af			;80e9   ; guarda A y banderas mientras llama a lee_puerto_mando
	ld a,001h		;80ea   ; que puerto: 1
	call lee_puerto_mando		;80ec   ; el registro 14 del PSG, con el puerto A elegido
	pop af			;80ef   ; A y banderas otra vez, como en 0x80E9
	bit 1,e		;80f0   ; bit 1 de E?
	jr nz,lee_pistolas_3		;80f2   ; si: adelante, a 0x80F6: las pistolas ahora
	or 001h		;80f4   ; A, con los bits de 1 puestos
lee_pistolas_3:
	bit 4,e		;80f6   ; bit 4 de E?
	jr nz,lee_pistolas_4		;80f8   ; si: adelante, a 0x80FC: las pistolas ahora
	or 008h		;80fa   ; A, con los bits de 8 puestos
lee_pistolas_4:
	ld (08a5ch),a		;80fc   ; guarda las pistolas ahora
	ret			;80ff   ; fin de lee_pistolas
lee_puerto_mando:		; El registro 14 del PSG, con el puerto A elegido
	ld b,a			;8100
	ld a,00fh		;8101   ; registro del PSG: 0x0F
	di			;8103   ; sin interrupciones mientras: E, lo que da el registro A del PSG
	call lee_psg		;8104   ; E, lo que da el registro A del PSG
	djnz lee_puerto_mando_1		;8107   ; y otra vez, con el otro lado
	and 0dfh		;8109   ; A: solo los bits de 0xDF
	or 04ch		;810b   ; A, con los bits de 0x4C puestos
	jr pon_registro_15		;810d   ; elige que puerto de mandos se lee
lee_puerto_mando_1:
	and 0afh		;810f   ; A: solo los bits de 0xAF
	or 003h		;8111   ; A, con los bits de 3 puestos
pon_registro_15:		; Elige que puerto de mandos se lee
	out (0a1h),a		;8113   ; su valor
	call repite_lectura		;8115   ; vuelve a leer
	ei			;8118   ; vuelven las interrupciones, y con ellas la musica
	ret			;8119   ; fin de pon_registro_15
repite_lectura:		; Vuelve a leer
	ld a,00eh		;811a
lee_psg:		; E, lo que da el registro A del PSG
	out (0a0h),a		;811c   ; elige el registro del PSG
	in a,(0a2h)		;811e
	ld e,a			;8120
	ret			;8121   ; fin de lee_psg
mira_tecla:		; Fila A del teclado, teclas E
	ld ix,00141h		;8122   ; SNSMAT: una fila del teclado
	call llama_bios		;8126   ; la rutina IX de la BIOS
	xor 0ffh		;8129   ; A, con los bits de 0xFF del reves
	and e			;812b
	ret			;812c   ; fin de mira_tecla
pon_colores_bios:		; Fondo y borde negros
	ld a,000h		;812d   ; 0, para BDRCLR: el color del borde
	ld (0f3ebh),a		;812f   ; guarda BDRCLR: el color del borde
	ld ix,00062h		;8132   ; CHGCLR: cambia los colores
	call llama_bios		;8136   ; la rutina IX de la BIOS
	ret			;8139   ; fin de pon_colores_bios
pon_pantalla:		; SCREEN 2, sprites de 16 y la VRAM a cero
	ld a,(0f3e0h)		;813a   ; RG1SAV: el registro 1 del VDP
	or 002h		;813d   ; RG1SAV: el registro 1 del VDP, con los bits de 2 puestos
	ld (0f3e0h),a		;813f   ; guarda RG1SAV: el registro 1 del VDP
	ld a,002h		;8142
	ld ix,0005fh		;8144   ; CHGMOD: cambia de pantalla
	call llama_bios		;8148   ; la rutina IX de la BIOS
	ld hl,00000h		;814b   ; lo que recibe la BIOS: 0
	ld bc,01800h		;814e   ; cuantos bytes: 0x1800
	ld a,000h		;8151
	ld ix,00056h		;8153   ; FILVRM: llena un trozo de VRAM
	call llama_bios		;8157   ; la rutina IX de la BIOS
	ld hl,02000h		;815a   ; lo que recibe la BIOS: 0x2000
	ld bc,01800h		;815d   ; cuantos bytes: 0x1800
	ld a,0e0h		;8160
	ld ix,00056h		;8162   ; FILVRM: llena un trozo de VRAM
	jp llama_bios		;8166   ; la rutina IX de la BIOS
al_registro:		; C al registro A del PSG
	out (0a0h),a		;8169   ; elige el registro del PSG
	push af			;816b   ; guarda A y banderas: hace falta para otra cosa (su valor)
	ld a,c			;816c
	out (0a1h),a		;816d   ; su valor
	pop af			;816f   ; A y banderas otra vez, como en 0x816B
	ret			;8170   ; fin de al_registro
llama_bios:		; La rutina IX de la BIOS
	ex af,af'			;8171   ; guarda A en el otro juego
	push af			;8172   ; guarda A y banderas mientras llama a la BIOS
	ex af,af'			;8173   ; recupera el A guardado: EXPTBL: la ranura de la BIOS
	push iy		;8174   ; guarda IY mientras llama a la BIOS
	ld iy,(0fcc0h)		;8176   ; EXPTBL: la ranura de la BIOS
	call 0001ch		;817a   ; BIOS CALSLT - Executes inter-slot call | CALSLT: llama a otra ranura
	pop iy		;817d   ; IY otra vez, como en 0x8174
	ex af,af'			;817f   ; guarda A en el otro juego
	pop af			;8180   ; A y banderas otra vez, como en 0x8172
	ex af,af'			;8181   ; recupera el A guardado
	ret			;8182   ; fin de llama_bios
a_vram:		; A en la direccion HL de la VRAM
	di			;8183   ; sin interrupciones mientras: al VDP
	push af			;8184   ; guarda A y banderas: hace falta para otra cosa (al VDP)
	ld a,l			;8185
	out (099h),a		;8186   ; al VDP
	ld a,h			;8188
	and 03fh		;8189   ; solo 14 bits de direccion
	or 040h		;818b   ; bit 6: es para escribir
	out (099h),a		;818d   ; al VDP
	ex (sp),hl			;818f   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8190   ; tiempo muerto: el VDP no va mas deprisa
	pop af			;8191   ; A y banderas otra vez: a la VRAM
	out (098h),a		;8192   ; a la VRAM
	ei			;8194   ; vuelven las interrupciones, y con ellas la musica
	ret			;8195   ; fin de a_vram
de_vram:		; A, lo que hay en la direccion HL; nadie la llama
	di			;8196   ; sin interrupciones mientras: al VDP
	ld a,l			;8197
	out (099h),a		;8198   ; al VDP
	ld a,h			;819a
	and 03fh		;819b   ; solo 14 bits de direccion
	out (099h),a		;819d   ; al VDP
	ex (sp),hl			;819f   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;81a0   ; tiempo muerto: el VDP no va mas deprisa
	in a,(098h)		;81a1   ; a la VRAM
	ei			;81a3   ; vuelven las interrupciones, y con ellas la musica
	ret			;81a4   ; fin de de_vram
copia_a_vram:		; BC bytes de HL a la VRAM; nadie la llama
	di			;81a5   ; sin interrupciones mientras: al VDP
	ld a,e			;81a6   ; la direccion de la VRAM, byte bajo
	out (099h),a		;81a7   ; al VDP
	ld a,d			;81a9   ; la direccion de la VRAM, byte alto
	and 03fh		;81aa   ; solo 14 bits de direccion
	or 040h		;81ac   ; bit 6: es para escribir
	out (099h),a		;81ae   ; al VDP
	ex (sp),hl			;81b0   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;81b1   ; tiempo muerto: el VDP no va mas deprisa
copia_a_vram_1:
	ld a,(hl)			;81b2   ; lee el byte que toca: a la VRAM
	out (098h),a		;81b3   ; a la VRAM
	inc hl			;81b5   ; HL al byte siguiente, para la proxima
	dec bc			;81b6   ; BC, al byte de antes de cuantos bytes: 0x0080
	ld a,c			;81b7   ; cuantos bytes: 0x0080, byte bajo, a A
	or b			;81b8   ; cuantos bytes: 0x0080, byte bajo, junto con cuantos bytes: 0x0080, byte alto
	jr nz,copia_a_vram_1		;81b9   ; no: atras, a 0x81B2: a la VRAM
	ei			;81bb   ; vuelven las interrupciones, y con ellas la musica
	ret			;81bc   ; fin de copia_a_vram
prepara:		; Variables, pantalla y marcador
	ld hl,09a91h		;81bd   ; fin de las variables
	ld de,08a5ah		;81c0   ; las teclas de ahora
	call borra_de_a		;81c3   ; de DE a HL, a cero
	call prepara_pantalla		;81c6   ; colores, SCREEN 2 e interrupcion
	call pinta_marcador		;81c9   ; el marcador, de la tabla 0xA221
	ret			;81cc   ; fin de prepara
prepara_pantalla:		; Colores, SCREEN 2 e interrupcion
	call pon_colores_bios		;81cd   ; fondo y borde negros
	call pon_pantalla		;81d0   ; SCREEN 2, sprites de 16 y la VRAM a cero
	jp pon_interrupcion		;81d3   ; pone los dos ganchos
borra_de_a:		; De DE a HL, a cero
	or a			;81d6   ; sin acarreo, para restar bien
	sbc hl,de		;81d7   ; HL - DE
	ld c,l			;81d9
	ld b,h			;81da
	dec bc			;81db   ; BC, al byte de antes
	push de			;81dc   ; DE pasa a HL
	pop hl			;81dd   ; y ya esta en HL
	ld (hl),000h		;81de
	inc de			;81e0   ; DE al byte siguiente, para la proxima
	ldir		;81e1   ; copia BC bytes de HL a DE
	ret			;81e3   ; fin de borra_de_a
escribe_texto:		; Un texto con sus ordenes; nadie la llama
	ld a,(iy+000h)		;81e4   ; la letra, o una orden
	or a			;81e7   ; la letra, o una orden: es cero?
	ret z			;81e8   ; sale de escribe_texto si es cero: la letra, o una orden
	cp 0ffh		;81e9   ; es 0xFF?
	jr nz,escribe_texto_1		;81eb   ; no: adelante, a 0x81FF: donde va la letra
	ld b,(iy+001h)		;81ed   ; su fila
	ld c,(iy+002h)		;81f0   ; su columna
	ld de,00003h		;81f3   ; 3: para sumarlo
	add iy,de		;81f6   ; IY, 3 mas: a lo que sigue
	call dir_vram		;81f8   ; DE, la direccion de B y C en la pantalla
	ld (08a63h),de		;81fb   ; guarda donde va la letra
escribe_texto_1:
	ld de,(08a63h)		;81ff   ; donde va la letra
	ld a,(iy+000h)		;8203   ; la letra, o una orden
	cp 020h		;8206   ; la letra, o una orden: 0x20?
	call nz,escribe_letra		;8208   ; la letra A, en DE
	ld hl,(08a63h)		;820b   ; donde va la letra
	ld de,00008h		;820e   ; 8: para sumarlo
	add hl,de			;8211   ; donde va la letra + 8: para sumarlo
	ld (08a63h),hl		;8212   ; guarda donde va la letra
	inc iy		;8215   ; IY al byte siguiente
	jr escribe_texto		;8217   ; un texto con sus ordenes
dibujo_de_letra:		; HL, el dibujo de la letra A
	ld h,000h		;8219   ; H a cero, para multiplicar solo L
	cp 041h		;821b   ; 0x41?
	jr nc,dibujo_de_letra_1		;821d   ; no: las letras, detras de las cifras
	ld bc,068e7h		;821f
	sub 030h		;8222   ; A - 0x30
dibujo_de_letra_2:
	ld l,a			;8224
	add hl,hl			;8225   ; HL x 2, y quedan 2
	add hl,hl			;8226   ; HL x 2, y quedan 1
	add hl,hl			;8227   ; HL x 2, y ya esta
	add hl,bc			;8228   ; HL + los dibujos de las diez cifras
	ret			;8229   ; fin de dibujo_de_letra
dibujo_de_letra_1:		; Las letras, detras de las cifras
	sub 041h		;822a   ; A - 0x41
	ld bc,06937h		;822c
	jr dibujo_de_letra_2		;822f   ; atras, a 0x8224
letra_en_cuadro:		; La letra A, en el cuadro; nadie la llama
	push af			;8231   ; guarda A y banderas mientras llama a dir_cuadro
	call dir_cuadro		;8232   ; DE, la direccion de B y C en el cuadro
	pop af			;8235   ; A y banderas otra vez: HL, el dibujo de la letra A
escribe_letra:		; La letra A, en DE; nadie la llama
	call dibujo_de_letra		;8236   ; HL, el dibujo de la letra A
	jp ocho_a_vram		;8239   ; ocho bytes de HL a la VRAM
letra_en_celda:		; La letra A, en la fila B y columna C del marcador
	push af			;823c   ; guarda A y banderas mientras llama a dir_vram
	call dir_vram		;823d   ; DE, la direccion de B y C en la pantalla
	pop af			;8240   ; A y banderas otra vez: HL, el dibujo de la letra A
	call dibujo_de_letra		;8241   ; HL, el dibujo de la letra A
	jr ocho_a_vram		;8244   ; ocho bytes de HL a la VRAM
letra_al_cuadro:		; Ocho bytes al cuadro montado; nadie la llama
	ex de,hl			;8246   ; HL pasa a DE, y al reves
	ld bc,00020h		;8247   ; 32: una fila del mapa mas abajo
	ld a,(de)			;824a   ; lee el byte que toca
	ld (hl),a			;824b   ; lo guarda donde apunta HL
	inc de			;824c   ; DE al byte siguiente, que es el que toca
	add hl,bc			;824d   ; HL + 32: una fila del mapa mas abajo
	ld a,(de)			;824e   ; lee el byte que toca
	ld (hl),a			;824f   ; lo guarda donde apunta HL
	inc de			;8250   ; DE al byte siguiente, que es el que toca
	add hl,bc			;8251   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(de)			;8252   ; lee el byte que toca
	ld (hl),a			;8253   ; lo guarda donde apunta HL
	inc de			;8254   ; DE al byte siguiente, que es el que toca
	add hl,bc			;8255   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(de)			;8256   ; lee el byte que toca
	ld (hl),a			;8257   ; lo guarda donde apunta HL
	inc de			;8258   ; DE al byte siguiente, que es el que toca
	add hl,bc			;8259   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(de)			;825a   ; lee el byte que toca
	ld (hl),a			;825b   ; lo guarda donde apunta HL
	inc de			;825c   ; DE al byte siguiente, que es el que toca
	add hl,bc			;825d   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(de)			;825e   ; lee el byte que toca
	ld (hl),a			;825f   ; lo guarda donde apunta HL
	inc de			;8260   ; DE al byte siguiente, que es el que toca
	add hl,bc			;8261   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(de)			;8262   ; lee el byte que toca
	ld (hl),a			;8263   ; lo guarda donde apunta HL
	inc de			;8264   ; DE al byte siguiente, que es el que toca
	add hl,bc			;8265   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(de)			;8266   ; lee el byte que toca
	ld (hl),a			;8267   ; lo guarda donde apunta HL
	ret			;8268   ; fin de letra_al_cuadro
ocho_a_vram:		; Ocho bytes de HL a la VRAM
	di			;8269   ; sin interrupciones mientras: al VDP
	ld a,e			;826a   ; la direccion de la VRAM, byte bajo
	out (099h),a		;826b   ; al VDP
	ld a,d			;826d   ; la direccion de la VRAM, byte alto
	and 03fh		;826e   ; solo 14 bits de direccion
	or 040h		;8270   ; bit 6: es para escribir
	out (099h),a		;8272   ; al VDP
	ex (sp),hl			;8274   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8275   ; tiempo muerto: el VDP no va mas deprisa
	ld b,008h		;8276   ; 8 vueltas
ocho_a_vram_1:
	ld a,(hl)			;8278   ; lee el byte que toca: a la VRAM
	out (098h),a		;8279   ; a la VRAM
	inc hl			;827b   ; HL al byte siguiente, para la proxima
	djnz ocho_a_vram_1		;827c   ; repite desde 0x8278, 8 vueltas: a la VRAM
	ei			;827e   ; vuelven las interrupciones, y con ellas la musica
	ret			;827f   ; fin de ocho_a_vram
borra_celdas:		; Pone celdas a A en la VRAM; nadie la llama
	push bc			;8280   ; guarda BC mientras llama a a_vram y linea_de_abajo
	srl b		;8281   ; B: entre 2
	jr nc,borra_celdas_1		;8283   ; no: adelante, a 0x8286: A en la direccion HL de la VRAM
	inc b			;8285
borra_celdas_1:
	push bc			;8286   ; guarda BC mientras llama a a_vram y linea_de_abajo
	push af			;8287   ; guarda A y banderas mientras llama a a_vram y linea_de_abajo
	push hl			;8288   ; guarda HL mientras llama a a_vram
	ld de,00008h		;8289
borra_celdas_2:
	call a_vram		;828c   ; A en la direccion HL de la VRAM
	add hl,de			;828f   ; HL + DE
	djnz borra_celdas_2		;8290   ; repite desde 0x828C, B vueltas: A en la direccion HL de la VRAM
	pop hl			;8292   ; HL otra vez: HL, la linea siguiente de la pantalla
	call linea_de_abajo		;8293   ; HL, la linea siguiente de la pantalla
	pop af			;8296   ; A y banderas otra vez, como en 0x8287
	pop bc			;8297   ; BC otra vez, como en 0x8286
	dec c			;8298
	jr nz,borra_celdas_1		;8299   ; no: atras, a 0x8286: A en la direccion HL de la VRAM
	pop bc			;829b   ; BC otra vez, como en 0x8280
	ret			;829c   ; fin de borra_celdas
pinta_celdas:		; Un rectangulo de celdas; nadie la llama
	srl b		;829d   ; B: entre 2
	ld e,a			;829f
pinta_celdas_1:
	push bc			;82a0   ; guarda BC mientras llama a fila_del_mapa
	push hl			;82a1   ; guarda HL: el bucle lo gasta
pinta_celdas_2:
	ld (hl),e			;82a2
	inc hl			;82a3   ; HL al byte siguiente, para la proxima
	djnz pinta_celdas_2		;82a4   ; repite desde 0x82A2, B vueltas: la fila siguiente del cuadro
	pop hl			;82a6   ; HL otra vez: la fila siguiente del cuadro
	call fila_del_mapa		;82a7   ; la fila siguiente del cuadro
	pop bc			;82aa   ; BC otra vez, como en 0x82A0
	dec c			;82ab
	jr nz,pinta_celdas_1		;82ac   ; no: atras, a 0x82A0
	ret			;82ae   ; fin de pinta_celdas
borra_filas:		; Filas enteras, con FILVRM; nadie la llama
	push ix		;82af   ; guarda IX mientras llama a llama_bios
	sla b		;82b1   ; B: x 2
	sla b		;82b3   ; B: x 2
	sla b		;82b5   ; B: x 2
borra_filas_1:
	push bc			;82b7   ; guarda BC mientras llama a llama_bios
	push hl			;82b8   ; guarda HL mientras llama a llama_bios
	push af			;82b9   ; guarda A y banderas mientras llama a llama_bios
	ld c,b			;82ba
	ld b,000h		;82bb
	ld ix,00056h		;82bd   ; FILVRM: llena un trozo de VRAM
	call llama_bios		;82c1   ; la rutina IX de la BIOS
	pop af			;82c4   ; A y banderas otra vez, como en 0x82B9
	pop hl			;82c5   ; HL otra vez, como en 0x82B8
	inc h			;82c6
	pop bc			;82c7   ; BC otra vez, como en 0x82B7
	dec c			;82c8
	jr nz,borra_filas_1		;82c9   ; no: atras, a 0x82B7
	pop ix		;82cb   ; IX otra vez, como en 0x82AF
	ret			;82cd   ; fin de borra_filas
suelto_2:		; Un ret al que no llega nadie
	ret			;82ce   ; nada que hacer aqui
borra_la_ventana:		; La ventana entera del cuadro, a cero; nadie la llama
	ld bc,00000h		;82cf   ; linea 0, columna 0
	call dir_cuadro		;82d2   ; DE, la direccion de B y C en el cuadro
	ex de,hl			;82d5   ; HL pasa a DE: DE, la direccion de B y C en el cuadro
	ld a,(03f30h)		;82d6   ; ancho de la ventana, en medias losetas
	ld b,a			;82d9   ; ancho de la ventana, en medias losetas, a B
	ld a,(03f2eh)		;82da   ; alto de la ventana, en puntos
	ld c,a			;82dd   ; alto de la ventana, en puntos, a C
	xor a			;82de   ; A a cero, para un rectangulo de celdas
	jp pinta_celdas		;82df   ; un rectangulo de celdas
borra_la_pantalla:		; Lo mismo, en la pantalla y sus colores; nadie la llama
	ld bc,00000h		;82e2
	call dir_vram_ventana		;82e5   ; DE, la direccion de B y C, contando la esquina de la ventana
	ex de,hl			;82e8   ; HL pasa a DE: DE
	ld a,(03f30h)		;82e9   ; ancho de la ventana, en medias losetas
	ld b,a			;82ec   ; ancho de la ventana, en medias losetas, a B
	ld a,(03f2eh)		;82ed   ; alto de la ventana, en puntos
	ld c,a			;82f0   ; alto de la ventana, en puntos, a C
	xor a			;82f1   ; A a cero, para pone celdas a A en la VRAM
	call borra_celdas		;82f2   ; pone celdas a A en la VRAM
pinta_el_mapa:		; Pinta el mapa entero; nadie la llama
	ld bc,00000h		;82f5
	call dir_vram_ventana		;82f8   ; DE, la direccion de B y C, contando la esquina de la ventana
	ex de,hl			;82fb   ; HL pasa a DE: DE
	ld a,(03f30h)		;82fc   ; ancho de la ventana, en medias losetas
	ld b,a			;82ff   ; ancho de la ventana, en medias losetas, a B
	ld a,(03f2eh)		;8300   ; alto de la ventana, en puntos
	ld c,a			;8303   ; alto de la ventana, en puntos, a C
	ld a,0f0h		;8304
	set 5,h		;8306   ; pone el bit 5 de H
	jp borra_celdas		;8308   ; pone celdas a A en la VRAM
fila_del_mapa:		; La fila siguiente del cuadro; nadie la llama
	ld a,020h		;830b
	add a,l			;830d
	ld l,a			;830e
	ret nc			;830f   ; sale de fila_del_mapa si no hay acarreo
	inc h			;8310
	ret			;8311   ; fin de fila_del_mapa
linea_de_abajo:		; HL, la linea siguiente de la pantalla
	inc l			;8312
	ld a,l			;8313
	and 007h		;8314   ; A: solo los bits de 7
	ret nz			;8316   ; sale de linea_de_abajo si no es cero
	dec l			;8317
	ld a,l			;8318
	and 0f8h		;8319   ; A: solo los bits de 0xF8
	ld l,a			;831b
	inc h			;831c
	ret			;831d   ; fin de linea_de_abajo
pinta_losetas_de:		; 128 losetas de la lista HL
	ld b,080h		;831e   ; 128 vueltas
pinta_losetas_de_1:
	push bc			;8320   ; guarda BC mientras llama a a_vram
	push de			;8321   ; guarda DE mientras llama a a_vram
	push hl			;8322   ; guarda HL mientras llama a a_vram
	ld l,(hl)			;8323
	ld h,000h		;8324   ; H a cero, para multiplicar solo L
	add hl,hl			;8326   ; HL x 2, y quedan 3
	add hl,hl			;8327   ; HL x 2, y quedan 2
	add hl,hl			;8328   ; HL x 2, y quedan 1
	add hl,hl			;8329   ; HL x 2, y ya esta
	ld bc,09b91h		;832a   ; los dibujos del marcador
	add hl,bc			;832d   ; HL + los dibujos del marcador
	ld b,008h		;832e   ; 8 vueltas
	ex de,hl			;8330   ; HL pasa a DE: 8 vueltas
	push hl			;8331   ; guarda HL mientras llama a a_vram
pinta_losetas_de_2:
	ld a,(de)			;8332   ; lee el byte que toca: A en la direccion HL de la VRAM
	call a_vram		;8333   ; A en la direccion HL de la VRAM
	inc hl			;8336   ; HL al byte siguiente, para la proxima
	inc de			;8337   ; DE al byte siguiente, para la proxima
	djnz pinta_losetas_de_2		;8338   ; repite desde 0x8332, 8 vueltas: A en la direccion HL de la VRAM
	pop hl			;833a   ; HL otra vez: 8 vueltas
	set 5,h		;833b   ; pone el bit 5 de H
	ld b,008h		;833d   ; 8 vueltas
pinta_losetas_de_3:
	ld a,(de)			;833f   ; lee el byte que toca: A en la direccion HL de la VRAM
	call a_vram		;8340   ; A en la direccion HL de la VRAM
	inc hl			;8343   ; HL al byte siguiente, para la proxima
	inc de			;8344   ; DE al byte siguiente, para la proxima
	djnz pinta_losetas_de_3		;8345   ; repite desde 0x833F, 8 vueltas: A en la direccion HL de la VRAM
	pop hl			;8347   ; HL otra vez, como en 0x8322
	inc hl			;8348   ; HL al byte siguiente, para la proxima
	pop de			;8349   ; DE otra vez, como en 0x8321
	ld a,e			;834a
	add a,008h		;834b   ; A + 8
	ld e,a			;834d
	jr nc,pinta_losetas_de_4		;834e   ; no: adelante, a 0x8351
	inc d			;8350
pinta_losetas_de_4:
	pop bc			;8351   ; BC otra vez, como en 0x8320
	djnz pinta_losetas_de_1		;8352   ; repite desde 0x8320, 128 vueltas
	ret			;8354   ; fin de pinta_losetas_de
pinta_en_medias:		; Un dibujo de media loseta de ancho por paso; nadie la llama
	ld b,(hl)			;8355
	inc hl			;8356   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;8357
	inc hl			;8358   ; HL al byte siguiente, para la proxima
	ex de,hl			;8359   ; HL pasa a DE, y al reves
pinta_en_medias_1:
	push bc			;835a   ; guarda BC mientras llama a linea_de_medias y linea_de_abajo
	push de			;835b   ; guarda DE mientras llama a linea_de_medias y linea_de_abajo
	push hl			;835c   ; guarda HL mientras llama a linea_de_medias
	call linea_de_medias		;835d   ; una linea de ese dibujo
	pop hl			;8360   ; HL otra vez: HL, la linea siguiente de la pantalla
	call linea_de_abajo		;8361   ; HL, la linea siguiente de la pantalla
	pop de			;8364   ; DE otra vez, como en 0x835B
	pop bc			;8365   ; BC otra vez, como en 0x835A
	ld a,b			;8366
	add a,e			;8367
	ld e,a			;8368
	jr nc,pinta_en_medias_2		;8369   ; no: adelante, a 0x836C
	inc d			;836b
pinta_en_medias_2:
	dec c			;836c
	jr nz,pinta_en_medias_1		;836d   ; no: atras, a 0x835A: una linea de ese dibujo
	ret			;836f   ; fin de pinta_en_medias
linea_de_medias:		; Una linea de ese dibujo
	ld a,(08aabh)		;8370   ; el resto de la X, en medias losetas
	or a			;8373   ; el resto de la X, en medias losetas: es cero?
	jr z,copia_de_vram_1		;8374   ; si: adelante, a 0x838F: A, lo que hay en la direccion HL
linea_de_medias_1:
	ld a,(de)			;8376   ; lee el byte que toca
	rlca			;8377   ; el resto de la X, en medias losetas: gira a la izquierda
	rlca			;8378   ; el resto de la X, en medias losetas: gira a la izquierda
	rlca			;8379   ; el resto de la X, en medias losetas: gira a la izquierda
	rlca			;837a   ; el resto de la X, en medias losetas: gira a la izquierda
copia_de_vram:		; Copia de la VRAM a la memoria
	and 00fh		;837b   ; el resto de la X, en medias losetas: solo los bits de 0x0F
	ld c,a			;837d   ; el resto de la X, en medias losetas, a C
	call de_vram		;837e   ; A, lo que hay en la direccion HL
	and 0f0h		;8381   ; lo que hay en la VRAM: solo los bits de 0xF0
	or c			;8383   ; lo que hay en la VRAM, junto con C
	call a_vram		;8384   ; A en la direccion HL de la VRAM
	ld a,l			;8387
	add a,008h		;8388   ; A + 8
	ld l,a			;838a
	inc de			;838b   ; DE al byte siguiente, para la proxima
	djnz copia_de_vram_1		;838c   ; repite desde 0x828F, B vueltas: HL, la linea siguiente de la pantalla
	ret			;838e   ; fin de copia_de_vram
copia_de_vram_1:
	ld a,(de)			;838f   ; lee el byte que toca
	and 0f0h		;8390   ; el resto de la X, en medias losetas: solo los bits de 0xF0
	ld c,a			;8392   ; el resto de la X, en medias losetas, a C
	call de_vram		;8393   ; A, lo que hay en la direccion HL
copia_de_vram_2:
	and 00fh		;8396   ; lo que hay en la VRAM: solo los bits de 0x0F
	or c			;8398   ; lo que hay en la VRAM, junto con C
	call a_vram		;8399   ; A en la direccion HL de la VRAM
	inc de			;839c   ; DE al byte siguiente, para la proxima
	djnz linea_de_medias_1		;839d   ; repite desde 0x8376, B vueltas
	ret			;839f   ; fin de copia_de_vram
pinta_losetas_lista:		; Un rectangulo de losetas con su mapa; nadie la llama
	ld (0840ah),hl		;83a0   ; guarda los dibujos que se usan
	ld (0840ch),de		;83a3   ; guarda los colores que se usan
	call dir_vram		;83a7   ; DE, la direccion de B y C en la pantalla
	ld b,(iy+000h)		;83aa   ; la loseta
	ld c,(iy+001h)		;83ad   ; filas
	inc iy		;83b0   ; IY al byte siguiente
	inc iy		;83b2   ; IY al byte siguiente
pinta_losetas_lista_1:
	push bc			;83b4   ; guarda BC mientras llama a ocho_a_vram y linea_de_abajo
	push de			;83b5   ; guarda DE, que saldra en HL
	push ix		;83b6   ; guarda IX mientras llama a ocho_a_vram
pinta_losetas_lista_2:
	push bc			;83b8   ; guarda BC mientras llama a ocho_a_vram
	push de			;83b9   ; guarda DE mientras llama a ocho_a_vram
	ld a,(iy+000h)		;83ba   ; la loseta
	ld l,a			;83bd   ; la loseta, a L
	ld h,000h		;83be
	ld bc,(0840ch)		;83c0   ; los colores que se usan
	add hl,bc			;83c4   ; HL + los colores que se usan
	ld a,(hl)			;83c5   ; lee el byte que toca: el color de esa celda
	ld (ix+000h),a		;83c6   ; guarda el color de esa celda
	ld a,(iy+000h)		;83c9   ; la loseta
	or a			;83cc   ; la loseta: es cero?
	ld l,a			;83cd   ; la loseta, a L
	ld h,000h		;83ce   ; H a cero, para multiplicar solo L
	add hl,hl			;83d0   ; x 8: la loseta
	add hl,hl			;83d1   ; x 8: la loseta
	add hl,hl			;83d2   ; x 8: la loseta
	ld bc,(0840ah)		;83d3   ; los dibujos que se usan
	add hl,bc			;83d7   ; HL + los dibujos que se usan
	call ocho_a_vram		;83d8   ; ocho bytes de HL a la VRAM
	inc ix		;83db   ; IX al byte siguiente
	inc iy		;83dd   ; IY al byte siguiente
	pop de			;83df   ; DE otra vez, como en 0x83B9
	pop bc			;83e0   ; BC otra vez, como en 0x83B8
	inc de			;83e1   ; DE al byte siguiente, para la proxima
	djnz pinta_losetas_lista_2		;83e2   ; repite desde 0x83B8, B vueltas: la loseta
	pop ix		;83e4   ; IX otra vez: HL, la linea siguiente de la pantalla
	ld bc,00020h		;83e6   ; 32: una fila del mapa mas abajo
	add ix,bc		;83e9   ; IX, 32 mas: a lo que sigue
	pop hl			;83eb   ; HL, con lo que habia en DE
	call linea_de_abajo		;83ec   ; HL, la linea siguiente de la pantalla
	call linea_de_abajo		;83ef   ; HL, la linea siguiente de la pantalla
	call linea_de_abajo		;83f2   ; HL, la linea siguiente de la pantalla
	call linea_de_abajo		;83f5   ; HL, la linea siguiente de la pantalla
	call linea_de_abajo		;83f8   ; HL, la linea siguiente de la pantalla
	call linea_de_abajo		;83fb   ; HL, la linea siguiente de la pantalla
	call linea_de_abajo		;83fe   ; HL, la linea siguiente de la pantalla
	call linea_de_abajo		;8401   ; HL, la linea siguiente de la pantalla
	ex de,hl			;8404   ; HL pasa a DE: HL, la linea siguiente de la pantalla
	pop bc			;8405   ; BC otra vez, como en 0x83B4
	dec c			;8406
	jr nz,pinta_losetas_lista_1		;8407   ; no: atras, a 0x83B4
	ret			;8409   ; fin de pinta_losetas_lista

; ----------------------------------------------------------------------
; DATOS que_dibujos: Los dibujos y colores de la rutina de antes
;   0x840a..0x840e  (4 bytes)
DATA_que_dibujos:
	defb 0ffh,0ffh,0ffh,0ffh	; 840a

; ======================================================================
; CODIGO 0x840e..0x8417  (9 bytes)
; ======================================================================


pinta_marcador:		; El marcador, de la tabla 0xA221
	ld de,01400h		;840e   ; donde van: 0x1400
	ld hl,0a221h		;8411   ; las losetas del marcador
	jp pinta_losetas_de		;8414   ; 128 losetas de la lista HL

; ----------------------------------------------------------------------
; DATOS musica_a: La musica, canal A
;   0x8417..0x8518  (257 bytes)
DATA_musica_a:
	defb 086h,00ah,098h,002h,000h,000h,08ah,000h,000h,0eeh,006h,000h,000h,0a0h,00ch,000h	; 8417  ................
	defb 000h,0eeh,006h,000h,08eh,00ch,0d0h,085h,000h,0a0h,07eh,000h,08eh,001h,0d2h,085h	; 8427  ..........~.....
	defb 09ah,098h,002h,000h,0eeh,009h,000h,000h,000h,003h,000h,000h,0eeh,006h,000h,000h	; 8437  ................
	defb 0a0h,01bh,000h,000h,000h,003h,000h,000h,0a0h,006h,000h,000h,0b2h,006h,000h,000h	; 8447  ................
	defb 0a0h,006h,000h,000h,08eh,006h,000h,000h,0a0h,00ch,000h,000h,0eeh,006h,000h,000h	; 8457  ................
	defb 078h,01bh,000h,000h,000h,003h,000h,000h,078h,006h,000h,000h,086h,006h,000h,000h	; 8467  x.......x.......
	defb 078h,006h,000h,000h,06ah,006h,000h,000h,05ah,012h,000h,000h,05eh,012h,000h,000h	; 8477  x...j...Z...^...
	defb 06ah,00fh,000h,000h,000h,003h,000h,000h,06ah,006h,000h,000h,05eh,006h,000h,000h	; 8487  j.......j...^...
	defb 078h,006h,000h,000h,06ah,00ch,000h,000h,05eh,006h,000h,000h,06ah,012h,000h,000h	; 8497  x...j...^...j...
	defb 086h,00ch,000h,000h,078h,006h,000h,000h,086h,012h,000h,09ah,098h,003h,000h,05ah	; 84a7  ....x..........Z
	defb 00ch,000h,000h,05eh,00ch,000h,000h,06ah,009h,000h,000h,000h,003h,000h,000h,06ah	; 84b7  ...^...j.......j
	defb 006h,000h,000h,05eh,006h,000h,000h,078h,006h,000h,09ch,0d9h,084h,000h,06ah,012h	; 84c7  ...^...x......j.
	defb 000h,09ah,000h,086h,006h,000h,000h,078h,006h,000h,000h,086h,006h,000h,000h,08eh	; 84d7  .......x........
	defb 006h,000h,000h,086h,006h,000h,000h,08eh,006h,000h,000h,0a0h,006h,000h,000h,08eh	; 84e7  ................
	defb 006h,000h,000h,0a0h,006h,000h,000h,0b2h,006h,000h,000h,0a0h,006h,000h,000h,0b2h	; 84f7  ................
	defb 006h,000h,000h,0beh,006h,000h,000h,0b2h,006h,000h,000h,0d4h,006h,000h,092h,038h	; 8507  ...............8
	defb 084h	; 8517

; ----------------------------------------------------------------------
; DATOS musica_c: La del canal C
;   0x8518..0x8563  (75 bytes)
DATA_musica_c:
	defb 086h,00bh,098h,002h,000h,000h,08ah,000h,001h,066h,006h,000h,000h,0eeh,00ch,000h	; 8518  .........f......
	defb 001h,066h,006h,000h,08eh,00ch,0d0h,085h,000h,0eeh,07eh,000h,08eh,001h,0d2h,085h	; 8528  .f........~.....
	defb 09ah,090h,001h,0d3h,085h,098h,003h,001h,03eh,024h,000h,001h,066h,024h,000h,001h	; 8538  ........>$..f$..
	defb 07ch,024h,000h,001h,0aah,024h,000h,001h,0deh,024h,000h,002h,018h,024h,000h,002h	; 8548  |$...$...$...$..
	defb 038h,024h,000h,002h,05ah,024h,000h,09ah,092h,039h,085h	; 8558  8$..Z$...9.

; ----------------------------------------------------------------------
; DATOS musica_b: La del canal B
;   0x8563..0x85d6  (115 bytes)
DATA_musica_b:
	defb 086h,00dh,08eh,002h,0ceh,085h,098h,008h,098h,004h,007h,078h,00ch,000h,007h,078h	; 8563  ...........x...x
	defb 006h,000h,09ah,09ah,08eh,001h,0ceh,085h,098h,002h,082h,09eh,085h,082h,09eh,085h	; 8573  ................
	defb 082h,0b6h,085h,082h,0b6h,085h,09ah,098h,003h,082h,0b6h,085h,09ah,098h,004h,005h	; 8583  ................
	defb 098h,00ch,000h,007h,078h,006h,000h,09ah,092h,077h,085h,098h,002h,007h,078h,00ch	; 8593  ....x....w....x.
	defb 000h,007h,078h,006h,000h,09ah,008h,062h,00ch,000h,008h,0e0h,00ch,000h,009h,0f8h	; 85a3  ..x....b........
	defb 00ch,000h,094h,098h,002h,005h,098h,00ch,000h,005h,098h,006h,000h,09ah,006h,048h	; 85b3  ...............H
	defb 00ch,000h,006h,0a6h,00ch,000h,007h,078h,00ch,000h,094h,0ffh,080h,0ffh,080h,081h	; 85c3  .......x........
	defb 002h,0feh,080h	; 85d3

; ----------------------------------------------------------------------
; DATOS silencio: Una partitura callada
;   0x85d6..0x85d7  (1 bytes)
DATA_silencio:
	defb 080h	; 85d6

; ----------------------------------------------------------------------
; DATOS efectos: Los efectos de sonido
;   0x85d7..0x864b  (116 bytes)
DATA_efectos:
	defb 086h,00ch,08eh,001h,0e6h,085h,08ch,008h,088h,000h,000h,014h,000h,08ah,080h,001h	; 85d7  ................
	defb 001h,001h,0feh,0feh,0feh,0feh,0feh,0feh,0fdh,081h,086h,00fh,08ch,000h,088h,000h	; 85e7  ................
	defb 000h,002h,000h,08ch,004h,000h,000h,002h,000h,08ch,008h,000h,000h,002h,000h,08ch	; 85f7  ................
	defb 010h,000h,000h,002h,000h,08ah,000h,000h,001h,000h,088h,08ch,004h,000h,000h,006h	; 8607  ................
	defb 000h,086h,00dh,08ch,008h,000h,000h,006h,000h,086h,00bh,08ch,010h,000h,000h,003h	; 8617  ................
	defb 000h,086h,009h,08ch,01fh,000h,000h,003h,000h,086h,007h,000h,000h,003h,000h,086h	; 8627  ................
	defb 005h,000h,000h,003h,000h,080h,086h,00dh,08eh,001h,049h,086h,08ah,000h,02ch,003h	; 8637  ..........I...,.
	defb 000h,080h,0fch,080h	; 8647

; ======================================================================
; CODIGO 0x864b..0x8655  (10 bytes)
; ======================================================================


pinta_marcador_1:
	ld a,(09a74h)		;864b   ; cuenta atras que nadie mira
	or a			;864e   ; cuenta atras que nadie mira: es cero?
	jr z,$+6		;864f
	dec a			;8651   ; cuenta atras que nadie mira - 1
	ld (09a74h),a		;8652   ; guarda cuenta atras que nadie mira

; ----------------------------------------------------------------------
; DATOS gancho_viejo: Lo que habia en el gancho de la interrupcion
;   0x8655..0x865a  (5 bytes)
DATA_gancho_viejo:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh	; 8655

; ----------------------------------------------------------------------
; DATOS ordenes: Las rutinas de las quince ordenes de la partitura
;   0x865a..0x8678  (30 bytes)
DATA_ordenes:
	defb 050h,08ah,0c7h,088h,0d7h,088h,02ah,08ah,00dh,08ah,033h,08ah,023h,089h,02eh,089h	; 865a  P.....*...3.#...
	defb 041h,089h,054h,089h,076h,089h,09bh,089h,0d2h,089h,0dfh,089h,060h,089h	; 866a  A.T.v.......`.

; ----------------------------------------------------------------------
; DATOS envolvente_quieta: Una envolvente que no mueve nada
;   0x8678..0x8679  (1 bytes)
DATA_envolvente_quieta:
	defb 080h	; 8678

; ======================================================================
; CODIGO 0x8679..0x8a5a  (993 bytes)
; ======================================================================


pon_musica:		; HL, DE y BC, las tres partituras
	di			;8679   ; sin interrupciones mientras: el canal A de la musica
	push hl			;867a   ; guarda HL: el bucle lo gasta
	push de			;867b   ; guarda DE: el bucle lo gasta
	push bc			;867c   ; guarda BC: el bucle lo gasta
	ld hl,08acfh		;867d   ; el canal A de la musica
	ld (hl),000h		;8680   ; 0, en el canal A de la musica
	ld de,08ad0h		;8682   ; el canal A, desde el segundo byte
	ld bc,0004eh		;8685   ; 78 bytes
	ldir		;8688   ; copia el canal A de la musica en: el canal A, desde el segundo byte
	ld a,038h		;868a   ; en que canal: 0x38
	ld (08b1eh),a		;868c   ; guarda la mezcla del PSG
	pop bc			;868f   ; BC otra vez, como en 0x867C
	pop de			;8690   ; DE otra vez: la partitura HL en el canal A
	pop hl			;8691   ; HL otra vez: la partitura HL en el canal A
	xor a			;8692   ; A a cero, para la partitura HL en el canal A
	push af			;8693   ; guarda A y banderas mientras llama a pon_canal
	call pon_canal		;8694   ; la partitura HL en el canal A
	pop af			;8697   ; A y banderas otra vez, como en 0x8693
	push bc			;8698   ; BC pasa a BC
	pop bc			;8699   ; y ya esta en BC
	push de			;869a   ; DE pasa a HL
	pop hl			;869b   ; y ya esta en HL
	ld a,001h		;869c   ; en que canal: 1
	push af			;869e   ; guarda A y banderas mientras llama a pon_canal
	call pon_canal		;869f   ; la partitura HL en el canal A
	pop af			;86a2   ; A y banderas otra vez, como en 0x869E
	push bc			;86a3   ; BC pasa a HL
	pop hl			;86a4   ; y ya esta en HL
	ld a,002h		;86a5   ; en que canal: 2
	push af			;86a7   ; guarda A y banderas mientras llama a pon_canal
	call pon_canal		;86a8   ; la partitura HL en el canal A
	pop af			;86ab   ; A y banderas otra vez, como en 0x86A7
	ei			;86ac   ; vuelven las interrupciones, y con ellas la musica
	ret			;86ad   ; fin de pon_musica
pon_efecto_libre:		; En el primer canal callado; nadie la llama
	xor a			;86ae   ; A a cero, para Z si el canal A calla
	call esta_libre		;86af   ; Z si el canal A calla
	jp z,pon_canal		;86b2   ; si: la partitura HL en el canal A
	inc a			;86b5
	call esta_libre		;86b6   ; Z si el canal A calla
	jp z,pon_canal		;86b9   ; si: la partitura HL en el canal A
	inc a			;86bc
	call esta_libre		;86bd   ; Z si el canal A calla
	jp z,pon_canal		;86c0   ; si: la partitura HL en el canal A
	ret			;86c3   ; fin de pon_efecto_libre
esta_libre:		; Z si el canal A calla; nadie la llama
	ld c,a			;86c4
	or a			;86c5   ; A es cero?
	jr z,mira_canal_a		;86c6   ; si: el canal A
	dec a			;86c8
	jr z,mira_canal_b		;86c9   ; si: el canal B
	ld a,(08b03h)		;86cb   ; el canal C de la musica
	bit 7,a		;86ce   ; bit 7 del canal C de la musica?
	ld a,c			;86d0
	ret			;86d1   ; fin de esta_libre
mira_canal_b:		; El canal B
	ld a,(08ae9h)		;86d2   ; el canal B de la musica
	bit 7,a		;86d5   ; bit 7 del canal B de la musica?
	ld a,c			;86d7
	ret			;86d8   ; fin de mira_canal_b
mira_canal_a:		; El canal A
	ld a,(08acfh)		;86d9   ; el canal A de la musica
	bit 7,a		;86dc   ; bit 7 del canal A de la musica?
	ld a,c			;86de
	ret			;86df   ; fin de mira_canal_a
pon_canal:		; La partitura HL en el canal A
	push af			;86e0   ; guarda A y banderas: hace falta para otra cosa (el canal A de la musica)
	push ix		;86e1   ; guarda IX: hace falta para otra cosa (el canal A de la musica)
	push de			;86e3   ; guarda DE: hace falta para otra cosa (el canal A de la musica)
	or a			;86e4   ; A es cero?
	jr nz,pon_canal_1		;86e5   ; no: adelante, a 0x86F0: el canal B de la musica
	ld ix,08acfh		;86e7   ; el canal A de la musica
	ld de,08b20h		;86eb   ; la pila del canal A
	jr pon_canal_3		;86ee   ; adelante, a 0x8703: la partitura
pon_canal_1:
	dec a			;86f0
	jr nz,pon_canal_2		;86f1   ; no: adelante, a 0x86FC: el canal C de la musica
	ld ix,08ae9h		;86f3   ; el canal B de la musica
	ld de,08b34h		;86f7   ; la pila del canal B
	jr pon_canal_3		;86fa   ; adelante, a 0x8703: la partitura
pon_canal_2:
	ld ix,08b03h		;86fc   ; el canal C de la musica
	ld de,08b48h		;8700   ; la pila del canal C
pon_canal_3:
	ld (ix+011h),l		;8703   ; guarda la partitura
	ld (ix+012h),h		;8706   ; guarda la partitura, byte alto
	ld hl,08678h		;8709   ; una envolvente que no mueve nada
	ld (ix+005h),l		;870c   ; guarda envolvente de volumen
	ld (ix+006h),h		;870f   ; guarda envolvente de volumen, byte alto
	ld (ix+00bh),l		;8712   ; guarda envolvente de tono
	ld (ix+00ch),h		;8715   ; guarda envolvente de tono, byte alto
	ld (ix+013h),e		;8718   ; guarda su pila
	ld (ix+017h),e		;871b   ; guarda fondo de su pila
	ld (ix+014h),d		;871e   ; guarda su pila, byte alto
	ld (ix+018h),d		;8721   ; guarda fondo de su pila, byte alto
	xor a			;8724   ; A a cero, para marcas del canal
	set 7,a		;8725   ; pone el bit 7 de A
	ld (ix+000h),a		;8727   ; guarda marcas del canal
	xor a			;872a   ; A a cero, para cuadros de esta nota
	ld (ix+003h),a		;872b   ; guarda cuadros de esta nota
	ld (ix+004h),a		;872e   ; guarda cuadros de la nota, byte alto
	pop de			;8731   ; DE otra vez, como en 0x86E3
	pop ix		;8732   ; IX otra vez, como en 0x86E1
	pop af			;8734   ; A y banderas otra vez, como en 0x86E0
	ret			;8735   ; fin de pon_canal
toca:		; Un cuadro de musica: los tres canales, y al PSG
	push ix		;8736   ; guarda IX mientras llama a lleva_canal y al_psg
	ld ix,08acfh		;8738   ; el canal A de la musica
	ld a,001h		;873c
	call lleva_canal		;873e   ; un canal
	ld ix,08ae9h		;8741   ; el canal B de la musica
	ld a,002h		;8745
	call lleva_canal		;8747   ; un canal
	ld ix,08b03h		;874a   ; el canal C de la musica
	ld a,003h		;874e
	call lleva_canal		;8750   ; un canal
	call al_psg		;8753   ; tono, volumen y ruido, a los registros
	pop ix		;8756   ; IX otra vez, como en 0x8736
	ret			;8758   ; fin de toca
al_psg:		; Tono, volumen y ruido, a los registros
	ld ix,08acfh		;8759   ; el canal A de la musica
	bit 6,(ix+000h)		;875d   ; en silencio?
	jr nz,al_psg_1		;8761   ; si: adelante, a 0x877B: el canal B de la musica
	ld a,00ah		;8763   ; registro del PSG: 0x0A
	ld c,(ix+015h)		;8765   ; volumen
	call al_registro		;8768   ; C al registro A del PSG
	ld a,004h		;876b   ; registro del PSG: 4
	ld c,(ix+001h)		;876d   ; periodo
	call al_registro		;8770   ; C al registro A del PSG
	ld a,005h		;8773   ; registro del PSG: 5
	ld c,(ix+002h)		;8775   ; periodo, byte alto
	call al_registro		;8778   ; C al registro A del PSG
al_psg_1:
	ld ix,08ae9h		;877b   ; el canal B de la musica
	bit 6,(ix+000h)		;877f   ; en silencio?
	jr nz,al_psg_2		;8783   ; si: adelante, a 0x879D: el canal C de la musica
	ld a,009h		;8785   ; registro del PSG: 9
	ld c,(ix+015h)		;8787   ; volumen
	call al_registro		;878a   ; C al registro A del PSG
	ld a,002h		;878d   ; registro del PSG: 2
	ld c,(ix+001h)		;878f   ; periodo
	call al_registro		;8792   ; C al registro A del PSG
	ld a,003h		;8795   ; registro del PSG: 3
	ld c,(ix+002h)		;8797   ; periodo, byte alto
	call al_registro		;879a   ; C al registro A del PSG
al_psg_2:
	ld ix,08b03h		;879d   ; el canal C de la musica
	bit 6,(ix+000h)		;87a1   ; en silencio?
	jr nz,al_psg_3		;87a5   ; si: adelante, a 0x87BF: la mezcla del PSG
	ld a,008h		;87a7   ; registro del PSG: 8
	ld c,(ix+015h)		;87a9   ; volumen
	call al_registro		;87ac   ; C al registro A del PSG
	ld a,000h		;87af   ; registro del PSG: 0
	ld c,(ix+001h)		;87b1   ; periodo
	call al_registro		;87b4   ; C al registro A del PSG
	ld a,001h		;87b7   ; registro del PSG: 1
	ld c,(ix+002h)		;87b9   ; periodo, byte alto
	call al_registro		;87bc   ; C al registro A del PSG
al_psg_3:
	ld a,(08b1eh)		;87bf   ; la mezcla del PSG
	ld c,a			;87c2   ; la mezcla del PSG, a C
	ld a,007h		;87c3   ; registro del PSG: 7
	call al_registro		;87c5   ; C al registro A del PSG
	ld a,(08b1dh)		;87c8   ; periodo del ruido, si ha cambiado
	bit 7,a		;87cb   ; bit 7 de periodo del ruido, si ha cambiado?
	ret z			;87cd   ; sale de al_psg si es cero: periodo del ruido, si ha cambiado
	res 7,a		;87ce   ; quita el bit 7 de periodo del ruido, si ha cambiado
	ld (08b1dh),a		;87d0   ; guarda periodo del ruido, si ha cambiado
	ld c,a			;87d3   ; periodo del ruido, si ha cambiado, a C
	ld a,006h		;87d4   ; registro del PSG: 6
	call al_registro		;87d6   ; C al registro A del PSG
	ret			;87d9   ; fin de al_psg
lleva_canal:		; Un canal: la nota que suena, o la orden siguiente
	bit 7,(ix+000h)		;87da   ; sonando?
	jr nz,lleva_canal_1		;87de   ; si: adelante, a 0x87E5: que canal se esta llevando
	set 6,(ix+000h)		;87e0   ; pone la marca: en silencio
	ret			;87e4   ; fin de lleva_canal
lleva_canal_1:
	ld (08b1fh),a		;87e5   ; guarda que canal se esta llevando
	ld c,(ix+003h)		;87e8   ; cuadros de esta nota
	ld b,(ix+004h)		;87eb   ; cuadros de la nota, byte alto
	ld a,c			;87ee   ; cuadros de esta nota, a A
	or b			;87ef   ; cuadros de esta nota, junto con cuadros de la nota, byte alto
	jr z,lleva_canal_2		;87f0   ; si: adelante, a 0x8800: partitura acabada
	dec bc			;87f2   ; BC, al byte de antes
	ld (ix+003h),c		;87f3   ; guarda cuadros de esta nota
	ld (ix+004h),b		;87f6   ; guarda cuadros de la nota, byte alto
	call mueve_volumen		;87f9   ; un paso de la envolvente de volumen
	call mueve_tono		;87fc   ; un paso de la envolvente de tono
	ret			;87ff   ; fin de lleva_canal
lleva_canal_2:
	bit 0,(ix+000h)		;8800   ; partitura acabada?
	jr nz,lleva_canal_3		;8804   ; si: adelante, a 0x880B: quita la marca: partitura acabada
	call lee_partitura		;8806   ; la orden o la nota siguiente
	jr lleva_canal_2		;8809   ; atras, a 0x8800: partitura acabada
lleva_canal_3:
	res 0,(ix+000h)		;880b   ; quita la marca: partitura acabada
	ret			;880f   ; fin de lleva_canal
mueve_volumen:		; Un paso de la envolvente de volumen
	bit 1,(ix+000h)		;8810   ; envolvente de volumen acabada?
	ret nz			;8814   ; si: sale de mueve_volumen
	ld a,(ix+009h)		;8815   ; cuadros hasta el paso de volumen
	or a			;8818   ; cuadros hasta el paso de volumen: es cero?
	jr z,mueve_volumen_1		;8819   ; si: adelante, a 0x881F: cada cuantos cuadros, el volumen
	dec (ix+009h)		;881b   ; cuadros hasta el paso de volumen, uno menos
	ret			;881e   ; fin de mueve_volumen
mueve_volumen_1:
	ld a,(ix+00ah)		;881f   ; cada cuantos cuadros, el volumen
	ld (ix+009h),a		;8822   ; guarda cuadros hasta el paso de volumen
	ld l,(ix+007h)		;8825   ; por donde va la de volumen
	ld h,(ix+008h)		;8828   ; por donde va, byte alto
	ld a,080h		;882b
	cp (hl)			;882d
	jr nz,mueve_volumen_2		;882e   ; no: adelante, a 0x883A: pone la marca: envolvente de volumen acabada
	ld l,(ix+005h)		;8830   ; envolvente de volumen
	ld h,(ix+006h)		;8833   ; envolvente de volumen, byte alto
	cp (hl)			;8836
	ret z			;8837   ; sale de mueve_volumen si es igual
	jr mueve_volumen_3		;8838   ; adelante, a 0x8844: por donde va la de volumen
mueve_volumen_2:
	ld a,081h		;883a
	cp (hl)			;883c
	jr nz,mueve_volumen_3		;883d   ; no: adelante, a 0x8844: por donde va la de volumen
	set 1,(ix+000h)		;883f   ; pone la marca: envolvente de volumen acabada
	ret			;8843   ; fin de mueve_volumen
mueve_volumen_3:
	ld c,(hl)			;8844
	inc hl			;8845   ; HL al byte siguiente, para la proxima
	ld (ix+007h),l		;8846   ; guarda por donde va la de volumen
	ld (ix+008h),h		;8849   ; guarda por donde va, byte alto
	ld a,(ix+015h)		;884c   ; volumen
	add a,c			;884f   ; volumen + C
	ld c,a			;8850
	bit 7,a		;8851   ; bit 7 de A?
	jr z,mueve_volumen_4		;8853   ; no: adelante, a 0x8856: volumen
	xor a			;8855   ; A a cero, para volumen
mueve_volumen_4:
	ld (ix+015h),a		;8856   ; guarda volumen
	ret			;8859   ; fin de mueve_volumen
mueve_tono:		; Un paso de la envolvente de tono
	bit 2,(ix+000h)		;885a   ; envolvente de tono acabada?
	ret nz			;885e   ; si: sale de mueve_tono
	ld a,(ix+00fh)		;885f   ; cuadros hasta el paso de tono
	or a			;8862   ; cuadros hasta el paso de tono: es cero?
	jr z,mueve_tono_1		;8863   ; si: adelante, a 0x8869: cada cuantos cuadros, el tono
	dec (ix+00fh)		;8865   ; cuadros hasta el paso de tono, uno menos
	ret			;8868   ; fin de mueve_tono
mueve_tono_1:
	ld a,(ix+010h)		;8869   ; cada cuantos cuadros, el tono
	ld (ix+00fh),a		;886c   ; guarda cuadros hasta el paso de tono
	ld l,(ix+00dh)		;886f   ; por donde va la de tono
	ld h,(ix+00eh)		;8872   ; por donde va, byte alto
	ld a,080h		;8875
	cp (hl)			;8877
	jr nz,mueve_tono_2		;8878   ; no: adelante, a 0x8884: pone la marca: envolvente de tono acabada
	ld l,(ix+00bh)		;887a   ; envolvente de tono
	ld h,(ix+00ch)		;887d   ; envolvente de tono, byte alto
	cp (hl)			;8880
	ret z			;8881   ; sale de mueve_tono si es igual
	jr mueve_tono_3		;8882   ; adelante, a 0x888E: por donde va la de tono
mueve_tono_2:
	ld a,081h		;8884
	cp (hl)			;8886
	jr nz,mueve_tono_3		;8887   ; no: adelante, a 0x888E: por donde va la de tono
	set 2,(ix+000h)		;8889   ; pone la marca: envolvente de tono acabada
	ret			;888d   ; fin de mueve_tono
mueve_tono_3:
	ld c,(hl)			;888e
	inc hl			;888f   ; HL al byte siguiente, para la proxima
	ld (ix+00dh),l		;8890   ; guarda por donde va la de tono
	ld (ix+00eh),h		;8893   ; guarda por donde va, byte alto
	ld l,(ix+001h)		;8896   ; periodo
	ld h,(ix+002h)		;8899   ; periodo, byte alto
	ld b,000h		;889c   ; B a cero: solo cuenta C
	bit 7,c		;889e   ; bit 7 de C?
	jr z,mueve_tono_4		;88a0   ; no: adelante, a 0x88A3: periodo
	dec b			;88a2   ; B a cero: solo cuenta C - 1
mueve_tono_4:
	add hl,bc			;88a3   ; HL + BC
	ld (ix+001h),l		;88a4   ; guarda periodo
	ld (ix+002h),h		;88a7   ; guarda periodo, byte alto
	ret			;88aa   ; fin de mueve_tono
lee_partitura:		; La orden o la nota siguiente
	ld l,(ix+011h)		;88ab   ; la partitura
	ld h,(ix+012h)		;88ae   ; la partitura, byte alto
	ld e,(hl)			;88b1
	ld d,000h		;88b2
	bit 7,e		;88b4   ; bit 7 de E?
	jr nz,lee_partitura_1		;88b6   ; si: adelante, a 0x88BB: las rutinas de las quince ordenes
	dec hl			;88b8   ; HL, al byte de antes
	ld e,084h		;88b9
lee_partitura_1:
	res 7,e		;88bb   ; quita el bit 7 de E
	push hl			;88bd   ; guarda HL: hace falta para otra cosa (las rutinas de las quince ordenes)
	ld hl,0865ah		;88be   ; las rutinas de las quince ordenes de la partitura
	add hl,de			;88c1   ; las rutinas de las quince ordenes de la + DE
	ld e,(hl)			;88c2   ; E, byte bajo de las rutinas de las quince ordenes
	inc hl			;88c3   ; HL al byte siguiente de las rutinas de las quince ordenes
	ld d,(hl)			;88c4   ; D, byte alto de las rutinas de las quince ordenes
	ex de,hl			;88c5   ; HL pasa a DE: las rutinas de las quince ordenes
	jp (hl)			;88c6   ; salta a donde diga HL
orden_salta:		; La partitura sigue en otro sitio
	pop hl			;88c7   ; HL otra vez, como en 0x88BD
	inc hl			;88c8   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;88c9   ; E, byte bajo de la direccion leida
	inc hl			;88ca   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;88cb   ; D, byte alto: la partitura
	inc hl			;88cc   ; HL al byte siguiente, para la proxima
	ex de,hl			;88cd   ; HL pasa a DE, y al reves
	ld (ix+011h),l		;88ce   ; guarda la partitura
	ld (ix+012h),h		;88d1   ; guarda la partitura, byte alto
	jp guarda_vuelta		;88d4   ; guarda DE en la pila del canal
orden_periodo:		; Una nota con su periodo y su duracion
	pop hl			;88d7   ; saca HL, que se guardo antes de llegar aqui
	ld (ix+000h),081h		;88d8   ; marcas del canal: 0x81
	inc hl			;88dc   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;88dd
	inc hl			;88de   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;88df
	ld (ix+001h),e		;88e0   ; guarda periodo
	ld (ix+002h),d		;88e3   ; guarda periodo, byte alto
	inc hl			;88e6   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;88e7   ; E, byte bajo: cuadros de esta nota
	inc hl			;88e8   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;88e9   ; D, byte alto: cuadros de esta nota
	dec de			;88ea   ; DE, al byte de antes
	ld (ix+003h),e		;88eb   ; guarda cuadros de esta nota
	ld (ix+004h),d		;88ee   ; guarda cuadros de la nota, byte alto
	ld a,(ix+016h)		;88f1   ; volumen de cada nota
	bit 7,a		;88f4   ; bit 7 de volumen de cada nota?
	jr z,orden_periodo_1		;88f6   ; no: adelante, a 0x88F9: volumen
	xor a			;88f8   ; A a cero, para volumen
orden_periodo_1:
	ld (ix+015h),a		;88f9   ; guarda volumen
	ld e,(ix+005h)		;88fc   ; envolvente de volumen
	ld d,(ix+006h)		;88ff   ; envolvente de volumen, byte alto
	ld (ix+007h),e		;8902   ; guarda por donde va la de volumen
	ld (ix+008h),d		;8905   ; guarda por donde va, byte alto
	ld a,(ix+00ah)		;8908   ; cada cuantos cuadros, el volumen
	ld (ix+009h),a		;890b   ; guarda cuadros hasta el paso de volumen
	ld e,(ix+00bh)		;890e   ; envolvente de tono
	ld d,(ix+00ch)		;8911   ; envolvente de tono, byte alto
	ld (ix+00dh),e		;8914   ; guarda por donde va la de tono
	ld (ix+00eh),d		;8917   ; guarda por donde va, byte alto
	ld a,(ix+010h)		;891a   ; cada cuantos cuadros, el tono
	ld (ix+00fh),a		;891d   ; guarda cuadros hasta el paso de tono
	jp sigue_tras_orden		;8920   ; guarda por donde va la partitura
orden_ruido:		; El periodo del ruido
	pop hl			;8923   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8924   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8925   ; lee el byte que toca
	or 080h		;8926   ; A, con los bits de 0x80 puestos
	ld (08b1dh),a		;8928   ; guarda periodo del ruido, si ha cambiado
	jp sigue_tras_orden		;892b   ; guarda por donde va la partitura
orden_volumen:		; La envolvente de volumen, y su paso
	pop hl			;892e   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;892f   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8930   ; lee el byte que toca: cada cuantos cuadros, el volumen
	ld (ix+00ah),a		;8931   ; guarda cada cuantos cuadros, el volumen
	inc hl			;8934   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8935   ; E, byte bajo: envolvente de volumen
	inc hl			;8936   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8937   ; D, byte alto: envolvente de volumen
	ld (ix+005h),e		;8938   ; guarda envolvente de volumen
	ld (ix+006h),d		;893b   ; guarda envolvente de volumen, byte alto
	jp sigue_tras_orden		;893e   ; guarda por donde va la partitura
orden_tono:		; La envolvente de tono, y su paso
	pop hl			;8941   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8942   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8943   ; lee el byte que toca: cada cuantos cuadros, el tono
	ld (ix+010h),a		;8944   ; guarda cada cuantos cuadros, el tono
	inc hl			;8947   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8948   ; E, byte bajo: envolvente de tono
	inc hl			;8949   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;894a   ; D, byte alto: envolvente de tono
	ld (ix+00bh),e		;894b   ; guarda envolvente de tono
	ld (ix+00ch),d		;894e   ; guarda envolvente de tono, byte alto
	jp sigue_tras_orden		;8951   ; guarda por donde va la partitura
orden_sigue:		; La partitura sigue en la direccion que viene
	pop hl			;8954   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8955   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8956   ; E, byte bajo: la partitura
	inc hl			;8957   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8958   ; D, byte alto: la partitura
	ld (ix+011h),e		;8959   ; guarda la partitura
	ld (ix+012h),d		;895c   ; guarda la partitura, byte alto
	ret			;895f   ; fin de orden_sigue
orden_sale:		; Sale de la repeticion en la ultima vuelta
	call saca_cuenta		;8960   ; saca B de la pila del canal
	call saca_vuelta		;8963   ; saca DE de la pila del canal
	dec b			;8966
	jr z,orden_sigue		;8967   ; si: la partitura sigue en la direccion que viene
	inc b			;8969
	call guarda_vuelta		;896a   ; guarda DE en la pila del canal
	call guarda_cuenta		;896d   ; guarda B en la pila del canal
	pop hl			;8970   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8971   ; HL al byte siguiente, para la proxima
	inc hl			;8972   ; HL al byte siguiente, para la proxima
	jp sigue_tras_orden		;8973   ; guarda por donde va la partitura
orden_vuelve:		; Vuelve de un trozo; sin trozo, se acaba
	pop hl			;8976   ; saca HL, que se guardo antes de llegar aqui
	ld l,(ix+013h)		;8977   ; su pila
	ld h,(ix+014h)		;897a   ; su pila, byte alto
	ld e,(ix+017h)		;897d   ; fondo de su pila
	ld d,(ix+018h)		;8980   ; fondo de su pila, byte alto
	or a			;8983   ; sin acarreo, para restar bien
	sbc hl,de		;8984   ; HL - DE
	jr z,orden_vuelve_1		;8986   ; si: adelante, a 0x8992: marcas del canal: 1
	call saca_vuelta		;8988   ; saca DE de la pila del canal
	ld (ix+011h),e		;898b   ; guarda la partitura
	ld (ix+012h),d		;898e   ; guarda la partitura, byte alto
	ret			;8991   ; fin de orden_vuelve
orden_vuelve_1:
	ld (ix+000h),001h		;8992   ; marcas del canal: 1
	ld (ix+015h),000h		;8996   ; volumen, a cero
	ret			;899a   ; fin de orden_vuelve
orden_psg:		; Escribe en un registro del PSG
	pop hl			;899b   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;899c   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;899d   ; lee el byte que toca
	inc hl			;899e   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;899f   ; valor para al_registro
	push hl			;89a0   ; guarda HL mientras llama a al_registro
	call al_registro		;89a1   ; C al registro A del PSG
	jp orden_psg_1		;89a4   ; adelante, a 0x89A7: la partitura
orden_psg_1:
	pop hl			;89a7   ; HL otra vez: la partitura
sigue_tras_orden:		; Guarda por donde va la partitura
	inc hl			;89a8   ; HL al byte siguiente, para la proxima
	ld (ix+011h),l		;89a9   ; guarda la partitura
	ld (ix+012h),h		;89ac   ; guarda la partitura, byte alto
	ret			;89af   ; fin de sigue_tras_orden
guarda_vuelta:		; Guarda DE en la pila del canal
	ld l,(ix+013h)		;89b0   ; su pila
	ld h,(ix+014h)		;89b3   ; su pila, byte alto
	ld (hl),e			;89b6
	inc hl			;89b7   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;89b8
	inc hl			;89b9   ; HL al byte siguiente, para la proxima
	ld (ix+013h),l		;89ba   ; guarda su pila
	ld (ix+014h),h		;89bd   ; guarda su pila, byte alto
	ret			;89c0   ; fin de guarda_vuelta
saca_vuelta:		; Saca DE de la pila del canal
	ld l,(ix+013h)		;89c1   ; su pila
	ld h,(ix+014h)		;89c4   ; su pila, byte alto
	dec hl			;89c7   ; HL, al byte de antes
	ld d,(hl)			;89c8
	dec hl			;89c9   ; HL, al byte de antes
	ld e,(hl)			;89ca
	ld (ix+013h),l		;89cb   ; guarda su pila
	ld (ix+014h),h		;89ce   ; guarda su pila, byte alto
	ret			;89d1   ; fin de saca_vuelta
orden_repite:		; Empieza una repeticion de B vueltas
	pop hl			;89d2   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;89d3   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;89d4
	ex de,hl			;89d5   ; HL pasa a DE, y al reves
	call guarda_vuelta		;89d6   ; guarda DE en la pila del canal
	call guarda_cuenta		;89d9   ; guarda B en la pila del canal
	ex de,hl			;89dc   ; HL pasa a DE: B en la pila del canal
	jr sigue_tras_orden		;89dd   ; guarda por donde va la partitura
orden_otra_vez:		; Otra vuelta de la repeticion
	call saca_cuenta		;89df   ; saca B de la pila del canal
	call saca_vuelta		;89e2   ; saca DE de la pila del canal
	dec b			;89e5
	jr z,orden_psg_1		;89e6   ; si: atras, a 0x89A7: la partitura
	pop hl			;89e8   ; saca HL, que se guardo antes de llegar aqui
	ld l,e			;89e9
	ld h,d			;89ea
	push hl			;89eb   ; guarda HL: se saca mas adelante, en otra parte
	call guarda_vuelta		;89ec   ; guarda DE en la pila del canal
	call guarda_cuenta		;89ef   ; guarda B en la pila del canal
	jr orden_psg_1		;89f2   ; atras, a 0x89A7: la partitura
guarda_cuenta:		; Guarda B en la pila del canal
	ld l,(ix+013h)		;89f4   ; su pila
	ld h,(ix+014h)		;89f7   ; su pila, byte alto
	ld (hl),b			;89fa
	inc hl			;89fb   ; HL al byte siguiente, para la proxima
	jr saca_cuenta_1		;89fc   ; adelante, a 0x8A06: su pila
saca_cuenta:		; Saca B de la pila del canal
	ld l,(ix+013h)		;89fe   ; su pila
	ld h,(ix+014h)		;8a01   ; su pila, byte alto
	dec hl			;8a04   ; HL, al byte de antes
	ld b,(hl)			;8a05
saca_cuenta_1:
	ld (ix+013h),l		;8a06   ; guarda su pila
	ld (ix+014h),h		;8a09   ; guarda su pila, byte alto
	ret			;8a0c   ; fin de saca_cuenta
orden_con_ruido:		; Ruido en el canal
	ld hl,08b1eh		;8a0d   ; la mezcla del PSG
	ld a,(08b1fh)		;8a10   ; que canal se esta llevando
	cp 003h		;8a13   ; que canal se esta llevando: 3?
	jr nz,orden_con_ruido_1		;8a15   ; no: adelante, a 0x8A1C
	res 3,(hl)		;8a17   ; quita el bit 3 de la mezcla del PSG
	jp orden_psg_1		;8a19   ; atras, a 0x89A7: la partitura
orden_con_ruido_1:
	cp 002h		;8a1c   ; que canal se esta llevando: 2?
	jr nz,orden_con_ruido_2		;8a1e   ; no: adelante, a 0x8A25
	res 4,(hl)		;8a20   ; quita el bit 4 de la mezcla del PSG
	jp orden_psg_1		;8a22   ; atras, a 0x89A7: la partitura
orden_con_ruido_2:
	res 5,(hl)		;8a25   ; quita el bit 5 de la mezcla del PSG
	jp orden_psg_1		;8a27   ; atras, a 0x89A7: la partitura
orden_sin_volumen:		; El volumen con que empiezan las notas
	pop hl			;8a2a   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8a2b   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8a2c   ; lee el byte que toca: volumen de cada nota
	ld (ix+016h),a		;8a2d   ; guarda volumen de cada nota
	jp sigue_tras_orden		;8a30   ; guarda por donde va la partitura
orden_sin_ruido:		; Quita el ruido del canal
	ld hl,08b1eh		;8a33   ; la mezcla del PSG
	ld a,(08b1fh)		;8a36   ; que canal se esta llevando
	cp 003h		;8a39   ; que canal se esta llevando: 3?
	jr nz,orden_sin_ruido_1		;8a3b   ; no: adelante, a 0x8A42
	set 3,(hl)		;8a3d   ; pone el bit 3 de la mezcla del PSG
	jp orden_psg_1		;8a3f   ; atras, a 0x89A7: la partitura
orden_sin_ruido_1:
	cp 002h		;8a42   ; que canal se esta llevando: 2?
	jr nz,orden_sin_ruido_2		;8a44   ; no: adelante, a 0x8A4B
	set 4,(hl)		;8a46   ; pone el bit 4 de la mezcla del PSG
	jp orden_psg_1		;8a48   ; atras, a 0x89A7: la partitura
orden_sin_ruido_2:
	set 5,(hl)		;8a4b   ; pone el bit 5 de la mezcla del PSG
	jp orden_psg_1		;8a4d   ; atras, a 0x89A7: la partitura
orden_fin:		; Se acaba la partitura
	pop hl			;8a50   ; saca HL, que se guardo antes de llegar aqui
	ld (ix+000h),001h		;8a51   ; marcas del canal: 1
	ld (ix+015h),000h		;8a55   ; volumen, a cero
	ret			;8a59   ; fin de orden_fin

; ----------------------------------------------------------------------
; DATOS memoria: Las variables, las fichas y los mapas; en la cinta, 0xFF
;   0x8a5a..0x9b91  (4407 bytes)
DATA_memoria:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8a5a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8a6a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8a7a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8a8a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8a9a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8aaa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8aba  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8aca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ada  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8aea  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8afa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8b0a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8b1a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8b2a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8b3a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8b4a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8b5a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8b6a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8b7a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8b8a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8b9a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8baa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8bba  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8bca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8bda  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8bea  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8bfa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c0a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c1a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c2a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c3a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c4a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c5a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c6a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c7a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c8a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c9a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8caa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8cba  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8cca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8cda  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8cea  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8cfa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d0a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d1a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d2a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d3a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d4a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d5a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d6a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d7a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d8a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d9a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8daa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8dba  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8dca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8dda  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8dea  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8dfa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e0a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e1a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e2a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e3a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e4a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e5a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e6a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e7a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e8a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e9a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8eaa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8eba  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8eca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8eda  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8eea  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8efa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f0a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f1a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f2a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f3a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f4a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f5a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f6a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f7a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f8a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f9a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8faa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8fba  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8fca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8fda  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8fea  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ffa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 900a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 901a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 902a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 903a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 904a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 905a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 906a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 907a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 908a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 909a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90aa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90ba  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90ca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90da  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90ea  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90fa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 910a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 911a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 912a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 913a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 914a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 915a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 916a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 917a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 918a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 919a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91aa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91ba  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91ca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91da  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91ea  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91fa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 920a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 921a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 922a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 923a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 924a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 925a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 926a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 927a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 928a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 929a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92aa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92ba  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92ca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92da  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92ea  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92fa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 930a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 931a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 932a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 933a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 934a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 935a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 936a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 937a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 938a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 939a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93aa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93ba  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93ca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93da  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93ea  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93fa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 940a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 941a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 942a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 943a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 944a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 945a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 946a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 947a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 948a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 949a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94aa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94ba  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94ca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94da  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94ea  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94fa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 950a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 951a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 952a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 953a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 954a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 955a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 956a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 957a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 958a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 959a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95aa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95ba  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95ca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95da  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95ea  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95fa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 960a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 961a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 962a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 963a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 964a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 965a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 966a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 967a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 968a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 969a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96aa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96ba  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96ca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96da  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96ea  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96fa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 970a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 971a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 972a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 973a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 974a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 975a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 976a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 977a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 978a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 979a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97aa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97ba  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97ca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97da  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97ea  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97fa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 980a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 981a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 982a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 983a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 984a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 985a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 986a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 987a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 988a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 989a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98aa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98ba  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98ca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98da  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98ea  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98fa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 990a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 991a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 992a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 993a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 994a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 995a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 996a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 997a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 998a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 999a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99aa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99ba  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99ca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99da  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99ea  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99fa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a0a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a1a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a2a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a3a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a4a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a5a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a6a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a7a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a8a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a9a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9aaa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9aba  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9aca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ada  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9aea  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9afa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b0a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b1a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b2a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b3a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b4a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b5a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b6a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b7a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b8a

; ----------------------------------------------------------------------
; DATOS dibujos_marcador: Las losetas del marcador: dibujo y color, 16 bytes
;   cada una
;   0x9b91..0xa221  (1680 bytes)
DATA_dibujos_marcador:
	defb 0ffh,001h,007h,03fh,020h,00fh,07bh,003h,001h,0a0h,0a0h,0a0h,00ah,0a0h,0a0h,0a0h	; 9b91  ...? .{.........
	defb 05bh,0ffh,0ffh,002h,030h,043h,00fh,068h,0a0h,0a1h,0a1h,00ah,00ah,00ah,00ah,0a0h	; 9ba1  [...0C.h........
	defb 001h,07fh,0ffh,011h,050h,067h,054h,0ffh,00ah,0a0h,0a1h,00ah,00ah,0a0h,0a0h,001h	; 9bb1  ....PgT.........
	defb 040h,07fh,07fh,03fh,040h,05fh,0ffh,0ffh,0a0h,00ah,00ah,00ah,0a0h,00ah,001h,001h	; 9bc1  @..?@_..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,001h,001h,001h,001h,001h,001h,001h,001h	; 9bd1  ................
	defb 0ffh,0ffh,0ffh,0ffh,007h,01fh,03fh,03fh,001h,001h,001h,001h,090h,090h,090h,090h	; 9be1  ......??........
	defb 0ffh,0ffh,018h,070h,03fh,07fh,04fh,03fh,001h,001h,090h,090h,009h,009h,009h,009h	; 9bf1  ...p?.O?........
	defb 0ffh,01eh,033h,033h,033h,01eh,0ffh,0ffh,081h,0f8h,0f8h,0f8h,0f8h,0f8h,081h,081h	; 9c01  ..333...........
	defb 0ffh,01eh,033h,033h,03eh,010h,0ffh,0ffh,081h,0f8h,0f8h,0f8h,0f8h,0f8h,081h,081h	; 9c11  ..33>...........
	defb 0ffh,01eh,030h,03ch,030h,01eh,0ffh,0ffh,081h,0f8h,0f8h,0f8h,0f8h,0f8h,081h,081h	; 9c21  ..0<0...........
	defb 0ffh,01ch,032h,032h,03ch,012h,0ffh,0ffh,081h,0f8h,0f8h,0f8h,0f8h,0f8h,081h,081h	; 9c31  ..22<...........
	defb 0ffh,00ch,012h,033h,03fh,012h,0ffh,0ffh,081h,0f8h,0f8h,0f8h,0f8h,0f8h,081h,081h	; 9c41  ...3?...........
	defb 03fh,03ch,03bh,03ch,03fh,038h,03fh,03fh,008h,008h,008h,008h,008h,008h,008h,008h	; 9c51  ?<;<?8??........
	defb 0ffh,073h,012h,012h,06dh,00ch,0ffh,0ffh,001h,008h,080h,080h,008h,080h,001h,001h	; 9c61  .s..m...........
	defb 004h,07fh,07bh,01bh,07bh,07bh,0ffh,0ffh,080h,080h,008h,008h,008h,008h,001h,001h	; 9c71  ..{.{{..........
	defb 0ffh,0ffh,0ffh,0ffh,001h,002h,00ch,010h,001h,001h,001h,001h,060h,060h,060h,060h	; 9c81  ............````
	defb 0ffh,0ffh,040h,07fh,0ffh,0ffh,0ffh,0ffh,001h,001h,060h,006h,001h,001h,001h,001h	; 9c91  ..@.......`.....
	defb 003h,003h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,060h,060h,060h,001h,001h,001h,001h,001h	; 9ca1  ........```.....
	defb 0ffh,07fh,03fh,01fh,060h,070h,030h,038h,001h,006h,006h,006h,060h,060h,060h,060h	; 9cb1  ..?.`p08....````
	defb 0ffh,0ffh,078h,044h,044h,078h,040h,040h,001h,001h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; 9cc1  ..xDDx@@........
	defb 0ffh,0ffh,077h,077h,077h,077h,077h,070h,001h,001h,00ch,00ch,00ch,00ch,00ch,0c0h	; 9cd1  ..wwwwwp........
	defb 0ffh,0ffh,077h,037h,057h,067h,077h,077h,001h,001h,00ch,00ch,00ch,00ch,00ch,00ch	; 9ce1  ..w7Wgww........
	defb 0ffh,0ffh,007h,020h,020h,020h,020h,020h,001h,001h,00ch,0c0h,0c0h,0c0h,0c0h,0c0h	; 9cf1  ...     ........
	defb 0ffh,0ffh,070h,077h,077h,077h,077h,070h,001h,001h,0c0h,00ch,00ch,00ch,00ch,0c0h	; 9d01  ..pwwwwp........
	defb 0ffh,0ffh,060h,06fh,07fh,060h,010h,01fh,001h,001h,0c0h,00ch,00ch,0c0h,0c0h,00ch	; 9d11  ..`o.`..........
	defb 047h,02fh,00bh,002h,02eh,005h,0ffh,0ffh,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,001h,001h	; 9d21  G/..............
	defb 013h,076h,008h,008h,024h,049h,053h,001h,00ah,0a0h,00ah,00ah,00ah,00ah,0a0h,0a0h	; 9d31  .v..$IS.........
	defb 072h,00eh,024h,07ch,009h,03ch,07eh,07eh,090h,009h,009h,009h,009h,009h,009h,090h	; 9d41  r.$|.<~~........
	defb 07fh,07fh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,009h,009h,001h,001h,001h,009h,001h,001h	; 9d51  ................
	defb 0ffh,003h,026h,03bh,07dh,003h,019h,021h,001h,070h,070h,070h,070h,007h,007h,007h	; 9d61  ..&;}..!.pppp...
	defb 031h,008h,00bh,028h,01fh,03fh,040h,0ffh,007h,007h,007h,070h,007h,007h,070h,001h	; 9d71  1..(.?@....p..p.
	defb 07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,009h,001h,001h,001h,001h,001h,001h,001h	; 9d81  ................
	defb 0ffh,0ffh,0ffh,001h,001h,0ffh,0ffh,0ffh,001h,001h,001h,050h,050h,001h,001h,001h	; 9d91  ...........PP...
	defb 0ffh,0ffh,03fh,060h,058h,030h,00ah,007h,001h,001h,005h,050h,005h,005h,050h,050h	; 9da1  ..?`X0.....P..PP
	defb 0ffh,0ffh,0ffh,0ffh,001h,0ffh,054h,003h,001h,001h,001h,001h,005h,051h,005h,005h	; 9db1  ......T......Q..
	defb 00eh,03fh,073h,010h,003h,03ch,03ch,03eh,050h,050h,050h,005h,005h,005h,050h,005h	; 9dc1  .?s..<<>PPP...P.
	defb 0ffh,07fh,03fh,019h,02fh,02ch,027h,03ch,001h,005h,005h,005h,050h,005h,050h,005h	; 9dd1  ..?./,'<....P.P.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,055h,0ffh,011h,001h,001h,001h,061h,061h,060h,061h,060h	; 9de1  .....U.....aa`a`
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,055h,0ffh,06fh,001h,001h,001h,061h,061h,060h,061h,060h	; 9df1  .....U.o...aa`a`
	defb 020h,040h,07fh,03fh,0ffh,0ffh,0ffh,07fh,060h,060h,006h,006h,061h,061h,001h,060h	; 9e01   @.?....``..aa.`
	defb 0ffh,0ffh,0ffh,0ffh,03fh,0ffh,0ffh,0ffh,001h,001h,001h,001h,006h,061h,001h,061h	; 9e11  ....?........a.a
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,001h,001h,001h,001h,001h,061h,001h,061h	; 9e21  .............a.a
	defb 038h,018h,01ch,00ch,00ch,001h,007h,0ffh,060h,060h,060h,060h,060h,006h,060h,061h	; 9e31  8.......`````.`a
	defb 0ffh,0ffh,0ffh,0ffh,003h,0ffh,0ffh,0ffh,001h,001h,001h,001h,070h,001h,071h,001h	; 9e41  ............p.q.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,00fh,001h,003h,001h,001h,001h,001h,001h,007h,007h,007h	; 9e51  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,001h,001h,001h,001h,001h,001h,001h,001h,040h	; 9e61  ...............@
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,001h,001h,001h,001h,001h,001h,001h,041h	; 9e71  ...............A
	defb 0ffh,002h,002h,00ah,007h,002h,0ffh,0ffh,001h,040h,040h,040h,040h,040h,001h,041h	; 9e81  .........@@@@@.A
	defb 0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,001h,001h,001h,004h,001h,001h,001h,041h	; 9e91  ...............A
	defb 0ffh,004h,004h,015h,00eh,004h,0ffh,0ffh,001h,040h,040h,040h,040h,040h,001h,041h	; 9ea1  .........@@@@@.A
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,001h,001h,001h,001h,001h,001h,001h,004h	; 9eb1  ................
	defb 00dh,046h,022h,022h,022h,042h,004h,00ch,007h,007h,007h,007h,007h,007h,007h,007h	; 9ec1  .F"""B..........
	defb 0ffh,0ffh,00fh,003h,021h,07eh,07bh,07dh,001h,001h,007h,007h,007h,070h,070h,070h	; 9ed1  ....!~{}.....ppp
	defb 05bh,013h,048h,05eh,0ffh,068h,038h,010h,0a0h,00ah,00ah,0a0h,001h,0a0h,0a0h,0a0h	; 9ee1  [.H^.h8.........
	defb 00fh,01bh,036h,036h,061h,023h,03fh,01fh,070h,070h,070h,070h,007h,007h,007h,007h	; 9ef1  ..66a#?.pppp....
	defb 07ch,070h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,070h,070h,007h,001h,001h,001h,001h,001h	; 9f01  |p......pp......
	defb 0ffh,001h,00fh,01fh,03fh,07fh,07fh,07fh,001h,060h,060h,060h,060h,060h,060h,060h	; 9f11  ....?....```````
	defb 0ffh,0ffh,001h,00fh,07ch,079h,03fh,01fh,061h,061h,086h,086h,086h,086h,086h,086h	; 9f21  ....|y?.aa......
	defb 0ffh,0ffh,01fh,007h,07fh,003h,01fh,0ffh,061h,061h,068h,068h,086h,068h,068h,061h	; 9f31  ........aahh.hha
	defb 0ffh,0ffh,07ch,03ch,00ch,070h,0ffh,0ffh,001h,061h,006h,060h,006h,006h,061h,061h	; 9f41  ..|<.p...a.`..aa
	defb 0ffh,03ch,03ch,03fh,0ffh,0ffh,03eh,022h,001h,060h,006h,060h,061h,061h,006h,060h	; 9f51  .<<?..>".`.`aa.`
	defb 0ffh,05fh,0ffh,00fh,0ffh,07fh,0ffh,001h,001h,060h,061h,006h,061h,006h,001h,060h	; 9f61  ._.......`a.a..`
	defb 00fh,0ffh,03fh,03fh,0ffh,0ffh,0ffh,0ffh,060h,061h,006h,060h,061h,001h,001h,061h	; 9f71  ..??....`a.`a..a
	defb 04ch,04eh,0ffh,0ffh,007h,0ffh,0ffh,0ffh,006h,006h,001h,061h,006h,001h,001h,061h	; 9f81  LN.........a...a
	defb 06fh,027h,0ffh,0ffh,0ffh,001h,0ffh,07fh,060h,060h,001h,061h,001h,060h,001h,006h	; 9f91  o'......``.a.`..
	defb 07fh,0ffh,0ffh,0ffh,0ffh,07fh,040h,020h,060h,001h,061h,061h,001h,006h,060h,060h	; 9fa1  ......@ `.aa..``
	defb 03fh,03fh,0ffh,03fh,0ffh,0ffh,0ffh,0ffh,006h,060h,061h,006h,001h,001h,001h,001h	; 9fb1  ??.?.....`a.....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,001h,061h,061h,001h,001h,001h,001h,001h	; 9fc1  .........aa.....
	defb 0ffh,0ffh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,001h,061h,006h,001h,001h,001h,001h,001h	; 9fd1  ..?......a......
	defb 007h,001h,00ch,00ch,01ch,018h,038h,038h,060h,006h,060h,060h,060h,060h,060h,060h	; 9fe1  ......88`.``````
	defb 003h,00fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,0f0h,001h,001h,001h,001h,001h,001h	; 9ff1  ................
	defb 00fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,00fh,001h,001h,001h,001h,001h,001h,001h	; a001  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,040h,040h,040h,040h,040h,040h,040h,040h	; a011  ........@@@@@@@@
	defb 000h,01eh,021h,021h,000h,042h,042h,03ch,082h,082h,082h,082h,082h,082h,082h,082h	; a021  ..!!.BB<........
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; a031  @@@@@@@@@@@@@@@@
	defb 006h,01eh,01eh,01dh,01fh,00fh,007h,003h,070h,070h,070h,070h,070h,070h,070h,070h	; a041  ........pppppppp
	defb 001h,0ffh,010h,008h,008h,008h,010h,0ffh,007h,071h,007h,007h,007h,007h,007h,071h	; a051  .........q.....q
	defb 041h,04eh,046h,026h,026h,026h,004h,004h,070h,007h,007h,007h,007h,007h,007h,007h	; a061  ANF&&&..p.......
	defb 070h,04fh,04fh,04fh,04fh,04fh,060h,01fh,070h,007h,007h,007h,007h,007h,070h,007h	; a071  pOOOOO`.p.....p.
	defb 07fh,07fh,03fh,03fh,01fh,00fh,00fh,007h,060h,060h,060h,060h,060h,060h,060h,060h	; a081  ..??....````````
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,001h,007h,01fh,061h,061h,061h,061h,061h,006h,006h,006h	; a091  ........aaaaa...
	defb 0ffh,0ffh,0ffh,007h,03fh,0ffh,0ffh,0ffh,061h,061h,061h,006h,006h,001h,001h,001h	; a0a1  ....?...aaa.....
	defb 00fh,037h,004h,003h,0ffh,0ffh,0ffh,0ffh,006h,006h,060h,060h,001h,001h,001h,001h	; a0b1  .7........``....
	defb 042h,044h,018h,01fh,0ffh,0ffh,0ffh,0ffh,060h,060h,060h,006h,001h,001h,001h,001h	; a0c1  BD......```.....
	defb 002h,002h,002h,002h,002h,002h,002h,002h,060h,060h,060h,060h,060h,060h,060h,060h	; a0d1  ........````````
	defb 040h,040h,040h,040h,040h,040h,040h,040h,060h,060h,060h,060h,060h,060h,060h,060h	; a0e1  @@@@@@@@````````
	defb 010h,00ch,002h,001h,0ffh,0ffh,0ffh,0ffh,060h,060h,060h,060h,001h,001h,001h,001h	; a0f1  ........````....
	defb 0ffh,0ffh,0ffh,0ffh,07fh,040h,0ffh,0ffh,001h,001h,001h,001h,006h,060h,001h,001h	; a101  .....@.......`..
	defb 0ffh,0ffh,0ffh,0ffh,001h,003h,003h,002h,001h,001h,001h,001h,060h,060h,060h,060h	; a111  ............````
	defb 030h,070h,060h,01fh,03fh,07fh,0ffh,0ffh,060h,060h,060h,006h,006h,006h,001h,001h	; a121  0p`.?...```.....
	defb 001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,040h,001h,001h,001h,001h,001h,001h,001h	; a131  ........@.......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,041h,001h,001h,001h,001h,001h,001h,001h	; a141  ........A.......
	defb 07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,004h,001h,001h,001h,001h,001h,001h,001h	; a151  ................
	defb 0ffh,003h,01fh,06fh,007h,03dh,001h,023h,001h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; a161  ...o.=.#........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,001h,001h,001h,001h,001h,001h,001h,001h	; a171  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,001h,001h,001h,001h,001h,001h,001h,001h	; a181  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,001h,001h,001h,001h,001h,001h,001h,001h	; a191  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,001h,001h,001h,001h,001h,001h,001h,001h	; a1a1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,001h,001h,001h,001h,001h,001h,001h,001h	; a1b1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,001h,001h,001h,001h,001h,001h,001h,001h	; a1c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,001h,001h,001h,001h,001h,001h,001h,001h	; a1d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,001h,001h,001h,001h,001h,001h,001h,001h	; a1e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,001h,001h,001h,001h,001h,001h,001h,001h	; a1f1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,001h,001h,001h,001h,001h,001h,001h,001h	; a201  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,001h,001h,001h,001h,001h,001h,001h,001h	; a211  ................

; ----------------------------------------------------------------------
; DATOS marcador: El marcador: que loseta va en cada celda
;   0xa221..0xa2a1  (128 bytes)
DATA_marcador:
	defb 000h,001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,004h	; a221  ................
	defb 004h,00fh,010h,004h,011h,012h,004h,004h,004h,013h,014h,015h,016h,017h,018h,004h	; a231  ................
	defb 019h,01ah,01bh,01ch,01dh,01eh,01fh,004h,004h,004h,020h,021h,022h,023h,024h,025h	; a241  .......... !"#$%
	defb 026h,027h,028h,029h,029h,02ah,02bh,02ch,02dh,02eh,02fh,030h,031h,02eh,02eh,032h	; a251  &'())*+,-./01..2
	defb 033h,034h,035h,036h,037h,02eh,02eh,032h,038h,039h,03ah,03bh,03ch,03dh,03eh,03fh	; a261  34567..289:;<=>?
	defb 040h,041h,042h,043h,044h,045h,046h,047h,048h,049h,049h,049h,049h,049h,049h,04ah	; a271  @ABCDEFGHIIIIIIJ
	defb 04bh,04ch,04dh,04eh,048h,049h,049h,04ah,04fh,050h,051h,052h,053h,054h,049h,049h	; a281  KLMNHIIJOPQRSTII
	defb 055h,056h,057h,004h,058h,059h,004h,004h,05ah,05bh,05bh,05bh,05bh,05bh,05bh,05ch	; a291  UVW.XY..Z[[[[[[\

; ----------------------------------------------------------------------
; DATOS cuadro: Hasta aqui llega la cinta; el cuadro se monta en 0xB000
;   0xa2a1..0xb000  (3423 bytes)
DATA_cuadro:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2a1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2b1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2f1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a301  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a311  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a321  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a331  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a341  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a351  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a361  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a371  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a381  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a391  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3a1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3b1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3f1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a401  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a411  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a421  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a431  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a441  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a451  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a461  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a471  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a481  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a491  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4a1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4b1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4f1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a501  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a511  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a521  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a531  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a541  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a551  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a561  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a571  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a581  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a591  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5a1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5b1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5f1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a601  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a611  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a621  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a631  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a641  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a651  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a661  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a671  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a681  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a691  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6a1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6b1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6f1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a701  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a711  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a721  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a731  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a741  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a751  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a761  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a771  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a781  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a791  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7a1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7b1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7f1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a801  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a811  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a821  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a831  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a841  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a851  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a861  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a871  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a881  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a891  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8a1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8b1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8f1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a901  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a911  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a921  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a931  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a941  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a951  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a961  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a971  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a981  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a991  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9a1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9b1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9f1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa01  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa11  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa21  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa31  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa41  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa51  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa61  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa71  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa81  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa91  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aaa1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aab1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aac1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aad1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aae1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aaf1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab01  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab11  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab21  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab31  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab41  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab51  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab61  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab71  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab81  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab91  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aba1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abb1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abc1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abd1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abe1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abf1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac01  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac11  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac21  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac31  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac41  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac51  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac61  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac71  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac81  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac91  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aca1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acb1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acc1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acd1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ace1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acf1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad01  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad11  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad21  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad31  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad41  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad51  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad61  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad71  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad81  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad91  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ada1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; adb1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; adc1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; add1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ade1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; adf1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae01  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae11  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae21  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae31  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae41  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae51  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae61  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae71  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae81  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae91  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aea1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aeb1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aec1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aed1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aee1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aef1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af01  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af11  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af21  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af31  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af41  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af51  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af61  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af71  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af81  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af91  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afa1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afb1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afc1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afd1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afe1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aff1  ...............
