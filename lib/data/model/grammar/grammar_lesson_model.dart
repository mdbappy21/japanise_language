import 'package:japanise_language/data/model/grammar/grammar_rule_model.dart';

class GrammarLessonModel {
  final int lessonId;
  final String title;
  final String subtitle;
  final List<GrammarRuleModel> rules;

  GrammarLessonModel({
    required this.lessonId,
    required this.title,
    required this.subtitle,
    required this.rules,
  });

  factory GrammarLessonModel.fromJson(Map<String, dynamic> json) {
    return GrammarLessonModel(
      lessonId: json['lessonId'],
      title: json['title'],
      subtitle: json['subtitle'],
      rules: (json['rules'] as List)
          .map((e) => GrammarRuleModel.fromJson(e))
          .toList(),
    );
  }
}



