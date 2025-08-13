import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
        appBar: AppBar(title: Text(LibraryStrings.sections)),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            children: [
              SearchSectionTextFiled(),

              Expanded(child: SectionsList()),
            ],
          ),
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
      label: "ابحث عن قسم....",
      suffixIcon: IconButton(
        icon: Icon(Icons.search),
        onPressed: () {
          cubit.searchSections();
        },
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
