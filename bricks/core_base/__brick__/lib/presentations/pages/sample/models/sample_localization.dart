import '../../../../domains/entities/sample/sample_enums.dart';
import '../../../../l10n/gen/l10n.dart';

extension SampleLocalizationX on AppLocalization {
  String sampleItemStatusLabel(SampleItemStatus? value) => switch (value) {
    SampleItemStatus.active => sampleStatusActive,
    SampleItemStatus.inactive => sampleStatusInactive,
    SampleItemStatus.unknown || null => sampleStatusUnknown,
  };
}
