@echo off
echo Starting Style Image Matcher...
"%~dp0python-embed\python.exe" -m streamlit run "%~dp0app_combined.py" --server.headless=false
pause