# language: es
Característica: HU5F - Editar imágenes dentro de las conversaciones
  Como estudiante universitario de posgrado
  Quiero poder editar imágenes dentro de las conversaciones
  Para poder señalar mejor ciertos puntos

  Esquema del escenario: Agregar una marca sobre una imagen adjunta
    Dado que el estudiante de posgrado se encuentra en una conversación
    Y ha adjuntado una imagen en formato "<formato>"
    Cuando selecciona la opción de editar
    Y agrega una marca de tipo "<marca>" sobre la imagen
    Entonces el sistema muestra la marca de tipo "<marca>" sobre la imagen antes de enviarla

    Ejemplos:
      | formato | marca       |
      | JPG     | flecha      |
      | PNG     | círculo     |
      | JPG     | resaltador  |
      | PNG     | lápiz libre |

  Esquema del escenario: Enviar la imagen editada al chat
    Dado que el estudiante de posgrado ha señalado puntos sobre una imagen en la conversación con "<cantidad>" marcas
    Cuando presiona el botón de enviar para compartir la imagen
    Entonces el sistema envía la imagen al chat
    Y el otro usuario la visualiza con las "<cantidad>" marcas incluidas

    Ejemplos:
      | cantidad |
      | 1        |
      | 3        |
      | 5        |
