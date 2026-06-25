class KanaSvgInfo {
  final int strokeCount;
  final List<String> strokeIds;
  final List<String> pathIds;
  final String svgContent;

  const KanaSvgInfo({
    required this.strokeCount,
    required this.strokeIds,
    required this.pathIds,
    required this.svgContent,
  });
}