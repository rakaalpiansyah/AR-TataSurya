import 'package:ar_tatasurya_project/data/planet_data.dart';
import 'package:ar_tatasurya_project/data/planet_selection.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('accepts each viewer index including the overview', () {
    for (var i = 0; i < planetList.length; i++) {
      expect(planetIndexFromMessage('$i'), i);
    }
  });

  test('ignores out-of-range and unknown selections', () {
    for (final message in [
      '',
      'unknown',
      '-1',
      '-2',
      '${planetList.length}',
      '999',
    ]) {
      expect(planetIndexFromMessage(message), isNull);
    }
  });

  test('specific mesh names take precedence over the solar prefix', () {
    expect(planetIndexFromMessage('Solar_Earth'), 4);
    expect(planetIndexFromMessage('solar_moon'), 5);
    expect(planetIndexFromMessage('Matahari'), 1);
    expect(planetIndexFromMessage('Neptunus'), 10);
  });
}
