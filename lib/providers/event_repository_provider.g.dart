// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(tCalDatabase)
final tCalDatabaseProvider = TCalDatabaseProvider._();

final class TCalDatabaseProvider
    extends $FunctionalProvider<TCalDatabase, TCalDatabase, TCalDatabase>
    with $Provider<TCalDatabase> {
  TCalDatabaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tCalDatabaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tCalDatabaseHash();

  @$internal
  @override
  $ProviderElement<TCalDatabase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  TCalDatabase create(Ref ref) {
    return tCalDatabase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TCalDatabase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TCalDatabase>(value),
    );
  }
}

String _$tCalDatabaseHash() => r'841c3fb88b83e72b6fc1ad8ba09c4d552b7f7161';

@ProviderFor(eventRepository)
final eventRepositoryProvider = EventRepositoryProvider._();

final class EventRepositoryProvider
    extends
        $FunctionalProvider<EventRepository, EventRepository, EventRepository>
    with $Provider<EventRepository> {
  EventRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'eventRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$eventRepositoryHash();

  @$internal
  @override
  $ProviderElement<EventRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  EventRepository create(Ref ref) {
    return eventRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EventRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EventRepository>(value),
    );
  }
}

String _$eventRepositoryHash() => r'922ffcb2718db68353d6bd0971a00018ecedce47';
