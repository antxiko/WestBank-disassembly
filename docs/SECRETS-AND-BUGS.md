# Secrets and bugs

## AMOR

Behind the figures of the score, in the memory, there is a word that the game never shows: **AMOR**, "love" (0xCD8C in `juego.asm`). Who put it there, and for whom, the tape does not tell.

It does not last long. When a game starts, the program clears one byte too many and **eats the A**. Afterwards, each time the score runs over, it takes a bit off the M.

## 255 lives, and no way to get them

The program keeps a cheat for playing with **255 lives**, and also a pause and a key to give up. On the MSX **you can never get to them**: the game asks for three Spectrum keys, and in their place somebody put a fixed number that always says "none is pressed" (0xCAE7). Change that number and the cheat works.

## The woman is hardly ever held up

![the hold-up that does not happen](imagenes/mujer_asaltada.gif)

*Forced by us.*

She is drawn with her hands up and with the bandit behind her, just like the man. But **chance does not let it come up**: each "random" number in the game is tied to the one before, and when the woman comes out the next one always says no (0xD8B0). In some 1,500 women, not once.

## The duels should get harder

There is a count of duels won that makes them faster, up to 32. **Nobody writes in it**, so they all go like the first (0xC3C0). With the number put in by hand, they speed up.

## A door for cheats

Before starting, the game looks to see whether somebody has left it **a list of changes** in a corner of the memory, and if so, makes them (0x0320 in `arranque.asm`). This tape leaves nothing there. What it was for is a guess: endless lives and the like.

## And small things

- With all three doors shut, the one that is going to open is **always the same**.
- Starting at stage 3 with N, you play a little faster than if you get there.
- The bomb should fill the doors with colours. It writes them where the Spectrum's screen was, and on the MSX nothing shows: only the border blinks.
- If the tape fails while loading, the game starts all the same.
