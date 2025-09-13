import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/strings/apply_for_voluntary_strings_manager.dart';
import '../../../../core/utils/validators.dart';
import '../../../../data/datasources/local/lists_data.dart';
import '../../../bloc/normal_user/apply_for_voluntury/cubit.dart';
import '../../../widgets/apply_for_guarantee_widgets/custom_drop_down_filed_widget.dart';
import '../../../widgets/apply_for_guarantee_widgets/enter_info_widget.dart';
import '../../../widgets/apply_for_voluntary_widgets/custom_date_picker.dart';
import '../../../widgets/auth_widgets/custom_text_filed_widget.dart';

class ApplyForVoluntary1 extends StatelessWidget {
  const ApplyForVoluntary1({super.key});

  @override
  Widget build(BuildContext context) {
    return _BuildApplyForVolunt1();
  }
}

class _BuildApplyForVolunt1 extends StatelessWidget {
  const _BuildApplyForVolunt1();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ApplyForVoluntaryCubit>();
    return Form(
      key: cubit.formKey1,
     // autovalidateMode: AutovalidateMode.onUserInteraction,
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
                          EnterInfo(text: "المعلومات الشخصية"),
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

                          Row(
                            children: [
                              Expanded(
                                child: CustomDatePicker(
                                  validator: (value) =>
                                      Validators.validDate(value),
                                  label: ApplyForVoluntaryStrings.dateOfBirth,
                                  controller: cubit.dataOfBirthController,
                                  initialDate: cubit.selectedDate,
                                  onDateSelected: (DateTime value) {},
                                ),
                              ),
                              SizedBox(width: 20),
                              Expanded(
                                child: customDropDownField(
                                  hint: ApplyForVoluntaryStrings.gender,
                                  items: genderItems,

                                  onChanged: (value) {
                                    cubit.genderController = value;
                                  },
                                  value: cubit.genderController,
                                  validator: (value) =>
                                      Validators.notEmpty(value),
                                ),
                              ),
                            ],
                          ),

                          CustomTextField(
                            label: ApplyForVoluntaryStrings.placeOfBirth,
                            suffixIcon: Icon(Icons.place_outlined),
                            validator: (value) => Validators.notEmpty(value),
                            controller: cubit.placeOfBirthController,
                          ),

                          CustomTextField(
                            label: ApplyForVoluntaryStrings.detailedAddress,
                            suffixIcon: Icon(Icons.location_city_outlined),
                            controller: cubit.detailedAddressController,
                            validator: (value) => Validators.notEmpty(value),
                          ),

                          customDropDownField(
                            hint: ApplyForVoluntaryStrings.sector,
                            items: sectorItems,
                            value: cubit.sectorIdController,
                            onChanged: (value) {
                              cubit.sectorIdController = value;

                            },
                            validator: (value) => Validators.notZero(value),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            // Align(
            //   alignment: Alignment.centerLeft,
            //   child: AuthButton(
            //     buttonTitle: ApplyForVoluntaryStrings.next,
            //     onPressed: () {
            //       //Navigator.pushNamed(context, Routes.applyForVoluntary2);
            //     },
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
