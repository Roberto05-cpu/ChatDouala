import 'package:chat_douala/data/fake_data.dart';
import 'package:chat_douala/models/contact.dart';
import 'package:chat_douala/pages/conversations_screen.dart';
import 'package:chat_douala/pages/home_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:flutter/material.dart';

ValueNotifier<bool> isDarkMode = ValueNotifier(false);

void main() async{
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(valueListenable: isDarkMode, builder: (context, isDark, _) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData.light(),
        darkTheme: ThemeData.dark(),
        themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
        home: HomeScreen(contacts: contacts),
      );
    },);
  }
}

