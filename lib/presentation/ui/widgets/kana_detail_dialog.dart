import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/data/model/letter/kana_letter_model.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:japanise_language/data/services/kana_tts_service.dart';

enum KanaViewMode {
  preview,
  write,
  practice,
}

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
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            _buildContent(),

            const SizedBox(height: 16),

            Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceEvenly,

              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      currentMode = KanaViewMode.preview;
                    });
                  },
                  icon: const Icon(Icons.visibility),
                ),
                IconButton(
                  onPressed: () {
                    Get.find<KanaTtsService>().speak(widget.letter.character);
                  },
                  icon: const Icon(Icons.volume_up),
                ),

                IconButton(
                  onPressed: () {
                    setState(() {
                      currentMode = KanaViewMode.write;
                    });
                  },
                  icon: const Icon(Icons.edit),
                ),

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


  Widget _buildPreview() {
    return Container(
      height: 250,
      width: double.infinity,

      decoration: BoxDecoration(
        border: Border.all(),
        borderRadius: BorderRadius.circular(12),
      ),

      child: Center(
        child: SvgPicture.asset(
          'assets/strokes/${widget.alphabet}/${widget.letter.svgFile}',

          fit: BoxFit.contain,
        ),
      ),
    );
  }

  Widget _buildWriteMode() {
    return Container(
      height: 250,
      width: double.infinity,

      decoration: BoxDecoration(
        border: Border.all(),
        borderRadius: BorderRadius.circular(12),
      ),

      child: const Center(
        child: Text(
          'Write Mode',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }

  Widget _buildPracticeMode() {
    return Container(
      height: 250,
      width: double.infinity,

      decoration: BoxDecoration(
        border: Border.all(),
        borderRadius: BorderRadius.circular(12),
      ),

      child: const Center(
        child: Text(
          'Practice Mode',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }

  Widget _buildContent() {
    switch (currentMode) {

      case KanaViewMode.preview:
        return _buildPreview();

      case KanaViewMode.write:
        return _buildWriteMode();

      case KanaViewMode.practice:
        return _buildPracticeMode();
    }
  }
}