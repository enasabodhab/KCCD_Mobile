import 'package:dartz/dartz.dart';

import '../../../core/errors/failures.dart';
import '../../../data/models/voluntary_error.dart';
import '../../repositories/VolunteerRequestRepository.dart';

class CheckPersonalInfoUseCase{

  final VoluntaryRequestRepository repository;
  CheckPersonalInfoUseCase(this.repository);

  Future<Either<Failure, VoluntaryError>> call(Map personalInfo) async {
    return await repository.checkPersonalInfo(personalInfo);
  }



}