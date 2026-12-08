import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:product_catalog/core/routes/app_routers.dart';

import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'viewmodels/theme_viewmodel.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    const ProviderScope(
      child: MiniProductCatalogApp(),
    ),
  );
}

class MiniProductCatalogApp extends ConsumerWidget {
  const MiniProductCatalogApp({super.key});

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final router = ref.watch(
      appRouterProvider,
    );

    final themeAsync = ref.watch(
      themeViewModelProvider,
    );

    final themeMode =
        themeAsync.asData?.value == ThemeMode.dark
            ? ThemeMode.dark
            : ThemeMode.light;

    return MaterialApp.router(
      title: AppConstants.appName,

      debugShowCheckedModeBanner: false,

      routerConfig: router,

      theme: AppTheme.lightTheme,

      darkTheme: AppTheme.darkTheme,

      themeMode: themeMode,

      themeAnimationDuration:
          const Duration(milliseconds: 250),

      themeAnimationCurve: Curves.easeInOut,
    );
  }
}