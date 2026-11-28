# Resultado de actualización — 24 de noviembre de 2026

- 316 fuentes seleccionadas coinciden con el proyecto original mediante SHA256.
- Suite distribuible completa desde github_preparado: **257 pruebas aprobadas**
  en 158.44 segundos. Una advertencia de deprecación Starlette/httpx; sin fallos.
- Regresión desde sistema_limpio: **27 pruebas aprobadas**, usuarios, sesiones y
  retiro de Empleado; 36.99 segundos. Misma advertencia, sin fallos.
- Ambas copias contienen los mismos archivos, verificados byte a byte y SHA256.
- Se actualizó la fixture distribuible de sesión en memoria; no requiere libros
  operativos ni accede a la base real.
- Gestión de usuarios, identificadores, política de contraseñas, enlace informativo
  de recuperación y retiro del rol Empleado incluidos.
- No se copian bases, usuarios reales, Excel, PDF, registros, .env ni entornos.
- No se reinició el servidor, no se ejecutó la migración operativa y no se publicó
  en GitHub. Recuperación por correo permanece desactivada.
- Se usó el entorno de dependencias existente del proyecto original; no fue una
  instalación limpia ni una validación en otra computadora o navegador.
- El escaneo de tipos y patrones de secretos es técnico y limitado, no certificación.

## Respaldos previos

- respaldos/github_antes_autonomo_20261124_024639_711893
- respaldos/sistema_limpio_antes_actualizar_20261124_025053_348256

Los resultados históricos de VERIFICACION.md se conservan como referencia.
La integridad final está en MANIFIESTO_PREPARACION.json (no incluye su propio hash).
