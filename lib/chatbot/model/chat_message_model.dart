import 'package:japanise_language/chatbot/model/chat_reference_model.dart';
import 'package:japanise_language/chatbot/model/chat_sender_model.dart';

class ChatMessageModel {
  final String id;

  final String text;

  final ChatSenderModel sender;

  final DateTime createdAt;

  final bool isLoading;

  final bool isError;

  final List<ChatReferenceModel> references;

  const ChatMessageModel({
    required this.id,
    required this.text,
    required this.sender,
    required this.createdAt,
    this.isLoading = false,
    this.isError = false,
    this.references = const [],
  });

  bool get isUser => sender == ChatSenderModel.user;

  bool get isAssistant => sender == ChatSenderModel.assistant;

  bool get isSystem => sender == ChatSenderModel.system;

  ChatMessageModel copyWith({
    String? id,
    String? text,
    ChatSenderModel? sender,
    DateTime? createdAt,
    bool? isLoading,
    bool? isError,
    List<ChatReferenceModel>? references,
  }) {
    return ChatMessageModel(
      id: id ?? this.id,
      text: text ?? this.text,
      sender: sender ?? this.sender,
      createdAt: createdAt ?? this.createdAt,
      isLoading: isLoading ?? this.isLoading,
      isError: isError ?? this.isError,
      references: references ?? this.references,
    );
  }

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) {
    return ChatMessageModel(
      id: json['id'],
      text: json['text'],
      sender: ChatSenderModel.values.firstWhere(
        (e) => e.name == json['sender'],
      ),
      createdAt: DateTime.parse(json['createdAt']),
      isLoading: json['isLoading'] ?? false,
      isError: json['isError'] ?? false,
      references:
          (json['references'] as List?)
              ?.map((e) => ChatReferenceModel.fromJson(e))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
      'sender': sender.name,
      'createdAt': createdAt.toIso8601String(),
      'isLoading': isLoading,
      'isError': isError,
      'references': references.map((e) => e.toJson()).toList(),
    };
  }
}
