import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:japanise_language/presentation/state_holders/kanji_week_controller.dart';
import 'package:japanise_language/presentation/ui/screens/kanji/kanji_day_screen.dart';
import 'package:japanise_language/presentation/ui/widgets/custom_app_bar.dart';
import 'package:japanise_language/presentation/ui/widgets/kanji_week_card.dart';

class KanjiWeekScreen extends StatefulWidget {
  const KanjiWeekScreen({
    super.key,
    required this.level,
  });

  final String level;

  @override
  State<KanjiWeekScreen> createState() =>
      _KanjiWeekScreenState();
}

class _KanjiWeekScreenState
    extends State<KanjiWeekScreen> {
  late KanjiWeekController _controller;

  @override
  void initState() {
    super.initState();

    _controller = Get.find();

    _controller.loadWeeks(widget.level.toLowerCase());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),

      body: GetBuilder<KanjiWeekController>(
        builder: (_) {
          if (_controller.loading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (_controller.weeks == null) {
            return const Center(
              child: Text("No Weeks Found"),
            );
          }

          final weeks = _controller.weeks!.weeks;

          return ListView.builder(
            padding: const EdgeInsets.all(16),

            itemCount: weeks.length,

            itemBuilder: (_, index) {
              final week = weeks[index];

              return KanjiWeekCard(
                week: week,
                onTap: () {
                  Get.to(
                        () => KanjiDayScreen(
                      level: widget.level,
                      weekFolder: "week_${week.week}",
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}