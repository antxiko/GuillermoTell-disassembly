# La pistola

Una pistola de luz no dispara nada: **mira**. Lleva dentro un ojo que solo sabe decir si delante hay luz o no. El juego tiene que averiguar con eso a qué estabas apuntando.

## Cómo lo hace

| | |
|---|---|
| ![normal](../imagenes/disparo_normal.png) | **1.** Aprietas el gatillo. El juego apunta en una lista a todos los que se ven y a los que se puede dar, hasta quince. |
| ![negro](../imagenes/disparo_negro.png) | **2.** Los pinta a todos **de negro**. |
| ![blanco](../imagenes/disparo_blanco.png) | **3.** Los enciende **en blanco, de uno en uno**, dos barridos de pantalla cada uno. Si la pistola ve luz justo entonces, es ese. |

Dura unas centésimas de segundo. Es el parpadeo que se ve al disparar.

## No vale apuntar a una lámpara

Entre el paso 2 y el 3, con todo apagado, el juego mira si la pistola **sigue viendo luz**. Si la ve, es que no apunta a la pantalla, o que hay algo que brilla, y el disparo no cuenta.

## Solo cuenta el centro

De los personajes grandes se enciende nada más el centro. Rozarlos no basta.

## Dos pistolas

El juego lee los **dos puertos** de joystick, así que la pistola vale en cualquiera de los dos. Incluso apunta con cuál le has dado a cada uno. Pero los puntos, las vidas y las flechas son los mismos para las dos.

| | Gatillo | Luz |
|---|---|---|
| Entrada del puerto | la del botón 1 | la de la dirección abajo |

*Esto sale de leer el programa y de ejecutarlo con una pistola simulada. No lo hemos probado con una de verdad.*
