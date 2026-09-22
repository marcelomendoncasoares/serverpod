import 'package:serverpod_database/serverpod_database.dart';
import 'package:serverpod_database/src/adapters/sqlite/value_encoder.dart';
import 'package:serverpod_serialization/serverpod_serialization.dart';
import 'package:test/test.dart';

void main() {
  const encoder = SqliteValueEncoder();

  group('Given an INTEGER Decimal(18,2) column,', () {
    late ColumnDecimal column;

    setUp(() {
      column = ColumnDecimal(
        'amount',
        Table<int?>(tableName: 'prices'),
        precision: 18,
        scale: 2,
      );
    });

    test(
      'when a whole value is encoded, '
      'then the declared scale is applied.',
      () {
        final value = Decimal.parse('12');

        final encoded = encoder.encodeColumnValue(column, value);

        expect(encoded, '1200');
      },
    );

    test(
      'when a short fraction is encoded, '
      'then the coefficient is padded.',
      () {
        final value = Decimal.parse('12.3');

        final encoded = encoder.encodeColumnValue(column, value);

        expect(encoded, '1230');
      },
    );

    test(
      'when a negative halfway value is encoded, '
      'then it rounds away from zero.',
      () {
        final value = Decimal.parse('-12.345');

        final encoded = encoder.encodeColumnValue(column, value);

        expect(encoded, '-1235');
      },
    );

    test(
      'when a positive halfway value is encoded, '
      'then it rounds away from zero.',
      () {
        final value = Decimal.parse('12.345');

        final encoded = encoder.encodeColumnValue(column, value);

        expect(encoded, '1235');
      },
    );

    test(
      'when the largest allowed value is encoded, '
      'then all eighteen digits remain exact.',
      () {
        final value = Decimal.parse('9999999999999999.99');

        final encoded = encoder.encodeColumnValue(column, value);

        expect(encoded, '999999999999999999');
      },
    );

    test(
      'when a tiny negative value is encoded, '
      'then rounding produces canonical zero.',
      () {
        final value = Decimal.parse('-0.001');

        final encoded = encoder.encodeColumnValue(column, value);

        expect(encoded, '0');
      },
    );

    test(
      'when rounding carries past the declared precision, '
      'then the write is rejected before SQLite can lose digits.',
      () {
        final value = Decimal.parse('9999999999999999.995');

        expect(
          () => encoder.encodeColumnValue(column, value),
          throwsArgumentError,
        );
      },
    );
  });

  test(
    'Given a TEXT Decimal(19,4) column, '
    'when a value with excess fractional digits is encoded, '
    'then rounding preserves every remaining digit in a quoted string.',
    () {
      final column = ColumnDecimal(
        'amount',
        Table<int?>(tableName: 'prices'),
        precision: 19,
        scale: 4,
      );
      final value = Decimal.parse('123456789012345.67895');

      final encoded = encoder.encodeColumnValue(column, value);

      expect(encoded, "'123456789012345.679'");
    },
  );
}
