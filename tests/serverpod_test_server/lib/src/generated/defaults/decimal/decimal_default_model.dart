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

abstract class DecimalDefaultModel
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  DecimalDefaultModel._({
    this.id,
    _is.Decimal? decimalDefaultModelStr,
    _is.Decimal? decimalDefaultModelStrNull,
  }) : decimalDefaultModelStr =
           decimalDefaultModelStr ?? _is.Decimal.parse('10.5'),
       decimalDefaultModelStrNull =
           decimalDefaultModelStrNull ?? _is.Decimal.parse('20.5');

  factory DecimalDefaultModel({
    int? id,
    _is.Decimal? decimalDefaultModelStr,
    _is.Decimal? decimalDefaultModelStrNull,
  }) = _DecimalDefaultModelImpl;

  factory DecimalDefaultModel.fromJson(Map<String, dynamic> jsonSerialization) {
    return DecimalDefaultModel(
      id: jsonSerialization['id'] as int?,
      decimalDefaultModelStr:
          jsonSerialization['decimalDefaultModelStr'] == null
          ? null
          : _is.DecimalJsonExtension.fromJson(
              jsonSerialization['decimalDefaultModelStr'],
            ),
      decimalDefaultModelStrNull:
          jsonSerialization['decimalDefaultModelStrNull'] == null
          ? null
          : _is.DecimalJsonExtension.fromJson(
              jsonSerialization['decimalDefaultModelStrNull'],
            ),
    );
  }

  static final t = DecimalDefaultModelTable();

  static const db = DecimalDefaultModelRepository._();

  @override
  int? id;

  _is.Decimal decimalDefaultModelStr;

  _is.Decimal? decimalDefaultModelStrNull;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [DecimalDefaultModel]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  DecimalDefaultModel copyWith({
    int? id,
    _is.Decimal? decimalDefaultModelStr,
    _is.Decimal? decimalDefaultModelStrNull,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DecimalDefaultModel',
      if (id != null) 'id': id,
      'decimalDefaultModelStr': decimalDefaultModelStr.toJson(),
      if (decimalDefaultModelStrNull != null)
        'decimalDefaultModelStrNull': decimalDefaultModelStrNull?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DecimalDefaultModel',
      if (id != null) 'id': id,
      'decimalDefaultModelStr': decimalDefaultModelStr.toJson(),
      if (decimalDefaultModelStrNull != null)
        'decimalDefaultModelStrNull': decimalDefaultModelStrNull?.toJson(),
    };
  }

  static DecimalDefaultModelInclude include() {
    return DecimalDefaultModelInclude._();
  }

  static DecimalDefaultModelIncludeList includeList({
    _is.WhereExpressionBuilder<DecimalDefaultModelTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DecimalDefaultModelTable>? orderBy,
    _is.OrderByListBuilder<DecimalDefaultModelTable>? orderByList,
    DecimalDefaultModelInclude? include,
  }) {
    return DecimalDefaultModelIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DecimalDefaultModel.t),
      orderByList: orderByList?.call(DecimalDefaultModel.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DecimalDefaultModelImpl extends DecimalDefaultModel {
  _DecimalDefaultModelImpl({
    int? id,
    _is.Decimal? decimalDefaultModelStr,
    _is.Decimal? decimalDefaultModelStrNull,
  }) : super._(
         id: id,
         decimalDefaultModelStr: decimalDefaultModelStr,
         decimalDefaultModelStrNull: decimalDefaultModelStrNull,
       );

  /// Returns a shallow copy of this [DecimalDefaultModel]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  DecimalDefaultModel copyWith({
    Object? id = _Undefined,
    _is.Decimal? decimalDefaultModelStr,
    Object? decimalDefaultModelStrNull = _Undefined,
  }) {
    return DecimalDefaultModel(
      id: id is int? ? id : this.id,
      decimalDefaultModelStr:
          decimalDefaultModelStr ?? this.decimalDefaultModelStr,
      decimalDefaultModelStrNull: decimalDefaultModelStrNull is _is.Decimal?
          ? decimalDefaultModelStrNull
          : this.decimalDefaultModelStrNull,
    );
  }
}

