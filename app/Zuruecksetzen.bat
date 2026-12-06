@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo.
echo  Gaming Recap zuruecksetzen
echo  ===========================
echo  Spielt eine Sicherung zurueck (Programm + Spielverlauf + Begleiter).
echo  Deine Keys und Einstellungen bleiben, wie sie sind.
echo  Nichts wird geloescht: Der aktuelle Stand wird vorher in eine eigene Sicherung
echo  verschoben ("..._vor-zuruecksetzen") und laesst sich von dort genauso zurueckholen.
echo.
set PY=python
where py >nul 2>nul
if %errorlevel%==0 set PY=py -3
echo  Vorhandene Sicherungen (die neueste oben):
%PY% server.py --list-backups
echo.
set NR=latest
set /p NR=  Welche Nummer zurueckspielen? (Enter = die neueste) 
set OK=n
set /p OK=  Wirklich zuruecksetzen? (j/n) 
if /i not "%OK%"=="j" exit /b
echo  Beende Gaming Recap ...
powershell -NoProfile -Command "try { Invoke-RestMethod -Method Post -ContentType application/json -Body '{}' http://127.0.0.1:8765/api/quit | Out-Null } catch {}"
timeout /t 4 /nobreak >nul
%PY% server.py --restore %NR%
echo.
echo  Starte Gaming Recap wieder ...
call Start.bat
timeout /t 3 >nul
