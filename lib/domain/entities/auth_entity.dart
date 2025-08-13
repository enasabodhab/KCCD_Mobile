class AuthEntity {
  final String token;
  final String message;
  final UserEntity user;

  AuthEntity({
    required this.token,
    required this.message,
    required this.user,
  });
}

class UserEntity {
  final int id;
  final String fullName;
  final String phoneNumber;
  final String? email;

  UserEntity({
    required this.id,
    required this.fullName,
    required this.phoneNumber,
    this.email,
  });
}