class DecimalDefaultModelUpdateTable
    extends _is.UpdateTable<DecimalDefaultModelTable> {
  DecimalDefaultModelUpdateTable(super.table);

  _is.ColumnValue<_is.Decimal, _is.Decimal> decimalDefaultModelStr(
    _is.Decimal value,
  ) => _is.ColumnValue(
    table.decimalDefaultModelStr,
    value,
  );

  _is.ColumnValue<_is.Decimal, _is.Decimal> decimalDefaultModelStrNull(
    _is.Decimal? value,
  ) => _is.ColumnValue(
    table.decimalDefaultModelStrNull,
    value,
  );
}

class DecimalDefaultModelTable extends _is.Table<int?> {
  DecimalDefaultModelTable({super.tableRelation})
    : super(tableName: 'decimal_default_model') {
    updateTable = DecimalDefaultModelUpdateTable(this);
    decimalDefaultModelStr = _is.ColumnDecimal(
      'decimalDefaultModelStr',
      this,
    );
    decimalDefaultModelStrNull = _is.ColumnDecimal(
      'decimalDefaultModelStrNull',
      this,
    );
  }

  late final DecimalDefaultModelUpdateTable updateTable;

  late final _is.ColumnDecimal decimalDefaultModelStr;

  late final _is.ColumnDecimal decimalDefaultModelStrNull;

  @override
  List<_is.Column> get columns => [
    id,
    decimalDefaultModelStr,
    decimalDefaultModelStrNull,
  ];
}

class DecimalDefaultModelInclude extends _is.IncludeObject {
  DecimalDefaultModelInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => DecimalDefaultModel.t;
}

