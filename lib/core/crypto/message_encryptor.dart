// Cyra scaffold
import '../../models/message_model.dart';

class MessageEncryptor {
  final _key = Key.fromLength(32);
  final _iv = IV.fromLength(16);

  String encryptMessage(String message) {
    final encrypter = Encrypter(AES(_key));
    final encrypted = encrypter.encrypt(message, iv: _iv);
    return encrypted.base64;
  }
}