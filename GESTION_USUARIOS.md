# Gestión de usuarios y contraseñas

## Alcance de esta entrega

Usuarios reciben un ID numérico automático en `perfiles_usuario` (SQLite
AUTOINCREMENT, no reutiliza IDs eliminados). El login continúa como clave técnica
de `cuentas` para no romper relaciones, sesiones ni historial. No se cambian las
claves primarias de todas las tablas operativas en esta entrega.

## Altas administradas

- Superadmin proporciona usuario, nombre, correo de contacto y rol.
- El ID se asigna solo. Correo válido, normalizado y único sin distinguir mayúsculas.
- Contraseña inicial igual al usuario normalizado, guardada mediante scrypt y sal.
- Primera sesión sólo permite cambiar contraseña o salir; no autoriza operaciones.
- Cambio requiere contraseña actual, confirmación y CSRF ligado a sesión.
- Nueva contraseña: 8–12 caracteres, una mayúscula ASCII, un número y un signo,
  sin espacios; no exige minúsculas. No permite repetir usuario ni clave anterior.
- Al cambiar se revocan todas las sesiones; hay que iniciar sesión de nuevo.
- A los 30 días exactos vuelve a exigir el cambio, también en sesión abierta.
- El enlace Cambiar contraseña permite cambiarla antes del vencimiento.

La clave inicial igual al usuario es predecible: entregar el alta por un canal
interno controlado y realizar el primer acceso cuanto antes. No es MFA ni sustituye
SSO corporativo. Nunca usar una contraseña corporativa en este formulario local.

## Compatibilidad y activación

- No se cambian las contraseñas ni roles existentes.
- Cuentas anteriores reciben perfil/ID y 30 días de gracia desde la migración;
  no se inventan correos ni se impide su entrada por faltar correo.
- La migración es aditiva, idempotente y respaldada con SQLite backup + SHA256.
- La activación real exige un reinicio planificado; las pruebas usan bases temporales.
- La función Python `crear_cuenta` también exige correo y rechaza contraseñas
  elegidas por el llamador. Las cuentas heredadas se conservan por migración,
  no mediante una excepción del servicio de altas. Las pruebas usan fixtures propias.
- CLI: `uv run python -m app.services.auth usuario --nombre "Nombre" --correo correo`.
- Recuperación autorizada por consola privada conserva su límite de acceso local,
  aplica política nueva y obliga al usuario a cambiar de nuevo su clave temporal.

## Correo: sigue inactivo

El correo registrado es sólo contacto, NO se marca como verificado ni habilita OTP.
No hay envíos, Graph, SMTP ni recuperación pública. El módulo futuro tiene una
metadata separada y permanece desconectado. Ver RECUPERACION_CORREO_PENDIENTE.md.

## Limitaciones

No se renumeran registros ni se reconstruyen todas las PK del sistema. No hay
validación DNS ni de pertenencia del correo y no se impone dominio corporativo
sin una lista aprobada. Para publicar fuera de ambiente controlado se requiere
HTTPS, controles corporativos y revisión de seguridad; la contraseña inicial
predecible necesita aprobación y preferiblemente debe sustituirse por invitación.
