#!/bin/bash
set -e

echo "========================================================"
echo "  CineVerify AI - AWS ECR & ECS Deployment Tool"
echo "  Region: ap-southeast-2 (Sydney)"
echo "========================================================"
echo ""

REGION="ap-southeast-2"
REPO_NAME="cineverify-backend"

# Check AWS CLI
if ! command -v aws &> /dev/null; then
    echo "[ERROR] AWS CLI is not installed!"
    exit 1
fi

# Check Docker
if ! command -v docker &> /dev/null; then
    echo "[ERROR] Docker is not installed or not running!"
    exit 1
fi

# Get AWS Account ID
ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text 2>/dev/null || true)
if [ -z "$ACCOUNT_ID" ]; then
    echo "[ERROR] Could not detect AWS Account ID. Run 'aws configure' first."
    exit 1
fi

ECR_REGISTRY="${ACCOUNT_ID}.dkr.ecr.${REGION}.amazonaws.com"
echo "AWS Account: ${ACCOUNT_ID}"
echo "Target ECR:  ${ECR_REGISTRY}/${REPO_NAME}:latest"
echo ""

# 1. Log in to ECR
echo "[1/3] Logging in to Amazon ECR..."
aws ecr get-login-password --region "${REGION}" | docker login --username AWS --password-stdin "${ECR_REGISTRY}"

# 2. Build Docker Image
echo "[2/3] Building backend Docker image..."
docker build -t "${REPO_NAME}:latest" -t "${ECR_REGISTRY}/${REPO_NAME}:latest" ./backend

# 3. Push to ECR
echo "[3/3] Pushing to Amazon ECR..."
docker push "${ECR_REGISTRY}/${REPO_NAME}:latest"

echo ""
echo "========================================================"
echo "  SUCCESS! Image pushed to: ${ECR_REGISTRY}/${REPO_NAME}:latest"
echo "========================================================"
