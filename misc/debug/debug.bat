@echo off
chcp 65001 >nul

REM Build the project first
cd ..\..\code
call build.bat
if errorlevel 1 (
    echo Build failed! Debug session aborted.
    pause
    exit /b 1
)
cd ..\misc\debug

REM Launch RemedyBG in a new window process
start "RemedyBG Debugger" remedybg\remedybg.exe debug.rdbg