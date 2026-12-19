import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'waste_sort_catalog.dart';

/// Backend endpoint for the EcoEra Sort It Right educational mini-game.
///
/// Game sessions represent educational participation only and never write to
/// `action_record`, `points_ledger_entry`, `streak_state`, or civic scores.
class WasteSortEndpoint extends Endpoint {
  /// Returns the curated list of waste-sorting items.
  Future<List<WasteSortItem>> getItems(Session session) async {
    return kWasteSortCatalog;
  }

  /// Validates player answers against the server catalog, computes the
  /// authoritative score, and saves an educational [WasteSortSession].
  Future<WasteSortSessionResult> submitSession(
    Session session,
    SubmitWasteSortRequest request,
  ) async {
    if (request.answers.isEmpty) {
      throw ArgumentError('At least one answer is required to save a session.');
    }

    final seenKeys = <String>{};
    final feedback = <WasteSortAnswerFeedback>[];
    var correctCount = 0;

    for (final answer in request.answers) {
      final key = answer.itemKey.trim();
      final catalogItem = kWasteSortCatalogByKey[key];
      if (catalogItem == null) {
        throw ArgumentError('Unknown waste item key: "$key".');
      }
      if (!seenKeys.add(key)) {
        // Ignore duplicate submissions for the same item inside one session.
        continue;
      }

      final isCorrect = answer.selectedBin == catalogItem.correctBin;
      if (isCorrect) {
        correctCount += 1;
      }

      feedback.add(
        WasteSortAnswerFeedback(
          itemKey: catalogItem.itemKey,
          selectedBin: answer.selectedBin,
          correctBin: catalogItem.correctBin,
          isCorrect: isCorrect,
          explanation: catalogItem.explanation,
        ),
      );
    }

    final totalQuestions = feedback.length;
    final score = correctCount * kWasteSortPointsPerCorrect;
    final trimmedIdentifier = request.playerIdentifier?.trim();
    final sanitizedIdentifier =
        (trimmedIdentifier == null || trimmedIdentifier.isEmpty)
        ? null
        : trimmedIdentifier;
    if (sanitizedIdentifier != null && sanitizedIdentifier.length > 80) {
      throw ArgumentError('Player identifier must be 80 characters or fewer.');
    }

    if (request.userProfileId != null) {
      final profile = await UserProfile.db.findById(
        session,
        request.userProfileId!,
      );
      if (profile == null) {
        throw ArgumentError(
          'UserProfile ${request.userProfileId} was not found.',
        );
      }
    }

    final saved = await WasteSortSession.db.insertRow(
      session,
      WasteSortSession(
        userProfileId: request.userProfileId,
        playerIdentifier: sanitizedIdentifier,
        gameKey: kSortItRightGameKey,
        participationType: kEducationalGameParticipationType,
        score: score,
        correctCount: correctCount,
        totalQuestions: totalQuestions,
        completedAt: DateTime.now().toUtc(),
      ),
    );

    return WasteSortSessionResult(
      session: saved,
      feedback: feedback,
    );
  }

  /// Returns recent educational Sort It Right sessions (newest first).
  Future<List<WasteSortSession>> getRecentSessions(
    Session session, {
    int? userProfileId,
    String? playerIdentifier,
    int limit = 5,
  }) async {
    final safeLimit = limit.clamp(1, 20);
    final cleanedIdentifier = playerIdentifier?.trim();

    if (userProfileId != null) {
      return WasteSortSession.db.find(
        session,
        where: (t) =>
            t.gameKey.equals(kSortItRightGameKey) &
            t.userProfileId.equals(userProfileId),
        orderBy: (t) => t.completedAt.desc(),
        limit: safeLimit,
      );
    }

    if (cleanedIdentifier != null && cleanedIdentifier.isNotEmpty) {
      return WasteSortSession.db.find(
        session,
        where: (t) =>
            t.gameKey.equals(kSortItRightGameKey) &
            t.playerIdentifier.equals(cleanedIdentifier),
        orderBy: (t) => t.completedAt.desc(),
        limit: safeLimit,
      );
    }

    return WasteSortSession.db.find(
      session,
      where: (t) => t.gameKey.equals(kSortItRightGameKey),
      orderBy: (t) => t.completedAt.desc(),
      limit: safeLimit,
    );
  }
}
