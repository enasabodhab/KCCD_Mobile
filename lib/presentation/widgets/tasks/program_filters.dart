import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/volunteer/tasks/cubit.dart';
import '../../bloc/volunteer/tasks/state.dart';

class ProgramFilterWidget extends StatelessWidget {
  const ProgramFilterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TaskCubit, TaskState>(
      builder: (context, state) {
        return _FilterChips(
          programs: state.programs,
          selectedProgram: state.selectedProgram,
          onProgramSelected: (program) => context.read<TaskCubit>().updateProgramFilter(program),
        );
      },
    );
  }
}

class _FilterChips extends StatelessWidget {
  final List<String> programs;
  final String? selectedProgram;
  final ValueChanged<String?> onProgramSelected;

  const _FilterChips({
    required this.programs,
    required this.selectedProgram,
    required this.onProgramSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: programs.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final program = programs[index];
          return _ProgramChip(
            program: program,
            isSelected: _isProgramSelected(program),
            onSelected: () => onProgramSelected(program == 'الكل' ? null : program),
          );
        },
      ),
    );
  }

  bool _isProgramSelected(String program) {
    return selectedProgram == program || (selectedProgram == null && program == 'الكل');
  }
}

class _ProgramChip extends StatelessWidget {
  final String program;
  final bool isSelected;
  final VoidCallback onSelected;

  const _ProgramChip({
    required this.program,
    required this.isSelected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(
        program,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.teal.shade800,
          fontWeight: FontWeight.bold,
        ),
      ),
      selected: isSelected,
      selectedColor: Colors.teal.shade700,
      backgroundColor: Colors.teal.shade100,
      elevation: isSelected ? 6 : 0,
      onSelected: (_) => onSelected(),
    );
  }
}