import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/strings/volunteerDrawerString.dart';
import '../../../../injection_container.dart';
import '../../../bloc/auth/logout/cubit.dart';
import '../../../bloc/volunteer/tasks/cubit.dart';
import '../../../bloc/volunteer/tasks/state.dart';
import '../../../widgets/tasks/program_filters.dart';
import '../../../widgets/tasks/status_filter.dart';
import '../../../widgets/tasks/task_card.dart';
import 'volunteer_drawer.dart';

class VolunteerHome extends StatelessWidget {
  const VolunteerHome({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<LogoutCubit>()),
        BlocProvider(create: (context) => sl<TaskCubit>()..loadTasks()),
      ],
      child: Scaffold(
        bottomNavigationBar: BottomNavigationBar(items:[
          BottomNavigationBarItem(icon: Icon(Icons.task),label: "المهام"),
          BottomNavigationBarItem(icon: Icon(Icons.home),label: "الرئيسية"),
          BottomNavigationBarItem(icon: Icon(Icons.assignment),label: "الكشف"),
          BottomNavigationBarItem(icon: Icon(Icons.person),label: "الملف الشخصي"),


        ]),
        appBar: AppBar(title: Text(VolunteerDrawerStrings.tasks)),
        drawer: const VolunteerDrawer(),
        body: const TaskListScreen(),
      ),
    );
  }
}

class TaskListScreen extends StatelessWidget {
  const TaskListScreen({super.key});

  @override
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TaskCubit, TaskState>(
      builder: (context, state) {

        if (state is TaskLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        final tasks = state.filteredTasks;

        return Column(
          children: [
            const SizedBox(height: 16),
            const ProgramFilterWidget(),
            const SizedBox(height: 8),
            const StatusFilterWidget(),
            const SizedBox(height: 8),
            Expanded(
              child: tasks.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.assignment_outlined,
                            size: 60,
                            color: Colors.teal.shade300,
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'لا توجد مهام للعرض',
                            style: TextStyle(fontSize: 18, color: Colors.grey),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(12),
                      itemCount: tasks.length,
                      itemBuilder: (context, index) {
                        return TaskCard(task: tasks[index]);
                      },
                    ),
            ),
          ],
        );
      },
    );
  }
}
