import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/task_model.dart';
import '../../../data/datasources/local/lists_data.dart';
import '../../bloc/volunteer/tasks/cubit.dart';
import 'success_message.dart';
import 'task_sheet.dart';

class TaskCard extends StatelessWidget {
  final TaskModel task;
  static const double cardBorderRadius = 16;
  static const double sheetBorderRadius = 24;
  static const double iconSize = 16;
  static const double horizontalMargin = 12;
  static const double verticalPadding = 8;

  const TaskCard({super.key, required this.task});

  MaterialColor _getStatusColor(String status) {
    return switch (status) {
      'to_do' => Colors.orange,
      'in_progress' => Colors.blue,
      'done' => Colors.green,
      _ => Colors.grey,
    };
  }

  void _showTaskDetails(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(sheetBorderRadius)),
      ),
      builder: (_) => TaskDetailsSheet(task: task, customContext: context),
    );
  }

  Future<void> _handleStatusChange(BuildContext context, String newStatus) async {
    final success = await context.read<TaskCubit>().updateTaskStatus(
      task.id!,
      newStatus,
    );

    if (success) {
      showCreativeSuccessToast(context, "تم تحديث الحالة بنجاح");
    }
  }

  @override
  Widget build(BuildContext context) {
    final status = task.status ?? 'pending';
    final statusColor = _getStatusColor(status);

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(cardBorderRadius),
      ),
      elevation: 5,
      shadowColor: statusColor,
      margin: const EdgeInsets.symmetric(
        vertical: verticalPadding,
        horizontal: horizontalMargin,
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        onTap: () => _showTaskDetails(context),
        title: Text(
          task.title ?? '',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: statusColor[700],
          ),
        ),
        subtitle: _buildTaskDetails(context),
        trailing: _buildStatusMenu(context, statusColor),
      ),
    );
  }

  Widget _buildTaskDetails(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 6),
        Text(
          task.description ?? '',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(color: Colors.grey.shade700),
        ),
        const SizedBox(height: verticalPadding),
        Row(
          children: [
            _buildDetailItem(
              icon: Icons.business_outlined,
              text: programsMap[task.programId] ?? 'غير معروف',
            ),
            const SizedBox(width: 8),
            _buildDetailItem(
              icon: Icons.access_time,
              text: task.dueDate ?? '',
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDetailItem({required IconData icon, required String text}) {
    return Flexible(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16),
          const SizedBox(width: 4),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 14),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusMenu(BuildContext context, MaterialColor statusColor) {
    return PopupMenuButton<String>(
      icon: Icon(Icons.more_vert, color: statusColor),
      onSelected: (newStatus) => _handleStatusChange(context, newStatus),
      itemBuilder: (context) => const [
        PopupMenuItem(value: 'pending', child: Row(
          children: [
            Icon(Icons.hourglass_bottom),
            Text('قيد الانتظار'),
          ],
        )),
        PopupMenuItem(value: 'in_progress', child: Text('جاري التنفيذ')),
        PopupMenuItem(value: 'done', child: Text('تم الإنجاز')),
      ],
    );
  }
}