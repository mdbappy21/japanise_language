class ExampleModel {
  final String jp;
  final String reading;
  final String bn;

  ExampleModel({
    required this.jp,
    required this.reading,
    required this.bn,
  });

  factory ExampleModel.fromJson(Map<String, dynamic> json) {
    return ExampleModel(
      jp: json['jp'] ?? '',
      reading: json['reading'] ?? '',
      bn: json['bn'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'jp': jp,
    'reading': reading,
    'bn': bn,
  };
}