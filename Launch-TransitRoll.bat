@echo off
title TransitRoll App Launcher
cd /d "%~dp0"

echo Starting TransitRoll server...
start "TransitRoll Server" /min node server.js

timeout /t 2 /nobreak >nul

set "EDGE_PATH=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
set "EDGE_PATH64=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
set "CHROME_PATH=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
set "CHROME_PATH86=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"

if exist "%EDGE_PATH64%" (
    start "" "%EDGE_PATH64%" --app=http://localhost:3000 --window-size=1180,820
) else if exist "%EDGE_PATH%" (
    start "" "%EDGE_PATH%" --app=http://localhost:3000 --window-size=1180,820
) else if exist "%CHROME_PATH%" (
    start "" "%CHROME_PATH%" --app=http://localhost:3000 --window-size=1180,820
) else if exist "%CHROME_PATH86%" (
    start "" "%CHROME_PATH86%" --app=http://localhost:3000 --window-size=1180,820
) else (
    start "" http://localhost:3000
)

echo TransitRoll launched! Close the minimized "TransitRoll Server" window when finished.
