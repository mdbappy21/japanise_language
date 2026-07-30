import 'package:japanise_language/chatbot/model/chat_message_model.dart';

class ChatConversationModel {
  final String id;

  final String title;

  final DateTime createdAt;

  final List<ChatMessageModel> messages;

  const ChatConversationModel({
    required this.id,
    required this.title,
    required this.createdAt,
    required this.messages,
  });

  factory ChatConversationModel.fromJson(Map<String, dynamic> json) {
    return ChatConversationModel(
      id: json['id'],
      title: json['title'],
      createdAt: DateTime.parse(json['createdAt']),
      messages: (json['messages'] as List)
          .map((e) => ChatMessageModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'createdAt': createdAt.toIso8601String(),
      'messages': messages.map((e) => e.toJson()).toList(),
    };
  }
}
