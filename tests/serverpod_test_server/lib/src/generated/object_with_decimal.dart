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

abstract class ObjectWithDecimal
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ObjectWithDecimal._({
    this.id,
    required this.decimalValue,
    this.decimalValueNull,
  });

  factory ObjectWithDecimal({
    int? id,
    required _is.Decimal decimalValue,
    _is.Decimal? decimalValueNull,
  }) = _ObjectWithDecimalImpl;

  factory ObjectWithDecimal.fromJson(Map<String, dynamic> jsonSerialization) {
    return ObjectWithDecimal(
      id: jsonSerialization['id'] as int?,
      decimalValue: _is.DecimalJsonExtension.fromJson(
        jsonSerialization['decimalValue'],
      ),
      decimalValueNull: jsonSerialization['decimalValueNull'] == null
          ? null
          : _is.DecimalJsonExtension.fromJson(
              jsonSerialization['decimalValueNull'],
            ),
    );
  }

  static final t = ObjectWithDecimalTable();

  static const db = ObjectWithDecimalRepository._();

  @override
  int? id;

  _is.Decimal decimalValue;

  _is.Decimal? decimalValueNull;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ObjectWithDecimal]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ObjectWithDecimal copyWith({
    int? id,
    _is.Decimal? decimalValue,
    _is.Decimal? decimalValueNull,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ObjectWithDecimal',
      if (id != null) 'id': id,
      'decimalValue': decimalValue.toJson(),
      if (decimalValueNull != null)
        'decimalValueNull': decimalValueNull?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ObjectWithDecimal',
      if (id != null) 'id': id,
      'decimalValue': decimalValue.toJson(),
      if (decimalValueNull != null)
        'decimalValueNull': decimalValueNull?.toJson(),
    };
  }

  static ObjectWithDecimalInclude include() {
    return ObjectWithDecimalInclude._();
  }

  static ObjectWithDecimalIncludeList includeList({
    _is.WhereExpressionBuilder<ObjectWithDecimalTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ObjectWithDecimalTable>? orderBy,
    _is.OrderByListBuilder<ObjectWithDecimalTable>? orderByList,
    ObjectWithDecimalInclude? include,
  }) {
    return ObjectWithDecimalIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ObjectWithDecimal.t),
      orderByList: orderByList?.call(ObjectWithDecimal.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ObjectWithDecimalImpl extends ObjectWithDecimal {
  _ObjectWithDecimalImpl({
    int? id,
    required _is.Decimal decimalValue,
    _is.Decimal? decimalValueNull,
  }) : super._(
         id: id,
         decimalValue: decimalValue,
         decimalValueNull: decimalValueNull,
       );

  /// Returns a shallow copy of this [ObjectWithDecimal]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ObjectWithDecimal copyWith({
    Object? id = _Undefined,
    _is.Decimal? decimalValue,
    Object? decimalValueNull = _Undefined,
  }) {
    return ObjectWithDecimal(
      id: id is int? ? id : this.id,
      decimalValue: decimalValue ?? this.decimalValue,
      decimalValueNull: decimalValueNull is _is.Decimal?
          ? decimalValueNull
          : this.decimalValueNull,
    );
  }
}

class ObjectWithDecimalUpdateTable
    extends _is.UpdateTable<ObjectWithDecimalTable> {
  ObjectWithDecimalUpdateTable(super.table);

  _is.ColumnValue<_is.Decimal, _is.Decimal> decimalValue(_is.Decimal value) =>
      _is.ColumnValue(
        table.decimalValue,
        value,
      );

  _is.ColumnValue<_is.Decimal, _is.Decimal> decimalValueNull(
    _is.Decimal? value,
  ) => _is.ColumnValue(
    table.decimalValueNull,
    value,
  );
}

class ObjectWithDecimalTable extends _is.Table<int?> {
  ObjectWithDecimalTable({super.tableRelation})
    : super(tableName: 'object_with_decimal') {
    updateTable = ObjectWithDecimalUpdateTable(this);
    decimalValue = _is.ColumnDecimal(
      'decimalValue',
      this,
    );
    decimalValueNull = _is.ColumnDecimal(
      'decimalValueNull',
      this,
    );
  }

  late final ObjectWithDecimalUpdateTable updateTable;

  late final _is.ColumnDecimal decimalValue;

  late final _is.ColumnDecimal decimalValueNull;

  @override
  List<_is.Column> get columns => [
    id,
    decimalValue,
    decimalValueNull,
  ];
}

class ObjectWithDecimalInclude extends _is.IncludeObject {
  ObjectWithDecimalInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ObjectWithDecimal.t;
}

