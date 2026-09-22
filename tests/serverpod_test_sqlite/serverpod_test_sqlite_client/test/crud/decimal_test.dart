import 'package:serverpod_test_sqlite_client/serverpod_test_sqlite_client.dart';
import 'package:test/test.dart';

import '../test_util.dart';

void main() {
  initTestClientSession();

  test(
    'Given decimal values at and above the INTEGER storage boundary, '
    'when inserted and retrieved through the client ORM, '
    'then all digits survive on native and browser SQLite.',
    () async {
      final input = ObjectWithDecimalPrecision(
        price: Decimal.parse('12.3'),
        quantity: Decimal.parse('123456789012345.6789'),
        unbounded: Decimal.parse('-12345678901234567890.000000001'),
        integer: Decimal.parse('999999999999999999'),
        fractional: Decimal.parse('-0.000000000000000001'),
        maximum: Decimal.parse('9999999999999999.99'),
      );

      final inserted = await ObjectWithDecimalPrecision.db.insertRow(
        session,
        input,
      );
      final fetched = (await ObjectWithDecimalPrecision.db.findById(
        session,
        inserted.id!,
      ))!;

      expect(fetched.price, input.price);
      expect(fetched.quantity, input.quantity);
      expect(fetched.unbounded, input.unbounded);
      expect(fetched.integer, input.integer);
      expect(fetched.fractional, input.fractional);
      expect(fetched.maximum, input.maximum);
    },
  );

  test(
    'Given a decimal INTEGER near its eighteen digit limit, '
    'when filtered against a fractional bound between representable values, '
    'then the exact matching row is returned.',
    () async {
      await ObjectWithDecimalPrecision.db.insertRow(
        session,
        ObjectWithDecimalPrecision(
          price: Decimal.one,
          quantity: Decimal.one,
          unbounded: Decimal.one,
          maximum: Decimal.parse('9999999999999999.99'),
        ),
      );

      final rows = await ObjectWithDecimalPrecision.db.find(
        session,
        where: (t) => t.maximum > Decimal.parse('9999999999999999.985'),
      );

      expect(rows.map((row) => row.maximum), [
        Decimal.parse('9999999999999999.99'),
      ]);
    },
  );
}
