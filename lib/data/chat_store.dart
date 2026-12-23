
import '../models/chat_message.dart';

// PENYIMPANAN SEMENTARA PERCAKAPAN
class ChatStore {
  static final Map<String, List<ChatMessage>> _conversations = {};

  // Mengambil percakapan berdasarkan ID kontak
  static List<ChatMessage> messagesFor({
    required String contactId,
    required String currentUserId,
  }) {
    return _conversations.putIfAbsent(
      contactId,
      () => [
        ChatMessage(
          text: 'Bro, apa kabar?',
          senderId: contactId,
          sentAt: DateTime.now().subtract(
            const Duration(minutes: 10),
          ),
        ),
        ChatMessage(
          text: 'Baik bro, lu sendiri gimana?',
          senderId: currentUserId,
          sentAt: DateTime.now().subtract(
            const Duration(minutes: 8),
          ),
        ),
        ChatMessage(
          text: 'Alhamdulillah baik juga!',
          senderId: contactId,
          sentAt: DateTime.now().subtract(
            const Duration(minutes: 5),
          ),
        ),
      ],
    );
  }

  // Mengambil pesan terakhir
  static ChatMessage? latestMessageFor({
    required String contactId,
    required String currentUserId,
  }) {
    final messages = messagesFor(
      contactId: contactId,
      currentUserId: currentUserId,
    );

    if (messages.isEmpty) return null;

    return messages.last;
  }
}
