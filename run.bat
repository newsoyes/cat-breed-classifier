@echo off
chcp 65001 >nul
title MeowVision AI - Cat Breed Classifier
cd /d "%~dp0"
echo ==================================================
echo   🐱 MeowVision AI — ระบบจำแนกสายพันธุ์แมว 66 สายพันธุ์
echo   กำลังติดตั้งไลบรารีที่จำเป็น (ครั้งแรกอาจใช้เวลาสักครู่)...
echo ==================================================
python -m pip install -r requirements.txt
if %errorlevel% neq 0 (
    echo [ERROR] ติดตั้งไลบรารีไม่สำเร็จ กรุณาตรวจสอบว่าติดตั้ง Python แล้ว
    pause
    exit /b 1
)
echo กำลังเปิดเว็บแอป MeowVision AI...
python -m streamlit run app.py
pause
