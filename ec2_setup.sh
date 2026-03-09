#!/bin/bash

# Stocker EC2 Initial Setup Script
# Run this script on a fresh Ubuntu EC2 instance

set -e  # Exit on error

echo "================================"
echo "Stocker EC2 Initial Setup"
echo "================================"

# Configuration
APP_DIR="/home/ubuntu/stocker"
REPO_URL="https://github.com/yourusername/stocker.git"  # Update with your repository

# Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if running as ubuntu user
if [[ "$USER" != "ubuntu" ]]; then
   print_error "This script should be run as the ubuntu user"
   exit 1
fi

# Update system packages
print_status "Updating system packages..."
sudo apt-get update
sudo apt-get upgrade -y

# Install Python and dependencies
print_status "Installing Python 3 and pip..."
sudo apt-get install -y python3 python3-pip python3-venv

# Install Nginx
print_status "Installing Nginx..."
sudo apt-get install -y nginx

# Install Git (if not already installed)
print_status "Installing Git..."
sudo apt-get install -y git

# Clone or create application directory
print_status "Setting up application directory..."
if [ -d "$APP_DIR" ]; then
    print_status "Application directory already exists"
else
    # Option 1: Clone from Git (uncomment and update URL)
    # git clone $REPO_URL $APP_DIR
    
    # Option 2: Create empty directory for manual upload
    mkdir -p $APP_DIR
    print_status "Created application directory at $APP_DIR"
    print_status "Please upload your application files to: $APP_DIR"
fi

cd $APP_DIR

# Create Python virtual environment
print_status "Creating Python virtual environment..."
python3 -m venv venv
source venv/bin/activate

# Install Python dependencies (if requirements.txt exists)
if [ -f "requirements.txt" ]; then
    print_status "Installing Python dependencies..."
    pip install --upgrade pip
    pip install -r requirements.txt
else
    print_status "requirements.txt not found. Will install dependencies later."
fi

# Create necessary directories
print_status "Creating log and run directories..."
sudo mkdir -p /var/log/stocker
sudo mkdir -p /var/run/stocker
sudo chown -R ubuntu:www-data /var/log/stocker
sudo chown -R ubuntu:www-data /var/run/stocker

# Setup DynamoDB tables
if [ -f "setup_dynamodb.py" ]; then
    print_status "Setting up DynamoDB tables..."
    python setup_dynamodb.py || print_status "DynamoDB setup will be configured later"
fi

# Copy systemd service file
if [ -f "stocker.service" ]; then
    print_status "Installing systemd service..."
    sudo cp stocker.service /etc/systemd/system/
    sudo systemctl daemon-reload
    sudo systemctl enable stocker
    print_status "✓ Systemd service installed and enabled"
else
    print_status "stocker.service not found. Will configure later."
fi

# Configure Nginx
if [ -f "nginx.conf" ]; then
    print_status "Configuring Nginx..."
    sudo cp nginx.conf /etc/nginx/sites-available/stocker
    sudo ln -sf /etc/nginx/sites-available/stocker /etc/nginx/sites-enabled/
    sudo rm -f /etc/nginx/sites-enabled/default
    sudo nginx -t
    sudo systemctl restart nginx
    sudo systemctl enable nginx
    print_status "✓ Nginx configured and started"
else
    print_status "nginx.conf not found. Will configure later."
fi

# Configure firewall (UFW)
print_status "Configuring firewall..."
sudo ufw allow 22/tcp
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw --force enable
print_status "✓ Firewall configured"

# Display EC2 metadata
PUBLIC_IP=$(curl -s http://169.254.169.254/latest/meta-data/public-ipv4 || echo "Unable to fetch")
INSTANCE_ID=$(curl -s http://169.254.169.254/latest/meta-data/instance-id || echo "Unable to fetch")

echo ""
print_status "================================"
print_status "Setup Complete!"
print_status "================================"
echo ""
print_status "Instance ID: $INSTANCE_ID"
print_status "Public IP: $PUBLIC_IP"
echo ""
print_status "Next steps:"
echo "  1. Verify IAM role is attached with DynamoDB and SNS permissions"
echo "  2. Update environment variables in .env file"
echo "  3. Upload application files to: $APP_DIR"
echo "  4. Run: sudo systemctl start stocker"
echo "  5. Check logs: sudo journalctl -u stocker -f"
echo "  6. Access application at: http://$PUBLIC_IP"
echo ""
print_status "To deploy updates later, run: ./deploy.sh"
echo ""
