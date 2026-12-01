class Note {
  final String id; // timestamp, e.g. '1732600000000'
  final String title;
  final String courseCode; // e.g. 'CSCI 4311'
  final String sharedBy;
  final int week; // 1-14
  final String link; // https://drive.google.com/...
  final DateTime createdAt;
  final bool isFavourite;

  const Note({
    required this.id,
    required this.title,
    required this.courseCode,
    required this.sharedBy,
    required this.week,
    required this.link,
    required this.createdAt,
    this.isFavourite = false,
  });

  // make a copy with one difference
  Note copyWith({
    String? title,
    String? courseCode,
    String? sharedBy,
    int? week,
    String? link,
    bool? isFavourite,
  }) =>
      Note(
        id: id,
        title: title ?? this.title,
        courseCode: courseCode ?? this.courseCode,
        sharedBy: sharedBy ?? this.sharedBy,
        week: week ?? this.week,
        link: link ?? this.link,
        createdAt: createdAt,
        isFavourite: isFavourite ?? this.isFavourite,
      );

  // for NoteStorage (shared_preferences) in Milestone 2
  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'courseCode': courseCode,
        'sharedBy': sharedBy,
        'week': week,
        'link': link,
        'createdAt': createdAt.toIso8601String(),
        'isFavourite': isFavourite,
      };

  factory Note.fromJson(Map<String, dynamic> json) => Note(
        id: json['id'] as String,
        title: json['title'] as String,
        courseCode: json['courseCode'] as String,
        sharedBy: json['sharedBy'] as String,
        week: json['week'] as int,
        link: json['link'] as String,
        createdAt: DateTime.parse(json['createdAt'] as String),
        isFavourite: json['isFavourite'] as bool? ?? false,
      );
}

// '26 Oct 2026' without pulling in the intl package
String formatDate(DateTime d) {
  const months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  return '${d.day} ${months[d.month - 1]} ${d.year}';
}
