import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('pt'),
  ];

  /// Title for the torque monitoring section
  ///
  /// In en, this message translates to:
  /// **'Torque Monitor'**
  String get monitorTorqueTitle;

  /// Label for vertical orientation option
  ///
  /// In en, this message translates to:
  /// **'Vertical'**
  String get monitorOrientationVertical;

  /// Label for horizontal orientation option
  ///
  /// In en, this message translates to:
  /// **'Horizontal'**
  String get monitorOrientationHorizontal;

  /// Tooltip for expanding the monitor
  ///
  /// In en, this message translates to:
  /// **'Expand'**
  String get monitorExpand;

  /// Tooltip for collapsing the monitor
  ///
  /// In en, this message translates to:
  /// **'Collapse'**
  String get monitorCollapse;

  /// Tooltip for popping out the monitor window
  ///
  /// In en, this message translates to:
  /// **'Popout'**
  String get monitorPopout;

  /// Label for horizontal torque graph
  ///
  /// In en, this message translates to:
  /// **'Torque (Horizontal)'**
  String get monitorTorqueHorizontal;

  /// Label for vertical torque graph
  ///
  /// In en, this message translates to:
  /// **'Torque (Vertical)'**
  String get monitorTorqueVertical;

  /// Label for FFB enable switch
  ///
  /// In en, this message translates to:
  /// **'Enable Force Feedback'**
  String get labelsFfbActive;

  /// Status text when device is connected
  ///
  /// In en, this message translates to:
  /// **'CONNECTED'**
  String get statusConnected;

  /// Status text when device is disconnected
  ///
  /// In en, this message translates to:
  /// **'DISCONNECTED'**
  String get statusDisconnected;

  /// Label for connection status
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get statusLabel;

  /// Section header for realtime data
  ///
  /// In en, this message translates to:
  /// **'REALTIME DATA'**
  String get realtimeData;

  /// Placeholder text for unimplemented features
  ///
  /// In en, this message translates to:
  /// **'Todo: Analog Monitor & Buttons'**
  String get monitorTodo;

  /// Title for analog inputs monitor
  ///
  /// In en, this message translates to:
  /// **'Analog Inputs'**
  String get monitorAnalog;

  /// Title for buttons monitor
  ///
  /// In en, this message translates to:
  /// **'Buttons'**
  String get monitorButtons;

  /// Name of the Monitor tab
  ///
  /// In en, this message translates to:
  /// **'Monitor'**
  String get tabsMonitor;

  /// Name of the Effects tab
  ///
  /// In en, this message translates to:
  /// **'Effects'**
  String get tabsEffects;

  /// Name of the Hardware tab
  ///
  /// In en, this message translates to:
  /// **'Hardware'**
  String get tabsHardware;

  /// Name of the Protocol tab
  ///
  /// In en, this message translates to:
  /// **'Protocol'**
  String get tabsProtocol;

  /// Name of the Pins tab
  ///
  /// In en, this message translates to:
  /// **'Pins'**
  String get tabsPins;

  /// Name of the Buttons tab
  ///
  /// In en, this message translates to:
  /// **'Buttons'**
  String get tabsButtons;

  /// Name of the Inputs tab
  ///
  /// In en, this message translates to:
  /// **'Inputs'**
  String get tabsInputs;

  /// Name of the License tab
  ///
  /// In en, this message translates to:
  /// **'License'**
  String get tabsLicense;

  /// Name of the Tools tab
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get tabsTools;

  /// Name of the Logs tab
  ///
  /// In en, this message translates to:
  /// **'Logs'**
  String get tabsLogs;

  /// Name of the Settings tab
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get tabsSettings;

  /// Title for general settings group
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get groupGeneral;

  /// Title for soft stop settings group
  ///
  /// In en, this message translates to:
  /// **'Soft Stop'**
  String get groupSoftStop;

  /// Title for dampening settings group
  ///
  /// In en, this message translates to:
  /// **'Dampening'**
  String get groupDampening;

  /// Title for DirectX settings group
  ///
  /// In en, this message translates to:
  /// **'DirectX'**
  String get groupDirectX;

  /// Title for power settings group
  ///
  /// In en, this message translates to:
  /// **'Power'**
  String get groupPower;

  /// Title for advanced settings group
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get groupAdvanced;

  /// Label for motion range slider
  ///
  /// In en, this message translates to:
  /// **'Motion Range'**
  String get effectMotionRange;

  /// Label for total strength slider
  ///
  /// In en, this message translates to:
  /// **'Total Strength'**
  String get effectTotalStrength;

  /// Label for soft stop strength slider
  ///
  /// In en, this message translates to:
  /// **'Soft Stop Strength'**
  String get effectSoftStopStrength;

  /// Label for soft stop range slider
  ///
  /// In en, this message translates to:
  /// **'Soft Stop Range'**
  String get effectSoftStopRange;

  /// Label for soft stop dampening slider
  ///
  /// In en, this message translates to:
  /// **'Soft Stop Dampening'**
  String get effectSoftStopDampening;

  /// Label for integrated spring slider
  ///
  /// In en, this message translates to:
  /// **'Integrated Spring'**
  String get effectIntegratedSpring;

  /// Label for static dampening slider
  ///
  /// In en, this message translates to:
  /// **'Static Dampening'**
  String get effectStaticDampening;

  /// Label for dynamic dampening slider
  ///
  /// In en, this message translates to:
  /// **'Dynamic Dampening'**
  String get effectDynamicDampening;

  /// Label for DirectX constant force slider
  ///
  /// In en, this message translates to:
  /// **'DirectX Constant'**
  String get effectDxConstant;

  /// Label for DirectX periodic force slider
  ///
  /// In en, this message translates to:
  /// **'DirectX Periodic'**
  String get effectDxPeriodic;

  /// Label for DirectX spring force slider
  ///
  /// In en, this message translates to:
  /// **'DirectX Spring'**
  String get effectDxSpring;

  /// Label for invert force switch
  ///
  /// In en, this message translates to:
  /// **'Invert Game Force'**
  String get effectInvertForce;

  /// Label for pole pairs slider
  ///
  /// In en, this message translates to:
  /// **'Pole Pairs'**
  String get hwPolePairs;

  /// Label for invert encoder direction switch
  ///
  /// In en, this message translates to:
  /// **'Invert Encoder Direction'**
  String get hwEncoderDir;

  /// Label for invert force direction switch
  ///
  /// In en, this message translates to:
  /// **'Invert Force Direction'**
  String get hwForceDir;

  /// Label for debug torque switch
  ///
  /// In en, this message translates to:
  /// **'Enable Debug Torque'**
  String get hwDebugTorque;

  /// Label for calibration speed slider
  ///
  /// In en, this message translates to:
  /// **'Calibration Speed'**
  String get hwCalibrationSpeed;

  /// Label for calibration magnitude slider
  ///
  /// In en, this message translates to:
  /// **'Calibration Magnitude'**
  String get hwCalibrationMagnitude;

  /// Label for P gain slider
  ///
  /// In en, this message translates to:
  /// **'Proportional Gain (P)'**
  String get hwPGain;

  /// Label for I gain slider
  ///
  /// In en, this message translates to:
  /// **'Integral Gain (I)'**
  String get hwIGain;

  /// Label for position smoothing slider
  ///
  /// In en, this message translates to:
  /// **'Position Smoothing'**
  String get hwPositionSmoothing;

  /// Label for speed buffer size slider
  ///
  /// In en, this message translates to:
  /// **'Speed Buffer Size'**
  String get hwSpeedBuffer;

  /// Title for PID controller group
  ///
  /// In en, this message translates to:
  /// **'PID Controller'**
  String get groupPID;

  /// Description for PID controller group
  ///
  /// In en, this message translates to:
  /// **'Advanced motor control loop tuning.'**
  String get groupPIDDesc;

  /// Title for motor and power group
  ///
  /// In en, this message translates to:
  /// **'Motor & Power'**
  String get groupMotor;

  /// Title for precision and filtering group
  ///
  /// In en, this message translates to:
  /// **'Precision & Filtering'**
  String get hwAdvanced;

  /// Label for power limit slider
  ///
  /// In en, this message translates to:
  /// **'Power Limit'**
  String get hwPowerLimit;

  /// Label for braking limit slider
  ///
  /// In en, this message translates to:
  /// **'Braking Limit'**
  String get hwBrakingLimit;

  /// Label for amplifier gain slider
  ///
  /// In en, this message translates to:
  /// **'Amplifier Gain'**
  String get hwAmplifierGain;

  /// Label for encoder CPR slider
  ///
  /// In en, this message translates to:
  /// **'Encoder CPR'**
  String get hwEncoderCpr;

  /// Title for mechanical setup group
  ///
  /// In en, this message translates to:
  /// **'Mechanical Setup'**
  String get hwMechConfig;

  /// Title for calibration group
  ///
  /// In en, this message translates to:
  /// **'Calibration'**
  String get hwCalibration;

  /// Button label for save
  ///
  /// In en, this message translates to:
  /// **'SAVE'**
  String get save;

  /// Button label for reboot
  ///
  /// In en, this message translates to:
  /// **'REBOOT'**
  String get reboot;

  /// Button label for reset center
  ///
  /// In en, this message translates to:
  /// **'RESET CENTER'**
  String get resetCenter;

  /// Title for extension mode group
  ///
  /// In en, this message translates to:
  /// **'Extension Mode'**
  String get groupExtension;

  /// Title for SPI configuration group
  ///
  /// In en, this message translates to:
  /// **'SPI Configuration'**
  String get groupSPI;

  /// Label for extension mode selector
  ///
  /// In en, this message translates to:
  /// **'Secondary Peripheral'**
  String get settingsExtMode;

  /// Label for SPI mode selector
  ///
  /// In en, this message translates to:
  /// **'SPI Mode'**
  String get settingsSpiMode;

  /// Label for SPI latch mode selector
  ///
  /// In en, this message translates to:
  /// **'CS/Latch Mode'**
  String get settingsSpiLatch;

  /// Label for latch delay slider
  ///
  /// In en, this message translates to:
  /// **'Latch Delay'**
  String get settingsSpiLatchDelay;

  /// Label for clock pulse length slider
  ///
  /// In en, this message translates to:
  /// **'Clock Pulse Length'**
  String get settingsSpiPulse;

  /// Option for standalone mode
  ///
  /// In en, this message translates to:
  /// **'Standalone (Direct)'**
  String get modeNone;

  /// Option for SPI custom mode
  ///
  /// In en, this message translates to:
  /// **'SPI Custom / General'**
  String get modeSpiCustom;

  /// Option for SPI CD4021 mode
  ///
  /// In en, this message translates to:
  /// **'SPI 3x CD4021 (TM Style)'**
  String get modeSpi3xCD4021;

  /// Option for SPI SN74HC165 mode
  ///
  /// In en, this message translates to:
  /// **'SPI 3x SN74HC165'**
  String get modeSpi3xSN74HC165;

  /// Option for SPI TM Style mode
  ///
  /// In en, this message translates to:
  /// **'SPI TM Style'**
  String get modeSpiTmStyle;

  /// Option for SPI VPC mode
  ///
  /// In en, this message translates to:
  /// **'Virpil / VPC Grip SPI'**
  String get modeSpiVPC;

  /// Title for protocol description
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get protocolDescTitle;

  /// Title for protocol compatibility
  ///
  /// In en, this message translates to:
  /// **'Compatibility'**
  String get protocolCompatTitle;

  /// Title for protocol configuration
  ///
  /// In en, this message translates to:
  /// **'Configuration'**
  String get protocolConfigTitle;

  /// Title for protocol tips
  ///
  /// In en, this message translates to:
  /// **'Tips'**
  String get protocolTipsTitle;

  /// Description for standalone mode
  ///
  /// In en, this message translates to:
  /// **'Stand-alone mode. All inputs come directly from the main pins.'**
  String get protocolDescNone;

  /// Compatibility info for standalone mode
  ///
  /// In en, this message translates to:
  /// **'Compatible with standard direct inputs.'**
  String get protocolCompatNone;

  /// Tips for standalone mode
  ///
  /// In en, this message translates to:
  /// **'Use high quality shielded cables for better performance.'**
  String get protocolTipsNone;

  /// Description for VPC mode
  ///
  /// In en, this message translates to:
  /// **'Emulates a Virpil Alpha/WarBRD grip. Connects via SPI to an external MCU.'**
  String get protocolDescVpc;

  /// Tips for VPC mode
  ///
  /// In en, this message translates to:
  /// **'Make sure to connect MISO, CLK and CS pins correctly.'**
  String get protocolTipsVpc;

  /// Compatibility info for VPC mode
  ///
  /// In en, this message translates to:
  /// **'Compatible with VPC/Virpil protocol. Supports up to 128 buttons and 8 axes.'**
  String get protocolCompatVpc;

  /// Label prefix for buttons
  ///
  /// In en, this message translates to:
  /// **'Button'**
  String get btnLabel;

  /// Button mode none
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get btnModeNone;

  /// Button mode normal
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get btnModeNormal;

  /// Button mode inverted
  ///
  /// In en, this message translates to:
  /// **'Inverted'**
  String get btnModeInverted;

  /// Button mode pulse
  ///
  /// In en, this message translates to:
  /// **'Pulse'**
  String get btnModePulse;

  /// Label prefix for pins
  ///
  /// In en, this message translates to:
  /// **'Pin'**
  String get pinLabel;

  /// Pin mode none
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get pinModeNone;

  /// Pin mode GPIO
  ///
  /// In en, this message translates to:
  /// **'Digital Input (GPIO)'**
  String get pinModeGPIO;

  /// Pin mode ADC
  ///
  /// In en, this message translates to:
  /// **'Analog Input (ADC)'**
  String get pinModeAnalog;

  /// Pin mode SPI CS
  ///
  /// In en, this message translates to:
  /// **'SPI Chip Select (CS)'**
  String get pinModeSpiCs;

  /// Pin mode SPI SCK
  ///
  /// In en, this message translates to:
  /// **'SPI Clock (SCK)'**
  String get pinModeSpiSck;

  /// Pin mode SPI MISO
  ///
  /// In en, this message translates to:
  /// **'SPI MISO'**
  String get pinModeSpiMiso;

  /// Pin mode enable effects
  ///
  /// In en, this message translates to:
  /// **'Enable Effects Input'**
  String get pinModeEnableEffects;

  /// Pin mode reset center
  ///
  /// In en, this message translates to:
  /// **'Reset Center Input'**
  String get pinModeCenterReset;

  /// Pin mode braking PWM
  ///
  /// In en, this message translates to:
  /// **'Braking PWM Output'**
  String get pinModeBrakingPwm;

  /// Pin mode effect LED
  ///
  /// In en, this message translates to:
  /// **'Effect LED Support'**
  String get pinModeEffectLed;

  /// Pin mode reboot
  ///
  /// In en, this message translates to:
  /// **'Reboot Input'**
  String get pinModeReboot;

  /// SPI mode 0 option
  ///
  /// In en, this message translates to:
  /// **'Mode 0'**
  String get spiMode0;

  /// SPI mode 1 option
  ///
  /// In en, this message translates to:
  /// **'Mode 1'**
  String get spiMode1;

  /// SPI mode 2 option
  ///
  /// In en, this message translates to:
  /// **'Mode 2'**
  String get spiMode2;

  /// SPI mode 3 option
  ///
  /// In en, this message translates to:
  /// **'Mode 3'**
  String get spiMode3;

  /// SPI latch up option
  ///
  /// In en, this message translates to:
  /// **'Latch UP'**
  String get spiLatchUp;

  /// SPI latch down option
  ///
  /// In en, this message translates to:
  /// **'Latch DOWN'**
  String get spiLatchDown;

  /// Title for FFB diagnostics tool
  ///
  /// In en, this message translates to:
  /// **'FFB Diagnostics'**
  String get toolsFfbDiagnostics;

  /// Description for FFB diagnostics
  ///
  /// In en, this message translates to:
  /// **'Test Force Feedback effects directly from the hardware.'**
  String get toolsFfbDesc;

  /// Label for constant force test
  ///
  /// In en, this message translates to:
  /// **'Constant Force'**
  String get toolsConstantForce;

  /// Label for sine wave test
  ///
  /// In en, this message translates to:
  /// **'Sine Wave'**
  String get toolsSineWave;

  /// Label for damping effect test
  ///
  /// In en, this message translates to:
  /// **'Damping Effect'**
  String get toolsDampingEffect;

  /// Button label to stop all effects
  ///
  /// In en, this message translates to:
  /// **'STOP ALL'**
  String get toolsStopAll;

  /// Title for maintenance tool
  ///
  /// In en, this message translates to:
  /// **'Maintenance'**
  String get toolsMaintenance;

  /// Description for maintenance tool
  ///
  /// In en, this message translates to:
  /// **'Hardware operations and factory reset.'**
  String get toolsMaintenanceDesc;

  /// Button label to recalibrate
  ///
  /// In en, this message translates to:
  /// **'Recalibrate Center'**
  String get toolsRecalibrate;

  /// Button label to enter DFU
  ///
  /// In en, this message translates to:
  /// **'Enter Bootloader (DFU)'**
  String get toolsEnterDfu;

  /// Button label for factory reset
  ///
  /// In en, this message translates to:
  /// **'Factory Reset'**
  String get toolsFactoryReset;

  /// Title for mapping service tool
  ///
  /// In en, this message translates to:
  /// **'Auto-Input Mapping Service'**
  String get toolsMappingService;

  /// Description for mapping service tool
  ///
  /// In en, this message translates to:
  /// **'Enable the keyboard and button emulation background service.'**
  String get toolsMappingDesc;

  /// Status text when service is active
  ///
  /// In en, this message translates to:
  /// **'Service Active'**
  String get statusServiceActive;

  /// Status text when service is inactive
  ///
  /// In en, this message translates to:
  /// **'Service Inactive'**
  String get statusServiceInactive;

  /// Button label to start service
  ///
  /// In en, this message translates to:
  /// **'START SERVICE'**
  String get startService;

  /// Button label to stop service
  ///
  /// In en, this message translates to:
  /// **'STOP SERVICE'**
  String get stopService;

  /// Title for UI settings
  ///
  /// In en, this message translates to:
  /// **'User Interface'**
  String get settingsUI;

  /// Label for language setting
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// Label for font family setting
  ///
  /// In en, this message translates to:
  /// **'UI Font Family'**
  String get settingsUIFont;

  /// Label for font size setting
  ///
  /// In en, this message translates to:
  /// **'Font Size'**
  String get settingsFontSize;

  /// Label for accent color setting
  ///
  /// In en, this message translates to:
  /// **'Accent Color'**
  String get settingsAccentColor;

  /// Title for notifications settings
  ///
  /// In en, this message translates to:
  /// **'Toasts & Notifications'**
  String get settingsNotifications;

  /// Label for toast position setting
  ///
  /// In en, this message translates to:
  /// **'Toast Position'**
  String get settingsToastPosition;

  /// Option for top right toast
  ///
  /// In en, this message translates to:
  /// **'Top Right'**
  String get settingsToastPositionTopRight;

  /// Option for bottom right toast
  ///
  /// In en, this message translates to:
  /// **'Bottom Right'**
  String get settingsToastPositionBottomRight;

  /// Option for top left toast
  ///
  /// In en, this message translates to:
  /// **'Top Left'**
  String get settingsToastPositionTopLeft;

  /// Option for bottom left toast
  ///
  /// In en, this message translates to:
  /// **'Bottom Left'**
  String get settingsToastPositionBottomLeft;

  /// Label for toast margin setting
  ///
  /// In en, this message translates to:
  /// **'Toast Margin'**
  String get settingsToastMargin;

  /// Title for advanced settings
  ///
  /// In en, this message translates to:
  /// **'Advanced Settings'**
  String get settingsAdvanced;

  /// Label for log level setting
  ///
  /// In en, this message translates to:
  /// **'Minimum Log Level'**
  String get settingsMinLogLevel;

  /// Description for log level setting
  ///
  /// In en, this message translates to:
  /// **'Controls how many logs are captured.'**
  String get settingsMinLogLevelDesc;

  /// Label for debug mode switch
  ///
  /// In en, this message translates to:
  /// **'Debug Mode'**
  String get settingsDebugMode;

  /// Description for debug mode
  ///
  /// In en, this message translates to:
  /// **'Enable additional diagnostics UI.'**
  String get settingsDebugDesc;

  /// Title for app info section
  ///
  /// In en, this message translates to:
  /// **'Application Info'**
  String get appInfo;

  /// Label for app version
  ///
  /// In en, this message translates to:
  /// **'App Version'**
  String get settingsVersion;

  /// Label for build date
  ///
  /// In en, this message translates to:
  /// **'Build Date'**
  String get settingsBuildDate;

  /// Label for developer
  ///
  /// In en, this message translates to:
  /// **'Developer'**
  String get appDeveloper;

  /// Label for contact info
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get appContact;

  /// Label for auto-scroll checkbox
  ///
  /// In en, this message translates to:
  /// **'Auto-scroll'**
  String get labelsAutoScroll;

  /// Button label for clear
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get buttonsClear;

  /// Button label for export
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get buttonsExport;

  /// Title for license info section
  ///
  /// In en, this message translates to:
  /// **'License Information'**
  String get licenseInfo;

  /// Label for device ID
  ///
  /// In en, this message translates to:
  /// **'Device ID'**
  String get licenseDeviceId;

  /// Label for serial key
  ///
  /// In en, this message translates to:
  /// **'Serial Key'**
  String get licenseSerialKey;

  /// Title for activation section
  ///
  /// In en, this message translates to:
  /// **'Activation'**
  String get licenseActivation;

  /// Placeholder for serial key input
  ///
  /// In en, this message translates to:
  /// **'Enter Serial Key'**
  String get licenseSerialPlaceholder;

  /// Description for serial key input
  ///
  /// In en, this message translates to:
  /// **'Enter your serial key to unlock full features.'**
  String get licenseSerialPlaceholderDesc;

  /// Status text when licensed
  ///
  /// In en, this message translates to:
  /// **'Activated'**
  String get statusActivated;

  /// Status text when trial
  ///
  /// In en, this message translates to:
  /// **'Trial / Evaluation'**
  String get statusTrial;

  /// Button label for activate
  ///
  /// In en, this message translates to:
  /// **'ACTIVATE'**
  String get buttonsActivate;

  /// Button label for import license file
  ///
  /// In en, this message translates to:
  /// **'IMPORT FILE'**
  String get buttonsImport;

  /// Test toast message content
  ///
  /// In en, this message translates to:
  /// **'This is a test notification! 🎉'**
  String get testToastMessage;

  /// Button to test toast notification
  ///
  /// In en, this message translates to:
  /// **'TEST TOAST'**
  String get buttonsTestToast;

  /// Help text for motion range
  ///
  /// In en, this message translates to:
  /// **'Range of motion where device reports value change. Corresponds to ENCODER range.'**
  String get helpMotionRange;

  /// Help text for total strength
  ///
  /// In en, this message translates to:
  /// **'Global Strength: Defines the maximum output power of all effects.'**
  String get helpTotalStrength;

  /// Help text for static dampening
  ///
  /// In en, this message translates to:
  /// **'Adds dampening force in normal range of motion. Tries to resist movement.'**
  String get helpStaticDampening;

  /// Help text for dynamic dampening
  ///
  /// In en, this message translates to:
  /// **'Additional dampening force in normal range. Depends on complex rules.'**
  String get helpDynamicDampening;

  /// Help text for power limit
  ///
  /// In en, this message translates to:
  /// **'Controls overall device power. Depends on PSU power and motor heating.'**
  String get helpPowerLimit;

  /// Help text for braking limit
  ///
  /// In en, this message translates to:
  /// **'Dissipating excess voltage on braking resistor prevents PSU shutdown.'**
  String get helpBrakingLimit;

  /// Help text for pole pairs
  ///
  /// In en, this message translates to:
  /// **'Number of motor pole pairs (magnets ÷ 2). Hoverboard motors usually have 15.'**
  String get helpPolePairs;

  /// Help text for amplifier gain
  ///
  /// In en, this message translates to:
  /// **'Sensitivity adjustment for the motor driver.'**
  String get helpAmplifierGain;

  /// Help text for P gain
  ///
  /// In en, this message translates to:
  /// **'Proportional (P): Defines how fast the motor reacts to position error.'**
  String get helpPGain;

  /// Help text for I gain
  ///
  /// In en, this message translates to:
  /// **'Integral gain to limit steady-state error.'**
  String get helpIGain;

  /// Help text for invert encoder
  ///
  /// In en, this message translates to:
  /// **'Inverts the motor encoder reading.'**
  String get helpEncoderDir;

  /// Help text for invert force
  ///
  /// In en, this message translates to:
  /// **'Inverts the output force direction.'**
  String get helpForceDir;

  /// Help text for debug torque
  ///
  /// In en, this message translates to:
  /// **'Sends raw torque values to logs for debugging.'**
  String get helpDebugTorque;

  /// Help text for calibration speed
  ///
  /// In en, this message translates to:
  /// **'Movement speed during calibration.'**
  String get helpCalibrationSpeed;

  /// Help text for calibration magnitude
  ///
  /// In en, this message translates to:
  /// **'Power with which starting calibration sequence performs.'**
  String get helpCalibrationMagnitude;

  /// Help text for encoder CPR
  ///
  /// In en, this message translates to:
  /// **'Counts Per Revolution (CPR) of the encoder.'**
  String get helpEncoderCpr;

  /// Help text for speed buffer
  ///
  /// In en, this message translates to:
  /// **'Size of the buffer used to smooth speed calculation.'**
  String get helpSpeedBuffer;

  /// Help text for position smoothing
  ///
  /// In en, this message translates to:
  /// **'Smoothing factor for position signal (0-255).'**
  String get helpPositionSmoothing;

  /// Label for raw axis value
  ///
  /// In en, this message translates to:
  /// **'Raw Value'**
  String get axisRawValue;

  /// Label for axis min
  ///
  /// In en, this message translates to:
  /// **'Min'**
  String get axisMin;

  /// Label for axis max
  ///
  /// In en, this message translates to:
  /// **'Max'**
  String get axisMax;

  /// Label for axis invert
  ///
  /// In en, this message translates to:
  /// **'Invert'**
  String get axisInvert;

  /// Label for axis smoothing
  ///
  /// In en, this message translates to:
  /// **'Smoothing'**
  String get axisSmoothing;

  /// Button label to edit axis mapping
  ///
  /// In en, this message translates to:
  /// **'Edit Mapping'**
  String get axisEditMapping;

  /// Help text for axis min
  ///
  /// In en, this message translates to:
  /// **'Minimum value detected for this axis.'**
  String get helpAxisMin;

  /// Help text for axis max
  ///
  /// In en, this message translates to:
  /// **'Maximum value detected for this axis.'**
  String get helpAxisMax;

  /// Help text for axis smoothing
  ///
  /// In en, this message translates to:
  /// **'Smoothing factor for the analog signal.'**
  String get helpAxisSmoothing;

  /// Help text for axis invert
  ///
  /// In en, this message translates to:
  /// **'Invert the axis direction.'**
  String get helpAxisInvert;

  /// Help text for effect motion range
  ///
  /// In en, this message translates to:
  /// **'Range of motion for the effects loop.'**
  String get helpEffectMotionRange;

  /// Help text for total strength effect
  ///
  /// In en, this message translates to:
  /// **'Master gain for all effects.'**
  String get helpEffectTotalStrength;

  /// Help text for soft stop strength
  ///
  /// In en, this message translates to:
  /// **'Force applied when reaching the soft stop limit.'**
  String get helpEffectSoftStopStrength;

  /// Help text for soft stop range
  ///
  /// In en, this message translates to:
  /// **'Degrees before the limit where the soft stop begins.'**
  String get helpEffectSoftStopRange;

  /// Help text for soft stop dampening
  ///
  /// In en, this message translates to:
  /// **'Dampening applied during soft stop.'**
  String get helpEffectSoftStopDampening;

  /// Help text for integrated spring
  ///
  /// In en, this message translates to:
  /// **'Constant centering spring force.'**
  String get helpEffectIntegratedSpring;

  /// Help text for static dampening
  ///
  /// In en, this message translates to:
  /// **'Resistance to movement based on speed.'**
  String get helpEffectStaticDampening;

  /// Help text for dynamic dampening
  ///
  /// In en, this message translates to:
  /// **'Resistance that scales with other effects.'**
  String get helpEffectDynamicDampening;

  /// Help text for DX constant force
  ///
  /// In en, this message translates to:
  /// **'Strength of DirectX Constant Force effects.'**
  String get helpEffectDxConstant;

  /// Help text for DX periodic force
  ///
  /// In en, this message translates to:
  /// **'Strength of DirectX Periodic effects.'**
  String get helpEffectDxPeriodic;

  /// Help text for DX spring force
  ///
  /// In en, this message translates to:
  /// **'Strength of DirectX Spring effects.'**
  String get helpEffectDxSpring;

  /// Help text for invert game force
  ///
  /// In en, this message translates to:
  /// **'Invert the direction of game-generated forces.'**
  String get helpEffectInvertForce;

  /// Help text for FFB tools
  ///
  /// In en, this message translates to:
  /// **'Test individual FFB effects. Sliders reset to 0 upon release.'**
  String get helpToolsFfb;

  /// Help text for maintenance tools
  ///
  /// In en, this message translates to:
  /// **'DANGER: These operations can restart or wipe your settings.'**
  String get helpToolsMaintenance;

  /// Help text for mapping service tool
  ///
  /// In en, this message translates to:
  /// **'Background service to map hardware inputs to virtual keyboard/buttons.'**
  String get helpToolsMapping;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
