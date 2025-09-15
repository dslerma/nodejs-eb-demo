# Simple NodeJS Website for AWS Elastic Beanstalk

This is a basic Node.js website using Express, ready for deployment to AWS Elastic Beanstalk using the EB CLI.

## Features
- Basic Express server
- Homepage at `/`
- Ready for Elastic Beanstalk deployment

## Getting Started

1. Install dependencies:
   ```powershell
   npm install
   ```
2. Run locally:
   ```powershell
   npm start
   ```
3. Deploy to AWS Elastic Beanstalk:
   - Install EB CLI: https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/eb-cli3-install.html
   - Initialize EB CLI:
     ```powershell
     eb init
     ```
   - Create environment and deploy:
     ```powershell
     eb create
     eb deploy
     ```

## EC2 Deployment

Your EC2 instance is ready at: **54.202.207.149**

### Manual Deployment Steps:
1. Create a GitHub repository and push your code
2. Update the `REPO_URL` in `deploy-to-ec2.sh` with your actual repository URL
3. Run the deployment script:
   ```bash
   bash deploy-to-ec2.sh
   ```

### GitHub Actions Deployment (Alternative)

1. Create a new GitHub repository and push your code.
2. In your repository, go to **Settings > Secrets and variables > Actions > New repository secret** and add the following secrets:
   - `AWS_ACCESS_KEY_ID`: Your AWS access key
   - `AWS_SECRET_ACCESS_KEY`: Your AWS secret key
   - `AWS_REGION`: Your AWS region (e.g., `us-west-2`)
   - `EB_APP_NAME`: Your Elastic Beanstalk application name
   - `EB_ENV_NAME`: Your Elastic Beanstalk environment name
3. The workflow file is located at `.github/workflows/deploy.yml` and will deploy on every push to the `main` branch.

## Project Structure
- `app.js`: Express server
- `package.json`: Project metadata and scripts
- `.ebextensions/`: (Optional) Elastic Beanstalk configuration

---
Replace placeholder values as needed for your AWS setup.
