import 'dart:convert';

enum MessageStatus { sent, delivered, read }

class Message {
  const Message({
    required this.id,
    required this.senderId,
    required this.content,
    required this.time,
    this.status = MessageStatus.sent
  });

  final String id;
  final String senderId;
  final String content;
  final DateTime time;
  final MessageStatus status;

  bool get isMe => senderId == "me";

  Message copyWith({MessageStatus? status}) {
    return Message(
      id: id,
      senderId: senderId,
      content: content,
      time: time,
      status: status ?? this.status
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'senderId': senderId,
      'content': content,
      'time': time.toIso8601String(),
      'status': status
    };
  }

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
        id: json['id'],
        senderId: json['senderId'],
        content: json['content'],
        time: DateTime.parse(json['time']),
        status: MessageStatus.values.firstWhere(
            (e) => e.name == json['status'],
            orElse: () => MessageStatus.sent
        )
    );
  }
}