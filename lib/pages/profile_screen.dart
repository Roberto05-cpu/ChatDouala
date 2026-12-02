import 'package:chat_douala/models/my_profile.dart';
import 'package:chat_douala/pages/appearance_screen.dart';
import 'package:chat_douala/pages/edit_profile_screen.dart';
import 'package:chat_douala/widgets/settingProfile.dart';
import 'package:flutter/material.dart';
import 'dart:io';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {

  late MyProfile _profile;

  @override
  void initState() {
    super.initState();
    _profile = MyProfile(
        name: "Marie Dupont",
        about: "Disponible",
        phone: "+237 6 12 34 56 78",
        avatarPath: null
    );
  }

  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: Colors.white,
      appBar: AppBar(
        //backgroundColor: Colors.white,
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
                      backgroundImage: _profile.avatarPath == null ? const AssetImage("assets/images/img2.jpg") : FileImage(File(_profile.avatarPath!)) as ImageProvider,
                    ),
                    SizedBox(height: 10,),
                    Text(
                      _profile.name,
                      style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold
                      ),
                    ),
                    SizedBox(height: 5,),
                    Text(
                      _profile.about,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600]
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
                      subTitle: "Confidentialité, sécurité, changer numéro, modifier nom, photo...",
                      onTap: () async {
                        final result = await Navigator.push<MyProfile>(
                          context,
                          MaterialPageRoute(builder: (_) => EditProfileScreen(profile: _profile))
                        );

                        if (result != null) {
                          setState(() {
                            _profile = result;
                          });
                        }
                      }
                  ),
                  Settingprofile(
                      icon: Icons.notifications,
                      title: "Notifications",
                      subTitle: "Son, vibrations, notifications",
                      onTap: () {},
                  ),
                  Settingprofile(
                      icon: Icons.palette,
                      title: "Apparence",
                      subTitle: "Thème, fond d'ecran",
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const AppearanceScreen())
                        );
                      },
                  ),
                  Settingprofile(
                      icon: Icons.help,
                      title: "Aide",
                      subTitle: "Centre d'aide, nous contacter",
                      onTap: () {},
                  ),
                  Settingprofile(
                      icon: Icons.info,
                      title: "A propos",
                      subTitle: "Version 1.0.0",
                      onTap: () {},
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
