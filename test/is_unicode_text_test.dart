import 'package:is_unicode_text/is_unicode_text.dart';
import 'package:test/test.dart';

void main() {
  group('graphemeClusters', () {
    test('of empty text is empty', () {
      expect(graphemeClusters(''), isEmpty);
      expect(graphemeClusterCount(''), 0);
    });

    test('keeps a skin tone with its emoji and a flag whole', () {
      expect(graphemeClusters('a👍🏽🇦🇺'), ['a', '👍🏽', '🇦🇺']);
      expect(graphemeClusterCount('a👍🏽🇦🇺'), 3);
    });

    test('joins a Linker to the next Consonant with no Consonant before '
        'it (GB9c as Unicode 18.0.0 sets it)', () {
      // DEVANAGARI SIGN VIRAMA then DEVANAGARI LETTER KA.
      expect(graphemeClusters('्क'), ['्क']);
    });
  });

  group('endsWithGraphemeClusters', () {
    test('is true for whole trailing clusters', () {
      expect(endsWithGraphemeClusters('report.docx', '.docx'), isTrue);
      expect(endsWithGraphemeClusters('docx', 'report.docx'), isFalse);
      expect(endsWithGraphemeClusters('anything', ''), isTrue);
    });

    test('is false for part of a cluster', () {
      expect(endsWithGraphemeClusters('👍🏽', '🏽'), isFalse);
      expect(endsWithGraphemeClusters('🇦🇺', '🇺'), isFalse);
    });

    test('matches a decomposed é suffix against precomposed text', () {
      expect(endsWithGraphemeClusters('café', 'é'), isTrue);
      expect(endsWithGraphemeClusters('café', 'é'), isTrue);
    });

    test('does not match an accent alone against a composed é', () {
      expect(endsWithGraphemeClusters('café', '́'), isFalse);
    });
  });

  group('nfc', () {
    test('composes e and a combining acute to é', () {
      expect(nfc('é'), 'é');
    });

    test('composes Hangul jamo to a syllable', () {
      expect(nfc('각'), '각');
    });
  });

  group('simpleLowercase', () {
    test('lowers each code point by its simple mapping', () {
      expect(simpleLowercase('REPORT.DOCX'), 'report.docx');
      expect(simpleLowercase('CAFÉ'), 'café');
    });

    test('maps İ to i, one code point for one', () {
      expect(simpleLowercase('İ'), 'i');
    });

    test('maps every Σ to σ, final or not', () {
      expect(simpleLowercase('ΣΑΣ'), 'σασ');
    });

    test('leaves text with no mapping as it is', () {
      expect(simpleLowercase('ß👍🏽 123'), 'ß👍🏽 123');
    });
  });
}
