# AWS Setup Visual Flow Diagram
## Complete Deployment Journey

---

## 📊 Complete AWS Setup Flow

```
START HERE
    ↓
┌────────────────────────────────────────────────────────────┐
│ STEP 1: CREATE AWS ACCOUNT (30 minutes)                    │
├────────────────────────────────────────────────────────────┤
│ 1. Go to: aws.amazon.com                                   │
│ 2. Click: "Create an AWS Account"                          │
│ 3. Enter: Email, Password, Account Name                    │
│ 4. Provide: Contact Information                            │
│ 5. Add: Payment Method (card for verification)             │
│ 6. Verify: Phone Number                                    │
│ 7. Select: Basic Support (Free)                            │
│ 8. Access: AWS Management Console                          │
└────────────────────────────────────────────────────────────┘
    ↓
┌────────────────────────────────────────────────────────────┐
│ STEP 2: SET REGION (1 minute) ⚠️ IMPORTANT!               │
├────────────────────────────────────────────────────────────┤
│ • Top-Right Corner of Console                              │
│ • Click: Region Dropdown                                   │
│ • Select: "US East (N. Virginia) us-east-1"                │
│ • Remember: ALWAYS use SAME region for everything!         │
└────────────────────────────────────────────────────────────┘
    ↓
┌────────────────────────────────────────────────────────────┐
│ STEP 3: CREATE SNS TOPICS (10 minutes)                     │
├────────────────────────────────────────────────────────────┤
│                                                             │
│ TOPIC 1: User Account Notifications                        │
│   Services → SNS → Create Topic                            │
│   ├─ Type: Standard                                        │
│   ├─ Name: StockerUserAccountTopic                         │
│   ├─ Display: Stocker User Alerts                          │
│   └─ Copy ARN: arn:aws:sns:us-east-1:xxx:xxx              │
│                                                             │
│ TOPIC 2: Transaction Notifications                         │
│   Services → SNS → Create Topic                            │
│   ├─ Type: Standard                                        │
│   ├─ Name: StockerTransactionTopic                         │
│   ├─ Display: Stocker Transactions                         │
│   └─ Copy ARN: arn:aws:sns:us-east-1:xxx:xxx              │
│                                                             │
│ SUBSCRIBE TO BOTH:                                         │
│   ├─ Click Topic → Create Subscription                     │
│   ├─ Protocol: Email                                       │
│   ├─ Endpoint: your@email.com                              │
│   └─ Check Email → Confirm Subscription ✓                  │
│                                                             │
└────────────────────────────────────────────────────────────┘
    ↓
┌────────────────────────────────────────────────────────────┐
│ STEP 4: CREATE IAM POLICY (15 minutes)                     │
├────────────────────────────────────────────────────────────┤
│                                                             │
│ CREATE POLICY:                                             │
│   Services → IAM → Policies → Create Policy                │
│   ├─ Click: JSON tab                                       │
│   ├─ Delete: Everything in text box                        │
│   ├─ Paste: Contents from iam_policy.json file             │
│   ├─ Click: Next: Tags                                     │
│   ├─ Click: Next: Review                                   │
│   ├─ Name: StockerAppPolicy                                │
│   ├─ Description: Permissions for Stocker app              │
│   └─ Click: Create Policy                                  │
│                                                             │
│ CREATE ROLE:                                               │
│   Services → IAM → Roles → Create Role                     │
│   ├─ Trusted Entity: AWS Service                           │
│   ├─ Use Case: EC2 ⚠️ IMPORTANT!                          │
│   ├─ Click: Next                                           │
│   ├─ Search: StockerAppPolicy                              │
│   ├─ Check: ✓ StockerAppPolicy                            │
│   ├─ Click: Next                                           │
│   ├─ Name: StockerEC2Role                                  │
│   └─ Click: Create Role                                    │
│                                                             │
└────────────────────────────────────────────────────────────┘
    ↓
┌────────────────────────────────────────────────────────────┐
│ STEP 5: LAUNCH EC2 INSTANCE (20 minutes)                   │
├────────────────────────────────────────────────────────────┤
│                                                             │
│ Services → EC2 → Launch Instance                           │
│                                                             │
│ ┌─────────────────────────────────────────┐                │
│ │ Name and Tags                            │                │
│ │ Name: Stocker-App-Server                 │                │
│ └─────────────────────────────────────────┘                │
│          ↓                                                  │
│ ┌─────────────────────────────────────────┐                │
│ │ Choose AMI (Operating System)            │                │
│ │ • Ubuntu Server 22.04 LTS                │                │
│ │ • Architecture: 64-bit (x86)             │                │
│ │ • ✓ Free tier eligible                   │                │
│ └─────────────────────────────────────────┘                │
│          ↓                                                  │
│ ┌─────────────────────────────────────────┐                │
│ │ Choose Instance Type                     │                │
│ │ • t2.micro                               │                │
│ │ • 1 vCPU, 1 GiB Memory                   │                │
│ │ • ✓ Free tier eligible                   │                │
│ └─────────────────────────────────────────┘                │
│          ↓                                                  │
│ ┌─────────────────────────────────────────┐                │
│ │ Key Pair (Login) ⚠️ IMPORTANT!          │                │
│ │ • Click: Create new key pair             │                │
│ │ • Name: stocker-key                      │                │
│ │ • Type: RSA                              │                │
│ │ • Format: .ppk (Windows) / .pem (Mac)    │                │
│ │ • Download: SAVE THIS FILE! ⚠️          │                │
│ └─────────────────────────────────────────┘                │
│          ↓                                                  │
│ ┌─────────────────────────────────────────┐                │
│ │ Network Settings                         │                │
│ │ • Create security group                  │                │
│ │ • Name: stocker-security-group           │                │
│ │                                          │                │
│ │ Rules:                                   │                │
│ │ ┌─────┬─────┬────────────────┐          │                │
│ │ │ SSH │  22 │ My IP          │          │                │
│ │ │ HTTP│  80 │ 0.0.0.0/0      │          │                │
│ │ │HTTPS│ 443 │ 0.0.0.0/0      │          │                │
│ │ └─────┴─────┴────────────────┘          │                │
│ └─────────────────────────────────────────┘                │
│          ↓                                                  │
│ ┌─────────────────────────────────────────┐                │
│ │ Configure Storage                        │                │
│ │ • Size: 20 GiB                           │                │
│ │ • Type: gp3                              │                │
│ └─────────────────────────────────────────┘                │
│          ↓                                                  │
│ ┌─────────────────────────────────────────┐                │
│ │ Advanced Details                         │                │
│ │ • IAM Instance Profile:                  │                │
│ │   → StockerEC2Role ⚠️ IMPORTANT!        │                │
│ └─────────────────────────────────────────┘                │
│          ↓                                                  │
│ ┌─────────────────────────────────────────┐                │
│ │ Review and Launch                        │                │
│ │ • Click: Launch Instance                 │                │
│ │ • Wait: 2-3 minutes for "Running"        │                │
│ │ • Copy: Public IPv4 Address              │                │
│ └─────────────────────────────────────────┘                │
│                                                             │
└────────────────────────────────────────────────────────────┘
    ↓
┌────────────────────────────────────────────────────────────┐
│ STEP 6: CONNECT TO EC2 (5 minutes)                         │
├────────────────────────────────────────────────────────────┤
│                                                             │
│ WINDOWS (PuTTY):                                           │
│ ┌──────────────────────────────────────┐                   │
│ │ 1. Download PuTTY from putty.org     │                   │
│ │ 2. Open PuTTY                        │                   │
│ │ 3. Host: ubuntu@YOUR-EC2-IP          │                   │
│ │ 4. Port: 22                          │                   │
│ │ 5. SSH → Auth → Browse → .ppk file  │                   │
│ │ 6. Click: Open                       │                   │
│ │ 7. Click: Yes (trust host)           │                   │
│ └──────────────────────────────────────┘                   │
│                                                             │
│ WINDOWS (PowerShell):                                      │
│ ┌──────────────────────────────────────┐                   │
│ │ ssh -i stocker-key.pem \             │                   │
│ │     ubuntu@YOUR-EC2-IP               │                   │
│ └──────────────────────────────────────┘                   │
│                                                             │
│ MAC / LINUX (Terminal):                                    │
│ ┌──────────────────────────────────────┐                   │
│ │ chmod 400 stocker-key.pem            │                   │
│ │ ssh -i stocker-key.pem \             │                   │
│ │     ubuntu@YOUR-EC2-IP               │                   │
│ └──────────────────────────────────────┘                   │
│                                                             │
│ SUCCESS WHEN YOU SEE:                                      │
│ ubuntu@ip-xxx-xxx-xxx-xxx:~$                               │
│                                                             │
└────────────────────────────────────────────────────────────┘
    ↓
┌────────────────────────────────────────────────────────────┐
│ STEP 7: UPLOAD APPLICATION FILES (5 minutes)               │
├────────────────────────────────────────────────────────────┤
│                                                             │
│ FROM YOUR LOCAL COMPUTER:                                  │
│                                                             │
│ Windows PowerShell:                                        │
│ ┌──────────────────────────────────────────────────┐       │
│ │ cd C:\Users\prave\Desktop\stocker\stocker        │       │
│ │ scp -i C:\path\to\stocker-key.pem -r * \        │       │
│ │     ubuntu@YOUR-EC2-IP:/home/ubuntu/stocker/    │       │
│ └──────────────────────────────────────────────────┘       │
│                                                             │
│ Mac / Linux:                                               │
│ ┌──────────────────────────────────────────────────┐       │
│ │ cd ~/Desktop/stocker/stocker                     │       │
│ │ scp -i stocker-key.pem -r * \                   │       │
│ │     ubuntu@YOUR-EC2-IP:/home/ubuntu/stocker/    │       │
│ └──────────────────────────────────────────────────┘       │
│                                                             │
│ WAIT: 2-3 minutes for upload to complete                   │
│                                                             │
└────────────────────────────────────────────────────────────┘
    ↓
┌────────────────────────────────────────────────────────────┐
│ STEP 8: RUN SETUP SCRIPT (10 minutes)                      │
├────────────────────────────────────────────────────────────┤
│                                                             │
│ ON EC2 (in SSH session):                                   │
│                                                             │
│ ┌──────────────────────────────────────────────────┐       │
│ │ cd /home/ubuntu/stocker                          │       │
│ │ chmod +x ec2_setup.sh deploy.sh                  │       │
│ │ ./ec2_setup.sh                                   │       │
│ └──────────────────────────────────────────────────┘       │
│                                                             │
│ Script will:                                               │
│ ✓ Update system packages                                   │
│ ✓ Install Python, Nginx, Git                               │
│ ✓ Create virtual environment                               │
│ ✓ Install dependencies                                     │
│ ✓ Configure services                                       │
│                                                             │
│ WAIT: 5-10 minutes to complete                             │
│                                                             │
└────────────────────────────────────────────────────────────┘
    ↓
┌────────────────────────────────────────────────────────────┐
│ STEP 9: CONFIGURE ENVIRONMENT (5 minutes)                  │
├────────────────────────────────────────────────────────────┤
│                                                             │
│ ┌──────────────────────────────────────────────────┐       │
│ │ cp .env.example .env                             │       │
│ │ nano .env                                        │       │
│ └──────────────────────────────────────────────────┘       │
│                                                             │
│ UPDATE IN FILE:                                            │
│ • SECRET_KEY=your_random_string_here                       │
│ • USER_ACCOUNT_TOPIC_ARN=arn:aws:sns:...                   │
│ • TRANSACTION_TOPIC_ARN=arn:aws:sns:...                    │
│                                                             │
│ SAVE:                                                      │
│ • Ctrl + X                                                 │
│ • Y (yes)                                                  │
│ • Enter                                                    │
│                                                             │
└────────────────────────────────────────────────────────────┘
    ↓
┌────────────────────────────────────────────────────────────┐
│ STEP 10: SETUP DATABASE (3 minutes)                        │
├────────────────────────────────────────────────────────────┤
│                                                             │
│ ┌──────────────────────────────────────────────────┐       │
│ │ source venv/bin/activate                         │       │
│ │ python setup_dynamodb.py                         │       │
│ └──────────────────────────────────────────────────┘       │
│                                                             │
│ Creates:                                                   │
│ ✓ stocker_users table                                      │
│ ✓ stocker_stocks table                                     │
│ ✓ stocker_transactions table                               │
│ ✓ stocker_portfolio table                                  │
│ ✓ 48 Nifty 50 stocks                                       │
│ ✓ 3 sample users                                           │
│                                                             │
└────────────────────────────────────────────────────────────┘
    ↓
┌────────────────────────────────────────────────────────────┐
│ STEP 11: START APPLICATION (2 minutes)                     │
├────────────────────────────────────────────────────────────┤
│                                                             │
│ ┌──────────────────────────────────────────────────┐       │
│ │ sudo systemctl start stocker                     │       │
│ │ sudo systemctl status stocker                    │       │
│ │ sudo systemctl enable stocker                    │       │
│ │ sudo systemctl restart nginx                     │       │
│ └──────────────────────────────────────────────────┘       │
│                                                             │
│ Should see:                                                │
│ Active: active (running) [in green]                        │
│                                                             │
└────────────────────────────────────────────────────────────┘
    ↓
┌────────────────────────────────────────────────────────────┐
│ STEP 12: ACCESS & TEST (5 minutes)                         │
├────────────────────────────────────────────────────────────┤
│                                                             │
│ 1. OPEN BROWSER                                            │
│    → http://YOUR-EC2-PUBLIC-IP                             │
│                                                             │
│ 2. LOGIN AS ADMIN                                          │
│    Email: admin@example.com                                │
│    Password: admin123                                      │
│    Role: Admin                                             │
│                                                             │
│ 3. TEST FEATURES                                           │
│    ✓ View traders                                          │
│    ✓ View transactions                                     │
│    ✓ View portfolios                                       │
│                                                             │
│ 4. LOGIN AS TRADER                                         │
│    Email: trader1@example.com                              │
│    Password: trader123                                     │
│    Role: Trader                                            │
│                                                             │
│ 5. TEST TRADING                                            │
│    ✓ Browse stocks                                         │
│    ✓ Buy stock                                             │
│    ✓ View portfolio                                        │
│    ✓ Sell stock                                            │
│    ✓ Check email notifications                             │
│                                                             │
└────────────────────────────────────────────────────────────┘
    ↓
┌────────────────────────────────────────────────────────────┐
│                  🎉 SUCCESS! 🎉                            │
├────────────────────────────────────────────────────────────┤
│                                                             │
│ Your Stocker application is now LIVE on AWS!               │
│                                                             │
│ ✅ EC2 instance running                                    │
│ ✅ DynamoDB tables created                                 │
│ ✅ SNS notifications working                               │
│ ✅ Application accessible via browser                       │
│                                                             │
│ Share your app: http://YOUR-EC2-IP                         │
│                                                             │
└────────────────────────────────────────────────────────────┘
```

