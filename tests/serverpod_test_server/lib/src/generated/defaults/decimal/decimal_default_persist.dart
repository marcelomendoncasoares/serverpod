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

abstract class DecimalDefaultPersist
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  DecimalDefaultPersist._({
    this.id,
    this.decimalDefaultPersist,
  });

  factory DecimalDefaultPersist({
    int? id,
    _is.Decimal? decimalDefaultPersist,
  }) = _DecimalDefaultPersistImpl;

  factory DecimalDefaultPersist.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return DecimalDefaultPersist(
      id: jsonSerialization['id'] as int?,
      decimalDefaultPersist: jsonSerialization['decimalDefaultPersist'] == null
          ? null
          : _is.DecimalJsonExtension.fromJson(
              jsonSerialization['decimalDefaultPersist'],
            ),
    );
  }

  static final t = DecimalDefaultPersistTable();

  static const db = DecimalDefaultPersistRepository._();

  @override
  int? id;

  _is.Decimal? decimalDefaultPersist;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [DecimalDefaultPersist]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  DecimalDefaultPersist copyWith({
    int? id,
    _is.Decimal? decimalDefaultPersist,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DecimalDefaultPersist',
      if (id != null) 'id': id,
      if (decimalDefaultPersist != null)
        'decimalDefaultPersist': decimalDefaultPersist?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DecimalDefaultPersist',
      if (id != null) 'id': id,
      if (decimalDefaultPersist != null)
        'decimalDefaultPersist': decimalDefaultPersist?.toJson(),
    };
  }

  static DecimalDefaultPersistInclude include() {
    return DecimalDefaultPersistInclude._();
  }

  static DecimalDefaultPersistIncludeList includeList({
    _is.WhereExpressionBuilder<DecimalDefaultPersistTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DecimalDefaultPersistTable>? orderBy,
    _is.OrderByListBuilder<DecimalDefaultPersistTable>? orderByList,
    DecimalDefaultPersistInclude? include,
  }) {
    return DecimalDefaultPersistIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DecimalDefaultPersist.t),
      orderByList: orderByList?.call(DecimalDefaultPersist.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DecimalDefaultPersistImpl extends DecimalDefaultPersist {
  _DecimalDefaultPersistImpl({
    int? id,
    _is.Decimal? decimalDefaultPersist,
  }) : super._(
         id: id,
         decimalDefaultPersist: decimalDefaultPersist,
       );

  /// Returns a shallow copy of this [DecimalDefaultPersist]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  DecimalDefaultPersist copyWith({
    Object? id = _Undefined,
    Object? decimalDefaultPersist = _Undefined,
  }) {
    return DecimalDefaultPersist(
      id: id is int? ? id : this.id,
      decimalDefaultPersist: decimalDefaultPersist is _is.Decimal?
          ? decimalDefaultPersist
          : this.decimalDefaultPersist,
    );
  }
}

class DecimalDefaultPersistUpdateTable
    extends _is.UpdateTable<DecimalDefaultPersistTable> {
  DecimalDefaultPersistUpdateTable(super.table);

  _is.ColumnValue<_is.Decimal, _is.Decimal> decimalDefaultPersist(
    _is.Decimal? value,
  ) => _is.ColumnValue(
    table.decimalDefaultPersist,
    value,
  );
}

class DecimalDefaultPersistTable extends _is.Table<int?> {
  DecimalDefaultPersistTable({super.tableRelation})
    : super(tableName: 'decimal_default_persist') {
    updateTable = DecimalDefaultPersistUpdateTable(this);
    decimalDefaultPersist = _is.ColumnDecimal(
      'decimalDefaultPersist',
      this,
      hasDefault: true,
    );
  }

  late final DecimalDefaultPersistUpdateTable updateTable;

  late final _is.ColumnDecimal decimalDefaultPersist;

  @override
  List<_is.Column> get columns => [
    id,
    decimalDefaultPersist,
  ];
}

class DecimalDefaultPersistInclude extends _is.IncludeObject {
  DecimalDefaultPersistInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => DecimalDefaultPersist.t;
}

