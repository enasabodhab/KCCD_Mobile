import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_user/presentation/bloc/volunteer/detection/cubit.dart';
import 'package:kccd_user/presentation/widgets/detections/upload_files_widget.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/constants/strings/apply_for_voluntary_strings_manager.dart';
import '../../../../core/utils/validators.dart';
import '../../../../data/datasources/local/lists_data.dart';
import '../../../bloc/normal_user/apply_for_voluntury/cubit.dart';
import '../../../widgets/apply_for_guarantee_widgets/custom_drop_down_filed_widget.dart';
import '../../../widgets/apply_for_guarantee_widgets/enter_info_widget.dart';
import '../../../widgets/apply_for_voluntary_widgets/custom_date_picker.dart';
import '../../../widgets/auth_widgets/custom_text_filed_widget.dart';

class Detection5 extends StatelessWidget {
  const Detection5({super.key});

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
      key: cubit.formKey5,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: Column(
          //  mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                        //              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          EnterInfo(text: "معلومات الطفل الأول"),

                          CustomTextField(
                            label: "الاسم الثلاثي",
                            controller: cubit.fatherHealthStatusController,
                            validator: (value) => Validators.notEmpty(value),
                          ),

                          CustomDatePicker(
                            validator: (value) => Validators.validDate(value),
                            label: ApplyForVoluntaryStrings.dateOfBirth,
                            controller: cubit.dataOfBirthController,
                            initialDate: cubit.selectedDate,
                            onDateSelected: (DateTime value) {},
                          ),

                          CustomTextField(
                            label: "الصف",
                            suffixIcon: Icon(Icons.gradient),
                            controller: cubit.motherHealthStatusController,
                            validator: (value) => Validators.notEmpty(value),
                          ),
                          customDropDownField(
                            items: gender!,
                            onChanged: (value) {
                              cubit.motherNameController.text = value
                                  .toString();
                            },
                            hint: 'الجنس',
                            value: cubit.fatherHealthStatusController.text,
                          ),
                          customDropDownField(
                            items: healthStatus!,
                            onChanged: (value) {
                              cubit.motherNameController.text = value
                                  .toString();
                            },
                            hint: 'الحالة الصحية',
                            value: cubit.fatherHealthStatusController.text,
                          ),
                          customDropDownField(
                            items: eduState!,
                            onChanged: (value) {
                              cubit.motherNameController.text = value
                                  .toString();
                            },
                            hint: 'الحالة التعليمية',
                            value: cubit.fatherNationalNumController.text,
                          ),
DocumentUploadCard(title: "وثيقة الدراسة", icon: Icons.menu_book_sharp)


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
