@echo off
setlocal
set "APP_DIR=%~dp0"
set "TARGET=%APP_DIR%OPEN_APP.bat"
set "ICON=%APP_DIR%assets\app-icon.ico"

if not exist "%ICON%" (
  echo ERROR: Could not find %ICON%
  echo Make sure you UNZIPPED the folder first before running PIN_TO_DESKTOP.bat.
  pause
  exit /b 1
)

powershell -NoProfile -ExecutionPolicy Bypass -Command "$ws = New-Object -ComObject WScript.Shell; $desk = $ws.SpecialFolders('Desktop'); $lnk = Join-Path $desk 'PT Patient Handout Studio.lnk'; if (Test-Path $lnk) { Remove-Item $lnk -Force }; $sc = $ws.CreateShortcut($lnk); $sc.TargetPath = '%TARGET%'; $sc.WorkingDirectory = '%APP_DIR%'; $sc.IconLocation = '%ICON%,0'; $sc.WindowStyle = 7; $sc.Description = 'PT Patient Handout Studio'; $sc.Save()"

ie4uinit.exe -show >nul 2>&1
ie4uinit.exe -ClearIconCache >nul 2>&1

echo.
echo Created "PT Patient Handout Studio" shortcut on your Desktop with your custom icon!
pause
