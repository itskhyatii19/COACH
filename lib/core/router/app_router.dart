// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:posepilot_ai/core/router/route_names.dart';

part 'app_router.g.dart';

/// Provides the [GoRouter] instance for the application.
///
/// Uses Riverpod code generation. The router is configured with:
/// - Authentication redirect guards
/// - Shell route for bottom navigation
/// - Deep linking support
/// - Error page handling
@riverpod
GoRouter appRouter(AppRouterRef ref) {
  return GoRouter(
    initialLocation: AppRoutes.coaching,
    debugLogDiagnostics: true,
    // Authentication redirect will be added when auth feature is built.
    // redirect: (context, state) { ... },
    errorBuilder: (context, state) => _ErrorScreen(
      error: state.error?.toString() ?? 'Page not found',
    ),
    routes: [
      // ── Shell Route for Bottom Navigation ──
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return _NavigationShell(navigationShell: navigationShell);
        },
        branches: [
          // Tab 1: Coaching / Camera
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.coaching,
                name: AppRoutes.coachingName,
                builder: (context, state) => const _PlaceholderScreen(
                  title: 'Coaching',
                  icon: Icons.camera_alt_rounded,
                ),
              ),
            ],
          ),
          // Tab 2: Knowledge Base
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.knowledgeBase,
                name: AppRoutes.knowledgeBaseName,
                builder: (context, state) => const _PlaceholderScreen(
                  title: 'Knowledge Base',
                  icon: Icons.auto_awesome_rounded,
                ),
                routes: [
                  GoRoute(
                    path: ':id',
                    name: AppRoutes.poseDetailName,
                    builder: (context, state) {
                      final id = state.pathParameters['id'] ?? '';
                      return _PlaceholderScreen(
                        title: 'Pose: $id',
                        icon: Icons.accessibility_new_rounded,
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
          // Tab 3: History
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.history,
                name: AppRoutes.historyName,
                builder: (context, state) => const _PlaceholderScreen(
                  title: 'History',
                  icon: Icons.photo_library_rounded,
                ),
                routes: [
                  GoRoute(
                    path: ':id',
                    name: AppRoutes.photoDetailName,
                    builder: (context, state) {
                      final id = state.pathParameters['id'] ?? '';
                      return _PlaceholderScreen(
                        title: 'Photo: $id',
                        icon: Icons.photo_rounded,
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
          // Tab 4: Profile
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.profile,
                name: AppRoutes.profileName,
                builder: (context, state) => const _PlaceholderScreen(
                  title: 'Profile',
                  icon: Icons.person_rounded,
                ),
                routes: [
                  GoRoute(
                    path: 'learning',
                    name: AppRoutes.learningInsightsName,
                    builder: (context, state) => const _PlaceholderScreen(
                      title: 'Learning Insights',
                      icon: Icons.insights_rounded,
                    ),
                  ),
                  GoRoute(
                    path: 'settings',
                    name: AppRoutes.settingsName,
                    builder: (context, state) => const _PlaceholderScreen(
                      title: 'Settings',
                      icon: Icons.settings_rounded,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
      // ── Auth Routes (outside shell) ──
      GoRoute(
        path: AppRoutes.login,
        name: AppRoutes.loginName,
        builder: (context, state) => const _PlaceholderScreen(
          title: 'Login',
          icon: Icons.login_rounded,
        ),
      ),
      GoRoute(
        path: AppRoutes.register,
        name: AppRoutes.registerName,
        builder: (context, state) => const _PlaceholderScreen(
          title: 'Register',
          icon: Icons.person_add_rounded,
        ),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        name: AppRoutes.onboardingName,
        builder: (context, state) => const _PlaceholderScreen(
          title: 'Onboarding',
          icon: Icons.waving_hand_rounded,
        ),
      ),
      GoRoute(
        path: AppRoutes.subscription,
        name: AppRoutes.subscriptionName,
        builder: (context, state) => const _PlaceholderScreen(
          title: 'Subscription',
          icon: Icons.workspace_premium_rounded,
        ),
      ),
    ],
  );
}

/// Navigation shell with bottom navigation bar.
///
/// Preserves the state of each tab using [StatefulNavigationShell].
class _NavigationShell extends StatelessWidget {
  const _NavigationShell({required this.navigationShell});

  /// The stateful navigation shell that manages tab state.
  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) {
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.camera_alt_outlined),
            selectedIcon: Icon(Icons.camera_alt_rounded),
            label: 'Coach',
          ),
          NavigationDestination(
            icon: Icon(Icons.auto_awesome_outlined),
            selectedIcon: Icon(Icons.auto_awesome_rounded),
            label: 'Poses',
          ),
          NavigationDestination(
            icon: Icon(Icons.photo_library_outlined),
            selectedIcon: Icon(Icons.photo_library_rounded),
            label: 'History',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

/// Temporary placeholder screen used until real features are built.
///
/// This will be replaced feature-by-feature during milestones 1-9.
class _PlaceholderScreen extends StatelessWidget {
  const _PlaceholderScreen({
    required this.title,
    required this.icon,
  });

  /// The title displayed in the app bar and body.
  final String title;

  /// The icon displayed in the center of the screen.
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 64,
              color: theme.colorScheme.primary.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: theme.textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Coming soon',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Error screen shown when navigation fails.
class _ErrorScreen extends StatelessWidget {
  const _ErrorScreen({required this.error});

  /// The error message to display.
  final String error;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline_rounded,
              size: 64,
              color: theme.colorScheme.error,
            ),
            const SizedBox(height: 16),
            Text('Page Not Found', style: theme.textTheme.headlineMedium),
            const SizedBox(height: 8),
            Text(error, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => context.go(AppRoutes.coaching),
              child: const Text('Go Home'),
            ),
          ],
        ),
      ),
    );
  }
}
