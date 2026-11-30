import 'package:chat_douala/models/contact.dart';
import 'package:chat_douala/pages/chat_screen.dart';
import 'package:chat_douala/widgets/conversation_tile.dart';
import 'package:chat_douala/widgets/searchbar.dart';
import 'package:flutter/material.dart';
import 'package:chat_douala/data/fake_data.dart';

class ConversationsScreen extends StatefulWidget {
  const ConversationsScreen({super.key});

  @override
  State<ConversationsScreen> createState() => _ConversationsScreenState();
}

class _ConversationsScreenState extends State<ConversationsScreen> {

  late List<Contact> _contacts;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _contacts = List.from(contacts);
  }

  String _formatTime(DateTime time) {
    return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  }

  Future<void> _openChat(Contact contact) async {
    final index = _contacts.indexWhere((c) => c.id == contact.id);

    final result = await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ChatScreen(contact: _contacts[index],)
        )
    );

    if (result != null && mounted) {
      setState(() {
        _contacts[index] = _contacts[index].copyWith(
          lastMessage: result.content,
          time: _formatTime(result.time),
          unreadCount: 0
        );
      });
    }
  }

  Widget build(BuildContext context) {

    final filteredContacts = _searchQuery.isEmpty ?
        _contacts : _contacts.where((contact) {
          return contact.name.toLowerCase().contains(_searchQuery.toLowerCase());}).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          "ChatDouala",
          style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.green
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.camera_alt_outlined),
            onPressed: () {},
          ),
          IconButton(
              onPressed: () {},
              icon: Icon(Icons.more_vert)
          )
        ],
      ),
      body: Column(
        children: [
          SizedBox(height: 10,),
          WhatsapSearchbar(
            onChanged: (value) {
              setState(() {
                _searchQuery = value;
              });
            },
          ),
          Expanded(
            child: filteredContacts.isEmpty ?
                const Center(
                  child: Text("Aucun contact trouve"),
                ) : ListView.builder(
              itemCount: filteredContacts.length,
              itemBuilder: (context, index) {
                final contact = filteredContacts[index];
                return ConversationTile(
                    contact: contact,
                    onTap: () => _openChat(contact)
                );
              },
            )
          )
        ],
      ),
    );
  }
}

