import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_starter_kit/providers/apiProvider.dart';
import 'package:flutter_starter_kit/providers/find_job_catgories_provider.dart';
import 'package:flutter_starter_kit/providers/quick_services_categories_provider.dart';
import 'package:flutter_starter_kit/providers/all_skill_provider.dart';

import 'package:flutter_starter_kit/screens/JobPrefrencesScreen/Provider/work_experinece_provider.dart';
import 'package:flutter_starter_kit/screens/MainHomeScreen/home_screen.dart';
import 'package:flutter_starter_kit/screens/OtpScreen/otp_verification_screen.dart';
import 'package:provider/provider.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:firebase_core/firebase_core.dart';
import 'providers/Register_Map_provider.dart';
import 'providers/apply_history_profile.dart';
import 'providers/cms_pages_provider.dart';
import 'providers/dashboard_active_provider.dart';
import 'providers/help_profile_provider.dart';
import 'providers/hire_history_provider.dart';
import 'providers/home_job_listings_provider.dart';
import 'providers/location_Map_provider.dart';
import 'providers/main_home_provider.dart';
import 'providers/profile_provider.dart';
import 'providers/quick_services_favourites_provider.dart';
import 'providers/register_quick_service_provider.dart';
import 'providers/service_list_provider.dart';
import 'providers/theme_provider.dart';
import 'providers/user_details_provider.dart';
import 'screens/ApplyHistoryScreen/apply_history_screen.dart';
import 'screens/BottomNavigaionbarScreen/main_bottom_navigation_bar.dart';
import 'screens/CreateProfileScreen/creatre_profile.dart';
import 'screens/EmployerDetailsScreen/Providers/employer_Provider.dart';
import 'screens/FindJobSearchScreen/providers/find_job_search_provider.dart';
import 'screens/HireStaffProfileScreen/Provider/staff_profile_provider.dart';
import 'screens/HireStaffSearchScreen/providers/hire_filter_provider.dart';
import 'screens/HomeTutorialFormScreen/Providers/home_tutor_provider.dart';
import 'screens/JobFilledScreen/Providers/resume_document_upload_provider.dart';
import 'screens/JobPrefrencesScreen/Provider/job_prefrence_provider.dart';
import 'screens/JobPrefrencesScreen/KnownLangauges_Provider/known_langauges_provider.dart';
import 'screens/JobPrefrencesScreen/Provider/location_provider.dart';
import 'screens/JobPrefrencesScreen/Provider/resume_upload_provider.dart';
import 'screens/JobPrefrencesScreen/Provider/certificate_skill_provider.dart';
import 'screens/JobPrefrencesScreen/Provider/educate_provider.dart';
import 'screens/JobPrefrencesScreen/skill_provider/skill_provider.dart';
import 'screens/JobSeekerDetailsScreen/Provider/job_seeker_provider.dart';
import 'screens/JobSeekerDetailsScreen/Provider/job_seeker_resume_provider.dart';
import 'screens/QuickServiceSearchScreen/Providers/quick_service_filter_provider.dart';
import 'screens/RestaurantFormScreen/Providers/image_provider.dart';
import 'screens/RestaurantFormScreen/Providers/mutiple_image_upload_provider.dart';
import 'screens/RestaurantFormScreen/Providers/restaurant_form_provider.dart';
import 'screens/ServicesScreen/Providers/Top_location_provider.dart';
import 'services/storage_service.dart';
import 'services/translation_service.dart';
import 'utils/helpers/twl.dart';
import 'screens/SplashScreen/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  @pragma('vm:entry-point')

  /// Top-level background message handler

  Future<void> _firebaseMessagingBackgroundHandler(
      RemoteMessage message) async {
    await Firebase.initializeApp();
    // Handle background notification
    print('Background message received: ${message.messageId}');
  }

  // Initialize Firebase
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyB64sHBerc3c--QMhrYhKT85717ldAXobE",
      appId: "1:231854392056:android:75793610507d0c6a1d310d",
      messagingSenderId: "231854392056",
      projectId: "fijo-2f9a0",
      storageBucket: "fijo-2f9a0.firebasestorage.app",
    ),
  );

  // Set background message handler
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  // Request notification permissions (iOS/macOS)
  NotificationSettings settings =
      await FirebaseMessaging.instance.requestPermission(
    alert: true,
    badge: true,
    sound: true,
  );
  print('User granted permission: ${settings.authorizationStatus}');

  // (Optional) Subscribe to a topic
  // await FirebaseMessaging.instance.subscribeToTopic('all');

  // Foreground message handler
  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    RemoteNotification? notification = message.notification;
    AndroidNotification? android = message.notification?.android;
    if (notification != null) {
      print(
          'Foreground message received: ${notification.title} - ${notification.body}');
      // TODO: display a local notification using flutter_local_notifications
    }
  });

  // Handling message when app is opened from a notification
  FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
    print('Notification clicked: ${message.notification?.title}');
    // TODO: navigate to specific screen, e.g.:
    // Get.to(() => DetailScreen(message: message));
  });

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));

  // Initialize services
  await StorageService.init();

  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Get saved language
  final String languageCode = await TranslationService.getLanguage();

  // Run app
  runApp(MyApp(
      initialLocale: TranslationService.getLocaleFromString(languageCode)));
}

