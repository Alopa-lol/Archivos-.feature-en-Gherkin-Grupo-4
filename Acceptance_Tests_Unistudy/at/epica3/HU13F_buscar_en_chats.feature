# language: es
Característica: HU13F - Buscar información enviada por medio de los chats
  Como estudiante universitario
  Quiero poder buscar información enviada por medio de los chats
  Para ubicar más rápido información pasada que puede ser relevante en este momento

  Esquema del escenario: Buscar una palabra clave que existe en el historial
    Dado que el estudiante se encuentra en la interfaz de un chat
    Y utiliza la barra de búsqueda de mensajes
    Cuando ingresa la palabra clave "<palabra>"
    Y presiona "Buscar"
    Entonces el sistema muestra una lista de coincidencias encontradas con la fecha y el texto resaltado
    Y permite hacer clic en una coincidencia para ir directamente a ese mensaje en el historial

    Ejemplos:
      | palabra      |
      | cronograma   |
      | examen       |
      | bibliografía |
      | reunión      |

  Esquema del escenario: Buscar una palabra que no existe en el historial
    Dado que el estudiante se encuentra en la interfaz de un chat
    Y busca la palabra "<palabra>" que no existe en el historial del chat
    Cuando ejecuta la búsqueda
    Entonces la plataforma muestra el mensaje "No se encontraron mensajes o archivos que coincidan con <palabra>"

    Ejemplos:
      | palabra    |
      | xyzabc     |
      | holograma  |
      | zzz123     |
