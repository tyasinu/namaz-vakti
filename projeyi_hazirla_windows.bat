@echo off
setlocal
cd /d "%~dp0\.."
where flutter >nul 2>nul
if errorlevel 1 (
  echo Flutter bulunamadi. Once Flutter ve Android Studio kurulmalidir.
  pause
  exit /b 1
)
flutter create --platforms=android,ios --org com.namazvakti .
if errorlevel 1 exit /b 1
flutter pub get
flutter analyze
flutter test
echo Proje hazirlandi.
pause
