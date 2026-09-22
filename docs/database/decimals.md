# Decimal values

Use `Decimal`, `Decimal(precision)`, or `Decimal(precision,scale)` in models.
Precision is the total number of digits (1–1000). Scale is the number of
fractional digits (0–precision), defaulting to zero for bounded decimals.
`Decimal` without parameters has unbounded precision and scale.

Serverpod exports the `decimal` package's immutable `Decimal` type. Construct
values from strings to preserve precision: `Decimal.parse('123.45')`. Protocol
JSON uses strings, including for nested values and defaults.

PostgreSQL uses native `numeric` columns. SQLite uses scaled `INTEGER` columns
for precision up to 18 and canonical decimal `TEXT` for higher or unbounded
precision. For example, `12.3` in `Decimal(10,2)` is stored as integer `1230`.
No floating point conversion is used. Bounded writes round to the declared
scale, with ties away from zero, matching PostgreSQL. Values exceeding the
precision after rounding are rejected.

Model defaults retain the generator's truncation rule: excess fractional digits
are truncated before producing model and persistence defaults. For example,
`default=12.345` on `Decimal(10,2)` generates `12.34` on both databases.

Equality, null checks, and set filters work for both SQLite representations.
Numeric ranges and ordering work for INTEGER decimals. SQLite rejects ranges
and ordering for TEXT decimals because lexical order does not express numeric
order. Comparisons between INTEGER decimal columns require matching scales.
Raw SQL expressions remain the caller's responsibility and must use the stored
representation.

Precision and scale are included in migration metadata and schema comparisons.
As with other incompatible column type changes, changing decimal precision or
scale currently produces a destructive drop-and-add migration with a warning.
