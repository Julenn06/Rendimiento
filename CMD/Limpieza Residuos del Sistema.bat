@echo off
color 2

:: Verifica si el script se está ejecutando como administrador
openfiles >nul 2>&1
if %errorlevel% NEQ 0 (
    echo ERROR: Este script debe ejecutarse como administrador.
    echo Por favor, reinicie el script con permisos de administrador.
    timeout /t 10
    exit /b
)

:: Solicita al usuario la letra del disco donde quiere realizar la limpieza
set /p disco=Introduce la letra del disco donde quieres ejecutar la limpieza (Ejemplo: C): 

:: Verifica si el disco introducido es válido
if not exist %disco%:\ (
    echo ERROR: El disco especificado no es válido o no está accesible.
    pause
    exit /b
)

:: Cambia al disco especificado
pushd %disco%:\ || (
    echo ERROR: No se puede acceder al disco especificado.
    pause
    exit /b
)

:: Borra archivos con extensiones específicas uno por uno
for %%x in (log tmp temp swp bak bak2 dmp err old chk backup webcache sqlite lst ~ gid wlog prv etl thumbs recovery trace manifest logold) do (
    del *.%%x /a /s /q /f
)

:: Elimina todos los archivos y carpetas dentro de "c:\windows\temp" sin confirmación
rd /s /f /q c:\windows\temp\*.*

:: Elimina la carpeta "c:\windows\temp" completamente
rd /s /q c:\windows\temp

:: Recrea la carpeta "c:\windows\temp"
md c:\windows\temp

:: Borra todos los archivos de la carpeta Prefetch, que almacena datos para acelerar la ejecución de programas
del /s /f /q C:\WINDOWS\Prefetch

:: Borra todos los archivos en la carpeta temporal del usuario (%temp%)
del /s /f /q %temp%\*.*

:: Elimina la carpeta temporal del usuario (%temp%)
rd /s /q %temp%

:: Recrea la carpeta temporal del usuario (%temp%)
md %temp%

:: Elimina el directorio "c:\windows\tempor~1" (archivos temporales de Internet)
rd /s /q c:\windows\tempor~1

:: Elimina nuevamente la carpeta temporal "c:\windows\temp"
rd /s /q c:\windows\temp

:: Elimina la carpeta "c:\windows\tmp" si existe
rd /s /q c:\windows\tmp

:: Elimina archivos temporales específicos que comienzan con "ff" en "c:\windows"
rd /s /q c:\windows\ff*.tmp

:: Elimina el historial de navegación en "c:\windows\history"
rd /s /q c:\windows\history

:: Elimina cookies almacenadas en "c:\windows\cookies"
rd /s /q c:\windows\cookies

:: Borra los accesos directos de la carpeta "c:\windows\recent" (documentos recientes)
rd /s /q c:\windows\recent

:: Borra trabajos pendientes de impresión almacenados en "c:\windows\spool\printers"
rd /s /q c:\windows\spool\printers

:: Elimina el archivo de paginación "c:\WIN386.SWP" (memoria virtual)
del c:\WIN386.SWP

:: Borra todos los registros de eventos del sistema usando "wevtutil"
for /F "tokens=*" %%G in ('wevtutil.exe el') DO (
    echo Borrando registro de evento: %%G
    wevtutil.exe cl %%G
)

:: Elimina la carpeta de actualizaciones de Windows si el disco es C
if /i "%disco%"=="C" (
    echo Eliminando contenido de SoftwareDistribution\Download en el disco %disco%...
    rd /s /q C:\Windows\SoftwareDistribution\Download
    timeout /t 2 >nul
)

:: Fin del script
popd
echo Limpieza completada en el disco %disco%.
pause
exit