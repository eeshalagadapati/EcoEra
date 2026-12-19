BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "waste_sort_session" (
    "id" bigserial PRIMARY KEY,
    "userProfileId" bigint,
    "playerIdentifier" text,
    "gameKey" text NOT NULL,
    "participationType" text NOT NULL,
    "score" bigint NOT NULL,
    "correctCount" bigint NOT NULL,
    "totalQuestions" bigint NOT NULL,
    "completedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "waste_sort_session_player_date_idx" ON "waste_sort_session" USING btree ("userProfileId", "completedAt");
CREATE INDEX "waste_sort_session_game_date_idx" ON "waste_sort_session" USING btree ("gameKey", "completedAt");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "waste_sort_session"
    ADD CONSTRAINT "waste_sort_session_fk_0"
    FOREIGN KEY("userProfileId")
    REFERENCES "user_profile"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR greenblock
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('greenblock', '20261219111729538', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219111729538', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
