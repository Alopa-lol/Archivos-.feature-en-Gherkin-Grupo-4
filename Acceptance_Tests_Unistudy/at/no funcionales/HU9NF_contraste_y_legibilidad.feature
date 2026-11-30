# language: es
Característica: HU9NF - Contraste y tamaño legible de textos y botones
  Como estudiante con baja visión
  Quiero que los textos y botones de la plataforma tengan buen contraste y un tamaño legible
  Para leer la información de mis círculos de estudio sin esforzarme

  Esquema del escenario: Mostrar un contraste suficiente en las pantallas principales
    Dado que el estudiante tiene baja visión y utiliza la plataforma para revisar la información de sus círculos de estudio
    Cuando visualiza la pantalla "<pantalla>" en modo "<modo>"
    Entonces el sistema muestra los textos y botones con un contraste suficiente respecto al fondo
    Y el usuario puede distinguirlos sin esforzarse

    Ejemplos:
      | pantalla                | modo   |
      | listado de círculos     | claro  |
      | listado de círculos     | oscuro |
      | chat                    | claro  |
      | chat                    | oscuro |
      | programación de sesiones| claro  |
      | programación de sesiones| oscuro |

  Esquema del escenario: Mostrar textos legibles y diseño ordenado al ampliar el texto
    Dado que el estudiante tiene baja visión
    Y accede a la plataforma desde su "<dispositivo>"
    Cuando lee los textos de los círculos, los mensajes y los botones de cada pantalla
    O amplía el tamaño del texto desde su navegador
    Entonces el sistema muestra los textos con un tamaño legible
    Y mantiene el diseño ordenado
    Y los elementos no se tapan entre sí ni se cortan

    Ejemplos:
      | dispositivo |
      | laptop      |
      | celular     |
