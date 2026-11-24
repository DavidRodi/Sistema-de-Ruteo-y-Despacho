# Recuperación por correo — PREPARADA, NO ACTIVADA

## Estado y alcance

Esta entrega no habilita envíos, no configura Microsoft Graph/SMTP/SSO y no
modifica el acceso actual. No requiere credenciales ni servicios de correo.
No cambia contraseñas existentes, creación de usuarios, roles ni permisos.
La entrega posterior GESTION_USUARIOS.md implementa por separado ID numérico de
usuario, correo de contacto, contraseña inicial igual al usuario, primer cambio y
vencimiento de 30 días. Esas funciones no activan este módulo de recuperación.

## Piezas preparadas

- `app/services/recuperacion.py`: lógica de solicitud, verificación y cambio.
- `app/models/recuperacion.py`: tablas separadas de la metadata operativa.
- `app/views/templates/recuperacion.html`: pantalla informativa publicada en GET
  `/recuperar`, enlazada debajo del login mediante «Olvidé mi contraseña».
  Los formularios por pasos siguen inactivos.
- `tests/webapp/test_recuperacion_preparada.py`: correo falso, SQLite temporal.

La configuración del servicio está apagada por defecto. La fábrica de la app NO
lo instancia, NO importa sus modelos y NO registra endpoints de envío,
verificación ni restablecimiento. Sólo se publica la pantalla informativa.
No hay bandera ambiental que active la función. Cambiar `habilitada` en una
instancia aislada no publica formularios ni conecta un proveedor de correo.
La ruta GET informativa fija disponibilidad falsa e ignora parámetros de activación.
Incluso si se renderiza la plantilla sin contexto, muestra sólo un aviso inactivo.

## Flujo de dominio probado, no publicado

1. Solicitud por usuario/correo; respuesta genérica independientemente de existencia.
2. Sólo contactos previamente verificados y cuentas activas pueden recibir códigos.
3. Código criptográfico de 8 dígitos, un uso, máximo 5 minutos y 5 intentos.
4. Reenvío con espera de 60 segundos e invalidación de desafíos/autorizaciones previos.
5. Límites persistentes: 3 solicitudes por identificador y 10 por origen / 15 minutos.
6. Código protegido mediante HMAC con clave externa de al menos 32 bytes;
   no se registra código, contraseña ni autorización temporal en auditoría.
7. Verificar produce autorización aleatoria de un uso, de hasta 5 minutos;
   NO crea sesión de usuario ni concede acceso operativo.
8. Nueva contraseña: 8–12 caracteres, al menos mayúscula ASCII, número ASCII
   y signo; sin espacios; diferente del usuario y la contraseña anterior.
   No obliga a minúsculas. Se conserva scrypt y sal aleatoria del acceso actual.
9. Cambio transaccional, invalidación de todos los desafíos y sesiones de la cuenta.
   Cambiar contraseña, correo o activación durante el proceso impide completarlo.
10. Fallos de entrega invalidan el desafío y no exponen detalles al solicitante.

## Condiciones OBLIGATORIAS antes de autorizar una activación futura

No es una integración lista para producción. No habilitar sólo cambiando un booleano.

- Aprobación de Identidad/Seguridad y decisión SSO frente a contraseñas locales.
- Proveedor corporativo autorizado, buzón de servicio y permisos mínimos acotados;
  ningún buzón personal, contraseña corporativa o secreto dentro del repositorio.
- Incorporación y verificación del correo en administración, normalización,
  unicidad y protección/auditoría de cambios; no auto-verificar correos declarados.
- Migración explícita con respaldo para el esquema separado; mantenimiento y
  depuración de desafíos y contadores expirados conforme a retención autorizada.
- Adaptador HTTP revisado: HTTPS, CSRF, SameSite/HttpOnly/Secure, estado de
  recuperación separado de la sesión normal y sin secretos en URL/HTML/logs.
- Validación de longitud/formato y límites de tamaño/cuerpo en las rutas futuras.
- Control de tráfico global y por origen, resolución confiable de proxy/IP;
  límites por cuenta canónica además del identificador. No confiar X-Forwarded-For
  sin política de proxy. Protección contra agotamiento de contadores/almacenamiento.
- Entrega en cola aprobada y respuestas uniformes en contenido/estado y tiempo:
  el servicio aislado envía sincrónicamente; NO garantiza resistencia a enumeración
  por tiempos. No exponerlo directamente desde una ruta pública.
- Aviso de cambio completado al correo y monitoreo operativo sin secretos;
  reintentos de entrega no deben duplicar ni restaurar códigos consumidos.
- Custodia/rotación de clave HMAC, estrategia de invalidación y recuperación.
- Pruebas concurrentes, de abuso, HTTP, accesibilidad y seguridad de punta a punta
  en ambiente autorizado antes de publicar; nunca usar cuentas reales para QA.
- Revisar política de contraseña, MFA para administradores y reglas de vencimiento
  con Seguridad; el módulo NO cambia hoy la política global de autenticación.

## Uso hoy

Continuar usando el sistema normalmente. No hay que configurar correos, registrar
credenciales, crear tablas ni reiniciar el servidor para esta preparación.
