import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../core/models/ai_message.dart';
import '../core/models/ai_response.dart';
import 'openai_service.dart';
import 'gemini_service.dart';

/// AI Provider enum
enum AIProvider {
  openai,
  gemini,
  custom,
}

/// Centralized AI Service for managing different AI providers
class AIService {
  static AIProvider _currentProvider = AIProvider.openai;
  
  /// Initialize AI Service (load environment variables)
  static Future<void> init() async {
    try {
      await dotenv.load(fileName: ".env");
    } catch (e) {
      print('Warning: Could not load .env file: $e');
    }
  }

  /// Set the current AI provider
  static void setProvider(AIProvider provider) {
    _currentProvider = provider;
  }

  /// Get current provider
  static AIProvider get currentProvider => _currentProvider;

  /// Check if API key is configured for a provider
  static bool isConfigured(AIProvider provider) {
    switch (provider) {
      case AIProvider.openai:
        return OpenAIService.isConfigured;
      case AIProvider.gemini:
        return GeminiService.isConfigured;
      case AIProvider.custom:
        return dotenv.env['CUSTOM_AI_KEY']?.isNotEmpty ?? false;
    }
  }

  /// Send a simple text prompt and get response
  static Future<AIResponse> sendMessage(String prompt) async {
    switch (_currentProvider) {
      case AIProvider.openai:
        return await OpenAIService.sendMessage(prompt);
      case AIProvider.gemini:
        return await GeminiService.sendMessage(prompt);
      case AIProvider.custom:
        throw UnimplementedError('Custom AI provider not implemented');
    }
  }

  /// Send a chat conversation and get response
  static Future<AIResponse> sendChat(List<AIMessage> messages) async {
    switch (_currentProvider) {
      case AIProvider.openai:
        return await OpenAIService.sendChat(messages);
      case AIProvider.gemini:
        return await GeminiService.sendChat(messages);
      case AIProvider.custom:
        throw UnimplementedError('Custom AI provider not implemented');
    }
  }

  /// Generate text completion
  static Future<AIResponse> generateCompletion({
    required String prompt,
    int maxTokens = 500,
    double temperature = 0.7,
  }) async {
    switch (_currentProvider) {
      case AIProvider.openai:
        return await OpenAIService.generateCompletion(
          prompt: prompt,
          maxTokens: maxTokens,
          temperature: temperature,
        );
      case AIProvider.gemini:
        return await GeminiService.generateCompletion(
          prompt: prompt,
          maxTokens: maxTokens,
          temperature: temperature,
        );
      case AIProvider.custom:
        throw UnimplementedError('Custom AI provider not implemented');
    }
  }

  /// Stream chat responses (for real-time streaming)
  static Stream<String> streamChat(List<AIMessage> messages) {
    switch (_currentProvider) {
      case AIProvider.openai:
        return OpenAIService.streamChat(messages);
      case AIProvider.gemini:
        return GeminiService.streamChat(messages);
      case AIProvider.custom:
        throw UnimplementedError('Custom AI provider not implemented');
    }
  }

  /// Get available models for current provider
  static List<String> getAvailableModels() {
    switch (_currentProvider) {
      case AIProvider.openai:
        return OpenAIService.availableModels;
      case AIProvider.gemini:
        return GeminiService.availableModels;
      case AIProvider.custom:
        return ['custom-model'];
    }
  }

  /// Get provider name
  static String getProviderName() {
    switch (_currentProvider) {
      case AIProvider.openai:
        return 'OpenAI';
      case AIProvider.gemini:
        return 'Google Gemini';
      case AIProvider.custom:
        return 'Custom AI';
    }
  }
}

