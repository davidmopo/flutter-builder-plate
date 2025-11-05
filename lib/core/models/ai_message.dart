/// AI Message model for chat conversations
class AIMessage {
  final String role; // 'user', 'assistant', 'system'
  final String content;
  final DateTime timestamp;
  final String? id;

  AIMessage({
    required this.role,
    required this.content,
    DateTime? timestamp,
    this.id,
  }) : timestamp = timestamp ?? DateTime.now();

  /// Create user message
  factory AIMessage.user(String content) {
    return AIMessage(
      role: 'user',
      content: content,
    );
  }

  /// Create assistant message
  factory AIMessage.assistant(String content) {
    return AIMessage(
      role: 'assistant',
      content: content,
    );
  }

  /// Create system message
  factory AIMessage.system(String content) {
    return AIMessage(
      role: 'system',
      content: content,
    );
  }

  /// Convert to JSON for API requests
  Map<String, dynamic> toJson() {
    return {
      'role': role,
      'content': content,
    };
  }

  /// Create from JSON response
  factory AIMessage.fromJson(Map<String, dynamic> json) {
    return AIMessage(
      role: json['role'] ?? 'assistant',
      content: json['content'] ?? '',
    );
  }

  /// Create a copy with updated fields
  AIMessage copyWith({
    String? role,
    String? content,
    DateTime? timestamp,
    String? id,
  }) {
    return AIMessage(
      role: role ?? this.role,
      content: content ?? this.content,
      timestamp: timestamp ?? this.timestamp,
      id: id ?? this.id,
    );
  }

  @override
  String toString() {
    return 'AIMessage(role: $role, content: $content, timestamp: $timestamp)';
  }
}

