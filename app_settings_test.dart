import 'package:flutter_test/flutter_test.dart';
import 'package:namaz_vakti/models/app_settings.dart';

void main() {
  test('Ayarları kaydedip yeniden okur', () {
    final AppSettings source = AppSettings.defaults();
    final AppSettings restored =
        AppSettings.fromJsonString(source.toJsonString());

    expect(restored.city, 'Konya');
    expect(restored.soundEnabled, isTrue);
    expect(restored.reminderMinutes['Fajr'], 15);
    expect(restored.enabledPrayers['Isha'], isTrue);
  });
}
