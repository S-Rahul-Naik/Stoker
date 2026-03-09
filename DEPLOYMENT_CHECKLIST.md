# AWS Deployment Checklist - Print This Page!
## Stocker Application Setup Checklist

**Estimated Total Time: 2 hours**

---

## ☐ BEFORE YOU START

```
☐ Have credit/debit card ready (for AWS verification)
☐ Have email access (for confirmations)
☐ Have phone access (for SMS verification)
☐ Stable internet connection
☐ 2 hours of uninterrupted time
☐ Notepad/paper to write down information
```

---

## ☐ STEP 1: AWS ACCOUNT (30 min)

```
☐ Go to: aws.amazon.com
☐ Click "Create an AWS Account"
☐ Enter email: _____________________
☐ Create password: _____________________
☐ Account name: _____________________
☐ Verify email
☐ Enter contact information
☐ Add payment method
☐ Verify phone number
☐ Choose Basic Support (Free)
☐ Log into AWS Console
☐ Set region: US East (N. Virginia)
```

**✓ Account Created!**

---

## ☐ STEP 2: SNS TOPICS (10 min)

```
☐ Navigate: Services → SNS

TOPIC 1:
☐ Click: Create topic
☐ Type: Standard
☐ Name: StockerUserAccountTopic
☐ Display name: Stocker User Alerts
☐ Create topic
☐ Copy ARN: _________________________________
☐ Create subscription
☐ Protocol: Email
☐ Endpoint: _____________________
☐ Confirm email subscription

TOPIC 2:
☐ Click: Create topic
☐ Type: Standard
☐ Name: StockerTransactionTopic
☐ Display name: Stocker Transactions
☐ Create topic
☐ Copy ARN: _________________________________
☐ Create subscription
☐ Protocol: Email
☐ Endpoint: _____________________
☐ Confirm email subscription

☐ Both subscriptions status: Confirmed
```

**✓ SNS Topics Created!**

---

## ☐ STEP 3: IAM ROLE (15 min)

```
☐ Navigate: Services → IAM

CREATE POLICY:
☐ Click: Policies → Create policy
☐ Click: JSON tab
☐ Delete all text
☐ Paste: iam_policy.json contents
☐ Click: Next: Tags
☐ Click: Next: Review
☐ Name: StockerAppPolicy
☐ Description: Permissions for Stocker app
☐ Click: Create policy

CREATE ROLE:
☐ Click: Roles → Create role
☐ Trusted entity: AWS Service
☐ Use case: EC2 ⚠️
☐ Click: Next
☐ Search: StockerAppPolicy
☐ Check: ✓ StockerAppPolicy
☐ Click: Next
☐ Name: StockerEC2Role
☐ Click: Create role
```

**✓ IAM Role Created!**

---

## ☐ STEP 4: EC2 INSTANCE (20 min)

```
☐ Navigate: Services → EC2
☐ Click: Launch instance

NAME:
☐ Name: Stocker-App-Server

OS:
☐ Select: Ubuntu Server 22.04 LTS
☐ Architecture: 64-bit (x86)
☐ Verify: Free tier eligible ✓

INSTANCE TYPE:
☐ Select: t2.micro
☐ Verify: Free tier eligible ✓

KEY PAIR:
☐ Click: Create new key pair
☐ Name: stocker-key
☐ Type: RSA
☐ Format: .ppk (Win) / .pem (Mac/Linux)
☐ Download key
☐ Save location: _____________________
☐ ⚠️ KEEP THIS FILE SAFE!

NETWORK:
☐ Click: Edit
☐ Auto-assign IP: Enable
☐ Create security group
☐ Name: stocker-security-group

SECURITY RULES:
☐ Rule 1: SSH, Port 22, My IP
☐ Rule 2: HTTP, Port 80, 0.0.0.0/0
☐ Rule 3: HTTPS, Port 443, 0.0.0.0/0

STORAGE:
☐ Size: 20 GiB

ADVANCED:
☐ IAM role: StockerEC2Role ⚠️

LAUNCH:
☐ Click: Launch instance
☐ Wait: Instance Running (2-3 min)
☐ Copy Public IP: _____________________
```

**✓ EC2 Instance Launched!**

---

## ☐ STEP 5: CONNECT TO EC2 (5 min)

