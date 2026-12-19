BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "mission" (
    "id" bigserial PRIMARY KEY,
    "slug" text NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "category" text NOT NULL,
    "points" bigint NOT NULL,
    "iconKey" text NOT NULL,
    "co2SavedKg" double precision NOT NULL,
    "isActive" boolean NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "mission_slug_idx" ON "mission" USING btree ("slug");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "mission_completion" (
    "id" bigserial PRIMARY KEY,
    "missionId" bigint NOT NULL,
    "neighborId" bigint NOT NULL,
    "pointsAwarded" bigint NOT NULL,
    "co2SavedKg" double precision NOT NULL,
    "note" text,
    "completedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "completion_mission_neighbor_idx" ON "mission_completion" USING btree ("neighborId", "missionId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "neighbor" (
    "id" bigserial PRIMARY KEY,
    "handle" text NOT NULL,
    "displayName" text NOT NULL,
    "street" text NOT NULL,
    "totalPoints" bigint NOT NULL,
    "missionsCompleted" bigint NOT NULL,
    "avatarColorHex" text NOT NULL,
    "joinedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "neighbor_handle_idx" ON "neighbor" USING btree ("handle");


--
-- MIGRATION VERSION FOR greenblock
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('greenblock', '20261219074556089', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219074556089', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
