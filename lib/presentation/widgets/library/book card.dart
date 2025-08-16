import 'package:flutter/material.dart';
import 'package:kccd_user/core/constants/colors.dart';
import 'package:kccd_user/core/theme/style_manager.dart';

class BookCard extends StatelessWidget {
  final String title;
  final String? imageUrl;
  final bool isAvailable;
  final String author;
  final String status;
  final VoidCallback? onTap;

  const BookCard({
    super.key,
    required this.title,
    this.imageUrl,
    required this.isAvailable,
    required this.author,
    required this.status,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        _buildCardContent(),
        _buildStatusIndicator(),
      ],
    );
  }

  Widget _buildCardContent() {
    return SizedBox(
      height: 400,
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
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
                _buildBookCover(),
                const SizedBox(height: 12),
                _buildBookTitle(),
                const SizedBox(height: 2),
                _buildAuthorName(),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBookCover() {
    if (imageUrl != null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.network(
          imageUrl!,
          height: 200,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
      );
    }

    return Container(
      height: 120,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Icon(
        Icons.book,
        size: 60,
        color: Colors.grey,
      ),
    );
  }

  Widget _buildBookTitle() {
    return Text(
      title,
      maxLines: 2,
      textAlign: TextAlign.center,
      style: getBoldStyle(
        color: AppColors.darkGrey,
        fontSize: 16,
      ),
    );
  }

  Widget _buildAuthorName() {
    return Text(
      author,
      textAlign: TextAlign.center,
      style: getLightStyle(
        color: AppColors.darkGrey,
        fontSize: 16,
      ),
    );
  }

  Widget _buildStatusIndicator() {
    return Positioned(
      top: 10,
      left: 8,
      child: StatusWidget(
        isAvailable: isAvailable,
        status: status,
      ),
    );
  }
}

class StatusWidget extends StatelessWidget {
  final bool isAvailable;
  final String status;

  const StatusWidget({
    super.key,
    required this.isAvailable,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        gradient: LinearGradient(
          colors: isAvailable
              ? [Colors.greenAccent, Colors.green]
              : [Colors.redAccent, Colors.red],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 4,
            offset: Offset(2, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isAvailable ? Icons.check_circle : Icons.cancel,
            size: 16,
            color: Colors.white,
          ),
          const SizedBox(width: 6),
          Text(
            status,
            style: getBoldStyle(
              color: Colors.white,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
