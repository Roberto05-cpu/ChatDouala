import 'package:flutter/material.dart';

class CommunitiesScreen extends StatelessWidget {
  const CommunitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: Colors.white,
      appBar: AppBar(
        //backgroundColor: Colors.white,
        title: Text(
          "Communities",
          style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.green
          ),
        ),
        actions: [
          IconButton(
              onPressed: () {},
              icon: Icon(Icons.more_vert)
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(25),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.group_add, color: Colors.white,),
                  SizedBox(width: 8,),
                  Text(
                    "Créer une communaute",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold
                    ),
                  )
                ],
            ),
          ),
          const SizedBox(height: 20,),
          const Text(
            "Mes communautés",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold
            ),
          ),
          const SizedBox(height: 10,),
          ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.green.shade100,
              child: const Icon(Icons.school, color: Colors.green,),
            ),
            title: const Text('Classe 3ème Douala', style: TextStyle(fontWeight: FontWeight.bold),),
            subtitle: const Text('12 membres'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
          ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.orange.shade100,
              child: const Icon(Icons.family_restroom, color: Colors.orange,),
            ),
            title: const Text('Famille Nkomo', style: TextStyle(fontWeight: FontWeight.bold),),
            subtitle: const Text('8 membres'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
          ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.blue.shade100,
              child: const Icon(Icons.sports_soccer, color: Colors.blue,),
            ),
            title: const Text('Foot du quartier', style: TextStyle(fontWeight: FontWeight.bold),),
            subtitle: const Text('25 membres'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          )
        ],
      ),
    );
  }
}
