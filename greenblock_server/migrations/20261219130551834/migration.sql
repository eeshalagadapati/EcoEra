BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "environmental_issue" (
    "id" bigserial PRIMARY KEY,
    "complaintId" text NOT NULL,
    "userId" bigint NOT NULL,
    "clientRequestId" text NOT NULL,
    "issueName" text NOT NULL,
    "category" text NOT NULL,
    "description" text NOT NULL,
    "priority" text NOT NULL,
    "suggestedPriority" text NOT NULL,
    "latitude" double precision NOT NULL,
    "longitude" double precision NOT NULL,
    "locationAccuracy" double precision NOT NULL,
    "locationCapturedAt" timestamp without time zone NOT NULL,
    "originalLatitude" double precision NOT NULL,
    "originalLongitude" double precision NOT NULL,
    "village" text NOT NULL,
    "mandal" text NOT NULL,
    "district" text NOT NULL,
    "state" text NOT NULL,
    "pinCode" text NOT NULL,
    "nearbyAddress" text NOT NULL,
    "landmark" text,
    "locationManuallyCorrected" boolean NOT NULL,
    "photoUrl" text NOT NULL,
    "photoStoragePath" text NOT NULL,
    "status" text NOT NULL,
    "slaDueAt" timestamp without time zone,
    "resolvedAt" timestamp without time zone,
    "verifiedAt" timestamp without time zone,
    "closedAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "env_issue_complaint_id_idx" ON "environmental_issue" USING btree ("complaintId");
CREATE UNIQUE INDEX "env_issue_idempotency_idx" ON "environmental_issue" USING btree ("userId", "clientRequestId");
CREATE INDEX "env_issue_user_idx" ON "environmental_issue" USING btree ("userId");
CREATE INDEX "env_issue_status_idx" ON "environmental_issue" USING btree ("status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "issue_attachment" (
    "id" bigserial PRIMARY KEY,
    "issueId" bigint NOT NULL,
    "uploadedByUserId" bigint NOT NULL,
    "attachmentType" text NOT NULL,
    "storagePath" text NOT NULL,
    "publicUrl" text NOT NULL,
    "mimeType" text NOT NULL,
    "byteSize" bigint NOT NULL,
    "capturedAt" timestamp without time zone NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "issue_attachment_issue_idx" ON "issue_attachment" USING btree ("issueId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "issue_update" (
    "id" bigserial PRIMARY KEY,
    "issueId" bigint NOT NULL,
    "status" text NOT NULL,
    "title" text NOT NULL,
    "notes" text,
    "actorUserId" bigint,
    "actorRole" text NOT NULL,
    "actorLabel" text NOT NULL,
    "evidenceUrl" text,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "issue_update_issue_idx" ON "issue_update" USING btree ("issueId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "resident_session" (
    "id" bigserial PRIMARY KEY,
    "tokenHash" text NOT NULL,
    "neighborId" bigint NOT NULL,
    "role" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "expiresAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "resident_session_token_idx" ON "resident_session" USING btree ("tokenHash");
CREATE INDEX "resident_session_neighbor_idx" ON "resident_session" USING btree ("neighborId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "environmental_issue"
    ADD CONSTRAINT "environmental_issue_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "neighbor"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "issue_attachment"
    ADD CONSTRAINT "issue_attachment_fk_0"
    FOREIGN KEY("issueId")
    REFERENCES "environmental_issue"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "issue_update"
    ADD CONSTRAINT "issue_update_fk_0"
    FOREIGN KEY("issueId")
    REFERENCES "environmental_issue"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR greenblock
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('greenblock', '20261219130551834', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219130551834', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
