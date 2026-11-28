# Usuarios y seguridad

## Acceso
Sólo SUPERADMIN puede abrir `/admin` o ejecutar sus operaciones. El menú ahora
se llama **Usuarios y seguridad**. Las operaciones conservan la autorización
servidor, control de origen, reserva de escritor SQLite y auditoría existentes.

## Estructura
1. **Acciones:** catálogo técnico existente que el servidor realmente protege.
2. **Permisos:** conjuntos reutilizables con nombre, descripción y acciones.
3. **Roles:** reciben exclusivamente permisos reutilizables; nunca acciones sueltas.
4. **Usuarios:** reciben un rol principal; no admiten excepciones de acciones.

Crear un permiso NO concede acceso hasta asignarlo a un rol y ese rol a un usuario.
El servidor rechaza también los POST manuales que intenten asignar acciones a roles
 o usuarios. Superadmin es la excepción protegida de administración total.

### Conversión de configuraciones anteriores
Al iniciar con el código nuevo se convierte cada conjunto de acciones directas de
un rol en un permiso vinculado. Las excepciones personales de roles vigentes se convierten en roles
individuales con su permiso propio, sin heredar accesos adicionales. Las columnas
legadas quedan vacías y ya no conceden autoridad. No se modifica la contraseña.
Antes de convertir una BD en disco se crea respaldo SQLite consistente, se verifica
su integridad y se escribe SHA256. La conversión es transaccional e idempotente y
registra auditoría. Debe activarse mediante un reinicio planificado, no en caliente.
Las capacidades antes implícitas (Dashboard, exportaciones y notas) se conservan
una sola vez como acciones explícitas; los permisos nuevos no las reciben solos.

## Rol retirado
Empleado desaparece del catálogo y no vuelve a sembrarse. No hay rol por defecto:
las altas exigen elegir uno vigente. La migración revoca sus sesiones y retira
sus asignaciones y vínculos sin borrar cuentas ni conceder un rol sustituto.
Usuarios afectados quedan sin rol y sin acceso hasta asignación explícita por
Superadmin. Las excepciones del rol retirado tampoco se convierten en otro rol.
Se conserva auditoría; el retiro requiere respaldo y reinicio planificado.

## Uso
- **Permisos:** Crear permiso, buscar acciones, seleccionarlas y revisar antes
  de confirmar. Editar exige motivo y versión vigente. No se elimina si lo usa un rol.
- **Roles:** crear/editar el rol y buscar/seleccionar sus permisos. No hay selector de acciones.
- **Usuarios:** asignar rol, activar/desactivar y consultar Ver acceso para saber
  qué acciones tiene y de dónde provienen. El formulario exige versión vigente.
- **Historial:** últimos 30 cambios de seguridad con antes/después; sólo lectura.
- SUPERADMIN no se modifica, ni se deja al sistema sin un administrador activo.
- Cambiar un permiso repercute en los roles vinculados en la siguiente operación,
  sin esperar a cerrar sesión; no existe otra vía de acciones personales.

## Alcance de esta entrega
Dashboard tiene `ver.dashboard`. Cada Excel exige `ver.<vista>` y
`exportar.<vista>`. Notas usan `crear.nota`/`eliminar.nota`, independientes de tiendas.
Ruteo, Status y Despacho se autorizan por separado; botones y enlaces se omiten
cuando no están autorizados y los endpoints verifican los permisos igualmente.
Los avisos y la bitácora filtran datos exclusivos de pantallas no autorizadas.
Completa/parcial comparten Transferencia; catálogos e importación todavía agrupan
varias operaciones. Sus nombres no representan restricciones independientes.
TARIMAS conserva su alias legado; autorizar sólo tarimas_ruta no concede edición.
Ocultar columnas no restringe lectura ni exportación. No hay límites nuevos por
fecha, ruta o área. Tampoco hay reseteo de contraseña, múltiples roles por usuario,
roles desactivables, aprobaciones de dos administradores ni borrado de auditoría.
La revisión visual de cambios es ayuda de UI, no sustituye validación servidor.

## Pruebas
Pruebas HTTP aisladas: `tests/webapp/test_jerarquia_permisos.py`,
`test_seguridad_paquetes.py` y `test_permisos.py`. Renderizado sin BD:
`test_controles_autorizados.py`.
Vista QA opcional en memoria y sólo lectura: `scratch/qa_seguridad_demo.py`;
no montarla en el servidor operativo. Sus datos son ficticios y no tiene POST.
