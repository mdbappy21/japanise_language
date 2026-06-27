import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiService {
  GeminiService._();

  static final GeminiService instance = GeminiService._();

  late final GenerativeModel _model = GenerativeModel(
    model: 'gemini-2.5-flash',
    apiKey: dotenv.env['GEMINI_API_KEY'] ?? '',
  );

  Future<String> ask(String prompt) async {
    try {
      final response = await _model.generateContent([
        Content.text(prompt),
      ]);

      return response.text ?? "কোনো উত্তর পাওয়া যায়নি।";
    } catch (e) {
      return "ত্রুটি: $e";
    }
  }
}