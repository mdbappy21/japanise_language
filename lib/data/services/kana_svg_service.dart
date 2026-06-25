import 'package:flutter/services.dart';
import 'package:japanise_language/data/model/letter/kana_svg_info.dart';

class KanaSvgService {
  Future<KanaSvgInfo> parseSvg(String assetPath) async {
    final svgText = await rootBundle.loadString(assetPath);

    final silhouetteRegex = RegExp(
      r'<path\b(?=[^>]*\bid="(z\d+d(\d+)[^"]*)")(?=[^>]*\bd="([^"]+)")[^>]*/>',
      dotAll: true,
    );
    final guideRegex = RegExp(
      r'<path\b(?=[^>]*\bclip-path="url\(#z(\d+)c(\d+[^"]*)\)")(?=[^>]*\bd="([^"]+)")[^>]*/>',
      dotAll: true,
    );

    final strokeNumbers = <String>{};
    final pathIds = <String>[];
    final silhouettes = <String, String>{};

    for (final match in silhouetteRegex.allMatches(svgText)) {
      final id = match.group(1)!;
      final strokeNumber = match.group(2)!;
      final pathData = match.group(3)!;

      pathIds.add(id);
      strokeNumbers.add(strokeNumber);
      silhouettes[id] = pathData;
    }

    final strokeParts = <KanaSvgStrokePart>[];

    for (final match in guideRegex.allMatches(svgText)) {
      final characterCode = match.group(1)!;
      final strokeSuffix = match.group(2)!;
      final guidePathData = match.group(3)!;
      final silhouetteId = 'z${characterCode}d$strokeSuffix';
      final silhouettePathData = silhouettes[silhouetteId];

      if (silhouettePathData == null) {
        continue;
      }

      final strokeNumber = int.parse(
        RegExp(r'^\d+').firstMatch(strokeSuffix)!.group(0)!,
      );

      strokeParts.add(
        KanaSvgStrokePart(
          strokeNumber: strokeNumber,
          silhouettePathData: silhouettePathData,
          guidePathData: guidePathData,
        ),
      );
    }

    final viewBoxMatch = RegExp(
      r'viewBox="[^"]*?([\d.]+)\s+([\d.]+)"',
    ).firstMatch(svgText);

    return KanaSvgInfo(
      strokeCount: strokeNumbers.length,
      strokeIds: strokeNumbers.toList(),
      pathIds: pathIds,
      strokeParts: strokeParts,
      viewBoxWidth: double.tryParse(viewBoxMatch?.group(1) ?? '') ?? 1024,
      viewBoxHeight: double.tryParse(viewBoxMatch?.group(2) ?? '') ?? 1024,
      svgContent: svgText,
    );
  }
}
