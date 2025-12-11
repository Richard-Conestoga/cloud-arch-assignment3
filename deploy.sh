#!/bin/bash

REGION="us-east-1"

AMI_ID="ami-0156001f0548e90b1"
KEY_NAME="final-project-key"
RDS_PASSWORD="S3cureP4ssw0rd#"

echo "🚀 Deploying Assignment 3 CloudFormation stacks (region: $REGION)"

# --- Networking ---
echo "📡 Deploying networking stack..."
aws cloudformation deploy \
  --template-file networking.yaml \
  --stack-name assignment3-networking \
  --region $REGION \
  --capabilities CAPABILITY_NAMED_IAM

# --- EC2 ---
echo "💻 Deploying EC2 stack..."
aws cloudformation deploy \
  --template-file ec2.yaml \
  --stack-name assignment3-ec2 \
  --region $REGION \
  --parameter-overrides AMIId=$AMI_ID KeyName=$KEY_NAME \
  --capabilities CAPABILITY_NAMED_IAM

# --- RDS ---
echo "🗄️ Deploying RDS stack..."
aws cloudformation deploy \
  --template-file rds.yaml \
  --stack-name assignment3-rds \
  --region $REGION \
  --parameter-overrides MasterUserPassword=$RDS_PASSWORD MasterUsername=dbadmin \
  --capabilities CAPABILITY_NAMED_IAM

echo "✅ All stacks deployed successfully!"
