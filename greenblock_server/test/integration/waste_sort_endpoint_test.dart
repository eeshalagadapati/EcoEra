import 'package:greenblock_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given WasteSort endpoint', (sessionBuilder, endpoints) {
    test('getItems returns curated catalog items', () async {
      final items = await endpoints.wasteSort.getItems(sessionBuilder);

      expect(items.length, 9);
      expect(
        items.where((i) => i.correctBin == WasteBinType.recyclable).length,
        3,
      );
      expect(
        items.where((i) => i.correctBin == WasteBinType.organic).length,
        3,
      );
      expect(
        items.where((i) => i.correctBin == WasteBinType.generalWaste).length,
        3,
      );
    });

    test(
      'submitSession validates answers server-side and keeps participation separate',
      () async {
        final session = sessionBuilder.build();
        final ledgerBefore = await PointsLedgerEntry.db.count(session);
        final actionsBefore = await ActionRecord.db.count(session);

        final result = await endpoints.wasteSort.submitSession(
          sessionBuilder,
          SubmitWasteSortRequest(
            playerIdentifier: 'ecoera-tester',
            answers: [
              WasteSortAnswer(
                itemKey: 'plastic-bottle',
                selectedBin: WasteBinType.recyclable,
              ),
              WasteSortAnswer(
                itemKey: 'banana-peel',
                selectedBin: WasteBinType.generalWaste, // incorrect -> 0 pts
              ),
              WasteSortAnswer(
                itemKey: 'greasy-pizza-box',
                selectedBin: WasteBinType.generalWaste,
              ),
            ],
          ),
        );

        expect(result.session.id, isNotNull);
        expect(result.session.gameKey, 'sort_it_right');
        expect(result.session.participationType, 'educational_game');
        expect(result.session.correctCount, 2);
        expect(result.session.totalQuestions, 3);
        expect(result.session.score, 20);
        expect(result.feedback.length, 3);
        expect(result.feedback[1].isCorrect, isFalse);

        // Educational games must NEVER write verified actions or ledger points.
        expect(await PointsLedgerEntry.db.count(session), ledgerBefore);
        expect(await ActionRecord.db.count(session), actionsBefore);

        final recent = await endpoints.wasteSort.getRecentSessions(
          sessionBuilder,
          playerIdentifier: 'ecoera-tester',
          limit: 5,
        );
        expect(recent, isNotEmpty);
        expect(recent.first.id, result.session.id);
      },
    );

    test('submitSession rejects unknown waste item keys', () async {
      await expectLater(
        () => endpoints.wasteSort.submitSession(
          sessionBuilder,
          SubmitWasteSortRequest(
            answers: [
              WasteSortAnswer(
                itemKey: 'not-a-real-item',
                selectedBin: WasteBinType.recyclable,
              ),
            ],
          ),
        ),
        throwsA(isA<ArgumentError>()),
      );
    });
  });
}
