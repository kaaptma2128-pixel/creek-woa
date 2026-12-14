@echo off
rem Copies C:\CreekModem.log next to this script (the flash drive).
copy /y C:\CreekModem.log "%~dp0CreekModem.log"
echo copied to %~dp0CreekModem.log
pause
