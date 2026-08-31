import 'package:calendar_core/calendar_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'l10n/app_localizations.dart';
import 'features/calendar/month_calendar.dart';

void main() => runApp(const ProviderScope(child: TCalApp()));

class TCalApp extends StatelessWidget {
  const TCalApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'TCal',
    debugShowCheckedModeBanner: false,
    locale: const Locale('vi'),
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF006C4F)),
    ),
    home: const _HomeScreen(),
  );
}

class _HomeScreen extends StatelessWidget {
  const _HomeScreen();

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final now = DateTime.now();
    final today = CivilDate.checked(now.year, now.month, now.day);
    return Scaffold(
      appBar: AppBar(title: Text(localizations.appTitle)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
            child: Row(
              children: [
                Text(
                  localizations.today,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const Spacer(),
                Text('${today.day}/${today.month}/${today.year}'),
              ],
            ),
          ),
          Expanded(child: MonthCalendar(month: now)),
        ],
      ),
    );
  }
}
