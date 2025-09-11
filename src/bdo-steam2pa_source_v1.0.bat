@echo off
setlocal enabledelayedexpansion

rem === Load settings from INI ===
for /f "usebackq tokens=1* delims==" %%A in ("BlackDesertLauncher.ini") do (
    if "%%~A" neq "" (
        set "%%~A=%%~B"
    )
)

rem ===== Normalize values (trim spaces, strip quotes) =====
for %%V in (STEAM_LOCATION STEAM_LAUNCH NONSTEAM_LOCATION NONSTEAM_LAUNCH GAME_EXE MODE CLIENT) do (
    call :normalize "%%V"
)
goto :after_normalize

:normalize
set "val=!%~1!"
for /f "tokens=* delims= " %%X in ("!val!") do set "val=%%X"
if defined val if "!val:~0,1!"=="\"" if "!val:~-1!"=="\"" set "val=!val:~1,-1!"
set "%~1=!val!"
exit /b

:after_normalize

rem ===== Set GAME_EXE =====
set "GAME_EXE=BlackDesert64.exe"

echo =====================
echo BDO Steam2PA Switcher
echo =====================
echo.
rem ===== Launcher selection =====
if "%MODE%"=="1" (
    rem Manual mode: ask user until valid input
    echo Select launcher:
    echo 1. Steam
    echo 2. Pearl Abyss ^(Website^)
    
    choice /c 12 /n /m "Press 1 or 2: "
    rem choice sets ERRORLEVEL: 1 for first key, 2 for second key

    if errorlevel 2 (
        set "CLIENT=2"
    ) else (
        set "CLIENT=1"
    )

    echo You selected CLIENT=%CLIENT%
) else (
    rem Auto mode: use CLIENT from INI
    echo Auto mode: using CLIENT from INI: %CLIENT%
)

rem ===== Set launcher paths =====
if "%CLIENT%"=="1" (
    set "LOCATION=%STEAM_LOCATION%"
    set "LAUNCH=%STEAM_LAUNCH%"
    echo "Selected version: Steam"
    
) else (
    set "LOCATION=%NONSTEAM_LOCATION%"
    set "LAUNCH=%NONSTEAM_LAUNCH%"
    echo "Selected version: PEARL ABYSS (Website)"
)

echo Using launcher: %LAUNCH%
echo Location: %LOCATION%

rem ===== Start Launcher (but don’t duplicate) =====
echo Checking if "%LAUNCH%" is already running...
tasklist /fi "imagename eq %LAUNCH%" | find /i "%LAUNCH%" >nul
    pushd "%LOCATION%" || (
    echo ERROR: Could not change directory to "%LOCATION%"
    pause
    exit /b 1
)

rem Start watcher with Launcher PID
if "%CLIENT%"=="1" (
    start "" cmd /c "%LAUNCH% %*" 

    :: Wait a few seconds to let the launcher start
    timeout /t 2 >nul

    :: Get the PID of the actual launcher
    for /f "tokens=2" %%A in ('tasklist /fi "imagename eq Steam_BlackDesertLauncher.exe" /nh') do (
        set "PID=%%A"
    )

    echo Launcher PID = %PID%
    goto track_child
) else (
    rem PA version, just launch normally
    start "" "%LAUNCH%"
    goto :wait_for_launcher-pa
)

:track_child
echo [Main] Monitoring child CMD PID %PID%...
echo Waiting for %GAME_EXE%...

:watch_launcher-steam
timeout /t 2 >nul
tasklist /fi "pid eq %PID%" | find "%PID%" >nul
if errorlevel 1 (
    echo [Main] Child CMD closed! Exiting proxy...
    goto cleanup
)
    
    rem ===== Wait for Game or Launcher Close =====
    timeout /t 2 >nul

    tasklist /fi "imagename eq %GAME_EXE%" | find /i "%GAME_EXE%" >nul
    set "GAME_RUNNING=!errorlevel!"

    if %GAME_RUNNING%==0 (
        echo Game started. Tracking...
        goto track_game-steam
    )

goto watch_launcher-steam

:track_game-steam
timeout /t 5 >nul
tasklist /fi "imagename eq %GAME_EXE%" | find /i "%GAME_EXE%" >nul
if not errorlevel 1 goto track_game-pa

echo Game closed. Checking launcher...
tasklist /fi "imagename eq %LAUNCH%" | find /i "%LAUNCH%" >nul
if not errorlevel 1 (
    echo Closing launcher...
    taskkill /f /im "%LAUNCH%" >nul 2>&1
)

goto cleanup

:wait_for_launcher-pa
timeout /t 2 >nul
tasklist /fi "imagename eq %LAUNCH%" | find /i "%LAUNCH%" >nul
if errorlevel 1 (
    :: Launcher not started yet, keep waiting
    goto wait_for_launcher-pa
)

echo Launcher started! Monitoring...

rem ===== Wait for Game or Launcher Close =====
echo Waiting for game to start or launcher to close...
:wait_game_or_launcher-pa
timeout /t 2 >nul

tasklist /fi "imagename eq %GAME_EXE%" | find /i "%GAME_EXE%" >nul
set "GAME_RUNNING=!errorlevel!"

tasklist /fi "imagename eq %LAUNCH%" | find /i "%LAUNCH%" >nul
set "LAUNCHER_RUNNING=!errorlevel!"

if %GAME_RUNNING%==1 if %LAUNCHER_RUNNING%==1 (
    echo Launcher closed before starting game. Exiting proxy...
    exit 0
)

if %GAME_RUNNING%==0 (
    echo Game started. Tracking...
    goto track_game-pa
)

goto wait_game_or_launcher-pa

:track_game-pa
timeout /t 5 >nul
tasklist /fi "imagename eq %GAME_EXE%" | find /i "%GAME_EXE%" >nul
if not errorlevel 1 goto track_game-pa

echo Game closed. Checking launcher...
tasklist /fi "imagename eq %LAUNCH%" | find /i "%LAUNCH%" >nul
if not errorlevel 1 (
    echo Closing launcher...
    taskkill /f /im "%LAUNCH%" >nul 2>&1
)

rem ===== Force-close launchers after game exits =====
:cleanup

    echo Checking for existing launchers to close...
    taskkill /f /im %GAME_EXE% >nul 2>&1
    taskkill /f /im %STEAM_LAUNCH% >nul 2>&1
    taskkill /f /im %NONSTEAM_LAUNCH% >nul 2>&1

echo Game closed, exiting script...
exit 0
