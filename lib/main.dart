import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:free2play/app/app%20pages/app_pages.dart';
import 'package:free2play/app/textstyles/textstyle.dart';
import 'package:free2play/core/config/global_instances.dart';
import 'package:free2play/core/languages.dart';
import 'package:free2play/data/services/api_service.dart';
import 'package:free2play/error_widget.dart' show ErrorWidgetPage;
import 'package:free2play/ui/views/splash_screen/controller/splash_controller.dart';
import 'package:local_session_timeout/local_session_timeout.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/imports/imports.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(SplashController());
  await Get.putAsync(() => ApiService().init());

  ErrorWidget.builder = (FlutterErrorDetails details) {
    return ErrorWidgetPage(details);
  };

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  ResponsiveSizingConfig.instance.setCustomBreakpoints(
    const ScreenBreakpoints(desktop: 900, tablet: 550, watch: 200),
  );
  dio.interceptors.add(PrettyDioLogger());
  dio.interceptors.add(PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseBody: false,
      responseHeader: false,
      error: true,
      compact: true,
      maxWidth: 90));

  runApp(
    const MyApp(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final sessionConfig = SessionConfig(
        invalidateSessionForAppLostFocus: const Duration(minutes: 15),
        invalidateSessionForUserInactivity: const Duration(minutes: 15));

    sessionConfig.stream.listen((SessionTimeoutState timeoutEvent) async {
      if (timeoutEvent == SessionTimeoutState.userInactivityTimeout) {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        prefs.remove('token');
        Get.offAllNamed(AppRoutes.authentication);
      } else if (timeoutEvent == SessionTimeoutState.appFocusTimeout) {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        prefs.remove('token');
        Get.offAllNamed(AppRoutes.authentication);
      }
    });

    return ScreenUtilInit(
      minTextAdapt: true,
      splitScreenMode: true,
      useInheritedMediaQuery: false,
      builder: (context, child) => GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () => FocusScope.of(context).unfocus(),
        child: SessionTimeoutManager(
          sessionConfig: sessionConfig,
          child: GetMaterialApp(
            translations: CustomTranslations(),
            defaultTransition: Transition.fadeIn,
            locale: Get.deviceLocale,
            supportedLocales: const [
              Locale('en', ''),
              Locale('es', ''),
            ],
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            initialRoute: AppPages.initial,
            getPages: AppPages.routes,
            title: 'AlivSport',
            debugShowCheckedModeBanner: false,
            themeMode: ThemeMode.light,
            theme: ThemeData(
              primaryColor: AppColors.primary,
              primarySwatch: AppColors.primarySwatch,
              fontFamily: 'ITS Avant Garde',
              appBarTheme: AppBarTheme(
                surfaceTintColor: AppColors.white,
                backgroundColor: AppColors.white,
                foregroundColor: AppColors.white,
                elevation: 0,
                centerTitle: true,
                titleTextStyle: globalTextStyle(
                  fontSize: 14.sp,
                ),
              ),
              scaffoldBackgroundColor: AppColors.white,
              textTheme: Theme.of(context).textTheme.apply(
                    bodyColor: Colors.black,
                    displayColor: Colors.black,
                  ),
            ),
          ),
        ),
      ),
    );
  }
}
