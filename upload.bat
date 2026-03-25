@echo off
git add .
set /p msg="Introdu mesajul commit-ului: "
git commit -m "%msg%"
git push
pause