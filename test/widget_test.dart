import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tcal/data/event_repository.dart';
import 'package:tcal/main.dart';
import 'package:tcal/providers/event_repository_provider.dart';

void main() {
  testWidgets('renders the Vietnamese TCal shell', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          eventRepositoryProvider.overrideWithValue(InMemoryEventRepository()),
        ],
        child: const TCalApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('TCal'), findsOneWidget);
    expect(find.text('Hôm nay'), findsOneWidget);
    expect(find.byTooltip('Tháng trước'), findsOneWidget);
    expect(find.byTooltip('Tháng sau'), findsOneWidget);

    await tester.tap(find.text('Lịch biểu'));
    await tester.pumpAndSettle();
    expect(find.text('Chưa có sự kiện'), findsOneWidget);
    expect(find.text('Tạo sự kiện'), findsOneWidget);
  });
}
