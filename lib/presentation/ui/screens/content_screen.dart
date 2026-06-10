import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/data/model/content_page_data.dart';
import 'package:japanise_language/presentation/state_holders/main_bottom_nav_controller.dart';
import 'package:japanise_language/presentation/ui/screens/details_content_screen.dart';
import 'package:japanise_language/presentation/ui/widgets/custom_app_bar.dart';

enum ContentType {
  conversation,
  hiraganaKatakana,
  n5Kanji,

  n5Vocabulary,
  n5Grammar,
  n5LessonMockTest,
  n5Appendices,
  n5Reading,
  n5Listening,
  n5ListeningTest,
  n5SchoolInterview,
}

class ContentScreen extends StatelessWidget {
  final ContentType type;

  const ContentScreen({
    super.key,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    final ContentPageData pageData = _getPageData(type);

    return Scaffold(
      appBar: const CustomAppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildBreadcrumb(pageData.breadcrumbTitle),

              const SizedBox(height: 28),

              Center(
                child: Text(
                  pageData.title,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1F4D43),
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 18),

              Text(
                pageData.subtitle,
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.grey.shade600,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 48),

              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: pageData.lessons.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 18,
                  mainAxisSpacing: 24,
                  childAspectRatio: 0.7,
                ),
                itemBuilder: (context, index) {
                  final LessonItem item = pageData.lessons[index];

                  return _buildLessonCard(item,type);
                },
              ),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBreadcrumb(String title) {
    return Row(
      children: [
        IconButton(
          onPressed: () {
            Get.back(id: 1);
          },
          icon: const Icon(
            Icons.home,
            color: Color(0xFF1F4D43),
          ),
        ),
        const Icon(
          Icons.navigate_next,
          size: 20,
          color: Colors.grey,
        ),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1F4D43),
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildLessonCard(LessonItem item, ContentType type) {
    final bool locked = item.locked;

    return GestureDetector(
      onTap: locked
          ? null
          : () {
        Get.find<MainBottomNavController>().disableSelection();
        Get.to(
              () => DetailsContentScreen(
            contentType: type,
            lessonItem: item,
          ),
          id: 1,
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border(
            left: BorderSide(
              color: locked ? Colors.grey.shade400 : const Color(0xFF1F4D43),
              width: 5,
            ),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    item.code,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: locked ? Colors.grey : Colors.black87,
                    ),
                  ),
                ),
                Text(
                  item.rightText,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade500,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 26),

            Text(
              item.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: locked ? Colors.grey.shade600 : const Color(0xFF1F4D43),
              ),
            ),

            const SizedBox(height: 10),

            Text(
              item.subtitle,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade600,
                height: 1.5,
              ),
            ),

            const Spacer(),

            Align(
              alignment: Alignment.bottomRight,
              child: Icon(
                locked ? Icons.lock : Icons.arrow_forward,
                color: Colors.grey.shade400,
              ),
            ),
          ],
        ),
      ),
    );
  }



