
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fitpulse/main.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('FitPulse navigates between Home and Workouts',
      (WidgetTester tester) async {
    await tester.pumpWidget(const FitPulseApp());
    await tester.pumpAndSettle();

    // Verify Home Screen
    expect(find.text('Hello, Athlete! 👋'), findsOneWidget);

    // Navigate to Workouts
    await tester.tap(find.text('Workouts').last);
    await tester.pumpAndSettle();

    // Verify Workout List Screen
    expect(find.text('Stay Consistent! 💪'), findsOneWidget);
    expect(find.text('All Workouts'), findsOneWidget);
    expect(find.text('Push Ups'), findsOneWidget);

    // Navigate back to Home
    await tester.tap(find.text('Home').last);
    await tester.pumpAndSettle();

    expect(find.text('Hello, Athlete! 👋'), findsOneWidget);
  });
}
