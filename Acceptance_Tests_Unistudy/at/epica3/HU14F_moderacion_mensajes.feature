# language: es
Característica: HU14F - Moderación de mensajes sensibles
  Como estudiante universitario
  Quiero contar con moderación que no permita que reciba mensajes que puedan dañar mi sensibilidad en contra de mi voluntad
  Para cuidar mi salud mental

  Esquema del escenario: Bloquear un mensaje con lenguaje explícito o insultos
    Dado que un usuario intenta enviar un mensaje que contiene "<tipo_contenido>" que vulnera las normas de convivencia
    Cuando presiona "Enviar"
    Entonces el sistema de moderación automática bloquea la entrega del mensaje
    Y aparece la advertencia "Tu mensaje no pudo ser enviado porque infringe las normas de convivencia y respeto de la plataforma"

    Ejemplos:
      | tipo_contenido                  |
      | lenguaje explícito              |
      | insultos directos al compañero  |
      | insultos y lenguaje explícito   |

  Esquema del escenario: Reportar un mensaje vulgar que evitó la moderación automática
    Dado que un mensaje con "<tipo_contenido>" evitó la moderación automática
    Y se mostró en el chat
    Cuando el estudiante hace clic en las opciones del mensaje
    Y selecciona "Reportar contenido sensible"
    Entonces el sistema oculta inmediatamente el mensaje
    Y ingresa una alerta en la cola de revisión del equipo de moderación

    Ejemplos:
      | tipo_contenido       |
      | vulgaridades         |
      | lenguaje explícito   |
      | insultos             |
