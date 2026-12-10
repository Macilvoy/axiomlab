@echo off
setlocal
set "AXIOMLAB_ROOT=%~dp0.."
for %%I in ("%AXIOMLAB_ROOT%") do set "AXIOMLAB_ROOT=%%~fI"
cd /d "%AXIOMLAB_ROOT%"

if not exist ".venv\Scripts\python.exe" (
    echo Creating AxiomLab Python environment...
    py -3.13 -m venv ".venv"
    if errorlevel 1 (
        echo Failed to create Python environment. Install Python 3.13 first.
        pause
        exit /b 1
    )
)

echo Starting AxiomLab...
start "" "http://127.0.0.1:8766"
".venv\Scripts\python.exe" "dashboard\server.py"
pause
