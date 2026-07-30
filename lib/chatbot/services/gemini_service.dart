abstract class GeminiService {
  Future<String> sendMessage({
    required String message,
    List<String> history = const [],
    String? reference,
  });

  Future<bool> testConnection();
}