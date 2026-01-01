class AuthService {
  static const String demoEmail = 'mehedi@gmail.com';
  static const String demoPassword = '12345678';

  static Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    return email == demoEmail && password == demoPassword;
  }

  static Future<bool> signup(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    return true; // always success for demo
  }
}

bool isValidEmail(String email) {
  return RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(email);
}