@echo off
setlocal

:prompt
set "METER_ID="
set /p "METER_ID=Enter meter ID to scan for: "

if not defined METER_ID goto prompt

echo.
echo Scanning for meter %METER_ID%...
echo Press Ctrl+C to stop scanning.
echo.

rtl_433 -f 915000000 -R 228 -F json | findstr /C:"%METER_ID%"

endlocal
