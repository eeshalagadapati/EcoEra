BEGIN;

--
-- Class ActionRecord as table action_record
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
-- Class BadgeDefinition as table badge_definition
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
-- Class EnvironmentalIssue as table environmental_issue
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
-- Class IssueAttachment as table issue_attachment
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
-- Class IssueReport as table issue_report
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
-- Class IssueUpdate as table issue_update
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
-- Class Membership as table membership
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
-- Class Mission as table mission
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
-- Class MissionCompletion as table mission_completion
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
-- Class Neighbor as table neighbor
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
-- Class Neighborhood as table neighborhood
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
-- Class NeighborhoodScoreSnapshot as table neighborhood_score_snapshot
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
-- Class PointsLedgerEntry as table points_ledger_entry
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
-- Class ResidentSession as table resident_session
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
-- Class StreakState as table streak_state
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
-- Class UserBadge as table user_badge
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
-- Class UserProfile as table user_profile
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
-- Class CloudStorageEntry as table serverpod_cloud_storage
--
CREATE TABLE "serverpod_cloud_storage" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "addedTime" timestamp without time zone NOT NULL,
    "expiration" timestamp without time zone,
    "byteData" bytea NOT NULL,
    "verified" boolean NOT NULL,
    "contentType" text,
    "cacheControl" text,
    "contentDisposition" text,
    "contentEncoding" text,
    "customMetadata" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_path_idx" ON "serverpod_cloud_storage" USING btree ("storageId", "path");
CREATE INDEX "serverpod_cloud_storage_expiration" ON "serverpod_cloud_storage" USING btree ("expiration");

--
-- Class CloudStorageDirectDownloadEntry as table serverpod_cloud_storage_direct_download
--
CREATE TABLE "serverpod_cloud_storage_direct_download" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "expiration" timestamp without time zone NOT NULL,
    "authKey" text NOT NULL,
    "downloadFileName" text,
    "contentType" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_direct_download_auth_key" ON "serverpod_cloud_storage_direct_download" USING btree ("authKey");
CREATE INDEX "serverpod_cloud_storage_direct_download_expiration" ON "serverpod_cloud_storage_direct_download" USING btree ("expiration");

--
-- Class CloudStorageDirectUploadEntry as table serverpod_cloud_storage_direct_upload
--
CREATE TABLE "serverpod_cloud_storage_direct_upload" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "expiration" timestamp without time zone NOT NULL,
    "authKey" text NOT NULL,
    "maxFileSize" bigint NOT NULL DEFAULT 10485760,
    "contentLength" bigint,
    "preventOverwrite" boolean NOT NULL DEFAULT false,
    "contentType" text,
    "cacheControl" text,
    "contentDisposition" text,
    "contentEncoding" text,
    "customMetadata" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_direct_upload_storage_path" ON "serverpod_cloud_storage_direct_upload" USING btree ("storageId", "path");

--
-- Class FutureCallEntry as table serverpod_future_call
--
CREATE TABLE "serverpod_future_call" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "serializedObject" text,
    "serverId" text NOT NULL,
    "identifier" text,
    "scheduling" json,
    "serializedRetryPolicy" text,
    "failedAttempts" bigint NOT NULL DEFAULT 0
);

-- Indexes
CREATE INDEX "serverpod_future_call_time_idx" ON "serverpod_future_call" USING btree ("time");
CREATE INDEX "serverpod_future_call_serverId_idx" ON "serverpod_future_call" USING btree ("serverId");
CREATE INDEX "serverpod_future_call_identifier_idx" ON "serverpod_future_call" USING btree ("identifier");

