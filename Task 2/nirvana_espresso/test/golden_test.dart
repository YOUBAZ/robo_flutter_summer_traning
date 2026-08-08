@Tags(<String>['golden'])
library;

// Renders each screen at phone size and writes a PNG under test/goldens.
// Run with: flutter test --run-skipped --update-goldens test/golden_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nirvana_espresso/core/app_theme.dart';
import 'package:nirvana_espresso/screens/home_screen.dart';
import 'package:nirvana_espresso/screens/login_screen.dart';
import 'package:nirvana_espresso/screens/splash_screen.dart';

import 'test_fonts.dart';

Future<void> _precacheImages(WidgetTester tester) async {
  await tester.runAsync(() async {
    for (final Element element in find.byType(Image).evaluate()) {
      final Image image = element.widget as Image;
      await precacheImage(image.image, element);
    }
  });
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await loadTestFonts();
  });

  Future<void> shoot(
    WidgetTester tester,
    Widget screen,
    String name, {
    bool settle = true,
  }) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: screen,
      routes: <String, WidgetBuilder>{
        LoginScreen.route: (_) => const LoginScreen(),
        HomeScreen.route: (_) => const HomeScreen(),
      },
    ));
    await tester.pump();
    await _precacheImages(tester);
    if (settle) {
      await tester.pumpAndSettle();
    } else {
      await tester.pump(const Duration(milliseconds: 900));
    }

    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/$name.png'),
    );
  }

  testWidgets('splash', (WidgetTester tester) async {
    await shoot(tester, const SplashScreen(), 'splash', settle: false);
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
  });

  testWidgets('login', (WidgetTester tester) async {
    await shoot(tester, const LoginScreen(), 'login');
  });

  testWidgets('home', (WidgetTester tester) async {
    await shoot(tester, const HomeScreen(), 'home');
  });
}
