@echo off
net session >nul 2>&1 || (powershell -NoProfile -Command "Start-Process -Verb RunAs -FilePath '%~f0'" & exit /b)
chcp 65001 >nul
rem CreekModem: copies the modem firmware (fw\ next to this script) to C:\creek\fw, arms one
rem modem boot (C:\creek\modem.arm, the driver deletes it when it starts) and installs the driver.
rem The modem must be cold: boot Windows WITHOUT running "Modem test" in the UEFI menu.
cd /d "%~dp0"
set L=%~dp0install.log
echo [%date% %time%] install CreekModem >> "%L%"
if exist fw\image\modem.mdt (
  echo copying firmware to C:\creek\fw ...
  xcopy /e /i /y /q fw C:\creek\fw >> "%L%" 2>&1
) else (
  echo no fw\ next to the script, keeping C:\creek\fw >> "%L%"
)
if not exist C:\creek\fw\image\modem.mdt (
  echo C:\creek\fw\image\modem.mdt missing! >> "%L%"
  type "%L%"
  pause
  exit /b 1
)
echo armed > C:\creek\modem.arm
certutil -addstore -f Root creek-woa-test.cer >> "%L%" 2>&1
certutil -addstore -f TrustedPublisher creek-woa-test.cer >> "%L%" 2>&1
devcon.exe remove Root\CreekModem >> "%L%" 2>&1
devcon.exe install CreekModem.inf Root\CreekModem >> "%L%" 2>&1
echo devcon exit %errorlevel% >> "%L%"
type "%L%"
echo.
echo Wait ~2 minutes, then copy C:\CreekModem.log to the flash drive (copy-log.cmd).
pause
