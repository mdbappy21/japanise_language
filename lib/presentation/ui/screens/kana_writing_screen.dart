import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/data/model/kana_stroke_data.dart';
import 'package:japanise_language/presentation/ui/widgets/custom_app_bar.dart';
import 'package:japanise_language/presentation/ui/widgets/kana_writing_widget.dart';

class KanaWritingScreen extends StatelessWidget {
  final StrokeData strokeData;

  const KanaWritingScreen({
    super.key,
    required this.strokeData,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 8),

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
                    '${strokeData.letter} লেখার নিয়ম',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1F4D43),
                    ),
                  ),
                ),
                const SizedBox(width: 48),
              ],
            ),

            const SizedBox(height: 10),

            Expanded(
              child: SingleChildScrollView(
                child: Center(
                  child: KanaWritingWidget(
                    strokeData: strokeData,
                    size: 230,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}