//--------------------------------------------content items-------------------------
  ContentPageData _getPageData(ContentType type) {
    switch (type) {
      case ContentType.n5Vocabulary:
        return ContentPageData(
          breadcrumbTitle: 'N5 VOCABULARY',
          title: 'N5 Vocabulary',
          subtitle: 'মোট ২৫টি লেসন - শব্দার্থ',
          lessons: List.generate(25, (index) {
            final no = index + 1;
            return LessonItem(
              code: 'L-${no.toString().padLeft(2, '0')}',
              rightText: '第${no}課',
              title: 'লেসন $no',
              subtitle: 'ভোকাবুলারি লেসন',
              locked: no > 8,
            );
          }),
        );

      case ContentType.n5Grammar:
        return ContentPageData(
          breadcrumbTitle: 'N5 GRAMMAR',
          title: 'N5 Grammar Lesson',
          subtitle: 'মোট ২৫টি লেসন - গ্রামার',
          lessons: List.generate(25, (index) {
            final no = index + 1;
            return LessonItem(
              code: 'L-${no.toString().padLeft(2, '0')}',
              rightText: '第${no}課',
              title: 'লেসন $no',
              subtitle: 'গ্রামার লেসন',
              locked: no > 8,
            );
          }),
        );

      case ContentType.n5LessonMockTest:
        return ContentPageData(
          breadcrumbTitle: 'N5 LESSON MOCK TEST',
          title: 'N5 Lesson Mock Test',
          subtitle: 'প্রতিটি লেসনের উপর পরীক্ষা',
          lessons: List.generate(25, (index) {
            final no = index + 1;
            return LessonItem(
              code: 'TEST',
              rightText: '模擬試験',
              title: 'মক টেস্ট $no',
              subtitle: 'লেসন $no এর পরীক্ষা',
              locked: no > 2,
            );
          }),
        );

      case ContentType.n5Appendices:
        return ContentPageData(
          breadcrumbTitle: 'APPENDICES',
          title: 'Appendices',
          subtitle: 'সহায়ক স্টাডি ম্যাটেরিয়ালস - প্রয়োজনীয় চার্ট',
          lessons: [
            LessonItem(code: 'Appendices', rightText: '付録', title: 'জাপানিজ সংখ্যা', subtitle: '(Japanese Numbers)'),
            LessonItem(code: 'Appendices', rightText: '付録', title: 'জাপানিজ সময়, দিন, তারিখ, মাস', subtitle: '(Japanese Time, Day, Months, Date)'),
            LessonItem(code: 'Appendices', rightText: '付録', title: 'জাপানিজ ঘণ্টা', subtitle: '(Japanese Period)'),
            LessonItem(code: 'Appendices', rightText: '付録', title: 'জাপানিজ গণনা নিয়ম', subtitle: '(Japanese Counting System)'),
          ],
        );

      case ContentType.n5Reading:
        return ContentPageData(
          breadcrumbTitle: 'N5 READING PRACTICE',
          title: 'N5 Reading Practice',
          subtitle: 'রিডিং প্র্যাকটিস - অনুশীলন',
          lessons: List.generate(20, (index) {
            final no = index + 1;
            return LessonItem(
              code: 'RP-${no.toString().padLeft(2, '0')}',
              rightText: '読解',
              title: 'রিডিং লেসন ${no.toString().padLeft(2, '0')}',
              subtitle: 'রিডিং প্র্যাকটিস',
              locked: no > 3,
            );
          }),
        );

      case ContentType.n5Listening:
        return ContentPageData(
          breadcrumbTitle: 'N5 LISTENING PRACTICE',
          title: 'N5 Listening Practice',
          subtitle: 'লিসেনিং প্র্যাকটিস - বাংলা অর্থসহ',
          lessons: List.generate(10, (index) {
            final no = index + 1;
            return LessonItem(
              code: 'LP-${no.toString().padLeft(2, '0')}',
              rightText: '聴解',
              title: 'লিসেনিং লেসন ${no.toString().padLeft(2, '0')}',
              subtitle: 'লিসেনিং প্র্যাকটিস',
              locked: no > 2,
            );
          }),
        );

      case ContentType.n5ListeningTest:
        return ContentPageData(
          breadcrumbTitle: 'N5 LISTENING TEST',
          title: 'N5 Listening Test',
          subtitle: 'লিসেনিং পরীক্ষা - সঠিক উত্তরের বাংলা ব্যাখ্যাসহ',
          lessons: List.generate(2, (index) {
            final no = index + 1;
            return LessonItem(
              code: 'LT-${no.toString().padLeft(2, '0')}',
              rightText: '聴解',
              title: 'লিসেনিং টেস্ট ${no.toString().padLeft(2, '0')}',
              subtitle: 'লিসেনিং পরীক্ষা',
            );
          }),
        );

      case ContentType.n5SchoolInterview:
        return ContentPageData(
          breadcrumbTitle: 'SCHOOL INTERVIEW QUESTION',
          title: 'Japanese School Interview Questions',
          subtitle: 'Zoom/Skype ইন্টারভিউ প্রশ্ন - বাংলা প্র্যাকটিস',
          lessons: [
            LessonItem(code: 'INTERVIEW', rightText: '面試題', title: 'আত্মপরিচয়', subtitle: '(Self Introduction)'),
            LessonItem(code: 'INTERVIEW', rightText: '面試題', title: 'শিক্ষাগত যোগ্যতা ও ভাষা', subtitle: '(Education & Language)'),
            LessonItem(code: 'INTERVIEW', rightText: '面試題', title: 'পরিবার ও জাতীয়তা', subtitle: '(Family Details)'),
            LessonItem(code: 'INTERVIEW', rightText: '面試題', title: 'স্পন্সর সম্পর্কিত', subtitle: '(Sponsor Related)'),
            LessonItem(code: 'INTERVIEW', rightText: '面試題', title: 'জাপানে যাওয়ার কারণ ও লক্ষ্য', subtitle: '(Motivation & Future Plan in Japan)', locked: true),
            LessonItem(code: 'INTERVIEW', rightText: '面試題', title: 'দিনদিন রুটিন ও জীবনযাত্রা', subtitle: '(Daily Life & Routine)', locked: true),
            LessonItem(code: 'INTERVIEW', rightText: '面試題', title: 'ধর্ম ও মূল্যবোধ', subtitle: '(Religion & Values)', locked: true),
            LessonItem(code: 'INTERVIEW', rightText: '面試題', title: 'সময়, দিন ও তারিখ সম্পর্কিত', subtitle: '(Time, Day & Date)', locked: true),
            LessonItem(code: 'INTERVIEW', rightText: '面試題', title: 'জাপানের তথ্য ও সংস্কৃতি', subtitle: '(About Japan & Culture Knowledge)', locked: true),
            LessonItem(code: 'INTERVIEW', rightText: '面試題', title: 'অন্যান্য গুরুত্বপূর্ণ প্রশ্ন', subtitle: '(Miscellaneous)', locked: true),
          ],
        );
      case ContentType.hiraganaKatakana:
        return ContentPageData(
          breadcrumbTitle: 'HIRAGANA & KATAKANA',
          title: 'হিরাগানা এবং কাতাকানা',
          subtitle: 'এনিমেটেড স্ট্রোক অর্ডার সহ হিরাগানা এবং কাতাকানা',
          lessons: [
            LessonItem(
              code: 'H-01',
              rightText: 'ひらがな',
              title: 'হিরাগানা ১ স্বরবর্ণ',
              subtitle: 'স্ট্রোক অর্ডার এবং উচ্চারণ সহ শিখুন',
            ),
            LessonItem(
              code: 'K-01',
              rightText: 'カタカナ',
              title: 'কাতাকানা ১ স্বরবর্ণ',
              subtitle: 'স্ট্রোক অর্ডার এবং উচ্চারণ সহ শিখুন',
            ),
          ],
        );

      case ContentType.n5Kanji:
        return ContentPageData(
          breadcrumbTitle: 'N5 KANJI',
          title: 'N5 Kanji Lesson',
          subtitle: 'মোট ১০টি এনিমেটেড কাঞ্জি ব্যাচসহ',
          lessons: List.generate(12, (index) {
            final lessonNo = index + 1;
            final start = index * 10 + 1;
            final end = lessonNo == 12 ? 120 : lessonNo * 10;

            return LessonItem(
              code: 'KL-${lessonNo.toString().padLeft(2, '0')}',
              rightText: '漢字',
              title: 'কাঞ্জি লেসন $lessonNo',
              subtitle: 'কাঞ্জি $start-$end',
              locked: lessonNo > 5,
            );
          }),
        );

      case ContentType.conversation:
        return ContentPageData(
          breadcrumbTitle: 'JFS CONVERSATION LESSON',
          title: 'JFS (A1-A2) Conversation Lesson',
          subtitle: 'মোট ৪৮টি লেসন - অডিও এর কাজ চলমান',
          lessons: List.generate(10, (index) {
            final lessonNo = index + 1;

            final List<String> lessonNames = [
              'দিক বা অবস্থান জিজ্ঞাস করা',
              'নাম ও পেশা উল্লেখ করে নিজের পরিচয় প্রদান',
              'আপনি কোথা থেকে এসেছেন তা বলতে পারা',
              'নিজের পরিবারের কথা বলা',
              'কিভাবে জাপানি শিখেছেন তা বলতে পারা',
              'গণপরিবহনের গন্তব্য জানতে নেওয়া',
              'ধীরে ধীরে কথা বলার জন্য কাউকে অনুরোধ জানানো',
              'বন্ধু বা অন্যদের পরিচয় করানো',
              'অন্যের জিনিসের নাম জিজ্ঞেস করতে পারা',
              'কোনোকিছুর মূল্য জিজ্ঞেস করতে পারা',
            ];

            return LessonItem(
              code: 'L-${lessonNo.toString().padLeft(2, '0')}',
              rightText: '授業$lessonNo',
              title: 'লেসন $lessonNo',
              subtitle: lessonNames[index],
            );
          }),
        );
    }
  }
}

