import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:japanise_language/data/services/kana_svg_service.dart';
import 'package:japanise_language/presentation/state_holders/kana_animation_controller.dart';

class KanaPreviewWidget extends StatefulWidget {
  const KanaPreviewWidget({
    super.key,
    required this.assetPath,
  });

  final String assetPath;

  @override
  State<KanaPreviewWidget> createState() => _KanaPreviewWidgetState();
}

class _KanaPreviewWidgetState extends State<KanaPreviewWidget> {
  int strokeCount = 0;
  final KanaSvgService svgService = Get.find<KanaSvgService>();

  final KanaAnimationController animation = Get.find<KanaAnimationController>();
  @override
  void initState() {
    super.initState();

    _loadSvg();
  }
  Future<void> _loadSvg() async {

    final info =
    await svgService.parseSvg(
      widget.assetPath,
    );

    strokeCount = info.strokeCount;

    animation.startAnimation(
      strokeCount: strokeCount,
    );

    setState(() {});
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      width: double.infinity,


      child: Column(
        children: [

          Obx(() {
            return Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                '${animation.currentStroke.value}'
                    ' / '
                    '${animation.totalStrokes.value}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          }),

          Expanded(
            child: SvgPicture.asset(
              widget.assetPath,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}