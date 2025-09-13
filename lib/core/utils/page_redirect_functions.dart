import 'package:flutter/cupertino.dart';
import 'package:kccd_user/presentation/pages/sponsored/home/sponsored_home.dart';
import '../../presentation/pages/normal_user/home/home_page.dart';
import '../../presentation/pages/volunteer/home/volunteer_home.dart';
import '../../presentation/routes/routes_manager.dart';

Future<Widget> determineScreenViaRoel(String role) async {

  switch(role){
    case "User":
      return UserHomePage();
    case "Volunteer":
      return VolunteerHome();
    default:
      return const SponsoredHome();}
}
String determineRoutesViaRoel(String role)  {

  switch(role){
    case "User":
      return Routes.userHomeRoute;
    case "Volunteer":
      return Routes.volunteerHomeRoute;
    default:
      return Routes.sponsoredHome;}
}
