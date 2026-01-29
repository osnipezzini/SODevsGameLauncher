enum HardwareSettingId {
  directXConstantDirection(0),
  directXSpring(1),
  directXConstant(2),
  directXPeriodic(3),
  totalEffectStrength(4),
  motionRange(5, is16Bit: true),
  softStopStrength(6),
  softStopRange(7),
  staticDampening(8, is16Bit: true),
  softStopDampening(9, is16Bit: true),
  dynamicDampening(10, is16Bit: true),
  integratedSpring(43),

  forceEnabled(11),
  debugTorque(12),
  amplifierGain(13),
  calibrationMagnitude(15),
  calibrationSpeed(16),
  powerLimit(17),
  brakingLimit(18),
  positionSmoothing(19),
  speedBufferSize(20),
  encoderDirection(21),
  forceInvert(22),
  polePairs(23),
  encoderCPR(24, is16Bit: true),
  pGain(25),
  iGain(26, is16Bit: true),
  resetCenterOnZ0(41),

  extensionMode(27),
  pinMode(28),
  buttonMode(29),

  spiMode(30),
  spiLatchMode(31),
  spiLatchDelay(32),
  spiClkPulseLength(33),

  adcMin(34, is16Bit: true),
  adcMax(35, is16Bit: true),
  adcButtonLow(36),
  adcButtonHigh(37),
  adcSmoothing(38),
  adcInvert(39);

  final int value;
  final bool is16Bit;
  const HardwareSettingId(this.value, {this.is16Bit = false});

  static HardwareSettingId? fromValue(int value) {
    for (var id in HardwareSettingId.values) {
      if (id.value == value) return id;
    }
    return null;
  }
}
