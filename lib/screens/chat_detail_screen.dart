
import 'package:flutter/material.dart';
import '../models/chat_model.dart';

class ChatDetailScreen extends StatefulWidget {
  final ChatModel chat;
  const ChatDetailScreen({super.key, required this.chat});

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final TextEditingController _ctrl = TextEditingController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final chat = widget.chat;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
        title: Row(
          children: [
            CircleAvatar(backgroundImage: NetworkImage(chat.image)),
            const SizedBox(width: 10),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(chat.name, style: const TextStyle(fontWeight: FontWeight.w600)),
              Text('${chat.lastMessageTime} • ${chat.age}', style: const TextStyle(fontSize: 12, color: Colors.grey))
            ])
          ],
        ),
      ),
      body: Column(
        children: [
          // placeholder for messages area  
          Expanded(
            child: Center(
              child: Text(
                'Chat messages with ${chat.name} would show here.',
                style: const TextStyle(color: Colors.grey),
                textAlign: TextAlign.center,
              ),
            ),
          ),

          // input row (basic, non-persistent—keeps it simple)
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _ctrl,
                      decoration: InputDecoration(
                        hintText: 'Message',
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () {
                      if (_ctrl.text.trim().isEmpty) return;
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Message sent (not really)')));
                      _ctrl.clear();
                    },
                    child: const Icon(Icons.send_outlined),
                    style: ElevatedButton.styleFrom(padding: const EdgeInsets.all(12), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
