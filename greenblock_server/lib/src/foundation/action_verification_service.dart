import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Backend-only helper showing the transactional boundary for verifying an
/// [ActionRecord] and writing an immutable [PointsLedgerEntry].
///
/// Flutter clients must never call ledger writes directly; only a verifying
/// backend service may invoke this contract.
class ActionVerificationService {
  const ActionVerificationService();

  static const String actionVerifiedReason = 'action_verified';

  /// Verifies a pending [ActionRecord] and inserts a single ledger entry in one
  /// database transaction. Duplicate calls are safely ignored via status check
  /// and unique database constraints on `(actionRecordId, reasonType)` and
  /// `idempotencyKey`.
  Future<({ActionRecord action, PointsLedgerEntry? ledgerEntry})>
  verifyActionAndAwardPoints(
    Session session, {
    required int actionRecordId,
    required int pointsToAward,
    required String verifiedBy,
    String? note,
  }) async {
    if (pointsToAward < 0) {
      throw ArgumentError.value(
        pointsToAward,
        'pointsToAward',
        'Points awarded for a verified action cannot be negative.',
      );
    }

    final now = DateTime.now().toUtc();
    final idempotencyKey = '$actionVerifiedReason:$actionRecordId';

    return session.db.transaction((transaction) async {
      final action = await ActionRecord.db.findById(
        session,
        actionRecordId,
        transaction: transaction,
      );
      if (action == null) {
        throw ArgumentError('ActionRecord $actionRecordId was not found.');
      }

      if (action.verificationStatus == ActionVerificationStatus.verified) {
        final existingEntry = await PointsLedgerEntry.db.findFirstRow(
          session,
          where: (t) => t.idempotencyKey.equals(idempotencyKey),
          transaction: transaction,
        );
        return (action: action, ledgerEntry: existingEntry);
      }

      if (action.verificationStatus == ActionVerificationStatus.rejected) {
        throw StateError(
          'ActionRecord $actionRecordId was already rejected and cannot be awarded points.',
        );
      }

      final updatedAction = await ActionRecord.db.updateRow(
        session,
        action.copyWith(
          verificationStatus: ActionVerificationStatus.verified,
          verifiedAt: now,
          verifiedBy: verifiedBy,
        ),
        transaction: transaction,
      );

      final existingLedger = await PointsLedgerEntry.db.findFirstRow(
        session,
        where: (t) => t.idempotencyKey.equals(idempotencyKey),
        transaction: transaction,
      );
      if (existingLedger != null) {
        return (action: updatedAction, ledgerEntry: existingLedger);
      }

      final ledgerEntry = await PointsLedgerEntry.db.insertRow(
        session,
        PointsLedgerEntry(
          userId: updatedAction.userId,
          neighborhoodId: updatedAction.neighborhoodId,
          actionRecordId: actionRecordId,
          reasonType: actionVerifiedReason,
          pointsAwarded: pointsToAward,
          idempotencyKey: idempotencyKey,
          note: note?.trim().isEmpty == true ? null : note?.trim(),
          createdAt: now,
        ),
        transaction: transaction,
      );

      return (action: updatedAction, ledgerEntry: ledgerEntry);
    });
  }

  /// Normalizes any timestamp to UTC midnight (`YYYY-MM-DDT00:00:00Z`) for
  /// consistent [StreakState.lastQualifyingDateUtc] comparisons across modules.
  static DateTime normalizeToUtcDate(DateTime timestamp) {
    final utc = timestamp.toUtc();
    return DateTime.utc(utc.year, utc.month, utc.day);
  }
}
