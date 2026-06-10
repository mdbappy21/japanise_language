import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/presentation/ui/screens/auth/sign_in_screen.dart';
import 'package:japanise_language/presentation/ui/screens/auth/wrapper.dart';

class VerifyEmail extends StatefulWidget {
  const VerifyEmail({super.key});

  @override
  State<VerifyEmail> createState() => _VerifyEmailState();
}

class _VerifyEmailState extends State<VerifyEmail> {
  Timer? _timer;
  bool _isSending = false;

  @override
  void initState() {
    super.initState();

    sendVerifyLink();

    _timer = Timer.periodic(
      const Duration(seconds: 5),
          (_) => checkEmailVerified(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final email = FirebaseAuth.instance.currentUser?.email ?? '';

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(height: 8),
              Text(
                'A verification link has been sent to your email.\n\n$email\n\nVerify to continue.',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Column(
                children: [
                  ElevatedButton(
                    onPressed: _isSending ? null : sendVerifyLink,
                    child: Text(
                      _isSending ? 'Sending...' : 'Send link again',
                    ),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: _onTapWrongEmail,
                    child: const Text('Wrong Email Entered?'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> sendVerifyLink() async {
    setState(() {
      _isSending = true;
    });

    try {
      final user = FirebaseAuth.instance.currentUser;

      if (user != null && !user.emailVerified) {
        await user.sendEmailVerification();

        Get.snackbar(
          'Verification Link Sent',
          'Check your email inbox.',
        );
      }
    } on FirebaseAuthException catch (e) {
      Get.snackbar('Error', e.message ?? e.code);
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      if (mounted) {
        setState(() {
          _isSending = false;
        });
      }
    }
  }

  Future<void> checkEmailVerified() async {
    User? user = FirebaseAuth.instance.currentUser;

    await user?.reload();

    user = FirebaseAuth.instance.currentUser;

    if (user != null && user.emailVerified) {
      _timer?.cancel();

      if (mounted) {
        Get.offAll(() => const Wrapper());
      }
    }
  }

  Future<void> _onTapWrongEmail() async {
    _timer?.cancel();

    await FirebaseAuth.instance.signOut();

    Get.offAll(() => const SignInScreen());
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}