@echo off
chcp 1251 >nul
title ARDOR Fury — смена цвета
setlocal enabledelayedexpansion

REM ==== ПУТЬ К OPENRGB ====
set "OPENRGB=C:\Program Files\OpenRGB\OpenRGB.exe"

if not exist "%OPENRGB%" (
    echo [ОШИБКА] Не найден OpenRGB по пути:
    echo %OPENRGB%
    echo.
    echo Скачай OpenRGB с https://openrgb.org и установи.
    pause
    exit /b
)

echo ############################################
echo #             jailbreak stiludio           #
echo ############################################
echo.
echo 1. Выбери устройство (мышь)
echo.

REM ==== ПОЛУЧАЕМ СПИСОК УСТРОЙСТВ ЧЕРЕЗ OPENRGB ====
set /a COUNT=0
for /f "usebackq tokens=*" %%D in (`"%OPENRGB%" --list-devices`) do (
    set /a COUNT+=1
    set "DEV[!COUNT!]=%%D"
    echo   !COUNT!. %%D
)

if !COUNT!==0 (
    echo.
    echo [ОШИБКА] OpenRGB не нашёл ни одного устройства.
    echo Проверь, что мышь подключена и OpenRGB запускается от админа.
    pause
    exit /b
)

echo.
set /p DEV_ID="Введи номер устройства: "

if "!DEV[%DEV_ID%]!"=="" (
    echo [ОШИБКА] Нет устройства с таким номером.
    pause
    exit /b
)

set "DEVICE=!DEV[%DEV_ID%]!"
echo.
echo Выбрано: !DEVICE!
echo.

REM ==== ВЫБОР ЦВЕТА ====
echo 2. Выбери цвет
echo.
echo   1. Красный       (red)
echo   2. Зелёный       (green)
echo   3. Синий         (blue)
echo   4. Жёлтый        (yellow)
echo   5. Фиолетовый    (purple)
echo   6. Белый         (white)
echo   7. Оранжевый     (orange)
echo   8. Голубой       (cyan)
echo   9. Розовый       (pink)
echo   10. Выключить    (off)
echo   11. Свой HEX     (например FF00AA)
echo.
set /p COLOR_ID="Введи номер цвета: "

set "HEX="
if "%COLOR_ID%"=="1"  set "HEX=FF0000"
if "%COLOR_ID%"=="2"  set "HEX=00FF00"
if "%COLOR_ID%"=="3"  set "HEX=0000FF"
if "%COLOR_ID%"=="4"  set "HEX=FFFF00"
if "%COLOR_ID%"=="5"  set "HEX=FF00FF"
if "%COLOR_ID%"=="6"  set "HEX=FFFFFF"
if "%COLOR_ID%"=="7"  set "HEX=FFA500"
if "%COLOR_ID%"=="8"  set "HEX=00FFFF"
if "%COLOR_ID%"=="9"  set "HEX=FFC0CB"
if "%COLOR_ID%"=="10" set "HEX=000000"

if "%COLOR_ID%"=="11" (
    set /p HEX="Введи HEX (6 символов, например FF00AA): "
    echo !HEX! | findstr /R "^[0-9A-Fa-f][0-9A-Fa-f][0-9A-Fa-f][0-9A-Fa-f][0-9A-Fa-f][0-9A-Fa-f]$" >nul
    if errorlevel 1 (
        echo [ОШИБКА] Неверный HEX-формат.
        pause
        exit /b
    )
)

if "!HEX!"=="" (
    echo [ОШИБКА] Неизвестный номер цвета.
    pause
    exit /b
)

echo.
echo Применяю HEX !HEX! на устройство "!DEVICE!" ...
"%OPENRGB%" -d "!DEVICE!" -c !HEX! >nul 2>&1

if %errorlevel%==0 (
    echo [OK] Цвет применён.
) else (
    echo [ОШИБКА] OpenRGB вернул код %errorlevel%.
    echo Проверь, что мышь подключена и видна в OpenRGB.
    echo Попробуй запустить OpenRGB от имени администратора.
)

echo.
pause
exit /b
