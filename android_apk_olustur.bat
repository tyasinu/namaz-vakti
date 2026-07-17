@echo off
setlocal
call "%~dp0kurulum_windows.bat"
if errorlevel 1 exit /b 1
cd /d "%~dp0\.."
flutter test
if errorlevel 1 exit /b 1
flutter build apk --release
if errorlevel 1 exit /b 1
echo.
echo APK hazir:
echo %CD%\build\app\outputs\flutter-apk\app-release.apk
pause
