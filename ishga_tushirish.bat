@echo off
rem UZBCS: mahalliy kompyuterda (Windows) ishga tushirish
cd /d "%~dp0"
if not exist venv (
    py -3 -m venv venv || python -m venv venv
)
call venv\Scripts\activate.bat
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
python manage.py migrate
echo.
echo Sayt manzili: http://127.0.0.1:8000
python manage.py runserver
pause
