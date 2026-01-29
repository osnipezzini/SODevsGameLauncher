# Component & Screen Breakdown

This document provides granular details on migrating specific screens and components.

## 1. Monitor Tab (Dashboard)

**Source:** `src/components/tabs/MonitorTab.vue`
**Goal:** Display real-time torque data.

**Key Widgets:**
*   **TorqueChart:**
    *   **Flutter:** `fl_chart` -> `LineChart`.
    *   **Logic:** A `Queue<FlSpot>` preserving the last N points. Updated via `HardwareState` listener.
    *   **Styling:** Hide grid lines if they aren't in the design. Use a gradient fill below the line (`belowBarData`).
*   **Stats Panel:**
    *   Display numeric values (Current Torque, Peak, etc.).
    *   Use `Text` with `GoogleFonts.jetBrainsMono` for numbers.

## 2. Effects Tab

**Source:** `src/components/tabs/EffectsTab.vue`
**Goal:** Configure Force Feedback effects.

**Structure:**
*   A list of "Effect Blocks" (Spring, Damper, Friction, etc.).
*   Each block has an "Enable" toggle and multiple sliders/inputs.

**Flutter Implementation:**
*   **ListView.builder:** To render the list of effects.
*   **EffectCard (Widget):** A container with a slightly lighter background color (`colors.bgCard`).
*   **ThemedSwitch:** Port the toggle switch.
*   **ThemedSlider:** Use the shared component.

## 3. Hardware Tab

**Source:** `src/components/tabs/HardwareTab.vue`
**Goal:** Motor configuration (Encoders, Limits).

**Structure:**
*   Grouped settings (Motor, Encoder, Limits).
*   High risk buttons (Calibration) -> Need confirmation dialogs.

**Flutter Implementation:**
*   **SingleChildScrollView:** The content might exceed screen height.
*   **ExpansionTile (Custom):** Collapsible sections for "Advanced Settings".
*   **AlertDialog:** For confirmation of dangerous actions.

## 4. Inputs Tab (Analog & Buttons)

**Source:** `src/components/tabs/InputsTab.vue`
**Goal:** Visualize and Calibrate axes.

**Key Widgets:**
*   **AxisBar:** A visual bar showing the current raw vs calculated value.
    *   **Flutter:** `LinearProgressIndicator` (customized) or a `CustomPainter` to show "Raw" (grey) and "Output" (Colored) on top of each other.
*   **Calibration Wizard:** A modal or step-by-step UI.

## 5. UI Components (Shared)

### StatusIndicator (Sidebar Footer)
*   **Source:** `App.vue` (footer).
*   **Flutter:** A simple `Container` (circle) with `BoxShadow`.
*   **Animation:** Use `AnimateContainer` for the color change. For the "pulse", use `AnimationController` with `FadeTransition`.

### Navigation Sidebar
*   **Source:** `App.vue` (sidebar).
*   **Flutter:**
    ```dart
    Container(
      width: 200,
      color: colors.bgSidebar,
      child: Column(
        children: [
          BrandHeader(),
          Expanded(child: NavItemList()),
          ConnectionStatusFooter(),
        ],
      ),
    )
    ```

## 6. Migration Sequence Recommendation

1.  **Monitor Tab** first. It forces you to solve the Real-time Data pipeline (`HardwareStore`) and Charting layout.
2.  **Effects Tab** second. It forces you to build the Form Components (`ThemedSlider`, etc.).
3.  **Rest of the tabs.**
