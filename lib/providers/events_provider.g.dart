// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'events_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(events)
final eventsProvider = EventsProvider._();

final class EventsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CalendarEvent>>,
          List<CalendarEvent>,
          Stream<List<CalendarEvent>>
        >
    with
        $FutureModifier<List<CalendarEvent>>,
        $StreamProvider<List<CalendarEvent>> {
  EventsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'eventsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$eventsHash();

  @$internal
  @override
  $StreamProviderElement<List<CalendarEvent>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<CalendarEvent>> create(Ref ref) {
    return events(ref);
  }
}

String _$eventsHash() => r'09581c1731656bf922fb40ea452bd35532712ad4';
