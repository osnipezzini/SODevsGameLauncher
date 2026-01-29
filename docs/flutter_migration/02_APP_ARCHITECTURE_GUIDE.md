# App Architecture Guide: Configurator

**Target:** `apps/configurator`

This document details the internal architecture of the new Flutter application.

## 1. Directory Structure (Detail)

```text
lib/
├── core/
│   ├── env.dart              # Environment configuration
│   └── service_locator.dart  # GetIt setup (optional) or inherited widget container
├── features/
│   ├── dashboard/            # "Monitor" tab
│   │   ├── ui/
│   │   └── logic/
│   ├── hardware/             # "Hardware" settings tab
│   └── ...
├── shared/
│   ├── layouts/              # MainScaffold (Sidebar + Content)
│   └── state/                # Global Providers
└── main.dart
```

## 2. Navigation & Layout

The app uses a persistent sidebar. In Flutter, this is best implemented with a `Row` containing a `NavigationRail` (or custom sidebar widget) and an `Expanded` body.

**MainScaffold Widget:**
*   **State:** Holds `selectedIndex`.
*   **Body:** Uses `IndexedStack` to keep all tabs alive (preserving their scrolling state and input fields), OR a `PageView` without scroll physics for instant switching. `IndexedStack` is recommended for this type of "Control Panel" app where you don't want to lose the state of a setting when checking the logs.

```dart
// Simplified Structure
Scaffold(
  body: Row(
    children: [
      CustomSidebar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (idx) => setState(() => _selectedIndex = idx),
      ),
      Expanded(
        child: IndexedStack(
          index: _selectedIndex,
          children: [
             MonitorTab(),
             EffectsTab(),
             // ...
          ],
        ),
      ),
    ],
  ),
)
```

## 3. State Management (Native-First)

We follow the "Native-First" rule.

**Global State:** `HardwareState`
This `ChangeNotifier` acts as the "Store".

```dart
class HardwareState extends ChangeNotifier {
  final HardwareService _service;
  
  bool _isConnected = false;
  HardwareStatus? _status;
  
  // Getters
  bool get isConnected => _isConnected;
  HardwareStatus? get status => _status;

  HardwareState(this._service);

  Future<void> connect() async {
    try {
      final handshake = await _service.getHandshake();
      _isConnected = true;
      _status = handshake.status;
      notifyListeners();
      _startPolling();
    } catch (e) {
      // handle error
    }
  }

  void _startPolling() {
    // Use a Timer or Stream
    Timer.periodic(const Duration(milliseconds: 16), (timer) async {
       if (!_isConnected) { timer.cancel(); return; }
       _status = await _service.pollStatus();
       notifyListeners();
    });
  }
}
```

**Accessing State:**
Wrap the app in `ListenableBuilder` or pass the `HardwareState` instance down via constructor/InheritedWidget.

## 4. Hardware Interface (Repository Pattern)

To ensure the UI is decoupled from the specific communication method (Rust, Mock, Http), we define an abstract interface.

```dart
abstract class HardwareService {
  Future<HandshakeData> getHandshake();
  Future<HardwareStatus> pollStatus();
  Future<void> updateEffect(int index, EffectSettings settings);
  // ...
}
```

**Implementations:**
1.  `MockHardwareService`: For UI development without the device.
2.  `RustHardwareService`: The production implementation.
    *   **Option A (Recommended if backend stays Rust):** Use `flutter_rust_bridge`.
    *   **Option B (Legacy):** If sticking with a Tauri-like IPC, you might need a custom platform channel, but `flutter_rust_bridge` is superior.

## 5. Charting (Monitor Tab)

The "Torque Monitor" requires high-performance charting.
Use `fl_chart` specifically `LineChart`.

*   **Optimization:** The data arrives at 60Hz+. Standard `LineChart` might handle it, but ensure you limit the number of points (e.g., keep last 300 points).
*   **Visuals:** Use `LineChartData` with `noData` check. Use `Gradient` for the line color to match the premium aesthetic.

## 6. Migration Checklist

- [ ] Initialize Flutter App.
- [ ] Copy Assets (Images/Icons).
- [ ] Implement `AppColors` theme extension.
- [ ] Create `CustomSidebar`.
- [ ] Implement `HardwareState` class.
- [ ] Port `MonitorTab` UI.
- [ ] Port `EffectsTab` UI.
- [ ] ... and so on.
