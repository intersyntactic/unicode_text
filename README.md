# is_unicode_text

Three things done to text, each by the rules of exactly one Unicode version,
18.0.0, from tables this package generates and ships itself:

- **Grapheme clusters**: the characters a person sees, split by
  [UAX #29](https://www.unicode.org/reports/tr29/)'s default rules.
  `graphemeClusters('a👍🏽🇦🇺')` is `['a', '👍🏽', '🇦🇺']`;
  `graphemeClusterCount` counts them without building the list;
  `endsWithGraphemeClusters(text, suffix)` is true when `text`'s last
  clusters are `suffix`'s, one for one, so `'👍🏽'` doesn't end with `'🏽'`.
  It compares both in Normalization Form C, so a decomposed `é` suffix
  matches a precomposed `é` at the end of the text.
- **Normalization Form C**: `nfc(text)` turns canonically equivalent text
  into the same code points, so `é` typed as one code point and as `e` plus
  a combining accent (`'é'`) come out alike.
- **Simple lowercase**: `simpleLowercase(text)` replaces each code point by
  its lowercase mapping in `UnicodeData.txt`, one code point for one, with
  no context or language: `İ` becomes `i` (not `i` plus a combining dot), and
  every `Σ` becomes `σ`, even at the end of a word where Greek writes `ς`.

`unicodeVersion` is `(major: 18, minor: 0, patch: 0)`.

The package has no runtime dependencies.

## Why its own tables

Each Unicode version can change these answers. 18.0.0 changed rule GB9c,
which keeps Indic conjuncts together: a Linker (a virama) followed by any
Extend marks now joins the next Consonant even with no Consonant before the
Linker. Libraries ship whichever version they were built with: the
`characters` package is on Unicode 16 and splits those differently, and
Dart's own `toLowerCase` gives different answers on the VM and on the web.
Packages that must agree on where a character ends, or on what lowercase
means, need one pinned answer. This is it.

The version is part of the contract. Moving to a different Unicode version
changes what these functions return, so it is a new major version of this
package, never a minor one.

## Checked against Unicode's own tests

`test/unicode_conformance_test.dart` runs every line of Unicode's
`GraphemeBreakTest.txt` and `NormalizationTest.txt`, which the published
package carries in `third_party/unicode/18.0.0/`, so the test runs from
pub-cache too. The data the tables are generated from is in the same
directory in the repository but left out of the published package, as are
the generators in `tools/`, so the generators run only from a clone.

## Regenerating the tables

The generators in `tools/` read `third_party/unicode/18.0.0/` and print a
Dart file. Run them from `tools/`:

```sh
cd tools
dart run generate_grapheme_break_table.dart > ../lib/src/grapheme_break_table.dart
dart run generate_normalization_tables.dart > ../lib/src/normalization_tables.dart
dart run generate_to_lower_map.dart > ../lib/src/to_lower_map.dart
```

Each table is reproduced byte for byte from the committed data, so
`git diff --exit-code` after running them is clean.

| Table | Generated from |
| --- | --- |
| `grapheme_break_table.dart` | `auxiliary/GraphemeBreakProperty.txt`, `emoji/emoji-data.txt` (Extended_Pictographic), `DerivedCoreProperties.txt` (InCB) |
| `normalization_tables.dart` | `UnicodeData.txt`, `DerivedNormalizationProps.txt` (Full_Composition_Exclusion) |
| `to_lower_map.dart` | `UnicodeData.txt` |

## License

The package is under the Apache License 2.0 (`LICENSE`). The Unicode data in
`third_party/unicode/`, and the tables generated from it, are under
Unicode's license, in `third_party/unicode/license.txt`.
