# Sistema de Ruteo y Despacho

Aplicación interna Python + FastAPI + HTMX + SQLAlchemy + SQLite para Ruteo,
Status, Base de despacho, Dashboard y administración de accesos.

**Destino: repositorio privado dentro de una organización autorizada.**
Esta copia no contiene base operativa, documentos fuente ni respaldos.
No es una configuración aprobada para exponer el servicio a Internet.

## Requisitos
- Python 3.11 o superior y `uv`.
- Acceso al índice corporativo de paquetes (VPN/red autorizada).
- OCR: Windows OCR en Windows; Tesseract español+inglés en Linux (incluido en Dockerfile).
- La automatización Excel heredada necesita Windows/Excel; el arranque web no.

## Instalación en PowerShell
Desde esta carpeta:

```powershell
uv venv
uv sync --frozen --index-url https://pypi.ci.artifacts.walmart.com/artifactory/api/pypi/external-pypi/simple --allow-insecure-host pypi.ci.artifacts.walmart.com
```

No copiar el entorno Python de otra computadora. `uv.lock` fija dependencias.

## Primer arranque local
```powershell
uv run --no-sync --index-url https://pypi.ci.artifacts.walmart.com/artifactory/api/pypi/external-pypi/simple --allow-insecure-host pypi.ci.artifacts.walmart.com python -m app.services.auth administrador --nombre "Administrador local"
uv run --no-sync --index-url https://pypi.ci.artifacts.walmart.com/artifactory/api/pypi/external-pypi/simple --allow-insecure-host pypi.ci.artifacts.walmart.com python -m app.controllers.administracion administrador
uv run --no-sync --index-url https://pypi.ci.artifacts.walmart.com/artifactory/api/pypi/external-pypi/simple --allow-insecure-host pypi.ci.artifacts.walmart.com python -m uvicorn app.main:app --host 127.0.0.1 --port 8000
```

El primer comando solicita contraseña localmente y no la muestra. El segundo
activa el primer SUPERADMIN y crea un respaldo; sólo funciona si todavía no existe
uno activo. No hay cuentas ni contraseñas predeterminadas.
Abrir http://127.0.0.1:8000. Se crea una base vacía; no aparecen rutas hasta cargarlas.

## Base y configuración
Por defecto se utiliza `ruteo.db` junto al proyecto. `RUTEO_BD` permite otra ruta:

```powershell
$env:RUTEO_BD = 'C:\datos-ruteo-pruebas\ruteo.db'
```

Crear previamente la carpeta padre. La variable debe ser la misma para altas,
administración y servidor. `.env.example` es documentación: la aplicación **no**
carga archivos `.env` automáticamente.

## Aplicación web autónoma
- Status y Despacho ligero/completo se generan desde código, sin plantillas externas.
- Status completo XLSX incluye tabla e indicadores de instantánea, NO VBA.
- El legado XLSM sólo se habilita indicando una plantilla aprobada explícita
  en RUTEO_PLANTILLA_STATUS; no es necesario para el uso normal.
- Cargar catálogos e importaciones desde la interfaz con entradas autorizadas.
- El ejemplo Dispatch requiere una fuente aprobada en RUTEO_DISPATCH_EJEMPLO.
- El módulo CLI Excel heredado requiere `config.toml` local y libros autorizados;
  no forma parte del arranque web básico ni de la prueba distribuible.

## Pruebas incluidas
```powershell
uv run --no-sync --index-url https://pypi.ci.artifacts.walmart.com/artifactory/api/pypi/external-pypi/simple --allow-insecure-host pypi.ci.artifacts.walmart.com python -m pytest -q
```

Suite de seguridad seleccionada con bases temporales y datos ficticios. No es
la suite histórica completa: se excluyeron pruebas que dependen de casos reales,
plantillas privadas o fixtures no revisadas. No implica certificar toda la app.

## Control de versiones
Ver `PREPARACION_GITHUB.md` antes del primer commit. No se ha configurado remoto,
publicado código ni creado credenciales. `SEGURIDAD_USUARIOS.md` explica RBAC.
Ver `SECURITY.md` y `deploy/PRUEBAS_EN_LINEA.md` para requisitos del piloto HTTPS,
volumen persistente, primer administrador, respaldo y validación antes de operar.
Dockerfile es un candidato pendiente de build/escaneo Linux, no un despliegue activo.
