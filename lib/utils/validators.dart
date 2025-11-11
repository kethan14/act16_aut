class Validators {
  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) return 'Email required';
    final email = value.trim();
    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!emailRegex.hasMatch(email))
      return 'Enter a valid email like test@gsu.com';
    return null; // requirement: valid email like test@gsu.com
  }

  static String? passwordMin6(String? value) {
    if (value == null || value.isEmpty) return 'Password required';
    if (value.length < 6) return 'Password must be at least 6 characters';
    return null; // requirement: password >= 6
  }
}
