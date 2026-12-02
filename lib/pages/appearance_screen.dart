import 'package:chat_douala/main.dart';
import 'package:flutter/material.dart';

class AppearanceScreen extends StatelessWidget {
  const AppearanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Apparence'),
      ),
      body: ValueListenableBuilder<bool>(
        valueListenable: isDarkMode,
        builder: (context, isDark, _) {
          return Column(
            children: [
              RadioListTile<bool>(
                title: const Text('Clair'),
                subtitle: const Text("Thème clair par défaut"),
                value: false,
                groupValue: isDark,
                onChanged: (val) => isDarkMode.value = val!,
              ),
              RadioListTile<bool>(
                title: const Text('Sombre'),
                subtitle: const Text("Thème sombre par défaut"),
                value: true,
                groupValue: isDark,
                onChanged: (val) => isDarkMode.value = val!,
              ),
            ],
          );
        },
      ),
    );
  }
}
