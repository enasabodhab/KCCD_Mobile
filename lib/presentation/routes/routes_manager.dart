import 'package:flutter/material.dart';
import 'package:kccd_user/presentation/pages/library/my_subscription.dart';
import 'package:kccd_user/presentation/pages/library/section_books.dart';
import 'package:kccd_user/presentation/pages/sponsored/home/sponsored_home.dart';
//import 'package:kccd_user/presentation/pages/volunteer/detection_tasks/detection_main.dart';
import '../pages/auth/login_page.dart';
import '../pages/auth/sign_up_page.dart';
import '../pages/library/book_details.dart';
import '../pages/library/lib_sections.dart';
import '../pages/normal_user/apply_for_voluntary/applyForVoluntary2_health_and_edu.dart';
import '../pages/normal_user/apply_for_voluntary/applyForVoluntary1_personal_info.dart';
import '../pages/normal_user/apply_for_voluntary/apply_for_voluntury_main.dart';
import '../pages/normal_user/home/home_page.dart';
import '../pages/volunteer/detections/all_tasks.dart';
import '../pages/volunteer/detections/detection_task_details.dart';
import '../pages/volunteer/home/volunteer_home.dart';

class Routes {
  static const String loginRoute = "/";
  static const String signUpRoute = "/signUp";
  static const String userHomeRoute = "/userHome";
  static const String volunteerHomeRoute = "/volunteerHome";
  static const String trusteeHomeRoute = "/tHome";
  static const String applyForGuarantee = "/applyForGuarantee";
  static const String applyForGuarantee2 = "/applyForGuarantee2";
  static const String applyForGuarantee3 = "/applyForGuarantee3";
  static const String applyForGuarantee4 = "/applyForGuarantee4";
  static const String applyForVoluntaryMain = "/applyForVoluntaryMain";
  static const String applyForVoluntary1 = "/applyForVoluntary1";
  static const String applyForVoluntary2 = "/applyForVoluntary2";
  static const String sponsoredHome = "/sponsoredHome";
  static const String detection = "/detectionMain";
  static const String allDetectionTasks = "/allDetectionTasks";
  static const String successScreen = "/successScreen";
  static const String detectionTaskDetails = "/detectionTaskDetails";

  //......................Library.......................................
  static const String libSections = "/libSections";
  static const String sectionBooks = "/sectionBooks";
  static const String bookDetails = "/bookDetails";
  static const String mySubscription = "/mySubscription";
}

class RoutesGenerator {
  static Route<dynamic> getRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.loginRoute:
        return MaterialPageRoute(builder: (_) => const LoginPage());
      case Routes.signUpRoute:
        return MaterialPageRoute(builder: (_) => const SignUpPage());
      case Routes.userHomeRoute:
        return MaterialPageRoute(builder: (_) => const UserHomePage());
      case Routes.volunteerHomeRoute:
        return MaterialPageRoute(builder: (_) => const VolunteerHome());
      case Routes.trusteeHomeRoute:
        return MaterialPageRoute(builder: (_) => const UserHomePage());
      case Routes.applyForVoluntaryMain:
        return MaterialPageRoute(builder: (_) => const ApplyForVolunturyMain());
      case Routes.applyForVoluntary1:
        return MaterialPageRoute(builder: (_) => ApplyForVoluntary1());
      case Routes.applyForVoluntary2:
        return MaterialPageRoute(builder: (_) => const ApplyForVoluntary2());
      case Routes.sponsoredHome:
        return MaterialPageRoute(builder: (_) => const SponsoredHome());
      case Routes.detection:
        // final familyId = settings.arguments as int;
        // return MaterialPageRoute(builder: (_) => DetectionMain(id: familyId,));
      case Routes.successScreen:
        return MaterialPageRoute(builder: (_) => const SuccessScreen());
      case Routes.allDetectionTasks:
        return MaterialPageRoute(builder: (_) => const AllDetectionTasks());
      case Routes.detectionTaskDetails:
        return MaterialPageRoute(builder: (_) => const DetectionTaskDetails());
      //................Library................................
      case Routes.libSections:
        return MaterialPageRoute(builder: (_) => const LibSections());

      case Routes.sectionBooks:
        final sectionId = settings.arguments as int;
        return MaterialPageRoute(
          builder: (_) => SectionBooks(sectionId: sectionId),
        );
      case Routes.bookDetails:
        final bookId = settings.arguments as int;
        return MaterialPageRoute(builder: (_) => BookDetails(bookId: bookId));
      case Routes.mySubscription:
        return MaterialPageRoute(builder: (_) => MySubscription());

      default:
        return unDefinedRoute();
    }
  }

  static Route<dynamic> unDefinedRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(
          title: const Text("No Route Found"),
          // todo move this string to strings manager
        ),
        body: const Center(child: Text("No Route")),
      ),
    );
  }
}
