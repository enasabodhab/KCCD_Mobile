import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_user/presentation/bloc/volunteer/detection/cubit.dart';
import 'package:kccd_user/presentation/pages/volunteer/detection_tasks/detection_1.dart';
import 'package:kccd_user/presentation/pages/volunteer/detection_tasks/detection_3.dart';
import 'package:kccd_user/presentation/pages/volunteer/detection_tasks/detection_4.dart';
import 'package:kccd_user/presentation/pages/volunteer/detection_tasks/detection_5.dart';
import 'package:kccd_user/presentation/pages/volunteer/detection_tasks/detection_6.dart';

import '../../../../core/constants/colors.dart';
import '../../../../core/constants/strings/apply_for_guarantee_strings_manger.dart';
import '../../../../injection_container.dart';
import '../../../widgets/auth_widgets/button_widget.dart';
import 'detection_2.dart';

class DetectionMain extends StatelessWidget {
  const DetectionMain({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<DetectionCubit>()),
        BlocProvider(create: (context) => DetectionPageControllerCubit()),
      ],
      child: const _DetectionView(),
    );
  }
}

class _DetectionView extends StatelessWidget {
  const _DetectionView();

  @override
  Widget build(BuildContext context) {
    final pageCubit = context.read<DetectionPageControllerCubit>();
    final detectionCubit = context.read<DetectionCubit>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('طلب الكشف'),
        leading: BlocBuilder<DetectionPageControllerCubit, int>(
          builder: (context, currentPage) {
            return currentPage > 0
                ? IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                pageCubit.previousPage();
              },
            )
                : const SizedBox();
          },
        ),
      ),
      body: BlocBuilder<DetectionPageControllerCubit, int>(
        builder: (context, currentPage) {
          return PageView(
            controller: pageCubit.pageController,
            physics: const NeverScrollableScrollPhysics(),
            children:  [
               Detection1(),
              Detection2(),
              Detection3(),
              Detection4(),
              Detection5(),
              Detection6(),

            ],
          );
        },
      ),
      bottomNavigationBar: BlocBuilder<DetectionPageControllerCubit, int>(
        builder: (context, currentPage) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (currentPage > 0)
                  Expanded(
                    child: AuthButton(
                      color: AppColors.whileColor,
                      textColor: AppColors.grey1,
                      onPressed: () => pageCubit.previousPage(),
                      buttonTitle: ApplyForGuaranteeStrings.previous,
                    ),
                  ),
                if (currentPage > 0) const SizedBox(width: 16),
                Expanded(
                  child: AuthButton(
                    onPressed: () async {
                      if (currentPage == 0) {
                      //  if (detectionCubit.formKey1.currentState?.validate() ?? false)
                        {
                          pageCubit.nextPage();
                        }
                      } else if (currentPage == 1)
                      {
                      //  if (detectionCubit.formKey2.currentState?.validate() ?? false)
                        {
                          pageCubit.nextPage();
                        }
                      } else {

                        {
                          // if(!detectionCubit.validateFiles()) {
                          //   ScaffoldMessenger.of(context).showSnackBar(
                          //     SnackBar(content: Text("يرجى رفع السيرة الذاتية")),
                          //   );
                          //
                          // }
                          pageCubit.nextPage();
                        //  await detectionCubit.send();
                        }

                      }
                    },
                    buttonTitle: currentPage < 8 ? 'التالي' : 'إرسال الطلب',
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}


class DetectionPageControllerCubit extends Cubit<int> {
  DetectionPageControllerCubit() : super(0);

  final PageController pageController = PageController();

  void goToPage(int page) {
    if (page != state) {
      pageController.animateToPage(
        page,
        duration: const Duration(milliseconds: 500),
        curve: Curves.fastOutSlowIn,
      ).then((_) => emit(page));

    }
  }

  void nextPage() {
    if (state < 9) {
      goToPage(state + 1);
    }
  }

  void previousPage() {
    if (state > 0) {
      goToPage(state - 1);
    }
  }

  @override
  Future<void> close() {
    pageController.dispose();
    return super.close();
  }
}