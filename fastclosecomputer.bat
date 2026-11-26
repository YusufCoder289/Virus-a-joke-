@echo off
title Shutdown Timer
echo Your computer will shut down in 3 seconds...
shutdown /s /t 3 /c "Bye Bye! Your computer is shutting down in 3 seconds."

echo.
echo Press any key immediately to cancel...
pause >nul
shutdown /a
