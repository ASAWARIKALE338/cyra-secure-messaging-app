class AiMessageModel {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  AiMessageModel({
    required this.text,
    required this.isUser,
    required this.timestamp,
  });
}
