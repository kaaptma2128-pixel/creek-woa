@echo off
net session >nul 2>&1 || (powershell -NoProfile -Command "Start-Process -Verb RunAs -FilePath '%~f0'" & exit /b)
chcp 65001 >nul
rem CreekWifi: Wi-Fi adapter for Windows (WiFiCx). It boots the modem on every Windows start, so the
rem CreekModem device is removed first (never both). Run it right after a reboot (cold modem).
rem To keep the modem off: create C:\creek\modem.off. Log: C:\CreekWifi.log (copy-log-wifi.cmd).
cd /d "%~dp0"
set L=%~dp0install.log
echo [%date% %time%] install CreekWifi >> "%L%"
if exist fw\image\modem.mdt (
  echo copying firmware to C:\creek\fw ...
  xcopy /e /i /y /q fw C:\creek\fw >> "%L%" 2>&1
)
if not exist C:\creek\fw\image\modem.mdt (
  echo C:\creek\fw\image\modem.mdt missing: run CreekModem\install.cmd once first >> "%L%"
  type "%L%"
  pause
  exit /b 1
)
devcon.exe remove Root\CreekModem >> "%L%" 2>&1
del /f /q C:\creek\wifi.boot >nul 2>&1
del /f /q C:\creek\modem.off >nul 2>&1
echo armed > C:\creek\modem.arm
certutil -addstore -f Root creek-woa-test.cer >> "%L%" 2>&1
certutil -addstore -f TrustedPublisher creek-woa-test.cer >> "%L%" 2>&1
devcon.exe remove Root\CreekWifi >> "%L%" 2>&1
devcon.exe install CreekWifi.inf Root\CreekWifi >> "%L%" 2>&1
echo devcon exit %errorlevel% >> "%L%"
type "%L%"
echo.
echo Wait 30 s before rebooting (boot guard). After a reboot Wi-Fi comes up by itself in ~30 s.
echo Then: Settings - Network - Wi-Fi, connect; afterwards run copy-log.cmd.
pause
