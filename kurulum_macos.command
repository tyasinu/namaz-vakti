#!/bin/bash
set -e
cd "$(dirname "$0")/.."

if ! command -v flutter >/dev/null 2>&1; then
  echo "Flutter bulunamadı. Önce Flutter SDK kurulmalı."
  exit 1
fi

flutter create --platforms=android,ios --org com.namazvakti --project-name namaz_vakti .
cp native_templates/android/app/src/main/AndroidManifest.xml android/app/src/main/AndroidManifest.xml
cp native_templates/android/app/build.gradle.kts android/app/build.gradle.kts
cp native_templates/ios/Runner/Info.plist ios/Runner/Info.plist
cp native_templates/ios/Runner/AppDelegate.swift ios/Runner/AppDelegate.swift
flutter pub get
dart run flutter_launcher_icons
flutter analyze

echo "Proje hazır. iOS için Xcode ile ios/Runner.xcworkspace dosyasını açın."
