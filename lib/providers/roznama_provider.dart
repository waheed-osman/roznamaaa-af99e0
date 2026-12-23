import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/note_item.dart';
import '../models/prayer_time.dart';
import '../models/roznama_day.dart';

class RoznamaProvider extends ChangeNotifier {
  RoznamaDay _currentDay = RoznamaDay(
    hijriDay: 15,
    hijriMonthName: 'رمضان',
    hijriYear: 1446,
    gregorianDateStr: '16 مارس 2025',
    dayNameArabic: 'الأحد',
    historicalEvent: 'نزول الصحيفة الأولى وتأسيس المعالم الكبرى في التاريخ الإسلامي والحضاري.',
    dailyVerse: 'شهر رمضان الذي أنزل فيه القرآن هدى للناس وبينات من الهدى والفرقان',
  );

  List<PrayerTime> _prayers = [
    PrayerTime(nameArabic: 'الفجر', time: '04:32 ص', isEnabled: true),
    PrayerTime(nameArabic: 'الشروق', time: '05:58 ص', isEnabled: true),
    PrayerTime(nameArabic: 'الظهر', time: '12:05 م', isEnabled: true),
    PrayerTime(nameArabic: 'العصر', time: '03:28 م', isEnabled: true),
    PrayerTime(nameArabic: 'المغرب', time: '06:12 م', isEnabled: true),
    PrayerTime(nameArabic: 'العشاء', time: '07:35 م', isEnabled: true),
  ];

  List<NoteItem> _notes = [];
  bool _adhanNotificationActive = true;
  String _cityName = 'القاهرة، مصر';

  RoznamaDay get currentDay => _currentDay;
  List<PrayerTime> get prayers => _prayers;
  List<NoteItem> get notes => _notes;
  bool get adhanNotificationActive => _adhanNotificationActive;
  String get cityName => _cityName;

  RoznamaProvider() {
    _loadData();
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    
    // Load city
    _cityName = prefs.getString('city_name') ?? 'القاهرة، مصر';
    _adhanNotificationActive = prefs.getBool('adhan_active') ?? true;

    // Load notes
    final notesString = prefs.getString('roznama_notes');
    if (notesString != null) {
      try {
        final List decoded = jsonDecode(notesString);
        _notes = decoded.map((e) => NoteItem.fromJson(e)).toList();
      } catch (_) {}
    } else {
      // Default initial note
      _notes = [
        NoteItem(
          id: '1',
          title: 'أفكار لليالي رمضان المباركة',
          content: 'قراءة جزئين من القرآن الكريم يومياً، قيام الليل، وصلة الرحم والدعاء للمسلمين.',
          dateStr: '15 رمضان 1446',
          isImportant: true,
        ),
      ];
    }
    notifyListeners();
  }

  Future<void> saveNotes() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(_notes.map((e) => e.toJson()).toList());
    await prefs.setString('roznama_notes', encoded);
  }

  void addNote(String title, String content, bool isImportant) {
    final newNote = NoteItem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      content: content,
      dateStr: '${_currentDay.hijriDay} ${_currentDay.hijriMonthName} ${_currentDay.hijriYear}',
      isImportant: isImportant,
    );
    _notes.insert(0, newNote);
    saveNotes();
    notifyListeners();
  }

  void deleteNote(String id) {
    _notes.removeWhere((element) => element.id == id);
    saveNotes();
    notifyListeners();
  }

  void togglePrayerNotification(int index) {
    _prayers[index] = _prayers[index].copyWith(isEnabled: !_prayers[index].isEnabled);
    notifyListeners();
  }

  void toggleAdhanGlobal(bool value) {
    _adhanNotificationActive = value;
    SharedPreferences.getInstance().then((p) => p.setBool('adhan_active', value));
    notifyListeners();
  }

  void updateCity(String newCity) {
    _cityName = newCity;
    SharedPreferences.getInstance().then((p) => p.setString('city_name', newCity));
    notifyListeners();
  }

  void selectDate(int day, String month, int year, String gregorian, String dayName, String event, String verse) {
    _currentDay = RoznamaDay(
      hijriDay: day,
      hijriMonthName: month,
      hijriYear: year,
      gregorianDateStr: gregorian,
      dayNameArabic: dayName,
      historicalEvent: event,
      dailyVerse: verse,
    );
    notifyListeners();
  }
}
