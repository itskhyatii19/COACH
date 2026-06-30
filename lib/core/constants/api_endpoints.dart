// Copyright 2024 PosePilot AI. All rights reserved.
// Use of this source code is governed by a BSD-style license.

/// Centralized API endpoint paths for the PosePilot backend.
///
/// Base URL is configured via environment variables and injected
/// at build time. All paths are relative to the [apiVersion] prefix.
///
/// Usage:
/// ```dart
/// final url = '$baseUrl${ApiEndpoints.usersMe}';
/// final sessionUrl = '$baseUrl${ApiEndpoints.sessionById(id)}';
/// ```
abstract final class ApiEndpoints {
  /// API version prefix applied to all versioned endpoints.
  static const String apiVersion = '/v1';

  // ────────────────────────────────────────────
  // Health
  // ────────────────────────────────────────────

  /// Server health check endpoint (unversioned).
  static const String health = '/health';

  // ────────────────────────────────────────────
  // Users
  // ────────────────────────────────────────────

  /// Register a new user account.
  static const String usersRegister = '$apiVersion/users/register';

  /// Get the authenticated user's profile.
  static const String usersMe = '$apiVersion/users/me';

  /// Get the authenticated user's aggregate statistics.
  static const String usersStats = '$apiVersion/users/me/stats';

  // ────────────────────────────────────────────
  // Sessions
  // ────────────────────────────────────────────

  /// List all coaching sessions or create a new session.
  static const String sessions = '$apiVersion/sessions';

  /// Get, update, or delete a specific session by [id].
  static String sessionById(String id) => '$apiVersion/sessions/$id';

  /// Get scores for a specific session by [id].
  static String sessionScores(String id) => '$apiVersion/sessions/$id/scores';

  // ────────────────────────────────────────────
  // Photos
  // ────────────────────────────────────────────

  /// List all photos or upload a new photo.
  static const String photos = '$apiVersion/photos';

  /// Get, update, or delete a specific photo by [id].
  static String photoById(String id) => '$apiVersion/photos/$id';

  /// List the user's favorited photos.
  static const String photosFavorites = '$apiVersion/photos/favorites';

  // ────────────────────────────────────────────
  // Knowledge Base
  // ────────────────────────────────────────────

  /// List all pose knowledge categories.
  static const String knowledgeCategories = '$apiVersion/knowledge/categories';

  /// List all poses in the knowledge base.
  static const String knowledgePoses = '$apiVersion/knowledge/poses';

  /// Get detailed information about a specific pose by [id].
  static String knowledgePoseById(String id) =>
      '$apiVersion/knowledge/poses/$id';

  /// Get common mistakes for a specific pose by [id].
  static String knowledgePoseMistakes(String id) =>
      '$apiVersion/knowledge/poses/$id/mistakes';

  /// Get recommended poses based on the user's profile.
  static const String knowledgeRecommended = '$apiVersion/knowledge/recommended';

  /// Search the pose knowledge base.
  static const String knowledgeSearch = '$apiVersion/knowledge/search';

  // ────────────────────────────────────────────
  // Learning Profile
  // ────────────────────────────────────────────

  /// Get the user's learning profile.
  static const String learningProfile = '$apiVersion/learning/profile';

  /// Get personalized learning insights.
  static const String learningInsights = '$apiVersion/learning/insights';

  /// Get the user's common mistakes analysis.
  static const String learningMistakes = '$apiVersion/learning/mistakes';

  /// Get performance trends over time.
  static const String learningTrends = '$apiVersion/learning/trends';

  /// Get personalized learning recommendations.
  static const String learningRecommendations =
      '$apiVersion/learning/recommendations';

  // ────────────────────────────────────────────
  // Subscriptions
  // ────────────────────────────────────────────

  /// List available subscription plans.
  static const String subscriptionPlans = '$apiVersion/subscriptions/plans';

  /// Verify a subscription purchase receipt.
  static const String subscriptionVerify = '$apiVersion/subscriptions/verify';

  /// Get the user's current subscription status.
  static const String subscriptionStatus = '$apiVersion/subscriptions/status';

  /// Restore a previously purchased subscription.
  static const String subscriptionRestore = '$apiVersion/subscriptions/restore';

  // ────────────────────────────────────────────
  // Analytics
  // ────────────────────────────────────────────

  /// Submit analytics events.
  static const String analyticsEvents = '$apiVersion/analytics/events';

  /// Get the user's analytics dashboard data.
  static const String analyticsDashboard = '$apiVersion/analytics/dashboard';

  /// Get the user's progress analytics.
  static const String analyticsProgress = '$apiVersion/analytics/progress';

  // ────────────────────────────────────────────
  // Premium AI
  // ────────────────────────────────────────────

  /// Analyze outfit suitability (premium feature).
  static const String aiAnalyzeOutfit = '$apiVersion/ai/analyze-outfit';

  /// Get advanced AI-powered pose scoring (premium feature).
  static const String aiAdvancedScore = '$apiVersion/ai/advanced-score';

  /// Get personalized AI coaching tips (premium feature).
  static const String aiPersonalizedTips = '$apiVersion/ai/personalized-tips';
}
