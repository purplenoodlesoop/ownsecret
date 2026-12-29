import "dart:js_interop";
import "dart:typed_data";

import "package:ownsecret/lattice/model/lattice.dart";
import "package:ownsecret/lattice/model/lattice_code.dart";
import "package:web/web.dart" as web;

extension type PlatformLattice._(Lattice made) {
  PlatformLattice() : this._(LatticePage());
}

final class LatticePage extends LatticeCode {
  LatticePage();

  static String get _path {
    final folder = web.document.documentElement?.getAttribute("data-at") ?? "";
    return "${folder.isEmpty ? "/" : folder}lattice.wasm";
  }

  late final Future<_Exports> _loaded = _loading();

  static Future<_Exports> _loading() async {
    final answer = await web.window.fetch(_path.toJS).toDart;
    if (!answer.ok) {
      throw const LatticeFailure("be fetched");
    }
    final made = await _instantiate(await answer.arrayBuffer().toDart).toDart;
    return made.instance.exports;
  }

  @override
  Future<Uint8List?> run(LatticeCall call, List<Uint8List> given) async {
    final code = await _loaded;
    final room = code.room();
    final starts = given.fold([
      room + call.answers,
    ], (before, one) => [...before, before.last + one.length]);
    if (starts.last > room + code.roomSize()) {
      throw const LatticeFailure("hold that much");
    }
    final held = Uint8List.sublistView(code.memory.buffer.toDart.asUint8List());
    for (final (index, one) in given.indexed) {
      held.setAll(starts[index], one);
    }
    final failed = switch (call) {
      LatticeCall.kemKey => code.kemPublic(room, starts[0]),
      LatticeCall.encapsulate => code.encapsulate(
        room,
        room + Lattice.ciphertextLength,
        starts[0],
        starts[1],
      ),
      LatticeCall.decapsulate => code.decapsulate(room, starts[0], starts[1]),
      LatticeCall.signingKey => code.signPublic(room, starts[0]),
      LatticeCall.sign => code.sign(
        room,
        starts[0],
        given[0].length,
        starts[1],
        given[1].length,
        starts[2],
        starts[3],
      ),
      LatticeCall.verify => code.verify(
        starts[0],
        starts[1],
        given[1].length,
        starts[2],
        given[2].length,
        starts[3],
      ),
    };
    final made = failed == 0
        ? Uint8List.fromList(
            Uint8List.sublistView(held, room, room + call.answers),
          )
        : null;
    held.fillRange(room, starts.last, 0);
    return made;
  }
}

@JS("WebAssembly.instantiate")
external JSPromise<_Instantiated> _instantiate(JSArrayBuffer code);

extension type _Instantiated._(JSObject _) implements JSObject {
  external _Instance get instance;
}

extension type _Instance._(JSObject _) implements JSObject {
  external _Exports get exports;
}

extension type _Memory._(JSObject _) implements JSObject {
  external JSArrayBuffer get buffer;
}

extension type _Exports._(JSObject _) implements JSObject {
  external _Memory get memory;

  @JS("lattice_room")
  external int room();

  @JS("lattice_room_size")
  external int roomSize();

  @JS("lattice_kem_public")
  external int kemPublic(int key, int seed);

  @JS("lattice_kem_encapsulate")
  external int encapsulate(int ciphertext, int secret, int key, int coins);

  @JS("lattice_kem_decapsulate")
  external int decapsulate(int secret, int seed, int ciphertext);

  @JS("lattice_sign_public")
  external int signPublic(int key, int seed);

  @JS("lattice_sign")
  external int sign(
    int signature,
    int message,
    int messageLength,
    int context,
    int contextLength,
    int coins,
    int seed,
  );

  @JS("lattice_verify")
  external int verify(
    int signature,
    int message,
    int messageLength,
    int context,
    int contextLength,
    int key,
  );
}
