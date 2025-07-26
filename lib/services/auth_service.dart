class AuthService {
  final String _fakeEmail = 'user@example.com';
  final String _fakePassword = 'password123';

  Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1)); // simulate network
    return email == _fakeEmail && password == _fakePassword;
  }

  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
  }
}
