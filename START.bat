@echo off
echo Starting Curasync Backend Setup...
cd backend
call .\.venv\Scripts\activate.bat
pip install -r requirements.txt
python app\seed.py
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
pause
