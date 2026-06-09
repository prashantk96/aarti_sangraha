class FavoriteModel {
  final String id;
  final String userId;
  final String aartiId;

  const FavoriteModel({
    required this.id,
    required this.userId,
    required this.aartiId,
  });

  factory FavoriteModel.fromJson(Map<String, dynamic> json) {
    return FavoriteModel(
      id: json['id'],
      userId: json['user_id'],
      aartiId: json['aarti_id'],
    );
  }
}
