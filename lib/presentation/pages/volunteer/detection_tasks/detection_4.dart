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

class Detection4 extends StatelessWidget {
  const Detection4({super.key});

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
      key: cubit.formKey4,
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
                          EnterInfo(text: "معلومات العائلة"),

                          CustomTextField(
                            label: "مكان السكن",
                            controller: cubit.fatherHealthStatusController,
                            validator: (value) => Validators.notEmpty(value),
                          ),

                          customDropDownField(
                            items: sectors!,
                            onChanged: (value) {
                              cubit.fatherHealthStatusController.text = value
                                  .toString();
                            },
                            hint: 'القطاع',
                            value: cubit.fatherHealthStatusController.text,
                          ),

                          customDropDownField(
                            items: housingConidtions!,
                            onChanged: (value) {
                              cubit.fatherCauseOfDeathController.text = value
                                  .toString();
                            },
                            hint: 'وضع السكن',
                            value: cubit.fatherCauseOfDeathController.text,
                          ),
                          customDropDownField(
                            items: housingType!,
                            onChanged: (value) {
                              cubit.fatherCauseOfDeathController.text = value
                                  .toString();
                            },
                            hint: 'نوع السكن',
                            value: cubit.fatherCauseOfDeathController.text,
                          ),

                          CustomTextField(
                            label: "رقم دفتر العائلة",
                            suffixIcon: Icon(Icons.numbers),
                            controller: cubit.fatherNationalNumController,
                            validator: (value) => Validators.notEmpty(value),
                          ),
                          CustomTextField(
                            label: "الرقم الأرضي",
                            suffixIcon: Icon(Icons.numbers),
                            controller: cubit.fatherNameController,
                            validator: (value) => Validators.notEmpty(value),
                          ),
                          CustomTextField(
                            label: "عدد الأطفال",
                            suffixIcon: Icon(Icons.people),
                            controller: cubit.motherNameController,
                            validator: (value) => Validators.notEmpty(value),
                          ),
                          // EnterInfo(text: "هل الأب هو الوصي؟"),
                          // YesNoChips(choice: cubit.fatherTrustee),
                          // EnterInfo(text: "هل الأب هو المعيل؟"),
                          // YesNoChips(choice: cubit.fatherSponsor),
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
