#!/bin/bash

# Stocker Application Deployment Script for AWS EC2
# This script automates the deployment process

set -e  # Exit on error

echo "================================"
echo "Stocker Deployment Script"
echo "================================"

# Configuration
APP_DIR="/home/ubuntu/stocker"
VENV_DIR="$APP_DIR/venv"
LOG_DIR="/var/log/stocker"
RUN_DIR="/var/run/stocker"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

# Check if running as root
if [[ $EUID -eq 0 ]]; then
   print_error "This script should not be run as root. Run as ubuntu user with sudo privileges."
   exit 1
fi

# Update application code
print_status "Pulling latest code..."
cd $APP_DIR
git pull origin main || print_warning "Git pull failed or not a git repository"

# Activate virtual environment
print_status "Activating virtual environment..."
source $VENV_DIR/bin/activate

# Install/Update dependencies
print_status "Installing dependencies..."
pip install -r requirements.txt --upgrade

# Create necessary directories
print_status "Creating log directories..."
sudo mkdir -p $LOG_DIR
sudo mkdir -p $RUN_DIR
sudo chown -R ubuntu:www-data $LOG_DIR
sudo chown -R ubuntu:www-data $RUN_DIR

# Run database setup (if needed)
print_status "Setting up DynamoDB tables..."
python setup_dynamodb.py || print_warning "DynamoDB setup encountered issues"

# Restart the application
print_status "Restarting Stocker service..."
sudo systemctl restart stocker

# Check service status
sleep 2
if sudo systemctl is-active --quiet stocker; then
    print_status "✓ Stocker service is running"
else
    print_error "✗ Stocker service failed to start"
    sudo systemctl status stocker
    exit 1
fi

# Restart Nginx
print_status "Restarting Nginx..."
sudo systemctl restart nginx

# Check Nginx status
if sudo systemctl is-active --quiet nginx; then
    print_status "✓ Nginx is running"
else
    print_error "✗ Nginx failed to start"
    sudo systemctl status nginx
    exit 1
fi

echo ""
print_status "================================"
print_status "Deployment completed successfully!"
print_status "================================"
print_status "Application is running at: http://$(curl -s http://169.254.169.254/latest/meta-data/public-ipv4)"
echo ""
