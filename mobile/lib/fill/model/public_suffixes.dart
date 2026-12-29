import "package:fast_immutable_collections/fast_immutable_collections.dart";

final class PublicSuffixes {
  const PublicSuffixes._(this._rules);

  factory PublicSuffixes.of(String listed) => PublicSuffixes._(
    listed.split("\n").where((rule) => rule.isNotEmpty).toISet(),
  );

  static const asset = "assets/public-suffixes.txt";

  final ISet<String> _rules;

  String? registrable(String host) {
    final labels = host.split(".");
    final suffix = _suffixLength(labels);
    return labels.length > suffix
        ? _from(labels, labels.length - suffix - 1)
        : null;
  }

  int _suffixLength(List<String> labels) {
    for (final at in Iterable<int>.generate(labels.length)) {
      if (_rules.contains("!${_from(labels, at)}")) {
        return labels.length - at - 1;
      }
      if (_rules.contains(_from(labels, at)) ||
          at + 1 < labels.length &&
              _rules.contains("*.${_from(labels, at + 1)}")) {
        return labels.length - at;
      }
    }
    return 1;
  }

  static String _from(List<String> labels, int at) =>
      labels.sublist(at).join(".");
}
