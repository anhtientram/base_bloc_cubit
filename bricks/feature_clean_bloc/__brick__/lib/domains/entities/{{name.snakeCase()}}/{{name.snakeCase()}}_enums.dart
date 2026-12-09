enum {{name.pascalCase()}}ItemStatus {
  active('active'),
  inactive('inactive'),
  unknown('unknown');

  const {{name.pascalCase()}}ItemStatus(this.rawValue);

  final String rawValue;

  bool get isActive => this == {{name.pascalCase()}}ItemStatus.active;

  static {{name.pascalCase()}}ItemStatus fromRaw(String? value) {
    final normalized = value?.trim().toLowerCase();
    for (final status in {{name.pascalCase()}}ItemStatus.values) {
      if (status.rawValue == normalized) {
        return status;
      }
    }
    return {{name.pascalCase()}}ItemStatus.unknown;
  }
}
