class PrayerTime {
  final String nameArabic;
  final String time;
  final bool isEnabled;

  PrayerTime({
    required this.nameArabic,
    required this.time,
    this.isEnabled = true,
  });

  PrayerTime copyWith({bool? isEnabled}) {
    return PrayerTime(
      nameArabic: nameArabic,
      time: time,
      isEnabled: isEnabled ?? this.isEnabled,
    );
  }
}
