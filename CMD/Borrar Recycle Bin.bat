@echo off
setlocal

:: Pide la unidad
set /p unidad=Ingrese la unidad donde desea eliminar la carpeta $RECYCLE.BIN (ejemplo: C:, D:, etc.): 

set carpeta=%unidad%\$RECYCLE.BIN

:: Verifica si existe
if exist "%carpeta%" (
    set /p confirmacion=¿Está seguro de que desea eliminar "%carpeta%"? (S/N): 
    if /i "%confirmacion%"=="S" (
        echo Eliminando la carpeta %carpeta%...
        rmdir /s /q "%carpeta%"
        echo La carpeta $RECYCLE.BIN ha sido eliminada de la unidad %unidad%.
    ) else (
        echo Operación cancelada.
    )
) else (
    echo La carpeta $RECYCLE.BIN no existe en la unidad %unidad%.
)

pause
endlocal