enum KanaCategoryType {
  basic,
  dakuten,
  handakuten,
}

extension KanaCategoryTypeExtension on KanaCategoryType {
  String get fileName {
    switch (this) {
      case KanaCategoryType.basic:
        return 'basic.json';

      case KanaCategoryType.dakuten:
        return 'dakuten.json';

      case KanaCategoryType.handakuten:
        return 'handakuten.json';
    }
  }

  String get title {
    switch (this) {
      case KanaCategoryType.basic:
        return 'Basic';

      case KanaCategoryType.dakuten:
        return 'Dakuten';

      case KanaCategoryType.handakuten:
        return 'Handakuten';
    }
  }
}