@echo off
setlocal

color D

call :checkPermissions

echo Presione una tecla para comenzar la limpieza de cache...
pause > nul
cls

REM --- Limpiar temp de Windows ---
if exist "C:\Windows\Temp" (
    echo Limpiando C:\Windows\Temp ...
    rd /s /q "C:\Windows\Temp"
    md "C:\Windows\Temp"
)

REM --- Limpiar Prefetch ---
if exist "C:\WINDOWS\Prefetch" (
    echo Limpiando Prefetch ...
    del /s /f /q "C:\WINDOWS\Prefetch\*.*"
)

REM --- Limpiar carpeta temp del usuario ---
if defined temp (
    echo Limpiando %temp% ...
    del /s /f /q "%temp%\*.*"
    rd /s /q "%temp%"
    md "%temp%"
)

REM --- Otros posibles directorios de caché / logs ---
if exist "C:\Windows\tempor~1" rd /s /q "C:\Windows\tempor~1"
if exist "C:\Windows\temp" rd /s /q "C:\Windows\temp"
if exist "C:\Windows\tmp" rd /s /q "C:\Windows\tmp"

if exist "C:\Windows\ff*.tmp" del /s /f /q "C:\Windows\ff*.tmp"
if exist "C:\Windows\history" rd /s /q "C:\Windows\history"
if exist "C:\Windows\cookies" rd /s /q "C:\Windows\cookies"
if exist "C:\Windows\recent" rd /s /q "C:\Windows\recent"
if exist "C:\Windows\spool\printers" rd /s /q "C:\Windows\spool\printers"

if exist "C:\WIN386.SWP" del /f /q "C:\WIN386.SWP"

REM --- Limpiar eventos (logs) ---
for /F "tokens=*" %%G in ('wevtutil.exe el') do (
    echo Limpiando registro de eventos: %%G
    wevtutil.exe cl "%%G"
)

cls
echo LOGS Y CACHE HAN SIDO ELIMINADOS.
echo.
echo Presione una tecla para salir...
pause > nul
exit /b

:checkPermissions
fsutil dirty query %systemdrive% >nul 2>&1
if %errorLevel% NEQ 0 (
    echo Intente ejecutar este script como Administrador.
    echo.
    echo Presione una tecla para salir...
    pause > nul
    exit /b 1
)
exit /b 0
