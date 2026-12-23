import 'package:flutter_test/flutter_test.dart';
import 'package:roznamaaa/models/roznama_day.dart';
import 'package:roznamaaa/models/note_item.dart';
import 'package:roznamaaa/models/prayer_time.dart';

void main() {
  group('Roznama Model Tests', () {
    test('RoznamaDay creation and serialization', () {
      final day = RoznamaDay(
        hijriDay: 1,
        hijriMonthName: 'رمضان',
        hijriYear: 1446,
        gregorianDateStr: '1 مارس 2025',
        dayNameArabic: 'السبت',
        historicalEvent: 'حدث تاريخي عظيم',
        dailyVerse: 'آية كريمة',
      );

      final json = day.toJson();
      expect(json['hijriDay'], 1);
      expect(json['hijriMonthName'], 'رمضان');

      final fromJson = RoznamaDay.fromJson(json);
      expect(fromJson.hijriDay, day.hijriDay);
      expect(fromJson.historicalEvent, day.historicalEvent);
    });

    test('NoteItem creation and serialization', () {
      final note = NoteItem(
        id: '123',
        title: 'تجربة',
        content: 'محتوى تجريبي',
        dateStr: '1 رمضان',
        isImportant: true,
      );

      final json = note.toJson();
      expect(json['id'], '123');
      expect(json['isImportant'], true);

      final decoded = NoteItem.fromJson(json);
      expect(decoded.title, 'تجربة');
    });

    test('PrayerTime copyWith test', () {
      final prayer = PrayerTime(nameArabic: 'الفجر', time: '04:30 ص', isEnabled: true);
      final updated = prayer.copyWith(isEnabled: false);

      expect(updated.nameArabic, 'الفجر');
      expect(updated.isEnabled, false);
    });
  });
}
