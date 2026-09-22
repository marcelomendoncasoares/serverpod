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

abstract class DecimalDefault
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  DecimalDefault._({
    this.id,
    _is.Decimal? decimalDefault,
    _is.Decimal? decimalDefaultNull,
  }) : decimalDefault = decimalDefault ?? _is.Decimal.parse('10.5'),
       decimalDefaultNull = decimalDefaultNull ?? _is.Decimal.parse('20.5');

  factory DecimalDefault({
    int? id,
    _is.Decimal? decimalDefault,
    _is.Decimal? decimalDefaultNull,
  }) = _DecimalDefaultImpl;

  factory DecimalDefault.fromJson(Map<String, dynamic> jsonSerialization) {
    return DecimalDefault(
      id: jsonSerialization['id'] as int?,
      decimalDefault: jsonSerialization['decimalDefault'] == null
          ? null
          : _is.DecimalJsonExtension.fromJson(
              jsonSerialization['decimalDefault'],
            ),
      decimalDefaultNull: jsonSerialization['decimalDefaultNull'] == null
          ? null
          : _is.DecimalJsonExtension.fromJson(
              jsonSerialization['decimalDefaultNull'],
            ),
    );
  }

  static final t = DecimalDefaultTable();

  static const db = DecimalDefaultRepository._();

  @override
  int? id;

  _is.Decimal decimalDefault;

  _is.Decimal? decimalDefaultNull;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [DecimalDefault]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  DecimalDefault copyWith({
    int? id,
    _is.Decimal? decimalDefault,
    _is.Decimal? decimalDefaultNull,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DecimalDefault',
      if (id != null) 'id': id,
      'decimalDefault': decimalDefault.toJson(),
      if (decimalDefaultNull != null)
        'decimalDefaultNull': decimalDefaultNull?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DecimalDefault',
      if (id != null) 'id': id,
      'decimalDefault': decimalDefault.toJson(),
      if (decimalDefaultNull != null)
        'decimalDefaultNull': decimalDefaultNull?.toJson(),
    };
  }

  static DecimalDefaultInclude include() {
    return DecimalDefaultInclude._();
  }

  static DecimalDefaultIncludeList includeList({
    _is.WhereExpressionBuilder<DecimalDefaultTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DecimalDefaultTable>? orderBy,
    _is.OrderByListBuilder<DecimalDefaultTable>? orderByList,
    DecimalDefaultInclude? include,
  }) {
    return DecimalDefaultIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DecimalDefault.t),
      orderByList: orderByList?.call(DecimalDefault.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DecimalDefaultImpl extends DecimalDefault {
  _DecimalDefaultImpl({
    int? id,
    _is.Decimal? decimalDefault,
    _is.Decimal? decimalDefaultNull,
  }) : super._(
         id: id,
         decimalDefault: decimalDefault,
         decimalDefaultNull: decimalDefaultNull,
       );

  /// Returns a shallow copy of this [DecimalDefault]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  DecimalDefault copyWith({
    Object? id = _Undefined,
    _is.Decimal? decimalDefault,
    Object? decimalDefaultNull = _Undefined,
  }) {
    return DecimalDefault(
      id: id is int? ? id : this.id,
      decimalDefault: decimalDefault ?? this.decimalDefault,
      decimalDefaultNull: decimalDefaultNull is _is.Decimal?
          ? decimalDefaultNull
          : this.decimalDefaultNull,
    );
  }
}

class DecimalDefaultUpdateTable extends _is.UpdateTable<DecimalDefaultTable> {
  DecimalDefaultUpdateTable(super.table);

  _is.ColumnValue<_is.Decimal, _is.Decimal> decimalDefault(_is.Decimal value) =>
      _is.ColumnValue(
        table.decimalDefault,
        value,
      );

  _is.ColumnValue<_is.Decimal, _is.Decimal> decimalDefaultNull(
    _is.Decimal? value,
  ) => _is.ColumnValue(
    table.decimalDefaultNull,
    value,
  );
}

class DecimalDefaultTable extends _is.Table<int?> {
  DecimalDefaultTable({super.tableRelation})
    : super(tableName: 'decimal_default') {
    updateTable = DecimalDefaultUpdateTable(this);
    decimalDefault = _is.ColumnDecimal(
      'decimalDefault',
      this,
      hasDefault: true,
    );
    decimalDefaultNull = _is.ColumnDecimal(
      'decimalDefaultNull',
      this,
      hasDefault: true,
    );
  }

  late final DecimalDefaultUpdateTable updateTable;

  late final _is.ColumnDecimal decimalDefault;

  late final _is.ColumnDecimal decimalDefaultNull;

  @override
  List<_is.Column> get columns => [
    id,
    decimalDefault,
    decimalDefaultNull,
  ];
}

class DecimalDefaultInclude extends _is.IncludeObject {
  DecimalDefaultInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => DecimalDefault.t;
}

