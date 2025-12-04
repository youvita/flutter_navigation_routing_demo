/// User model class to demonstrate passing objects between screens
class UserModel {
  final int id;
  final String name;
  final String email;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
  });

  @override
  String toString() {
    return 'UserModel(id: $id, name: $name, email: $email)';
  }
}

