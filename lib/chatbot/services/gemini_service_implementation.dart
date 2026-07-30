import 'dart:async';
import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:japanise_language/chatbot/services/ai_prompt.dart';
import 'gemini_service.dart';

class GeminiServiceImpl implements GeminiService {
  late final GenerativeModel _model;

  GeminiServiceImpl() {
    final apiKey = dotenv.env['GEMINI_API_KEY'];

    if (apiKey == null || apiKey.isEmpty) {
      throw Exception(
        'Gemini API Key not found.\n'
            'Please add GEMINI_API_KEY to your .env file.',
      );
    }

    _model = GenerativeModel(
      model: 'gemini-2.0-flash',
      apiKey: apiKey,
    );
  }

  @override
  Future<String> sendMessage({required String message, List<String> history = const [], String? reference,}) async {
    try {

      await checkInternet();

      final prompt = _buildPrompt(
        message: message,
        history: history,
        reference: reference,
      );

      final response = await _model.generateContent([
        Content.text(prompt),
      ]);

      final text = response.text?.trim();

      if (text == null || text.isEmpty) {
        return 'দুঃখিত, আমি কোনো উত্তর তৈরি করতে পারিনি।';
      }

      return text;
    } on GenerativeAIException catch (e) {
      return _handleGeminiException(e);
    } on TimeoutException {
      return 'সার্ভার থেকে উত্তর পেতে দেরি হচ্ছে। আবার চেষ্টা করুন।';
    } on SocketException {
      return "❌ ইন্টারনেট সংযোগ নেই।\n\nঅনুগ্রহ করে আপনার ইন্টারনেট চালু করে আবার চেষ্টা করুন।";
    } catch (e, stack) {
      debugPrint("Unknown Exception");
      debugPrint(e.toString());
      debugPrintStack(stackTrace: stack);

      return "একটি অপ্রত্যাশিত সমস্যা হয়েছে।";
    }
  }

  String _buildPrompt({required String message, required List<String> history, String? reference,}) {
    final buffer = StringBuffer();

    buffer.writeln(AiPrompt.system);

    if (history.isNotEmpty) {
      buffer.writeln();
      buffer.writeln('========== Conversation History ==========');

      for (final item in history) {
        buffer.writeln(item);
      }
    }

    if (reference != null && reference.trim().isNotEmpty) {
      buffer.writeln();
      buffer.writeln('========== Lesson Reference ==========');
      buffer.writeln(reference.trim());
    }

    buffer.writeln();
    buffer.writeln('========== User ==========');
    buffer.writeln(message.trim());

    return buffer.toString();
  }

  String _handleGeminiException(GenerativeAIException e) {
    final error = e.toString().toLowerCase();

    if (error.contains('api key')) {
      return 'Gemini API Key সঠিক নয়।';
    }

    if (error.contains('quota')) {
      return 'আজকের API ব্যবহারের সীমা শেষ হয়েছে।';
    }

    if (error.contains('permission')) {
      return 'Gemini API ব্যবহারের অনুমতি নেই।';
    }

    if (error.contains('network')) {
      return 'ইন্টারনেট সংযোগ পরীক্ষা করুন।';
    }

    return 'Gemini Error:\n${e.toString()}';
  }

  Future<void> checkInternet() async {
    final result = await Connectivity().checkConnectivity();

    if (result == ConnectivityResult.none) {
      throw const SocketException("No Internet");
    }
  }

  @override
  Future<bool> testConnection() async {
    try {
      debugPrint("========== GEMINI TEST ==========");

      final apiKey = dotenv.env['GEMINI_API_KEY'];

      debugPrint("API Loaded : ${apiKey != null}");
      debugPrint("API Length : ${apiKey?.length}");

      final response = await _model.generateContent([
        Content.text("Reply only with OK"),
      ]);

      debugPrint("Gemini Response : ${response.text}");
      debugPrint("========== SUCCESS ==========");

      return response.text != null;
    } on SocketException catch (e) {
      debugPrint("NO INTERNET");
      debugPrint(e.toString());
      rethrow;
    } on GenerativeAIException catch (e) {
      debugPrint("GEMINI ERROR");
      debugPrint(e.toString());
      rethrow;
    } catch (e, stack) {
      debugPrint("UNKNOWN ERROR");
      debugPrint(e.toString());
      debugPrintStack(stackTrace: stack);
      rethrow;
    }
  }
}