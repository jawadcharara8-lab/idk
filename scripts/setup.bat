@echo off
REM DeepTutor Environment Setup Script for Windows
REM This script automates the setup of the DeepTutor environment

setlocal enabledelayedexpansion

echo ==========================================
echo DeepTutor Environment Setup
echo ==========================================
echo.

REM Check if Python is available
echo Checking Python version...
python --version >nul 2>&1
if errorlevel 1 (
    echo Error: Python is not installed. Please install Python 3.11 or higher.
    exit /b 1
)

for /f "tokens=2" %%i in ('python --version 2^>^&1') do set PYTHON_VERSION=%%i
echo Found Python %PYTHON_VERSION%
echo.

REM Clone DeepTutor repository if it doesn't exist
if not exist "DeepTutor" (
    echo Cloning DeepTutor repository...
    git clone https://github.com/HKUDS/DeepTutor.git
    echo DeepTutor cloned successfully
) else (
    echo DeepTutor directory already exists, skipping clone
)
echo.

REM Navigate to DeepTutor directory
cd DeepTutor

REM Check for requirements.txt
if not exist "requirements.txt" (
    echo Warning: requirements.txt not found in DeepTutor directory
)

REM Create virtual environment
echo Creating virtual environment...
python -m venv .venv
if errorlevel 1 (
    echo Error: Failed to create virtual environment
    exit /b 1
)
echo Virtual environment created
echo.

echo ==========================================
echo Setup complete!
echo ==========================================
echo.
echo Next steps:
echo 1. Activate the virtual environment:
echo    .venv\Scripts\activate
echo 2. Install dependencies:
echo    pip install -r requirements.txt
echo 3. Launch the guided tour:
echo    python scripts/start_tour.py
echo.
pause
