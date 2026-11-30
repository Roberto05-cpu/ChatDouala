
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

  Contact copyWith({
    String? lastMessage,
    String? time,
    int? unreadCount,
  }) {
    return Contact(
        id: id,
        name: name,
        time: time ?? this.time,
        avatar: avatar,
        lastMessage: lastMessage ?? this.lastMessage,
        unreadCount: unreadCount ?? this.unreadCount
    );
  }
}