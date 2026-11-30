# language: es
Característica: HU9F - Fijar mensajes en los chats
  Como estudiante universitario
  Quiero contar con la posibilidad de fijar algunos mensajes en los chats que tenga
  Para no olvidar algún hecho que a mí o a mi compañero se nos esté olvidando

  Esquema del escenario: Fijar un mensaje de la conversación
    Dado que el estudiante universitario se encuentra en una conversación de tipo "<conversación>" con mensajes enviados
    Cuando selecciona un mensaje de tipo "<tipo_mensaje>" de la conversación actual
    Y elige la opción de fijarlo
    Entonces el sistema muestra el mensaje fijado en la parte superior del chat para todos los participantes

    Ejemplos:
      | conversación       | tipo_mensaje |
      | círculo de estudio | texto        |
      | círculo de estudio | enlace       |
      | chat privado       | texto        |
      | chat privado       | archivo      |

  Esquema del escenario: Desfijar un mensaje fijado
    Dado que el estudiante universitario ve un mensaje de tipo "<tipo_mensaje>" fijado en la parte superior de la conversación del círculo de estudio
    Cuando selecciona la opción de desfijar ese mensaje desde el menú de opciones del mensaje
    Entonces el sistema retira el mensaje de la parte superior del chat
    Y lo deja en su lugar original dentro de la conversación

    Ejemplos:
      | tipo_mensaje |
      | texto        |
      | enlace       |
      | archivo      |
