# Stocker - Cloud-Based Stock Trading Platform

A Flask-based stock trading platform deployed on AWS EC2 with DynamoDB and SNS integration.

## � **NEW TO AWS? START HERE!**

**Complete Beginner Guides:**
- 📖 **[AWS Beginners Guide](AWS_BEGINNERS_GUIDE.md)** - Complete step-by-step walkthrough with zero AWS knowledge required
- 📊 **[Visual Guide](AWS_VISUAL_GUIDE.md)** - Flow diagrams and architecture visualization
- ⚡ **[Quick Reference](AWS_QUICK_REFERENCE.md)** - Quick commands and troubleshooting
- ✅ **[Deployment Checklist](DEPLOYMENT_CHECKLIST.md)** - Print this! Check off items as you go

**Read these guides in order if you're new to AWS!**

---

## �🚀 Features

- **User Management**: Admin and Trader roles with authentication
- **Stock Trading**: Buy and sell Nifty 50 stocks
- **Portfolio Management**: Real-time portfolio tracking with profit/loss calculations
- **Admin Dashboard**: Monitor traders, transactions, and portfolios
- **AWS Integration**: DynamoDB for data storage, SNS for notifications
- **Responsive UI**: Bootstrap 5 based interface

## 🏗️ Architecture

- **Backend**: Flask 2.3.3 (Python web framework)
- **Database**: AWS DynamoDB (NoSQL database)
- **Notifications**: AWS SNS (Simple Notification Service)
- **Frontend**: Bootstrap 5, HTML/CSS templates
- **Web Server**: Nginx (reverse proxy)
- **App Server**: Gunicorn (WSGI server)
- **Deployment**: AWS EC2 with IAM roles

## 📋 Prerequisites

- AWS Account
- EC2 instance (Ubuntu 20.04 LTS or higher recommended)
- IAM role with DynamoDB and SNS permissions
- SNS topics created for notifications
- Python 3.8+

## 🛠️ Local Development Setup

1. **Clone the repository**
   ```bash
   git clone <your-repo-url>
   cd stocker
   ```

2. **Create virtual environment**
   ```bash
   python3 -m venv venv
   source venv/bin/activate  # On Windows: venv\Scripts\activate
   ```

3. **Install dependencies**
   ```bash
   pip install -r requirements.txt
   ```

4. **Configure environment variables**
   ```bash
   cp .env.example .env
   # Edit .env with your AWS credentials and configuration
   ```

5. **Setup DynamoDB tables**
   ```bash
   python setup_dynamodb.py
   ```

6. **Run the application**
   ```bash
   python app.py
   ```

7. **Access the application**
   - Open browser: http://localhost:5000

## 🌐 AWS EC2 Deployment

### Step 1: Launch EC2 Instance

1. **Launch Ubuntu EC2 instance** (t2.micro or larger)
2. **Configure Security Group**:
   - SSH (22) - Your IP
   - HTTP (80) - 0.0.0.0/0
   - HTTPS (443) - 0.0.0.0/0 (optional)

3. **Create/Attach IAM Role**:
   - Use the provided `iam_policy.json`
   - Attach to EC2 instance

### Step 2: Setup SNS Topics

1. **Create SNS Topics**:
   ```bash
   # User Account Topic
   aws sns create-topic --name StockerUserAccountTopic
   
   # Transaction Topic
   aws sns create-topic --name StockerTransactionTopic
   ```

2. **Subscribe to topics** (email/SMS):
   ```bash
   aws sns subscribe --topic-arn <topic-arn> --protocol email --notification-endpoint your@email.com
   ```

3. **Update ARNs** in `app.py` or `.env`

### Step 3: Initial EC2 Setup

1. **Connect to EC2**:
   ```bash
   ssh -i your-key.pem ubuntu@<ec2-public-ip>
   ```

2. **Upload application files**:
   ```bash
   scp -i your-key.pem -r * ubuntu@<ec2-public-ip>:/home/ubuntu/stocker/
   ```

3. **Run setup script**:
   ```bash
   chmod +x ec2_setup.sh
   ./ec2_setup.sh
   ```

### Step 4: Configure Application

1. **Edit environment variables** (if needed):
   ```bash
   nano .env
   ```

2. **Setup DynamoDB tables**:
   ```bash
   source venv/bin/activate
   python setup_dynamodb.py
   ```

### Step 5: Start Application

1. **Start the service**:
   ```bash
   sudo systemctl start stocker
   sudo systemctl status stocker
   ```

2. **Check logs**:
   ```bash
   sudo journalctl -u stocker -f
   ```

3. **Access application**:
   - http://&lt;ec2-public-ip&gt;

## 🔄 Deployment Updates

