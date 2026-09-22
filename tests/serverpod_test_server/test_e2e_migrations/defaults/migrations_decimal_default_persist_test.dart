@Timeout(Duration(minutes: 5))
import 'package:serverpod_database/serverpod_database.dart';
import 'package:serverpod_test_server/test_util/migration_test_utils.dart';
import 'package:serverpod_test_server/test_util/service_client.dart';
import 'package:test/test.dart';

void main() {
  group('Given a model declaring a Decimal defaultPersist value,', () {
    late Map<String, String> protocols;

    setUpAll(() {
      protocols = {
        'migrated_table': '''
class: MigratedTable
table: migrated_table
fields:
  decimalDefaultPersist: Decimal?, defaultPersist=10.5
''',
      };
    });

    tearDownAll(() async {
      await MigrationTestUtils.migrationTestCleanup(
        resetSql: 'DROP TABLE IF EXISTS migrated_table;',
        serviceClient: serviceClient,
      );
    });

    group('when its migration is generated and applied,', () {
      late int createExitCode;
      late int applyExitCode;
      late TableDefinition? table;

      setUpAll(() async {
        createExitCode = await MigrationTestUtils.createMigrationFromProtocols(
          protocols: protocols,
          tag: 'add-table',
        );
        applyExitCode = await MigrationTestUtils.runApplyMigrations();
        final live = await serviceClient.insights.getLiveDatabaseDefinition();
        table = live.tables
            .where((table) => table.name == 'migrated_table')
            .firstOrNull;
      });

      test('then both migration commands succeed.', () {
        expect(createExitCode, 0);
        expect(applyExitCode, 0);
      });

      test('then the live table contains the id and decimal columns.', () {
        expect(table, isNotNull);
        expect(table!.columns.map((column) => column.name), [
          'id',
          'decimalDefaultPersist',
        ]);
      });

      test('then the decimal column retains its persistence default.', () {
        expect(table!.columns.last.columnDefault, '10.5');
      });
    });
  });
}
