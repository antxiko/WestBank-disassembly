# Por dentro

## Rehacer la cinta

La cinta no se distribuye. Con la tuya en la raíz como `westbank.cas` (65.470 bytes, sha1 `26e4da889c06c27d0127ae1185a556f9e7fa6092`):

    make              # trazado, listados, la cinta montada byte a byte y comprobaciones
    make test         # las pruebas del listado
    make test_juego   # las pruebas del juego (necesitan gcc y una BIOS de MSX)
    make imagenes     # las imágenes (necesita PIL)
    make gif          # las escenas
    make sonidos      # los MP3 (necesita lameenc)
    make coteja       # lo dibujado contra lo ejecutado
    make web          # las páginas, con Jekyll

`make verify` reensambla los cinco listados, vuelve a montar la cinta con ellos y la compara entera con la original.

## Las cifras

| | |
|---|---|
| bytes en los cinco listados | 65.084 |
| de ellos, código | 9.924 |
| y datos, con nombre | 55.160 |
| bytes sin identificar | 0 |
| instrucciones | 5.112 |
| instrucciones comentadas | 2.587 (50,6 %) |
| rutinas y etiquetas | 564 |

No se ha probado en un MSX de verdad.

## Los listados

| | Qué es |
|---|---|
| `cargador.asm` | pone RAM en toda la memoria y lee la cinta |
| `portada.asm` | la pantalla de carga |
| `arranque.asm` | sube el juego a su sitio |
| `msx.asm` | lo propio del MSX: la pantalla, el teclado y el joystick |
| `juego.asm` | el juego |

| En `juego.asm` | |
|---|---|
| `elige_fase` (0x6380) | elegir la fase |
| `duelo` (0xC3C0) | el duelo |
| `vida_extra` (0xC628) | la vida extra |
| `estrella` (0xC720) | la estrella |
| `mas_rapido` (0xC941) | cada fase, más deprisa |
| `vuelta` (0xCAE7) | una vuelta de la partida |
| `marca_dinero` (0xCC9B) | apuntar el dinero |
| `mata_inocente` (0xCD1B) | matar a un inocente |
| `toca_abrir` (0xCE21) | cuándo se abre una puerta |
| `dispara` (0xD307) | un disparo |
| `cliente_5` (0xD524) | el cliente, con las manos en alto |
| `numero_al_azar` (0xD8B0) | el azar |
| `escribe_nombre` (0xFB26) | escribir el nombre |
| `truco` (0xFD80) | las 255 vidas |
| `menu` (0xFE00) | el menú |

## Un Spectrum con una capa de MSX debajo

**El juego entero sigue pensando que está en un Spectrum.** Dibuja en las direcciones de su pantalla y con sus colores, y una pieza aparte, `msx.asm`, se lo traduce todo al MSX. Hasta el zumbador es el de la ROM del Spectrum, en su misma dirección. Entre los huecos quedan las variables y la pila de uno.

- **Ocupa los 64 KB**, de punta a punta, y no usa la BIOS para nada una vez cargado. La cinta se lee cambiando de memoria en cada byte.
- **Las puertas corren sin mover ni un dibujo**: se cambia la tabla que dice qué va en cada casilla. El suelo va al doble que ellas.
- **Las figuras son 40**, de un solo color. La puerta se pinta encima, con más o menos columnas según lo abierta que esté.
- No hay sprites.