class DecimalDefaultModelIncludeList extends _is.IncludeList {
  DecimalDefaultModelIncludeList._({
    _is.WhereExpressionBuilder<DecimalDefaultModelTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(DecimalDefaultModel.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => DecimalDefaultModel.t;
}

class DecimalDefaultModelRepository {
  const DecimalDefaultModelRepository._();

  /// Returns a list of [DecimalDefaultModel]s matching the given query parameters.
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
  Future<List<DecimalDefaultModel>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DecimalDefaultModelTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DecimalDefaultModelTable>? orderBy,
    _is.OrderByListBuilder<DecimalDefaultModelTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<DecimalDefaultModel>(
      where: where?.call(DecimalDefaultModel.t),
      orderBy: orderBy?.call(DecimalDefaultModel.t),
      orderByList: orderByList?.call(DecimalDefaultModel.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [DecimalDefaultModel]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `DecimalDefaultModel.t`.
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
  _ida.Stream<List<DecimalDefaultModel>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DecimalDefaultModelTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DecimalDefaultModelTable>? orderBy,
    _is.OrderByListBuilder<DecimalDefaultModelTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<DecimalDefaultModel>(
      where: where?.call(DecimalDefaultModel.t),
      orderBy: orderBy?.call(DecimalDefaultModel.t),
      orderByList: orderByList?.call(DecimalDefaultModel.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [DecimalDefaultModel] matching the given query parameters.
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
  Future<DecimalDefaultModel?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DecimalDefaultModelTable>? where,
    int? offset,
    _is.OrderByBuilder<DecimalDefaultModelTable>? orderBy,
    _is.OrderByListBuilder<DecimalDefaultModelTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<DecimalDefaultModel>(
      where: where?.call(DecimalDefaultModel.t),
      orderBy: orderBy?.call(DecimalDefaultModel.t),
      orderByList: orderByList?.call(DecimalDefaultModel.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [DecimalDefaultModel] by its [id] or null if no such row exists.
  Future<DecimalDefaultModel?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<DecimalDefaultModel>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [DecimalDefaultModel]s in the list and returns the inserted rows.
  ///
  /// The returned [DecimalDefaultModel]s will have their `id` fields set.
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
  Future<List<DecimalDefaultModel>> insert(
    _is.DatabaseSession session,
    List<DecimalDefaultModel> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<DecimalDefaultModel>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [DecimalDefaultModel] and returns the inserted row.
  ///
  /// The returned [DecimalDefaultModel] will have its `id` field set.
  Future<DecimalDefaultModel> insertRow(
    _is.DatabaseSession session,
    DecimalDefaultModel row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<DecimalDefaultModel>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [DecimalDefaultModel]s in the list and returns the resulting rows.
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
  /// The returned [DecimalDefaultModel]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DecimalDefaultModel>> upsert(
    _is.DatabaseSession session,
    List<DecimalDefaultModel> rows, {
    required _is.ColumnSelections<DecimalDefaultModelTable> conflictColumns,
    _is.ColumnSelections<DecimalDefaultModelTable>? updateColumns,
    _is.WhereExpressionBuilder<DecimalDefaultModelTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<DecimalDefaultModel>(
      rows,
      conflictColumns: conflictColumns(DecimalDefaultModel.t),
      updateColumns: updateColumns?.call(DecimalDefaultModel.t),
      updateWhere: updateWhere?.call(DecimalDefaultModel.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [DecimalDefaultModel] and returns the resulting row.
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
  /// The returned [DecimalDefaultModel] will have its `id` field set.
  Future<DecimalDefaultModel?> upsertRow(
    _is.DatabaseSession session,
    DecimalDefaultModel row, {
    required _is.ColumnSelections<DecimalDefaultModelTable> conflictColumns,
    _is.ColumnSelections<DecimalDefaultModelTable>? updateColumns,
    _is.WhereExpressionBuilder<DecimalDefaultModelTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<DecimalDefaultModel>(
      row,
      conflictColumns: conflictColumns(DecimalDefaultModel.t),
      updateColumns: updateColumns?.call(DecimalDefaultModel.t),
      updateWhere: updateWhere?.call(DecimalDefaultModel.t),
      transaction: transaction,
    );
  }

  /// Updates all [DecimalDefaultModel]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DecimalDefaultModel>> update(
    _is.DatabaseSession session,
    List<DecimalDefaultModel> rows, {
    _is.ColumnSelections<DecimalDefaultModelTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<DecimalDefaultModel>(
      rows,
      columns: columns?.call(DecimalDefaultModel.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [DecimalDefaultModel]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<DecimalDefaultModel> updateRow(
    _is.DatabaseSession session,
    DecimalDefaultModel row, {
    _is.ColumnSelections<DecimalDefaultModelTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<DecimalDefaultModel>(
      row,
      columns: columns?.call(DecimalDefaultModel.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DecimalDefaultModel] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<DecimalDefaultModel?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<DecimalDefaultModelUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<DecimalDefaultModel>(
      id,
      columnValues: columnValues(DecimalDefaultModel.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [DecimalDefaultModel]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DecimalDefaultModel>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<DecimalDefaultModelUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<DecimalDefaultModelTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DecimalDefaultModelTable>? orderBy,
    _is.OrderByListBuilder<DecimalDefaultModelTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<DecimalDefaultModel>(
      columnValues: columnValues(DecimalDefaultModel.t.updateTable),
      where: where(DecimalDefaultModel.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DecimalDefaultModel.t),
      orderByList: orderByList?.call(DecimalDefaultModel.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [DecimalDefaultModel]s in the list and returns the deleted rows.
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
  Future<List<DecimalDefaultModel>> delete(
    _is.DatabaseSession session,
    List<DecimalDefaultModel> rows, {
    _is.OrderByBuilder<DecimalDefaultModelTable>? orderBy,
    _is.OrderByListBuilder<DecimalDefaultModelTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<DecimalDefaultModel>(
      rows,
      orderBy: orderBy?.call(DecimalDefaultModel.t),
      orderByList: orderByList?.call(DecimalDefaultModel.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [DecimalDefaultModel].
  Future<DecimalDefaultModel> deleteRow(
    _is.DatabaseSession session,
    DecimalDefaultModel row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<DecimalDefaultModel>(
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
  Future<List<DecimalDefaultModel>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DecimalDefaultModelTable> where,
    _is.OrderByBuilder<DecimalDefaultModelTable>? orderBy,
    _is.OrderByListBuilder<DecimalDefaultModelTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<DecimalDefaultModel>(
      where: where(DecimalDefaultModel.t),
      orderBy: orderBy?.call(DecimalDefaultModel.t),
      orderByList: orderByList?.call(DecimalDefaultModel.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DecimalDefaultModelTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<DecimalDefaultModel>(
      where: where?.call(DecimalDefaultModel.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [DecimalDefaultModel] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DecimalDefaultModelTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<DecimalDefaultModel>(
      where: where(DecimalDefaultModel.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
