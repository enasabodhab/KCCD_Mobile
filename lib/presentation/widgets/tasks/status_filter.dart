import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/volunteer/tasks/cubit.dart';
import '../../bloc/volunteer/tasks/state.dart';

class StatusFilterWidget extends StatelessWidget {
  const StatusFilterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TaskCubit, TaskState>(
      builder: (context, state) {
        return _StatusFilterRow(
          selectedStatus: state.selectedStatus,
          onStatusChanged: (status) =>
              context.read<TaskCubit>().updateStatusFilter(status),
        );
      },
    );
  }
}

class _StatusFilterRow extends StatelessWidget {
  final TaskFilterStatus? selectedStatus;
  final ValueChanged<TaskFilterStatus?> onStatusChanged;

  const _StatusFilterRow({
    required this.selectedStatus,
    required this.onStatusChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _StatusChip(
          label: 'قيد الانتظار',
          status: TaskFilterStatus.pending,
          isSelected: selectedStatus == TaskFilterStatus.pending,
          color: Colors.orange,
          onSelected: onStatusChanged,
        ),
        const SizedBox(width: 12),
        _StatusChip(
          label: 'جاري التنفيذ',
          status: TaskFilterStatus.inProgress,
          isSelected: selectedStatus == TaskFilterStatus.inProgress,
          color: Colors.blue,
          onSelected: onStatusChanged,
        ),
        const SizedBox(width: 12),
        _StatusChip(
          label: 'تم الإنجاز',
          status: TaskFilterStatus.done,
          isSelected: selectedStatus == TaskFilterStatus.done,
          color: Colors.green,
          onSelected: onStatusChanged,
        ),
      ],
    );
  }
}

class _StatusChip extends StatelessWidget {
  final String label;
  final TaskFilterStatus status;
  final bool isSelected;
  final Color color;
  final ValueChanged<TaskFilterStatus?> onSelected;

  const _StatusChip({
    required this.label,
    required this.status,
    required this.isSelected,
    required this.color,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) => onSelected(selected ? status : null),
      selectedColor: color.withValues(alpha: 0.7),
      checkmarkColor: Colors.white,
      backgroundColor: color.withValues(alpha: 0.3),
      elevation: isSelected ? 6 : 0,
      shadowColor: color.withValues(alpha: 0.5),
    );
  }
}