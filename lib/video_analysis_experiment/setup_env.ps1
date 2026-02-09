# PowerShell Script to setup environment and install dependencies in correct order

Write-Host "--- Ski App Environment Setup ---" -ForegroundColor Cyan

# 0. Check for Git
# Gitがないとdeep-person-reidのインストールで失敗するため確認します
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Error "Error: Git is not installed or not in PATH."
    Write-Host "Please install Git for Windows first." -ForegroundColor Red
    exit 1
}

# 1. Upgrade pip and build tools
# ビルドエラーを防ぐため、インストーラー周りを最新にします
Write-Host "Step 1: Upgrading pip, setuptools, and wheel..." -ForegroundColor Yellow
python -m pip install --upgrade pip setuptools wheel
if ($LASTEXITCODE -ne 0) {
    Write-Error "Failed to upgrade pip/setuptools/wheel."
    exit 1
}

# 2. Install Build Dependencies explicitly
# deep-person-reid等のビルドに必要なライブラリを確実に先に入れます
Write-Host "`nStep 2: Installing build dependencies (Cython, numpy)..." -ForegroundColor Yellow
pip install Cython numpy
if ($LASTEXITCODE -ne 0) {
    Write-Error "Failed to install Cython or numpy."
    exit 1
}

# 3. Install other base requirements
# ここで torch などが入ります
Write-Host "`nStep 3: Installing requirements from requirements.txt..." -ForegroundColor Yellow
pip install -r requirements.txt
if ($LASTEXITCODE -ne 0) {
    Write-Error "Failed to install requirements.txt"
    exit 1
}

# 4. Install torchreid (deep-person-reid)
# 依存関係（torch, numpy, cython）が整った状態でインストールします
Write-Host "`nStep 4: Installing deep-person-reid..." -ForegroundColor Yellow

# Note: We use --no-build-isolation because this package requires numpy/Cython/torch 
# to be present during setup.py execution.
pip install git+https://github.com/KaiyangZhou/deep-person-reid.git --no-build-isolation
if ($LASTEXITCODE -ne 0) {
    Write-Error "Failed to install deep-person-reid"
    Write-Host "Hint: If this fails on Windows, ensure 'C++ Build Tools' are installed." -ForegroundColor Red
    exit 1
}

Write-Host "`n--- Setup Completed! ---" -ForegroundColor Green
Write-Host "You can now run: python convert_models.py" -ForegroundColor Cyan