class ObjectWithDecimalIncludeList extends _is.IncludeList {
  ObjectWithDecimalIncludeList._({
    _is.WhereExpressionBuilder<ObjectWithDecimalTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ObjectWithDecimal.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ObjectWithDecimal.t;
}

class ObjectWithDecimalRepository {
  const ObjectWithDecimalRepository._();

  /// Returns a list of [ObjectWithDecimal]s matching the given query parameters.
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
  Future<List<ObjectWithDecimal>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ObjectWithDecimalTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ObjectWithDecimalTable>? orderBy,
    _is.OrderByListBuilder<ObjectWithDecimalTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ObjectWithDecimal>(
      where: where?.call(ObjectWithDecimal.t),
      orderBy: orderBy?.call(ObjectWithDecimal.t),
      orderByList: orderByList?.call(ObjectWithDecimal.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ObjectWithDecimal]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ObjectWithDecimal.t`.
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
  _ida.Stream<List<ObjectWithDecimal>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ObjectWithDecimalTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ObjectWithDecimalTable>? orderBy,
    _is.OrderByListBuilder<ObjectWithDecimalTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ObjectWithDecimal>(
      where: where?.call(ObjectWithDecimal.t),
      orderBy: orderBy?.call(ObjectWithDecimal.t),
      orderByList: orderByList?.call(ObjectWithDecimal.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ObjectWithDecimal] matching the given query parameters.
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
  Future<ObjectWithDecimal?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ObjectWithDecimalTable>? where,
    int? offset,
    _is.OrderByBuilder<ObjectWithDecimalTable>? orderBy,
    _is.OrderByListBuilder<ObjectWithDecimalTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ObjectWithDecimal>(
      where: where?.call(ObjectWithDecimal.t),
      orderBy: orderBy?.call(ObjectWithDecimal.t),
      orderByList: orderByList?.call(ObjectWithDecimal.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ObjectWithDecimal] by its [id] or null if no such row exists.
  Future<ObjectWithDecimal?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ObjectWithDecimal>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ObjectWithDecimal]s in the list and returns the inserted rows.
  ///
  /// The returned [ObjectWithDecimal]s will have their `id` fields set.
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
  Future<List<ObjectWithDecimal>> insert(
    _is.DatabaseSession session,
    List<ObjectWithDecimal> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ObjectWithDecimal>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ObjectWithDecimal] and returns the inserted row.
  ///
  /// The returned [ObjectWithDecimal] will have its `id` field set.
  Future<ObjectWithDecimal> insertRow(
    _is.DatabaseSession session,
    ObjectWithDecimal row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ObjectWithDecimal>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ObjectWithDecimal]s in the list and returns the resulting rows.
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
  /// The returned [ObjectWithDecimal]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ObjectWithDecimal>> upsert(
    _is.DatabaseSession session,
    List<ObjectWithDecimal> rows, {
    required _is.ColumnSelections<ObjectWithDecimalTable> conflictColumns,
    _is.ColumnSelections<ObjectWithDecimalTable>? updateColumns,
    _is.WhereExpressionBuilder<ObjectWithDecimalTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ObjectWithDecimal>(
      rows,
      conflictColumns: conflictColumns(ObjectWithDecimal.t),
      updateColumns: updateColumns?.call(ObjectWithDecimal.t),
      updateWhere: updateWhere?.call(ObjectWithDecimal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ObjectWithDecimal] and returns the resulting row.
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
  /// The returned [ObjectWithDecimal] will have its `id` field set.
  Future<ObjectWithDecimal?> upsertRow(
    _is.DatabaseSession session,
    ObjectWithDecimal row, {
    required _is.ColumnSelections<ObjectWithDecimalTable> conflictColumns,
    _is.ColumnSelections<ObjectWithDecimalTable>? updateColumns,
    _is.WhereExpressionBuilder<ObjectWithDecimalTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ObjectWithDecimal>(
      row,
      conflictColumns: conflictColumns(ObjectWithDecimal.t),
      updateColumns: updateColumns?.call(ObjectWithDecimal.t),
      updateWhere: updateWhere?.call(ObjectWithDecimal.t),
      transaction: transaction,
    );
  }

  /// Updates all [ObjectWithDecimal]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ObjectWithDecimal>> update(
    _is.DatabaseSession session,
    List<ObjectWithDecimal> rows, {
    _is.ColumnSelections<ObjectWithDecimalTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ObjectWithDecimal>(
      rows,
      columns: columns?.call(ObjectWithDecimal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ObjectWithDecimal]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ObjectWithDecimal> updateRow(
    _is.DatabaseSession session,
    ObjectWithDecimal row, {
    _is.ColumnSelections<ObjectWithDecimalTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ObjectWithDecimal>(
      row,
      columns: columns?.call(ObjectWithDecimal.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ObjectWithDecimal] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ObjectWithDecimal?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ObjectWithDecimalUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ObjectWithDecimal>(
      id,
      columnValues: columnValues(ObjectWithDecimal.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ObjectWithDecimal]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ObjectWithDecimal>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ObjectWithDecimalUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ObjectWithDecimalTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ObjectWithDecimalTable>? orderBy,
    _is.OrderByListBuilder<ObjectWithDecimalTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ObjectWithDecimal>(
      columnValues: columnValues(ObjectWithDecimal.t.updateTable),
      where: where(ObjectWithDecimal.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ObjectWithDecimal.t),
      orderByList: orderByList?.call(ObjectWithDecimal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ObjectWithDecimal]s in the list and returns the deleted rows.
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
  Future<List<ObjectWithDecimal>> delete(
    _is.DatabaseSession session,
    List<ObjectWithDecimal> rows, {
    _is.OrderByBuilder<ObjectWithDecimalTable>? orderBy,
    _is.OrderByListBuilder<ObjectWithDecimalTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ObjectWithDecimal>(
      rows,
      orderBy: orderBy?.call(ObjectWithDecimal.t),
      orderByList: orderByList?.call(ObjectWithDecimal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ObjectWithDecimal].
  Future<ObjectWithDecimal> deleteRow(
    _is.DatabaseSession session,
    ObjectWithDecimal row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ObjectWithDecimal>(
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
  Future<List<ObjectWithDecimal>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ObjectWithDecimalTable> where,
    _is.OrderByBuilder<ObjectWithDecimalTable>? orderBy,
    _is.OrderByListBuilder<ObjectWithDecimalTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ObjectWithDecimal>(
      where: where(ObjectWithDecimal.t),
      orderBy: orderBy?.call(ObjectWithDecimal.t),
      orderByList: orderByList?.call(ObjectWithDecimal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ObjectWithDecimalTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ObjectWithDecimal>(
      where: where?.call(ObjectWithDecimal.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ObjectWithDecimal] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ObjectWithDecimalTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ObjectWithDecimal>(
      where: where(ObjectWithDecimal.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
