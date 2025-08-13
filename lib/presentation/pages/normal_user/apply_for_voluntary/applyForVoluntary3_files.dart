import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/strings/apply_for_voluntary_strings_manager.dart';
import '../../../../core/utils/validators.dart';
import '../../../bloc/normal_user/apply_for_voluntury/cubit.dart';
import '../../../widgets/apply_for_voluntary_widgets/programs_widget.dart';
import '../../../widgets/apply_for_voluntary_widgets/upload_file_widget.dart';
import '../../../widgets/apply_for_voluntary_widgets/upload_image_widget.dart';
import '../../../widgets/auth_widgets/custom_text_filed_widget.dart';

class Applyforvoluntary3 extends StatelessWidget {
   Applyforvoluntary3({super.key});
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ApplyForVoluntaryCubit>();
    return  Form(
        key: cubit.formKey3,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      UploadProfileImageWidget(
                        imageFile: cubit.profile,
                        onImageSelected: (path) {
                          cubit.setProfileImage(File(path));
                          print(
                            "تم تحديث الصورة الشخصية: ${cubit.profile!.path}",
                          );
                        },
                      ),
                      CustomTextField(
                        label: ApplyForVoluntaryStrings.nationalId,

                        controller: cubit.nationalID,
                        validator:(value)=>Validators.validId(value),
                      ),
                      CustomTextField(
                        label: ApplyForVoluntaryStrings.previousVolunteerDuration,

                        controller: cubit.previousVolunteerDuration,
                        validator:(value)=>Validators.notEmpty(value),
                      ),CustomTextField(
                        label: ApplyForVoluntaryStrings.availableTime,

                        controller: cubit.availableTime,
                        validator:(value)=>Validators.notEmpty(value),
                      ),
                      CustomTextField(
                        label: ApplyForVoluntaryStrings.aboutYou,

                        controller: cubit.aboutYou,
                        validator:(value)=>Validators.notEmpty(value),
                      ),

                      UploadCVWidget(
                        selectedFileName: cubit.file?.path.split("/").last,
                        onFileSelected: (path) {
                          cubit.file = File(path);
                          print(
                            "تم تحديث ملف السيرة الذاتية داخل Cubit: ${cubit.file!.path}",
                          );
                        },
                      ),

                      ProgramsWidget(),
                    ],
                  ),
                ),
              ),

              // AuthButton(buttonTitle: "تأكيد الطلب", onPressed: () {
              //   cubit.send();
              // }),
            ],
          ),
        ),

    );
  }
}
