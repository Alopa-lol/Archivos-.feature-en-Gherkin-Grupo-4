# language: es
Característica: HU16NF - Cierre de sesión automático por inactividad
  Como estudiante que se conecta desde computadoras compartidas de la universidad
  Quiero que mi sesión se cierre automáticamente tras 15 minutos de inactividad
  Para evitar que otra persona use mi cuenta o lea mis chats

  Esquema del escenario: Avisar y cerrar la sesión de forma segura si no hay respuesta
    Dado que el estudiante deja su cuenta abierta en una computadora de "<lugar>" de la universidad
    Y no la usa durante <minutos_aviso> minutos
    Cuando está por cumplirse el tiempo límite de inactividad
    Entonces el sistema muestra un aviso de confirmación en la pantalla
    Y el sistema cierra la sesión de forma segura si no hay respuesta al minuto <minutos_cierre>

    Ejemplos:
      | lugar                  | minutos_aviso | minutos_cierre |
      | la biblioteca          | 14            | 15             |
      | el laboratorio         | 14            | 15             |
      | la sala de cómputo     | 14            | 15             |

  Esquema del escenario: Mantener la sesión abierta al confirmar que sigue conectado
    Dado que el aviso de cierre por inactividad aparece en la pantalla
    Y el estudiante lleva <minutos_inactivo> minutos de inactividad, sin llegar a los 15 minutos
    Cuando presiona el botón "Seguir conectado"
    Entonces el sistema mantiene la sesión abierta
    Y reinicia el temporizador de inactividad a cero

    Ejemplos:
      | minutos_inactivo |
      | 14               |
      | 14.5             |
      | 14.9             |
