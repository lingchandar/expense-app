import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'router.dart';
import 'theme.dart';
import '../features/settings/presentation/screens/settings_screen.dart';

class ExpenseManagerApp extends ConsumerWidget {
  const ExpenseManagerApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final darkModeOverride = ref.watch(darkModeProvider);

    return MaterialApp.router(
      title: 'Tandem Expense Manager',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: darkModeOverride == null
          ? ThemeMode.system
          : (darkModeOverride ? ThemeMode.dark : ThemeMode.light),
      routerConfig: router,
    );
  }
}
