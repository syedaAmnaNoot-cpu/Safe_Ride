
import 'package:flutter_test/flutter_test.dart';
import 'package:fyp_project/main.dart';

void main() {
  testWidgets('SafeRide app test', (WidgetTester tester) async {
    await tester.pumpWidget(const SafeRideApp());

    expect(find.text('SafeRide'), findsOneWidget);
  });
}
