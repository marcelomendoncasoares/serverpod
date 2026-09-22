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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:serverpod_database/serverpod_database.dart' as _isd;

abstract class ObjectWithDecimalPrecision
    implements _isd.TableRow<int?>, _isc.ProtocolSerialization {
  ObjectWithDecimalPrecision._({
    this.id,
    required this.price,
    this.priceNullable,
    required this.quantity,
    required this.unbounded,
    _isc.Decimal? priceWithDefault,
    _isc.Decimal? priceWithDefaultNullable,
    _isc.Decimal? quantityWithDefault,
    this.integer,
    this.fractional,
    this.maximum,
    this.roundedDefault,
    this.wholeDefault,
  }) : priceWithDefault = priceWithDefault ?? _isc.Decimal.parse('9.99'),
       priceWithDefaultNullable =
           priceWithDefaultNullable ?? _isc.Decimal.parse('1.23'),
       quantityWithDefault =
           quantityWithDefault ?? _isc.Decimal.parse('100.0000');

  factory ObjectWithDecimalPrecision({
    int? id,
    required _isc.Decimal price,
    _isc.Decimal? priceNullable,
    required _isc.Decimal quantity,
    required _isc.Decimal unbounded,
    _isc.Decimal? priceWithDefault,
    _isc.Decimal? priceWithDefaultNullable,
    _isc.Decimal? quantityWithDefault,
    _isc.Decimal? integer,
    _isc.Decimal? fractional,
    _isc.Decimal? maximum,
    _isc.Decimal? roundedDefault,
    _isc.Decimal? wholeDefault,
  }) = _ObjectWithDecimalPrecisionImpl;

  factory ObjectWithDecimalPrecision.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ObjectWithDecimalPrecision(
      id: jsonSerialization['id'] as int?,
      price: _isc.DecimalJsonExtension.fromJson(jsonSerialization['price']),
      priceNullable: jsonSerialization['priceNullable'] == null
          ? null
          : _isc.DecimalJsonExtension.fromJson(
              jsonSerialization['priceNullable'],
            ),
      quantity: _isc.DecimalJsonExtension.fromJson(
        jsonSerialization['quantity'],
      ),
      unbounded: _isc.DecimalJsonExtension.fromJson(
        jsonSerialization['unbounded'],
      ),
      priceWithDefault: jsonSerialization['priceWithDefault'] == null
          ? null
          : _isc.DecimalJsonExtension.fromJson(
              jsonSerialization['priceWithDefault'],
            ),
      priceWithDefaultNullable:
          jsonSerialization['priceWithDefaultNullable'] == null
          ? null
          : _isc.DecimalJsonExtension.fromJson(
              jsonSerialization['priceWithDefaultNullable'],
            ),
      quantityWithDefault: jsonSerialization['quantityWithDefault'] == null
          ? null
          : _isc.DecimalJsonExtension.fromJson(
              jsonSerialization['quantityWithDefault'],
            ),
      integer: jsonSerialization['integer'] == null
          ? null
          : _isc.DecimalJsonExtension.fromJson(jsonSerialization['integer']),
      fractional: jsonSerialization['fractional'] == null
          ? null
          : _isc.DecimalJsonExtension.fromJson(jsonSerialization['fractional']),
      maximum: jsonSerialization['maximum'] == null
          ? null
          : _isc.DecimalJsonExtension.fromJson(jsonSerialization['maximum']),
      roundedDefault: jsonSerialization['roundedDefault'] == null
          ? null
          : _isc.DecimalJsonExtension.fromJson(
              jsonSerialization['roundedDefault'],
            ),
      wholeDefault: jsonSerialization['wholeDefault'] == null
          ? null
          : _isc.DecimalJsonExtension.fromJson(
              jsonSerialization['wholeDefault'],
            ),
    );
  }

  static final t = ObjectWithDecimalPrecisionTable();

  static const db = ObjectWithDecimalPrecisionRepository._();

  @override
  int? id;

  _isc.Decimal price;

  _isc.Decimal? priceNullable;

  _isc.Decimal quantity;

  _isc.Decimal unbounded;

  _isc.Decimal priceWithDefault;

  _isc.Decimal? priceWithDefaultNullable;

  _isc.Decimal quantityWithDefault;

  _isc.Decimal? integer;

  _isc.Decimal? fractional;

  _isc.Decimal? maximum;

  _isc.Decimal? roundedDefault;

  _isc.Decimal? wholeDefault;

  @override
  _isd.Table<int?> get table => t;

  /// Returns a shallow copy of this [ObjectWithDecimalPrecision]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ObjectWithDecimalPrecision copyWith({
    int? id,
    _isc.Decimal? price,
    _isc.Decimal? priceNullable,
    _isc.Decimal? quantity,
    _isc.Decimal? unbounded,
    _isc.Decimal? priceWithDefault,
    _isc.Decimal? priceWithDefaultNullable,
    _isc.Decimal? quantityWithDefault,
    _isc.Decimal? integer,
    _isc.Decimal? fractional,
    _isc.Decimal? maximum,
    _isc.Decimal? roundedDefault,
    _isc.Decimal? wholeDefault,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ObjectWithDecimalPrecision',
      if (id != null) 'id': id,
      'price': price.toJson(),
      if (priceNullable != null) 'priceNullable': priceNullable?.toJson(),
      'quantity': quantity.toJson(),
      'unbounded': unbounded.toJson(),
      'priceWithDefault': priceWithDefault.toJson(),
      if (priceWithDefaultNullable != null)
        'priceWithDefaultNullable': priceWithDefaultNullable?.toJson(),
      'quantityWithDefault': quantityWithDefault.toJson(),
      if (integer != null) 'integer': integer?.toJson(),
      if (fractional != null) 'fractional': fractional?.toJson(),
      if (maximum != null) 'maximum': maximum?.toJson(),
      if (roundedDefault != null) 'roundedDefault': roundedDefault?.toJson(),
      if (wholeDefault != null) 'wholeDefault': wholeDefault?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ObjectWithDecimalPrecision',
      if (id != null) 'id': id,
      'price': price.toJson(),
      if (priceNullable != null) 'priceNullable': priceNullable?.toJson(),
      'quantity': quantity.toJson(),
      'unbounded': unbounded.toJson(),
      'priceWithDefault': priceWithDefault.toJson(),
      if (priceWithDefaultNullable != null)
        'priceWithDefaultNullable': priceWithDefaultNullable?.toJson(),
      'quantityWithDefault': quantityWithDefault.toJson(),
      if (integer != null) 'integer': integer?.toJson(),
      if (fractional != null) 'fractional': fractional?.toJson(),
      if (maximum != null) 'maximum': maximum?.toJson(),
      if (roundedDefault != null) 'roundedDefault': roundedDefault?.toJson(),
      if (wholeDefault != null) 'wholeDefault': wholeDefault?.toJson(),
    };
  }

  static ObjectWithDecimalPrecisionInclude include() {
    return ObjectWithDecimalPrecisionInclude._();
  }

  static ObjectWithDecimalPrecisionIncludeList includeList({
    _isd.WhereExpressionBuilder<ObjectWithDecimalPrecisionTable>? where,
    int? limit,
    int? offset,
    _isd.OrderByBuilder<ObjectWithDecimalPrecisionTable>? orderBy,
    _isd.OrderByListBuilder<ObjectWithDecimalPrecisionTable>? orderByList,
    ObjectWithDecimalPrecisionInclude? include,
  }) {
    return ObjectWithDecimalPrecisionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ObjectWithDecimalPrecision.t),
      orderByList: orderByList?.call(ObjectWithDecimalPrecision.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ObjectWithDecimalPrecisionImpl extends ObjectWithDecimalPrecision {
  _ObjectWithDecimalPrecisionImpl({
    int? id,
    required _isc.Decimal price,
    _isc.Decimal? priceNullable,
    required _isc.Decimal quantity,
    required _isc.Decimal unbounded,
    _isc.Decimal? priceWithDefault,
    _isc.Decimal? priceWithDefaultNullable,
    _isc.Decimal? quantityWithDefault,
    _isc.Decimal? integer,
    _isc.Decimal? fractional,
    _isc.Decimal? maximum,
    _isc.Decimal? roundedDefault,
    _isc.Decimal? wholeDefault,
  }) : super._(
         id: id,
         price: price,
         priceNullable: priceNullable,
         quantity: quantity,
         unbounded: unbounded,
         priceWithDefault: priceWithDefault,
         priceWithDefaultNullable: priceWithDefaultNullable,
         quantityWithDefault: quantityWithDefault,
         integer: integer,
         fractional: fractional,
         maximum: maximum,
         roundedDefault: roundedDefault,
         wholeDefault: wholeDefault,
       );

  /// Returns a shallow copy of this [ObjectWithDecimalPrecision]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ObjectWithDecimalPrecision copyWith({
    Object? id = _Undefined,
    _isc.Decimal? price,
    Object? priceNullable = _Undefined,
    _isc.Decimal? quantity,
    _isc.Decimal? unbounded,
    _isc.Decimal? priceWithDefault,
    Object? priceWithDefaultNullable = _Undefined,
    _isc.Decimal? quantityWithDefault,
    Object? integer = _Undefined,
    Object? fractional = _Undefined,
    Object? maximum = _Undefined,
    Object? roundedDefault = _Undefined,
    Object? wholeDefault = _Undefined,
  }) {
    return ObjectWithDecimalPrecision(
      id: id is int? ? id : this.id,
      price: price ?? this.price,
      priceNullable: priceNullable is _isc.Decimal?
          ? priceNullable
          : this.priceNullable,
      quantity: quantity ?? this.quantity,
      unbounded: unbounded ?? this.unbounded,
      priceWithDefault: priceWithDefault ?? this.priceWithDefault,
      priceWithDefaultNullable: priceWithDefaultNullable is _isc.Decimal?
          ? priceWithDefaultNullable
          : this.priceWithDefaultNullable,
      quantityWithDefault: quantityWithDefault ?? this.quantityWithDefault,
      integer: integer is _isc.Decimal? ? integer : this.integer,
      fractional: fractional is _isc.Decimal? ? fractional : this.fractional,
      maximum: maximum is _isc.Decimal? ? maximum : this.maximum,
      roundedDefault: roundedDefault is _isc.Decimal?
          ? roundedDefault
          : this.roundedDefault,
      wholeDefault: wholeDefault is _isc.Decimal?
          ? wholeDefault
          : this.wholeDefault,
    );
  }
}

