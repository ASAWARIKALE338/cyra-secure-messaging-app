import 'package:flutter/material.dart';

enum MessageStatus { sent, delivered, read }

class ChatModel {
  final String id;
  final String contactName;
  final String? contactAvatar;
  final String lastMessage;
  final DateTime timestamp;
  final int unreadCount;
  final bool isPinned;
  final bool isArchived;
  final MessageStatus messageStatus;
  final bool isSentByMe;
  final Color? avatarColor;
  final int streakCount;
  final DateTime? lastInteractionTime;
  final bool isStreakPublic;

  ChatModel({
    required this.id,
    required this.contactName,
    this.contactAvatar,
    required this.lastMessage,
    required this.timestamp,
    this.unreadCount = 0,
    this.isPinned = false,
    this.isArchived = false,
    this.messageStatus = MessageStatus.delivered,
    this.isSentByMe = true,
    this.avatarColor,
    this.streakCount = 0,
    this.lastInteractionTime,
    this.isStreakPublic = false, // Secure default
  });

  // Helper to format timestamp
  String get formattedTime {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inDays == 0) {
      // Today - show time
      final hour = timestamp.hour;
      final minute = timestamp.minute.toString().padLeft(2, '0');
      final period = hour >= 12 ? 'pm' : 'am';
      final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
      return '$displayHour:$minute $period';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      // This week - show day name
      const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
      return days[timestamp.weekday - 1];
    } else {
      // Older - show date
      return '${timestamp.day}/${timestamp.month}/${timestamp.year.toString().substring(2)}';
    }
  }

  // Helper for status icon
  IconData get statusIcon {
    switch (messageStatus) {
      case MessageStatus.sent:
        return Icons.check;
      case MessageStatus.delivered:
        return Icons.done_all;
      case MessageStatus.read:
        return Icons.done_all;
    }
  }

  Color statusIconColor(bool isDark) {
    if (messageStatus == MessageStatus.read) {
      return isDark ? const Color(0xFF4DD0E1) : const Color(0xFF008080);
    }
    return isDark ? Colors.grey.shade400 : Colors.grey.shade600;
  }

  ChatModel copyWith({
    String? id,
    String? contactName,
    String? contactAvatar,
    String? lastMessage,
    DateTime? timestamp,
    int? unreadCount,
    bool? isPinned,
    bool? isArchived,
    MessageStatus? messageStatus,
    bool? isSentByMe,
    Color? avatarColor,
    int? streakCount,
    DateTime? lastInteractionTime,
    bool? isStreakPublic,
  }) {
    return ChatModel(
      id: id ?? this.id,
      contactName: contactName ?? this.contactName,
      contactAvatar: contactAvatar ?? this.contactAvatar,
      lastMessage: lastMessage ?? this.lastMessage,
      timestamp: timestamp ?? this.timestamp,
      unreadCount: unreadCount ?? this.unreadCount,
      isPinned: isPinned ?? this.isPinned,
      isArchived: isArchived ?? this.isArchived,
      messageStatus: messageStatus ?? this.messageStatus,
      isSentByMe: isSentByMe ?? this.isSentByMe,
      avatarColor: avatarColor ?? this.avatarColor,
      streakCount: streakCount ?? this.streakCount,
      lastInteractionTime: lastInteractionTime ?? this.lastInteractionTime,
      isStreakPublic: isStreakPublic ?? this.isStreakPublic,
    );
  }

  /// Helper logic to conceptually verify a streak update
  ChatModel updateStreakWithNewInteraction(DateTime newInteractionTime) {
    if (lastInteractionTime == null) {
      // First interaction starts the clock, but streak is technically 0 days
      return copyWith(lastInteractionTime: newInteractionTime);
    }
    
    final difference = newInteractionTime.difference(lastInteractionTime!);
    
    // ANTI-SPAM LOGIC: Require at least 2 hours between interactions to count towards a streak
    if (difference.inHours >= 2 && difference.inHours <= 24) {
      // Interaction within valid window increases the streak
      return copyWith(
        streakCount: streakCount == 0 ? 1 : streakCount + 1,
        lastInteractionTime: newInteractionTime,
      );
    } else if (difference.inHours > 24) {
      // Break the streak
      return copyWith(
        streakCount: 0,
        lastInteractionTime: newInteractionTime,
      );
    }
    
    // Anti-Spam: Interaction was too soon (e.g. less than 2 hours). We do not increment the streak.
    return this;
  }
}
