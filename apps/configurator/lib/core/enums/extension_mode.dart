enum ExtensionMode {
  none(0),
  spiCustom(1),
  spi3xCD4021(2),
  spi3xSN74HC165(3),
  spiTmStyle(4),
  spiVPC(5);

  final int value;
  const ExtensionMode(this.value);

  static ExtensionMode fromValue(int value) {
    return ExtensionMode.values.firstWhere(
      (e) => e.value == value,
      orElse: () => ExtensionMode.none,
    );
  }
}
