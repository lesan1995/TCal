import 'civil_date.dart';
import 'civil_date_key.dart';

final class ResolvedOccurrence {
  const ResolvedOccurrence({
    required this.originalCivilDate,
    this.displayCivilDate,
  });

  final CivilDate originalCivilDate;
  final CivilDate? displayCivilDate;

  int get originalOccurrenceCivilDateKey =>
      CivilDateKey.encode(originalCivilDate);

  bool get isSkipped => displayCivilDate == null;
}
