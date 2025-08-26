import 'package:dio/dio.dart';
import 'package:kccd_user/core/network/dio_client.dart';
import '../../../app_links.dart';
import '../../models/auth_model.dart';
import '../../models/register_model.dart';
import '../../models/register_request_model.dart';

abstract class AuthRemoteDataSource {
  Future<AuthModel> login(String email, String phone);

  Future<RegisterModel> register(RegisterRequestModel model);

  Future<void> logout(String token);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSourceImpl({required this.dio});

  @override
  Future<AuthModel> login(String phone, String password) async {
    final response = await dio.post(
      AppLinks.login,
      data: {'identifier': '00963$phone', 'password': password},
    );
    return AuthModel.fromJson(response.data);
  }

  @override
  Future<RegisterModel> register(RegisterRequestModel model) async {
    final response = await DioHelper.postData(
      url: AppLinks.register,
      data: model.toJson(),
    );
    return RegisterModel.fromJson(response.data);
  }

  @override
  Future<void> logout(String token) async {
    try {
      final response = await dio.post(
        AppLinks.logout,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
      );
      if (response.statusCode != 200) {
        throw Exception("Logout failed with status ${response.statusCode}");
      }
    } catch (e) {
      rethrow;
    }
  }
}
