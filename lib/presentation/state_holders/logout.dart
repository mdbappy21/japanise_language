import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:japanise_language/presentation/ui/screens/auth/sign_in_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Logout {
  static Future<void> onTapSignOut() async {
    FirebaseAuth.instance.signOut();
    final SharedPreferences sharedPreferences=await SharedPreferences.getInstance();
    sharedPreferences.remove('isLoggedIn');
    Get.offAll(()=>const SignInScreen(),id: 1);
  }
}