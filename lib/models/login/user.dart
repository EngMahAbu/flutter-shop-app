class User {
  String name = '';
  String email = '';
  String role = '';

  User();

  User.fromMap(Map<String, dynamic> jsonMap) {
    name = jsonMap['name'];
    email = jsonMap['email'];
    role = jsonMap['role'];
  }
}