class MyApp extends StatelessWidget {
  final Locale initialLocale;

  const MyApp({Key? key, required this.initialLocale}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) {
        return MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (context) => ThemeProvider()),
            ChangeNotifierProvider(create: (context) => apiProvider()),
            ChangeNotifierProvider(create: (context) => UserDetailsProvider()),
            ChangeNotifierProvider(create: (_) => EducateProvider()),
            ChangeNotifierProvider(create: (_) => SkillProvider()),
            ChangeNotifierProvider(create: (_) => CertificateSkillProvider()),
            ChangeNotifierProvider(create: (_) => ResumeProvider()),
            ChangeNotifierProvider(create: (_) => KnownLangaugesProvider()),
            ChangeNotifierProvider(create: (_) => JobPrefrenceProvider()),
            ChangeNotifierProvider(create: (_) => WorkExperineceProvider()),
            ChangeNotifierProvider(create: (_) => MainImageProvider()),
            ChangeNotifierProvider(create: (_) => RestaurantFormProvider()),
            ChangeNotifierProvider(create: (_) => MultiUploadProvider()),
            ChangeNotifierProvider(
                create: (_) => QuickServicesCategoriesProvider()),
            ChangeNotifierProvider(create: (_) => FindJobCatgoriesProvider()),
            ChangeNotifierProvider(
                create: (_) => QuickServicesCategoriesProvider()),
            ChangeNotifierProvider(create: (_) => FindJobCatgoriesProvider()),
            ChangeNotifierProvider(create: (_) => HomeTutorProvider()),
            ChangeNotifierProvider(
                create: (_) => ResumeDocumentUploadProvider()),
            ChangeNotifierProvider(create: (_) => StaffProfileProvider()),
            ChangeNotifierProvider(create: (_) => FilterProvider()),
            ChangeNotifierProvider(create: (_) => HireFilterProvider()),
            ChangeNotifierProvider(create: (_) => FindJobSearchProvider()),
            ChangeNotifierProvider(create: (_) => EmployerProvider()),
            ChangeNotifierProvider(create: (_) => JobSeekerProvider()),
            ChangeNotifierProvider(create: (_) => JobSeekerResumeProvider()),
            ChangeNotifierProvider(create: (_) => ProfileProvider()),
            ChangeNotifierProvider(
                create: (_) => RegisterQuickServiceProvider()),
            ChangeNotifierProvider(
                create: (_) => CmsPagesProvider.privacyPolicy()),
            ChangeNotifierProvider(create: (_) => CmsPagesProvider.aboutUs()),
            ChangeNotifierProvider(create: (_) => CmsPagesProvider.contactUS()),
            ChangeNotifierProvider(create: (_) => CmsPagesProvider.feedBack()),
            ChangeNotifierProvider(
                create: (_) => MainHomeProvider.middleBanner()),
            ChangeNotifierProvider(
                create: (_) => QuickServicesCategoriesProvider()),
            ChangeNotifierProvider(create: (_) => MainHomeProvider.topBanner()),
            ChangeNotifierProvider(create: (_) => AllSkillProvider()),
            ChangeNotifierProvider(create: (_) => RegisterMapProvider()),
            ChangeNotifierProvider(create: (_) => ServiceListProvider()),
            ChangeNotifierProvider(create: (_) => HelperProfileProvider()),
            ChangeNotifierProvider(create: (_) => LocationMapProvider()),
            ChangeNotifierProvider(
                create: (_) => QuickServicesFavouritesProvider()),
            ChangeNotifierProvider(
                create: (_) => ApplyHistoryProfileProvider()),
            ChangeNotifierProvider(create: (_) => HireHistoryProvider()),
            ChangeNotifierProvider(
                create: (_) => MainHomeProvider.bottomBanner()),
            ChangeNotifierProvider(create: (_) => TopLoactionProvider()),
            ChangeNotifierProvider(create: (_) => DashboardActiveProvider()),
            ChangeNotifierProvider(create: (_) => HomeJobListingsProvider()),
            ChangeNotifierProvider(create: (_) => LocationProvider()),
          ],
          child: Consumer<ThemeProvider>(
            builder: (context, themeProvider, child) {
              return GetMaterialApp(
                  title: 'Flutter Starter Kit',
                  debugShowCheckedModeBanner: false,
                  navigatorKey: Twl.navigatorKey,
                  // theme: themeProvider.lightTheme,
                  // darkTheme: themeProvider.darkTheme,
                  // themeMode: themeProvider.themeMode,
                  locale: initialLocale,
                  translations: TranslationService(),
                  fallbackLocale: TranslationService.ENGLISH_LOCALE,
                  supportedLocales: TranslationService.supportedLocales,
                  localizationsDelegates: const [
                    GlobalMaterialLocalizations.delegate,
                    GlobalWidgetsLocalizations.delegate,
                    GlobalCupertinoLocalizations.delegate,
                  ],
                  home: const SplashScreen()
                  
                  );
              // home: CreateProfileScreen());
            },
          ),
        );
      },
    );
  }
}
