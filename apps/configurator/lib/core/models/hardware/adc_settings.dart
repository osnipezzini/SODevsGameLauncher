class AdcSettings {
  final List<int> raxisMin;
  final List<int> raxisMax;
  final List<int> raxisSmoothing;
  final List<int> raxisToButtonLow;
  final List<int> raxisToButtonHigh;
  final List<int> raxisInvert;

  const AdcSettings({
    required this.raxisMin,
    required this.raxisMax,
    required this.raxisSmoothing,
    required this.raxisToButtonLow,
    required this.raxisToButtonHigh,
    required this.raxisInvert,
  });

  AdcSettings copyWith({
    List<int>? raxisMin,
    List<int>? raxisMax,
    List<int>? raxisSmoothing,
    List<int>? raxisToButtonLow,
    List<int>? raxisToButtonHigh,
    List<int>? raxisInvert,
  }) {
    return AdcSettings(
      raxisMin: raxisMin ?? this.raxisMin,
      raxisMax: raxisMax ?? this.raxisMax,
      raxisSmoothing: raxisSmoothing ?? this.raxisSmoothing,
      raxisToButtonLow: raxisToButtonLow ?? this.raxisToButtonLow,
      raxisToButtonHigh: raxisToButtonHigh ?? this.raxisToButtonHigh,
      raxisInvert: raxisInvert ?? this.raxisInvert,
    );
  }
}
