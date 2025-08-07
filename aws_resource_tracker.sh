#!/bin/bash

echo "========================================="
echo "Listing S3 Buckets:"
echo "========================================="
aws s3 ls
echo ""

echo "========================================="
echo "Listing EC2 Instances (Instance ID and State):"
echo "========================================="
aws ec2 describe-instances \
  --query 'Reservations[*].Instances[*].[InstanceId,State.Name]' \
  --output table
echo ""

echo "========================================="
echo "Listing Lambda Functions:"
echo "========================================="
aws lambda list-functions \
  --query 'Functions[*].FunctionName' \
  --output table
echo ""

echo "========================================="
echo "Listing IAM Users:"
echo "========================================="
aws iam list-users \
  --query 'Users[*].UserName' \
  --output table
echo ""

# test line from Vamsi
