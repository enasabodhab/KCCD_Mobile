import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:kccd_user/data/models/section_model.dart';
import 'package:kccd_user/domain/usecases/library/get_sections_use_case.dart';
import 'package:kccd_user/domain/usecases/library/search_section_use_case.dart';

import 'state.dart';

class LibSectionsCubit extends Cubit<LibSectionsState> {
  final SearchSectionUseCase searchSectionUseCase;
  final GetSectionsUseCase getSectionsUseCase;

  LibSectionsCubit({
    required this.searchSectionUseCase,
    required this.getSectionsUseCase,
  }) : super(InitialState()){
    sectionNameController.addListener(_onSearchTextChanged);
  }
  void _onSearchTextChanged() {
    if (sectionNameController.text.isEmpty) {
      emit(SuccessState(sections));
    }
  }

  TextEditingController sectionNameController = TextEditingController();
  List<Data> sections = [];
  List searchSectionsList = [];

  Future<void> getSections() async {
    emit(LoadingState());

    final result = await getSectionsUseCase.call();

    result.fold((failure) => emit(ErrorState(failure.message)), (
      sectionModel,
    ) async {
      sections = sectionModel.data ?? [];

      emit(SuccessState(sections));
    });
  }

  Future<void> searchSections() async {
    emit(LoadingState());

    final result = await searchSectionUseCase.call(sectionNameController.text);

    result.fold((failure) => emit(ErrorState(failure.message)), (
      sectionModel,
    ) async {
      searchSectionsList = sectionModel.data ?? [];
      if(searchSectionsList.isEmpty) {
        emit(SearchEmptyState());
      }
      else {
        emit(SuccessState(searchSectionsList));
      }
    });
  }
  @override
  Future<void> close() {
    sectionNameController.dispose();
    return super.close();
  }
}
