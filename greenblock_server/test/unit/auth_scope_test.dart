import 'package:greenblock_server/src/auth/auth_service.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

void main() {
  group('Auth session role scopes', () {
    test('maps resident, reviewer, and verifier roles safely', () {
      expect(scopesForSessionRole('resident'), {const Scope('resident')});
      expect(scopesForSessionRole('reviewer'), {const Scope('reviewer')});
      expect(
        scopesForSessionRole('verifier'),
        containsAll([const Scope('reviewer'), const Scope('verifier')]),
      );
      expect(scopesForSessionRole('unknown'), {const Scope('resident')});
    });
  });
}
