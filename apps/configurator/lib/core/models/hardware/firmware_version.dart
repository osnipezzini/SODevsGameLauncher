class FirmwareVersion {
  final int releaseType;
  final int major;
  final int minor;
  final int patch;

  const FirmwareVersion({
    required this.releaseType,
    required this.major,
    required this.minor,
    required this.patch,
  });

  @override
  String toString() {
    return '$major.$minor.$patch${releaseType != 0 ? "-beta$releaseType" : ""}';
  }

  factory FirmwareVersion.empty() {
    return const FirmwareVersion(releaseType: 0, major: 0, minor: 0, patch: 0);
  }
}
