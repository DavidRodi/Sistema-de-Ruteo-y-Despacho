# Preparación del repositorio privado

## Qué contiene esta carpeta
Código allowlist de app/ y ruteo_sync/, dependencias bloqueadas, lanzadores,
documentación nueva sin historial operativo y una suite de seguridad sintética.
No se copió el README histórico, config de casos ni PROGRESO_SESION.md.
INVENTARIO_CODIGO.json registra las copias iniciales; MANIFIESTO_PREPARACION.json
registra el conjunto final y sus SHA256 tras los ajustes de preparación.

## Qué NO contiene
BD ni archivos WAL/SHM, respaldos, documentos Excel/PDF/IPMAIL, fotos,
plantillas/, exportaciones/, scratch/, registros ni entorno virtual.
La suite completa permanece intacta en el espacio de trabajo original.

## Publicación cancelada
Por indicación del propietario, no se creará remoto ni se publicará esta copia.
Git y GitHub CLI ya se prepararon localmente durante el intento cancelado;
no se creó repositorio ni se subió código. Los pasos siguientes son únicamente
referencia para una solicitud futura explícita, no autorización para ejecutarlos.

## Referencia histórica: antes de publicar
1. Validar cuenta, organización y repositorio PRIVADO autorizados.
2. Comprobar Git instalado desde un canal corporativo autorizado.
   No se ha creado un repositorio Git ni un commit en esta copia.
3. Autenticar localmente con el método autorizado. Nunca pegar tokens en chat,
   scripts, comandos guardados, URL remota ni archivos de configuración.
4. Revisar código/activos incluidos y sus licencias, sobre todo JS de terceros.
   Confirmar autorización de los mapeos internos en app/services/documento_hubs.py.
   El filtro técnico no sustituye aprobación de publicación de código interno.
5. Tras aprobar destino, ejecutar desde ESTA carpeta, no desde la carpeta operativa:

```text
git init -b main
git status --short
git add app ruteo_sync tests deploy Dockerfile .dockerignore pyproject.toml uv.lock .gitignore .gitattributes .editorconfig .env.example README.md SECURITY.md PREPARACION_GITHUB.md SEGURIDAD_USUARIOS.md VERIFICACION.md ABRIR_APP.bat CREAR_USUARIO.bat ACTIVAR_SUPERADMIN.bat INVENTARIO_CODIGO.json MANIFIESTO_PREPARACION.json
git diff --cached --stat
git diff --cached --check
```

6. Revisar el contenido preparado, no sólo los nombres; luego crear el primer
   commit local con identidad autorizada y mensaje `chore: preparar código inicial`.
7. Sólo después configurar la URL del remoto privado aprobado y publicar.
   No hay remoto ni publicación en esta preparación.

## Reglas recomendadas en GitHub
- main protegida, sin force push ni eliminación accidental.
- Ramas por cambio y pull requests con revisión.
- Pruebas automáticas cuando se apruebe un runner y su acceso al índice corporativo.
- Detección de secretos y análisis de dependencias según políticas de la organización.
- Acceso mínimo por equipo; revisar colaboradores externos.
- Git no sustituye backups de BD; etiquetas de código no revierten migraciones.

## Actualizaciones posteriores
Esta carpeta es una instantánea, no se sincroniza automáticamente con la app
operativa. Una vez creado el repositorio, acordar un único flujo de desarrollo:
cambio en rama, prueba, revisión y despliegue. No mantener dos fuentes editadas
independientemente. No copiar BD ni sobrescribir carpetas de datos para actualizar.
