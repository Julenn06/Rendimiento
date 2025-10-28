@echo off
color 0A
echo ==========================================
echo Restaurando configuraciones criticas de Windows Update
echo ==========================================
echo.

:: --- Restaurar servicios necesarios ---
sc config diagsvc start=auto
sc start diagsvc

sc config wercplsupport start=manual
sc start wercplsupport

sc config wuauserv start=auto
sc start wuauserv

sc config bits start=auto
sc start bits

sc config cryptsvc start=auto
sc start cryptsvc

sc config trustedinstaller start=demand
sc start trustedinstaller

:: --- Restaurar configuracion de red ---
netsh int tcp reset
netsh int ip reset
netsh winsock reset

:: --- Limpiar cache de Windows Update ---
net stop wuauserv
net stop bits
net stop cryptsvc

del /f /s /q %windir%\SoftwareDistribution\*.*
del /f /s /q %windir%\System32\catroot2\*.*

net start cryptsvc
net start bits
net start wuauserv

echo.
echo ==========================================
echo Configuracion restaurada. Reinicia el PC.
echo Luego prueba Windows Update nuevamente.
echo ==========================================
pause
