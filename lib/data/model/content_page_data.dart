class ContentPageData {
  final String breadcrumbTitle;
  final String title;
  final String subtitle;
  final List<LessonItem> lessons;

  ContentPageData({
    required this.breadcrumbTitle,
    required this.title,
    required this.subtitle,
    required this.lessons,
  });
}

class LessonItem {
  final String code;
  final String rightText;
  final String title;
  final String subtitle;
  final bool locked;

  LessonItem({
    required this.code,
    required this.rightText,
    required this.title,
    required this.subtitle,
    this.locked = false,
  });
}