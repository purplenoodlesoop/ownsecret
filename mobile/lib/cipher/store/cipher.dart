import "package:caffeine/caffeine.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/lattice/store/lattice.dart";

final cipher = Store<Cipher>.derive((source) => Cipher(source.read(lattice)));
