import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

import '../../../core/constants/colors.dart';

class UploadCVWidget extends StatelessWidget {
  final String? selectedFileName;
  final void Function(String filePath)? onFileSelected;

  const UploadCVWidget({
    Key? key,
    this.selectedFileName,
    this.onFileSelected,
  }) : super(key: key);

  Future<void> _pickCVFile(BuildContext context) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx'],
    );

    if (result != null && result.files.isNotEmpty && onFileSelected != null) {
      final filePath = result.files.first.path;
      if (filePath != null) {
        onFileSelected!(filePath);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _pickCVFile(context),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: AppColors.darkGrey, width: 1.5),
          color: Colors.blue.withOpacity(0.05),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(Icons.upload_file, color: AppColors.darkGrey),
            Expanded(
              child: Text(
                selectedFileName ?? " السيرة الذاتية (CV)",
                textAlign: TextAlign.center,

              ),
            ),
             Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.darkGrey),
          ],
        ),
      ),
    );
  }
}
