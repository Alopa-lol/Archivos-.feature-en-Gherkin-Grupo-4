# language: es
Característica: HU2F - Comunicarse por mensajes textuales dentro de la plataforma
  Como estudiante que utiliza la plataforma
  Quiero poder comunicarme por mensajes textuales dentro de la plataforma
  Para no tener que dar mi número de WhatsApp o redes privadas hasta confiar en la otra persona

  Antecedentes:
    Dado que el estudiante ha iniciado sesión en la plataforma
    Y desea comunicarse con otro estudiante

  Esquema del escenario: Enviar un mensaje a otro estudiante desde un nuevo chat
    Cuando ingresa a la pantalla principal
    Y selecciona la opción "Mensajes" en el menú de navegación
    Y presiona el botón "Nuevo chat"
    Y selecciona al estudiante "<destinatario>" de la lista de usuarios disponibles
    Y escribe el mensaje "<mensaje>" en el campo de texto
    Y presiona el botón "Enviar"
    Entonces el sistema abre una conversación identificada con el nombre "<destinatario>"
    Y muestra el mensaje "<mensaje>" enviado con su fecha y hora
    Y el destinatario puede recibirlo y visualizarlo desde su propia cuenta
    Y la conversación queda guardada en la sección "Mensajes" para futuras consultas

    Ejemplos:
      | destinatario  | mensaje                                   |
      | Ana Torres    | Hola, ¿estudiamos para el examen?         |
      | Luis Ramírez  | ¿Tienes los apuntes de la clase de hoy?   |
      | María Quispe  | Buenas, ¿te unes a nuestro círculo?       |

  Esquema del escenario: Impedir el envío de mensajes vacíos o solo con espacios en blanco
    Cuando abre una conversación con un estudiante
    Y deja el campo de texto con "<contenido>"
    Y presiona el botón "Enviar"
    Entonces el sistema no envía el mensaje
    Y la conversación no muestra ningún mensaje nuevo

    Ejemplos:
      | contenido                  |
      | nada (campo vacío)         |
      | un solo espacio            |
      | varios espacios seguidos   |
      | solo saltos de línea       |

  Esquema del escenario: Mostrar error con opción de reintentar cuando el mensaje no se puede enviar
    Cuando escribe un mensaje en una conversación
    Y presiona el botón "Enviar"
    Pero el mensaje no puede enviarse correctamente por "<causa>"
    Entonces el sistema muestra un aviso de error
    Y ofrece la opción de reintentar el envío

    Ejemplos:
      | causa                        |
      | pérdida de conexión          |
      | servidor no disponible       |
      | tiempo de espera agotado     |

  Esquema del escenario: Advertir al compartir información de contacto personal
    Dado que se encuentra dentro de una conversación del chat interno con otro estudiante
    Cuando escribe un mensaje que contiene "<tipo_contacto>" con el valor "<valor>"
    Y presiona el botón "Enviar"
    Entonces el sistema detecta el posible contenido de contacto
    Y muestra una ventana de advertencia indicando que está compartiendo información personal
    Y ofrece las opciones "Enviar de todos modos" y "Cancelar"

    Ejemplos:
      | tipo_contacto                | valor                          |
      | un número de teléfono        | 987654321                      |
      | un número de WhatsApp        | +51 987 654 321                |
      | un correo electrónico        | estudiante@correo.com          |
      | un enlace a una red social   | https://instagram.com/usuario  |

  Esquema del escenario: Enviar el mensaje con información de contacto de todos modos
    Dado que el sistema mostró la ventana de advertencia por información personal de tipo "<tipo_contacto>"
    Cuando selecciona "Enviar de todos modos"
    Entonces el mensaje se envía al destinatario

    Ejemplos:
      | tipo_contacto              |
      | un número de teléfono      |
      | un número de WhatsApp      |
      | un correo electrónico      |
      | un enlace a una red social |

  Esquema del escenario: Cancelar el envío de un mensaje con información de contacto
    Dado que el sistema mostró la ventana de advertencia por información personal de tipo "<tipo_contacto>"
    Cuando selecciona "Cancelar"
    Entonces la ventana se cierra
    Y el mensaje permanece en el campo de texto sin enviarse

    Ejemplos:
      | tipo_contacto              |
      | un número de teléfono      |
      | un número de WhatsApp      |
      | un correo electrónico      |
      | un enlace a una red social |
