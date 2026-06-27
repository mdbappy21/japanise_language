import 'grammar_content_model.dart';

class GrammarRuleModel {
  final int id;
  final String ruleTitle;
  final String shortMeaning;
  final GrammarContentModel content;

  GrammarRuleModel({
    required this.id,
    required this.ruleTitle,
    required this.shortMeaning,
    required this.content,
  });

  factory GrammarRuleModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return GrammarRuleModel(
      id: json['id'] ?? 0,
      ruleTitle: json['ruleTitle'] ?? '',
      shortMeaning: json['shortMeaning'] ?? '',
      content: GrammarContentModel.fromJson(
        Map<String, dynamic>.from(
          json['content'] ?? {},
        ),
      ),
    );
  }
}