import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_user/presentation/bloc/volunteer/detection/cubit.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/constants/strings/apply_for_voluntary_strings_manager.dart';
import '../../../../core/utils/validators.dart';
import '../../../../data/datasources/local/lists_data.dart';
import '../../../bloc/normal_user/apply_for_voluntury/cubit.dart';
import '../../../widgets/apply_for_guarantee_widgets/custom_drop_down_filed_widget.dart';
import '../../../widgets/apply_for_guarantee_widgets/enter_info_widget.dart';
import '../../../widgets/apply_for_voluntary_widgets/custom_date_picker.dart';
import '../../../widgets/auth_widgets/custom_text_filed_widget.dart';

class Detection1 extends StatelessWidget {
  const Detection1({super.key});

  @override
  Widget build(BuildContext context) {
    return _BuildDetection1();
  }
}

class _BuildDetection1 extends StatelessWidget {
  const _BuildDetection1();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<DetectionCubit>();
    return Form(
      key: cubit.formKey1,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),

                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          EnterInfo(text: "معلومات الأم"),
                          Row(
                            children: [
                              //first name

                              // Expanded(
                              //   child: CustomTextField(
                              //     label: ApplyForVoluntaryStrings.firstName,
                              //     suffixIcon: Icon(Icons.person),
                              //     controller: cubit.firstNameController,
                              //     validator:(value)=>Validators.notEmpty(value),
                              //   ),
                              // ),
                              // Expanded(
                              //   child: CustomTextField(
                              //     label: ApplyForVoluntaryStrings.lastName,
                              //     suffixIcon: Icon(Icons.person),
                              //     controller: cubit.lastNameController,
                              //     validator:(value)=>Validators.notEmpty(value),
                              //   ),
                              // ),
                            ],
                          ),
                          // CustomTextField(
                          //   label: ApplyForVoluntaryStrings.fatherName,
                          //   controller: cubit.fatherNameController,
                          //   validator:(value)=>Validators.notEmpty(value),
                          // ),
                          CustomTextField(
                            label: ApplyForVoluntaryStrings.motherName,
                            controller: cubit.motherNameController,
                            validator: (value) => Validators.notEmpty(value),
                          ),
                          customDropDownField(
                            items: motherSocialSatate!,
                            onChanged: (value) {
                              cubit.motherSocialStatusController.text = value
                                  .toString();
                            },
                            hint: 'الحالة الاجتماعية للأم',
                            value: cubit.motherSocialStatusController.text,
                          ),
                          customDropDownField(
                            items: healthStatus!,
                            onChanged: (value) {
                              cubit.motherSocialStatusController.text = value
                                  .toString();
                            },
                            hint: 'الحالة الصحية للأم',
                            value: cubit.motherSocialStatusController.text,
                          ),
                          CustomTextField(
                            label: ApplyForVoluntaryStrings.nationalId,
                            controller: cubit.motherNationalNumController,
                            validator: (value) => Validators.notEmpty(value),
                          ),
                          EnterInfo(text: "هل الأم هي الوصي؟"),
                          YesNoChips(choice: cubit.motherTrustee),
                           EnterInfo(text: "هل الأم هي المعيل؟"),
                          YesNoChips(choice: cubit.motherSponsor),

                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class YesNoChips extends StatefulWidget {
  final bool? choice; // nullable بالبداية ممكن null
  const YesNoChips({super.key, this.choice});

  @override
  State<YesNoChips> createState() => _YesNoChipsState();
}

class _YesNoChipsState extends State<YesNoChips> {
  bool? choice; // النتيجة اللي رح نخزنها

  @override
  void initState() {
    super.initState();
    choice = null; // إذا null → بالبداية ما في اختيار
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: yesNoMap.entries.map((entry) {
            final result = entry.key; // true أو false
            final title = entry.value; // "نعم" أو "لا"

            return ChoiceChip(
              label: Text(title),
              selected: choice == result,
              // إذا null → ما مختار شي
              selectedColor: AppColors.primaryColorLight,
              backgroundColor: Colors.grey.shade200,
              labelStyle: TextStyle(
                color: choice == result ? Colors.white : Colors.black87,
              ),
              onSelected: (_) {
                setState(() {
                  choice = result; // خزّن الاختيار
                });
              },
            );
          }).toList(),
        ),
      ],
    );
  }
}
