// App settings and integrations. Edit a value, add a declaration to enable an
// integration, delete one to disable it, then push. `secret` is a stored key
// fft does not show; push keeps it.
// Declarations: AppNames, RevenueCat, Stripe, Braintree, Razorpay,
// PushNotifications, OneSignal, GoogleMaps, AdMob, Gemini, Mux, Algolia,
// FirebaseAnalytics, FirebaseCrashlytics, FirebasePerformanceMonitoring,
// FirebaseRemoteConfig, FirebaseAppCheck, Sqlite, AppIcon, ErrorImage, Web,
// Platforms, BuildSettings, Splash, AppDetails, AppSettings, AppStateSettings,
// AuthSettings, DefaultAppBar, DownloadCode, Firebase, NavBarSettings, Routing,
// Walkthroughs, Supabase, BottomNav, MainDart, Permissions, Languages,
// DynamicLinks.

final appNames = AppNames(packageName: 'com.soccerflow.soccerflow');

final firebasePerformanceMonitoring = FirebasePerformanceMonitoring();

final appIcon = AppIcon(
  image:
      'assets/White_Black_Modern_Icon_Fresh_Milk_Logo_(1).png',
  androidForeground:
      'assets/White_Black_Modern_Icon_Fresh_Milk_Logo.png',
);

final errorImage = ErrorImage(
  image:
      'assets/White_Black_Modern_Icon_Fresh_Milk_Logo_(2).png',
);

final platforms = Platforms(
  enableWeb: true,
  enableMacos: false,
  enableWindows: false,
  enableLinux: false,
  disableIpad: false,
);

final splash = Splash(
  image:
      'assets/imagen_2026-11-13_153835360.png',
  fit: ImageFit.cover,
  backgroundColor: Color(0x00000000),
);

final permissions = Permissions(camera: '', photoLibrary: '');

// The app's languages, the primary one first (it stays);
// translations/<code>.dart holds the others' translations.
final languages = Languages(['es', 'en'], persistSelection: false);

// Firebase config files, one per environment (READ-ONLY: fft refuses any edit;
// change them in FlutterFlow under Settings > Firebase). The files, web config
// and web push key are never shown.
final firebaseConfigs = [
  FirebaseConfig(
    'Production',
    platforms: ['android', 'ios', 'web'],
    androidPackages: ['com.soccerflow.soccerflow'],
    iosBundleId: 'com.soccerflow.soccerflow',
    projectId: 'soccerflow',
  ),
];

// Pub packages custom code can import (pubspec.yaml dependencies).
final pubDependencies = <String, String>{'qr_flutter': '^4.1.0'};
