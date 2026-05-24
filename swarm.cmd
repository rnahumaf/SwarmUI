@echo off
setlocal EnableExtensions EnableDelayedExpansion
chcp 65001 >nul

set "ROOT=%~dp0"
cd /d "%ROOT%"

:menu
cls
echo SwarmUI - local menu
echo.
echo 1. Launch SwarmUI production (new window)
echo 2. Launch SwarmUI development (new window)
echo 3. Build Debug
echo 4. Build Release
echo 5. Open http://localhost:7801
echo 6. Git status
echo 7. Clean local build artifacts (src\bin and src\obj)
echo 0. Exit
echo.
set /p "choice=Choose an option: "

if "%choice%"=="1" goto run_prod
if "%choice%"=="2" goto run_dev
if "%choice%"=="3" goto build_debug
if "%choice%"=="4" goto build_release
if "%choice%"=="5" goto open_browser
if "%choice%"=="6" goto git_status
if "%choice%"=="7" goto clean_build
if "%choice%"=="0" goto end

echo.
echo Invalid option.
pause
goto menu

:run_prod
start "SwarmUI - Produção" /D "%ROOT%" "%ComSpec%" /k "call launch-windows.bat"
goto menu

:run_dev
start "SwarmUI - Dev" /D "%ROOT%" powershell.exe -NoExit -NoProfile -ExecutionPolicy Bypass -File ".\launch-windows-dev.ps1"
goto menu

:build_debug
dotnet build src/SwarmUI.csproj --configuration Debug -o src/bin/live_release
pause
goto menu

:build_release
dotnet build src/SwarmUI.csproj --configuration Release -o src/bin/live_release
pause
goto menu

:open_browser
start "" "http://localhost:7801"
goto menu

:git_status
git status --short
echo.
pause
goto menu

:clean_build
echo.
echo This removes only local build artifacts in src\bin and src\obj.
set /p "confirm=Confirm cleanup? Type Y to continue: "
if /i not "%confirm%"=="Y" goto menu
if exist "src\bin" rmdir /s /q "src\bin"
if exist "src\obj" rmdir /s /q "src\obj"
echo Cleanup complete.
pause
goto menu

:end
endlocal
