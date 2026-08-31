import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:test/test.dart';

void main() {
  final fixture = File('../../test/fixtures/lunar_oracle_v1.json');

  test('pinned lunar oracle fixture has the expected SHA-256 and coverage', () {
    final bytes = fixture.readAsBytesSync();
    expect(
      sha256.convert(bytes).toString().toUpperCase(),
      '0539B99045E9D895CED01ABC6860EDF33C8DB7777168D596A0835CAD141772AB',
    );

    final cases = jsonDecode(utf8.decode(bytes)) as List<dynamic>;
    expect(cases, hasLength(5000));
    final years = cases
        .map(
          (value) => (value as Map<String, dynamic>)['solar'] as List<dynamic>,
        )
        .map((solar) => solar[2] as int);
    expect(years.reduce((a, b) => a < b ? a : b), 1950);
    expect(years.reduce((a, b) => a > b ? a : b), 2099);
  });
}
