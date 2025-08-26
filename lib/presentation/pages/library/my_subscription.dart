import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_user/core/constants/colors.dart';
import 'package:kccd_user/data/models/subscription_status_model.dart';
import 'package:kccd_user/presentation/bloc/library/my_subscription/state.dart';
import '../../../injection_container.dart';
import '../../bloc/library/my_subscription/cubit.dart';

class MySubscription extends StatelessWidget {
  const MySubscription({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<MySubscriptionCubit>()..getMyState(),
      child: Scaffold(
        backgroundColor: Colors.grey[100],
        appBar: AppBar(title: const Text("اشتراكي")),
        body: const SubscriptionContent(),
      ),
    );
  }
}

class SubscriptionContent extends StatelessWidget {
  const SubscriptionContent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MySubscriptionCubit, MySubscriptionState>(
      builder: (context, state) {
        return switch (state) {
          LoadingState _ => const Center(child: CircularProgressIndicator()),
          ErrorState state => Center(child: Text("خطأ: ${state.message}")),
          Subscribed state => ActiveSubscriptionView(statusModel: state.status),
          _ => const NoSubscriptionView(),
        };
      },
    );
  }
}

class ActiveSubscriptionView extends StatelessWidget {
  final SubscriptionStatusModel statusModel;
  static const _monthlyPlanName = "الباقة الشهرية";
  static const _maxBooksAllowed = 10;
  static const _currentBorrowedBooks = 3;

  const ActiveSubscriptionView({super.key, required this.statusModel});

  @override
  Widget build(BuildContext context) {
    final subscription = statusModel.subscription!;
    final startDate = DateTime.parse(subscription.subscribedAt!);
    final endDate = DateTime.parse(subscription.expiresAt!);
    final daysLeft = subscription.remainingDays!;
    final totalDays = endDate.difference(startDate).inDays;
    final progress = (totalDays - daysLeft) / totalDays;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _SubscriptionCard(
            planName: _monthlyPlanName,
            isActive: statusModel.status!,
            statusMessage: statusModel.message!,
            startDate: startDate,
            endDate: endDate,
            daysLeft: daysLeft,
            progress: progress,
          ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.3),

          const SizedBox(height: 20),

          // _SubscriptionDetailsCard(
          //       maxBooks: _maxBooksAllowed,
          //       borrowedBooks: _currentBorrowedBooks,
          //     )
          //     .animate()
          //     .fadeIn(duration: 500.ms, delay: 200.ms)
          //     .slideY(begin: 0.3),

          const SizedBox(height: 20),

          // const _SubscriptionActions()
          //     .animate()
          //     .fadeIn(duration: 500.ms, delay: 400.ms)
          //     .slideY(begin: 0.3),
        ],
      ),
    );
  }
}

class _SubscriptionCard extends StatelessWidget {
  final String planName;
  final bool isActive;
  final String statusMessage;
  final DateTime startDate;
  final DateTime endDate;
  final int daysLeft;
  final double progress;

  const _SubscriptionCard({
    required this.planName,
    required this.isActive,
    required this.statusMessage,
    required this.startDate,
    required this.endDate,
    required this.daysLeft,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              planName,
              style: Theme.of(
                context,
              ).textTheme.headlineLarge?.copyWith(fontSize: 30),
            ),
            const SizedBox(height: 4),
            Text(
              "الحالة: $statusMessage",
              style: TextStyle(color: isActive ? Colors.green : Colors.red),
            ),
            const SizedBox(height: 12),
            _buildDateRow("تاريخ البداية", _formatDate(startDate)),
            _buildDateRow("تاريخ الانتهاء", _formatDate(endDate)),
            const SizedBox(height: 12),
            Text("الأيام المتبقية: $daysLeft يوم"),
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.grey[300],
              color: AppColors.secondaryColor,
              minHeight: 8,
              borderRadius: BorderRadius.circular(10),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text("$label: "),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return "${date.day}/${date.month}/${date.year}";
  }
}

class _SubscriptionDetailsCard extends StatelessWidget {
  final int maxBooks;
  final int borrowedBooks;

