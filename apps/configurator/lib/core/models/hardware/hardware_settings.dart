class HardwareSettings {
  final int encoderCpr;
  final int powerLimit;
  final int brakingLimit;
  final int amplifierGain;
  final int polePairs;
  final int calibrationSpeed;
  final int calibrationMagnitude;
  final int forceEnabled;
  final int encoderDirection;
  final int forceDirection;
  final int debugTorque;
  final int proportionalGain;
  final int integralGain;
  final int positionSmoothing;
  final int speedBufferSize;

  const HardwareSettings({
    required this.encoderCpr,
    required this.powerLimit,
    required this.brakingLimit,
    required this.amplifierGain,
    required this.polePairs,
    required this.calibrationSpeed,
    required this.calibrationMagnitude,
    required this.forceEnabled,
    required this.encoderDirection,
    required this.forceDirection,
    required this.debugTorque,
    required this.proportionalGain,
    required this.integralGain,
    required this.positionSmoothing,
    required this.speedBufferSize,
  });

  HardwareSettings copyWith({
    int? encoderCpr,
    int? powerLimit,
    int? brakingLimit,
    int? amplifierGain,
    int? polePairs,
    int? calibrationSpeed,
    int? calibrationMagnitude,
    int? forceEnabled,
    int? encoderDirection,
    int? forceDirection,
    int? debugTorque,
    int? proportionalGain,
    int? integralGain,
    int? positionSmoothing,
    int? speedBufferSize,
  }) {
    return HardwareSettings(
      encoderCpr: encoderCpr ?? this.encoderCpr,
      powerLimit: powerLimit ?? this.powerLimit,
      brakingLimit: brakingLimit ?? this.brakingLimit,
      amplifierGain: amplifierGain ?? this.amplifierGain,
      polePairs: polePairs ?? this.polePairs,
      calibrationSpeed: calibrationSpeed ?? this.calibrationSpeed,
      calibrationMagnitude: calibrationMagnitude ?? this.calibrationMagnitude,
      forceEnabled: forceEnabled ?? this.forceEnabled,
      encoderDirection: encoderDirection ?? this.encoderDirection,
      forceDirection: forceDirection ?? this.forceDirection,
      debugTorque: debugTorque ?? this.debugTorque,
      proportionalGain: proportionalGain ?? this.proportionalGain,
      integralGain: integralGain ?? this.integralGain,
      positionSmoothing: positionSmoothing ?? this.positionSmoothing,
      speedBufferSize: speedBufferSize ?? this.speedBufferSize,
    );
  }
}
