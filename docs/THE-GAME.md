# The game

![the loading screen](imagenes/pantalla_de_carga.png)

*The loading screen (0x891C in `portada.asm`). Signed SNATCHO.*

A bank out West with twelve doors. Three are seen at a time; they open by themselves and people come out. **Some bring money and others come to rob.** You have to let the money through and shoot only the right ones, and in time.

![the menu](imagenes/menu.gif)

*PLAY, KEYBOARD, JOYSTICK, LEVEL.*

## The keys

| | Keyboard | Joystick |
|---|---|---|
| Shoot left, centre or right | 1, 2 and 3 | button with the stick to that side |
| Go to the doors beside | O and P, or the arrows | left and right |

You can only move to other doors **with all three shut**. There is no pause.

![moving to other doors](imagenes/correr_puertas.gif)

## How you get through

- **The stage** ends when the twelve boxes at the top have money. Then comes a duel.
- **Nine stages make a day.** The game has no end: it goes on until the lives run out.
- You start with three lives and never have more than five. If you lose one, the money already in stays.
- You lose a life if they shoot you, if you kill the wrong person, with the bomb and in the duel.
- **Each stage goes faster**, up to the 23rd. The bandit, who takes 1.6 seconds to shoot in the first, needs only 0.65.

![starting](imagenes/empezar.gif)

![the last door](imagenes/ultima_puerta.gif)

## Choosing the stage

With **N** on the menu you start at stage 1, 3 or 6, by shooting one of the three.

![stage 1](imagenes/elegir_fase_1.gif)

![stage 3](imagenes/elegir_fase_3.gif)

![stage 6](imagenes/elegir_fase_6.gif)

## The duel

![the duel](imagenes/duelo_puntos.gif)

Three gunmen. You have to wait for them to draw: **shoot too early and you lose a life**.

![too early](imagenes/duelo_antes_de_tiempo.gif)

![too late](imagenes/duelo_perdido.gif)

**The trick:** there is half a second, while they draw, when the game does not look at the shot but **leaves it noted down**. Shoot then and you hit at the first possible instant: **an extra life** with the first and 900 points with the others (0xC5F6 in `juego.asm`).

![extra life](imagenes/duelo_vida_extra.gif)

## The star

![the star](imagenes/estrella_de_sheriff.gif)

*"This star certifies you as honorary sheriff of Soft City. Now do your duty." It comes up only once, at the end of stage 18.*

*Almost all the GIFs on this site are set up by writing into the memory who comes out of the door. No stage is played in full.*
