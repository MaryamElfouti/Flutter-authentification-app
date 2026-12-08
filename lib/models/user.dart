class User {
  String id;
  String name;
  String email;
  String password;
  DateTime createdAt;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.createdAt,
  });

  String getInitials() {
    List<String> names = name.trim().split(RegExp(r'\s+'));

    if (names.length >= 2) {
      return '${names[0][0]}${names[1][0]}'.toUpperCase();
    }

    return names[0][0].toUpperCase();
  }
}