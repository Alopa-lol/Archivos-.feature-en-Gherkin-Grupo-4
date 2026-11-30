# language: es
Característica: HU10NF - Respaldo periódico de los datos del usuario
  Como estudiante que organiza sus círculos y conversaciones en la plataforma
  Quiero que mis datos se respalden periódicamente
  Para no perder círculos, mensajes ni acuerdos ante una falla del sistema

  Esquema del escenario: Realizar respaldos automáticos sin afectar el uso de la plataforma
    Dado que el estudiante organiza sus círculos de estudio en la plataforma
    Y mantiene conversaciones con sus compañeros
    Cuando el sistema realiza sus respaldos automáticos periódicos durante el uso normal de la plataforma
    Entonces el sistema guarda una copia de los "<dato>" del usuario
    Y el sistema no interrumpe su uso ni afecta su experiencia

    Ejemplos:
      | dato     |
      | círculos |
      | mensajes |
      | acuerdos |

  Esquema del escenario: Restaurar la información después de una falla del sistema
    Dado que el estudiante tiene círculos, mensajes y acuerdos guardados en la plataforma
    Y ocurre una falla del sistema por "<falla>"
    Cuando el equipo técnico restaura la información desde el último respaldo
    Entonces el sistema vuelve a mostrar al usuario sus círculos, mensajes y acuerdos
    Y el usuario no pierde información importante

    Ejemplos:
      | falla                        |
      | caída del servidor           |
      | corrupción de la base de datos |
      | error de almacenamiento      |