class ObjectWithDecimalPrecisionUpdateTable
    extends _isd.UpdateTable<ObjectWithDecimalPrecisionTable> {
  ObjectWithDecimalPrecisionUpdateTable(super.table);

  _isd.ColumnValue<_isc.Decimal, _isc.Decimal> price(_isc.Decimal value) =>
      _isd.ColumnValue(
        table.price,
        value,
      );

  _isd.ColumnValue<_isc.Decimal, _isc.Decimal> priceNullable(
    _isc.Decimal? value,
  ) => _isd.ColumnValue(
    table.priceNullable,
    value,
  );

  _isd.ColumnValue<_isc.Decimal, _isc.Decimal> quantity(_isc.Decimal value) =>
      _isd.ColumnValue(
        table.quantity,
        value,
      );

  _isd.ColumnValue<_isc.Decimal, _isc.Decimal> unbounded(_isc.Decimal value) =>
      _isd.ColumnValue(
        table.unbounded,
        value,
      );

  _isd.ColumnValue<_isc.Decimal, _isc.Decimal> priceWithDefault(
    _isc.Decimal value,
  ) => _isd.ColumnValue(
    table.priceWithDefault,
    value,
  );

  _isd.ColumnValue<_isc.Decimal, _isc.Decimal> priceWithDefaultNullable(
    _isc.Decimal? value,
  ) => _isd.ColumnValue(
    table.priceWithDefaultNullable,
    value,
  );

  _isd.ColumnValue<_isc.Decimal, _isc.Decimal> quantityWithDefault(
    _isc.Decimal value,
  ) => _isd.ColumnValue(
    table.quantityWithDefault,
    value,
  );

  _isd.ColumnValue<_isc.Decimal, _isc.Decimal> integer(_isc.Decimal? value) =>
      _isd.ColumnValue(
        table.integer,
        value,
      );

  _isd.ColumnValue<_isc.Decimal, _isc.Decimal> fractional(
    _isc.Decimal? value,
  ) => _isd.ColumnValue(
    table.fractional,
    value,
  );

  _isd.ColumnValue<_isc.Decimal, _isc.Decimal> maximum(_isc.Decimal? value) =>
      _isd.ColumnValue(
        table.maximum,
        value,
      );

  _isd.ColumnValue<_isc.Decimal, _isc.Decimal> roundedDefault(
    _isc.Decimal? value,
  ) => _isd.ColumnValue(
    table.roundedDefault,
    value,
  );

  _isd.ColumnValue<_isc.Decimal, _isc.Decimal> wholeDefault(
    _isc.Decimal? value,
  ) => _isd.ColumnValue(
    table.wholeDefault,
    value,
  );
}

