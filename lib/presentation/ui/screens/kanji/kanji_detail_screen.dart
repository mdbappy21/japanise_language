import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/data/model/kanji_lesson_item_model.dart';
import 'package:japanise_language/presentation/state_holders/kanji_detail_controller.dart';
import 'package:japanise_language/presentation/ui/widgets/custom_app_bar.dart';
import 'package:japanise_language/presentation/ui/widgets/kanji_expansion_tile.dart';

class KanjiDetailScreen extends StatefulWidget {
  const KanjiDetailScreen({
    super.key,
    required this.level,
    required this.lesson,
  });

  final String level;
  final KanjiLessonItemModel lesson;

  @override
  State<KanjiDetailScreen> createState() =>
      _KanjiDetailScreenState();
}

class _KanjiDetailScreenState
    extends State<KanjiDetailScreen> {
  late KanjiDetailController _controller;

  @override
  void initState() {
    super.initState();

    _controller = Get.find();

    _controller.loadLesson(
      level: widget.level.toLowerCase(),
      file: widget.lesson.file,
    );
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
                        _openPracticeBottomSheet(
                          kanji,
                        );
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
            widget.lesson.title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            "${widget.lesson.kanjiCount} Kanji",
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