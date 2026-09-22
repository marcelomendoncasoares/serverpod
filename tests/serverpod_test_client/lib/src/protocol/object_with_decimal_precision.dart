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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class ObjectWithDecimalPrecision
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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
