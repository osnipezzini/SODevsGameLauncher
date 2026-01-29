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

  /// No description provided for @monitorTorqueTitle.
  ///
  /// In en, this message translates to:
  /// **'Torque Monitor'**
  String get monitorTorqueTitle;

  /// No description provided for @monitorOrientationVertical.
  ///
  /// In en, this message translates to:
  /// **'Vertical'**
  String get monitorOrientationVertical;

  /// No description provided for @monitorOrientationHorizontal.
  ///
  /// In en, this message translates to:
  /// **'Horizontal'**
  String get monitorOrientationHorizontal;

  /// No description provided for @monitorExpand.
  ///
  /// In en, this message translates to:
  /// **'Expand'**
  String get monitorExpand;

  /// No description provided for @monitorCollapse.
  ///
  /// In en, this message translates to:
  /// **'Collapse'**
  String get monitorCollapse;

  /// No description provided for @monitorPopout.
  ///
  /// In en, this message translates to:
  /// **'Popout'**
  String get monitorPopout;

  /// No description provided for @monitorTorqueHorizontal.
  ///
  /// In en, this message translates to:
  /// **'Torque (Horizontal)'**
  String get monitorTorqueHorizontal;

  /// No description provided for @monitorTorqueVertical.
  ///
  /// In en, this message translates to:
  /// **'Torque (Vertical)'**
  String get monitorTorqueVertical;

  /// No description provided for @labelsFfbActive.
  ///
  /// In en, this message translates to:
  /// **'Enable Force Feedback'**
  String get labelsFfbActive;

  /// No description provided for @statusConnected.
  ///
  /// In en, this message translates to:
  /// **'CONNECTED'**
  String get statusConnected;

  /// No description provided for @statusDisconnected.
  ///
  /// In en, this message translates to:
  /// **'DISCONNECTED'**
  String get statusDisconnected;

  /// No description provided for @statusLabel.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get statusLabel;

  /// No description provided for @realtimeData.
  ///
  /// In en, this message translates to:
  /// **'REALTIME DATA'**
  String get realtimeData;

  /// No description provided for @monitorTodo.
  ///
  /// In en, this message translates to:
  /// **'Todo: Analog Monitor & Buttons'**
  String get monitorTodo;

  /// No description provided for @monitorAnalog.
  ///
  /// In en, this message translates to:
  /// **'Analog Inputs'**
  String get monitorAnalog;

  /// No description provided for @monitorButtons.
  ///
  /// In en, this message translates to:
  /// **'Buttons'**
  String get monitorButtons;

  /// No description provided for @tabsMonitor.
  ///
  /// In en, this message translates to:
  /// **'Monitor'**
  String get tabsMonitor;

  /// No description provided for @tabsEffects.
  ///
  /// In en, this message translates to:
  /// **'Effects'**
  String get tabsEffects;

  /// No description provided for @tabsHardware.
  ///
  /// In en, this message translates to:
  /// **'Hardware'**
  String get tabsHardware;

  /// No description provided for @tabsProtocol.
  ///
  /// In en, this message translates to:
  /// **'Protocol'**
  String get tabsProtocol;

  /// No description provided for @tabsPins.
  ///
  /// In en, this message translates to:
  /// **'Pins'**
  String get tabsPins;

  /// No description provided for @tabsButtons.
  ///
  /// In en, this message translates to:
  /// **'Buttons'**
  String get tabsButtons;

  /// No description provided for @tabsInputs.
  ///
  /// In en, this message translates to:
  /// **'Inputs'**
  String get tabsInputs;

  /// No description provided for @tabsLicense.
  ///
  /// In en, this message translates to:
  /// **'License'**
  String get tabsLicense;

  /// No description provided for @tabsTools.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get tabsTools;

  /// No description provided for @tabsLogs.
  ///
  /// In en, this message translates to:
  /// **'System Logs'**
  String get tabsLogs;

  /// No description provided for @tabsSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get tabsSettings;

  /// No description provided for @groupGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get groupGeneral;

  /// No description provided for @groupSoftStop.
  ///
  /// In en, this message translates to:
  /// **'Soft Stop'**
  String get groupSoftStop;

  /// No description provided for @groupDampening.
  ///
  /// In en, this message translates to:
  /// **'Dampening'**
  String get groupDampening;

  /// No description provided for @groupDirectX.
  ///
  /// In en, this message translates to:
  /// **'DirectX'**
  String get groupDirectX;

  /// No description provided for @groupPower.
  ///
  /// In en, this message translates to:
  /// **'Power'**
  String get groupPower;

  /// No description provided for @groupAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get groupAdvanced;

  /// No description provided for @effectMotionRange.
  ///
  /// In en, this message translates to:
  /// **'Motion Range'**
  String get effectMotionRange;

  /// No description provided for @effectTotalStrength.
  ///
  /// In en, this message translates to:
  /// **'Total Strength'**
  String get effectTotalStrength;

  /// No description provided for @effectSoftStopStrength.
  ///
  /// In en, this message translates to:
  /// **'Soft Stop Strength'**
  String get effectSoftStopStrength;

  /// No description provided for @effectSoftStopRange.
  ///
  /// In en, this message translates to:
  /// **'Soft Stop Range'**
  String get effectSoftStopRange;

  /// No description provided for @effectSoftStopDampening.
  ///
  /// In en, this message translates to:
  /// **'Soft Stop Dampening'**
  String get effectSoftStopDampening;

  /// No description provided for @effectIntegratedSpring.
  ///
  /// In en, this message translates to:
  /// **'Integrated Spring'**
  String get effectIntegratedSpring;

  /// No description provided for @effectStaticDampening.
  ///
  /// In en, this message translates to:
  /// **'Static Dampening'**
  String get effectStaticDampening;

  /// No description provided for @effectDynamicDampening.
  ///
  /// In en, this message translates to:
  /// **'Dynamic Dampening'**
  String get effectDynamicDampening;

  /// No description provided for @effectDxConstant.
  ///
  /// In en, this message translates to:
  /// **'DirectX Constant'**
  String get effectDxConstant;

  /// No description provided for @effectDxPeriodic.
  ///
  /// In en, this message translates to:
  /// **'DirectX Periodic'**
  String get effectDxPeriodic;

  /// No description provided for @effectDxSpring.
  ///
  /// In en, this message translates to:
  /// **'DirectX Spring'**
  String get effectDxSpring;

  /// No description provided for @effectInvertForce.
  ///
  /// In en, this message translates to:
  /// **'Invert Game Force'**
  String get effectInvertForce;

  /// No description provided for @hwPolePairs.
  ///
  /// In en, this message translates to:
  /// **'Pole Pairs'**
  String get hwPolePairs;

  /// No description provided for @hwEncoderDir.
  ///
  /// In en, this message translates to:
  /// **'Invert Encoder Direction'**
  String get hwEncoderDir;

  /// No description provided for @hwForceDir.
  ///
  /// In en, this message translates to:
  /// **'Invert Force Direction'**
  String get hwForceDir;

  /// No description provided for @hwDebugTorque.
  ///
  /// In en, this message translates to:
  /// **'Enable Debug Torque'**
  String get hwDebugTorque;

  /// No description provided for @hwCalibrationSpeed.
  ///
  /// In en, this message translates to:
  /// **'Calibration Speed'**
  String get hwCalibrationSpeed;

  /// No description provided for @hwCalibrationMagnitude.
  ///
  /// In en, this message translates to:
  /// **'Calibration Magnitude'**
  String get hwCalibrationMagnitude;

  /// No description provided for @hwPGain.
  ///
  /// In en, this message translates to:
  /// **'Proportional Gain (P)'**
  String get hwPGain;

  /// No description provided for @hwIGain.
  ///
  /// In en, this message translates to:
  /// **'Integral Gain (I)'**
  String get hwIGain;

  /// No description provided for @hwPositionSmoothing.
  ///
  /// In en, this message translates to:
  /// **'Position Smoothing'**
  String get hwPositionSmoothing;

  /// No description provided for @hwSpeedBuffer.
  ///
  /// In en, this message translates to:
  /// **'Speed Buffer Size'**
  String get hwSpeedBuffer;

  /// No description provided for @groupPID.
  ///
  /// In en, this message translates to:
  /// **'PID Controller'**
  String get groupPID;

  /// No description provided for @groupPIDDesc.
  ///
  /// In en, this message translates to:
  /// **'Advanced motor control loop tuning.'**
  String get groupPIDDesc;

  /// No description provided for @groupMotor.
  ///
  /// In en, this message translates to:
  /// **'Motor & Power'**
  String get groupMotor;

  /// No description provided for @hwAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Precision & Filtering'**
  String get hwAdvanced;

  /// No description provided for @hwPowerLimit.
  ///
  /// In en, this message translates to:
  /// **'Power Limit'**
  String get hwPowerLimit;

  /// No description provided for @hwBrakingLimit.
  ///
  /// In en, this message translates to:
  /// **'Braking Limit'**
  String get hwBrakingLimit;

  /// No description provided for @hwAmplifierGain.
  ///
  /// In en, this message translates to:
  /// **'Amplifier Gain'**
  String get hwAmplifierGain;

  /// No description provided for @hwEncoderCpr.
  ///
  /// In en, this message translates to:
  /// **'Encoder CPR'**
  String get hwEncoderCpr;

  /// No description provided for @hwMechConfig.
  ///
  /// In en, this message translates to:
  /// **'Mechanical Setup'**
  String get hwMechConfig;

  /// No description provided for @hwCalibration.
  ///
  /// In en, this message translates to:
  /// **'Calibration'**
  String get hwCalibration;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'SAVE'**
  String get save;

  /// No description provided for @reboot.
  ///
  /// In en, this message translates to:
  /// **'REBOOT'**
  String get reboot;

  /// No description provided for @resetCenter.
  ///
  /// In en, this message translates to:
  /// **'RESET CENTER'**
  String get resetCenter;

  /// No description provided for @groupExtension.
  ///
  /// In en, this message translates to:
  /// **'Extension Mode'**
  String get groupExtension;

  /// No description provided for @groupSPI.
  ///
  /// In en, this message translates to:
  /// **'SPI Configuration'**
  String get groupSPI;

  /// No description provided for @settingsExtMode.
  ///
  /// In en, this message translates to:
  /// **'Secondary Peripheral'**
  String get settingsExtMode;

  /// No description provided for @settingsSpiMode.
  ///
  /// In en, this message translates to:
  /// **'SPI Mode'**
  String get settingsSpiMode;

  /// No description provided for @settingsSpiLatch.
  ///
  /// In en, this message translates to:
  /// **'CS/Latch Mode'**
  String get settingsSpiLatch;

  /// No description provided for @settingsSpiLatchDelay.
  ///
  /// In en, this message translates to:
  /// **'Latch Delay'**
  String get settingsSpiLatchDelay;

  /// No description provided for @settingsSpiPulse.
  ///
  /// In en, this message translates to:
  /// **'Clock Pulse Length'**
  String get settingsSpiPulse;

  /// No description provided for @modeNone.
  ///
  /// In en, this message translates to:
  /// **'Standalone (Direct)'**
  String get modeNone;

  /// No description provided for @modeSpiCustom.
  ///
  /// In en, this message translates to:
  /// **'SPI Custom / General'**
  String get modeSpiCustom;

  /// No description provided for @modeSpi3xCD4021.
  ///
  /// In en, this message translates to:
  /// **'SPI 3x CD4021 (TM Style)'**
  String get modeSpi3xCD4021;

  /// No description provided for @modeSpi3xSN74HC165.
  ///
  /// In en, this message translates to:
  /// **'SPI 3x SN74HC165'**
  String get modeSpi3xSN74HC165;

  /// No description provided for @modeSpiVPC.
  ///
  /// In en, this message translates to:
  /// **'Virpil / VPC Grip SPI'**
  String get modeSpiVPC;

  /// No description provided for @protocolDescTitle.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get protocolDescTitle;

  /// No description provided for @protocolCompatTitle.
  ///
  /// In en, this message translates to:
  /// **'Compatibility'**
  String get protocolCompatTitle;

  /// No description provided for @protocolConfigTitle.
  ///
  /// In en, this message translates to:
  /// **'Configuration'**
  String get protocolConfigTitle;

  /// No description provided for @protocolTipsTitle.
  ///
  /// In en, this message translates to:
  /// **'Tips'**
  String get protocolTipsTitle;

  /// No description provided for @protocolDescNone.
  ///
  /// In en, this message translates to:
  /// **'Stand-alone mode. All inputs come directly from the main pins.'**
  String get protocolDescNone;

  /// No description provided for @protocolDescVpc.
  ///
  /// In en, this message translates to:
  /// **'Emulates a Virpil Alpha/WarBRD grip. Connects via SPI to an external MCU.'**
  String get protocolDescVpc;

  /// No description provided for @protocolTipsVpc.
  ///
  /// In en, this message translates to:
  /// **'Make sure to connect MISO, CLK and CS pins correctly.'**
  String get protocolTipsVpc;

  /// No description provided for @protocolCompatVpc.
  ///
  /// In en, this message translates to:
  /// **'Compatible with VPC/Virpil protocol. Supports up to 128 buttons and 8 axes.'**
  String get protocolCompatVpc;

  /// No description provided for @btnLabel.
  ///
  /// In en, this message translates to:
  /// **'Button'**
  String get btnLabel;

  /// No description provided for @btnModeNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get btnModeNone;

  /// No description provided for @btnModeNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get btnModeNormal;

  /// No description provided for @btnModeInverted.
  ///
  /// In en, this message translates to:
  /// **'Inverted'**
  String get btnModeInverted;

  /// No description provided for @btnModePulse.
  ///
  /// In en, this message translates to:
  /// **'Pulse'**
  String get btnModePulse;

  /// No description provided for @pinLabel.
  ///
  /// In en, this message translates to:
  /// **'Pin'**
  String get pinLabel;

  /// No description provided for @pinModeNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get pinModeNone;

  /// No description provided for @pinModeGPIO.
  ///
  /// In en, this message translates to:
  /// **'Digital Input (GPIO)'**
  String get pinModeGPIO;

  /// No description provided for @pinModeAnalog.
  ///
  /// In en, this message translates to:
  /// **'Analog Input (ADC)'**
  String get pinModeAnalog;

  /// No description provided for @pinModeSpiCs.
  ///
  /// In en, this message translates to:
  /// **'SPI Chip Select (CS)'**
  String get pinModeSpiCs;

  /// No description provided for @pinModeSpiSck.
  ///
  /// In en, this message translates to:
  /// **'SPI Clock (SCK)'**
  String get pinModeSpiSck;

  /// No description provided for @pinModeSpiMiso.
  ///
  /// In en, this message translates to:
  /// **'SPI MISO'**
  String get pinModeSpiMiso;

  /// No description provided for @pinModeEnableEffects.
  ///
  /// In en, this message translates to:
  /// **'Enable Effects Input'**
  String get pinModeEnableEffects;

  /// No description provided for @pinModeCenterReset.
  ///
  /// In en, this message translates to:
  /// **'Reset Center Input'**
  String get pinModeCenterReset;

  /// No description provided for @pinModeBrakingPwm.
  ///
  /// In en, this message translates to:
  /// **'Braking PWM Output'**
  String get pinModeBrakingPwm;

  /// No description provided for @pinModeEffectLed.
  ///
  /// In en, this message translates to:
  /// **'Effect LED Support'**
  String get pinModeEffectLed;

  /// No description provided for @pinModeReboot.
  ///
  /// In en, this message translates to:
  /// **'Reboot Input'**
  String get pinModeReboot;

  /// No description provided for @toolsFfbDiagnostics.
  ///
  /// In en, this message translates to:
  /// **'FFB Diagnostics'**
  String get toolsFfbDiagnostics;

  /// No description provided for @toolsFfbDesc.
  ///
  /// In en, this message translates to:
  /// **'Test Force Feedback effects directly from the hardware.'**
  String get toolsFfbDesc;

  /// No description provided for @toolsConstantForce.
  ///
  /// In en, this message translates to:
  /// **'Constant Force'**
  String get toolsConstantForce;

  /// No description provided for @toolsSineWave.
  ///
  /// In en, this message translates to:
  /// **'Sine Wave'**
  String get toolsSineWave;

  /// No description provided for @toolsDampingEffect.
  ///
  /// In en, this message translates to:
  /// **'Damping Effect'**
  String get toolsDampingEffect;

  /// No description provided for @toolsStopAll.
  ///
  /// In en, this message translates to:
  /// **'STOP ALL'**
  String get toolsStopAll;

  /// No description provided for @toolsMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Maintenance'**
  String get toolsMaintenance;

  /// No description provided for @toolsMaintenanceDesc.
  ///
  /// In en, this message translates to:
  /// **'Hardware operations and factory reset.'**
  String get toolsMaintenanceDesc;

  /// No description provided for @toolsRecalibrate.
  ///
  /// In en, this message translates to:
  /// **'Recalibrate Center'**
  String get toolsRecalibrate;

  /// No description provided for @toolsEnterDfu.
  ///
  /// In en, this message translates to:
  /// **'Enter Bootloader (DFU)'**
  String get toolsEnterDfu;

  /// No description provided for @toolsFactoryReset.
  ///
  /// In en, this message translates to:
  /// **'Factory Reset'**
  String get toolsFactoryReset;

  /// No description provided for @toolsMappingService.
  ///
  /// In en, this message translates to:
  /// **'Auto-Input Mapping Service'**
  String get toolsMappingService;

  /// No description provided for @toolsMappingDesc.
  ///
  /// In en, this message translates to:
  /// **'Enable the keyboard and button emulation background service.'**
  String get toolsMappingDesc;

  /// No description provided for @statusServiceActive.
  ///
  /// In en, this message translates to:
  /// **'Service Active'**
  String get statusServiceActive;

  /// No description provided for @statusServiceInactive.
  ///
  /// In en, this message translates to:
  /// **'Service Inactive'**
  String get statusServiceInactive;

  /// No description provided for @startService.
  ///
  /// In en, this message translates to:
  /// **'START SERVICE'**
  String get startService;

  /// No description provided for @stopService.
  ///
  /// In en, this message translates to:
  /// **'STOP SERVICE'**
  String get stopService;

  /// No description provided for @settingsUI.
  ///
  /// In en, this message translates to:
  /// **'User Interface'**
  String get settingsUI;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsUIFont.
  ///
  /// In en, this message translates to:
  /// **'UI Font Family'**
  String get settingsUIFont;

  /// No description provided for @settingsFontSize.
  ///
  /// In en, this message translates to:
  /// **'Font Size'**
  String get settingsFontSize;

  /// No description provided for @settingsAccentColor.
  ///
  /// In en, this message translates to:
  /// **'Accent Color'**
  String get settingsAccentColor;

  /// No description provided for @settingsNotifications.
  ///
  /// In en, this message translates to:
  /// **'Toasts & Notifications'**
  String get settingsNotifications;

  /// No description provided for @settingsToastPosition.
  ///
  /// In en, this message translates to:
  /// **'Toast Position'**
  String get settingsToastPosition;

  /// No description provided for @settingsToastPositionTopRight.
  ///
  /// In en, this message translates to:
  /// **'Top Right'**
  String get settingsToastPositionTopRight;

  /// No description provided for @settingsToastPositionBottomRight.
  ///
  /// In en, this message translates to:
  /// **'Bottom Right'**
  String get settingsToastPositionBottomRight;

  /// No description provided for @settingsToastPositionTopLeft.
  ///
  /// In en, this message translates to:
  /// **'Top Left'**
  String get settingsToastPositionTopLeft;

  /// No description provided for @settingsToastPositionBottomLeft.
  ///
  /// In en, this message translates to:
  /// **'Bottom Left'**
  String get settingsToastPositionBottomLeft;

  /// No description provided for @settingsToastMargin.
  ///
  /// In en, this message translates to:
  /// **'Toast Margin'**
  String get settingsToastMargin;

  /// No description provided for @settingsAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced Settings'**
  String get settingsAdvanced;

  /// No description provided for @settingsMinLogLevel.
  ///
  /// In en, this message translates to:
  /// **'Minimum Log Level'**
  String get settingsMinLogLevel;

  /// No description provided for @settingsMinLogLevelDesc.
  ///
  /// In en, this message translates to:
  /// **'Controls how many logs are captured.'**
  String get settingsMinLogLevelDesc;

  /// No description provided for @settingsDebugMode.
  ///
  /// In en, this message translates to:
  /// **'Debug Mode'**
  String get settingsDebugMode;

  /// No description provided for @settingsDebugDesc.
  ///
  /// In en, this message translates to:
  /// **'Enable additional diagnostics UI.'**
  String get settingsDebugDesc;

  /// No description provided for @appInfo.
  ///
  /// In en, this message translates to:
  /// **'Application Info'**
  String get appInfo;

  /// No description provided for @settingsVersion.
  ///
  /// In en, this message translates to:
  /// **'App Version'**
  String get settingsVersion;

  /// No description provided for @settingsBuildDate.
  ///
  /// In en, this message translates to:
  /// **'Build Date'**
  String get settingsBuildDate;

  /// No description provided for @appDeveloper.
  ///
  /// In en, this message translates to:
  /// **'Developer'**
  String get appDeveloper;

  /// No description provided for @appContact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get appContact;

  /// No description provided for @labelsAutoScroll.
  ///
  /// In en, this message translates to:
  /// **'Auto-scroll'**
  String get labelsAutoScroll;

  /// No description provided for @buttonsClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get buttonsClear;

  /// No description provided for @buttonsExport.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get buttonsExport;

  /// No description provided for @licenseInfo.
  ///
  /// In en, this message translates to:
  /// **'License Information'**
  String get licenseInfo;

  /// No description provided for @licenseDeviceId.
  ///
  /// In en, this message translates to:
  /// **'Device ID'**
  String get licenseDeviceId;

  /// No description provided for @licenseSerialKey.
  ///
  /// In en, this message translates to:
  /// **'Serial Key'**
  String get licenseSerialKey;

  /// No description provided for @licenseActivation.
  ///
  /// In en, this message translates to:
  /// **'Activation'**
  String get licenseActivation;

  /// No description provided for @licenseSerialPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Enter Serial Key'**
  String get licenseSerialPlaceholder;

  /// No description provided for @licenseSerialPlaceholderDesc.
  ///
  /// In en, this message translates to:
  /// **'Enter your serial key to unlock full features.'**
  String get licenseSerialPlaceholderDesc;

  /// No description provided for @statusActivated.
  ///
  /// In en, this message translates to:
  /// **'Activated'**
  String get statusActivated;

  /// No description provided for @statusTrial.
  ///
  /// In en, this message translates to:
  /// **'Trial / Evaluation'**
  String get statusTrial;

  /// No description provided for @buttonsActivate.
  ///
  /// In en, this message translates to:
  /// **'ACTIVATE'**
  String get buttonsActivate;

  /// No description provided for @buttonsImport.
  ///
  /// In en, this message translates to:
  /// **'IMPORT FILE'**
  String get buttonsImport;

  /// No description provided for @testToastMessage.
  ///
  /// In en, this message translates to:
  /// **'This is a test notification! 🎉'**
  String get testToastMessage;

  /// No description provided for @buttonsTestToast.
  ///
  /// In en, this message translates to:
  /// **'TEST TOAST'**
  String get buttonsTestToast;

  /// No description provided for @helpMotionRange.
  ///
  /// In en, this message translates to:
  /// **'Range of motion where device reports value change. Corresponds to ENCODER range.'**
  String get helpMotionRange;

  /// No description provided for @helpTotalStrength.
  ///
  /// In en, this message translates to:
  /// **'Global Strength: Defines the maximum output power of all effects.'**
  String get helpTotalStrength;

  /// No description provided for @helpStaticDampening.
  ///
  /// In en, this message translates to:
  /// **'Adds dampening force in normal range of motion. Tries to resist movement.'**
  String get helpStaticDampening;

  /// No description provided for @helpDynamicDampening.
  ///
  /// In en, this message translates to:
  /// **'Additional dampening force in normal range. Depends on complex rules.'**
  String get helpDynamicDampening;

  /// No description provided for @helpPowerLimit.
  ///
  /// In en, this message translates to:
  /// **'Controls overall device power. Depends on PSU power and motor heating.'**
  String get helpPowerLimit;

  /// No description provided for @helpBrakingLimit.
  ///
  /// In en, this message translates to:
  /// **'Dissipating excess voltage on braking resistor prevents PSU shutdown.'**
  String get helpBrakingLimit;

  /// No description provided for @helpPolePairs.
  ///
  /// In en, this message translates to:
  /// **'Number of motor pole pairs (magnets ÷ 2). Hoverboard motors usually have 15.'**
  String get helpPolePairs;

  /// No description provided for @helpAmplifierGain.
  ///
  /// In en, this message translates to:
  /// **'Sensitivity adjustment for the motor driver.'**
  String get helpAmplifierGain;

  /// No description provided for @helpPGain.
  ///
  /// In en, this message translates to:
  /// **'Proportional (P): Defines how fast the motor reacts to position error.'**
  String get helpPGain;

  /// No description provided for @helpIGain.
  ///
  /// In en, this message translates to:
  /// **'Integral gain to limit steady-state error.'**
  String get helpIGain;

  /// No description provided for @helpEncoderDir.
  ///
  /// In en, this message translates to:
  /// **'Inverts the motor encoder reading.'**
  String get helpEncoderDir;

  /// No description provided for @helpForceDir.
  ///
  /// In en, this message translates to:
  /// **'Inverts the output force direction.'**
  String get helpForceDir;

  /// No description provided for @helpDebugTorque.
  ///
  /// In en, this message translates to:
  /// **'Sends raw torque values to logs for debugging.'**
  String get helpDebugTorque;

  /// No description provided for @helpCalibrationSpeed.
  ///
  /// In en, this message translates to:
  /// **'Movement speed during calibration.'**
  String get helpCalibrationSpeed;

  /// No description provided for @helpCalibrationMagnitude.
  ///
  /// In en, this message translates to:
  /// **'Power with which starting calibration sequence performs.'**
  String get helpCalibrationMagnitude;

  /// No description provided for @helpEncoderCpr.
  ///
  /// In en, this message translates to:
  /// **'Counts Per Revolution (CPR) of the encoder.'**
  String get helpEncoderCpr;

  /// No description provided for @helpSpeedBuffer.
  ///
  /// In en, this message translates to:
  /// **'Size of the buffer used to smooth speed calculation.'**
  String get helpSpeedBuffer;

  /// No description provided for @helpPositionSmoothing.
  ///
  /// In en, this message translates to:
  /// **'Smoothing factor for position signal (0-255).'**
  String get helpPositionSmoothing;

  /// No description provided for @axisRawValue.
  ///
  /// In en, this message translates to:
  /// **'Raw Value'**
  String get axisRawValue;

  /// No description provided for @axisMin.
  ///
  /// In en, this message translates to:
  /// **'Min'**
  String get axisMin;

  /// No description provided for @axisMax.
  ///
  /// In en, this message translates to:
  /// **'Max'**
  String get axisMax;

  /// No description provided for @axisInvert.
  ///
  /// In en, this message translates to:
  /// **'Invert'**
  String get axisInvert;

  /// No description provided for @axisSmoothing.
  ///
  /// In en, this message translates to:
  /// **'Smoothing'**
  String get axisSmoothing;

  /// No description provided for @axisEditMapping.
  ///
  /// In en, this message translates to:
  /// **'Edit Mapping'**
  String get axisEditMapping;

  /// No description provided for @helpAxisMin.
  ///
  /// In en, this message translates to:
  /// **'Minimum value detected for this axis.'**
  String get helpAxisMin;

  /// No description provided for @helpAxisMax.
  ///
  /// In en, this message translates to:
  /// **'Maximum value detected for this axis.'**
  String get helpAxisMax;

  /// No description provided for @helpAxisSmoothing.
  ///
  /// In en, this message translates to:
  /// **'Smoothing factor for the analog signal.'**
  String get helpAxisSmoothing;

  /// No description provided for @helpAxisInvert.
  ///
  /// In en, this message translates to:
  /// **'Invert the axis direction.'**
  String get helpAxisInvert;

  /// No description provided for @helpToolsFfb.
  ///
  /// In en, this message translates to:
  /// **'Test individual FFB effects. Sliders reset to 0 upon release.'**
  String get helpToolsFfb;

  /// No description provided for @helpToolsMaintenance.
  ///
  /// In en, this message translates to:
  /// **'DANGER: These operations can restart or wipe your settings.'**
  String get helpToolsMaintenance;

  /// No description provided for @helpToolsMapping.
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
