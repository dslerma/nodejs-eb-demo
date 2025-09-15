#!/bin/bash

# EC2 Deployment Script for NodeJS App
# Run this script to deploy your app to the EC2 instance

EC2_HOST="54.202.207.149"
KEY_PATH="C:/Users/Rolf/projects/the_ball/aws-setup/reunion-tower-key-fixed.pem"
REPO_URL="https://github.com/yourusername/nodejs-eb-demo.git"

echo "Connecting to EC2 instance and deploying NodeJS app..."

ssh -i "$KEY_PATH" ec2-user@$EC2_HOST << 'EOF'
# Update system
sudo yum update -y

# Install Node.js and npm
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash
source ~/.bashrc
nvm install node
nvm use node

# Install git if not already installed
sudo yum install -y git

# Clone repository (replace with your actual repo URL)
cd /home/ec2-user
if [ ! -d "nodejs-eb-demo" ]; then
    git clone REPO_URL_PLACEHOLDER nodejs-eb-demo
else
    cd nodejs-eb-demo
    git pull
    cd ..
fi

cd nodejs-eb-demo

# Install dependencies
npm install

# Install PM2 for process management
npm install -g pm2

# Start the application with PM2
pm2 start app.js --name "nodejs-app"
pm2 startup
pm2 save

echo "Deployment complete! App is running on port 3000"
echo "Access your app at: http://54.202.207.149:3000"
EOF