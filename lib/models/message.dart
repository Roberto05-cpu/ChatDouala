class Message {
  const Message({
    required this.id,
    required this.senderId,
    required this.content,
    required this.time,
  });

  final String id;
  final String senderId;
  final String content;
  final DateTime time;

  bool get isMe => senderId == "me";
}