@echo off
setlocal enabledelayedexpansion
title Ultimate Overpowered Weapon Installer
color 0C

echo.
echo ===============================================
echo   ULTIMATE OVERPOWERED WEAPON - INSTALLER
echo   Nextbot Destroyer Edition  
echo ===============================================
echo.

echo [INFO] Looking for Garry's Mod...

REM Try common Steam locations
set "GMOD_FOUND="

if exist "C:\Program Files (x86)\Steam\steamapps\common\GarrysMod\garrysmod\addons" (
    set "GMOD_FOUND=C:\Program Files (x86)\Steam\steamapps\common\GarrysMod\garrysmod\addons"
    goto found
)

if exist "C:\Program Files\Steam\steamapps\common\GarrysMod\garrysmod\addons" (
    set "GMOD_FOUND=C:\Program Files\Steam\steamapps\common\GarrysMod\garrysmod\addons"
    goto found
)

if exist "D:\Steam\steamapps\common\GarrysMod\garrysmod\addons" (
    set "GMOD_FOUND=D:\Steam\steamapps\common\GarrysMod\garrysmod\addons"
    goto found
)

if exist "%USERPROFILE%\Steam\steamapps\common\GarrysMod\garrysmod\addons" (
    set "GMOD_FOUND=%USERPROFILE%\Steam\steamapps\common\GarrysMod\garrysmod\addons"
    goto found
)

:notfound
echo [ERROR] Garry's Mod not found!
echo.
echo Please install manually:
echo 1. Find your Steam directory
echo 2. Go to steamapps\common\GarrysMod\garrysmod\addons
echo 3. Copy the gmod_ultimate_weapon folder there
echo.
echo Or tell me your Steam path and I'll help!
pause
exit

:found
echo [SUCCESS] Found GMod at: !GMOD_FOUND!
echo.

REM Check if addon exists
if exist "!GMOD_FOUND!\gmod_ultimate_weapon" (
    echo [WARNING] Addon already exists!
    set /p "choice=Overwrite? (Y/N): "
    if /i "!choice!"=="N" (
        echo Cancelled.
        pause
        exit
    )
    rmdir /s /q "!GMOD_FOUND!\gmod_ultimate_weapon" 2>nul
)

echo [INFO] Installing addon...

REM Create directory and copy files
mkdir "!GMOD_FOUND!\gmod_ultimate_weapon" 2>nul

REM Copy essential addon files
copy "%~dp0addon.json" "!GMOD_FOUND!\gmod_ultimate_weapon\" >nul 2>&1
copy "%~dp0README.md" "!GMOD_FOUND!\gmod_ultimate_weapon\" >nul 2>&1
xcopy "%~dp0lua" "!GMOD_FOUND!\gmod_ultimate_weapon\lua\" /E /I /Y >nul 2>&1
xcopy "%~dp0materials" "!GMOD_FOUND!\gmod_ultimate_weapon\materials\" /E /I /Y >nul 2>&1
xcopy "%~dp0sound" "!GMOD_FOUND!\gmod_ultimate_weapon\sound\" /E /I /Y >nul 2>&1

echo.
echo [SUCCESS] Installation Complete!
echo ===============================================
echo.
echo LOCATION: !GMOD_FOUND!\gmod_ultimate_weapon
echo.
echo WEAPON FEATURES:
echo ^> 5 Fire Modes (Left Click)
echo ^> Nuclear Blast (Right Click)  
echo ^> Heal/Armor (R key)
echo ^> Teleport (F key)
echo ^> Spawn Money (G key)
echo ^> KILL ALL NEXTBOTS (H key)
echo.
echo DAMAGE STATS:
echo • Up to 35,000 damage per shot
echo • 999,999 damage vs nextbots
echo • 10 shots per second
echo • Map-wide nextbot elimination
echo.
echo HOW TO USE:
echo 1. Start Garry's Mod
echo 2. Press Q for spawn menu
echo 3. Weapons ^> Ultimate Weapons
echo 4. Spawn the weapon
echo.
echo WARNING: EXTREMELY OVERPOWERED!
echo.
pause