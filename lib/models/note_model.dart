class NoteModel {
  String? id;
  String title;
  String description;

  NoteModel({
    this.id,
    required this.title,
    required this.description,
  });

  factory NoteModel.fromJson(
      Map<String, dynamic> json,
      String documentId,
      ) {
    return NoteModel(
      id: documentId,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
    };
  }
}