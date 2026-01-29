# Master Plan: Migration to Flutter

## Core Requirements
- **Languages:** The application MUST support **English (EN)**, **Portuguese (Pt-BR)**, and **Spanish (ES)**. All UI strings must be externalized in `.arb` files.
- **Design:** Follow the existing "Premium/Dark" aesthetic.

This document outlines the strategy for migrating the `apps/configurator` and `libs/shared-frontend` codebase to Flutter, ensuring adherence to the `docs/flutter-rules.md`.

## 1. Project Goal & Philosophy

The goal is to create a high-performance, visually premium, and maintainable cross-platform application (targeting Desktop: Windows/Linux) that replaces the current Tauri/Vue setup.

**Key Principles:**
*   **Minimal External Dependencies:** Stick to standard Dart/Flutter libraries where possible.
*   **Visual Excellence:** Replicate the premium look (gradients, glassmorphism, animations) using Flutter's powerful rendering engine.
*   **Shared Compatibility:** Build a reusable component library (`shared_frontend`) that works for both the Configurator and the future Launcher.
*   **Architecture:** Clean Separation of Concerns (UI <-> State <-> Service).

## 2. Directory Structure

We will adopt a monorepo-style structure. We will rename the current folders to `*_backup` and create the new Flutter projects in the original locations.

```text
SODevsGameLauncher/
├── apps/
│   ├── configurator/              # The new Flutter Application (Dart Package: `configurator`)
│   ├── configurator_backup/       # The old Vue Application
│   │
│   └── launcher/                  # Future App
│
├── libs/
│   ├── shared_frontend/           # Shared UI Package (Dart Package: `shared_frontend`)
│   └── shared-frontend_backup/    # The old Shared Lib
│
└── docs/
    └── flutter_migration/         # This documentation
```

## 3. Technology Stack

*   **Language:** Dart 3.x+ (Strict Null Safety)
*   **Framework:** Flutter 3.x+
*   **State Management:** Native `ChangeNotifier`, `ValueNotifier`, and `ListenableBuilder`. **No third-party state management libraries** (Riverpod/Bloc) as per project rules.
*   **Navigation:** `go_router` (as per rules) or `PageView`/`IndexedStack` for the main tab interface to preserve state.
*   **Charts:** `fl_chart` (Standard, minimal dependency choice for charts).
*   **Localization:** `flutter_localizations` (Native).
*   **Fonts:** `google_fonts` (Outfit, JetBrains Mono).

## 4. Migration Phases

### Phase 1: Shared Library Foundation (In Progress)
1.  **Backup:** Move `libs/shared-frontend` to `libs/shared-frontend_backup`. (**Done**)
2.  **Create:** Create new package `shared_frontend` in `libs/`. (**Done**)
3.  **Implement:**
    *   Define the Color Palette and Theme System to match `style.css`. (**Done**)
    *   Port Atomic Components: `ThemedSlider` (**Done**), `ThemedInput`, `StatusBadge`, etc.
    *   **Deliverable:** A functional Flutter package with the core design system.

### Phase 2: Architecture & Hardware Layer (Done)
1.  **Backup:** Move `apps/configurator` to `apps/configurator_backup`. (**Done**)
2.  **Create:** Create new flutter app `configurator` in `apps/`. (**Done**)
3.  **Implement:**
    *   **Shell:** MainScaffold and Navigation. (**Done**)
    *   **Hardware Interface:** `HandshakeData` includes Status, Settings, Effects, GPIO, ADC. (**Done**)
    *   **State Management:** `HardwareState` implemented with Mock Service. (**Done**)
    *   **Deliverable:** An app that launches, connects to Mock backend, and holds full device state.

### Phase 3: Core UI & Navigation (In Progress)
Implement the App Shell (`App.vue` equivalent).
*   **Detailed Tabs Implementation:**
    *   **Monitor Tab (Charts):** Next Priority. (**In Progress**)
    *   Effects Tab (List of Effects). (**Todo**)
    *   Hardware Tab. (**Todo**)
    *   Inputs Tab (GPIO/ADC Visualization). (**Todo**)


### Phase 4: Tab Migration
Migrate each tab one by one.
*   **Priority:** Monitor (Charts), Effects, Hardware.
*   Each tab will have a dedicated document detailing its widget tree.

## 5. Next Steps

Review the detailed guides in this folder:
*   `01_SHARED_LIBRARY_GUIDE.md`: Instructions for porting `libs/shared-frontend`.
*   `02_APP_ARCHITECTURE_GUIDE.md`: Instructions for the app structure and state.
*   `03_COMPONENT_BREAKDOWN.md`: Detailed analysis of specific widgets.
