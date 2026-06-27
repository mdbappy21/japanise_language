import 'package:japanise_language/data/model/grammar/grammar_example_model.dart';

class GrammarContentModel {
  final String meaning;
  final String structure;
  final List<String> explanation;
  final List<String> notes;
  final List<GrammarExampleModel> examples;

  GrammarContentModel({
    required this.meaning,
    required this.structure,
    required this.explanation,
    required this.notes,
    required this.examples,
  });

  factory GrammarContentModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return GrammarContentModel(
      meaning: json['meaning'] ?? '',
      structure: json['structure'] ?? '',
      explanation:
      (json['explanation'] as List?)
          ?.map((e) => e.toString())
          .toList() ??
          [],
      notes:
      (json['notes'] as List?)
          ?.map((e) => e.toString())
          .toList() ??
          [],
      examples:
      (json['examples'] as List?)
          ?.map(
            (e) => GrammarExampleModel.fromJson(
          Map<String, dynamic>.from(e),
        ),
      )
          .toList() ??
          [],
    );
  }
}