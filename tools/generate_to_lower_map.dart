import 'dart:io';

const _unicode = '../third_party/unicode/18.0.0';

void main() {
  // Field 13 of UnicodeData.txt is the simple lowercase mapping, empty when
  // the code point lowers to itself.
  final toLower = <int, int>{};
  for (final line in File('$_unicode/UnicodeData.txt').readAsLinesSync()) {
    final fields = line.split(';');
    if (fields[13].isNotEmpty) {
      toLower[int.parse(fields[0], radix: 16)] = int.parse(
        fields[13],
        radix: 16,
      );
    }
  }

  print('// Generated from `tools` with');
  print(
    '// `dart run generate_to_lower_map.dart > ../lib/src/to_lower_map.dart`',
  );
  print('');
  print('const Map<int, int> toLowerMap = <int, int>{');
  for (final MapEntry(:key, :value) in toLower.entries) {
    print('  $key: $value,');
  }
  print('};');
}
