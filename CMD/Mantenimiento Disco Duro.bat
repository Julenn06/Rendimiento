@echo off
color 2
title Mantenimiento y Comprobacion del Disco - Herramientas Avanzadas

:: Verificar si el script se esta ejecutando como administrador
openfiles >nul 2>&1
if %errorlevel% NEQ 0 (
    echo ERROR: Este script debe ejecutarse como administrador.
    echo Por favor, reinicie el script con permisos de administrador.
    timeout /t 10
    exit /b
)

echo *********************************************
echo *** Comenzando el mantenimiento del disco ***
echo *********************************************
timeout /t 2 >nul

:: Obtener la unidad del sistema (por si no es C:)
for /f "tokens=3" %%i in ('reg query "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v SystemRoot') do set sistema=%%i
set unidad=%sistema:~0,2%

:seleccionar_disco
echo.
set /p disco=Seleccione una unidad para optimizar (por ejemplo, C o C:): 

:: Quitar espacios y formatear
set "disco=%disco: =%"
for %%A in (%disco%) do set disco=%%~A
set disco=%disco:~0,1%
set disco=%disco::=%

if "%disco%" NEQ "" (
    set disco=%disco:~0,1%:
)

:: Verificar si la unidad existe
echo Comprobando si la unidad %disco% existe...
if exist "%disco%\" (
    echo El disco %disco% ha sido seleccionado para el mantenimiento.
) else (
    echo ERROR: La unidad %disco% no existe o es invalida.
    goto seleccionar_disco
)

:: Preguntar por tipo de verificacion
echo.
echo Seleccione el tipo de mantenimiento:
echo 1. Verificacion RAPIDA
echo 2. Verificacion COMPLETA
set /p modo=Elija una opcion (1/2): 

if "%modo%"=="1" (
    goto mantenimiento_rapido
) else if "%modo%"=="2" (
    goto mantenimiento_completo
) else (
    echo Opcion invalida. Intente de nuevo.
    goto seleccionar_disco
)

:mantenimiento_rapido
echo.
echo Iniciando mantenimiento RAPIDO en %disco%...
timeout /t 2 >nul

:: Verificacion de errores sin reparar
echo [1/3] CHKDSK en modo lectura:
chkdsk %disco%
echo.

:: Verificar salud SMART
echo [2/3] Estado SMART del disco:
wmic diskdrive get status
echo.

:: Verificar tipo de disco (HDD/SSD)
echo [3/3] Tipo de unidad:
powershell -Command "Get-PhysicalDisk | Select FriendlyName, MediaType"
echo.

echo Mantenimiento rapido finalizado.
pause
exit

:mantenimiento_completo
echo.
echo Iniciando mantenimiento COMPLETO en %disco%...
timeout /t 2 >nul

:: Verificar tipo de disco
echo [1/8] Tipo de unidad:
powershell -Command "Get-PhysicalDisk | Select FriendlyName, MediaType"
echo.

:: Verificacion SMART
echo [2/8] Estado SMART del disco:
powershell -Command "Get-WmiObject -Namespace root\wmi -Class MSStorageDriver_FailurePredictStatus | Select InstanceName, PredictFailure"
echo.

:: Comprobacion inicial con CHKDSK sin reparar
echo [3/8] CHKDSK en modo lectura:
chkdsk %disco%
echo.

:: Reparacion CHKDSK completa
echo [4/8] Reparacion de disco con CHKDSK /F /R /X:
chkdsk %disco% /F /R /X
echo.
echo Si CHKDSK requiere reiniciar el sistema, por favor reinicie para completar la reparacion.

set /p reiniciar=¿Deseas reiniciar ahora? (S/N): 
set reiniciar=%reiniciar:~0,1%
if /i "%reiniciar%"=="S" (
    echo Reiniciando el sistema...
    shutdown /r /f /t 0
    exit
)

:: Comprobacion de archivos del sistema
echo [5/8] Comprobacion de archivos del sistema (SFC):
sfc /scannow
echo.

:: Reparacion de imagen de Windows
echo [6/8] Reparando imagen del sistema (DISM):
dism /Online /Cleanup-Image /RestoreHealth
echo.

:: Desfragmentacion si es HDD
echo [7/8] Desfragmentando y optimizando %disco% (si aplica)...
defrag %disco% /O /V
echo.

:: Mostrar espacio libre
echo [8/8] Espacio libre en %disco%:
powershell -Command "Get-PSDrive -PSProvider FileSystem | Where-Object {$_.Name -eq '%disco:~0,1%'} | Select-Object Name, @{Name='EspacioLibre(GB)';Expression={[math]::round($_.Free/1GB,2)}}, @{Name='EspacioTotal(GB)';Expression={[math]::round($_.Used+$_.Free/1GB,2)}}"
echo.

echo Mantenimiento completo finalizado.
pause
exit