bool isEmailValid(String? email) {
  if (email == null || email.isEmpty) return false;
  final regex = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}");
  return regex.hasMatch(email);
}

bool isPhoneValid(String? phone) {
  if (phone == null) return false;
  final digits = phone.replaceAll(RegExp(r'\D'), '');
  return digits.length >= 10 && digits.length <= 15;
}

bool isPasswordStrong(String? password, {int minLength = 8}) {
  if (password == null) return false;
  if (password.length < minLength) return false;
  if (!RegExp(r'[A-Z]').hasMatch(password)) return false;
  if (!RegExp(r'[0-9]').hasMatch(password)) return false;
  if (!RegExp(r'[a-z]').hasMatch(password)) return false;
  return true;
}

/// Accepts either a valid email or a username (alphanumeric, between 3 and 32 chars)
bool isUsernameOrEmailValid(String? input) {
  if (input == null || input.isEmpty) return false;
  if (isEmailValid(input)) return true;
  final usernameRegex = RegExp(r'^[a-zA-Z0-9_\-]{3,32}$');
  return usernameRegex.hasMatch(input);
}
