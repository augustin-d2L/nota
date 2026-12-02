import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:nota/l10n/generated/app_localizations.dart';
import 'package:nota/routing/router.dart';
import 'package:nota/routing/routes.dart';
import 'package:nota/ui/core/themes/app_theme.dart';

class NotaApp extends StatefulWidget {
  const NotaApp({super.key, this.initialLocation = Routes.home});
  final String initialLocation;

  @override
  State<NotaApp> createState() => _NotaAppState();
}

class _NotaAppState extends State<NotaApp> {
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _router = createRouter(initialLocation: widget.initialLocation);
  }

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: _router,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      theme: buildAppTheme(Brightness.light),
      darkTheme: buildAppTheme(Brightness.dark),
      themeMode: ThemeMode.system,
    );
  }
}
