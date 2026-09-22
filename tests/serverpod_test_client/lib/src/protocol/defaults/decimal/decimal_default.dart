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

abstract class DecimalDefault
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DecimalDefault._({
    this.id,
    _isc.Decimal? decimalDefault,
    _isc.Decimal? decimalDefaultNull,
  }) : decimalDefault = decimalDefault ?? _isc.Decimal.parse('10.5'),
       decimalDefaultNull = decimalDefaultNull ?? _isc.Decimal.parse('20.5');

  factory DecimalDefault({
    int? id,
    _isc.Decimal? decimalDefault,
    _isc.Decimal? decimalDefaultNull,
  }) = _DecimalDefaultImpl;

  factory DecimalDefault.fromJson(Map<String, dynamic> jsonSerialization) {
    return DecimalDefault(
      id: jsonSerialization['id'] as int?,
      decimalDefault: jsonSerialization['decimalDefault'] == null
          ? null
          : _isc.DecimalJsonExtension.fromJson(
              jsonSerialization['decimalDefault'],
            ),
      decimalDefaultNull: jsonSerialization['decimalDefaultNull'] == null
          ? null
          : _isc.DecimalJsonExtension.fromJson(
              jsonSerialization['decimalDefaultNull'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.Decimal decimalDefault;

  _isc.Decimal? decimalDefaultNull;

  /// Returns a shallow copy of this [DecimalDefault]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DecimalDefault copyWith({
    int? id,
    _isc.Decimal? decimalDefault,
    _isc.Decimal? decimalDefaultNull,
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DecimalDefaultImpl extends DecimalDefault {
  _DecimalDefaultImpl({
    int? id,
    _isc.Decimal? decimalDefault,
    _isc.Decimal? decimalDefaultNull,
  }) : super._(
         id: id,
         decimalDefault: decimalDefault,
         decimalDefaultNull: decimalDefaultNull,
       );

  /// Returns a shallow copy of this [DecimalDefault]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DecimalDefault copyWith({
    Object? id = _Undefined,
    _isc.Decimal? decimalDefault,
    Object? decimalDefaultNull = _Undefined,
  }) {
    return DecimalDefault(
      id: id is int? ? id : this.id,
      decimalDefault: decimalDefault ?? this.decimalDefault,
      decimalDefaultNull: decimalDefaultNull is _isc.Decimal?
          ? decimalDefaultNull
          : this.decimalDefaultNull,
    );
  }
}
