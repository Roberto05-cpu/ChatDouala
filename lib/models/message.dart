import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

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

  Map<String, dynamic> toFirestore() {
    return {
      'senderId': senderId,
      'content': content,
      'time': Timestamp.fromDate(time),
      'status': status.name
    };
  }

  factory Message.fromFirestore(String id, Map<String, dynamic> data) {
    return Message(
        id: id,
        senderId: data['senderId'] ?? '',
        content: data['content'] ?? '',
        time: (data['time'] as Timestamp?)?.toDate() ?? DateTime.now(),
        status: MessageStatus.values.firstWhere(
            (e) => e.name == data['status'],
            orElse: () => MessageStatus.sent
        )
    );
  }
}