import "package:fast_immutable_collections/fast_immutable_collections.dart";

extension type const BrowserAgent._(String agent) {
  const BrowserAgent.reading(String agent) : this._(agent);

  static const _browsers = IListConst([
    ("Edg", "Edge"),
    ("OPR/", "Opera"),
    ("SamsungBrowser/", "Samsung Internet"),
    ("Firefox/", "Firefox"),
    ("FxiOS/", "Firefox"),
    ("CriOS/", "Chrome"),
    ("Chrome/", "Chrome"),
    ("Chromium/", "Chromium"),
    ("Safari/", "Safari"),
  ]);

  static const _systems = IListConst([
    ("iPhone", "iOS"),
    ("iPad", "iPadOS"),
    ("iPod", "iOS"),
    ("Android", "Android"),
    ("CrOS", "ChromeOS"),
    ("Windows", "Windows"),
    ("Macintosh", "macOS"),
    ("Mac OS X", "macOS"),
    ("Linux", "Linux"),
  ]);

  static const unknownBrowser = "A web browser";

  String get named => switch ((_first(_browsers), _first(_systems))) {
    (final browser?, final system?) => "$browser on $system",
    (final browser?, null) => browser,
    (null, final system?) => "$unknownBrowser on $system",
    (null, null) => unknownBrowser,
  };

  String? _first(IList<(String, String)> marks) =>
      marks.where((mark) => agent.contains(mark.$1)).firstOrNull?.$2;
}
