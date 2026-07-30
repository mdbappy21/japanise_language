import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/chatbot_controller.dart';

class ChatInput extends GetView<ChatbotController> {
  const ChatInput({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Material(
        elevation: 8,
        color: Theme.of(context).scaffoldBackgroundColor,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Obx(
                      () => TextField(
                    controller: controller.messageController,
                    enabled: !controller.isTyping.value,
                    minLines: 1,
                    maxLines: 6,
                    maxLength: 1000,
                    textInputAction: TextInputAction.send,
                    keyboardType: TextInputType.multiline,

                    onSubmitted: (_) {
                      if (!controller.isTyping.value) {
                        controller.sendMessage();
                      }
                    },

                    decoration: InputDecoration(
                      hintText: "জাপানি সম্পর্কে কিছু জিজ্ঞাসা করুন...",

                      counterText: "",

                      filled: true,

                      border: OutlineInputBorder(
                        borderRadius:
                        BorderRadius.circular(28),
                      ),

                      enabledBorder: OutlineInputBorder(
                        borderRadius:
                        BorderRadius.circular(28),
                      ),

                      focusedBorder: OutlineInputBorder(
                        borderRadius:
                        BorderRadius.circular(28),
                      ),

                      contentPadding:
                      const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 14,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 10),

              Obx(
                    () => AnimatedSwitcher(
                  duration:
                  const Duration(milliseconds: 250),

                  child: controller.isTyping.value
                      ? Container(
                    key: const ValueKey("loading"),

                    width: 52,

                    height: 52,

                    decoration: BoxDecoration(
                      color: Theme.of(context)
                          .colorScheme
                          .primaryContainer,

                      shape: BoxShape.circle,
                    ),

                    child: const Padding(
                      padding: EdgeInsets.all(14),
                      child:
                      CircularProgressIndicator(
                        strokeWidth: 2.5,
                      ),
                    ),
                  )
                      : FloatingActionButton(
                    key: const ValueKey("send"),

                    heroTag: "chat_send",

                    elevation: 0,

                    mini: true,

                    onPressed: controller.sendMessage,

                    child: const Icon(
                      Icons.send_rounded,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}