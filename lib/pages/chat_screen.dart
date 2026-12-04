import 'dart:async';
import 'package:chat_douala/models/contact.dart';
import 'package:chat_douala/models/message.dart';
import 'package:chat_douala/widgets/message_bubble.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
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

  CollectionReference<Map<String, dynamic>> get _messagesRef {
    return FirebaseFirestore.instance
        .collection('chats')
        .doc(widget.contact.id)
        .collection('messages');
  }

  List<Message> _allMessages = [];

  List<int> get _matchedIndices {
    if (_searchQuery.isEmpty) return [];
    final query = _searchQuery.toLowerCase();

    return _allMessages
        .asMap()
        .entries
        .where((e) => e.value.content.toLowerCase().contains(query))
        .map((e) => e.key)
        .toList();
  }

  void _sendMessage() async {
    final text = _messageController.text.trim();

    if (text.isEmpty) return;

    final newMessage = Message(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        senderId: currentUserId,
        content: text,
        time: DateTime.now(),
        status: MessageStatus.sent
    );

    _messageController.clear();

    await _messagesRef.add(newMessage.toFirestore());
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
              _searchQuery.isEmpty ? '' : '${_matchedIndices.isEmpty ? 0 : _currentMatchIndex + 1} / ${_matchedIndices.length}',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold
              ),
            ),
            IconButton(
                onPressed: _matchedIndices.isEmpty ? null : () => _goToMatch(-1),
                icon: const Icon(Icons.keyboard_arrow_up)
            ),
            IconButton(
                onPressed: _matchedIndices.isEmpty ? null : () => _goToMatch(1),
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
            child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                stream: _messagesRef.orderBy('time', descending: false).snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator(),);
                  }

                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return const Center(child: Text("Aucun message. Dis bonjour !"),);
                  }

                  _allMessages = snapshot.data!.docs.map((doc) => Message.fromFirestore(
                    doc.id, doc.data())).toList();

                  final matches = _matchedIndices;

                  return ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    itemCount: _allMessages.length,
                    itemBuilder: (context, index) {
                      final isHighLighted = matches.isNotEmpty && _currentMatchIndex < matches.length && matches[_currentMatchIndex] == index;
                      return MessageBubble(
                          message: _allMessages[index],
                          currentUserId: currentUserId,
                        isHighlighted: isHighLighted,
                      );
                    },
                  );
                }
            )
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

