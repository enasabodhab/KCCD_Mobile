import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/register_entity.dart';

part 'register_request_model.g.dart';

@JsonSerializable()
class RegisterRequestModel extends RegisterEntity {
  @JsonKey(name: 'FirstName')
  final String firstName;

  @JsonKey(name: 'FatherName')
  final String fatherName;

  @JsonKey(name: 'LastName')
  final String lastName;

  @JsonKey(name: 'PhoneNumber')
  final String phoneNumber;

  @JsonKey(name: 'password')
  final String password;

  RegisterRequestModel({
    required this.firstName,
    required this.fatherName,
    required this.lastName,
    required this.phoneNumber,
    required this.password,
  }) : super(
    firstName: firstName,
    fatherName: fatherName,
    lastName: lastName,
    phoneNumber: phoneNumber,
    password: password,
  );

  factory RegisterRequestModel.fromEntity(RegisterEntity entity) {
    return RegisterRequestModel(
      firstName: entity.firstName,
      fatherName: entity.fatherName,
      lastName: entity.lastName,
      phoneNumber: entity.phoneNumber,
      password: entity.password,
    );
  }

  factory RegisterRequestModel.fromJson(Map<String, dynamic> json) =>
      _$RegisterRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$RegisterRequestModelToJson(this);
}