--
-- Class FutureCallClaimEntry as table serverpod_future_call_claim
--
CREATE TABLE "serverpod_future_call_claim" (
    "id" bigserial PRIMARY KEY,
    "futureCallId" bigint,
    "lastHeartbeatTime" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "future_call_unique_idx" ON "serverpod_future_call_claim" USING btree ("futureCallId");

--
-- Class ServerHealthConnectionInfo as table serverpod_health_connection_info
--
CREATE TABLE "serverpod_health_connection_info" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "active" bigint NOT NULL,
    "closing" bigint NOT NULL,
    "idle" bigint NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_connection_info_timestamp_idx" ON "serverpod_health_connection_info" USING btree ("timestamp", "serverId", "granularity");

--
-- Class ServerHealthMetric as table serverpod_health_metric
--
CREATE TABLE "serverpod_health_metric" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "isHealthy" boolean NOT NULL,
    "value" double precision NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_metric_timestamp_idx" ON "serverpod_health_metric" USING btree ("timestamp", "serverId", "name", "granularity");

--
-- Class LogEntry as table serverpod_log
--
CREATE TABLE "serverpod_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "reference" text,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "logLevel" bigint NOT NULL,
    "message" text NOT NULL,
    "error" text,
    "stackTrace" text,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_log_sessionLogId_idx" ON "serverpod_log" USING btree ("sessionLogId", "order");

--
-- Class MessageLogEntry as table serverpod_message_log
--
CREATE TABLE "serverpod_message_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "serverId" text NOT NULL,
    "messageId" bigint NOT NULL,
    "endpoint" text NOT NULL,
    "messageName" text NOT NULL,
    "duration" double precision NOT NULL,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_message_log_sessionLogId_idx" ON "serverpod_message_log" USING btree ("sessionLogId", "order");

--
-- Class MethodInfo as table serverpod_method
--
CREATE TABLE "serverpod_method" (
    "id" bigserial PRIMARY KEY,
    "endpoint" text NOT NULL,
    "method" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_method_endpoint_method_idx" ON "serverpod_method" USING btree ("endpoint", "method");

--
-- Class DatabaseMigrationVersion as table serverpod_migrations
--
CREATE TABLE "serverpod_migrations" (
    "id" bigserial PRIMARY KEY,
    "module" text NOT NULL,
    "version" text NOT NULL,
    "timestamp" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_migrations_ids" ON "serverpod_migrations" USING btree ("module");

--
-- Class QueryLogEntry as table serverpod_query_log
--
CREATE TABLE "serverpod_query_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "query" text NOT NULL,
    "duration" double precision NOT NULL,
    "numRows" bigint,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_query_log_sessionLogId_idx" ON "serverpod_query_log" USING btree ("sessionLogId", "order");

--
-- Class ReadWriteTestEntry as table serverpod_readwrite_test
--
CREATE TABLE "serverpod_readwrite_test" (
    "id" bigserial PRIMARY KEY,
    "number" bigint NOT NULL
);

--
-- Class RuntimeSettings as table serverpod_runtime_settings
--
CREATE TABLE "serverpod_runtime_settings" (
    "id" bigserial PRIMARY KEY,
    "logSettings" json NOT NULL,
    "logSettingsOverrides" json NOT NULL,
    "logServiceCalls" boolean NOT NULL,
    "logMalformedCalls" boolean NOT NULL
);

--
-- Class SessionLogEntry as table serverpod_session_log
--
CREATE TABLE "serverpod_session_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "module" text,
    "endpoint" text,
    "method" text,
    "duration" double precision,
    "numQueries" bigint,
    "slow" boolean,
    "error" text,
    "stackTrace" text,
    "authenticatedUserId" bigint,
    "userId" text,
    "isOpen" boolean,
    "touched" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_session_log_serverid_idx" ON "serverpod_session_log" USING btree ("serverId");
CREATE INDEX "serverpod_session_log_time_idx" ON "serverpod_session_log" USING btree ("time");
CREATE INDEX "serverpod_session_log_touched_idx" ON "serverpod_session_log" USING btree ("touched");
CREATE INDEX "serverpod_session_log_isopen_idx" ON "serverpod_session_log" USING btree ("isOpen");

--
-- Foreign relations for "action_record" table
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
-- Foreign relations for "environmental_issue" table
--
ALTER TABLE ONLY "environmental_issue"
    ADD CONSTRAINT "environmental_issue_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "neighbor"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;

--
-- Foreign relations for "issue_attachment" table
--
ALTER TABLE ONLY "issue_attachment"
    ADD CONSTRAINT "issue_attachment_fk_0"
    FOREIGN KEY("issueId")
    REFERENCES "environmental_issue"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "issue_report" table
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
-- Foreign relations for "issue_update" table
--
ALTER TABLE ONLY "issue_update"
    ADD CONSTRAINT "issue_update_fk_0"
    FOREIGN KEY("issueId")
    REFERENCES "environmental_issue"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "membership" table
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
-- Foreign relations for "neighborhood_score_snapshot" table
--
ALTER TABLE ONLY "neighborhood_score_snapshot"
    ADD CONSTRAINT "neighborhood_score_snapshot_fk_0"
    FOREIGN KEY("neighborhoodId")
    REFERENCES "neighborhood"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "points_ledger_entry" table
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
-- Foreign relations for "streak_state" table
--
ALTER TABLE ONLY "streak_state"
    ADD CONSTRAINT "streak_state_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "user_badge" table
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
-- Foreign relations for "serverpod_future_call_claim" table
--
ALTER TABLE ONLY "serverpod_future_call_claim"
    ADD CONSTRAINT "serverpod_future_call_claim_fk_0"
    FOREIGN KEY("futureCallId")
    REFERENCES "serverpod_future_call"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_log" table
--
ALTER TABLE ONLY "serverpod_log"
    ADD CONSTRAINT "serverpod_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_message_log" table
--
ALTER TABLE ONLY "serverpod_message_log"
    ADD CONSTRAINT "serverpod_message_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_query_log" table
--
ALTER TABLE ONLY "serverpod_query_log"
    ADD CONSTRAINT "serverpod_query_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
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
