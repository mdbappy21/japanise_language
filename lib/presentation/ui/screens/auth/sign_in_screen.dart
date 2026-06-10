import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:get/get.dart';
import 'package:japanise_language/presentation/ui/screens/auth/forgot_password.dart';
import 'package:japanise_language/presentation/ui/screens/auth/sign_up.dart';
import 'package:japanise_language/presentation/ui/screens/home_screen.dart';
import 'package:japanise_language/presentation/ui/screens/profile_screen.dart';
import 'package:japanise_language/presentation/ui/utils/app_constant.dart';
import 'package:japanise_language/presentation/ui/widgets/centered_circular_progress_indicator.dart';
import 'package:japanise_language/presentation/ui/widgets/social_login_options.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  bool _showPassword = true;
  bool _isLoading = false;
  bool _isGoogleLoading = false;

  final TextEditingController _emailTEController = TextEditingController();
  final TextEditingController _passwordTEController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          resizeToAvoidBottomInset: false,
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: IconButton(
                        onPressed: () {
                          Get.offAll(() => HomeScreen());
                        },
                        icon: const Icon(Icons.arrow_back_ios_new),
                      ),
                    ),

                    const SizedBox(height: 10),

                    const CircleAvatar(
                      radius: 55,
                      backgroundImage: AssetImage(
                        'assets/images/logo.png',
                      ),
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      'Welcome Back',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 32),
                    const SizedBox(height: 16),
                    _buildTextInputField(),
                    _buildSignInAndForgotButton(),
                    const SizedBox(height: 48),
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
                    _buildBottomText(),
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

  Widget _buildSignInAndForgotButton() {
    return Column(
      children: [
        Visibility(
          visible: !_isLoading,
          replacement: const CenteredCircularProgressIndicator(),
          child: ElevatedButton(
            onPressed: _onTapNextButton,
            style: ElevatedButton.styleFrom(
              fixedSize: const Size(200, 50),
            ),
            child: const Text(
              'Sign In',
              style: TextStyle(color: Colors.black),
            ),
          ),
        ),
        TextButton(
          onPressed: () {
            Get.to(() => const ForgotPassword());
          },
          child: const Text(
            "Forgot Password",
            style: TextStyle(color: Colors.black),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomText() {
    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 16, color: Colors.black),
        children: [
          const TextSpan(text: 'Not a member? '),
          TextSpan(
            text: 'Register Now',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.teal,
            ),
            recognizer: TapGestureRecognizer()..onTap = _onTapSignUpButton,
          ),
        ],
      ),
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
          obscureText: _showPassword,
          controller: _passwordTEController,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          decoration: InputDecoration(
            hintText: 'Password',
            labelText: 'Password',
            suffixIcon: IconButton(
              onPressed: () {
                setState(() {
                  _showPassword = !_showPassword;
                });
              },
              icon: Icon(
                _showPassword ? Icons.visibility_off : Icons.visibility,
              ),
            ),
          ),
          validator: (String? value) {
            if (value?.trim().isEmpty ?? true) {
              return 'Enter your password';
            }
            return null;
          },
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Future<void> _onTapNextButton() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailTEController.text.trim(),
        password: _passwordTEController.text.trim(),
      );

      final SharedPreferences sharedPreferences =
      await SharedPreferences.getInstance();

      await sharedPreferences.setBool('isLoggedIn', true);

      Get.offAll(() => const ProfileScreen());
    } on FirebaseAuthException catch (e) {
      Get.snackbar('Login Failed', e.message ?? e.code);
    } catch (e) {
      Get.snackbar('Login Failed', e.toString());
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _onTapSignUpButton() {
    Get.to(() => const SignUp());
  }

  @override
  void dispose() {
    _emailTEController.dispose();
    _passwordTEController.dispose();
    super.dispose();
  }
}