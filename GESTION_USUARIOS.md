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

- No se cambian las contraseñas. El rol retirado Empleado se elimina sin
  sustitución automática; los demás roles conservan sus asignaciones.
- Cuentas anteriores reciben perfil/ID y 30 días de gracia desde la migración;
  no se inventan correos ni se impide su entrada por faltar correo.
- La migración es aditiva, idempotente y respaldada con SQLite backup + SHA256.
- La activación real exige un reinicio planificado; las pruebas usan bases temporales.
- La función Python `crear_cuenta` también exige correo y rechaza contraseñas
  elegidas por el llamador. Las cuentas heredadas se conservan por migración,
  no mediante una excepción del servicio de altas. Las pruebas usan fixtures propias.
- CLI: `uv run python -m app.services.auth usuario --nombre "Nombre" --correo correo --rol clave_del_rol`.
- Recuperación autorizada por consola privada conserva su límite de acceso local,
  aplica política nueva y obliga al usuario a cambiar de nuevo su clave temporal.

## Retiro del rol Empleado

- No existe como rol inicial, opción de alta ni valor predeterminado.
- No puede recrearse con esa clave ni ese nombre; sólo Superadmin está protegido.
- Las altas web y CLI exigen seleccionar explícitamente un rol existente.
- La migración retira sus vínculos de permisos y asignaciones; revoca las sesiones
  afectadas sin borrar las cuentas, perfiles, contraseñas ni historia de auditoría.
- Usuarios afectados quedan «Sin rol / Sin acceso». Un Superadmin puede asignarles
  un rol válido y activar la cuenta desde administración; no se elige uno por ellos.
- Cuentas sin asignación no reciben ningún rol al reiniciar ni pueden iniciar sesión.
- Antes de aplicar el retiro a una BD existente se crea respaldo SQLite verificado
  con SHA256. El retiro es transaccional e idempotente, sin reinicio en esta entrega.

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
