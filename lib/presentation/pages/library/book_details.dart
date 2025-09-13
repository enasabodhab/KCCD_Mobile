import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:kccd_user/core/constants/colors.dart';
import 'package:kccd_user/core/theme/style_manager.dart';
import 'package:kccd_user/presentation/bloc/library/book_details/cubit.dart';
import 'package:kccd_user/presentation/bloc/library/book_details/state.dart';

import '../../../app_links.dart';
import '../../../data/models/one_book_model.dart';
import '../../../injection_container.dart';

class BookDetails extends StatelessWidget {
  final int bookId;

  const BookDetails({super.key, required this.bookId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<BookDetailsCubit>()..getBookDetails(bookId),
      child: Scaffold(

        backgroundColor: Colors.grey[100],
        appBar: AppBar(
          title: const Text("تفاصيل الكتاب"),
        ),

        body: BlocBuilder<BookDetailsCubit, BookDetailsState>(
          builder: (context, state) {
            if (state is LoadingState) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is SuccessState) {
              return _BookDetailsContent(book: state.book);
            }
            return const SizedBox();
          },
        ),
        bottomNavigationBar: Container(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
            child: _buildBorrowButton()))
    );
  }
}

class _BookDetailsContent extends StatelessWidget {
  final Book book;

  const _BookDetailsContent({required this.book});

  @override
  Widget build(BuildContext context) {
    final coverPhotoUrl = _getCoverPhotoUrl(book);

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _buildCoverPhoto(coverPhotoUrl),
          const SizedBox(height: 28),
          _buildTitle(context),
          const SizedBox(height: 10),
          _buildAuthor(),
          const SizedBox(height: 40),
          _buildDescription(),
          const SizedBox(height: 30),
          _buildStatusColumn(),
          const SizedBox(height: 24),
          _buildAdditionalInfoColumn(),
          const SizedBox(height: 30),


        ],
      ),
    );
  }

  String _getCoverPhotoUrl(Book book) {
    if ((book.coverPhoto ?? '').startsWith('http')) {
      return (book.coverPhoto ?? '')
          .replaceFirst("127.0.0.1", AppLinks.ip)
          .replaceFirst("localhost", AppLinks.ip);
    }
    return "${AppLinks.baseUrl}/${book.coverPhoto}";
  }

  Widget _buildCoverPhoto(String url) {
    return Hero(
          tag: book.id ?? UniqueKey(),
          child: Container(
            height: 250,
            width: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(32),
              gradient: LinearGradient(
                colors: [
                  Colors.deepPurple.shade300,
                  Colors.deepPurple.shade600,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.deepPurple.withOpacity(0.5),
                  blurRadius: 25,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(32),
              child: Image.network(
                url,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: Colors.grey[300],
                  child: const Icon(Icons.book, size: 90, color: Colors.white),
                ),
              ),
            ),
          ),
        )
        .animate()
        .fadeIn(duration: 700.ms)
        .scale(begin: const Offset(0.85, 0), duration: 700.ms);
  }

  Widget _buildTitle(BuildContext context) {
    return Text(
      book.title ?? "",
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.displayLarge?.copyWith(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: Colors.deepPurple.shade800,
      ),
    ).animate().slideY(begin: 0.5, duration: 500.ms).fadeIn();
  }

  Widget _buildAuthor() {
    return Text(
      "تأليف: ${book.author ?? ""}",
      textAlign: TextAlign.center,
      style: getMediumStyle(color: Colors.grey.shade800, fontSize: 19),
    ).animate().fadeIn(duration: 500.ms, delay: 150.ms);
  }

  // الحالة
  Widget _buildStatusColumn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _infoCard(
          icon: book.status == "متاح" ? Icons.check_circle : Icons.cancel,
          color: book.status == "متاح" ? Colors.green : Colors.red,
          title: "الحالة",
          value: book.status ?? "-",
        ),
        const SizedBox(height: 16),
        _infoCard(
          icon: Icons.book_outlined,
          color: Colors.deepPurple,
          title: "الحالة الفيزيائية",
          value: book.physicalState ?? "-",
        ),
      ],
    );
  }

  // معلومات إضافية
  Widget _buildAdditionalInfoColumn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _infoCard(
          icon: Icons.menu_book,
          color: Colors.orange,
          title: "عدد الصفحات",
          value: "${book.pageCount ?? "-"}",
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  // الوصف
  Widget _buildDescription() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 14,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Text(
        book.description ?? "لا يوجد وصف متاح.",
        textAlign: TextAlign.justify,
        style: const TextStyle(
          fontSize: 17,
          height: 1.6,
          color: Colors.black87,
        ),
      ),
    ).animate().fadeIn(duration: 500.ms, delay: 400.ms);
  }

  // بطاقة المعلومات
  Widget _infoCard({
    required IconData icon,
    required Color color,
    required String title,
    required String value,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3)),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 36),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: getMediumStyle(
                    color: Colors.grey.shade800,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(value, style: getBoldStyle(color: color, fontSize: 17)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// زر الاستعارة
Widget _buildBorrowButton() {
  return ElevatedButton.icon(
    style: ElevatedButton.styleFrom(
      padding: const EdgeInsets.symmetric(horizontal: 70, vertical: 18),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30),
      ),
      elevation: 12,

      backgroundColor: AppColors.secondaryColor,
    ),
    icon: const Icon(Icons.library_books, size: 26),
    label: const Text("استعارة الكتاب", style: TextStyle(fontSize: 20)),
    onPressed: () {

    },
  )
      .animate()
      .fadeIn(duration: 500.ms, delay: 500.ms)
      .scale(begin: const Offset(0.85, 0), duration: 500.ms);
}
