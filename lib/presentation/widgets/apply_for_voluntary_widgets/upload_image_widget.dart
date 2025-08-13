import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class UploadProfileImageWidget extends StatelessWidget {
  final File? imageFile;
  final void Function(String path)? onImageSelected;

  const UploadProfileImageWidget({
    Key? key,
    this.imageFile,
    this.onImageSelected,
  }) : super(key: key);

  Future<void> _pickImage(BuildContext context) async {
    final picker = ImagePicker();
    final pickedImage = await picker.pickImage(source: ImageSource.gallery, imageQuality: 75);
    if (pickedImage != null && onImageSelected != null) {
      onImageSelected!(pickedImage.path);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _pickImage(context),
      child: CircleAvatar(
        radius: 50,
        backgroundColor: Colors.blue.shade50,
        backgroundImage: imageFile != null ? FileImage(imageFile!) : null,
        child: imageFile == null
            ? const Icon(Icons.camera_alt, size: 30, color: Colors.blueAccent)
            : null,
      ),
    );
  }
}
