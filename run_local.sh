#!/bin/bash

# Local Development Run Script
# Use this to run the application locally for testing

echo "Starting Stocker Application (Development Mode)"
echo "=============================================="

# Check if virtual environment exists
if [ ! -d "venv" ]; then
    echo "Creating virtual environment..."
    python3 -m venv venv
fi

# Activate virtual environment
echo "Activating virtual environment..."
source venv/bin/activate

# Install dependencies
echo "Installing/Updating dependencies..."
pip install -r requirements.txt --quiet

# Check if .env exists
if [ ! -f ".env" ]; then
    echo "⚠️  Warning: .env file not found"
    echo "Creating from .env.example..."
    cp .env.example .env
    echo "Please edit .env with your AWS credentials before running!"
    exit 1
fi

# Setup database (optional)
read -p "Setup/Reset DynamoDB tables? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "Setting up DynamoDB tables..."
    python setup_dynamodb.py
fi

# Run Flask app
echo ""
echo "Starting Flask application..."
echo "Access the app at: http://localhost:5000"
echo "Press CTRL+C to stop"
echo ""

export FLASK_APP=app.py
export FLASK_ENV=development
python app.py
