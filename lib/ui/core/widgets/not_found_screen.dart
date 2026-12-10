import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:nota/l10n/generated/app_localizations.dart';
import 'package:nota/routing/routes.dart';
import 'package:nota/ui/core/themes/dimens.dart';

class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.notFoundMessage),
            const SizedBox(height: Dimens.spacingM),
            FilledButton(
              onPressed: () => context.go(Routes.home),
              child: Text(l10n.notFoundHomeButton),
            ),
          ],
        ),
      ),
    );
  }
}
