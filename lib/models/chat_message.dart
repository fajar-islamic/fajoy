
class ChatMessage {
  final String text;
  final String senderId;
  final DateTime sentAt;

  const ChatMessage({
    required this.text,
    required this.senderId,
    required this.sentAt,
  });
}
