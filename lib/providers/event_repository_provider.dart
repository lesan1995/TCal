import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/event_repository.dart';
import '../data/drift_event_repository.dart';
import '../data/local/tcal_database.dart';

part 'event_repository_provider.g.dart';

@riverpod
TCalDatabase tCalDatabase(Ref ref) {
  final database = TCalDatabase();
  ref.onDispose(() {
    database.close();
  });
  return database;
}

@riverpod
EventRepository eventRepository(Ref ref) =>
    DriftEventRepository(ref.watch(tCalDatabaseProvider));
