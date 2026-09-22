/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

abstract class DecimalDefaultMix
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  DecimalDefaultMix._({
    this.id,
    _is.Decimal? decimalDefaultAndDefaultModel,
    _is.Decimal? decimalDefaultAndDefaultPersist,
    _is.Decimal? decimalDefaultModelAndDefaultPersist,
  }) : decimalDefaultAndDefaultModel =
           decimalDefaultAndDefaultModel ?? _is.Decimal.parse('20.5'),
       decimalDefaultAndDefaultPersist =
           decimalDefaultAndDefaultPersist ?? _is.Decimal.parse('10.5'),
       decimalDefaultModelAndDefaultPersist =
           decimalDefaultModelAndDefaultPersist ?? _is.Decimal.parse('10.5');

  factory DecimalDefaultMix({
    int? id,
    _is.Decimal? decimalDefaultAndDefaultModel,
    _is.Decimal? decimalDefaultAndDefaultPersist,
    _is.Decimal? decimalDefaultModelAndDefaultPersist,
  }) = _DecimalDefaultMixImpl;

  factory DecimalDefaultMix.fromJson(Map<String, dynamic> jsonSerialization) {
    return DecimalDefaultMix(
      id: jsonSerialization['id'] as int?,
      decimalDefaultAndDefaultModel:
          jsonSerialization['decimalDefaultAndDefaultModel'] == null
          ? null
          : _is.DecimalJsonExtension.fromJson(
              jsonSerialization['decimalDefaultAndDefaultModel'],
            ),
      decimalDefaultAndDefaultPersist:
          jsonSerialization['decimalDefaultAndDefaultPersist'] == null
          ? null
          : _is.DecimalJsonExtension.fromJson(
              jsonSerialization['decimalDefaultAndDefaultPersist'],
            ),
      decimalDefaultModelAndDefaultPersist:
          jsonSerialization['decimalDefaultModelAndDefaultPersist'] == null
          ? null
          : _is.DecimalJsonExtension.fromJson(
              jsonSerialization['decimalDefaultModelAndDefaultPersist'],
            ),
    );
  }

  static final t = DecimalDefaultMixTable();

  static const db = DecimalDefaultMixRepository._();

  @override
  int? id;

  _is.Decimal decimalDefaultAndDefaultModel;

  _is.Decimal decimalDefaultAndDefaultPersist;

  _is.Decimal decimalDefaultModelAndDefaultPersist;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [DecimalDefaultMix]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  DecimalDefaultMix copyWith({
    int? id,
    _is.Decimal? decimalDefaultAndDefaultModel,
    _is.Decimal? decimalDefaultAndDefaultPersist,
    _is.Decimal? decimalDefaultModelAndDefaultPersist,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DecimalDefaultMix',
      if (id != null) 'id': id,
      'decimalDefaultAndDefaultModel': decimalDefaultAndDefaultModel.toJson(),
      'decimalDefaultAndDefaultPersist': decimalDefaultAndDefaultPersist
          .toJson(),
      'decimalDefaultModelAndDefaultPersist':
          decimalDefaultModelAndDefaultPersist.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DecimalDefaultMix',
      if (id != null) 'id': id,
      'decimalDefaultAndDefaultModel': decimalDefaultAndDefaultModel.toJson(),
      'decimalDefaultAndDefaultPersist': decimalDefaultAndDefaultPersist
          .toJson(),
      'decimalDefaultModelAndDefaultPersist':
          decimalDefaultModelAndDefaultPersist.toJson(),
    };
  }

  static DecimalDefaultMixInclude include() {
    return DecimalDefaultMixInclude._();
  }

  static DecimalDefaultMixIncludeList includeList({
    _is.WhereExpressionBuilder<DecimalDefaultMixTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DecimalDefaultMixTable>? orderBy,
    _is.OrderByListBuilder<DecimalDefaultMixTable>? orderByList,
    DecimalDefaultMixInclude? include,
  }) {
    return DecimalDefaultMixIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DecimalDefaultMix.t),
      orderByList: orderByList?.call(DecimalDefaultMix.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DecimalDefaultMixImpl extends DecimalDefaultMix {
  _DecimalDefaultMixImpl({
    int? id,
    _is.Decimal? decimalDefaultAndDefaultModel,
    _is.Decimal? decimalDefaultAndDefaultPersist,
    _is.Decimal? decimalDefaultModelAndDefaultPersist,
  }) : super._(
         id: id,
         decimalDefaultAndDefaultModel: decimalDefaultAndDefaultModel,
         decimalDefaultAndDefaultPersist: decimalDefaultAndDefaultPersist,
         decimalDefaultModelAndDefaultPersist:
             decimalDefaultModelAndDefaultPersist,
       );

  /// Returns a shallow copy of this [DecimalDefaultMix]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  DecimalDefaultMix copyWith({
    Object? id = _Undefined,
    _is.Decimal? decimalDefaultAndDefaultModel,
    _is.Decimal? decimalDefaultAndDefaultPersist,
    _is.Decimal? decimalDefaultModelAndDefaultPersist,
  }) {
    return DecimalDefaultMix(
      id: id is int? ? id : this.id,
      decimalDefaultAndDefaultModel:
          decimalDefaultAndDefaultModel ?? this.decimalDefaultAndDefaultModel,
      decimalDefaultAndDefaultPersist:
          decimalDefaultAndDefaultPersist ??
          this.decimalDefaultAndDefaultPersist,
      decimalDefaultModelAndDefaultPersist:
          decimalDefaultModelAndDefaultPersist ??
          this.decimalDefaultModelAndDefaultPersist,
    );
  }
}

