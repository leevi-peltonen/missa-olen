@echo off
cd /d "%~dp0"
echo Peli aukeaa selaimeen: http://localhost:8000/
echo Sulje tama ikkuna lopettaaksesi.
start "" http://localhost:8000/
python -m http.server 8000 --bind 127.0.0.1
