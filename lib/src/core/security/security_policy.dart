class SecurityPolicy {
  const SecurityPolicy({
    required this.requiresBiometricUnlock,
    required this.requiresDeviceBinding,
    required this.allowsScreenshots,
  });

  final bool requiresBiometricUnlock;
  final bool requiresDeviceBinding;
  final bool allowsScreenshots;

  static const launchDefault = SecurityPolicy(
    requiresBiometricUnlock: true,
    requiresDeviceBinding: true,
    allowsScreenshots: false,
  );
}
