# language: es
Característica: HU18F - Compartir archivos y apuntes dentro del chat del círculo de estudio
  Como estudiante universitario
  Quiero compartir archivos y apuntes dentro del chat de mi círculo de estudio
  Para tener los materiales en un solo lugar y no perderlos entre WhatsApp, Drive y otras apps

  Esquema del escenario: Compartir un archivo válido
    Dado que el estudiante está dentro del chat de su círculo de estudio
    Cuando adjunta el archivo "<archivo>" con tamaño "<tamaño>"
    Y presiona "Enviar"
    Entonces el archivo se sube correctamente
    Y aparece en la conversación con opción de descarga
    Y se guarda en la pestaña "Archivos compartidos" del grupo

    Ejemplos:
      | archivo        | tamaño |
      | apuntes.pdf    | 1 MB   |
      | apuntes.pdf    | 10 MB  |
      | resumen.docx   | 500 KB |
      | resumen.docx   | 10 MB  |

  Esquema del escenario: Falla de conexión durante la subida
    Dado que el estudiante está subiendo el archivo "<archivo>"
    Cuando la conexión se interrumpe al <avance> de la transferencia y esta falla
    Entonces el sistema muestra la alerta "Error al subir el archivo, revisa tu conexión"
    Y permite reintentar el envío

    Ejemplos:
      | archivo       | avance      |
      | apuntes.pdf   | 10% inicial |
      | apuntes.pdf   | 50%         |
      | resumen.docx  | 90%         |

  Esquema del escenario: Rechazar archivos no permitidos
    Dado que el estudiante intenta adjuntar un archivo
    Cuando el archivo es "<archivo>" con tamaño "<tamaño>"
    Entonces el sistema no lo sube
    Y muestra un mensaje indicando el formato y tamaño permitidos

    Ejemplos:
      | archivo      | tamaño |
      | apuntes.pdf  | 12 MB  |
      | apuntes.docx | 11 MB  |
      | foto.jpg     | 1 MB   |
      | carpeta.zip  | 3 MB   |

  Esquema del escenario: Ver y descargar archivos siendo miembro del círculo
    Dado que el estudiante es miembro del círculo de estudio
    Cuando <acción>
    Entonces ve el historial de archivos ordenado por fecha con nombre, autor y fecha
    Y puede abrir una vista previa del archivo
    Y puede descargarlo

    Ejemplos:
      | acción                                          |
      | abre la pestaña "Archivos compartidos"          |
      | toca un archivo en el chat                      |

  Esquema del escenario: Denegar el acceso a una persona que no pertenece al círculo
    Dado que una persona no pertenece al círculo de estudio y su situación es "<situación>"
    Cuando intenta acceder a un archivo compartido del círculo mediante "<vía_acceso>"
    Entonces el sistema deniega el acceso

    Ejemplos:
      | situación                              | vía_acceso               |
      | usuario con cuenta de otro círculo     | enlace directo al archivo |
      | usuario con cuenta de otro círculo     | pestaña del grupo        |
      | usuario sin sesión iniciada            | enlace directo al archivo |
      | exmiembro que abandonó el círculo      | enlace directo al archivo |

  Esquema del escenario: Eliminar un archivo siendo autor o administrador
    Dado que el estudiante tiene el rol "<rol>" en el círculo y <relación_con_archivo>
    Cuando selecciona "Eliminar" en el archivo desde "<ubicación>"
    Y confirma la eliminación
    Entonces el archivo desaparece del chat
    Y desaparece de la pestaña "Archivos compartidos"

    Ejemplos:
      | rol            | relación_con_archivo       | ubicación                         |
      | miembro        | subió el archivo           | el chat                           |
      | miembro        | subió el archivo           | la pestaña "Archivos compartidos" |
      | administrador  | no subió el archivo        | el chat                           |
      | administrador  | no subió el archivo        | la pestaña "Archivos compartidos" |

  Esquema del escenario: Ocultar la opción de eliminar a los demás miembros
    Dado que el estudiante es miembro del círculo pero no subió el archivo ni es administrador
    Cuando visualiza el archivo "<archivo>" en "<ubicación>"
    Entonces no ve la opción de eliminar

    Ejemplos:
      | archivo       | ubicación                         |
      | apuntes.pdf   | el chat                           |
      | apuntes.pdf   | la pestaña "Archivos compartidos" |
      | resumen.docx  | el chat                           |
      | resumen.docx  | la pestaña "Archivos compartidos" |
