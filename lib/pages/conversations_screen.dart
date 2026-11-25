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

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 10,),
        WhatsapSearchbar(),
        Expanded(
          child: ListView.builder(
            itemCount: contacts.length,
            itemBuilder: (context, index) {
              final contact = contacts[index];
              return ConversationTile(contact: contact);
            },
          ),
        )
      ],
    );
  }
}

