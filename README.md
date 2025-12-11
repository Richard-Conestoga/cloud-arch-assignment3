# AWS CloudFormation Project

## Overview
This project demonstrates the deployment of an **AWS infrastructure** using **CloudFormation**. The goal is to provision a fully working environment with networking, an EC2 instance, and an RDS database for learning and practice purposes.

The project covers:
- **Networking:** VPC, public subnets, internet gateway, route tables, and security groups.
- **Compute:** Launching an EC2 instance with a custom AMI and SSH access.
- **Database:** Provisioning a publicly accessible MySQL RDS instance with proper subnet and security group configuration.
- **Automation:** Deployment using CloudFormation templates and a shell script.

---

## Architecture
The deployed resources are structured as follows:
```
VPC (10.0.0.0/16)
├── Public Subnet 1 (10.0.1.0/24)
│   └── EC2 Instance (SSH access)
├── Public Subnet 2 (10.0.2.0/24)
│
├── Internet Gateway
├── Public Route Table
│   └── Default route to Internet Gateway
├── Security Groups
│   ├── EC2 SG (allow SSH 22)
│   └── RDS SG (allow MySQL 3306)
└── RDS DB Instance (assignment3-db)
```

---

## Prerequisites
Before deploying the stacks, ensure you have:
- AWS CLI configured with valid credentials and region set to `us-east-1`
- CloudFormation access permissions
- An **existing EC2 KeyPair** in `us-east-1` for SSH access
- Basic knowledge of YAML and CloudFormation

---

## Project Structure
```
assignment3/
├── networking.yaml     # CloudFormation template for VPC, subnets, SGs
├── ec2.yaml           # CloudFormation template for EC2 instance
├── rds.yaml           # CloudFormation template for RDS instance
├── deploy.sh          # Deployment script for all stacks
├── destroy.sh         # Script to destroy all created stacks
└── README.md          # Project documentation
```

---

## Deployment

### Step 1: Set environment variables
```bash
export AWS_REGION="us-east-1"
export EC2_KEYPAIR="your-keypair-name"
export EC2_AMI="ami-xxxxxxxxxxxxxxx"
```

> **Note:** Replace `your-keypair-name` and `ami-xxxxxxxxxxxxxxx` with your EC2 KeyPair and AMI ID.

### Step 2: Run deployment script
```bash
chmod +x deploy.sh
./deploy.sh
```

The script deploys stacks in the following order:
1. **Networking Stack:** VPC, subnets, internet gateway, route tables, and RDS security group.
2. **EC2 Stack:** Launches the EC2 instance in the public subnet.
3. **RDS Stack:** Launches the MySQL RDS instance in the created subnets.

### Step 3: Outputs

After deployment, the following information is available:
- **EC2 Public IP:** For SSH access
- **RDS Endpoint:** For database connections

---

## Cleanup

### Run destroy script
```bash
chmod +x destroy.sh
./destroy.sh
```

---

## Notes

- The EC2 instance name is automatically set to `assignment3-ec2`.
- The RDS instance uses a secure password defined during deployment.
- Security groups allow SSH and MySQL access from anywhere for lab purposes. **Do not use this configuration in production.**