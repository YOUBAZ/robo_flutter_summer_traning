import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nirvana_espresso/core/app_theme.dart';
import 'package:nirvana_espresso/main.dart';
import 'package:nirvana_espresso/screens/home_screen.dart';
import 'package:nirvana_espresso/screens/login_screen.dart';
import 'package:nirvana_espresso/screens/splash_screen.dart';

import 'test_fonts.dart';

/// Renders [screen] on a phone sized surface so lazily built slivers and
/// horizontal chip lists lay out the same way they do on a device.
Future<void> pumpPhone(WidgetTester tester, Widget screen) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(MaterialApp(
    theme: AppTheme.light,
    home: screen,
    routes: <String, WidgetBuilder>{HomeScreen.route: (_) => const HomeScreen()},
  ));
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await loadTestFonts();
  });

  testWidgets('splash hands over to the login screen', (WidgetTester tester) async {
    await tester.pumpWidget(const NirvanaEspressoApp());

    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.text('Nirvana Espresso'), findsOneWidget);

    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    expect(find.byType(LoginScreen), findsOneWidget);
  });

  testWidgets('login rejects an invalid form', (WidgetTester tester) async {
    await pumpPhone(tester, const LoginScreen());

    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pumpAndSettle();

    expect(find.text('Please enter your email'), findsOneWidget);
    expect(find.text('Please enter your password'), findsOneWidget);
  });

  testWidgets('a short password is rejected', (WidgetTester tester) async {
    await pumpPhone(tester, const LoginScreen());

    await tester.enterText(find.byType(TextFormField).first, 'sam@coffee.com');
    await tester.enterText(find.byType(TextFormField).last, '123');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pumpAndSettle();

    expect(find.text('Password must be at least 6 characters'), findsOneWidget);
    expect(find.byType(HomeScreen), findsNothing);
  });

  testWidgets('valid credentials open the home screen', (WidgetTester tester) async {
    await pumpPhone(tester, const LoginScreen());

    await tester.enterText(find.byType(TextFormField).first, 'sam@coffee.com');
    await tester.enterText(find.byType(TextFormField).last, 'espresso123');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pumpAndSettle();

    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('Caffe Mocha'), findsOneWidget);
  });

  testWidgets('category chips filter the grid', (WidgetTester tester) async {
    await pumpPhone(tester, const HomeScreen());

    expect(find.text('Caffe Mocha'), findsOneWidget); // a Latte
    expect(find.text('Flat White'), findsOneWidget); // a Machiato

    await tester.tap(find.text('Latte'));
    await tester.pumpAndSettle();

    expect(find.text('Caffe Mocha'), findsOneWidget);
    expect(find.text('Flat White'), findsNothing);
  });

  testWidgets('searching narrows the results', (WidgetTester tester) async {
    await pumpPhone(tester, const HomeScreen());

    await tester.enterText(find.byType(TextField).first, 'flat');
    await tester.pumpAndSettle();

    expect(find.text('Flat White'), findsOneWidget);
    expect(find.text('Caffe Mocha'), findsNothing);

    await tester.enterText(find.byType(TextField).first, 'zzzz');
    await tester.pumpAndSettle();

    expect(find.text('No coffee matches your search'), findsOneWidget);
  });

  testWidgets('adding a coffee updates the bag badge', (WidgetTester tester) async {
    await pumpPhone(tester, const HomeScreen());

    await tester.tap(find.byIcon(Icons.add_rounded).first);
    await tester.pump();

    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('tapping a nav tab swaps the body', (WidgetTester tester) async {
    await pumpPhone(tester, const HomeScreen());

    await tester.tap(find.byIcon(Icons.favorite_border_rounded));
    await tester.pumpAndSettle();

    expect(find.text('Favorites is coming soon'), findsOneWidget);
    expect(find.text('Caffe Mocha'), findsNothing);
  });
}
