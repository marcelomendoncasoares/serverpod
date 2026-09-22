import 'package:serverpod/serverpod.dart';
import 'package:serverpod_test_sqlite_server/src/generated/protocol.dart';
import 'package:serverpod_test_sqlite_server/test_util/test_serverpod.dart';
import 'package:test/test.dart';

void main() {
  late Serverpod serverpod;
  late Session session;

  setUpAll(() async {
    serverpod = IntegrationTestServer.create();
    session = await serverpod.createSession();
  });

  tearDownAll(() async {
    await session.close();
    await serverpod.shutdown(exitProcess: false);
  });

  setUp(() async {
    await ObjectWithDecimalPrecision.db.deleteWhere(
      session,
      where: (_) => Constant.bool(true),
    );
  });

  group('Given decimals at the SQLite storage boundaries,', () {
    late ObjectWithDecimalPrecision input;

    setUp(() {
      input = ObjectWithDecimalPrecision(
        price: Decimal.parse('12'),
        quantity: Decimal.parse('123456789012345.6789'),
        unbounded: Decimal.parse(
          '-123456789012345678901234567890.000000000000001',
        ),
        integer: Decimal.parse('999999999999999999'),
        fractional: Decimal.parse('-0.000000000000000001'),
        maximum: Decimal.parse('9999999999999999.99'),
      );
    });

    group('when inserted through the generated ORM,', () {
      late ObjectWithDecimalPrecision inserted;
      late ObjectWithDecimalPrecision fetched;
      late DatabaseResult raw;

      setUp(() async {
        inserted = await ObjectWithDecimalPrecision.db.insertRow(
          session,
          input,
        );
        fetched = (await ObjectWithDecimalPrecision.db.findById(
          session,
          inserted.id!,
        ))!;
        raw = await session.db.unsafeQuery('''
SELECT "price", typeof("price"), "quantity", typeof("quantity"),
       "integer", typeof("integer"), "fractional", "maximum", typeof("unbounded")
FROM object_with_decimal_precision
''');
      });

      test(
        'then INTEGER coefficients use the declared scales without losing digits.',
        () {
          expect(raw.single, [
            1200,
            'integer',
            '123456789012345.6789',
            'text',
            999999999999999999,
            'integer',
            -1,
            999999999999999999,
            'text',
          ]);
        },
      );

      test('then the returned and fetched models preserve every value.', () {
        expect(inserted.price, input.price);
        expect(fetched.price, input.price);
        expect(fetched.quantity, input.quantity);
        expect(fetched.unbounded, input.unbounded);
        expect(fetched.integer, input.integer);
        expect(fetched.fractional, input.fractional);
        expect(fetched.maximum, input.maximum);
        expect(fetched.priceNullable, isNull);
      });

      test('then persistence defaults are scaled and decode correctly.', () {
        expect(fetched.roundedDefault, Decimal.parse('12.34'));
        expect(fetched.wholeDefault, Decimal.parse('12'));
      });

      test(
        'then JSON keeps decimals as strings independent of database storage.',
        () {
          expect(fetched.toJson()['price'], '12');
          expect(fetched.toJson()['fractional'], '-0.000000000000000001');
          expect(fetched.toJson()['quantity'], '123456789012345.6789');
        },
      );
    });
  });

  test(
    'Given positive and negative halfway values, '
    'when inserted in INTEGER and TEXT columns, '
    'then both round away from zero like PostgreSQL.',
    () async {
      final input = ObjectWithDecimalPrecision(
        price: Decimal.parse('-12.345'),
        quantity: Decimal.parse('123456789012345.67895'),
        unbounded: Decimal.parse('12.3456789012345678901'),
      );

      final inserted = await ObjectWithDecimalPrecision.db.insertRow(
        session,
        input,
      );

      expect(inserted.price, Decimal.parse('-12.35'));
      expect(inserted.quantity, Decimal.parse('123456789012345.679'));
      expect(inserted.unbounded, input.unbounded);
    },
  );

  test(
    'Given a value that overflows after rounding, '
    'when inserted, '
    'then the write is rejected and no row is persisted.',
    () async {
      final input = ObjectWithDecimalPrecision(
        price: Decimal.parse('99999999.995'),
        quantity: Decimal.one,
        unbounded: Decimal.one,
      );

      await expectLater(
        ObjectWithDecimalPrecision.db.insertRow(session, input),
        throwsArgumentError,
      );
      final rows = await ObjectWithDecimalPrecision.db.find(session);

      expect(rows, isEmpty);
    },
  );

  group('Given rows with negative, zero, and positive decimals,', () {
    setUp(() async {
      await ObjectWithDecimalPrecision.db.insert(session, [
        ObjectWithDecimalPrecision(
          price: Decimal.parse('-12.3'),
          quantity: Decimal.parse('-123456789012345.6789'),
          unbounded: Decimal.parse('-12.3'),
        ),
        ObjectWithDecimalPrecision(
          price: Decimal.zero,
          quantity: Decimal.zero,
          unbounded: Decimal.zero,
        ),
        ObjectWithDecimalPrecision(
          price: Decimal.parse('12.3'),
          quantity: Decimal.parse('123456789012345.6789'),
          unbounded: Decimal.parse('12.3'),
        ),
      ]);
    });

    test(
      'when filtering by equality, '
      'then the query uses the same scale as storage.',
      () async {
        final rows = await ObjectWithDecimalPrecision.db.find(
          session,
          where: (t) => t.price.equals(Decimal.parse('12.300')),
        );

        expect(rows.map((r) => r.price), [Decimal.parse('12.3')]);
      },
    );

    test(
      'when filtering a TEXT decimal by equality, '
      'then its canonical string matches exactly.',
      () async {
        final rows = await ObjectWithDecimalPrecision.db.find(
          session,
          where: (t) =>
              t.quantity.equals(Decimal.parse('123456789012345.678900')),
        );

        expect(rows.map((r) => r.price), [Decimal.parse('12.3')]);
      },
    );

    test(
      'when filtering by a set, '
      'then every literal uses the column scale.',
      () async {
        final rows = await ObjectWithDecimalPrecision.db.find(
          session,
          where: (t) =>
              t.price.inSet({Decimal.parse('-12.3'), Decimal.parse('12.3')}),
          orderBy: (t) => t.price,
        );

        expect(rows.map((r) => r.price), [
          Decimal.parse('-12.3'),
          Decimal.parse('12.3'),
        ]);
      },
    );

    test(
      'when filtering above a negative bound between representable values, '
      'then the bound is compared without rounding it to a stored value.',
      () async {
        final rows = await ObjectWithDecimalPrecision.db.find(
          session,
          where: (t) => t.price > Decimal.parse('-12.301'),
          orderBy: (t) => t.price,
        );

        expect(rows.map((r) => r.price), [
          Decimal.parse('-12.3'),
          Decimal.zero,
          Decimal.parse('12.3'),
        ]);
      },
    );

    test(
      'when filtering by an inclusive range, '
      'then the result uses numeric integer ordering.',
      () async {
        final rows = await ObjectWithDecimalPrecision.db.find(
          session,
          where: (t) =>
              t.price.between(Decimal.parse('-0.001'), Decimal.parse('12.299')),
        );

        expect(rows.map((r) => r.price), [Decimal.zero]);
      },
    );

    test(
      'when updating matching rows, '
      'then the filter and new values use the declared scales.',
      () async {
        await ObjectWithDecimalPrecision.db.updateWhere(
          session,
          columnValues: (t) => [
            t.price(Decimal.parse('4.567')),
            t.quantity(Decimal.parse('-123456789012345.67895')),
          ],
          where: (t) => t.price.equals(Decimal.zero),
        );
        final rows = await ObjectWithDecimalPrecision.db.find(
          session,
          where: (t) => t.price.equals(Decimal.parse('4.57')),
        );

        expect(rows, hasLength(1));
        expect(rows.single.quantity, Decimal.parse('-123456789012345.679'));
      },
    );

    test(
      'when deleting by a decimal filter, '
      'then only the matching row is deleted.',
      () async {
        final rows = await ObjectWithDecimalPrecision.db.deleteWhere(
          session,
          where: (t) => t.price.equals(Decimal.parse('-12.3')),
        );
        final count = await ObjectWithDecimalPrecision.db.count(session);

        expect(rows.map((r) => r.price), [Decimal.parse('-12.3')]);
        expect(count, 2);
      },
    );

    test(
      'when ordering a TEXT decimal, '
      'then unsupported numeric ordering is rejected.',
      () async {
        await expectLater(
          ObjectWithDecimalPrecision.db.find(
            session,
            orderBy: (t) => t.quantity,
          ),
          throwsUnsupportedError,
        );
      },
    );

    test(
      'when using a range on a TEXT decimal, '
      'then unsupported numeric comparison is rejected.',
      () async {
        await expectLater(
          ObjectWithDecimalPrecision.db.find(
            session,
            where: (t) => t.quantity > Decimal.zero,
          ),
          throwsUnsupportedError,
        );
      },
    );
  });

  test(
    'Given the generated decimal table, '
    'when the live schema is compared to its model, '
    'then precision, scale, and decimal defaults match.',
    () async {
      final expected = session.db.analyzer
          .getTargetTableDefinitions()
          .firstWhere((table) => table.name == 'object_with_decimal_precision');

      final actual = await session.db.analyzer.getColumnDefinitions(
        schemaName: session.db.dialect == DatabaseDialect.sqlite
            ? 'main'
            : 'public',
        tableName: expected.name,
      );

      for (final column in expected.columns) {
        expect(
          column.like(actual.firstWhere((value) => value.name == column.name)),
          isEmpty,
          reason: column.name,
        );
      }
    },
  );

  group('Given persisted INTEGER and TEXT decimals,', () {
    late ObjectWithDecimalPrecision row;

    setUp(() async {
      row = await ObjectWithDecimalPrecision.db.insertRow(
        session,
        ObjectWithDecimalPrecision(
          price: Decimal.parse('1.23'),
          quantity: Decimal.parse('123456789012345.6789'),
          unbounded: Decimal.parse('12345678901234567890.00000001'),
        ),
      );
    });

    test(
      'when updated through the row API, '
      'then the changed values round once and retain their precision.',
      () async {
        final changed = row.copyWith(
          price: Decimal.parse('-0.005'),
          quantity: Decimal.parse('-123456789012345.67895'),
        );

        final updated = await ObjectWithDecimalPrecision.db.updateRow(
          session,
          changed,
        );
        final fetched = (await ObjectWithDecimalPrecision.db.findById(
          session,
          row.id!,
        ))!;

        expect(updated.price, Decimal.parse('-0.01'));
        expect(fetched.price, updated.price);
        expect(fetched.quantity, Decimal.parse('-123456789012345.679'));
        expect(fetched.unbounded, row.unbounded);
      },
    );

    test(
      'when updated through the batch API, '
      'then declared column types preserve decimal values.',
      () async {
        final changed = row.copyWith(
          price: Decimal.parse('12'),
          quantity: Decimal.parse('123456789012345.67895'),
        );

        final updated = await ObjectWithDecimalPrecision.db.update(session, [
          changed,
        ]);
        final fetched = (await ObjectWithDecimalPrecision.db.findById(
          session,
          row.id!,
        ))!;

        expect(updated.single.price, Decimal.parse('12'));
        expect(fetched.price, updated.single.price);
        expect(fetched.quantity, Decimal.parse('123456789012345.679'));
        expect(fetched.unbounded, row.unbounded);
      },
    );
  });
}
