import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

//import 'package:dio/dio.dart' as dio;
import '../../../../app_links.dart';
import '../../../../data/services/preference_service.dart';
import '../../../../domain/usecases/normal_user/validate_voluntary_request_info.dart';
import '../../../../injection_container.dart';
import 'state.dart';

class ApplyForVoluntaryCubit extends Cubit<ApplyForVoluntaryState> {
  final CheckPersonalInfoUseCase checkPersonalInfoUseCase;

  final TextEditingController motherNameController = TextEditingController();
  final TextEditingController dataOfBirthController = TextEditingController();
  final TextEditingController placeOfBirthController = TextEditingController();
  final TextEditingController detailedAddressController =
      TextEditingController();
  final TextEditingController skills = TextEditingController();
  final TextEditingController availableTime = TextEditingController();
  final TextEditingController aboutYou = TextEditingController();
  final TextEditingController nationalID = TextEditingController();
  final TextEditingController diseaseNameController = TextEditingController();
  final TextEditingController educationFiledController =
      TextEditingController();
  final TextEditingController specialController = TextEditingController();
  final TextEditingController previousVolunteerDuration =
      TextEditingController();
  int? sectorIdController;
  String? healthStatusController;
  String? genderController;
  String? educationLevelController;
  String? studyYearController;
  final formKey1 = GlobalKey<FormState>();
  final formKey2 = GlobalKey<FormState>();
  final formKey3 = GlobalKey<FormState>();
  final List<int> selectedProgramIds = [];
  DateTime selectedDate = DateTime.now();
  File? file;
  File? profile;
  final prefs = sl<PreferencesService>();

  Map<String, dynamic> get data => {
    // 'FirstName': firstNameController.text,
    // 'FatherName': fatherNameController.text,
    // 'LastName': lastNameController.text,
    'MotherFullName': motherNameController.text,
    'Gender': genderController,
    'BirthDate': dataOfBirthController.text,
    'PlaceOfBirth': placeOfBirthController.text,
    'DetailedAddress': detailedAddressController.text,
    'SectorID': sectorIdController,
    'HealthStatus': healthStatusController,
    'DiseaseName': diseaseNameController.text,
    'EducationLevel': educationLevelController,
    'EducationField': educationFiledController.text,
    'StudyYear': studyYearController,
    'Specialization': specialController.text,
    'PreviousVolunteerDuration': previousVolunteerDuration.text,
    'Skills': skills.text,
    'AvailableTime': availableTime.text,
    'AboutYou': aboutYou.text,
    'NationalID': nationalID.text,
    'ProgramIDs[]': selectedProgramIds,
  };

  ApplyForVoluntaryCubit({required this.checkPersonalInfoUseCase})
    : super(VoluntaryFormState());

  Future send() async {
    print(data);
    if (!validateFiles()) {
      print("error in files");
      // return VoluntaryError(error: cvError);
    }

    final FormData formData;
    if (profile != null) {
      formData = FormData.fromMap({
        ...data,
        'CV': await MultipartFile.fromFile(file!.path),
        'PersonalImage': await MultipartFile.fromFile(profile!.path),
      });
    } else {
      formData = FormData.fromMap({
        ...data,
        'CV': await MultipartFile.fromFile(file!.path),
      });
    }

    try {
      emit(LoadingState());
      final response = await Dio().post(
        AppLinks.voluntaryRequest,
        data: formData,
        options: Options(
          headers: {
            'Content-Type': 'multipart/form-data',
            'Accept': 'application/json',
            'Authorization': 'Bearer ${prefs.token}',
          },
        ),
      );
      print(response.data);
      print(response.statusCode);
      if(response.statusCode==200|| response.statusCode==201)
        {
          print(",,,");
          emit(SuccessState());}// 👈 هذا يظهر نتيجة النجاح
    } on DioException catch (e) {
      if (e.response != null) {
        print('❌ Error Data: ${e.response?.data}');
        print('❌ Status Code: ${e.response?.statusCode}');
      } else {
        print('❌ Dio Error: ${e.message}');
      }
    }

  }

  void updateHealthStatus(String status) {
    healthStatusController = status;

    emit(
      (state as VoluntaryFormState).copyWith(showHealthField: status != 'سليم'),
    );
  }

  void updateEduField(String status) {
    educationLevelController = status;

    emit(
      (state as VoluntaryFormState).copyWith(
        showEduFields: status != 'شهادة إعدادية' && status != 'شهادة ثانوية',
      ),
    );
  }

  void toggleProgram(int programId) {
    if (selectedProgramIds.contains(programId)) {
      selectedProgramIds.remove(programId);
    } else {
      if (selectedProgramIds.length >= 2) return;
      selectedProgramIds.add(programId);
    }
    emit((state as VoluntaryFormState).copyWith());
  }

  void setProfileImage(File imageFile) {
    profile = imageFile;
    emit((state as VoluntaryFormState).copyWith());
  }

  bool validatePage2() {
    return healthStatusController!.isNotEmpty &&
        educationLevelController!.isNotEmpty;
  }

  bool validateFiles() {
    return file != null;
  }

  String? get cvError {
    if (file == null) return 'يجب رفع ملف السيرة الذاتية (CV)';
    return null;
  }

  void setCVFile(File cvFile) {
    file = cvFile;
    emit((state as VoluntaryFormState).copyWith()); // يعمل rebuild
  }


}
