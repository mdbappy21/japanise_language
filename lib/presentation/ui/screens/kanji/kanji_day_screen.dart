import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:japanise_language/presentation/state_holders/kanji_day_controller.dart';
import 'package:japanise_language/presentation/ui/screens/kanji/kanji_detail_screen.dart';
import 'package:japanise_language/presentation/ui/widgets/custom_app_bar.dart';
import 'package:japanise_language/presentation/ui/widgets/kanji_day_card.dart';

class KanjiDayScreen extends StatefulWidget {
  const KanjiDayScreen({
    super.key,
    required this.level,
    required this.weekFolder,
  });

  final String level;
  final String weekFolder;

  @override
  State<KanjiDayScreen> createState() =>
      _KanjiDayScreenState();
}

class _KanjiDayScreenState extends State<KanjiDayScreen> {
  late KanjiDayController _controller;

  @override
  void initState() {
    super.initState();

    _controller = Get.find();

    _controller.loadWeek(
      level: widget.level.toLowerCase(),
      weekFolder: widget.weekFolder,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),

      body: GetBuilder<KanjiDayController>(
        builder: (_) {
          if (_controller.loading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (_controller.week == null) {
            return const Center(
              child: Text("Week not found"),
            );
          }

          final week = _controller.week!;

          return Column(
            children: [
              _buildHeader(week),

              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: week.days.length,
                  itemBuilder: (_, index) {
                    final day = week.days[index];

                    return KanjiDayCard(
                      day: day,
                      onTap: () {
                        Get.to(
                              () => KanjiDetailScreen(
                            level: widget.level,
                            title: day.title,
                            file: day.file,
                            weekFolder: widget.weekFolder,
                            kanjiCount: day.kanjiCount,
                          ),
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

  Widget _buildHeader(dynamic week) {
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
            week.title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            week.theme,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 4),

          Text(week.themeEn),

          const SizedBox(height: 2),

          Text(week.themeBn),

          const SizedBox(height: 12),

          Text(
            "${week.totalDays} Days • ${week.totalKanji} Kanji",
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
}