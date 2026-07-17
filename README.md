# Namaz Vakti — İlk Sürüm

Android ve iOS için Flutter ile hazırlanmış tek kod tabanlı mobil uygulama projesidir.

## Tamamlanan özellikler

- İmsak, Güneş, Öğle, İkindi, Akşam ve Yatsı vakitleri
- Sıradaki vakit ve saniyelik geri sayım
- Türkiye'nin 81 ilinden şehir seçimi
- İsteğe bağlı telefon konumu
- Her namaz için ayrı bildirim açma/kapatma
- Vakit girince veya 5–60 dakika önce bildirim
- Bildirim sesi açma/kapatma ve test bildirimi
- İnternet olmadığında son indirilen takvimi gösterme
- Android ve iOS izin yapılandırmaları
- Temel model testleri

## Windows'ta Android APK oluşturma

Bilgisayarda Flutter ve Android Studio kuruluysa `scripts/android_apk_olustur.bat` dosyasını çalıştırın.

Oluşan dosya:

```text
build/app/outputs/flutter-apk/app-release.apk
```

Sadece projeyi hazırlamak için `scripts/kurulum_windows.bat` kullanılabilir.

## GitHub üzerinden APK oluşturma

Proje bir GitHub deposuna yüklendiğinde `.github/workflows/build-android.yml` çalıştırılabilir. İşlem sonunda `namaz-vakti-apk` adlı indirilebilir yapı oluşur.

## macOS / iOS

1. Flutter ve Xcode kurulu olmalıdır.
2. `scripts/kurulum_macos.command` dosyasını çalıştırın.
3. `ios/Runner.xcworkspace` dosyasını Xcode ile açın.
4. Apple geliştirici hesabı ve Bundle ID seçerek arşiv oluşturun.

## Vakit kaynağı

Uygulama AlAdhan Prayer Times API üzerinden Türkiye için `method=13` ve Hanefi ikindi için `school=1` parametrelerini kullanır. Mağaza yayını öncesinde farklı şehir ve tarihlerde resmî Diyanet vakitleriyle doğrulama yapılmalıdır.

## Bildirim planı

Uygulama ileriye dönük 12 gün için beş namaz bildirimi oluşturur. Böylece aynı anda en fazla 60 bildirim planlanır. Uygulama her açıldığında plan yenilenir.

## Dosyalar

- `lib/`: uygulama kaynak kodları
- `native_templates/`: Android ve iOS izin/yapılandırma şablonları
- `scripts/`: otomatik proje hazırlama ve APK oluşturma betikleri
- `test/`: temel model testleri
- `preview/`: ekran önizlemesi
- `assets/app_icon.png`: uygulama ikon taslağı
- `PRIVACY_POLICY_TR.md`: Türkçe gizlilik politikası taslağı
