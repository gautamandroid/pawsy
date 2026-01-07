class ValidationPatterns {
  ValidationPatterns._();

  static final fullName = RegExp(r"^[a-zA-Z\s'.-]+$");

  static final phone = RegExp(r'^\+?[0-9 ]{7,20}$');

  static final password = RegExp(
    r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$',
  );

  static final email = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');

  static final whitespace = RegExp(r'\s+');
}