class DecimalDefaultPersistIncludeList extends _is.IncludeList {
  DecimalDefaultPersistIncludeList._({
    _is.WhereExpressionBuilder<DecimalDefaultPersistTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(DecimalDefaultPersist.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => DecimalDefaultPersist.t;
}

class DecimalDefaultPersistRepository {
  const DecimalDefaultPersistRepository._();

  /// Returns a list of [DecimalDefaultPersist]s matching the given query parameters.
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
  Future<List<DecimalDefaultPersist>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DecimalDefaultPersistTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DecimalDefaultPersistTable>? orderBy,
    _is.OrderByListBuilder<DecimalDefaultPersistTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<DecimalDefaultPersist>(
      where: where?.call(DecimalDefaultPersist.t),
      orderBy: orderBy?.call(DecimalDefaultPersist.t),
      orderByList: orderByList?.call(DecimalDefaultPersist.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [DecimalDefaultPersist]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `DecimalDefaultPersist.t`.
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
  _ida.Stream<List<DecimalDefaultPersist>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DecimalDefaultPersistTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DecimalDefaultPersistTable>? orderBy,
    _is.OrderByListBuilder<DecimalDefaultPersistTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<DecimalDefaultPersist>(
      where: where?.call(DecimalDefaultPersist.t),
      orderBy: orderBy?.call(DecimalDefaultPersist.t),
      orderByList: orderByList?.call(DecimalDefaultPersist.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [DecimalDefaultPersist] matching the given query parameters.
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
  Future<DecimalDefaultPersist?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DecimalDefaultPersistTable>? where,
    int? offset,
    _is.OrderByBuilder<DecimalDefaultPersistTable>? orderBy,
    _is.OrderByListBuilder<DecimalDefaultPersistTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<DecimalDefaultPersist>(
      where: where?.call(DecimalDefaultPersist.t),
      orderBy: orderBy?.call(DecimalDefaultPersist.t),
      orderByList: orderByList?.call(DecimalDefaultPersist.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [DecimalDefaultPersist] by its [id] or null if no such row exists.
  Future<DecimalDefaultPersist?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<DecimalDefaultPersist>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [DecimalDefaultPersist]s in the list and returns the inserted rows.
  ///
  /// The returned [DecimalDefaultPersist]s will have their `id` fields set.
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
  Future<List<DecimalDefaultPersist>> insert(
    _is.DatabaseSession session,
    List<DecimalDefaultPersist> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<DecimalDefaultPersist>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [DecimalDefaultPersist] and returns the inserted row.
  ///
  /// The returned [DecimalDefaultPersist] will have its `id` field set.
  Future<DecimalDefaultPersist> insertRow(
    _is.DatabaseSession session,
    DecimalDefaultPersist row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<DecimalDefaultPersist>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [DecimalDefaultPersist]s in the list and returns the resulting rows.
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
  /// The returned [DecimalDefaultPersist]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DecimalDefaultPersist>> upsert(
    _is.DatabaseSession session,
    List<DecimalDefaultPersist> rows, {
    required _is.ColumnSelections<DecimalDefaultPersistTable> conflictColumns,
    _is.ColumnSelections<DecimalDefaultPersistTable>? updateColumns,
    _is.WhereExpressionBuilder<DecimalDefaultPersistTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<DecimalDefaultPersist>(
      rows,
      conflictColumns: conflictColumns(DecimalDefaultPersist.t),
      updateColumns: updateColumns?.call(DecimalDefaultPersist.t),
      updateWhere: updateWhere?.call(DecimalDefaultPersist.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [DecimalDefaultPersist] and returns the resulting row.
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
  /// The returned [DecimalDefaultPersist] will have its `id` field set.
  Future<DecimalDefaultPersist?> upsertRow(
    _is.DatabaseSession session,
    DecimalDefaultPersist row, {
    required _is.ColumnSelections<DecimalDefaultPersistTable> conflictColumns,
    _is.ColumnSelections<DecimalDefaultPersistTable>? updateColumns,
    _is.WhereExpressionBuilder<DecimalDefaultPersistTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<DecimalDefaultPersist>(
      row,
      conflictColumns: conflictColumns(DecimalDefaultPersist.t),
      updateColumns: updateColumns?.call(DecimalDefaultPersist.t),
      updateWhere: updateWhere?.call(DecimalDefaultPersist.t),
      transaction: transaction,
    );
  }

  /// Updates all [DecimalDefaultPersist]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DecimalDefaultPersist>> update(
    _is.DatabaseSession session,
    List<DecimalDefaultPersist> rows, {
    _is.ColumnSelections<DecimalDefaultPersistTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<DecimalDefaultPersist>(
      rows,
      columns: columns?.call(DecimalDefaultPersist.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [DecimalDefaultPersist]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<DecimalDefaultPersist> updateRow(
    _is.DatabaseSession session,
    DecimalDefaultPersist row, {
    _is.ColumnSelections<DecimalDefaultPersistTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<DecimalDefaultPersist>(
      row,
      columns: columns?.call(DecimalDefaultPersist.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DecimalDefaultPersist] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<DecimalDefaultPersist?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<DecimalDefaultPersistUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<DecimalDefaultPersist>(
      id,
      columnValues: columnValues(DecimalDefaultPersist.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [DecimalDefaultPersist]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DecimalDefaultPersist>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<DecimalDefaultPersistUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<DecimalDefaultPersistTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DecimalDefaultPersistTable>? orderBy,
    _is.OrderByListBuilder<DecimalDefaultPersistTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<DecimalDefaultPersist>(
      columnValues: columnValues(DecimalDefaultPersist.t.updateTable),
      where: where(DecimalDefaultPersist.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DecimalDefaultPersist.t),
      orderByList: orderByList?.call(DecimalDefaultPersist.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [DecimalDefaultPersist]s in the list and returns the deleted rows.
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
  Future<List<DecimalDefaultPersist>> delete(
    _is.DatabaseSession session,
    List<DecimalDefaultPersist> rows, {
    _is.OrderByBuilder<DecimalDefaultPersistTable>? orderBy,
    _is.OrderByListBuilder<DecimalDefaultPersistTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<DecimalDefaultPersist>(
      rows,
      orderBy: orderBy?.call(DecimalDefaultPersist.t),
      orderByList: orderByList?.call(DecimalDefaultPersist.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [DecimalDefaultPersist].
  Future<DecimalDefaultPersist> deleteRow(
    _is.DatabaseSession session,
    DecimalDefaultPersist row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<DecimalDefaultPersist>(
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
  Future<List<DecimalDefaultPersist>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DecimalDefaultPersistTable> where,
    _is.OrderByBuilder<DecimalDefaultPersistTable>? orderBy,
    _is.OrderByListBuilder<DecimalDefaultPersistTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<DecimalDefaultPersist>(
      where: where(DecimalDefaultPersist.t),
      orderBy: orderBy?.call(DecimalDefaultPersist.t),
      orderByList: orderByList?.call(DecimalDefaultPersist.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DecimalDefaultPersistTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<DecimalDefaultPersist>(
      where: where?.call(DecimalDefaultPersist.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [DecimalDefaultPersist] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DecimalDefaultPersistTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<DecimalDefaultPersist>(
      where: where(DecimalDefaultPersist.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
