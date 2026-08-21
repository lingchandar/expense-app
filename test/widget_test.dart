import 'package:flutter_test/flutter_test.dart';
import 'package:tandem/app/theme.dart';

void main() {
  test('AppTheme creates valid light and dark themes', () {
    final light = AppTheme.light();
    final dark = AppTheme.dark();

    expect(light.useMaterial3, true);
    expect(dark.useMaterial3, true);
  });
}
