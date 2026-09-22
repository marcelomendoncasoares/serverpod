import 'dart:convert';

import 'package:serverpod_serialization/serverpod_serialization.dart';
import 'package:test/test.dart';

class _TestProtocol extends SerializationManager {}

void main() {
  var protocol = _TestProtocol();

  group('Given a Decimal value', () {
    test(
      'when serialized to JSON, then it is encoded as a String.',
      () {
        var decimal = Decimal.parse('123.456');
        var encoded = SerializationManager.encode(decimal);
        expect(encoded, '"123.456"');
      },
    );

    test(
      'when deserialized from a String, then the Decimal is restored.',
      () {
        var decimal = protocol.deserialize<Decimal>('123.456');
        expect(decimal, equals(Decimal.parse('123.456')));
      },
    );

    test(
      'when deserialized from null for nullable type, then returns null.',
      () {
        var decimal = protocol.deserialize<Decimal?>(null);
        expect(decimal, isNull);
      },
    );

    test(
      'when round-tripped through JSON extension, then precision is preserved.',
      () {
        var original = Decimal.parse(
          '99999999999999999999.99999999999999999999',
        );
        var json = original.toJson();
        var restored = DecimalJsonExtension.fromJson(json);
        expect(restored, equals(original));
      },
    );

    test(
      'when getClassNameForObject is called, then returns "Decimal".',
      () {
        var decimal = Decimal.parse('1.5');
        var name = protocol.getClassNameForObject(decimal);
        expect(name, 'Decimal');
      },
    );

    test(
      'when deserialized by class name, then the Decimal is restored.',
      () {
        var result = protocol.deserializeByClassName(
          {'className': 'Decimal', 'data': '42.5'},
        );
        expect(result, equals(Decimal.parse('42.5')));
      },
    );

    test(
      'when a high-precision Decimal is round-tripped through JSON, then all digits are preserved.',
      () {
        var original = Decimal.parse('12345678.12345678');
        var encoded = SerializationManager.encode(original);
        var decoded = protocol.deserialize<Decimal>(jsonDecode(encoded));
        expect(decoded, equals(original));
      },
    );

    test(
      'when a negative Decimal is serialized, then the sign is preserved.',
      () {
        var decimal = Decimal.parse('-999.99');
        var encoded = SerializationManager.encode(decimal);
        var decoded = protocol.deserialize<Decimal>(jsonDecode(encoded));
        expect(decoded, equals(decimal));
      },
    );

    test(
      'when zero Decimal is round-tripped, then it stays zero.',
      () {
        var decimal = Decimal.parse('0');
        var json = decimal.toJson();
        var restored = DecimalJsonExtension.fromJson(json);
        expect(restored, equals(decimal));
        expect(restored.toString(), '0');
      },
    );
  });

  test(
    'Given a small negative scaled integer, '
    'when decoded with scale four, '
    'then leading fractional zeros and the sign are preserved.',
    () {
      final result = DecimalJsonExtension.fromJson(-5, 4);

      expect(result, Decimal.parse('-0.0005'));
    },
  );

  test(
    'Given zero stored as a scaled integer, '
    'when decoded with scale eighteen, '
    'then it remains zero.',
    () {
      final result = DecimalJsonExtension.fromJson(0, 18);

      expect(result, Decimal.zero);
    },
  );

  test(
    'Given an eighteen digit scaled integer supplied as BigInt, '
    'when decoded with scale two, '
    'then every digit is preserved.',
    () {
      final stored = BigInt.parse('999999999999999999');

      final result = DecimalJsonExtension.fromJson(stored, 2);

      expect(result, Decimal.parse('9999999999999999.99'));
    },
  );

  test(
    'Given a decimal string and column scale, '
    'when decoded, '
    'then the string is not scaled again.',
    () {
      final result = DecimalJsonExtension.fromJson('12.34', 2);

      expect(result, Decimal.parse('12.34'));
    },
  );

  test(
    'Given a Decimal nested in a map and list, '
    'when encoded as JSON, '
    'then nested decimals are strings with every digit preserved.',
    () {
      final value = Decimal.parse('12345678901234567890.000000001');
      final original = {
        'values': [value],
      };

      final encoded = SerializationManager.encode(original);

      expect(encoded, '{"values":["12345678901234567890.000000001"]}');
    },
  );
}
