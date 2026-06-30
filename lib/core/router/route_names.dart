// Copyright 2024 PosePilot AI. All rights reserved.

/// Centralized route name constants.
///
/// All route paths and names are defined here to prevent
/// magic strings throughout the codebase.
///
/// Routes follow a hierarchical naming convention:
/// - Top-level: `/feature`
/// - Nested: `/feature/sub-feature`
/// - Parameterized: `/feature/:id`
abstract final class AppRoutes {
  // ────────────────────────────────────────────
  // Shell Routes (Bottom Navigation)
  // ────────────────────────────────────────────

  /// Root path — redirects to coaching.
  static const String root = '/';

  // ────────────────────────────────────────────
  // Auth Routes
  // ────────────────────────────────────────────

  /// Login screen path.
  static const String login = '/login';

  /// Registration screen path.
  static const String register = '/register';

  /// Onboarding flow path.
  static const String onboarding = '/onboarding';

  // ────────────────────────────────────────────
  // Main Feature Routes (Bottom Nav Tabs)
  // ────────────────────────────────────────────

  /// Camera / coaching session screen.
  static const String coaching = '/coaching';

  /// Pose knowledge base browser.
  static const String knowledgeBase = '/knowledge';

  /// Photo history gallery.
  static const String history = '/history';

  /// User profile screen.
  static const String profile = '/profile';

  // ────────────────────────────────────────────
  // Detail Routes
  // ────────────────────────────────────────────

  /// Pose detail screen.
  static const String poseDetail = '/knowledge/:id';

  /// Photo detail screen.
  static const String photoDetail = '/history/:id';

  /// Learning insights screen.
  static const String learningInsights = '/profile/learning';

  /// Settings screen.
  static const String settings = '/profile/settings';

  /// Subscription / paywall screen.
  static const String subscription = '/subscription';

  // ────────────────────────────────────────────
  // Route Name Constants (for GoRouter named routes)
  // ────────────────────────────────────────────

  /// Named route for the login screen.
  static const String loginName = 'login';

  /// Named route for the registration screen.
  static const String registerName = 'register';

  /// Named route for the onboarding flow.
  static const String onboardingName = 'onboarding';

  /// Named route for the coaching/camera session.
  static const String coachingName = 'coaching';

  /// Named route for the knowledge base browser.
  static const String knowledgeBaseName = 'knowledge-base';

  /// Named route for the photo history gallery.
  static const String historyName = 'history';

  /// Named route for the user profile.
  static const String profileName = 'profile';

  /// Named route for the pose detail screen.
  static const String poseDetailName = 'pose-detail';

  /// Named route for the photo detail screen.
  static const String photoDetailName = 'photo-detail';

  /// Named route for the learning insights screen.
  static const String learningInsightsName = 'learning-insights';

  /// Named route for the settings screen.
  static const String settingsName = 'settings';

  /// Named route for the subscription/paywall screen.
  static const String subscriptionName = 'subscription';
}
