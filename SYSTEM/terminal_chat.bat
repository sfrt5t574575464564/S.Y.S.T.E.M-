@echo off
set "OLLAMA=%LOCALAPPDATA%\Programs\Ollama\ollama.exe"
if not exist "%OLLAMA%" (echo Run make_app first. It installs Ollama. & pause & exit /b)
"%OLLAMA%" run gemma3:4b
pause
