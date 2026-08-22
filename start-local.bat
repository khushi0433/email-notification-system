@echo off
setlocal
cd /d "%~dp0"

if not exist "backend\.env" (
  copy /Y "backend\.env.example" "backend\.env" >nul
  echo Created backend\.env from backend\.env.example
)

echo Starting MongoDB and Redis containers...
docker compose up -d mongodb redis
if errorlevel 1 (
  echo Docker Compose failed. Make sure Docker Desktop is running.
  exit /b 1
)

start "Email Tracker Backend" /D "%~dp0backend" cmd /k npm run dev
start "Email Tracker Frontend" /D "%~dp0frontend" cmd /k npm run dev

echo Backend:  http://localhost:5000
echo Frontend: http://localhost:5173
echo Tracking tunnel is optional: run start-localtunnel.bat after the backend starts.