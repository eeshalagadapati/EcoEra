import 'package:greenblock_server/src/foundation/action_verification_service.dart';
import 'package:greenblock_server/src/foundation/reference_seed.dart';
import 'package:greenblock_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given unified foundation schema', (sessionBuilder, _) {
    test(
      'reference seeding creates only static neighbourhoods and badges idempotently',
      () async {
        final session = sessionBuilder.build();
        await seedFoundationReferenceData(session);
        await seedFoundationReferenceData(session);

        expect(await Neighborhood.db.count(session), 4);
        expect(await BadgeDefinition.db.count(session), 4);
        expect(await UserProfile.db.count(session), 0);
        expect(await ActionRecord.db.count(session), 0);
        expect(await PointsLedgerEntry.db.count(session), 0);
      },
    );

    test(
      'verifying an action awards points once inside a transaction',
      () async {
        final session = sessionBuilder.build();
        await seedFoundationReferenceData(session);

        final neighborhood = await Neighborhood.db.findFirstRow(session);
        final now = DateTime.now().toUtc();
        final user = await UserProfile.db.insertRow(
          session,
          UserProfile(
            authUserId: 'auth-test-1',
            displayName: 'Test User',
            createdAt: now,
            updatedAt: now,
          ),
        );

        await Membership.db.insertRow(
          session,
          Membership(
            userId: user.id!,
            neighborhoodId: neighborhood!.id!,
            role: MembershipRole.member,
            isActive: true,
            joinedAt: now,
            updatedAt: now,
          ),
        );

        final action = await ActionRecord.db.insertRow(
          session,
          ActionRecord(
            userId: user.id!,
            neighborhoodId: neighborhood.id!,
            actionType: 'waste_segregation',
            submittedAt: now,
            verificationStatus: ActionVerificationStatus.pending,
          ),
        );

        const service = ActionVerificationService();
        final first = await service.verifyActionAndAwardPoints(
          session,
          actionRecordId: action.id!,
          pointsToAward: 40,
          verifiedBy: 'system:test',
        );
        final second = await service.verifyActionAndAwardPoints(
          session,
          actionRecordId: action.id!,
          pointsToAward: 40,
          verifiedBy: 'system:test',
        );

        expect(
          first.action.verificationStatus,
          ActionVerificationStatus.verified,
        );
        expect(first.ledgerEntry?.pointsAwarded, 40);
        expect(second.ledgerEntry?.id, first.ledgerEntry?.id);
        expect(await PointsLedgerEntry.db.count(session), 1);

        // Normalize helper returns UTC midnight.
        final normalized = ActionVerificationService.normalizeToUtcDate(
          DateTime.utc(2026, 12, 19, 18, 45, 12),
        );
        expect(normalized, DateTime.utc(2026, 12, 19));
      },
    );

    test(
      'membership unique constraint prevents two active neighbourhoods per user',
      () async {
        final session = sessionBuilder.build();
        await seedFoundationReferenceData(session);

        final neighborhoods = await Neighborhood.db.find(session);
        final now = DateTime.now().toUtc();
        final user = await UserProfile.db.insertRow(
          session,
          UserProfile(
            authUserId: 'auth-test-membership',
            displayName: 'Membership User',
            createdAt: now,
            updatedAt: now,
          ),
        );

        await Membership.db.insertRow(
          session,
          Membership(
            userId: user.id!,
            neighborhoodId: neighborhoods.first.id!,
            role: MembershipRole.member,
            isActive: true,
            joinedAt: now,
            updatedAt: now,
          ),
        );

        await expectLater(
          () => Membership.db.insertRow(
            session,
            Membership(
              userId: user.id!,
              neighborhoodId: neighborhoods.last.id!,
              role: MembershipRole.member,
              isActive: true,
              joinedAt: now,
              updatedAt: now,
            ),
          ),
          throwsA(anything),
        );
      },
    );

    test(
      'user badge unique constraint prevents duplicate awards',
      () async {
        final session = sessionBuilder.build();
        await seedFoundationReferenceData(session);

        final badge = await BadgeDefinition.db.findFirstRow(session);
        final now = DateTime.now().toUtc();
        final user = await UserProfile.db.insertRow(
          session,
          UserProfile(
            authUserId: 'auth-test-badge',
            displayName: 'Badge User',
            createdAt: now,
            updatedAt: now,
          ),
        );

        await UserBadge.db.insertRow(
          session,
          UserBadge(
            userId: user.id!,
            badgeDefinitionId: badge!.id!,
            awardedAt: now,
          ),
        );

        await expectLater(
          () => UserBadge.db.insertRow(
            session,
            UserBadge(
              userId: user.id!,
              badgeDefinitionId: badge.id!,
              awardedAt: now,
            ),
          ),
          throwsA(anything),
        );
      },
    );
  });
}
