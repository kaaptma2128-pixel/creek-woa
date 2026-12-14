@echo off
rem Copies C:\CreekWifi.log next to this script (the flash drive).
copy /y C:\CreekWifi.log "%~dp0CreekWifi.log"
echo copied to %~dp0CreekWifi.log
pause
