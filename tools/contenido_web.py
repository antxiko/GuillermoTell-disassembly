#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Guillermo Tell'
EDITOR = 'Opera Soft'
ANIO = 1989
REPOSITORIO = 'https://github.com/antxiko/GuillermoTell-disassembly'
SHA1 = '7078d66bee2cd10f2419b4c285b39bfa90a5ccac'
TAM = 45825
CODIGO = 12418
DATOS = 33407
RUTINAS = 670
INSTRUCCIONES = 5939
COMENTARIOS = 5404


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Guillermo Tell</em> es un juego de Opera Soft de 1989 para MSX. Todos los derechos sobre el juego siguen siendo de '
       'sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Guillermo Tell</em> is a 1989 Opera Soft game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Guillermo Tell - desensamblado comentado',
        'claim': 'Un juego que <b>solo se juega con pistola de luz</b>. Aqu&iacute; est&aacute; <b>el nivel entero</b>, del '
                 'bosque a la manzana del hijo. Y sus secretos: <b>c&oacute;mo sabe el MSX a qu&eacute; has disparado</b>, '
                 '<b>dos nombres que son dos trucos</b> y una paloma que a veces sale gratis.',
        'ficha': ['Opera Soft - <b>1989</b>',
                  '<b>pistola de luz</b>',
                  '<b>cinta</b>',
                  '<b>MSX</b>, 64 KB',
                  'Volcado <b>7078d66b...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro, con la pistola simulada. Las partidas de las im&aacute;genes '
                 'est&aacute;n jugadas a disparos desde el t&iacute;tulo.'},
 'en': {'titulo': 'Guillermo Tell - commented disassembly',
        'claim': 'William Tell, a game you can <b>only play with a light gun</b>. Here is <b>the whole level</b>, from the '
                 "forest to the apple on his son's head. And its secrets: <b>how the MSX knows what you shot</b>, <b>two names "
                 'that are two cheats</b> and a dove that is sometimes free.',
        'ficha': ['Opera Soft - <b>1989</b>', '<b>light gun</b>', '<b>tape</b>', '<b>MSX</b>, 64 KB', 'Dump <b>7078d66b...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on an emulator of ours, with a simulated gun. The games you see are played '
                 'by shooting, from the title on.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'the way, step by step, and what each thing is worth',
   'el camino, paso a paso, y lo que vale cada cosa'),
  ('THE-MAP.html',
   'EL-MAPA.html',
   'The map',
   'El mapa',
   'the whole level, with everyone in place',
   'el nivel entero, con todos en su sitio'),
  ('THE-CHARACTERS.html',
   'LOS-PERSONAJES.html',
   'The characters',
   'Los personajes',
   'whom to shoot and whom not to',
   'a qui&eacute;n disparar y a qui&eacute;n no'),
  ('THE-GUN.html',
   'LA-PISTOLA.html',
   'The gun',
   'La pistola',
   'how the MSX knows what you hit',
   'c&oacute;mo sabe el MSX a qu&eacute; le has dado'),
  ('THE-SOUND.html', 'EL-SONIDO.html', 'The sound', 'El sonido', 'the tune and two effects', 'la m&uacute;sica y dos efectos'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'the few words it has, translated',
   'las pocas palabras que tiene, traducidas')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'CARLES, ROMAN, the free dove and the MSX-DOS in the loader',
   'CARLES, ROMAN, la paloma gratis y el MSX-DOS del cargador')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'the tape and how it is built',
   'la cinta y c&oacute;mo est&aacute; hecho')]]

VIEJAS = {}

LOGOTIPO = 'pantalla_carga.png'
