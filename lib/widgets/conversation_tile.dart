import 'package:chat_douala/models/contact.dart';
import 'package:chat_douala/pages/chat_screen.dart';
import 'package:flutter/material.dart';

class ConversationTile extends StatelessWidget {
  final Contact contact;
  
  const ConversationTile({super.key, required this.contact});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        radius: 28,
        backgroundImage: AssetImage(contact.avatar),
      ),
      title: Text(
        contact.name,
        style: const TextStyle(
          fontWeight: FontWeight.bold
        ),
      ),
      subtitle: Text(
        contact.lastMessage,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(contact.time),

          if (contact.unreadCount > 0)
            CircleAvatar(
              radius: 10,
              backgroundColor: Colors.green,
              child: Text(
                '${contact.unreadCount}',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 11
                ),
              ),
            )
        ],
      ),
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ChatScreen(contact: contact,)
            )
        );
      },
    );
  }
}
