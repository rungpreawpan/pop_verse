import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'firebase_options_staging.dart';
import 'firebase_options_prod.dart';
import 'constant/app_theme.dart';
import 'constant/app_routes.dart';
import 'constant/env_config.dart';
import 'localization/localize.dart';
import 'views/auth/login_page.dart';
import 'views/auth/register_page.dart';
import 'views/auth/account_page.dart';
import 'views/auth/controller/auth_controller.dart';
import 'views/subscription/purchase_package_page.dart';
import 'views/subscription/purchase_history_page.dart';
import 'views/subscription/controller/package_controller.dart';
import 'views/subscription/controller/history_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Lock to portrait
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
    statusBarBrightness: Brightness.light,
  ));

  EnvConfig.printEnv();

  await _initFirebase();

  final String initialRoute = await _resolveInitialRoute();

  runApp(PopVerseApp(initialRoute: initialRoute));
}

Future<String> _resolveInitialRoute() async {
  try {
    final user = FirebaseAuth.instance.currentUser;
    debugPrint('[Route] Firebase user: $user');
    if (user != null) return AppRoutes.purchasePackage;
  } catch (e) {
    debugPrint('[Route] Firebase error: $e');
  }
  debugPrint('[Route] → login');
  return AppRoutes.login;
}

Future<void> _initFirebase() async {
  try {
    await Firebase.initializeApp(
      options: EnvConfig.isProduction
          ? ProdFirebaseOptions.currentPlatform
          : StagingFirebaseOptions.currentPlatform,
    );
  } catch (_) {
    debugPrint('[PopVerse] Firebase not configured. Running with mock data.');
  }
}

class PopVerseApp extends StatelessWidget {
  const PopVerseApp({super.key, required this.initialRoute});

  final String initialRoute;

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'PopVerse',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      translations: AppTranslations(),
      locale: const Locale('en', 'US'),
      fallbackLocale: const Locale('en', 'US'),
      defaultTransition: Transition.cupertino,
      transitionDuration: const Duration(milliseconds: 300),
      initialBinding: AppBinding(),
      initialRoute: initialRoute,
      getPages: [
        GetPage(
          name: AppRoutes.login,
          page: () => const LoginPage(),
          transition: Transition.fadeIn,
        ),
        GetPage(
          name: AppRoutes.register,
          page: () => const RegisterPage(),
          transition: Transition.rightToLeft,
          transitionDuration: const Duration(milliseconds: 280),
        ),
        GetPage(
          name: AppRoutes.account,
          page: () => const AccountPage(),
          transition: Transition.rightToLeft,
          transitionDuration: const Duration(milliseconds: 280),
        ),
        GetPage(
          name: AppRoutes.purchasePackage,
          page: () => const PurchasePackagePage(),
          transition: Transition.fadeIn,
        ),
        GetPage(
          name: AppRoutes.purchaseHistory,
          page: () => const PurchaseHistoryPage(),
          transition: Transition.rightToLeft,
          transitionDuration: const Duration(milliseconds: 280),
        ),
      ],
    );
  }
}

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<AuthController>(AuthController(), permanent: true);
    Get.lazyPut<PackageController>(() => PackageController(), fenix: true);
    Get.lazyPut<HistoryController>(() => HistoryController(), fenix: true);
  }
}
