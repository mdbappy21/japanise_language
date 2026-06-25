import 'package:flutter/services.dart';
import 'package:japanise_language/data/model/letter/kana_svg_info.dart';

class KanaSvgService {
  Future<KanaSvgInfo> parseSvg(String assetPath) async {
    final svgText =
    await rootBundle.loadString(assetPath);

    final regex =
    RegExp(r'id="(z\d+d[\w\d]+)"');

    final matches =
    regex.allMatches(svgText);

    final strokeNumbers = <String>{};
    final pathIds = <String>[];

    for (final match in matches) {
      final id = match.group(1);

      if (id != null) {
        pathIds.add(id);

        final stroke =
        RegExp(r'd(\d+)')
            .firstMatch(id)
            ?.group(1);

        if (stroke != null) {
          strokeNumbers.add(stroke);
        }
      }
    }

    return KanaSvgInfo(
      strokeCount: strokeNumbers.length,
      strokeIds: strokeNumbers.toList(),
      pathIds: pathIds,
      svgContent: svgText,
    );
  }
}