@echo off
cd /d "%~dp0"
if exist Kestrelume.jar (
  java -jar Kestrelume.jar --open
) else (
  javac -encoding UTF-8 -d out src\Pulse.java
  if errorlevel 1 goto end
  java -cp out Pulse --open
)
:end
pause
