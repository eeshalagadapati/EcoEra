# Greenblock / EcoEra — Unified Database Contract

Single source of truth for the shared **Serverpod 4.2.0** PostgreSQL database across all four module teams.

- **Database:** One PostgreSQL instance managed by Serverpod (`config/development.yaml` & `config/test.yaml` use embedded PostgreSQL; production uses standard PostgreSQL). Do not create a second database or duplicate tables.
- **Access boundary:** All reads, writes, transactions, and business rules run inside Serverpod endpoints/services. The Flutter app calls Serverpod endpoints via `greenblock_client` and must **never** connect to the database directly.
- **Source models:** `greenblock_server/lib/src/foundation/*.spy.yaml`
- **Generated code:** Never edit `greenblock_server/lib/src/generated/` or `greenblock_client/`. Run `serverpod generate`.

---

## Enums (serialized `byName`)

| Enum | Values | Notes |
| --- | --- | --- |
| `IssueStatus` | `reported`, `assigned`, `inProgress`, `resolved` | Civic resolution lifecycle of an `IssueReport`. |
| `ActionVerificationStatus` | `pending`, `verified`, `rejected` | Verification lifecycle of an `ActionRecord`. **Kept separate from `IssueStatus`.** |
| `MembershipRole` | `member`, `steward`, `moderator` | User role inside a neighbourhood. |

---

## Models & Ownership Matrix

| Table (`Class`) | Module Owner (Writes) | Readers | Purpose |
| --- | --- | --- | --- |
| `neighborhood` (`Neighborhood`) | Reference seed / Admin | All modules | Neighbourhood reference catalog. |
| `user_profile` (`UserProfile`) | **Login & Profiles** | All modules | App profile linked to auth ID (no passwords). |
| `membership` (`Membership`) | **Login & Profiles** | All modules | Authoritative user-to-neighbourhood link (one active per user). |
| `issue_report` (`IssueReport`) | **Issue Reporting** | All modules | Civic/environmental issue reports with status & coordinates. |
| `action_record` (`ActionRecord`) | **Issue Reporting** (submit) / **Verification Service** (verify/reject) | Streaks, Ledger, Scores | Submitted sustainability actions awaiting or past verification. |
| `points_ledger_entry` (`PointsLedgerEntry`) | **Backend Action Verification Service only** | Profiles, Streaks, Scores | Immutable points transactions. **Flutter never writes points.** |
| `badge_definition` (`BadgeDefinition`) | Reference seed / Admin | Streaks & Badges, Profiles | Static catalog of earnable badges. |
| `user_badge` (`UserBadge`) | **Streaks & Badges** | Profiles | Badges awarded to users (deduplicated). |
| `streak_state` (`StreakState`) | **Streaks & Badges** | Profiles | Current & longest UTC-day streaks per user and action type. |
| `neighborhood_score_snapshot` (`NeighborhoodScoreSnapshot`) | **Leaderboards & Civic Scores** | All modules | Period civic score + component breakdown (no authoritative rank). |

---

## Table Schemas

### `neighborhood` (`Neighborhood`)
| Field | Type | Constraints / Notes |
| --- | --- | --- |
| `id` | `int?` | PK (auto) |
| `slug` | `String` | Unique (`neighborhood_slug_idx`) |
| `name` | `String` | Required |
| `wardOrBlock` | `String?` | Optional ward/zone/block identifier |
| `city` | `String?` | Optional city/locality |
| `isActive` | `bool` | Indexed with `name` (`neighborhood_active_name_idx`) |
| `createdAt` | `DateTime` | UTC |
| `updatedAt` | `DateTime` | UTC |

### `user_profile` (`UserProfile`)
| Field | Type | Constraints / Notes |
| --- | --- | --- |
| `id` | `int?` | PK (auto) |
| `authUserId` | `String` | Unique (`user_profile_auth_user_idx`); links to auth provider user ID |
| `displayName` | `String` | Required |
| `avatarRef` | `String?` | Object-storage key or URL (never raw bytes) |
| `bio` | `String?` | Optional |
| `createdAt` | `DateTime` | UTC |
| `updatedAt` | `DateTime` | UTC |

