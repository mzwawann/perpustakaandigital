@echo off
cd /d "%~dp0"
if not exist ".venv\Scripts\python.exe" (
  echo Virtual environment belum dibuat.
  echo Jalankan langkah instalasi pada AI_INSTALLATION.md terlebih dahulu.
  pause
  exit /b 1
)
".venv\Scripts\python.exe" ai_search.py
pause
