import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/di/injection_container.dart' as di;
import '../core/themes/app_theme.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(final BuildContext context) => MaterialApp.router(
    title: 'Todo App',
    theme: AppTheme.lightTheme,
    routerConfig: di.sl<GoRouter>(),
    debugShowCheckedModeBanner: false,
  );
}
