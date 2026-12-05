@echo off
rem Kaoyan site launcher: start local server on fixed port 27178, then open browser.
rem Keep the server window (minimized in taskbar) open while using the site; close it to stop.
cd /d "%~dp0site"
start "" /min cmd /c "python -m http.server 27178 --bind 127.0.0.1"
timeout /t 1 /nobreak >nul
start "" "http://127.0.0.1:27178/"
echo Server running at http://127.0.0.1:27178/ (close the minimized window to stop).
