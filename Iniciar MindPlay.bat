@echo off
cd /d "%~dp0"
start "MindPlay Server" /min node server.js
set /a attempts=0
:waitloop
powershell -NoProfile -Command "try { Invoke-WebRequest -Uri http://127.0.0.1:4173/ -TimeoutSec 1 | Out-Null; exit 0 } catch { exit 1 }" >nul 2>&1
if not errorlevel 1 goto ready
set /a attempts+=1
if %attempts% geq 15 goto failed
timeout /t 1 /nobreak >nul
goto waitloop
:ready
start "" http://localhost:4173
exit /b 0
:failed
echo No se pudo iniciar MindPlay. Comprueba que Node.js este instalado y que el puerto 4173 este disponible.
pause
