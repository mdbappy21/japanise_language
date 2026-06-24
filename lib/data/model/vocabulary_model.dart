class VocabularyModel {
  final String word;
  final String reading;
  final String meaning;

  VocabularyModel({
    required this.word,
    required this.reading,
    required this.meaning,
  });

  factory VocabularyModel.fromJson(Map<String, dynamic> json) {
    return VocabularyModel(
      word: json['word'] ?? '',
      reading: json['reading'] ?? '',
      meaning: json['meaning'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'word': word,
    'reading': reading,
    'meaning': meaning,
  };
}