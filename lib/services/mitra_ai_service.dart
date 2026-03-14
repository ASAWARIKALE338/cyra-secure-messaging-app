import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:cyra/models/ai_message_model.dart';

class MitraAiService {
  Future<String> getAiResponse(List<AiMessageModel> history, String currentMessage) async {
    // In production, fetch the secure API key from `.env`
    final apiKey = dotenv.env['MITRA_AI_API_KEY'];
    
    // Fallback simulated logic if API key isn't genuinely set
    if (apiKey == null || apiKey == 'your_secure_mitra_api_key' || apiKey.isEmpty) {
      // Simulate network delay
      await Future.delayed(const Duration(seconds: 2));

      String lowerMsg = currentMessage.toLowerCase();
      if (lowerMsg.contains("hello") || lowerMsg.contains("hi")) {
        return "Hello! I am Mitra AI Assistant, your secure messaging partner. How can I help you today?";
      } else if (lowerMsg.contains("secure") || lowerMsg.contains("encrypt")) {
        return "Your messages in Cyra are secure and encrypted. Our conversations do not compromise your core data.";
      } else {
        return "I am Mitra AI Assistant in simulation mode. To enable my full capabilities, insert a valid API key into your `.env` file! You asked about: '$currentMessage'.";
      }
    }

    // REAL API INTEGRATION LOGIC
    try {
      final url = Uri.parse('https://api.your-llm-provider.com/v1/chat/completions'); // Placeholder endpoint
      
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $apiKey',
        },
        body: jsonEncode({
          'messages': [
            {'role': 'system', 'content': 'You are Mitra AI Assistant, integrated directly into a secure chat app to help users with messaging tasks.'},
            ...history.map((msg) => {
              'role': msg.isUser ? 'user' : 'assistant',
              'content': msg.text
            }),
            {'role': 'user', 'content': currentMessage}
          ]
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['choices'][0]['message']['content'];
      } else {
        throw Exception('Failed to get response from Mitra AI API (Status: ${response.statusCode})');
      }
    } catch (e) {
      return "I'm having trouble connecting to my servers right now due to a network error. Ensure your connection and API key are valid. Details: $e";
    }
  }
}
