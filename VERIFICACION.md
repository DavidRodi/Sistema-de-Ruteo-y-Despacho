# Verificación de la preparación local

## Actualización del 24 de noviembre de 2026

Se sincronizaron las fuentes vigentes de app, ruteo_sync y deploy, los lanzadores
actualizados y la suite sintética distribuible. Incluye gestión de usuarios,
recuperación informativa inactiva y retiro definitivo del rol Empleado.
Las mediciones siguientes son históricas y no sustituyen los resultados de la
suite actual, indicados en RESULTADO_ACTUALIZACION.md. No se probó contra la BD
operativa ni se reinició el servicio. Las dos copias se comparan con SHA256.

## Resultados históricos

- Suite final endurecida en copia distribuible: **131 pruebas aprobadas**, una
  advertencia de deprecación Starlette/httpx; ninguna prueba fallida.
- Regresión ampliada original: 141 aprobadas y cinco fallos de expectativas de
  bitácora. Los mismos cinco se reprodujeron con el código PRE del respaldo;
  no se modificaron pruebas históricas para ocultarlos.
- Validación Excel sintética de 2000 filas x 30 columnas: 0.216 segundos local.
  No equivale a una prueba de carga ni garantiza latencia en otro servidor.
- Comparación de 17 tablas reales con respaldo PRE, sólo lectura: idénticas.
- Limpieza conservadora: Dashboard evita relaciones no utilizadas, 4 SQL a 1
  en prueba sintética de 80 rutas/640 tiendas (24.7 ms a 6.2 ms local).
- Ruff F sin errores; navegador Ruteo y Dashboard: 2 pruebas aprobadas.
- Ver deploy/REVISION_FLUIDEZ.md para mediciones y límites de esta revisión.
- Ver deploy/ENDURECIMIENTO.md para límites, recuperación y pendientes.
- Status/Despacho completos autónomos: paquetes XLSX válidos, tipos y defensas
  contra fórmulas desde capturas; probados sin plantillas operativas.
- Arranque de aplicación con BD temporal vacía: login y recurso estático HTTP 200.
- No se utilizaron bases operativas para estas pruebas.
- Caches y BD vacía generada por importación durante la primera ejecución se
  retiraron de la copia y se conservaron en carpeta temporal fuera del proyecto.
- conftest distribuible configura RUTEO_BD=:memory: antes de importar la app.
- Los archivos fuente copiados se compararon con SHA256.
- Revisión estática independiente: no encontró credenciales confirmadas en fuente;
  detectó pruebas históricas con casos potencialmente operativos, que NO están
  incluidas en esta selección. Tampoco se distribuye su conftest histórico.
- Escaneo final de extensiones y patrones básicos: consultar manifiesto.
- No se ha realizado instalación limpia de dependencias ni prueba en otra máquina.
- No se han probado OCR real Linux, automatización Excel ni despliegue en servidor.
- Adaptador Tesseract probado con respuesta sintética. OCR online deshabilitado
  por defecto hasta validar recursos/concurrencia/dimensiones.
- Docker no disponible: build y escaneo de imagen Linux pendientes. Resolver CA
  corporativa/TLS en build aprobado antes de publicar (ver deploy/PRUEBAS_EN_LINEA.md).
- Durante aquella validación Git no estaba disponible. Actualmente las herramientas
  están preparadas, pero la publicación fue cancelada: no hay commit ni remoto.

La revisión técnica no autoriza publicar código interno ni certifica ausencia
absoluta de secretos. Se requiere destino privado aprobado y revisión de activos
propietarios/licencias antes de compartir.
