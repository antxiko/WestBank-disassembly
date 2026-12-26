#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'West Bank'
EDITOR = 'Dinamic'
ANIO = 1989
REPOSITORIO = 'https://github.com/antxiko/WestBank-disassembly'
SHA1 = '26e4da889c06c27d0127ae1185a556f9e7fa6092'
TAM = 65084
CODIGO = 9924
DATOS = 55160
RUTINAS = 564
INSTRUCCIONES = 5112
COMENTARIOS = 2587


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>West Bank</em> es un juego de Dinamic de 1989 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>West Bank</em> is a 1989 Dinamic game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'West Bank - desensamblado comentado',
        'claim': 'Doce puertas, diez clases de gente y un dedo en el gatillo. Aqu&iacute; est&aacute; <b>qui&eacute;n sale, '
                 'cu&aacute;nto tarda y cu&aacute;ndo se le puede tirar</b>, y el truco para ganar una vida en cada duelo. Y sus '
                 'secretos: <b>una palabra escondida detr&aacute;s del marcador</b>, 255 vidas a las que no se llega y <b>un '
                 'atraco que nunca ocurre</b>.',
        'ficha': ['Dinamic - <b>1989</b>',
                  'conversi&oacute;n de <b>Animagic</b>',
                  'pantalla de carga de <b>Snatcho</b>',
                  '<b>cinta</b>',
                  '<b>MSX</b>, 64 KB',
                  'Volcado <b>26e4da88...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro. A cada escena se llega escribiendo en la memoria qui&eacute;n sale '
                 'por la puerta.'},
 'en': {'titulo': 'West Bank - commented disassembly',
        'claim': 'Twelve doors, ten kinds of people and a finger on the trigger. Here is <b>who comes out, how long they take '
                 'and when to shoot</b>, and the trick for winning a life in every duel. And its secrets: <b>a word hidden '
                 'behind the score</b>, 255 lives nobody can reach and <b>a hold-up that never happens</b>.',
        'ficha': ['Dinamic - <b>1989</b>',
                  'conversion by <b>Animagic</b>',
                  'loading screen by <b>Snatcho</b>',
                  '<b>tape</b>',
                  '<b>MSX</b>, 64 KB',
                  'Dump <b>26e4da88...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on an emulator of ours. Each scene is reached by writing into the memory '
                 'who comes out of the door.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'the keys, the stages, the duel and the star',
   'las teclas, las fases, el duelo y la estrella'),
  ('THE-PEOPLE.html',
   'LA-GENTE.html',
   'The people',
   'La gente',
   'all ten, and when to shoot each one',
   'los diez, y cu&aacute;ndo tirar a cada uno'),
  ('THE-PICTURES.html',
   'LOS-DIBUJOS.html',
   'The pictures',
   'Los dibujos',
   "the bank, everybody's poses and the letters",
   'el banco, las posturas de todos y las letras'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'five noises in MP3, made with the key click',
   'cinco ruidos en MP3, hechos con el chasquido de las teclas'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'everything it writes, translated, and the thirty names of the table',
   'todo lo que escribe, traducido, y los treinta nombres de la tabla')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'a hidden word, 255 lives and the hold-up that never happens',
   'una palabra escondida, 255 vidas y el atraco que nunca ocurre')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'the tape, the program and a Spectrum in disguise',
   'la cinta, el programa y un Spectrum disfrazado')]]

VIEJAS = {}

LOGOTIPO = 'pantalla_de_carga.png'
