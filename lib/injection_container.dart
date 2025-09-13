import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:kccd_user/data/datasources/remote/library_remote_data_source.dart';
import 'package:kccd_user/domain/repositories/library_repository.dart';
import 'package:kccd_user/domain/usecases/library/get_books_details_use_case.dart';
import 'package:kccd_user/domain/usecases/library/get_books_use_case.dart';
import 'package:kccd_user/domain/usecases/library/get_my_subscription_status_use_case.dart';
import 'package:kccd_user/domain/usecases/library/get_sections_use_case.dart';
import 'package:kccd_user/domain/usecases/library/search_book_use_case.dart';
import 'package:kccd_user/domain/usecases/library/search_section_use_case.dart';
import 'package:kccd_user/domain/usecases/library/subscrible_library_use_case.dart';
import 'package:kccd_user/presentation/bloc/library/book_details/cubit.dart';
import 'package:kccd_user/presentation/bloc/library/my_subscription/cubit.dart';
import 'package:kccd_user/presentation/bloc/library/section_books/cubit.dart';
import 'package:kccd_user/presentation/bloc/volunteer/all_detection_tasks/cubit.dart';
//import 'package:kccd_user/presentation/bloc/volunteer/detection/cubit.dart';
import 'package:kccd_user/presentation/pages/library/section_books.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app_links.dart';
import 'core/network/dio_client.dart';
import 'core/network/network_info.dart';
import 'data/datasources/remote/apply_for_voluntary_data_source.dart';
import 'data/repositries/library_repository.dart';
import 'data/repositries/voluntary_request_repository_impl.dart';
import 'data/services/preference_service.dart';
import 'data/datasources/remote/auth_remote_data_source.dart';
import 'data/repositries/auth_repositry.dart';
import 'domain/repositories/VolunteerRequestRepository.dart';
import 'domain/repositories/auth_repositry.dart';
import 'domain/usecases/login_use_case.dart';
import 'domain/usecases/logout_use_case.dart';
import 'domain/usecases/normal_user/validate_voluntary_request_info.dart';
import 'domain/usecases/register_use_case.dart';
import 'presentation/bloc/auth/login/cubit.dart';
import 'presentation/bloc/auth/logout/cubit.dart';
import 'presentation/bloc/auth/register/cubit.dart';
import 'presentation/bloc/library/lib_sections/cubit.dart';
import 'presentation/bloc/normal_user/apply_for_voluntury/cubit.dart';
import 'presentation/bloc/volunteer/tasks/cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  DioHelper.init(baseUrl: AppLinks.server, enableLogging: true);
  // External dependencies first
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);
  sl.registerLazySingleton(() => Dio());
  sl.registerLazySingleton(() => InternetConnectionChecker.createInstance());

  // Core services
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));

  // Data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(dio: sl()),
  );
  sl.registerLazySingleton<LibraryRemoteDataSource>(
    () => LibraryRemoteDataSourceImp(),
  );
  sl.registerLazySingleton<VolunteerRemoteDataSource>(
    () => VolunteerRemoteDataSourceImp(dio: sl()),
  );

  // Services
  sl.registerLazySingleton<PreferencesService>(
    () => PreferencesService(sl<SharedPreferences>()),
  );

  // Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()),
  );
  sl.registerLazySingleton<LibraryRepository>(
    () =>
        LibraryRepositoryImp(libraryRemoteDataSource: sl(), networkInfo: sl()),
  );
  sl.registerLazySingleton<VoluntaryRequestRepository>(
    () => VoluntaryRequestRepositoryImp(
      networkInfo: sl(),
      volunteerRemoteDataSource: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => RegisterUseCase(sl()));
  sl.registerLazySingleton(() => LogoutUseCase(sl()));
  sl.registerLazySingleton(() => CheckPersonalInfoUseCase(sl()));
  //lib use cases
  sl.registerLazySingleton(() => GetSectionsUseCase(sl()));
  sl.registerLazySingleton(() => GetBooksUseCase(sl()));
  sl.registerLazySingleton(() => SearchSectionUseCase(sl()));
  sl.registerLazySingleton(() => SearchBooksUseCase(sl()));
  sl.registerLazySingleton(() => SubscribeLibraryUseCase(sl()));
  sl.registerLazySingleton(() => GetBooksDetailsUseCase(sl()));
  sl.registerLazySingleton(() => GetMySubscriptionStatusUseCase(sl()));

  // Bloc (Factory registration - new instance each time)
  sl.registerFactory(() => LoginCubit(loginUseCase: sl(), preferences: sl()));
  sl.registerFactory(
    () => LogoutCubit(logoutUseCase: sl(), preferencesService: sl()),
  );
  sl.registerFactory(
    () => RegisterCubit(registerUseCase: sl(), preferences: sl()),
  );
  sl.registerFactory(
    () => ApplyForVoluntaryCubit(checkPersonalInfoUseCase: sl()),
  );
  sl.registerFactory(() => TaskCubit());
  sl.registerFactory(
    () =>
        LibSectionsCubit(searchSectionUseCase: sl(), getSectionsUseCase: sl()),
  );
  sl.registerFactory(
    () => SectionBooksCubit(getBooksUseCase: sl(), searchBooksUseCase: sl()),
  );
 // sl.registerFactory(() => DetectionCubit(sl()));
  sl.registerFactory(() => AllDetectionTasksCubit(sl()));
  sl.registerFactory(() => BookDetailsCubit(getBooksDetailsUseCase: sl()));
  sl.registerFactory(
    () => MySubscriptionCubit(
      getMySubscriptionStatusUseCase: sl(),
      subscribeLibraryUseCase: sl(),
    ),
  );
}
