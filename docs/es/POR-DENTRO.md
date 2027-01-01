# Por dentro

| | |
|---|---|
| Bytes explicados | 16.384, el 100 % |
| Líneas de BASIC | 97, todas explicadas |
| Código máquina | 4.092 bytes |
| Lo demás, programa en BASIC incluido | 12.292 bytes |
| Instrucciones en código máquina | 2.178 |
| Comentadas | 872, el 40,0 % |
| Rutinas y etiquetas | 191 |
| sha1 del volcado | `34544106fbd29b2a72e1e8c2e0f260b79a0b0883` |

Es mitad BASIC, mitad código máquina. El BASIC lleva la portada, los marcadores, las vidas y los niveles. El código máquina, lo que se mueve. El listado reensambla byte a byte, y el programa en texto, `src/rotors.bas`, vuelve a dar los mismos bytes. De los comentarios del código máquina, 198 están escritos a mano; el resto dicen qué variable, qué dato o qué rutina es cada cosa.

## Seis puertas

El BASIC llama siempre al mismo sitio: el código máquina empieza con **seis saltos seguidos**, de tres bytes cada uno.

| | |
|---|---|
| `usr_dibujos` (0x8E00) | carga los dibujos |
| `usr_campo` (0x8E03) | monta el campo |
| `usr_juega` (0x8E06) | juega, y vuelve cuando pasa algo |
| `usr_musica` (0x8E09) | pone la música |
| `usr_logotipo` (0x8E0C) | la cortinilla de ASCII |
| `usr_baraja` (0x8E0F) | baraja a la vista |

Así se puede cambiar el código máquina sin tocar el BASIC.

## Los dibujos

![los sprites](../imagenes/figuras.png)

*Los dos jugadores, cada uno hacia los cuatro lados, y el fantasma.*

![el logotipo](../imagenes/logotipo.gif)

*Lo primero que hace: barre la pantalla anterior línea a línea y deja el logotipo de ASCII en medio.*

## Empujar, con una tabla

No hay cuentas para saber a dónde va cada fruta. Hay **cinco casos por dirección**, escritos en una tabla: según dónde empujes, qué sitio pasa a cuál. Las doce líneas que puntúan también son una lista.

## Música prestada

El motor de sonido es el de [Ladder Building](https://antxiko.github.io/LadderBuilding-disassembly/es/) y [MSX Derby](https://antxiko.github.io/MSXDerby-disassembly/es/), también de ASCII.

## Lo que sobra

- Un trozo del programa en BASIC repetido detrás de él, con los nombres de los trabajos.
- Los siete bytes de cabecera que llevaba el código máquina cuando estaba en una cinta.
- Una rutina de prueba que pintaba las frutas, y el final de otras cuatro.

## Qué se ha comprobado

- Una partida seguida desde la portada, solo con las teclas: **los 5 primeros niveles**, en 5,5 minutos y con 45.580 puntos. Ahí la paramos.
- Los niveles 9, 17 y 25, cada uno entero. Para empezar en ellos escribimos el número en la memoria.
- El programa busca los empujones en una copia de las reglas hecha con las tablas del cartucho, y esquiva a los fantasmas ensayando en copias de la máquina, cosa que un jugador no puede hacer.
- Las teclas del tabulador, moviéndose con ellas. Las partidas a dos y el mando los hemos leído, no jugado.
- No está probado en un MSX de verdad.
