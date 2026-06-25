import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/data/model/letter/kana_letter_model.dart';
import 'package:japanise_language/data/services/kana_svg_service.dart';
import 'package:japanise_language/data/services/kana_tts_service.dart';
import 'package:japanise_language/presentation/state_holders/kana_animation_controller.dart';
import 'package:japanise_language/presentation/ui/widgets/kana_practice_widget.dart';
import 'package:japanise_language/presentation/ui/widgets/kana_stroke_animation_widget.dart';

enum KanaViewMode { preview, practice }

class KanaDetailDialog extends StatefulWidget {
  const KanaDetailDialog({
    super.key,
    required this.letter,
    required this.alphabet,
  });

  final KanaLetterModel letter;
  final String alphabet;

  @override
  State<KanaDetailDialog> createState() => _KanaDetailDialogState();
}

class _KanaDetailDialogState extends State<KanaDetailDialog> {
  KanaViewMode currentMode = KanaViewMode.preview;

  final animation = Get.find<KanaAnimationController>();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          mainAxisSize: MainAxisSize.min,

          children: [
            Text(
              widget.letter.character,
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 16),

            _buildContent(),

            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,

              children: [
                // Preview / Replay Animation
                IconButton(
                  onPressed: () async {
                    setState(() {
                      currentMode = KanaViewMode.preview;
                    });

                    final info = await Get.find<KanaSvgService>().parseSvg(
                      'assets/strokes/'
                      '${widget.alphabet}/'
                      '${widget.letter.svgFile}',
                    );

                    animation.startAnimation(strokeCount: info.strokeCount);
                  },
                  icon: const Icon(Icons.play_arrow),
                ),

                // Voice
                IconButton(
                  onPressed: () {
                    Get.find<KanaTtsService>().speak(widget.letter.character);
                  },
                  icon: const Icon(Icons.volume_up),
                ),

                // Practice
                IconButton(
                  onPressed: () {
                    setState(() {
                      currentMode = KanaViewMode.practice;
                    });
                  },
                  icon: const Icon(Icons.draw),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent() {
    switch (currentMode) {
      case KanaViewMode.preview:
        return _buildPreview();

      case KanaViewMode.practice:
        return _buildPracticeMode();
    }
  }

  Widget _buildPreview() {
    return Container(
      height: 250,
      width: double.infinity,

      decoration: BoxDecoration(
        border: Border.all(),
        borderRadius: BorderRadius.circular(12),
      ),

      child: KanaStrokeAnimationWidget(
        assetPath: 'assets/strokes/${widget.alphabet}/${widget.letter.svgFile}',
      ),
    );
  }

  Widget _buildPracticeMode() {
    final availableHeight = MediaQuery.sizeOf(context).height;

    return Container(
      height: availableHeight < 650 ? 300 : 360,
      width: double.infinity,

      decoration: BoxDecoration(
        border: Border.all(),
        borderRadius: BorderRadius.circular(12),
      ),

      clipBehavior: Clip.antiAlias,
      child: KanaPracticeWidget(
        assetPath: 'assets/strokes/${widget.alphabet}/${widget.letter.svgFile}',
        character: widget.letter.character,
      ),
    );
  }
}
