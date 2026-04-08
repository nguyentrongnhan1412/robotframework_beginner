@echo off
echo ====================================================
echo Starting Robot Framework Test Execution
echo ====================================================

:: Remove old results folder if it exists
if exist "results" (
    echo Cleaning old results...
    rmdir /s /q "results"
)

:: Recreate results folder
mkdir "results"

:: Run the tests
echo Running tests in tests/ directory...
robot -d results tests/

echo.
echo ====================================================
echo Test Execution Complete! 
echo Check the 'results' folder for log.html and report.html
echo ====================================================
pause