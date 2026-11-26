import 'package:chat_douala/widgets/settingProfile.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          "Profil",
          style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.green
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.settings),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
            children: [
              SizedBox(height: 15,),
              Center(
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 60,
                      backgroundImage: AssetImage("assets/images/img2.jpg"),
                    ),
                    SizedBox(height: 10,),
                    Text(
                      "Marie Dupont",
                      style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold
                      ),
                    ),
                    SizedBox(height: 10,),
                    Text("+237 6 12 34 56 78")
                  ],
                ),
              ),
              SizedBox(height: 10,),
              Divider(),
              Column(
                children: [
                  Settingprofile(
                      icon: Icons.person,
                      title: "Compte",
                      subTitle: "Confidentialité, sécurité, changer numéro"
                  ),
                  Settingprofile(
                      icon: Icons.notifications,
                      title: "Notifications",
                      subTitle: "Son, vibrations, notifications"
                  ),
                  Settingprofile(
                      icon: Icons.palette,
                      title: "Apparence",
                      subTitle: "Thème, fond d'ecran"
                  ),
                  Settingprofile(
                      icon: Icons.help,
                      title: "Aide",
                      subTitle: "Centre d'aide, nous contacter"
                  ),
                  Settingprofile(
                      icon: Icons.info,
                      title: "A propos",
                      subTitle: "Version 1.0.0"
                  ),
                ],
              ),
              SizedBox(
                width: 320,
                height: 56,
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.logout),
                  label: Text("Se déconnecter"),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFE8F5E9),
                      foregroundColor: Colors.green[900],
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30)
                      ),
                      elevation: 0
                  ),
                ),
              ),
              SizedBox(height: 15,)
            ]
        ),
      )
    );
  }
}
