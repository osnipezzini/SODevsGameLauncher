class GpioSettings {
  final List<int> pinMode;
  final List<int> buttonMode;
  final int extensionMode;
  final int spiMode;
  final int spiLatchMode;
  final int spiLatchDelay;
  final int spiClkPulseLength;

  const GpioSettings({
    required this.pinMode,
    required this.buttonMode,
    required this.extensionMode,
    required this.spiMode,
    required this.spiLatchMode,
    required this.spiLatchDelay,
    required this.spiClkPulseLength,
  });

  GpioSettings copyWith({
    List<int>? pinMode,
    List<int>? buttonMode,
    int? extensionMode,
    int? spiMode,
    int? spiLatchMode,
    int? spiLatchDelay,
    int? spiClkPulseLength,
  }) {
    return GpioSettings(
      pinMode: pinMode ?? this.pinMode,
      buttonMode: buttonMode ?? this.buttonMode,
      extensionMode: extensionMode ?? this.extensionMode,
      spiMode: spiMode ?? this.spiMode,
      spiLatchMode: spiLatchMode ?? this.spiLatchMode,
      spiLatchDelay: spiLatchDelay ?? this.spiLatchDelay,
      spiClkPulseLength: spiClkPulseLength ?? this.spiClkPulseLength,
    );
  }
}
