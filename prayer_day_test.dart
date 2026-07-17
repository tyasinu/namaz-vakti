import 'package:flutter_test/flutter_test.dart';
import 'package:namaz_vakti/models/prayer_day.dart';

void main() {
  test('API cevabını Türkçe vakit modeline çevirir', () {
    final PrayerDay day = PrayerDay.fromApi(<String, dynamic>{
      'date': <String, dynamic>{
        'gregorian': <String, dynamic>{'date': '16-07-2026'},
        'hijri': <String, dynamic>{
          'day': '1',
          'year': '1448',
          'month': <String, dynamic>{'number': 2},
        },
      },
      'timings': <String, dynamic>{
        'Fajr': '03:50 (TRT)',
        'Sunrise': '05:33 (TRT)',
        'Dhuhr': '13:01 (TRT)',
        'Asr': '16:53 (TRT)',
        'Maghrib': '20:18 (TRT)',
        'Isha': '21:54 (TRT)',
      },
      'meta': <String, dynamic>{'timezone': 'Europe/Istanbul'},
    });

    expect(day.date, DateTime(2026, 7, 16));
    expect(day.hijriLabel, '1 Safer 1448');
    expect(day.timings['Dhuhr'], '13:01');
    expect(day.timeFor('Maghrib'), DateTime(2026, 7, 16, 20, 18));
  });
}
