import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/data/model/lesson_type_model.dart';
import 'package:japanise_language/data/model/level_model.dart';
import 'package:japanise_language/presentation/state_holders/home/home_controller.dart';
import 'package:japanise_language/presentation/ui/screens/kanji/kanji_lesson_screen.dart';
import 'package:japanise_language/presentation/ui/utils/lesson_navigator.dart';
import 'package:japanise_language/presentation/ui/widgets/app_drawer.dart';
import 'package:japanise_language/presentation/ui/widgets/app_floating_action_button.dart';
import 'package:japanise_language/presentation/ui/widgets/custom_app_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(),
      appBar: const CustomAppBar(),
      floatingActionButton: const AppFloatingActionButton(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  children: [
                    Text(
                      '"জাপানিজ ভাষা শেখা আর কঠিন নয়"',
                      style: TextStyle(fontWeight: .w700, fontSize: 24),
                      textAlign: .center,
                    ),
                    SizedBox(height: 16),
                    Text(
                      '- শূন্য থেকে শুরু করে আপনিও জাপানি ভাষায় সাবলীল হতে পারবেন। আমরা আছি আপনার পাশে - ',
                      style: TextStyle(fontWeight: .w500, fontSize: 16),
                      softWrap: true,
                      textAlign: .center,
                    ),
                    SizedBox(height: 24),
                  ],
                ),
              ),
              _buildContent(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    return GetBuilder<HomeController>(
      init: HomeController(),
      builder: (controller) {
        if (controller.loading) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(32),
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (controller.levels.isEmpty) {
          return const Center(child: Text('No Data Found'));
        }

        return Column(
          children: controller.levels.map((level) {
            return Column(
              children: [
                _buildContentHeader(
                  _getHeader(level.level),
                  _getLevelText(level.level),
                  _hexToColor(level.color),
                ),

                _buildLevelGrid(level),

                const SizedBox(height: 36),
              ],
            );
          }).toList(),
        );
      },
    );
  }
  String _getHeader(String level) {
    switch (level) {
      case 'Alphabet':
        return 'বর্ণমালা';

      default:
        return '$level - JLPT / NAT / JLCT';
    }
  }

  String _getLevelText(String level) {
    switch (level) {
      case 'Alphabet':
        return 'হিরাগানা ও কাতাকানা';

      case 'N5':
        return 'বিগিনিয়ার লেভেল';

      case 'N4':
        return 'এলিমেন্টারি লেভেল';

      case 'N3':
        return 'ইন্টারমিডিয়েট লেভেল';

      case 'N2':
        return 'আপার ইন্টারমিডিয়েট';

      case 'N1':
        return 'অ্যাডভান্সড লেভেল';

      default:
        return '';
    }
  }

  Widget _buildLevelGrid(LevelModel level) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: level.lessons.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 18,
        mainAxisSpacing: 24,
        childAspectRatio: 0.70,
      ),
      itemBuilder: (context, index) {
        final lesson = level.lessons[index];

        return _buildLessonCard(level, lesson, _hexToColor(level.color),
        );
      },
    );
  }

  Color _hexToColor(String hexColor) {
    hexColor = hexColor.replaceAll('#', '');

    if (hexColor.length == 6) {
      hexColor = 'FF$hexColor';
    }

    return Color(int.parse(hexColor, radix: 16));
  }

  Widget _buildLessonCard(LevelModel level, LessonTypeModel lesson, Color levelColor) {
    final Color cardColor = lesson.comingSoon ? Colors.grey.shade300 : levelColor;

    final Color iconColor = lesson.comingSoon ? Colors.grey.shade300 : levelColor;

    return GestureDetector(
      onTap: lesson.comingSoon ? null : () {
        LessonNavigator.open(

          level: level,

          lesson: lesson,

        );
      },

      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: double.maxFinite,
            height: double.maxFinite,
            padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 10),

            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),

              border: Border(top: BorderSide(color: cardColor, width: 5)),

              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.grey.shade100,

                  child: Icon(getIcon(lesson.icon), color: iconColor, size: 28),
                ),

                const SizedBox(height: 18),

                Text(
                  lesson.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,

                  textAlign: TextAlign.center,

                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,

                    color: lesson.comingSoon
                        ? Colors.grey.shade600
                        : Colors.black87,
                  ),
                ),

                const SizedBox(height: 10),

                Flexible(
                  child: Text(
                    lesson.subtitle,

                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,

                    textAlign: TextAlign.center,

                    style: TextStyle(
                      fontSize: 14,
                      height: 1.5,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ),

                if (lesson.isPremium)
                  const Padding(
                    padding: EdgeInsets.only(top: 8),
                    child: Icon(
                      Icons.workspace_premium,
                      color: Colors.amber,
                      size: 18,
                    ),
                  ),
              ],
            ),
          ),

          if (lesson.comingSoon)
            Positioned(
              top: 24,
              right: 12,

              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 7,
                ),

                decoration: BoxDecoration(
                  color: Colors.orange.shade300,
                  borderRadius: BorderRadius.circular(24),
                ),

                child: const Text(
                  'শীঘ্রই আসছে',

                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 11,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  IconData getIcon(String icon) {
    switch (icon) {
      case 'menu_book':
        return Icons.menu_book;

      case 'school':
        return Icons.school;

      case 'translate':
        return Icons.translate;

      case 'quiz':
        return Icons.quiz;

      case 'article':
        return Icons.article;

      case 'hearing':
        return Icons.hearing;

      case 'fact_check':
        return Icons.fact_check;

      default:
        return Icons.book;
    }
  }

  Widget _buildContentHeader(String headerText, String levelText, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            headerText,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.white,
              fontWeight: .w500,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          levelText,
          style: const TextStyle(fontWeight: .w500, fontSize: 16),
        ),
        const Divider(),
      ],
    );
  }
}