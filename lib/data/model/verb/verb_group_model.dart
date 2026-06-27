import 'verb_model.dart';

class VerbGroupModel {
  final String group;
  final int totalVerbs;
  final List<VerbModel> verbs;

  VerbGroupModel({
    required this.group,
    required this.totalVerbs,
    required this.verbs,
  });

  factory VerbGroupModel.fromJson(Map<String, dynamic> json) {
    return VerbGroupModel(
      group: json['group'],
      totalVerbs: json['totalVerbs'],
      verbs: (json['verbs'] as List)
          .map((e) => VerbModel.fromJson(e))
          .toList(),
    );
  }
}