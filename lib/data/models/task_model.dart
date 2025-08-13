class TasksModel {
  final int count;
  final List<TaskModel> tasks;

  TasksModel({required this.count, required this.tasks});

  factory TasksModel.fromJson(Map<String, dynamic> json) {
    return TasksModel(
      count: json['count'] ?? 0,
      tasks: (json['tasks'] as List<dynamic>?)
          ?.map((v) => TaskModel.fromJson(v))
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'count': count,
      'tasks': tasks.map((v) => v.toJson()).toList(),
    };
  }
}

class TaskModel {
  final int? id;
  final int? taskId;
  final int? programId;
  final String? title;
  final String? description;
  final String? dueDate;
  final String? status;
  final String? assignedAt;
  final String? startedAt;
  final String? completedAt;

  TaskModel({
    this.id,
    this.taskId,
    this.programId,
    this.title,
    this.description,
    this.dueDate,
    this.status,
    this.assignedAt,
    this.startedAt,
    this.completedAt,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'],
      taskId: json['task_id'],
      programId: json['program_id'],
      title: json['title'],
      description: json['description'],
      dueDate: json['due_date'],
      status: json['status'],
      assignedAt: json['assigned_at'],
      startedAt: json['started_at'],
      completedAt: json['completed_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'task_id': taskId,
      'program_id': programId,
      'title': title,
      'description': description,
      'due_date': dueDate,
      'status': status,
      'assigned_at': assignedAt,
      'started_at': startedAt,
      'completed_at': completedAt,
    };
  }
}
