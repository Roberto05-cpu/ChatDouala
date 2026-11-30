import 'package:flutter/material.dart';

class WhatsapSearchbar extends StatelessWidget {
  const WhatsapSearchbar({
    super.key,
    required this.onChanged
  });

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Color(0xFFF0F2F5),
        borderRadius: BorderRadius.circular(30)
      ),
      child: Row(
        children: [
          Icon(
            Icons.search,
            color: Colors.grey,
            size: 24,
          ),
          SizedBox(width: 10,),
          Expanded(
              child: TextField(
                onChanged: onChanged,
                decoration: InputDecoration(
                  hintText: "Demander a Meta AI ou rechercher un contact",
                  hintStyle: TextStyle(
                    color: Colors.grey,
                    fontSize: 16
                  ),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.zero
                ),
              )
          )
        ],
      ),
    );
  }
}