```
WINDOWS (PuTTY):
☐ Download/Install PuTTY
☐ Open PuTTY
☐ Host: ubuntu@YOUR-EC2-IP
☐ SSH → Auth → Browse → select .ppk
☐ Click: Open
☐ Click: Yes (trust host)

OR POWERSHELL/MAC/LINUX:
☐ Open Terminal/PowerShell
☐ Run: ssh -i stocker-key.pem ubuntu@YOUR-EC2-IP
☐ Type: yes

☐ Verify prompt: ubuntu@ip-xxx:~$
```

**✓ Connected to EC2!**

---

## ☐ STEP 6: UPLOAD FILES (5 min)

```
FROM YOUR LOCAL MACHINE:
☐ Open PowerShell/Terminal
☐ Navigate to project folder
☐ Run: scp -i stocker-key.pem -r * ubuntu@EC2-IP:/home/ubuntu/stocker/
☐ Wait: Upload complete (2-3 min)
```

**✓ Files Uploaded!**

---

## ☐ STEP 7: SETUP SERVER (10 min)

```
ON EC2 (SSH session):
☐ cd /home/ubuntu/stocker
☐ ls -la (verify files)
☐ chmod +x ec2_setup.sh deploy.sh
☐ ./ec2_setup.sh
☐ Wait: Script completes (5-10 min)
```

**✓ Server Setup Complete!**

---

## ☐ STEP 8: CONFIGURE APP (5 min)

```
☐ cp .env.example .env
☐ nano .env

UPDATE IN FILE:
☐ SECRET_KEY=____________________
☐ USER_ACCOUNT_TOPIC_ARN=____________________
☐ TRANSACTION_TOPIC_ARN=____________________

SAVE:
☐ Ctrl + X
☐ Y
☐ Enter
```

**✓ Configuration Done!**

---

## ☐ STEP 9: SETUP DATABASE (3 min)

```
☐ source venv/bin/activate
☐ python setup_dynamodb.py
☐ Wait: Tables created (2-3 min)
☐ Verify: 4 tables created
☐ Verify: Sample data added
```

**✓ Database Ready!**

---

## ☐ STEP 10: START APP (2 min)

```
☐ sudo systemctl start stocker
☐ sudo systemctl status stocker
☐ Verify: Active (running) ✓
☐ sudo systemctl enable stocker
☐ sudo systemctl restart nginx
```

**✓ Application Started!**

---

## ☐ STEP 11: TEST (5 min)

```
☐ Open browser
☐ Go to: http://YOUR-EC2-IP

ADMIN LOGIN:
☐ Email: admin@example.com
☐ Password: admin123
☐ Role: Admin
☐ Test: View traders
☐ Test: View transactions
☐ Test: View portfolios

TRADER LOGIN:
☐ Email: trader1@example.com
☐ Password: trader123
☐ Role: Trader
☐ Test: Browse stocks
☐ Test: Buy stock
☐ Test: View portfolio
☐ Test: Check email notification
```

**✓ Everything Working!**

---

## 🎉 DEPLOYMENT COMPLETE!

```
Your app is live at: http://__________________

Save this information:

┌───────────────────────────────────────────┐
│ EC2 Public IP: ______________________     │
│ Instance ID: ________________________     │
│ Key file location: __________________     │
│ SNS Topic 1 ARN: ____________________     │
│ SNS Topic 2 ARN: ____________________     │
│                                           │
│ Admin: admin@example.com / admin123       │
│ Trader: trader1@example.com / trader123   │
└───────────────────────────────────────────┘

⚠️ IMPORTANT NEXT STEPS:
☐ Change default passwords
☐ Update SECRET_KEY in .env
☐ Setup billing alerts
☐ Bookmark EC2 Console
```

---

## 📞 NEED HELP?

**Can't connect to EC2:**
- Check security group allows port 22
- Verify using correct key file
- Check instance is Running

**Website not loading:**
- Use http:// not https://
- Check security group allows port 80
- Run: sudo systemctl status stocker

**Read full guides:**
- AWS_BEGINNERS_GUIDE.md
- AWS_VISUAL_GUIDE.md
- AWS_QUICK_REFERENCE.md

---

## 💰 COST MANAGEMENT

```
☐ Monitor: Billing Dashboard
☐ Check: Free Tier Usage
☐ Setup: Billing Alert ($0 threshold)

To stop instance (save money):
☐ EC2 Console
☐ Select instance
☐ Instance state → Stop

To delete everything:
☐ Terminate EC2 instance
☐ Delete DynamoDB tables
☐ Delete SNS topics
☐ Delete IAM role
```

---

**Print this page and check off items as you complete them!**
**Good luck! You got this! 🚀**
