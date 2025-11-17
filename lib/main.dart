import 'package:app_vcr/config/constants/env.dart';
import 'package:app_vcr/config/router/app_router.dart';
import 'package:app_vcr/config/theme/app_theme.dart';
import 'package:app_vcr/features/video/infrastructure/models/generate_video_thumbnail.dart';
// import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() async {
  // Asegura que Flutter esté inicializado
  WidgetsFlutterBinding.ensureInitialized();
  // Configura las preferencias de orientación
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  // Inicializa el entorno de la aplicación
  await Environment.initEnvironment();

  // Inicializa el gestor de cache de miniaturas
  await PersistentThumbnailCacheManager.init();

  runApp(
    // DevicePreview(
    //   // Habilita Device Preview en modo de depuración
    //   enabled: !kReleaseMode,
    //   // Crea la aplicación encapsulada en ProviderScope
    //   builder: (context) => const ProviderScope(child: MyApp()),
    // ),
    const ProviderScope(
        child: MyApp()), // Se usa directamente MyApp para producción
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Obtiene el enrutador de la aplicación desde Riverpod
    final appRouter = ref.watch(goRouterProvider);
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Material App',
      // Configura el tema de la aplicación
      theme: AppTheme().getTheme(),
      // Configura el enrutador de la aplicación
      routerConfig: appRouter,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en', 'US'), // Inglés
        Locale('es', 'ES'), // Español
      ],
    );
  }
}
