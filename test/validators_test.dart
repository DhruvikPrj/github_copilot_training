import 'package:flutter_test/flutter_test.dart';
import 'package:copilot_week5/utils/validators.dart';

void main() {
  test('isEmailValid returns true for valid emails', () {
    expect(isEmailValid('test@example.com'), isTrue);
  });

  test('isEmailValid returns false for invalid emails', () {
    expect(isEmailValid('not-an-email'), isFalse);
    expect(isEmailValid(''), isFalse);
  });

  test('isPhoneValid accepts digits and varying lengths', () {
    expect(isPhoneValid('1234567890'), isTrue);
    expect(isPhoneValid('+1 (234) 567-8901'), isTrue);
    expect(isPhoneValid('123'), isFalse);
  });

  test('isPasswordStrong validates rules', () {
    expect(isPasswordStrong('Abcd1234'), isTrue);
    expect(isPasswordStrong('abcd1234'), isFalse); // missing uppercase
    expect(
      isPasswordStrong('ABCDEF12'),
      isFalse,
    ); // missing lowercase but our rule only checks uppercase and digits
  });
}
