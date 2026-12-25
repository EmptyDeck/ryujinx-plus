@echo off
if not exist "%~dp0files\patch.ps1" (
  echo Extract the whole zip first, then run Restore.bat again.
  pause
  exit /b 1
)
powershell.exe -NoProfile -STA -ExecutionPolicy Bypass -File "%~dp0files\patch.ps1" -Restore -Path "%~1"
set RC=%ERRORLEVEL%
pause
exit /b %RC%
