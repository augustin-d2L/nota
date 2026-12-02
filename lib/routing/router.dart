import 'package:go_router/go_router.dart';
import 'package:nota/routing/routes.dart';
import 'package:nota/ui/core/widgets/app_shell.dart';
import 'package:nota/ui/core/widgets/not_found_screen.dart';
import 'package:nota/ui/foods/widgets/foods_screen.dart';
import 'package:nota/ui/home/widgets/home_screen.dart';
import 'package:nota/ui/journal/widgets/journal_screen.dart';

GoRouter createRouter({String initialLocation = Routes.home}) => GoRouter(
  initialLocation: initialLocation,
  errorBuilder: (context, state) => const NotFoundScreen(),
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          AppShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.home,
              builder: (context, state) => const HomeScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.journal,
              builder: (context, state) => const JournalScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.foods,
              builder: (context, state) => const FoodsScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);
