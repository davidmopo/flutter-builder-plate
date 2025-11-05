import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../core/models/ai_message.dart';
import '../core/models/ai_response.dart';

/// Google Gemini API Service
class GeminiService {
  static const String _baseUrl = 'https://generativelanguage.googleapis.com/v1beta';
  static const String _defaultModel = 'gemini-pro';
  
  static String? get _apiKey => dotenv.env['GEMINI_API_KEY'];
  
  /// Check if API key is configured
  static bool get isConfigured => _apiKey?.isNotEmpty ?? false;

  /// Available Gemini models
  static const List<String> availableModels = [
    'gemini-pro',
    'gemini-pro-vision',
  ];

  /// Send a simple message and get response
  static Future<AIResponse> sendMessage(
    String prompt, {
    String model = _defaultModel,
  }) async {
    if (!isConfigured) {
      return AIResponse.error(
        error: 'Gemini API key not configured',
        model: model,
      );
    }

    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/models/$model:generateContent?key=$_apiKey'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'contents': [
            {
              'parts': [
                {'text': prompt}
              ]
            }
          ],
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final content = data['candidates'][0]['content']['parts'][0]['text'];

        return AIResponse.success(
          content: content,
          model: model,
        );
      } else {
        final error = jsonDecode(response.body);
        return AIResponse.error(
          error: error['error']['message'] ?? 'Unknown error',
          model: model,
        );
      }
    } catch (e) {
      return AIResponse.error(
        error: 'Failed to connect to Gemini: $e',
        model: model,
      );
    }
  }

  /// Send a chat conversation and get response
  static Future<AIResponse> sendChat(
    List<AIMessage> messages, {
    String model = _defaultModel,
  }) async {
    if (!isConfigured) {
      return AIResponse.error(
        error: 'Gemini API key not configured',
        model: model,
      );
    }

    try {
      // Convert messages to Gemini format
      final contents = messages.map((message) {
        return {
          'role': message.role == 'assistant' ? 'model' : 'user',
          'parts': [
            {'text': message.content}
          ]
        };
      }).toList();

      final response = await http.post(
        Uri.parse('$_baseUrl/models/$model:generateContent?key=$_apiKey'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'contents': contents,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final content = data['candidates'][0]['content']['parts'][0]['text'];

        return AIResponse.success(
          content: content,
          model: model,
        );
      } else {
        final error = jsonDecode(response.body);
        return AIResponse.error(
          error: error['error']['message'] ?? 'Unknown error',
          model: model,
        );
      }
    } catch (e) {
      return AIResponse.error(
        error: 'Failed to connect to Gemini: $e',
        model: model,
      );
    }
  }

  /// Generate text completion
  static Future<AIResponse> generateCompletion({
    required String prompt,
    String model = _defaultModel,
    int maxTokens = 500,
    double temperature = 0.7,
  }) async {
    if (!isConfigured) {
      return AIResponse.error(
        error: 'Gemini API key not configured',
        model: model,
      );
    }

    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/models/$model:generateContent?key=$_apiKey'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'contents': [
            {
              'parts': [
                {'text': prompt}
              ]
            }
          ],
          'generationConfig': {
            'temperature': temperature,
            'maxOutputTokens': maxTokens,
          },
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final content = data['candidates'][0]['content']['parts'][0]['text'];

        return AIResponse.success(
          content: content,
          model: model,
        );
      } else {
        final error = jsonDecode(response.body);
        return AIResponse.error(
          error: error['error']['message'] ?? 'Unknown error',
          model: model,
        );
      }
    } catch (e) {
      return AIResponse.error(
        error: 'Failed to connect to Gemini: $e',
        model: model,
      );
    }
  }

  /// Stream chat responses (for real-time streaming)
  static Stream<String> streamChat(
    List<AIMessage> messages, {
    String model = _defaultModel,
  }) async* {
    if (!isConfigured) {
      yield 'Error: Gemini API key not configured';
      return;
    }

    try {
      // Convert messages to Gemini format
      final contents = messages.map((message) {
        return {
          'role': message.role == 'assistant' ? 'model' : 'user',
          'parts': [
            {'text': message.content}
          ]
        };
      }).toList();

      final request = http.Request(
        'POST',
        Uri.parse('$_baseUrl/models/$model:streamGenerateContent?key=$_apiKey'),
      );

      request.headers.addAll({
        'Content-Type': 'application/json',
      });

      request.body = jsonEncode({
        'contents': contents,
      });

      final streamedResponse = await request.send();

      await for (var chunk in streamedResponse.stream.transform(utf8.decoder)) {
        try {
          final data = jsonDecode(chunk);
          final content = data['candidates'][0]['content']['parts'][0]['text'];
          if (content != null) {
            yield content;
          }
        } catch (e) {
          // Skip invalid JSON
        }
      }
    } catch (e) {
      yield 'Error: Failed to stream from Gemini: $e';
    }
  }
}

