// auth_service.dart – Mock implementation (no Firebase)
// Provides the same public interface as the original Firebase Auth-backed service,
// but all operations succeed immediately using local state.

import 'dart:async';

/// Minimal mock user object that replaces firebase_auth.User
class MockUser {
  final String uid;
  final String email;
  bool emailVerified;

  MockUser({required this.uid, required this.email, this.emailVerified = true});
}

class AuthService {
  // ── Singleton so all callers share the same signed-in state ──
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  MockUser? _currentUser;
  final _authStateController = StreamController<MockUser?>.broadcast();

  /// Emulates FirebaseAuth.authStateChanges
  Stream<MockUser?> get authStateChanges => _authStateController.stream;

  /// The currently signed-in mock user (null if logged out)
  MockUser? get currentUser => _currentUser;

  // ── Auth methods ─────────────────────────────────────────────

  Future<MockUser?> signUp(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 600));
    final user = MockUser(uid: 'mock_${email.hashCode.abs()}', email: email);
    _currentUser = user;
    _authStateController.add(user);
    return user;
  }

  Future<MockUser?> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 600));
    final user = MockUser(uid: 'mock_${email.hashCode.abs()}', email: email);
    _currentUser = user;
    _authStateController.add(user);
    return user;
  }

  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 200));
    _currentUser = null;
    _authStateController.add(null);
  }

  Future<void> sendEmailVerification() async {
    // No-op in mock – verification is skipped
    await Future.delayed(const Duration(milliseconds: 100));
  }

  Future<void> sendPasswordResetEmail(String email) async {
    await Future.delayed(const Duration(milliseconds: 400));
    // Always succeeds
  }

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));
    // Always succeeds
  }

  Future<void> deleteAccount(String currentPassword) async {
    await Future.delayed(const Duration(milliseconds: 400));
    _currentUser = null;
    _authStateController.add(null);
  }

  Future<void> updateEmail({
    required String currentPassword,
    required String newEmail,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));
    if (_currentUser != null) {
      _currentUser = MockUser(uid: _currentUser!.uid, email: newEmail);
      _authStateController.add(_currentUser);
    }
  }

  void dispose() {
    _authStateController.close();
  }
}
