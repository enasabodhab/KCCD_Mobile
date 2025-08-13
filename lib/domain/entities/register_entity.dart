class RegisterEntity {
  final String firstName;
  final String fatherName;
  final String lastName;
  final String phoneNumber;
  final String password;

  const RegisterEntity({
    required this.firstName,
    required this.fatherName,
    required this.lastName,
    required this.phoneNumber,
    required this.password,
  });

  RegisterEntity copyWith({
    String? firstName,
    String? fatherName,
    String? lastName,
    String? phoneNumber,
    String? password,
  }) {
    return RegisterEntity(
      firstName: firstName ?? this.firstName,
      fatherName: fatherName ?? this.fatherName,
      lastName: lastName ?? this.lastName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      password: password ?? this.password,
    );
  }
}
