import "package:flutter/services.dart";

extension type const SensitiveClipboard._(MethodChannel channel) {
  static const platform = SensitiveClipboard._(
    MethodChannel("ownsecret/clipboard"),
  );

  static const copyMethod = "copySensitive";

  Future<void> copy(String value) async {
    try {
      await channel.invokeMethod<void>(copyMethod, value);
    } on MissingPluginException {
      await Clipboard.setData(ClipboardData(text: value));
    } on PlatformException {
      await Clipboard.setData(ClipboardData(text: value));
    }
  }
}
