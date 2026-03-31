@echo off
cd /d "c:/Users/Administrator/OneDrive/Desktop/credit_risk"
echo Creating/activating virtual environment...
call .venv\Scripts\activate.bat
if %errorlevel% neq 0 (
    echo Failed to activate venv, creating it...
    python -m venv .venv
    call .venv\Scripts\activate.bat
)
echo Installing packages...
pip install --upgrade pip
pip install pandas numpy matplotlib seaborn jupyter ipykernel
echo Setup complete! Run: .venv\Scripts\activate.bat && jupyter notebook
pause
