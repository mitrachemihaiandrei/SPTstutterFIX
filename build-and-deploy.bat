@echo off
setlocal
cd /d "%~dp0"
echo ============================================================
echo  RunStutterFix - build and deploy (current source: 4.0.158)
echo  Make sure the Tarkov client is CLOSED before continuing.
echo ============================================================
echo.

dotnet build RunStutterFix.csproj -c Release -p:GameDir=E:\FT\SPT4\Client
if errorlevel 1 (
    echo.
    echo BUILD FAILED - nothing was deployed. The previous DLL is untouched.
    pause
    exit /b 1
)

echo.
echo Build OK. The DLL was auto-deployed to:
echo   E:\FT\SPT4\Client\BepInEx\plugins\RunStutterFix.dll
echo.
echo Next start, the BepInEx log should show: RunStutterFix v4.0.158
pause
