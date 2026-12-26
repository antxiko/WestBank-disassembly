# The sound

**There is no music, and the game does not use the sound chip.** Everything comes from the key click, switched on and off very fast. The MP3s come from running each routine and noting when it changes (`tools/sonidos.py`): they are not recorded from an MSX.

| | |
|---|---|
| The shot to the left (0x6504 in `juego.asm`) | <audio controls src="audio/disparo_izquierda.mp3"></audio> |
| The shot to the centre, and those of the duel (0x6500) | <audio controls src="audio/disparo_centro.mp3"></audio> |
| The shot to the right (0x6502) | <audio controls src="audio/disparo_derecha.mp3"></audio> |
| Money comes in (0xF960) | <audio controls src="audio/dinero.mp3"></audio> |
| Each letter of the name (0xFB62) | <audio controls src="audio/tecla.mp3"></audio> |

The three shots are almost the same: they last a few hundredths of a second.
