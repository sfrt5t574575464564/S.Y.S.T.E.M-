\
@echo off
cd /d "%~dp0"
echo Installing build dependencies...
python -m pip install --upgrade pip
python -m pip install pyinstaller PySide6 Pillow
if errorlevel 1 goto failed

echo Building S.Y.S.T.E.M.exe...
python -m PyInstaller --noconfirm --clean --onefile --windowed --name "S.Y.S.T.E.M" --icon "logo.ico" --collect-all PySide6 --collect-all shiboken6 --collect-all PIL guardian_app.py
if errorlevel 1 goto failed

echo.
echo Finished! Your EXE is in the dist folder.
pause
exit /b 0

:failed
echo.
echo BUILD FAILED. Read the error above and send me a screenshot.
pause
exit /b 1
