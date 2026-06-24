class GrammarExampleModel {
  final String jp;
  final String bn;
  final String romaji;

  GrammarExampleModel({
    required this.jp,
    required this.bn,
    required this.romaji,
  });

  factory GrammarExampleModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return GrammarExampleModel(
      jp: json['jp'] ?? '',
      bn: json['bn'] ?? '',
      romaji: json['romaji'] ?? '',
    );
  }
}