class AartiModel {
  final String id;
  final String title;
  final String lyrics;
  final String? audioUrl;
  final String? imageUrl;
  final String language;
  final String categoryId;

  const AartiModel({
    required this.id,
    required this.title,
    required this.lyrics,
    required this.categoryId,
    required this.language,
    this.audioUrl,
    this.imageUrl,
  });

  factory AartiModel.fromJson(Map<String, dynamic> json) {
    return AartiModel(
      id: json['id'],
      title: json['title'],
      lyrics: json['lyrics'],
      categoryId: json['category_id'],
      language: json['language'] ?? 'marathi',
      audioUrl: json['audio_url'],
      imageUrl: json['image_url'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'lyrics': lyrics,
      'category_id': categoryId,
      'language': language,
      'audio_url': audioUrl,
      'image_url': imageUrl,
    };
  }
}
