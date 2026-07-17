#!/bin/bash
set -e
cd "$(dirname "$0")/.."
if ! command -v flutter >/dev/null 2>&1; then
  echo "Flutter bulunamadı. Önce Flutter ve Xcode kurulmalıdır."
  exit 1
fi
flutter create --platforms=android,ios --org com.namazvakti .
flutter pub get
flutter analyze
flutter test
echo "Proje hazırlandı."
