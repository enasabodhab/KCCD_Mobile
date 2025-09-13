import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:kccd_user/data/models/all_detection_tasks.dart';
import 'package:kccd_user/presentation/bloc/volunteer/all_detection_tasks/cubit.dart';
import 'package:kccd_user/presentation/bloc/volunteer/all_detection_tasks/state.dart';

import '../../../../injection_container.dart';
import '../../../routes/routes_manager.dart';

class AllDetectionTasks extends StatelessWidget {
  const AllDetectionTasks({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<AllDetectionTasksCubit>()..getAllTasks(),
      child: Scaffold(
        backgroundColor: const Color(0xfff5f6fa),
        appBar: AppBar(
          title: const Text(
            "مهام الكفالة",

          ),

        ),
        body: BlocBuilder<AllDetectionTasksCubit, AllDetectionTasksState>(
          builder: (context, state) {
            if (state is SuccessState) {
              final tasks = state.model.data ?? [];
              if (tasks.isEmpty) {
                return const Center(
                  child: Text(
                    "لا توجد مهام حالياً",
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  final task = tasks[index];

                 // final formattedDate = task.du != null
                      // ? DateFormat('yyyy/MM/dd').format(
                      // DateTime.tryParse(task.dueDate.toString()) ??
                      //     DateTime.now())
                      // : "غير محدد";

                  // final taskType = task.taskType ?? "غير معروف";
                  // final volunteerCount = task.volunteerTeamCount ?? 0;
                  // final trusteeName =
                  //     task.trusteeInformation?.threePartName ?? "غير معروف";
                  // final sponsorName =
                  //     task.sponsorInformation?.threePartName ?? "غير معروف";
                  // final sectorName = task.sectorName ?? "غير محدد";
                  final status = task.status ?? "غير محدد";

                  // تحديد لون الحالة
                  Color statusColor;
                  switch (status.toLowerCase()) {
                    case "pending":
                      statusColor = Colors.orange;
                      break;
                    case "inprogress":
                      statusColor = Colors.blue;
                      break;
                    case "done":
                      statusColor = Colors.green;
                      break;
                    default:
                      statusColor = Colors.grey;
                  }

                  return InkWell(
                    onTap: (){
                      Navigator.pushNamed(context, Routes.detection,arguments: task.id);
                    },
                    child: Card(
                      margin: const EdgeInsets.symmetric(vertical: 10),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                      elevation: 6,
                      child: Column(
                        children: [
                          // شريط صغير يعكس حالة المهمة
                          Container(
                            height: 5,
                            decoration: BoxDecoration(
                              color: statusColor,
                              borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(16)),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                // العنوان + التاريخ + الحالة
                                Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    // Text(formattedDate,
                                    //     style: const TextStyle(
                                    //         fontSize: 13, color: Colors.grey)),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        Text("الكشف رقم $index",
                                            style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.teal)),
                                        const SizedBox(height: 4),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: statusColor.withOpacity(0.2),
                                            borderRadius:
                                            BorderRadius.circular(12),
                                          ),
                                          // child: Text(
                                          //   status,
                                          //   style: TextStyle(
                                          //       fontSize: 12,
                                          //       fontWeight: FontWeight.bold,
                                          //       color: statusColor),
                                          // ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                const Divider(height: 20, thickness: 1),

                                // عدد المتطوعين
                                Row(
                                  children: [
                                    const Icon(Icons.group,
                                        color: Colors.teal, size: 18),
                                    const SizedBox(width: 6),
                                    // Text("عدد المتطوعين: $volunteerCount",
                                    //     style: const TextStyle(fontSize: 14)),
                                  ],
                                ),
                                const SizedBox(height: 8),

                                // الوصي والكفيل
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Icon(Icons.person,
                                        color: Colors.teal, size: 18),
                                    const SizedBox(width: 6),
                                    // Expanded(
                                    //   // child: Text(
                                    //   //     "الوصي: $trusteeName\nالكفيل: $sponsorName",
                                    //   //     style:
                                    //   //     const TextStyle(fontSize: 14)),
                                    // ),
                                  ],
                                ),
                                const SizedBox(height: 8),

                                // القطاع
                                Row(
                                  children: [
                                    const Icon(Icons.location_on,
                                        color: Colors.teal, size: 18),
                                    const SizedBox(width: 6),
                                    // Expanded(
                                    //   child: Text("القطاع: $sectorName",
                                    //       style:
                                    //       const TextStyle(fontSize: 14)
                                    //
                                    //   ),
                                    // ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            } else if (state is LoadingState) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is ErrorState) {
              return Center(
                child: Text(
                  state.error,
                  style: const TextStyle(color: Colors.red, fontSize: 16),
                ),
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}
