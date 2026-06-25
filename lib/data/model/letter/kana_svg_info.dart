class KanaSvgStrokePart {
  final int strokeNumber;
  final String silhouettePathData;
  final String guidePathData;

  const KanaSvgStrokePart({
    required this.strokeNumber,
    required this.silhouettePathData,
    required this.guidePathData,
  });
}

class KanaSvgInfo {
  final int strokeCount;
  final List<String> strokeIds;
  final List<String> pathIds;
  final List<KanaSvgStrokePart> strokeParts;
  final double viewBoxWidth;
  final double viewBoxHeight;
  final String svgContent;

  const KanaSvgInfo({
    required this.strokeCount,
    required this.strokeIds,
    required this.pathIds,
    required this.strokeParts,
    required this.viewBoxWidth,
    required this.viewBoxHeight,
    required this.svgContent,
  });
}