class DecimalDefaultMixUpdateTable
    extends _is.UpdateTable<DecimalDefaultMixTable> {
  DecimalDefaultMixUpdateTable(super.table);

  _is.ColumnValue<_is.Decimal, _is.Decimal> decimalDefaultAndDefaultModel(
    _is.Decimal value,
  ) => _is.ColumnValue(
    table.decimalDefaultAndDefaultModel,
    value,
  );

  _is.ColumnValue<_is.Decimal, _is.Decimal> decimalDefaultAndDefaultPersist(
    _is.Decimal value,
  ) => _is.ColumnValue(
    table.decimalDefaultAndDefaultPersist,
    value,
  );

  _is.ColumnValue<_is.Decimal, _is.Decimal>
  decimalDefaultModelAndDefaultPersist(_is.Decimal value) => _is.ColumnValue(
    table.decimalDefaultModelAndDefaultPersist,
    value,
  );
}

class DecimalDefaultMixTable extends _is.Table<int?> {
  DecimalDefaultMixTable({super.tableRelation})
    : super(tableName: 'decimal_default_mix') {
    updateTable = DecimalDefaultMixUpdateTable(this);
    decimalDefaultAndDefaultModel = _is.ColumnDecimal(
      'decimalDefaultAndDefaultModel',
      this,
      hasDefault: true,
    );
    decimalDefaultAndDefaultPersist = _is.ColumnDecimal(
      'decimalDefaultAndDefaultPersist',
      this,
      hasDefault: true,
    );
    decimalDefaultModelAndDefaultPersist = _is.ColumnDecimal(
      'decimalDefaultModelAndDefaultPersist',
      this,
      hasDefault: true,
    );
  }

  late final DecimalDefaultMixUpdateTable updateTable;

  late final _is.ColumnDecimal decimalDefaultAndDefaultModel;

  late final _is.ColumnDecimal decimalDefaultAndDefaultPersist;

  late final _is.ColumnDecimal decimalDefaultModelAndDefaultPersist;

  @override
  List<_is.Column> get columns => [
    id,
    decimalDefaultAndDefaultModel,
    decimalDefaultAndDefaultPersist,
    decimalDefaultModelAndDefaultPersist,
  ];
}

class DecimalDefaultMixInclude extends _is.IncludeObject {
  DecimalDefaultMixInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => DecimalDefaultMix.t;
}

