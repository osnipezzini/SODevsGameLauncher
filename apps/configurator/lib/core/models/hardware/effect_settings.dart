class EffectSettings {
  final int motionRange;
  final int totalEffectStrength;
  final int integratedSpringStrength;
  final int staticDampeningStrength;
  final int dynamicDampeningStrength;
  final int softStopStrength;
  final int softStopRange;
  final int softStopDampeningStrength;
  final int directXConstantStrength;
  final int directXPeriodicStrength;
  final int directXSpringStrength;
  final int directXConstantDirection;

  const EffectSettings({
    required this.motionRange,
    required this.totalEffectStrength,
    required this.integratedSpringStrength,
    required this.staticDampeningStrength,
    required this.dynamicDampeningStrength,
    required this.softStopStrength,
    required this.softStopRange,
    required this.softStopDampeningStrength,
    required this.directXConstantStrength,
    required this.directXPeriodicStrength,
    required this.directXSpringStrength,
    required this.directXConstantDirection,
  });

  EffectSettings copyWith({
    int? motionRange,
    int? totalEffectStrength,
    int? integratedSpringStrength,
    int? staticDampeningStrength,
    int? dynamicDampeningStrength,
    int? softStopStrength,
    int? softStopRange,
    int? softStopDampeningStrength,
    int? directXConstantStrength,
    int? directXPeriodicStrength,
    int? directXSpringStrength,
    int? directXConstantDirection,
  }) {
    return EffectSettings(
      motionRange: motionRange ?? this.motionRange,
      totalEffectStrength: totalEffectStrength ?? this.totalEffectStrength,
      integratedSpringStrength:
          integratedSpringStrength ?? this.integratedSpringStrength,
      staticDampeningStrength:
          staticDampeningStrength ?? this.staticDampeningStrength,
      dynamicDampeningStrength:
          dynamicDampeningStrength ?? this.dynamicDampeningStrength,
      softStopStrength: softStopStrength ?? this.softStopStrength,
      softStopRange: softStopRange ?? this.softStopRange,
      softStopDampeningStrength:
          softStopDampeningStrength ?? this.softStopDampeningStrength,
      directXConstantStrength:
          directXConstantStrength ?? this.directXConstantStrength,
      directXPeriodicStrength:
          directXPeriodicStrength ?? this.directXPeriodicStrength,
      directXSpringStrength:
          directXSpringStrength ?? this.directXSpringStrength,
      directXConstantDirection:
          directXConstantDirection ?? this.directXConstantDirection,
    );
  }
}
