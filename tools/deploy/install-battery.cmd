@echo off
net session >nul 2>&1 || (powershell -NoProfile -Command "Start-Process -Verb RunAs -FilePath '%~f0'" & exit /b)
chcp 65001 >nul
rem CreekBattery, step 1 (runs from the flash drive): ONLY copies the package to C: and puts
rem CreekBattery-install.cmd on the desktop. Nothing is installed or removed here, so losing the
rem flash drive (the old driver drops the OTG boost that powers the hub) cannot break anything.
set STAGE=C:\creek\stage\CreekBattery
if not exist "%STAGE%" mkdir "%STAGE%"
xcopy /y /q "%~dp0*" "%STAGE%\" >nul
if errorlevel 1 (
  echo COPY TO %STAGE% FAILED - nothing was changed.
  pause
  exit /b 1
)
copy /y "%STAGE%\install-local.cmd" "C:\Users\Public\Desktop\CreekBattery-install.cmd" >nul
echo Copied to %STAGE%:
dir /b "%STAGE%"
echo.
echo Desktop: CreekBattery-install.cmd (installs from C:, works without the flash drive).
echo Starting it now...
start "CreekBattery install" cmd /c ""%STAGE%\install-local.cmd" "%~dp0.""
exit /b 0
