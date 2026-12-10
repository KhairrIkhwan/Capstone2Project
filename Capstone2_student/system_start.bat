@echo off
setlocal
title Freight job system - start
cd /d "%~dp0"
set "URL=http://localhost:8081"

echo ============================================
echo   Freight job system - quick start
echo ============================================
echo.

echo [1/4] Checking Docker...
where docker >nul 2>&1
if errorlevel 1 (
    echo ERROR: Docker was not found.
    echo Install Docker Desktop, restart your computer, then run this file again:
    echo   https://www.docker.com/products/docker-desktop/
    goto :fail
)
docker compose version >nul 2>&1
if errorlevel 1 (
    echo ERROR: "docker compose" is not available. Please update Docker Desktop.
    goto :fail
)

docker ps >nul 2>&1
if not errorlevel 1 goto :engine_ready

set "DD=%ProgramFiles%\Docker\Docker\Docker Desktop.exe"
if not exist "%DD%" set "DD=%LOCALAPPDATA%\Programs\DockerDesktop\Docker Desktop.exe"
if not exist "%DD%" (
    echo ERROR: Docker is not running. Start Docker Desktop, then run this file again.
    goto :fail
)
echo       Docker is not running. Starting Docker Desktop...
start "" "%DD%"
set /a tries=0

:wait_engine
set /a tries+=1
if %tries% gtr 60 (
    echo ERROR: Docker did not become ready. Open Docker Desktop, wait until it
    echo says "Engine running", then run this file again.
    goto :fail
)
ping -n 4 127.0.0.1 >nul
docker ps >nul 2>&1
if errorlevel 1 goto :wait_engine

:engine_ready
echo       Docker is running.
echo.

echo [2/4] Loading and starting the system...
echo       The first run downloads SQL Server and can take several minutes.
echo.
if exist "freight-forwarder-image.tar" (
    docker load -i freight-forwarder-image.tar
) else (
    docker image inspect freight-forwarder-student:1.0 >nul 2>&1
)
if errorlevel 1 (
    echo.
    echo ERROR: The system image could not be loaded. Check that the file
    echo "freight-forwarder-image.tar" is in this folder, or ask your teacher for it.
    goto :fail
)
docker compose up -d
if errorlevel 1 (
    echo.
    echo ERROR: The system could not be started. Common causes:
    echo   - No internet connection on the first run
    echo   - Port 8081, 8082 or 1026 is already used by another program
    echo   - Docker Desktop is set to Windows containers instead of Linux containers
    goto :fail
)
echo.

echo [3/4] Waiting for the system to be ready (about 1 to 2 minutes on first run)...
set /a tries=0

:wait_web
curl.exe -s -f -o nul --max-time 3 %URL%/
if not errorlevel 1 goto :web_ready
set /a tries+=1
if %tries% gtr 100 (
    echo.
    echo ERROR: The system did not respond in time. Latest log messages:
    echo.
    docker compose logs --tail 30 jobsys
    echo.
    echo Check that Docker has about 4 GB of memory, and close any file from the
    echo "exports" folder that is open in Excel. Then run this file again.
    goto :fail
)
ping -n 4 127.0.0.1 >nul
goto :wait_web

:web_ready
echo       Ready.
echo.

echo [4/4] Opening %URL% in your browser...
start "" "%URL%"
echo.
echo ============================================
echo   System is running at %URL%
echo   Export files are in the "exports" folder.
echo   Procedures and closed cases are in the "company_files" folder.
echo   Telegram simulator and test mailbox: http://localhost:8082
echo.
echo   It keeps running after you close this window.
echo   To stop it, open a terminal in this folder and run:
echo       docker compose down
echo ============================================
echo.
pause
exit /b 0

:fail
echo.
pause
exit /b 1
