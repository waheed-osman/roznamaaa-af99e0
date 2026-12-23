class NoteItem {
  final String id;
  final String title;
  final String content;
  final String dateStr;
  final bool isImportant;

  NoteItem({
    required this.id,
    required this.title,
    required this.content,
    required this.dateStr,
    this.isImportant = false,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'content': content,
        'dateStr': dateStr,
        'isImportant': isImportant,
      };

  factory NoteItem.fromJson(Map<String, dynamic> json) => NoteItem(
        id: json['id'] ?? DateTime.now().toIso8601String(),
        title: json['title'] ?? '',
        content: json['content'] ?? '',
        dateStr: json['dateStr'] ?? '',
        isImportant: json['isImportant'] ?? false,
      );
}
