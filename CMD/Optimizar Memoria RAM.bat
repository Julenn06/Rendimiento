@echo off
setlocal enabledelayedexpansion
color 2

REM =====================================================
REM  Script de optimización de RAM y procesos en Windows
REM  - Desactiva archivo de hibernación
REM  - Ajusta SvcHostSplitThresholdInKB solo si detecta RAM
REM  - Desactiva NDU para reducir uso de RAM
REM =====================================================

echo [INFO] Deshabilitando hibernacion...
powercfg.exe /hibernate off

REM -----------------------------------------------------
REM Detectar memoria RAM total en GB usando PowerShell
REM -----------------------------------------------------
for /f %%a in ('powershell -NoProfile -Command "(Get-CimInstance -ClassName Win32_ComputerSystem).TotalPhysicalMemory"') do set totalRAM=%%a

if not defined totalRAM (
    echo [AVISO] No se ha podido detectar la memoria RAM.
    echo [AVISO] El valor de SvcHostSplitThresholdInKB NO sera modificado.
) else (
    set /a memGB=%totalRAM:~0,-9%
    echo [INFO] RAM detectada: !memGB! GB

    REM ---------------------------------------------
    REM Ajustar el valor según la RAM detectada
    REM ---------------------------------------------
    set valor=
    if !memGB! GEQ 64 (
        set valor=4000000
    ) else if !memGB! GEQ 32 (
        set valor=2000000
    ) else if !memGB! GEQ 24 (
        set valor=1800000
    ) else if !memGB! GEQ 16 (
        set valor=1000000
    ) else if !memGB! GEQ 12 (
        set valor=c00000
    ) else if !memGB! GEQ 8 (
        set valor=800000
    ) else if !memGB! GEQ 6 (
        set valor=600000
    ) else if !memGB! GEQ 4 (
        set valor=400000
    )

    if defined valor (
        echo [INFO] Valor decimal asignado: !valor!
        if "!valor!" NEQ "c00000" (
            for /f %%h in ('powershell -Command "'{0:X}' -f !valor!"') do set hex=%%h
            echo [INFO] Valor hexadecimal asignado: !hex!
        ) else (
            echo [INFO] Valor hexadecimal asignado: c00000
        )

        reg add "HKLM\SYSTEM\ControlSet001\Control" /v SvcHostSplitThresholdInKB /t REG_DWORD /d !valor! /f
        echo [INFO] Parametro SvcHostSplitThresholdInKB cambiado a !valor!
    ) else (
        echo [AVISO] No se definio un valor adecuado para la RAM detectada.
        echo [AVISO] El parametro SvcHostSplitThresholdInKB NO sera modificado.
    )
)

REM -----------------------------------------------------
REM Desactivar NDU (Network Diagnostic Usage)
REM -----------------------------------------------------
reg add "HKLM\SYSTEM\ControlSet001\Services\Ndu" /v Start /t REG_DWORD /d 4 /f
echo [INFO] Parametro Ndu cambiado a 4

endlocal
echo.
echo [INFO] Proceso finalizado correctamente. Reinicia el PC para aplicar cambios.
pause