> **Security:** Never store passwords or password hashes in `user_profile`. Neighbourhood membership is owned authoritatively by `membership` so there is no duplicated state.

### `membership` (`Membership`)
| Field | Type | Constraints / Notes |
| --- | --- | --- |
| `id` | `int?` | PK (auto) |
| `userId` | `int` | FK → `user_profile.id` (`ON DELETE CASCADE`), **Unique** (`membership_user_unique_idx`) |
| `neighborhoodId` | `int` | FK → `neighborhood.id` (`ON DELETE RESTRICT`) |
| `role` | `MembershipRole` | `member`, `steward`, `moderator` |
| `isActive` | `bool` | Indexed with `neighborhoodId` (`membership_neighborhood_active_idx`) |
| `joinedAt` | `DateTime` | UTC |
| `updatedAt` | `DateTime` | UTC |

### `issue_report` (`IssueReport`)
| Field | Type | Constraints / Notes |
| --- | --- | --- |
| `id` | `int?` | PK (auto) |
| `reporterUserId` | `int` | FK → `user_profile.id` (`ON DELETE RESTRICT`) |
| `neighborhoodId` | `int` | FK → `neighborhood.id` (`ON DELETE RESTRICT`) |
| `category` | `String` | e.g. `waste`, `drainage`, `lighting`, `greenery`, `road` |
| `title` | `String` | Short summary |
| `description` | `String` | Full description |
| `photoRef` | `String?` | Object-storage key or URL (never raw bytes) |
| `latitude` | `double` | WGS84 |
| `longitude` | `double` | WGS84 |
| `status` | `IssueStatus` | `reported`, `assigned`, `inProgress`, `resolved` |
| `assignedBody` | `String?` | Responsible municipal/community body |
| `createdAt` | `DateTime` | UTC |
| `updatedAt` | `DateTime` | UTC |
| `resolvedAt` | `DateTime?` | UTC, set when `status == resolved` |

Indexes:
- `issue_report_neighborhood_status_date_idx` on `(neighborhoodId, status, createdAt)`
- `issue_report_reporter_date_idx` on `(reporterUserId, createdAt)`

### `action_record` (`ActionRecord`)
| Field | Type | Constraints / Notes |
| --- | --- | --- |
| `id` | `int?` | PK (auto) |
| `userId` | `int` | FK → `user_profile.id` (`ON DELETE RESTRICT`) |
| `neighborhoodId` | `int` | FK → `neighborhood.id` (`ON DELETE RESTRICT`) |
| `actionType` | `String` | e.g. `waste_segregation`, `litter_cleanup`, `tree_planting`, `cycling_commute` |
| `missionId` | `int?` | Optional FK → `mission.id` (`ON DELETE SET NULL`, reuses existing catalog) |
| `issueReportId` | `int?` | Optional FK → `issue_report.id` (`ON DELETE SET NULL`) |
| `eventRef` | `String?` | Optional external/future Events module ID |
| `photoRef` | `String?` | Object-storage key or URL (never raw bytes) |
| `latitude` | `double?` | Optional WGS84 |
| `longitude` | `double?` | Optional WGS84 |
| `note` | `String?` | Optional user note |
| `submittedAt` | `DateTime` | UTC |
| `verificationStatus` | `ActionVerificationStatus` | `pending`, `verified`, `rejected` |
| `verifiedAt` | `DateTime?` | UTC |
| `verifiedBy` | `String?` | Verifier/moderator auth ID or service tag |
| `rejectionReason` | `String?` | Optional reason when `rejected` |

Indexes:
- `action_record_user_date_type_idx` on `(userId, submittedAt, actionType)`
- `action_record_neighborhood_status_date_idx` on `(neighborhoodId, verificationStatus, submittedAt)`
- `action_record_issue_idx` on `(issueReportId)`