---

## 🔄 Deployment Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                      INTERNET                                │
└────────────────────────┬────────────────────────────────────┘
                         │ HTTP Port 80
                         ↓
┌────────────────────────────────────────────────────────────┐
│                    AWS CLOUD                                │
│  ┌──────────────────────────────────────────────────────┐  │
│  │         EC2 Instance (Ubuntu)                        │  │
│  │  ┌────────────────────────────────────────────────┐  │  │
│  │  │         Nginx (Web Server)                     │  │  │
│  │  │         Port 80 → Port 5000                    │  │  │
│  │  └──────────────┬─────────────────────────────────┘  │  │
│  │                 │                                     │  │
│  │                 ↓                                     │  │
│  │  ┌────────────────────────────────────────────────┐  │  │
│  │  │      Gunicorn (App Server)                     │  │  │
│  │  │      Port 5000                                 │  │  │
│  │  └──────────────┬─────────────────────────────────┘  │  │
│  │                 │                                     │  │
│  │                 ↓                                     │  │
│  │  ┌────────────────────────────────────────────────┐  │  │
│  │  │      Flask Application (app.py)                │  │  │
│  │  │      - Routes & Business Logic                 │  │  │
│  │  │      - Session Management                      │  │  │
│  │  └──────────┬──────────────┬──────────────────────┘  │  │
│  │             │              │                         │  │
│  │    ┌────────┴────┐    ┌────┴──────┐                 │  │
│  │    │  IAM Role   │    │  .env     │                 │  │
│  │    │  Provides   │    │  Config   │                 │  │
│  │    │ Permissions │    │           │                 │  │
│  │    └────────┬────┘    └───────────┘                 │  │
│  └─────────────┼──────────────────────────────────────┘  │
│                │                                          │
│       ┌────────┴─────────┬─────────────────┐             │
│       │                  │                 │             │
│       ↓                  ↓                 ↓             │
│  ┌─────────┐      ┌──────────┐      ┌──────────┐        │
│  │   SNS   │      │ DynamoDB │      │CloudWatch│        │
│  │ Topics  │      │  Tables  │      │   Logs   │        │
│  │  (2)    │      │   (4)    │      │          │        │
│  └────┬────┘      └──────────┘      └──────────┘        │
│       │                                                   │
└───────┼───────────────────────────────────────────────────┘
        │
        ↓
   ┌─────────┐
   │  Email  │
   │  Alert  │
   └─────────┘
