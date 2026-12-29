import "package:caffeine/caffeine.dart";
import "package:ownsecret/lattice/model/lattice.dart";
import "package:ownsecret/lattice/model/lattice_library.dart"
    if (dart.library.js_interop) "package:ownsecret/lattice/model/lattice_page.dart"
    as platform;

final lattice = Store<Lattice>.accum((_) => platform.PlatformLattice().made);
