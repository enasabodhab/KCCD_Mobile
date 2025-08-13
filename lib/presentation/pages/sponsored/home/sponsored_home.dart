import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/strings/sponsored_strings_manager.dart';
import '../../../../data/models/distribution_model.dart';
import '../../../../injection_container.dart';
import '../../../bloc/auth/logout/cubit.dart';
import '../../../bloc/sponsored/new_distributions/cubit.dart';

import '../../../widgets/sponsored/distributions_widget.dart';
import 'sponsord_drawer.dart';

class SponsoredHome extends StatelessWidget {
  const SponsoredHome({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<LogoutCubit>()),
        BlocProvider(create: (context) => sl<NewDistributionsCubit>()),
      ],
      child: Scaffold(
        appBar: AppBar(title: Text(SponsoredStrings.newDistributions)),
        drawer: SponsoredDrawer(),
        body: DistributionsList(),
      ),
    );
  }
}

class DistributionsList extends StatelessWidget {
  const DistributionsList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: sampleData.length,
      itemBuilder: (context, index) {
        final distribution1 = sampleData[index];
        return DistributionCard(
          distribution: distribution1,
        );
      },
    );
  }
}

/////////////////////////////////////////////////////////////////////////////////////////
final List<DistributionModel> sampleData = [
  DistributionModel(
    id: 1,
    distributionId: 1,
    familyName: 'عائلة محمد',
    programName: 'برنامج الشتاء',
    aidType: 'لباس شتوي',
    date: DateTime.now(),
    isDelivered: true,
  ),
  DistributionModel(
    id: 1,
    distributionId: 1,
    familyName: 'عائلة علي',
    programName: 'برنامج الصيف',
    aidType: 'لباس صيفي',
    date: DateTime.now().subtract(Duration(days: 5)),
    isDelivered: false,
  ),
  DistributionModel(
    id: 2,
    familyName: 'عائلة فاطمة',
    programName: 'برنامج المدارس',
    aidType: 'قرطاسية',
    date: DateTime.now().subtract(Duration(days: 2)),
    isDelivered: true,
    distributionId: 1,
  ),
];
