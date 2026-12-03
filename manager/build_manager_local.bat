@echo off
setlocal enabledelayedexpansion
rem Local build script: uses the complete XDK copied to C:\XEDK
set XEDK=C:\XEDK
set PATH=%XEDK%\bin\win32;%PATH%
set INCLUDE=%XEDK%\include\xbox
set LIB=%XEDK%\lib\xbox

cd /d "%~dp0\.."
if not exist build\obj\manager mkdir build\obj\manager

set MGR_CFLAGS=/nologo /O2 /MT /W4 /WX /Dinline=__inline /D_XBOX /DNDEBUG /Isrc /Imanager

echo [BT360_MANAGER] Compiling Aurora GUI app (Release ^| Xbox 360, /W4 /WX)...
cl.exe %MGR_CFLAGS% /c /Fobuild\obj\manager\ui_d3d9.obj manager\ui_d3d9.c
if errorlevel 1 exit /b 1

cl.exe %MGR_CFLAGS% /c /Fobuild\obj\manager\main.obj manager\main.c
if errorlevel 1 exit /b 1

echo [BT360_MANAGER] Linking build\bt360_manager.xex...
link.exe /nologo /OUT:build\bt360_manager.xex /XEXCONFIG:manager\xex.xml /SUBSYSTEM:XBOX /NODEFAULTLIB:xapilibd.lib /NODEFAULTLIB:libcmtd.lib /NODEFAULTLIB:d3d9d.lib /NODEFAULTLIB:d3dx9d.lib build\obj\manager\ui_d3d9.obj build\obj\manager\main.obj d3d9.lib d3dx9.lib xgraphics.lib xapilib.lib libcmt.lib xboxkrnl.lib
if errorlevel 1 exit /b 1

echo [BT360_MANAGER] Verifying XEX header...
imagexex.exe /DUMP build\bt360_manager.xex
