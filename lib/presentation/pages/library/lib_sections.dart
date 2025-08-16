import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_user/core/constants/colors.dart';
import 'package:kccd_user/core/constants/strings/lib_strings_manager.dart';
import 'package:kccd_user/presentation/bloc/library/lib_sections/cubit.dart';
import 'package:kccd_user/presentation/bloc/library/lib_sections/state.dart';
import 'package:kccd_user/presentation/widgets/auth_widgets/custom_text_filed_widget.dart';
import 'package:kccd_user/presentation/widgets/library/section_card.dart';

import '../../../data/models/section_model.dart';
import '../../../injection_container.dart';
import '../../routes/routes_manager.dart';

class LibSections extends StatelessWidget {
  const LibSections({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<LibSectionsCubit>()..getSections(),
      child: Scaffold(
        // backgroundColor: Colors.grey[100],
        appBar: AppBar(title: Text(LibraryStrings.sections)),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Column(
            children: [
              // أزرار الوصول السريع
              const SizedBox(height: 16),

              const QuickAccessButtons(),
              const SizedBox(height: 16),
              const SearchSectionTextFiled(),
              const SizedBox(height: 16),
              const Expanded(child: SectionsList()),
            ],
          ),
        ),
      ),
    );
  }
}

class QuickAccessButtons extends StatelessWidget {
  const QuickAccessButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _quickButton(
          icon: Icons.library_books,
          label: "كتبك المستعارة",
          onTap: () {},
          //=> Navigator.pushNamed(context, Routes.myBorrowedBooks),
        ),
        _quickButton(
          icon: Icons.card_membership,
          label: "اشتراكك",
          onTap: () => Navigator.pushNamed(context, Routes.mySubscription),
        ),
        _quickButton(
          icon: Icons.star,
          label: "المفضلة",
          onTap: () {},
          //=> Navigator.pushNamed(context, Routes.favorites),
        ),
      ],
    );
  }

  Widget _quickButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(icon, size: 30, color: AppColors.primaryColor),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

class SearchSectionTextFiled extends StatelessWidget {
  const SearchSectionTextFiled({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<LibSectionsCubit>();
    return CustomTextField(
      controller: cubit.sectionNameController,
      label: "ابحث عن قسم...",
      suffixIcon: IconButton(
        icon: const Icon(Icons.search),
        onPressed: () => cubit.searchSections(),
      ),
    );
  }
}

class SectionsList extends StatelessWidget {
  const SectionsList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LibSectionsCubit, LibSectionsState>(
      builder: (context, state) {
        if (state is LoadingState) {
          return Center(child: CircularProgressIndicator());
        } else if (state is SearchEmptyState) {
          return Center(
            child: Text(
              "لا توجد نتائج !",
              style: TextTheme.of(context).headlineLarge,
            ),
          );
        } else if (state is SuccessState) {
          return GridView.builder(
            itemCount: state.sections.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
            ),
            itemBuilder: (context, i) {
              Data section = state.sections[i];
              return SectionCard(
                    title: section.sectionName!,
                    icon: Icons.menu_book_rounded,
                    onTap: () {
                      print(section.id);
                      print(">>>>>>>>>>>>>>>>>>>>>>>>>>>>>");
                      Navigator.pushNamed(
                        context,
                        Routes.sectionBooks,
                        arguments: section.id,
                      );
                    },
                    booksCount: section.booksCount.toString(),
                  )
                  .animate(delay: Duration(milliseconds: 100 * i))
                  .fadeIn(duration: 400.ms)
                  .slideY(begin: 0.2, duration: 400.ms)
                  .scale(duration: 400.ms);
            },
          );
        }
        return SizedBox();
      },
    );
  }
}
