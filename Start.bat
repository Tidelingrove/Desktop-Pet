@echo off
setlocal
cd /d "%~dp0"

rem Build from source on first launch if the published exe is missing.
if not exist "DesktopPet\DesktopPet.exe" (
    echo DesktopPet.exe was not found. Building from source...
    call "%~dp0build.bat"
    if errorlevel 1 (
        echo.
        echo Build failed. Install the .NET 10 SDK and run build.bat again.
        pause
        exit /b 1
    )
)

start "" "%~dp0DesktopPet\DesktopPet.exe"