class ObjectWithDecimalPrecisionTable extends _isd.Table<int?> {
  ObjectWithDecimalPrecisionTable({super.tableRelation})
    : super(tableName: 'object_with_decimal_precision') {
    updateTable = ObjectWithDecimalPrecisionUpdateTable(this);
    price = _isd.ColumnDecimal(
      'price',
      this,
      precision: 10,
      scale: 2,
    );
    priceNullable = _isd.ColumnDecimal(
      'priceNullable',
      this,
      precision: 10,
      scale: 2,
    );
    quantity = _isd.ColumnDecimal(
      'quantity',
      this,
      precision: 19,
      scale: 4,
    );
    unbounded = _isd.ColumnDecimal(
      'unbounded',
      this,
    );
    priceWithDefault = _isd.ColumnDecimal(
      'priceWithDefault',
      this,
      precision: 10,
      scale: 2,
      hasDefault: true,
    );
    priceWithDefaultNullable = _isd.ColumnDecimal(
      'priceWithDefaultNullable',
      this,
      precision: 10,
      scale: 2,
      hasDefault: true,
    );
    quantityWithDefault = _isd.ColumnDecimal(
      'quantityWithDefault',
      this,
      precision: 19,
      scale: 4,
      hasDefault: true,
    );
    integer = _isd.ColumnDecimal(
      'integer',
      this,
      precision: 18,
      scale: 0,
    );
    fractional = _isd.ColumnDecimal(
      'fractional',
      this,
      precision: 18,
      scale: 18,
    );
    maximum = _isd.ColumnDecimal(
      'maximum',
      this,
      precision: 18,
      scale: 2,
    );
    roundedDefault = _isd.ColumnDecimal(
      'roundedDefault',
      this,
      precision: 10,
      scale: 2,
      hasDefault: true,
    );
    wholeDefault = _isd.ColumnDecimal(
      'wholeDefault',
      this,
      precision: 10,
      scale: 2,
      hasDefault: true,
    );
  }

