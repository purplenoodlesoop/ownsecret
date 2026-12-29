import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:ownsecret/codes/model/one_time_code.dart";
import "package:ownsecret/codes/model/qr_picture.dart";
import "package:ownsecret/entries/model/image_place.dart";
import "package:ownsecret/entries/model/image_taker.dart";
import "package:ownsecret/entries/model/image_taking.dart";
import "package:ownsecret/entries/model/message_room.dart";
import "package:ownsecret/entries/store/draft.dart";
import "package:ownsecret/entries/store/open.dart";

final imageAsked = Event<({ImageOrigin origin, ImagePlace place})>();

final codePictured = Event<({ImageOrigin origin, int field})>();

final imageForgotten = Event<void>();

final imageTapped = Event<int>();

final imageTaker = Store<ImageTaker>.accum((_) => const PlatformImageTaker());

final imageTaking = Store<ImageTaking>.accum((ctx) {
  ctx.on(imageAsked).drop((asked) async* {
    yield (_) => const ImageTaking.idle();
    try {
      final taken = await ctx.read(imageTaker).take(asked.origin);
      if (taken == null) {
        return;
      }
      final imaged = ctx.read(draft).imaged(asked.place, taken);
      if (!imaged.content.fitsOneMessage(ctx.read(openEntryId))) {
        yield (_) => const ImageTaking.refused(ImageTaking.tooLarge);
        return;
      }
      draftImaged(ctx, (place: asked.place, image: taken));
    } on Object catch (_) {
      yield (_) => const ImageTaking.refused(ImageTaking.unread);
    }
  });

  ctx.on(codePictured).drop((asked) async* {
    yield (_) => const ImageTaking.idle();
    try {
      final taken = await ctx.read(imageTaker).take(asked.origin);
      if (taken == null) {
        return;
      }
      final text = await taken.qrText();
      if (text == null || OneTimeCode.ofAddress(text) == null) {
        yield (_) => const ImageTaking.refused(ImageTaking.holdsNoCode);
        return;
      }
      draftGenerated(ctx, (field: asked.field, value: text));
    } on Object catch (_) {
      yield (_) => const ImageTaking.refused(ImageTaking.unread);
    }
  });

  ctx.on(imageForgotten).set((_) => const ImageTaking.idle());

  return const ImageTaking.idle();
});

final revealedImages = Store<ISet<int>>.accum((ctx) {
  ctx.on(imageTapped).set((field) => ctx.current.toggle(field));
  return const ISetConst<int>({});
});
