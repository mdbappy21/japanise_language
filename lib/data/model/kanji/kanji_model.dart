import 'package:japanise_language/data/model/kanji/example_model.dart';
import 'package:japanise_language/data/model/vocabulary/vocabulary_model.dart';

class KanjiModel {
  final int id;
  final String kanji;
  final String meaning;
  final String meaningEn;
  final String kunyomi;
  final String onyomi;
  final String mnemonic;
  final String note;

  final List<VocabularyModel> vocabulary;
  final List<ExampleModel> examples;

  KanjiModel({
    required this.id,
    required this.kanji,
    required this.meaning,
    required this.meaningEn,
    required this.kunyomi,
    required this.onyomi,
    required this.mnemonic,
    required this.note,
    required this.vocabulary,
    required this.examples,
  });

  factory KanjiModel.fromJson(Map<String, dynamic> json) {
    return KanjiModel(
      id: json['id'],
      kanji: json['kanji'] ?? '',
      meaning: json['meaning'] ?? '',
      meaningEn: json['meaningEn'] ?? '',
      kunyomi: json['kunyomi'] ?? '',
      onyomi: json['onyomi'] ?? '',
      mnemonic: json['mnemonic'] ?? '',
      note: json['note'] ?? '',
      vocabulary: (json['vocabulary'] as List? ?? [])
          .map((e) => VocabularyModel.fromJson(e))
          .toList(),
      examples: (json['examples'] as List? ?? [])
          .map((e) => ExampleModel.fromJson(e))
          .toList(),
    );
  }
}