  late final ObjectWithDecimalPrecisionUpdateTable updateTable;

  late final _isd.ColumnDecimal price;

  late final _isd.ColumnDecimal priceNullable;

  late final _isd.ColumnDecimal quantity;

  late final _isd.ColumnDecimal unbounded;

  late final _isd.ColumnDecimal priceWithDefault;

  late final _isd.ColumnDecimal priceWithDefaultNullable;

  late final _isd.ColumnDecimal quantityWithDefault;

  late final _isd.ColumnDecimal integer;

  late final _isd.ColumnDecimal fractional;

  late final _isd.ColumnDecimal maximum;

  late final _isd.ColumnDecimal roundedDefault;

  late final _isd.ColumnDecimal wholeDefault;

  @override
  List<_isd.Column> get columns => [
    id,
    price,
    priceNullable,
    quantity,
    unbounded,
    priceWithDefault,
    priceWithDefaultNullable,
    quantityWithDefault,
    integer,
    fractional,
    maximum,
    roundedDefault,
    wholeDefault,
  ];
}

class ObjectWithDecimalPrecisionInclude extends _isd.IncludeObject {
  ObjectWithDecimalPrecisionInclude._();

  @override
  Map<String, _isd.Include?> get includes => {};

  @override
  _isd.Table<int?> get table => ObjectWithDecimalPrecision.t;
}

