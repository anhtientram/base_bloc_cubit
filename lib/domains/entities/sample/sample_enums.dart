enum SampleItemStatus {
  active('active'),
  inactive('inactive'),
  unknown('unknown');

  const SampleItemStatus(this.rawValue);

  final String rawValue;

  bool get isActive => this == SampleItemStatus.active;

  static SampleItemStatus fromRaw(String? value) {
    final normalized = value?.trim().toLowerCase();
    for (final status in SampleItemStatus.values) {
      if (status.rawValue == normalized) {
        return status;
      }
    }
    return SampleItemStatus.unknown;
  }
}
