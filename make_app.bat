@echo off
cd /d "%~dp0"
python -m pip install --upgrade pyinstaller pillow PySide6
python -m PyInstaller --noconfirm --onefile --noconsole --name S.Y.S.T.E.M --icon logo.ico --add-data "guardian.py;." --add-data "guardian_app.py;." --add-data "make_app.bat;." guardian_app.py
if errorlevel 1 (echo. & echo IT DID NOT WORK. Send a picture of this window.) else (echo. & echo Finished. Your app is in the dist folder.)
pause
