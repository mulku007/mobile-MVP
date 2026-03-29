class Document {
  int? id;
  int agrId;
  String filePath;

  Document({this.id, required this.agrId, required this.filePath});

  Map<String, dynamic> toMap() {
    return {'id': id, 'agrId': agrId, 'filePath': filePath};
  }

  factory Document.fromMap(Map<String, dynamic> map) {
    return Document(
      id: map['id'],
      agrId: map['agrId'],
      filePath: map['filePath'],
    );
  }
}
