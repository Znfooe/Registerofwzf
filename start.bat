@echo off
echo ========================================
echo    Start Registration Project
echo ========================================
echo.

REM Check and kill process using port 8080
echo Killing process using port 8080...
for /f "tokens=5" %%a in ('netstat -ano ^| findstr :8080 2^>nul') do (
    taskkill /F /PID %%a >nul 2>&1
)

echo.
echo Starting Spring Boot project...
echo Please wait, this may take a few seconds...
echo.

REM Start Spring Boot project using Maven
"F:\apache-maven-3.9.11-bin\apache-maven-3.9.11\bin\mvn.cmd" spring-boot:run

pause