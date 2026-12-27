@echo off
setlocal
title S.Y.S.T.E.M Builder
cd /d "%~dp0"

echo ========================================
echo          S.Y.S.T.E.M BUILDER
echo ========================================
echo.

where python >nul 2>&1
if errorlevel 1 (
    echo Python was not found.
    echo Install Python 3.12 from https://www.python.org/downloads/
    echo Select "Add Python to PATH" during installation.
    pause
    exit /b 1
)

echo Installing build requirements...
python -m pip install --upgrade pip
if errorlevel 1 goto :failed
python -m pip install pyinstaller pillow PySide6 PySide6-WebEngine
if errorlevel 1 goto :failed

echo.
echo Building S.Y.S.T.E.M.exe...
python -m PyInstaller --clean --noconfirm --onefile --windowed --name S.Y.S.T.E.M --icon logo.ico --collect-all PySide6.QtWebEngineCore --collect-all PySide6.QtWebEngineWidgets --collect-all PySide6.QtWebEngineQuick guardian_app.py
if errorlevel 1 goto :failed

echo.
echo BUILD COMPLETE!
echo Executable: %~dp0dist\S.Y.S.T.E.M.exe
pause
exit /b 0

:failed
echo.
echo BUILD FAILED. Read the error messages above.
pause
exit /b 1
