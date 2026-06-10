import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:japanise_language/presentation/ui/screens/auth/sign_in_screen.dart';
import 'package:japanise_language/presentation/ui/screens/auth/verify_email.dart';
import 'package:japanise_language/presentation/ui/screens/profile_screen.dart';
import 'package:japanise_language/presentation/ui/widgets/main_bottom_nav_bar.dart';

class Wrapper extends StatefulWidget {
  const Wrapper({super.key});

  @override
  State<Wrapper> createState() => _WrapperState();
}

class _WrapperState extends State<Wrapper> {
  Future<User?> _getFreshUser() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) return null;

    await user.reload();

    return FirebaseAuth.instance.currentUser;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<User?>(
      future: _getFreshUser(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final user = snapshot.data;

        if (user == null) {
          return const SignInScreen();
        }

        if (!user.emailVerified) {
          return const VerifyEmail();
        }

        return const ProfileScreen();
      },
    );
  }
}