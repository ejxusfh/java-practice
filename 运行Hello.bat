@echo off
set "JAVA_HOME=E:\Java\jdk-21"
cd /d "%~dp0src"
"%JAVA_HOME%\bin\javac.exe" -encoding UTF-8 Hello.java
if errorlevel 1 (
  echo.
  echo Build failed. See errors above.
  pause
  exit /b 1
)
"%JAVA_HOME%\bin\java.exe" Hello
echo.
echo Done. Press any key to close.
pause >nul