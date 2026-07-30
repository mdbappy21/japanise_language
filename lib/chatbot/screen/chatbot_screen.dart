import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/chatbot_controller.dart';
import '../widgets/chat_app_bar.dart';
import '../widgets/chat_bubble.dart';
import '../widgets/chat_input.dart';
import '../widgets/typing_indicator.dart';

class ChatbotScreen extends GetView<ChatbotController> {
  const ChatbotScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ChatAppBar(),

      body: SafeArea(
        child: Column(
          children: [

            /// Messages
            Expanded(
              child: Obx(
                    () => ListView.builder(
                  controller: controller.scrollController,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                  itemCount:
                  controller.messages.length +
                      (controller.isTyping.value ? 1 : 0),
                  itemBuilder: (context, index) {

                    /// Typing Indicator
                    if (controller.isTyping.value &&
                        index == controller.messages.length) {
                      return const TypingIndicator();
                    }

                    final message =
                    controller.messages[index];

                    return ChatBubble(
                      message: message,
                    );
                  },
                ),
              ),
            ),

            const Divider(height: 1),

            const ChatInput(),
          ],
        ),
      ),
    );
  }
}