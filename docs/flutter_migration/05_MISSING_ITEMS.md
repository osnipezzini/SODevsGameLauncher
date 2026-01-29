# Missing Implementation Details

This file tracks every missing piece required for a **Complete** migration.

## 1. Shared Library (`shared_frontend`)

### Atomic Components
- [ ] **ThemedSwitch:** The toggle switch used in Effects tab.
- [ ] **ThemedInput:** Text fields for numeric entry (PID values).
- [ ] **StatusBadge:** The "Connected/Disconnected" indicator pill.
- [ ] **ThemedCheckbox:** Standard checkbox with custom styling.
- [ ] **ThemedDropdown:** Custom select menu for hardware choices.

### Molecules
- [ ] **InputGroup:** A label + input + unit suffix combination.
- [ ] **EffectCard:** The container layout for effect settings.

## 2. Architecture & State (`apps/configurator`)

### Core (Done)
- [x] **HardwareService (Abstract):** Define the methods `getHandshake()`, `pollStatus()`, `updateEffect()`.
- [x] **MockHardwareService:** Fake implementation for UI testing.
- [x] **HardwareState (ChangeNotifier):** The Store that holds `HardwareStatus` and `EffectSettings`.

### Backend Integration
- [ ] **FFI/Bridge:** Implementation of `RustHardwareService` to talk to the actual device (Critical path).

## 3. Features / Tabs

### Monitor Tab
- [ ] **TorqueChart:** Implementation using `fl_chart`.
- [ ] **StatsPanel:** Real-time metrics display.

### Effects Tab
- [ ] **EffectList:** ListView of effects. (Requires `ThemedSwitch`)
- [ ] **EffectSettingsForm:** The dynamic form that renders based on effect type.

### Hardware Tab
- [ ] **MotorSettings:** Encoder resolution, pole pairs forms.
- [ ] **LimitSettings:** Power limit, max torque sliders.

### Inputs Tab
- [ ] **AxisVisualizer:** Real-time bars for axis position.
- [ ] **CalibrationWizard:** Step-by-step logic.

### Other Tabs
- [ ] **ButtonsTab:** Grid view of button states.
- [ ] **PinsTab:** Pin mapping configuration.
- [ ] **LicenseTab:** Serial key input and activation.
- [ ] **Controls:** Save to EEPROM, Reboot, Reset Center buttons in header.

## 4. Testing Strategy (New)
- [ ] **Unit Tests:** `HardwareState` logic tests (Connection flow, data updates).
- [ ] **Widget Tests:** `ThemedSlider` interaction tests.
- [ ] **Integration Tests:** Navigation flow tests.
