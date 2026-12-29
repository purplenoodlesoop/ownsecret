import "package:file_selector/file_selector.dart";
import "package:image_picker/image_picker.dart" show ImagePicker, ImageSource;
import "package:ownsecret/cipher/model/bytes.dart";

enum ImageOrigin { camera, file }

abstract interface class ImageTaker {
  bool get hasCamera;

  Future<Bytes?> take(ImageOrigin origin);
}

final class PlatformImageTaker implements ImageTaker {
  const PlatformImageTaker();

  static const _images = XTypeGroup(
    label: "Images",
    extensions: ["jpg", "jpeg", "png", "gif", "webp", "bmp", "heic"],
    uniformTypeIdentifiers: ["public.image"],
    mimeTypes: ["image/*"],
  );

  @override
  bool get hasCamera => ImagePicker().supportsImageSource(ImageSource.camera);

  @override
  Future<Bytes?> take(ImageOrigin origin) async {
    final picked = switch (origin) {
      ImageOrigin.camera => await ImagePicker().pickImage(
        source: ImageSource.camera,
      ),
      ImageOrigin.file => await openFile(acceptedTypeGroups: const [_images]),
    };
    return picked == null ? null : Bytes(await picked.readAsBytes());
  }
}
