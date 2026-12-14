@echo off
set L=C:\creek\install.log
if exist C:\creek\installed.flag exit /b 0
echo [%date% %time%] install start >> %L%
certutil -addstore -f Root C:\creek\drivers\CreekTouch\creek-woa-test.cer >> %L% 2>&1
certutil -addstore -f TrustedPublisher C:\creek\drivers\CreekTouch\creek-woa-test.cer >> %L% 2>&1
C:\creek\drivers\CreekTouch\devcon.exe install C:\creek\drivers\CreekTouch\CreekTouch.inf Root\CreekTouch >> %L% 2>&1
echo devcon exit %errorlevel% >> %L%
echo ok > C:\creek\installed.flag
echo [%date% %time%] install done >> %L%
