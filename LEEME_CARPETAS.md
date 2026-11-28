# Dos copias preparadas del sistema

- **github_preparado**: código, configuración de ejemplo, documentación y pruebas
  sintéticas para revisión y posterior envío a un repositorio privado autorizado.
- **sistema_limpio**: el mismo código verificado para instalar desde cero. Consultar
  README.md para crear entorno, cuenta inicial y SUPERADMIN antes del arranque.

Ambas contienen los cambios actuales de seguridad, eficiencia, gestión de usuarios,
ID automático, correo de contacto, cambio obligatorio y vencimiento de contraseña.
Empleado está retirado; los usuarios afectados quedan sin rol ni acceso hasta
reasignación explícita. «Olvidé mi contraseña» abre sólo un aviso informativo:
no hay envíos ni recuperación habilitada. No se publicará nada en GitHub.
No son dos desarrollos independientes: la fuente de trabajo sigue siendo el
proyecto original. Las copias no se sincronizan automáticamente.

## Qué significa limpio
No se copian ruteo.db, cuentas, roles personalizados, sesiones, rutas, capturas,
Excel, PDF, IPMAIL, respaldos, registros, plantillas privadas ni .venv.
El catálogo inicial y sus roles base se inicializan desde código. No existen
usuarios ni contraseñas predeterminadas. Catálogos y documentos operativos deben
cargarse después desde fuentes autorizadas.

## Uso seguro
- No ejecutar los comandos de creación de cuentas desde la carpeta original.
- Revisar RUTEO_BD: una variable heredada podría apuntar a una base existente.
  Elegir explícitamente una base nueva dentro de la instalación nueva.
- No abrir ABRIR_APP.bat al lado del sistema activo esperando una instancia
  diferente: usa el puerto 8000 y reutiliza un servidor existente que responda.
- Instalar y probar en una carpeta/máquina separada, con BD nueva y puerto libre.
- No se reinició el sistema activo ni se publicó código. El despliegue online
  conserva los pendientes descritos en deploy/ENDURECIMIENTO.md.
- Estas copias no incluyen todas las pruebas históricas ni datos de producción.

MANIFIESTO_PREPARACION.json contiene los hashes SHA256 de los archivos copiados.
INVENTARIO_CODIGO.json es el inventario actualizado de fuentes del proyecto.
La verificación técnica no sustituye autorización corporativa ni revisión de licencias.
