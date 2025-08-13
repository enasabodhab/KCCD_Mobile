import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/strings/apply_for_voluntary_strings_manager.dart';
import '../../../../core/utils/validators.dart';
import '../../../../data/datasources/local/lists_data.dart';
import '../../../../injection_container.dart';
import '../../../bloc/normal_user/apply_for_voluntury/cubit.dart';
import '../../../bloc/normal_user/apply_for_voluntury/state.dart';
import '../../../routes/routes_manager.dart';
import '../../../widgets/apply_for_guarantee_widgets/custom_drop_down_filed_widget.dart';
import '../../../widgets/auth_widgets/button_widget.dart';
import '../../../widgets/auth_widgets/custom_text_filed_widget.dart';

class ApplyForVoluntary2 extends StatelessWidget {
  const ApplyForVoluntary2({super.key});

  @override
  Widget build(BuildContext context) {
    return _BuildVolunt2();
  }
}

class _BuildVolunt2 extends StatelessWidget {
  _BuildVolunt2({super.key});

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ApplyForVoluntaryCubit>();

    return Form(
      key: cubit.formKey2,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: BlocBuilder<ApplyForVoluntaryCubit, ApplyForVoluntaryState>(
          builder: (context, state) {
            final formState = state is VoluntaryFormState
                ? state
                : VoluntaryFormState(); // حالة افتراضية عند أول تشغيل

            return Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        customDropDownField(
                          hint: ApplyForVoluntaryStrings.healthStatus,
                          items: healthStatus!,
                          value: cubit.healthStatusController,
                          onChanged: (newValue) {
                            cubit.healthStatusController = newValue.toString();
                            cubit.updateHealthStatus(newValue.toString());
                          },
                          validator: (value) => Validators.notEmpty(value),
                        ),

                        // يظهر حقل المرض فقط إذا كانت الحالة تتطلب ذلك
                        if (formState.showHealthField)
                          CustomTextField(
                            label: ApplyForVoluntaryStrings.diseaseName,
                            controller: cubit.diseaseNameController,
                            validator: (value) => Validators.notEmpty(value),
                          ),

                        customDropDownField(
                          hint: ApplyForVoluntaryStrings.educationLevel,
                          items: eduLevel!,
                          value: cubit.educationLevelController,
                          onChanged: (newValue) {
                            cubit.educationLevelController = newValue
                                .toString();
                            cubit.updateEduField(newValue.toString());
                          },
                          validator: (value) => Validators.notEmpty(value),
                        ),
                        CustomTextField(
                          label: ApplyForVoluntaryStrings.educationField,
                          controller: cubit.educationFiledController,
                          validator: (value) => Validators.notEmpty(value),
                        ),

                        // في حال اختيار تعليم متقدم
                        if (formState.showEduFields) ...[
                          customDropDownField(
                            hint: ApplyForVoluntaryStrings.studyYear,
                            items: studyYear!,
                            value: cubit.studyYearController,
                            onChanged: (value) {
                              cubit.studyYearController = value.toString();
                            },
                            validator: (value) => Validators.notEmpty(value),
                          ),
                          CustomTextField(
                            label: ApplyForVoluntaryStrings.specialization,
                            controller: cubit.specialController,
                            validator: (value) => Validators.notEmpty(value),
                          ),
                        ],

                        CustomTextField(
                          label: ApplyForVoluntaryStrings.skills,
                          controller: cubit.skills,
                          validator: (value) => Validators.notEmpty(value),
                        ),
                      ],
                    ),
                  ),
                ),
                // Row(
                //
                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //
                //   children: [
                //     AuthButton(
                //       buttonTitle: ApplyForVoluntaryStrings.previous,
                //       color: Colors.white,
                //       textColor: AppColors.grey1,
                //
                //       onPressed: () {
                //
                //       },
                //     ),AuthButton(
                //       buttonTitle: ApplyForVoluntaryStrings.next,
                //       onPressed: () {
                //         Navigator.pushNamed(context, Routes.applyForVoluntary2);
                //       },
                //     ),
                //   ],
                // ),
              ],
            );
          },
        ),
      ),
    );
  }
}
