class BookmarkModel {
  final String id;
  final String userId;
  final String aartiId;

  const BookmarkModel({
    required this.id,
    required this.userId,
    required this.aartiId,
  });

  factory BookmarkModel.fromJson(Map<String, dynamic> json) {
    return BookmarkModel(
      id: json['id'],
      userId: json['user_id'],
      aartiId: json['aarti_id'],
    );
  }
}
