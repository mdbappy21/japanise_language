import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/presentation/ui/utils/app_constant.dart';
import 'package:japanise_language/presentation/ui/widgets/centered_circular_progress_indicator.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final TextEditingController _emailTEController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 64),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Image.asset('assets/images/logo.png', height: 150),
                const SizedBox(height: 16),
                const Text(
                  "Enter email to receive reset password link",
                  style: TextStyle(
                    fontStyle: FontStyle.italic,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 16),
                _buildEmailField(),
                const SizedBox(height: 32),
                Visibility(
                  visible: !_isLoading,
                  replacement: const CenteredCircularProgressIndicator(),
                  child: ElevatedButton(
                    onPressed: _onTapSendLink,
                    style: ElevatedButton.styleFrom(
                      fixedSize: const Size(250, 50),
                    ),
                    child: const Text(
                      'Send Link',
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ),
                const SizedBox(height: 80),
                _buildBottomPart(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmailField() {
    return TextFormField(
      controller: _emailTEController,
      keyboardType: TextInputType.emailAddress,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: const InputDecoration(
        hintText: 'Email',
        labelText: 'Email',
      ),
      validator: (String? value) {
        final email = value?.trim() ?? '';

        if (email.isEmpty) {
          return 'Enter your email';
        } else if (!AppConstants.emailRegExp.hasMatch(email)) {
          return 'Enter a valid email address';
        }

        return null;
      },
    );
  }

  Widget _buildBottomPart() {
    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 16, color: Colors.black),
        children: [
          const TextSpan(text: 'Remember Password? '),
          TextSpan(
            text: 'Sign In',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.teal,
            ),
            recognizer: TapGestureRecognizer()..onTap = _onTapSignInButton,
          ),
        ],
      ),
    );
  }

  void _onTapSignInButton() {
    Get.back();
  }

  Future<void> _onTapSendLink() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(
        email: _emailTEController.text.trim(),
      );

      Get.snackbar(
        'Success',
        'Password reset link sent to your email.',
      );

      Get.back();
    } on FirebaseAuthException catch (e) {
      Get.snackbar(
        'Failed',
        e.message ?? e.code,
      );
    } catch (e) {
      Get.snackbar(
        'Failed',
        e.toString(),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _emailTEController.dispose();
    super.dispose();
  }
}