# Por dentro

## Las cifras

| | |
|---|---|
| Volcado | sha1 `7078d66bee2cd10f2419b4c285b39bfa90a5ccac` |
| Bytes en los listados | 45.825 |
| Código | 12.418 bytes |
| Datos, todos con nombre | 33.407 bytes |
| Instrucciones | 5.939, comentadas 5.404: el 91,0 % |

Reensamblados, los dos listados dan **la cinta, byte a byte**.

A mano van los nombres de las rutinas, de las variables y de los datos, y parte de los comentarios. El resto lo escribe un programa nuestro a partir de esos nombres.

## La cinta

- `cargador.asm`: lo que se carga con `BLOAD"CAS:",R`. Lee la pantalla y dos trozos, de 16 y 28 KB.
- `juego.asm`: el juego entero, de 0x0100 a 0xB000.

## Cómo está hecho

El motor es el mismo de *Corsarios* y *Gonzzalezz*: el fondo se monta en una zona de memoria, con los personajes encima, y se vuelca entero en cada paso. Aquí **no se usa ni un sprite**. Cada paso tarda algo más de 14 barridos: tres imágenes y media por segundo.

Para una pistola va bien así. Como todos son losetas, **apagarlos y encenderlos es cambiar unos bytes en la tabla de colores**, sin volver a dibujar nada.

Los 41 tipos de personaje, letreros incluidos, salen de una tabla de ocho bytes por tipo. El título es otro nivel más: las letras, las manzanas y el bruto que lo cruza son personajes.

El nivel ocupa unos 5,8 KB, con las piezas y los suelos.

| En `juego.asm` | |
|---|---|
| `un_cuadro` (0x313A) | la vuelta principal |
| `truco_carles` (0x3232) | el truco de las flechas |
| `truco_roman` (0x3241) | el truco de las vidas |
| `h_anda` (0x326B) | Guillermo anda solo |
| `t_jabali` (0x34AE) | las flechas que aguanta el jabalí |
| `t_guillermo` (0x3846) | cuándo viene el pájaro |
| `letrero_no` (0x3A7E) | el ¡NO! |
| `final` (0x3D36) | el final |
| `rehen` (0x3E59) | darle a la mujer |
| `monta_ventana` (0x40C4) | montar la ventana del nivel |
| `lista_de_blancos` (0x4A67) | la lista de blancos |
| `busca_la_luz` (0x4BE2) | apagar y encender uno a uno |
| `lee_pistolas` (0x80D7) | leer las pistolas |
| `toca` (0x8736) | el motor de sonido |


## Comprobado

- El nivel, dibujado con los datos, contra el mapa que monta el juego, ventana a ventana: **0 losetas distintas**.
- La dirección de cada dibujo de los 41 tipos, igual a la que calcula el juego.
- **La partida entera, del título a THE END**, jugada por un programa que solo dispara: unos tres minutos.
- Los dos trucos, las dos pistolas, la prueba de la lámpara y la paloma gratis, ejecutados.

**Sin comprobar:** no lo hemos probado en un MSX de verdad con una pistola de verdad.

## Rehacerlo

Pon tu cinta en la raíz como `guillermotell.tsx` y ejecuta `make`. Con la BIOS de un MSX1 en la variable `MSX_BIOS`, `make imagenes`, `make gif`, `make sonidos` y `make test_juego` rehacen lo demás.
