class Validators {
  /// Validates email format using a regular expression
  static bool isValidEmail(String email) {
    // Regular expression for email validation
    final emailRegex = RegExp(
      r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)*$",
    );
    return emailRegex.hasMatch(email);
  }

  /// Validates password strength
  /// Requires at least 6 characters
  static bool isValidPassword(String password) {
    return password.length >= 6;
  }

  /// Validates that a field is not empty
  static bool isNotEmpty(String value) {
    return value.trim().isNotEmpty;
  }
}