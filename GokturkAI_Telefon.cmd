@echo off
chcp 65001 >nul
echo Telefon ve GokturkAI kontrol ediliyor. Lutfen bekleyin...
python -X utf8 "%~dp0tool\start_gokturk.py" --phone
if errorlevel 1 echo Baglanti dogrulanamadi. Yukaridaki uyariyi kontrol edin.
pause
