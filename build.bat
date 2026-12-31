@echo off
setlocal
cd /d "%~dp0"

dotnet publish "app\DesktopPet.csproj" -c Release -o "DesktopPet"
if errorlevel 1 (
    echo.
    echo Build failed. Install the .NET 10 SDK and try again.
    exit /b 1
)

echo.
echo Build complete: %~dp0DesktopPet\DesktopPet.exe