class DecimalDefaultMixIncludeList extends _is.IncludeList {
  DecimalDefaultMixIncludeList._({
    _is.WhereExpressionBuilder<DecimalDefaultMixTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(DecimalDefaultMix.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => DecimalDefaultMix.t;
}

class DecimalDefaultMixRepository {
  const DecimalDefaultMixRepository._();

  /// Returns a list of [DecimalDefaultMix]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<DecimalDefaultMix>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DecimalDefaultMixTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DecimalDefaultMixTable>? orderBy,
    _is.OrderByListBuilder<DecimalDefaultMixTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<DecimalDefaultMix>(
      where: where?.call(DecimalDefaultMix.t),
      orderBy: orderBy?.call(DecimalDefaultMix.t),
      orderByList: orderByList?.call(DecimalDefaultMix.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [DecimalDefaultMix]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `DecimalDefaultMix.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<DecimalDefaultMix>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DecimalDefaultMixTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DecimalDefaultMixTable>? orderBy,
    _is.OrderByListBuilder<DecimalDefaultMixTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<DecimalDefaultMix>(
      where: where?.call(DecimalDefaultMix.t),
      orderBy: orderBy?.call(DecimalDefaultMix.t),
      orderByList: orderByList?.call(DecimalDefaultMix.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [DecimalDefaultMix] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<DecimalDefaultMix?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DecimalDefaultMixTable>? where,
    int? offset,
    _is.OrderByBuilder<DecimalDefaultMixTable>? orderBy,
    _is.OrderByListBuilder<DecimalDefaultMixTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<DecimalDefaultMix>(
      where: where?.call(DecimalDefaultMix.t),
      orderBy: orderBy?.call(DecimalDefaultMix.t),
      orderByList: orderByList?.call(DecimalDefaultMix.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [DecimalDefaultMix] by its [id] or null if no such row exists.
  Future<DecimalDefaultMix?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<DecimalDefaultMix>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [DecimalDefaultMix]s in the list and returns the inserted rows.
  ///
  /// The returned [DecimalDefaultMix]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DecimalDefaultMix>> insert(
    _is.DatabaseSession session,
    List<DecimalDefaultMix> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<DecimalDefaultMix>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [DecimalDefaultMix] and returns the inserted row.
  ///
  /// The returned [DecimalDefaultMix] will have its `id` field set.
  Future<DecimalDefaultMix> insertRow(
    _is.DatabaseSession session,
    DecimalDefaultMix row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<DecimalDefaultMix>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [DecimalDefaultMix]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [DecimalDefaultMix]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DecimalDefaultMix>> upsert(
    _is.DatabaseSession session,
    List<DecimalDefaultMix> rows, {
    required _is.ColumnSelections<DecimalDefaultMixTable> conflictColumns,
    _is.ColumnSelections<DecimalDefaultMixTable>? updateColumns,
    _is.WhereExpressionBuilder<DecimalDefaultMixTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<DecimalDefaultMix>(
      rows,
      conflictColumns: conflictColumns(DecimalDefaultMix.t),
      updateColumns: updateColumns?.call(DecimalDefaultMix.t),
      updateWhere: updateWhere?.call(DecimalDefaultMix.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [DecimalDefaultMix] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [DecimalDefaultMix] will have its `id` field set.
  Future<DecimalDefaultMix?> upsertRow(
    _is.DatabaseSession session,
    DecimalDefaultMix row, {
    required _is.ColumnSelections<DecimalDefaultMixTable> conflictColumns,
    _is.ColumnSelections<DecimalDefaultMixTable>? updateColumns,
    _is.WhereExpressionBuilder<DecimalDefaultMixTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<DecimalDefaultMix>(
      row,
      conflictColumns: conflictColumns(DecimalDefaultMix.t),
      updateColumns: updateColumns?.call(DecimalDefaultMix.t),
      updateWhere: updateWhere?.call(DecimalDefaultMix.t),
      transaction: transaction,
    );
  }

  /// Updates all [DecimalDefaultMix]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DecimalDefaultMix>> update(
    _is.DatabaseSession session,
    List<DecimalDefaultMix> rows, {
    _is.ColumnSelections<DecimalDefaultMixTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<DecimalDefaultMix>(
      rows,
      columns: columns?.call(DecimalDefaultMix.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [DecimalDefaultMix]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<DecimalDefaultMix> updateRow(
    _is.DatabaseSession session,
    DecimalDefaultMix row, {
    _is.ColumnSelections<DecimalDefaultMixTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<DecimalDefaultMix>(
      row,
      columns: columns?.call(DecimalDefaultMix.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DecimalDefaultMix] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<DecimalDefaultMix?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<DecimalDefaultMixUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<DecimalDefaultMix>(
      id,
      columnValues: columnValues(DecimalDefaultMix.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [DecimalDefaultMix]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DecimalDefaultMix>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<DecimalDefaultMixUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<DecimalDefaultMixTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DecimalDefaultMixTable>? orderBy,
    _is.OrderByListBuilder<DecimalDefaultMixTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<DecimalDefaultMix>(
      columnValues: columnValues(DecimalDefaultMix.t.updateTable),
      where: where(DecimalDefaultMix.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DecimalDefaultMix.t),
      orderByList: orderByList?.call(DecimalDefaultMix.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [DecimalDefaultMix]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DecimalDefaultMix>> delete(
    _is.DatabaseSession session,
    List<DecimalDefaultMix> rows, {
    _is.OrderByBuilder<DecimalDefaultMixTable>? orderBy,
    _is.OrderByListBuilder<DecimalDefaultMixTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<DecimalDefaultMix>(
      rows,
      orderBy: orderBy?.call(DecimalDefaultMix.t),
      orderByList: orderByList?.call(DecimalDefaultMix.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [DecimalDefaultMix].
  Future<DecimalDefaultMix> deleteRow(
    _is.DatabaseSession session,
    DecimalDefaultMix row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<DecimalDefaultMix>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DecimalDefaultMix>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DecimalDefaultMixTable> where,
    _is.OrderByBuilder<DecimalDefaultMixTable>? orderBy,
    _is.OrderByListBuilder<DecimalDefaultMixTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<DecimalDefaultMix>(
      where: where(DecimalDefaultMix.t),
      orderBy: orderBy?.call(DecimalDefaultMix.t),
      orderByList: orderByList?.call(DecimalDefaultMix.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DecimalDefaultMixTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<DecimalDefaultMix>(
      where: where?.call(DecimalDefaultMix.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [DecimalDefaultMix] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DecimalDefaultMixTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<DecimalDefaultMix>(
      where: where(DecimalDefaultMix.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
