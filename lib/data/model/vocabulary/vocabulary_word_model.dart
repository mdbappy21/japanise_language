class VocabularyWordModel {
  final int id;
  final String jp;
  final String kanji;
  final String romaji;
  final String english;
  final String bangla;

  VocabularyWordModel({
    required this.id,
    required this.jp,
    required this.kanji,
    required this.romaji,
    required this.english,
    required this.bangla,
  });

  factory VocabularyWordModel.fromJson(Map<String, dynamic> json) {
    return VocabularyWordModel(
      id: json['id'],
      jp: json['jp'] ?? '',
      kanji: json['kanji'] ?? '',
      romaji: json['romaji'] ?? '',
      english: json['english'] ?? '',
      bangla: json['bangla'] ?? '',
    );
  }
}