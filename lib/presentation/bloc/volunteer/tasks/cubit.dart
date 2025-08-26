import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../app_links.dart';
import '../../../../core/utils/functions.dart';
import '../../../../data/datasources/local/lists_data.dart';
import '../../../../data/models/task_model.dart';
import '../../../../data/services/preference_service.dart';
import '../../../../injection_container.dart';
import 'state.dart';

class TaskCubit extends Cubit<TaskState> {
  TaskCubit() : super(TaskLoading());

  final Dio dio = Dio();
  final prefs = sl<PreferencesService>();

  /// ✅ تحميل المهام من API
  Future<void> loadTasks() async {
    try {
      final response = await dio.get(

        AppLinks.getMyTasks,
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
            'Authorization': 'Bearer ${prefs.token}',
          },
        ),
      );
      print("...........................................");
      print(response);
      print("...............................................");

      if (response.statusCode == 200) {
        final data = response.data['tasks'] as List<dynamic>;
        final tasks = data.map((e) => TaskModel.fromJson(e)).toList();
        print("...........................................");
        print(tasks);
        print("...............................................");

        emit(
          TasksLoaded(
            allTasks: tasks,
            selectedStatus: TaskFilterStatus.all,
            selectedProgram: 'الكل',
            programs: extractProgramNames(programsMap),
          ),
        );
      } else {
        print('Failed to load tasks. Code: ${response.statusCode}');
      }
    } catch (e) {
      print('Error loading tasks: $e');
    }
  }

  /// ✅ تغيير فلتر الحالة
  void updateStatusFilter(TaskFilterStatus? status) {
    if (state is TasksLoaded) {
      emit((state as TasksLoaded).copyWith(
        selectedStatus: status ?? TaskFilterStatus.all,
      ));
    }
  }

  /// ✅ تغيير فلتر البرنامج
  void updateProgramFilter(String? program) {
    if (state is TasksLoaded) {
      emit((state as TasksLoaded).copyWith(
        selectedProgram: program,
      ));
    }
  }

  /// ✅ تحديث حالة مهمة معيّنة
  Future<bool> updateTaskStatus(int taskId, String newStatus) async {
    print(taskId);
    print(newStatus);
    print(prefs.token);
    try {
      final response = await dio.patch(

          "${AppLinks.updateTaskStatus}/$taskId",
          options: Options(
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
              'Authorization': 'Bearer ${prefs.token}',
            },
          ),
          data: {
            "Status": newStatus
          }
      );
      print(response);
      print("...........................................");
      print(response.data);
      print("...............................................");

      if (response.statusCode == 200) {
        loadTasks();
        return true;
      } else {
        print('Failed to load tasks. Code: ${response.statusCode}');
        return false;
      }
    } catch (e) {
      print('Error loading tasks: $e');
      return false;
    }
  }
}
