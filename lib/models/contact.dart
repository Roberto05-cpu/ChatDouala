
import 'package:chat_douala/models/message.dart';

class Contact {

  const Contact({
    required this.id,
    required this.name,
    required this.avatar ,
    this.unreadCount = 0,
    this.isOnline = false,
    this.messages = const []
  });

  final String id;
  final String name;
  final String avatar;
  final int unreadCount;
  final bool isOnline ;
  final List<Message> messages;

  String get lastMessage => messages.isEmpty ? "" : messages.last.content;

  Contact copyWith({
    String? name,
    String? avatar,
    int? unreadCount,
    bool? isOnline,
    List<Message>? messages
  }) {
    return Contact(
        id: id,
        name: name ?? this.name,
        avatar: avatar ?? this.avatar,
        unreadCount: unreadCount ?? this.unreadCount,
        isOnline: isOnline ?? this.isOnline,
        messages: messages ?? this.messages
    );
  }
}