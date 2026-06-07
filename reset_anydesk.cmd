@echo off
title AnyDesk Reset Tool
echo ==========================================
echo   AnyDesk Reset Tool
echo   Deleting all AnyDesk files...
echo ==========================================
echo.

:: Stop AnyDesk processes and service
taskkill /f /im AnyDesk.exe >nul 2>&1
net stop AnyDesk 2>nul

:: Wait a moment
ping 127.0.0.1 -n 3 >nul

:: Delete installation folder
if exist "%ProgramFiles(x86)%\AnyDesk" (
    rmdir /s /q "%ProgramFiles(x86)%\AnyDesk"
    echo [OK] Program Files deleted
) else (
    echo [--] Program Files not found
)

:: Delete user config
if exist "%AppData%\AnyDesk" (
    rmdir /s /q "%AppData%\AnyDesk"
    echo [OK] AppData deleted
) else (
    echo [--] AppData not found
)

:: Delete system config
if exist "%ProgramData%\AnyDesk" (
    rmdir /s /q "%ProgramData%\AnyDesk"
    echo [OK] ProgramData deleted
) else (
    echo [--] ProgramData not found
)

:: Delete registry entries
reg delete "HKLM\SOFTWARE\Classes\.anydesk" /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Classes\AnyDesk" /f >nul 2>&1
reg delete "HKLM\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\AnyDesk" /f >nul 2>&1
echo [OK] Registry entries deleted

echo.
echo ==========================================
echo   AnyDesk has been completely removed!
echo   Reinstall it and it will work like new.
echo ==========================================
pause
