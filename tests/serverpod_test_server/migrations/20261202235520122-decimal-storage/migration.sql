BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "decimal_default" (
    "id" bigserial PRIMARY KEY,
    "decimalDefault" decimal NOT NULL DEFAULT 10.5,
    "decimalDefaultNull" decimal DEFAULT 20.5
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "decimal_default_mix" (
    "id" bigserial PRIMARY KEY,
    "decimalDefaultAndDefaultModel" decimal NOT NULL DEFAULT 10.5,
    "decimalDefaultAndDefaultPersist" decimal NOT NULL DEFAULT 20.5,
    "decimalDefaultModelAndDefaultPersist" decimal NOT NULL DEFAULT 20.5
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "decimal_default_model" (
    "id" bigserial PRIMARY KEY,
    "decimalDefaultModelStr" decimal NOT NULL,
    "decimalDefaultModelStrNull" decimal
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "decimal_default_persist" (
    "id" bigserial PRIMARY KEY,
    "decimalDefaultPersist" decimal DEFAULT 10.5
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "object_with_decimal" (
    "id" bigserial PRIMARY KEY,
    "decimalValue" decimal NOT NULL,
    "decimalValueNull" decimal
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "object_with_decimal_precision" (
    "id" bigserial PRIMARY KEY,
    "price" decimal(10,2) NOT NULL,
    "priceNullable" decimal(10,2),
    "quantity" decimal(19,4) NOT NULL,
    "unbounded" decimal NOT NULL,
    "priceWithDefault" decimal(10,2) NOT NULL DEFAULT 9.99,
    "priceWithDefaultNullable" decimal(10,2) DEFAULT 1.23,
    "quantityWithDefault" decimal(19,4) NOT NULL DEFAULT 100.0000,
    "integer" decimal(18,0),
    "fractional" decimal(18,18),
    "maximum" decimal(18,2),
    "roundedDefault" decimal(10,2) DEFAULT 12.34,
    "wholeDefault" decimal(10,2) DEFAULT 12.00
);


--
-- MIGRATION VERSION FOR serverpod_test
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_test', '20261202235520122-decimal-storage', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261202235520122-decimal-storage', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth', '20261016112127598', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112127598', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_test_module
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_test_module', '20261016112257306', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112257306', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_test_shared_module
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_test_shared_module', '20261016112309302', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112309302', "timestamp" = now();


COMMIT;
