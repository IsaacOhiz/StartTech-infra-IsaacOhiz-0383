# StartTech Infrastructure IsaacOhiz-0383

> **AWS Infrastructure as Code using Terraform**  
> A production-ready, scalable cloud infrastructure deployment for StartTech applications.

[![Terraform](https://img.shields.io/badge/Terraform-1.0+-623CE4?logo=terraform)](https://www.terraform.io/)
[![AWS](https://img.shields.io/badge/AWS-Cloud-FF9900?logo=amazon-aws)](https://aws.amazon.com/)
[![License](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

## 📋 Table of Contents

- [Overview](#overview)
- [Architecture](#architecture)
- [Prerequisites](#prerequisites)
- [Quick Start](#quick-start)
- [Project Structure](#project-structure)
- [Infrastructure Components](#infrastructure-components)
- [Configuration](#configuration)
- [Deployment](#deployment)
- [Troubleshooting](#troubleshooting)
- [Maintenance](#maintenance)
- [Security Considerations](#security-considerations)
- [Cost Optimization](#cost-optimization)
- [Contributing](#contributing)
- [License](#license)

## 🌟 Overview

This repository contains Terraform configurations to deploy a complete, production-ready AWS infrastructure for the StartTech application. The infrastructure includes:

- **Compute**: EC2 instances with auto-discovery of latest Amazon Linux 2023 AMIs
- **Networking**: VPC, subnets, internet gateway, and security groups
- **Storage**: S3 buckets for static assets and frontend hosting
- **CDN**: CloudFront distribution for global content delivery
- **Monitoring**: CloudWatch alarms and log groups

**Key Features:**
- ✅ Modular architecture for easy maintenance
- ✅ Dynamic AMI lookup (always uses latest)
- ✅ Free Tier eligible resources
- ✅ Infrastructure as Code (IaC) best practices
- ✅ Multi-environment ready

## 🏗️ Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                     AWS Cloud (eu-west-2)                   │
│                                                             │
│  ┌──────────────────────────────────────────────────────┐  │
│  │                    VPC (10.0.0.0/16)                 │  │
│  │                                                      │  │
│  │  ┌────────────────────────────────────────────┐     │  │
│  │  │   Public Subnet (10.0.1.0/24)             │     │  │
│  │  │                                            │     │  │
│  │  │   ┌──────────────┐    ┌─────────────┐    │     │  │
│  │  │   │  EC2 Instance│    │  Security   │    │     │  │
│  │  │   │  (Backend)   │───▶│   Group     │    │     │  │
│  │  │   │  t3.micro    │    │  :22, :80   │    │     │  │
│  │  │   └──────────────┘    └─────────────┘    │     │  │
│  │  │          │                                │     │  │
│  │  └──────────┼────────────────────────────────┘     │  │
│  │             │                                       │  │
│  │             ▼                                       │  │
│  │     ┌───────────────┐                              │  │
│  │     │ Internet      │                              │  │
│  │     │ Gateway       │                              │  │
│  │     └───────────────┘                              │  │
│  └──────────────────────────────────────────────────────┘  │
│                                                             │
│  ┌──────────────────┐         ┌──────────────────┐        │
│  │  S3 Bucket       │         │  S3 Bucket       │        │
│  │  (Frontend)      │◀────────│  (Assets)        │        │
│  │  Static Website  │         │                  │        │
│  └──────────────────┘         └──────────────────┘        │
│          │                                                 │
│          ▼                                                 │
│  ┌──────────────────┐                                     │
│  │  CloudFront      │                                     │
│  │  Distribution    │                                     │
│  │  (CDN)           │                                     │
│  └──────────────────┘                                     │
│                                                             │
│  ┌──────────────────────────────────────────────────────┐  │
│  │              CloudWatch Monitoring                   │  │
│  │  • CPU Utilization Alarms                           │  │
│  │  • Application Logs                                 │  │
│  └──────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
```

## 📦 Prerequisites

### Required Tools

| Tool | Version | Installation |
|------|---------|--------------|
| [Terraform](https://www.terraform.io/downloads) | ≥ 1.0 | `choco install terraform` (Windows) |
| [AWS CLI](https://aws.amazon.com/cli/) | ≥ 2.0 | `choco install awscli` (Windows) |
| [Git](https://git-scm.com/) | Latest | `choco install git` (Windows) |

### AWS Account Setup

1. **AWS Account**: Active AWS account with appropriate permissions
2. **IAM User**: Create an IAM user with the following permissions:
   - EC2FullAccess
   - S3FullAccess
   - CloudFrontFullAccess
   - CloudWatchFullAccess
   - VPCFullAccess

3. **AWS Credentials**: Configure credentials
   ```bash
   aws configure
   # Enter:
   # - AWS Access Key ID
   # - AWS Secret Access Key
   # - Default region: eu-west-2
   # - Output format: json
   ```

4. **SSH Key Pair**: Create an EC2 key pair named `starttech-key` in `eu-west-2`
   ```bash
   aws ec2 create-key-pair \
     --key-name starttech-key \
     --region eu-west-2 \
     --query 'KeyMaterial' \
     --output text > starttech-key.pem
   
   chmod 400 starttech-key.pem  # Linux/Mac/Git Bash
   ```

## 🚀 Quick Start

### 1. Clone the Repository

```bash
git clone https://github.com/IsaacOhiz/StartTech-infra-IsaacOhiz-0383.git
cd StartTech-infra-IsaacOhiz-0383
```

### 2. Initialize Terraform

```bash
terraform init
```

### 3. Review the Plan

```bash
terraform plan
```

### 4. Deploy Infrastructure

```bash
terraform apply -auto-approve
```

### 5. Access Your Resources

After deployment, you can access:

- **EC2 Instance**: `ssh -i starttech-key.pem ec2-user@<PUBLIC_IP>`
- **S3 Website**: `http://starttech-frontend-isaac-0383.s3-website.eu-west-2.amazonaws.com`
- **CloudFront**: `https://<CLOUDFRONT_DOMAIN>` (wait 5-10 min for propagation)

## 📁 Project Structure

```
StartTech-infra-IsaacOhiz-0383/
├── main.tf                      # Root module - main infrastructure
├── variables.tf                 # Input variables
├── providers.tf                 # Provider configuration
├── modules/                     # Reusable modules
│   ├── networking/              # VPC, subnets, security groups
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── compute/                 # EC2 instances
│   │   ├── main.tf              # Dynamic AMI lookup + EC2
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   └── user-data.sh         # Instance initialization script
│   ├── storage/                 # S3 buckets
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── monitoring/              # CloudWatch resources
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
├── frontend/                    # Frontend static files
│   └── index.html
├── .gitignore                   # Git ignore rules
├── README.md                    # This file
└── LICENSE                      # Project license
```

## 🔧 Infrastructure Components

### Networking Module

**Resources:**
- VPC with CIDR `10.0.0.0/16`
- Public subnet `10.0.1.0/24`
- Internet Gateway
- Security Group (ports 22, 80)

**Outputs:**
- `vpc_id`
- `public_subnet_ids`
- `web_sg_id`

### Compute Module

**Features:**
- **Dynamic AMI Discovery**: Automatically fetches the latest Amazon Linux 2023 AMI
- **Instance Type**: `t3.micro` (Free Tier eligible)
- **Auto-scaling Ready**: Configured for easy horizontal scaling

**Resources:**
- EC2 instance with public IP
- User data for initial setup

**Outputs:**
- `backend_instance_id`
- `public_ip`

### Storage Module

**Resources:**
- S3 bucket for frontend hosting
- S3 bucket for static assets
- Bucket policies and ACLs

**Features:**
- Website hosting enabled
- Public read access
- CORS configured

### Monitoring Module

**Resources:**
- CloudWatch Log Group (`/starttech/backend`)
- CPU Utilization Alarm (threshold: 80%)

**Configuration:**
- Retention: 14 days
- Evaluation periods: 2
- Period: 120 seconds

### CDN (CloudFront)

**Features:**
- Global content delivery
- HTTPS redirect
- Origin: S3 frontend bucket
- Default root object: `index.html`

## ⚙️ Configuration

### Variables Reference

| Variable | Description | Default | Required |
|----------|-------------|---------|----------|
| `project_name` | Project identifier | `starttech` | No |
| `aws_region` | AWS deployment region | `eu-west-2` | No |
| `vpc_cidr` | VPC CIDR block | `10.0.0.0/16` | No |
| `public_subnet_cidr` | Public subnet CIDR | `10.0.1.0/24` | No |
| `ami_id` | EC2 AMI ID (auto-discovered) | Dynamic | No |
| `instance_type` | EC2 instance type | `t3.micro` | No |
| `key_name` | SSH key pair name | `starttech-key` | No |

### Customization

Create a `terraform.tfvars` file (not committed to git):

```hcl
project_name       = "myproject"
aws_region         = "us-east-1"
instance_type      = "t3.small"
key_name           = "my-key"
```

## 🚢 Deployment

### Standard Deployment

```bash
# Initialize
terraform init

# Plan (preview changes)
terraform plan

# Apply (deploy)
terraform apply

# Destroy (cleanup)
terraform destroy
```

### Selective Resource Updates

```bash
# Replace specific resource
terraform apply -replace=module.compute.aws_instance.backend

# Target specific module
terraform apply -target=module.networking

# Refresh state
terraform refresh
```

### CI/CD Integration

**GitHub Actions Example:**

```yaml
name: Terraform Deploy

on:
  push:
    branches: [main]

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      
      - name: Setup Terraform
        uses: hashicorp/setup-terraform@v2
        
      - name: Configure AWS
        uses: aws-actions/configure-aws-credentials@v2
        with:
          aws-access-key-id: ${{ secrets.AWS_ACCESS_KEY_ID }}
          aws-secret-access-key: ${{ secrets.AWS_SECRET_ACCESS_KEY }}
          aws-region: eu-west-2
          
      - name: Terraform Init
        run: terraform init
        
      - name: Terraform Plan
        run: terraform plan
        
      - name: Terraform Apply
        run: terraform apply -auto-approve
```

## 🔍 Troubleshooting

### Common Issues

#### 1. Invalid AMI ID Error

**Error:**
```
Error: InvalidAMIID.NotFound: The image id 'ami-xxxxx' does not exist
```

**Solution:**
The dynamic AMI lookup should prevent this. If it occurs, ensure the data source in `modules/compute/main.tf` is correct:
```hcl
data "aws_ami" "amazon_linux_2023" {
  most_recent = true
  owners      = ["amazon"]
  
  filter {
    name   = "name"
    values = ["al2023-ami-2023*-x86_64"]
  }
}
```

#### 2. Key Pair Not Found

**Error:**
```
Error: InvalidKeyPair.NotFound: The key pair 'starttech-key' does not exist
```

**Solution:**
```bash
# Create the key pair
aws ec2 create-key-pair \
  --key-name starttech-key \
  --region eu-west-2 \
  --query 'KeyMaterial' \
  --output text > starttech-key.pem

chmod 400 starttech-key.pem
```

#### 3. Free Tier Instance Error

**Error:**
```
Error: InvalidParameterCombination: Not eligible for Free Tier
```

**Solution:**
Ensure `instance_type` in `variables.tf` is set to `t3.micro`:
```hcl
variable "instance_type" {
  default = "t3.micro"  # Free Tier eligible
}
```

#### 4. Empty index.html / Blank CloudFront Page

**Problem:** CloudFront shows blank page

**Solution:**
```bash
# Create proper index.html
cat > frontend/index.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <title>StartTech - Welcome</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        .container {
            text-align: center;
            padding: 40px;
            background: rgba(255,255,255,0.1);
            border-radius: 20px;
        }
        h1 { font-size: 3em; margin: 0; }
    </style>
</head>
<body>
    <div class="container">
        <h1>🚀 StartTech</h1>
        <p>Infrastructure Successfully Deployed!</p>
    </div>
</body>
</html>
EOF

# Upload to S3
aws s3 cp frontend/index.html s3://starttech-frontend-isaac-0383/index.html \
  --acl public-read \
  --content-type text/html \
  --region eu-west-2

# Wait 5-10 minutes for CloudFront to propagate, or invalidate cache:
aws cloudfront create-invalidation \
  --distribution-id <YOUR_DISTRIBUTION_ID> \
  --paths "/*"
```

### Debug Mode

```bash
# Enable detailed logging
export TF_LOG=DEBUG
terraform apply

# Validate configuration
terraform validate

# Format code
terraform fmt -recursive

# Check state
terraform state list
```

## 🔧 Maintenance

### Regular Tasks

**Weekly:**
- Review CloudWatch alarms
- Check for AWS service updates
- Verify backup procedures

**Monthly:**
- Update AMI (automatic via dynamic lookup)
- Review security group rules
- Analyze costs

**Quarterly:**
- Terraform version updates
- Security audit
- Disaster recovery testing

### Backup Strategy

```bash
# Backup Terraform state
aws s3 cp terraform.tfstate s3://backup-bucket/terraform-state/$(date +%Y%m%d)/

# Export infrastructure config
terraform show -json > infrastructure-backup.json
```

### Updating Infrastructure

```bash
# Check for drift
terraform plan

# Update specific module
git pull origin main
terraform plan
terraform apply
```

## 🔒 Security Considerations

### Best Practices

1. **Credentials Management**
   - Never commit `.tfvars` files
   - Use AWS Secrets Manager for sensitive data
   - Rotate access keys regularly

2. **Network Security**
   - Restrict security group rules to specific IPs
   - Use VPC endpoints for AWS services
   - Enable VPC Flow Logs

3. **S3 Security**
   - Enable versioning
   - Configure bucket logging
   - Use encryption at rest

4. **EC2 Security**
   - Keep OS updated
   - Use Systems Manager Session Manager instead of SSH
   - Enable detailed monitoring

### Security Checklist

- [ ] Enable MFA on AWS root account
- [ ] Use IAM roles instead of access keys where possible
- [ ] Enable CloudTrail logging
- [ ] Configure AWS Config rules
- [ ] Set up GuardDuty
- [ ] Review IAM policies regularly
- [ ] Enable S3 bucket encryption
- [ ] Use HTTPS for all endpoints

```bash
# Set up billing alarm
aws cloudwatch put-metric-alarm \
  --alarm-name billing-alarm \
  --alarm-description "Alert when bill exceeds $10" \
  --metric-name EstimatedCharges \
  --namespace AWS/Billing \
  --statistic Maximum \
  --period 21600 \
  --evaluation-periods 1 \
  --threshold 10 \
  --comparison-operator GreaterThanThreshold
```

## 🤝 Contributing

We welcome contributions! Please follow these steps:

1. **Fork the repository**
2. **Create a feature branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```
3. **Make your changes**
   - Follow Terraform best practices
   - Add comments for complex logic
   - Update documentation

4. **Test your changes**
   ```bash
   terraform fmt -recursive
   terraform validate
   terraform plan
   ```

5. **Commit and push**
   ```bash
   git add .
   git commit -m "feat: add your feature description"
   git push origin feature/your-feature-name
   ```

6. **Create a Pull Request**

### Code Standards

- Use meaningful resource names
- Follow [Terraform Style Guide](https://developer.hashicorp.com/terraform/language/syntax/style)
- Add comments for non-obvious configurations
- Keep modules focused and reusable

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 📞 Support

- **Issues**: [GitHub Issues](https://github.com/IsaacOhiz/StartTech-infra-IsaacOhiz-0383/issues)
- **Documentation**: [Wiki](https://github.com/IsaacOhiz/StartTech-infra-IsaacOhiz-0383/wiki)

## 🙏 Acknowledgments

- AWS Documentation
- Terraform Community
- HashiCorp Best Practices

---

**Built with ❤️ by Isaac Ohiz**

*Last Updated: January 2026*
