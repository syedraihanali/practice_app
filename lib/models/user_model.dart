class UserModel {
  final String name;
  final String imagePath;
  final String plan;

  UserModel({
    required this.name,
    required this.imagePath,
    this.plan = 'Free',
    });
}
