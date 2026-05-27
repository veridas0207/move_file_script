@echo off
:: Set code page to UTF-8
chcp 65001 >nul
setlocal enabledelayedexpansion

set "config_file=path.txt"

if not exist "%config_file%" (
    echo [Error] Config file not found: %config_file%
    pause
    exit /b 1
)

set count=0
for /f "usebackq tokens=* delims=" %%a in ("%config_file%") do (
    set "line=%%a"
    set "first_char=!line:~0,1!"
    if "!first_char!" neq "#" (
        set /a count+=1
        if !count! equ 1 set "src=%%a"
        if !count! equ 2 set "dest=%%a"
    )
)

if "%src%"=="" (
    echo [Error] Source path missing in %config_file%
    pause
    exit /b 1
)
if "%dest%"=="" (
    echo [Error] Destination path missing in %config_file%
    pause
    exit /b 1
)

set "src=%src:"=%"
set "dest=%dest:"=%"

if not exist "%src%" (
    echo [Error] Source not found: "%src%"
    pause
    exit /b 1
)

if not exist "%dest%" (
    echo [Info] Creating destination: "%dest%"
    mkdir "%dest%"
)

echo --------------------------------------------------
echo 正在複製檔案...
echo 來源: %src%
echo 目的: %dest%
echo --------------------------------------------------

xcopy "%src%\*" "%dest%\" /S /E /Y /I

if %errorlevel% equ 0 (
    echo.
    echo [成功] 複製完成！
) else (
    echo.
    echo [錯誤] 複製失敗！
)

pause
goto :eof
