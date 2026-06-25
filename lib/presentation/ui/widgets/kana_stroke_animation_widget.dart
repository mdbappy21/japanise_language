import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import 'package:japanise_language/data/model/letter/kana_svg_info.dart';
import 'package:japanise_language/data/services/kana_svg_service.dart';
import 'package:japanise_language/presentation/state_holders/kana_animation_controller.dart';

class KanaStrokeAnimationWidget extends StatefulWidget {
  const KanaStrokeAnimationWidget({super.key, required this.assetPath});

  final String assetPath;

  @override
  State<KanaStrokeAnimationWidget> createState() =>
      _KanaStrokeAnimationWidgetState();
}

class _KanaStrokeAnimationWidgetState extends State<KanaStrokeAnimationWidget> {
  final KanaSvgService svgService = Get.find<KanaSvgService>();
  final KanaAnimationController animation = Get.find<KanaAnimationController>();

  KanaSvgInfo? svgInfo;

  @override
  void initState() {
    super.initState();
    _loadSvg();
  }

  @override
  void didUpdateWidget(covariant KanaStrokeAnimationWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.assetPath != widget.assetPath) {
      _loadSvg();
    }
  }

  Future<void> _loadSvg() async {
    final info = await svgService.parseSvg(widget.assetPath);

    if (!mounted) {
      return;
    }

    svgInfo = info;

    animation.startAnimation(strokeCount: info.strokeCount);

    setState(() {});
  }

  @override
  void dispose() {
    animation.stopAnimation();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (svgInfo == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return Obx(() {
      return Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(
              '${animation.currentStroke.value}'
              ' / '
              '${animation.totalStrokes.value}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),

          Expanded(
            child: SvgPicture.string(
              _generateSvgForStroke(
                animation.currentStroke.value,
                animation.strokeProgress.value,
              ),
              fit: BoxFit.contain,
            ),
          ),
        ],
      );
    });
  }

  String _generateSvgForStroke(int currentStroke, double strokeProgress) {
    if (svgInfo == null) {
      return '';
    }

    var svg = svgInfo!.svgContent.replaceFirst(
      RegExp(r'<style\b[^>]*>.*?</style>', dotAll: true),
      '',
    );
    final silhouetteDefinitions = StringBuffer();

    for (final pathId in svgInfo!.pathIds) {
      final match = RegExp(r'd(\d+)').firstMatch(pathId);

      if (match == null) {
        continue;
      }

      final strokeNumber = int.parse(match.group(1)!);
      final pathPattern = RegExp(
        '<path\\b(?=[^>]*\\bid="$pathId")[^>]*/>',
        dotAll: true,
      );
      final pathMatch = pathPattern.firstMatch(svg);

      if (pathMatch == null) {
        continue;
      }

      silhouetteDefinitions.write(pathMatch.group(0));

      svg = svg.replaceFirst(
        pathPattern,
        strokeNumber < currentStroke
            ? '<use href="#$pathId" fill="#000"/>'
            : '',
      );
    }

    svg = svg.replaceFirst(
      '<defs>',
      '<defs>${silhouetteDefinitions.toString()}',
    );

    return svg.replaceAllMapped(
      RegExp(
        r'<path\b(?=[^>]*\bclip-path="url\(#z\d+c(\d+)[^"]*\)")[^>]*/>',
        dotAll: true,
      ),
      (pathMatch) {
        final strokeNumber = int.parse(pathMatch.group(1)!);

        if (strokeNumber != currentStroke) {
          return '';
        }

        final dashOffset = 3339 * (1 - strokeProgress.clamp(0.0, 1.0));
        return _withAttributes(
          pathMatch.group(0)!.replaceFirst(RegExp(r'\sstyle="[^"]*"'), ''),
          'fill="none" stroke="#000" stroke-width="128" '
          'stroke-linecap="round" stroke-linejoin="round" '
          'stroke-dasharray="3337" '
          'stroke-dashoffset="${dashOffset.toStringAsFixed(2)}"',
        );
      },
    );
  }

  String _withAttributes(String path, String attributes) {
    return path.replaceFirst(RegExp(r'\s*/>$'), ' $attributes/>');
  }
}
