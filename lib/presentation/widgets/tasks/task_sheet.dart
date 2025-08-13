import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/datasources/local/lists_data.dart';
import '../../../data/models/task_model.dart';
import '../../bloc/volunteer/tasks/cubit.dart';
import 'success_message.dart';

class TaskDetailsSheet extends StatelessWidget {
  final TaskModel task;
  final BuildContext customContext;

  static const double sheetBorderRadius = 24;
  static const double handleWidth = 60;
  static const double handleHeight = 6;
  static const double handleRadius = 3;
  static const double buttonRadius = 18;
  static const double descriptionRadius = 12;
  static const EdgeInsets padding = EdgeInsets.symmetric(horizontal: 24, vertical: 32);
  static const EdgeInsets buttonPadding = EdgeInsets.symmetric(horizontal: 18, vertical: 10);

  const TaskDetailsSheet({
    super.key,
    required this.task,
    required this.customContext,
  });

  @override
  Widget build(BuildContext context) {
    final status = _mapStatus(task.status ?? 'pending');
    final dueDate = DateTime.tryParse(task.dueDate ?? '') ?? DateTime.now();

    return Container(
      padding: padding,
      height: MediaQuery.of(context).size.height * 0.6,
      decoration: _buildSheetDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildDragHandle(),
          const SizedBox(height: 16),
          _buildTitle(),
          const SizedBox(height: 12),
          _buildDetailRow(
            icon: Icons.calendar_today_outlined,
            text: 'تاريخ الاستحقاق: ${DateFormat('dd/MM/yyyy').format(dueDate)}',
          ),
          const SizedBox(height: 10),
          _buildDetailRow(
            icon: Icons.business_outlined,
            text: 'البرنامج: ${programsMap[task.programId] ?? 'غير معروف'}',
            isBold: true,
          ),
          const SizedBox(height: 20),
          _buildDescription(),
          const Spacer(),
          _buildStatusChangeSection(context, status),
        ],
      ),
    );
  }

  BoxDecoration _buildSheetDecoration() {
    return BoxDecoration(
      gradient: LinearGradient(
        colors: [Colors.teal.shade50, Colors.white],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ),
      borderRadius: const BorderRadius.vertical(top: Radius.circular(sheetBorderRadius)),
    );
  }

  Widget _buildDragHandle() {
    return Center(
      child: Container(
        width: handleWidth,
        height: handleHeight,
        decoration: BoxDecoration(
          color: Colors.teal.shade300,
          borderRadius: BorderRadius.circular(handleRadius),
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return Text(
      task.title ?? '',
      style: TextStyle(
        fontSize: 26,
        fontWeight: FontWeight.bold,
        color: Colors.teal.shade800,
      ),
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String text,
    bool isBold = false,
  }) {
    return Row(
      children: [
        Icon(icon, color: Colors.teal.shade600),
        const SizedBox(width: 8),
        Text(
          text,
          style: TextStyle(
            color: Colors.grey.shade700,
            fontWeight: isBold ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  Widget _buildDescription() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.teal.shade50,
        borderRadius: BorderRadius.circular(descriptionRadius),
      ),
      child: Text(
        task.description ?? '',
        style: const TextStyle(fontSize: 16),
      ),
    );
  }

  Widget _buildStatusChangeSection(BuildContext context, TaskStatus currentStatus) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('تغيير الحالة:', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          children: TaskStatus.values.map((status) {
            return _buildStatusButton(context, status, currentStatus);
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildStatusButton(
      BuildContext context,
      TaskStatus status,
      TaskStatus currentStatus,
      ) {
    final isSelected = status == currentStatus;
    final color = _getStatusColor(status);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ElevatedButton.icon(
        icon: Icon(
          _getStatusIcon(status),
          color: isSelected ? Colors.white : color,
        ),
        label: Text(_getStatusText(status)),
        style: ElevatedButton.styleFrom(
          backgroundColor: isSelected ? color : Colors.grey.shade200,
          foregroundColor: isSelected ? Colors.white : Colors.grey.shade800,
          padding: buttonPadding,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(buttonRadius),
          ),
          elevation: isSelected ? 5 : 0,
        ),
        onPressed: () => _updateTaskStatus(context, status),
      ),
    );
  }

  Future<void> _updateTaskStatus(BuildContext context, TaskStatus status) async {
    final success = await customContext.read<TaskCubit>().updateTaskStatus(
      task.id!,
      status.name,
    );

    Navigator.pop(context);

    if (success) {
      showCreativeSuccessToast(context, "تم تحديث الحالة بنجاح");
    }
  }

  TaskStatus _mapStatus(String status) {
    return switch (status.toLowerCase()) {
      'in_progress' => TaskStatus.in_progress,
      'done' => TaskStatus.done,
      _ => TaskStatus.pending,
    };
  }

  MaterialColor _getStatusColor(TaskStatus status) {
    return switch (status) {
      TaskStatus.pending => Colors.orange,
      TaskStatus.in_progress => Colors.blue,
      TaskStatus.done => Colors.green,
    };
  }

  IconData _getStatusIcon(TaskStatus status) {
    return switch (status) {
      TaskStatus.pending => Icons.hourglass_empty,
      TaskStatus.in_progress => Icons.work_outline,
      TaskStatus.done => Icons.check_circle_outline,
    };
  }

  String _getStatusText(TaskStatus status) {
    return switch (status) {
      TaskStatus.pending => 'قيد الانتظار',
      TaskStatus.in_progress => 'جاري التنفيذ',
      TaskStatus.done => 'تم الإنجاز',
    };
  }
}

enum TaskStatus { pending, in_progress, done }