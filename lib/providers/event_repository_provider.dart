import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/event_repository.dart';

part 'event_repository_provider.g.dart';

@riverpod
EventRepository eventRepository(Ref ref) => InMemoryEventRepository();
