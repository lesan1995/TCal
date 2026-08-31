import 'package:calendar_core/calendar_core.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'event_repository_provider.dart';

part 'events_provider.g.dart';

@riverpod
Stream<List<CalendarEvent>> events(Ref ref) =>
    ref.watch(eventRepositoryProvider).watchEvents();
