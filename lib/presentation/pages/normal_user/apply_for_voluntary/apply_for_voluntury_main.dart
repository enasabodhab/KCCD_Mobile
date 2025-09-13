import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_user/presentation/bloc/normal_user/apply_for_voluntury/state.dart';

import '../../../../core/constants/colors.dart';
import '../../../../core/constants/strings/apply_for_guarantee_strings_manger.dart';
import '../../../../injection_container.dart';
import '../../../bloc/normal_user/apply_for_voluntury/cubit.dart';
import '../../../routes/routes_manager.dart';
import '../../../widgets/auth_widgets/button_widget.dart';
import 'applyForVoluntary1_personal_info.dart';
import 'applyForVoluntary2_health_and_edu.dart';
import 'applyForVoluntary3_files.dart';

class ApplyForVolunturyMain extends StatelessWidget {
  const ApplyForVolunturyMain({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<ApplyForVoluntaryCubit>()),
        BlocProvider(create: (context) => VoluntaryPageControllerCubit()),
      ],
      child: const _ApplyForVolunturyView(),
    );
  }
}

class _ApplyForVolunturyView extends StatelessWidget {
  const _ApplyForVolunturyView();

  @override
  Widget build(BuildContext context) {
    final pageCubit = context.read<VoluntaryPageControllerCubit>();
    final voluntaryCubit = context.read<ApplyForVoluntaryCubit>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('طلب التطوع'),
        leading: BlocBuilder<VoluntaryPageControllerCubit, int>(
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
      body: BlocBuilder<VoluntaryPageControllerCubit, int>(
        builder: (context, currentPage) {
          return PageView(
            controller: pageCubit.pageController,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              ApplyForVoluntary1(),
              ApplyForVoluntary2(),
              Applyforvoluntary3(),
            ],
          );
        },
      ),
      bottomNavigationBar:
          BlocBuilder<ApplyForVoluntaryCubit, ApplyForVoluntaryState>(
            builder: (context, state) {
              if(state is LoadingState)
                {
                  return Center(child: CircularProgressIndicator(),);
                }
              else if (state is SuccessState) {
                Navigator.pushReplacementNamed(context, Routes.successScreen);

              }

              else {
                return BlocBuilder<VoluntaryPageControllerCubit, int>(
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
                                if (voluntaryCubit.formKey1.currentState
                                        ?.validate() ??
                                    false) {
                                  pageCubit.nextPage();
                                }
                              } else if (currentPage == 1) {
                                if (voluntaryCubit.formKey2.currentState
                                        ?.validate() ??
                                    false) {
                                  pageCubit.nextPage();
                                }
                              } else {
                                if (voluntaryCubit.formKey3.currentState
                                        ?.validate() ??
                                    false) {
                                  if (!voluntaryCubit.validateFiles()) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          "يرجى رفع السيرة الذاتية",
                                        ),
                                      ),
                                    );
                                  }
                                  await voluntaryCubit.send();
                                }
                              }
                            },
                            buttonTitle: currentPage < 2
                                ? 'التالي'
                                : 'إرسال الطلب',
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
              }
              return SizedBox();
            },
          ),
    );
  }
}

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Container(
        color: Colors.white,
        width: double.infinity,
        height: 250,
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // أيقونة النجاح الكبيرة
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primaryColor.withOpacity(0.1),
              ),
              padding: const EdgeInsets.all(20),
              child: Icon(
                Icons.check_circle,
                color: AppColors.primaryColor,
                size: 80,
              ),
            ),
            const SizedBox(height: 24),
            // العنوان
            Text(
              "تم إرسال طلبك بنجاح!",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryColorDark,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            // الرسالة التوضيحية
            Text(
              "شكرًا لك على رغبتك في التطوع.\nسيتم مراجعة طلبك والرد عليك قريبًا.",
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[700],
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            // زر العودة
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
              child: const Text(
                "العودة للرئيسية",
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class VoluntaryPageControllerCubit extends Cubit<int> {
  VoluntaryPageControllerCubit() : super(0);

  final PageController pageController = PageController();

  void goToPage(int page) {
    if (page != state) {
      pageController
          .animateToPage(
            page,
            duration: const Duration(milliseconds: 500),
            curve: Curves.fastOutSlowIn,
          )
          .then((_) => emit(page));
    }
  }

  void nextPage() {
    if (state < 2) {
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
