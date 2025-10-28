@echo off
color 2
openfiles >nul 2>&1
if %errorlevel% NEQ 0 (
    echo.
    echo ERROR: Este script debe ejecutarse como administrador.
    echo Por favor, reinicie el script con permisos de administrador.
    echo.
    pause
    exit /b
)

:: Detiene el servicio de autenticación de Xbox Live y lo deshabilita para que no se inicie automáticamente.
sc stop "XblAuthManager" & sc config "XblAuthManager" start=disabled

:: Detiene el servicio de Mapas Offline de Windows (MapsBroker) y lo deshabilita.
sc stop "MapsBroker" & sc config "MapsBroker" start=disabled

:: Detiene el servicio de Seguridad de Credenciales (SEMgrSvc) y lo deshabilita.
sc stop "SEMgrSvc" & sc config "SEMgrSvc" start=disabled

:: Detiene el servicio de Cola de Impresión (Spooler), usado para gestionar trabajos de impresión, y lo deshabilita.
sc stop "Spooler" & sc config "Spooler" start=disabled

:: Detiene el servicio de Notificación de Impresión (PrintNotify) y lo deshabilita.
sc stop "PrintNotify" & sc config "PrintNotify" start=disabled

:: Detiene el servicio de Guardado de Juegos de Xbox Live y lo deshabilita.
sc stop "XblGameSave" & sc config "XblGameSave" start=disabled

:: Detiene el servicio de Biometría de Windows (WbioSrvc) y lo deshabilita.
sc stop "WbioSrvc" & sc config "WbioSrvc" start=disabled

:: Detiene el servicio de Red de Xbox Live (XboxNetApiSvc) y lo deshabilita.
sc stop "XboxNetApiSvc" & sc config "XboxNetApiSvc" start=disabled

:: Detiene el servicio de Teléfono (PhoneSvc), usado para sincronización con dispositivos móviles, y lo deshabilita.
sc stop "PhoneSvc" & sc config "PhoneSvc" start=disabled

:: Detiene el servicio de Tarjetas Inteligentes (SCardSvr) y lo deshabilita.
sc stop "SCardSvr" & sc config "SCardSvr" start=disabled

:: Detiene el servicio de Telefonía (TapiSrv), relacionado con comunicaciones de voz sobre IP, y lo deshabilita.
sc stop "TapiSrv" & sc config "TapiSrv" start=disabled

:: Detiene el servicio de Billetera (WalletService), usado para pagos digitales en Windows, y lo deshabilita.
sc stop "WalletService" & sc config "WalletService" start=disabled

:: Detiene el servicio de Entrada de Xbox (XboxGipSvc) y lo deshabilita.
sc stop "XboxGipSvc" & sc config "XboxGipSvc" start=disabled

:: Detiene el servicio de Directivas de Seguridad de Controladores Inteligentes (SCPolicySvc) y lo deshabilita.
sc stop "SCPolicySvc" & sc config "SCPolicySvc" start=disabled

:: Detiene el servicio de Enumeración de Dispositivos Inteligentes (ScDeviceEnum) y lo deshabilita.
sc stop "ScDeviceEnum" & sc config "ScDeviceEnum" start=disabled

:: Detiene el servicio de Demostración de Retail (RetailDemo), utilizado en dispositivos de demostración, y lo deshabilita.
sc stop "RetailDemo" & sc config "RetailDemo" start=disabled

:: Detiene el servicio de Configuración de Dispositivos de Impresora
sc stop "PrintDeviceConfigurationService" & sc config "PrintDeviceConfigurationService" start=disabled

:: Detiene el servicio de Experiencias de Usuario Conectadas y Telemetría (DiagTrack).
sc stop "DiagTrack" & sc config "DiagTrack" start=disabled

:: Detiene el servicio de Registro Remoto (RemoteRegistry).
sc stop "RemoteRegistry" & sc config "RemoteRegistry" start=disabled

:: Detiene el servicio de Uso compartido de red del Reproductor de Windows Media (WMPNetworkSvc).
sc stop "WMPNetworkSvc" & sc config "WMPNetworkSvc" start=disabled

:: Detiene el servicio de Informe de Errores de Windows (WerSvc).
sc stop "WerSvc" & sc config "WerSvc" start=disabled

:: ===========================================
echo.
echo Optimizacion completada. Reinicia tu PC para aplicar cambios.
pause
