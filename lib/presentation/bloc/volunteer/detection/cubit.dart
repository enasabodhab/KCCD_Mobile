import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';

import 'state.dart';

class DetectionCubit extends Cubit<DetectionState> {
  DetectionCubit() : super(DetectionState().init());
  TextEditingController motherNameController = TextEditingController();
  TextEditingController motherSocialStatusController = TextEditingController();
  TextEditingController motherHealthStatusController = TextEditingController();
  TextEditingController motherNationalNumController = TextEditingController();
   bool motherTrustee =false;
  bool motherSponsor = false;
  TextEditingController fatherNameController = TextEditingController();
  TextEditingController fatherHealthStatusController = TextEditingController();
  TextEditingController fatherCauseOfDeathController = TextEditingController();
  TextEditingController fatherNationalNumController = TextEditingController();
  bool fatherTrustee = false;
  bool fatherSponsor = false;
  final TextEditingController dataOfBirthController = TextEditingController();

  //TextEditingController motherNationalNumController=TextEditingController();
  DateTime selectedDate = DateTime.now();
  final formKey1 = GlobalKey<FormState>();
  final formKey2 = GlobalKey<FormState>();
  final formKey3 = GlobalKey<FormState>();
  final formKey4 = GlobalKey<FormState>();
  final formKey5 = GlobalKey<FormState>();
  final formKey6 = GlobalKey<FormState>();
}
