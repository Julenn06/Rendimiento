@echo off
color 2

:: Eliminar archivos temporales del usuario
echo Limpiando archivos temporales del usuario...
DEL /S /Q "%TEMP%\*.*" > NUL 2>&1

:: Eliminar archivos temporales de la carpeta AppData (si existe)
echo Limpiando archivos temporales de LocalAppData...
DEL /S /Q "%LOCALAPPDATA%\Temp\*.*" > NUL 2>&1

:: Limpiar la Papelera de reciclaje usando PowerShell alternativo
echo Limpiando la Papelera de reciclaje...
PowerShell -NoProfile -Command "Get-ChildItem 'C:\$Recycle.Bin' -Recurse | Remove-Item -Force" > NUL 2>&1

:: Mostrar mensaje cuando el proceso haya terminado
echo Limpieza completada.
pause
