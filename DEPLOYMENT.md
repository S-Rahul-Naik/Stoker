# Stocker Deployment Quick Start Guide

## 🚀 Quick Deployment Checklist

### Pre-Deployment (AWS Console)

- [ ] **Launch EC2 Instance**
  - AMI: Ubuntu 20.04 LTS or higher
  - Instance Type: t2.micro (minimum) or t2.small (recommended)
  - Storage: 8GB minimum, 20GB recommended

- [ ] **Configure Security Group**
  ```
  Inbound Rules:
  - SSH (22)   - Your IP address
  - HTTP (80)  - 0.0.0.0/0
  - HTTPS (443) - 0.0.0.0/0 (if using SSL)
  ```

- [ ] **Create IAM Role**
  1. Go to IAM Console → Roles → Create Role
  2. Choose EC2 as trusted entity
  3. Create custom policy using `iam_policy.json`
  4. Name it: `StockerEC2Role`
  5. Attach role to EC2 instance

- [ ] **Create SNS Topics**
  ```bash
  # Run in AWS CloudShell or local AWS CLI
  aws sns create-topic --name StockerUserAccountTopic --region us-east-1
  aws sns create-topic --name StockerTransactionTopic --region us-east-1
  
  # Note down the ARNs returned
  ```

- [ ] **Subscribe to SNS Topics**
  ```bash
  # Replace <TOPIC-ARN> and <YOUR-EMAIL>
  aws sns subscribe --topic-arn <TOPIC-ARN> --protocol email --notification-endpoint <YOUR-EMAIL>
  
  # Check email and confirm subscription
  ```

### Deployment Steps

#### 1. Connect to EC2
```bash
# Replace with your key and EC2 IP
ssh -i your-key.pem ubuntu@<EC2-PUBLIC-IP>
```

#### 2. Upload Application
```bash
# From your local machine
scp -i your-key.pem -r * ubuntu@<EC2-PUBLIC-IP>:/home/ubuntu/stocker/
```

Or clone from Git:
```bash
# On EC2 instance
cd /home/ubuntu
git clone <YOUR-REPO-URL> stocker
cd stocker
```

#### 3. Run Initial Setup
```bash
chmod +x ec2_setup.sh
./ec2_setup.sh
```

This will:
- Install Python, Nginx, dependencies
- Create virtual environment
- Setup directories and permissions
- Configure systemd service
- Configure Nginx
- Setup firewall

#### 4. Configure Application
```bash
# Copy and edit environment file
cp .env.example .env
nano .env

# Update these values:
# - SECRET_KEY (generate random string)
# - USER_ACCOUNT_TOPIC_ARN (from SNS)
# - TRANSACTION_TOPIC_ARN (from SNS)
```

#### 5. Setup Database
```bash
source venv/bin/activate
python setup_dynamodb.py
```

This creates DynamoDB tables and adds sample data:
- 48 Nifty 50 stocks
- 3 sample users (1 admin, 2 traders)

#### 6. Start Services
```bash
# Start Stocker application
sudo systemctl start stocker
sudo systemctl status stocker

# Verify Nginx is running
sudo systemctl status nginx

# Check logs
sudo journalctl -u stocker -n 50
```

#### 7. Test Application
```bash
# Get your EC2 public IP
curl http://169.254.169.254/latest/meta-data/public-ipv4

# Open in browser:
# http://<EC2-PUBLIC-IP>
```

#### 8. Login with Default Credentials
```
Admin:
  Email: admin@example.com
  Password: admin123

Trader:
  Email: trader1@example.com
  Password: trader123
```

⚠️ **CHANGE THESE PASSWORDS IMMEDIATELY!**

### Post-Deployment

- [ ] **Verify functionality**
  - Test login for admin and trader
  - Test stock browsing
  - Test buy/sell operations
  - Verify SNS notifications

- [ ] **Security hardening**
  - Change default passwords
  - Update SECRET_KEY in .env
  - Configure HTTPS (optional but recommended)
  - Review IAM permissions

