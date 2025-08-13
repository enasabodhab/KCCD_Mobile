// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegisterRequestModel _$RegisterRequestModelFromJson(
  Map<String, dynamic> json,
) => RegisterRequestModel(
  firstName: json['FirstName'] as String,
  fatherName: json['FatherName'] as String,
  lastName: json['LastName'] as String,
  phoneNumber: json['PhoneNumber'] as String,
  password: json['password'] as String,
);

Map<String, dynamic> _$RegisterRequestModelToJson(
  RegisterRequestModel instance,
) => <String, dynamic>{
  'FirstName': instance.firstName,
  'FatherName': instance.fatherName,
  'LastName': instance.lastName,
  'PhoneNumber': instance.phoneNumber,
  'password': instance.password,
};
