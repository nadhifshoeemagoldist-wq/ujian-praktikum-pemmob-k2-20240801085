import 'package:flutter_test/flutter_test.dart';
import 'package:ujian_praktikum/main.dart';

void main() {
  testWidgets('3. Widget Test: Memastikan judul AppBar memuat format NIM #085 dan tombol masuk', (WidgetTester tester) async {
    // Build app widget
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    // Verify Splash Screen elements
    expect(find.text('#085 | Campus Lost & Found'), findsOneWidget);
    expect(find.text('Masuk Layanan Lost & Found'), findsOneWidget);

    // Tap button to enter home screen
    await tester.tap(find.text('Masuk Layanan Lost & Found'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.pump();

    // Verify AppBar on HomeScreen contains #085
    expect(find.text('#085 | Campus Lost & Found'), findsOneWidget);
  });
}