class ObjectWithDecimalPrecisionIncludeList extends _isd.IncludeList {
  ObjectWithDecimalPrecisionIncludeList._({
    _isd.WhereExpressionBuilder<ObjectWithDecimalPrecisionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ObjectWithDecimalPrecision.t);
  }

  @override
  Map<String, _isd.Include?> get includes => include?.includes ?? {};

  @override
  _isd.Table<int?> get table => ObjectWithDecimalPrecision.t;
}

class ObjectWithDecimalPrecisionRepository {
  const ObjectWithDecimalPrecisionRepository._();

  /// Returns a list of [ObjectWithDecimalPrecision]s matching the given query parameters.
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
  Future<List<ObjectWithDecimalPrecision>> find(
    _isd.DatabaseSession session, {
    _isd.WhereExpressionBuilder<ObjectWithDecimalPrecisionTable>? where,
    int? limit,
    int? offset,
    _isd.OrderByBuilder<ObjectWithDecimalPrecisionTable>? orderBy,
    _isd.OrderByListBuilder<ObjectWithDecimalPrecisionTable>? orderByList,
    _isd.Transaction? transaction,
    _isd.LockMode? lockMode,
    _isd.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ObjectWithDecimalPrecision>(
      where: where?.call(ObjectWithDecimalPrecision.t),
      orderBy: orderBy?.call(ObjectWithDecimalPrecision.t),
      orderByList: orderByList?.call(ObjectWithDecimalPrecision.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ObjectWithDecimalPrecision]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ObjectWithDecimalPrecision.t`.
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
  _ida.Stream<List<ObjectWithDecimalPrecision>> watch(
    _isd.DatabaseSession session, {
    _isd.WhereExpressionBuilder<ObjectWithDecimalPrecisionTable>? where,
    int? limit,
    int? offset,
    _isd.OrderByBuilder<ObjectWithDecimalPrecisionTable>? orderBy,
    _isd.OrderByListBuilder<ObjectWithDecimalPrecisionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_isd.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ObjectWithDecimalPrecision>(
      where: where?.call(ObjectWithDecimalPrecision.t),
      orderBy: orderBy?.call(ObjectWithDecimalPrecision.t),
      orderByList: orderByList?.call(ObjectWithDecimalPrecision.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ObjectWithDecimalPrecision] matching the given query parameters.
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
  Future<ObjectWithDecimalPrecision?> findFirstRow(
    _isd.DatabaseSession session, {
    _isd.WhereExpressionBuilder<ObjectWithDecimalPrecisionTable>? where,
    int? offset,
    _isd.OrderByBuilder<ObjectWithDecimalPrecisionTable>? orderBy,
    _isd.OrderByListBuilder<ObjectWithDecimalPrecisionTable>? orderByList,
    _isd.Transaction? transaction,
    _isd.LockMode? lockMode,
    _isd.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ObjectWithDecimalPrecision>(
      where: where?.call(ObjectWithDecimalPrecision.t),
      orderBy: orderBy?.call(ObjectWithDecimalPrecision.t),
      orderByList: orderByList?.call(ObjectWithDecimalPrecision.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ObjectWithDecimalPrecision] by its [id] or null if no such row exists.
  Future<ObjectWithDecimalPrecision?> findById(
    _isd.DatabaseSession session,
    int id, {
    _isd.Transaction? transaction,
    _isd.LockMode? lockMode,
    _isd.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ObjectWithDecimalPrecision>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ObjectWithDecimalPrecision]s in the list and returns the inserted rows.
  ///
  /// The returned [ObjectWithDecimalPrecision]s will have their `id` fields set.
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
  Future<List<ObjectWithDecimalPrecision>> insert(
    _isd.DatabaseSession session,
    List<ObjectWithDecimalPrecision> rows, {
    _isd.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ObjectWithDecimalPrecision>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ObjectWithDecimalPrecision] and returns the inserted row.
  ///
  /// The returned [ObjectWithDecimalPrecision] will have its `id` field set.
  Future<ObjectWithDecimalPrecision> insertRow(
    _isd.DatabaseSession session,
    ObjectWithDecimalPrecision row, {
    _isd.Transaction? transaction,
  }) async {
    return session.db.insertRow<ObjectWithDecimalPrecision>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ObjectWithDecimalPrecision]s in the list and returns the resulting rows.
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
  /// The returned [ObjectWithDecimalPrecision]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ObjectWithDecimalPrecision>> upsert(
    _isd.DatabaseSession session,
    List<ObjectWithDecimalPrecision> rows, {
    required _isd.ColumnSelections<ObjectWithDecimalPrecisionTable>
    conflictColumns,
    _isd.ColumnSelections<ObjectWithDecimalPrecisionTable>? updateColumns,
    _isd.WhereExpressionBuilder<ObjectWithDecimalPrecisionTable>? updateWhere,
    _isd.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ObjectWithDecimalPrecision>(
      rows,
      conflictColumns: conflictColumns(ObjectWithDecimalPrecision.t),
      updateColumns: updateColumns?.call(ObjectWithDecimalPrecision.t),
      updateWhere: updateWhere?.call(ObjectWithDecimalPrecision.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ObjectWithDecimalPrecision] and returns the resulting row.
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
  /// The returned [ObjectWithDecimalPrecision] will have its `id` field set.
  Future<ObjectWithDecimalPrecision?> upsertRow(
    _isd.DatabaseSession session,
    ObjectWithDecimalPrecision row, {
    required _isd.ColumnSelections<ObjectWithDecimalPrecisionTable>
    conflictColumns,
    _isd.ColumnSelections<ObjectWithDecimalPrecisionTable>? updateColumns,
    _isd.WhereExpressionBuilder<ObjectWithDecimalPrecisionTable>? updateWhere,
    _isd.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ObjectWithDecimalPrecision>(
      row,
      conflictColumns: conflictColumns(ObjectWithDecimalPrecision.t),
      updateColumns: updateColumns?.call(ObjectWithDecimalPrecision.t),
      updateWhere: updateWhere?.call(ObjectWithDecimalPrecision.t),
      transaction: transaction,
    );
  }

  /// Updates all [ObjectWithDecimalPrecision]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ObjectWithDecimalPrecision>> update(
    _isd.DatabaseSession session,
    List<ObjectWithDecimalPrecision> rows, {
    _isd.ColumnSelections<ObjectWithDecimalPrecisionTable>? columns,
    _isd.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ObjectWithDecimalPrecision>(
      rows,
      columns: columns?.call(ObjectWithDecimalPrecision.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ObjectWithDecimalPrecision]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ObjectWithDecimalPrecision> updateRow(
    _isd.DatabaseSession session,
    ObjectWithDecimalPrecision row, {
    _isd.ColumnSelections<ObjectWithDecimalPrecisionTable>? columns,
    _isd.Transaction? transaction,
  }) async {
    return session.db.updateRow<ObjectWithDecimalPrecision>(
      row,
      columns: columns?.call(ObjectWithDecimalPrecision.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ObjectWithDecimalPrecision] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ObjectWithDecimalPrecision?> updateById(
    _isd.DatabaseSession session,
    int id, {
    required _isd.ColumnValueListBuilder<ObjectWithDecimalPrecisionUpdateTable>
    columnValues,
    _isd.Transaction? transaction,
  }) async {
    return session.db.updateById<ObjectWithDecimalPrecision>(
      id,
      columnValues: columnValues(ObjectWithDecimalPrecision.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ObjectWithDecimalPrecision]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ObjectWithDecimalPrecision>> updateWhere(
    _isd.DatabaseSession session, {
    required _isd.ColumnValueListBuilder<ObjectWithDecimalPrecisionUpdateTable>
    columnValues,
    required _isd.WhereExpressionBuilder<ObjectWithDecimalPrecisionTable> where,
    int? limit,
    int? offset,
    _isd.OrderByBuilder<ObjectWithDecimalPrecisionTable>? orderBy,
    _isd.OrderByListBuilder<ObjectWithDecimalPrecisionTable>? orderByList,
    _isd.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ObjectWithDecimalPrecision>(
      columnValues: columnValues(ObjectWithDecimalPrecision.t.updateTable),
      where: where(ObjectWithDecimalPrecision.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ObjectWithDecimalPrecision.t),
      orderByList: orderByList?.call(ObjectWithDecimalPrecision.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ObjectWithDecimalPrecision]s in the list and returns the deleted rows.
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
  Future<List<ObjectWithDecimalPrecision>> delete(
    _isd.DatabaseSession session,
    List<ObjectWithDecimalPrecision> rows, {
    _isd.OrderByBuilder<ObjectWithDecimalPrecisionTable>? orderBy,
    _isd.OrderByListBuilder<ObjectWithDecimalPrecisionTable>? orderByList,
    _isd.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ObjectWithDecimalPrecision>(
      rows,
      orderBy: orderBy?.call(ObjectWithDecimalPrecision.t),
      orderByList: orderByList?.call(ObjectWithDecimalPrecision.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ObjectWithDecimalPrecision].
  Future<ObjectWithDecimalPrecision> deleteRow(
    _isd.DatabaseSession session,
    ObjectWithDecimalPrecision row, {
    _isd.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ObjectWithDecimalPrecision>(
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
  Future<List<ObjectWithDecimalPrecision>> deleteWhere(
    _isd.DatabaseSession session, {
    required _isd.WhereExpressionBuilder<ObjectWithDecimalPrecisionTable> where,
    _isd.OrderByBuilder<ObjectWithDecimalPrecisionTable>? orderBy,
    _isd.OrderByListBuilder<ObjectWithDecimalPrecisionTable>? orderByList,
    _isd.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ObjectWithDecimalPrecision>(
      where: where(ObjectWithDecimalPrecision.t),
      orderBy: orderBy?.call(ObjectWithDecimalPrecision.t),
      orderByList: orderByList?.call(ObjectWithDecimalPrecision.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _isd.DatabaseSession session, {
    _isd.WhereExpressionBuilder<ObjectWithDecimalPrecisionTable>? where,
    int? limit,
    _isd.Transaction? transaction,
  }) async {
    return session.db.count<ObjectWithDecimalPrecision>(
      where: where?.call(ObjectWithDecimalPrecision.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ObjectWithDecimalPrecision] rows matching the [where] expression.
  Future<void> lockRows(
    _isd.DatabaseSession session, {
    required _isd.WhereExpressionBuilder<ObjectWithDecimalPrecisionTable> where,
    required _isd.LockMode lockMode,
    required _isd.Transaction transaction,
    _isd.LockBehavior lockBehavior = _isd.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ObjectWithDecimalPrecision>(
      where: where(ObjectWithDecimalPrecision.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
