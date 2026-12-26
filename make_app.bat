@echo off
cd /d "%~dp0"
python -m pip install pyinstaller
python -m PyInstaller --onefile --noconsole --name Guardian guardian_app.py
echo.
echo Finished. If there are no errors, your app is in the dist folder.
pause
