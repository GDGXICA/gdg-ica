class UserEntity {
  final String name;
  final String email;
  final String? photoUrl;
  final String token;

  const UserEntity({
    required this.name,
    required this.email,
    required this.photoUrl,
    required this.token,
  });
}
