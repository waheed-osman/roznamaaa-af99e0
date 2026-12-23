class RoznamaDay {
  final int hijriDay;
  final String hijriMonthName;
  final int hijriYear;
  final String gregorianDateStr;
  final String dayNameArabic;
  final String historicalEvent;
  final String dailyVerse;

  RoznamaDay({
    required this.hijriDay,
    required this.hijriMonthName,
    required this.hijriYear,
    required this.gregorianDateStr,
    required this.dayNameArabic,
    required this.historicalEvent,
    required this.dailyVerse,
  });

  Map<String, dynamic> toJson() => {
        'hijriDay': hijriDay,
        'hijriMonthName': hijriMonthName,
        'hijriYear': hijriYear,
        'gregorianDateStr': gregorianDateStr,
        'dayNameArabic': dayNameArabic,
        'historicalEvent': historicalEvent,
        'dailyVerse': dailyVerse,
      };

  factory RoznamaDay.fromJson(Map<String, dynamic> json) => RoznamaDay(
        hijriDay: json['hijriDay'] ?? 15,
        hijriMonthName: json['hijriMonthName'] ?? 'رمضان',
        hijriYear: json['hijriYear'] ?? 1446,
        gregorianDateStr: json['gregorianDateStr'] ?? '16 مارس 2025',
        dayNameArabic: json['dayNameArabic'] ?? 'الأحد',
        historicalEvent: json['historicalEvent'] ?? 'ذكرى سنوية مباركة في التاريخ الإسلامي.',
        dailyVerse: json['dailyVerse'] ?? 'وَبَشِّرِ الصَّابِرِينَ',
      );
}
