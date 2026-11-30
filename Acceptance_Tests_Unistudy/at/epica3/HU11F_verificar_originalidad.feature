# language: es
Característica: HU11F - Verificación de originalidad de trabajos enviados por el chat
  Como estudiante universitario de posgrado
  Quiero que la plataforma pueda realizar verificaciones de originalidad de nuestros trabajos enviados por el chat
  Para evitar problemas por un gran porcentaje de coincidencia con otras tesis ya publicadas al redactar la mía

  Escenario: Verificar la originalidad de un documento válido
    Dado que un estudiante de posgrado adjunta un documento de texto PDF o DOCX en el chat
    Y presiona "Verificar originalidad"
    Cuando el sistema procesa el archivo contra la base de datos de publicaciones y repositorios
    Entonces muestra en el chat un indicador verde con el porcentaje de similitud obtenido, por ejemplo "5%"
    Y genera un enlace para descargar un reporte resumido de coincidencias

  Esquema del escenario: Rechazar archivos con formato no soportado o tamaño excedido
    Dado que el estudiante intenta subir un archivo para verificación de originalidad
    Cuando el archivo es "<archivo>" con tamaño "<tamaño>"
    Entonces el sistema interrumpe la carga
    Y muestra el mensaje de error "Formato o tamaño de archivo no válido. Solo se permiten documentos PDF o DOCX de hasta 20 MB"

    Ejemplos:
      | archivo     | tamaño |
      | tesis.pdf   | 25 MB  |
      | tesis.docx  | 21 MB  |
      | portada.jpg | 2 MB   |
      | tesis.zip   | 5 MB   |
