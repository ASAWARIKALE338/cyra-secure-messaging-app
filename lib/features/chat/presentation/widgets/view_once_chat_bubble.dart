import 'package:flutter/material.dart';
import '../../models/message_model.dart';
import 'package:cyra/features/chat/view_once_image_screen.dart';
import 'package:cyra/services/image_message_service.dart';

class ViewOnceChatBubble extends StatefulWidget {
  final MessageModel message;
  final bool isMe;
  final ImageMessageService imageService;
  final VoidCallback onStateChanged;

  const ViewOnceChatBubble({
    super.key,
    required this.message,
    required this.isMe,
    required this.imageService,
    required this.onStateChanged,
  });

  @override
  State<ViewOnceChatBubble> createState() => _ViewOnceChatBubbleState();
}

class _ViewOnceChatBubbleState extends State<ViewOnceChatBubble> {
  void _openImage() {
    if (widget.message.isViewed || widget.isMe) return;

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ViewOnceImageScreen(
          message: widget.message,
          imageService: widget.imageService,
          onViewed: () {
            // Callback to update parent state when viewed
            widget.onStateChanged();
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    // Bubble colors
    final bgColor = widget.isMe 
        ? theme.colorScheme.primary 
        : (isDark ? Colors.grey.shade800 : Colors.grey.shade200);
    
    final textColor = widget.isMe 
        ? Colors.white 
        : (isDark ? Colors.white : Colors.black87);
        
    final iconColor = widget.isMe ? Colors.white70 : theme.colorScheme.primary;

    // Check if the message is viewed
    final bool isViewed = widget.message.isViewed;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      child: Row(
        mainAxisAlignment: widget.isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          Flexible(
            child: GestureDetector(
              onTap: _openImage,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.only(
                    topLeft: const Radius.circular(16),
                    topRight: const Radius.circular(16),
                    bottomLeft: Radius.circular(widget.isMe ? 16 : 4),
                    bottomRight: Radius.circular(widget.isMe ? 4 : 16),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isViewed ? Icons.check_circle_outline : Icons.looks_one_outlined,
                      color: isViewed ? Colors.grey : iconColor,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      isViewed ? "Opened" : "Photo",
                      style: TextStyle(
                        color: isViewed ? Colors.grey : textColor,
                        fontWeight: FontWeight.w500,
                        fontStyle: isViewed ? FontStyle.italic : FontStyle.normal,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
