import 'package:japanise_language/data/model/letter/kana_letter_model.dart';

class KanaGroupModel {
  final String title;
  final String  type;
  final List<KanaLetterModel> letters;

  const KanaGroupModel({
    required this.title,
    required this.type,
    required this.letters,
  });

  factory KanaGroupModel.fromJson(Map<String, dynamic> json) {
    return KanaGroupModel(
      title: json['title'] ?? '',
      type: json['type'] ?? '',
      letters: (json['letters'] as List<dynamic>? ?? [])
          .map((e) => KanaLetterModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'type': type,
      'letters': letters.map((e) => e.toJson()).toList(),
    };
  }
}