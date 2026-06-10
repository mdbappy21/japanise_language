import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/data/model/content_page_data.dart';
import 'package:japanise_language/data/model/kana_stroke_data.dart';
import 'package:japanise_language/presentation/ui/screens/kana_writing_screen.dart';
import 'package:japanise_language/presentation/ui/widgets/custom_app_bar.dart';

class KanaLessonScreen extends StatelessWidget {
  final LessonItem lessonItem;

  KanaLessonScreen({
    super.key,
    required this.lessonItem,
  });

  @override
  Widget build(BuildContext context) {
    final List<KanaItem> letters = _getLettersByLessonCode(lessonItem.code);

    return Scaffold(
      appBar: const CustomAppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: Column(
          children: [
            const SizedBox(height: 12),

            Row(
              children: [
                IconButton(
                  onPressed: () => Get.back(id: 1),
                  icon: const Icon(
                    Icons.arrow_back,
                    color: Color(0xFF1F4D43),
                  ),
                ),
                Expanded(
                  child: Text(
                    lessonItem.title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1F4D43),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 48),
              ],
            ),

            const SizedBox(height: 8),

            Text(
              lessonItem.subtitle,
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey.shade600,
              ),
            ),

            const SizedBox(height: 24),

            Expanded(
              child: GridView.builder(
                itemCount: letters.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 5,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.6,
                ),
                itemBuilder: (context, index) {
                  final KanaItem item = letters[index];

                  return InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: () {
                      final StrokeData? strokeData = kanaStrokeMap[item.kana];

                      if (strokeData == null) {
                        Get.snackbar(
                          'Coming Soon',
                          '${item.kana} stroke data not added yet',
                          snackPosition: SnackPosition.BOTTOM,
                        );
                        return;
                      }

                      Get.to(
                            () => KanaWritingScreen(strokeData: strokeData),
                        id: 1,
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          color: const Color(0xFFE7A4AE),
                        ),
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.04),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            item.kana,
                            style: const TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF263B35),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            item.romaji,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFFE05B70),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item.bangla,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  final Map<String, StrokeData> kanaStrokeMap = {
    'あ': StrokeData(
      letter: 'あ',
      strokes: [
        Path()
          ..moveTo(70, 80)
          ..quadraticBezierTo(130, 100, 220, 70),
        Path()
          ..moveTo(145, 40)
          ..quadraticBezierTo(120, 140, 140, 220),
        Path()
          ..moveTo(70, 220)
          ..quadraticBezierTo(130, 120, 240, 170)
          ..quadraticBezierTo(220, 250, 120, 235),
      ],
    ),
  };






  List<KanaItem> _getLettersByLessonCode(String code) {
    switch (code) {
      case 'H-01':
        return [
          KanaItem(kana: 'あ', romaji: 'A', bangla: 'আ'),
          KanaItem(kana: 'い', romaji: 'I', bangla: 'ই'),
          KanaItem(kana: 'う', romaji: 'U', bangla: 'উ'),
          KanaItem(kana: 'え', romaji: 'E', bangla: 'এ'),
          KanaItem(kana: 'お', romaji: 'O', bangla: 'ও'),
        ];

      case 'H-02':
        return [
          KanaItem(kana: 'か', romaji: 'KA', bangla: 'কা'),
          KanaItem(kana: 'き', romaji: 'KI', bangla: 'কি'),
          KanaItem(kana: 'く', romaji: 'KU', bangla: 'কু'),
          KanaItem(kana: 'け', romaji: 'KE', bangla: 'কে'),
          KanaItem(kana: 'こ', romaji: 'KO', bangla: 'কো'),
        ];

      case 'H-03':
        return [
          KanaItem(kana: 'さ', romaji: 'SA', bangla: 'সা'),
          KanaItem(kana: 'し', romaji: 'SHI', bangla: 'শি'),
          KanaItem(kana: 'す', romaji: 'SU', bangla: 'সু'),
          KanaItem(kana: 'せ', romaji: 'SE', bangla: 'সে'),
          KanaItem(kana: 'そ', romaji: 'SO', bangla: 'সো'),
        ];

      default:
        return [];
    }
  }
}

class KanaItem {
  final String kana;
  final String romaji;
  final String bangla;

  KanaItem({
    required this.kana,
    required this.romaji,
    required this.bangla,
  });
}