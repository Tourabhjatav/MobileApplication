import 'package:flutter_test/flutter_test.dart';
import 'package:offline_gym/main.dart';

void main() {
  testWidgets('App launches correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const OfflineGymApp());
    expect(find.text('OFFLINE GYM'), findsOneWidget);
  });
}
