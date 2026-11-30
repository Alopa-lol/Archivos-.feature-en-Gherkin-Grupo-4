# language: es
Característica: HU8F - Modo claro y modo oscuro
  Como estudiante universitario de pregrado
  Quiero contar con la opción de optar por una apariencia en modo claro o modo oscuro
  Para que se ajuste a mis gustos a lo largo del día

  Esquema del escenario: Cambiar el modo de apariencia de la interfaz
    Dado que el estudiante de pregrado se encuentra en la sección de configuración de la plataforma
    Cuando selecciona el modo "<modo>" desde el menú de apariencia
    Entonces el sistema cambia el aspecto de toda la interfaz al modo "<modo>"

    Ejemplos:
      | modo   |
      | claro  |
      | oscuro |

  Escenario: Conservar el último modo elegido al volver a iniciar sesión
    Dado que el estudiante de pregrado ha seleccionado un modo de apariencia
    Cuando vuelve a iniciar sesión en la plataforma en otra ocasión
    Entonces el sistema muestra la interfaz con el último modo que eligió
