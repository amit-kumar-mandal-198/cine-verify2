# 🚀 CineVerify AI — Multi-Laptop Setup & AWS Deployment Guide

This guide allows you to clone and run CineVerify AI on **any new laptop**, pull your fine-tuned model directly from **Hugging Face**, and deploy automatically to **AWS (Sydney `ap-southeast-2`)**.

---

## 📌 Step 1: Clone This Repository on Your New Laptop

Open terminal / command prompt on your other laptop:
```bash
git clone https://github.com/amit-kumar-mandal-198/cine-verify2.git
cd cine-verify2
```

---

## 🤖 Step 2: Pull the AI Model from Hugging Face (1-Click)

Your fine-tuned 3.1B SLM is hosted at: **[`henery072/CineVerifAI`](https://huggingface.co/henery072/CineVerifAI)**.

### Windows:
Double-click `setup_model.bat` (or run in terminal):
```cmd
setup_model.bat
```

### Mac / Linux:
```bash
chmod +x setup_model.sh
./setup_model.sh
```

*(Or run directly via Ollama CLI: `ollama run hf.co/henery072/CineVerifAI`)*

Ollama will download the model weights directly from Hugging Face and prepare it for inference.

---

## 💻 Step 3: Run the Full Stack Locally (Docker)

To run the complete system (Ollama + FastAPI Backend + Next.js Frontend) with a single command:

```bash
docker compose up -d --build
```

- **Frontend:** `http://localhost:3000`
- **Backend API & Swagger Docs:** `http://localhost:8000/docs`
- **Ollama Engine:** `http://localhost:11434`

---

## ☁️ Step 4: AWS Deployment (Sydney `ap-southeast-2`)

### 1. Backend on Amazon ECS & ECR (Automated CI/CD via GitHub Actions)
Every time you push code changes to `main` in `cine-verify2`, the GitHub Actions workflow `.github/workflows/backend-ecr.yml` automatically:
1. Builds `backend/Dockerfile`
2. Pushes the Docker image to Amazon ECR (`cineverify-backend:latest`)
3. Updates your live ECS container

**Required GitHub Repository Secrets:**  
Go to **Settings > Secrets and variables > Actions** in this repo and add:
- `AWS_ACCESS_KEY_ID`
- `AWS_SECRET_ACCESS_KEY`

*(Manual Deployment option: You can also run `deploy_aws.bat` on Windows or `./deploy_aws.sh` on Linux/Mac if AWS CLI and Docker are installed).*

### 2. Frontend on AWS Amplify Hosting
1. Go to the [AWS Amplify Console](https://console.aws.amazon.com/amplify/home?region=ap-southeast-2).
2. Select your deployed app (or click **"Host web app"** $\rightarrow$ connect GitHub $\rightarrow$ select `cine-verify2`).
3. Amplify will automatically detect the root `amplify.yml` build specification and build the Next.js frontend with automatic SSL!

---

## 🌐 Live Production Endpoints

| Component | AWS Service | Live URL |
|---|---|---|
| **Frontend** | AWS Amplify Hosting | `https://main.d1qeqfdde5dmma.amplifyapp.com` |
| **Backend API** | Amazon ECS (Fargate) | `https://ci-493cf7fa876542799748d6c96e680ed0.ecs.ap-southeast-2.on.aws` |
| **Model Weights** | Hugging Face Model Hub | `https://huggingface.co/henery072/CineVerifAI` |
| **Database** | Amazon DynamoDB | Table: `cineverify_verifications` (`ap-southeast-2`) |