- [ ] **Setup monitoring**
  - Configure CloudWatch logs (optional)
  - Setup alerts for errors
  - Monitor disk space usage

### Future Deployments

For updates to the application:
```bash
cd /home/ubuntu/stocker
./deploy.sh
```

## 🔧 Common Commands

```bash
# Service management
sudo systemctl start stocker
sudo systemctl stop stocker
sudo systemctl restart stocker
sudo systemctl status stocker

# View logs
sudo journalctl -u stocker -f          # Follow logs
sudo journalctl -u stocker -n 100      # Last 100 lines
tail -f /var/log/stocker/error.log     # Gunicorn errors

# Nginx
sudo systemctl restart nginx
sudo nginx -t                           # Test configuration
tail -f /var/log/nginx/stocker_access.log

# Database
python setup_dynamodb.py                # Reset tables and data

# Python environment
source venv/bin/activate                # Activate venv
pip install -r requirements.txt         # Install dependencies
```

## 🐛 Troubleshooting

### Service won't start
```bash
# Check journal logs
sudo journalctl -u stocker -n 50 --no-pager

# Check file permissions
ls -la /home/ubuntu/stocker
ls -la /var/log/stocker

# Verify virtual environment
source venv/bin/activate
python -c "import flask; print(flask.__version__)"
```

### Can't access website
```bash
# Check if service is running
sudo systemctl status stocker
sudo systemctl status nginx

# Check if port is listening
sudo netstat -tlnp | grep :5000
sudo netstat -tlnp | grep :80

# Check security group rules in AWS Console
# Verify port 80 is open to 0.0.0.0/0
```

### DynamoDB errors
```bash
# Verify IAM role
aws sts get-caller-identity

# Test DynamoDB access
aws dynamodb list-tables --region us-east-1

# Check region in app.py matches your setup
```

### SNS not sending
```bash
# Verify topic exists
aws sns list-topics --region us-east-1

# Check subscription status
aws sns list-subscriptions --region us-east-1

# Confirm email subscription in inbox
```

## 📊 Testing Checklist

- [ ] Homepage loads
- [ ] Login works (admin and trader)
- [ ] Admin dashboard displays
  - [ ] View traders
  - [ ] View transactions
  - [ ] View portfolios
- [ ] Trader dashboard displays
  - [ ] Browse stocks
  - [ ] Buy stock
  - [ ] Sell stock
  - [ ] View portfolio with P/L
- [ ] SNS notifications received
- [ ] Logout works
- [ ] Signup new user works

## 🎯 Performance Tips

### For Production Use

1. **Upgrade Instance Type**
   - t3.small or larger for production
   - Consider auto-scaling group

2. **Optimize Gunicorn**
   - Adjust worker count in `gunicorn_config.py`
   - Monitor resource usage

3. **Enable Caching**
   - Add Redis for session storage
   - Cache static files in CloudFront

4. **Database Optimization**
   - Add secondary indexes on DynamoDB
   - Enable DynamoDB auto-scaling

5. **Monitoring**
   - Setup CloudWatch dashboards
   - Configure alarms for errors
   - Track application metrics

## 📞 Support Resources

- AWS Documentation: https://docs.aws.amazon.com/
- Flask Documentation: https://flask.palletsprojects.com/
- Boto3 Documentation: https://boto3.amazonaws.com/v1/documentation/api/latest/index.html
- Nginx Documentation: https://nginx.org/en/docs/

## ✅ Final Checklist

Before going live:
- [ ] All default passwords changed
- [ ] SECRET_KEY is unique and secure
- [ ] SNS topics configured and confirmed
- [ ] IAM role has minimal required permissions
- [ ] Backup strategy in place
- [ ] Monitoring configured
- [ ] SSL/HTTPS configured (recommended)
- [ ] Error handling tested
- [ ] Load testing performed
- [ ] Documentation reviewed
