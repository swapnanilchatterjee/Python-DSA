@echo off
setlocal enabledelayedexpansion

echo ==============================================
echo  Python-DSA Auto-Sync Tool
echo ==============================================

:: Check if git is available
where git >nul 2>nul
if %ERRORLEVEL% neq 0 (
    echo [ERROR] Git is not installed or not in PATH.
    pause
    exit /b 1
)

:: Get current branch name
for /f "tokens=*" %%b in ('git branch --show-current') do set BRANCH=%%b
if "%BRANCH%"=="" set BRANCH=main

:: Stage all changes
git add -A

:: Check if there are changes to commit
git diff --cached --quiet
if %ERRORLEVEL% equ 0 (
    echo [INFO] No changes detected. Everything is already up to date!
) else (
    set "COMMIT_MSG=%~1"
    if "!COMMIT_MSG!"=="" (
        for /f "tokens=2 delims==" %%I in ('wmic os get localdatetime /value') do set datetime=%%I
        set "TIMESTAMP=!datetime:~0,4!-!datetime:~4,2!-!datetime:~6,2! !datetime:~8,2!:!datetime:~10,2!"
        set "COMMIT_MSG=Auto-sync: DSA updates (!TIMESTAMP!)"
    )
    
    echo [INFO] Committing changes with message: "!COMMIT_MSG!"
    git commit -m "!COMMIT_MSG!"
    
    echo [INFO] Pushing to origin %BRANCH%...
    git push origin %BRANCH%
    
    if %ERRORLEVEL% equ 0 (
        echo [SUCCESS] Successfully synced with GitHub!
    ) else (
        echo [ERROR] Push failed. Please check your internet or git credentials.
    )
)

echo ==============================================
timeout /t 3 >nul
