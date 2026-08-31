import 'civil_date.dart';

enum OccurrenceOverrideType { skip, replace }

final class EventOccurrenceOverride {
  const EventOccurrenceOverride.skip(this.originalDate)
    : type = OccurrenceOverrideType.skip,
      replacementDate = null;

  const EventOccurrenceOverride.replace(this.originalDate, this.replacementDate)
    : type = OccurrenceOverrideType.replace;

  final CivilDate originalDate;
  final OccurrenceOverrideType type;
  final CivilDate? replacementDate;
}

final class OccurrenceOverrideApplier {
  const OccurrenceOverrideApplier._();

  static Iterable<CivilDate> apply(
    Iterable<CivilDate> originals,
    Iterable<EventOccurrenceOverride> overrides,
  ) sync* {
    final byOriginal = {
      for (final value in overrides) value.originalDate: value,
    };
    for (final original in originals) {
      final override = byOriginal[original];
      if (override == null) {
        yield original;
      } else if (override.type == OccurrenceOverrideType.replace) {
        yield override.replacementDate!;
      }
    }
  }
}
