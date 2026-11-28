@echo off
setlocal enabledelayedexpansion

echo ========================================================
echo   CineVerify AI - AWS ECR & ECS Deployment Tool
echo   Region: ap-southeast-2 (Sydney)
echo ========================================================
echo.

set REGION=ap-southeast-2
set REPO_NAME=cineverify-backend

:: Check AWS CLI
where aws >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] AWS CLI is not installed or not in PATH!
    echo Download AWS CLI from: https://aws.amazon.com/cli/
    exit /b 1
)

:: Check Docker
where docker >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Docker is not running or not installed!
    exit /b 1
)

:: Get AWS Account ID
echo Detecting AWS Account ID from active AWS credentials...
for /f "tokens=*" %%i in ('aws sts get-caller-identity --query Account --output text 2^>nul') do set ACCOUNT_ID=%%i

if "%ACCOUNT_ID%"=="" (
    echo [ERROR] Could not detect AWS Account ID.
    echo Please run "aws configure" and enter your AWS Access Key, Secret Key, and Region (ap-southeast-2).
    exit /b 1
)

set ECR_REGISTRY=%ACCOUNT_ID%.dkr.ecr.%REGION%.amazonaws.com
echo AWS Account: %ACCOUNT_ID%
echo Target ECR:  %ECR_REGISTRY%/%REPO_NAME%:latest
echo.

:: Authenticate Docker with Amazon ECR
echo [1/3] Logging in to Amazon ECR (%REGION%)...
aws ecr get-login-password --region %REGION% | docker login --username AWS --password-stdin %ECR_REGISTRY%
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Failed to authenticate with Amazon ECR.
    exit /b 1
)

:: Build Docker Image
echo.
echo [2/3] Building backend Docker image...
docker build -t %REPO_NAME%:latest -t %ECR_REGISTRY%/%REPO_NAME%:latest ./backend
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Docker build failed.
    exit /b 1
)

:: Push Image to Amazon ECR
echo.
echo [3/3] Pushing image to Amazon ECR...
docker push %ECR_REGISTRY%/%REPO_NAME%:latest
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Failed to push image to ECR.
    exit /b 1
)

echo.
echo ========================================================
echo   SUCCESS! Backend image pushed to Amazon ECR!
echo   Image: %ECR_REGISTRY%/%REPO_NAME%:latest
echo ========================================================
pause
