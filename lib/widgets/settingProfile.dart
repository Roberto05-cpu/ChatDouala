import 'package:flutter/material.dart';

class Settingprofile extends StatelessWidget {
  const Settingprofile({
    super.key,
    required this.icon,
    required this.title,
    required this.subTitle,
    this.onTap
  });

  final IconData icon;
  final String title;
  final String subTitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, size: 30,),
      title: Text(
        title,
        style: const TextStyle(
            fontWeight: FontWeight.bold
        ),
      ),
      subtitle: Text(
        subTitle,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 11
        ),
      ),
      trailing: Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
