@echo off
REM Sales Data Analysis - Streamlit Dashboard Launcher (Windows)
REM This script launches the interactive web dashboard

echo ========================================
echo Sales Data Analysis Dashboard
echo Streamlit Interactive Dashboard
echo ========================================
echo.

REM Check if streamlit is installed
python -c "import streamlit" >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Streamlit not installed!
    echo Installing required dependencies...
    pip install streamlit plotly pandas numpy
    echo.
)

REM Check if plotly is installed
python -c "import plotly" >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Plotly not installed!
    echo Installing required dependencies...
    pip install plotly
    echo.
)

echo [OK] All dependencies ready
echo.
echo Launching dashboard...
echo URL: http://localhost:8501
echo Press Ctrl+C to stop server
echo.

REM Run streamlit
python -m streamlit run app.py

echo.
echo [OK] Dashboard stopped
pause
