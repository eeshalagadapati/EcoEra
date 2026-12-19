BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "action_record" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "neighborhoodId" bigint NOT NULL,
    "actionType" text NOT NULL,
    "missionId" bigint,
    "issueReportId" bigint,
    "eventRef" text,
    "photoRef" text,
    "latitude" double precision,
    "longitude" double precision,
    "note" text,
    "submittedAt" timestamp without time zone NOT NULL,
    "verificationStatus" text NOT NULL,
    "verifiedAt" timestamp without time zone,
    "verifiedBy" text,
    "rejectionReason" text
);

-- Indexes
CREATE INDEX "action_record_user_date_type_idx" ON "action_record" USING btree ("userId", "submittedAt", "actionType");
CREATE INDEX "action_record_neighborhood_status_date_idx" ON "action_record" USING btree ("neighborhoodId", "verificationStatus", "submittedAt");
CREATE INDEX "action_record_issue_idx" ON "action_record" USING btree ("issueReportId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "badge_definition" (
    "id" bigserial PRIMARY KEY,
    "badgeKey" text NOT NULL,
    "name" text NOT NULL,
    "description" text NOT NULL,
    "criteriaType" text NOT NULL,
    "criteriaThreshold" bigint NOT NULL,
    "criteriaMetadataJson" text,
    "iconKey" text NOT NULL,
    "isActive" boolean NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "badge_definition_key_idx" ON "badge_definition" USING btree ("badgeKey");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "issue_report" (
    "id" bigserial PRIMARY KEY,
    "reporterUserId" bigint NOT NULL,
    "neighborhoodId" bigint NOT NULL,
    "category" text NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "photoRef" text,
    "latitude" double precision NOT NULL,
    "longitude" double precision NOT NULL,
    "status" text NOT NULL,
    "assignedBody" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL,
    "resolvedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "issue_report_neighborhood_status_date_idx" ON "issue_report" USING btree ("neighborhoodId", "status", "createdAt");
CREATE INDEX "issue_report_reporter_date_idx" ON "issue_report" USING btree ("reporterUserId", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "membership" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "neighborhoodId" bigint NOT NULL,
    "role" text NOT NULL,
    "isActive" boolean NOT NULL,
    "joinedAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "membership_user_unique_idx" ON "membership" USING btree ("userId");
CREATE INDEX "membership_neighborhood_active_idx" ON "membership" USING btree ("neighborhoodId", "isActive");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "neighborhood" (
    "id" bigserial PRIMARY KEY,
    "slug" text NOT NULL,
    "name" text NOT NULL,
    "wardOrBlock" text,
    "city" text,
    "isActive" boolean NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "neighborhood_slug_idx" ON "neighborhood" USING btree ("slug");
CREATE INDEX "neighborhood_active_name_idx" ON "neighborhood" USING btree ("isActive", "name");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "neighborhood_score_snapshot" (
    "id" bigserial PRIMARY KEY,
    "neighborhoodId" bigint NOT NULL,
    "periodKey" text NOT NULL,
    "periodStartUtc" timestamp without time zone NOT NULL,
    "periodEndUtc" timestamp without time zone NOT NULL,
    "scoreValue" bigint NOT NULL,
    "totalLedgerPoints" bigint NOT NULL,
    "verifiedActionsCount" bigint NOT NULL,
    "resolvedIssuesCount" bigint NOT NULL,
    "activeResidentsCount" bigint NOT NULL,
    "componentBreakdownJson" text NOT NULL,
    "calculatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "score_snapshot_neighborhood_period_unique_idx" ON "neighborhood_score_snapshot" USING btree ("neighborhoodId", "periodKey");
CREATE INDEX "score_snapshot_period_score_idx" ON "neighborhood_score_snapshot" USING btree ("periodKey", "scoreValue");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "points_ledger_entry" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "neighborhoodId" bigint NOT NULL,
    "actionRecordId" bigint NOT NULL,
    "reasonType" text NOT NULL,
    "pointsAwarded" bigint NOT NULL,
    "idempotencyKey" text NOT NULL,
    "note" text,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "points_ledger_action_reason_unique_idx" ON "points_ledger_entry" USING btree ("actionRecordId", "reasonType");
CREATE UNIQUE INDEX "points_ledger_idempotency_unique_idx" ON "points_ledger_entry" USING btree ("idempotencyKey");
CREATE INDEX "points_ledger_user_date_idx" ON "points_ledger_entry" USING btree ("userId", "createdAt");
CREATE INDEX "points_ledger_neighborhood_date_idx" ON "points_ledger_entry" USING btree ("neighborhoodId", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "streak_state" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "actionType" text NOT NULL,
    "currentStreak" bigint NOT NULL,
    "longestStreak" bigint NOT NULL,
    "lastQualifyingDateUtc" timestamp without time zone,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "streak_state_user_action_unique_idx" ON "streak_state" USING btree ("userId", "actionType");
CREATE INDEX "streak_state_user_updated_idx" ON "streak_state" USING btree ("userId", "updatedAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_badge" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "badgeDefinitionId" bigint NOT NULL,
    "sourceActionRecordId" bigint,
    "awardedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "user_badge_unique_idx" ON "user_badge" USING btree ("userId", "badgeDefinitionId");
CREATE INDEX "user_badge_user_date_idx" ON "user_badge" USING btree ("userId", "awardedAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_profile" (
    "id" bigserial PRIMARY KEY,
    "authUserId" text NOT NULL,
    "displayName" text NOT NULL,
    "avatarRef" text,
    "bio" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "user_profile_auth_user_idx" ON "user_profile" USING btree ("authUserId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "action_record"
    ADD CONSTRAINT "action_record_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "user_profile"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "action_record"
    ADD CONSTRAINT "action_record_fk_1"
    FOREIGN KEY("neighborhoodId")
    REFERENCES "neighborhood"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "action_record"
    ADD CONSTRAINT "action_record_fk_2"
    FOREIGN KEY("missionId")
    REFERENCES "mission"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "action_record"
    ADD CONSTRAINT "action_record_fk_3"
    FOREIGN KEY("issueReportId")
    REFERENCES "issue_report"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "issue_report"
    ADD CONSTRAINT "issue_report_fk_0"
    FOREIGN KEY("reporterUserId")
    REFERENCES "user_profile"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "issue_report"
    ADD CONSTRAINT "issue_report_fk_1"
    FOREIGN KEY("neighborhoodId")
    REFERENCES "neighborhood"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "membership"
    ADD CONSTRAINT "membership_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "membership"
    ADD CONSTRAINT "membership_fk_1"
    FOREIGN KEY("neighborhoodId")
    REFERENCES "neighborhood"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "neighborhood_score_snapshot"
    ADD CONSTRAINT "neighborhood_score_snapshot_fk_0"
    FOREIGN KEY("neighborhoodId")
    REFERENCES "neighborhood"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "points_ledger_entry"
    ADD CONSTRAINT "points_ledger_entry_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "user_profile"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "points_ledger_entry"
    ADD CONSTRAINT "points_ledger_entry_fk_1"
    FOREIGN KEY("neighborhoodId")
    REFERENCES "neighborhood"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "points_ledger_entry"
    ADD CONSTRAINT "points_ledger_entry_fk_2"
    FOREIGN KEY("actionRecordId")
    REFERENCES "action_record"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "streak_state"
    ADD CONSTRAINT "streak_state_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "user_badge"
    ADD CONSTRAINT "user_badge_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "user_badge"
    ADD CONSTRAINT "user_badge_fk_1"
    FOREIGN KEY("badgeDefinitionId")
    REFERENCES "badge_definition"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "user_badge"
    ADD CONSTRAINT "user_badge_fk_2"
    FOREIGN KEY("sourceActionRecordId")
    REFERENCES "action_record"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR greenblock
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('greenblock', '20261219102755585', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219102755585', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