### `points_ledger_entry` (`PointsLedgerEntry`)
| Field | Type | Constraints / Notes |
| --- | --- | --- |
| `id` | `int?` | PK (auto) |
| `userId` | `int` | FK → `user_profile.id` (`ON DELETE RESTRICT`) |
| `neighborhoodId` | `int` | FK → `neighborhood.id` (`ON DELETE RESTRICT`) |
| `actionRecordId` | `int` | FK → `action_record.id` (`ON DELETE RESTRICT`) |
| `reasonType` | `String` | e.g. `action_verified`, `streak_bonus`, `reversal` |
| `pointsAwarded` | `int` | Immutable signed delta (positive for awards, negative for reversals) |
| `idempotencyKey` | `String` | Unique (`points_ledger_idempotency_unique_idx`), e.g. `action_verified:<actionRecordId>` |
| `note` | `String?` | Optional audit note |
| `createdAt` | `DateTime` | UTC |

Indexes:
- `points_ledger_action_reason_unique_idx` **UNIQUE** on `(actionRecordId, reasonType)` — prevents duplicate awards for the same action.
- `points_ledger_idempotency_unique_idx` **UNIQUE** on `(idempotencyKey)`
- `points_ledger_user_date_idx` on `(userId, createdAt)`
- `points_ledger_neighborhood_date_idx` on `(neighborhoodId, createdAt)`

> **Transactional write rule:** Always use `session.db.transaction(...)` when marking an `ActionRecord` as `verified` and inserting its `PointsLedgerEntry` (see `ActionVerificationService.verifyActionAndAwardPoints`).

### `badge_definition` (`BadgeDefinition`)
| Field | Type | Constraints / Notes |
| --- | --- | --- |
| `id` | `int?` | PK (auto) |
| `badgeKey` | `String` | Unique (`badge_definition_key_idx`) |
| `name` | `String` | Display name |
| `description` | `String` | Criteria explanation |
| `criteriaType` | `String` | e.g. `verified_actions_count`, `streak_days`, `points_total`, `issues_resolved` |
| `criteriaThreshold` | `int` | Numeric threshold |
| `criteriaMetadataJson` | `String?` | Optional JSON parameters |
| `iconKey` | `String` | Client icon key |
| `isActive` | `bool` | Active flag |
| `createdAt` | `DateTime` | UTC |
| `updatedAt` | `DateTime` | UTC |

### `user_badge` (`UserBadge`)
| Field | Type | Constraints / Notes |
| --- | --- | --- |
| `id` | `int?` | PK (auto) |
| `userId` | `int` | FK → `user_profile.id` (`ON DELETE CASCADE`) |
| `badgeDefinitionId` | `int` | FK → `badge_definition.id` (`ON DELETE RESTRICT`) |
| `sourceActionRecordId` | `int?` | Optional FK → `action_record.id` (`ON DELETE SET NULL`) |
| `awardedAt` | `DateTime` | UTC |

Indexes:
- `user_badge_unique_idx` **UNIQUE** on `(userId, badgeDefinitionId)` — prevents duplicate awards of the same badge to a user.
- `user_badge_user_date_idx` on `(userId, awardedAt)`

### `streak_state` (`StreakState`)
| Field | Type | Constraints / Notes |
| --- | --- | --- |
| `id` | `int?` | PK (auto) |
| `userId` | `int` | FK → `user_profile.id` (`ON DELETE CASCADE`) |
| `actionType` | `String` | Action key or `any` for overall streak |
| `currentStreak` | `int` | Current consecutive qualifying UTC days |
| `longestStreak` | `int` | Historical max |
| `lastQualifyingDateUtc` | `DateTime?` | Normalized to UTC midnight (`YYYY-MM-DDT00:00:00Z`) |
| `updatedAt` | `DateTime` | UTC |

Indexes:
- `streak_state_user_action_unique_idx` **UNIQUE** on `(userId, actionType)`
- `streak_state_user_updated_idx` on `(userId, updatedAt)`

