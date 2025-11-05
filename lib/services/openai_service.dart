import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../core/models/ai_message.dart';
import '../core/models/ai_response.dart';

/// OpenAI API Service
class OpenAIService {
  static const String _baseUrl = 'https://api.openai.com/v1';
  static const String _defaultModel = 'gpt-3.5-turbo';
  
  static String? get _apiKey => dotenv.env['OPENAI_API_KEY'];
  
  /// Check if API key is configured
  static bool get isConfigured => _apiKey?.isNotEmpty ?? false;

  /// Available OpenAI models
  static const List<String> availableModels = [
    'gpt-4',
    'gpt-4-turbo-preview',
    'gpt-3.5-turbo',
    'gpt-3.5-turbo-16k',
  ];

  /// Send a simple message and get response
  static Future<AIResponse> sendMessage(
    String prompt, {
    String model = _defaultModel,
  }) async {
    if (!isConfigured) {
      return AIResponse.error(
        error: 'OpenAI API key not configured',
        model: model,
      );
    }

    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/chat/completions'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          'model': model,
          'messages': [
            {'role': 'user', 'content': prompt}
          ],
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final content = data['choices'][0]['message']['content'];
        final tokensUsed = data['usage']['total_tokens'];

        return AIResponse.success(
          content: content,
          model: model,
          tokensUsed: tokensUsed,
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
        error: 'Failed to connect to OpenAI: $e',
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
        error: 'OpenAI API key not configured',
        model: model,
      );
    }

    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/chat/completions'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          'model': model,
          'messages': messages.map((m) => m.toJson()).toList(),
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final content = data['choices'][0]['message']['content'];
        final tokensUsed = data['usage']['total_tokens'];

        return AIResponse.success(
          content: content,
          model: model,
          tokensUsed: tokensUsed,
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
        error: 'Failed to connect to OpenAI: $e',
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
        error: 'OpenAI API key not configured',
        model: model,
      );
    }

    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/chat/completions'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          'model': model,
          'messages': [
            {'role': 'user', 'content': prompt}
          ],
          'max_tokens': maxTokens,
          'temperature': temperature,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final content = data['choices'][0]['message']['content'];
        final tokensUsed = data['usage']['total_tokens'];

        return AIResponse.success(
          content: content,
          model: model,
          tokensUsed: tokensUsed,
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
        error: 'Failed to connect to OpenAI: $e',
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
      yield 'Error: OpenAI API key not configured';
      return;
    }

    try {
      final request = http.Request(
        'POST',
        Uri.parse('$_baseUrl/chat/completions'),
      );

      request.headers.addAll({
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $_apiKey',
      });

      request.body = jsonEncode({
        'model': model,
        'messages': messages.map((m) => m.toJson()).toList(),
        'stream': true,
      });

      final streamedResponse = await request.send();

      await for (var chunk in streamedResponse.stream.transform(utf8.decoder)) {
        final lines = chunk.split('\n');
        for (var line in lines) {
          if (line.startsWith('data: ') && !line.contains('[DONE]')) {
            try {
              final data = jsonDecode(line.substring(6));
              final content = data['choices'][0]['delta']['content'];
              if (content != null) {
                yield content;
              }
            } catch (e) {
              // Skip invalid JSON
            }
          }
        }
      }
    } catch (e) {
      yield 'Error: Failed to stream from OpenAI: $e';
    }
  }
}

