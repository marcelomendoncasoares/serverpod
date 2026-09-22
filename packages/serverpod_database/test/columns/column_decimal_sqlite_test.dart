import 'package:serverpod_database/serverpod_database.dart';
import 'package:serverpod_database/src/adapters/postgres/value_encoder.dart';
import 'package:serverpod_database/src/adapters/sqlite/value_encoder.dart';
import 'package:serverpod_serialization/serverpod_serialization.dart';
import 'package:test/test.dart';

void main() {
  setUp(() => ValueEncoder.set(const SqliteValueEncoder()));

  group('Given a Decimal(18,2) SQLite column,', () {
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
      'when comparing near the precision limit with an off-scale value, '
      'then the bound remains an exact integer.',
      () {
        final expression = column < Decimal.parse('9999999999999999.985');

        expect(expression.toString(), '"prices"."amount" < 999999999999999999');
      },
    );

    test(
      'when checking equality with excess fractional digits, '
      'then an unrepresentable sentinel prevents a rounded match.',
      () {
        final expression = column.equals(Decimal.parse('9999999999999999.991'));

        expect(
          expression.toString(),
          '"prices"."amount" = 1000000000000000000',
        );
      },
    );

    test(
      'when comparing above a value larger than int64, '
      'then the bound is clamped outside the declared precision.',
      () {
        final expression = column > Decimal.parse('100000000000000000000');

        expect(
          expression.toString(),
          '"prices"."amount" > 1000000000000000000',
        );
      },
    );

    test(
      'when comparing columns with different scales, '
      'then an invalid comparison of coefficients is rejected.',
      () {
        final other = ColumnDecimal(
          'other',
          column.table,
          precision: 18,
          scale: 4,
        );
        final expression = column > other;

        expect(expression.toString, throwsUnsupportedError);
      },
    );

    test(
      'when an equality expression is rendered after switching dialects, '
      'then encoding uses the active database dialect.',
      () {
        final expression = column.equals(Decimal.parse('12.3'));
        ValueEncoder.set(const PostgresValueEncoder());

        expect(expression.toString(), '"prices"."amount" = 12.3');
      },
    );
  });

  test(
    'Given a PostgreSQL range expression for an unbounded decimal, '
    'when rendered for SQLite, '
    'then it rejects TEXT numeric ordering at rendering time.',
    () {
      ValueEncoder.set(const PostgresValueEncoder());
      final column = ColumnDecimal('amount', Table<int?>(tableName: 'prices'));
      final expression = column > Decimal.one;
      ValueEncoder.set(const SqliteValueEncoder());

      expect(expression.toString, throwsUnsupportedError);
    },
  );
}
