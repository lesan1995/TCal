import 'package:flutter_test/flutter_test.dart';
import 'package:tcal/main.dart';

void main() {
  testWidgets('renders the Vietnamese TCal shell', (tester) async {
    await tester.pumpWidget(const TCalApp());
    await tester.pumpAndSettle();

    expect(find.text('TCal'), findsOneWidget);
    expect(find.text('Hôm nay'), findsOneWidget);
    expect(find.text('Chưa có sự kiện'), findsOneWidget);
    expect(find.byTooltip('Tháng trước'), findsOneWidget);
    expect(find.byTooltip('Tháng sau'), findsOneWidget);
  });
}
