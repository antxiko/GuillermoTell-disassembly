# The gun

A light gun shoots nothing: it **looks**. Inside there is an eye that can only tell whether there is light in front of it. From that, the game has to work out what you were aiming at.

## How it does it

| | |
|---|---|
| ![normal](imagenes/disparo_normal.png) | **1.** You pull the trigger. The game lists everyone in sight who can be hit, up to fifteen. |
| ![black](imagenes/disparo_negro.png) | **2.** It paints them all **black**. |
| ![white](imagenes/disparo_blanco.png) | **3.** It lights them up **in white, one by one**, for two screen refreshes each. If the gun sees light right then, that is the one. |

It takes a few hundredths of a second. It is the flicker you see when you shoot.

## Aiming at a lamp is no use

Between steps 2 and 3, with everything dark, the game checks whether the gun **still sees light**. If it does, it is not pointing at the screen, or something else is shining, and the shot does not count.

## Only the middle counts

With large characters only the middle lights up. Grazing them is not enough.

## Two guns

The game reads **both joystick ports**, so the gun works in either of them. It even notes which one hit each target. But points, lives and arrows are shared by both.

| | Trigger | Light |
|---|---|---|
| Port input | the one for button 1 | the one for "down" |

*This comes from reading the program and running it with a simulated gun. We have not tried it with a real one.*