### `neighborhood_score_snapshot` (`NeighborhoodScoreSnapshot`)
| Field | Type | Constraints / Notes |
| --- | --- | --- |
| `id` | `int?` | PK (auto) |
| `neighborhoodId` | `int` | FK → `neighborhood.id` (`ON DELETE CASCADE`) |
| `periodKey` | `String` | Canonical UTC period key (e.g. `2026-W51`, `2026-12`, `all-time`) |
| `periodStartUtc` | `DateTime` | Inclusive UTC start |
| `periodEndUtc` | `DateTime` | Exclusive UTC end |
| `scoreValue` | `int` | Calculated civic score |
| `totalLedgerPoints` | `int` | Sum of `points_ledger_entry.pointsAwarded` in period |
| `verifiedActionsCount` | `int` | Verified actions count in period |
| `resolvedIssuesCount` | `int` | Resolved issue reports count in period |
| `activeResidentsCount` | `int` | Distinct active users in period |
| `componentBreakdownJson` | `String` | JSON map explaining weights and component scores |
| `calculatedAt` | `DateTime` | UTC |

Indexes:
- `score_snapshot_neighborhood_period_unique_idx` **UNIQUE** on `(neighborhoodId, periodKey)`
- `score_snapshot_period_score_idx` on `(periodKey, scoreValue)`

> **Ranking rule:** Leaderboard rank is **not** stored in any table. Compute rank dynamically when serving leaderboard queries by ordering summed `points_ledger_entry.pointsAwarded` (or `scoreValue`) for the requested period.

---

## Existing MVP Tables (Preserved)

The initial game prototype under `greenblock_server/lib/src/game/` (`mission`, `neighbor`, `mission_completion`) is preserved so existing endpoints, tests, and the Flutter `HomeScreen` continue working without regression.

- `mission` is reusable as a catalog (referenced optionally by `action_record.missionId`).
- `neighbor` and `mission_completion` remain scoped to the legacy `GameEndpoint` prototype until all four modules migrate the UI onto the unified foundation tables above. Do not add new module features to `neighbor` or `mission_completion`.

---

## Assumptions & Open Decisions

1. **Authentication module not yet installed:** This project was scaffolded with `--no-auth`. `user_profile.authUserId` stores the stable auth identifier string (e.g. `session.authenticated?.userIdentifier`) so Team Member 1 can attach Serverpod Auth / Managed Auth without altering profile schema.
2. **Object storage references:** `greenblock_server/lib/server.dart` already wires Serverpod cloud storage (`private` and `public`) with `DatabaseCloudStorage` fallback. All photo fields (`avatarRef`, `photoRef`) store object keys or URLs only.
3. **One active neighbourhood per user:** Enforced cleanly in both `definition.sql` and `migration.sql` via `membership_user_unique_idx` on `userId`. If historical membership audit logs are required later, add a separate `membership_history` table rather than introducing a hand-edited partial index that drifts from Serverpod's schema definitions.
4. **Timezone standard:** All timestamps and streak dates use **UTC**. Streak qualifying dates must be normalized to UTC midnight using `ActionVerificationService.normalizeToUtcDate(...)`.
5. **Events module link:** No `event` table is defined yet; `action_record.eventRef` reserves an optional string identifier for future integration.
6. **Reference seeding only:** `seedFoundationReferenceData(session)` in `lib/src/foundation/reference_seed.dart` inserts only static `neighborhood` and `badge_definition` catalog rows. It never seeds fake users, memberships, reports, actions, streaks, or points ledger entries.

---

## Developer Workflow Commands

Run from `greenblock/greenblock_server`:

```powershell
# 1. Regenerate Serverpod server & client code after editing any .spy.yaml
serverpod generate

# 2. Create a new database migration after schema changes
serverpod create-migration

# 3. Apply pending migrations when booting locally
dart bin\main.dart --apply-migrations

# 4. Run static analysis & formatting from greenblock/
dart analyze
dart format --output=none --set-exit-if-changed greenblock_server\lib\src\foundation
```
