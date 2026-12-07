class JournalEntry {
  final int? id;
  final String title;
  final String cardName;
  final String reflection;
  final String date;

  const JournalEntry({
    this.id,
    required this.title,
    required this.cardName,
    required this.reflection,
    required this.date,
  });

  // Convert JSON data into a JournalEntry object.
  factory JournalEntry.fromJson(Map<String, dynamic> json) {
    return JournalEntry(
      id: json['id'] == null ? null : int.tryParse(json['id'].toString()),
      title: json['title']?.toString() ?? '',
      cardName: json['card_name']?.toString() ?? '',
      reflection: json['reflection']?.toString() ?? '',
      date: json['date']?.toString() ?? '',
    );
  }

  // Convert a JournalEntry object into JSON.
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'card_name': cardName,
      'reflection': reflection,
      'date': date,
    };
  }

  // Create an updated copy of an entry.
  JournalEntry copyWith({
    int? id,
    String? title,
    String? cardName,
    String? reflection,
    String? date,
  }) {
    return JournalEntry(
      id: id ?? this.id,
      title: title ?? this.title,
      cardName: cardName ?? this.cardName,
      reflection: reflection ?? this.reflection,
      date: date ?? this.date,
    );
  }
}
