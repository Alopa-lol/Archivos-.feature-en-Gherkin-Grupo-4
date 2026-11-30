# language: es
Característica: HU5NF - Resultados de búsqueda y filtros rápidos
  Como estudiante que busca compañeros antes de un examen
  Quiero que los resultados de búsqueda y los filtros se muestren rápidamente
  Para no perder tiempo cuando tengo poco margen de estudio

  Esquema del escenario: Mostrar resultados de búsqueda en 2 segundos o menos
    Dado que el estudiante busca compañeros de estudio antes de un examen y tiene poco margen de tiempo
    Cuando ingresa "<criterio>" como "<tipo_criterio>" en el buscador de la plataforma
    Y confirma la búsqueda desde su "<dispositivo>" en un periodo de demanda "<demanda>"
    Entonces el sistema muestra la lista de resultados en <tiempo_máximo> segundos o menos

    Ejemplos:
      | criterio        | tipo_criterio        | dispositivo | demanda | tiempo_máximo |
      | MAT101          | código de asignatura | laptop      | normal  | 2             |
      | MAT101          | código de asignatura | celular     | alta    | 2             |
      | Álgebra lineal  | tema                 | laptop      | alta    | 2             |
      | Álgebra lineal  | tema                 | celular     | normal  | 2             |

  Esquema del escenario: Actualizar los filtros en 1 segundo o menos sin recargar la página
    Dado que el estudiante ya visualiza los resultados de búsqueda de compañeros de estudio
    Cuando aplica o cambia el filtro "<filtro>" con el valor "<valor>" dentro de la pantalla de resultados
    Entonces el sistema actualiza la lista filtrada en <tiempo_máximo> segundos o menos
    Y no recarga toda la página
    Y conserva los filtros ya seleccionados

    Ejemplos:
      | filtro                  | valor        | tiempo_máximo |
      | modalidad               | virtual      | 1             |
      | modalidad               | presencial   | 1             |
      | disponibilidad horaria  | noche        | 1             |
      | disponibilidad horaria  | tarde        | 1             |
      | carrera                 | Ingeniería   | 1             |
      | carrera                 | Psicología   | 1             |
