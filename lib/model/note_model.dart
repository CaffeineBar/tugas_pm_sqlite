class NoteModel {
  int? id;
  final String title;
  final String note;

  NoteModel({
    this.id,
    required this.title,
    required this.note,
  });

  Map<String, Object?> toJson() {
    return {
      "id": id,
      "title": title,
      "note": note,
    };
  }

  factory NoteModel.fromJson(Map<String, Object?> json) {
    return NoteModel(
      id: json["id"] as int?,
      title: json["title"] as String,
      note: json["note"] as String,
    );
  }
}