#!/bin/bash
set -e

echo "========================================================"
echo "  CineVerify AI - Hugging Face Model Pull and Setup"
echo "========================================================"
echo ""

# 1. Check Ollama
if ! command -v ollama &> /dev/null; then
    echo "[ERROR] Ollama is not installed!"
    echo "Install it with: curl -fsSL https://ollama.com/install.sh | sh"
    exit 1
fi

# 2. Check if running
if ! curl -s http://127.0.0.1:11434/api/tags > /dev/null 2>&1; then
    echo "Starting Ollama service..."
    ollama serve &
    sleep 3
fi

# 3. Pull model from Hugging Face
echo "[1/2] Pulling model from Hugging Face: hf.co/henery072/CineVerifAI..."
ollama pull hf.co/henery072/CineVerifAI

# 4. Verify test
echo "[2/2] Testing model inference..."
ollama run hf.co/henery072/CineVerifAI "Extract claim: Kalki 2898 AD crossed 1000 crore worldwide"

echo ""
echo "========================================================"
echo "  SUCCESS! Model is ready: hf.co/henery072/CineVerifAI"
echo "========================================================"
