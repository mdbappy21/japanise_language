import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/chatbot_controller.dart';

class ChatAppBar extends GetView<ChatbotController>
    implements PreferredSizeWidget {
  const ChatAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      centerTitle: false,

      titleSpacing: 8,

      title: Row(
        children: [

          /// AI Avatar
          CircleAvatar(
            radius: 22,
            backgroundColor:
            Theme.of(context).colorScheme.primary,
            child: const Icon(
              Icons.smart_toy_rounded,
              color: Colors.white,
              size: 24,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              mainAxisAlignment:
              MainAxisAlignment.center,
              children: [

                const Text(
                  "Japanese AI Teacher",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 2),

                Row(
                  children: [

                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                      ),
                    ),

                    const SizedBox(width: 5),

                    Text(
                      "Online",
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),

      actions: [

        /// Clear Conversation
        IconButton(
          tooltip: "Clear Conversation",
          icon: const Icon(Icons.delete_outline),
          onPressed: () {
            Get.defaultDialog(
              title: "Clear Chat",
              middleText:
              "Do you want to clear the conversation?",

              textConfirm: "Yes",

              textCancel: "No",

              onConfirm: () {
                Get.back();

                controller.clearConversation();
              },
            );
          },
        ),

        /// More Menu
        PopupMenuButton<String>(
          onSelected: (value) async {
            switch (value) {

              case "test":

                final connected =
                await controller.testConnection();

                Get.snackbar(
                  "Gemini",

                  connected
                      ? "Connected Successfully"
                      : "Connection Failed",

                  snackPosition:
                  SnackPosition.BOTTOM,
                );

                break;

              case "clear":

                controller.clearConversation();

                break;
            }
          },

          itemBuilder: (context) => [

            const PopupMenuItem(
              value: "test",
              child: Row(
                children: [

                  Icon(Icons.wifi),

                  SizedBox(width: 10),

                  Text("Test Connection"),
                ],
              ),
            ),

            const PopupMenuItem(
              value: "clear",
              child: Row(
                children: [

                  Icon(Icons.delete),

                  SizedBox(width: 10),

                  Text("Clear Chat"),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}