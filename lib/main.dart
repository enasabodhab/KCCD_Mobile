import 'package:bloc/bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

import 'core/theme/theme_manager.dart';
import 'core/utils/bloc_observer.dart';
import 'core/utils/navigation_observer.dart';
import 'core/utils/page_redirect_functions.dart';
import 'data/services/preference_service.dart';
import 'firebase_options.dart';
import 'injection_container.dart';
import 'presentation/pages/auth/login_page.dart';
import 'presentation/routes/routes_manager.dart';

Future<void> main() async {
  await _initializeApp();
  runApp(const KCCD());
}
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  print("رسالة في الخلفية: ${message.messageId}");
}


Future<void> _initializeApp() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = MyBlocObserver();
  await init();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // تسجيل استقبال الرسائل في الخلفية
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  String? token = await FirebaseMessaging.instance.getToken();
  print("...................................................................");
  print("...................................................................");
  print("...................................................................");
  print("...................................................................");
  print("Device Token: $token");
  print("...................................................................");
  print("...................................................................");
  print("...................................................................");
  print("...................................................................");


}

class KCCD extends StatelessWidget {
  const KCCD({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Widget>(
      future: _determineInitialScreen(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return _buildLoadingScreen();
        }

        return _buildMaterialApp(snapshot.data!);
      },
    );
  }

  Widget _buildLoadingScreen() {
    return const MaterialApp(
      home: Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
    );
  }

  MaterialApp _buildMaterialApp(Widget initialScreen) {
    return MaterialApp(
      initialRoute: Routes.loginRoute,
        navigatorObservers: [MyNavigatorObserver()],
      onGenerateRoute: RoutesGenerator.getRoute,
      builder: (context, child) => Directionality(
        textDirection: TextDirection.rtl,
        child: child!,
      ),
      locale: const Locale('ar'),
      debugShowCheckedModeBanner: false,
      theme: getApplicationTheme(),
      home: initialScreen,
    );
  }

  Future<Widget> _determineInitialScreen() async {
    final prefs = sl<PreferencesService>();
    final token = prefs.token;
    final role = prefs.userRole;
    return token == null ? const LoginPage() :determineScreenViaRoel(role!);
  }




} 