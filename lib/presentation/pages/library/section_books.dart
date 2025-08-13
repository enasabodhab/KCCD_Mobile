import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_user/app_links.dart';
import 'package:kccd_user/presentation/bloc/library/section_books/cubit.dart';
import 'package:kccd_user/presentation/bloc/library/section_books/state.dart';
import 'package:kccd_user/presentation/widgets/library/book%20card.dart';

import '../../../data/models/book_model.dart';
import '../../../injection_container.dart';
import '../../routes/routes_manager.dart';
import '../../widgets/auth_widgets/custom_text_filed_widget.dart';

class SectionBooks extends StatelessWidget {
  final int sectionId;

  const SectionBooks({super.key, required this.sectionId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final cubit = sl<SectionBooksCubit>();

        cubit.getBooks(sectionId);
        return cubit;
      },

      child: Scaffold(
        appBar: AppBar(title: Text("علوم انسانية")),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            children: [
              SearchBookTextField(sectionId: sectionId),

              Expanded(
                child: BlocBuilder<SectionBooksCubit, SectionBooksState>(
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
                        itemCount: state.books.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          childAspectRatio: 0.55,
                          crossAxisCount: 2,
                        ),

                        itemBuilder: (context, i) {
                          Books book = state.books[i];
                          String coverPhotoUrl = (book.coverPhoto ?? '')
                              .replaceFirst("127.0.0.1", AppLinks.ip);

                          return BookCard(
                                onTap: () {
                                  Navigator.pushNamed(
                                    context,
                                    Routes.bookDetails,
                                  );
                                },

                                auther: book.author!,
                                title: book.title!,
                                isAvailable: true,
                                imageUrl: coverPhotoUrl,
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
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SearchBookTextField extends StatelessWidget {
  final int sectionId;

  const SearchBookTextField({super.key, required this.sectionId});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SectionBooksCubit>();
    return CustomTextField(
      controller: cubit.bookNameController,
      label: "ابحث عن كتاب....",
      suffixIcon: IconButton(
        icon: Icon(Icons.search),
        onPressed: () {
          cubit.searchBook(sectionId);
        },
      ),
    );
  }
}
