# AWS Console Quick Reference Card
## For Stocker Application Deployment

---

## 🚀 Quick Setup Checklist

```
□ Step 1: Create AWS Account (30 min)
  └─ Go to: aws.amazon.com → Create Account
  
□ Step 2: Set Region to US East (N. Virginia)
  └─ Top-right corner → Select: us-east-1
  
□ Step 3: Create SNS Topics (10 min)
  ├─ Services → SNS → Create topic
  ├─ Name: StockerUserAccountTopic
  ├─ Name: StockerTransactionTopic
  └─ Subscribe to both topics with email
  
□ Step 4: Create IAM Role (15 min)
  ├─ Services → IAM → Policies → Create policy
  ├─ Use JSON from iam_policy.json file
  ├─ IAM → Roles → Create role
  ├─ Type: AWS Service → EC2
  ├─ Attach: StockerAppPolicy
  └─ Name: StockerEC2Role
  
□ Step 5: Launch EC2 Instance (20 min)
  ├─ Services → EC2 → Launch instance
  ├─ Name: Stocker-App-Server
  ├─ OS: Ubuntu 22.04 LTS
  ├─ Type: t2.micro (free tier)
  ├─ Create key pair: stocker-key
  ├─ Security group: Allow SSH(22), HTTP(80), HTTPS(443)
  ├─ Storage: 20 GB
  ├─ IAM role: StockerEC2Role
  └─ Launch!
  
□ Step 6: Connect to EC2 (5 min)
  └─ ssh -i stocker-key.pem ubuntu@EC2-IP
  
□ Step 7: Deploy Application (15 min)
  ├─ Upload files to EC2
  ├─ Run: ./ec2_setup.sh
  ├─ Configure: .env file
  ├─ Setup: python setup_dynamodb.py
  └─ Start: sudo systemctl start stocker
  
□ Step 8: Open in Browser
  └─ http://YOUR-EC2-IP
```

**Total Time: ~2 hours for first time**

---

## 📋 Information to Collect

As you go through setup, fill in these details:

```
┌─────────────────────────────────────────────────────┐
│ MY AWS INFORMATION                                   │
├─────────────────────────────────────────────────────┤
│                                                      │
│ AWS Account Email: _____________________________    │
│                                                      │
│ Region: us-east-1 (N. Virginia) ✓                   │
│                                                      │
│ SNS Topic ARNs:                                      │
│ ├─ User: arn:aws:sns:us-east-1:___________:___      │
│ └─ Transaction: arn:aws:sns:us-east-1:______:___    │
│                                                      │
│ EC2 Instance:                                        │
│ ├─ Instance ID: i-_______________________           │
│ ├─ Public IP: ___.___.___.___                       │
│ └─ Key File: stocker-key.pem (Location: ________)   │
│                                                      │
│ Application URL: http://___.___.___.___              │
│                                                      │
└─────────────────────────────────────────────────────┘
```

---

## 🔑 Essential AWS Console URLs

**Main Console:**
- https://console.aws.amazon.com

**Direct Service Links:**
- **EC2:** https://console.aws.amazon.com/ec2
- **IAM:** https://console.aws.amazon.com/iam
- **SNS:** https://console.aws.amazon.com/sns
- **DynamoDB:** https://console.aws.amazon.com/dynamodb
- **Billing:** https://console.aws.amazon.com/billing

---

## 💻 Essential SSH Commands

**Connect to EC2:**
```bash
# Windows PowerShell / Mac / Linux
ssh -i stocker-key.pem ubuntu@YOUR-EC2-IP

# Windows PuTTY
# Host: ubuntu@YOUR-EC2-IP
# Auth: Browse to stocker-key.ppk
```

**Navigate to app:**
```bash
cd /home/ubuntu/stocker
```

**Check service status:**
```bash
sudo systemctl status stocker
sudo systemctl status nginx
```

**View logs:**
```bash
# Live logs (press Ctrl+C to exit)
sudo journalctl -u stocker -f

# Last 50 lines
sudo journalctl -u stocker -n 50
```

**Restart services:**
```bash
sudo systemctl restart stocker
sudo systemctl restart nginx
```

**Deploy updates:**
```bash
cd /home/ubuntu/stocker
./deploy.sh
```

---

## 🔒 Security Group Rules

**When creating EC2, add these rules:**

```
┌──────────┬──────────┬──────┬─────────────┬─────────────┐
│ Type     │ Protocol │ Port │ Source      │ Description │
├──────────┼──────────┼──────┼─────────────┼─────────────┤
│ SSH      │ TCP      │ 22   │ My IP       │ Your access │
│ HTTP     │ TCP      │ 80   │ 0.0.0.0/0   │ Web traffic │
│ HTTPS    │ TCP      │ 443  │ 0.0.0.0/0   │ SSL traffic │
└──────────┴──────────┴──────┴─────────────┴─────────────┘
```

---

## 📧 Default Login Credentials

**⚠️ CHANGE THESE AFTER FIRST LOGIN!**

**Admin Account:**
```
URL: http://YOUR-EC2-IP
Email: admin@example.com
Password: admin123
Role: Admin
```

