import 'package:chat_douala/models/message.dart';
import 'package:flutter/material.dart';

class MessageBubble extends StatelessWidget {
  const MessageBubble({
    super.key,
    required this.message,
    required this.currentUserId,
    this.isHighlighted = false
  });

  final Message message;
  final String currentUserId;
  final bool isHighlighted;

  @override
  Widget build(BuildContext context) {
    final bool isMe = message.senderId == currentUserId;

    return Align(
      alignment: isMe? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.75,
        ),
        margin: const EdgeInsets.symmetric(
          vertical: 5,
          horizontal: 12
        ),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isHighlighted ? Colors.yellow.shade200 : (isMe? Colors.green.shade100 : Colors.grey.shade200),
          borderRadius: BorderRadius.circular(15)
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              message.content,
              style: const TextStyle(fontSize: 15),
            ),
            const SizedBox(height: 5),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  TimeOfDay.fromDateTime(message.time).format(context),
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.grey.shade700,
                  ),
                ),
                if (isMe) ...[
                  const SizedBox(width: 4,),
                  Icon(
                    message.status == MessageStatus.sent ? Icons.check : Icons.done_all,
                    size: 14,
                    color: message.status == MessageStatus.read ? Colors.lightBlue : Colors.grey.shade700,
                  )
                ]
              ],
            )
          ],
        ),
      ),
    );
  }
}
