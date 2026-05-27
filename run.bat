@echo off
REM Always run Streamlit from the project root (folder containing app.py).
cd /d "%~dp0"
python scripts\verify_project.py
if errorlevel 1 exit /b 1
streamlit run app.py %*
