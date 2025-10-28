import 'package:flutter_test/flutter_test.dart';
import 'package:recipy_app/stores/auth_store.dart';
import 'package:recipy_app/models/user.dart';

void main() {
  group('AuthStore', () {
    late AuthStore authStore;

    setUp(() {
      authStore = AuthStore();
    });

    test('initial state is not loading', () {
      expect(authStore.isLoading, false);
    });

    test('initial state has no error message', () {
      expect(authStore.errorMessage, null);
    });

    test('initial state has no current user', () {
      expect(authStore.currentUser, null);
    });

    test('signup method exists', () async {
      expect(authStore.signup, isNotNull);
    });

    test('login method exists', () async {
      expect(authStore.login, isNotNull);
    });

    test('logout method exists', () async {
      expect(authStore.logout, isNotNull);
    });
  });
}