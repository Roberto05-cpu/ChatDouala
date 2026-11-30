import 'package:chat_douala/models/contact.dart';
import 'package:chat_douala/models/message.dart';

final List<Contact> contacts = [
  Contact(
    id: "arsene_001",
    name: "Arsene",
    avatar: "assets/images/img1.jpg",
    messages: [
      Message(id: "a1", senderId: "arsene_001", content: "Yo bro", time: DateTime.now().subtract(const Duration(minutes: 30))),
      Message(id: "a2", senderId: "me", content: "Yo, tu es où ?", time: DateTime.now().subtract(const Duration(minutes: 28))),
      Message(id: "a3", senderId: "arsene_001", content: "Yo bro xdkw", time: DateTime.now().subtract(const Duration(minutes: 10))),
    ],
  ),
  Contact(
    id: "stephane_001",
    name: "Stéphane",
    avatar: "assets/images/img2.jpg",
    messages: [
      Message(id: "s1", senderId: "me", content: "Merci pour hier", time: DateTime.now().subtract(const Duration(hours: 2))),
      Message(id: "s2", senderId: "stephane_001", content: "Merci beaucoup !", time: DateTime.now().subtract(const Duration(hours: 1, minutes: 42))),
    ],
  ),
  Contact(
    id: "yaouba_001",
    name: "Yaouba",
    avatar: "assets/images/img3.jpg",
    messages: [
      Message(id: "y1", senderId: "yaouba_001", content: "Yo bro xdkw", time: DateTime.now().subtract(const Duration(minutes: 10))),
    ],
  ),
  Contact(
    id: "blanche_001",
    name: "Blanche",
    avatar: "assets/images/img4.jpg",
    unreadCount: 2,
    messages: [
      Message(id: "b1", senderId: "me", content: "Bonjour Blanche", time: DateTime.now().subtract(const Duration(hours: 4))),
      Message(id: "b2", senderId: "blanche_001", content: "Bonsoir", time: DateTime.now().subtract(const Duration(hours: 3, minutes: 30))),
    ],
  ),
  Contact(
    id: "ariol_001",
    name: "Ariol",
    avatar: "assets/images/img5.jpg",
    unreadCount: 1,
    messages: [
      Message(id: "ar1", senderId: "ariol_001", content: "j'arrive man", time: DateTime.now().subtract(const Duration(hours: 10, minutes: 50))),
    ],
  ),
  Contact(
    id: "leathicia_001",
    name: "Leathicia",
    avatar: "assets/images/img6.jpg",
    messages: [
      Message(id: "l1", senderId: "leathicia_001", content: "Je t'aime beaucoup", time: DateTime.now().subtract(const Duration(hours: 5, minutes: 10))),
    ],
  ),
];