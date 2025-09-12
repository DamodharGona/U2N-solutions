import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/di/injection_container.dart' as di;
import '../core/themes/app_theme.dart';
import '../presentation/bloc/auth/auth_bloc.dart';
import '../presentation/bloc/theme/theme_bloc.dart';
import 'router/app_router.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(final BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider<AuthBloc>(create: (final context) => di.sl<AuthBloc>()),
      BlocProvider<ThemeBloc>(create: (final context) => di.sl<ThemeBloc>()),
    ],
    child: BlocBuilder<ThemeBloc, ThemeState>(
      builder: (final context, final state) => MaterialApp.router(
        title: 'U2N Solutions',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: state.themeMode,
        routerConfig: AppRouter.router,
        debugShowCheckedModeBanner: false,
      ),
    ),
  );
}
