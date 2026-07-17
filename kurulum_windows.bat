@echo off
setlocal
cd /d "%~dp0\.."
where flutter >nul 2>nul
if errorlevel 1 (
  echo Flutter bulunamadi. Once Flutter SDK kurulmali.
  pause
  exit /b 1
)

flutter create --platforms=android,ios --org com.namazvakti --project-name namaz_vakti .
if errorlevel 1 exit /b 1

copy /Y "native_templates\android\app\src\main\AndroidManifest.xml" "android\app\src\main\AndroidManifest.xml" >nul
copy /Y "native_templates\android\app\build.gradle.kts" "android\app\build.gradle.kts" >nul
copy /Y "native_templates\ios\Runner\Info.plist" "ios\Runner\Info.plist" >nul
copy /Y "native_templates\ios\Runner\AppDelegate.swift" "ios\Runner\AppDelegate.swift" >nul

flutter pub get
dart run flutter_launcher_icons
flutter analyze

echo.
echo Proje hazir. Android APK icin: flutter build apk --release
pause
