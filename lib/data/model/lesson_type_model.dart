class LessonTypeModel {
  final int order;
  final String id;
  final String title;
  final String subtitle;
  final String icon;
  final bool isPremium;
  final bool comingSoon;

  LessonTypeModel({
    required this.order,
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.isPremium,
    required this.comingSoon,
  });

  factory LessonTypeModel.fromJson(
      Map<String, dynamic> json) {
    return LessonTypeModel(
      order: json['order'],
      id: json['id'],
      title: json['title'],
      subtitle: json['subtitle'],
      icon: json['icon'],
      isPremium: json['isPremium'] ?? false,
      comingSoon: json['comingSoon'] ?? false,
    );
  }
}