class DecimalDefaultIncludeList extends _is.IncludeList {
  DecimalDefaultIncludeList._({
    _is.WhereExpressionBuilder<DecimalDefaultTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(DecimalDefault.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => DecimalDefault.t;
}

class DecimalDefaultRepository {
  const DecimalDefaultRepository._();

  /// Returns a list of [DecimalDefault]s matching the given query parameters.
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
  Future<List<DecimalDefault>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DecimalDefaultTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DecimalDefaultTable>? orderBy,
    _is.OrderByListBuilder<DecimalDefaultTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<DecimalDefault>(
      where: where?.call(DecimalDefault.t),
      orderBy: orderBy?.call(DecimalDefault.t),
      orderByList: orderByList?.call(DecimalDefault.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [DecimalDefault]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `DecimalDefault.t`.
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
  _ida.Stream<List<DecimalDefault>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DecimalDefaultTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DecimalDefaultTable>? orderBy,
    _is.OrderByListBuilder<DecimalDefaultTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<DecimalDefault>(
      where: where?.call(DecimalDefault.t),
      orderBy: orderBy?.call(DecimalDefault.t),
      orderByList: orderByList?.call(DecimalDefault.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [DecimalDefault] matching the given query parameters.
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
  Future<DecimalDefault?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DecimalDefaultTable>? where,
    int? offset,
    _is.OrderByBuilder<DecimalDefaultTable>? orderBy,
    _is.OrderByListBuilder<DecimalDefaultTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<DecimalDefault>(
      where: where?.call(DecimalDefault.t),
      orderBy: orderBy?.call(DecimalDefault.t),
      orderByList: orderByList?.call(DecimalDefault.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [DecimalDefault] by its [id] or null if no such row exists.
  Future<DecimalDefault?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<DecimalDefault>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [DecimalDefault]s in the list and returns the inserted rows.
  ///
  /// The returned [DecimalDefault]s will have their `id` fields set.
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
  Future<List<DecimalDefault>> insert(
    _is.DatabaseSession session,
    List<DecimalDefault> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<DecimalDefault>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [DecimalDefault] and returns the inserted row.
  ///
  /// The returned [DecimalDefault] will have its `id` field set.
  Future<DecimalDefault> insertRow(
    _is.DatabaseSession session,
    DecimalDefault row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<DecimalDefault>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [DecimalDefault]s in the list and returns the resulting rows.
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
  /// The returned [DecimalDefault]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DecimalDefault>> upsert(
    _is.DatabaseSession session,
    List<DecimalDefault> rows, {
    required _is.ColumnSelections<DecimalDefaultTable> conflictColumns,
    _is.ColumnSelections<DecimalDefaultTable>? updateColumns,
    _is.WhereExpressionBuilder<DecimalDefaultTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<DecimalDefault>(
      rows,
      conflictColumns: conflictColumns(DecimalDefault.t),
      updateColumns: updateColumns?.call(DecimalDefault.t),
      updateWhere: updateWhere?.call(DecimalDefault.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [DecimalDefault] and returns the resulting row.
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
  /// The returned [DecimalDefault] will have its `id` field set.
  Future<DecimalDefault?> upsertRow(
    _is.DatabaseSession session,
    DecimalDefault row, {
    required _is.ColumnSelections<DecimalDefaultTable> conflictColumns,
    _is.ColumnSelections<DecimalDefaultTable>? updateColumns,
    _is.WhereExpressionBuilder<DecimalDefaultTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<DecimalDefault>(
      row,
      conflictColumns: conflictColumns(DecimalDefault.t),
      updateColumns: updateColumns?.call(DecimalDefault.t),
      updateWhere: updateWhere?.call(DecimalDefault.t),
      transaction: transaction,
    );
  }

  /// Updates all [DecimalDefault]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DecimalDefault>> update(
    _is.DatabaseSession session,
    List<DecimalDefault> rows, {
    _is.ColumnSelections<DecimalDefaultTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<DecimalDefault>(
      rows,
      columns: columns?.call(DecimalDefault.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [DecimalDefault]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<DecimalDefault> updateRow(
    _is.DatabaseSession session,
    DecimalDefault row, {
    _is.ColumnSelections<DecimalDefaultTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<DecimalDefault>(
      row,
      columns: columns?.call(DecimalDefault.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DecimalDefault] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<DecimalDefault?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<DecimalDefaultUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<DecimalDefault>(
      id,
      columnValues: columnValues(DecimalDefault.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [DecimalDefault]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DecimalDefault>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<DecimalDefaultUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<DecimalDefaultTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DecimalDefaultTable>? orderBy,
    _is.OrderByListBuilder<DecimalDefaultTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<DecimalDefault>(
      columnValues: columnValues(DecimalDefault.t.updateTable),
      where: where(DecimalDefault.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DecimalDefault.t),
      orderByList: orderByList?.call(DecimalDefault.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [DecimalDefault]s in the list and returns the deleted rows.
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
  Future<List<DecimalDefault>> delete(
    _is.DatabaseSession session,
    List<DecimalDefault> rows, {
    _is.OrderByBuilder<DecimalDefaultTable>? orderBy,
    _is.OrderByListBuilder<DecimalDefaultTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<DecimalDefault>(
      rows,
      orderBy: orderBy?.call(DecimalDefault.t),
      orderByList: orderByList?.call(DecimalDefault.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [DecimalDefault].
  Future<DecimalDefault> deleteRow(
    _is.DatabaseSession session,
    DecimalDefault row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<DecimalDefault>(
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
  Future<List<DecimalDefault>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DecimalDefaultTable> where,
    _is.OrderByBuilder<DecimalDefaultTable>? orderBy,
    _is.OrderByListBuilder<DecimalDefaultTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<DecimalDefault>(
      where: where(DecimalDefault.t),
      orderBy: orderBy?.call(DecimalDefault.t),
      orderByList: orderByList?.call(DecimalDefault.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DecimalDefaultTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<DecimalDefault>(
      where: where?.call(DecimalDefault.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [DecimalDefault] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DecimalDefaultTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<DecimalDefault>(
      where: where(DecimalDefault.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
