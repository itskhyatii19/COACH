# PosePilot AI

> AI-powered photography coach with real-time pose guidance.

PosePilot AI uses on-device AI to analyze your body pose, facial expression, lighting, composition, and framing in real-time through your camera — then coaches you to the perfect photo.

---

## Architecture

This project follows **Clean Architecture** with **feature-first organization**:

```
lib/
├── app.dart                    # Root MaterialApp.router widget
├── main.dart                   # Entry point with initialization
├── core/                       # Shared infrastructure
│   ├── constants/              # App-wide constants
│   │   ├── ai_constants.dart   #   AI pipeline thresholds & model paths
│   │   ├── api_endpoints.dart  #   Backend API route paths
│   │   ├── app_colors.dart     #   Material 3 color system (light + dark)
│   │   ├── app_dimensions.dart #   Spacing, radii, breakpoints, durations
│   │   └── app_typography.dart #   Inter font text theme + coaching styles
│   ├── env/                    # Environment configuration (envied)
│   │   └── env.dart            #   Compile-time env vars from .env
│   ├── errors/                 # Error handling
│   │   ├── exceptions.dart     #   Data-layer exceptions (sealed class)
│   │   └── failures.dart       #   Domain-layer failures (sealed class)
│   ├── extensions/             # Dart extension methods
│   │   ├── context_extensions.dart  # BuildContext shortcuts
│   │   ├── num_extensions.dart      # Math & scoring helpers
│   │   └── string_extensions.dart   # Text manipulation
│   ├── network/                # HTTP client layer
│   │   ├── api_client.dart     #   Dio-based API client
│   │   ├── auth_interceptor.dart #  Firebase token injector
│   │   └── network_info.dart   #   Connectivity checker
│   ├── router/                 # Navigation
│   │   ├── app_router.dart     #   GoRouter config with shell route
│   │   └── route_names.dart    #   Route path & name constants
│   ├── theme/                  # Material 3 themes
│   │   └── app_theme.dart      #   Light + dark ThemeData
│   ├── utils/                  # Utilities
│   │   ├── haptic_utils.dart   #   Semantic haptic feedback
│   │   ├── logger.dart         #   Structured logging (dart:developer)
│   │   └── validators.dart     #   Form input validators
│   └── widgets/                # Shared design-system widgets
│       ├── pp_button.dart      #   Multi-variant button
│       ├── pp_card.dart        #   Elevated/filled/outlined card
│       ├── pp_dialog.dart      #   Confirmation/info/error dialogs
│       ├── pp_loading_indicator.dart # Spinner/dots/overlay loader
│       ├── pp_scaffold.dart    #   Standardized scaffold wrapper
│       └── pp_snackbar.dart    #   Typed snackbar (success/error/warn/info)
├── di/                         # Dependency injection
│   └── providers.dart          #   Riverpod providers (network, auth, API)
└── features/                   # Feature modules (added per milestone)
    ├── auth/                   #   (Milestone 5)
    ├── camera/                 #   (Milestone 1)
    ├── coaching/               #   (Milestone 2)
    ├── history/                #   (Milestone 4)
    ├── knowledge_base/         #   (Milestone 3)
    ├── onboarding/             #   (Milestone 5)
    ├── profile/                #   (Milestone 6)
    └── subscription/           #   (Milestone 7)
```

## Tech Stack

| Layer | Technology |
|---|---|
| Framework | Flutter 3.44+ / Dart 3.12+ |
| State Management | Riverpod + Code Generation |
| Navigation | GoRouter (declarative, type-safe) |
| Networking | Dio + Auth Interceptor |
| Local Storage | Hive |
| Serialization | Freezed + json_serializable |
| Environment | Envied (compile-time, obfuscated) |
| Linting | very_good_analysis |
| Testing | mocktail |
| Design System | Material 3 |
| Typography | Google Fonts (Inter) |
| Animations | flutter_animate + Lottie |

## Getting Started

### Prerequisites

- Flutter SDK 3.27+ ([install](https://docs.flutter.dev/get-started/install))
- Android Studio or VS Code with Flutter extensions
- Android SDK 21+ / Xcode 15+ (for iOS)

### Setup

```bash
# 1. Clone the repository
git clone <repo-url>
cd Coach

# 2. Copy environment configuration
cp .env.example .env
# Edit .env with your values

# 3. Install dependencies
flutter pub get

# 4. Generate code (Riverpod, Envied, Freezed)
dart run build_runner build --delete-conflicting-outputs

# 5. Run the app
flutter run
```

### Code Generation

After modifying any file with `part '*.g.dart'` or `part '*.freezed.dart'`:

```bash
# One-time build
dart run build_runner build --delete-conflicting-outputs

# Watch mode (auto-rebuild on save)
dart run build_runner watch --delete-conflicting-outputs
```

## Design System

### Color Palette

| Role | Light | Dark |
|---|---|---|
| Primary | `#6366F1` (Indigo) | `#818CF8` |
| Secondary | `#14B8A6` (Teal) | `#2DD4BF` |
| Tertiary | `#F59E0B` (Amber) | `#FBBF24` |
| Error | `#EF4444` | `#FCA5A5` |
| Surface | `#FAFAFC` | `#1E1E2E` |

### Scoring Colors 

| Score Range | Color | Meaning |
|---|---|---|
| ≥ 90 | `#10B981` (Green) | Excellent |
| 70–89 | `#3B82F6` (Blue) | Good |
| 50–69 | `#F59E0B` (Amber) | Fair |
| < 50 | `#EF4444` (Red) | Poor |

## Project Conventions

- **Architecture**: Clean Architecture (data → domain → presentation)
- **Folder structure**: Feature-first
- **State**: MVVM with Riverpod
- **Models**: Immutable (Freezed)
- **Errors**: Sealed classes with exhaustive pattern matching
- **Naming**: `PPWidget` prefix for design-system components
- **Imports**: Package imports across features, relative within

## License

Proprietary — © 2024 PosePilot AI. All rights reserved.
