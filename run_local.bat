@echo off
REM Local Development Run Script for Windows
REM Use this to run the application locally for testing

echo Starting Stocker Application (Development Mode)
echo ==============================================

REM Check if virtual environment exists
if not exist "venv" (
    echo Creating virtual environment...
    python -m venv venv
)

REM Activate virtual environment
echo Activating virtual environment...
call venv\Scripts\activate.bat

REM Install dependencies
echo Installing/Updating dependencies...
pip install -r requirements.txt --quiet

REM Check if .env exists
if not exist ".env" (
    echo Warning: .env file not found
    echo Creating from .env.example...
    copy .env.example .env
    echo Please edit .env with your AWS credentials before running!
    pause
    exit /b 1
)

REM Ask about database setup
set /p setup="Setup/Reset DynamoDB tables? (y/n): "
if /i "%setup%"=="y" (
    echo Setting up DynamoDB tables...
    python setup_dynamodb.py
)

REM Run Flask app
echo.
echo Starting Flask application...
echo Access the app at: http://localhost:5000
echo Press CTRL+C to stop
echo.

set FLASK_APP=app.py
set FLASK_ENV=development
python app.py
