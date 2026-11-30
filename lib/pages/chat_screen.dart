import 'package:chat_douala/models/contact.dart';
import 'package:chat_douala/models/message.dart';
import 'package:chat_douala/widgets/message_bubble.dart';
import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key, required this.contact});

  final Contact contact;

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final String currentUserId = 'user_001';
  final TextEditingController _messageController = TextEditingController();
  late final List<Message> _messages;

  @override
  void initState() {
    super.initState();

    _messages = [
      Message(
        id: 'msg_001',
        senderId: widget.contact.id,
        content: 'Salut ! Comment tu vas ?',
        time: DateTime.now().subtract(const Duration(minutes: 15)),
      ),
      Message(
        id: 'msg_002',
        senderId: currentUserId,
        content: 'Je vais très bien, merci ! Et toi ?',
        time: DateTime.now().subtract(const Duration(minutes: 12)),
      ),
      Message(
        id: 'msg_003',
        senderId: widget.contact.id,
        content: 'Je vais bien également',
        time: DateTime.now().subtract(const Duration(minutes: 8)),
      ),
    ];
  }

  void _sendMessage() {
    final text = _messageController.text.trim();

    if (text.isEmpty) return;

    setState(() {
      _messages.add(
        Message(
            id: DateTime.now().microsecondsSinceEpoch.toString(),
            senderId: currentUserId,
            content: text,
            time: DateTime.now()
        )
      );
    });
    
    _messageController.clear();
  }
  
  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
            onPressed: () {
              final lastMessage = _messages.isNotEmpty ? _messages.last : null;
              Navigator.pop(context, lastMessage);
            },
            icon: const Icon(Icons.arrow_back)
        ),
        title: Row(
          children: [
            CircleAvatar(
              backgroundImage: AssetImage(widget.contact.avatar),
            ),
            const SizedBox(width: 10,),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                      widget.contact.name,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold
                    ),
                  ),
                  Text(
                    widget.contact.isOnline ? 'En ligne' : 'Hors ligne',
                    style: const TextStyle(fontSize: 12),
                  )
                ],
              ),
            )
          ],
        ),
        actions: [
          IconButton(
              onPressed: () {},
              icon: Icon(Icons.call)
          ),
          IconButton(
              onPressed: () {},
              icon: Icon(Icons.more_vert)
          )
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 10),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                return MessageBubble(
                  message: _messages[index],
                  currentUserId: currentUserId,
                );
              },
            ),
          ),
          SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 8
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _sendMessage(),
                      decoration: InputDecoration(
                        hintText: 'Écrire un message...',
                        filled: true,
                        fillColor: Colors.grey.shade100,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 12,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8,),
                  CircleAvatar(
                    backgroundColor: Colors.green,
                    child: IconButton(
                      onPressed: _sendMessage,
                      icon: const Icon(
                        Icons.send,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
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

