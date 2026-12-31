@echo off

setlocal

chcp 65001 >nul



for %%i in ("%~dp0..") do set "ROOT=%%~fi"

set "SRC=%ROOT%\src"

set "ASSETS=%ROOT%\assets"

set "OUT=%ROOT%\build"



if not exist "%OUT%" mkdir "%OUT%"



echo [1/3] Compiling resource...

windres -I "%ASSETS%" "%ASSETS%\bcmd.rc" -O coff -o "%OUT%\bcmd.res"

if errorlevel 1 goto fail



echo [2/3] Compiling bcmd.cpp...

g++ -std=c++17 -mwindows -O2 -static -static-libstdc++ -static-libgcc "%SRC%\bcmd.cpp" "%OUT%\bcmd.res" -o "%OUT%\bcmd.exe" -finput-charset=UTF-8 -fexec-charset=UTF-8 -lws2_32 -liphlpapi -lpsapi -lshlwapi -lwinmm -lcomctl32 -lgdi32 -luser32 -ladvapi32 -lshell32 -lpowrprof -lwtsapi32 -ldwmapi

if errorlevel 1 goto fail



echo [3/3] Copying Web UI...

copy /y "%ASSETS%\gui.html" "%OUT%\gui.html" >nul

if errorlevel 1 goto fail



echo Build OK: "%OUT%\bcmd.exe"

exit /b 0



:fail

echo Build FAILED

exit /b 1

