{
  pkgs,
  lib,
}:
let
  protoNames = [
    "common"
    "account"
    "device"
    "entry"
    "link"
    "server"
    "share"
    "sync"
  ];

  protoSrc = lib.cleanSource ../proto;

  protoFiles = lib.concatMapStringsSep " " (name: "ownsecret/v1/${name}.proto") protoNames;

  proto-dart =
    pkgs.runCommand "ownsecret-proto-dart"
      {
        nativeBuildInputs = [
          pkgs.protobuf
          pkgs.protoc-gen-dart
        ];
      }
      ''
        mkdir -p "$out"
        protoc \
          --plugin=protoc-gen-dart=${pkgs.protoc-gen-dart}/bin/protoc-gen-dart \
          --dart_out=grpc:"$out" \
          -I ${protoSrc} \
          ${protoFiles}
      '';

  vectorsSrc = lib.cleanSource ../vectors;

in
{
  inherit
    protoSrc
    protoFiles
    vectorsSrc
    proto-dart
    ;
}
