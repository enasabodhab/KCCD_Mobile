import 'package:bloc/bloc.dart';

import 'state.dart';

class NewDistributionsCubit extends Cubit<NewDistributionsState> {
  NewDistributionsCubit() : super(NewDistributionsState().init());
}
