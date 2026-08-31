// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'TCal';

  @override
  String get today => 'Hôm nay';

  @override
  String get calendar => 'Lịch';

  @override
  String get agenda => 'Lịch biểu';

  @override
  String get settings => 'Cài đặt';

  @override
  String get emptyEvents => 'Chưa có sự kiện';
}