**Trader Account:**
```
URL: http://YOUR-EC2-IP
Email: trader1@example.com
Password: trader123
Role: Trader
```

---

## 🛑 How to Stop/Start EC2

**To Save Money (Stop Instance):**

1. Go to EC2 Console
2. Select your instance (checkbox)
3. Instance state → **Stop instance**
4. Wait for state: **Stopped** 🔴
5. **No charges while stopped!**

**To Start Again:**

1. Go to EC2 Console
2. Select your instance
3. Instance state → **Start instance**
4. Wait for state: **Running** 🟢
5. **Note:** Public IP might change! Check new IP

**To Permanently Delete:**

1. EC2 Console → Select instance
2. Instance state → **Terminate instance**
3. Confirm termination
4. **Warning:** Cannot be undone!

---

## 💰 Free Tier Limits

**Stay within these to avoid charges:**

```
EC2:
├─ t2.micro: 750 hours/month (free for 12 months)
└─ If running 24/7: 730 hours/month ✓

DynamoDB:
├─ Storage: 25 GB
├─ Read: 25 units
└─ Write: 25 units

SNS:
├─ Email: 1,000 notifications/month
└─ SMS: 100 notifications/month

Data Transfer:
└─ Out: 100 GB/month
```

**Monitor Usage:**
- Billing Dashboard → Free Tier Usage

---

## 🐛 Quick Troubleshooting

**Problem: Can't connect via SSH**
```bash
✓ Check: Instance is Running (not Stopped)
✓ Check: Security group allows port 22
✓ Check: Using correct key file
✓ Try: Add .pem to path: -i /full/path/to/key.pem
```

**Problem: Website not loading**
```bash
✓ Check: http:// not https://
✓ Check: Security group allows port 80
✓ Check: Service running: sudo systemctl status stocker
✓ Check: Public IP hasn't changed (if stopped/started)
```

**Problem: Application crashed**
```bash
# View what went wrong
sudo journalctl -u stocker -n 50

# Restart service
sudo systemctl restart stocker
```

**Problem: SNS not sending emails**
```bash
✓ Check: Email subscription confirmed (check spam)
✓ Check: ARNs correct in .env file
✓ Check: IAM role attached to EC2
```

---

## 📱 AWS Console Mobile App

**For monitoring on phone:**

1. Download "AWS Console" app
2. Login with AWS account
3. View EC2 instances, billing, alarms

**Available on:**
- iOS: App Store
- Android: Play Store

---

## 🔔 Setting Up Billing Alerts

**Get email when charges exceed free tier:**

1. **Billing Console**
   - Services → Billing & Cost Management

2. **Create Budget**
   - Budgets → Create budget
   - Template: Zero spend budget
   - Name: Free Tier Alert
   - Email: your@email.com
   - Create budget

3. **You'll get email if any charges occur!**

---

## 📊 Resources State Diagram

```
Your AWS Resources:

[AWS Account]
    │
    ├─→ [IAM Role: StockerEC2Role]
    │   └─→ [Policy: StockerAppPolicy]
    │       ├─→ Allows: DynamoDB access
    │       ├─→ Allows: SNS publish
    │       └─→ Allows: CloudWatch logs
    │
    ├─→ [SNS Topics]
    │   ├─→ StockerUserAccountTopic
    │   │   └─→ [Subscription: your@email.com]
    │   └─→ StockerTransactionTopic
    │       └─→ [Subscription: your@email.com]
    │
    ├─→ [EC2 Instance: Stocker-App-Server]
    │   ├─→ Has: IAM Role attached
    │   ├─→ Has: Security Group
    │   ├─→ Has: Public IP
    │   └─→ Running: Ubuntu + Stocker App
    │
    └─→ [DynamoDB Tables] (auto-created by app)
        ├─→ stocker_users
        ├─→ stocker_stocks
        ├─→ stocker_transactions
        └─→ stocker_portfolio
```

---

## 🎯 Common AWS Console Navigation

**Finding Services (3 ways):**

**Method 1: Search Bar**
```
Top of page → Search box → Type service name
```

**Method 2: Services Menu**
```
Top-left → Services → Find in categories
```

**Method 3: Recently Visited**
```
Home page → Recently visited services
```

**Quick Access Services:**
- EC2: Compute
- IAM: Security, Identity
- SNS: Application Integration
- DynamoDB: Databases

---

## 📞 Get Help

**AWS Documentation:**
- EC2: https://docs.aws.amazon.com/ec2
- IAM: https://docs.aws.amazon.com/iam
- SNS: https://docs.aws.amazon.com/sns

**AWS Support:**
- Basic (Free): Console → Support Center
- Forums: https://forums.aws.amazon.com

**Your Project Documentation:**
- Full Guide: AWS_BEGINNERS_GUIDE.md
- Deployment: DEPLOYMENT.md
- README: README.md

---

**🎉 You got this! Follow the steps one by one.**

**Start here:** Open `AWS_BEGINNERS_GUIDE.md` for detailed walkthrough.
