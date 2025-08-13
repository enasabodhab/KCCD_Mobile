import 'package:dio/dio.dart';

import '../../../app_links.dart';
import '../../models/voluntary_error.dart';

abstract class VolunteerRemoteDataSource {
  Future<VoluntaryError> checkPersonalInfo(Map personalInfo);
}

class VolunteerRemoteDataSourceImp implements VolunteerRemoteDataSource {
  final Dio dio;

  VolunteerRemoteDataSourceImp({required this.dio});

  @override
  Future<VoluntaryError> checkPersonalInfo(Map personalInfo) async {
    final Response response = await dio.post(
      AppLinks.voluntaryRequest,
      options: Options(
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        contentType: 'application/json',
      ),

      data: personalInfo,
    );
    print(response);
    return VoluntaryError.fromJson(response.data);
  }
  Future<VoluntaryError> checkHealthAndStudyInfo(Map<String, dynamic> healthAndStudyInfo) async {
    final Response response = await dio.post(
      AppLinks.voluntaryRequest,
      options: Options(
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        contentType: 'application/json',
      ),

      data: healthAndStudyInfo,
    );
    return VoluntaryError.fromJson(response.data);
  }
  // Future<VoluntaryError> checkFiles(Map<String, dynamic> healthAndStudyInfo) async {
  //   final Response response = await dio.post(
  //     AppLinks.voluntaryRequest,
  //     options: Options(
  //       headers: {
  //         'Content-Type': 'application/json',
  //         'Accept': 'application/json',
  //       },
  //       contentType: 'application/json',
  //     ),
  //
  //     data: healthAndStudyInfo,
  //   );
  //   return VoluntaryError.fromJson(response.data);
  // }
}
