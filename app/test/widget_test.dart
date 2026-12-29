import 'package:flutter_test/flutter_test.dart';
import 'package:jobpilot/main.dart';

void main() {
  testWidgets('App shows the JobPilot placeholder', (tester) async {
    await tester.pumpWidget(const JobPilotApp());
    expect(find.text('JobPilot'), findsOneWidget);
  });
}