To deploy updates after initial setup:

```bash
chmod +x deploy.sh
./deploy.sh
```

This script will:
- Pull latest code
- Update dependencies
- Restart services
- Verify deployment

## 🗂️ Project Structure

```
stocker/
├── app.py                      # Main Flask application
├── setup_dynamodb.py           # DynamoDB table setup
├── requirements.txt            # Python dependencies
├── gunicorn_config.py          # Gunicorn configuration
├── stocker.service             # Systemd service file
├── nginx.conf                  # Nginx configuration
├── deploy.sh                   # Deployment script
├── ec2_setup.sh                # EC2 initial setup script
├── iam_policy.json             # IAM policy for EC2 role
├── .env.example                # Environment variables template
├── .gitignore                  # Git ignore file
├── static/                     # Static assets (CSS, JS, images)
│   ├── css/
│   ├── js/
│   ├── img/
│   └── vendor/
└── templates/                  # HTML templates
    ├── index.html
    ├── login.html
    ├── signup.html
    ├── dashboard_admin.html
    ├── dashboard_trader.html
    ├── buy_stock.html
    ├── sell_stock.html
    └── service-details-*.html
```

## 🔐 Security Considerations

### Current Implementation
⚠️ **IMPORTANT**: This is a development/demo setup. For production:

1. **Password Security**:
   - Currently passwords are stored in plain text
   - Implement bcrypt/werkzeug password hashing

2. **Session Management**:
   - Add session timeout
   - Implement CSRF protection
   - Use secure session cookies

3. **HTTPS**:
   - Configure SSL/TLS certificate
   - Use AWS Certificate Manager or Let's Encrypt

4. **Environment Variables**:
   - Never commit `.env` file
   - Use AWS Secrets Manager for production

5. **Input Validation**:
   - Add comprehensive input validation
   - Implement rate limiting

## 📊 Default Users (After setup_dynamodb.py)

**Admin Account**:
- Email: admin@example.com
- Password: admin123
- Role: admin

**Trader Accounts**:
- Email: trader1@example.com / trader2@example.com
- Password: trader123
- Role: trader

⚠️ **Change these credentials in production!**

## 🔧 Troubleshooting

### Service won't start
```bash
sudo journalctl -u stocker -n 50
sudo systemctl status stocker
```

### Nginx errors
```bash
sudo nginx -t
sudo tail -f /var/log/nginx/stocker_error.log
```

### DynamoDB connection issues
- Verify IAM role is attached to EC2
- Check region configuration in app.py
- Verify table names match

### SNS notifications not working
- Verify SNS topic ARNs in app.py
- Confirm topic subscriptions
- Check IAM permissions

## 📝 API Routes

### Public Routes
- `GET /` - Landing page
- `GET /login` - Login page
- `POST /login` - Login handler
- `GET /signup` - Signup page
- `POST /signup` - Signup handler

### Admin Routes (requires admin role)
- `GET /dashboard_admin` - Admin dashboard
- `GET /service01` - View all traders
- `GET /service02` - View all transactions
- `GET /service03` - View all portfolios

### Trader Routes (requires trader role)
- `GET /dashboard_trader` - Trader dashboard
- `GET /service04` - Browse stocks
- `GET /service05` - My portfolio
- `GET /buy_stock/<stock_id>` - Buy stock form
- `POST /buy_stock/<stock_id>` - Process purchase
- `GET /sell_stock/<stock_id>` - Sell stock form
- `POST /sell_stock/<stock_id>` - Process sale

### Common Routes
- `GET /logout` - Logout

## 📈 Monitoring

### Application Logs
```bash
# Gunicorn logs
tail -f /var/log/stocker/access.log
tail -f /var/log/stocker/error.log

# Systemd logs
sudo journalctl -u stocker -f

# Nginx logs
sudo tail -f /var/log/nginx/stocker_access.log
sudo tail -f /var/log/nginx/stocker_error.log
```

### System Monitoring
```bash
# Check service status
sudo systemctl status stocker
sudo systemctl status nginx

# Monitor resources
htop
df -h
free -m
```

## 🤝 Contributing

1. Fork the repository
2. Create feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit changes (`git commit -m 'Add AmazingFeature'`)
4. Push to branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is for educational purposes.

## 📧 Support

For issues and questions, please open an issue on GitHub.

## 🎯 Future Enhancements

- [ ] Implement password hashing
- [ ] Add CSRF protection
- [ ] Real-time stock price updates
- [ ] Advanced portfolio analytics
- [ ] Transaction history filtering
- [ ] Email notifications via SES
- [ ] Multi-factor authentication
- [ ] API endpoints for mobile app
- [ ] Automated trading strategies
- [ ] Stock watchlist feature
