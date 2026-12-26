@echo off
cd /d "%~dp0"
python -m pip install pyinstaller
python -m PyInstaller --noconfirm --onefile --noconsole --name S.Y.S.T.E.M --icon logo.ico --add-data "guardian.py;." --add-data "guardian_app.py;." --add-data "make_app.bat;." guardian_app.py
if errorlevel 1 (echo. & echo IT DID NOT WORK. Send a picture of this window.) else (echo. & echo Finished. Your app is in the dist folder.)

echo.
echo Now setting up the chat. This downloads a few gigabytes.
set "OLLAMA=%LOCALAPPDATA%\Programs\Ollama\ollama.exe"
if not exist "%OLLAMA%" winget install -e --id Ollama.Ollama
if not exist "%OLLAMA%" goto nochat
start "" "%LOCALAPPDATA%\Programs\Ollama\ollama app.exe"
timeout /t 10 /nobreak >nul
"%OLLAMA%" pull llama3.2
if errorlevel 1 goto nochat
echo Chat is ready.
goto end
:nochat
echo The chat did not set up. Get Ollama from ollama.com, then run make_app again.
:end
pause
