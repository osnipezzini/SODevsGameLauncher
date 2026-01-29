// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get monitorTorqueTitle => 'Torque Monitor';

  @override
  String get monitorOrientationVertical => 'Vertical';

  @override
  String get monitorOrientationHorizontal => 'Horizontal';

  @override
  String get monitorExpand => 'Expand';

  @override
  String get monitorCollapse => 'Collapse';

  @override
  String get monitorPopout => 'Popout';

  @override
  String get monitorTorqueHorizontal => 'Torque (Horizontal)';

  @override
  String get monitorTorqueVertical => 'Torque (Vertical)';

  @override
  String get labelsFfbActive => 'Enable Force Feedback';

  @override
  String get statusConnected => 'CONNECTED';

  @override
  String get statusDisconnected => 'DISCONNECTED';

  @override
  String get statusLabel => 'Status';

  @override
  String get realtimeData => 'REALTIME DATA';

  @override
  String get monitorTodo => 'Todo: Analog Monitor & Buttons';

  @override
  String get monitorAnalog => 'Analog Inputs';

  @override
  String get monitorButtons => 'Buttons';

  @override
  String get tabsMonitor => 'Monitor';

  @override
  String get tabsEffects => 'Effects';

  @override
  String get tabsHardware => 'Hardware';

  @override
  String get tabsProtocol => 'Protocol';

  @override
  String get tabsPins => 'Pins';

  @override
  String get tabsButtons => 'Buttons';

  @override
  String get tabsInputs => 'Inputs';

  @override
  String get tabsLicense => 'License';

  @override
  String get tabsTools => 'Tools';

  @override
  String get tabsLogs => 'Logs';

  @override
  String get tabsSettings => 'Settings';

  @override
  String get groupGeneral => 'General';

  @override
  String get groupSoftStop => 'Soft Stop';

  @override
  String get groupDampening => 'Dampening';

  @override
  String get groupDirectX => 'DirectX';

  @override
  String get groupPower => 'Power';

  @override
  String get groupAdvanced => 'Advanced';

  @override
  String get effectMotionRange => 'Motion Range';

  @override
  String get effectTotalStrength => 'Total Strength';

  @override
  String get effectSoftStopStrength => 'Soft Stop Strength';

  @override
  String get effectSoftStopRange => 'Soft Stop Range';

  @override
  String get effectSoftStopDampening => 'Soft Stop Dampening';

  @override
  String get effectIntegratedSpring => 'Integrated Spring';

  @override
  String get effectStaticDampening => 'Static Dampening';

  @override
  String get effectDynamicDampening => 'Dynamic Dampening';

  @override
  String get effectDxConstant => 'DirectX Constant';

  @override
  String get effectDxPeriodic => 'DirectX Periodic';

  @override
  String get effectDxSpring => 'DirectX Spring';

  @override
  String get effectInvertForce => 'Invert Game Force';

  @override
  String get hwPolePairs => 'Pole Pairs';

  @override
  String get hwEncoderDir => 'Invert Encoder Direction';

  @override
  String get hwForceDir => 'Invert Force Direction';

  @override
  String get hwDebugTorque => 'Enable Debug Torque';

  @override
  String get hwCalibrationSpeed => 'Calibration Speed';

  @override
  String get hwCalibrationMagnitude => 'Calibration Magnitude';

  @override
  String get hwPGain => 'Proportional Gain (P)';

  @override
  String get hwIGain => 'Integral Gain (I)';

  @override
  String get hwPositionSmoothing => 'Position Smoothing';

  @override
  String get hwSpeedBuffer => 'Speed Buffer Size';

  @override
  String get groupPID => 'PID Controller';

  @override
  String get groupPIDDesc => 'Advanced motor control loop tuning.';

  @override
  String get groupMotor => 'Motor & Power';

  @override
  String get hwAdvanced => 'Precision & Filtering';

  @override
  String get hwPowerLimit => 'Power Limit';

  @override
  String get hwBrakingLimit => 'Braking Limit';

  @override
  String get hwAmplifierGain => 'Amplifier Gain';

  @override
  String get hwEncoderCpr => 'Encoder CPR';

  @override
  String get hwMechConfig => 'Mechanical Setup';

  @override
  String get hwCalibration => 'Calibration';

  @override
  String get save => 'SAVE';

  @override
  String get reboot => 'REBOOT';

  @override
  String get resetCenter => 'RESET CENTER';

  @override
  String get groupExtension => 'Extension Mode';

  @override
  String get groupSPI => 'SPI Configuration';

  @override
  String get settingsExtMode => 'Secondary Peripheral';

  @override
  String get settingsSpiMode => 'SPI Mode';

  @override
  String get settingsSpiLatch => 'CS/Latch Mode';

  @override
  String get settingsSpiLatchDelay => 'Latch Delay';

  @override
  String get settingsSpiPulse => 'Clock Pulse Length';

  @override
  String get modeNone => 'Standalone (Direct)';

  @override
  String get modeSpiCustom => 'SPI Custom / General';

  @override
  String get modeSpi3xCD4021 => 'SPI 3x CD4021 (TM Style)';

  @override
  String get modeSpi3xSN74HC165 => 'SPI 3x SN74HC165';

  @override
  String get modeSpiTmStyle => 'SPI TM Style';

  @override
  String get modeSpiVPC => 'Virpil / VPC Grip SPI';

  @override
  String get protocolDescTitle => 'Description';

  @override
  String get protocolCompatTitle => 'Compatibility';

  @override
  String get protocolConfigTitle => 'Configuration';

  @override
  String get protocolTipsTitle => 'Tips';

  @override
  String get protocolDescNone =>
      'Stand-alone mode. All inputs come directly from the main pins.';

  @override
  String get protocolCompatNone => 'Compatible with standard direct inputs.';

  @override
  String get protocolTipsNone =>
      'Use high quality shielded cables for better performance.';

  @override
  String get protocolDescVpc =>
      'Emulates a Virpil Alpha/WarBRD grip. Connects via SPI to an external MCU.';

  @override
  String get protocolTipsVpc =>
      'Make sure to connect MISO, CLK and CS pins correctly.';

  @override
  String get protocolCompatVpc =>
      'Compatible with VPC/Virpil protocol. Supports up to 128 buttons and 8 axes.';

  @override
  String get btnLabel => 'Button';

  @override
  String get btnModeNone => 'None';

  @override
  String get btnModeNormal => 'Normal';

  @override
  String get btnModeInverted => 'Inverted';

  @override
  String get btnModePulse => 'Pulse';

  @override
  String get pinLabel => 'Pin';

  @override
  String get pinModeNone => 'None';

  @override
  String get pinModeGPIO => 'Digital Input (GPIO)';

  @override
  String get pinModeAnalog => 'Analog Input (ADC)';

  @override
  String get pinModeSpiCs => 'SPI Chip Select (CS)';

  @override
  String get pinModeSpiSck => 'SPI Clock (SCK)';

  @override
  String get pinModeSpiMiso => 'SPI MISO';

  @override
  String get pinModeEnableEffects => 'Enable Effects Input';

  @override
  String get pinModeCenterReset => 'Reset Center Input';

  @override
  String get pinModeBrakingPwm => 'Braking PWM Output';

  @override
  String get pinModeEffectLed => 'Effect LED Support';

  @override
  String get pinModeReboot => 'Reboot Input';

  @override
  String get spiMode0 => 'Mode 0';

  @override
  String get spiMode1 => 'Mode 1';

  @override
  String get spiMode2 => 'Mode 2';

  @override
  String get spiMode3 => 'Mode 3';

  @override
  String get spiLatchUp => 'Latch UP';

  @override
  String get spiLatchDown => 'Latch DOWN';

  @override
  String get toolsFfbDiagnostics => 'FFB Diagnostics';

  @override
  String get toolsFfbDesc =>
      'Test Force Feedback effects directly from the hardware.';

  @override
  String get toolsConstantForce => 'Constant Force';

  @override
  String get toolsSineWave => 'Sine Wave';

  @override
  String get toolsDampingEffect => 'Damping Effect';

  @override
  String get toolsStopAll => 'STOP ALL';

  @override
  String get toolsMaintenance => 'Maintenance';

  @override
  String get toolsMaintenanceDesc => 'Hardware operations and factory reset.';

  @override
  String get toolsRecalibrate => 'Recalibrate Center';

  @override
  String get toolsEnterDfu => 'Enter Bootloader (DFU)';

  @override
  String get toolsFactoryReset => 'Factory Reset';

  @override
  String get toolsMappingService => 'Auto-Input Mapping Service';

  @override
  String get toolsMappingDesc =>
      'Enable the keyboard and button emulation background service.';

  @override
  String get statusServiceActive => 'Service Active';

  @override
  String get statusServiceInactive => 'Service Inactive';

  @override
  String get startService => 'START SERVICE';

  @override
  String get stopService => 'STOP SERVICE';

  @override
  String get settingsUI => 'User Interface';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsUIFont => 'UI Font Family';

  @override
  String get settingsFontSize => 'Font Size';

  @override
  String get settingsAccentColor => 'Accent Color';

  @override
  String get settingsNotifications => 'Toasts & Notifications';

  @override
  String get settingsToastPosition => 'Toast Position';

  @override
  String get settingsToastPositionTopRight => 'Top Right';

  @override
  String get settingsToastPositionBottomRight => 'Bottom Right';

  @override
  String get settingsToastPositionTopLeft => 'Top Left';

  @override
  String get settingsToastPositionBottomLeft => 'Bottom Left';

  @override
  String get settingsToastMargin => 'Toast Margin';

  @override
  String get settingsAdvanced => 'Advanced Settings';

  @override
  String get settingsMinLogLevel => 'Minimum Log Level';

  @override
  String get settingsMinLogLevelDesc => 'Controls how many logs are captured.';

  @override
  String get settingsDebugMode => 'Debug Mode';

  @override
  String get settingsDebugDesc => 'Enable additional diagnostics UI.';

  @override
  String get appInfo => 'Application Info';

  @override
  String get settingsVersion => 'App Version';

  @override
  String get settingsBuildDate => 'Build Date';

  @override
  String get appDeveloper => 'Developer';

  @override
  String get appContact => 'Contact';

  @override
  String get labelsAutoScroll => 'Auto-scroll';

  @override
  String get buttonsClear => 'Clear';

  @override
  String get buttonsExport => 'Export';

  @override
  String get licenseInfo => 'License Information';

  @override
  String get licenseDeviceId => 'Device ID';

  @override
  String get licenseSerialKey => 'Serial Key';

  @override
  String get licenseActivation => 'Activation';

  @override
  String get licenseSerialPlaceholder => 'Enter Serial Key';

  @override
  String get licenseSerialPlaceholderDesc =>
      'Enter your serial key to unlock full features.';

  @override
  String get statusActivated => 'Activated';

  @override
  String get statusTrial => 'Trial / Evaluation';

  @override
  String get buttonsActivate => 'ACTIVATE';

  @override
  String get buttonsImport => 'IMPORT FILE';

  @override
  String get testToastMessage => 'This is a test notification! 🎉';

  @override
  String get buttonsTestToast => 'TEST TOAST';

  @override
  String get helpMotionRange =>
      'Range of motion where device reports value change. Corresponds to ENCODER range.';

  @override
  String get helpTotalStrength =>
      'Global Strength: Defines the maximum output power of all effects.';

  @override
  String get helpStaticDampening =>
      'Adds dampening force in normal range of motion. Tries to resist movement.';

  @override
  String get helpDynamicDampening =>
      'Additional dampening force in normal range. Depends on complex rules.';

  @override
  String get helpPowerLimit =>
      'Controls overall device power. Depends on PSU power and motor heating.';

  @override
  String get helpBrakingLimit =>
      'Dissipating excess voltage on braking resistor prevents PSU shutdown.';

  @override
  String get helpPolePairs =>
      'Number of motor pole pairs (magnets ÷ 2). Hoverboard motors usually have 15.';

  @override
  String get helpAmplifierGain =>
      'Sensitivity adjustment for the motor driver.';

  @override
  String get helpPGain =>
      'Proportional (P): Defines how fast the motor reacts to position error.';

  @override
  String get helpIGain => 'Integral gain to limit steady-state error.';

  @override
  String get helpEncoderDir => 'Inverts the motor encoder reading.';

  @override
  String get helpForceDir => 'Inverts the output force direction.';

  @override
  String get helpDebugTorque =>
      'Sends raw torque values to logs for debugging.';

  @override
  String get helpCalibrationSpeed => 'Movement speed during calibration.';

  @override
  String get helpCalibrationMagnitude =>
      'Power with which starting calibration sequence performs.';

  @override
  String get helpEncoderCpr => 'Counts Per Revolution (CPR) of the encoder.';

  @override
  String get helpSpeedBuffer =>
      'Size of the buffer used to smooth speed calculation.';

  @override
  String get helpPositionSmoothing =>
      'Smoothing factor for position signal (0-255).';

  @override
  String get axisRawValue => 'Raw Value';

  @override
  String get axisMin => 'Min';

  @override
  String get axisMax => 'Max';

  @override
  String get axisInvert => 'Invert';

  @override
  String get axisSmoothing => 'Smoothing';

  @override
  String get axisEditMapping => 'Edit Mapping';

  @override
  String get helpAxisMin => 'Minimum value detected for this axis.';

  @override
  String get helpAxisMax => 'Maximum value detected for this axis.';

  @override
  String get helpAxisSmoothing => 'Smoothing factor for the analog signal.';

  @override
  String get helpAxisInvert => 'Invert the axis direction.';

  @override
  String get helpEffectMotionRange => 'Range of motion for the effects loop.';

  @override
  String get helpEffectTotalStrength => 'Master gain for all effects.';

  @override
  String get helpEffectSoftStopStrength =>
      'Force applied when reaching the soft stop limit.';

  @override
  String get helpEffectSoftStopRange =>
      'Degrees before the limit where the soft stop begins.';

  @override
  String get helpEffectSoftStopDampening =>
      'Dampening applied during soft stop.';

  @override
  String get helpEffectIntegratedSpring => 'Constant centering spring force.';

  @override
  String get helpEffectStaticDampening =>
      'Resistance to movement based on speed.';

  @override
  String get helpEffectDynamicDampening =>
      'Resistance that scales with other effects.';

  @override
  String get helpEffectDxConstant =>
      'Strength of DirectX Constant Force effects.';

  @override
  String get helpEffectDxPeriodic => 'Strength of DirectX Periodic effects.';

  @override
  String get helpEffectDxSpring => 'Strength of DirectX Spring effects.';

  @override
  String get helpEffectInvertForce =>
      'Invert the direction of game-generated forces.';

  @override
  String get helpToolsFfb =>
      'Test individual FFB effects. Sliders reset to 0 upon release.';

  @override
  String get helpToolsMaintenance =>
      'DANGER: These operations can restart or wipe your settings.';

  @override
  String get helpToolsMapping =>
      'Background service to map hardware inputs to virtual keyboard/buttons.';
}
