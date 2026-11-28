@echo off
chcp 65001 >nul
cd /d "%~dp0"
set /p LOGIN=Usuario (sin espacios): 
set /p NOMBRE=Nombre completo: 
set /p CORREO=Correo de contacto: 
set /p ROL=Clave del rol (obligatorio): 
uv run --no-sync --index-url https://pypi.ci.artifacts.walmart.com/artifactory/api/pypi/external-pypi/simple --allow-insecure-host pypi.ci.artifacts.walmart.com python -m app.auth "%LOGIN%" --nombre "%NOMBRE%" --correo "%CORREO%" --rol "%ROL%"
pause
