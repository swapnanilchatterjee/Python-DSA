@echo off
setlocal

set "SCRIPT_DIR=%~dp0"
if "%~1"=="" (
    powershell -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT_DIR%sync.ps1"
) else (
    powershell -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT_DIR%sync.ps1" -Message "%~1"
)

if %ERRORLEVEL% neq 0 (
    pause
    exit /b %ERRORLEVEL%
)

timeout /t 3 >nul
