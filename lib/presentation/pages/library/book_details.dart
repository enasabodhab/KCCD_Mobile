import 'package:flutter/material.dart';
import 'package:kccd_user/core/constants/colors.dart';
import 'package:kccd_user/core/theme/style_manager.dart';

class BookDetails extends StatelessWidget {
  const BookDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(title: const Text("تفاصيل الكتاب")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Hero(
              tag:
                  "https://tse2.mm.bing.net/th/id/OIP.2PnyrOO59LFDnPU_tm7adAAAAA?r=0&w=318&h=411&rs=1&pid=ImgDetMain&o=7&rm=3",

              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  "https://tse2.mm.bing.net/th/id/OIP.2PnyrOO59LFDnPU_tm7adAAAAA?r=0&w=318&h=411&rs=1&pid=ImgDetMain&o=7&rm=3",

                  height: 350,
                  width: 250,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              "لانك الله",
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            const SizedBox(height: 8),
            _buildTextLine("اسم الكتاب", "لانك الله"),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.check_circle,
                  color: Colors.green,

                  // isAvailable ? Icons.check_circle : Icons.cancel,
                  // color: isAvailable ? Colors.green : Colors.red,
                ),
                const SizedBox(width: 8),
                Text(
                  "غير متاح حالياً",
                  //  isAvailable ? "متاح للاستعارة" : "غير متاح حالياً",
                  style: TextStyle(
                    //  color: isAvailable ?
                    color: Colors.green,
                    //: Colors.red,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              "كتاب ديني",
              textAlign: TextAlign.justify,
              style: const TextStyle(fontSize: 16, height: 1.6),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 4,
              ),
              // onPressed: isAvailable
              //     ? () {
              //   // تنفيذ منطق الاستعارة هنا
              //   ScaffoldMessenger.of(context).showSnackBar(
              //     const SnackBar(content: Text("تم إرسال طلب الاستعارة 🎉")),
              //   );
              // }
              //   : null,
              icon: const Icon(Icons.library_books),
              label: const Text(
                "استعارة الكتاب",
                style: TextStyle(fontSize: 18),
              ),
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}

Widget _buildTextLine(String title, String disc) {
  return Row(
    children: [
      Text("${title}: ", style: getBoldStyle(color: AppColors.secondaryColor,fontSize: 20)),
      Text(disc, style: getMediumStyle(color: AppColors.darkGrey,fontSize: 20)),
    ],
  );
}
