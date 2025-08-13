import '../../../../core/utils/functions.dart';
import '../../../../data/datasources/local/lists_data.dart';
import '../../../../data/models/task_model.dart';

/// أنواع الفلاتر الممكنة حسب حالة المهمة
enum TaskFilterStatus { all, pending, inProgress, done }

/// ✅ الحالة العامة (abstract)
abstract class TaskState {
  final List<TaskModel> allTasks;
  final TaskFilterStatus selectedStatus;
  final String? selectedProgram;
  final List<String> programs;

  const TaskState({
    required this.allTasks,
    required this.selectedStatus,
    required this.selectedProgram,
    required this.programs,
  });

  /// ✅ ترجع قائمة المهام المفلترة حسب الفلاتر الحالية
  List<TaskModel> get filteredTasks {
    return allTasks.where((task) {
      final statusMatch = switch (selectedStatus) {
        TaskFilterStatus.all => true,
        TaskFilterStatus.pending => task.status == 'pending',
        TaskFilterStatus.inProgress => task.status == 'in_progress',
        TaskFilterStatus.done => task.status == 'done',
      };

      final programMatch = (selectedProgram == null || selectedProgram == 'الكل') ||
          getProgramNameById(task.programId) == selectedProgram;

      return statusMatch && programMatch;
    }).toList();
  }

  /// ✅ ترجع اسم البرنامج بناءً على معرفه
  String? getProgramNameById(int? id) {
    return programsMap[id];
  }
}

class TaskLoading extends TaskState {
  TaskLoading()
      : super(
    allTasks: [],
    selectedStatus: TaskFilterStatus.all,
    selectedProgram: 'الكل',
    programs: extractProgramNames(programsMap),
  );
}
class TasksLoaded extends TaskState {
  const TasksLoaded({
    required super.allTasks,
    required super.selectedStatus,
    required super.selectedProgram,
    required super.programs,
  });

  /// ✅ copyWith لتسهيل التعديل في Cubit
  TasksLoaded copyWith({
    List<TaskModel>? allTasks,
    TaskFilterStatus? selectedStatus,
    String? selectedProgram,
    List<String>? programs,
  }) {
    return TasksLoaded(
      allTasks: allTasks ?? this.allTasks,
      selectedStatus: selectedStatus ?? this.selectedStatus,
      selectedProgram: selectedProgram ?? this.selectedProgram,
      programs: programs ?? this.programs,
    );
  }
}

