#!/bin/bash
set -e
REGION="us-east-1"

STACKS=(
  "assignment3-rds"
  "assignment3-ec2"
  "assignment3-networking"
)

echo "🔥 Destroying all Assignment 3 stacks..."

for STACK in "${STACKS[@]}"; do
  echo "➡️ Deleting stack: $STACK"
  aws cloudformation delete-stack --stack-name $STACK --region $REGION
  aws cloudformation wait stack-delete-complete --stack-name $STACK --region $REGION
  echo "✔️ Deleted: $STACK"
done

echo "🎉 Cleanup complete."
