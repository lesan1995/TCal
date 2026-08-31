import 'package:calendar_core/calendar_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'features/calendar/month_calendar.dart';
import 'l10n/app_localizations.dart';
import 'providers/events_provider.dart';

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

class _HomeScreen extends ConsumerStatefulWidget {
  const _HomeScreen();

  @override
  ConsumerState<_HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<_HomeScreen> {
  var _selectedTab = 0;
  late DateTime _visibleMonth;

  @override
  void initState() {
    super.initState();
    _visibleMonth = DateUtils.dateOnly(DateTime.now());
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final now = DateTime.now();
    final today = CivilDate.checked(now.year, now.month, now.day);
    final events = ref.watch(eventsProvider);
    final pages = <Widget>[
      Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
            child: Row(
              children: [
                Text(
                  strings.today,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const Spacer(),
                IconButton(
                  tooltip: 'Tháng trước',
                  onPressed: () => setState(
                    () => _visibleMonth = DateTime(
                      _visibleMonth.year,
                      _visibleMonth.month - 1,
                    ),
                  ),
                  icon: const Icon(Icons.chevron_left),
                ),
                Text('${_visibleMonth.month}/${_visibleMonth.year}'),
                IconButton(
                  tooltip: 'Tháng sau',
                  onPressed: () => setState(
                    () => _visibleMonth = DateTime(
                      _visibleMonth.year,
                      _visibleMonth.month + 1,
                    ),
                  ),
                  icon: const Icon(Icons.chevron_right),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Text('Hôm nay: ${today.day}/${today.month}/${today.year}'),
          ),
          Expanded(child: MonthCalendar(month: _visibleMonth)),
        ],
      ),
      events.when(
        data: (items) => items.isEmpty
            ? Center(child: Text(strings.emptyEvents))
            : ListView.builder(
                itemCount: items.length,
                itemBuilder: (context, index) =>
                    ListTile(title: Text(items[index].title)),
              ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => const Center(child: Text('Không thể tải sự kiện')),
      ),
      const Center(child: Text('Tùy chọn lịch và lời nhắc')),
    ];
    return Scaffold(
      appBar: AppBar(title: Text(strings.appTitle)),
      body: pages[_selectedTab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedTab,
        onDestinationSelected: (value) => setState(() => _selectedTab = value),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.calendar_month_outlined),
            label: strings.calendar,
          ),
          NavigationDestination(
            icon: const Icon(Icons.view_agenda_outlined),
            label: strings.agenda,
          ),
          NavigationDestination(
            icon: const Icon(Icons.settings_outlined),
            label: strings.settings,
          ),
        ],
      ),
    );
  }
}
