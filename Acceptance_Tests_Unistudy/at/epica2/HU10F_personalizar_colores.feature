# language: es
Característica: HU10F - Personalizar los colores de la página
  Como estudiante universitario
  Quiero poder cambiar los colores de la página a mi gusto
  Para mi comodidad visual y gusto personal

  Esquema del escenario: Cambiar los colores de la interfaz desde la paleta
    Dado que el estudiante universitario se encuentra en la sección de configuración de la plataforma
    Cuando selecciona el color "<color>" de la paleta disponible desde el menú de personalización
    Entonces el sistema cambia los colores de la interfaz al color "<color>"

    Ejemplos:
      | color    |
      | azul     |
      | verde    |
      | morado   |
      | naranja  |
      | rojo     |

  Esquema del escenario: Conservar los últimos colores elegidos al volver a iniciar sesión
    Dado que el estudiante universitario ha personalizado los colores de la página con el color "<color>"
    Cuando vuelve a iniciar sesión en la plataforma en otra ocasión
    Entonces el sistema muestra la interfaz con el color "<color>" que eligió por última vez

    Ejemplos:
      | color    |
      | azul     |
      | verde    |
      | morado   |
