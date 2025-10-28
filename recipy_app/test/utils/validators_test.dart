import 'package:flutter_test/flutter_test.dart';
import 'package:recipy_app/utils/validators.dart';

void main() {
  group('Validators', () {
    group('isNotEmpty', () {
      test('returns false for null value', () {
        expect(Validators.isNotEmpty(''), false);
      });

      test('returns false for empty string', () {
        expect(Validators.isNotEmpty(''), false);
      });

      test('returns false for whitespace only', () {
        expect(Validators.isNotEmpty('   '), false);
      });

      test('returns true for valid string', () {
        expect(Validators.isNotEmpty('valid'), true);
      });
    });

    group('isValidEmail', () {
      test('returns false for null value', () {
        expect(Validators.isValidEmail(''), false);
      });

      test('returns false for empty string', () {
        expect(Validators.isValidEmail(''), false);
      });

      test('returns false for invalid email format', () {
        expect(Validators.isValidEmail('invalid-email'), false);
      });

      test('returns false for email without domain', () {
        expect(Validators.isValidEmail('test@'), false);
      });

      test('returns true for valid email format', () {
        expect(Validators.isValidEmail('test@example.com'), true);
      });

      test('returns true for valid email with subdomain', () {
        expect(Validators.isValidEmail('user@mail.example.com'), true);
      });
    });

    group('isValidPassword', () {
      test('returns false for null value', () {
        expect(Validators.isValidPassword(''), false);
      });

      test('returns false for empty string', () {
        expect(Validators.isValidPassword(''), false);
      });

      test('returns false for password less than 6 characters', () {
        expect(Validators.isValidPassword('12345'), false);
      });

      test('returns true for password with exactly 6 characters', () {
        expect(Validators.isValidPassword('123456'), true);
      });

      test('returns true for password with more than 6 characters', () {
        expect(Validators.isValidPassword('password123'), true);
      });
    });
  });
}