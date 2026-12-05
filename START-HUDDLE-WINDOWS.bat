@echo off
cd /d "%~dp0"
echo ==========================================
echo        HUDDLE GROUP CHAT APPLICATION
echo ==========================================
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js is not installed. Install the Node.js LTS version first.
  pause
  exit /b 1
)
if not exist node_modules (
  echo Installing required packages for the first time...
  call npm install
  if errorlevel 1 (
    echo Package installation failed. Check your internet connection.
    pause
    exit /b 1
  )
)
echo Starting Huddle at http://localhost:3000 ...
call npm start
pause
