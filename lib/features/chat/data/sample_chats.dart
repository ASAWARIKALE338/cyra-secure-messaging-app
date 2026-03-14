import 'package:flutter/material.dart';
import 'package:cyra/features/chat/domain/chat_model.dart';
class SampleChats {
  static List<ChatModel> getChats() {
    return [
      ChatModel(
        id: 'ai_mitra',
        contactName: 'Mitra AI',
        lastMessage: 'How can I assist you today?',
        timestamp: DateTime.now(),
        isPinned: true, // pin AI to the top always
        avatarColor: Colors.purple.shade700,
      ),
      ChatModel(
        id: '1',
        contactName: 'Alice',
        lastMessage: 'See you tomorrow!',
        timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
        unreadCount: 2,
        streakCount: 150, // Special Diamond Badge (> 100)
        isStreakPublic: true, // Bob allows logic
        avatarColor: Colors.purple,
      ),
      ChatModel(
        id: '2',
        contactName: 'Bob',
        lastMessage: 'Got the encrypted file.',
        timestamp: DateTime.now().subtract(const Duration(hours: 1)),
        isSentByMe: true,
        messageStatus: MessageStatus.read,
        streakCount: 45, // Star Badge (> 30)
        isStreakPublic: false, // Alice hides her data
        avatarColor: Colors.blue,
      ),
      ChatModel(
        id: '3',
        contactName: 'Charlie',
        lastMessage: 'Haha, that\'s funny!',
        timestamp: DateTime.now().subtract(const Duration(hours: 5)),
        streakCount: 12, // Lightning Badge (> 7)
        isStreakPublic: true, 
        avatarColor: Colors.green,
      ),
      ChatModel(
        id: '4',
        contactName: 'Dave',
        lastMessage: 'Are we still on for the meeting?',
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
        streakCount: 3, // Normal Fire Badge (> 0, < 7)
        isStreakPublic: false,
        avatarColor: Colors.orange,
      ),
      ChatModel(
        id: '5',
        contactName: 'Eve',
        lastMessage: 'Okay, thanks.',
        timestamp: DateTime.now().subtract(const Duration(days: 2)),
        streakCount: 0, // No streak badge
        avatarColor: Colors.teal,
      ),
    ];
  }

  static List<ChatModel> getArchivedChats() {
    return [];
  }
}
