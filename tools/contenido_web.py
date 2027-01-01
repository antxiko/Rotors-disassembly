#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Rotors'
EDITOR = 'ASCII'
ANIO = 1984
REPOSITORIO = 'https://github.com/antxiko/Rotors-disassembly'
SHA1 = '34544106fbd29b2a72e1e8c2e0f260b79a0b0883'
TAM = 16384
CODIGO = 4092
DATOS = 12292
RUTINAS = 191
INSTRUCCIONES = 2178
COMENTARIOS = 872


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Rotors</em> es un juego de ASCII de 1984 para MSX. Todos los derechos sobre el juego siguen siendo de sus titulares. '
       'Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se distribuye.',
 'en': '<em>Rotors</em> is a 1984 ASCII game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Rotors - desensamblado comentado',
        'claim': 'Veinticinco frutas que se empujan hasta que salen cinco en l&iacute;nea. Aqu&iacute; est&aacute; <b>el truco '
                 'para limpiar un nivel entero</b>, los 25 dibujos de piedras y c&oacute;mo jugar dos <b>en un solo teclado</b>.',
        'ficha': ['<b>ASCII, 1984</b>',
                  'mitad BASIC, mitad <b>c&oacute;digo m&aacute;quina</b>',
                  '<b>16 KB</b>',
                  '<b>MSX</b>',
                  'Volcado <b>34544106...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>leer la ROM</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'Rotors - commented disassembly',
        'claim': 'Twenty-five pieces of fruit, pushed around until five are in line. Here is <b>the trick to clear a whole '
                 'level</b>, the 25 rock patterns, and how two can play <b>on a single keyboard</b>.',
        'ficha': ['<b>ASCII, 1984</b>',
                  'half BASIC, half <b>machine code</b>',
                  '<b>16 KB</b>',
                  '<b>MSX</b>',
                  'Dump <b>34544106...</b>'],
        'aviso': '<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>reading the ROM</b> or '
                 '<b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'fruit, ghosts, skulls and rocks',
   'frutas, fantasmas, calaveras y piedras'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'one tune and two noises, in MP3',
   'una m&uacute;sica y dos ruidos, en MP3')],
 [('SECRETS.html',
   'SECRETOS.html',
   'Secrets',
   'Secretos',
   'the TAB player and a pen name',
   'el jugador del tabulador y un seud&oacute;nimo')],
 [('UNDER-THE-HOOD.html', 'POR-DENTRO.html', 'Under the hood', 'Por dentro', 'how it is made', 'c&oacute;mo est&aacute; hecho')]]

VIEJAS = {}

LOGOTIPO = 'rotulo.png'