```

---

## 📱 AWS Service Interaction Flow

```
USER ACTION (Buy/Sell Stock)
          ↓
[Browser] → [Nginx] → [Gunicorn] → [Flask App]
                                          │
                    ┌─────────────────────┼─────────────────────┐
                    ↓                     ↓                     ↓
            [Write to DynamoDB]   [Publish to SNS]     [Update Portfolio]
                    │                     │                     │
                    ↓                     ↓                     ↓
            [Transaction saved]    [Email sent]         [Portfolio updated]
```

---

## 💡 Troubleshooting Decision Tree

```
Problem: Website not loading?
    │
    ├─→ Can you SSH? 
    │   ├─ NO → Check security group (port 22)
    │   │       Check key file path
    │   │       Check instance running
    │   │
    │   └─ YES → Is stocker service running?
    │           ├─ NO → sudo systemctl start stocker
    │           │       Check logs: journalctl -u stocker
    │           │
    │           └─ YES → Is Nginx running?
    │                   ├─ NO → sudo systemctl start nginx
    │                   │
    │                   └─ YES → Check security group (port 80)
    │                           Check using http:// not https://
    │
    └─→ Getting error page?
        └─→ Check logs:
            • sudo journalctl -u stocker -n 50
            • tail -f /var/log/stocker/error.log
            • tail -f /var/log/nginx/stocker_error.log
```

---

**Ready to start? Open: `AWS_BEGINNERS_GUIDE.md` for detailed step-by-step instructions!**
