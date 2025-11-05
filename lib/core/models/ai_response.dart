/// AI Response model
class AIResponse {
  final String content;
  final String model;
  final int? tokensUsed;
  final DateTime timestamp;
  final bool success;
  final String? error;

  AIResponse({
    required this.content,
    required this.model,
    this.tokensUsed,
    DateTime? timestamp,
    this.success = true,
    this.error,
  }) : timestamp = timestamp ?? DateTime.now();

  /// Create success response
  factory AIResponse.success({
    required String content,
    required String model,
    int? tokensUsed,
  }) {
    return AIResponse(
      content: content,
      model: model,
      tokensUsed: tokensUsed,
      success: true,
    );
  }

  /// Create error response
  factory AIResponse.error({
    required String error,
    String model = 'unknown',
  }) {
    return AIResponse(
      content: '',
      model: model,
      success: false,
      error: error,
    );
  }

  @override
  String toString() {
    if (success) {
      return 'AIResponse(model: $model, content: ${content.substring(0, content.length > 50 ? 50 : content.length)}..., tokens: $tokensUsed)';
    } else {
      return 'AIResponse(error: $error)';
    }
  }
}

