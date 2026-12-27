@echo off
rem Copy the app into Tomcat as webapps\nathan-anita-or-leonid. Tomcat picks up the change by itself within seconds.
rem Usage: scripts\deploy.bat C:\path\to\apache-tomcat-8.5.100   (or set CATALINA_HOME)
rem Jenkins runs this same script in phase 2, so a manual deploy and a pipeline deploy are identical.
setlocal
set "TOMCAT=%~1"
if "%TOMCAT%"=="" set "TOMCAT=%CATALINA_HOME%"
set "APP_NAME=nathan-anita-or-leonid"
if not exist "%TOMCAT%\webapps" (
  echo Usage: deploy.bat C:\path\to\apache-tomcat-8.5.100 - no webapps folder found at "%TOMCAT%"
  exit /b 1
)
set "TARGET=%TOMCAT%\webapps\%APP_NAME%"
if exist "%TARGET%" rmdir /s /q "%TARGET%"
xcopy "%~dp0..\app" "%TARGET%\" /e /i /q /y >nul
if errorlevel 1 exit /b 1
echo Deployed to %TARGET%
echo Open http://localhost:8080/%APP_NAME%/
