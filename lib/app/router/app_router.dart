import 'package:animations/animations.dart';
import 'package:country_details/app/router/app_routes.dart';
import 'package:country_details/app/router/transitions.dart';
import 'package:country_details/app/shell/app_shell.dart';
import 'package:country_details/features/compare/presentation/compare_screen.dart';
import 'package:country_details/features/countries/domain/continent.dart';
import 'package:country_details/features/countries/presentation/countries/countries_screen.dart';
import 'package:country_details/features/countries/presentation/details/country_details_screen.dart';
import 'package:country_details/features/countries/presentation/regions/regions_screen.dart';
import 'package:country_details/features/countries/presentation/search/search_screen.dart';
import 'package:country_details/features/favorites/presentation/favorites_screen.dart';
import 'package:country_details/features/settings/presentation/settings_screen.dart';
import 'package:country_details/features/splash/presentation/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router.g.dart';

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) => buildRouter();

GoRouter buildRouter({String initialLocation = AppRoutes.splash}) {
  final rootKey = GlobalKey<NavigatorState>(debugLabel: 'root');

  GoRoute details(String branchRoot) => GoRoute(
    path: 'country/:code',
    pageBuilder: (context, state) => pushPage(
      state,
      CountryDetailsScreen(
        code: state.pathParameters['code']!.toUpperCase(),
        branchRoot: branchRoot,
      ),
    ),
  );

  return GoRouter(
    navigatorKey: rootKey,
    initialLocation: initialLocation,
    routes: [
      GoRoute(path: '/', redirect: (_, _) => AppRoutes.explore),
      GoRoute(
        path: AppRoutes.splash,
        pageBuilder: (context, state) =>
            NoTransitionPage(key: state.pageKey, child: const SplashScreen()),
      ),
      GoRoute(
        path: AppRoutes.settings,
        parentNavigatorKey: rootKey,
        pageBuilder: (context, state) => pushPage(
          state,
          const SettingsScreen(),
          type: SharedAxisTransitionType.scaled,
        ),
      ),
      StatefulShellRoute(
        pageBuilder: (context, state, shell) =>
            fadeScalePage(state, AppShell(navigationShell: shell)),
        navigatorContainerBuilder: (context, shell, children) =>
            FadeThroughBranchContainer(
              currentIndex: shell.currentIndex,
              children: children,
            ),
        branches: [
          StatefulShellBranch(
            observers: [HeroController()],
            routes: [
              GoRoute(
                path: AppRoutes.explore,
                builder: (context, state) => const RegionsScreen(),
                routes: [
                  GoRoute(
                    path: 'search',
                    pageBuilder: (context, state) => pushPage(
                      state,
                      const SearchScreen(),
                      type: SharedAxisTransitionType.vertical,
                    ),
                  ),
                  GoRoute(
                    path: 'region/:continent',
                    redirect: (context, state) =>
                        Continent.fromSlug(
                              state.pathParameters['continent']!,
                            ) ==
                            null
                        ? AppRoutes.explore
                        : null,
                    pageBuilder: (context, state) => pushPage(
                      state,
                      CountriesScreen(
                        continent: Continent.fromSlug(
                          state.pathParameters['continent']!,
                        )!,
                      ),
                    ),
                  ),
                  details(AppRoutes.explore),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            observers: [HeroController()],
            routes: [
              GoRoute(
                path: AppRoutes.favorites,
                builder: (context, state) => const FavoritesScreen(),
                routes: [details(AppRoutes.favorites)],
              ),
            ],
          ),
          StatefulShellBranch(
            observers: [HeroController()],
            routes: [
              GoRoute(
                path: AppRoutes.compare,
                builder: (context, state) => CompareScreen(
                  initialCodes: (state.uri.queryParameters['c'] ?? '')
                      .split(',')
                      .where((c) => c.length == 3)
                      .map((c) => c.toUpperCase())
                      .toList(),
                ),
                routes: [details(AppRoutes.compare)],
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
