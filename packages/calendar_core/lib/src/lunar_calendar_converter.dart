import 'civil_date.dart';
import 'lunar_date.dart';

/// Runtime contract for Vietnamese lunar/solar conversion in Asia/Ho_Chi_Minh.
/// Implementations must support only the published CivilDate range.
abstract interface class LunarCalendarConverter {
  LunarDate solarToLunar(CivilDate date);

  CivilDate lunarToSolar(LunarDate date);
}

final class UnsupportedLunarCalendarConverter
    implements LunarCalendarConverter {
  const UnsupportedLunarCalendarConverter();

  Never _unsupported() => throw UnsupportedError(
    'Vietnamese lunar conversion is not available until the verified calendar engine is installed.',
  );

  @override
  LunarDate solarToLunar(CivilDate date) => _unsupported();

  @override
  CivilDate lunarToSolar(LunarDate date) => _unsupported();
}
