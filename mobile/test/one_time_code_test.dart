import "dart:convert";

import "package:flutter_test/flutter_test.dart";
import "package:kpasslib/kpasslib.dart";
import "package:otp/otp.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/codes/model/one_time_code.dart";
import "package:ownsecret/transfer/model/keepass_database.dart";

void main() {
  DateTime at(int seconds) =>
      DateTime.fromMillisecondsSinceEpoch(seconds * 1000);

  OneTimeCode? of(String value, [String key = "One-time code"]) =>
      OneTimeCode.of(EntryField(key: key, value: value));

  test("the codes are those of RFC 6238, appendix B", () {
    const key = "1234567890";
    final keys = {
      Algorithm.SHA1: key * 2,
      Algorithm.SHA256: "${key * 3}12",
      Algorithm.SHA512: "${key * 6}1234",
    };
    const wanted = {
      59: ["94287082", "46119246", "90693936"],
      1111111109: ["07081804", "68084774", "25091201"],
      1111111111: ["14050471", "67062674", "99943326"],
      1234567890: ["89005924", "91819424", "93441116"],
      2000000000: ["69279037", "90698825", "38618901"],
      20000000000: ["65353130", "77737706", "47863826"],
    };
    for (final MapEntry(key: seconds, value: codes) in wanted.entries) {
      for (final (index, algorithm) in Algorithm.values.indexed) {
        final code = OneTimeCode.ofBytes(
          utf8.encode(keys[algorithm]!),
          algorithm: algorithm,
          digits: 8,
        )!;
        expect(code.at(at(seconds)), codes[index]);
        expect(code.at(at(seconds)).length, 8);
      }
    }
  });

  test("an address says how its codes are made, and is written as it is "
      "read", () {
    final whole = of(
      "otpauth://totp/Moss%20Bakery:olive?secret=GEZDGNBVGY3TQOJQ"
      "&issuer=Moss%20Bakery&algorithm=SHA256&digits=7&period=45",
    )!;
    expect(whole.algorithm, Algorithm.SHA256);
    expect(whole.digits, 7);
    expect(whole.period, 45);
    expect(whole.at(at(0)).length, 7);
    expect(whole.secondsLeft(at(44)), 1);
    expect(whole.secondsLeft(at(45)), 45);
    expect(OneTimeCode.ofAddress(whole.addressFor("Moss Bakery")), whole);

    final usual = of("otpauth://totp/x?secret=GEZDGNBVGY3TQOJQ")!;
    expect(usual.algorithm, Algorithm.SHA1);
    expect((usual.digits, usual.period), (6, 30));
    expect(OneTimeCode.ofAddress(usual.addressFor("")), usual);
  });

  test("a bare secret counts where the key says that it is one, however it is "
      "written", () {
    final plain = of("GEZDGNBVGY3TQOJQ");
    expect(plain, isNotNull);
    expect(of("gezd gnbv gy3t qojq"), plain);
    expect(of("GEZD-GNBV-GY3T-QOJQ", "2FA"), plain);
    expect(of("GEZDGNBVGY3TQOJQ====", "TOTP"), plain);
    expect(of("GEZDGNBVGY3TQOJQ", "Password"), isNull);
  });

  test("what is no such secret is left as it is", () {
    for (final value in [
      "",
      "123456",
      "not base32!",
      "GEZD",
      "otpauth://hotp/x?secret=GEZDGNBVGY3TQOJQ&counter=1",
      "otpauth://totp/x",
      "otpauth://totp/x?secret=GEZDGNBVGY3TQOJQ&digits=9",
      "otpauth://totp/x?secret=GEZDGNBVGY3TQOJQ&period=0",
      "otpauth://totp/x?secret=GEZDGNBVGY3TQOJQ&algorithm=MD5",
      "otpauth://totp/x?secret=%FF",
    ]) {
      expect(of(value), isNull, reason: value);
    }
  });

  group("from a KeePass database", () {
    const password = "open sesame";

    Future<List<EntryText>> imported(Map<String, String> strings) async {
      final database = KdbxDatabase.create(
        credentials: KdbxCredentials(
          password: ProtectedData.fromString(password),
        ),
        name: "Passwords",
      );
      final entry = KdbxEntry.create(
        id: KdbxUuid.fromBytes(List.filled(16, 7)),
        meta: database.meta,
        parent: database.root,
      );
      for (final field in {"Title": "Moss Bakery", ...strings}.entries) {
        entry.fields[field.key] = KdbxTextField.fromText(
          text: field.value,
          protected: field.key != "Title",
        );
      }
      database.root.entries.add(entry);
      final bytes = await database.save();
      final read = await KeepassKind.of(bytes)!.read(bytes, password);
      return read.single.content.fields.whereType<EntryText>().toList();
    }

    final sha256 = OneTimeCode.ofBytes(
      utf8.encode("12345678901234567890"),
      algorithm: Algorithm.SHA256,
      digits: 8,
      period: 60,
    );

    final kept = <String, (Map<String, String>, OneTimeCode?)>{
      "KeePass's own fields, in base32": (
        const {
          "TimeOtp-Secret-Base32": "GEZDGNBVGY3TQOJQGEZDGNBVGY3TQOJQ",
          "TimeOtp-Algorithm": "HMAC-SHA-256",
          "TimeOtp-Length": "8",
          "TimeOtp-Period": "60",
        },
        sha256,
      ),
      "in hexadecimal": (
        const {
          "TimeOtp-Secret-Hex": "3132333435363738393031323334353637383930",
          "TimeOtp-Algorithm": "HMAC-SHA-256",
          "TimeOtp-Length": "8",
          "TimeOtp-Period": "60",
        },
        sha256,
      ),
      "in base64": (
        const {
          "TimeOtp-Secret-Base64": "MTIzNDU2Nzg5MDEyMzQ1Njc4OTA=",
          "TimeOtp-Algorithm": "HMAC-SHA-256",
          "TimeOtp-Length": "8",
          "TimeOtp-Period": "60",
        },
        sha256,
      ),
      "as text, with nothing said of the rest": (
        const {"TimeOtp-Secret": "12345678901234567890"},
        OneTimeCode.ofBytes(utf8.encode("12345678901234567890")),
      ),
      "the seed and settings of a tray plugin": (
        const {"TOTP Seed": "GEZD GNBV GY3T QOJQ", "TOTP Settings": "60;8"},
        OneTimeCode.made(secret: "GEZDGNBVGY3TQOJQ", digits: 8, period: 60),
      ),
      "the query of another plugin": (
        const {"otp": "key=GEZDGNBVGY3TQOJQ&size=8&step=60&otpHashMode=Sha512"},
        OneTimeCode.made(
          secret: "GEZDGNBVGY3TQOJQ",
          algorithm: Algorithm.SHA512,
          digits: 8,
          period: 60,
        ),
      ),
      "the address that KeePassXC keeps": (
        const {"otp": "otpauth://totp/x:y?secret=GEZDGNBVGY3TQOJQ&issuer=x"},
        OneTimeCode.made(secret: "GEZDGNBVGY3TQOJQ"),
      ),
    };

    for (final MapEntry(key: how, value: (strings, code)) in kept.entries) {
      test("a code is recognised: $how", () async {
        final fields = await imported({"PIN": "4321", ...strings});
        expect(fields, hasLength(2));
        expect(fields.first.key, "PIN");
        expect(code, isNotNull);
        expect(OneTimeCode.of(fields.last), code);
        expect(fields.last.shown, isFalse);
      });
    }

    test("what makes other codes than these comes as it is", () async {
      const steam = {"TOTP Seed": "GEZDGNBVGY3TQOJQ", "TOTP Settings": "30;S"};
      final fields = await imported(steam);
      expect({for (final one in fields) one.key: one.value}, steam);
    });
  });
}
