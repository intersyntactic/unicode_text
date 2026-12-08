## 0.1.1

- The package now carries `NormalizationTest.txt` and `GraphemeBreakTest.txt`,
  so its conformance tests run from pub-cache as well as from a clone.

## 0.1.0

- `graphemeClusters` and `graphemeClusterCount`: UAX #29 default grapheme
  clusters.
- `endsWithGraphemeClusters`: compares the trailing grapheme clusters of both
  texts in Normalization Form C, normalizing them itself. `nfc` is
  idempotent, so a caller that already normalizes gets the same answer.
- `nfc`: Normalization Form C.
- `simpleLowercase`: the one-to-one lowercase mapping from `UnicodeData.txt`.
- `unicodeVersion`: `(major: 18, minor: 0, patch: 0)`, the version every
  table is generated from.
