
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// APLIKASI UTAMA
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fajoy',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
      ),
      home: const MyHomePage(title: 'Fajoy App'),
    );
  }
}

// HALAMAN UTAMA
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor:
            Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Selamat datang di Fajoy!'),
              const SizedBox(height: 12),
              const Text('Tempat ngobrol dan berbagi cerita.'),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ChatListPage(),
                    ),
                  );
                },
                icon: const Icon(Icons.chat_bubble_outline),
                label: const Text('Mulai ngobrol'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text('$_counter'),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}

// MODEL DATA PESAN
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

// HALAMAN DAFTAR OBROLAN
class ChatListPage extends StatefulWidget {
  const ChatListPage({super.key});

  @override
  State<ChatListPage> createState() => _ChatListPageState();
}

class _ChatListPageState extends State<ChatListPage> {

  final String _currentUserId = 'fajar_001';

  // Mengubah waktu menjadi format jam dan menit
  String _formatTime(DateTime dateTime) {
    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');

    return '$hour:$minute';
  }

  // Membuat satu baris kontak
  Widget _contactTile(
    BuildContext context,
    String name,
    String contactId,
    String initials,
    Color color,
  ) {
    final lastMessage = ChatStore.latestMessageFor(
      contactId: contactId,
      currentUserId: _currentUserId,
    );

    return ListTile(
      onTap: () async {
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChatRoomPage(
              contactName: name,
              contactId: contactId,
            ),
          ),
        );

        // Memeriksa apakah halaman masih aktif
        if (!mounted) return;

        // Memperbarui daftar obrolan setelah kembali
        setState(() {});
      },
      leading: CircleAvatar(
        backgroundColor: color,
        child: Text(
          initials,
          style: const TextStyle(color: Colors.white),
        ),
      ),
      title: Text(name),
      subtitle: Text(
        lastMessage?.text ?? 'Belum ada pesan',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: lastMessage == null
          ? null
          : Text(_formatTime(lastMessage.sentAt)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Obrolan'),
      ),
      body: ListView(
        children: [
          _contactTile(
            context,
            'Andi',
            'andi_001',
            'AN',
            Colors.deepPurple,
          ),
          const Divider(height: 1),

          _contactTile(
            context,
            'Budi',
            'budi_001',
            'BD',
            Colors.teal,
          ),
          const Divider(height: 1),

          _contactTile(
            context,
            'Rina',
            'rina_001',
            'RN',
            Colors.orange,
          ),
        ],
      ),
    );
  }
}

// PENYIMPANAN SEMENTARA PERCAKAPAN
// ChatStore sudah didefinisikan di atas.

// WIDGET GELEMBUNG PESAN
class MessageBubble extends StatelessWidget {
  final ChatMessage message;
  final bool isMe;

  const MessageBubble({
    super.key,
    required this.message,
    required this.isMe,
  });

  @override
  Widget build(BuildContext context) {
    final hour = message.sentAt.hour.toString().padLeft(2, '0');
    final minute = message.sentAt.minute.toString().padLeft(2, '0');

    return Align(
      alignment: isMe
          ? Alignment.centerRight
          : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isMe
              ? Colors.deepPurple.shade100
              : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message.text),
            const SizedBox(height: 4),
            Text(
              '$hour:$minute',
              style: TextStyle(
                fontSize: 10,
                color: Colors.grey.shade700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// HALAMAN CHAT ROOM
class ChatRoomPage extends StatefulWidget {
  const ChatRoomPage({
    super.key,
    required this.contactName,
    required this.contactId,
  });

  final String contactName;
  final String contactId;

  @override
  State<ChatRoomPage> createState() => _ChatRoomPageState();
}

class _ChatRoomPageState extends State<ChatRoomPage> {
  final String _currentUserId = 'fajar_001';

  final TextEditingController _messageController =
      TextEditingController();

  final ScrollController _scrollController =
      ScrollController();

  late List<ChatMessage> _messages;

  @override
  void initState() {
    super.initState();

    _messages = ChatStore.messagesFor(
      contactId: widget.contactId,
      currentUserId: _currentUserId,
    );
  }

  // Menggulir ke pesan terbaru
  void _scrollToLatestMessage() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;

      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  // Mengirim pesan
  void _sendMessage() {
    final message = _messageController.text.trim();

    if (message.isEmpty) return;

    setState(() {
      _messages.add(
        ChatMessage(
          text: message,
          senderId: _currentUserId,
          sentAt: DateTime.now(),
        ),
      );
    });

    _messageController.clear();
    _scrollToLatestMessage();
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.contactName),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];

                final isMe =
                    message.senderId == _currentUserId;

                return MessageBubble(
                  message: message,
                  isMe: isMe,
                );
              },
            ),
          ),

          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _sendMessage(),
                    decoration: InputDecoration(
                      hintText: 'Ketik pesan...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: _sendMessage,
                  icon: const Icon(Icons.send),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
