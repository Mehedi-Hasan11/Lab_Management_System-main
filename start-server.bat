@echo off
REM Lab Management System - Server Startup Script (Windows)
REM এই script টি backend server সহজে start করার জন্য

echo ========================================
echo Lab Management System - Starting Server
echo ========================================
echo.

REM Backend directory তে যান
cd /d "%~dp0lab_management_backend"

REM Check if .env file exists
if not exist .env (
    echo Warning: .env file not found. Creating from .env.example...
    copy .env.example .env
    echo Created .env file. Please update it with your MySQL credentials.
    echo.
)

REM Check if node_modules exists
if not exist node_modules (
    echo Installing dependencies...
    call npm install
    echo.
)

REM Start the server
echo Starting backend server on port 3000...
echo Server URL: http://localhost:3000
echo.
echo Press Ctrl+C to stop the server
echo ========================================
echo.

call npm start

