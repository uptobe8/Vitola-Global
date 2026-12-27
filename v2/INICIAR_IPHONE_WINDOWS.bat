@echo off
cd /d "%~dp0"
where py >nul 2>nul
if %errorlevel%==0 (
  py -3 servidor.py --red-local --sin-navegador
) else (
  python servidor.py --red-local --sin-navegador
)
pause
