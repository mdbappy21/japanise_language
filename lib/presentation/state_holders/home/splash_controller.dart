import 'package:get/get.dart';
import 'package:japanise_language/presentation/ui/screens/home_screen.dart';

class SplashController extends GetxController {
  bool showLogo = false;

  final List<String> splashMessages = [
    'জাপানি শেখার যাত্রায় আপনাকে স্বাগতম 🇯🇵',
    'প্রতিদিন একটু একটু করে এগিয়ে যান',
    'আজকের অনুশীলনই আগামী দিনের সাফল্য',
    'N5 থেকে N1 — আপনার লক্ষ্য, আমাদের পথচলা',
    'একটি নতুন ভাষা, একটি নতুন সম্ভাবনা',
    'ভুল করতে ভয় পাবেন না, শেখা সেখান থেকেই শুরু',
    'নিয়মিত চর্চাই জাপানি ভাষায় দক্ষতার চাবিকাঠি',
    'প্রতিদিন একটি নতুন শব্দ শিখুন',
    'আপনার জাপান স্বপ্নের আর এক ধাপ কাছে',
    'শেখা থামাবেন না, সাফল্য আসবেই',
    'আজকের অধ্যবসায়ই আগামী দিনের আত্মবিশ্বাস',
    'জাপানি ভাষা শিখুন সহজে, নিজের গতিতে',
    'ছোট ছোট অগ্রগতিই বড় সাফল্য তৈরি করে',
    'আপনার JLPT সাফল্যের সঙ্গী',
    'আজই শুরু করুন, কাল হবে আরও সহজ',
    'স্বপ্ন দেখুন জাপানে, শুরু করুন এখান থেকেই',
    'প্রতিটি পাঠ আপনাকে লক্ষ্যের দিকে এগিয়ে নিচ্ছে',
    'নতুন ভাষা, নতুন সংস্কৃতি, নতুন দিগন্ত',
    'ধৈর্য ও অনুশীলন আপনাকে সফল করবেই',
    'Japanese Language BD — আপনার জাপানি শেখার বিশ্বস্ত সঙ্গী',
  ];

  late String currentMessage;

  @override
  void onInit() {
    super.onInit();

    splashMessages.shuffle();
    currentMessage = splashMessages.first;

    _startSplashFlow();
  }

  Future<void> _startSplashFlow() async {
    await Future.delayed(const Duration(seconds: 3));

    showLogo = true;
    update();

    await Future.delayed(const Duration(seconds: 3));

    Get.offAll(() => const HomeScreen());
  }
}