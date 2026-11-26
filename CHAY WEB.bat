@echo off
title Spring Boot 4 + JSP/JSTL - Bai Tap 5 HCMUTE
set "JAVA_HOME=C:\Program Files\Java\jdk-21"
cd /d "%~dp0"

echo 1. Kiem tra va giai phong cong 8080 neu dang ban...
for /f "tokens=5" %%a in ('netstat -aon ^| findstr ":8080" ^| findstr "LISTENING"') do taskkill /f /pid %%a >nul 2>&1
timeout /t 1 /nobreak >nul

echo 2. Dang khoi dong Spring Boot 4 (cong 8080)...
echo    Trinh duyet se tu dong mo http://localhost:8080/home khi server san sang.
echo    Nhan Ctrl+C de dung server.
start "" /B powershell -NoProfile -WindowStyle Hidden -Command "for($i=0;$i -lt 60;$i++){Start-Sleep 2; curl.exe -s -f -o NUL http://127.0.0.1:8080/home; if($LASTEXITCODE -eq 0){Start-Process 'http://localhost:8080/home'; break}}"

call "D:\apache-maven-3.9.9\bin\mvn.cmd" spring-boot:run
pause
