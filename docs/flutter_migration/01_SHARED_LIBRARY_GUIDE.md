# Shared Library Migration Guide

**Target:** `libs/shared_frontend`

The shared library is the foundation of the visual identity. It must be compatible with both the Configurator and the future Launcher.

## 1. Package Setup

Create a pure Dart/Flutter package:

```bash
flutter create --template=package shared_frontend
```

## 2. Theme System (Theming)

The current app uses CSS variables. We will map these to a `ThemeExtension` in Flutter to allow for easy light/dark mode switching and consistent usage.

**File:** `lib/theme/app_theme.dart`

```dart
import 'package:flutter/material.dart';

class AppColors extends ThemeExtension<AppColors> {
  final Color bgMain;
  final Color bgSidebar;
  final Color bgCard;
  final Color accent;
  final Color accentGlow;
  final Color textMain;
  final Color textDim;
  // ... add all other colors from style.css

  const AppColors({
    required this.bgMain,
    required this.bgSidebar,
    required this.bgCard,
    required this.accent,
    required this.accentGlow,
    required this.textMain,
    required this.textDim,
  });

  // Define the "Dark" palette (matching current App)
  static const dark = AppColors(
    bgMain: Color(0xFF1E1E24), // Example mapping
    bgSidebar: Color(0xFF121216),
    bgCard: Color(0xFF2A2A35), // approximate
    accent: Color(0xFF00D4FF),
    accentGlow: Color(0x6600D4FF),
    textMain: Colors.white,
    textDim: Color(0xFF8E8E9C),
  );

  @override
  AppColors copyWith({ ... }) { ... } // Implement copyWith

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) { ... } // Implement lerp
}
```

## 3. Atomic Components

### 3.1 ThemedSlider

This component requires a custom `SliderTheme` or a completely custom `RenderBox` paint if the standard slider isn't flexible enough. Given the gradient track and custom thumb, `SliderTheme` is the first choice, but a CustomPainter gives the "Premium" feel.

**Recipe:**
Use `SliderTheme` to customize properties, but since the track has a gradient that follows the value (`--slider-percent`), the standard `Slider` supports `activeTrackColor` but not easily a gradient active track without a custom track shape.

**Recommendation:** Create a `CustomSlider` widget using `GestureDetector` and `CustomPainter` to exactly replicate the CSS gradient look.

**File:** `lib/atoms/themed_slider.dart`

```dart
class ThemedSlider extends StatefulWidget {
  final double value;
  final double min;
  final double max;
  final ValueChanged<double> onChanged;
  final String? label;
  final bool showValue;

  const ThemedSlider({
    super.key, 
    required this.value, 
    required this.onChanged,
    this.min = 0.0,
    this.max = 100.0,
    this.label,
    this.showValue = true,
  });

  @override
  State<ThemedSlider> createState() => _ThemedSliderState();
}

class _ThemedSliderState extends State<ThemedSlider> {
  // Implement Manual Input Logic here (popup or inline text field)
  
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>()!;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null) ...[
           Row(
             mainAxisAlignment: MainAxisAlignment.spaceBetween,
             children: [
               Text(
                 widget.label!.toUpperCase(), 
                 style: TextStyle(
                   fontFamily: 'Outfit', 
                   fontWeight: FontWeight.w800, 
                   fontSize: 10,
                   color: colors.textDim,
                   letterSpacing: 0.5,
                 )
               ),
               if (widget.showValue)
                 _buildValueDisplay(colors),
             ],
           ),
           const SizedBox(height: 6),
        ],
        // The Actual Slider
        Container(
          height: 24,
          child: LayoutBuilder(
            builder: (ctx, constraints) {
              return GestureDetector(
                onHorizontalDragUpdate: (details) => _updateValue(details, constraints.maxWidth),
                onTapDown: (details) => _updateValue(details, constraints.maxWidth),
                child: CustomPaint(
                  size: Size(constraints.maxWidth, 24),
                  painter: _SliderPainter(
                    percent: (widget.value - widget.min) / (widget.max - widget.min),
                    color: colors.accent,
                    bgColor: colors.bgSidebar,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
  // ... implementation details
}
```

### 3.2 Typography

Use `google_fonts`.

```dart
TextTheme(
  bodyMedium: GoogleFonts.outfit(),
  bodySmall: GoogleFonts.outfit(),
  labelSmall: GoogleFonts.jetBrainsMono(), // For values/technical text
)
```

## 4. Icons

Use `flutter_svg` to render assets from `assets/icons` if they are complicated. For standard UI icons (settings, home), prefer `Lucide` icons or Material Symbols that match the aesthetic. The current app uses simple SVG paths. 

**Recommendation:** Create an `AppIcons` class that holds static `SvgPicture` assets or `IconData` constants.
