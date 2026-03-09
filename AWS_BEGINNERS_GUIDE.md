# AWS Console Beginner's Guide - Step by Step
## Complete Guide for Deploying Stocker Application

---

## 📚 Table of Contents
1. [Creating AWS Account](#step-1-creating-aws-account)
2. [Understanding AWS Console](#step-2-understanding-aws-console)
3. [Creating SNS Topics for Notifications](#step-3-creating-sns-topics)
4. [Creating IAM Role for EC2](#step-4-creating-iam-role)
5. [Launching EC2 Instance](#step-5-launching-ec2-instance)
6. [Connecting to EC2](#step-6-connecting-to-ec2)
7. [Deploying the Application](#step-7-deploying-application)

---

## STEP 1: Creating AWS Account

### 1.1 Sign Up for AWS

1. **Go to AWS Website**
   - Open browser and visit: https://aws.amazon.com
   - Click the **"Create an AWS Account"** button (orange button at top-right)

2. **Enter Email and Account Name**
   - Enter your email address
   - Create an AWS account name (e.g., "MyStockerApp")
   - Click **"Verify email address"**
   - Check your email for verification code
   - Enter the 6-digit code

3. **Create Password**
   - Enter a strong password
   - Confirm password
   - Click **"Continue"**

4. **Contact Information**
   - Select account type: **"Personal"** (for learning/testing)
   - Enter your full name
   - Enter phone number
   - Enter address details
   - Click **"Continue"**

5. **Payment Information**
   - Enter credit/debit card details
   - ⚠️ AWS needs card for verification but won't charge for Free Tier usage
   - You might see a ₹2 ($0.01) verification charge that will be refunded
   - Click **"Verify and Continue"**

6. **Identity Verification**
   - Choose verification method (SMS or Voice call)
   - Enter verification code
   - Click **"Continue"**

7. **Choose Support Plan**
   - Select **"Basic Support - Free"**
   - Click **"Complete sign up"**

8. **Congratulations!**
   - Your AWS account is created
   - Click **"Go to the AWS Management Console"**

---

## STEP 2: Understanding AWS Console

### 2.1 Logging In

1. **Go to AWS Console**
   - Visit: https://console.aws.amazon.com
   - Click **"Sign in to the Console"**
   - Choose **"Root user"**
   - Enter your email address
   - Enter password
   - Click **"Sign in"**

### 2.2 Console Layout

When you log in, you'll see:

```
┌─────────────────────────────────────────────────────┐
│ [AWS Logo]  Services ▼  [Search]  🔔  User ▼       │ ← Top Navigation Bar
├─────────────────────────────────────────────────────┤
│                                                      │
│  AWS Management Console                              │
│                                                      │
│  [Search for services, features...]                  │ ← Search Box
│                                                      │
│  Recently visited services:                          │
│  [EC2] [IAM] [SNS] [DynamoDB]                       │
│                                                      │
│  All Services:                                       │
│  ├─ Compute                                         │
│  │  ├─ EC2                                          │
│  │  └─ Lambda                                       │
│  ├─ Storage                                         │
│  ├─ Database                                        │
│  └─ ...                                             │
└─────────────────────────────────────────────────────┘
```

### 2.3 Important: Select Region

**VERY IMPORTANT - Do this first!**

1. Look at top-right corner of console
2. You'll see something like: **"N. Virginia"** or **"Mumbai"**
3. Click on the region name
4. Select: **"US East (N. Virginia) us-east-1"**
5. ⚠️ **ALWAYS use the SAME region for ALL resources**

**Why?** All AWS resources (SNS, DynamoDB, EC2) must be in the same region to work together.

---

## STEP 3: Creating SNS Topics

SNS = Simple Notification Service (sends email notifications)

### 3.1 Navigate to SNS

1. **Method 1: Using Search**
   - Click on the search bar at top (says "Search for services...")
   - Type: `SNS`
   - Click on **"SNS"** (Simple Notification Service)

2. **Method 2: Using Services Menu**
   - Click **"Services"** at top-left
   - Under "Application Integration", find **"Simple Notification Service"**
   - Click it

### 3.2 Create First Topic (User Account Topic)

1. **Start Creating Topic**
   - You'll see the SNS Dashboard
   - On the left sidebar, click **"Topics"**
   - Click the orange **"Create topic"** button

2. **Configure Topic - Step by Step**

   **Type:**
   - Select: **"Standard"** (should be selected by default)
   
   **Details:**
   - **Name:** Enter exactly: `StockerUserAccountTopic`
   - **Display name:** Enter: `Stocker User Alerts`
   - Leave everything else as default
   
   **Scroll down to bottom**
   - Click orange **"Create topic"** button

3. **Copy the Topic ARN** (VERY IMPORTANT!)
   
   After creation, you'll see a green success message and a page with:
   ```
   ARN: arn:aws:sns:us-east-1:123456789012:StockerUserAccountTopic
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        Copy this entire ARN - you'll need it later!
   ```
   
   - **Copy the entire ARN** and save it in a notepad
   - Should start with: `arn:aws:sns:us-east-1:`

### 3.3 Create Second Topic (Transaction Topic)

**Repeat the same process:**

1. Click **"Topics"** in left sidebar (to go back)
2. Click **"Create topic"** button
3. Select **"Standard"** type
4. **Name:** `StockerTransactionTopic`
5. **Display name:** `Stocker Transactions`
6. Click **"Create topic"**
7. **Copy this ARN too** and save it in notepad

**Your notepad should now have:**
```
User Topic ARN: arn:aws:sns:us-east-1:123456789012:StockerUserAccountTopic
Transaction Topic ARN: arn:aws:sns:us-east-1:123456789012:StockerTransactionTopic
```

### 3.4 Subscribe to Topics (Get Email Notifications)

Now we'll setup email notifications:

**For First Topic (User Account):**

1. Click on **"StockerUserAccountTopic"** (click the name/link)
2. Scroll down to **"Subscriptions"** section
3. Click orange **"Create subscription"** button
4. Fill in:
   - **Protocol:** Select **"Email"** from dropdown
   - **Endpoint:** Enter your email address (e.g., `yourname@gmail.com`)
5. Click orange **"Create subscription"**

**Important: Confirm Subscription**
- Check your email inbox
- You'll get email with subject: "AWS Notification - Subscription Confirmation"
- Open the email
- Click the **"Confirm subscription"** link
- You'll see a webpage saying "Subscription confirmed!"

**For Second Topic (Transaction):**

1. Go back to SNS > Topics
2. Click on **"StockerTransactionTopic"**
3. Click **"Create subscription"**
4. **Protocol:** **"Email"**
5. **Endpoint:** Your email address
6. Click **"Create subscription"**
7. **Confirm in email** (check inbox again)

**✅ Verification:** Both subscriptions should show Status: **"Confirmed"**

---

## STEP 4: Creating IAM Role

IAM = Identity and Access Management (permissions for AWS resources)

### 4.1 Navigate to IAM

1. Click **"Services"** at top
2. Under "Security, Identity, & Compliance", click **"IAM"**
3. Or search for `IAM` in search bar

### 4.2 Create Custom Policy

First, we'll create a policy (set of permissions):

1. **Go to Policies**
   - On left sidebar, click **"Policies"**
   - Click blue **"Create policy"** button

2. **Create Policy - JSON Method**
   
   You'll see two tabs: "Visual editor" and "JSON"
   - Click the **"JSON"** tab
   
   **Delete everything** in the text box
   
   **Copy this entire policy:**
   ```json
   {
     "Version": "2012-10-17",
     "Statement": [
       {
         "Sid": "DynamoDBAccess",
         "Effect": "Allow",
         "Action": [
           "dynamodb:PutItem",
           "dynamodb:GetItem",
           "dynamodb:UpdateItem",
           "dynamodb:DeleteItem",
           "dynamodb:Query",
           "dynamodb:Scan",
           "dynamodb:BatchGetItem",
           "dynamodb:BatchWriteItem",
           "dynamodb:DescribeTable",
           "dynamodb:CreateTable",
           "dynamodb:ListTables"
         ],
         "Resource": [
           "arn:aws:dynamodb:us-east-1:*:table/stocker_users",
           "arn:aws:dynamodb:us-east-1:*:table/stocker_stocks",
           "arn:aws:dynamodb:us-east-1:*:table/stocker_transactions",
           "arn:aws:dynamodb:us-east-1:*:table/stocker_portfolio"
         ]
       },
       {
         "Sid": "SNSPublish",
         "Effect": "Allow",
         "Action": [
           "sns:Publish",
           "sns:GetTopicAttributes",
           "sns:ListTopics"
         ],
         "Resource": [
           "arn:aws:sns:us-east-1:*:StockerUserAccountTopic",
           "arn:aws:sns:us-east-1:*:StockerTransactionTopic"
         ]
       },
       {
         "Sid": "CloudWatchLogs",
         "Effect": "Allow",
         "Action": [
           "logs:CreateLogGroup",
           "logs:CreateLogStream",
           "logs:PutLogEvents",
           "logs:DescribeLogStreams"
         ],
         "Resource": "arn:aws:logs:us-east-1:*:log-group:/aws/stocker/*"
       }
     ]
   }
   ```
   
   **Paste it** in the JSON text box (replacing everything)

3. **Next: Tags**
   - Click blue **"Next: Tags"** button at bottom
   - Skip tags (not needed)
   - Click **"Next: Review"**

4. **Review Policy**
   - **Name:** Enter `StockerAppPolicy`
   - **Description:** Enter `Permissions for Stocker Stock Trading Application`
   - Click **"Create policy"**

**✅ Success!** You'll see green banner: "StockerAppPolicy has been created"

### 4.3 Create IAM Role

Now we'll create a role and attach the policy:

1. **Go to Roles**
   - On left sidebar, click **"Roles"**
   - Click blue **"Create role"** button

2. **Select Trusted Entity**
   - Under "Trusted entity type", select **"AWS service"**
   - Under "Use case", select **"EC2"** (this is VERY important!)
   - The box should say: "Allows EC2 instances to call AWS services on your behalf"
   - Click **"Next"** button

3. **Add Permissions**
   - You'll see a search box that says "Search by policy name or keyword"
   - Type: `StockerAppPolicy`
   - Check the checkbox next to **"StockerAppPolicy"** (the one you just created)
   - Click **"Next"** button

4. **Name and Review**
   - **Role name:** Enter `StockerEC2Role`
   - **Description:** Enter `IAM role for Stocker EC2 instance`
   - Scroll down
   - Click **"Create role"** button

**✅ Success!** Role created. You'll see: "The role StockerEC2Role has been created"

---

## STEP 5: Launching EC2 Instance

EC2 = Elastic Compute Cloud (virtual server in the cloud)

### 5.1 Navigate to EC2

1. Click **"Services"** at top
2. Under "Compute", click **"EC2"**
3. Or search for `EC2` in search bar

### 5.2 Launch Instance - Step by Step

1. **Start Launch**
   - You'll see the EC2 Dashboard
   - Click the orange **"Launch instance"** button
   - Click **"Launch instance"** from dropdown (not "Launch from template")

2. **Name Your Instance**
   ```
   Name and tags:
   [Stocker-App-Server]  ← Enter this name
   ```

3. **Choose AMI (Operating System)**
   
   Under "Application and OS Images (Amazon Machine Image)":
   - Find **"Ubuntu"** 
   - Select: **"Ubuntu Server 22.04 LTS"** or **"Ubuntu Server 20.04 LTS"**
   - Architecture: **64-bit (x86)**
   - Make sure it says **"Free tier eligible"**

4. **Choose Instance Type**
   
   Under "Instance type":
   - Select: **"t2.micro"** (should be selected by default)
   - It shows: 1 vCPU, 1 GiB Memory
   - Says **"Free tier eligible"** (green label)

5. **Key Pair (Login Credentials)**
   
   ⚠️ **VERY IMPORTANT** - This is how you'll connect to the server!
   
   Under "Key pair (login)":
   - Click **"Create new key pair"** link
   
   **Create key pair window appears:**
   - **Key pair name:** Enter `stocker-key`
   - **Key pair type:** Select **"RSA"**
   - **Private key file format:** 
     - **Windows users:** Select **".ppk"** (for PuTTY)
     - **Mac/Linux users:** Select **".pem"**
   - Click **"Create key pair"**
   
   **A file will download** (stocker-key.ppk or stocker-key.pem)
   - **SAVE THIS FILE SAFELY** - You can't download it again!
   - **Move it to a safe folder** (e.g., Documents/AWS-Keys/)

6. **Network Settings**
   
   Click **"Edit"** button in Network settings section:
   
   - **VPC:** Leave as default (required)
   - **Subnet:** Leave as "No preference" (default)
   - **Auto-assign public IP:** Select **"Enable"**
   
   **Firewall (security groups):**
   - Select **"Create security group"**
   - **Security group name:** `stocker-security-group`
   - **Description:** `Security group for Stocker application`
   
   **Configure rules:**
   
   **Rule 1 - SSH (already there):**
   - Type: SSH
   - Protocol: TCP
   - Port: 22
   - Source type: **"My IP"** ← Click dropdown and select this
   - Your IP will auto-fill
   
   **Add Rule 2 - HTTP:**
   - Click **"Add security group rule"**
   - Type: **"HTTP"**
   - Protocol: TCP
   - Port: 80
   - Source type: **"Anywhere"** (0.0.0.0/0)
   
   **Add Rule 3 - HTTPS (optional):**
   - Click **"Add security group rule"**
   - Type: **"HTTPS"**
   - Protocol: TCP
   - Port: 443
   - Source type: **"Anywhere"** (0.0.0.0/0)

7. **Configure Storage**
   
   Under "Configure storage":
   - **Size:** Change from 8 GiB to **20 GiB**
   - **Volume type:** gp3 (default is fine)
   - Leave other settings as default

8. **Advanced Details**
   
   Click on **"Advanced details"** to expand:
   - Scroll down to **"IAM instance profile"**
   - Click the dropdown
   - Select **"StockerEC2Role"** (the role you created earlier)
   - Leave everything else as default

9. **Summary and Launch**
   
   On the right side, you'll see a summary:
   ```
   Summary:
   ✓ 1 instance
   ✓ Ubuntu 22.04 LTS
   ✓ t2.micro
   ✓ 20 GiB storage
   ```
   
   - Review everything
   - Click orange **"Launch instance"** button at bottom-right

**✅ Success!**
- You'll see: "Successfully initiated launch of instance"
- Click **"View all instances"** link

### 5.3 Wait for Instance to Start

You'll see your instance in a table:

```
┌──────────────┬─────────────┬───────────────┬──────────────┐
│ Name         │ Instance ID │ Instance State│ Status Check │
├──────────────┼─────────────┼───────────────┼──────────────┤
│ Stocker-App- │ i-0abc123...│ 🟡 Pending    │ Initializing │
│ Server       │             │               │              │
└──────────────┴─────────────┴───────────────┴──────────────┘
```

**Wait 2-3 minutes** until:
- Instance State: 🟢 **Running**
- Status Check: **2/2 checks passed**

### 5.4 Get Instance Information

Once running, click on the instance (click the checkbox or name):

**Note down these details:**

1. **Public IPv4 address:** (e.g., 3.15.123.45)
   - This is how you'll access your app
   
2. **Instance ID:** (e.g., i-0abc123def456)

Save these in your notepad!

---

## STEP 6: Connecting to EC2

Now we'll connect to your server using SSH.

### 6.1 For Windows Users (Using PuTTY)

**A. Install PuTTY (if you don't have it)**

1. Go to: https://www.putty.org/
2. Download **"PuTTY installer"**
3. Run installer, click Next → Next → Install

**B. Convert Key (if needed)**

If you downloaded .ppk file, skip to step C.
If you have .pem file:
1. Open **"PuTTYgen"** (installed with PuTTY)
2. Click **"Load"**
3. Select your .pem file
4. Click **"Save private key"**
5. Save as `stocker-key.ppk`

**C. Connect Using PuTTY**

1. Open **PuTTY**

2. **Host Name:**
   - Enter: `ubuntu@YOUR-EC2-PUBLIC-IP`
   - Example: `ubuntu@3.15.123.45`

3. **Port:** 22 (should be default)

4. **Load SSH Key:**
   - Left sidebar → expand **"SSH"**
   - Click on **"Auth"**
   - Click **"Browse"** button next to "Private key file"
   - Select your `.ppk` file
   - Click **"Open"**

5. **Connect:**
   - Click **"Open"** button at bottom
   - First time: Alert "Server's host key is not cached"
   - Click **"Yes"**

**✅ You're connected!** You'll see:
```
Welcome to Ubuntu 22.04 LTS...
ubuntu@ip-xxx:~$  ← This is the command prompt
```

### 6.2 For Windows Users (PowerShell - Alternative)

If you have .pem file and Windows 10/11:

1. Open **PowerShell** (not as administrator)

2. Navigate to where you saved the .pem file:
   ```powershell
   cd C:\Users\YourName\Documents\AWS-Keys
   ```

3. Set file permissions (one time only):
   ```powershell
   icacls.exe stocker-key.pem /reset
   icacls.exe stocker-key.pem /grant:r "$($env:username):(r)"
   icacls.exe stocker-key.pem /inheritance:r
   ```

4. Connect:
   ```powershell
   ssh -i stocker-key.pem ubuntu@YOUR-EC2-PUBLIC-IP
   ```
   Replace `YOUR-EC2-PUBLIC-IP` with your actual IP

5. Type `yes` when asked "Are you sure you want to continue?"

### 6.3 For Mac/Linux Users

1. Open **Terminal**

2. Navigate to where you saved the .pem file:
   ```bash
   cd ~/Downloads  # or wherever you saved it
   ```

3. Set file permissions (one time only):
   ```bash
   chmod 400 stocker-key.pem
   ```

4. Connect:
   ```bash
   ssh -i stocker-key.pem ubuntu@YOUR-EC2-PUBLIC-IP
   ```
   Replace `YOUR-EC2-PUBLIC-IP` with your actual IP

5. Type `yes` when asked "Are you sure you want to continue?"

**✅ You're connected when you see:**
```
ubuntu@ip-xxx:~$
```

---

## STEP 7: Deploying Application

Now you're inside your EC2 server. Let's deploy Stocker!

### 7.1 Upload Application Files

**From your local computer (Windows PowerShell):**

1. Open PowerShell in your project directory:
   ```powershell
   cd C:\Users\prave\Desktop\stocker\stocker
   ```

2. Upload files to EC2:
   ```powershell
   scp -i C:\path\to\stocker-key.pem -r * ubuntu@YOUR-EC2-IP:/home/ubuntu/stocker/
   ```
   
   Replace:
   - `C:\path\to\stocker-key.pem` with actual path to your key
   - `YOUR-EC2-IP` with your EC2 public IP
   
   Example:
   ```powershell
   scp -i C:\Users\prave\Documents\AWS-Keys\stocker-key.pem -r * ubuntu@3.15.123.45:/home/ubuntu/stocker/
   ```

**NOTE:** This might take 2-3 minutes to upload all files.

**Alternative: Use WinSCP (Windows)**
1. Download WinSCP: https://winscp.net/
2. File protocol: SFTP
3. Host: Your EC2 IP
4. Username: ubuntu
5. Advanced → SSH → Authentication → Private key: select .ppk file
6. Login and drag-drop your project folder

### 7.2 Run Setup Script

**Back in PuTTY/SSH connection (on EC2):**

1. Navigate to project:
   ```bash
   cd /home/ubuntu/stocker
   ```

2. List files to verify upload:
   ```bash
   ls -la
   ```
   You should see all your files listed.

3. Make scripts executable:
   ```bash
   chmod +x ec2_setup.sh deploy.sh
   ```

4. Run initial setup:
   ```bash
   ./ec2_setup.sh
   ```
   
   This will take 5-10 minutes. You'll see it:
   - Updating system packages
   - Installing Python, Nginx, Git
   - Creating directories
   - Setting up environment

**Wait for it to complete!**

### 7.3 Configure Environment

1. Create environment file:
   ```bash
   cp .env.example .env
   ```

2. Edit environment file:
   ```bash
   nano .env
   ```

3. You'll see a text editor. Update these lines:
   
   **Change this:**
   ```bash
   SECRET_KEY=change_this_to_a_random_secret_key
   ```
   
   **To something random like:**
   ```bash
   SECRET_KEY=your_random_string_here_make_it_long_and_complex_123456
   ```
   
   **Update SNS ARNs** (use the ARNs you saved earlier):
   ```bash
   USER_ACCOUNT_TOPIC_ARN=arn:aws:sns:us-east-1:123456:StockerUserAccountTopic
   TRANSACTION_TOPIC_ARN=arn:aws:sns:us-east-1:123456:StockerTransactionTopic
   ```
   
   **To save and exit nano:**
   - Press `Ctrl + X`
   - Press `Y` (yes to save)
   - Press `Enter` (confirm file name)

### 7.4 Setup Database

1. Activate Python environment:
   ```bash
   source venv/bin/activate
   ```
   
   Your prompt will change to show `(venv)`:
   ```bash
   (venv) ubuntu@ip-xxx:~/stocker$
   ```

2. Run database setup:
   ```bash
   python setup_dynamodb.py
   ```
   
   You'll see:
   ```
   Creating table: stocker_users
   Creating table: stocker_stocks
   Creating table: stocker_transactions
   Creating table: stocker_portfolio
   Adding sample data...
   ```
   
   Wait for it to complete (2-3 minutes).

### 7.5 Start the Application

1. Start Stocker service:
   ```bash
   sudo systemctl start stocker
   ```

2. Check if it's running:
   ```bash
   sudo systemctl status stocker
   ```
   
   You should see:
   ```
   ● stocker.service - Stocker Flask Application
   Active: active (running) ← This should be green
   ```
   
   Press `Q` to exit

3. Enable auto-start on boot:
   ```bash
   sudo systemctl enable stocker
   ```

4. Restart Nginx:
   ```bash
   sudo systemctl restart nginx
   ```

### 7.6 Access Your Application

1. **Open your web browser**

2. **Go to:**
   ```
   http://YOUR-EC2-PUBLIC-IP
   ```
   Example: `http://3.15.123.45`

3. **You should see the Stocker homepage!** 🎉

### 7.7 Login and Test

**Admin Login:**
- Click "Login/Signup"
- Email: `admin@example.com`
- Password: `admin123`
- Role: Admin

**Trader Login:**
- Email: `trader1@example.com`
- Password: `trader123`
- Role: Trader

**Test the features:**
- View market Overview
- Buy stocks
- View portfolio
- Check if you receive email notifications

---

## 🎉 Congratulations!

You have successfully:
✅ Created AWS account
✅ Setup SNS notifications
✅ Created IAM role with permissions
✅ Launched EC2 instance
✅ Connected via SSH
✅ Deployed Stocker application
✅ Application is running live on the internet!

---

## 📝 Important Information to Save

**Save these details somewhere safe:**

```
EC2 Public IP: _______________
Instance ID: _______________
Key File Location: _______________

SNS Topic ARNs:
User Account: _______________
Transaction: _______________

Login URL: http://YOUR-EC2-IP

Default Credentials:
Admin: admin@example.com / admin123
Trader: trader1@example.com / trader123
```

---

## 🔧 Useful Commands for Later

**View logs if something goes wrong:**
```bash
# Application logs
sudo journalctl -u stocker -n 50

# Nginx logs
sudo tail -f /var/log/nginx/stocker_error.log

# Gunicorn logs
sudo tail -f /var/log/stocker/error.log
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

## 💰 Cost Management

**Free Tier Limits:**
- EC2 t2.micro: 750 hours/month (free for 12 months)
- DynamoDB: 25 GB storage, 25 write/read capacity units
- SNS: 1,000 email notifications/month

**To avoid charges:**
1. Stay within Free Tier limits
2. Stop EC2 instance when not using:
   - EC2 Console → Select instance → Instance state → Stop
3. Delete resources when done learning:
   - Terminate EC2 instance
   - Delete DynamoDB tables
   - Delete SNS topics

**Monitor costs:**
- AWS Console → Billing Dashboard
- Check "Free Tier Usage"

---

## ❓ Need Help?

If you get stuck at any step, common issues:

**Problem:** Can't connect to EC2
- Check security group allows SSH from your IP
- Verify you're using correct key file
- Check instance is running

**Problem:** Website not loading
- Check security group allows HTTP (port 80)
- Verify stocker service is running: `sudo systemctl status stocker`
- Check Nginx is running: `sudo systemctl status nginx`

**Problem:** SNS notifications not working
- Confirm email subscriptions in SNS console
- Check ARNs are correct in .env file
- Verify IAM role has SNS permissions

---

**Ready to start? Go to [STEP 1: Creating AWS Account](#step-1-creating-aws-account)**
