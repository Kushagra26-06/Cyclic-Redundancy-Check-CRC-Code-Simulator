@echo off
cd /d "%~dp0CRC_CodeSimulator"
python launch_gui.py
if errorlevel 1 (
    echo.
    echo Failed to launch CRC Code Simulator.
    pause
)
