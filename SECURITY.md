# Seguridad y alcance

Proyecto interno: utilizar únicamente repositorios privados y alojamiento aprobados.
No reportar vulnerabilidades mediante issues públicos. Utilizar el canal privado
de seguridad de la organización propietaria, a definir antes de dar acceso externo.

## Datos
No versionar documentos operativos, licencias, datos personales, bases, sesiones,
respaldos ni secretos. .gitignore previene adiciones accidentales, pero no elimina
archivos ya rastreados ni sustituye revisión de contenido o detección de secretos.
Las contraseñas ficticias de tests no son credenciales del servicio.

## Límites conocidos
- SQLite no implica cifrado del archivo: proteger almacenamiento y respaldos.
- Una instancia y almacenamiento local persistente compatible; no compartir WAL
  entre réplicas o mediante una carpeta de red.
- Migraciones aditivas al inicio; revisar y respaldar antes de actualizar.
- Autorización por acción/campo; ocultar columnas no restringe lectura/exportación.
- Varias acciones siguen agrupadas (exportación/consulta, Dashboard/Status,
  modalidades de transferencia, catálogos). No asumir granularidad inexistente.
- Verificar aplicación de claves foráneas por conexión antes de producción.

## Antes de acceso en línea
Revisar HTTPS/proxy confiable, cookies Secure, CSRF, límites de intentos de login,
red y grupos permitidos, registros sin secretos, restauración de respaldos,
retención de información, dependencias y permisos de archivos. No exponer Uvicorn
directamente a Internet. Estos requisitos no están resueltos por esta copia.
No ejecutar scripts extraídos de casos de soporte como parte del despliegue.
