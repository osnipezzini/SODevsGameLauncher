// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get monitorTorqueTitle => 'Monitor de Torque';

  @override
  String get monitorOrientationVertical => 'Vertical';

  @override
  String get monitorOrientationHorizontal => 'Horizontal';

  @override
  String get monitorExpand => 'Expandir';

  @override
  String get monitorCollapse => 'Recolher';

  @override
  String get monitorPopout => 'Destaque (Popout)';

  @override
  String get monitorTorqueHorizontal => 'Torque (Horizontal)';

  @override
  String get monitorTorqueVertical => 'Torque (Vertical)';

  @override
  String get labelsFfbActive => 'Ativar Force Feedback';

  @override
  String get statusConnected => 'CONECTADO';

  @override
  String get statusDisconnected => 'DESCONECTADO';

  @override
  String get statusLabel => 'Status';

  @override
  String get realtimeData => 'DADOS EM TEMPO REAL';

  @override
  String get monitorTodo => 'A implementar: Monitor Analógico e Botões';

  @override
  String get monitorAnalog => 'Entradas Analógicas';

  @override
  String get monitorButtons => 'Botões';

  @override
  String get tabsMonitor => 'Monitor';

  @override
  String get tabsEffects => 'Efeitos';

  @override
  String get tabsHardware => 'Hardware';

  @override
  String get tabsProtocol => 'Protocolo';

  @override
  String get tabsPins => 'Pinos';

  @override
  String get tabsButtons => 'Botões';

  @override
  String get tabsInputs => 'Entradas';

  @override
  String get tabsLicense => 'Licença';

  @override
  String get tabsTools => 'Ferramentas';

  @override
  String get tabsLogs => 'Logs do Sistema';

  @override
  String get tabsSettings => 'Configurações';

  @override
  String get groupGeneral => 'Geral';

  @override
  String get groupSoftStop => 'Soft Stop';

  @override
  String get groupDampening => 'Amortecimento';

  @override
  String get groupDirectX => 'DirectX';

  @override
  String get groupPower => 'Energia';

  @override
  String get groupAdvanced => 'Avançado';

  @override
  String get effectMotionRange => 'Ângulo de Rotação';

  @override
  String get effectTotalStrength => 'Força Total';

  @override
  String get effectSoftStopStrength => 'Força do Soft Stop';

  @override
  String get effectSoftStopRange => 'Alcance do Soft Stop';

  @override
  String get effectSoftStopDampening => 'Amortecimento do Soft Stop';

  @override
  String get effectIntegratedSpring => 'Mola Integrada (Spring)';

  @override
  String get effectStaticDampening => 'Amortecimento Estático';

  @override
  String get effectDynamicDampening => 'Amortecimento Dinâmico';

  @override
  String get effectDxConstant => 'Constante DirectX';

  @override
  String get effectDxPeriodic => 'Periódico DirectX';

  @override
  String get effectDxSpring => 'Mola DirectX';

  @override
  String get effectInvertForce => 'Inverter Força do Jogo';

  @override
  String get hwPolePairs => 'Pares de Polos';

  @override
  String get hwEncoderDir => 'Inverter Direção do Encoder';

  @override
  String get hwForceDir => 'Inverter Direção da Força';

  @override
  String get hwDebugTorque => 'Habilitar Debug de Torque';

  @override
  String get hwCalibrationSpeed => 'Velocidade de Calibração';

  @override
  String get hwCalibrationMagnitude => 'Magnitude de Calibração';

  @override
  String get hwPGain => 'Ganho Proporcional (P)';

  @override
  String get hwIGain => 'Ganho Integral (I)';

  @override
  String get hwPositionSmoothing => 'Suavização de Posição';

  @override
  String get hwSpeedBuffer => 'Tamanho do Buffer de Velocidade';

  @override
  String get groupPID => 'Controlador PID';

  @override
  String get groupPIDDesc => 'Ajuste avançado do loop de controle do motor.';

  @override
  String get groupMotor => 'Motor & Energia';

  @override
  String get hwAdvanced => 'Precisão & Filtragem';

  @override
  String get hwPowerLimit => 'Limite de Corrente';

  @override
  String get hwBrakingLimit => 'Limite de Frenagem';

  @override
  String get hwAmplifierGain => 'Ganho do Amplificador';

  @override
  String get hwEncoderCpr => 'Resolução do Encoder (CPR)';

  @override
  String get hwMechConfig => 'Configuração Mecânica';

  @override
  String get hwCalibration => 'Calibração';

  @override
  String get save => 'SALVAR';

  @override
  String get reboot => 'REINICIAR';

  @override
  String get resetCenter => 'RESETAR CENTRO';

  @override
  String get groupExtension => 'Modo de Extensão';

  @override
  String get groupSPI => 'Configuração SPI';

  @override
  String get settingsExtMode => 'Periférico Secundário';

  @override
  String get settingsSpiMode => 'Modo SPI';

  @override
  String get settingsSpiLatch => 'Modo CS/Latch';

  @override
  String get settingsSpiLatchDelay => 'Atraso do Latch';

  @override
  String get settingsSpiPulse => 'Comprimento do Pulso de Clock';

  @override
  String get modeNone => 'Autônomo (Direto)';

  @override
  String get modeSpiCustom => 'SPI Customizado / Geral';

  @override
  String get modeSpi3xCD4021 => 'SPI 3x CD4021 (Estilo TM)';

  @override
  String get modeSpi3xSN74HC165 => 'SPI 3x SN74HC165';

  @override
  String get modeSpiTmStyle => 'SPI Estilo TM';

  @override
  String get modeSpiVPC => 'Virpil / VPC Grip SPI';

  @override
  String get protocolDescTitle => 'Descrição';

  @override
  String get protocolCompatTitle => 'Compatibilidade';

  @override
  String get protocolConfigTitle => 'Configuração';

  @override
  String get protocolTipsTitle => 'Dicas';

  @override
  String get protocolDescNone =>
      'Modo autônomo. Todas as entradas vêm diretamente dos pinos principais.';

  @override
  String get protocolCompatNone => 'Compatível com entradas diretas padrão.';

  @override
  String get protocolTipsNone =>
      'Use cabos blindados de alta qualidade para melhor desempenho.';

  @override
  String get protocolDescVpc =>
      'Emula um grip Virpil Alpha/WarBRD. Conecta via SPI a um MCU externo.';

  @override
  String get protocolTipsVpc =>
      'Certifique-se de conectar os pinos MISO, CLK e CS corretamente.';

  @override
  String get protocolCompatVpc =>
      'Compatível com o protocolo VPC/Virpil. Suporta até 128 botões e 8 eixos.';

  @override
  String get btnLabel => 'Botão';

  @override
  String get btnModeNone => 'Nenhum';

  @override
  String get btnModeNormal => 'Normal';

  @override
  String get btnModeInverted => 'Invertido';

  @override
  String get btnModePulse => 'Pulso';

  @override
  String get pinLabel => 'Pino';

  @override
  String get pinModeNone => 'Nenhum';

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
  String get pinModeEnableEffects => 'Habilitar Entrada de Efeitos';

  @override
  String get pinModeCenterReset => 'Resetar Centro';

  @override
  String get pinModeBrakingPwm => 'Saída PWM de Frenagem';

  @override
  String get pinModeEffectLed => 'Suporte a LED de Efeito';

  @override
  String get pinModeReboot => 'Entrada de Reinicialização';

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
  String get toolsFfbDiagnostics => 'Diagnósticos de FFB';

  @override
  String get toolsFfbDesc =>
      'Teste os efeitos de Force Feedback diretamente no hardware. Os sliders voltam a 0 ao soltar.';

  @override
  String get toolsConstantForce => 'Força Constante';

  @override
  String get toolsSineWave => 'Onda Senoidal';

  @override
  String get toolsDampingEffect => 'Efeito de Amortecimento';

  @override
  String get toolsStopAll => 'PARAR TUDO';

  @override
  String get toolsMaintenance => 'Manutenção';

  @override
  String get toolsMaintenanceDesc =>
      'Operações de hardware e reset de fábrica.';

  @override
  String get toolsRecalibrate => 'Recalibrar Centro';

  @override
  String get toolsEnterDfu => 'Entrar em Modo Bootloader (DFU)';

  @override
  String get toolsFactoryReset => 'Reset de Fábrica';

  @override
  String get toolsMappingService => 'Serviço de Mapeamento Automático';

  @override
  String get toolsMappingDesc =>
      'Habilitar o serviço de fundo para emulação de teclado e botões.';

  @override
  String get statusServiceActive => 'Serviço Ativo';

  @override
  String get statusServiceInactive => 'Serviço Inativo';

  @override
  String get startService => 'INICIAR SERVIÇO';

  @override
  String get stopService => 'PARAR SERVIÇO';

  @override
  String get settingsUI => 'Interface de Usuário';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsUIFont => 'Fonte da Interface';

  @override
  String get settingsFontSize => 'Tamanho da Fonte';

  @override
  String get settingsAccentColor => 'Cor de Destaque';

  @override
  String get settingsNotifications => 'Notificações';

  @override
  String get settingsToastPosition => 'Posição dos Avisos';

  @override
  String get settingsToastPositionTopRight => 'Superior Direito';

  @override
  String get settingsToastPositionBottomRight => 'Inferior Direito';

  @override
  String get settingsToastPositionTopLeft => 'Superior Esquerdo';

  @override
  String get settingsToastPositionBottomLeft => 'Inferior Esquerdo';

  @override
  String get settingsToastMargin => 'Margem dos Avisos';

  @override
  String get settingsAdvanced => 'Configurações Avançadas';

  @override
  String get settingsMinLogLevel => 'Nivel Mínimo de Log';

  @override
  String get settingsMinLogLevelDesc => 'Controla quantos logs são capturados.';

  @override
  String get settingsDebugMode => 'Modo Debug';

  @override
  String get settingsDebugDesc =>
      'Habilitar interface de diagnósticos adicionais.';

  @override
  String get appInfo => 'Informações do Aplicativo';

  @override
  String get settingsVersion => 'Versão do App';

  @override
  String get settingsBuildDate => 'Data da Build';

  @override
  String get appDeveloper => 'Desenvolvedor';

  @override
  String get appContact => 'Contato';

  @override
  String get labelsAutoScroll => 'Rolagem Automática';

  @override
  String get buttonsClear => 'Limpar';

  @override
  String get buttonsExport => 'Exportar';

  @override
  String get licenseInfo => 'Informações da Licença';

  @override
  String get licenseDeviceId => 'ID do Dispositivo';

  @override
  String get licenseSerialKey => 'Chave Serial';

  @override
  String get licenseActivation => 'Ativação';

  @override
  String get licenseSerialPlaceholder => 'Digite a Chave Serial';

  @override
  String get licenseSerialPlaceholderDesc =>
      'Digite sua chave serial para desbloquear todos os recursos.';

  @override
  String get statusActivated => 'Ativado';

  @override
  String get statusTrial => 'Avaliação / Trial';

  @override
  String get buttonsActivate => 'ATIVAR';

  @override
  String get buttonsImport => 'IMPORTAR ARQUIVO';

  @override
  String get testToastMessage => 'Esta é uma notificação de teste! 🎉';

  @override
  String get buttonsTestToast => 'TESTAR AVISO';

  @override
  String get helpMotionRange =>
      'Intervalo de movimento onde o dispositivo reporta mudança de valor. Corresponde ao intervalo do ENCODER.';

  @override
  String get helpTotalStrength =>
      'Força Global: Define a potência máxima de saída de todos os efeitos.';

  @override
  String get helpStaticDampening =>
      'Adiciona força de amortecimento no intervalo normal. Tenta resistir ao movimento.';

  @override
  String get helpDynamicDampening =>
      'Força de amortecimento adicional. Depende de regras complexas baseadas na força total.';

  @override
  String get helpPowerLimit =>
      'Controla a potência geral do dispositivo. Depende da fonte e aquecimento do motor.';

  @override
  String get helpBrakingLimit =>
      'Dissipar o excesso de voltagem no resistor de frenagem evita que a fonte desligue.';

  @override
  String get helpPolePairs =>
      'Número de pares de polos do motor (ímãs ÷ 2). Motores de hoverboard costumam ter 15.';

  @override
  String get helpAmplifierGain =>
      'Ajuste de sensibilidade para o driver do motor.';

  @override
  String get helpPGain =>
      'Proporcional (P): Define quão rápido o motor reage ao erro de posição.';

  @override
  String get helpIGain =>
      'Ganho integral para limitar o erro em estado estacionário.';

  @override
  String get helpEncoderDir => 'Inverte a leitura do encoder do motor.';

  @override
  String get helpForceDir => 'Inverte a direção da força de saída.';

  @override
  String get helpDebugTorque =>
      'Envia valores brutos de torque para os logs para depuração.';

  @override
  String get helpCalibrationSpeed =>
      'Velocidade de movimento durante a calibração.';

  @override
  String get helpCalibrationMagnitude =>
      'Potência com que a sequência de calibração inicial é executada.';

  @override
  String get helpEncoderCpr => 'Pulsos por Revolução (CPR) do encoder.';

  @override
  String get helpSpeedBuffer =>
      'Tamanho do buffer usado para suavizar o cálculo de velocidade.';

  @override
  String get helpPositionSmoothing =>
      'Fator de suavização para o sinal de posição (0-255).';

  @override
  String get axisRawValue => 'Valor Bruto';

  @override
  String get axisMin => 'Mín';

  @override
  String get axisMax => 'Máx';

  @override
  String get axisInvert => 'Inverter';

  @override
  String get axisSmoothing => 'Suavização';

  @override
  String get axisEditMapping => 'Editar Mapeamento';

  @override
  String get helpAxisMin => 'Valor mínimo detectado para este eixo.';

  @override
  String get helpAxisMax => 'Valor máximo detectado para este eixo.';

  @override
  String get helpAxisSmoothing => 'Fator de suavização para o sinal analógico.';

  @override
  String get helpAxisInvert => 'Inverte a direção do eixo.';

  @override
  String get helpEffectMotionRange =>
      'Faixa de movimento para o loop de efeitos.';

  @override
  String get helpEffectTotalStrength => 'Ganho mestre para todos os efeitos.';

  @override
  String get helpEffectSoftStopStrength =>
      'Força aplicada ao atingir o limite do soft stop.';

  @override
  String get helpEffectSoftStopRange =>
      'Graus antes do limite onde o soft stop começa.';

  @override
  String get helpEffectSoftStopDampening =>
      'Amortecimento aplicado durante o soft stop.';

  @override
  String get helpEffectIntegratedSpring =>
      'Força de mola de centralização constante.';

  @override
  String get helpEffectStaticDampening =>
      'Resistência ao movimento baseada na velocidade.';

  @override
  String get helpEffectDynamicDampening =>
      'Resistência que escala com outros efeitos.';

  @override
  String get helpEffectDxConstant =>
      'Força dos efeitos de Força Constante do DirectX.';

  @override
  String get helpEffectDxPeriodic => 'Força dos efeitos Periódicos do DirectX.';

  @override
  String get helpEffectDxSpring => 'Força dos efeitos de Mola do DirectX.';

  @override
  String get helpEffectInvertForce =>
      'Inverter a direção das forças geradas pelo jogo.';

  @override
  String get helpToolsFfb =>
      'Teste efeitos de FFB individuais. Sliders voltam a 0 ao soltar.';

  @override
  String get helpToolsMaintenance =>
      'PERIGO: Estas operações podem reiniciar ou apagar suas configurações.';

  @override
  String get helpToolsMapping =>
      'Serviço de fundo para mapear entradas de hardware para teclado/botões virtuais.';
}
