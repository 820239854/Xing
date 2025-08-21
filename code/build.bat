@echo off
chcp 65001 >nul

REM Initialize Visual Studio 2022 environment
call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvarsall.bat" x64 2>nul 1>nul
if errorlevel 1 (
    call "C:\Program Files\Microsoft Visual Studio\2022\Professional\VC\Auxiliary\Build\vcvarsall.bat" x64 2>nul 1>nul
)
if errorlevel 1 (
    call "C:\Program Files\Microsoft Visual Studio\2022\Enterprise\VC\Auxiliary\Build\vcvarsall.bat" x64 2>nul 1>nul
)

REM Build the project
mkdir ..\build 2>nul
pushd ..\build
cl -Zi ..\code\win32_handmade.cpp user32.lib gdi32.lib
popd