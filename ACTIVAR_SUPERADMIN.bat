@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo Activacion local del primer Superadmin. Se creara un respaldo de SQLite.
.venv\Scripts\python.exe -c "from app.administracion import main; import sys; sys.argv = [sys.argv[0], input('Usuario existente: ').strip()]; main()"
pause
