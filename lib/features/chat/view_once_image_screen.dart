import 'package:flutter/material.dart';
import '../../models/message_model.dart';
import '../../services/image_message_service.dart';

class ViewOnceImageScreen extends StatefulWidget {
  final MessageModel message;
  final ImageMessageService imageService;
  final VoidCallback onViewed;

  const ViewOnceImageScreen({
    super.key,
    required this.message,
    required this.imageService,
    required this.onViewed,
  });

  @override
  State<ViewOnceImageScreen> createState() => _ViewOnceImageScreenState();
}

class _ViewOnceImageScreenState extends State<ViewOnceImageScreen> {
  bool _hasViewed = false;

  @override
  void initState() {
    super.initState();
    // In a real app, we might also use a plugin like `flutter_windowmanager`
    // to secure the screen against screenshots on Android, e.g.:
    // FlutterWindowManager.addFlags(FlutterWindowManager.FLAG_SECURE);
    
    _markAsViewed();
  }

  Future<void> _markAsViewed() async {
    if (!widget.message.isViewed) {
      await widget.imageService.markMessageAsViewed(widget.message);
      widget.onViewed();
    }
    setState(() {
      _hasViewed = true;
    });
  }

  @override
  void dispose() {
    // In a real app, clear the secure flag here
    // FlutterWindowManager.clearFlags(FlutterWindowManager.FLAG_SECURE);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.message.isViewed && !_hasViewed) {
      // If we entered and it was already viewed
      return Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.close, color: Colors.white),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        body: const Center(
          child: Text(
            'This photo was viewed once',
            style: TextStyle(color: Colors.white70, fontSize: 16),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // The actual image
          Center(
            child: InteractiveViewer(
              child: _buildImage(widget.message.content),
            ),
          ),
          
          // Secure Indicator Header
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                color: Colors.black54,
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white),
                      onPressed: () {
                        // Mark as opened
                        Navigator.of(context).pop();
                      },
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.lock, color: Colors.white70, size: 16),
                    const SizedBox(width: 8),
                    const Text(
                      'View Once Message',
                      style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold),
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

  Widget _buildImage(String content) {
    // For demonstration purposes, if the content is a URL, render Image.network
    // If it's a local assert, use Image.asset, etc.
    // We'll assume it's a network URL or a placeholder if it's empty
    if (content.isEmpty) {
      return const Icon(Icons.image_not_supported, color: Colors.white54, size: 100);
    } else if (content.startsWith('http')) {
      return Image.network(
        content,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) => const Icon(
          Icons.broken_image, 
          color: Colors.white54, 
          size: 100
        ),
      );
    } else {
      // Fallback for demo, maybe placeholder asset
      return const Icon(Icons.image, color: Colors.white54, size: 100);
    }
  }
}
