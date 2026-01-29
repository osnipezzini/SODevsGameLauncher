// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get monitorTorqueTitle => 'Monitor de Torque';

  @override
  String get monitorOrientationVertical => 'Vertical';

  @override
  String get monitorOrientationHorizontal => 'Horizontal';

  @override
  String get monitorExpand => 'Expandir';

  @override
  String get monitorCollapse => 'Contraer';

  @override
  String get monitorPopout => 'Popout';

  @override
  String get monitorTorqueHorizontal => 'Torque (Horizontal)';

  @override
  String get monitorTorqueVertical => 'Torque (Vertical)';

  @override
  String get labelsFfbActive => 'Activar Force Feedback';

  @override
  String get statusConnected => 'CONECTADO';

  @override
  String get statusDisconnected => 'DESCONECTADO';

  @override
  String get statusLabel => 'Estado';

  @override
  String get realtimeData => 'DATOS EN TIEMPO REAL';

  @override
  String get monitorTodo => 'Por hacer: Monitor Analógico y Botones';

  @override
  String get monitorAnalog => 'Entradas Analógicas';

  @override
  String get monitorButtons => 'Botones';

  @override
  String get tabsMonitor => 'Monitor';

  @override
  String get tabsEffects => 'Efectos';

  @override
  String get tabsHardware => 'Hardware';

  @override
  String get tabsProtocol => 'Protocolo';

  @override
  String get tabsPins => 'Pines';

  @override
  String get tabsButtons => 'Botones';

  @override
  String get tabsInputs => 'Ejes';

  @override
  String get tabsLicense => 'Licencia';

  @override
  String get tabsTools => 'Herramientas';

  @override
  String get tabsLogs => 'Logs del Sistema';

  @override
  String get tabsSettings => 'Ajustes';

  @override
  String get groupGeneral => 'General';

  @override
  String get groupSoftStop => 'Soft Stop';

  @override
  String get groupDampening => 'Amortiguación';

  @override
  String get groupDirectX => 'DirectX';

  @override
  String get groupPower => 'Energía';

  @override
  String get groupAdvanced => 'Avanzado';

  @override
  String get effectMotionRange => 'Rango de Movimiento';

  @override
  String get effectTotalStrength => 'Fuerza Total';

  @override
  String get effectSoftStopStrength => 'Fuerza del Soft Stop';

  @override
  String get effectSoftStopRange => 'Rango del Soft Stop';

  @override
  String get effectSoftStopDampening => 'Amortiguación del Soft Stop';

  @override
  String get effectIntegratedSpring => 'Muelle Integrado';

  @override
  String get effectStaticDampening => 'Amortiguación Estática';

  @override
  String get effectDynamicDampening => 'Amortiguación Dinámica';

  @override
  String get effectDxConstant => 'Constante DirectX';

  @override
  String get effectDxPeriodic => 'Periódico DirectX';

  @override
  String get effectDxSpring => 'Muelle DirectX';

  @override
  String get effectInvertForce => 'Invertir Fuerza del Juego';

  @override
  String get hwPolePairs => 'Pares de Polos';

  @override
  String get hwEncoderDir => 'Invertir Dirección del Encoder';

  @override
  String get hwForceDir => 'Invertir Dirección de Fuerza';

  @override
  String get hwDebugTorque => 'Habilitar Debug de Torque';

  @override
  String get hwCalibrationSpeed => 'Velocidad de Calibración';

  @override
  String get hwCalibrationMagnitude => 'Magnitud de Calibración';

  @override
  String get hwPGain => 'Ganancia Proporcional (P)';

  @override
  String get hwIGain => 'Ganancia Integral (I)';

  @override
  String get hwPositionSmoothing => 'Suavizado de Posición';

  @override
  String get hwSpeedBuffer => 'Tamaño del Buffer de Velocidad';

  @override
  String get groupPID => 'Controlador PID';

  @override
  String get groupPIDDesc => 'Ajuste avanzado del bucle de control del motor.';

  @override
  String get groupMotor => 'Motor y Energía';

  @override
  String get hwAdvanced => 'Precisión y Filtrado';

  @override
  String get hwPowerLimit => 'Límite de Potencia';

  @override
  String get hwBrakingLimit => 'Límite de Frenado';

  @override
  String get hwAmplifierGain => 'Ganancia del Amplificador';

  @override
  String get hwEncoderCpr => 'Encoder CPR';

  @override
  String get hwMechConfig => 'Configuración Mecánica';

  @override
  String get hwCalibration => 'Calibración';

  @override
  String get save => 'GUARDAR';

  @override
  String get reboot => 'REINICIAR';

  @override
  String get resetCenter => 'RESETEAR CENTRO';

  @override
  String get groupExtension => 'Modo de Extensión';

  @override
  String get groupSPI => 'Configuración SPI';

  @override
  String get settingsExtMode => 'Periférico Secundario';

  @override
  String get settingsSpiMode => 'Modo SPI';

  @override
  String get settingsSpiLatch => 'Modo CS/Latch';

  @override
  String get settingsSpiLatchDelay => 'Retraso de Latch';

  @override
  String get settingsSpiPulse => 'Longitud de Pulso de Reloj';

  @override
  String get modeNone => 'Independiente (Directo)';

  @override
  String get modeSpiCustom => 'SPI Personalizado';

  @override
  String get modeSpi3xCD4021 => 'SPI 3x CD4021 (TM Style)';

  @override
  String get modeSpi3xSN74HC165 => 'SPI 3x SN74HC165';

  @override
  String get modeSpiTmStyle => 'SPI Estilo TM';

  @override
  String get modeSpiVPC => 'Virpil / VPC Grip SPI';

  @override
  String get protocolDescTitle => 'Descripción';

  @override
  String get protocolCompatTitle => 'Compatibilidad';

  @override
  String get protocolConfigTitle => 'Configuración';

  @override
  String get protocolTipsTitle => 'Consejos';

  @override
  String get protocolDescNone =>
      'Modo independiente. Todas las entradas provienen directamente de los pines principales.';

  @override
  String get protocolCompatNone => 'Compatible con entradas directas estándar.';

  @override
  String get protocolTipsNone =>
      'Usa cables blindados de alta calidad para mejor rendimiento.';

  @override
  String get protocolDescVpc =>
      'Emula un grip Virpil Alpha/WarBRD. Se conecta vía SPI a un MCU externo.';

  @override
  String get protocolTipsVpc =>
      'Asegúrese de conectar correctamente los pines MISO, CLK y CS.';

  @override
  String get protocolCompatVpc =>
      'Compatible con el protocolo VPC/Virpil. Soporta hasta 128 botones y 8 ejes.';

  @override
  String get btnLabel => 'Botón';

  @override
  String get btnModeNone => 'Ninguno';

  @override
  String get btnModeNormal => 'Normal';

  @override
  String get btnModeInverted => 'Invertido';

  @override
  String get btnModePulse => 'Pulso';

  @override
  String get pinLabel => 'Pin';

  @override
  String get pinModeNone => 'Ninguno';

  @override
  String get pinModeGPIO => 'Entrada Digital (GPIO)';

  @override
  String get pinModeAnalog => 'Entrada Analógica (ADC)';

  @override
  String get pinModeSpiCs => 'SPI Chip Select (CS)';

  @override
  String get pinModeSpiSck => 'SPI Clock (SCK)';

  @override
  String get pinModeSpiMiso => 'SPI MISO';

  @override
  String get pinModeEnableEffects => 'Habilitar Entrada de Efectos';

  @override
  String get pinModeCenterReset => 'Resetear Centro';

  @override
  String get pinModeBrakingPwm => 'Salida PWM de Frenado';

  @override
  String get pinModeEffectLed => 'Soporte LED de Efecto';

  @override
  String get pinModeReboot => 'Entrada de Reinicio';

  @override
  String get spiMode0 => 'Modo 0';

  @override
  String get spiMode1 => 'Modo 1';

  @override
  String get spiMode2 => 'Modo 2';

  @override
  String get spiMode3 => 'Modo 3';

  @override
  String get spiLatchUp => 'Latch UP';

  @override
  String get spiLatchDown => 'Latch DOWN';

  @override
  String get toolsFfbDiagnostics => 'Diagnóstico de FFB';

  @override
  String get toolsFfbDesc =>
      'Pruebe los efectos de Force Feedback directamente en el hardware.';

  @override
  String get toolsConstantForce => 'Fuerza Constante';

  @override
  String get toolsSineWave => 'Onda Sinusoidal';

  @override
  String get toolsDampingEffect => 'Efecto de Amortiguación';

  @override
  String get toolsStopAll => 'PARAR TODO';

  @override
  String get toolsMaintenance => 'Mantenimiento';

  @override
  String get toolsMaintenanceDesc =>
      'Operaciones de hardware y restablecimiento de fábrica.';

  @override
  String get toolsRecalibrate => 'Recalibrar Centro';

  @override
  String get toolsEnterDfu => 'Entrar en Modo DFU';

  @override
  String get toolsFactoryReset => 'Restablecimiento de Fábrica';

  @override
  String get toolsMappingService => 'Servicio de Mapeo Automático';

  @override
  String get toolsMappingDesc =>
      'Habilitar el servicio en segundo plano para emulación de teclado y botones.';

  @override
  String get statusServiceActive => 'Servicio Activo';

  @override
  String get statusServiceInactive => 'Servicio Inactivo';

  @override
  String get startService => 'INICIAR SERVICIO';

  @override
  String get stopService => 'PARAR SERVICIO';

  @override
  String get settingsUI => 'Interfaz de Usuario';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsUIFont => 'Fuente de UI';

  @override
  String get settingsFontSize => 'Tamaño de Fuente';

  @override
  String get settingsAccentColor => 'Color de Acento';

  @override
  String get settingsNotifications => 'Notificaciones';

  @override
  String get settingsToastPosition => 'Posición de Avisos';

  @override
  String get settingsToastPositionTopRight => 'Superior Derecha';

  @override
  String get settingsToastPositionBottomRight => 'Inferior Derecha';

  @override
  String get settingsToastPositionTopLeft => 'Superior Izquierda';

  @override
  String get settingsToastPositionBottomLeft => 'Inferior Izquierda';

  @override
  String get settingsToastMargin => 'Margen de Avisos';

  @override
  String get settingsAdvanced => 'Ajustes Avanzados';

  @override
  String get settingsMinLogLevel => 'Nivel Mínimo de Log';

  @override
  String get settingsMinLogLevelDesc => 'Controla cuántos logs se capturan.';

  @override
  String get settingsDebugMode => 'Modo Debug';

  @override
  String get settingsDebugDesc =>
      'Habilitar interfaz de diagnóstico adicional.';

  @override
  String get appInfo => 'Información de la Aplicación';

  @override
  String get settingsVersion => 'Versión de App';

  @override
  String get settingsBuildDate => 'Fecha de Compilación';

  @override
  String get appDeveloper => 'Desarrollador';

  @override
  String get appContact => 'Contacto';

  @override
  String get labelsAutoScroll => 'Desplazamiento Automático';

  @override
  String get buttonsClear => 'Limpiar';

  @override
  String get buttonsExport => 'Exportar';

  @override
  String get licenseInfo => 'Información de Licencia';

  @override
  String get licenseDeviceId => 'ID de Dispositivo';

  @override
  String get licenseSerialKey => 'Clave Serial';

  @override
  String get licenseActivation => 'Activación';

  @override
  String get licenseSerialPlaceholder => 'Ingrese Clave Serial';

  @override
  String get licenseSerialPlaceholderDesc =>
      'Ingrese su clave serial para desbloquear todas las funciones.';

  @override
  String get statusActivated => 'Activado';

  @override
  String get statusTrial => 'Evaluación / Trial';

  @override
  String get buttonsActivate => 'ACTIVAR';

  @override
  String get buttonsImport => 'IMPORTAR ARCHIVO';

  @override
  String get testToastMessage => '¡Esta es una notificación de prueba! 🎉';

  @override
  String get buttonsTestToast => 'PROBAR AVISO';

  @override
  String get helpMotionRange =>
      'Rango de movimiento donde el dispositivo informa cambio de valor. Corresponde al rango del ENCODER.';

  @override
  String get helpTotalStrength =>
      'Fuerza Global: Define la potencia máxima de salida de todos los efectos.';

  @override
  String get helpStaticDampening =>
      'Añade fuerza de amortiguación en el rango normal. Intenta resistir el movimiento.';

  @override
  String get helpDynamicDampening =>
      'Fuerza de amortiguación adicional. Depende de reglas complejas.';

  @override
  String get helpPowerLimit =>
      'Controla la potencia general del dispositivo. Depende de la fuente y calor del motor.';

  @override
  String get helpBrakingLimit =>
      'Disipar el exceso de voltaje evita que la fuente se apague.';

  @override
  String get helpPolePairs =>
      'Número de pares de polos del motor (imanes ÷ 2).';

  @override
  String get helpAmplifierGain =>
      'Ajuste de sensibilidad para el controlador del motor.';

  @override
  String get helpPGain =>
      'Proporcional (P): Define qué tan rápido reacciona el motor al error de posición.';

  @override
  String get helpIGain =>
      'Ganancia integral para limitar el error de estado estacionario.';

  @override
  String get helpEncoderDir => 'Invierte la lectura del encoder del motor.';

  @override
  String get helpForceDir => 'Invierte la dirección de la fuerza de salida.';

  @override
  String get helpDebugTorque =>
      'Envía valores de torque brutos a los logs para depuración.';

  @override
  String get helpCalibrationSpeed =>
      'Velocidad de movimiento durante la calibración.';

  @override
  String get helpCalibrationMagnitude =>
      'Potencia con la que se realiza la secuencia de calibración.';

  @override
  String get helpEncoderCpr => 'Pulsos por Revolución (CPR) del encoder.';

  @override
  String get helpSpeedBuffer =>
      'Tamaño del buffer utilizado para suavizar el cálculo de velocidad.';

  @override
  String get helpPositionSmoothing =>
      'Factor de suavizado para la señal de posición (0-255).';

  @override
  String get axisRawValue => 'Valor Bruto';

  @override
  String get axisMin => 'Mín';

  @override
  String get axisMax => 'Máx';

  @override
  String get axisInvert => 'Invertir';

  @override
  String get axisSmoothing => 'Suavizado';

  @override
  String get axisEditMapping => 'Editar Mapeo';

  @override
  String get helpAxisMin => 'Valor mínimo detectado para este eje.';

  @override
  String get helpAxisMax => 'Valor máximo detectado para este eje.';

  @override
  String get helpAxisSmoothing =>
      'Factor de suavizado para la señal analógica.';

  @override
  String get helpAxisInvert => 'Invierte la dirección del eje.';

  @override
  String get helpEffectMotionRange =>
      'Rango de movimiento para el bucle de efectos.';

  @override
  String get helpEffectTotalStrength =>
      'Ganancia maestra para todos los efectos.';

  @override
  String get helpEffectSoftStopStrength =>
      'Fuerza aplicada al alcanzar el límite de soft stop.';

  @override
  String get helpEffectSoftStopRange =>
      'Grados antes del límite donde comienza el soft stop.';

  @override
  String get helpEffectSoftStopDampening =>
      'Amortiguación aplicada durante el soft stop.';

  @override
  String get helpEffectIntegratedSpring =>
      'Fuerza de muelle de centrado constante.';

  @override
  String get helpEffectStaticDampening =>
      'Resistencia al movimiento basada en la velocidad.';

  @override
  String get helpEffectDynamicDampening =>
      'Resistencia que escala con otros efectos.';

  @override
  String get helpEffectDxConstant =>
      'Fuerza de los efectos de Fuerza Constante de DirectX.';

  @override
  String get helpEffectDxPeriodic =>
      'Fuerza de los efectos Periódicos de DirectX.';

  @override
  String get helpEffectDxSpring =>
      'Fuerza de los efectos de Muelle de DirectX.';

  @override
  String get helpEffectInvertForce =>
      'Invertir la dirección de las fuerzas generadas por el juego.';

  @override
  String get helpToolsFfb =>
      'Pruebe efectos de FFB individuales. Los controles deslizantes vuelven a 0 al soltar.';

  @override
  String get helpToolsMaintenance =>
      'PELIGRO: Estas operaciones pueden reiniciar o borrar sus ajustes.';

  @override
  String get helpToolsMapping =>
      'Servicio en segundo plano para mapear entradas de hardware a teclado/botões virtuales.';
}
