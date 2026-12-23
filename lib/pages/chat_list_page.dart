import 'package:flutter/material.dart';

import '../data/chat_store.dart';
import 'chat_room_page.dart';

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