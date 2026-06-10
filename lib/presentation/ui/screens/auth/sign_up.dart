import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/presentation/ui/screens/auth/wrapper.dart';
import 'package:japanise_language/presentation/ui/utils/app_constant.dart';
import 'package:japanise_language/presentation/ui/widgets/centered_circular_progress_indicator.dart';
import 'package:japanise_language/presentation/ui/widgets/social_login_options.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final TextEditingController _emailTEController = TextEditingController();
  final TextEditingController _passwordTEController = TextEditingController();
  final TextEditingController _confirmPasswordTEController =
  TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool _showPassword1 = true;
  bool _showPassword2 = true;
  bool _isLoading = false;
  bool _isGoogleLoading = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          resizeToAvoidBottomInset: true,
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 64,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Image.asset('assets/images/logo.png', height: 150),
                    _buildTextInputField(),
                    const SizedBox(height: 24),
                    Visibility(
                      visible: !_isLoading,
                      replacement: const CenteredCircularProgressIndicator(),
                      child: ElevatedButton(
                        onPressed: _onTapNextButton,
                        child: const Text(
                          'Sign Up',
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                    ),
                    const SizedBox(height: 48),
                    _buildBottomPart(),
                  ],
                ),
              ),
            ),
          ),
        ),
        if (_isGoogleLoading) const CenteredCircularProgressIndicator(),
      ],
    );
  }

  Widget _buildTextInputField() {
    return Column(
      children: [
        TextFormField(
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
        ),
        const SizedBox(height: 16),
        TextFormField(
          obscureText: _showPassword1,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          controller: _passwordTEController,
          decoration: InputDecoration(
            hintText: 'Password',
            labelText: 'Password',
            suffixIcon: IconButton(
              onPressed: () {
                setState(() {
                  _showPassword1 = !_showPassword1;
                });
              },
              icon: Icon(
                _showPassword1 ? Icons.visibility_off : Icons.visibility,
              ),
            ),
          ),
          validator: (String? value) {
            final password = value?.trim() ?? '';

            if (password.isEmpty) {
              return 'Enter your password';
            } else if (password.length < 6) {
              return 'Password must be at least 6 characters';
            }

            return null;
          },
        ),
        const SizedBox(height: 16),
        TextFormField(
          obscureText: _showPassword2,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          controller: _confirmPasswordTEController,
          decoration: InputDecoration(
            hintText: 'Confirm Password',
            labelText: 'Confirm Password',
            suffixIcon: IconButton(
              onPressed: () {
                setState(() {
                  _showPassword2 = !_showPassword2;
                });
              },
              icon: Icon(
                _showPassword2 ? Icons.visibility_off : Icons.visibility,
              ),
            ),
          ),
          validator: (String? value) {
            final confirmPassword = value?.trim() ?? '';

            if (confirmPassword.isEmpty) {
              return 'Enter confirm password';
            } else if (confirmPassword != _passwordTEController.text.trim()) {
              return 'Password does not match';
            }

            return null;
          },
        ),
      ],
    );
  }

  Widget _buildBottomPart() {
    return Column(
      children: [
        SocialLoginOptions(
          isLoading: _isGoogleLoading,
          onLoadingChanged: (value) {
            if (mounted) {
              setState(() {
                _isGoogleLoading = value;
              });
            }
          },
        ),
        const SizedBox(height: 16),
        RichText(
          text: TextSpan(
            style: const TextStyle(fontSize: 16, color: Colors.black),
            children: [
              const TextSpan(text: 'Already Have Account? '),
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
        ),
      ],
    );
  }

  void _onTapSignInButton() {
    Get.back();
  }

  Future<void> _onTapNextButton() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: _emailTEController.text.trim(),
        password: _passwordTEController.text.trim(),
      );

      Get.offAll(() => const Wrapper());
    } on FirebaseAuthException catch (e) {
      Get.snackbar('Sign Up Failed', e.message ?? e.code);
    } catch (e) {
      Get.snackbar('Sign Up Failed', e.toString());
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
    _passwordTEController.dispose();
    _confirmPasswordTEController.dispose();
    super.dispose();
  }
}