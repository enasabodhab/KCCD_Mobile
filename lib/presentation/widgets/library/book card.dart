import 'package:flutter/material.dart';
import 'package:kccd_user/core/constants/colors.dart';
import 'package:kccd_user/core/theme/style_manager.dart';

class BookCard extends StatelessWidget {
  final String title;
  final String? imageUrl; // رابط صورة الغلاف اختياري
  final bool isAvailable; // هل الكتاب متاح؟
  final String auther; // هل الكتاب متاح؟
  final void Function()? onTap;
  const BookCard({
    super.key,
    required this.title,
    this.imageUrl,
    required this.isAvailable, required this.auther, this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 500,
      child: Card(

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 4,
        margin: const EdgeInsets.all(8),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                if (imageUrl != null)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      imageUrl!,
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  )
                else
                  Container(
                    height: 120,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.book, size: 60, color: Colors.grey),
                  ),

                const SizedBox(height: 12),

                // اسم الكتاب
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: getBoldStyle(color: AppColors.darkGrey, fontSize: 18),
                ),

                const SizedBox(height: 2),
 Text(
                  auther,
                  textAlign: TextAlign.center,
                  style: getLightStyle(color: AppColors.darkGrey, fontSize: 16),
                ),

                const SizedBox(height: 8),

                // حالة التوفر
                Container(

                  padding: const EdgeInsets.symmetric(
                    vertical: 6,
                    horizontal: 20,
                  ),
                  decoration: BoxDecoration(
                    color: isAvailable ? Colors.green[100] : Colors.red[100],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                   textAlign: TextAlign.left,
                    isAvailable ? 'متاح' : 'غير متاح',
                    style:
                    getBoldStyle(color: isAvailable ? Colors.green[800]! : Colors.red[800]!,fontSize: 15)

                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
