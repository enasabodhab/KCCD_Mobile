import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/colors.dart';
import '../../../data/datasources/local/lists_data.dart';
import '../../bloc/normal_user/apply_for_voluntury/cubit.dart';

class ProgramsWidget extends StatefulWidget {
  const ProgramsWidget({super.key});

  @override
  State<ProgramsWidget> createState() => _ProgramsWidgetState();
}

class _ProgramsWidgetState extends State<ProgramsWidget> {
  // خريطة تحوي الـ IDs والقيم النصية للبرامج


  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ApplyForVoluntaryCubit>();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Wrap(
        spacing: 10,
        runSpacing: 10,
        children: programsMap.entries.map((entry) {
          final programId = entry.key;
          final programName = entry.value;
          final isSelected = cubit.selectedProgramIds.contains(programId);

          return ChoiceChip(
            label: Text(programName),
            selected: isSelected,
            selectedColor: AppColors.primaryColorLight,
            backgroundColor: Colors.grey.shade200,
            labelStyle: TextStyle(
              color: isSelected ? Colors.white : Colors.black87,
            ),
            onSelected: (_) {
              setState(() {
                if (!isSelected && cubit.selectedProgramIds.length >= 2) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('يمكنك اختيار برنامجين فقط')),
                  );
                  return;
                }
                cubit.toggleProgram(programId); // نرسل الـ ID بدلاً من النص
              });
            },
          );
        }).toList(),
      ),
    );
  }
}