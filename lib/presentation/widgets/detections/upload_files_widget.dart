import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:file_picker/file_picker.dart';
import 'package:kccd_user/core/constants/colors.dart';

// ---------------- Cubit ----------------
class DocumentCubit extends Cubit<String?> {
  DocumentCubit() : super(null);

  Future<void> pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'jpg', 'png'],
    );
    if (result != null) {
      emit(result.files.single.name);
    }
  }
}

// ---------------- Widget ----------------
class DocumentUploadCard extends StatelessWidget {
  final String title;
  final IconData icon;

  const DocumentUploadCard({
    super.key,
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DocumentCubit(),
      child: BlocBuilder<DocumentCubit, String?>(
        builder: (context, fileName) {
          return Container(
            margin: const EdgeInsets.symmetric(vertical: 10,),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade300,
                  blurRadius: 10,
                  spreadRadius: 2,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.blue.shade50,
                  child: Icon(icon, size: 30, color: AppColors.primaryColor),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          )),
                      const SizedBox(height: 6),
                      Text(
                        fileName ?? "لم يتم رفع ملف بعد",
                        style: TextStyle(
                          fontSize: 14,
                          color: fileName == null
                              ? Colors.grey
                              : Colors.green.shade700,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                ElevatedButton.icon(

                  onPressed: () =>
                      context.read<DocumentCubit>().pickFile(),
                  icon: const Icon(Icons.upload_file),
                  label: const Text("رفع"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.secondaryColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}











//
//
// class DocumentUploadCardCustom extends StatelessWidget {
//   final String title;
//   final IconData icon;
//   final String? fileName;
//   final VoidCallback onPressed;
//
//   const DocumentUploadCardCustom({
//     super.key,
//     required this.title,
//     required this.icon,
//     required this.onPressed,
//     this.fileName,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.symmetric(vertical: 10),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Col
//         ors.white,
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.shade300,
//             blurRadius: 10,
//             spreadRadius: 2,
//             offset: const Offset(0, 5),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           CircleAvatar(
//             radius: 28,
//             backgroundColor: Colors.blue.shade50,
//             child: Icon(icon, size: 30, color: AppColors.primaryColor),
//           ),
//           const SizedBox(width: 16),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(title,
//                     style: const TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     )),
//                 const SizedBox(height: 6),
//                 Text(
//                   fileName ?? "لم يتم رفع ملف بعد",
//                   style: TextStyle(
//                     fontSize: 14,
//                     color: fileName == null ? Colors.grey : Colors.green.shade700,
//                   ),
//                   overflow: TextOverflow.ellipsis,
//                 ),
//               ],
//             ),
//           ),
//           ElevatedButton.icon(
//             onPressed: onPressed,
//             icon: const Icon(Icons.upload_file),
//             label: const Text("رفع"),
//             style: ElevatedButton.styleFrom(
//               backgroundColor: AppColors.secondaryColor,
//               foregroundColor: Colors.white,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(15),
//               ),
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }
