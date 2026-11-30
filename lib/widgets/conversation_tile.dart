import 'package:chat_douala/models/contact.dart';
import 'package:flutter/material.dart';

class ConversationTile extends StatelessWidget {
  final Contact contact;
  final VoidCallback onTap;
  
  const ConversationTile({
    super.key,
    required this.contact,
    required this.onTap
  });

  String _formatTime(DateTime time) {
    return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final lastMessageTime = contact.messages.isEmpty ?
        "" : _formatTime(contact.messages.last.time);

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
          Text(lastMessageTime),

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
      onTap: onTap,
    );
  }
}
