import '../models/message_model.dart';

class ImageMessageService {
  // In a real app, this would use Firestore, SQLite, or a REST API
  // For demonstration, we'll keep a local in-memory list or just return updated models
  
  /// Simulates sending an image message, appending the `isViewOnce` flag
  Future<MessageModel> sendImageMessage({
    required String senderId,
    required String receiverId,
    required String imageUrl,
    bool isViewOnce = false,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    
    final newMessage = MessageModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      senderId: senderId,
      receiverId: receiverId,
      content: imageUrl,
      messageType: 'image',
      timestamp: DateTime.now(),
      isViewOnce: isViewOnce,
      isViewed: false,
    );
    
    // Here you would typically save newMessage to your database
    return newMessage;
  }

  /// Simulates marking an image as viewed
  Future<MessageModel> markMessageAsViewed(MessageModel message) async {
    // Only valid for view once images that haven't been viewed yet
    if (!message.isViewOnce || message.isViewed) {
      return message;
    }
    
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 300));
    
    // Create an updated copy of the message marking it as viewed
    final updatedMessage = message.copyWith(isViewed: true);
    
    // In a real app:
    // 1. Update the database (e.g., Firestore) to set `isViewed = true`
    // 2. Optionally, delete the actual image file from storage to save space and ensure security
    
    return updatedMessage;
  }
}
