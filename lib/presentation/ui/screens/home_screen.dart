import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/data/model/course_item.dart';
import 'package:japanise_language/presentation/state_holders/main_bottom_nav_controller.dart';
import 'package:japanise_language/presentation/ui/screens/content_screen.dart';
import 'package:japanise_language/presentation/ui/utils/app_colors.dart';
import 'package:japanise_language/presentation/ui/widgets/custom_app_bar.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          child: Column(
            children: [
              const Text('"জাপানিজ ভাষা শেখা আর কঠিন নয়"',
                style:TextStyle(
                  fontWeight: .w700,
                  fontSize: 24
                ),
                textAlign: .center,
              ),
              const SizedBox(height: 16),
              const Text('- শূন্য থেকে শুরু করে আপনিও জাপানি ভাষায় সাবলীল হতে পারবেন। আমরা আছি আপনার পাশে - ',
                style: TextStyle(
                  fontWeight: .w500,
                  fontSize: 16,
                ),
                softWrap: true,
                textAlign: .justify,
              ),
              const SizedBox(height: 24),
              _buildAITutorAsk(),
              const SizedBox(height: 24),

              //-------------------content---------------------

              _buildContent(),

              //------------------content end ---------------------

              //footer container
              //copyright text
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    return Column(
      children: [
        _buildContentHeader(
          'A1 - A2 - JFS',
          'বিগিনিয়ার - এলিমেন্টারি লেভেল',
          AppColors.titleBox1,
        ),
        _buildCourseGrid(a1A2Items),

        const SizedBox(height: 36),

        _buildContentHeader(
          'N5 - JLPT / NAT / JLCT',
          'বিগিনিয়ার লেভেল',
          AppColors.titleBox2,
        ),
        _buildCourseGrid(n5Items),

        const SizedBox(height: 36),

        _buildContentHeader(
          'N4 - JLPT / NAT / JLCT',
          'এলিমেন্টারি লেভেল',
          AppColors.titleBox3,
        ),
        _buildCourseGrid(n4Items),
      ],
    );
  }

  Widget _buildCourseGrid(List<CourseItem> items) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 18,
        mainAxisSpacing: 24,
        childAspectRatio: 0.65,
      ),
      itemBuilder: (context, index) {
        return _buildCourseCard(items[index]);
      },
    );
  }

  Widget _buildAITutorAsk() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: AppColors.containerColor,
          borderRadius: BorderRadius.circular(16)
      ),
      child: Column(
        children: [
          const Text('AI Tutor',
            style: TextStyle(
                fontSize: 18,
                fontWeight: .w600,
                color: Colors.white
            ),
          ),
          const SizedBox(height: 16),
          const Text('যেকোনো সময় প্রস্ন করুন এবং উত্তর জানুন।',
            style: TextStyle(
                color: Colors.white
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              Get.find<MainBottomNavController>().moveToTab(1);
            },
            style: ElevatedButton.styleFrom(
              fixedSize: const Size(150, 40),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Icon(Icons.message, color: Colors.white),
                Text(
                  'কথা বলুন',
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildCourseCard(CourseItem item) {
    final Color cardColor =
    item.comingSoon ? Colors.grey.shade300 : item.color;

    final Color iconColor =
    item.comingSoon ? Colors.grey.shade300 : item.color;

    return GestureDetector(
      onTap: item.comingSoon ? null : item.onTap,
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
              border: Border(
                top: BorderSide(
                  color: cardColor,
                  width: 5,
                ),
              ),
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
                  child: Icon(
                    item.icon,
                    color: iconColor,
                    size: 28,
                  ),
                ),

                const SizedBox(height: 18),

                Text(
                  item.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: item.comingSoon
                        ? Colors.grey.shade600
                        : Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 10),

                Flexible(
                  child: Text(
                    item.subtitle,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.5,
                      color: Colors.grey.shade600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),

          if (item.comingSoon)
            Positioned(
              top: 24,
              right: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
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

  Widget _buildContentHeader(String headerText, String levelText,Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(headerText,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.white,
              fontWeight: .w500
            ),),
        ),
        const SizedBox(height: 8),
        Text(levelText,
          style: const TextStyle(
            fontWeight: .w500,
            fontSize: 16
          ),
        ),
        const Divider(),
      ],
    );
  }



//----------------------------------list --------------------------------
  final List<CourseItem> a1A2Items = [
    CourseItem(
      icon: Icons.chat_bubble,
      title: 'Conversation',
      subtitle: 'কথোপকথন পাঠ',
      color: AppColors.titleBox1,
      onTap: () {
        Get.find<MainBottomNavController>().disableSelection();
        Get.to(
              () => const ContentScreen(type: ContentType.conversation),
          id: 1,
        );
      },
    ),
    CourseItem(
      icon: Icons.keyboard_double_arrow_down,
      title: 'Grammar',
      subtitle: 'ব্যাকরণ পাঠ',
      color: AppColors.titleBox1,
      comingSoon: true,
    ),
  ];

  final List<CourseItem> n5Items = [
    CourseItem(
      icon: Icons.edit,
      title: 'বর্ণমালা',
      subtitle: 'হিরাগানা ও কাতাকানা উচ্চারণসহ',
      color: AppColors.titleBox2,
      onTap: () {
        Get.find<MainBottomNavController>().disableSelection();
        Get.to(() => const ContentScreen(type: ContentType.hiraganaKatakana), id: 1);
      },
    ),
    CourseItem(
      icon: Icons.book,
      title: 'শব্দভান্ডার',
      subtitle: 'N5 ভোকাবুলারি এবং ফ্ল্যাশকার্ড',
      color: AppColors.titleBox2,
      onTap: () {
        Get.find<MainBottomNavController>().disableSelection();
        Get.to(() => const ContentScreen(type: ContentType.n5Vocabulary), id: 1);
      },
    ),
    CourseItem(
      icon: Icons.layers,
      title: 'ব্যাকরণ',
      subtitle: 'সহজ ভাষায় N5 গ্রামার',
      color: AppColors.titleBox2,
      onTap: () {
        Get.find<MainBottomNavController>().disableSelection();
        Get.to(() => const ContentScreen(type: ContentType.n5Grammar), id: 1);
      },
    ),
    CourseItem(
      icon: Icons.translate,
      title: 'কাঞ্জি',
      subtitle: 'স্ট্রোক সহ অ্যানিমেটেড কাঞ্জি',
      color: AppColors.titleBox2,
      onTap: () {
        Get.find<MainBottomNavController>().disableSelection();
        Get.to(() => const ContentScreen(type: ContentType.n5Kanji), id: 1);
      },
    ),
    CourseItem(
      icon: Icons.grid_view,
      title: 'ক্রিয়া চার্ট',
      subtitle: 'Conjugation of Verbs',
      color: AppColors.titleBox2,
      comingSoon: true,
    ),
    CourseItem(
      icon: Icons.checklist,
      title: 'লেসন মকটেস্ট',
      subtitle: 'অধ্যায় ভিত্তিক পরীক্ষা',
      color: AppColors.titleBox2,
      onTap: () {
        Get.find<MainBottomNavController>().disableSelection();
        Get.to(() => const ContentScreen(type: ContentType.n5LessonMockTest), id: 1);
      },
    ),
    CourseItem(
      icon: Icons.account_tree,
      title: 'Appendices',
      subtitle: 'প্রয়োজনীয় চার্ট এবং তালিকা',
      color: AppColors.titleBox2,
      onTap: () {
        Get.find<MainBottomNavController>().disableSelection();
        Get.to(() => const ContentScreen(type: ContentType.n5Appendices), id: 1);
      },
    ),
    CourseItem(
      icon: Icons.menu_book,
      title: 'Reading',
      subtitle: 'N5 রিডিং প্র্যাকটিস',
      color: AppColors.titleBox2,
      onTap: () {
        Get.find<MainBottomNavController>().disableSelection();
        Get.to(() => const ContentScreen(type: ContentType.n5Reading), id: 1);
      },
    ),
    CourseItem(
      icon: Icons.hearing,
      title: 'Listening',
      subtitle: 'N5 লিসেনিং প্র্যাকটিস',
      color: AppColors.titleBox2,
      onTap: () {
        Get.find<MainBottomNavController>().disableSelection();
        Get.to(() => const ContentScreen(type: ContentType.n5Listening), id: 1);
      },
    ),
    CourseItem(
      icon: Icons.headphones,
      title: 'Listening Test',
      subtitle: 'N5 লিসেনিং পরীক্ষা',
      color: AppColors.titleBox2,
      onTap: () {
        Get.find<MainBottomNavController>().disableSelection();
        Get.to(() => const ContentScreen(type: ContentType.n5ListeningTest), id: 1);
      },
    ),
    CourseItem(
      icon: Icons.cast_for_education,
      title: 'Skype/Zoom',
      subtitle: 'স্কুল ইন্টারভিউ প্রশ্ন',
      color: AppColors.titleBox2,
      onTap: () {
        Get.find<MainBottomNavController>().disableSelection();
        Get.to(() => const ContentScreen(type: ContentType.n5SchoolInterview), id: 1);
      },
    ),
    CourseItem(
      icon: Icons.school,
      title: 'পূর্ণাঙ্গ মকটেস্ট',
      subtitle: 'NAT/JLPT স্ট্যান্ডার্ড',
      color: AppColors.titleBox2,
      comingSoon: true,
    ),
  ];

  final List<CourseItem> n4Items = [
    CourseItem(
      icon: Icons.book,
      title: 'শব্দভান্ডার',
      subtitle: 'N4 ভোকাবুলারি এবং ফ্ল্যাশকার্ড',
      color: AppColors.titleBox3,
      comingSoon: true,
    ),
    CourseItem(
      icon: Icons.layers,
      title: 'ব্যাকরণ',
      subtitle: 'সহজ ভাষায় N4 গ্রামার',
      color: AppColors.titleBox3,
      comingSoon: true,
    ),
    CourseItem(
      icon: Icons.translate,
      title: 'কাঞ্জি',
      subtitle: 'স্ট্রোক সহ অ্যানিমেটেড কাঞ্জি',
      color: AppColors.titleBox3,
      comingSoon: true,
    ),
    CourseItem(
      icon: Icons.menu_book,
      title: 'Reading',
      subtitle: 'N4 রিডিং প্র্যাকটিস',
      color: AppColors.titleBox3,
      comingSoon: true,
    ),
    CourseItem(
      icon: Icons.checklist,
      title: 'লেসন মকটেস্ট',
      subtitle: 'অধ্যায় ভিত্তিক পরীক্ষা',
      color: AppColors.titleBox3,
      comingSoon: true,
    ),
    CourseItem(
      icon: Icons.hearing,
      title: 'Listening',
      subtitle: 'N4 লিসেনিং প্র্যাকটিস',
      color: AppColors.titleBox3,
      comingSoon: true,
    ),
  ];
// ------------------------------------end list ----------------------------
}