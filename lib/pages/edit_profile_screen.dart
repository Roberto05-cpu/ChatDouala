import 'dart:io';
import 'package:chat_douala/models/my_profile.dart';
import 'package:flutter/material.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key, required this.profile});
  
  final MyProfile profile;

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  
  late TextEditingController _nameController;
  late TextEditingController _aboutController;
  late MyProfile _editedProfile;
  
  @override
  void initState() {
    super.initState();
    _editedProfile = widget.profile;
    _nameController = TextEditingController(text: widget.profile.name);
    _aboutController = TextEditingController(text: widget.profile.about);
  }
  
  @override
  void dispose() {
    _nameController.dispose();
    _aboutController.dispose();
    super.dispose();
  }
  
  void _save() {
    final updated = _editedProfile.copyWith(
      name: _nameController.text.trim(),
      about: _aboutController.text.trim(),
    );
    Navigator.pop(context, updated);
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Modifier le profil"),
        actions: [
          TextButton(
              onPressed: _save, 
              child: const Text(
                "Enregistrer",
                style: TextStyle(
                  fontWeight: FontWeight.bold
                ),
              )
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Center(
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundImage: _editedProfile.avatarPath == null ? const AssetImage("assets/images/img2.jpg") : FileImage(File(_editedProfile.avatarPath!)) as ImageProvider,
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle
                      ),
                      child: const Icon(
                        Icons.edit,
                        size: 20,
                        color: Colors.white,
                      ),
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 8,),
            const Text(
              "Toucher pour changer la photo",
              style: TextStyle(color: Colors.green, fontSize: 13),
            ),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: "Nom",
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder()
              ),
            ),
            const SizedBox(height: 16,),
            TextField(
              controller: _aboutController,
              decoration: const InputDecoration(
                  labelText: "A propos",
                  prefixIcon: Icon(Icons.info),
                  border: OutlineInputBorder(),
                  helperText: "Ex: Disponible, Occupe ..."
              ),
            ),
            const SizedBox(height: 16,),
            TextField(
              controller: TextEditingController(text: widget.profile.phone),
              enabled: false,
              decoration: const InputDecoration(
                labelText: "Telephone",
                prefixIcon: Icon(Icons.phone),
                border: OutlineInputBorder(),
                helperText: "Le numéro ne peut pas être modifié ici"
              ),
            )
          ],
        ),
      ),
    );
  }
}
