import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:presupuest/core/config/app_router.dart';
import 'package:presupuest/core/config/app_theme.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  runApp(
    const ProviderScope(
      child: MainApp(),
    ),
  );
}

class MainApp extends ConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appTheme = AppTheme();
    final router = ref.watch(routerProvider);

    return ShadApp.router(
      theme: appTheme.lightTheme,
      darkTheme: appTheme.darkTheme,
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
      supportedLocales: const [Locale('es')],
      locale: const Locale('es'),
      routerConfig: router,
    );
  }
}
