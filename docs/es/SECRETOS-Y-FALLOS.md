# Secretos y fallos

## AMOR

Detrás de las cifras del marcador, en la memoria, hay una palabra escrita que el juego no enseña nunca: **AMOR** (0xCD8C de `juego.asm`). Quién la puso ahí, y por quién, la cinta no lo cuenta.

Le dura poco. Al empezar la partida, el juego borra un byte de más y **se come la A**. Después, cada vez que el marcador se pasa de la cuenta, le va restando a la M.

## 255 vidas, y no hay manera

El programa guarda un truco para jugar con **255 vidas**, y también una pausa y una tecla para abandonar. En el MSX **no se llega nunca**: la partida pregunta por tres teclas del Spectrum, y en su lugar alguien puso un número fijo que siempre dice «no hay ninguna pulsada» (0xCAE7). Cambiando ese número, el truco funciona.

## A la mujer no la asaltan casi nunca

![el atraco que no pasa](../imagenes/mujer_asaltada.gif)

*Forzado por nosotros.*

Está dibujada con las manos en alto y con el bandolero detrás, igual que el hombre. Pero **el azar no lo deja salir**: cada número «al azar» del juego está atado al anterior, y cuando sale la mujer el siguiente siempre dice que no (0xD8B0). En unas 1.500 mujeres, ni una vez.

## Los duelos tendrían que ir a más

Hay una cuenta de duelos ganados que los hace más rápidos, hasta el 32. **Nadie escribe en ella**, así que todos van como el primero (0xC3C0). Con el número puesto a mano, se aceleran.

## Una puerta para trucos

Antes de empezar, el juego mira si alguien le ha dejado **una lista de cambios** en un rincón de la memoria, y si está, los hace (0x0320 de `arranque.asm`). Esta cinta no deja nada ahí. Para qué era es una suposición: vidas infinitas y cosas así.

## Y pequeñeces

- Con las tres puertas cerradas, la que se va a abrir es **siempre la misma**.
- Empezando por la fase 3 con la N se juega algo más deprisa que llegando a ella.
- La bomba debería llenar de colores las puertas. Los escribe donde estaba la pantalla del Spectrum, y en el MSX no se ve nada: solo parpadea el borde.
- Si la cinta falla al cargar, el juego arranca igual.
