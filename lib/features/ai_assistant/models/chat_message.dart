class ChatMessage {
  final String id;
  final String message;
  final bool isUser;
  final DateTime timestamp;

  const ChatMessage({
    required this.id,
    required this.message,
    required this.isUser,
    required this.timestamp,
  });
}