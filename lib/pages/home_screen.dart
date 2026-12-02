import 'package:chat_douala/models/contact.dart';
import 'package:chat_douala/pages/communities_screen.dart';
import 'package:chat_douala/pages/conversations_screen.dart';
import 'package:chat_douala/pages/profile_screen.dart';
import 'package:chat_douala/pages/update_screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.contacts});

  final List<Contact> contacts;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  int _currentIndex = 0;

  _setCurrentIndex(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: [
          ConversationsScreen(),
          UpdateScreen(contacts: widget.contacts,),
          CommunitiesScreen(),
          ProfileScreen()
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => _setCurrentIndex(index),
        type: BottomNavigationBarType.fixed,
        unselectedItemColor: Colors.grey,
        selectedItemColor: Colors.green,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        iconSize: 25,
        elevation: 8,
        items: [
          BottomNavigationBarItem(
              icon: Icon(Icons.chat),
              label: 'Chats'
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.update),
              label: 'Updates'
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.groups),
              label: 'Communities'
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Profil'
          )
        ],
      ),
    );
  }
}
