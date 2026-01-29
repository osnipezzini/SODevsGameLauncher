import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../shared/widgets/toast/custom_toast.dart';
import '../../shared/state/settings_state.dart';

class ToastService {
  OverlayEntry? _overlayEntry;
  Timer? _timer;

  void showToast(
    BuildContext context,
    String message, {
    IconData? icon,
    Color? accentColor,
  }) {
    // Remove existing toast if any
    _removeToast();

    final overlay = Overlay.of(context);
    final settings = context.read<SettingsState>(); // Needs provider context

    _overlayEntry = OverlayEntry(
      builder: (context) {
        // We re-read settings here to ensure we have the latest position/margin if it changed
        // However, OverlayEntry context might be tricky. Closures capture variables.
        // It's safer to pass the configured values or read from a global/provided state if the overlay is a child of the provider.
        // Since we are showing it from a context that has the provider, we can probably safely read it.

        // Actually, Overlay is usually high up. But if 'context' passed to showToast is under Provider, we can read values there.
        // Let's rely on the passed context to read settings once, or assume simple usage.

        // Positioning logic
        double? top;
        double? bottom;
        double? left;
        double? right;

        final margin = settings.toastMargin;
        final position =
            settings.toastPosition; // 'top-right', 'bottom-right', etc.

        if (position.contains('top')) {
          top = margin;
        } else {
          bottom = margin;
        }

        if (position.contains('left')) {
          left = margin;
        } else {
          right = margin;
        }

        return Positioned(
          top: top,
          bottom: bottom,
          left: left,
          right: right,
          child: SafeArea(
            child: Align(
              alignment: _getAlignment(position),
              child: CustomToast(
                message: message,
                icon: icon,
                accentColor: accentColor,
              ),
            ),
          ),
        );
      },
    );

    overlay.insert(_overlayEntry!);

    _timer = Timer(const Duration(seconds: 3), () {
      _removeToast();
    });
  }

  void _removeToast() {
    _timer?.cancel();
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  Alignment _getAlignment(String position) {
    if (position == 'top-left') return Alignment.topLeft;
    if (position == 'top-right') return Alignment.topRight;
    if (position == 'bottom-left') return Alignment.bottomLeft;
    return Alignment.bottomRight;
  }
}
