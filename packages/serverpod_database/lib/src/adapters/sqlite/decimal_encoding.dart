import 'package:serverpod_serialization/serverpod_serialization.dart';

/// Encodes a decimal without converting through floating point or a Dart int.
/// SQLite INTEGER holds every coefficient with precision at most 18; larger
/// and unbounded decimals use canonical TEXT.
String encodeSqliteDecimal(
  Decimal value, {
  required int? precision,
  required int? scale,
}) {
  final encoded = encodeSqliteDecimalParameter(
    value,
    precision: precision,
    scale: scale,
  );

  return precision != null && precision <= 18 ? encoded : "'$encoded'";
}

/// Encodes a bound parameter as text so SQLite applies INTEGER affinity without
/// losing coefficient digits through a JavaScript number on the web.
String encodeSqliteDecimalParameter(
  Decimal value, {
  required int? precision,
  required int? scale,
}) {
  if (precision == null) return value.toString();

  final effectiveScale = scale ?? 0;
  final rounded = value.round(scale: effectiveScale);
  final coefficient = rounded.shift(effectiveScale).toBigInt();
  if (coefficient.abs() >= BigInt.from(10).pow(precision)) {
    throw ArgumentError.value(
      value,
      'value',
      'Exceeds Decimal($precision,$effectiveScale) precision.',
    );
  }

  return precision <= 18 ? coefficient.toString() : rounded.toString();
}
