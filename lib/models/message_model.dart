class MessageModel {
  final String id;
  final String senderId;
  final String receiverId;
  final String content;       // Text content or Image URL
  final String messageType;   // 'text', 'image', etc.
  final DateTime timestamp;
  final bool isViewOnce;
  final bool isViewed;

  MessageModel({
    required this.id,
    required this.senderId,
    required this.receiverId,
    required this.content,
    required this.messageType,
    required this.timestamp,
    this.isViewOnce = false,
    this.isViewed = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'senderId': senderId,
      'receiverId': receiverId,
      'content': content,
      'messageType': messageType,
      'timestamp': timestamp.toIso8601String(),
      'isViewOnce': isViewOnce,
      'isViewed': isViewed,
    };
  }

  factory MessageModel.fromJson(Map<String, dynamic> json) {
    return MessageModel(
      id: json['id'] as String,
      senderId: json['senderId'] as String,
      receiverId: json['receiverId'] as String,
      content: json['content'] as String,
      messageType: json['messageType'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      isViewOnce: json['isViewOnce'] as bool? ?? false,
      isViewed: json['isViewed'] as bool? ?? false,
    );
  }

  MessageModel copyWith({
    String? id,
    String? senderId,
    String? receiverId,
    String? content,
    String? messageType,
    DateTime? timestamp,
    bool? isViewOnce,
    bool? isViewed,
  }) {
    return MessageModel(
      id: id ?? this.id,
      senderId: senderId ?? this.senderId,
      receiverId: receiverId ?? this.receiverId,
      content: content ?? this.content,
      messageType: messageType ?? this.messageType,
      timestamp: timestamp ?? this.timestamp,
      isViewOnce: isViewOnce ?? this.isViewOnce,
      isViewed: isViewed ?? this.isViewed,
    );
  }
}
