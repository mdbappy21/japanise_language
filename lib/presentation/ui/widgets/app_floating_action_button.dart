import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/chatbot/screen/chatbot_screen.dart';

class AppFloatingActionButton extends StatelessWidget {
  const AppFloatingActionButton({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: () {

        /// Navigate to AI Chat Screen
        Get.to(() => const ChatbotScreen());

      },
      icon: const Icon(Icons.smart_toy),
      label: const Text('AI'),
    );
  }
}