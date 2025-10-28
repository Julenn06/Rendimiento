@echo off
title Ultra Cleaner - Fusion Edition (Verbose)
color 0A
setlocal enabledelayedexpansion

::============================================================
:: VERIFICAR PERMISOS DE ADMINISTRADOR
::============================================================
call :checkPermissions

cls
echo ============================================================
echo      Windows Cleaner - Fusion Edition
echo ============================================================
echo.

::============================================================
:: SOLICITAR DISCO
::============================================================
set /p disco=Introduce la letra del disco donde ejecutar la limpieza (Ejemplo: C): 
if not exist %disco%:\ (
    echo [ERROR] Disco no valido o inaccesible.
    pause
    exit /b
)

pushd %disco%:\ || (
    echo [ERROR] No se puede acceder al disco especificado.
    pause
    exit /b
)

echo.
echo ============================================================
echo   INICIANDO PROCESO DE LIMPIEZA EN EL DISCO %disco%:\
echo ============================================================
echo.

::============================================================
:: ELIMINAR ARCHIVOS BASURA (VERBOSO)
::============================================================
echo [+] Eliminando archivos temporales y de log...
for %%x in (log tmp temp swp bak bak2 dmp err old chk backup webcache sqlite lst ~ gid wlog prv etl thumbs recovery trace logold) do (
    for /r %%i in (*.%%x) do (
        del /s /q /a /f "%%i" 2>&1 || echo     [NO SE PUDO BORRAR] %%i
    )
)

::============================================================
:: LIMPIEZA DE CARPETAS TEMP
::============================================================
if /i "%disco%"=="C" (
    echo [+] Limpiando carpetas TEMP...
    for %%d in ("%disco%:\Windows\Temp" "%temp%") do (
        echo   - Limpiando: %%d
        for /r "%%d" %%i in (*.*) do (
            echo     - %%i
            del /s /q /a /f "%%i" 2>&1 || echo       [NO SE PUDO BORRAR] %%i
        )
        rd /s /q "%%d" 2>nul
        md "%%d" 2>nul
)

echo [+] Limpiando Prefetch...
for /r "%disco%:\Windows\Prefetch" %%i in (*.*) do (
    echo   - %%i
    del /s /q /a /f "%%i" 2>&1 || echo     [NO SE PUDO BORRAR] %%i
)

echo [+] Borrando accesos recientes...
for /r "%disco%:\Windows\Recent" %%i in (*.*) do (
    echo   - %%i
    del /s /q /a /f "%%i" 2>&1 || echo     [NO SE PUDO BORRAR] %%i
)
rd /s /q "%disco%:\Windows\Recent" 2>nul

echo [+] Vaciando cola de impresión...
for /r "%disco%:\Windows\System32\spool\PRINTERS" %%i in (*.*) do (
    echo   - %%i
    del /s /q /a /f "%%i" 2>&1 || echo     [NO SE PUDO BORRAR] %%i
)
rd /s /q "%disco%:\Windows\System32\spool\PRINTERS" 2>nul
md "%disco%:\Windows\System32\spool\PRINTERS" 2>nul

echo [+] Eliminando archivos especiales antiguos...
for %%f in ("%disco%:\WIN386.SWP") do (
    if exist "%%f" (
        echo   - %%f
        del /s /q /a /f "%%f" 2>&1 || echo     [NO SE PUDO BORRAR] %%f
    )
)

    rd /s /q /a /f "%disco%:\Windows\tempor~1" 2>nul
    rd /s /q /a /f "%disco%:\Windows\tmp" 2>nul
    rd /s /q /a /f "%disco%:\Windows\ff*.tmp" 2>nul
    rd /s /q /a /f "%disco%:\Windows\history" 2>nul
    rd /s /q /a /f "%disco%:\Windows\cookies" 2>nul

    echo [+] Limpiando cache de Windows Update...
    for /r "%disco%:\Windows\SoftwareDistribution\Download" %%i in (*.*) do (
        echo   - %%i
        del /s /q /a /f "%%i" 2>&1 || echo     [NO SE PUDO BORRAR] %%i
    )
    rd /s /q /a /f "%disco%:\Windows\SoftwareDistribution\Download" 2>nul
)

::============================================================
:: ELIMINAR ARCHIVOS DE INSTALACIÓN DE WINDOWS
::============================================================
if /i "%disco%"=="C" (
    echo [+] Eliminando archivos de instalación de Windows...
    rd /s /q "%disco%:\Windows\Installer" 2>nul
)

::============================================================
:: OPTIMIZACIONES EXTRA
::============================================================
echo [+] Vaciando cache DNS...
ipconfig /flushdns >nul

if /i "%disco%"=="C" (
    echo [+] Borrando cache de miniaturas...
    rd /s /q /a /f "%userprofile%\AppData\Local\Microsoft\Windows\Explorer" 2>nul
)
echo [+] Vaciando papelera...
rd /s /q /a /f %disco%:\$Recycle.Bin 2>nul

::============================================================
:: DESFRAGMENTACION DEL DISCO (OPCIONAL)
::============================================================
echo [+] Iniciando desfragmentación del disco (opcional)...
defrag %disco%: /U /V

::============================================================
:: EVENTOS DE WINDOWS
::============================================================
echo [+] Borrando registros de eventos...
for /F "tokens=*" %%G in ('wevtutil.exe el') DO (
    call :do_clear "%%G"
)

::============================================================
:: FINAL
::============================================================
popd
echo.
echo ============================================================
echo   LIMPIEZA COMPLETA - TODOS LOS LOGS Y CACHE ELIMINADOS
echo ============================================================
echo.
echo Press any key to exit...
pause > nul
exit

::============================================================
:: FUNCIONES
::============================================================
:checkPermissions
fsutil dirty query %systemdrive% >nul 2>&1
if %errorLevel% NEQ 0 (
    echo [ERROR] Este script requiere permisos de Administrador.
    echo.
    echo Press any key to exit...
    pause > nul
    exit
)

exit /b

:do_clear
echo   - Clearing log: %1
wevtutil.exe cl %1 >nul 2>&1
goto :eof
