class Note {
  int? id;
  String title;
  String description;
  String date;
  bool isPinned; 

  Note({
    this.id,
    required this.title,
    required this.description,
    required this.date,
    this.isPinned = false,
  });

  // Convert Note -> Map (for DB)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'date': date,
      'isPinned': isPinned ? 1 : 0, // store bool as int
    };
  }

  // Convert Map -> Note (from DB)
  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      date: map['date'],
      isPinned: map['isPinned'] == 1, // convert int back to bool
    );
  }
}
