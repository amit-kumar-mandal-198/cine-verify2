@echo off
echo ========================================================
echo   CineVerify AI - Hugging Face Model Pull and Setup
echo ========================================================
echo.

:: 1. Check if Ollama is installed
where ollama >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Ollama is not installed or not in PATH!
    echo Download and install Ollama from: https://ollama.com/download
    exit /b 1
)

echo [1/3] Ollama found. Checking if Ollama service is running...
curl -s http://127.0.0.1:11434/api/tags >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo Starting Ollama in the background...
    start /b ollama serve
    timeout /t 3 >nul
)

echo [2/3] Pulling fine-tuned CineVerify model directly from Hugging Face...
echo Model: hf.co/henery072/CineVerifAI
echo (This downloads the 1.93 GB weights directly to your machine)
echo.
ollama pull hf.co/henery072/CineVerifAI

if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Failed to pull model from Hugging Face.
    exit /b 1
)

echo.
echo [3/3] Testing inference on pulled Hugging Face model...
ollama run hf.co/henery072/CineVerifAI "Extract claim: Kalki 2898 AD crossed 1000 crore worldwide"

echo.
echo ========================================================
echo   SUCCESS! Model is ready and running in Ollama!
echo   Model identifier: hf.co/henery072/CineVerifAI
echo ========================================================
pause
