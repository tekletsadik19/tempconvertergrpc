import 'package:flutter_test/flutter_test.dart';
import 'package:temp_conv_frontend/main.dart';

void main() {
  testWidgets('App loads smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const TempConvApp());

    // Verify that our title exists.
    expect(find.text('Temperature Converter (gRPC)'), findsOneWidget);
  });
}
