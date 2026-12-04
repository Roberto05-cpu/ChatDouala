import 'dart:async';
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
  final String currentUserId = 'me';
  final TextEditingController _messageController = TextEditingController();
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _isSearching = false;
  String _searchQuery = '';
  int _currentMatchIndex = 0;

  List<int> get _matchedIndices {
    if (_searchQuery.isEmpty) return [];
    final query = _searchQuery.toLowerCase();

    return widget.contact.messages
        .asMap()
        .entries
        .where((e) => e.value.content.toLowerCase().contains(query))
        .map((e) => e.key)
        .toList();
  }

  void _sendMessage() {
    final text = _messageController.text.trim();

    if (text.isEmpty) return;

    final newMessage = Message(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        senderId: currentUserId,
        content: text,
        time: DateTime.now(),
        status: MessageStatus.sent
    );

    setState(() {
      widget.contact.messages.add(newMessage);
    });

    _messageController.clear();

    // simulation livre apres 5s
    Timer(const Duration(seconds: 5), () {
      final index = widget.contact.messages.indexWhere((m) => m.id == newMessage.id);
      if (index != -1 && mounted) {
        setState(() {
          widget.contact.messages[index] = widget.contact.messages[index].copyWith(status: MessageStatus.delivered);
        });
      }
    });

    // simulation livre apres 10s
    Timer(const Duration(seconds: 10), () {
      final index = widget.contact.messages.indexWhere((m) => m.id == newMessage.id);
      if (index != -1 && mounted) {
        setState(() {
          widget.contact.messages[index] = widget.contact.messages[index].copyWith(status: MessageStatus.read);
        });
      }
    });
  }

  void _goToMatch(int direction) {
    final matches = _matchedIndices;
    if (matches.isEmpty) return;
    setState(() {
      _currentMatchIndex = (_currentMatchIndex + direction) % matches.length;
      if (_currentMatchIndex < 0) _currentMatchIndex = matches.length - 1;
    });

    _scrollToMatch(matches[_currentMatchIndex]);
  }

  void _scrollToMatch(int messageIndex) {
    _scrollController.animateTo(
      messageIndex * 70.0,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut
    );
  }

  // apres chaque controller, toujours creer un dispose
  @override
  void dispose() {
    _messageController.dispose();
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final matches = _matchedIndices;

    return Scaffold(
      //backgroundColor: Colors.white,
      appBar: AppBar(
        //backgroundColor: Colors.white,
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.arrow_back)
        ),
        title: _isSearching ?
            TextField(
              controller: _searchController,
              autofocus: true,
              decoration: const InputDecoration(
                hintText: "Rechercher...",
                border: InputBorder.none,
              ),
              onChanged: (v) {
                setState(() {
                  _searchQuery = v;
                  _currentMatchIndex = 0;
                });
                if (v.isNotEmpty && _matchedIndices.isNotEmpty) {
                  Future.microtask(() => _scrollToMatch(_matchedIndices.first));
                }
              },
            ) : Row(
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
          if (_isSearching) ...[
            Text(
              _searchQuery.isEmpty ? '' : '${matches.isEmpty ? 0 : _currentMatchIndex + 1} / ${matches.length}',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold
              ),
            ),
            IconButton(
                onPressed: matches.isEmpty ? null : () => _goToMatch(-1),
                icon: const Icon(Icons.keyboard_arrow_up)
            ),
            IconButton(
                onPressed: matches.isEmpty ? null : () => _goToMatch(1),
                icon: const Icon(Icons.keyboard_arrow_down)
            ),
            IconButton(
                onPressed: () {
                  setState(() {
                    _isSearching = false;
                    _searchQuery = '';
                    _searchController.clear();
                    _currentMatchIndex = 0;
                  });
                },
                icon: const Icon(Icons.close)
            )
          ] else ...[
            IconButton(
                onPressed: () {
                  setState(() {
                    _isSearching = true;
                  });
                },
                icon: const Icon(Icons.search)
            ),
            IconButton(onPressed: () {}, icon: const Icon(Icons.call)),
            IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert))
          ]
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 10),
              itemCount: widget.contact.messages.length,
              itemBuilder: (context, index) {
                final isHighlighted = matches.isNotEmpty && matches[_currentMatchIndex] == index;
                return MessageBubble(
                  message: widget.contact.messages[index],
                  currentUserId: currentUserId,
                  isHighlighted: isHighlighted,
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

