
class MyProfile {
  String name;
  String about;
  String phone;
  String? avatarPath;

  MyProfile({
    required this.name,
    required this.about,
    required this.phone,
    this.avatarPath
  });

  MyProfile copyWith({
    String? name,
    String? about,
    String? phone,
    String? avatarPath
  }) {
    return MyProfile(
        name: name ?? this.name,
        about: about ?? this.about,
        phone: phone ?? this.phone,
        avatarPath: avatarPath?? this.avatarPath
    );
  }
}