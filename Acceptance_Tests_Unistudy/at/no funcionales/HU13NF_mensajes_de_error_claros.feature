# language: es
Característica: HU13NF - Mensajes de error claros
  Como estudiante que usa la plataforma durante todo el ciclo
  Quiero que el sistema muestre mensajes de error claros cuando algo falle
  Para saber qué hacer sin perder mi avance

  Esquema del escenario: Explicar un problema común sin borrar lo que el usuario escribió
    Dado que el estudiante llena un formulario o carga una vista
    Y ocurre el problema común "<problema>"
    Cuando el sistema detecta la falla
    Entonces el sistema muestra el mensaje sencillo "<mensaje>" que explica qué pasó y cómo solucionarlo
    Y el sistema no borra lo que el usuario ya escribió

    Ejemplos:
      | problema                      | mensaje                                                   |
      | pérdida de conexión a internet | Se perdió tu conexión, revísala e inténtalo nuevamente   |
      | campo obligatorio vacío        | Completa el campo obligatorio para continuar              |
      | formato de correo inválido     | Ingresa un correo con formato válido, por ejemplo nombre@universidad.edu |
      | sesión expirada                | Tu sesión expiró, inicia sesión nuevamente                |

  Esquema del escenario: Mostrar pantalla de soporte ante un error inesperado del servidor
    Dado que el estudiante usa la plataforma
    Y surge un error inesperado dentro del servidor "<error>" que no está previsto en los avisos
    Cuando el sistema detecta la falla
    Entonces el sistema muestra una pantalla limpia con un código de soporte
    Y muestra un botón para reintentar la acción

    Ejemplos:
      | error                         |
      | error interno 500             |
      | servicio no disponible 503    |
      | tiempo de espera agotado 504  |
