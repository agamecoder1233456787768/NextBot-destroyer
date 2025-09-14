@echo off
title Ultimate Overpowered Weapon - GMod Installer
color 0C
echo.
echo ===============================================
echo   ULTIMATE OVERPOWERED WEAPON - INSTALLER
echo   Nextbot Destroyer Edition
echo ===============================================
echo.

echo [INFO] Searching for Garry's Mod installation...
echo.

:: Set variables for Steam paths
set STEAM1=C:\Program Files (x86)\Steam\steamapps\common\GarrysMod\garrysmod\addons
set STEAM2=C:\Program Files\Steam\steamapps\common\GarrysMod\garrysmod\addons
set STEAM3=D:\Steam\steamapps\common\GarrysMod\garrysmod\addons
set STEAM4=E:\Steam\steamapps\common\GarrysMod\garrysmod\addons
set STEAM5=%USERPROFILE%\Steam\steamapps\common\GarrysMod\garrysmod\addons

set GMOD_PATH=
set FOUND=0

:: Check each path
if exist "%STEAM1%" (
    set "GMOD_PATH=%STEAM1%"
    set FOUND=1
    echo [SUCCESS] Found GMod at: %STEAM1%
    goto :install
)

if exist "%STEAM2%" (
    set "GMOD_PATH=%STEAM2%"
    set FOUND=1
    echo [SUCCESS] Found GMod at: %STEAM2%
    goto :install
)

if exist "%STEAM3%" (
    set "GMOD_PATH=%STEAM3%"
    set FOUND=1
    echo [SUCCESS] Found GMod at: %STEAM3%
    goto :install
)

if exist "%STEAM4%" (
    set "GMOD_PATH=%STEAM4%"
    set FOUND=1
    echo [SUCCESS] Found GMod at: %STEAM4%
    goto :install
)

if exist "%STEAM5%" (
    set "GMOD_PATH=%STEAM5%"
    set FOUND=1
    echo [SUCCESS] Found GMod at: %STEAM5%
    goto :install
)

:: If no installation found
echo [ERROR] Could not find Garry's Mod installation!
echo.
echo Checked these locations:
echo - %STEAM1%
echo - %STEAM2%
echo - %STEAM3%
echo - %STEAM4%
echo - %STEAM5%
echo.
echo MANUAL INSTALLATION:
echo 1. Find your Steam folder
echo 2. Go to: steamapps\common\GarrysMod\garrysmod\addons\
echo 3. Copy the 'gmod_ultimate_weapon' folder there
echo.
pause
exit /b 1

:install
echo.
echo [TARGET] Installing to: %GMOD_PATH%
echo.

:: Check if addon already exists
if exist "%GMOD_PATH%\gmod_ultimate_weapon" (
    echo [WARNING] Addon already exists!
    echo.
    set /p "OVERWRITE=Overwrite existing addon? (Y/N): "
    if /i not "!OVERWRITE!"=="Y" (
        echo [CANCELLED] Installation cancelled.
        pause
        exit /b 0
    )
    echo [INFO] Removing old addon...
    rmdir /s /q "%GMOD_PATH%\gmod_ultimate_weapon" >nul 2>&1
)

:: Copy files
echo [INFO] Copying addon files...
robocopy "%~dp0" "%GMOD_PATH%\gmod_ultimate_weapon" /E /XF "INSTALL.bat" "INSTALL_FIXED.bat" /NFL /NDL /NJH /NJS

if %errorlevel% lss 8 (
    echo [SUCCESS] Installation complete!
    echo.
    echo ===============================================
    echo   INSTALLATION SUCCESSFUL!
    echo ===============================================
    echo.
    echo LOCATION: %GMOD_PATH%\gmod_ultimate_weapon
    echo.
    echo FEATURES:
    echo ▶ 5 Attack Modes (Left Click cycles)
    echo ▶ Nuclear Blast (Right Click)
    echo ▶ Instant Heal (R)
    echo ▶ Teleport (F)
    echo ▶ Spawn Money (G)
    echo ▶ NEXTBOT KILLER (H)
    echo.
    echo DAMAGE:
    echo • Up to 35,000 damage per shot
    echo • 999,999 damage to nextbots
    echo • 10 shots per second
    echo.
    echo TO USE:
    echo 1. Start Garry's Mod
    echo 2. Press Q (Spawn Menu)
    echo 3. Weapons → Ultimate Weapons
    echo 4. Spawn "Ultimate Overpowered Weapon"
    echo.
    echo ⚠️  EXTREMELY OVERPOWERED! ⚠️
    echo.
) else (
    echo [ERROR] Installation failed!
    echo Error code: %errorlevel%
    echo.
    echo Try:
    echo 1. Run as Administrator
    echo 2. Check file permissions
    echo 3. Manual installation
    echo.
)

echo Press any key to exit...
pause >nul