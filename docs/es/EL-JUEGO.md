# El juego

![la pantalla de carga](../imagenes/pantalla_de_carga.png)

*La pantalla de carga (0x891C de `portada.asm`). Firmada, SNATCHO.*

Un banco del Oeste con doce puertas. Se ven tres a la vez; se abren solas y sale gente. **Unos traen dinero y otros vienen a robar.** Hay que dejar pasar el dinero y tirar solo a quien toca, y a tiempo.

![el menú](../imagenes/menu.gif)

## Las teclas

| | Teclado | Joystick |
|---|---|---|
| Disparar a la izquierda, al centro o a la derecha | 1, 2 y 3 | botón con la palanca hacia ese lado |
| Ir a las puertas de al lado | O y P, o las flechas | izquierda y derecha |

Solo se puede cambiar de puertas **con las tres cerradas**. No hay pausa.

![cambiar de puertas](../imagenes/correr_puertas.gif)

## Cómo se pasa

- **La fase** se acaba cuando las doce casillas de arriba tienen dinero. Después viene un duelo.
- **Nueve fases son un día.** El juego no tiene final: sigue hasta perder las vidas.
- Se empieza con tres vidas y no se pasa de cinco. Si se pierde una, el dinero que ya había entrado se queda.
- Se pierde una vida si disparan, si se mata a quien no debe, con la bomba y en el duelo.
- **Cada fase va más deprisa**, hasta la 23. Al bandolero, que en la primera tarda 1,6 segundos en tirar, le bastan 0,65.

![empezar](../imagenes/empezar.gif)

![la última puerta](../imagenes/ultima_puerta.gif)

## Elegir la fase

Con la **N** del menú se empieza por la fase 1, la 3 o la 6, tirando a uno de los tres.

![la fase 1](../imagenes/elegir_fase_1.gif)

![la 3](../imagenes/elegir_fase_3.gif)

![la 6](../imagenes/elegir_fase_6.gif)

## El duelo

![el duelo](../imagenes/duelo_puntos.gif)

Tres pistoleros. Hay que esperar a que saquen: **quien tira antes de tiempo pierde una vida**.

![antes de tiempo](../imagenes/duelo_antes_de_tiempo.gif)

![tarde](../imagenes/duelo_perdido.gif)

**El truco:** hay medio segundo, mientras sacan la pistola, en que el juego no mira el disparo pero **lo deja apuntado**. Quien dispara ahí acierta en el primer instante posible: **vida extra** con el primero y 900 puntos con los demás (0xC5F6 de `juego.asm`).

![vida extra](../imagenes/duelo_vida_extra.gif)

## La estrella

![la estrella](../imagenes/estrella_de_sheriff.gif)

*«Esta estrella te acredita como sheriff honorario de Soft City. Ahora cumple con tu deber.» Sale una sola vez, al acabar la fase 18.*

*Casi todos los GIF de esta web están preparados escribiendo en la memoria quién sale por la puerta. No hay ninguna fase jugada entera.*
