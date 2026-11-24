@echo off
chcp 65001 >nul
cd /d "%~dp0"
if not exist ".venv\Scripts\python.exe" (
    echo Falta el entorno Python. Revisa la instalacion en README.md.
    pause
    exit /b 1
)
REM Si nuestra app ya responde en este puerto, solo abrir el navegador.
.venv\Scripts\python.exe -c "import urllib.request; respuesta=urllib.request.urlopen('http://127.0.0.1:8000/entrar', timeout=2); assert b'Sistema de Ruteo y Despacho' in respuesta.read()" >nul 2>&1
if not errorlevel 1 (
    start "" "http://127.0.0.1:8000"
    exit /b 0
)
start "Sistema de Ruteo y Despacho - mantener abierta" cmd /k "".venv\Scripts\python.exe" -m uvicorn app.main:app --host 127.0.0.1 --port 8000"
powershell -NoProfile -Command "Start-Sleep -Seconds 3"
start "" "http://127.0.0.1:8000"
