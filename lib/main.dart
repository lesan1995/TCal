import 'package:calendar_core/calendar_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'features/calendar/month_calendar.dart';
import 'l10n/app_localizations.dart';
import 'providers/events_provider.dart';
import 'providers/event_repository_provider.dart';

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
  var _agendaQuery = '';
  late DateTime _visibleMonth;
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    _visibleMonth = DateUtils.dateOnly(DateTime.now());
    _selectedDate = _visibleMonth;
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final now = DateTime.now();
    final events = ref.watch(eventsProvider);
    final eventItems = switch (events) {
      AsyncData(:final value) => value,
      _ => const <CalendarEvent>[],
    };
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
                  onPressed:
                      _visibleMonth.year == CivilDate.minYear &&
                          _visibleMonth.month == 1
                      ? null
                      : () => setState(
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
                  onPressed:
                      _visibleMonth.year == CivilDate.maxYear &&
                          _visibleMonth.month == 12
                      ? null
                      : () => setState(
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
            child: Text(
              'Đã chọn: ${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
            ),
          ),
          Expanded(
            child: MonthCalendar(
              month: _visibleMonth,
              eventDateKeys: {
                for (final event in eventItems)
                  if (event.solarDate != null)
                    CivilDateKey.encode(event.solarDate!),
              },
              onDateSelected: (date) => setState(() => _selectedDate = date),
            ),
          ),
        ],
      ),
      events.when(
        data: (items) {
          final filtered = items
              .where(
                (event) =>
                    event.title.toLowerCase().contains(
                      _agendaQuery.toLowerCase(),
                    ) ||
                    (event.note?.toLowerCase().contains(
                          _agendaQuery.toLowerCase(),
                        ) ??
                        false),
              )
              .toList(growable: false);
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: SearchBar(
                  hintText: 'Tìm sự kiện',
                  leading: const Icon(Icons.search),
                  onChanged: (value) => setState(() => _agendaQuery = value),
                ),
              ),
              Expanded(
                child: filtered.isEmpty
                    ? Center(child: Text(strings.emptyEvents))
                    : ListView.builder(
                        itemCount: filtered.length,
                        itemBuilder: (context, index) => ListTile(
                          title: Text(filtered[index].title),
                          subtitle: filtered[index].note == null
                              ? null
                              : Text(filtered[index].note!),
                          onTap: () =>
                              _createEvent(context, existing: filtered[index]),
                          trailing: IconButton(
                            tooltip: 'Xóa sự kiện',
                            icon: const Icon(Icons.delete_outline),
                            onPressed: () => ref
                                .read(eventRepositoryProvider)
                                .softDelete(filtered[index].id),
                          ),
                        ),
                      ),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => const Center(child: Text('Không thể tải sự kiện')),
      ),
      const Center(child: Text('Tùy chọn lịch và lời nhắc')),
    ];
    return Scaffold(
      appBar: AppBar(title: Text(strings.appTitle)),
      body: pages[_selectedTab],
      floatingActionButton: _selectedTab == 1
          ? FloatingActionButton.extended(
              onPressed: () => _createEvent(context),
              icon: const Icon(Icons.add),
              label: const Text('Tạo sự kiện'),
            )
          : null,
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

  Future<void> _createEvent(
    BuildContext context, {
    CalendarEvent? existing,
  }) async {
    final titleController = TextEditingController(text: existing?.title);
    final noteController = TextEditingController(text: existing?.note);
    final input = await showModalBottomSheet<(String, String)>(
      context: context,
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: EdgeInsets.fromLTRB(
          24,
          24,
          24,
          24 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              existing == null ? 'Sự kiện dương lịch' : 'Chỉnh sửa sự kiện',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            TextField(
              controller: titleController,
              autofocus: true,
              decoration: const InputDecoration(labelText: 'Tiêu đề'),
            ),
            TextField(
              controller: noteController,
              decoration: const InputDecoration(labelText: 'Ghi chú'),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => Navigator.pop(context, (
                titleController.text,
                noteController.text,
              )),
              child: const Text('Lưu'),
            ),
          ],
        ),
      ),
    );
    final title = input?.$1.trim();
    final note = input?.$2.trim();
    titleController.dispose();
    noteController.dispose();
    if (title == null || title.isEmpty || !context.mounted) return;
    final now = _selectedDate;
    await ref
        .read(eventRepositoryProvider)
        .save(
          CalendarEvent(
            id: existing?.id ?? now.microsecondsSinceEpoch.toString(),
            title: title,
            note: note?.isEmpty ?? true ? null : note,
            calendarType: CalendarType.solar,
            allDay: true,
            solarDate:
                existing?.solarDate ??
                CivilDate.checked(now.year, now.month, now.day),
            recurrence:
                existing?.recurrence ??
                const RecurrenceRule(
                  calendarType: CalendarType.solar,
                  frequency: RecurrenceFrequency.none,
                ),
          ),
        );
  }
}
