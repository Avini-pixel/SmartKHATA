@echo off
setlocal
cd /d "%~dp0"
where py >nul 2>nul
if %errorlevel%==0 (
  start "Bill Book" http://localhost:8000
  py -3 -m http.server 8000
  goto :done
)
where python >nul 2>nul
if %errorlevel%==0 (
  start "Bill Book" http://localhost:8000
  python -m http.server 8000
  goto :done
)
echo Python 3 was not found. Install Python from python.org and select "Add Python to PATH".
echo Then double-click this file again.
pause
:done
endlocal
