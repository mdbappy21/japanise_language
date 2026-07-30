import 'package:japanise_language/chatbot/services/gemini_service.dart';

class ChatbotRepository {
  final GeminiService _geminiService;

  ChatbotRepository({
    required GeminiService geminiService,
  }) : _geminiService = geminiService;

  ///---------------------------------------------------------------
  /// Check API Connection
  ///---------------------------------------------------------------
  Future<bool> testConnection() {
    return _geminiService.testConnection();
  }

  ///---------------------------------------------------------------
  /// Send Message to AI
  ///---------------------------------------------------------------
  Future<String> sendMessage({
    required String message,
    List<String> history = const [],
    String? reference,
  }) async {
    return await _geminiService.sendMessage(
      message: message,
      history: history,
      reference: reference,
    );
  }

  ///---------------------------------------------------------------
  /// Build Reference Text
  ///
  /// Later our JSON search engine will return:
  ///
  /// Grammar
  /// Vocabulary
  /// Kanji
  /// Reading
  /// Listening
  ///
  /// This method converts that data into a prompt
  ///---------------------------------------------------------------
  String buildReference({
    required String type,
    required String level,
    required String lesson,
    required String title,
    required Map<String, dynamic> data,
  }) {
    final buffer = StringBuffer();

    buffer.writeln("Type: $type");
    buffer.writeln("Level: $level");
    buffer.writeln("Lesson: $lesson");
    buffer.writeln("Title: $title");
    buffer.writeln();

    data.forEach((key, value) {
      buffer.writeln("$key : $value");
    });

    return buffer.toString();
  }

  ///---------------------------------------------------------------
  /// Build Conversation History
  ///---------------------------------------------------------------
  List<String> buildHistory(
      List<String> messages,
      ) {
    return List<String>.from(messages);
  }

  ///---------------------------------------------------------------
  /// Future
  ///
  /// Search Local Grammar
  ///---------------------------------------------------------------
  Future<String?> searchGrammar(
      String query,
      ) async {
    // TODO
    return null;
  }

  ///---------------------------------------------------------------
  /// Future
  ///
  /// Search Vocabulary
  ///---------------------------------------------------------------
  Future<String?> searchVocabulary(
      String query,
      ) async {
    // TODO
    return null;
  }

  ///---------------------------------------------------------------
  /// Future
  ///
  /// Search Kanji
  ///---------------------------------------------------------------
  Future<String?> searchKanji(
      String query,
      ) async {
    // TODO
    return null;
  }

  ///---------------------------------------------------------------
  /// Future
  ///
  /// Search Reading
  ///---------------------------------------------------------------
  Future<String?> searchReading(
      String query,
      ) async {
    // TODO
    return null;
  }

  ///---------------------------------------------------------------
  /// Future
  ///
  /// Search Listening
  ///---------------------------------------------------------------
  Future<String?> searchListening(
      String query,
      ) async {
    // TODO
    return null;
  }

  ///---------------------------------------------------------------
  /// Dispose
  ///---------------------------------------------------------------
  void dispose() {}
}