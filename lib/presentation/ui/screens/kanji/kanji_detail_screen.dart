import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:japanise_language/presentation/state_holders/kanji_detail_controller.dart';
import 'package:japanise_language/presentation/ui/widgets/custom_app_bar.dart';
import 'package:japanise_language/presentation/ui/widgets/kanji_expansion_tile.dart';

class KanjiDetailScreen extends StatefulWidget {
  const KanjiDetailScreen({
    super.key,
    required this.level,

    required this.title,
    required this.file,

    this.weekFolder,
    this.kanjiCount = 0,
  });

  final String level;

  /// Lesson title (N4/N5) or Day title (N3)
  final String title;

  /// lesson_01.json or day_01.json
  final String file;

  /// Only required for N3
  final String? weekFolder;

  final int kanjiCount;

  @override
  State<KanjiDetailScreen> createState() =>
      _KanjiDetailScreenState();
}

class _KanjiDetailScreenState
    extends State<KanjiDetailScreen> {
  late KanjiDetailController _controller;

  bool get _isN3 =>
      widget.level.toLowerCase() == 'n3';

  @override
  void initState() {
    super.initState();

    _controller = Get.find();

    if (_isN3) {
      _controller.loadDay(
        level: widget.level.toLowerCase(),
        weekFolder: widget.weekFolder!,
        file: widget.file,
      );
    } else {
      _controller.loadLesson(
        level: widget.level.toLowerCase(),
        file: widget.file,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),

      body: GetBuilder<KanjiDetailController>(
        builder: (_) {
          if (_controller.loading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (_controller.lesson == null) {
            return const Center(
              child: Text("Lesson not found"),
            );
          }

          return Column(
            children: [
              _buildHeader(),

              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  itemCount:
                  _controller.lesson!.kanjis.length,
                  itemBuilder: (_, index) {
                    final kanji =
                    _controller.lesson!.kanjis[index];

                    return KanjiExpansionTile(
                      kanji: kanji,
                      onPlay: () {
                        _openPlayBottomSheet(kanji);
                      },
                      onPractice: () {
                        _openPracticeBottomSheet(kanji);
                      },
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildHeader() {
    final lesson = _controller.lesson!;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Text(
            lesson.theme.isNotEmpty
                ? lesson.theme
                : widget.title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          if (lesson.themeEn.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              lesson.themeEn,
              style: TextStyle(
                color: Colors.grey.shade700,
              ),
            ),
          ],

          if (lesson.themeBn.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              lesson.themeBn,
              style: TextStyle(
                color: Colors.grey.shade700,
              ),
            ),
          ],

          const SizedBox(height: 8),

          Text(
            "${lesson.kanjis.length} Kanji",
            style: TextStyle(
              color: Colors.grey.shade600,
            ),
          ),

          const SizedBox(height: 10),

          const Divider(height: 1),
        ],
      ),
    );
  }

  void _openPlayBottomSheet(dynamic kanji) {
    // Next Part
  }

  void _openPracticeBottomSheet(dynamic kanji) {
    // Next Part
  }
}