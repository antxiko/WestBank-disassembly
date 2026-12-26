# El sonido

**No hay música, y el juego no usa el chip de sonido.** Todo sale del chasquido de las teclas, encendido y apagado muy deprisa. Los MP3 salen de ejecutar cada rutina y apuntar cuándo cambia (`tools/sonidos.py`): no están grabados de un MSX.

| | |
|---|---|
| El disparo a la izquierda (0x6504 de `juego.asm`) | <audio controls src="../audio/disparo_izquierda.mp3"></audio> |
| El disparo al centro, y los del duelo (0x6500) | <audio controls src="../audio/disparo_centro.mp3"></audio> |
| El disparo a la derecha (0x6502) | <audio controls src="../audio/disparo_derecha.mp3"></audio> |
| Entra dinero (0xF960) | <audio controls src="../audio/dinero.mp3"></audio> |
| Cada letra del nombre (0xFB62) | <audio controls src="../audio/tecla.mp3"></audio> |

Los tres disparos son casi iguales: duran unas centésimas.
