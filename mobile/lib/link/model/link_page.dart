import "package:freezed_annotation/freezed_annotation.dart";
import "package:grpc/grpc.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/client/model/classified.dart";

part "link_page.freezed.dart";

@freezed
sealed class LinkPage with _$LinkPage {
  const factory LinkPage.opening() = LinkPageOpening;

  const factory LinkPage.opened(EntryContent content) = LinkPageOpened;

  const factory LinkPage.nothing() = LinkPageNothing;

  const factory LinkPage.failed(String reason) = LinkPageFailed;

  const LinkPage._();

  factory LinkPage.of(GrpcError error) => switch (error.code) {
    StatusCode.notFound ||
    StatusCode.invalidArgument => const LinkPage.nothing(),
    _
        when error.isTransportFailure ||
            error.code == StatusCode.deadlineExceeded =>
      const LinkPage.failed(CallFailure.unreachableReason),
    _ => LinkPage.failed(error.message ?? "The server refused to open it."),
  };

  static const opensNothing =
      "This link opens nothing. It may have been revoked, or the entry it "
      "opened may be gone.";
}
