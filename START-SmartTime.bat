@echo off
title SmartTime
cd /d "%~dp0"
echo.
echo   SmartTime is starting. The first time takes about a minute.
echo.
if not exist "tools\launch.php" goto notextracted
set "PHPEXE="
for %%D in (C D E F) do if not defined PHPEXE if exist "%%D:\xampp\php\php.exe" set "PHPEXE=%%D:\xampp\php\php.exe"
if not defined PHPEXE for /f "delims=" %%P in ('where php 2^>nul') do if not defined PHPEXE set "PHPEXE=%%P"
if not defined PHPEXE goto noxampp

:run
"%PHPEXE%" tools\launch.php
echo.
pause
exit /b

:notextracted
echo   Please extract the ZIP first: right-click it, choose "Extract All",
echo   open the new folder, and double-click START-SmartTime there.
echo.
pause
exit /b

:noxampp
echo   SmartTime needs XAMPP, a free program with PHP and MySQL. It is not installed yet.
echo.
where winget >nul 2>nul || goto download
choice /c YN /m "  Download and install XAMPP now"
if errorlevel 2 goto download
winget install --id ApacheFriends.Xampp.8.2 -e --accept-package-agreements --accept-source-agreements
if exist "C:\xampp\php\php.exe" (
  set "PHPEXE=C:\xampp\php\php.exe"
  goto run
)

:download
echo.
echo   1. Press a key to open the XAMPP download page.
echo   2. Download XAMPP for Windows and install it. Press Next on every page.
echo   3. Double-click START-SmartTime again.
echo.
pause
start "" https://www.apachefriends.org/download.html
exit /b
