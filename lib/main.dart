import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:xgym/app/localization/localization_service.dart';
import 'package:xgym/service/LanguageController.dart';
import 'package:xgym/service/text_size_controller.dart';
import 'package:xgym/service/theme_controller.dart';
import 'package:xgym/views/auth/auth_controller.dart';
import 'package:xgym/views/auth/auth_gate.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeApp();
  runApp(const XgymApp());
}

Future<void> initializeApp() async {
  // Charger les variables d'environnement
  await dotenv.load(fileName: ".env");

  // Initialiser Supabase
  await initializeSupabase();

  // Initialiser les contrôleurs GetX
  Get.put(LanguageController());
  Get.put(TextSizeController());
  Get.put(ThemeController());
  Get.put(AuthController());

  // Demander les permissions
  await requestPermissions();
}

bool _isInitialized = false;

Future<void> initializeSupabase() async {
  if (_isInitialized) {
    debugPrint("✅ Supabase already initialized");
    return;
  }

  try {
    final url = dotenv.env['SUPABASE_URL'];
    final anonKey = dotenv.env['SUPABASE_ANON_KEY'];

    if (url == null || anonKey == null) {
      throw Exception('❌ SUPABASE_URL or SUPABASE_ANON_KEY missing in .env file');
    }

    await Supabase.initialize(
      url: url,
      anonKey: anonKey,
    );

    _isInitialized = true;
    debugPrint("✅ Supabase initialized with URL: $url");
  } catch (e) {
    debugPrint("❌ Supabase initialization error: $e");
    rethrow;
  }
}

Future<void> requestPermissions() async {
  try {
    final photoStatus = await Permission.photos.request();
    if (photoStatus.isDenied || photoStatus.isPermanentlyDenied) {
      debugPrint('Photo permission denied');
    }

    final cameraStatus = await Permission.camera.request();
    if (cameraStatus.isDenied || cameraStatus.isPermanentlyDenied) {
      debugPrint('Camera permission denied');
    }
  } catch (e) {
    debugPrint('Error requesting permissions: $e');
  }
}

class XgymApp extends StatefulWidget {
  const XgymApp({super.key});

  @override
  State<XgymApp> createState() => _XgymAppState();
}

class _XgymAppState extends State<XgymApp> with WidgetsBindingObserver {
  final themeController = Get.find<ThemeController>();
  final languageController = Get.find<LanguageController>();
  final textSizeController = Get.find<TextSizeController>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    debugPrint('AppLifecycleState changed to: $state');
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() => GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: "Xgym",
          theme: themeController.currentTheme,
          locale: languageController.locale.value,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          builder: (context, child) {
            return MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaleFactor: textSizeController.textScale.value),
              child: child!,
            );
          },
          home: const AuthGate(),
        ));
  }
}
