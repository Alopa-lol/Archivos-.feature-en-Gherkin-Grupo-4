# language: es
Característica: HU4NF - Protección de los detalles de una propuesta de tesis
  Como estudiante con una propuesta de tesis en fase temprana
  Quiero que los detalles de mi investigación estén protegidos mediante encriptación y acceso exclusivo para usuarios verificados
  Para evitar la filtración o plagio de mis ideas de investigación antes de su formalización

  Esquema del escenario: Encriptar los detalles de la propuesta al guardarla o publicarla
    Dado que el estudiante tiene una propuesta de tesis en fase temprana registrada en UniStudy con el tema, las actividades y el perfil requerido
    Cuando "<acción>" la propuesta desde el formulario de colaboración de tesis
    Y el sistema la almacena en la base de datos
    Entonces el sistema encripta los detalles de la investigación en "<estado>"
    Y el contenido no queda legible en texto plano

    Ejemplos:
      | acción   | estado        |
      | guarda   | tránsito      |
      | guarda   | almacenamiento|
      | publica  | tránsito      |
      | publica  | almacenamiento|

  Esquema del escenario: Permitir el detalle completo solo a usuarios con cuenta verificada
    Dado que el estudiante ha publicado una propuesta de tesis para recibir postulaciones de otras carreras
    Cuando un usuario con cuenta verificada por correo institucional abre el detalle completo mediante "<vía_acceso>"
    Entonces el sistema le muestra el detalle completo de la propuesta

    Ejemplos:
      | vía_acceso                    |
      | los resultados de búsqueda    |
      | un enlace directo             |

  Esquema del escenario: Denegar el detalle a usuarios no verificados
    Dado que el estudiante ha publicado una propuesta de tesis para recibir postulaciones de otras carreras
    Cuando un usuario sin cuenta verificada intenta abrir el detalle completo mediante "<vía_acceso>"
    Entonces el sistema deniega el acceso al detalle
    Y le muestra únicamente el título y el perfil requerido

    Ejemplos:
      | vía_acceso                    |
      | los resultados de búsqueda    |
      | un enlace directo             |
