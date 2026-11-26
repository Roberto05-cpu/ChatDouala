
class Contact {

  const Contact({
    required this.id,
    required this.name,
    required this.time,
    required this.avatar ,
    required this.lastMessage,
    this.unreadCount = 0,
    this.isOnline = false
  });

  final String id;
  final String name;
  final String lastMessage;
  final String time;
  final String avatar;
  final int unreadCount;
  final bool isOnline ;
}