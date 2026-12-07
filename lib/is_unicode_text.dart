/// Grapheme clusters, Normalization Form C and simple lowercase, from this
/// package's own Unicode 18.0.0 tables.
library;

export 'src/graphemes.dart'
    show endsWithGraphemeClusters, graphemeClusterCount, graphemeClusters;
export 'src/normalization.dart' show nfc;
export 'src/simple_lowercase.dart' show simpleLowercase;

/// The Unicode version every table in this package is generated from.
const unicodeVersion = (major: 18, minor: 0, patch: 0);
