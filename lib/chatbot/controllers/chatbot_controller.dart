import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';

import '../model/chat_message_model.dart';
import '../model/chat_sender_model.dart';
import '../repositories/chatbot_repository.dart';

class ChatbotController extends GetxController {
  ChatbotController({
    required ChatbotRepository repository,
  }) : _repository = repository;

  final ChatbotRepository _repository;

  final TextEditingController messageController = TextEditingController();

  final ScrollController scrollController = ScrollController();

  final RxList<ChatMessageModel> messages = <ChatMessageModel>[].obs;

  final RxBool isTyping = false.obs;

  final RxBool isLoading = false.obs;

  final Uuid _uuid = const Uuid();

  @override
  void onInit() {
    super.onInit();
    _addWelcomeMessage();
  }

  @override
  void onClose() {
    messageController.dispose();
    scrollController.dispose();
    super.onClose();
  }

  ///---------------------------------------------------------------
  /// Welcome Message
  ///---------------------------------------------------------------
  void _addWelcomeMessage() {
    messages.add(
      ChatMessageModel(
        id: _uuid.v4(),
        text:
        "👋 স্বাগতম!\n\n"
            "আমি আপনার জাপানি ভাষা শেখার সহকারী।\n\n"
            "আমি সাহায্য করতে পারি:\n"
            "• Grammar\n"
            "• Vocabulary\n"
            "• Kanji\n"
            "• Reading\n"
            "• Listening\n"
            "• Translation\n\n"
            "আজ কী শিখতে চান?",
        sender: ChatSenderModel.assistant,
        createdAt: DateTime.now(),
      ),
    );
  }

  ///---------------------------------------------------------------
  /// Send Message
  ///---------------------------------------------------------------
  Future<void> sendMessage() async {
    final text = messageController.text.trim();

    if (text.isEmpty) return;

    messageController.clear();

    final userMessage = ChatMessageModel(
      id: _uuid.v4(),
      text: text,
      sender: ChatSenderModel.user,
      createdAt: DateTime.now(),
    );

    messages.add(userMessage);

    _scrollToBottom();

    isTyping.value = true;

    final loadingMessage = ChatMessageModel(
      id: _uuid.v4(),
      text: "",
      sender: ChatSenderModel.assistant,
      createdAt: DateTime.now(),
      isLoading: true,
    );

    messages.add(loadingMessage);

    _scrollToBottom();

    try {
      final history = _buildHistory();

      final response = await _repository.sendMessage(
        message: text,
        history: history,
      );

      final index = messages.indexWhere(
            (e) => e.id == loadingMessage.id,
      );

      if (index != -1) {
        messages[index] = loadingMessage.copyWith(
          text: response,
          isLoading: false,
        );
      }
    } catch (e) {
      final index = messages.indexWhere(
            (e) => e.id == loadingMessage.id,
      );

      if (index != -1) {
        messages[index] = loadingMessage.copyWith(
          text: "দুঃখিত, একটি সমস্যা হয়েছে।",
          isLoading: false,
          isError: true,
        );
      }
    }

    isTyping.value = false;

    _scrollToBottom();
  }

  ///---------------------------------------------------------------
  /// Build Conversation History
  ///---------------------------------------------------------------
  List<String> _buildHistory() {
    return messages
        .where((e) => !e.isLoading)
        .map((e) {
      final role = e.isUser ? "User" : "Assistant";
      return "$role: ${e.text}";
    })
        .toList();
  }

  ///---------------------------------------------------------------
  /// Clear Chat
  ///---------------------------------------------------------------
  void clearConversation() {
    messages.clear();
    _addWelcomeMessage();
  }

  ///---------------------------------------------------------------
  /// Retry Last Message
  ///---------------------------------------------------------------
  Future<void> retryLastMessage() async {
    final userMessages =
    messages.where((e) => e.isUser).toList();

    if (userMessages.isEmpty) return;

    messageController.text = userMessages.last.text;

    await sendMessage();
  }

  ///---------------------------------------------------------------
  /// Scroll
  ///---------------------------------------------------------------
  void _scrollToBottom() {
    Future.delayed(
      const Duration(milliseconds: 100),
          () {
        if (!scrollController.hasClients) return;

        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      },
    );
  }

  ///---------------------------------------------------------------
  /// API Connection Test
  ///---------------------------------------------------------------
  Future<bool> testConnection() async {
    return await _repository.testConnection();
  }
}