import 'to_lower_map.dart';

/// [text] with each code point replaced by its simple lowercase mapping from
/// Unicode 18.0.0's `UnicodeData.txt`, one code point for one.
///
/// No context or language is considered: `İ` becomes `i`, and every `Σ`
/// becomes `σ`, final or not.
String simpleLowercase(String text) {
  final buffer = StringBuffer();
  for (final codePoint in text.runes) {
    buffer.writeCharCode(toLowerMap[codePoint] ?? codePoint);
  }
  return buffer.toString();
}