  const _SubscriptionDetailsCard({
    required this.maxBooks,
    required this.borrowedBooks,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _DetailRow(
              icon: Icons.menu_book,
              label: "أقصى عدد استعارات",
              value: "$maxBooks كتاب",
            ),
            const Divider(),
            _DetailRow(
              icon: Icons.book_outlined,
              label: "المستعار حاليًا",
              value: "$borrowedBooks كتاب",
            ),
            const Divider(),
            _DetailRow(
              icon: Icons.check_circle_outline,
              label: "المتبقي",
              value: "${maxBooks - borrowedBooks} كتاب",
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primaryColor),
          const SizedBox(width: 12),
          Expanded(child: Text(label)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

class _SubscriptionActions extends StatelessWidget {
  const _SubscriptionActions();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _ActionButton(
          icon: Icons.refresh,
          label: "تجديد الاشتراك",
          isPrimary: true,
          onPressed: () {},
        ),
        const SizedBox(height: 12),
        _ActionButton(
          icon: Icons.upgrade,
          label: "ترقية الباقة",
          isPrimary: false,
          onPressed: () {},
        ),
        const SizedBox(height: 12),
        TextButton(
          onPressed: () {},
          child: const Text(
            "عرض سجل الاشتراكات",
            style: TextStyle(color: Colors.deepPurple),
          ),
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isPrimary;
  final VoidCallback onPressed;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.isPrimary,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return isPrimary
        ? ElevatedButton.icon(
            onPressed: onPressed,
            icon: Icon(icon),
            label: Text(label),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.secondaryColor,
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
          )
        : OutlinedButton.icon(
            onPressed: onPressed,
            icon: Icon(icon, color: AppColors.primaryColor),
            label: Text(label),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: AppColors.secondaryColor, width: 2),
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
          );
  }
}

class NoSubscriptionView extends StatelessWidget {
  static const _subscriptionCost = 5000;

  const NoSubscriptionView({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<MySubscriptionCubit>();
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.cancel_outlined,
                  size: 60,
                  color: Colors.redAccent,
                ),
                const SizedBox(height: 16),
                Text(
                  "المستخدم غير مشترك حالياً",
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  "يمكنك الاشتراك الآن للاستفادة من خدمات الجمعية.",
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 20,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.secondaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Text(
                    "كلفة الاشتراك: $_subscriptionCost ل.س / شهر",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.secondaryColor,
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                BlocBuilder<MySubscriptionCubit, MySubscriptionState>(
                  builder: (context, state) {
                    if (state is SubLoadingState) {
                      return CircularProgressIndicator();
                    } else {
                      return _ActionButton(
                        icon: Icons.add_circle_outline,
                        label: "تقديم طلب اشتراك",
                        isPrimary: true,
                        onPressed: () async {
                          await cubit.subscribe();

                          if (state is SuccessState) {
                            showCustomDialog(
                              context,
                              title: state.response.message!,
                              message: state.response.data!.expiresAt!,
                            );
                          }
                        },
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.3),
    );
  }
}

void showCustomDialog(
  BuildContext context, {
  required String title,
  required String message,
  String confirmText = "حسنًا",
  VoidCallback? onConfirm,
}) {
  showDialog(
    context: context,
    barrierDismissible: true, // ممكن إغلاقه بالضغط خارج الديالوج
    builder: (context) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        elevation: 5,
        backgroundColor: Colors.white,
        child: Animate(
          effects: [
            FadeEffect(duration: 400.ms),
            ScaleEffect(
              begin: Offset(0.8, 0),
              end: Offset(1, 0),
              duration: 400.ms,
            ),
          ],
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // أيقونة جميلة أعلى الديالوج
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.blueAccent.withOpacity(0.2),
                  ),
                  child: const Icon(
                    Icons.check_circle,
                    size: 50,
                    color: Colors.blueAccent,
                  ),
                ),
                const SizedBox(height: 16),

                // العنوان
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),

                // الرسالة
                Text(
                  message,
                  style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),

                // زر التأكيد
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      if (onConfirm != null) onConfirm();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: Text(
                      confirmText,
                      style: const TextStyle(fontSize: 18),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
