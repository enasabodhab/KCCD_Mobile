import 'package:dartz/dartz.dart';

import '../../core/errors/failures.dart';
import '../../data/models/voluntary_error.dart';

abstract class VoluntaryRequestRepository {
  Future<Either<Failure, VoluntaryError>> checkPersonalInfo(Map personalInfo);
  Future<Either<Failure, VoluntaryError>> checkHealthAndStudyInfo(Map healthAndStudyInfo);


}