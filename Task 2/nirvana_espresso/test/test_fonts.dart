import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Loads the bundled fonts into the test binding.
///
/// Tests otherwise render with a placeholder font whose metrics differ from
/// Poppins, which changes how much text fits on screen.
Future<void> loadTestFonts() async {
  const Map<String, List<String>> families = <String, List<String>>{
    'Poppins': <String>[
      'assets/fonts/Poppins-Regular.ttf',
      'assets/fonts/Poppins-Medium.ttf',
      'assets/fonts/Poppins-SemiBold.ttf',
      'assets/fonts/Poppins-Bold.ttf',
    ],
    'Pacifico': <String>['assets/fonts/Pacifico-Regular.ttf'],
    // Without this the icon glyphs render as empty boxes.
    'MaterialIcons': <String>['fonts/MaterialIcons-Regular.otf'],
  };

  for (final MapEntry<String, List<String>> entry in families.entries) {
    final FontLoader loader = FontLoader(entry.key);
    for (final String path in entry.value) {
      loader.addFont(rootBundle.load(path));
    }
    await loader.load();
  }
}
