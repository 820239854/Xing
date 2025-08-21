@echo off

REM Build the project first
cd ..\..\code
call build.bat
cd ..\misc\debug

REM Launch RemedyBG with saved session
remedybg\remedybg.exe debug.rdbg